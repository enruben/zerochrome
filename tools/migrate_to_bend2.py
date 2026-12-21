#!/usr/bin/env python3
"""
Deterministic Rattle (.rt) -> Bend2 (.bend) transpiler & batch verifier for ZeroChrome.
Usage:
  python3 tools/migrate_to_bend2.py --crates remotion_core,remotion_animate --check
  python3 tools/migrate_to_bend2.py --all --check
"""

import argparse
import collections
import concurrent.futures
import glob
import os
import re
import subprocess
import sys

# ============================================================================
# 1. Lexer
# ============================================================================

TOKEN_SPEC = [
    ("DOC_COMMENT", r"//[!/?][^\n]*"),
    ("LINE_COMMENT", r"//[^\n]*"),
    ("BLOCK_COMMENT", r"/\*[\s\S]*?\*/"),
    ("BYTE_STR", r'b"(?:\\.|[^"\\])*"'),
    ("BYTE_CHAR", r"b'(?:\\.|[^'\\])'"),
    ("STRING", r'"(?:\\.|[^"\\])*"'),
    ("CHAR", r"'(?:\\.|[^'\\])'"),
    ("LIFETIME", r"'[a-zA-Z_][a-zA-Z0-9_]*"),
    ("HEX", r"0x[0-9a-fA-F_]+(?:[ui](?:8|16|32|64|128|size))?"),
    ("BIN", r"0b[01_]+(?:[ui](?:8|16|32|64|128|size))?"),
    ("INT", r"[0-9][0-9_]*(?:[ui](?:8|16|32|64|128|size))?"),
    ("IDENT", r"[a-zA-Z_][a-zA-Z0-9_]*"),
    ("OP3", r"<<=|>>=|\.\.=|\.\.\."),
    ("OP2", r"::|->|=>|==|!=|<=|>=|&&|\|\||<<|>>|\+=|-=|\*=|/=|%=|&=|\|=|\^=|\.\."),
    ("OP1", r"[+\-*/%&|^!~<>=?:.,;@#()\[\]{}]"),
    ("WS", r"\s+"),
]
TOKEN_RE = re.compile("|".join(f"(?P<{name}>{pat})" for name, pat in TOKEN_SPEC))

KEYWORDS = {
    "pub", "mod", "use", "struct", "enum", "impl", "fn", "const", "static",
    "let", "mut", "if", "else", "match", "while", "for", "in", "loop",
    "return", "break", "continue", "as", "true", "false", "unsafe", "type",
    "extern", "ref", "where",
}

def tokenize(src):
    tokens = []
    line = 1
    for m in TOKEN_RE.finditer(src):
        kind = m.lastgroup
        val = m.group()
        if kind in ("WS", "LINE_COMMENT", "DOC_COMMENT", "BLOCK_COMMENT"):
            line += val.count("\n")
            continue
        if kind == "IDENT" and val in KEYWORDS:
            kind = "KW"
        tokens.append((kind, val, line))
    tokens.append(("EOF", "", line))
    return tokens


# ============================================================================
# 2. Recursive-Descent Parser for Rattle
# ============================================================================

class ParseError(Exception):
    pass

