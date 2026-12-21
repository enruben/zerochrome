import Base
import ../../rt/prim.bend as P
import ./math2.bend as M_math2
import ./types2.bend as M_types2

type PState is Data:
  PState{i: P.U64, n: P.U64, cx: P.I64, cy: P.I64, sx: P.I64, sy: P.I64, prev_cubic: Bool, pc2x: P.I64, pc2y: P.I64, prev_quad: Bool, pqx: P.I64, pqy: P.I64, ok: Bool}

def PState.get_i(s: PState) -> P.U64:
  match s:
    case PState{i, _, _, _, _, _, _, _, _, _, _, _, _}:
      i

def PState.get_n(s: PState) -> P.U64:
  match s:
    case PState{_, n, _, _, _, _, _, _, _, _, _, _, _}:
      n

def PState.get_cx(s: PState) -> P.I64:
  match s:
    case PState{_, _, cx, _, _, _, _, _, _, _, _, _, _}:
      cx

def PState.get_cy(s: PState) -> P.I64:
  match s:
    case PState{_, _, _, cy, _, _, _, _, _, _, _, _, _}:
      cy

def PState.get_sx(s: PState) -> P.I64:
  match s:
    case PState{_, _, _, _, sx, _, _, _, _, _, _, _, _}:
      sx

def PState.get_sy(s: PState) -> P.I64:
  match s:
    case PState{_, _, _, _, _, sy, _, _, _, _, _, _, _}:
      sy

def PState.get_prev_cubic(s: PState) -> Bool:
  match s:
    case PState{_, _, _, _, _, _, prev_cubic, _, _, _, _, _, _}:
      prev_cubic

def PState.get_pc2x(s: PState) -> P.I64:
  match s:
    case PState{_, _, _, _, _, _, _, pc2x, _, _, _, _, _}:
      pc2x

def PState.get_pc2y(s: PState) -> P.I64:
  match s:
    case PState{_, _, _, _, _, _, _, _, pc2y, _, _, _, _}:
      pc2y

def PState.get_prev_quad(s: PState) -> Bool:
  match s:
    case PState{_, _, _, _, _, _, _, _, _, prev_quad, _, _, _}:
      prev_quad

def PState.get_pqx(s: PState) -> P.I64:
  match s:
    case PState{_, _, _, _, _, _, _, _, _, _, pqx, _, _}:
      pqx

def PState.get_pqy(s: PState) -> P.I64:
  match s:
    case PState{_, _, _, _, _, _, _, _, _, _, _, pqy, _}:
      pqy

def PState.get_ok(s: PState) -> Bool:
  match s:
    case PState{_, _, _, _, _, _, _, _, _, _, _, _, ok}:
      ok

type ArcGeo is Data:
  ArcGeo{cx: P.I64, cy: P.I64, rx: P.I64, ry: P.I64, phi_turn: P.I64, theta1: P.I64, dtheta: P.I64, ok: Bool}

def ArcGeo.get_cx(s: ArcGeo) -> P.I64:
  match s:
    case ArcGeo{cx, _, _, _, _, _, _, _}:
      cx

def ArcGeo.get_cy(s: ArcGeo) -> P.I64:
  match s:
    case ArcGeo{_, cy, _, _, _, _, _, _}:
      cy

def ArcGeo.get_rx(s: ArcGeo) -> P.I64:
  match s:
    case ArcGeo{_, _, rx, _, _, _, _, _}:
      rx

def ArcGeo.get_ry(s: ArcGeo) -> P.I64:
  match s:
    case ArcGeo{_, _, _, ry, _, _, _, _}:
      ry

def ArcGeo.get_phi_turn(s: ArcGeo) -> P.I64:
  match s:
    case ArcGeo{_, _, _, _, phi_turn, _, _, _}:
      phi_turn

def ArcGeo.get_theta1(s: ArcGeo) -> P.I64:
  match s:
    case ArcGeo{_, _, _, _, _, theta1, _, _}:
      theta1

def ArcGeo.get_dtheta(s: ArcGeo) -> P.I64:
  match s:
    case ArcGeo{_, _, _, _, _, _, dtheta, _}:
      dtheta

def ArcGeo.get_ok(s: ArcGeo) -> Bool:
  match s:
    case ArcGeo{_, _, _, _, _, _, _, ok}:
      ok

def bad(+n: P.U64) -> M_types2.ParseResult:
  {M_types2.ParseResult{n, {False{} : Bool}} : M_types2.ParseResult}

def pstate_new() -> PState:
  {PState{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {True{} : Bool}} : PState}

def is_wsp(+c: U32) -> Bool:
  ((((U32.is_eq(c, {32 : U32}) || U32.is_eq(c, {9 : U32})) || U32.is_eq(c, {10 : U32})) || U32.is_eq(c, {13 : U32})) || U32.is_eq(c, {12 : U32}))

def is_digit(+c: U32) -> Bool:
  (U32.is_ge(c, {48 : U32}) && U32.is_le(c, {57 : U32}))

def is_cmd(+c: U32) -> Bool:
  (((((((((((((((((((U32.is_eq(c, {77 : U32}) || U32.is_eq(c, {109 : U32})) || U32.is_eq(c, {76 : U32})) || U32.is_eq(c, {108 : U32})) || U32.is_eq(c, {72 : U32})) || U32.is_eq(c, {104 : U32})) || U32.is_eq(c, {86 : U32})) || U32.is_eq(c, {118 : U32})) || U32.is_eq(c, {67 : U32})) || U32.is_eq(c, {99 : U32})) || U32.is_eq(c, {83 : U32})) || U32.is_eq(c, {115 : U32})) || U32.is_eq(c, {81 : U32})) || U32.is_eq(c, {113 : U32})) || U32.is_eq(c, {84 : U32})) || U32.is_eq(c, {116 : U32})) || U32.is_eq(c, {65 : U32})) || U32.is_eq(c, {97 : U32})) || U32.is_eq(c, {90 : U32})) || U32.is_eq(c, {122 : U32}))

def is_num_start(+c: U32) -> Bool:
  (((is_digit(c) || U32.is_eq(c, {43 : U32})) || U32.is_eq(c, {45 : U32})) || U32.is_eq(c, {46 : U32}))

def skip_sep.while_exit_2(+i: P.U64, +d: List<&2, U32>) -> P.U64:
  i

def skip_sep.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +d: List<&2, U32>) -> P.U64:
  match _fuel_1 _cond:
    case 0n _:
      skip_sep.while_exit_2(i, d)
    case 1n+_ False{}:
      skip_sep.while_exit_2(i, d)
    case 1n+_fuel_1 True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      skip_sep.while_1(_fuel_1, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, d))) && (is_wsp(P.List.get_u32(d, P.U64.to_u32(i))) || U32.is_eq(P.List.get_u32(d, P.U64.to_u32(i)), {44 : U32}))), i, d)

def skip_sep(+d: List<&2, U32>, +start: P.U64) -> P.U64:
  +i = start
  skip_sep.while_1(U32.to_nat(65536), (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, d))) && (is_wsp(P.List.get_u32(d, P.U64.to_u32(i))) || U32.is_eq(P.List.get_u32(d, P.U64.to_u32(i)), {44 : U32}))), i, d)

def pow10_i64.while_exit_4(+j: P.U64, +k: P.U64, +p: P.I64) -> P.I64:
  p

def pow10_i64.while_3(_fuel_3: Nat, _cond: Bool, +j: P.U64, +k: P.U64, +p: P.I64) -> P.I64:
  match _fuel_3 _cond:
    case 0n _:
      pow10_i64.while_exit_4(j, k, p)
    case 1n+_ False{}:
      pow10_i64.while_exit_4(j, k, p)
    case 1n+_fuel_3 True{}:
      +p = P.I64.mul(p, {P.I64{0, 10} : P.I64})
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      pow10_i64.while_3(_fuel_3, P.U64.is_lt(j, k), j, k, p)

def pow10_i64(+k: P.U64) -> P.I64:
  +p = {P.I64{0, 1} : P.I64}
  +j = {P.U64{0, 0} : P.U64}
  pow10_i64.while_3(U32.to_nat(65536), P.U64.is_lt(j, k), j, k, p)

def parse_sign.if_6(cond: Bool, +start: P.U64) -> P.Tup2<Bool, P.U64>:
  match cond:
    case True{}:
      P.Tup2{{True{} : Bool}, P.U64.add(start, {P.U64{0, 1} : P.U64})}
    case False{}:
      P.Tup2{{False{} : Bool}, start}

def parse_sign.if_5(cond: Bool, +start: P.U64, +d: List<&2, U32>) -> P.Tup2<Bool, P.U64>:
  match cond:
    case True{}:
      P.Tup2{{False{} : Bool}, P.U64.add(start, {P.U64{0, 1} : P.U64})}
    case False{}:
      parse_sign.if_6((P.U64.is_lt(start, P.U64.from_u32(P.List.len_u32(U32, d))) && U32.is_eq(P.List.get_u32(d, P.U64.to_u32(start)), {45 : U32})), start)

def parse_sign(+d: List<&2, U32>, +start: P.U64) -> P.Tup2<Bool, P.U64>:
  parse_sign.if_5((P.U64.is_lt(start, P.U64.from_u32(P.List.len_u32(U32, d))) && U32.is_eq(P.List.get_u32(d, P.U64.to_u32(start)), {43 : U32})), start, d)