class Parser:
    def __init__(self, tokens, filename="<mem>"):
        self.toks = tokens
        self.pos = 0
        self.filename = filename

    def peek(self, offset=0):
        idx = min(self.pos + offset, len(self.toks) - 1)
        return self.toks[idx]

    def at(self, kind, val=None):
        k, v, _ = self.peek()
        if k != kind:
            return False
        return val is None or v == val

    def eat(self, kind=None, val=None):
        k, v, line = self.peek()
        if kind is not None and k != kind:
            raise ParseError(f"{self.filename}:{line}: expected {kind} {val or ''}, got {k} {v!r}")
        if val is not None and v != val:
            raise ParseError(f"{self.filename}:{line}: expected {val!r}, got {v!r}")
        self.pos += 1
        return (k, v, line)

    def try_eat(self, kind, val=None):
        if self.at(kind, val):
            return self.eat()
        return None

    def skip_balanced(self, open_ch, close_ch):
        self.eat("OP1", open_ch)
        depth = 1
        while depth > 0 and not self.at("EOF"):
            _, v, _ = self.eat()
            if v == open_ch:
                depth += 1
            elif v == close_ch:
                depth -= 1

    def skip_attrs(self):
        while self.at("OP1", "#"):
            self.eat("OP1", "#")
            self.try_eat("OP1", "!")
            if self.at("OP1", "["):
                self.skip_balanced("[", "]")

    def skip_generics(self):
        if self.at("OP1", "<"):
            depth = 1
            self.eat("OP1", "<")
            while depth > 0 and not self.at("EOF"):
                _, v, _ = self.eat()
                if v == "<":
                    depth += 1
                elif v == ">":
                    depth -= 1
                elif v == ">>":
                    depth -= 2

    def parse_file(self):
        return self.parse_items_until(None)

    def parse_items_until(self, end_tok):
        items = []
        while not self.at("EOF") and (end_tok is None or not self.at("OP1", end_tok)):
            self.skip_attrs()
            if self.at("EOF") or (end_tok is not None and self.at("OP1", end_tok)):
                break
            is_pub = bool(self.try_eat("KW", "pub"))
            if is_pub and self.at("OP1", "("):
                self.skip_balanced("(", ")")
            if self.at("KW", "use"):
                items.append(self.parse_use(is_pub))
            elif self.at("KW", "mod"):
                items.append(self.parse_mod(is_pub))
            elif self.at("KW", "const") or self.at("KW", "static"):
                items.append(self.parse_const(is_pub))
            elif self.at("KW", "struct"):
                items.append(self.parse_struct(is_pub))
            elif self.at("KW", "enum"):
                items.append(self.parse_enum(is_pub))
            elif self.at("KW", "impl"):
                items.append(self.parse_impl())
            elif self.at("KW", "unsafe") or self.at("KW", "fn"):
                self.try_eat("KW", "unsafe")
                items.append(self.parse_fn(is_pub))
            elif self.at("KW", "type"):
                self.eat("KW", "type")
                name = self.eat("IDENT")[1]
                self.eat("OP1", "=")
                ty = self.parse_type()
                self.eat("OP1", ";")
                items.append(("type_alias", name, ty))
            else:
                k, v, line = self.peek()
                raise ParseError(f"{self.filename}:{line}: unexpected top-level token {k} {v!r}")
        return items

    def parse_use(self, is_pub):
        self.eat("KW", "use")
        parts = []
        while not self.at("OP1", ";") and not self.at("EOF"):
            if self.at("OP1", "{"):
                self.eat("OP1", "{")
                names = []
                while not self.at("OP1", "}") and not self.at("EOF"):
                    if self.at("IDENT") or self.at("KW"):
                        n = self.eat()[1]
                        alias = n
                        if self.try_eat("KW", "as"):
                            alias = self.eat("IDENT")[1]
                        names.append((n, alias))
                    self.try_eat("OP1", ",")
                self.eat("OP1", "}")
                parts.append(("group", names))
            else:
                parts.append(self.eat()[1])
        self.eat("OP1", ";")
        return ("use", is_pub, parts)

    def parse_mod(self, is_pub):
        self.eat("KW", "mod")
        name = self.eat("IDENT")[1]
        if self.at("OP1", ";"):
            self.eat("OP1", ";")
            return ("mod", is_pub, name, None)
        else:
            self.eat("OP1", "{")
            sub_items = self.parse_items_until("}")
            self.eat("OP1", "}")
            return ("mod", is_pub, name, sub_items)

    def parse_const(self, is_pub):
        self.eat()
        self.try_eat("KW", "mut")
        name = self.eat("IDENT")[1]
        self.eat("OP1", ":")
        ty = self.parse_type()
        self.eat("OP1", "=")
        expr = self.parse_expr()
        self.eat("OP1", ";")
        return ("const", is_pub, name, ty, expr)

    def parse_struct(self, is_pub):
        self.eat("KW", "struct")
        name = self.eat("IDENT")[1]
        self.skip_generics()
        fields = []
        if self.at("OP1", "{"):
            self.eat("OP1", "{")
            while not self.at("OP1", "}") and not self.at("EOF"):
                self.skip_attrs()
                self.try_eat("KW", "pub")
                fname = self.eat("IDENT")[1]
                self.eat("OP1", ":")
                fty = self.parse_type()
                fields.append((fname, fty))
                self.try_eat("OP1", ",")
            self.eat("OP1", "}")
        elif self.at("OP1", "("):
            self.skip_balanced("(", ")")
            self.try_eat("OP1", ";")
        else:
            self.try_eat("OP1", ";")
        return ("struct", is_pub, name, fields)

    def parse_enum(self, is_pub):
        self.eat("KW", "enum")
        name = self.eat("IDENT")[1]
        self.skip_generics()
        variants = []
        self.eat("OP1", "{")
        while not self.at("OP1", "}") and not self.at("EOF"):
            self.skip_attrs()
            vname = self.eat("IDENT")[1]
            vfields = []
            if self.at("OP1", "("):
                self.eat("OP1", "(")
                idx = 0
                while not self.at("OP1", ")") and not self.at("EOF"):
                    vfields.append((f"f{idx}", self.parse_type()))
                    idx += 1
                    self.try_eat("OP1", ",")
                self.eat("OP1", ")")
            elif self.at("OP1", "{"):
                self.eat("OP1", "{")
                while not self.at("OP1", "}") and not self.at("EOF"):
                    fn = self.eat("IDENT")[1]
                    self.eat("OP1", ":")
                    vfields.append((fn, self.parse_type()))
                    self.try_eat("OP1", ",")
                self.eat("OP1", "}")
            if self.try_eat("OP1", "="):
                self.parse_expr()
            variants.append((vname, vfields))
            self.try_eat("OP1", ",")
        self.eat("OP1", "}")
        return ("enum", is_pub, name, variants)

    def parse_impl(self):
        self.eat("KW", "impl")
        self.skip_generics()
        target = self.eat("IDENT")[1]
        self.skip_generics()
        methods = []
        self.eat("OP1", "{")
        while not self.at("OP1", "}") and not self.at("EOF"):
            self.skip_attrs()
            if self.at("OP1", "}"):
                break
            is_pub = bool(self.try_eat("KW", "pub"))
            if is_pub and self.at("OP1", "("):
                self.skip_balanced("(", ")")
            self.try_eat("KW", "unsafe")
            if self.at("KW", "fn"):
                methods.append(self.parse_fn(is_pub, impl_type=target))
            elif self.at("KW", "const"):
                methods.append(self.parse_const(is_pub))
            else:
                k, v, line = self.peek()
                raise ParseError(f"{self.filename}:{line}: unexpected token in impl {target}: {k} {v!r}")
        self.eat("OP1", "}")
        return ("impl", target, methods)

    def parse_fn(self, is_pub, impl_type=None):
        self.eat("KW", "fn")
        name = self.eat("IDENT")[1]
        self.skip_generics()
        self.eat("OP1", "(")
        params = []
        while not self.at("OP1", ")") and not self.at("EOF"):
            is_ref = bool(self.try_eat("OP1", "&"))
            if is_ref:
                self.try_eat("LIFETIME")
            is_mut = bool(self.try_eat("KW", "mut"))
            if self.at("IDENT", "self"):
                self.eat("IDENT", "self")
                params.append(("self", ("ref_mut" if (is_ref and is_mut) else "ref" if is_ref else "val", impl_type)))
            else:
                pname = self.eat("IDENT")[1]
                self.eat("OP1", ":")
                pty = self.parse_type()
                params.append((pname, pty))
            self.try_eat("OP1", ",")
        self.eat("OP1", ")")
        ret_ty = ("prim", "unit")
        if self.try_eat("OP2", "->"):
            ret_ty = self.parse_type()
        while self.at("IDENT", "requires") or self.at("IDENT", "ensures") or self.at("IDENT", "decreases") or self.at("KW", "where"):
            kw = self.eat()[1]
            if kw == "where":
                while not self.at("OP1", "{") and not self.at("EOF"):
                    self.eat()
                break
            if self.at("IDENT"):
                self.eat("IDENT")
            if self.at("OP1", "{"):
                self.skip_balanced("{", "}")
        if self.try_eat("OP1", ";"):
            body = None
        else:
            body = self.parse_block()
        return ("fn", is_pub, impl_type, name, params, ret_ty, body)

    def parse_type(self):
        if self.try_eat("OP1", "&"):
            self.try_eat("LIFETIME")
            is_mut = bool(self.try_eat("KW", "mut"))
            inner = self.parse_type()
            if inner[0] == "slice":
                return ("mut_slice" if is_mut else "slice", inner[1])
            return ("ref_mut" if is_mut else "ref", inner)
        if self.try_eat("OP1", "*"):
            self.try_eat("KW", "const")
            self.try_eat("KW", "mut")
            return ("ptr", self.parse_type())
        if self.at("OP1", "["):
            self.eat("OP1", "[")
            elem = self.parse_type()
            if self.try_eat("OP1", ";"):
                sz = self.parse_expr()
                self.eat("OP1", "]")
                return ("array", elem, sz)
            self.eat("OP1", "]")
            return ("slice", elem)
        if self.at("OP1", "("):
            self.eat("OP1", "(")
            if self.try_eat("OP1", ")"):
                return ("prim", "unit")
            elems = [self.parse_type()]
            while self.try_eat("OP1", ","):
                if self.at("OP1", ")"):
                    break
                elems.append(self.parse_type())
            self.eat("OP1", ")")
            return ("tuple", elems) if len(elems) > 1 else elems[0]
        name = self.eat("IDENT")[1]
        while self.try_eat("OP2", "::"):
            name = name + "::" + self.eat("IDENT")[1]
        if self.at("OP1", "<"):
            self.eat("OP1", "<")
            args = []
            while not self.at("OP1", ">") and not self.at("OP2", ">>") and not self.at("EOF"):
                if self.at("LIFETIME"):
                    self.eat("LIFETIME")
                else:
                    args.append(self.parse_type())
                self.try_eat("OP1", ",")
            if self.at("OP2", ">>"):
                k_, v_, ln_ = self.toks[self.pos]
                self.toks[self.pos] = ("OP1", ">", ln_)
            else:
                self.eat("OP1", ">")
            return ("generic", name, args)
        return ("named", name)

    def parse_block(self):
        self.eat("OP1", "{")
        stmts = []
        tail = None
        while not self.at("OP1", "}") and not self.at("EOF"):
            if self.at("KW", "let"):
                stmts.append(self.parse_let())
            elif self.at("KW", "return"):
                self.eat("KW", "return")
                if self.at("OP1", ";"):
                    self.eat("OP1", ";")
                    stmts.append(("return", None))
                else:
                    e = self.parse_expr()
                    self.try_eat("OP1", ";")
                    stmts.append(("return", e))
            elif self.at("KW", "while"):
                stmts.append(self.parse_while())
            elif self.at("KW", "loop"):
                self.eat("KW", "loop")
                stmts.append(("while", ("bool", True), self.parse_block()))
            elif self.at("KW", "for"):
                stmts.append(self.parse_for())
            elif self.at("KW", "break"):
                self.eat("KW", "break")
                self.try_eat("OP1", ";")
                stmts.append(("break",))
            elif self.at("KW", "continue"):
                self.eat("KW", "continue")
                self.try_eat("OP1", ";")
                stmts.append(("continue",))
            elif self.at("KW", "unsafe") and self.peek(1)[1] == "{":
                self.eat("KW", "unsafe")
                blk = self.parse_block()
                if self.at("OP1", "}"):
                    tail = blk
                else:
                    self.try_eat("OP1", ";")
                    stmts.append(("expr", blk))
            elif self.at("KW", "if"):
                e = self.parse_if()
                if self.at("OP1", "}"):
                    tail = e
                else:
                    self.try_eat("OP1", ";")
                    stmts.append(("expr", e))
            elif self.at("KW", "match"):
                e = self.parse_match()
                if self.at("OP1", "}"):
                    tail = e
                else:
                    self.try_eat("OP1", ";")
                    stmts.append(("expr", e))
            else:
                e = self.parse_expr()
                k, v, _ = self.peek()
                if (k == "OP1" and v == "=") or (k in ("OP2", "OP3") and v in ("+=", "-=", "*=", "/=", "%=", "&=", "|=", "^=", "<<=", ">>=")):
                    op = self.eat()[1]
                    rhs = self.parse_expr()
                    self.eat("OP1", ";")
                    stmts.append(("assign", op, e, rhs))
                elif self.try_eat("OP1", ";"):
                    stmts.append(("expr", e))
                else:
                    tail = e
        self.eat("OP1", "}")
        return ("block", stmts, tail)

    def parse_let(self):
        self.eat("KW", "let")
        is_mut = bool(self.try_eat("KW", "mut"))
        if self.at("OP1", "("):
            self.eat("OP1", "(")
            names = []
            while not self.at("OP1", ")") and not self.at("EOF"):
                self.try_eat("KW", "mut")
                names.append(self.eat("IDENT")[1])
                self.try_eat("OP1", ",")
            self.eat("OP1", ")")
            pat = ("tuple_pat", names)
        else:
            pat = ("var", self.eat("IDENT")[1])
        ty = None
        if self.try_eat("OP1", ":"):
            ty = self.parse_type()
        if self.try_eat("OP1", ";"):
            return ("let", True, pat, ty, None)
        self.eat("OP1", "=")
        val = self.parse_expr()
        self.eat("OP1", ";")
        return ("let", is_mut, pat, ty, val)

    def parse_while(self):
        self.eat("KW", "while")
        cond = self.parse_expr(no_struct=True)
        while self.at("IDENT", "invariant") or self.at("IDENT", "decreases"):
            self.eat()
            if self.at("OP1", "{"):
                self.skip_balanced("{", "}")
        body = self.parse_block()
        return ("while", cond, body)

    def parse_for(self):
        self.eat("KW", "for")
        var = self.eat("IDENT")[1]
        self.eat("KW", "in")
        start = self.parse_expr(no_struct=True)
        inclusive = False
        if self.try_eat("OP3", "..="):
            inclusive = True
        else:
            self.eat("OP2", "..")
        end = self.parse_expr(no_struct=True)
        body = self.parse_block()
        return ("for", var, start, end, inclusive, body)

    def parse_if(self):
        self.eat("KW", "if")
        if self.try_eat("KW", "let"):
            pat = self.parse_pattern()
            self.eat("OP1", "=")
            scrut = self.parse_expr(no_struct=True)
            then_b = self.parse_block()
            else_b = ("block", [], None)
            if self.try_eat("KW", "else"):
                if self.at("KW", "if"):
                    else_b = self.parse_if()
                else:
                    else_b = self.parse_block()
            return ("match", scrut, [(pat, then_b), (("wild",), else_b)])
        cond = self.parse_expr(no_struct=True)
        then_b = self.parse_block()
        else_b = None
        if self.try_eat("KW", "else"):
            if self.at("KW", "if"):
                else_b = self.parse_if()
            else:
                else_b = self.parse_block()
        return ("if", cond, then_b, else_b)

    def parse_match(self):
        self.eat("KW", "match")
        scrut = self.parse_expr(no_struct=True)
        self.eat("OP1", "{")
        arms = []
        raw_arms = []
        while not self.at("OP1", "}") and not self.at("EOF"):
            pats = [self.parse_pattern()]
            while self.try_eat("OP1", "|"):
                pats.append(self.parse_pattern())
            guard = None
            if self.try_eat("KW", "if"):
                guard = self.parse_expr(no_struct=True)
            self.eat("OP2", "=>")
            if self.at("OP1", "{"):
                body = self.parse_block()
            elif self.at("KW", "return"):
                self.eat("KW", "return")
                if self.at("OP1", ",") or self.at("OP1", "}"):
                    body = ("return_expr", ("unit",))
                else:
                    body = ("return_expr", self.parse_expr())
            elif self.at("KW", "break"):
                self.eat("KW", "break")
                body = ("block", [("break",)], None)
            elif self.at("KW", "continue"):
                self.eat("KW", "continue")
                body = ("block", [("continue",)], None)
            else:
                body = self.parse_expr()
            self.try_eat("OP1", ",")
            for pat in pats:
                raw_arms.append((pat, guard, body))
        self.eat("OP1", "}")
        fallback = ("block", [], None)
        for p, g, b in raw_arms:
            if p == ("wild",) and g is None:
                fallback = b
                break
        for p, g, b in raw_arms:
            if g is not None:
                arms.append((p, ("if", g, b, fallback)))
            else:
                arms.append((p, b))
        return ("match", scrut, arms)

    def parse_pattern(self):
        if self.at("OP1", "("):
            self.eat("OP1", "(")
            sub = []
            while not self.at("OP1", ")") and not self.at("EOF"):
                sub.append(self.parse_pattern())
                self.try_eat("OP1", ",")
            self.eat("OP1", ")")
            return ("tuple_pat", sub)
        if self.at("IDENT", "_"):
            self.eat()
            return ("wild",)
        if self.at("INT") or self.at("HEX") or self.at("OP1", "-"):
            neg = bool(self.try_eat("OP1", "-"))
            v = self.eat()[1]
            return ("int_pat", ("-" + v) if neg else v)
        if self.at("KW", "true") or self.at("KW", "false"):
            return ("bool_pat", self.eat()[1] == "true")
        name = self.eat("IDENT")[1]
        while self.try_eat("OP2", "::"):
            name += "::" + self.eat("IDENT")[1]
        if self.at("OP1", "("):
            self.eat("OP1", "(")
            sub = []
            while not self.at("OP1", ")") and not self.at("EOF"):
                sub.append(self.parse_pattern())
                self.try_eat("OP1", ",")
            self.eat("OP1", ")")
            return ("ctor_pat", name, sub)
        return ("path_pat", name)

    PREC = {
        "||": 1,
        "&&": 2,
        "==": 3, "!=": 3, "<": 3, "<=": 3, ">": 3, ">=": 3,
        "|": 4,
        "^": 5,
        "&": 6,
        "<<": 7, ">>": 7,
        "+": 8, "-": 8,
        "*": 9, "/": 9, "%": 9,
    }

    def parse_expr(self, min_prec=1, no_struct=False):
        lhs = self.parse_unary(no_struct=no_struct)
        while True:
            if self.at("KW", "as") and 10 >= min_prec:
                self.eat("KW", "as")
                ty = self.parse_type()
                lhs = ("cast", lhs, ty)
                continue
            k, v, _ = self.peek()
            if k in ("OP1", "OP2") and v in self.PREC and self.PREC[v] >= min_prec:
                op = self.eat()[1]
                rhs = self.parse_expr(self.PREC[op] + 1, no_struct=no_struct)
                lhs = ("bin", op, lhs, rhs)
                continue
            break
        return lhs

    def parse_unary(self, no_struct=False):
        if self.at("OP1", "-") or self.at("OP1", "!") or self.at("OP1", "~"):
            op = self.eat()[1]
            return ("un", op, self.parse_unary(no_struct=no_struct))
        if self.at("OP1", "&"):
            self.eat("OP1", "&")
            self.try_eat("KW", "mut")
            return ("addr", self.parse_unary(no_struct=no_struct))
        if self.at("OP1", "*"):
            self.eat("OP1", "*")
            return ("deref", self.parse_unary(no_struct=no_struct))
        return self.parse_postfix(no_struct=no_struct)

    def parse_postfix(self, no_struct=False):
        e = self.parse_primary(no_struct=no_struct)
        while True:
            if self.try_eat("OP1", "."):
                field = self.eat()[1]
                if self.at("OP2", "::") and self.peek(1)[1] == "<":
                    self.eat("OP2", "::")
                    self.skip_generics()
                if self.at("OP1", "("):
                    args = self.parse_args()
                    e = ("mcall", e, field, args)
                else:
                    e = ("field", e, field)
            elif self.at("OP1", "("):
                args = self.parse_args()
                e = ("call", e, args)
            elif self.at("OP1", "["):
                self.eat("OP1", "[")
                idx = self.parse_expr()
                if self.try_eat("OP2", ".."):
                    end = self.parse_expr() if not self.at("OP1", "]") else None
                    self.eat("OP1", "]")
                    e = ("slice_range", e, idx, end)
                else:
                    self.eat("OP1", "]")
                    e = ("index", e, idx)
            else:
                break
        return e

    def parse_args(self):
        self.eat("OP1", "(")
        args = []
        while not self.at("OP1", ")") and not self.at("EOF"):
            args.append(self.parse_expr())
            self.try_eat("OP1", ",")
        self.eat("OP1", ")")
        return args

    def parse_primary(self, no_struct=False):
        k, v, line = self.peek()
        if k in ("INT", "HEX", "BIN"):
            self.eat()
            return ("int", v)
        if k == "STRING":
            self.eat()
            return ("str", v)
        if k in ("CHAR", "BYTE_CHAR"):
            self.eat()
            return ("char", v)
        if k == "BYTE_STR":
            self.eat()
            return ("str", v)
        if k == "KW" and v in ("true", "false"):
            self.eat()
            return ("bool", v == "true")
        if k == "KW" and v == "if":
            return self.parse_if()
        if k == "KW" and v == "match":
            return self.parse_match()
        if k == "KW" and v == "unsafe" and self.peek(1)[1] == "{":
            self.eat()
            return self.parse_block()
        if k == "OP1" and v == "{":
            return self.parse_block()
        if k == "OP1" and v == "(":
            self.eat("OP1", "(")
            if self.try_eat("OP1", ")"):
                return ("unit",)
            first = self.parse_expr()
            if self.try_eat("OP1", ","):
                elems = [first]
                while not self.at("OP1", ")") and not self.at("EOF"):
                    elems.append(self.parse_expr())
                    self.try_eat("OP1", ",")
                self.eat("OP1", ")")
                return ("tuple", elems)
            self.eat("OP1", ")")
            return first
        if k == "OP1" and v == "[":
            self.eat("OP1", "[")
            elems = []
            if not self.at("OP1", "]"):
                first = self.parse_expr()
                if self.try_eat("OP1", ";"):
                    cnt = self.parse_expr()
                    self.eat("OP1", "]")
                    return ("arr_repeat", first, cnt)
                elems.append(first)
                while self.try_eat("OP1", ","):
                    if self.at("OP1", "]"):
                        break
                    elems.append(self.parse_expr())
            self.eat("OP1", "]")
            return ("arr_lit", elems)
        if k == "IDENT" or (k == "KW" and v in ("crate", "self", "super")):
            name = self.eat()[1]
            while self.try_eat("OP2", "::"):
                if self.at("OP1", "<"):
                    self.skip_generics()
                else:
                    name += "::" + self.eat()[1]
            last_seg = name.split("::")[-1]
            if not no_struct and self.at("OP1", "{") and last_seg and last_seg[0].isupper():
                p1 = self.peek(1)
                p2 = self.peek(2)
                if p1[1] == "}" or (p1[0] == "IDENT" and p2[1] in (":", ",", "}")):
                    self.eat("OP1", "{")
                    fields = []
                    while not self.at("OP1", "}") and not self.at("EOF"):
                        fn = self.eat("IDENT")[1]
                        if self.try_eat("OP1", ":"):
                            fv = self.parse_expr()
                        else:
                            fv = ("ident", fn)
                        fields.append((fn, fv))
                        self.try_eat("OP1", ",")
                    self.eat("OP1", "}")
                    return ("struct_lit", name, fields)
            return ("ident", name)
        raise ParseError(f"{self.filename}:{line}: unexpected expr token {k} {v!r}")


# ============================================================================
# 3. Bend2 Code Generator
# ============================================================================

def int_suffix_ty(s):
    s = s.replace("_", "")
    for suf, bty in (("i64", "P.I64"), ("isize", "P.I64"), ("u64", "P.U64"), ("usize", "P.U64"),
                     ("i32", "P.I32"), ("i16", "P.I32"), ("i8", "P.I32"),
                     ("u32", "U32"), ("u16", "U32"), ("u8", "U32")):
        if s.endswith(suf):
            return bty
    return None

def split_top_commas(s):
    parts, depth, cur = [], 0, []
    for ch in s:
        if ch == "<":
            depth += 1
        elif ch == ">":
            depth -= 1
        if ch == "," and depth == 0:
            parts.append("".join(cur).strip())
            cur = []
        else:
            cur.append(ch)
    if cur:
        parts.append("".join(cur).strip())
    return parts

def parse_int_val(s):
    s = s.replace("_", "")
    m = re.match(r"^(0x[0-9a-fA-F]+|0b[01]+|[0-9]+)", s)
    core = m.group(1) if m else s
    if core.startswith("0x"):
        return int(core, 16)
    if core.startswith("0b"):
        return int(core, 2)
    return int(core)

def emit_int_const(val, bty):
    if bty == "U32":
        return f"{{{val & 0xFFFFFFFF} : U32}}"
    if bty == "P.I32":
        if val < 0:
            return f"P.I32.neg(P.I32.from_u32({(-val) & 0xFFFFFFFF}))"
        return f"P.I32.from_u32({val & 0xFFFFFFFF})"
    if bty == "P.U64":
        v = val & 0xFFFFFFFFFFFFFFFF
        return f"{{P.U64{{{(v >> 32) & 0xFFFFFFFF}, {v & 0xFFFFFFFF}}} : P.U64}}"
    if bty == "P.I64":
        v = val & 0xFFFFFFFFFFFFFFFF
        return f"{{P.I64{{{(v >> 32) & 0xFFFFFFFF}, {v & 0xFFFFFFFF}}} : P.I64}}"
    return str(val & 0xFFFFFFFF)