def parse_mantissa.if_13(cond: Bool, +frac_digits: P.U64, +val: P.I64, +frac_val: P.I64, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +pw = pow10_i64(frac_digits)
      +val = P.I64.add(val, P.I64.div(P.I64.add(P.I64.mul(frac_val, M_math2.SCALE_Q16()), P.I64.div(pw, {P.I64{0, 2} : P.I64})), pw))
      P.Tup3{val, i, {True{} : Bool}}
    case False{}:
      P.Tup3{val, i, {True{} : Bool}}

def parse_mantissa.if_12(cond: Bool, +i: P.U64, +int_part: P.I64, +frac_digits: P.U64, +frac_val: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, i, {False{} : Bool}}
    case False{}:
      +val = P.I64.mul(int_part, M_math2.SCALE_Q16())
      parse_mantissa.if_13(P.U64.is_gt(frac_digits, {P.U64{0, 0} : P.U64}), frac_digits, val, frac_val, i)

def parse_mantissa.while_exit_11(+i: P.U64, +len: P.U64, +d: List<&2, U32>, +frac_digits: P.U64, +frac_val: P.I64, +int_digits: P.U64, +int_part: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  parse_mantissa.if_12((P.U64.is_eq(int_digits, {P.U64{0, 0} : P.U64}) && P.U64.is_eq(frac_digits, {P.U64{0, 0} : P.U64})), i, int_part, frac_digits, frac_val)

@unsafe def parse_mantissa.if_14(cond: Bool, +frac_val: P.I64, +d: List<&2, U32>, +i: P.U64, +frac_digits: P.U64, +len: P.U64, +_fuel_10: Nat, +int_digits: P.U64, +int_part: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +frac_val = P.I64.add(P.I64.mul(frac_val, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(d, P.U64.to_u32(i)) - {48 : U32} : U32)))
      +frac_digits = P.U64.add(frac_digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_mantissa.while_10(_fuel_10, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, frac_digits, frac_val, int_digits, int_part)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_mantissa.while_10(_fuel_10, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, frac_digits, frac_val, int_digits, int_part)

@unsafe def parse_mantissa.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +d: List<&2, U32>, +frac_digits: P.U64, +frac_val: P.I64, +int_digits: P.U64, +int_part: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match _fuel_10 _cond:
    case 0n _:
      parse_mantissa.while_exit_11(i, len, d, frac_digits, frac_val, int_digits, int_part)
    case 1n+_ False{}:
      parse_mantissa.while_exit_11(i, len, d, frac_digits, frac_val, int_digits, int_part)
    case 1n+_fuel_10 True{}:
      parse_mantissa.if_14(P.U64.is_lt(frac_digits, {P.U64{0, 9} : P.U64}), frac_val, d, i, frac_digits, len, _fuel_10, int_digits, int_part)

def parse_mantissa.if_16(cond: Bool, +frac_digits: P.U64, +val: P.I64, +frac_val: P.I64, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +pw = pow10_i64(frac_digits)
      +val = P.I64.add(val, P.I64.div(P.I64.add(P.I64.mul(frac_val, M_math2.SCALE_Q16()), P.I64.div(pw, {P.I64{0, 2} : P.I64})), pw))
      P.Tup3{val, i, {True{} : Bool}}
    case False{}:
      P.Tup3{val, i, {True{} : Bool}}

def parse_mantissa.if_15(cond: Bool, +i: P.U64, +int_part: P.I64, +frac_digits: P.U64, +frac_val: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, i, {False{} : Bool}}
    case False{}:
      +val = P.I64.mul(int_part, M_math2.SCALE_Q16())
      parse_mantissa.if_16(P.U64.is_gt(frac_digits, {P.U64{0, 0} : P.U64}), frac_digits, val, frac_val, i)

def parse_mantissa.if_9(cond: Bool, +i: P.U64, +len: P.U64, +d: List<&2, U32>, +frac_digits: P.U64, +frac_val: P.I64, +int_digits: P.U64, +int_part: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_mantissa.while_10(U32.to_nat(65536), (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, frac_digits, frac_val, int_digits, int_part)
    case False{}:
      parse_mantissa.if_15((P.U64.is_eq(int_digits, {P.U64{0, 0} : P.U64}) && P.U64.is_eq(frac_digits, {P.U64{0, 0} : P.U64})), i, int_part, frac_digits, frac_val)

def parse_mantissa.while_exit_8(+i: P.U64, +len: P.U64, +d: List<&2, U32>, +int_part: P.I64, +int_digits: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  +frac_val = {P.I64{0, 0} : P.I64}
  +frac_digits = {P.U64{0, 0} : P.U64}
  parse_mantissa.if_9((P.U64.is_lt(i, len) && U32.is_eq(P.List.get_u32(d, P.U64.to_u32(i)), {46 : U32})), i, len, d, frac_digits, frac_val, int_digits, int_part)

@unsafe def parse_mantissa.if_17(cond: Bool, +int_part: P.I64, +d: List<&2, U32>, +i: P.U64, +int_digits: P.U64, +len: P.U64, +_fuel_7: Nat) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +int_part = P.I64.add(P.I64.mul(int_part, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(d, P.U64.to_u32(i)) - {48 : U32} : U32)))
      +int_digits = P.U64.add(int_digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_mantissa.while_7(_fuel_7, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, int_part, int_digits)
    case False{}:
      +int_digits = P.U64.add(int_digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_mantissa.while_7(_fuel_7, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, int_part, int_digits)

@unsafe def parse_mantissa.while_7(_fuel_7: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +d: List<&2, U32>, +int_part: P.I64, +int_digits: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match _fuel_7 _cond:
    case 0n _:
      parse_mantissa.while_exit_8(i, len, d, int_part, int_digits)
    case 1n+_ False{}:
      parse_mantissa.while_exit_8(i, len, d, int_part, int_digits)
    case 1n+_fuel_7 True{}:
      parse_mantissa.if_17(P.I64.is_lt(int_part, {P.I64{23, 1215752192} : P.I64}), int_part, d, i, int_digits, len, _fuel_7)

def parse_mantissa(+d: List<&2, U32>, +start: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  +len = P.U64.from_u32(P.List.len_u32(U32, d))
  +i = start
  +int_part = {P.I64{0, 0} : P.I64}
  +int_digits = {P.U64{0, 0} : P.U64}
  parse_mantissa.while_7(U32.to_nat(65536), (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, int_part, int_digits)

def parse_exponent.if_23(cond: Bool, +exp: P.I64, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +exp = P.I64.neg(exp)
      P.Tup3{exp, i, {True{} : Bool}}
    case False{}:
      P.Tup3{exp, i, {True{} : Bool}}

def parse_exponent.if_22(cond: Bool, +i: P.U64, +eneg: Bool, +exp: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, i, {False{} : Bool}}
    case False{}:
      parse_exponent.if_23(eneg, exp, i)

def parse_exponent.while_exit_21(+i: P.U64, +len: P.U64, +d: List<&2, U32>, +exp: P.I64, +ed: P.U64, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  parse_exponent.if_22(P.U64.is_eq(ed, {P.U64{0, 0} : P.U64}), i, eneg, exp)

@unsafe def parse_exponent.if_24(cond: Bool, +exp: P.I64, +d: List<&2, U32>, +i: P.U64, +ed: P.U64, +len: P.U64, +_fuel_20: Nat, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +exp = P.I64.add(P.I64.mul(exp, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(d, P.U64.to_u32(i)) - {48 : U32} : U32)))
      +ed = P.U64.add(ed, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_exponent.while_20(_fuel_20, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)
    case False{}:
      +ed = P.U64.add(ed, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_exponent.while_20(_fuel_20, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)

@unsafe def parse_exponent.while_20(_fuel_20: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +d: List<&2, U32>, +exp: P.I64, +ed: P.U64, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match _fuel_20 _cond:
    case 0n _:
      parse_exponent.while_exit_21(i, len, d, exp, ed, eneg)
    case 1n+_ False{}:
      parse_exponent.while_exit_21(i, len, d, exp, ed, eneg)
    case 1n+_fuel_20 True{}:
      parse_exponent.if_24(P.I64.is_lt(exp, {P.I64{0, 100000} : P.I64}), exp, d, i, ed, len, _fuel_20, eneg)

def parse_exponent.if_29(cond: Bool, +exp: P.I64, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +exp = P.I64.neg(exp)
      P.Tup3{exp, i, {True{} : Bool}}
    case False{}:
      P.Tup3{exp, i, {True{} : Bool}}

def parse_exponent.if_28(cond: Bool, +i: P.U64, +eneg: Bool, +exp: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, i, {False{} : Bool}}
    case False{}:
      parse_exponent.if_29(eneg, exp, i)

def parse_exponent.while_exit_27(+i: P.U64, +len: P.U64, +d: List<&2, U32>, +exp: P.I64, +ed: P.U64, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  parse_exponent.if_28(P.U64.is_eq(ed, {P.U64{0, 0} : P.U64}), i, eneg, exp)

@unsafe def parse_exponent.if_30(cond: Bool, +exp: P.I64, +d: List<&2, U32>, +i: P.U64, +ed: P.U64, +len: P.U64, +_fuel_26: Nat, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +exp = P.I64.add(P.I64.mul(exp, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(d, P.U64.to_u32(i)) - {48 : U32} : U32)))
      +ed = P.U64.add(ed, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_exponent.while_26(_fuel_26, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)
    case False{}:
      +ed = P.U64.add(ed, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_exponent.while_26(_fuel_26, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)

@unsafe def parse_exponent.while_26(_fuel_26: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +d: List<&2, U32>, +exp: P.I64, +ed: P.U64, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match _fuel_26 _cond:
    case 0n _:
      parse_exponent.while_exit_27(i, len, d, exp, ed, eneg)
    case 1n+_ False{}:
      parse_exponent.while_exit_27(i, len, d, exp, ed, eneg)
    case 1n+_fuel_26 True{}:
      parse_exponent.if_30(P.I64.is_lt(exp, {P.I64{0, 100000} : P.I64}), exp, d, i, ed, len, _fuel_26, eneg)

def parse_exponent.if_34(cond: Bool, +exp: P.I64, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +exp = P.I64.neg(exp)
      P.Tup3{exp, i, {True{} : Bool}}
    case False{}:
      P.Tup3{exp, i, {True{} : Bool}}

def parse_exponent.if_33(cond: Bool, +i: P.U64, +eneg: Bool, +exp: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, i, {False{} : Bool}}
    case False{}:
      parse_exponent.if_34(eneg, exp, i)

def parse_exponent.while_exit_32(+i: P.U64, +len: P.U64, +d: List<&2, U32>, +exp: P.I64, +ed: P.U64, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  parse_exponent.if_33(P.U64.is_eq(ed, {P.U64{0, 0} : P.U64}), i, eneg, exp)

@unsafe def parse_exponent.if_35(cond: Bool, +exp: P.I64, +d: List<&2, U32>, +i: P.U64, +ed: P.U64, +len: P.U64, +_fuel_31: Nat, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +exp = P.I64.add(P.I64.mul(exp, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(d, P.U64.to_u32(i)) - {48 : U32} : U32)))
      +ed = P.U64.add(ed, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_exponent.while_31(_fuel_31, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)
    case False{}:
      +ed = P.U64.add(ed, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_exponent.while_31(_fuel_31, (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)

@unsafe def parse_exponent.while_31(_fuel_31: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +d: List<&2, U32>, +exp: P.I64, +ed: P.U64, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match _fuel_31 _cond:
    case 0n _:
      parse_exponent.while_exit_32(i, len, d, exp, ed, eneg)
    case 1n+_ False{}:
      parse_exponent.while_exit_32(i, len, d, exp, ed, eneg)
    case 1n+_fuel_31 True{}:
      parse_exponent.if_35(P.I64.is_lt(exp, {P.I64{0, 100000} : P.I64}), exp, d, i, ed, len, _fuel_31, eneg)

def parse_exponent.if_25(cond: Bool, +eneg: Bool, +i: P.U64, +len: P.U64, +d: List<&2, U32>) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +eneg = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +exp = {P.I64{0, 0} : P.I64}
      +ed = {P.U64{0, 0} : P.U64}
      parse_exponent.while_26(U32.to_nat(65536), (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)
    case False{}:
      +exp = {P.I64{0, 0} : P.I64}
      +ed = {P.U64{0, 0} : P.U64}
      parse_exponent.while_31(U32.to_nat(65536), (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)

def parse_exponent.if_19(cond: Bool, +i: P.U64, +len: P.U64, +d: List<&2, U32>, +eneg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +exp = {P.I64{0, 0} : P.I64}
      +ed = {P.U64{0, 0} : P.U64}
      parse_exponent.while_20(U32.to_nat(65536), (P.U64.is_lt(i, len) && is_digit(P.List.get_u32(d, P.U64.to_u32(i)))), i, len, d, exp, ed, eneg)
    case False{}:
      parse_exponent.if_25((P.U64.is_lt(i, len) && U32.is_eq(P.List.get_u32(d, P.U64.to_u32(i)), {45 : U32})), eneg, i, len, d)

def parse_exponent.if_18(cond: Bool, +start: P.U64, +len: P.U64, +d: List<&2, U32>) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, start, {True{} : Bool}}
    case False{}:
      +i = P.U64.add(start, {P.U64{0, 1} : P.U64})
      +eneg = {False{} : Bool}
      parse_exponent.if_19((P.U64.is_lt(i, len) && U32.is_eq(P.List.get_u32(d, P.U64.to_u32(i)), {43 : U32})), i, len, d, eneg)

def parse_exponent(+d: List<&2, U32>, +start: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  +len = P.U64.from_u32(P.List.len_u32(U32, d))
  parse_exponent.if_18((P.U64.is_ge(start, len) || (U32.is_ne(P.List.get_u32(d, P.U64.to_u32(start)), {101 : U32}) && U32.is_ne(P.List.get_u32(d, P.U64.to_u32(start)), {69 : U32}))), start, len, d)

def apply_exp.if_37(cond: Bool, +exp: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 12} : P.I64}
    case False{}:
      exp

def apply_exp.while_exit_39(+k: P.I64, +e: P.I64, +val: P.I64) -> P.I64:
  val

def apply_exp.while_38(_fuel_38: Nat, _cond: Bool, +k: P.I64, +e: P.I64, +val: P.I64) -> P.I64:
  match _fuel_38 _cond:
    case 0n _:
      apply_exp.while_exit_39(k, e, val)
    case 1n+_ False{}:
      apply_exp.while_exit_39(k, e, val)
    case 1n+_fuel_38 True{}:
      +val = P.I64.mul(val, {P.I64{0, 10} : P.I64})
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      apply_exp.while_38(_fuel_38, P.I64.is_lt(k, e), k, e, val)

def apply_exp.if_41(cond: Bool, +exp: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 12} : P.I64}
    case False{}:
      P.I64.neg(exp)

def apply_exp.if_42(cond: Bool, +val: P.I64, +pw: P.I64) -> P.I64:
  match cond:
    case True{}:
      +val = P.I64.div(P.I64.add(val, P.I64.div(pw, {P.I64{0, 2} : P.I64})), pw)
      val
    case False{}:
      +val = P.I64.neg(P.I64.div(P.I64.add(P.I64.neg(val), P.I64.div(pw, {P.I64{0, 2} : P.I64})), pw))
      val

def apply_exp.if_40(cond: Bool, +exp: P.I64, +val: P.I64) -> P.I64:
  match cond:
    case True{}:
      +e = apply_exp.if_41(P.I64.is_gt(P.I64.neg(exp), {P.I64{0, 12} : P.I64}), exp)
      +pw = pow10_i64(P.I64.to_u64(e))
      apply_exp.if_42(P.I64.is_ge(val, {P.I64{0, 0} : P.I64}), val, pw)
    case False{}:
      val

def apply_exp.if_36(cond: Bool, +exp: P.I64, +val: P.I64) -> P.I64:
  match cond:
    case True{}:
      +e = apply_exp.if_37(P.I64.is_gt(exp, {P.I64{0, 12} : P.I64}), exp)
      +k = {P.I64{0, 0} : P.I64}
      apply_exp.while_38(U32.to_nat(65536), P.I64.is_lt(k, e), k, e, val)
    case False{}:
      apply_exp.if_40(P.I64.is_lt(exp, {P.I64{0, 0} : P.I64}), exp, val)

def apply_exp(+val_in: P.I64, +exp: P.I64) -> P.I64:
  +val = val_in
  apply_exp.if_36(P.I64.is_gt(exp, {P.I64{0, 0} : P.I64}), exp, val)

def parse_number.if_49(cond: Bool, +v: P.I64, +p3: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{P.I64.neg(v), p3, {True{} : Bool}}
    case False{}:
      P.Tup3{v, p3, {True{} : Bool}}

def parse_number.if_48(cond: Bool, +p3: P.U64, +raw: P.I64, +exp: P.I64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, p3, {False{} : Bool}}
    case False{}:
      +v = apply_exp(raw, exp)
      parse_number.if_49(neg, v, p3)

def parse_number.unpack_47(tup: P.Tup3<P.I64, P.U64, Bool>, +raw: P.I64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match tup:
    case P.Tup3{+exp, +p3, +eok}:
      parse_number.if_48(Bool.not(eok), p3, raw, exp, neg)

def parse_number.if_46(cond: Bool, +p2: P.U64, +d: List<&2, U32>, +raw: P.I64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, p2, {False{} : Bool}}
    case False{}:
      parse_number.unpack_47(parse_exponent(d, p2), raw, neg)

def parse_number.unpack_45(tup: P.Tup3<P.I64, P.U64, Bool>, +d: List<&2, U32>, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match tup:
    case P.Tup3{+raw, +p2, +mok}:
      parse_number.if_46(Bool.not(mok), p2, d, raw, neg)

def parse_number.unpack_44(tup: P.Tup2<Bool, P.U64>, +d: List<&2, U32>) -> P.Tup3<P.I64, P.U64, Bool>:
  match tup:
    case P.Tup2{+neg, +p1}:
      parse_number.unpack_45(parse_mantissa(d, p1), d, neg)

def parse_number.if_43(cond: Bool, +start: P.U64, +d: List<&2, U32>) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, start, {False{} : Bool}}
    case False{}:
      parse_number.unpack_44(parse_sign(d, start), d)

def parse_number(+d: List<&2, U32>, +start: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  parse_number.if_43(P.U64.is_ge(start, P.U64.from_u32(P.List.len_u32(U32, d))), start, d)

def next_num.if_51(cond: Bool, +st: PState, +ni: P.U64, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      v

def next_num.unpack_50(tup: P.Tup3<P.I64, P.U64, Bool>, +st: PState) -> P.I64:
  match tup:
    case P.Tup3{+v, +ni, +ok}:
      next_num.if_51(Bool.not(ok), st, ni, v)

def next_num(+d: List<&2, U32>, +st: PState) -> P.I64:
  +i = skip_sep(d, PState.get_i(st))
  next_num.unpack_50(parse_number(d, i), st)

def next_flag.if_53(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      {P.I64{0, 0} : P.I64}

def next_flag.if_52(cond: Bool, +st: PState, +i: P.U64, +d: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      next_flag.if_53(U32.is_eq(P.List.get_u32(d, P.U64.to_u32(i)), {49 : U32}))
    case False{}:
      {P.I64{0, 0} : P.I64}

def next_flag(+d: List<&2, U32>, +st: PState) -> P.I64:
  +i = skip_sep(d, PState.get_i(st))
  next_flag.if_52((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, d))) && (U32.is_eq(P.List.get_u32(d, P.U64.to_u32(i)), {48 : U32}) || U32.is_eq(P.List.get_u32(d, P.U64.to_u32(i)), {49 : U32}))), st, i, d)

def reset_ctrl(+st: PState) -> Unit:
  Unit{}

def emit_pc.if_55(cond: Bool, +st: PState, +nn: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def emit_pc.unpack_54(tup: P.Tup2<P.U64, Bool>, +st: PState) -> Bool:
  match tup:
    case P.Tup2{+nn, +pok}:
      emit_pc.if_55(Bool.not(pok), st, nn)

def emit_pc(+out: List<&2, M_types2.PCmd>, +st: PState, +cmd: M_types2.PCmd) -> Bool:
  emit_pc.unpack_54(M_types2.pc_push(out, PState.get_n(st), cmd), st)

def exec_move.if_57(cond: Bool, +st: PState, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), x)
    case False{}:
      x

def exec_move.if_58(cond: Bool, +st: PState, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), y)
    case False{}:
      y

def exec_move.if_56(cond: Bool, +cmd: U32, +st: PState, +x: P.I64, +y: P.I64, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +tx = exec_move.if_57(U32.is_eq(cmd, {109 : U32}), st, x)
      +ty = exec_move.if_58(U32.is_eq(cmd, {109 : U32}), st, y)
      _ = reset_ctrl(st)
      emit_pc(out, st, M_types2.pc_move(tx, ty))

def exec_move(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  +x = next_num(d, st)
  +y = next_num(d, st)
  exec_move.if_56(Bool.not(PState.get_ok(st)), cmd, st, x, y, out)

def exec_line.if_60(cond: Bool, +st: PState, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), x)
    case False{}:
      x

def exec_line.if_61(cond: Bool, +st: PState, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), y)
    case False{}:
      y

def exec_line.if_59(cond: Bool, +cmd: U32, +st: PState, +x: P.I64, +y: P.I64, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +tx = exec_line.if_60(U32.is_eq(cmd, {108 : U32}), st, x)
      +ty = exec_line.if_61(U32.is_eq(cmd, {108 : U32}), st, y)
      +ok = emit_pc(out, st, M_types2.pc_line(tx, ty))
      _ = reset_ctrl(st)
      ok

def exec_line(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  +x = next_num(d, st)
  +y = next_num(d, st)
  exec_line.if_59(Bool.not(PState.get_ok(st)), cmd, st, x, y, out)

def exec_hv.if_64(cond: Bool, +st: PState, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), v)
    case False{}:
      v

def exec_hv.if_65(cond: Bool, +st: PState, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), v)
    case False{}:
      v

def exec_hv.if_63(cond: Bool, +cmd: U32, +st: PState, +v: P.I64, +ok: Bool, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      +nx = exec_hv.if_64(U32.is_eq(cmd, {104 : U32}), st, v)
      +ok = emit_pc(out, st, M_types2.pc_line(nx, PState.get_cy(st)))
      _ = reset_ctrl(st)
      ok
    case False{}:
      +ny = exec_hv.if_65(U32.is_eq(cmd, {118 : U32}), st, v)
      +ok = emit_pc(out, st, M_types2.pc_line(PState.get_cx(st), ny))
      _ = reset_ctrl(st)
      ok

def exec_hv.if_62(cond: Bool, +cmd: U32, +st: PState, +v: P.I64, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ok = {False{} : Bool}
      exec_hv.if_63((U32.is_eq(cmd, {72 : U32}) || U32.is_eq(cmd, {104 : U32})), cmd, st, v, ok, out)

def exec_hv(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  +v = next_num(d, st)
  exec_hv.if_62(Bool.not(PState.get_ok(st)), cmd, st, v, out)

def exec_c_direct.if_67(cond: Bool, +st: PState, +a1: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), a1)
    case False{}:
      a1

def exec_c_direct.if_68(cond: Bool, +st: PState, +b1: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), b1)
    case False{}:
      b1

def exec_c_direct.if_69(cond: Bool, +st: PState, +a2: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), a2)
    case False{}:
      a2

def exec_c_direct.if_70(cond: Bool, +st: PState, +b2: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), b2)
    case False{}:
      b2

def exec_c_direct.if_71(cond: Bool, +st: PState, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), x)
    case False{}:
      x

def exec_c_direct.if_72(cond: Bool, +st: PState, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), y)
    case False{}:
      y

def exec_c_direct.if_66(cond: Bool, +rel: Bool, +st: PState, +a1: P.I64, +b1: P.I64, +a2: P.I64, +b2: P.I64, +x: P.I64, +y: P.I64, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +c1x = exec_c_direct.if_67(rel, st, a1)
      +c1y = exec_c_direct.if_68(rel, st, b1)
      +c2x = exec_c_direct.if_69(rel, st, a2)
      +c2y = exec_c_direct.if_70(rel, st, b2)
      +tx = exec_c_direct.if_71(rel, st, x)
      +ty = exec_c_direct.if_72(rel, st, y)
      +ok = emit_pc(out, st, M_types2.pc_cubic(c1x, c1y, c2x, c2y, tx, ty))
      ok

def exec_c_direct(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +rel: Bool) -> Bool:
  +a1 = next_num(d, st)
  +b1 = next_num(d, st)
  +a2 = next_num(d, st)
  +b2 = next_num(d, st)
  +x = next_num(d, st)
  +y = next_num(d, st)
  exec_c_direct.if_66(Bool.not(PState.get_ok(st)), rel, st, a1, b1, a2, b2, x, y, out)

def exec_c_smooth.if_74(cond: Bool, +st: PState) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, PState.get_cx(st)), PState.get_pc2x(st))
    case False{}:
      PState.get_cx(st)

def exec_c_smooth.if_75(cond: Bool, +st: PState) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, PState.get_cy(st)), PState.get_pc2y(st))
    case False{}:
      PState.get_cy(st)

def exec_c_smooth.if_76(cond: Bool, +st: PState, +a2: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), a2)
    case False{}:
      a2

def exec_c_smooth.if_77(cond: Bool, +st: PState, +b2: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), b2)
    case False{}:
      b2

def exec_c_smooth.if_78(cond: Bool, +st: PState, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), x)
    case False{}:
      x

def exec_c_smooth.if_79(cond: Bool, +st: PState, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), y)
    case False{}:
      y

def exec_c_smooth.if_73(cond: Bool, +st: PState, +rel: Bool, +a2: P.I64, +b2: P.I64, +x: P.I64, +y: P.I64, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +c1x = exec_c_smooth.if_74(PState.get_prev_cubic(st), st)
      +c1y = exec_c_smooth.if_75(PState.get_prev_cubic(st), st)
      +c2x = exec_c_smooth.if_76(rel, st, a2)
      +c2y = exec_c_smooth.if_77(rel, st, b2)
      +tx = exec_c_smooth.if_78(rel, st, x)
      +ty = exec_c_smooth.if_79(rel, st, y)
      +ok = emit_pc(out, st, M_types2.pc_cubic(c1x, c1y, c2x, c2y, tx, ty))
      ok

def exec_c_smooth(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +rel: Bool) -> Bool:
  +a2 = next_num(d, st)
  +b2 = next_num(d, st)
  +x = next_num(d, st)
  +y = next_num(d, st)
  exec_c_smooth.if_73(Bool.not(PState.get_ok(st)), st, rel, a2, b2, x, y, out)

def exec_curve.if_80(cond: Bool, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  match cond:
    case True{}:
      exec_c_direct(d, out, st, U32.is_eq(cmd, {99 : U32}))
    case False{}:
      exec_c_smooth(d, out, st, U32.is_eq(cmd, {115 : U32}))

def exec_curve(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  exec_curve.if_80((U32.is_eq(cmd, {67 : U32}) || U32.is_eq(cmd, {99 : U32})), d, out, st, cmd)

def exec_q_direct.if_82(cond: Bool, +st: PState, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), a)
    case False{}:
      a

def exec_q_direct.if_83(cond: Bool, +st: PState, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), b)
    case False{}:
      b

def exec_q_direct.if_84(cond: Bool, +st: PState, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), x)
    case False{}:
      x

def exec_q_direct.if_85(cond: Bool, +st: PState, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), y)
    case False{}:
      y

def exec_q_direct.if_81(cond: Bool, +rel: Bool, +st: PState, +a: P.I64, +b: P.I64, +x: P.I64, +y: P.I64, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +qx = exec_q_direct.if_82(rel, st, a)
      +qy = exec_q_direct.if_83(rel, st, b)
      +tx = exec_q_direct.if_84(rel, st, x)
      +ty = exec_q_direct.if_85(rel, st, y)
      +ok = emit_pc(out, st, M_types2.pc_quad(qx, qy, tx, ty))
      ok

def exec_q_direct(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +rel: Bool) -> Bool:
  +a = next_num(d, st)
  +b = next_num(d, st)
  +x = next_num(d, st)
  +y = next_num(d, st)
  exec_q_direct.if_81(Bool.not(PState.get_ok(st)), rel, st, a, b, x, y, out)

def exec_q_smooth.if_87(cond: Bool, +st: PState) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, PState.get_cx(st)), PState.get_pqx(st))
    case False{}:
      PState.get_cx(st)

def exec_q_smooth.if_88(cond: Bool, +st: PState) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, PState.get_cy(st)), PState.get_pqy(st))
    case False{}:
      PState.get_cy(st)

def exec_q_smooth.if_89(cond: Bool, +st: PState, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), x)
    case False{}:
      x

def exec_q_smooth.if_90(cond: Bool, +st: PState, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), y)
    case False{}:
      y

def exec_q_smooth.if_86(cond: Bool, +st: PState, +rel: Bool, +x: P.I64, +y: P.I64, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +qx = exec_q_smooth.if_87(PState.get_prev_quad(st), st)
      +qy = exec_q_smooth.if_88(PState.get_prev_quad(st), st)
      +tx = exec_q_smooth.if_89(rel, st, x)
      +ty = exec_q_smooth.if_90(rel, st, y)
      +ok = emit_pc(out, st, M_types2.pc_quad(qx, qy, tx, ty))
      ok

def exec_q_smooth(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +rel: Bool) -> Bool:
  +x = next_num(d, st)
  +y = next_num(d, st)
  exec_q_smooth.if_86(Bool.not(PState.get_ok(st)), st, rel, x, y, out)

def exec_quad.if_91(cond: Bool, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  match cond:
    case True{}:
      exec_q_direct(d, out, st, U32.is_eq(cmd, {113 : U32}))
    case False{}:
      exec_q_smooth(d, out, st, U32.is_eq(cmd, {116 : U32}))

def exec_quad(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  exec_quad.if_91((U32.is_eq(cmd, {81 : U32}) || U32.is_eq(cmd, {113 : U32})), d, out, st, cmd)

def arc_radii_frame.if_93(cond: Bool, +lam: P.I64, +rx: P.I64, +ry: P.I64, +x1p: P.I64, +y1p: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +sc = M_math2.qsqrt(lam)
      +rx = M_math2.qmul(rx, sc)
      +ry = M_math2.qmul(ry, sc)
      P.Tup4{x1p, y1p, rx, ry}
    case False{}:
      P.Tup4{x1p, y1p, rx, ry}

def arc_radii_frame.if_92(cond: Bool, +x1p: P.I64, +y1p: P.I64, +rx2: P.I64, +ry2: P.I64, +rx: P.I64, +ry: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup4{x1p, y1p, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +lam = P.I64.add(M_math2.qdiv(M_math2.qmul(x1p, x1p), rx2), M_math2.qdiv(M_math2.qmul(y1p, y1p), ry2))
      arc_radii_frame.if_93(P.I64.is_gt(lam, M_math2.SCALE_Q16()), lam, rx, ry, x1p, y1p)

def arc_radii_frame(+x1: P.I64, +y1: P.I64, +x2: P.I64, +y2: P.I64, +sphi: P.I64, +cphi: P.I64, +rx_in: P.I64, +ry_in: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  +rx = M_math2.abs_i64(rx_in)
  +ry = M_math2.abs_i64(ry_in)
  +dx = P.I64.div(P.I64.sub(x1, x2), {P.I64{0, 2} : P.I64})
  +dy = P.I64.div(P.I64.sub(y1, y2), {P.I64{0, 2} : P.I64})
  +x1p = P.I64.add(M_math2.qmul(cphi, dx), M_math2.qmul(sphi, dy))
  +y1p = P.I64.add(P.I64.neg(M_math2.qmul(sphi, dx)), M_math2.qmul(cphi, dy))
  +rx2 = M_math2.qmul(rx, rx)
  +ry2 = M_math2.qmul(ry, ry)
  arc_radii_frame.if_92((P.I64.is_eq(rx2, {P.I64{0, 0} : P.I64}) || P.I64.is_eq(ry2, {P.I64{0, 0} : P.I64})), x1p, y1p, rx2, ry2, rx, ry)

def arc_center.if_94(cond: Bool, +num0: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      num0

def arc_center.if_95(cond: Bool, +ratio0: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      ratio0

def arc_center.if_96(cond: Bool, +sweep: Bool) -> Bool:
  match cond:
    case True{}:
      sweep
    case False{}:
      Bool.not(sweep)

def arc_center.if_97(cond: Bool, +mag: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(mag)
    case False{}:
      mag

def arc_center(+x1: P.I64, +y1: P.I64, +x2: P.I64, +y2: P.I64, +sphi: P.I64, +cphi: P.I64, +x1p: P.I64, +y1p: P.I64, +rx: P.I64, +ry: P.I64, +large: Bool, +sweep: Bool) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  +rx2 = M_math2.qmul(rx, rx)
  +ry2 = M_math2.qmul(ry, ry)
  +num0 = P.I64.sub(P.I64.sub(M_math2.qmul(rx2, ry2), M_math2.qmul(rx2, M_math2.qmul(y1p, y1p))), M_math2.qmul(ry2, M_math2.qmul(x1p, x1p)))
  +num = arc_center.if_94(P.I64.is_lt(num0, {P.I64{0, 0} : P.I64}), num0)
  +den = P.I64.add(M_math2.qmul(rx2, M_math2.qmul(y1p, y1p)), M_math2.qmul(ry2, M_math2.qmul(x1p, x1p)))
  +ratio0 = M_math2.qdiv(num, den)
  +ratio = arc_center.if_95(P.I64.is_lt(ratio0, {P.I64{0, 0} : P.I64}), ratio0)
  +mag = M_math2.qsqrt(ratio)
  +same = arc_center.if_96(large, sweep)
  +coef = arc_center.if_97(same, mag)
  +cxp = M_math2.qmul(coef, M_math2.qdiv(M_math2.qmul(rx, y1p), ry))
  +cyp = M_math2.qmul(coef, M_math2.qdiv(P.I64.neg(M_math2.qmul(ry, x1p)), rx))
  +cx = P.I64.add(P.I64.sub(M_math2.qmul(cphi, cxp), M_math2.qmul(sphi, cyp)), P.I64.div(P.I64.add(x1, x2), {P.I64{0, 2} : P.I64}))
  +cy = P.I64.add(P.I64.add(M_math2.qmul(sphi, cxp), M_math2.qmul(cphi, cyp)), P.I64.div(P.I64.add(y1, y2), {P.I64{0, 2} : P.I64}))
  P.Tup4{cx, cy, cxp, cyp}

def arc_geometry.if_103(cond: Bool, +dtheta: P.I64, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +phi_turn: P.I64, +theta1: P.I64) -> ArcGeo:
  match cond:
    case True{}:
      +dtheta = P.I64.add(dtheta, M_math2.TURN_Q16())
      +qd = P.I64.div(dtheta, M_math2.TURN_Q16())
      +dtheta = P.I64.sub(dtheta, P.I64.mul(qd, M_math2.TURN_Q16()))
      {ArcGeo{cx, cy, rx, ry, phi_turn, theta1, dtheta, {True{} : Bool}} : ArcGeo}
    case False{}:
      +qd = P.I64.div(dtheta, M_math2.TURN_Q16())
      +dtheta = P.I64.sub(dtheta, P.I64.mul(qd, M_math2.TURN_Q16()))
      {ArcGeo{cx, cy, rx, ry, phi_turn, theta1, dtheta, {True{} : Bool}} : ArcGeo}

def arc_geometry.if_102(cond: Bool, +dtheta: P.I64, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +phi_turn: P.I64, +theta1: P.I64, +sweep: Bool) -> ArcGeo:
  match cond:
    case True{}:
      +dtheta = P.I64.sub(dtheta, M_math2.TURN_Q16())
      +qd = P.I64.div(dtheta, M_math2.TURN_Q16())
      +dtheta = P.I64.sub(dtheta, P.I64.mul(qd, M_math2.TURN_Q16()))
      {ArcGeo{cx, cy, rx, ry, phi_turn, theta1, dtheta, {True{} : Bool}} : ArcGeo}
    case False{}:
      arc_geometry.if_103((sweep && P.I64.is_lt(dtheta, {P.I64{0, 0} : P.I64})), dtheta, cx, cy, rx, ry, phi_turn, theta1)

def arc_geometry.unpack_101(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +x1p: P.I64, +rx: P.I64, +y1p: P.I64, +ry: P.I64, +sweep: Bool, +phi_turn: P.I64) -> ArcGeo:
  match tup:
    case P.Tup4{+cx, +cy, +cxp, +cyp}:
      +ux = M_math2.qdiv(P.I64.sub(x1p, cxp), rx)
      +uy = M_math2.qdiv(P.I64.sub(y1p, cyp), ry)
      +vx = M_math2.qdiv(P.I64.sub(P.I64.neg(x1p), cxp), rx)
      +vy = M_math2.qdiv(P.I64.sub(P.I64.neg(y1p), cyp), ry)
      +theta1 = M_math2.qatan2_turn(uy, ux)
      +cross = P.I64.sub(M_math2.qmul(ux, vy), M_math2.qmul(uy, vx))
      +dot = P.I64.add(M_math2.qmul(ux, vx), M_math2.qmul(uy, vy))
      +dtheta = M_math2.qatan2_turn(cross, dot)
      arc_geometry.if_102((Bool.not(sweep) && P.I64.is_gt(dtheta, {P.I64{0, 0} : P.I64})), dtheta, cx, cy, rx, ry, phi_turn, theta1, sweep)

def arc_geometry.if_100(cond: Bool, +x1: P.I64, +y1: P.I64, +x2: P.I64, +y2: P.I64, +sphi: P.I64, +cphi: P.I64, +x1p: P.I64, +y1p: P.I64, +rx: P.I64, +ry: P.I64, +large: Bool, +sweep: Bool, +phi_turn: P.I64) -> ArcGeo:
  match cond:
    case True{}:
      {ArcGeo{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : ArcGeo}
    case False{}:
      arc_geometry.unpack_101(arc_center(x1, y1, x2, y2, sphi, cphi, x1p, y1p, rx, ry, large, sweep), x1p, rx, y1p, ry, sweep, phi_turn)

def arc_geometry.unpack_99(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +x1: P.I64, +y1: P.I64, +x2: P.I64, +y2: P.I64, +sphi: P.I64, +cphi: P.I64, +large: Bool, +sweep: Bool, +phi_turn: P.I64) -> ArcGeo:
  match tup:
    case P.Tup4{+x1p, +y1p, +rx, +ry}:
      arc_geometry.if_100((P.I64.is_eq(rx, {P.I64{0, 0} : P.I64}) || P.I64.is_eq(ry, {P.I64{0, 0} : P.I64})), x1, y1, x2, y2, sphi, cphi, x1p, y1p, rx, ry, large, sweep, phi_turn)

def arc_geometry.unpack_98(tup: P.Tup2<P.I64, P.I64>, +x1: P.I64, +y1: P.I64, +x2: P.I64, +y2: P.I64, +rx_in: P.I64, +ry_in: P.I64, +large: Bool, +sweep: Bool, +phi_turn: P.I64) -> ArcGeo:
  match tup:
    case P.Tup2{+sphi, +cphi}:
      arc_geometry.unpack_99(arc_radii_frame(x1, y1, x2, y2, sphi, cphi, rx_in, ry_in), x1, y1, x2, y2, sphi, cphi, large, sweep, phi_turn)

def arc_geometry(+x1: P.I64, +y1: P.I64, +rx_in: P.I64, +ry_in: P.I64, +phi_deg: P.I64, +large: Bool, +sweep: Bool, +x2: P.I64, +y2: P.I64) -> ArcGeo:
  +phi_turn = P.I64.div(phi_deg, {P.I64{0, 360} : P.I64})
  arc_geometry.unpack_98(M_math2.sincos_turn(phi_turn), x1, y1, x2, y2, rx_in, ry_in, large, sweep, phi_turn)

def arc_point.unpack_105(tup: P.Tup2<P.I64, P.I64>, +g: ArcGeo, +ca: P.I64, +sa: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sp, +cp}:
      +ex = M_math2.qmul(ArcGeo.get_rx(g), ca)
      +ey = M_math2.qmul(ArcGeo.get_ry(g), sa)
      +x = P.I64.sub(P.I64.add(ArcGeo.get_cx(g), M_math2.qmul(cp, ex)), M_math2.qmul(sp, ey))
      +y = P.I64.add(P.I64.add(ArcGeo.get_cy(g), M_math2.qmul(sp, ex)), M_math2.qmul(cp, ey))
      P.Tup2{x, y}

def arc_point.unpack_104(tup: P.Tup2<P.I64, P.I64>, +g: ArcGeo) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sa, +ca}:
      arc_point.unpack_105(M_math2.sincos_turn(ArcGeo.get_phi_turn(g)), g, ca, sa)

def arc_point(+g: ArcGeo, +angle_turn: P.I64) -> P.Tup2<P.I64, P.I64>:
  arc_point.unpack_104(M_math2.sincos_turn(angle_turn), g)

def arc_derivative.unpack_107(tup: P.Tup2<P.I64, P.I64>, +g: ArcGeo, +sa: P.I64, +ca: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sp, +cp}:
      +ex = P.I64.neg(M_math2.qmul(ArcGeo.get_rx(g), sa))
      +ey = M_math2.qmul(ArcGeo.get_ry(g), ca)
      +dx = P.I64.sub(M_math2.qmul(cp, ex), M_math2.qmul(sp, ey))
      +dy = P.I64.add(M_math2.qmul(sp, ex), M_math2.qmul(cp, ey))
      P.Tup2{dx, dy}

def arc_derivative.unpack_106(tup: P.Tup2<P.I64, P.I64>, +g: ArcGeo) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sa, +ca}:
      arc_derivative.unpack_107(M_math2.sincos_turn(ArcGeo.get_phi_turn(g)), g, sa, ca)

def arc_derivative(+g: ArcGeo, +angle_turn: P.I64) -> P.Tup2<P.I64, P.I64>:
  arc_derivative.unpack_106(M_math2.sincos_turn(angle_turn), g)

def arc_steps.if_109(cond: Bool, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 256} : P.I64}
    case False{}:
      n

def arc_steps.if_108(cond: Bool, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      arc_steps.if_109(P.I64.is_gt(n, {P.I64{0, 256} : P.I64}), n)

def arc_steps(+abs_dtheta: P.I64) -> P.I64:
  +n = P.I64.div(P.I64.add(abs_dtheta, {P.I64{0, 363} : P.I64}), {P.I64{0, 364} : P.I64})
  arc_steps.if_108(P.I64.is_lt(n, {P.I64{0, 1} : P.I64}), n)

def arc_emit_cubics.while_exit_111(+k: P.I64, +steps: P.I64, +g: ArcGeo, +x2: P.I64, +y2: P.I64, +prevx: P.I64, +prevy: P.I64, +out: List<&2, M_types2.PCmd>, +st: PState) -> Bool:
  {True{} : Bool}

def arc_emit_cubics.if_112(cond: Bool, +g: ArcGeo, +k1: P.I64, +steps: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(ArcGeo.get_theta1(g), ArcGeo.get_dtheta(g))
    case False{}:
      P.I64.add(ArcGeo.get_theta1(g), P.I64.div(P.I64.mul(ArcGeo.get_dtheta(g), k1), steps))

def arc_emit_cubics.if_113(cond: Bool, +x2: P.I64, +y2: P.I64, +g: ArcGeo, +a1: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{x2, y2}
    case False{}:
      arc_point(g, a1)

@unsafe def arc_emit_cubics.if_117(cond: Bool, +prevx: P.I64, +ex: P.I64, +prevy: P.I64, +ey: P.I64, +k: P.I64, +k1: P.I64, +steps: P.I64, +_fuel_110: Nat, +g: ArcGeo, +x2: P.I64, +y2: P.I64, +out: List<&2, M_types2.PCmd>, +st: PState) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +prevx = ex
      +prevy = ey
      +k = k1
      arc_emit_cubics.while_110(_fuel_110, P.I64.is_lt(k, steps), k, steps, g, x2, y2, prevx, prevy, out, st)

def arc_emit_cubics.unpack_116(tup: P.Tup2<P.I64, P.I64>, +a1: P.I64, +a0: P.I64, +prevx: P.I64, +dx0: P.I64, +prevy: P.I64, +dy0: P.I64, +ex: P.I64, +ey: P.I64, +out: List<&2, M_types2.PCmd>, +st: PState, +k: P.I64, +k1: P.I64, +steps: P.I64, +_fuel_110: Nat, +g: ArcGeo, +x2: P.I64, +y2: P.I64) -> Bool:
  match tup:
    case P.Tup2{+dx1, +dy1}:
      +da = P.I64.div(M_math2.turn_to_rad_q16(P.I64.sub(a1, a0)), {P.I64{0, 3} : P.I64})
      +c1x = P.I64.add(prevx, M_math2.qmul(da, dx0))
      +c1y = P.I64.add(prevy, M_math2.qmul(da, dy0))
      +c2x = P.I64.sub(ex, M_math2.qmul(da, dx1))
      +c2y = P.I64.sub(ey, M_math2.qmul(da, dy1))
      arc_emit_cubics.if_117(Bool.not(emit_pc(out, st, M_types2.pc_cubic(c1x, c1y, c2x, c2y, ex, ey))), prevx, ex, prevy, ey, k, k1, steps, _fuel_110, g, x2, y2, out, st)

def arc_emit_cubics.unpack_115(tup: P.Tup2<P.I64, P.I64>, +g: ArcGeo, +a1: P.I64, +a0: P.I64, +prevx: P.I64, +prevy: P.I64, +ex: P.I64, +ey: P.I64, +out: List<&2, M_types2.PCmd>, +st: PState, +k: P.I64, +k1: P.I64, +steps: P.I64, +_fuel_110: Nat, +x2: P.I64, +y2: P.I64) -> Bool:
  match tup:
    case P.Tup2{+dx0, +dy0}:
      arc_emit_cubics.unpack_116(arc_derivative(g, a1), a1, a0, prevx, dx0, prevy, dy0, ex, ey, out, st, k, k1, steps, _fuel_110, g, x2, y2)

def arc_emit_cubics.unpack_114(tup: P.Tup2<P.I64, P.I64>, +g: ArcGeo, +a0: P.I64, +a1: P.I64, +prevx: P.I64, +prevy: P.I64, +out: List<&2, M_types2.PCmd>, +st: PState, +k: P.I64, +k1: P.I64, +steps: P.I64, +_fuel_110: Nat, +x2: P.I64, +y2: P.I64) -> Bool:
  match tup:
    case P.Tup2{+ex, +ey}:
      arc_emit_cubics.unpack_115(arc_derivative(g, a0), g, a1, a0, prevx, prevy, ex, ey, out, st, k, k1, steps, _fuel_110, x2, y2)

@unsafe def arc_emit_cubics.while_110(_fuel_110: Nat, _cond: Bool, +k: P.I64, +steps: P.I64, +g: ArcGeo, +x2: P.I64, +y2: P.I64, +prevx: P.I64, +prevy: P.I64, +out: List<&2, M_types2.PCmd>, +st: PState) -> Bool:
  match _fuel_110 _cond:
    case 0n _:
      arc_emit_cubics.while_exit_111(k, steps, g, x2, y2, prevx, prevy, out, st)
    case 1n+_ False{}:
      arc_emit_cubics.while_exit_111(k, steps, g, x2, y2, prevx, prevy, out, st)
    case 1n+_fuel_110 True{}:
      +k1 = P.I64.add(k, {P.I64{0, 1} : P.I64})
      +a0 = P.I64.add(ArcGeo.get_theta1(g), P.I64.div(P.I64.mul(ArcGeo.get_dtheta(g), k), steps))
      +a1 = arc_emit_cubics.if_112(P.I64.is_ge(k1, steps), g, k1, steps)
      arc_emit_cubics.unpack_114(arc_emit_cubics.if_113(P.I64.is_ge(k1, steps), x2, y2, g, a1), g, a0, a1, prevx, prevy, out, st, k, k1, steps, _fuel_110, x2, y2)

def arc_emit_cubics(+out: List<&2, M_types2.PCmd>, +st: PState, +g: ArcGeo, +x1: P.I64, +y1: P.I64, +x2: P.I64, +y2: P.I64) -> Bool:
  +steps = arc_steps(M_math2.abs_i64(ArcGeo.get_dtheta(g)))
  +prevx = x1
  +prevy = y1
  +k = {P.I64{0, 0} : P.I64}
  arc_emit_cubics.while_110(U32.to_nat(65536), P.I64.is_lt(k, steps), k, steps, g, x2, y2, prevx, prevy, out, st)

def exec_arc.if_119(cond: Bool, +st: PState, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cx(st), x)
    case False{}:
      x

def exec_arc.if_120(cond: Bool, +st: PState, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(PState.get_cy(st), y)
    case False{}:
      y

def exec_arc.if_123(cond: Bool, +ok: Bool, +out: List<&2, M_types2.PCmd>, +st: PState, +tx: P.I64, +ty: P.I64, +g: ArcGeo) -> Bool:
  match cond:
    case True{}:
      +ok = emit_pc(out, st, M_types2.pc_line(tx, ty))
      _ = reset_ctrl(st)
      ok
    case False{}:
      +ok = arc_emit_cubics(out, st, g, PState.get_cx(st), PState.get_cy(st), tx, ty)
      _ = reset_ctrl(st)
      ok

def exec_arc.if_122(cond: Bool, +ok: Bool, +out: List<&2, M_types2.PCmd>, +st: PState, +tx: P.I64, +ty: P.I64, +rx: P.I64, +ry: P.I64, +rot: P.I64, +large: P.I64, +sweep: P.I64) -> Bool:
  match cond:
    case True{}:
      +ok = emit_pc(out, st, M_types2.pc_line(tx, ty))
      _ = reset_ctrl(st)
      ok
    case False{}:
      +g = arc_geometry(PState.get_cx(st), PState.get_cy(st), rx, ry, rot, P.I64.is_ne(large, {P.I64{0, 0} : P.I64}), P.I64.is_ne(sweep, {P.I64{0, 0} : P.I64}), tx, ty)
      exec_arc.if_123(Bool.not(ArcGeo.get_ok(g)), ok, out, st, tx, ty, g)

def exec_arc.if_121(cond: Bool, +ok: Bool, +st: PState, +tx: P.I64, +ty: P.I64, +rx: P.I64, +ry: P.I64, +out: List<&2, M_types2.PCmd>, +rot: P.I64, +large: P.I64, +sweep: P.I64) -> Bool:
  match cond:
    case True{}:
      +ok = {True{} : Bool}
      _ = reset_ctrl(st)
      ok
    case False{}:
      exec_arc.if_122((P.I64.is_eq(rx, {P.I64{0, 0} : P.I64}) || P.I64.is_eq(ry, {P.I64{0, 0} : P.I64})), ok, out, st, tx, ty, rx, ry, rot, large, sweep)

def exec_arc.if_118(cond: Bool, +rel: Bool, +st: PState, +x: P.I64, +y: P.I64, +rx: P.I64, +ry: P.I64, +out: List<&2, M_types2.PCmd>, +rot: P.I64, +large: P.I64, +sweep: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +tx = exec_arc.if_119(rel, st, x)
      +ty = exec_arc.if_120(rel, st, y)
      +ok = {False{} : Bool}
      exec_arc.if_121((P.I64.is_eq(tx, PState.get_cx(st)) && P.I64.is_eq(ty, PState.get_cy(st))), ok, st, tx, ty, rx, ry, out, rot, large, sweep)

def exec_arc(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +rel: Bool) -> Bool:
  +rx = next_num(d, st)
  +ry = next_num(d, st)
  +rot = next_num(d, st)
  +large = next_flag(d, st)
  +sweep = next_flag(d, st)
  +x = next_num(d, st)
  +y = next_num(d, st)
  exec_arc.if_118(Bool.not(PState.get_ok(st)), rel, st, x, y, rx, ry, out, rot, large, sweep)

def exec_group.if_129(cond: Bool, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  match cond:
    case True{}:
      exec_arc(d, out, st, U32.is_eq(cmd, {97 : U32}))
    case False{}:
      {False{} : Bool}

def exec_group.if_128(cond: Bool, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  match cond:
    case True{}:
      exec_quad(d, out, st, cmd)
    case False{}:
      exec_group.if_129((U32.is_eq(cmd, {65 : U32}) || U32.is_eq(cmd, {97 : U32})), d, out, st, cmd)

def exec_group.if_127(cond: Bool, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  match cond:
    case True{}:
      exec_curve(d, out, st, cmd)
    case False{}:
      exec_group.if_128((((U32.is_eq(cmd, {81 : U32}) || U32.is_eq(cmd, {113 : U32})) || U32.is_eq(cmd, {84 : U32})) || U32.is_eq(cmd, {116 : U32})), d, out, st, cmd)

def exec_group.if_126(cond: Bool, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  match cond:
    case True{}:
      exec_hv(d, out, st, cmd)
    case False{}:
      exec_group.if_127((((U32.is_eq(cmd, {67 : U32}) || U32.is_eq(cmd, {99 : U32})) || U32.is_eq(cmd, {83 : U32})) || U32.is_eq(cmd, {115 : U32})), d, out, st, cmd)

def exec_group.if_125(cond: Bool, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  match cond:
    case True{}:
      exec_line(d, out, st, cmd)
    case False{}:
      exec_group.if_126((((U32.is_eq(cmd, {72 : U32}) || U32.is_eq(cmd, {104 : U32})) || U32.is_eq(cmd, {86 : U32})) || U32.is_eq(cmd, {118 : U32})), d, out, st, cmd)

def exec_group.if_124(cond: Bool, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  match cond:
    case True{}:
      exec_move(d, out, st, cmd)
    case False{}:
      exec_group.if_125((U32.is_eq(cmd, {76 : U32}) || U32.is_eq(cmd, {108 : U32})), d, out, st, cmd)

def exec_group(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  exec_group.if_124((U32.is_eq(cmd, {77 : U32}) || U32.is_eq(cmd, {109 : U32})), d, out, st, cmd)

def exec_close(+out: List<&2, M_types2.PCmd>, +st: PState) -> Bool:
  +ok = emit_pc(out, st, M_types2.pc_close())
  _ = reset_ctrl(st)
  ok

def parse_nonclose.while_exit_131(+st: PState, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +eff: U32, +groups: P.U64) -> Bool:
  P.U64.is_gt(groups, {P.U64{0, 0} : P.U64})

@unsafe def parse_nonclose.if_137(cond: Bool, +eff: U32, +st: PState, +_fuel_130: Nat, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +groups: P.U64) -> Bool:
  match cond:
    case True{}:
      +eff = {108 : U32}
      parse_nonclose.while_130(_fuel_130, PState.get_ok(st), st, d, out, eff, groups)
    case False{}:
      parse_nonclose.while_130(_fuel_130, PState.get_ok(st), st, d, out, eff, groups)

@unsafe def parse_nonclose.if_136(cond: Bool, +eff: U32, +st: PState, +_fuel_130: Nat, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +groups: P.U64) -> Bool:
  match cond:
    case True{}:
      +eff = {76 : U32}
      parse_nonclose.while_130(_fuel_130, PState.get_ok(st), st, d, out, eff, groups)
    case False{}:
      parse_nonclose.if_137(U32.is_eq(eff, {109 : U32}), eff, st, _fuel_130, d, out, groups)

def parse_nonclose.if_135(cond: Bool, +st: PState, +groups: P.U64, +eff: U32, +_fuel_130: Nat, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +groups = P.U64.add(groups, {P.U64{0, 1} : P.U64})
      parse_nonclose.if_136(U32.is_eq(eff, {77 : U32}), eff, st, _fuel_130, d, out, groups)

def parse_nonclose.if_134(cond: Bool, +st: PState, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +eff: U32, +groups: P.U64, +_fuel_130: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      parse_nonclose.if_135(Bool.not(exec_group(d, out, st, eff)), st, groups, eff, _fuel_130, d, out)

def parse_nonclose.if_133(cond: Bool, +st: PState, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +eff: U32, +groups: P.U64, +c: U32, +_fuel_130: Nat) -> Bool:
  match cond:
    case True{}:
      parse_nonclose.while_exit_131(st, d, out, eff, groups)
    case False{}:
      parse_nonclose.if_134(Bool.not(is_num_start(c)), st, d, out, eff, groups, _fuel_130)

def parse_nonclose.if_132(cond: Bool, +st: PState, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +eff: U32, +groups: P.U64, +_fuel_130: Nat) -> Bool:
  match cond:
    case True{}:
      parse_nonclose.while_exit_131(st, d, out, eff, groups)
    case False{}:
      +c = P.List.get_u32(d, P.U64.to_u32(PState.get_i(st)))
      parse_nonclose.if_133(is_cmd(c), st, d, out, eff, groups, c, _fuel_130)

@unsafe def parse_nonclose.while_130(_fuel_130: Nat, _cond: Bool, +st: PState, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +eff: U32, +groups: P.U64) -> Bool:
  match _fuel_130 _cond:
    case 0n _:
      parse_nonclose.while_exit_131(st, d, out, eff, groups)
    case 1n+_ False{}:
      parse_nonclose.while_exit_131(st, d, out, eff, groups)
    case 1n+_fuel_130 True{}:
      parse_nonclose.if_132(P.U64.is_ge(PState.get_i(st), P.U64.from_u32(P.List.len_u32(U32, d))), st, d, out, eff, groups, _fuel_130)

def parse_nonclose(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>, +st: PState, +cmd: U32) -> Bool:
  +eff = cmd
  +groups = {P.U64{0, 0} : P.U64}
  parse_nonclose.while_130(U32.to_nat(65536), PState.get_ok(st), st, d, out, eff, groups)

def parse_svg_d.while_exit_140(+st: PState, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>) -> M_types2.ParseResult:
  {M_types2.ParseResult{PState.get_n(st), PState.get_ok(st)} : M_types2.ParseResult}

@unsafe def parse_svg_d.if_143(cond: Bool, +st: PState, +d: List<&2, U32>, +_fuel_139: Nat, +out: List<&2, M_types2.PCmd>) -> M_types2.ParseResult:
  match cond:
    case True{}:
      bad(PState.get_n(st))
    case False{}:
      parse_svg_d.while_139(_fuel_139, (P.U64.is_lt(PState.get_i(st), P.U64.from_u32(P.List.len_u32(U32, d))) && PState.get_ok(st)), st, d, out)

@unsafe def parse_svg_d.if_144(cond: Bool, +st: PState, +d: List<&2, U32>, +_fuel_139: Nat, +out: List<&2, M_types2.PCmd>) -> M_types2.ParseResult:
  match cond:
    case True{}:
      bad(PState.get_n(st))
    case False{}:
      parse_svg_d.while_139(_fuel_139, (P.U64.is_lt(PState.get_i(st), P.U64.from_u32(P.List.len_u32(U32, d))) && PState.get_ok(st)), st, d, out)

def parse_svg_d.if_142(cond: Bool, +out: List<&2, M_types2.PCmd>, +st: PState, +d: List<&2, U32>, +_fuel_139: Nat, +cmd: U32) -> M_types2.ParseResult:
  match cond:
    case True{}:
      parse_svg_d.if_143(Bool.not(exec_close(out, {PState{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : PState})), st, d, _fuel_139, out)
    case False{}:
      parse_svg_d.if_144(Bool.not(parse_nonclose(d, out, {PState{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : PState}, cmd)), st, d, _fuel_139, out)

def parse_svg_d.if_141(cond: Bool, +st: PState, +cmd: U32, +out: List<&2, M_types2.PCmd>, +d: List<&2, U32>, +_fuel_139: Nat) -> M_types2.ParseResult:
  match cond:
    case True{}:
      bad(PState.get_n(st))
    case False{}:
      parse_svg_d.if_142((U32.is_eq(cmd, {90 : U32}) || U32.is_eq(cmd, {122 : U32})), out, st, d, _fuel_139, cmd)

@unsafe def parse_svg_d.while_139(_fuel_139: Nat, _cond: Bool, +st: PState, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>) -> M_types2.ParseResult:
  match _fuel_139 _cond:
    case 0n _:
      parse_svg_d.while_exit_140(st, d, out)
    case 1n+_ False{}:
      parse_svg_d.while_exit_140(st, d, out)
    case 1n+_fuel_139 True{}:
      +cmd = P.List.get_u32(d, P.U64.to_u32(PState.get_i(st)))
      parse_svg_d.if_141(Bool.not(is_cmd(cmd)), st, cmd, out, d, _fuel_139)

def parse_svg_d.if_138(cond: Bool, +st: PState, +d: List<&2, U32>, +out: List<&2, M_types2.PCmd>) -> M_types2.ParseResult:
  match cond:
    case True{}:
      bad({P.U64{0, 0} : P.U64})
    case False{}:
      parse_svg_d.while_139(U32.to_nat(65536), (P.U64.is_lt(PState.get_i(st), P.U64.from_u32(P.List.len_u32(U32, d))) && PState.get_ok(st)), st, d, out)

def parse_svg_d(+d: List<&2, U32>, +out: List<&2, M_types2.PCmd>) -> M_types2.ParseResult:
  +st = pstate_new()
  parse_svg_d.if_138((P.U64.is_ge(PState.get_i(st), P.U64.from_u32(P.List.len_u32(U32, d))) || (U32.is_ne(P.List.get_u32(d, P.U64.to_u32(PState.get_i(st))), {77 : U32}) && U32.is_ne(P.List.get_u32(d, P.U64.to_u32(PState.get_i(st))), {109 : U32}))), st, d, out)

def wbyte.if_145(cond: Bool, +pos: P.U64, +out: List<&2, U32>, +b: U32) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(pos)), b)
      P.Tup2{P.U64.add(pos, {P.U64{0, 1} : P.U64}), {True{} : Bool}}

def wbyte(+out: List<&2, U32>, +pos: P.U64, +b: U32) -> P.Tup2<P.U64, Bool>:
  wbyte.if_145(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, out))), pos, out, b)

def wu64_dec.while_exit_148(+i: P.U64, +out: List<&2, U32>, +pos: P.U64, +digits: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  P.Tup2{pos, {True{} : Bool}}

@unsafe def wu64_dec.if_150(cond: Bool, +pos: P.U64, +np: P.U64, +i: P.U64, +_fuel_147: Nat, +out: List<&2, U32>, +digits: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +pos = np
      wu64_dec.while_147(_fuel_147, P.U64.is_gt(i, {P.U64{0, 0} : P.U64}), i, out, pos, digits)

def wu64_dec.unpack_149(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +i: P.U64, +_fuel_147: Nat, +out: List<&2, U32>, +digits: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+np, +ok}:
      wu64_dec.if_150(Bool.not(ok), pos, np, i, _fuel_147, out, digits)

@unsafe def wu64_dec.while_147(_fuel_147: Nat, _cond: Bool, +i: P.U64, +out: List<&2, U32>, +pos: P.U64, +digits: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match _fuel_147 _cond:
    case 0n _:
      wu64_dec.while_exit_148(i, out, pos, digits)
    case 1n+_ False{}:
      wu64_dec.while_exit_148(i, out, pos, digits)
    case 1n+_fuel_147 True{}:
      +i = P.U64.sub(i, {P.U64{0, 1} : P.U64})
      wu64_dec.unpack_149(wbyte(out, pos, P.List.get_u32(digits, P.U64.to_u32(i))), pos, i, _fuel_147, out, digits)

def wu64_dec.while_exit_154(+i: P.U64, +out: List<&2, U32>, +pos: P.U64, +digits: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  P.Tup2{pos, {True{} : Bool}}

@unsafe def wu64_dec.if_156(cond: Bool, +pos: P.U64, +np: P.U64, +i: P.U64, +_fuel_153: Nat, +out: List<&2, U32>, +digits: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +pos = np
      wu64_dec.while_153(_fuel_153, P.U64.is_gt(i, {P.U64{0, 0} : P.U64}), i, out, pos, digits)

def wu64_dec.unpack_155(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +i: P.U64, +_fuel_153: Nat, +out: List<&2, U32>, +digits: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+np, +ok}:
      wu64_dec.if_156(Bool.not(ok), pos, np, i, _fuel_153, out, digits)

@unsafe def wu64_dec.while_153(_fuel_153: Nat, _cond: Bool, +i: P.U64, +out: List<&2, U32>, +pos: P.U64, +digits: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match _fuel_153 _cond:
    case 0n _:
      wu64_dec.while_exit_154(i, out, pos, digits)
    case 1n+_ False{}:
      wu64_dec.while_exit_154(i, out, pos, digits)
    case 1n+_fuel_153 True{}:
      +i = P.U64.sub(i, {P.U64{0, 1} : P.U64})
      wu64_dec.unpack_155(wbyte(out, pos, P.List.get_u32(digits, P.U64.to_u32(i))), pos, i, _fuel_153, out, digits)

def wu64_dec.while_exit_152(+v: P.U64, +count: P.U64, +digits: List<&2, U32>, +start: P.U64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  +pos = start
  +i = count
  wu64_dec.while_153(U32.to_nat(65536), P.U64.is_gt(i, {P.U64{0, 0} : P.U64}), i, out, pos, digits)

def wu64_dec.while_151(_fuel_151: Nat, _cond: Bool, +v: P.U64, +count: P.U64, +digits: List<&2, U32>, +start: P.U64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match _fuel_151 _cond:
    case 0n _:
      wu64_dec.while_exit_152(v, count, digits, start, out)
    case 1n+_ False{}:
      wu64_dec.while_exit_152(v, count, digits, start, out)
    case 1n+_fuel_151 True{}:
      +digits = P.List.set_at(U32, digits, U32.to_nat(P.U64.to_u32(count)), ({48 : U32} + P.U64.to_u32(P.U64.mod(v, {P.U64{0, 10} : P.U64})) : U32))
      +v = P.U64.div(v, {P.U64{0, 10} : P.U64})
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      wu64_dec.while_151(_fuel_151, (P.U64.is_gt(v, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(count, {P.U64{0, 20} : P.U64})), v, count, digits, start, out)

def wu64_dec.if_146(cond: Bool, +digits: List<&2, U32>, +count: P.U64, +start: P.U64, +out: List<&2, U32>, +v: P.U64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      +digits = P.List.set_at(U32, digits, U32.to_nat({0 : U32}), {48 : U32})
      +count = {P.U64{0, 1} : P.U64}
      +pos = start
      +i = count
      wu64_dec.while_147(U32.to_nat(65536), P.U64.is_gt(i, {P.U64{0, 0} : P.U64}), i, out, pos, digits)
    case False{}:
      wu64_dec.while_151(U32.to_nat(65536), (P.U64.is_gt(v, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(count, {P.U64{0, 20} : P.U64})), v, count, digits, start, out)

def wu64_dec(+out: List<&2, U32>, +start: P.U64, +v: P.U64) -> P.Tup2<P.U64, Bool>:
  +digits = P.List.repeat(U32, {20 : U32}, {0 : U32})
  +count = {P.U64{0, 0} : P.U64}
  wu64_dec.if_146(P.U64.is_eq(v, {P.U64{0, 0} : P.U64}), digits, count, start, out, v)

def wfrac6.while_exit_158(+div: P.I64, +scaled: P.I64, +out: List<&2, U32>, +pos: P.U64) -> P.Tup2<P.U64, Bool>:
  P.Tup2{pos, {True{} : Bool}}

@unsafe def wfrac6.if_160(cond: Bool, +pos: P.U64, +np: P.U64, +div: P.I64, +_fuel_157: Nat, +scaled: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +pos = np
      +div = P.I64.div(div, {P.I64{0, 10} : P.I64})
      wfrac6.while_157(_fuel_157, P.I64.is_gt(div, {P.I64{0, 0} : P.I64}), div, scaled, out, pos)

def wfrac6.unpack_159(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +div: P.I64, +_fuel_157: Nat, +scaled: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+np, +ok}:
      wfrac6.if_160(Bool.not(ok), pos, np, div, _fuel_157, scaled, out)

@unsafe def wfrac6.while_157(_fuel_157: Nat, _cond: Bool, +div: P.I64, +scaled: P.I64, +out: List<&2, U32>, +pos: P.U64) -> P.Tup2<P.U64, Bool>:
  match _fuel_157 _cond:
    case 0n _:
      wfrac6.while_exit_158(div, scaled, out, pos)
    case 1n+_ False{}:
      wfrac6.while_exit_158(div, scaled, out, pos)
    case 1n+_fuel_157 True{}:
      +d = P.I64.to_u32(P.I64.mod(P.I64.div(scaled, div), {P.I64{0, 10} : P.I64}))
      wfrac6.unpack_159(wbyte(out, pos, ({48 : U32} + d : U32)), pos, div, _fuel_157, scaled, out)

def wfrac6(+out: List<&2, U32>, +start: P.U64, +scaled: P.I64) -> P.Tup2<P.U64, Bool>:
  +pos = start
  +div = {P.I64{0, 100000} : P.I64}
  wfrac6.while_157(U32.to_nat(65536), P.I64.is_gt(div, {P.I64{0, 0} : P.I64}), div, scaled, out, pos)

def wq16.if_161(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(v)
    case False{}:
      v

def wq16.if_169(cond: Bool, +pos: P.U64, +np: P.U64, +fp: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +pos = np
      +scaled = P.I64.div(P.I64.add(P.I64.mul(fp, {P.I64{0, 1000000} : P.I64}), P.I64.div(M_math2.SCALE_Q16(), {P.I64{0, 2} : P.I64})), M_math2.SCALE_Q16())
      wfrac6(out, pos, scaled)

def wq16.unpack_168(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +fp: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+np, +ok1}:
      wq16.if_169(Bool.not(ok1), pos, np, fp, out)

def wq16.if_167(cond: Bool, +pos: P.U64, +out: List<&2, U32>, +np: P.U64, +fp: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {True{} : Bool}}
    case False{}:
      wq16.unpack_168(wbyte(out, pos, {46 : U32}), pos, fp, out)

def wq16.if_166(cond: Bool, +pos: P.U64, +fp: P.I64, +out: List<&2, U32>, +np: P.U64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      wq16.if_167(P.I64.is_eq(fp, {P.I64{0, 0} : P.I64}), pos, out, np, fp)

def wq16.unpack_165(tup: P.Tup2<P.U64, Bool>, +fp: P.I64, +out: List<&2, U32>, +np: P.U64) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+pos, +ok}:
      wq16.if_166(Bool.not(ok), pos, fp, out, np)

def wq16.if_164(cond: Bool, +pos: P.U64, +np: P.U64, +a: P.I64, +out: List<&2, U32>, +ok: Bool) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +pos = np
      +ip = P.I64.div(a, M_math2.SCALE_Q16())
      +fp = P.I64.mod(a, M_math2.SCALE_Q16())
      wq16.unpack_165(wu64_dec(out, pos, P.I64.to_u64(ip)), fp, out, np)

def wq16.unpack_163(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +a: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+np, +ok}:
      wq16.if_164(Bool.not(ok), pos, np, a, out, ok)

def wq16.if_174(cond: Bool, +pos: P.U64, +np: P.U64, +fp: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +pos = np
      +scaled = P.I64.div(P.I64.add(P.I64.mul(fp, {P.I64{0, 1000000} : P.I64}), P.I64.div(M_math2.SCALE_Q16(), {P.I64{0, 2} : P.I64})), M_math2.SCALE_Q16())
      wfrac6(out, pos, scaled)

def wq16.unpack_173(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +fp: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+np, +ok1}:
      wq16.if_174(Bool.not(ok1), pos, np, fp, out)

def wq16.if_172(cond: Bool, +pos: P.U64, +out: List<&2, U32>, +fp: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {True{} : Bool}}
    case False{}:
      wq16.unpack_173(wbyte(out, pos, {46 : U32}), pos, fp, out)

def wq16.if_171(cond: Bool, +pos: P.U64, +fp: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      wq16.if_172(P.I64.is_eq(fp, {P.I64{0, 0} : P.I64}), pos, out, fp)

def wq16.unpack_170(tup: P.Tup2<P.U64, Bool>, +fp: P.I64, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+pos, +ok}:
      wq16.if_171(Bool.not(ok), pos, fp, out)

def wq16.if_162(cond: Bool, +out: List<&2, U32>, +pos: P.U64, +a: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      wq16.unpack_163(wbyte(out, pos, {45 : U32}), pos, a, out)
    case False{}:
      +ip = P.I64.div(a, M_math2.SCALE_Q16())
      +fp = P.I64.mod(a, M_math2.SCALE_Q16())
      wq16.unpack_170(wu64_dec(out, pos, P.I64.to_u64(ip)), fp, out)

def wq16(+out: List<&2, U32>, +start: P.U64, +v: P.I64) -> P.Tup2<P.U64, Bool>:
  +pos = start
  +neg = P.I64.is_lt(v, {P.I64{0, 0} : P.I64})
  +a = wq16.if_161(neg, v)
  wq16.if_162(neg, out, pos, a)

def wspace_q16.if_176(cond: Bool, +pos: P.U64, +out: List<&2, U32>, +v: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      wq16(out, pos, v)

def wspace_q16.unpack_175(tup: P.Tup2<P.U64, Bool>, +out: List<&2, U32>, +v: P.I64) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+pos, +ok}:
      wspace_q16.if_176(Bool.not(ok), pos, out, v)

def wspace_q16(+out: List<&2, U32>, +start: P.U64, +v: P.I64) -> P.Tup2<P.U64, Bool>:
  wspace_q16.unpack_175(wbyte(out, start, {32 : U32}), out, v)

def serialize_cmd.if_179(cond: Bool) -> U32:
  match cond:
    case True{}:
      {76 : U32}
    case False{}:
      {81 : U32}

def serialize_cmd.if_178(cond: Bool, +c: M_types2.PCmd) -> U32:
  match cond:
    case True{}:
      {77 : U32}
    case False{}:
      serialize_cmd.if_179(U32.is_eq(M_types2.PCmd.get_kind(c), {1 : U32}))

def serialize_cmd.if_182(cond: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 4} : P.U64}
    case False{}:
      {P.U64{0, 2} : P.U64}

def serialize_cmd.while_exit_184(+k: P.U64, +cnt: P.U64, +out: List<&2, U32>, +pos: P.U64, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  P.Tup2{pos, {True{} : Bool}}

@unsafe def serialize_cmd.if_186(cond: Bool, +pos: P.U64, +np: P.U64, +k: P.U64, +cnt: P.U64, +_fuel_183: Nat, +out: List<&2, U32>, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +pos = np
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      serialize_cmd.while_183(_fuel_183, P.U64.is_lt(k, cnt), k, cnt, out, pos, c)

def serialize_cmd.unpack_185(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +k: P.U64, +cnt: P.U64, +_fuel_183: Nat, +out: List<&2, U32>, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+np, +ok}:
      serialize_cmd.if_186(Bool.not(ok), pos, np, k, cnt, _fuel_183, out, c)

@unsafe def serialize_cmd.while_183(_fuel_183: Nat, _cond: Bool, +k: P.U64, +cnt: P.U64, +out: List<&2, U32>, +pos: P.U64, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match _fuel_183 _cond:
    case 0n _:
      serialize_cmd.while_exit_184(k, cnt, out, pos, c)
    case 1n+_ False{}:
      serialize_cmd.while_exit_184(k, cnt, out, pos, c)
    case 1n+_fuel_183 True{}:
      serialize_cmd.unpack_185(wspace_q16(out, pos, P.List.get_i64(M_types2.PCmd.get_p(c), P.U64.to_u32(k))), pos, k, cnt, _fuel_183, out, c)

def serialize_cmd.if_181(cond: Bool, +pos: P.U64, +c: M_types2.PCmd, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +cnt = serialize_cmd.if_182(U32.is_eq(M_types2.PCmd.get_kind(c), {2 : U32}))
      +k = {P.U64{0, 0} : P.U64}
      serialize_cmd.while_183(U32.to_nat(65536), P.U64.is_lt(k, cnt), k, cnt, out, pos, c)

def serialize_cmd.unpack_180(tup: P.Tup2<P.U64, Bool>, +c: M_types2.PCmd, +out: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+pos, +ok0}:
      serialize_cmd.if_181(Bool.not(ok0), pos, c, out)

def serialize_cmd.while_exit_191(+k: P.U64, +out: List<&2, U32>, +pos: P.U64, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  P.Tup2{pos, {True{} : Bool}}

@unsafe def serialize_cmd.if_193(cond: Bool, +pos: P.U64, +np: P.U64, +k: P.U64, +_fuel_190: Nat, +out: List<&2, U32>, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +pos = np
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      serialize_cmd.while_190(_fuel_190, P.U64.is_lt(k, {P.U64{0, 6} : P.U64}), k, out, pos, c)

def serialize_cmd.unpack_192(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +k: P.U64, +_fuel_190: Nat, +out: List<&2, U32>, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+np, +ok}:
      serialize_cmd.if_193(Bool.not(ok), pos, np, k, _fuel_190, out, c)

@unsafe def serialize_cmd.while_190(_fuel_190: Nat, _cond: Bool, +k: P.U64, +out: List<&2, U32>, +pos: P.U64, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match _fuel_190 _cond:
    case 0n _:
      serialize_cmd.while_exit_191(k, out, pos, c)
    case 1n+_ False{}:
      serialize_cmd.while_exit_191(k, out, pos, c)
    case 1n+_fuel_190 True{}:
      serialize_cmd.unpack_192(wspace_q16(out, pos, P.List.get_i64(M_types2.PCmd.get_p(c), P.U64.to_u32(k))), pos, k, _fuel_190, out, c)

def serialize_cmd.if_189(cond: Bool, +pos: P.U64, +out: List<&2, U32>, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +k = {P.U64{0, 0} : P.U64}
      serialize_cmd.while_190(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 6} : P.U64}), k, out, pos, c)

def serialize_cmd.unpack_188(tup: P.Tup2<P.U64, Bool>, +out: List<&2, U32>, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+pos, +ok0}:
      serialize_cmd.if_189(Bool.not(ok0), pos, out, c)

def serialize_cmd.if_187(cond: Bool, +out: List<&2, U32>, +start: P.U64, +c: M_types2.PCmd) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      serialize_cmd.unpack_188(wbyte(out, start, {67 : U32}), out, c)
    case False{}:
      wbyte(out, start, {90 : U32})

def serialize_cmd.if_177(cond: Bool, +c: M_types2.PCmd, +out: List<&2, U32>, +start: P.U64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      +letter = serialize_cmd.if_178(U32.is_eq(M_types2.PCmd.get_kind(c), {0 : U32}), c)
      serialize_cmd.unpack_180(wbyte(out, start, letter), c, out)
    case False{}:
      serialize_cmd.if_187(U32.is_eq(M_types2.PCmd.get_kind(c), {3 : U32}), out, start, c)

def serialize_cmd(+c: M_types2.PCmd, +out: List<&2, U32>, +start: P.U64) -> P.Tup2<P.U64, Bool>:
  serialize_cmd.if_177(((U32.is_eq(M_types2.PCmd.get_kind(c), {0 : U32}) || U32.is_eq(M_types2.PCmd.get_kind(c), {1 : U32})) || U32.is_eq(M_types2.PCmd.get_kind(c), {2 : U32})), c, out, start)

def serialize_svg_d.while_exit_195(+i: P.U64, +cmds: List<&2, M_types2.PCmd>, +pos: P.U64, +out: List<&2, U32>) -> P.U64:
  pos

@unsafe def serialize_svg_d.if_201(cond: Bool, +pos: P.U64, +np: P.U64, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_194: Nat, +out: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +pos = np
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      serialize_svg_d.while_194(_fuel_194, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))), i, cmds, pos, out)

def serialize_svg_d.unpack_200(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_194: Nat, +out: List<&2, U32>) -> P.U64:
  match tup:
    case P.Tup2{+np, +ok}:
      serialize_svg_d.if_201(Bool.not(ok), pos, np, i, cmds, _fuel_194, out)

def serialize_svg_d.if_199(cond: Bool, +pos: P.U64, +np: P.U64, +cmds: List<&2, M_types2.PCmd>, +i: P.U64, +out: List<&2, U32>, +ok: Bool, +_fuel_194: Nat) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +pos = np
      serialize_svg_d.unpack_200(serialize_cmd(P.List.get_or(M_types2.PCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd}), out, pos), pos, i, cmds, _fuel_194, out)

def serialize_svg_d.unpack_198(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +cmds: List<&2, M_types2.PCmd>, +i: P.U64, +out: List<&2, U32>, +_fuel_194: Nat) -> P.U64:
  match tup:
    case P.Tup2{+np, +ok}:
      serialize_svg_d.if_199(Bool.not(ok), pos, np, cmds, i, out, ok, _fuel_194)

@unsafe def serialize_svg_d.if_203(cond: Bool, +pos: P.U64, +np: P.U64, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_194: Nat, +out: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +pos = np
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      serialize_svg_d.while_194(_fuel_194, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))), i, cmds, pos, out)

def serialize_svg_d.unpack_202(tup: P.Tup2<P.U64, Bool>, +pos: P.U64, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_194: Nat, +out: List<&2, U32>) -> P.U64:
  match tup:
    case P.Tup2{+np, +ok}:
      serialize_svg_d.if_203(Bool.not(ok), pos, np, i, cmds, _fuel_194, out)

def serialize_svg_d.if_197(cond: Bool, +out: List<&2, U32>, +pos: P.U64, +cmds: List<&2, M_types2.PCmd>, +i: P.U64, +_fuel_194: Nat) -> P.U64:
  match cond:
    case True{}:
      serialize_svg_d.unpack_198(wbyte(out, pos, {32 : U32}), pos, cmds, i, out, _fuel_194)
    case False{}:
      serialize_svg_d.unpack_202(serialize_cmd(P.List.get_or(M_types2.PCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd}), out, pos), pos, i, cmds, _fuel_194, out)

def serialize_svg_d.if_196(cond: Bool, +pos: P.U64, +out: List<&2, U32>, +cmds: List<&2, M_types2.PCmd>, +i: P.U64, +_fuel_194: Nat) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      serialize_svg_d.if_197(P.U64.is_gt(pos, {P.U64{0, 0} : P.U64}), out, pos, cmds, i, _fuel_194)

@unsafe def serialize_svg_d.while_194(_fuel_194: Nat, _cond: Bool, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +pos: P.U64, +out: List<&2, U32>) -> P.U64:
  match _fuel_194 _cond:
    case 0n _:
      serialize_svg_d.while_exit_195(i, cmds, pos, out)
    case 1n+_ False{}:
      serialize_svg_d.while_exit_195(i, cmds, pos, out)
    case 1n+_fuel_194 True{}:
      serialize_svg_d.if_196(U32.is_gt(M_types2.PCmd.get_kind(P.List.get_or(M_types2.PCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})), {4 : U32}), pos, out, cmds, i, _fuel_194)

def serialize_svg_d(+cmds: List<&2, M_types2.PCmd>, +out: List<&2, U32>) -> P.U64:
  +pos = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  serialize_svg_d.while_194(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))), i, cmds, pos, out)