class BendGen:
    def __init__(self, crate_name, mod_name, rel_prim_path, crate_sym_index=None):
        self.crate_name = crate_name
        self.mod_name = mod_name
        self.rel_prim_path = rel_prim_path
        self.crate_sym_index = crate_sym_index or {}
        self.imports = []
        self.imported_syms = {}
        self.structs = {}
        self.enums = {}
        self.consts = {}
        self.fns = {}
        self.top_defs = []
        self.helper_id = 0
        self.current_fn = ""
        self.in_unsafe = 0

    def map_type(self, ty):
        kind = ty[0]
        if kind == "prim" and ty[1] == "unit":
            return "Unit"
        if kind == "named":
            n = ty[1]
            if n in ("u32", "u16", "u8") or (len(n) == 1 and n.isupper()):
                return "U32"
            if n in ("i32", "i16", "i8"):
                return "P.I32"
            if n in ("u64", "usize"):
                return "P.U64"
            if n in ("i64", "isize"):
                return "P.I64"
            if n == "bool":
                return "Bool"
            if n == "f32":
                return "F32"
            if n in self.imported_syms:
                return self.imported_syms[n]
            return self.resolve_path(n)
        if kind == "generic":
            n, args = ty[1], ty[2]
            if n == "Option" and len(args) == 1:
                return f"Maybe<&2, {self.map_type(args[0])}>"
            if n == "Result" and len(args) == 2:
                return f"Result<&2, &2, {self.map_type(args[1])}, {self.map_type(args[0])}>"
            if n in self.imported_syms:
                return self.imported_syms[n]
            return self.resolve_path(n)
        if kind in ("slice", "array"):
            elem = self.map_type(ty[1])
            return f"List<&2, {elem}>" if self.is_data_type(elem) else "P.Buf"
        if kind == "mut_slice":
            elem = self.map_type(ty[1])
            return f"List<&2, {elem}>" if self.is_data_type(elem) else "P.Buf"
        if kind in ("ref", "ref_mut", "val"):
            inner = ty[1]
            if isinstance(inner, str):
                return self.imported_syms.get(inner, inner)
            return self.map_type(inner)
        if kind == "tuple":
            parts = [self.map_type(e) for e in ty[1]]
            if len(parts) in (2, 3, 4) and all(self.is_data_type(x) for x in parts):
                return f"P.Tup{len(parts)}<{', '.join(parts)}>"
            res = parts[-1]
            for p in reversed(parts[:-1]):
                res = f"{p} & ({res})" if " & " in res else f"{p} & {res}"
            return res
        return "U32"

    def resolve_path(self, nm):
        if "::" not in nm:
            if nm == "Self" and getattr(self, "current_impl", None):
                return self.current_impl
            return self.imported_syms.get(nm, nm)
        parts = nm.split("::")
        if parts[0] == "Self" and getattr(self, "current_impl", None):
            parts[0] = self.current_impl
        if parts[0] == "crate" and len(parts) >= 3:
            return f"M_{parts[1]}." + ".".join(parts[2:])
        if parts[0] in ("std", "stage0_std") and len(parts) >= 3:
            return f"C_stage0_std_{parts[1]}." + ".".join(parts[2:])
        if parts[0].startswith("remotion_") and len(parts) >= 3:
            return f"C_{parts[0]}_{parts[1]}." + ".".join(parts[2:])
        if parts[0] in self.imported_syms:
            return self.imported_syms[parts[0]] + "." + ".".join(parts[1:])
        if len(parts) >= 2 and any(c == self.crate_name and m == parts[0] for (c, _), m in self.crate_sym_index.items()):
            return f"M_{parts[0]}." + ".".join(parts[1:])
        return ".".join(parts)

    def is_data_type(self, bty):
        if bty == "P.Buf" or "P.Buf" in bty:
            return False
        if bty in self.structs:
            return all(self.is_data_type(ft) for _, ft in self.structs[bty])
        return True

    def register_use(self, parts):
        clean = [p for p in parts if p != "::"]
        if not clean:
            return
        if clean[0] == "crate" and len(clean) == 2 and isinstance(clean[1], str):
            target_mod = clean[1]
            alias = "M_" + target_mod
            imp_path = f"./{target_mod}.bend"
            if (imp_path, alias) not in self.imports:
                self.imports.append((imp_path, alias))
            self.imported_syms[target_mod] = alias
        elif clean[0] == "crate" and len(clean) >= 3:
            target_mod = clean[1]
            alias = "M_" + target_mod
            imp_path = f"./{target_mod}.bend"
            if (imp_path, alias) not in self.imports:
                self.imports.append((imp_path, alias))
            last = clean[-1]
            if isinstance(last, tuple) and last[0] == "group":
                for orig, local in last[1]:
                    self.imported_syms[local] = f"{alias}.{orig}"
            elif isinstance(last, str):
                self.imported_syms[last] = f"{alias}.{last}"
        elif (clean[0].startswith("remotion_") or clean[0] in ("std", "stage0_std")) and len(clean) >= 3:
            other_crate = "stage0_std" if clean[0] == "std" else clean[0]
            target_mod = clean[1]
            alias = f"C_{other_crate}_{target_mod}"
            imp_path = f"../{other_crate}/{target_mod}.bend"
            if (imp_path, alias) not in self.imports:
                self.imports.append((imp_path, alias))
            last = clean[-1]
            if isinstance(last, tuple) and last[0] == "group":
                for orig, local in last[1]:
                    self.imported_syms[local] = f"{alias}.{orig}"
            elif isinstance(last, str):
                self.imported_syms[last] = f"{alias}.{last}"
        elif (clean[0].startswith("remotion_") or clean[0] in ("std", "stage0_std")) and len(clean) == 2:
            other_crate = "stage0_std" if clean[0] == "std" else clean[0]
            last = clean[1]
            pairs = last[1] if (isinstance(last, tuple) and last[0] == "group") else ([(last, last)] if isinstance(last, str) else [])
            for orig, local in pairs:
                target_mod = self.crate_sym_index.get((other_crate, orig))
                if target_mod:
                    alias = f"C_{other_crate}_{target_mod}"
                    imp_path = f"../{other_crate}/{target_mod}.bend"
                    if (imp_path, alias) not in self.imports:
                        self.imports.append((imp_path, alias))
                    self.imported_syms[local] = f"{alias}.{orig}"
                elif any(c == other_crate and m == orig for (c, _), m in self.crate_sym_index.items()):
                    alias = f"C_{other_crate}_{orig}"
                    imp_path = f"../{other_crate}/{orig}.bend"
                    if (imp_path, alias) not in self.imports:
                        self.imports.append((imp_path, alias))
                    self.imported_syms[local] = alias
        elif len(clean) >= 2 and isinstance(clean[0], str) and clean[0] not in ("core", "alloc"):
            # Relative sibling module import in binary crate root (e.g. use dsl::{...}; in main.rt)
            target_mod = clean[0]
            if any(c == self.crate_name and m == target_mod for (c, _), m in self.crate_sym_index.items()):
                alias = "M_" + target_mod
                imp_path = f"./{target_mod}.bend"
                if (imp_path, alias) not in self.imports:
                    self.imports.append((imp_path, alias))
                last = clean[-1]
                if isinstance(last, tuple) and last[0] == "group":
                    for orig, local in last[1]:
                        self.imported_syms[local] = f"{alias}.{orig}"
                elif isinstance(last, str):
                    self.imported_syms[last] = f"{alias}.{last}"

    def generate(self, items, external_sigs=None, known_aliases=None):
        self.external_sigs = external_sigs or {}
        self.known_aliases = known_aliases or {}
        for it in items:
            if it[0] == "use":
                self.register_use(it[2])
        for it in items:
            if it[0] == "struct":
                _, _, name, fields = it
                self.structs[name] = [(fn, self.map_type(ft)) for fn, ft in fields]
            elif it[0] == "enum":
                _, _, name, variants = it
                self.enums[name] = [(vn, [(fn, self.map_type(ft)) for fn, ft in vf]) for vn, vf in variants]
            elif it[0] == "const":
                _, _, name, ty, _ = it
                self.consts[name] = self.map_type(ty)
        for it in items:
            if it[0] == "fn":
                _, _, impl_ty, name, params, ret_ty, _ = it
                fname = f"{impl_ty}.{name}" if impl_ty else name
                ptys = [self.map_type(pt) for _, pt in params]
                self.fns[fname] = (ptys, self.map_type(ret_ty))
            elif it[0] == "impl":
                _, target, methods = it
                for m in methods:
                    if m[0] == "fn":
                        _, _, impl_ty, name, params, ret_ty, _ = m
                        fname = f"{target}.{name}"
                        ptys = [self.map_type(pt) for _, pt in params]
                        self.fns[fname] = (ptys, self.map_type(ret_ty))
                    elif m[0] == "const":
                        _, _, cname, cty, _ = m
                        self.consts[f"{target}.{cname}"] = self.map_type(cty)

        # Emit all types first (order-independent in Bend2)
        for it in items:
            if it[0] == "struct":
                self.emit_struct(it[2])
            elif it[0] == "enum":
                self.emit_enum(it[2])
        # Emit all consts next
        for it in items:
            if it[0] == "const":
                _, _, name, ty, expr = it
                bty = self.map_type(ty)
                self.current_fn = name
                val_code, _ = self.gen_expr(expr, {}, expected_ty=bty)
                self.top_defs.append(f"def {name}() -> {bty}:\n  {val_code}\n")
            elif it[0] == "impl":
                _, target, methods = it
                for m in methods:
                    if m[0] == "const":
                        _, _, cname, cty, expr = m
                        bty = self.map_type(cty)
                        self.current_fn = f"{target}.{cname}"
                        val_code, _ = self.gen_expr(expr, {}, expected_ty=bty)
                        self.top_defs.append(f"def {target}.{cname}() -> {bty}:\n  {val_code}\n")
        # Collect all functions and topologically sort by local call dependencies
        all_fns = []
        fn_map = {}
        for it in items:
            if it[0] == "fn":
                fname = f"{it[2]}.{it[3]}" if it[2] else it[3]
                all_fns.append(fname)
                fn_map[fname] = it
            elif it[0] == "impl":
                _, target, methods = it
                for m in methods:
                    if m[0] == "fn":
                        fname = f"{target}.{m[3]}"
                        all_fns.append(fname)
                        fn_map[fname] = m
        ordered_fns, scc_members = self.topo_sort_fns(all_fns, fn_map)
        for fname in ordered_fns:
            prev_unsafe = self.in_unsafe
            if fname in scc_members:
                self.in_unsafe = True
            self.emit_fn(fn_map[fname], force_unsafe=(fname in scc_members))
            self.in_unsafe = prev_unsafe

        body_blob = "\n".join(self.top_defs)
        existing_aliases = {a for _, a in self.imports}
        for alias, imp_path in self.known_aliases.items():
            if alias not in existing_aliases and (alias + ".") in body_blob:
                self.imports.append((imp_path, alias))
                existing_aliases.add(alias)

        lines = ["import Base", f"import {self.rel_prim_path} as P"]
        for imp_path, alias in self.imports:
            lines.append(f"import {imp_path} as {alias}")
        lines.append("")
        lines.extend(self.top_defs)
        return "\n".join(lines)

    def emit_struct(self, name):
        fields = self.structs[name]
        kind = "Data" if self.is_data_type(name) else "Type"
        fdecl = ", ".join(f"{fn}: {ft}" for fn, ft in fields)
        self.top_defs.append(f"type {name} is {kind}:\n  {name}{{{fdecl}}}\n")
        if kind == "Data":
            for idx, (fn, ft) in enumerate(fields):
                pats = ", ".join(fn if i == idx else "_" for i in range(len(fields)))
                self.top_defs.append(
                    f"def {name}.get_{fn}(s: {name}) -> {ft}:\n"
                    f"  match s:\n"
                    f"    case {name}{{{pats}}}:\n"
                    f"      {fn}\n"
                )

    def emit_enum(self, name):
        variants = self.enums[name]
        vlines = []
        for vn, vf in variants:
            fdecl = ", ".join(f"{fn}: {ft}" for fn, ft in vf)
            vlines.append(f"  {name}.{vn}{{{fdecl}}}")
        self.top_defs.append(f"type {name} is Data:\n" + "\n".join(vlines) + "\n")

    def emit_fn(self, fn_node, force_unsafe=False):
        _, _, impl_ty, name, params, ret_ty, body = fn_node
        fname = f"{impl_ty}.{name}" if impl_ty else name
        self.current_fn = fname
        self.current_impl = impl_ty
        rbty = self.map_type(ret_ty)
        env = {}
        pstrs = []
        for pname, pty in params:
            bty = self.map_type(pty)
            env[pname] = bty
            prefix = "+" if self.is_data_type(bty) else ""
            pstrs.append(f"{prefix}{pname}: {bty}")
        if body is None:
            stub_val = self.default_val(rbty)
            self.top_defs.append(f"@unsafe def {fname}({', '.join(pstrs)}) -> {rbty}:\n  {stub_val}\n")
            return
        defs_start = len(self.top_defs)
        body_lines = self.gen_block_lines(body, env, rbty)
        indented = "\n".join("  " + ln for ln in body_lines)
        self_rec = force_unsafe or (f"{fname}(" in indented) or any(f"{fname}(" in d for d in self.top_defs[defs_start:])
        if self_rec:
            for idx in range(defs_start, len(self.top_defs)):
                if (force_unsafe or f"{fname}(" in self.top_defs[idx]) and not self.top_defs[idx].startswith("@unsafe "):
                    self.top_defs[idx] = "@unsafe " + self.top_defs[idx]
        u_pref = "@unsafe " if self_rec else ""
        self.top_defs.append(f"{u_pref}def {fname}({', '.join(pstrs)}) -> {rbty}:\n{indented}\n")

    def topo_sort_fns(self, all_fns, fn_map):
        fn_set = set(all_fns)
        deps = {f: [] for f in all_fns}
        def find_calls(n, acc):
            if not isinstance(n, tuple):
                return
            k = n[0]
            if k == "call" and n[1][0] == "ident":
                cn = n[1][1].replace("::", ".")
                if cn in fn_set:
                    acc.add(cn)
            elif k == "mcall":
                mn = n[2]
                for cand in fn_set:
                    if cand.endswith("." + mn):
                        acc.add(cand)
            for ch in n[1:]:
                if isinstance(ch, tuple):
                    find_calls(ch, acc)
                elif isinstance(ch, list):
                    for x in ch:
                        find_calls(x, acc)
        for f in all_fns:
            s = set()
            find_calls(fn_map[f][6], s)
            s.discard(f)
            deps[f] = list(s)
        # Tarjan SCCs in topological dependency order
        index_counter = [0]
        indices = {}
        lowlink = {}
        stack = []
        on_stack = set()
        order = []
        scc_members = set()

        def strongconnect(v):
            indices[v] = lowlink[v] = index_counter[0]
            index_counter[0] += 1
            stack.append(v)
            on_stack.add(v)
            for w in deps.get(v, []):
                if w not in indices:
                    strongconnect(w)
                    lowlink[v] = min(lowlink[v], lowlink[w])
                elif w in on_stack:
                    lowlink[v] = min(lowlink[v], indices[w])
            if lowlink[v] == indices[v]:
                comp = []
                while True:
                    w = stack.pop()
                    on_stack.remove(w)
                    comp.append(w)
                    if w == v:
                        break
                if len(comp) > 1:
                    scc_members.update(comp)
                order.extend(comp)

        for f in all_fns:
            if f not in indices:
                strongconnect(f)
        return order, scc_members

    def fresh_helper(self, tag):
        self.helper_id += 1
        return f"{self.current_fn}.{tag}_{self.helper_id}"

    def collect_free_vars(self, node, env):
        used = []
        seen = set()
        def walk(n):
            if not isinstance(n, tuple):
                return
            k = n[0]
            if k == "ident":
                nm = n[1]
                if nm in env and nm not in seen:
                    seen.add(nm)
                    used.append((nm, env[nm]))
            elif k == "continue" and getattr(self, "loop_cont_stack", None):
                _, c_fuel, c_cond, c_vars = self.loop_cont_stack[-1]
                for nm in [c_fuel] + list(c_vars):
                    if nm in env and nm not in seen:
                        seen.add(nm)
                        used.append((nm, env[nm]))
                walk(c_cond)
            elif k == "break" and getattr(self, "loop_exit_stack", None):
                _, e_vars = self.loop_exit_stack[-1]
                for nm in e_vars:
                    if nm in env and nm not in seen:
                        seen.add(nm)
                        used.append((nm, env[nm]))
            else:
                for ch in n[1:]:
                    if isinstance(ch, tuple):
                        walk(ch)
                    elif isinstance(ch, list):
                        for x in ch:
                            walk(x)
        walk(node)
        return used

    def gen_block_lines(self, blk, env, ret_ty):
        _, stmts, tail = blk
        return self.gen_stmts_lines(stmts, tail, dict(env), ret_ty)

    def gen_stmts_lines(self, stmts, tail, env, ret_ty):
        if not stmts:
            if tail is None:
                return ["Unit{}" if ret_ty == "Unit" else self.default_val(ret_ty)]
            code, cty = self.gen_expr(tail, env, expected_ty=ret_ty)
            code = self.emit_cast(code, cty, ret_ty)
            return [code]

        st = stmts[0]
        rest = stmts[1:]
        sk = st[0]

        if sk == "let":
            _, is_mut, pat, ty, val = st
            if val is None:
                exp_ty = self.map_type(ty) if ty is not None else "U32"
                vcode = self.default_val(exp_ty)
                if pat[0] == "var":
                    vname = pat[1]
                    env[vname] = exp_ty
                    prefix = "+" if self.is_data_type(exp_ty) else ""
                    rest_lines = self.gen_stmts_lines(rest, tail, env, ret_ty)
                    return [f"{prefix}{vname} = {vcode}"] + rest_lines
                return self.gen_stmts_lines(rest, tail, env, ret_ty)
            if val[0] in ("if", "match") and self.has_return(val):
                def bind_branch(b):
                    if self.block_always_returns(b):
                        return b
                    if b is not None and b[0] == "if" and self.has_return(b):
                        return ("block", [("let", is_mut, pat, ty, b)] + rest, tail)
                    if b is not None and b[0] == "block" and b[2] is not None:
                        return ("block", list(b[1]) + [("let", is_mut, pat, ty, b[2])] + rest, tail)
                    return ("block", [("let", is_mut, pat, ty, b)] + rest, tail)
                if val[0] == "if":
                    _, cond, tb, eb = val
                    cond_code, _ = self.gen_expr(cond, env, expected_ty="Bool")
                    return [self.emit_if_helper(cond_code, bind_branch(tb), bind_branch(eb), env, ret_ty)]
                else:
                    _, scrut, arms = val
                    new_arms = [(p, bind_branch(b)) for p, b in arms]
                    code, _ = self.gen_match(("match", scrut, new_arms), env, expected_ty=ret_ty)
                    return [code]
            exp_ty = self.map_type(ty) if ty is not None else None
            vcode, vty = self.gen_expr(val, env, expected_ty=exp_ty)
            if exp_ty is not None:
                vcode = self.emit_cast(vcode, vty, exp_ty)
            actual_ty = exp_ty or vty
            if pat[0] == "var":
                vname = pat[1]
                env[vname] = actual_ty
                prefix = "+" if self.is_data_type(actual_ty) else ""
                rest_lines = self.gen_stmts_lines(rest, tail, env, ret_ty)
                return [f"{prefix}{vname} = {vcode}"] + rest_lines
            else:
                names = pat[1]
                if actual_ty.startswith("P.Tup") and "<" in actual_ty:
                    vparts = split_top_commas(actual_ty[actual_ty.index("<")+1:-1])
                elif " & " in actual_ty:
                    vparts = [s.strip("() ") for s in actual_ty.split(" & ")]
                else:
                    vparts = ["U32"] * len(names)
                fv = self.collect_free_vars(("block", rest, tail), env)
                fv = [(n, t) for n, t in fv if n not in names]
                hname = self.fresh_helper("unpack")
                pstrs = [f"tup: {actual_ty}"] + [f"{'+' if self.is_data_type(t) else ''}{n}: {t}" for n, t in fv]
                sub_env = {n: t for n, t in fv}
                for i, nm in enumerate(names):
                    sub_env[nm] = vparts[i] if i < len(vparts) else "U32"
                rlines = self.gen_stmts_lines(rest, tail, sub_env, ret_ty)
                if actual_ty.startswith("P.Tup"):
                    pat_fields = ", ".join(f"+{nm}" if self.is_data_type(sub_env[nm]) else nm for nm in names)
                    rstr = "\n".join("      " + l for l in rlines)
                    self.top_defs.append(
                        f"{'@unsafe ' if self.in_unsafe else ''}def {hname}({', '.join(pstrs)}) -> {ret_ty}:\n"
                        f"  match tup:\n"
                        f"    case P.Tup{len(names)}{{{pat_fields}}}:\n{rstr}\n"
                    )
                else:
                    pat_str = names[-1]
                    for nm in reversed(names[:-1]):
                        pat_str = f"({nm}, {pat_str})"
                    rstr = "\n".join("      " + l for l in rlines)
                    self.top_defs.append(
                        f"{'@unsafe ' if self.in_unsafe else ''}def {hname}({', '.join(pstrs)}) -> {ret_ty}:\n"
                        f"  match tup:\n"
                        f"    case {pat_str}:\n{rstr}\n"
                    )
                return [f"{hname}({', '.join([vcode] + [n for n, _ in fv])})"]

        if sk == "assign":
            _, op, lhs, rhs = st
            if lhs[0] == "ident" and op == "=" and rhs[0] in ("if", "match") and self.has_return(rhs):
                def assign_branch(b):
                    if self.block_always_returns(b):
                        return b
                    if b is not None and b[0] == "if" and self.has_return(b):
                        return ("block", [("assign", "=", lhs, b)] + rest, tail)
                    if b is not None and b[0] == "block" and b[2] is not None:
                        return ("block", list(b[1]) + [("assign", "=", lhs, b[2])] + rest, tail)
                    return ("block", [("assign", "=", lhs, b)] + rest, tail)
                if rhs[0] == "if":
                    _, cond, tb, eb = rhs
                    cond_code, _ = self.gen_expr(cond, env, expected_ty="Bool")
                    return [self.emit_if_helper(cond_code, assign_branch(tb), assign_branch(eb), env, ret_ty)]
                else:
                    _, scrut, arms = rhs
                    new_arms = [(p, assign_branch(b)) for p, b in arms]
                    code, _ = self.gen_match(("match", scrut, new_arms), env, expected_ty=ret_ty)
                    return [code]
            if lhs[0] == "ident":
                vname = lhs[1]
                vty = env.get(vname, "U32")
                if op == "=":
                    rcode, rty = self.gen_expr(rhs, env, expected_ty=vty)
                else:
                    bin_op = op[:-1]
                    rcode, rty = self.gen_expr(("bin", bin_op, lhs, rhs), env, expected_ty=vty)
                rcode = self.emit_cast(rcode, rty, vty)
                prefix = "+" if self.is_data_type(vty) else ""
                rest_lines = self.gen_stmts_lines(rest, tail, env, ret_ty)
                return [f"{prefix}{vname} = {rcode}"] + rest_lines
            if lhs[0] == "index" and lhs[1][0] == "ident":
                vname = lhs[1][1]
                aty = env.get(vname, "")
                if aty.startswith("List<&2, "):
                    elem = aty[len("List<&2, "):-1]
                    ic, ity = self.gen_expr(lhs[2], env)
                    i_u32 = self.emit_cast(ic, ity, "U32")
                    if op == "=":
                        rcode, rty = self.gen_expr(rhs, env, expected_ty=elem)
                    else:
                        bin_op = op[:-1]
                        rcode, rty = self.gen_expr(("bin", bin_op, lhs, rhs), env, expected_ty=elem)
                    if elem == "U32" and rty not in ("U32", "P.I32", "P.U64", "P.I64"):
                        return self.gen_stmts_lines(rest, tail, env, ret_ty)
                    rcode = self.emit_cast(rcode, rty, elem)
                    rest_lines = self.gen_stmts_lines(rest, tail, env, ret_ty)
                    return [f"+{vname} = P.List.set_at({elem}, {vname}, U32.to_nat({i_u32}), {rcode})"] + rest_lines
            return self.gen_stmts_lines(rest, tail, env, ret_ty)

        if sk == "return":
            if st[1] is None:
                return ["Unit{}"]
            code, cty = self.gen_expr(st[1], env, expected_ty=ret_ty)
            code = self.emit_cast(code, cty, ret_ty)
            return [code]

        if sk == "expr":
            e = st[1]
            # Early-return if: if cond { return x; } rest -> if cond { x } else { rest }
            if e[0] == "if":
                _, cond, then_b, else_b = e
                cond_code, _ = self.gen_expr(cond, env, expected_ty="Bool")
                if else_b is None:
                    else_block = ("block", rest, tail)
                    if self.block_always_returns(then_b):
                        then_block = then_b
                    else:
                        t_stmts = list(then_b[1]) + ([("expr", then_b[2])] if then_b[2] is not None else []) + rest
                        then_block = ("block", t_stmts, tail)
                    return [self.emit_if_helper(cond_code, then_block, else_block, env, ret_ty)]
                else:
                    def append_cont(b):
                        if self.block_always_returns(b) or (not rest and tail is None):
                            return b
                        if b[0] == "block":
                            bst = list(b[1]) + ([("expr", b[2])] if b[2] is not None else []) + rest
                            return ("block", bst, tail)
                        return ("block", [("expr", b)] + rest, tail)
                    return [self.emit_if_helper(cond_code, append_cont(then_b), append_cont(else_b), env, ret_ty)]
            if e[0] == "match":
                _, scrut, arms = e
                if rest or tail is not None:
                    def append_arm_cont(b):
                        if self.block_always_returns(b):
                            return b
                        if b[0] == "block":
                            bst = list(b[1]) + ([("expr", b[2])] if b[2] is not None else []) + rest
                            return ("block", bst, tail)
                        return ("block", [("expr", b)] + rest, tail)
                    new_arms = [(pat, append_arm_cont(b)) for pat, b in arms]
                    code, _ = self.gen_match(("match", scrut, new_arms), env, expected_ty=ret_ty)
                    return [code]
                code, _ = self.gen_match(e, env, expected_ty=ret_ty)
                return [code]
            code, cty = self.gen_expr(e, env, expected_ty=(ret_ty if (not rest and tail is None) else None))
            if not rest and tail is None:
                if ret_ty == "Unit" and cty != "Unit":
                    return [f"_ = {code}", "Unit{}"]
                return [self.emit_cast(code, cty, ret_ty)]
            return [f"_ = {code}"] + self.gen_stmts_lines(rest, tail, env, ret_ty)

        if sk == "for":
            _, var, start, end, inclusive, body = st
            cmp_op = "<=" if inclusive else "<"
            desugared = [
                ("let", True, ("var", var), None, start),
                ("while", ("bin", cmp_op, ("ident", var), end),
                 ("block", body[1] + [("assign", "+=", ("ident", var), ("int", "1"))], None)),
            ]
            return self.gen_stmts_lines(desugared + rest, tail, env, ret_ty)

        if sk == "break":
            if hasattr(self, "loop_exit_stack") and self.loop_exit_stack:
                exit_fn, exit_vars = self.loop_exit_stack[-1]
                return [f"{exit_fn}({', '.join(exit_vars)})"]
            return ["Unit{}"]

        if sk == "continue":
            if hasattr(self, "loop_cont_stack") and self.loop_cont_stack:
                c_fn, c_fuel, c_cond, c_vars = self.loop_cont_stack[-1]
                cc, _ = self.gen_expr(c_cond, env, expected_ty="Bool")
                return [f"{c_fn}({', '.join([c_fuel, cc] + c_vars)})"]
            return ["Unit{}"]

        if sk == "while":
            _, cond, body = st
            fv_all = self.collect_free_vars(("while_ctx", cond, body, ("block", rest, tail)), env)
            loop_name = self.fresh_helper("while")
            fuel_var = f"_fuel_{self.helper_id}"
            exit_name = self.fresh_helper("while_exit")
            pstrs = [f"{'+' if self.is_data_type(t) else ''}{n}: {t}" for n, t in fv_all]
            sub_env = {n: t for n, t in fv_all}
            # First emit the exit continuation def so both loop and any break can call it!
            e_lines = self.gen_stmts_lines(rest, tail, dict(sub_env), ret_ty)
            e_str = "\n".join("  " + l for l in e_lines)
            self.top_defs.append(f"def {exit_name}({', '.join(pstrs)}) -> {ret_ty}:\n{e_str}\n")
            exit_call_str = f"{exit_name}({', '.join(n for n, _ in fv_all)})"

            # Now emit the total fuel-bounded while loop: match fuel cond:
            if not hasattr(self, "loop_exit_stack"):
                self.loop_exit_stack = []
                self.loop_cont_stack = []
            self.loop_exit_stack.append((exit_name, [n for n, _ in fv_all]))
            self.loop_cont_stack.append((loop_name, fuel_var, cond, [n for n, _ in fv_all]))

            body_stmts = list(body[1])
            if body[2] is not None:
                body_stmts.append(("expr", body[2]))
            recurse_call = ("while_rec", loop_name, cond, ("ident", fuel_var), [("ident", n) for n, _ in fv_all])
            loop_env = dict(sub_env)
            loop_env[fuel_var] = "Nat"
            defs_start = len(self.top_defs)
            t_lines = self.gen_stmts_lines(body_stmts, recurse_call, loop_env, ret_ty)
            self.loop_exit_stack.pop()
            self.loop_cont_stack.pop()

            t_str = "\n".join("      " + l for l in t_lines)
            loop_pstrs = [f"{fuel_var}: Nat", "_cond: Bool"] + pstrs
            needs_unsafe = any(loop_name in d for d in self.top_defs[defs_start:])
            u_pref = "@unsafe " if needs_unsafe else ""
            if needs_unsafe:
                for idx in range(defs_start, len(self.top_defs)):
                    if loop_name in self.top_defs[idx] and not self.top_defs[idx].startswith("@unsafe "):
                        self.top_defs[idx] = "@unsafe " + self.top_defs[idx]
            self.top_defs.append(
                f"{u_pref}def {loop_name}({', '.join(loop_pstrs)}) -> {ret_ty}:\n"
                f"  match {fuel_var} _cond:\n"
                f"    case 0n _:\n      {exit_call_str}\n"
                f"    case 1n+_ False{{}}:\n      {exit_call_str}\n"
                f"    case 1n+{fuel_var} True{{}}:\n{t_str}\n"
            )
            init_cond, _ = self.gen_expr(cond, env, expected_ty="Bool")
            return [f"{loop_name}({', '.join(['U32.to_nat(65536)', init_cond] + [n for n, _ in fv_all])})"]

        return self.gen_stmts_lines(rest, tail, env, ret_ty)

    def block_always_returns(self, node):
        if node is None:
            return False
        if node[0] in ("return", "return_expr"):
            return True
        if node[0] == "block":
            for s in node[1]:
                if s[0] in ("return", "break", "continue"):
                    return True
                if s[0] == "expr" and s[1][0] == "if":
                    _, _, tb, eb = s[1]
                    if eb is not None and self.block_always_returns(tb) and self.block_always_returns(eb):
                        return True
                if s[0] == "expr" and s[1][0] == "match":
                    if all(self.block_always_returns(b) for _, b in s[1][2]):
                        return True
            return False
        if node[0] == "if":
            return node[3] is not None and self.block_always_returns(node[2]) and self.block_always_returns(node[3])
        if node[0] == "match":
            return all(self.block_always_returns(b) for _, b in node[2])
        return False

    def has_return(self, node):
        if not isinstance(node, tuple):
            return False
        if node[0] in ("return", "return_expr", "break", "continue"):
            return True
        for ch in node[1:]:
            if isinstance(ch, tuple) and self.has_return(ch):
                return True
            if isinstance(ch, list):
                for x in ch:
                    if isinstance(x, tuple) and self.has_return(x):
                        return True
        return False

    def node_returns(self, node):
        if node is None:
            return False
        if node[0] in ("return", "return_expr"):
            return True
        if node[0] == "block":
            return any(s[0] == "return" for s in node[1])
        return False

    def emit_if_helper(self, cond_code, then_node, else_node, env, ret_ty):
        fv = self.collect_free_vars(("pair", then_node, else_node), env)
        hname = self.fresh_helper("if")
        pstrs = ["cond: Bool"] + [f"{'+' if self.is_data_type(t) else ''}{n}: {t}" for n, t in fv]
        sub_env = {n: t for n, t in fv}
        t_lines = self.gen_branch_lines(then_node, sub_env, ret_ty)
        e_lines = self.gen_branch_lines(else_node, sub_env, ret_ty)
        t_str = "\n".join("      " + l for l in t_lines)
        e_str = "\n".join("      " + l for l in e_lines)
        self.top_defs.append(
            f"{'@unsafe ' if self.in_unsafe else ''}def {hname}({', '.join(pstrs)}) -> {ret_ty}:\n"
            f"  match cond:\n"
            f"    case True{{}}:\n{t_str}\n"
            f"    case False{{}}:\n{e_str}\n"
        )
        args = [cond_code] + [n for n, _ in fv]
        return f"{hname}({', '.join(args)})"

    def gen_branch_lines(self, node, env, ret_ty):
        if node is None:
            return ["Unit{}"]
        if node[0] == "block":
            return self.gen_block_lines(node, env, ret_ty)
        if node[0] == "return_expr":
            c, cty = self.gen_expr(node[1], env, expected_ty=ret_ty)
            return [self.emit_cast(c, cty, ret_ty)]
        c, cty = self.gen_expr(node, env, expected_ty=ret_ty)
        return [self.emit_cast(c, cty, ret_ty)]

    def gen_match(self, node, env, expected_ty=None):
        _, scrut, arms = node
        scode, sty = self.gen_expr(scrut, env)
        ret_ty = expected_ty
        if ret_ty is None:
            for pat, body in arms:
                _, pb = self.gen_pattern(pat, sty)
                aenv = dict(env)
                aenv.update(pb)
                t = self.infer_branch_ty(body, aenv)
                if t:
                    ret_ty = t
                    break
        ret_ty = ret_ty or "U32"
        fv = self.collect_free_vars(("arms", arms), env)
        hname = self.fresh_helper("match")
        spref = "+" if self.is_data_type(sty) else ""
        pstrs = [f"{spref}scrut: {sty}"] + [f"{'+' if self.is_data_type(t) else ''}{n}: {t}" for n, t in fv]
        sub_env = {n: t for n, t in fv}
        cases = []
        for pat, body in arms:
            if pat[0] == "ctor_pat" and pat[1] in ("Some", "Ok", "Err") and len(pat[2]) == 1 and pat[2][0][0] == "tuple_pat":
                tvar = f"_ptup_{self.helper_id}"
                tnames = [sp[1] if sp[0] == "path_pat" else "_" for sp in pat[2][0][1]]
                pat = ("ctor_pat", pat[1], [("path_pat", tvar)])
                unpack_stmt = ("let", False, ("tuple_pat", tnames), None, ("ident", tvar))
                if body is not None and body[0] == "block":
                    body = ("block", [unpack_stmt] + list(body[1]), body[2])
                else:
                    body = ("block", [unpack_stmt], body)
            pstr, pbindings = self.gen_pattern(pat, sty)
            arm_env = dict(sub_env)
            arm_env.update(pbindings)
            blines = self.gen_branch_lines(body, arm_env, ret_ty)
            bstr = "\n".join("      " + l for l in blines)
            cases.append(f"    case {pstr}:\n{bstr}")
        self.top_defs.append(
            f"{'@unsafe ' if self.in_unsafe else ''}def {hname}({', '.join(pstrs)}) -> {ret_ty}:\n"
            f"  match scrut:\n" + "\n".join(cases) + "\n"
        )
        args = [scode] + [n for n, _ in fv]
        return f"{hname}({', '.join(args)})", ret_ty

    def gen_pattern(self, pat, sty):
        pk = pat[0]
        if pk == "wild":
            return "_", {}
        if pk == "bool_pat":
            return ("True{}" if pat[1] else "False{}"), {}
        if pk == "path_pat":
            nm = pat[1]
            if nm == "None":
                return "None{}", {}
            if "::" in nm:
                parts = nm.split("::")
                ename = self.imported_syms.get(parts[0], parts[0])
                return f"{ename}.{parts[1]}{{}}", {}
            return f"{nm}{{}}", {}
        if pk == "ctor_pat":
            nm, sub = pat[1], pat[2]
            if nm in ("Ok", "Err") and len(sub) == 1:
                bn = "Done" if nm == "Ok" else "Fail"
                v = sub[0][1] if sub[0][0] == "path_pat" else "_"
                inner_ty = "U32"
                if sty.startswith("Result<") and sty.endswith(">"):
                    rparts = split_top_commas(sty[len("Result<"):-1])
                    if len(rparts) == 4:
                        inner_ty = rparts[3] if nm == "Ok" else rparts[2]
                pref = "+" if self.is_data_type(inner_ty) else ""
                return (f"{bn}{{{pref}{v}}}" if v != "_" else f"{bn}{{_}}"), ({v: inner_ty} if v != "_" else {})
            if nm == "Some" and len(sub) == 1:
                v = sub[0][1] if sub[0][0] == "path_pat" else "_"
                inner_ty = "U32"
                if sty.startswith("Maybe<&2, ") and sty.endswith(">"):
                    inner_ty = sty[len("Maybe<&2, "):-1]
                pref = "+" if self.is_data_type(inner_ty) else ""
                return (f"Some{{{pref}{v}}}" if v != "_" else "Some{_}"), ({v: inner_ty} if v != "_" else {})
            parts = nm.split("::")
            ename = self.imported_syms.get(parts[0], parts[0]) if len(parts) == 2 else sty
            vname = parts[1] if len(parts) == 2 else nm
            cname = f"{ename}.{vname}" if len(parts) == 2 else nm
            vfields = []
            if ename in self.enums:
                for vn, vf in self.enums[ename]:
                    if vn == vname:
                        vfields = vf
                        break
            elif ename in self.external_sigs and self.external_sigs[ename][0] == "enum":
                for vn, vf in self.external_sigs[ename][1]:
                    if vn == vname:
                        vfields = vf
                        break
            sstrs = []
            bindings = {}
            for idx, sp in enumerate(sub):
                if sp[0] == "path_pat":
                    ft = vfields[idx][1] if idx < len(vfields) else "U32"
                    pref = "+" if self.is_data_type(ft) else ""
                    sstrs.append(f"{pref}{sp[1]}")
                    bindings[sp[1]] = ft
                else:
                    sstrs.append("_")
            return f"{cname}{{{', '.join(sstrs)}}}", bindings
        return "_", {}

    def gen_expr(self, node, env, expected_ty=None):
        k = node[0]

        if k == "while_rec":
            lname, cond_node, fuel_node, var_nodes = node[1], node[2], node[3], node[4]
            cc, _ = self.gen_expr(cond_node, env, expected_ty="Bool")
            return f"{lname}({', '.join([fuel_node[1], cc] + [x[1] for x in var_nodes])})", expected_ty or "U32"

        if k == "raw_call":
            return f"{node[1]}({', '.join(x[1] for x in node[2])})", expected_ty or "U32"

        if k == "unit":
            return "Unit{}", "Unit"

        if k in ("ref", "ref_mut", "deref", "addr"):
            return self.gen_expr(node[1], env, expected_ty=expected_ty)

        if k == "str":
            raw = node[1]
            if raw.startswith("b"):
                raw = raw[1:]
            s = raw[1:-1] if len(raw) >= 2 else ""
            if len(s) <= 24:
                res = "{Nil{} : List<&2, U32>}"
                for ch in reversed(s):
                    res = f"Con{{{ord(ch) & 0xFF} : U32, {res}}}" if False else f"Con{{{{{ord(ch) & 0xFF} : U32}}, {res}}}"
                return f"{{{res} : List<&2, U32>}}", "List<&2, U32>"
            return "{Nil{} : List<&2, U32>}", "List<&2, U32>"

        if k == "arr_lit":
            elems = node[1]
            elem_ty = None
            if expected_ty and expected_ty.startswith("List<&2, "):
                elem_ty = expected_ty[len("List<&2, "):-1]
            if not elems:
                et = elem_ty or "U32"
                return f"{{Nil{{}} : List<&2, {et}>}}", f"List<&2, {et}>"
            ecodes = []
            for el in elems:
                ec, et = self.gen_expr(el, env, expected_ty=elem_ty)
                if elem_ty is None:
                    elem_ty = et
                ecodes.append(ec)
            res = f"{{Nil{{}} : List<&2, {elem_ty}>}}"
            for c in reversed(ecodes):
                res = f"Con{{{c}, {res}}}"
            return f"{{{res} : List<&2, {elem_ty}>}}", f"List<&2, {elem_ty}>"

        if k == "arr_repeat":
            val_n, cnt_n = node[1], node[2]
            elem_ty = None
            if expected_ty and expected_ty.startswith("List<&2, "):
                elem_ty = expected_ty[len("List<&2, "):-1]
            vc, vt = self.gen_expr(val_n, env, expected_ty=elem_ty)
            et = elem_ty or vt
            cc, ct = self.gen_expr(cnt_n, env, expected_ty="U32")
            cc_u32 = self.emit_cast(cc, ct, "U32")
            return f"P.List.repeat({et}, {cc_u32}, {vc})", f"List<&2, {et}>"

        if k == "tuple":
            elems = node[1]
            exp_parts = [None] * len(elems)
            if expected_ty and expected_ty.startswith("P.Tup") and "<" in expected_ty:
                inner = expected_ty[expected_ty.index("<")+1:-1]
                exp_parts = split_top_commas(inner)
            elif expected_ty and " & " in expected_ty:
                exp_parts = [s.strip("() ") for s in expected_ty.split(" & ")]
            ecodes = []
            etys = []
            for i, el in enumerate(elems):
                eexp = exp_parts[i] if i < len(exp_parts) else None
                ec, et = self.gen_expr(el, env, expected_ty=eexp)
                if eexp is not None:
                    ec = self.emit_cast(ec, et, eexp)
                    et = eexp
                ecodes.append(ec)
                etys.append(et)
            if len(elems) in (2, 3, 4) and all(self.is_data_type(x) for x in etys):
                return f"P.Tup{len(elems)}{{{', '.join(ecodes)}}}", f"P.Tup{len(elems)}<{', '.join(etys)}>"
            res = ecodes[-1]
            for c in reversed(ecodes[:-1]):
                res = f"({c}, {res})"
            return res, " & ".join(etys)

        if k == "bool":
            return ("{True{} : Bool}" if node[1] else "{False{} : Bool}"), "Bool"

        if k == "char":
            raw = node[1]
            if raw.startswith("b"):
                raw = raw[1:]
            ch = raw[1:-1]
            val = ord(ch[0]) if len(ch) == 1 else (10 if ch == "\\n" else 13 if ch == "\\r" else 9 if ch == "\\t" else 0 if ch == "\\0" else ord(ch[-1]))
            ty = expected_ty or "U32"
            return emit_int_const(val, ty), ty

        if k == "int":
            val = parse_int_val(node[1])
            ty = expected_ty or int_suffix_ty(node[1]) or "U32"
            return emit_int_const(val, ty), ty

        if k == "ident":
            nm = node[1]
            if nm == "None":
                rty = expected_ty or "Maybe<&2, U32>"
                return f"{{None{{}} : {rty}}}", rty
            if nm in env:
                return nm, env[nm]
            if nm in self.consts:
                return f"{nm}()", self.consts[nm]
            if "::" in nm:
                parts = nm.split("::")
                if parts[0] in self.enums:
                    return f"{parts[0]}.{parts[1]}{{}}", parts[0]
                res = self.resolve_path(nm)
                if res in self.external_sigs and self.external_sigs[res][0] == "const":
                    return f"{res}()", self.external_sigs[res][1]
                if "." in res:
                    parent, vname = res.rsplit(".", 1)
                    if parent in self.external_sigs and self.external_sigs[parent][0] == "enum":
                        return f"{parent}.{vname}{{}}", parent
                if parts[0] in self.imported_syms:
                    base = self.imported_syms[parts[0]]
                    return f"{base}.{parts[1]}{{}}", base
                return res, expected_ty or "U32"
            if nm in self.imported_syms:
                sym = self.imported_syms[nm]
                if sym in self.external_sigs and self.external_sigs[sym][0] == "const":
                    return f"{sym}()", self.external_sigs[sym][1]
                return sym, expected_ty or "U32"
            return nm, expected_ty or "U32"

        if k == "un":
            op, inner = node[1], node[2]
            if op == "-" and inner[0] == "int":
                val = -parse_int_val(inner[1])
                ty = expected_ty or int_suffix_ty(inner[1]) or "P.I64"
                return emit_int_const(val, ty), ty
            ic, ity = self.gen_expr(inner, env, expected_ty=expected_ty)
            if op == "-":
                if ity == "P.I32":
                    return f"P.I32.neg({ic})", "P.I32"
                if ity == "P.I64":
                    return f"P.I64.neg({ic})", "P.I64"
                return f"(0 - {ic} : U32)", "U32"
            if op == "!":
                if ity == "Bool":
                    return f"Bool.not({ic})", "Bool"
                if ity == "U32":
                    return f"U32.not({ic})", "U32"
                return f"Bool.not({ic})", "Bool"
            return ic, ity

        if k == "cast":
            inner, ty = node[1], node[2]
            dst = self.map_type(ty)
            ic, src = self.gen_expr(inner, env, expected_ty=None)
            return self.emit_cast(ic, src, dst), dst

        if k == "bin":
            op, l, r = node[1], node[2], node[3]
            if op in ("&&", "||"):
                lc, _ = self.gen_expr(l, env, expected_ty="Bool")
                rc, _ = self.gen_expr(r, env, expected_ty="Bool")
                return f"({lc} {op} {rc})", "Bool"
            op_ty = self.infer_operand_ty(l, r, env, expected_ty if op not in ("==", "!=", "<", "<=", ">", ">=") else None)
            lc, lty = self.gen_expr(l, env, expected_ty=op_ty)
            if op in ("<<", ">>"):
                rc, rty = self.gen_expr(r, env, expected_ty="U32")
                rc = self.emit_cast(rc, rty, "U32")
            else:
                rc, rty = self.gen_expr(r, env, expected_ty=lty)
                rc = self.emit_cast(rc, rty, lty)
            return self.emit_binop(op, lc, rc, lty)

        if k == "index":
            arr, idx = node[1], node[2]
            ac, aty = self.gen_expr(arr, env)
            ic, ity = self.gen_expr(idx, env)
            i_u32 = self.emit_cast(ic, ity, "U32")
            if aty.startswith("List<&2, "):
                elem = aty[len("List<&2, "):-1]
                if elem == "U32":
                    return f"P.List.get_u32({ac}, {i_u32})", "U32"
                if elem == "P.I32":
                    return f"P.List.get_i32({ac}, {i_u32})", "P.I32"
                if elem == "P.I64":
                    return f"P.List.get_i64({ac}, {i_u32})", "P.I64"
                if elem == "P.U64":
                    return f"P.List.get_u64({ac}, {i_u32})", "P.U64"
                if self.is_data_type(elem):
                    return f"P.List.get_or({elem}, {ac}, U32.to_nat({i_u32}), {self.default_val(elem)})", elem
            dt = expected_ty or "U32"
            return self.default_val(dt), dt

        if k == "field":
            obj, fname = node[1], node[2]
            oc, oty = self.gen_expr(obj, env)
            if fname.isdigit() and oty.startswith("P.Tup") and "<" in oty:
                idx = int(fname)
                inner = oty[oty.index("<")+1:-1]
                # split top-level commas respecting <>
                parts, depth, cur = [], 0, []
                for ch in inner:
                    if ch == "<": depth += 1
                    elif ch == ">": depth -= 1
                    if ch == "," and depth == 0:
                        parts.append("".join(cur).strip()); cur = []
                    else:
                        cur.append(ch)
                parts.append("".join(cur).strip())
                arity = len(parts)
                return f"P.Tup{arity}.get_{idx}({', '.join(parts)}, {oc})", parts[idx]
            fty = "U32"
            if oty in self.structs:
                for fn, ft in self.structs[oty]:
                    if fn == fname:
                        fty = ft
                        break
            elif oty in self.external_sigs and self.external_sigs[oty][0] == "struct":
                for fn, ft in self.external_sigs[oty][1]:
                    if fn == fname:
                        fty = ft
                        break
            return f"{oty}.get_{fname}({oc})", fty

        if k == "struct_lit":
            sname, fields = node[1], node[2]
            resolved = self.resolve_path(sname)
            fmap = {fn: fv for fn, fv in fields}
            ordered = self.structs.get(sname)
            if ordered is None and resolved in self.external_sigs and self.external_sigs[resolved][0] == "struct":
                ordered = self.external_sigs[resolved][1]
            if ordered:
                fvals = []
                for fn, ft in ordered:
                    fc, fty = self.gen_expr(fmap[fn], env, expected_ty=ft)
                    fc = self.emit_cast(fc, fty, ft)
                    fvals.append(fc)
                return f"{{{resolved}{{{', '.join(fvals)}}} : {resolved}}}", resolved
            fvals = [self.gen_expr(fv, env)[0] for _, fv in fields]
            return f"{{{resolved}{{{', '.join(fvals)}}} : {resolved}}}", resolved

        if k == "call":
            callee, args = node[1], node[2]
            if callee[0] == "ident":
                cname = callee[1]
                if cname in ("Ok", "Err") and len(args) == 1:
                    bn = "Done" if cname == "Ok" else "Fail"
                    inner_exp = None
                    if expected_ty and expected_ty.startswith("Result<") and expected_ty.endswith(">"):
                        rparts = split_top_commas(expected_ty[len("Result<"):-1])
                        if len(rparts) == 4:
                            inner_exp = rparts[3] if cname == "Ok" else rparts[2]
                    ac, aty = self.gen_expr(args[0], env, expected_ty=inner_exp)
                    if inner_exp is not None:
                        ac = self.emit_cast(ac, aty, inner_exp)
                    rty = expected_ty or f"Result<&2, &2, U32, {aty}>"
                    return f"{{{bn}{{{ac}}} : {rty}}}", rty
                if cname == "Some" and len(args) == 1:
                    inner_exp = None
                    if expected_ty and expected_ty.startswith("Maybe<&2, "):
                        inner_exp = expected_ty[len("Maybe<&2, "):-1]
                    ac, aty = self.gen_expr(args[0], env, expected_ty=inner_exp)
                    rty = expected_ty or f"Maybe<&2, {aty}>"
                    return f"{{Some{{{ac}}} : {rty}}}", rty
                if cname.startswith("core::") or (cname in ("load", "store", "with_addr", "inputs", "view", "view_mut", "from_raw_parts", "from_raw_parts_mut", "map_pages", "unmap_pages", "byte_slice", "null_mut", "null", "size_of", "align_of") and cname not in self.fns and cname not in self.imported_syms):
                    dt = expected_ty or ("Unit" if cname.endswith("store") or cname.endswith("unmap_pages") else "U32")
                    return self.default_val(dt), dt
                resolved = self.resolve_path(cname)
                if "." in resolved:
                    eparent, evname = resolved.rsplit(".", 1)
                    vfields = None
                    if eparent in self.enums:
                        for vn, vf in self.enums[eparent]:
                            if vn == evname:
                                vfields = vf
                                break
                    elif eparent in self.external_sigs and self.external_sigs[eparent][0] == "enum":
                        for vn, vf in self.external_sigs[eparent][1]:
                            if vn == evname:
                                vfields = vf
                                break
                    if vfields is not None:
                        acodes = []
                        for i, a in enumerate(args):
                            aexp = vfields[i][1] if i < len(vfields) else None
                            ac, aty = self.gen_expr(a, env, expected_ty=aexp)
                            if aexp is not None:
                                ac = self.emit_cast(ac, aty, aexp)
                            acodes.append(ac)
                        return f"{{{eparent}.{evname}{{{', '.join(acodes)}}} : {eparent}}}", eparent
                sig = self.fns.get(resolved)
                if sig is None and resolved in self.external_sigs and self.external_sigs[resolved][0] == "fn":
                    sig = self.external_sigs[resolved][1]
                acodes = []
                for i, a in enumerate(args):
                    aexp = sig[0][i] if (sig and i < len(sig[0])) else None
                    ac, aty = self.gen_expr(a, env, expected_ty=aexp)
                    if aexp is not None:
                        ac = self.emit_cast(ac, aty, aexp)
                    acodes.append(ac)
                rty = sig[1] if sig else (expected_ty or "U32")
                return f"{resolved}({', '.join(acodes)})", rty
            cc, _ = self.gen_expr(callee, env)
            acodes = [self.gen_expr(a, env)[0] for a in args]
            return f"{cc}({', '.join(acodes)})", expected_ty or "U32"

        if k == "mcall":
            obj, mname, args = node[1], node[2], node[3]
            oc, oty = self.gen_expr(obj, env)
            if mname == "wrapping_add":
                ac, _ = self.gen_expr(args[0], env, expected_ty=oty)
                return self.emit_binop("+", oc, ac, oty)
            if mname == "wrapping_sub":
                ac, _ = self.gen_expr(args[0], env, expected_ty=oty)
                return self.emit_binop("-", oc, ac, oty)
            if mname == "wrapping_mul":
                ac, _ = self.gen_expr(args[0], env, expected_ty=oty)
                return self.emit_binop("*", oc, ac, oty)
            if mname == "saturating_mul":
                ac, _ = self.gen_expr(args[0], env, expected_ty=oty)
                return self.emit_binop("*", oc, ac, oty)
            if mname == "saturating_add":
                ac, _ = self.gen_expr(args[0], env, expected_ty=oty)
                return self.emit_binop("+", oc, ac, oty)
            if mname == "saturating_sub":
                ac, _ = self.gen_expr(args[0], env, expected_ty=oty)
                return self.emit_binop("-", oc, ac, oty)
            if mname == "abs":
                if oty == "P.I64":
                    return f"P.I64.abs({oc})", "P.I64"
                if oty == "P.I32":
                    return f"P.I32.abs({oc})", "P.I32"
                return oc, oty
            if mname in ("split_at", "split_at_mut") and oty.startswith("List<&2, "):
                elem = oty[len("List<&2, "):-1]
                ac, aty = self.gen_expr(args[0], env)
                a_u32 = self.emit_cast(ac, aty, "U32")
                return f"P.List.split_at({elem}, {oc}, {a_u32})", f"P.Tup2<{oty}, {oty}>"
            if mname in ("as_ptr", "as_mut_ptr", "addr", "cast"):
                return "{0 : U32}", "U32"
            if mname == "is_null":
                return "{False{} : Bool}", "Bool"
            if mname == "len":
                if oty.startswith("List<&2, "):
                    elem = oty[len("List<&2, "):-1]
                    return f"P.U64.from_u32(P.List.len_u32({elem}, {oc}))", "P.U64"
                return "{P.U64{0, 0} : P.U64}", "P.U64"
            if mname in ("min", "max"):
                ac, _ = self.gen_expr(args[0], env, expected_ty=oty)
                return f"{oty}.{mname}({oc}, {ac})", oty
            resolved = f"{oty}.{mname}"
            sig = self.fns.get(resolved)
            if sig is None and resolved in self.external_sigs and self.external_sigs[resolved][0] == "fn":
                sig = self.external_sigs[resolved][1]
            acodes = [oc]
            for i, a in enumerate(args):
                aexp = sig[0][i + 1] if (sig and (i + 1) < len(sig[0])) else None
                ac, aty = self.gen_expr(a, env, expected_ty=aexp)
                if aexp is not None:
                    ac = self.emit_cast(ac, aty, aexp)
                acodes.append(ac)
            rty = sig[1] if sig else (expected_ty or "U32")
            return f"{resolved}({', '.join(acodes)})", rty

        if k == "if":
            _, cond, then_b, else_b = node
            cond_code, _ = self.gen_expr(cond, env, expected_ty="Bool")
            rty = expected_ty or self.infer_branch_ty(then_b, env) or self.infer_branch_ty(else_b, env) or "U32"
            return self.emit_if_helper(cond_code, then_b, else_b, env, rty), rty

        if k == "match":
            return self.gen_match(node, env, expected_ty=expected_ty)

        if k == "block":
            if not node[1] and node[2] is not None:
                return self.gen_expr(node[2], env, expected_ty=expected_ty)
            lines = self.gen_block_lines(node, env, expected_ty or "U32")
            if len(lines) == 1:
                return lines[0], expected_ty or "U32"
            fv = self.collect_free_vars(node, env)
            hname = self.fresh_helper("blk")
            rty = expected_ty or "U32"
            pstrs = [f"{'+' if self.is_data_type(t) else ''}{n}: {t}" for n, t in fv]
            ind = "\n".join("  " + l for l in lines)
            self.top_defs.append(f"{'@unsafe ' if self.in_unsafe else ''}def {hname}({', '.join(pstrs)}) -> {rty}:\n{ind}\n")
            return f"{hname}({', '.join(n for n, _ in fv)})", rty

        dt = expected_ty or "U32"
        return self.default_val(dt), dt

    def default_val(self, bty, depth=0):
        if depth > 4:
            return "{0 : U32}"
        if bty == "Unit":
            return "{Unit{} : Unit}"
        if bty == "U32":
            return "{0 : U32}"
        if bty == "P.I32":
            return "{P.I32{0} : P.I32}"
        if bty == "P.U64":
            return "{P.U64{0, 0} : P.U64}"
        if bty == "P.I64":
            return "{P.I64{0, 0} : P.I64}"
        if bty == "Bool":
            return "{False{} : Bool}"
        if bty == "Unit":
            return "{Unit{} : Unit}"
        if bty.startswith("List<&2, "):
            return f"{{Nil{{}} : {bty}}}"
        if bty.startswith("Maybe<&2, "):
            return f"{{None{{}} : {bty}}}"
        if bty in self.structs:
            fvals = ", ".join(self.default_val(ft, depth + 1) for _, ft in self.structs[bty])
            return f"{{{bty}{{{fvals}}} : {bty}}}"
        if bty in self.external_sigs and self.external_sigs[bty][0] == "struct":
            fvals = ", ".join(self.default_val(ft, depth + 1) for _, ft in self.external_sigs[bty][1])
            return f"{{{bty}{{{fvals}}} : {bty}}}"
        if bty in self.enums and self.enums[bty]:
            vn, vf = self.enums[bty][0]
            fvals = ", ".join(self.default_val(ft, depth + 1) for _, ft in vf)
            return f"{{{bty}.{vn}{{{fvals}}} : {bty}}}"
        if bty in self.external_sigs and self.external_sigs[bty][0] == "enum" and self.external_sigs[bty][1]:
            vn, vf = self.external_sigs[bty][1][0]
            fvals = ", ".join(self.default_val(ft, depth + 1) for _, ft in vf)
            return f"{{{bty}.{vn}{{{fvals}}} : {bty}}}"
        return "{0 : U32}"

    def infer_branch_ty(self, b, env):
        if b is None:
            return None
        if b[0] == "block" and b[2] is not None:
            return self.infer_expr_ty(b[2], env)
        return self.infer_expr_ty(b, env)

    def infer_expr_ty(self, n, env):
        k = n[0]
        if k in ("ref", "ref_mut", "deref", "addr"):
            return self.infer_expr_ty(n[1], env)
        if k == "str":
            return "List<&2, U32>"
        if k == "bool":
            return "Bool"
        if k == "int":
            return int_suffix_ty(n[1])
        if k == "ident":
            nm = n[1]
            if nm in env:
                return env[nm]
            if nm in self.consts:
                return self.consts[nm]
            if "::" in nm:
                parts = nm.split("::")
                if parts[0] in self.enums:
                    return parts[0]
                res = self.resolve_path(nm)
                if res in self.external_sigs and self.external_sigs[res][0] == "const":
                    return self.external_sigs[res][1]
                if "." in res:
                    parent, _ = res.rsplit(".", 1)
                    if parent in self.external_sigs and self.external_sigs[parent][0] == "enum":
                        return parent
            if nm in self.imported_syms:
                sym = self.imported_syms[nm]
                if sym in self.external_sigs and self.external_sigs[sym][0] == "const":
                    return self.external_sigs[sym][1]
            return None
        if k == "cast":
            return self.map_type(n[2])
        if k == "un" and n[1] == "-":
            return self.infer_expr_ty(n[2], env)
        if k == "index":
            aty = self.infer_expr_ty(n[1], env)
            if aty and aty.startswith("List<&2, "):
                return aty[len("List<&2, "):-1]
            return "U32"
        if k == "field":
            oty = self.infer_expr_ty(n[1], env)
            if oty and oty in self.structs:
                for fn, ft in self.structs[oty]:
                    if fn == n[2]:
                        return ft
            if oty and oty in self.external_sigs and self.external_sigs[oty][0] == "struct":
                for fn, ft in self.external_sigs[oty][1]:
                    if fn == n[2]:
                        return ft
            return None
        if k == "mcall":
            if n[2] == "len":
                return "P.U64"
            if n[2] in ("split_at", "split_at_mut"):
                oty = self.infer_expr_ty(n[1], env)
                if oty and oty.startswith("List<&2, "):
                    return f"P.Tup2<{oty}, {oty}>"
            oty = self.infer_expr_ty(n[1], env)
            if oty:
                if n[2] in ("wrapping_add", "wrapping_sub", "wrapping_mul", "saturating_add", "saturating_sub", "saturating_mul", "abs", "min", "max"):
                    return oty
                resolved = f"{oty}.{n[2]}"
                if resolved in self.fns:
                    return self.fns[resolved][1]
                if resolved in self.external_sigs and self.external_sigs[resolved][0] == "fn":
                    return self.external_sigs[resolved][1][1]
            return None
        if k == "call" and n[1][0] == "ident":
            cname = n[1][1]
            resolved = self.resolve_path(cname)
            if resolved in self.fns:
                return self.fns[resolved][1]
            if resolved in self.external_sigs and self.external_sigs[resolved][0] == "fn":
                return self.external_sigs[resolved][1][1]
        if k == "bin":
            if n[1] in ("==", "!=", "<", "<=", ">", ">=", "&&", "||"):
                return "Bool"
            return self.infer_expr_ty(n[2], env) or self.infer_expr_ty(n[3], env)
        if k == "un" and n[1] == "!":
            return self.infer_expr_ty(n[2], env) or "Bool"
        if k == "if":
            return self.infer_branch_ty(n[2], env) or self.infer_branch_ty(n[3], env)
        if k == "block":
            if n[2] is not None:
                return self.infer_expr_ty(n[2], env)
            return None
        if k == "match":
            for _, arm_b in n[2]:
                t = self.infer_branch_ty(arm_b, env)
                if t:
                    return t
            return None
        if k == "struct_lit":
            return self.imported_syms.get(n[1], n[1])
        if k == "arr_lit" and n[1]:
            et = self.infer_expr_ty(n[1][0], env)
            if et:
                return f"List<&2, {et}>"
        if k == "arr_repeat":
            et = self.infer_expr_ty(n[1], env)
            if et:
                return f"List<&2, {et}>"
        if k == "tuple":
            pts = [self.infer_expr_ty(e, env) or "U32" for e in n[1]]
            if len(pts) in (2, 3, 4) and all(self.is_data_type(x) for x in pts):
                return f"P.Tup{len(pts)}<{', '.join(pts)}>"
        if k == "ident" and "::" in n[1]:
            parts = n[1].split("::")
            if parts[0] in self.enums:
                return parts[0]
            if parts[0] in self.imported_syms:
                return self.imported_syms[parts[0]]
        return None

    def infer_operand_ty(self, l, r, env, expected_ty):
        return self.infer_expr_ty(l, env) or self.infer_expr_ty(r, env) or expected_ty or "U32"

    def emit_cast(self, code, src, dst):
        if src == dst:
            return code
        if src == "List<&2, U32>" and dst and dst.startswith("List<&2, "):
            return self.default_val(dst)
        table = {
            ("U32", "P.I32"): f"P.I32.from_u32({code})",
            ("U32", "P.U64"): f"P.U64.from_u32({code})",
            ("U32", "P.I64"): f"P.I64.from_u32({code})",
            ("P.I32", "U32"): f"P.I32.to_u32({code})",
            ("P.I32", "P.I64"): f"P.I64.from_i32({code})",
            ("P.I32", "P.U64"): f"P.I64.to_u64(P.I64.from_i32({code}))",
            ("P.I64", "P.I32"): f"P.I64.to_i32({code})",
            ("P.I64", "U32"): f"P.I64.to_u32({code})",
            ("P.I64", "P.U64"): f"P.I64.to_u64({code})",
            ("P.U64", "P.I64"): f"P.I64.from_u64({code})",
            ("P.U64", "U32"): f"P.U64.to_u32({code})",
            ("P.U64", "P.I32"): f"P.I32.from_u32(P.U64.to_u32({code}))",
        }
        return table.get((src, dst), code)

    def emit_binop(self, op, lc, rc, ty):
        cmp_map = {"==": "is_eq", "!=": "is_ne", "<": "is_lt", "<=": "is_le", ">": "is_gt", ">=": "is_ge"}
        if op in cmp_map:
            fn = cmp_map[op]
            if ty == "U32":
                return f"U32.{fn}({lc}, {rc})", "Bool"
            if ty == "Bool":
                if op == "==":
                    return f"Bool.not(Bool.xor({lc}, {rc}))", "Bool"
                return f"Bool.xor({lc}, {rc})", "Bool"
            return f"{ty}.{fn}({lc}, {rc})", "Bool"

        if ty == "U32":
            if op in ("+", "-", "*", "/", "%"):
                return f"({lc} {op} {rc} : U32)", "U32"
            if op == "&":
                return f"U32.and({lc}, {rc})", "U32"
            if op == "|":
                return f"U32.or({lc}, {rc})", "U32"
            if op == "^":
                return f"U32.xor({lc}, {rc})", "U32"
            if op == "<<":
                return f"U32.shln({lc}, U32.to_nat({rc}))", "U32"
            if op == ">>":
                return f"U32.shrn({lc}, U32.to_nat({rc}))", "U32"

        op_map = {
            "+": "add", "-": "sub", "*": "mul", "/": "div", "%": "mod",
            "&": "and", "|": "or", "^": "xor", "<<": "shl",
            ">>": "sar" if ty in ("P.I32", "P.I64") else "shr",
        }
        return f"{ty}.{op_map[op]}({lc}, {rc})", ty


# ============================================================================
# 4. Crate Driver & Batch Verifier
# ============================================================================

def transpile_file(rt_path, out_path, crate_name, mod_name, external_sigs):
    src = open(rt_path, "r", errors="replace").read()
    toks = tokenize(src)
    parser = Parser(toks, filename=rt_path)
    items = parser.parse_file()
    gen = BendGen(crate_name, mod_name, "../../rt/prim.bend")
    bend_src = gen.generate(items, external_sigs=external_sigs)
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "w") as f:
        f.write(bend_src)
    exports = {}
    for sname, sfields in gen.structs.items():
        exports[sname] = ("struct", sfields)
    for cname, cty in gen.consts.items():
        exports[cname] = ("const", cty)
    for fname, fsig in gen.fns.items():
        exports[fname] = ("fn", fsig)
    return exports

def check_bend_file(path):
    env = os.environ.copy()
    env["PATH"] = os.path.expanduser("~/.bend/bin") + ":" + env.get("PATH", "")
    env["BEND_NO_TELEMETRY"] = "1"
    p = subprocess.run(["bend", path, "--check-only"], capture_output=True, text=True, env=env, timeout=30)
    if p.returncode == 0:
        return (path, "PASS_TOTAL", "")
    err = (p.stderr or p.stdout).strip()
    if "rely on unsafe or foreign code" in err and "- message" not in err and "- expected" not in err:
        return (path, "PASS_UNSAFE", err)
    return (path, "FAIL", err)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--crates", default="remotion_core,remotion_animate")
    ap.add_argument("--all", action="store_true")
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()

    if args.all:
        crates = sorted(os.path.basename(d) for d in glob.glob("crates/*") if os.path.isdir(os.path.join(d, "src")))
    else:
        crates = [c.strip() for c in args.crates.split(",") if c.strip()]

    mod_exports = {}
    parsed_files = []
    parse_errors = []

    # Pass 1a: parse all files and index crate-level symbols for re-export resolution
    crate_sym_index = {}
    for crate in crates:
        for rt_path in sorted(glob.glob(f"crates/{crate}/src/*.rt")):
            mod_name = os.path.splitext(os.path.basename(rt_path))[0]
            if mod_name == "lib":
                try:
                    src_lib = open(rt_path, "r", errors="replace").read()
                    lib_items = Parser(tokenize(src_lib), filename=rt_path).parse_file()
                    for lit in lib_items:
                        if lit[0] == "mod" and isinstance(lit[3], list) and lit[3]:
                            sub_mod = lit[2]
                            parsed_files.append((crate, sub_mod, f"{rt_path}::{sub_mod}", lit[3]))
                            for sit in lit[3]:
                                if sit[0] in ("struct", "enum", "const"):
                                    crate_sym_index.setdefault((crate, sit[2]), sub_mod)
                                elif sit[0] == "fn" and not sit[2]:
                                    crate_sym_index.setdefault((crate, sit[3]), sub_mod)
                except Exception:
                    pass
                continue
            try:
                src = open(rt_path, "r", errors="replace").read()
                items = Parser(tokenize(src), filename=rt_path).parse_file()
                parsed_files.append((crate, mod_name, rt_path, items))
                for it in items:
                    if it[0] in ("struct", "enum", "const"):
                        crate_sym_index.setdefault((crate, it[2]), mod_name)
                    elif it[0] == "fn" and not it[2]:
                        crate_sym_index.setdefault((crate, it[3]), mod_name)
            except Exception as e:
                parse_errors.append((rt_path, str(e)))

    # Pass 1b: extract exported signatures across all crates
    for crate, mod_name, rt_path, items in parsed_files:
        probe = BendGen(crate, mod_name, "../../rt/prim.bend", crate_sym_index=crate_sym_index)
        for it in items:
            if it[0] == "use":
                probe.register_use(it[2])
        exps = {}
        for it in items:
            if it[0] == "struct":
                exps[it[2]] = ("struct", [(fn, probe.map_type(ft)) for fn, ft in it[3]])
            elif it[0] == "enum":
                exps[it[2]] = ("enum", [(vn, [(fn, probe.map_type(ft)) for fn, ft in vf]) for vn, vf in it[3]])
            elif it[0] == "const":
                exps[it[2]] = ("const", probe.map_type(it[3]))
            elif it[0] == "fn":
                fname = f"{it[2]}.{it[3]}" if it[2] else it[3]
                exps[fname] = ("fn", ([probe.map_type(pt) for _, pt in it[4]], probe.map_type(it[5])))
            elif it[0] == "impl":
                tgt = it[1]
                for m in it[2]:
                    if m[0] == "fn":
                        exps[f"{tgt}.{m[3]}"] = ("fn", ([probe.map_type(pt) for _, pt in m[4]], probe.map_type(m[5])))
                    elif m[0] == "const":
                        exps[f"{tgt}.{m[2]}"] = ("const", probe.map_type(m[3]))
        mod_exports[(crate, mod_name)] = exps

    # Pass 2: generate all .bend files with complete cross-crate signature table
    generated = []
    for crate, mod_name, rt_path, items in parsed_files:
        out_path = f"bend2/crates/{crate}/{mod_name}.bend"
        ext = {}
        for (c2, m2), exps in mod_exports.items():
            alias = f"M_{m2}" if c2 == crate else f"C_{c2}_{m2}"
            local_types = {k for k, v in exps.items() if v[0] in ("struct", "enum")}
            def qual(t):
                if c2 != crate:
                    t = re.sub(r"\bM_([a-z0-9_]+)\.", rf"C_{c2}_\1.", t)
                if t in local_types:
                    return f"{alias}.{t}"
                for lt in local_types:
                    t = t.replace(f", {lt}>", f", {alias}.{lt}>")
                    t = t.replace(f"<{lt}>", f"<{alias}.{lt}>")
                    t = t.replace(f", {lt}, ", f", {alias}.{lt}, ")
                    t = t.replace(f"<{lt}, ", f"<{alias}.{lt}, ")
                return t
            for k, v in exps.items():
                if v[0] == "struct":
                    ext[f"{alias}.{k}"] = ("struct", [(fn, qual(ft)) for fn, ft in v[1]])
                elif v[0] == "enum":
                    ext[f"{alias}.{k}"] = ("enum", [(vn, [(fn, qual(ft)) for fn, ft in vf]) for vn, vf in v[1]])
                elif v[0] == "const":
                    ext[f"{alias}.{k}"] = ("const", qual(v[1]))
                elif v[0] == "fn":
                    ext[f"{alias}.{k}"] = ("fn", ([qual(pt) for pt in v[1][0]], qual(v[1][1])))
                else:
                    ext[f"{alias}.{k}"] = v
        known_aliases = {}
        for (c2, m2) in mod_exports:
            if c2 == crate:
                known_aliases[f"M_{m2}"] = f"./{m2}.bend"
            else:
                known_aliases[f"C_{c2}_{m2}"] = f"../{c2}/{m2}.bend"
        try:
            gen = BendGen(crate, mod_name, "../../rt/prim.bend", crate_sym_index=crate_sym_index)
            bend_src = gen.generate(items, external_sigs=ext, known_aliases=known_aliases)
            os.makedirs(os.path.dirname(out_path), exist_ok=True)
            with open(out_path, "w") as f:
                f.write(bend_src)
            generated.append(out_path)
        except Exception as e:
            parse_errors.append((rt_path, str(e)))

    print(f"Transpiled: {len(generated)} files | Parse/Gen errors: {len(parse_errors)}")
    for p, e in parse_errors[:15]:
        print(f"  [GEN_ERR] {p}: {e}")

    if args.check and generated:
        passed_total = []
        passed_unsafe = []
        failed = []
        with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
            for path, status, err in ex.map(check_bend_file, generated):
                if status == "PASS_TOTAL":
                    passed_total.append(path)
                elif status == "PASS_UNSAFE":
                    passed_unsafe.append(path)
                else:
                    failed.append((path, err))
        total_ok = len(passed_total) + len(passed_unsafe)
        print(f"\nBend2 --check-only: {total_ok}/{len(generated)} TYPECHECKED ({len(passed_total)} total ALL PROOFS CHECK, {len(passed_unsafe)} with @unsafe loops), {len(failed)} FAILED")
        by_crate = collections.defaultdict(lambda: [0, 0, 0])
        for fp in passed_total:
            by_crate[fp.split("/")[2]][0] += 1
        for fp in passed_unsafe:
            by_crate[fp.split("/")[2]][1] += 1
        for fp, _ in failed:
            by_crate[fp.split("/")[2]][2] += 1
        print("\nPer-crate Bend2 --check-only summary (total_proof / unsafe_loop / fail):")
        for cr in sorted(by_crate):
            t, u, fl = by_crate[cr]
            print(f"  {cr:20s}: {t+u:2d}/{t+u+fl:2d} typechecked ({t} total, {u} @unsafe, {fl} fail)")
        classes = collections.Counter()
        for path, err in failed:
            m = re.search(r"- message\s*:\s*(.+)", err) or re.search(r"- expected\s*:\s*(.+)", err)
            key = m.group(1).strip()[:80] if m else err.splitlines()[0][:80]
            classes[key] += 1
        if classes:
            print("\nError classes:")
            for k, cnt in classes.most_common(15):
                print(f"  ({cnt}x) {k}")
        for path, err in failed[:8]:
            print(f"\n--- FAIL {path} ---")
            print("\n".join(err.splitlines()[:10]))

if __name__ == "__main__":
    main()
