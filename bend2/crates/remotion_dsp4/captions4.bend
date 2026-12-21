import Base
import ../../rt/prim.bend as P

type CaptionTok is Data:
  CaptionTok{start_ms: P.I64, end_ms: P.I64, str_off: U32, str_len: U32, conf_q16: P.I32}

def CaptionTok.get_start_ms(s: CaptionTok) -> P.I64:
  match s:
    case CaptionTok{start_ms, _, _, _, _}:
      start_ms

def CaptionTok.get_end_ms(s: CaptionTok) -> P.I64:
  match s:
    case CaptionTok{_, end_ms, _, _, _}:
      end_ms

def CaptionTok.get_str_off(s: CaptionTok) -> U32:
  match s:
    case CaptionTok{_, _, str_off, _, _}:
      str_off

def CaptionTok.get_str_len(s: CaptionTok) -> U32:
  match s:
    case CaptionTok{_, _, _, str_len, _}:
      str_len

def CaptionTok.get_conf_q16(s: CaptionTok) -> P.I32:
  match s:
    case CaptionTok{_, _, _, _, conf_q16}:
      conf_q16

type CapParseResult is Data:
  CapParseResult{count: P.U64, pool_len: P.U64, ok: Bool}

def CapParseResult.get_count(s: CapParseResult) -> P.U64:
  match s:
    case CapParseResult{count, _, _}:
      count

def CapParseResult.get_pool_len(s: CapParseResult) -> P.U64:
  match s:
    case CapParseResult{_, pool_len, _}:
      pool_len

def CapParseResult.get_ok(s: CapParseResult) -> Bool:
  match s:
    case CapParseResult{_, _, ok}:
      ok

type TikTokPage is Data:
  TikTokPage{start_ms: P.I64, end_ms: P.I64, tok_start: U32, tok_count: U32}

def TikTokPage.get_start_ms(s: TikTokPage) -> P.I64:
  match s:
    case TikTokPage{start_ms, _, _, _}:
      start_ms

def TikTokPage.get_end_ms(s: TikTokPage) -> P.I64:
  match s:
    case TikTokPage{_, end_ms, _, _}:
      end_ms

def TikTokPage.get_tok_start(s: TikTokPage) -> U32:
  match s:
    case TikTokPage{_, _, tok_start, _}:
      tok_start

def TikTokPage.get_tok_count(s: TikTokPage) -> U32:
  match s:
    case TikTokPage{_, _, _, tok_count}:
      tok_count

type TikTokPageResult is Data:
  TikTokPageResult{count: P.U64, ok: Bool}

def TikTokPageResult.get_count(s: TikTokPageResult) -> P.U64:
  match s:
    case TikTokPageResult{count, _}:
      count

def TikTokPageResult.get_ok(s: TikTokPageResult) -> Bool:
  match s:
    case TikTokPageResult{_, ok}:
      ok

type PoolWrite is Data:
  PoolWrite{new_len: P.U64, off: U32, len: U32, ok: Bool}

def PoolWrite.get_new_len(s: PoolWrite) -> P.U64:
  match s:
    case PoolWrite{new_len, _, _, _}:
      new_len

def PoolWrite.get_off(s: PoolWrite) -> U32:
  match s:
    case PoolWrite{_, off, _, _}:
      off

def PoolWrite.get_len(s: PoolWrite) -> U32:
  match s:
    case PoolWrite{_, _, len, _}:
      len

def PoolWrite.get_ok(s: PoolWrite) -> Bool:
  match s:
    case PoolWrite{_, _, _, ok}:
      ok

type CueSpan is Data:
  CueSpan{start_ms: P.I64, end_ms: P.I64, text_a: P.U64, text_b: P.U64, next_pos: P.U64, ok: Bool}

def CueSpan.get_start_ms(s: CueSpan) -> P.I64:
  match s:
    case CueSpan{start_ms, _, _, _, _, _}:
      start_ms

def CueSpan.get_end_ms(s: CueSpan) -> P.I64:
  match s:
    case CueSpan{_, end_ms, _, _, _, _}:
      end_ms

def CueSpan.get_text_a(s: CueSpan) -> P.U64:
  match s:
    case CueSpan{_, _, text_a, _, _, _}:
      text_a

def CueSpan.get_text_b(s: CueSpan) -> P.U64:
  match s:
    case CueSpan{_, _, _, text_b, _, _}:
      text_b

def CueSpan.get_next_pos(s: CueSpan) -> P.U64:
  match s:
    case CueSpan{_, _, _, _, next_pos, _}:
      next_pos

def CueSpan.get_ok(s: CueSpan) -> Bool:
  match s:
    case CueSpan{_, _, _, _, _, ok}:
      ok

def U32_LIMIT() -> P.U64:
  {P.U64{0, 4294967295} : P.U64}

def find_line_end.while_exit_2(+i: P.U64, +input: List<&2, U32>) -> P.U64:
  i

def find_line_end.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +input: List<&2, U32>) -> P.U64:
  match _fuel_1 _cond:
    case 0n _:
      find_line_end.while_exit_2(i, input)
    case 1n+_ False{}:
      find_line_end.while_exit_2(i, input)
    case 1n+_fuel_1 True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      find_line_end.while_1(_fuel_1, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(i)), {10 : U32})), i, input)

def find_line_end(+input: List<&2, U32>, +start: P.U64) -> P.U64:
  +i = start
  find_line_end.while_1(U32.to_nat(65536), (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(i)), {10 : U32})), i, input)

def advance_line.if_3(cond: Bool, +line_end: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(line_end, {P.U64{0, 1} : P.U64})
    case False{}:
      line_end

def advance_line(+input: List<&2, U32>, +line_end: P.U64) -> P.U64:
  advance_line.if_3(P.U64.is_lt(line_end, P.U64.from_u32(P.List.len_u32(U32, input))), line_end)

def is_blank_byte(+c: U32) -> Bool:
  ((U32.is_eq(c, {32 : U32}) || U32.is_eq(c, {9 : U32})) || U32.is_eq(c, {13 : U32}))

def is_word_space(+c: U32) -> Bool:
  (((U32.is_eq(c, {32 : U32}) || U32.is_eq(c, {9 : U32})) || U32.is_eq(c, {13 : U32})) || U32.is_eq(c, {10 : U32}))

def is_blank_line.while_exit_5(+i: P.U64, +b: P.U64, +input: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def is_blank_line.if_6(cond: Bool, +i: P.U64, +b: P.U64, +input: List<&2, U32>, +_fuel_4: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      is_blank_line.while_4(_fuel_4, (P.U64.is_lt(i, b) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input)))), i, b, input)

@unsafe def is_blank_line.while_4(_fuel_4: Nat, _cond: Bool, +i: P.U64, +b: P.U64, +input: List<&2, U32>) -> Bool:
  match _fuel_4 _cond:
    case 0n _:
      is_blank_line.while_exit_5(i, b, input)
    case 1n+_ False{}:
      is_blank_line.while_exit_5(i, b, input)
    case 1n+_fuel_4 True{}:
      is_blank_line.if_6(Bool.not(is_blank_byte(P.List.get_u32(input, P.U64.to_u32(i)))), i, b, input, _fuel_4)

def is_blank_line(+input: List<&2, U32>, +a: P.U64, +b: P.U64) -> Bool:
  +i = a
  is_blank_line.while_4(U32.to_nat(65536), (P.U64.is_lt(i, b) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input)))), i, b, input)

def skip_blanks.while_exit_8(+pos: P.U64, +input: List<&2, U32>) -> P.U64:
  pos

@unsafe def skip_blanks.if_9(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +le: P.U64, +_fuel_7: Nat) -> P.U64:
  match cond:
    case True{}:
      pos
    case False{}:
      +pos = advance_line(input, le)
      skip_blanks.while_7(_fuel_7, P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))), pos, input)

@unsafe def skip_blanks.while_7(_fuel_7: Nat, _cond: Bool, +pos: P.U64, +input: List<&2, U32>) -> P.U64:
  match _fuel_7 _cond:
    case 0n _:
      skip_blanks.while_exit_8(pos, input)
    case 1n+_ False{}:
      skip_blanks.while_exit_8(pos, input)
    case 1n+_fuel_7 True{}:
      +le = find_line_end(input, pos)
      skip_blanks.if_9(Bool.not(is_blank_line(input, pos, le)), pos, input, le, _fuel_7)

def skip_blanks(+input: List<&2, U32>, +pos_in: P.U64) -> P.U64:
  +pos = pos_in
  skip_blanks.while_7(U32.to_nat(65536), P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))), pos, input)

def trim_range.if_10(cond: Bool, +b: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      b
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, input))

def trim_range.if_11(cond: Bool, +a: P.U64, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      a
    case False{}:
      end

def trim_range.while_exit_15(+end: P.U64, +start: P.U64, +input: List<&2, U32>) -> P.Tup2<P.U64, P.U64>:
  P.Tup2{start, end}

def trim_range.while_14(_fuel_14: Nat, _cond: Bool, +end: P.U64, +start: P.U64, +input: List<&2, U32>) -> P.Tup2<P.U64, P.U64>:
  match _fuel_14 _cond:
    case 0n _:
      trim_range.while_exit_15(end, start, input)
    case 1n+_ False{}:
      trim_range.while_exit_15(end, start, input)
    case 1n+_fuel_14 True{}:
      +end = P.U64.sub(end, {P.U64{0, 1} : P.U64})
      trim_range.while_14(_fuel_14, (P.U64.is_gt(end, start) && is_word_space(P.List.get_u32(input, P.U64.to_u32(P.U64.sub(end, {P.U64{0, 1} : P.U64}))))), end, start, input)

def trim_range.while_exit_13(+start: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.Tup2<P.U64, P.U64>:
  trim_range.while_14(U32.to_nat(65536), (P.U64.is_gt(end, start) && is_word_space(P.List.get_u32(input, P.U64.to_u32(P.U64.sub(end, {P.U64{0, 1} : P.U64}))))), end, start, input)

def trim_range.while_12(_fuel_12: Nat, _cond: Bool, +start: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.Tup2<P.U64, P.U64>:
  match _fuel_12 _cond:
    case 0n _:
      trim_range.while_exit_13(start, end, input)
    case 1n+_ False{}:
      trim_range.while_exit_13(start, end, input)
    case 1n+_fuel_12 True{}:
      +start = P.U64.add(start, {P.U64{0, 1} : P.U64})
      trim_range.while_12(_fuel_12, (P.U64.is_lt(start, end) && is_word_space(P.List.get_u32(input, P.U64.to_u32(start)))), start, end, input)

def trim_range(+input: List<&2, U32>, +a: P.U64, +b: P.U64) -> P.Tup2<P.U64, P.U64>:
  +end = trim_range.if_10(P.U64.is_lt(b, P.U64.from_u32(P.List.len_u32(U32, input))), b, input)
  +start = trim_range.if_11(P.U64.is_lt(a, end), a, end)
  trim_range.while_12(U32.to_nat(65536), (P.U64.is_lt(start, end) && is_word_space(P.List.get_u32(input, P.U64.to_u32(start)))), start, end, input)

def find_arrow.if_16(cond: Bool, +b: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      b
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, input))

def find_arrow.while_exit_18(+i: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.U64:
  end

@unsafe def find_arrow.if_19(cond: Bool, +i: P.U64, +end: P.U64, +_fuel_17: Nat, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      i
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      find_arrow.while_17(_fuel_17, P.U64.is_lt(P.U64.add(i, {P.U64{0, 2} : P.U64}), end), i, end, input)

@unsafe def find_arrow.while_17(_fuel_17: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.U64:
  match _fuel_17 _cond:
    case 0n _:
      find_arrow.while_exit_18(i, end, input)
    case 1n+_ False{}:
      find_arrow.while_exit_18(i, end, input)
    case 1n+_fuel_17 True{}:
      find_arrow.if_19(((U32.is_eq(P.List.get_u32(input, P.U64.to_u32(i)), {45 : U32}) && U32.is_eq(P.List.get_u32(input, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), {45 : U32})) && U32.is_eq(P.List.get_u32(input, P.U64.to_u32(P.U64.add(i, {P.U64{0, 2} : P.U64}))), {62 : U32})), i, end, _fuel_17, input)

def find_arrow(+input: List<&2, U32>, +a: P.U64, +b: P.U64) -> P.U64:
  +end = find_arrow.if_16(P.U64.is_lt(b, P.U64.from_u32(P.List.len_u32(U32, input))), b, input)
  +i = a
  find_arrow.while_17(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 2} : P.U64}), end), i, end, input)

def is_numeric_line.while_exit_21(+i: P.U64, +b: P.U64, +input: List<&2, U32>, +digits: P.U64) -> Bool:
  P.U64.is_gt(digits, {P.U64{0, 0} : P.U64})

@unsafe def is_numeric_line.if_23(cond: Bool, +i: P.U64, +b: P.U64, +input: List<&2, U32>, +_fuel_20: Nat, +digits: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      is_numeric_line.while_20(_fuel_20, (P.U64.is_lt(i, b) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input)))), i, b, input, digits)

@unsafe def is_numeric_line.if_22(cond: Bool, +digits: P.U64, +i: P.U64, +b: P.U64, +input: List<&2, U32>, +_fuel_20: Nat, +c: U32) -> Bool:
  match cond:
    case True{}:
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      is_numeric_line.while_20(_fuel_20, (P.U64.is_lt(i, b) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input)))), i, b, input, digits)
    case False{}:
      is_numeric_line.if_23(Bool.not(is_blank_byte(c)), i, b, input, _fuel_20, digits)

@unsafe def is_numeric_line.while_20(_fuel_20: Nat, _cond: Bool, +i: P.U64, +b: P.U64, +input: List<&2, U32>, +digits: P.U64) -> Bool:
  match _fuel_20 _cond:
    case 0n _:
      is_numeric_line.while_exit_21(i, b, input, digits)
    case 1n+_ False{}:
      is_numeric_line.while_exit_21(i, b, input, digits)
    case 1n+_fuel_20 True{}:
      +c = P.List.get_u32(input, P.U64.to_u32(i))
      is_numeric_line.if_22((U32.is_ge(c, {48 : U32}) && U32.is_le(c, {57 : U32})), digits, i, b, input, _fuel_20, c)

def is_numeric_line(+input: List<&2, U32>, +a: P.U64, +b: P.U64) -> Bool:
  +i = a
  +digits = {P.U64{0, 0} : P.U64}
  is_numeric_line.while_20(U32.to_nat(65536), (P.U64.is_lt(i, b) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input)))), i, b, input, digits)

def parse_digits.while_exit_25(+i: P.U64, +end: P.U64, +input: List<&2, U32>, +val: P.I64) -> P.Tup2<P.I64, P.U64>:
  P.Tup2{val, i}

@unsafe def parse_digits.if_27(cond: Bool, +i: P.U64, +val: P.I64, +c: U32, +end: P.U64, +input: List<&2, U32>, +_fuel_24: Nat) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 1000000000} : P.I64}, i}
    case False{}:
      +val = P.I64.add(P.I64.mul(val, {P.I64{0, 10} : P.I64}), P.I64.from_u32((c - {48 : U32} : U32)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_digits.while_24(_fuel_24, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input)))), i, end, input, val)

def parse_digits.if_26(cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>, +val: P.I64, +c: U32, +_fuel_24: Nat) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      parse_digits.while_exit_25(i, end, input, val)
    case False{}:
      parse_digits.if_27(P.I64.is_gt(val, {P.I64{0, 100000000} : P.I64}), i, val, c, end, input, _fuel_24)

@unsafe def parse_digits.while_24(_fuel_24: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>, +val: P.I64) -> P.Tup2<P.I64, P.U64>:
  match _fuel_24 _cond:
    case 0n _:
      parse_digits.while_exit_25(i, end, input, val)
    case 1n+_ False{}:
      parse_digits.while_exit_25(i, end, input, val)
    case 1n+_fuel_24 True{}:
      +c = P.List.get_u32(input, P.U64.to_u32(i))
      parse_digits.if_26((U32.is_lt(c, {48 : U32}) || U32.is_gt(c, {57 : U32})), i, end, input, val, c, _fuel_24)

def parse_digits(+input: List<&2, U32>, +start: P.U64, +end: P.U64) -> P.Tup2<P.I64, P.U64>:
  +i = start
  +val = {P.I64{0, 0} : P.I64}
  parse_digits.while_24(U32.to_nat(65536), (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input)))), i, end, input, val)

def parse_timestamp.if_28(cond: Bool, +b: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      b
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, input))

def parse_timestamp.if_40(cond: Bool, +v0: P.I64, +v1: P.I64, +v2: P.I64, +v3: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      P.Tup2{P.I64.add(P.I64.add(P.I64.add(P.I64.mul(v0, {P.I64{0, 3600000} : P.I64}), P.I64.mul(v1, {P.I64{0, 60000} : P.I64})), P.I64.mul(v2, {P.I64{0, 1000} : P.I64})), v3), {True{} : Bool}}

def parse_timestamp.unpack_39(tup: P.Tup2<P.I64, P.U64>, +p2: P.U64, +v0: P.I64, +v1: P.I64, +v2: P.I64) -> P.Tup2<P.I64, Bool>:
  match tup:
    case P.Tup2{+v3, +p3}:
      parse_timestamp.if_40(P.U64.is_eq(p3, P.U64.add(p2, {P.U64{0, 1} : P.U64})), v0, v1, v2, v3)

def parse_timestamp.if_38(cond: Bool, +input: List<&2, U32>, +p2: P.U64, +end: P.U64, +v0: P.I64, +v1: P.I64, +v2: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      parse_timestamp.unpack_39(parse_digits(input, P.U64.add(p2, {P.U64{0, 1} : P.U64}), end), p2, v0, v1, v2)

def parse_timestamp.if_37(cond: Bool, +input: List<&2, U32>, +p2: P.U64, +end: P.U64, +v0: P.I64, +v1: P.I64, +v2: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      +ms_sep = P.List.get_u32(input, P.U64.to_u32(p2))
      parse_timestamp.if_38((U32.is_ne(ms_sep, {44 : U32}) && U32.is_ne(ms_sep, {46 : U32})), input, p2, end, v0, v1, v2)

def parse_timestamp.unpack_36(tup: P.Tup2<P.I64, P.U64>, +p1: P.U64, +end: P.U64, +input: List<&2, U32>, +v0: P.I64, +v1: P.I64) -> P.Tup2<P.I64, Bool>:
  match tup:
    case P.Tup2{+v2, +p2}:
      parse_timestamp.if_37((P.U64.is_eq(p2, P.U64.add(p1, {P.U64{0, 1} : P.U64})) || P.U64.is_ge(p2, end)), input, p2, end, v0, v1, v2)

def parse_timestamp.if_43(cond: Bool, +v0: P.I64, +v1: P.I64, +v2: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      P.Tup2{P.I64.add(P.I64.add(P.I64.mul(v0, {P.I64{0, 60000} : P.I64}), P.I64.mul(v1, {P.I64{0, 1000} : P.I64})), v2), {True{} : Bool}}

def parse_timestamp.unpack_42(tup: P.Tup2<P.I64, P.U64>, +p1: P.U64, +v0: P.I64, +v1: P.I64) -> P.Tup2<P.I64, Bool>:
  match tup:
    case P.Tup2{+v2, +p2}:
      parse_timestamp.if_43(P.U64.is_eq(p2, P.U64.add(p1, {P.U64{0, 1} : P.U64})), v0, v1, v2)

def parse_timestamp.if_41(cond: Bool, +input: List<&2, U32>, +p1: P.U64, +end: P.U64, +v0: P.I64, +v1: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      parse_timestamp.unpack_42(parse_digits(input, P.U64.add(p1, {P.U64{0, 1} : P.U64}), end), p1, v0, v1)
    case False{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {False{} : Bool}}

def parse_timestamp.if_35(cond: Bool, +input: List<&2, U32>, +p1: P.U64, +end: P.U64, +v0: P.I64, +v1: P.I64, +sep: U32) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      parse_timestamp.unpack_36(parse_digits(input, P.U64.add(p1, {P.U64{0, 1} : P.U64}), end), p1, end, input, v0, v1)
    case False{}:
      parse_timestamp.if_41((U32.is_eq(sep, {44 : U32}) || U32.is_eq(sep, {46 : U32})), input, p1, end, v0, v1)

def parse_timestamp.if_34(cond: Bool, +input: List<&2, U32>, +p1: P.U64, +end: P.U64, +v0: P.I64, +v1: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      +sep = P.List.get_u32(input, P.U64.to_u32(p1))
      parse_timestamp.if_35(U32.is_eq(sep, {58 : U32}), input, p1, end, v0, v1, sep)

def parse_timestamp.unpack_33(tup: P.Tup2<P.I64, P.U64>, +p0: P.U64, +end: P.U64, +input: List<&2, U32>, +v0: P.I64) -> P.Tup2<P.I64, Bool>:
  match tup:
    case P.Tup2{+v1, +p1}:
      parse_timestamp.if_34((P.U64.is_eq(p1, P.U64.add(p0, {P.U64{0, 1} : P.U64})) || P.U64.is_ge(p1, end)), input, p1, end, v0, v1)

def parse_timestamp.if_32(cond: Bool, +input: List<&2, U32>, +p0: P.U64, +end: P.U64, +v0: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      parse_timestamp.unpack_33(parse_digits(input, P.U64.add(p0, {P.U64{0, 1} : P.U64}), end), p0, end, input, v0)

def parse_timestamp.unpack_31(tup: P.Tup2<P.I64, P.U64>, +pos: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.Tup2<P.I64, Bool>:
  match tup:
    case P.Tup2{+v0, +p0}:
      parse_timestamp.if_32(((P.U64.is_eq(p0, pos) || P.U64.is_ge(p0, end)) || U32.is_ne(P.List.get_u32(input, P.U64.to_u32(p0)), {58 : U32})), input, p0, end, v0)

def parse_timestamp.while_exit_30(+pos: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.Tup2<P.I64, Bool>:
  parse_timestamp.unpack_31(parse_digits(input, pos, end), pos, end, input)

def parse_timestamp.while_29(_fuel_29: Nat, _cond: Bool, +pos: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.Tup2<P.I64, Bool>:
  match _fuel_29 _cond:
    case 0n _:
      parse_timestamp.while_exit_30(pos, end, input)
    case 1n+_ False{}:
      parse_timestamp.while_exit_30(pos, end, input)
    case 1n+_fuel_29 True{}:
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      parse_timestamp.while_29(_fuel_29, (P.U64.is_lt(pos, end) && is_blank_byte(P.List.get_u32(input, P.U64.to_u32(pos)))), pos, end, input)

def parse_timestamp(+input: List<&2, U32>, +a: P.U64, +b: P.U64) -> P.Tup2<P.I64, Bool>:
  +end = parse_timestamp.if_28(P.U64.is_lt(b, P.U64.from_u32(P.List.len_u32(U32, input))), b, input)
  +pos = a
  parse_timestamp.while_29(U32.to_nat(65536), (P.U64.is_lt(pos, end) && is_blank_byte(P.List.get_u32(input, P.U64.to_u32(pos)))), pos, end, input)

def copy_range_to_pool.if_44(cond: Bool, +b: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      b
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, input))

def copy_range_to_pool.if_45(cond: Bool, +a: P.U64, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      a
    case False{}:
      end

def copy_range_to_pool.while_exit_51(+i: P.U64, +end: P.U64, +skip_cr: Bool, +input: List<&2, U32>, +pool: List<&2, U32>, +w: P.U64, +off: P.U64, +need: P.U64) -> PoolWrite:
  {PoolWrite{w, P.U64.to_u32(off), P.U64.to_u32(need), {True{} : Bool}} : PoolWrite}

@unsafe def copy_range_to_pool.if_52(cond: Bool, +pool: List<&2, U32>, +w: P.U64, +input: List<&2, U32>, +i: P.U64, +end: P.U64, +_fuel_50: Nat, +skip_cr: Bool, +off: P.U64, +need: P.U64) -> PoolWrite:
  match cond:
    case True{}:
      +pool = P.List.set_at(U32, pool, U32.to_nat(P.U64.to_u32(w)), P.List.get_u32(input, P.U64.to_u32(i)))
      +w = P.U64.add(w, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_range_to_pool.while_50(_fuel_50, P.U64.is_lt(i, end), i, end, skip_cr, input, pool, w, off, need)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_range_to_pool.while_50(_fuel_50, P.U64.is_lt(i, end), i, end, skip_cr, input, pool, w, off, need)

@unsafe def copy_range_to_pool.while_50(_fuel_50: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +skip_cr: Bool, +input: List<&2, U32>, +pool: List<&2, U32>, +w: P.U64, +off: P.U64, +need: P.U64) -> PoolWrite:
  match _fuel_50 _cond:
    case 0n _:
      copy_range_to_pool.while_exit_51(i, end, skip_cr, input, pool, w, off, need)
    case 1n+_ False{}:
      copy_range_to_pool.while_exit_51(i, end, skip_cr, input, pool, w, off, need)
    case 1n+_fuel_50 True{}:
      copy_range_to_pool.if_52(Bool.not((skip_cr && U32.is_eq(P.List.get_u32(input, P.U64.to_u32(i)), {13 : U32}))), pool, w, input, i, end, _fuel_50, skip_cr, off, need)

def copy_range_to_pool.if_49(cond: Bool, +pool_len: P.U64, +i: P.U64, +start: P.U64, +end: P.U64, +skip_cr: Bool, +input: List<&2, U32>, +pool: List<&2, U32>, +need: P.U64) -> PoolWrite:
  match cond:
    case True{}:
      {PoolWrite{pool_len, {0 : U32}, {0 : U32}, {False{} : Bool}} : PoolWrite}
    case False{}:
      +off = pool_len
      +w = pool_len
      +i = start
      copy_range_to_pool.while_50(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, skip_cr, input, pool, w, off, need)

def copy_range_to_pool.if_48(cond: Bool, +pool_len: P.U64, +need: P.U64, +pool: List<&2, U32>, +i: P.U64, +start: P.U64, +end: P.U64, +skip_cr: Bool, +input: List<&2, U32>) -> PoolWrite:
  match cond:
    case True{}:
      {PoolWrite{pool_len, {0 : U32}, {0 : U32}, {False{} : Bool}} : PoolWrite}
    case False{}:
      copy_range_to_pool.if_49(P.U64.is_gt(P.U64.add(pool_len, need), P.U64.from_u32(P.List.len_u32(U32, pool))), pool_len, i, start, end, skip_cr, input, pool, need)

def copy_range_to_pool.while_exit_47(+i: P.U64, +end: P.U64, +skip_cr: Bool, +input: List<&2, U32>, +need: P.U64, +pool_len: P.U64, +pool: List<&2, U32>, +start: P.U64) -> PoolWrite:
  copy_range_to_pool.if_48((P.U64.is_gt(pool_len, U32_LIMIT()) || P.U64.is_gt(need, P.U64.sub(U32_LIMIT(), pool_len))), pool_len, need, pool, i, start, end, skip_cr, input)

@unsafe def copy_range_to_pool.if_53(cond: Bool, +need: P.U64, +i: P.U64, +end: P.U64, +_fuel_46: Nat, +skip_cr: Bool, +input: List<&2, U32>, +pool_len: P.U64, +pool: List<&2, U32>, +start: P.U64) -> PoolWrite:
  match cond:
    case True{}:
      +need = P.U64.add(need, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_range_to_pool.while_46(_fuel_46, P.U64.is_lt(i, end), i, end, skip_cr, input, need, pool_len, pool, start)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_range_to_pool.while_46(_fuel_46, P.U64.is_lt(i, end), i, end, skip_cr, input, need, pool_len, pool, start)

@unsafe def copy_range_to_pool.while_46(_fuel_46: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +skip_cr: Bool, +input: List<&2, U32>, +need: P.U64, +pool_len: P.U64, +pool: List<&2, U32>, +start: P.U64) -> PoolWrite:
  match _fuel_46 _cond:
    case 0n _:
      copy_range_to_pool.while_exit_47(i, end, skip_cr, input, need, pool_len, pool, start)
    case 1n+_ False{}:
      copy_range_to_pool.while_exit_47(i, end, skip_cr, input, need, pool_len, pool, start)
    case 1n+_fuel_46 True{}:
      copy_range_to_pool.if_53(Bool.not((skip_cr && U32.is_eq(P.List.get_u32(input, P.U64.to_u32(i)), {13 : U32}))), need, i, end, _fuel_46, skip_cr, input, pool_len, pool, start)

def copy_range_to_pool(+input: List<&2, U32>, +a: P.U64, +b: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +skip_cr: Bool) -> PoolWrite:
  +end = copy_range_to_pool.if_44(P.U64.is_lt(b, P.U64.from_u32(P.List.len_u32(U32, input))), b, input)
  +start = copy_range_to_pool.if_45(P.U64.is_lt(a, end), a, end)
  +need = {P.U64{0, 0} : P.U64}
  +i = start
  copy_range_to_pool.while_46(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, skip_cr, input, need, pool_len, pool, start)

def scan_text_lines.while_exit_55(+p: P.U64, +input: List<&2, U32>, +text_end: P.U64) -> P.Tup2<P.U64, P.U64>:
  P.Tup2{text_end, p}

@unsafe def scan_text_lines.if_56(cond: Bool, +p: P.U64, +input: List<&2, U32>, +text_end: P.U64, +le: P.U64, +_fuel_54: Nat) -> P.Tup2<P.U64, P.U64>:
  match cond:
    case True{}:
      scan_text_lines.while_exit_55(p, input, text_end)
    case False{}:
      +text_end = le
      +p = advance_line(input, le)
      scan_text_lines.while_54(_fuel_54, P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, input))), p, input, text_end)

@unsafe def scan_text_lines.while_54(_fuel_54: Nat, _cond: Bool, +p: P.U64, +input: List<&2, U32>, +text_end: P.U64) -> P.Tup2<P.U64, P.U64>:
  match _fuel_54 _cond:
    case 0n _:
      scan_text_lines.while_exit_55(p, input, text_end)
    case 1n+_ False{}:
      scan_text_lines.while_exit_55(p, input, text_end)
    case 1n+_fuel_54 True{}:
      +le = find_line_end(input, p)
      scan_text_lines.if_56(is_blank_line(input, p, le), p, input, text_end, le, _fuel_54)

def scan_text_lines(+input: List<&2, U32>, +start: P.U64) -> P.Tup2<P.U64, P.U64>:
  +p = start
  +text_end = start
  scan_text_lines.while_54(U32.to_nat(65536), P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, input))), p, input, text_end)

def count_words_skip_tags.if_57(cond: Bool, +b: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      b
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, input))

def count_words_skip_tags.if_58(cond: Bool, +a: P.U64, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      a
    case False{}:
      end

def count_words_skip_tags.while_exit_60(+i: P.U64, +end: P.U64, +input: List<&2, U32>, +in_word: Bool, +n: P.U64) -> P.U64:
  n

def count_words_skip_tags.if_64(cond: Bool, +j: P.U64, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(j, {P.U64{0, 1} : P.U64})
    case False{}:
      end

@unsafe def count_words_skip_tags.while_exit_63(+j: P.U64, +end: P.U64, +input: List<&2, U32>, +i: P.U64, +_fuel_59: Nat, +in_word: Bool, +n: P.U64) -> P.U64:
  +i = count_words_skip_tags.if_64(P.U64.is_lt(j, end), j, end)
  count_words_skip_tags.while_59(_fuel_59, P.U64.is_lt(i, end), i, end, input, in_word, n)

def count_words_skip_tags.while_62(_fuel_62: Nat, _cond: Bool, +j: P.U64, +end: P.U64, +input: List<&2, U32>, +i: P.U64, +_fuel_59: Nat, +in_word: Bool, +n: P.U64) -> P.U64:
  match _fuel_62 _cond:
    case 0n _:
      count_words_skip_tags.while_exit_63(j, end, input, i, _fuel_59, in_word, n)
    case 1n+_ False{}:
      count_words_skip_tags.while_exit_63(j, end, input, i, _fuel_59, in_word, n)
    case 1n+_fuel_62 True{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      count_words_skip_tags.while_62(_fuel_62, (P.U64.is_lt(j, end) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(j)), {62 : U32})), j, end, input, i, _fuel_59, in_word, n)

@unsafe def count_words_skip_tags.if_66(cond: Bool, +n: P.U64, +in_word: Bool, +i: P.U64, +end: P.U64, +_fuel_59: Nat, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      +n = P.U64.add(n, {P.U64{0, 1} : P.U64})
      +in_word = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_words_skip_tags.while_59(_fuel_59, P.U64.is_lt(i, end), i, end, input, in_word, n)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_words_skip_tags.while_59(_fuel_59, P.U64.is_lt(i, end), i, end, input, in_word, n)

@unsafe def count_words_skip_tags.if_65(cond: Bool, +in_word: Bool, +i: P.U64, +end: P.U64, +_fuel_59: Nat, +input: List<&2, U32>, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      +in_word = {False{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_words_skip_tags.while_59(_fuel_59, P.U64.is_lt(i, end), i, end, input, in_word, n)
    case False{}:
      count_words_skip_tags.if_66(Bool.not(in_word), n, in_word, i, end, _fuel_59, input)

def count_words_skip_tags.if_61(cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>, +_fuel_59: Nat, +in_word: Bool, +n: P.U64, +c: U32) -> P.U64:
  match cond:
    case True{}:
      +j = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_words_skip_tags.while_62(U32.to_nat(65536), (P.U64.is_lt(j, end) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(j)), {62 : U32})), j, end, input, i, _fuel_59, in_word, n)
    case False{}:
      count_words_skip_tags.if_65(is_word_space(c), in_word, i, end, _fuel_59, input, n)

@unsafe def count_words_skip_tags.while_59(_fuel_59: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>, +in_word: Bool, +n: P.U64) -> P.U64:
  match _fuel_59 _cond:
    case 0n _:
      count_words_skip_tags.while_exit_60(i, end, input, in_word, n)
    case 1n+_ False{}:
      count_words_skip_tags.while_exit_60(i, end, input, in_word, n)
    case 1n+_fuel_59 True{}:
      +c = P.List.get_u32(input, P.U64.to_u32(i))
      count_words_skip_tags.if_61(U32.is_eq(c, {60 : U32}), i, end, input, _fuel_59, in_word, n, c)

def count_words_skip_tags(+input: List<&2, U32>, +a: P.U64, +b: P.U64) -> P.U64:
  +end = count_words_skip_tags.if_57(P.U64.is_lt(b, P.U64.from_u32(P.List.len_u32(U32, input))), b, input)
  +i = count_words_skip_tags.if_58(P.U64.is_lt(a, end), a, end)
  +n = {P.U64{0, 0} : P.U64}
  +in_word = {False{} : Bool}
  count_words_skip_tags.while_59(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, input, in_word, n)

def skip_to_word.while_exit_68(+i: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.U64:
  i

def skip_to_word.if_72(cond: Bool, +j: P.U64, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(j, {P.U64{0, 1} : P.U64})
    case False{}:
      end

@unsafe def skip_to_word.while_exit_71(+j: P.U64, +end: P.U64, +input: List<&2, U32>, +i: P.U64, +_fuel_67: Nat) -> P.U64:
  +i = skip_to_word.if_72(P.U64.is_lt(j, end), j, end)
  skip_to_word.while_67(_fuel_67, P.U64.is_lt(i, end), i, end, input)

def skip_to_word.while_70(_fuel_70: Nat, _cond: Bool, +j: P.U64, +end: P.U64, +input: List<&2, U32>, +i: P.U64, +_fuel_67: Nat) -> P.U64:
  match _fuel_70 _cond:
    case 0n _:
      skip_to_word.while_exit_71(j, end, input, i, _fuel_67)
    case 1n+_ False{}:
      skip_to_word.while_exit_71(j, end, input, i, _fuel_67)
    case 1n+_fuel_70 True{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      skip_to_word.while_70(_fuel_70, (P.U64.is_lt(j, end) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(j)), {62 : U32})), j, end, input, i, _fuel_67)

@unsafe def skip_to_word.if_73(cond: Bool, +i: P.U64, +end: P.U64, +_fuel_67: Nat, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      skip_to_word.while_67(_fuel_67, P.U64.is_lt(i, end), i, end, input)
    case False{}:
      i

def skip_to_word.if_69(cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>, +_fuel_67: Nat, +c: U32) -> P.U64:
  match cond:
    case True{}:
      +j = P.U64.add(i, {P.U64{0, 1} : P.U64})
      skip_to_word.while_70(U32.to_nat(65536), (P.U64.is_lt(j, end) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(j)), {62 : U32})), j, end, input, i, _fuel_67)
    case False{}:
      skip_to_word.if_73(is_word_space(c), i, end, _fuel_67, input)

@unsafe def skip_to_word.while_67(_fuel_67: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.U64:
  match _fuel_67 _cond:
    case 0n _:
      skip_to_word.while_exit_68(i, end, input)
    case 1n+_ False{}:
      skip_to_word.while_exit_68(i, end, input)
    case 1n+_fuel_67 True{}:
      +c = P.List.get_u32(input, P.U64.to_u32(i))
      skip_to_word.if_69(U32.is_eq(c, {60 : U32}), i, end, input, _fuel_67, c)

def skip_to_word(+input: List<&2, U32>, +start: P.U64, +end: P.U64) -> P.U64:
  +i = start
  skip_to_word.while_67(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, input)

def copy_word_to_pool.while_exit_75(+i: P.U64, +end: P.U64, +input: List<&2, U32>, +w: P.U64, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  P.Tup3{i, w, {True{} : Bool}}

def copy_word_to_pool.if_79(cond: Bool, +j: P.U64, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(j, {P.U64{0, 1} : P.U64})
    case False{}:
      end

@unsafe def copy_word_to_pool.while_exit_78(+j: P.U64, +end: P.U64, +input: List<&2, U32>, +i: P.U64, +_fuel_74: Nat, +w: P.U64, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  +i = copy_word_to_pool.if_79(P.U64.is_lt(j, end), j, end)
  copy_word_to_pool.while_74(_fuel_74, P.U64.is_lt(i, end), i, end, input, w, pool)

def copy_word_to_pool.while_77(_fuel_77: Nat, _cond: Bool, +j: P.U64, +end: P.U64, +input: List<&2, U32>, +i: P.U64, +_fuel_74: Nat, +w: P.U64, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match _fuel_77 _cond:
    case 0n _:
      copy_word_to_pool.while_exit_78(j, end, input, i, _fuel_74, w, pool)
    case 1n+_ False{}:
      copy_word_to_pool.while_exit_78(j, end, input, i, _fuel_74, w, pool)
    case 1n+_fuel_77 True{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      copy_word_to_pool.while_77(_fuel_77, (P.U64.is_lt(j, end) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(j)), {62 : U32})), j, end, input, i, _fuel_74, w, pool)

@unsafe def copy_word_to_pool.if_81(cond: Bool, +i: P.U64, +w: P.U64, +pool: List<&2, U32>, +c: U32, +end: P.U64, +_fuel_74: Nat, +input: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{i, w, {False{} : Bool}}
    case False{}:
      +pool = P.List.set_at(U32, pool, U32.to_nat(P.U64.to_u32(w)), c)
      +w = P.U64.add(w, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_word_to_pool.while_74(_fuel_74, P.U64.is_lt(i, end), i, end, input, w, pool)

def copy_word_to_pool.if_80(cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>, +w: P.U64, +pool: List<&2, U32>, +c: U32, +_fuel_74: Nat) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      copy_word_to_pool.while_exit_75(i, end, input, w, pool)
    case False{}:
      copy_word_to_pool.if_81(P.U64.is_ge(w, P.U64.from_u32(P.List.len_u32(U32, pool))), i, w, pool, c, end, _fuel_74, input)

def copy_word_to_pool.if_76(cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>, +_fuel_74: Nat, +w: P.U64, +pool: List<&2, U32>, +c: U32) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      +j = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_word_to_pool.while_77(U32.to_nat(65536), (P.U64.is_lt(j, end) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(j)), {62 : U32})), j, end, input, i, _fuel_74, w, pool)
    case False{}:
      copy_word_to_pool.if_80(is_word_space(c), i, end, input, w, pool, c, _fuel_74)

@unsafe def copy_word_to_pool.while_74(_fuel_74: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +input: List<&2, U32>, +w: P.U64, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match _fuel_74 _cond:
    case 0n _:
      copy_word_to_pool.while_exit_75(i, end, input, w, pool)
    case 1n+_ False{}:
      copy_word_to_pool.while_exit_75(i, end, input, w, pool)
    case 1n+_fuel_74 True{}:
      +c = P.List.get_u32(input, P.U64.to_u32(i))
      copy_word_to_pool.if_76(U32.is_eq(c, {60 : U32}), i, end, input, _fuel_74, w, pool, c)

def copy_word_to_pool(+input: List<&2, U32>, +start: P.U64, +end: P.U64, +pool: List<&2, U32>, +pool_len: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  +i = start
  +w = pool_len
  copy_word_to_pool.while_74(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, input, w, pool)

def word_times.if_83(cond: Bool, +ws: P.I64, +we: P.I64) -> P.I64:
  match cond:
    case True{}:
      ws
    case False{}:
      we

def word_times.if_82(cond: Bool, +start_ms: P.I64, +end_ms: P.I64, +w: P.U64, +nw: P.U64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{start_ms, end_ms}
    case False{}:
      +dur = P.I64.sub(end_ms, start_ms)
      +ws = P.I64.add(start_ms, P.I64.div(P.I64.mul(dur, P.I64.from_u64(w)), P.I64.from_u64(nw)))
      +we = P.I64.add(start_ms, P.I64.div(P.I64.mul(dur, P.I64.from_u64(P.U64.add(w, {P.U64{0, 1} : P.U64}))), P.I64.from_u64(nw)))
      P.Tup2{ws, word_times.if_83(P.I64.is_lt(we, ws), ws, we)}

def word_times(+start_ms: P.I64, +end_ms: P.I64, +w: P.U64, +nw: P.U64) -> P.Tup2<P.I64, P.I64>:
  word_times.if_82(P.U64.is_eq(nw, {P.U64{0, 0} : P.U64}), start_ms, end_ms, w, nw)

def emit_words_even.if_84(cond: Bool, +b_in: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      b_in
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, input))

def emit_words_even.if_85(cond: Bool, +a_in: P.U64, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      a_in
    case False{}:
      end

def emit_words_even.while_exit_88(+w: P.U64, +nw: P.U64, +i: P.U64, +input: List<&2, U32>, +end: P.U64, +plen: P.U64, +pool: List<&2, U32>, +count: P.U64, +out: List<&2, CaptionTok>, +start_ms: P.I64, +end_ms: P.I64) -> P.Tup3<P.U64, P.U64, Bool>:
  P.Tup3{count, plen, {True{} : Bool}}

@unsafe def emit_words_even.unpack_93(tup: P.Tup2<P.I64, P.I64>, +out: List<&2, CaptionTok>, +count: P.U64, +off: P.U64, +plen: P.U64, +w: P.U64, +nw: P.U64, +_fuel_87: Nat, +i: P.U64, +input: List<&2, U32>, +end: P.U64, +pool: List<&2, U32>, +start_ms: P.I64, +end_ms: P.I64) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup2{+ws, +we}:
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(count)), {CaptionTok{ws, we, P.U64.to_u32(off), P.U64.to_u32(P.U64.sub(plen, off)), P.I32.from_u32(65536)} : CaptionTok})
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      +w = P.U64.add(w, {P.U64{0, 1} : P.U64})
      emit_words_even.while_87(_fuel_87, P.U64.is_lt(w, nw), w, nw, i, input, end, plen, pool, count, out, start_ms, end_ms)

def emit_words_even.if_92(cond: Bool, +count: P.U64, +plen: P.U64, +start_ms: P.I64, +end_ms: P.I64, +w: P.U64, +nw: P.U64, +out: List<&2, CaptionTok>, +off: P.U64, +_fuel_87: Nat, +i: P.U64, +input: List<&2, U32>, +end: P.U64, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{count, plen, {False{} : Bool}}
    case False{}:
      emit_words_even.unpack_93(word_times(start_ms, end_ms, w, nw), out, count, off, plen, w, nw, _fuel_87, i, input, end, pool, start_ms, end_ms)

def emit_words_even.if_91(cond: Bool, +count: P.U64, +plen: P.U64, +out: List<&2, CaptionTok>, +start_ms: P.I64, +end_ms: P.I64, +w: P.U64, +nw: P.U64, +off: P.U64, +_fuel_87: Nat, +i: P.U64, +input: List<&2, U32>, +end: P.U64, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{count, plen, {False{} : Bool}}
    case False{}:
      emit_words_even.if_92(P.U64.is_ge(count, P.U64.from_u32(P.List.len_u32(CaptionTok, out))), count, plen, start_ms, end_ms, w, nw, out, off, _fuel_87, i, input, end, pool)

def emit_words_even.unpack_90(tup: P.Tup3<P.U64, P.U64, Bool>, +i: P.U64, +plen: P.U64, +off: P.U64, +count: P.U64, +out: List<&2, CaptionTok>, +start_ms: P.I64, +end_ms: P.I64, +w: P.U64, +nw: P.U64, +_fuel_87: Nat, +input: List<&2, U32>, +end: P.U64, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup3{+next_i, +new_plen, +copy_ok}:
      +i = next_i
      +plen = new_plen
      emit_words_even.if_91(((Bool.not(copy_ok) || P.U64.is_gt(off, U32_LIMIT())) || P.U64.is_gt(P.U64.sub(plen, off), U32_LIMIT())), count, plen, out, start_ms, end_ms, w, nw, off, _fuel_87, i, input, end, pool)

def emit_words_even.if_89(cond: Bool, +w: P.U64, +nw: P.U64, +i: P.U64, +input: List<&2, U32>, +end: P.U64, +plen: P.U64, +pool: List<&2, U32>, +count: P.U64, +out: List<&2, CaptionTok>, +start_ms: P.I64, +end_ms: P.I64, +_fuel_87: Nat) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      emit_words_even.while_exit_88(w, nw, i, input, end, plen, pool, count, out, start_ms, end_ms)
    case False{}:
      +off = plen
      emit_words_even.unpack_90(copy_word_to_pool(input, i, end, pool, plen), i, plen, off, count, out, start_ms, end_ms, w, nw, _fuel_87, input, end, pool)

@unsafe def emit_words_even.while_87(_fuel_87: Nat, _cond: Bool, +w: P.U64, +nw: P.U64, +i: P.U64, +input: List<&2, U32>, +end: P.U64, +plen: P.U64, +pool: List<&2, U32>, +count: P.U64, +out: List<&2, CaptionTok>, +start_ms: P.I64, +end_ms: P.I64) -> P.Tup3<P.U64, P.U64, Bool>:
  match _fuel_87 _cond:
    case 0n _:
      emit_words_even.while_exit_88(w, nw, i, input, end, plen, pool, count, out, start_ms, end_ms)
    case 1n+_ False{}:
      emit_words_even.while_exit_88(w, nw, i, input, end, plen, pool, count, out, start_ms, end_ms)
    case 1n+_fuel_87 True{}:
      +i = skip_to_word(input, i, end)
      emit_words_even.if_89(P.U64.is_ge(i, end), w, nw, i, input, end, plen, pool, count, out, start_ms, end_ms, _fuel_87)

def emit_words_even.if_86(cond: Bool, +count_in: P.U64, +pool_len_in: P.U64, +a: P.U64, +nw: P.U64, +input: List<&2, U32>, +end: P.U64, +pool: List<&2, U32>, +out: List<&2, CaptionTok>, +start_ms: P.I64, +end_ms: P.I64) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{count_in, pool_len_in, {True{} : Bool}}
    case False{}:
      +count = count_in
      +plen = pool_len_in
      +i = a
      +w = {P.U64{0, 0} : P.U64}
      emit_words_even.while_87(U32.to_nat(65536), P.U64.is_lt(w, nw), w, nw, i, input, end, plen, pool, count, out, start_ms, end_ms)

def emit_words_even(+input: List<&2, U32>, +a_in: P.U64, +b_in: P.U64, +start_ms: P.I64, +end_ms: P.I64, +out: List<&2, CaptionTok>, +count_in: P.U64, +pool: List<&2, U32>, +pool_len_in: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  +end = emit_words_even.if_84(P.U64.is_lt(b_in, P.U64.from_u32(P.List.len_u32(U32, input))), b_in, input)
  +a = emit_words_even.if_85(P.U64.is_lt(a_in, end), a_in, end)
  +nw = count_words_skip_tags(input, a, end)
  emit_words_even.if_86(P.U64.is_eq(nw, {P.U64{0, 0} : P.U64}), count_in, pool_len_in, a, nw, input, end, pool, out, start_ms, end_ms)

def parse_srt_cue.unpack_101(tup: P.Tup2<P.U64, P.U64>, +start_ms: P.I64, +end_ms: P.I64, +scan_next: P.U64) -> CueSpan:
  match tup:
    case P.Tup2{+ta, +tb}:
      {CueSpan{start_ms, end_ms, ta, tb, scan_next, {True{} : Bool}} : CueSpan}

def parse_srt_cue.unpack_100(tup: P.Tup2<P.U64, P.U64>, +input: List<&2, U32>, +text_start: P.U64, +start_ms: P.I64, +end_ms: P.I64) -> CueSpan:
  match tup:
    case P.Tup2{+scan_end, +scan_next}:
      parse_srt_cue.unpack_101(trim_range(input, text_start, scan_end), start_ms, end_ms, scan_next)

def parse_srt_cue.if_99(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +le: P.U64, +start_ms: P.I64, +end_ms: P.I64) -> CueSpan:
  match cond:
    case True{}:
      {CueSpan{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, pos, {False{} : Bool}} : CueSpan}
    case False{}:
      +pos = advance_line(input, le)
      +text_start = pos
      parse_srt_cue.unpack_100(scan_text_lines(input, pos), input, text_start, start_ms, end_ms)

def parse_srt_cue.unpack_98(tup: P.Tup2<P.I64, Bool>, +ok1: Bool, +start_ms: P.I64, +pos: P.U64, +input: List<&2, U32>, +le: P.U64) -> CueSpan:
  match tup:
    case P.Tup2{+end_ms, +ok2}:
      parse_srt_cue.if_99((((Bool.not(ok1) || Bool.not(ok2)) || P.I64.is_lt(start_ms, {P.I64{0, 0} : P.I64})) || P.I64.is_lt(end_ms, start_ms)), pos, input, le, start_ms, end_ms)

def parse_srt_cue.unpack_97(tup: P.Tup2<P.I64, Bool>, +input: List<&2, U32>, +arrow: P.U64, +le: P.U64, +pos: P.U64) -> CueSpan:
  match tup:
    case P.Tup2{+start_ms, +ok1}:
      parse_srt_cue.unpack_98(parse_timestamp(input, P.U64.add(arrow, {P.U64{0, 3} : P.U64}), le), ok1, start_ms, pos, input, le)

def parse_srt_cue.if_96(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +arrow: P.U64, +le: P.U64) -> CueSpan:
  match cond:
    case True{}:
      {CueSpan{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, pos, {False{} : Bool}} : CueSpan}
    case False{}:
      parse_srt_cue.unpack_97(parse_timestamp(input, pos, arrow), input, arrow, le, pos)

def parse_srt_cue.if_95(cond: Bool, +pos: P.U64, +le: P.U64, +input: List<&2, U32>) -> CueSpan:
  match cond:
    case True{}:
      {CueSpan{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, pos, {False{} : Bool}} : CueSpan}
    case False{}:
      +le = find_line_end(input, pos)
      +arrow = find_arrow(input, pos, le)
      parse_srt_cue.if_96(P.U64.is_ge(arrow, le), pos, input, arrow, le)

def parse_srt_cue.unpack_107(tup: P.Tup2<P.U64, P.U64>, +start_ms: P.I64, +end_ms: P.I64, +scan_next: P.U64) -> CueSpan:
  match tup:
    case P.Tup2{+ta, +tb}:
      {CueSpan{start_ms, end_ms, ta, tb, scan_next, {True{} : Bool}} : CueSpan}

def parse_srt_cue.unpack_106(tup: P.Tup2<P.U64, P.U64>, +input: List<&2, U32>, +text_start: P.U64, +start_ms: P.I64, +end_ms: P.I64) -> CueSpan:
  match tup:
    case P.Tup2{+scan_end, +scan_next}:
      parse_srt_cue.unpack_107(trim_range(input, text_start, scan_end), start_ms, end_ms, scan_next)

def parse_srt_cue.if_105(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +le: P.U64, +start_ms: P.I64, +end_ms: P.I64) -> CueSpan:
  match cond:
    case True{}:
      {CueSpan{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, pos, {False{} : Bool}} : CueSpan}
    case False{}:
      +pos = advance_line(input, le)
      +text_start = pos
      parse_srt_cue.unpack_106(scan_text_lines(input, pos), input, text_start, start_ms, end_ms)

def parse_srt_cue.unpack_104(tup: P.Tup2<P.I64, Bool>, +ok1: Bool, +start_ms: P.I64, +pos: P.U64, +input: List<&2, U32>, +le: P.U64) -> CueSpan:
  match tup:
    case P.Tup2{+end_ms, +ok2}:
      parse_srt_cue.if_105((((Bool.not(ok1) || Bool.not(ok2)) || P.I64.is_lt(start_ms, {P.I64{0, 0} : P.I64})) || P.I64.is_lt(end_ms, start_ms)), pos, input, le, start_ms, end_ms)

def parse_srt_cue.unpack_103(tup: P.Tup2<P.I64, Bool>, +input: List<&2, U32>, +arrow: P.U64, +le: P.U64, +pos: P.U64) -> CueSpan:
  match tup:
    case P.Tup2{+start_ms, +ok1}:
      parse_srt_cue.unpack_104(parse_timestamp(input, P.U64.add(arrow, {P.U64{0, 3} : P.U64}), le), ok1, start_ms, pos, input, le)

def parse_srt_cue.if_102(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +arrow: P.U64, +le: P.U64) -> CueSpan:
  match cond:
    case True{}:
      {CueSpan{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, pos, {False{} : Bool}} : CueSpan}
    case False{}:
      parse_srt_cue.unpack_103(parse_timestamp(input, pos, arrow), input, arrow, le, pos)

def parse_srt_cue.if_94(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +le: P.U64) -> CueSpan:
  match cond:
    case True{}:
      +pos = advance_line(input, le)
      parse_srt_cue.if_95(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, input))), pos, le, input)
    case False{}:
      +arrow = find_arrow(input, pos, le)
      parse_srt_cue.if_102(P.U64.is_ge(arrow, le), pos, input, arrow, le)

def parse_srt_cue(+input: List<&2, U32>, +pos_in: P.U64) -> CueSpan:
  +pos = pos_in
  +le = find_line_end(input, pos)
  parse_srt_cue.if_94(is_numeric_line(input, pos, le), pos, input, le)

def parse_srt_core.while_exit_109(+pos: P.U64, +input: List<&2, U32>, +ok: Bool, +split_words: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64) -> CapParseResult:
  {CapParseResult{count, pool_len, ok} : CapParseResult}

@unsafe def parse_srt_core.unpack_113(tup: P.Tup3<P.U64, P.U64, Bool>, +count: P.U64, +pool_len: P.U64, +ok: Bool, +pos: P.U64, +input: List<&2, U32>, +_fuel_108: Nat, +split_words: Bool, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> CapParseResult:
  match tup:
    case P.Tup3{+nc, +np, +nok}:
      +count = nc
      +pool_len = np
      +ok = nok
      parse_srt_core.while_108(_fuel_108, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))) && ok), pos, input, ok, split_words, out, count, pool, pool_len)

@unsafe def parse_srt_core.if_114(cond: Bool, +ok: Bool, +pos: P.U64, +input: List<&2, U32>, +split_words: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +cue: CueSpan, +pw: PoolWrite, +_fuel_108: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      parse_srt_core.while_exit_109(pos, input, ok, split_words, out, count, pool, pool_len)
    case False{}:
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(count)), {CaptionTok{CueSpan.get_start_ms(cue), CueSpan.get_end_ms(cue), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      parse_srt_core.while_108(_fuel_108, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))) && ok), pos, input, ok, split_words, out, count, pool, pool_len)

def parse_srt_core.if_112(cond: Bool, +input: List<&2, U32>, +cue: CueSpan, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +ok: Bool, +pos: P.U64, +_fuel_108: Nat, +split_words: Bool) -> CapParseResult:
  match cond:
    case True{}:
      parse_srt_core.unpack_113(emit_words_even(input, CueSpan.get_text_a(cue), CueSpan.get_text_b(cue), CueSpan.get_start_ms(cue), CueSpan.get_end_ms(cue), out, count, pool, pool_len), count, pool_len, ok, pos, input, _fuel_108, split_words, out, pool)
    case False{}:
      +pw = copy_range_to_pool(input, CueSpan.get_text_a(cue), CueSpan.get_text_b(cue), pool, pool_len, {True{} : Bool})
      +pool_len = PoolWrite.get_new_len(pw)
      parse_srt_core.if_114((Bool.not(PoolWrite.get_ok(pw)) || P.U64.is_ge(count, P.U64.from_u32(P.List.len_u32(CaptionTok, out)))), ok, pos, input, split_words, out, count, pool, pool_len, cue, pw, _fuel_108)

def parse_srt_core.if_111(cond: Bool, +ok: Bool, +pos: P.U64, +input: List<&2, U32>, +split_words: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +cue: CueSpan, +_fuel_108: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      parse_srt_core.while_exit_109(pos, input, ok, split_words, out, count, pool, pool_len)
    case False{}:
      +pos = CueSpan.get_next_pos(cue)
      parse_srt_core.if_112(split_words, input, cue, out, count, pool, pool_len, ok, pos, _fuel_108, split_words)

def parse_srt_core.if_110(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +ok: Bool, +split_words: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +_fuel_108: Nat) -> CapParseResult:
  match cond:
    case True{}:
      parse_srt_core.while_exit_109(pos, input, ok, split_words, out, count, pool, pool_len)
    case False{}:
      +cue = parse_srt_cue(input, pos)
      parse_srt_core.if_111(Bool.not(CueSpan.get_ok(cue)), ok, pos, input, split_words, out, count, pool, pool_len, cue, _fuel_108)

@unsafe def parse_srt_core.while_108(_fuel_108: Nat, _cond: Bool, +pos: P.U64, +input: List<&2, U32>, +ok: Bool, +split_words: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64) -> CapParseResult:
  match _fuel_108 _cond:
    case 0n _:
      parse_srt_core.while_exit_109(pos, input, ok, split_words, out, count, pool, pool_len)
    case 1n+_ False{}:
      parse_srt_core.while_exit_109(pos, input, ok, split_words, out, count, pool, pool_len)
    case 1n+_fuel_108 True{}:
      +pos = skip_blanks(input, pos)
      parse_srt_core.if_110(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, input))), pos, input, ok, split_words, out, count, pool, pool_len, _fuel_108)

def parse_srt_core(+input: List<&2, U32>, +out: List<&2, CaptionTok>, +pool: List<&2, U32>, +split_words: Bool) -> CapParseResult:
  +pos = {P.U64{0, 0} : P.U64}
  +count = {P.U64{0, 0} : P.U64}
  +pool_len = {P.U64{0, 0} : P.U64}
  +ok = {True{} : Bool}
  parse_srt_core.while_108(U32.to_nat(65536), (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))) && ok), pos, input, ok, split_words, out, count, pool, pool_len)

def parse_srt(+input: List<&2, U32>, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> CapParseResult:
  parse_srt_core(input, out, pool, {False{} : Bool})

def parse_srt_words(+input: List<&2, U32>, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> CapParseResult:
  parse_srt_core(input, out, pool, {True{} : Bool})

def starts_with_tag.while_exit_116(+k: P.U64, +tag: List<&2, U32>, +pos: P.U64, +le: P.U64, +input: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def starts_with_tag.if_117(cond: Bool, +k: P.U64, +tag: List<&2, U32>, +_fuel_115: Nat, +pos: P.U64, +le: P.U64, +input: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      starts_with_tag.while_115(_fuel_115, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(U32, tag))), k, tag, pos, le, input)

@unsafe def starts_with_tag.while_115(_fuel_115: Nat, _cond: Bool, +k: P.U64, +tag: List<&2, U32>, +pos: P.U64, +le: P.U64, +input: List<&2, U32>) -> Bool:
  match _fuel_115 _cond:
    case 0n _:
      starts_with_tag.while_exit_116(k, tag, pos, le, input)
    case 1n+_ False{}:
      starts_with_tag.while_exit_116(k, tag, pos, le, input)
    case 1n+_fuel_115 True{}:
      starts_with_tag.if_117(((P.U64.is_ge(P.U64.add(pos, k), le) || P.U64.is_ge(P.U64.add(pos, k), P.U64.from_u32(P.List.len_u32(U32, input)))) || U32.is_ne(P.List.get_u32(input, P.U64.to_u32(P.U64.add(pos, k))), P.List.get_u32(tag, P.U64.to_u32(k)))), k, tag, _fuel_115, pos, le, input)

def starts_with_tag(+input: List<&2, U32>, +pos: P.U64, +le: P.U64, +tag: List<&2, U32>) -> Bool:
  +k = {P.U64{0, 0} : P.U64}
  starts_with_tag.while_115(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(U32, tag))), k, tag, pos, le, input)

def skip_vtt_header.if_119(cond: Bool, +input: List<&2, U32>, +le: P.U64, +pos: P.U64) -> P.U64:
  match cond:
    case True{}:
      advance_line(input, le)
    case False{}:
      pos

def skip_vtt_header.if_120(cond: Bool, +input: List<&2, U32>, +le: P.U64, +pos: P.U64) -> P.U64:
  match cond:
    case True{}:
      advance_line(input, le)
    case False{}:
      pos

def skip_vtt_header.if_118(cond: Bool, +pos: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      +pos = {P.U64{0, 3} : P.U64}
      +le = find_line_end(input, pos)
      skip_vtt_header.if_119(starts_with_tag(input, pos, le, {Con{{87 : U32}, Con{{69 : U32}, Con{{66 : U32}, Con{{86 : U32}, Con{{84 : U32}, Con{{84 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), input, le, pos)
    case False{}:
      +le = find_line_end(input, pos)
      skip_vtt_header.if_120(starts_with_tag(input, pos, le, {Con{{87 : U32}, Con{{69 : U32}, Con{{66 : U32}, Con{{86 : U32}, Con{{84 : U32}, Con{{84 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), input, le, pos)

def skip_vtt_header(+input: List<&2, U32>, +pos_in: P.U64) -> P.U64:
  +pos = pos_in
  skip_vtt_header.if_118((((P.U64.is_ge(P.U64.from_u32(P.List.len_u32(U32, input)), {P.U64{0, 3} : P.U64}) && U32.is_eq(P.List.get_u32(input, {0 : U32}), {239 : U32})) && U32.is_eq(P.List.get_u32(input, {1 : U32}), {187 : U32})) && U32.is_eq(P.List.get_u32(input, {2 : U32}), {191 : U32})), pos, input)

def is_vtt_comment.if_122(cond: Bool, +input: List<&2, U32>, +pos: P.U64, +le: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      starts_with_tag(input, pos, le, {Con{{82 : U32}, Con{{69 : U32}, Con{{71 : U32}, Con{{73 : U32}, Con{{79 : U32}, Con{{78 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>})

def is_vtt_comment.if_121(cond: Bool, +input: List<&2, U32>, +pos: P.U64, +le: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      is_vtt_comment.if_122(starts_with_tag(input, pos, le, {Con{{83 : U32}, Con{{84 : U32}, Con{{89 : U32}, Con{{76 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), input, pos, le)

def is_vtt_comment(+input: List<&2, U32>, +pos: P.U64, +le: P.U64) -> Bool:
  is_vtt_comment.if_121(starts_with_tag(input, pos, le, {Con{{78 : U32}, Con{{79 : U32}, Con{{84 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), input, pos, le)

def parse_vtt_timing.if_130(cond: Bool, +start_ms: P.I64, +end_ms: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      P.Tup3{start_ms, end_ms, {True{} : Bool}}

def parse_vtt_timing.unpack_129(tup: P.Tup2<P.I64, Bool>, +ok1: Bool, +start_ms: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match tup:
    case P.Tup2{+end_ms, +ok2}:
      parse_vtt_timing.if_130(((Bool.not(ok1) || Bool.not(ok2)) || P.I64.is_lt(end_ms, start_ms)), start_ms, end_ms)

def parse_vtt_timing.while_exit_128(+eb: P.U64, +le: P.U64, +input: List<&2, U32>, +ea: P.U64, +ok1: Bool, +start_ms: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  parse_vtt_timing.unpack_129(parse_timestamp(input, ea, eb), ok1, start_ms)

def parse_vtt_timing.while_127(_fuel_127: Nat, _cond: Bool, +eb: P.U64, +le: P.U64, +input: List<&2, U32>, +ea: P.U64, +ok1: Bool, +start_ms: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match _fuel_127 _cond:
    case 0n _:
      parse_vtt_timing.while_exit_128(eb, le, input, ea, ok1, start_ms)
    case 1n+_ False{}:
      parse_vtt_timing.while_exit_128(eb, le, input, ea, ok1, start_ms)
    case 1n+_fuel_127 True{}:
      +eb = P.U64.add(eb, {P.U64{0, 1} : P.U64})
      parse_vtt_timing.while_127(_fuel_127, (P.U64.is_lt(eb, le) && Bool.not(is_blank_byte(P.List.get_u32(input, P.U64.to_u32(eb))))), eb, le, input, ea, ok1, start_ms)

def parse_vtt_timing.while_exit_126(+ea: P.U64, +le: P.U64, +input: List<&2, U32>, +ok1: Bool, +start_ms: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  +eb = ea
  parse_vtt_timing.while_127(U32.to_nat(65536), (P.U64.is_lt(eb, le) && Bool.not(is_blank_byte(P.List.get_u32(input, P.U64.to_u32(eb))))), eb, le, input, ea, ok1, start_ms)

def parse_vtt_timing.while_125(_fuel_125: Nat, _cond: Bool, +ea: P.U64, +le: P.U64, +input: List<&2, U32>, +ok1: Bool, +start_ms: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match _fuel_125 _cond:
    case 0n _:
      parse_vtt_timing.while_exit_126(ea, le, input, ok1, start_ms)
    case 1n+_ False{}:
      parse_vtt_timing.while_exit_126(ea, le, input, ok1, start_ms)
    case 1n+_fuel_125 True{}:
      +ea = P.U64.add(ea, {P.U64{0, 1} : P.U64})
      parse_vtt_timing.while_125(_fuel_125, (P.U64.is_lt(ea, le) && is_blank_byte(P.List.get_u32(input, P.U64.to_u32(ea)))), ea, le, input, ok1, start_ms)

def parse_vtt_timing.unpack_124(tup: P.Tup2<P.I64, Bool>, +arrow: P.U64, +le: P.U64, +input: List<&2, U32>) -> P.Tup3<P.I64, P.I64, Bool>:
  match tup:
    case P.Tup2{+start_ms, +ok1}:
      +ea = P.U64.add(arrow, {P.U64{0, 3} : P.U64})
      parse_vtt_timing.while_125(U32.to_nat(65536), (P.U64.is_lt(ea, le) && is_blank_byte(P.List.get_u32(input, P.U64.to_u32(ea)))), ea, le, input, ok1, start_ms)

def parse_vtt_timing.if_123(cond: Bool, +input: List<&2, U32>, +pos: P.U64, +arrow: P.U64, +le: P.U64) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      parse_vtt_timing.unpack_124(parse_timestamp(input, pos, arrow), arrow, le, input)

def parse_vtt_timing(+input: List<&2, U32>, +pos: P.U64, +le: P.U64) -> P.Tup3<P.I64, P.I64, Bool>:
  +arrow = find_arrow(input, pos, le)
  parse_vtt_timing.if_123(P.U64.is_ge(arrow, le), input, pos, arrow, le)

def find_gt.while_exit_132(+j: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.U64:
  j

def find_gt.while_131(_fuel_131: Nat, _cond: Bool, +j: P.U64, +end: P.U64, +input: List<&2, U32>) -> P.U64:
  match _fuel_131 _cond:
    case 0n _:
      find_gt.while_exit_132(j, end, input)
    case 1n+_ False{}:
      find_gt.while_exit_132(j, end, input)
    case 1n+_fuel_131 True{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      find_gt.while_131(_fuel_131, (P.U64.is_lt(j, end) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(j)), {62 : U32})), j, end, input)

def find_gt(+input: List<&2, U32>, +start: P.U64, +end: P.U64) -> P.U64:
  +j = start
  find_gt.while_131(U32.to_nat(65536), (P.U64.is_lt(j, end) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(j)), {62 : U32})), j, end, input)

def emit_vtt_words.if_133(cond: Bool, +b_in: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      b_in
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, input))

def emit_vtt_words.if_134(cond: Bool, +a_in: P.U64, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      a_in
    case False{}:
      end

def emit_vtt_words.unpack_138(tup: P.Tup3<P.U64, P.U64, Bool>, +count: P.U64, +plen: P.U64, +ok: Bool) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup3{+nc, +np, +nok}:
      +count = nc
      +plen = np
      +ok = nok
      P.Tup3{count, plen, ok}

def emit_vtt_words.if_137(cond: Bool, +input: List<&2, U32>, +seg_begin: P.U64, +end: P.U64, +seg_time: P.I64, +cue_end: P.I64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64, +ok: Bool) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      emit_vtt_words.unpack_138(emit_words_even(input, seg_begin, end, seg_time, cue_end, out, count, pool, plen), count, plen, ok)
    case False{}:
      P.Tup3{count, plen, ok}

def emit_vtt_words.while_exit_136(+i: P.U64, +end: P.U64, +ok: Bool, +input: List<&2, U32>, +seg_time: P.I64, +cue_end: P.I64, +seg_begin: P.U64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  emit_vtt_words.if_137(ok, input, seg_begin, end, seg_time, cue_end, out, count, pool, plen, ok)

@unsafe def emit_vtt_words.unpack_145(tup: P.Tup3<P.U64, P.U64, Bool>, +count: P.U64, +plen: P.U64, +ok: Bool, +seg_begin: P.U64, +j: P.U64, +seg_time: P.I64, +t: P.I64, +i: P.U64, +end: P.U64, +_fuel_135: Nat, +input: List<&2, U32>, +cue_end: P.I64, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup3{+nc, +np, +nok}:
      +count = nc
      +plen = np
      +ok = nok
      +seg_begin = P.U64.add(j, {P.U64{0, 1} : P.U64})
      +seg_time = t
      +i = P.U64.add(j, {P.U64{0, 1} : P.U64})
      emit_vtt_words.while_135(_fuel_135, (P.U64.is_lt(i, end) && ok), i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)

@unsafe def emit_vtt_words.unpack_146(tup: P.Tup3<P.U64, P.U64, Bool>, +count: P.U64, +plen: P.U64, +ok: Bool, +seg_begin: P.U64, +j: P.U64, +seg_time: P.I64, +t: P.I64, +i: P.U64, +end: P.U64, +_fuel_135: Nat, +input: List<&2, U32>, +cue_end: P.I64, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup3{+nc, +np, +nok}:
      +count = nc
      +plen = np
      +ok = nok
      +seg_begin = P.U64.add(j, {P.U64{0, 1} : P.U64})
      +seg_time = t
      +i = P.U64.add(j, {P.U64{0, 1} : P.U64})
      emit_vtt_words.while_135(_fuel_135, (P.U64.is_lt(i, end) && ok), i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)

def emit_vtt_words.if_144(cond: Bool, +t: P.I64, +cue_end: P.I64, +input: List<&2, U32>, +seg_begin: P.U64, +i: P.U64, +seg_time: P.I64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64, +ok: Bool, +j: P.U64, +end: P.U64, +_fuel_135: Nat) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      +t = cue_end
      emit_vtt_words.unpack_145(emit_words_even(input, seg_begin, i, seg_time, t, out, count, pool, plen), count, plen, ok, seg_begin, j, seg_time, t, i, end, _fuel_135, input, cue_end, out, pool)
    case False{}:
      emit_vtt_words.unpack_146(emit_words_even(input, seg_begin, i, seg_time, t, out, count, pool, plen), count, plen, ok, seg_begin, j, seg_time, t, i, end, _fuel_135, input, cue_end, out, pool)

@unsafe def emit_vtt_words.unpack_148(tup: P.Tup3<P.U64, P.U64, Bool>, +count: P.U64, +plen: P.U64, +ok: Bool, +seg_begin: P.U64, +j: P.U64, +seg_time: P.I64, +t: P.I64, +i: P.U64, +end: P.U64, +_fuel_135: Nat, +input: List<&2, U32>, +cue_end: P.I64, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup3{+nc, +np, +nok}:
      +count = nc
      +plen = np
      +ok = nok
      +seg_begin = P.U64.add(j, {P.U64{0, 1} : P.U64})
      +seg_time = t
      +i = P.U64.add(j, {P.U64{0, 1} : P.U64})
      emit_vtt_words.while_135(_fuel_135, (P.U64.is_lt(i, end) && ok), i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)

@unsafe def emit_vtt_words.unpack_149(tup: P.Tup3<P.U64, P.U64, Bool>, +count: P.U64, +plen: P.U64, +ok: Bool, +seg_begin: P.U64, +j: P.U64, +seg_time: P.I64, +t: P.I64, +i: P.U64, +end: P.U64, +_fuel_135: Nat, +input: List<&2, U32>, +cue_end: P.I64, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup3{+nc, +np, +nok}:
      +count = nc
      +plen = np
      +ok = nok
      +seg_begin = P.U64.add(j, {P.U64{0, 1} : P.U64})
      +seg_time = t
      +i = P.U64.add(j, {P.U64{0, 1} : P.U64})
      emit_vtt_words.while_135(_fuel_135, (P.U64.is_lt(i, end) && ok), i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)

def emit_vtt_words.if_147(cond: Bool, +t: P.I64, +cue_end: P.I64, +input: List<&2, U32>, +seg_begin: P.U64, +i: P.U64, +seg_time: P.I64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64, +ok: Bool, +j: P.U64, +end: P.U64, +_fuel_135: Nat) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      +t = cue_end
      emit_vtt_words.unpack_148(emit_words_even(input, seg_begin, i, seg_time, t, out, count, pool, plen), count, plen, ok, seg_begin, j, seg_time, t, i, end, _fuel_135, input, cue_end, out, pool)
    case False{}:
      emit_vtt_words.unpack_149(emit_words_even(input, seg_begin, i, seg_time, t, out, count, pool, plen), count, plen, ok, seg_begin, j, seg_time, t, i, end, _fuel_135, input, cue_end, out, pool)

def emit_vtt_words.if_143(cond: Bool, +t: P.I64, +seg_time: P.I64, +cue_end: P.I64, +input: List<&2, U32>, +seg_begin: P.U64, +i: P.U64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64, +ok: Bool, +j: P.U64, +end: P.U64, +_fuel_135: Nat) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      +t = seg_time
      emit_vtt_words.if_144(P.I64.is_gt(t, cue_end), t, cue_end, input, seg_begin, i, seg_time, out, count, pool, plen, ok, j, end, _fuel_135)
    case False{}:
      emit_vtt_words.if_147(P.I64.is_gt(t, cue_end), t, cue_end, input, seg_begin, i, seg_time, out, count, pool, plen, ok, j, end, _fuel_135)

@unsafe def emit_vtt_words.if_142(cond: Bool, +ts_ms: P.I64, +seg_time: P.I64, +cue_end: P.I64, +input: List<&2, U32>, +seg_begin: P.U64, +i: P.U64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64, +ok: Bool, +j: P.U64, +end: P.U64, +_fuel_135: Nat) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      +t = ts_ms
      emit_vtt_words.if_143(P.I64.is_lt(t, seg_time), t, seg_time, cue_end, input, seg_begin, i, out, count, pool, plen, ok, j, end, _fuel_135)
    case False{}:
      +i = P.U64.add(j, {P.U64{0, 1} : P.U64})
      emit_vtt_words.while_135(_fuel_135, (P.U64.is_lt(i, end) && ok), i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)

def emit_vtt_words.unpack_141(tup: P.Tup2<P.I64, Bool>, +seg_time: P.I64, +cue_end: P.I64, +input: List<&2, U32>, +seg_begin: P.U64, +i: P.U64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64, +ok: Bool, +j: P.U64, +end: P.U64, +_fuel_135: Nat) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup2{+ts_ms, +ts_ok}:
      emit_vtt_words.if_142(ts_ok, ts_ms, seg_time, cue_end, input, seg_begin, i, out, count, pool, plen, ok, j, end, _fuel_135)

@unsafe def emit_vtt_words.if_140(cond: Bool, +i: P.U64, +end: P.U64, +ok: Bool, +_fuel_135: Nat, +input: List<&2, U32>, +seg_time: P.I64, +cue_end: P.I64, +seg_begin: P.U64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64, +j: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      +i = end
      emit_vtt_words.while_135(_fuel_135, (P.U64.is_lt(i, end) && ok), i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)
    case False{}:
      emit_vtt_words.unpack_141(parse_timestamp(input, P.U64.add(i, {P.U64{0, 1} : P.U64}), j), seg_time, cue_end, input, seg_begin, i, out, count, pool, plen, ok, j, end, _fuel_135)

@unsafe def emit_vtt_words.if_139(cond: Bool, +i: P.U64, +end: P.U64, +ok: Bool, +_fuel_135: Nat, +input: List<&2, U32>, +seg_time: P.I64, +cue_end: P.I64, +seg_begin: P.U64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      emit_vtt_words.while_135(_fuel_135, (P.U64.is_lt(i, end) && ok), i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)
    case False{}:
      +j = find_gt(input, P.U64.add(i, {P.U64{0, 1} : P.U64}), end)
      emit_vtt_words.if_140(P.U64.is_ge(j, end), i, end, ok, _fuel_135, input, seg_time, cue_end, seg_begin, out, count, pool, plen, j)

@unsafe def emit_vtt_words.while_135(_fuel_135: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +ok: Bool, +input: List<&2, U32>, +seg_time: P.I64, +cue_end: P.I64, +seg_begin: P.U64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +plen: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  match _fuel_135 _cond:
    case 0n _:
      emit_vtt_words.while_exit_136(i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)
    case 1n+_ False{}:
      emit_vtt_words.while_exit_136(i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)
    case 1n+_fuel_135 True{}:
      emit_vtt_words.if_139(U32.is_ne(P.List.get_u32(input, P.U64.to_u32(i)), {60 : U32}), i, end, ok, _fuel_135, input, seg_time, cue_end, seg_begin, out, count, pool, plen)

def emit_vtt_words(+input: List<&2, U32>, +a_in: P.U64, +b_in: P.U64, +cue_start: P.I64, +cue_end: P.I64, +out: List<&2, CaptionTok>, +count_in: P.U64, +pool: List<&2, U32>, +pool_len_in: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  +end = emit_vtt_words.if_133(P.U64.is_lt(b_in, P.U64.from_u32(P.List.len_u32(U32, input))), b_in, input)
  +a = emit_vtt_words.if_134(P.U64.is_lt(a_in, end), a_in, end)
  +count = count_in
  +plen = pool_len_in
  +ok = {True{} : Bool}
  +seg_begin = a
  +seg_time = cue_start
  +i = a
  emit_vtt_words.while_135(U32.to_nat(65536), (P.U64.is_lt(i, end) && ok), i, end, ok, input, seg_time, cue_end, seg_begin, out, count, pool, plen)

def parse_vtt.while_exit_151(+pos: P.U64, +input: List<&2, U32>, +ok: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64) -> CapParseResult:
  {CapParseResult{count, pool_len, ok} : CapParseResult}

@unsafe def parse_vtt.unpack_158(tup: P.Tup3<P.U64, P.U64, Bool>, +count: P.U64, +pool_len: P.U64, +ok: Bool, +pos: P.U64, +input: List<&2, U32>, +_fuel_150: Nat, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> CapParseResult:
  match tup:
    case P.Tup3{+nc, +np, +nok}:
      +count = nc
      +pool_len = np
      +ok = nok
      parse_vtt.while_150(_fuel_150, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))) && ok), pos, input, ok, out, count, pool, pool_len)

def parse_vtt.unpack_157(tup: P.Tup2<P.U64, P.U64>, +input: List<&2, U32>, +t_start: P.I64, +t_end: P.I64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +ok: Bool, +pos: P.U64, +_fuel_150: Nat) -> CapParseResult:
  match tup:
    case P.Tup2{+ta, +tb}:
      parse_vtt.unpack_158(emit_vtt_words(input, ta, tb, t_start, t_end, out, count, pool, pool_len), count, pool_len, ok, pos, input, _fuel_150, out, pool)

def parse_vtt.unpack_156(tup: P.Tup2<P.U64, P.U64>, +pos: P.U64, +input: List<&2, U32>, +text_start: P.U64, +t_start: P.I64, +t_end: P.I64, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +ok: Bool, +_fuel_150: Nat) -> CapParseResult:
  match tup:
    case P.Tup2{+scan_end, +scan_next}:
      +pos = scan_next
      parse_vtt.unpack_157(trim_range(input, text_start, scan_end), input, t_start, t_end, out, count, pool, pool_len, ok, pos, _fuel_150)

@unsafe def parse_vtt.if_155(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +le: P.U64, +_fuel_150: Nat, +ok: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +t_start: P.I64, +t_end: P.I64) -> CapParseResult:
  match cond:
    case True{}:
      +pos = advance_line(input, le)
      parse_vtt.while_150(_fuel_150, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))) && ok), pos, input, ok, out, count, pool, pool_len)
    case False{}:
      +pos = advance_line(input, le)
      +text_start = pos
      parse_vtt.unpack_156(scan_text_lines(input, pos), pos, input, text_start, t_start, t_end, out, count, pool, pool_len, ok, _fuel_150)

def parse_vtt.unpack_154(tup: P.Tup3<P.I64, P.I64, Bool>, +pos: P.U64, +input: List<&2, U32>, +le: P.U64, +_fuel_150: Nat, +ok: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64) -> CapParseResult:
  match tup:
    case P.Tup3{+t_start, +t_end, +t_ok}:
      parse_vtt.if_155(Bool.not(t_ok), pos, input, le, _fuel_150, ok, out, count, pool, pool_len, t_start, t_end)

@unsafe def parse_vtt.if_153(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +le: P.U64, +_fuel_150: Nat, +ok: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64) -> CapParseResult:
  match cond:
    case True{}:
      +pos = skip_blanks(input, advance_line(input, le))
      parse_vtt.while_150(_fuel_150, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))) && ok), pos, input, ok, out, count, pool, pool_len)
    case False{}:
      parse_vtt.unpack_154(parse_vtt_timing(input, pos, le), pos, input, le, _fuel_150, ok, out, count, pool, pool_len)

def parse_vtt.if_152(cond: Bool, +pos: P.U64, +input: List<&2, U32>, +ok: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64, +_fuel_150: Nat) -> CapParseResult:
  match cond:
    case True{}:
      parse_vtt.while_exit_151(pos, input, ok, out, count, pool, pool_len)
    case False{}:
      +le = find_line_end(input, pos)
      parse_vtt.if_153(is_vtt_comment(input, pos, le), pos, input, le, _fuel_150, ok, out, count, pool, pool_len)

@unsafe def parse_vtt.while_150(_fuel_150: Nat, _cond: Bool, +pos: P.U64, +input: List<&2, U32>, +ok: Bool, +out: List<&2, CaptionTok>, +count: P.U64, +pool: List<&2, U32>, +pool_len: P.U64) -> CapParseResult:
  match _fuel_150 _cond:
    case 0n _:
      parse_vtt.while_exit_151(pos, input, ok, out, count, pool, pool_len)
    case 1n+_ False{}:
      parse_vtt.while_exit_151(pos, input, ok, out, count, pool, pool_len)
    case 1n+_fuel_150 True{}:
      +pos = skip_blanks(input, pos)
      parse_vtt.if_152(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, input))), pos, input, ok, out, count, pool, pool_len, _fuel_150)

def parse_vtt(+input: List<&2, U32>, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> CapParseResult:
  +pos = skip_vtt_header(input, {P.U64{0, 0} : P.U64})
  +count = {P.U64{0, 0} : P.U64}
  +pool_len = {P.U64{0, 0} : P.U64}
  +ok = {True{} : Bool}
  parse_vtt.while_150(U32.to_nat(65536), (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))) && ok), pos, input, ok, out, count, pool, pool_len)

def tokens_from_word_table.while_exit_164(+i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  {CapParseResult{i, plen, ok} : CapParseResult}

@unsafe def tokens_from_word_table.if_166(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +pw: PoolWrite, +_fuel_163: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_164(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = PoolWrite.get_new_len(pw)
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{P.List.get_i64(starts_ms, P.U64.to_u32(i)), P.List.get_i64(ends_ms, P.U64.to_u32(i)), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      tokens_from_word_table.while_163(_fuel_163, P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_165(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +a: P.U64, +b: P.U64, +_fuel_163: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_164(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +pw = copy_range_to_pool(words_bytes, a, b, pool, plen, {False{} : Bool})
      tokens_from_word_table.if_166(Bool.not(PoolWrite.get_ok(pw)), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, pw, _fuel_163)

@unsafe def tokens_from_word_table.while_163(_fuel_163: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match _fuel_163 _cond:
    case 0n _:
      tokens_from_word_table.while_exit_164(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_ False{}:
      tokens_from_word_table.while_exit_164(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_fuel_163 True{}:
      +a = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(i)))
      +b = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))))
      tokens_from_word_table.if_165((P.U64.is_lt(b, a) || P.U64.is_gt(b, P.U64.from_u32(P.List.len_u32(U32, words_bytes)))), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, a, b, _fuel_163)

def tokens_from_word_table.while_exit_168(+i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  {CapParseResult{i, plen, ok} : CapParseResult}

@unsafe def tokens_from_word_table.if_170(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +pw: PoolWrite, +_fuel_167: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_168(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = PoolWrite.get_new_len(pw)
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{P.List.get_i64(starts_ms, P.U64.to_u32(i)), P.List.get_i64(ends_ms, P.U64.to_u32(i)), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      tokens_from_word_table.while_167(_fuel_167, P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_169(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +a: P.U64, +b: P.U64, +_fuel_167: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_168(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +pw = copy_range_to_pool(words_bytes, a, b, pool, plen, {False{} : Bool})
      tokens_from_word_table.if_170(Bool.not(PoolWrite.get_ok(pw)), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, pw, _fuel_167)

@unsafe def tokens_from_word_table.while_167(_fuel_167: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match _fuel_167 _cond:
    case 0n _:
      tokens_from_word_table.while_exit_168(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_ False{}:
      tokens_from_word_table.while_exit_168(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_fuel_167 True{}:
      +a = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(i)))
      +b = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))))
      tokens_from_word_table.if_169((P.U64.is_lt(b, a) || P.U64.is_gt(b, P.U64.from_u32(P.List.len_u32(U32, words_bytes)))), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, a, b, _fuel_167)

def tokens_from_word_table.if_162(cond: Bool, +n: P.U64, +out: List<&2, CaptionTok>, +ok: Bool, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match cond:
    case True{}:
      +n = P.U64.from_u32(P.List.len_u32(CaptionTok, out))
      +ok = {False{} : Bool}
      +plen = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      tokens_from_word_table.while_163(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      tokens_from_word_table.while_167(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.while_exit_173(+i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  {CapParseResult{i, plen, ok} : CapParseResult}

@unsafe def tokens_from_word_table.if_175(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +pw: PoolWrite, +_fuel_172: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_173(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = PoolWrite.get_new_len(pw)
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{P.List.get_i64(starts_ms, P.U64.to_u32(i)), P.List.get_i64(ends_ms, P.U64.to_u32(i)), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      tokens_from_word_table.while_172(_fuel_172, P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_174(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +a: P.U64, +b: P.U64, +_fuel_172: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_173(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +pw = copy_range_to_pool(words_bytes, a, b, pool, plen, {False{} : Bool})
      tokens_from_word_table.if_175(Bool.not(PoolWrite.get_ok(pw)), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, pw, _fuel_172)

@unsafe def tokens_from_word_table.while_172(_fuel_172: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match _fuel_172 _cond:
    case 0n _:
      tokens_from_word_table.while_exit_173(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_ False{}:
      tokens_from_word_table.while_exit_173(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_fuel_172 True{}:
      +a = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(i)))
      +b = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))))
      tokens_from_word_table.if_174((P.U64.is_lt(b, a) || P.U64.is_gt(b, P.U64.from_u32(P.List.len_u32(U32, words_bytes)))), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, a, b, _fuel_172)

def tokens_from_word_table.while_exit_177(+i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  {CapParseResult{i, plen, ok} : CapParseResult}

@unsafe def tokens_from_word_table.if_179(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +pw: PoolWrite, +_fuel_176: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_177(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = PoolWrite.get_new_len(pw)
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{P.List.get_i64(starts_ms, P.U64.to_u32(i)), P.List.get_i64(ends_ms, P.U64.to_u32(i)), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      tokens_from_word_table.while_176(_fuel_176, P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_178(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +a: P.U64, +b: P.U64, +_fuel_176: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_177(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +pw = copy_range_to_pool(words_bytes, a, b, pool, plen, {False{} : Bool})
      tokens_from_word_table.if_179(Bool.not(PoolWrite.get_ok(pw)), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, pw, _fuel_176)

@unsafe def tokens_from_word_table.while_176(_fuel_176: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match _fuel_176 _cond:
    case 0n _:
      tokens_from_word_table.while_exit_177(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_ False{}:
      tokens_from_word_table.while_exit_177(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_fuel_176 True{}:
      +a = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(i)))
      +b = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))))
      tokens_from_word_table.if_178((P.U64.is_lt(b, a) || P.U64.is_gt(b, P.U64.from_u32(P.List.len_u32(U32, words_bytes)))), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, a, b, _fuel_176)

def tokens_from_word_table.if_171(cond: Bool, +n: P.U64, +out: List<&2, CaptionTok>, +ok: Bool, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match cond:
    case True{}:
      +n = P.U64.from_u32(P.List.len_u32(CaptionTok, out))
      +ok = {False{} : Bool}
      +plen = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      tokens_from_word_table.while_172(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      tokens_from_word_table.while_176(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_161(cond: Bool, +full: P.U64, +word_offsets: List<&2, U32>, +out: List<&2, CaptionTok>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match cond:
    case True{}:
      +full = P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, word_offsets)), {P.U64{0, 1} : P.U64})
      +ok = {True{} : Bool}
      +n = full
      tokens_from_word_table.if_162(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(CaptionTok, out)), n), n, out, ok, word_offsets, words_bytes, pool, starts_ms, ends_ms)
    case False{}:
      +ok = {True{} : Bool}
      +n = full
      tokens_from_word_table.if_171(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(CaptionTok, out)), n), n, out, ok, word_offsets, words_bytes, pool, starts_ms, ends_ms)

def tokens_from_word_table.while_exit_183(+i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  {CapParseResult{i, plen, ok} : CapParseResult}

@unsafe def tokens_from_word_table.if_185(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +pw: PoolWrite, +_fuel_182: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_183(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = PoolWrite.get_new_len(pw)
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{P.List.get_i64(starts_ms, P.U64.to_u32(i)), P.List.get_i64(ends_ms, P.U64.to_u32(i)), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      tokens_from_word_table.while_182(_fuel_182, P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_184(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +a: P.U64, +b: P.U64, +_fuel_182: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_183(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +pw = copy_range_to_pool(words_bytes, a, b, pool, plen, {False{} : Bool})
      tokens_from_word_table.if_185(Bool.not(PoolWrite.get_ok(pw)), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, pw, _fuel_182)

@unsafe def tokens_from_word_table.while_182(_fuel_182: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match _fuel_182 _cond:
    case 0n _:
      tokens_from_word_table.while_exit_183(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_ False{}:
      tokens_from_word_table.while_exit_183(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_fuel_182 True{}:
      +a = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(i)))
      +b = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))))
      tokens_from_word_table.if_184((P.U64.is_lt(b, a) || P.U64.is_gt(b, P.U64.from_u32(P.List.len_u32(U32, words_bytes)))), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, a, b, _fuel_182)

def tokens_from_word_table.while_exit_187(+i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  {CapParseResult{i, plen, ok} : CapParseResult}

@unsafe def tokens_from_word_table.if_189(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +pw: PoolWrite, +_fuel_186: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_187(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = PoolWrite.get_new_len(pw)
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{P.List.get_i64(starts_ms, P.U64.to_u32(i)), P.List.get_i64(ends_ms, P.U64.to_u32(i)), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      tokens_from_word_table.while_186(_fuel_186, P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_188(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +a: P.U64, +b: P.U64, +_fuel_186: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_187(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +pw = copy_range_to_pool(words_bytes, a, b, pool, plen, {False{} : Bool})
      tokens_from_word_table.if_189(Bool.not(PoolWrite.get_ok(pw)), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, pw, _fuel_186)

@unsafe def tokens_from_word_table.while_186(_fuel_186: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match _fuel_186 _cond:
    case 0n _:
      tokens_from_word_table.while_exit_187(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_ False{}:
      tokens_from_word_table.while_exit_187(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_fuel_186 True{}:
      +a = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(i)))
      +b = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))))
      tokens_from_word_table.if_188((P.U64.is_lt(b, a) || P.U64.is_gt(b, P.U64.from_u32(P.List.len_u32(U32, words_bytes)))), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, a, b, _fuel_186)

def tokens_from_word_table.if_181(cond: Bool, +n: P.U64, +out: List<&2, CaptionTok>, +ok: Bool, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match cond:
    case True{}:
      +n = P.U64.from_u32(P.List.len_u32(CaptionTok, out))
      +ok = {False{} : Bool}
      +plen = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      tokens_from_word_table.while_182(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      tokens_from_word_table.while_186(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.while_exit_192(+i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  {CapParseResult{i, plen, ok} : CapParseResult}

@unsafe def tokens_from_word_table.if_194(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +pw: PoolWrite, +_fuel_191: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_192(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = PoolWrite.get_new_len(pw)
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{P.List.get_i64(starts_ms, P.U64.to_u32(i)), P.List.get_i64(ends_ms, P.U64.to_u32(i)), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      tokens_from_word_table.while_191(_fuel_191, P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_193(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +a: P.U64, +b: P.U64, +_fuel_191: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_192(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +pw = copy_range_to_pool(words_bytes, a, b, pool, plen, {False{} : Bool})
      tokens_from_word_table.if_194(Bool.not(PoolWrite.get_ok(pw)), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, pw, _fuel_191)

@unsafe def tokens_from_word_table.while_191(_fuel_191: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match _fuel_191 _cond:
    case 0n _:
      tokens_from_word_table.while_exit_192(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_ False{}:
      tokens_from_word_table.while_exit_192(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_fuel_191 True{}:
      +a = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(i)))
      +b = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))))
      tokens_from_word_table.if_193((P.U64.is_lt(b, a) || P.U64.is_gt(b, P.U64.from_u32(P.List.len_u32(U32, words_bytes)))), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, a, b, _fuel_191)

def tokens_from_word_table.while_exit_196(+i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  {CapParseResult{i, plen, ok} : CapParseResult}

@unsafe def tokens_from_word_table.if_198(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +pw: PoolWrite, +_fuel_195: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_196(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = PoolWrite.get_new_len(pw)
      +out = P.List.set_at(CaptionTok, out, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{P.List.get_i64(starts_ms, P.U64.to_u32(i)), P.List.get_i64(ends_ms, P.U64.to_u32(i)), PoolWrite.get_off(pw), PoolWrite.get_len(pw), P.I32.from_u32(65536)} : CaptionTok})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      tokens_from_word_table.while_195(_fuel_195, P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_197(cond: Bool, +ok: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +a: P.U64, +b: P.U64, +_fuel_195: Nat) -> CapParseResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      tokens_from_word_table.while_exit_196(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +pw = copy_range_to_pool(words_bytes, a, b, pool, plen, {False{} : Bool})
      tokens_from_word_table.if_198(Bool.not(PoolWrite.get_ok(pw)), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, pw, _fuel_195)

@unsafe def tokens_from_word_table.while_195(_fuel_195: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +ok: Bool, +pool: List<&2, U32>, +plen: P.U64, +out: List<&2, CaptionTok>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match _fuel_195 _cond:
    case 0n _:
      tokens_from_word_table.while_exit_196(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_ False{}:
      tokens_from_word_table.while_exit_196(i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case 1n+_fuel_195 True{}:
      +a = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(i)))
      +b = P.U64.from_u32(P.List.get_u32(word_offsets, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))))
      tokens_from_word_table.if_197((P.U64.is_lt(b, a) || P.U64.is_gt(b, P.U64.from_u32(P.List.len_u32(U32, words_bytes)))), ok, i, n, word_offsets, words_bytes, pool, plen, out, starts_ms, ends_ms, a, b, _fuel_195)

def tokens_from_word_table.if_190(cond: Bool, +n: P.U64, +out: List<&2, CaptionTok>, +ok: Bool, +word_offsets: List<&2, U32>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match cond:
    case True{}:
      +n = P.U64.from_u32(P.List.len_u32(CaptionTok, out))
      +ok = {False{} : Bool}
      +plen = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      tokens_from_word_table.while_191(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)
    case False{}:
      +plen = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      tokens_from_word_table.while_195(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, word_offsets, words_bytes, ok, pool, plen, out, starts_ms, ends_ms)

def tokens_from_word_table.if_180(cond: Bool, +full: P.U64, +word_offsets: List<&2, U32>, +out: List<&2, CaptionTok>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>) -> CapParseResult:
  match cond:
    case True{}:
      +full = P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, word_offsets)), {P.U64{0, 1} : P.U64})
      +ok = {True{} : Bool}
      +n = full
      tokens_from_word_table.if_181(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(CaptionTok, out)), n), n, out, ok, word_offsets, words_bytes, pool, starts_ms, ends_ms)
    case False{}:
      +ok = {True{} : Bool}
      +n = full
      tokens_from_word_table.if_190(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(CaptionTok, out)), n), n, out, ok, word_offsets, words_bytes, pool, starts_ms, ends_ms)

def tokens_from_word_table.if_160(cond: Bool, +full: P.U64, +ends_ms: List<&2, P.I64>, +word_offsets: List<&2, U32>, +out: List<&2, CaptionTok>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>, +starts_ms: List<&2, P.I64>) -> CapParseResult:
  match cond:
    case True{}:
      +full = P.U64.from_u32(P.List.len_u32(P.I64, ends_ms))
      tokens_from_word_table.if_161(P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, word_offsets)), {P.U64{0, 1} : P.U64}), full), full, word_offsets, out, words_bytes, pool, starts_ms, ends_ms)
    case False{}:
      tokens_from_word_table.if_180(P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, word_offsets)), {P.U64{0, 1} : P.U64}), full), full, word_offsets, out, words_bytes, pool, starts_ms, ends_ms)

def tokens_from_word_table.if_159(cond: Bool, +starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +word_offsets: List<&2, U32>, +out: List<&2, CaptionTok>, +words_bytes: List<&2, U32>, +pool: List<&2, U32>) -> CapParseResult:
  match cond:
    case True{}:
      {CapParseResult{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {True{} : Bool}} : CapParseResult}
    case False{}:
      +full = P.U64.from_u32(P.List.len_u32(P.I64, starts_ms))
      tokens_from_word_table.if_160(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, ends_ms)), full), full, ends_ms, word_offsets, out, words_bytes, pool, starts_ms)

def tokens_from_word_table(+starts_ms: List<&2, P.I64>, +ends_ms: List<&2, P.I64>, +words_bytes: List<&2, U32>, +word_offsets: List<&2, U32>, +out: List<&2, CaptionTok>, +pool: List<&2, U32>) -> CapParseResult:
  tokens_from_word_table.if_159((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, word_offsets)), {P.U64{0, 0} : P.U64}) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I64, starts_ms)), {P.U64{0, 0} : P.U64})), starts_ms, ends_ms, word_offsets, out, words_bytes, pool)

def write_byte.if_199(cond: Bool, +out: List<&2, U32>, +pos: P.U64, +b: U32) -> P.U64:
  match cond:
    case True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(pos)), b)
      P.U64.add(pos, {P.U64{0, 1} : P.U64})
    case False{}:
      pos

def write_byte(+out: List<&2, U32>, +pos: P.U64, +b: U32) -> P.U64:
  write_byte.if_199(P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, out))), out, pos, b)

def write_bytes.while_exit_201(+i: U32, +bytes: List<&2, U32>, +pos: P.U64, +out: List<&2, U32>) -> P.U64:
  pos

def write_bytes.while_200(_fuel_200: Nat, _cond: Bool, +i: U32, +bytes: List<&2, U32>, +pos: P.U64, +out: List<&2, U32>) -> P.U64:
  match _fuel_200 _cond:
    case 0n _:
      write_bytes.while_exit_201(i, bytes, pos, out)
    case 1n+_ False{}:
      write_bytes.while_exit_201(i, bytes, pos, out)
    case 1n+_fuel_200 True{}:
      +pos = write_byte(out, pos, P.List.get_u32(bytes, i))
      +i = (i + {1 : U32} : U32)
      write_bytes.while_200(_fuel_200, U32.is_lt(i, P.U64.to_u32(P.U64.from_u32(P.List.len_u32(U32, bytes)))), i, bytes, pos, out)

def write_bytes(+out: List<&2, U32>, +pos_in: P.U64, +bytes: List<&2, U32>) -> P.U64:
  +pos = pos_in
  +i = {0 : U32}
  write_bytes.while_200(U32.to_nat(65536), U32.is_lt(i, P.U64.to_u32(P.U64.from_u32(P.List.len_u32(U32, bytes)))), i, bytes, pos, out)

def write_u64_dec.while_exit_206(+k: P.U64, +pos: P.U64, +out: List<&2, U32>, +buf: List<&2, U32>) -> P.U64:
  pos

def write_u64_dec.while_205(_fuel_205: Nat, _cond: Bool, +k: P.U64, +pos: P.U64, +out: List<&2, U32>, +buf: List<&2, U32>) -> P.U64:
  match _fuel_205 _cond:
    case 0n _:
      write_u64_dec.while_exit_206(k, pos, out, buf)
    case 1n+_ False{}:
      write_u64_dec.while_exit_206(k, pos, out, buf)
    case 1n+_fuel_205 True{}:
      +k = P.U64.sub(k, {P.U64{0, 1} : P.U64})
      +pos = write_byte(out, pos, P.List.get_u32(buf, P.U64.to_u32(k)))
      write_u64_dec.while_205(_fuel_205, P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), k, pos, out, buf)

def write_u64_dec.while_exit_204(+v: P.U64, +k: P.U64, +buf: List<&2, U32>, +pos: P.U64, +out: List<&2, U32>) -> P.U64:
  write_u64_dec.while_205(U32.to_nat(65536), P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), k, pos, out, buf)

def write_u64_dec.while_203(_fuel_203: Nat, _cond: Bool, +v: P.U64, +k: P.U64, +buf: List<&2, U32>, +pos: P.U64, +out: List<&2, U32>) -> P.U64:
  match _fuel_203 _cond:
    case 0n _:
      write_u64_dec.while_exit_204(v, k, buf, pos, out)
    case 1n+_ False{}:
      write_u64_dec.while_exit_204(v, k, buf, pos, out)
    case 1n+_fuel_203 True{}:
      +buf = P.List.set_at(U32, buf, U32.to_nat(P.U64.to_u32(k)), ({48 : U32} + P.U64.to_u32(P.U64.mod(v, {P.U64{0, 10} : P.U64})) : U32))
      +v = P.U64.div(v, {P.U64{0, 10} : P.U64})
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      write_u64_dec.while_203(_fuel_203, (P.U64.is_gt(v, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(k, {P.U64{0, 20} : P.U64})), v, k, buf, pos, out)

def write_u64_dec.if_202(cond: Bool, +out: List<&2, U32>, +pos: P.U64, +v_in: P.U64) -> P.U64:
  match cond:
    case True{}:
      write_byte(out, pos, {48 : U32})
    case False{}:
      +buf = P.List.repeat(U32, {20 : U32}, {0 : U32})
      +v = v_in
      +k = {P.U64{0, 0} : P.U64}
      write_u64_dec.while_203(U32.to_nat(65536), (P.U64.is_gt(v, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(k, {P.U64{0, 20} : P.U64})), v, k, buf, pos, out)

def write_u64_dec(+out: List<&2, U32>, +pos_in: P.U64, +v_in: P.U64) -> P.U64:
  +pos = pos_in
  write_u64_dec.if_202(P.U64.is_eq(v_in, {P.U64{0, 0} : P.U64}), out, pos, v_in)

def write_pad2(+out: List<&2, U32>, +pos_in: P.U64, +v: P.U64) -> P.U64:
  +pos = write_byte(out, pos_in, ({48 : U32} + P.U64.to_u32(P.U64.mod(P.U64.div(v, {P.U64{0, 10} : P.U64}), {P.U64{0, 10} : P.U64})) : U32))
  +pos = write_byte(out, pos, ({48 : U32} + P.U64.to_u32(P.U64.mod(v, {P.U64{0, 10} : P.U64})) : U32))
  pos

def write_pad3(+out: List<&2, U32>, +pos_in: P.U64, +v: P.U64) -> P.U64:
  +pos = write_byte(out, pos_in, ({48 : U32} + P.U64.to_u32(P.U64.mod(P.U64.div(v, {P.U64{0, 100} : P.U64}), {P.U64{0, 10} : P.U64})) : U32))
  +pos = write_pad2(out, pos, P.U64.mod(v, {P.U64{0, 100} : P.U64}))
  pos

def write_time_srt.if_207(cond: Bool, +ms_in: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.I64.to_u64(ms_in)

def write_time_srt.if_208(cond: Bool, +pos: P.U64, +out: List<&2, U32>, +hours: P.U64, +mins: P.U64, +secs: P.U64, +millis: P.U64) -> P.U64:
  match cond:
    case True{}:
      +pos = write_u64_dec(out, pos, hours)
      +pos = write_byte(out, pos, {58 : U32})
      +pos = write_pad2(out, pos, mins)
      +pos = write_byte(out, pos, {58 : U32})
      +pos = write_pad2(out, pos, secs)
      +pos = write_byte(out, pos, {44 : U32})
      +pos = write_pad3(out, pos, millis)
      pos
    case False{}:
      +pos = write_pad2(out, pos, hours)
      +pos = write_byte(out, pos, {58 : U32})
      +pos = write_pad2(out, pos, mins)
      +pos = write_byte(out, pos, {58 : U32})
      +pos = write_pad2(out, pos, secs)
      +pos = write_byte(out, pos, {44 : U32})
      +pos = write_pad3(out, pos, millis)
      pos

def write_time_srt(+out: List<&2, U32>, +pos_in: P.U64, +ms_in: P.I64) -> P.U64:
  +pos = pos_in
  +ms = write_time_srt.if_207(P.I64.is_lt(ms_in, {P.I64{0, 0} : P.I64}), ms_in)
  +hours = P.U64.div(ms, {P.U64{0, 3600000} : P.U64})
  +mins = P.U64.div(P.U64.mod(ms, {P.U64{0, 3600000} : P.U64}), {P.U64{0, 60000} : P.U64})
  +secs = P.U64.div(P.U64.mod(ms, {P.U64{0, 60000} : P.U64}), {P.U64{0, 1000} : P.U64})
  +millis = P.U64.mod(ms, {P.U64{0, 1000} : P.U64})
  write_time_srt.if_208(P.U64.is_ge(hours, {P.U64{0, 100} : P.U64}), pos, out, hours, mins, secs, millis)

def serialize_srt.while_exit_210(+i: P.U64, +tokens: List<&2, CaptionTok>, +pos: P.U64, +out: List<&2, U32>, +pool: List<&2, U32>) -> P.U64:
  pos

@unsafe def serialize_srt.while_exit_213(+k: P.U64, +slen: P.U64, +pos: P.U64, +out: List<&2, U32>, +pool: List<&2, U32>, +off: P.U64, +i: P.U64, +tokens: List<&2, CaptionTok>, +_fuel_209: Nat) -> P.U64:
  +pos = write_byte(out, pos, {10 : U32})
  +pos = write_byte(out, pos, {10 : U32})
  +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
  serialize_srt.while_209(_fuel_209, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, pos, out, pool)

def serialize_srt.while_212(_fuel_212: Nat, _cond: Bool, +k: P.U64, +slen: P.U64, +pos: P.U64, +out: List<&2, U32>, +pool: List<&2, U32>, +off: P.U64, +i: P.U64, +tokens: List<&2, CaptionTok>, +_fuel_209: Nat) -> P.U64:
  match _fuel_212 _cond:
    case 0n _:
      serialize_srt.while_exit_213(k, slen, pos, out, pool, off, i, tokens, _fuel_209)
    case 1n+_ False{}:
      serialize_srt.while_exit_213(k, slen, pos, out, pool, off, i, tokens, _fuel_209)
    case 1n+_fuel_212 True{}:
      +pos = write_byte(out, pos, P.List.get_u32(pool, P.U64.to_u32(P.U64.add(off, k))))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      serialize_srt.while_212(_fuel_212, P.U64.is_lt(k, slen), k, slen, pos, out, pool, off, i, tokens, _fuel_209)

@unsafe def serialize_srt.if_211(cond: Bool, +slen: P.U64, +pos: P.U64, +out: List<&2, U32>, +pool: List<&2, U32>, +off: P.U64, +i: P.U64, +tokens: List<&2, CaptionTok>, +_fuel_209: Nat) -> P.U64:
  match cond:
    case True{}:
      +k = {P.U64{0, 0} : P.U64}
      serialize_srt.while_212(U32.to_nat(65536), P.U64.is_lt(k, slen), k, slen, pos, out, pool, off, i, tokens, _fuel_209)
    case False{}:
      +pos = write_byte(out, pos, {10 : U32})
      +pos = write_byte(out, pos, {10 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      serialize_srt.while_209(_fuel_209, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, pos, out, pool)

@unsafe def serialize_srt.while_209(_fuel_209: Nat, _cond: Bool, +i: P.U64, +tokens: List<&2, CaptionTok>, +pos: P.U64, +out: List<&2, U32>, +pool: List<&2, U32>) -> P.U64:
  match _fuel_209 _cond:
    case 0n _:
      serialize_srt.while_exit_210(i, tokens, pos, out, pool)
    case 1n+_ False{}:
      serialize_srt.while_exit_210(i, tokens, pos, out, pool)
    case 1n+_fuel_209 True{}:
      +tok = P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok})
      +pos = write_u64_dec(out, pos, P.U64.add(i, {P.U64{0, 1} : P.U64}))
      +pos = write_byte(out, pos, {10 : U32})
      +pos = write_time_srt(out, pos, CaptionTok.get_start_ms(tok))
      +pos = write_bytes(out, pos, {Con{{32 : U32}, Con{{45 : U32}, Con{{45 : U32}, Con{{62 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>})
      +pos = write_time_srt(out, pos, CaptionTok.get_end_ms(tok))
      +pos = write_byte(out, pos, {10 : U32})
      +off = P.U64.from_u32(CaptionTok.get_str_off(tok))
      +slen = P.U64.from_u32(CaptionTok.get_str_len(tok))
      serialize_srt.if_211((P.U64.is_lt(off, P.U64.from_u32(P.List.len_u32(U32, pool))) && P.U64.is_le(slen, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, pool)), off))), slen, pos, out, pool, off, i, tokens, _fuel_209)

def serialize_srt(+tokens: List<&2, CaptionTok>, +pool: List<&2, U32>, +out: List<&2, U32>) -> P.U64:
  +pos = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  serialize_srt.while_209(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, pos, out, pool)

def tiktok_page_end_index.while_exit_215(+j: P.U64, +tokens: List<&2, CaptionTok>, +start: P.U64, +pend: P.I64, +combine: P.I64, +pstart: P.I64) -> P.U64:
  j

@unsafe def tiktok_page_end_index.if_218(cond: Bool, +pend: P.I64, +tk: CaptionTok, +j: P.U64, +tokens: List<&2, CaptionTok>, +start: P.U64, +_fuel_214: Nat, +combine: P.I64, +pstart: P.I64) -> P.U64:
  match cond:
    case True{}:
      +pend = CaptionTok.get_end_ms(tk)
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      tiktok_page_end_index.while_214(_fuel_214, (P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))) && P.U64.is_lt(P.U64.sub(j, start), {P.U64{0, 8} : P.U64})), j, tokens, start, pend, combine, pstart)
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      tiktok_page_end_index.while_214(_fuel_214, (P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))) && P.U64.is_lt(P.U64.sub(j, start), {P.U64{0, 8} : P.U64})), j, tokens, start, pend, combine, pstart)

def tiktok_page_end_index.if_217(cond: Bool, +j: P.U64, +tokens: List<&2, CaptionTok>, +start: P.U64, +pend: P.I64, +combine: P.I64, +pstart: P.I64, +tk: CaptionTok, +_fuel_214: Nat) -> P.U64:
  match cond:
    case True{}:
      tiktok_page_end_index.while_exit_215(j, tokens, start, pend, combine, pstart)
    case False{}:
      tiktok_page_end_index.if_218(P.I64.is_gt(CaptionTok.get_end_ms(tk), pend), pend, tk, j, tokens, start, _fuel_214, combine, pstart)

def tiktok_page_end_index.if_216(cond: Bool, +j: P.U64, +tokens: List<&2, CaptionTok>, +start: P.U64, +pend: P.I64, +combine: P.I64, +pstart: P.I64, +tk: CaptionTok, +_fuel_214: Nat) -> P.U64:
  match cond:
    case True{}:
      tiktok_page_end_index.while_exit_215(j, tokens, start, pend, combine, pstart)
    case False{}:
      tiktok_page_end_index.if_217(P.I64.is_gt(P.I64.sub(CaptionTok.get_end_ms(tk), pstart), combine), j, tokens, start, pend, combine, pstart, tk, _fuel_214)

@unsafe def tiktok_page_end_index.while_214(_fuel_214: Nat, _cond: Bool, +j: P.U64, +tokens: List<&2, CaptionTok>, +start: P.U64, +pend: P.I64, +combine: P.I64, +pstart: P.I64) -> P.U64:
  match _fuel_214 _cond:
    case 0n _:
      tiktok_page_end_index.while_exit_215(j, tokens, start, pend, combine, pstart)
    case 1n+_ False{}:
      tiktok_page_end_index.while_exit_215(j, tokens, start, pend, combine, pstart)
    case 1n+_fuel_214 True{}:
      +tk = P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(j)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok})
      tiktok_page_end_index.if_216(P.I64.is_gt(P.I64.sub(CaptionTok.get_start_ms(tk), pend), combine), j, tokens, start, pend, combine, pstart, tk, _fuel_214)

def tiktok_page_end_index(+tokens: List<&2, CaptionTok>, +start: P.U64, +combine: P.I64) -> P.U64:
  +pstart = CaptionTok.get_start_ms(P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(start)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok}))
  +pend = CaptionTok.get_end_ms(P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(start)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok}))
  +j = P.U64.add(start, {P.U64{0, 1} : P.U64})
  tiktok_page_end_index.while_214(U32.to_nat(65536), (P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))) && P.U64.is_lt(P.U64.sub(j, start), {P.U64{0, 8} : P.U64})), j, tokens, start, pend, combine, pstart)

def page_max_end_ms.while_exit_220(+i: P.U64, +end: P.U64, +tokens: List<&2, CaptionTok>, +mx: P.I64) -> P.I64:
  mx

@unsafe def page_max_end_ms.if_221(cond: Bool, +mx: P.I64, +tokens: List<&2, CaptionTok>, +i: P.U64, +end: P.U64, +_fuel_219: Nat) -> P.I64:
  match cond:
    case True{}:
      +mx = CaptionTok.get_end_ms(P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok}))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      page_max_end_ms.while_219(_fuel_219, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, mx)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      page_max_end_ms.while_219(_fuel_219, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, mx)

@unsafe def page_max_end_ms.while_219(_fuel_219: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +tokens: List<&2, CaptionTok>, +mx: P.I64) -> P.I64:
  match _fuel_219 _cond:
    case 0n _:
      page_max_end_ms.while_exit_220(i, end, tokens, mx)
    case 1n+_ False{}:
      page_max_end_ms.while_exit_220(i, end, tokens, mx)
    case 1n+_fuel_219 True{}:
      page_max_end_ms.if_221(P.I64.is_gt(CaptionTok.get_end_ms(P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok})), mx), mx, tokens, i, end, _fuel_219)

def page_max_end_ms(+tokens: List<&2, CaptionTok>, +start: P.U64, +end: P.U64) -> P.I64:
  +mx = CaptionTok.get_end_ms(P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(start)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok}))
  +i = P.U64.add(start, {P.U64{0, 1} : P.U64})
  page_max_end_ms.while_219(U32.to_nat(65536), (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, mx)

def create_tiktok_pages.if_222(cond: Bool, +combine_within_ms: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      combine_within_ms

def create_tiktok_pages.while_exit_225(+i: P.U64, +tokens: List<&2, CaptionTok>, +pages: P.U64, +out_pages: List<&2, TikTokPage>, +ok: Bool, +combine: P.I64) -> TikTokPageResult:
  {TikTokPageResult{pages, ok} : TikTokPageResult}

def create_tiktok_pages.if_227(cond: Bool, +pstart: P.I64, +pend: P.I64) -> P.I64:
  match cond:
    case True{}:
      pstart
    case False{}:
      pend

@unsafe def create_tiktok_pages.if_226(cond: Bool, +ok: Bool, +i: P.U64, +tokens: List<&2, CaptionTok>, +pages: P.U64, +out_pages: List<&2, TikTokPage>, +combine: P.I64, +_fuel_224: Nat) -> TikTokPageResult:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      create_tiktok_pages.while_exit_225(i, tokens, pages, out_pages, ok, combine)
    case False{}:
      +j = tiktok_page_end_index(tokens, i, combine)
      +pstart = CaptionTok.get_start_ms(P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok}))
      +pend = page_max_end_ms(tokens, i, j)
      +out_pages = P.List.set_at(TikTokPage, out_pages, U32.to_nat(P.U64.to_u32(pages)), {TikTokPage{pstart, create_tiktok_pages.if_227(P.I64.is_lt(pend, pstart), pstart, pend), P.U64.to_u32(i), P.U64.to_u32(P.U64.sub(j, i))} : TikTokPage})
      +pages = P.U64.add(pages, {P.U64{0, 1} : P.U64})
      +i = j
      create_tiktok_pages.while_224(_fuel_224, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, pages, out_pages, ok, combine)

@unsafe def create_tiktok_pages.while_224(_fuel_224: Nat, _cond: Bool, +i: P.U64, +tokens: List<&2, CaptionTok>, +pages: P.U64, +out_pages: List<&2, TikTokPage>, +ok: Bool, +combine: P.I64) -> TikTokPageResult:
  match _fuel_224 _cond:
    case 0n _:
      create_tiktok_pages.while_exit_225(i, tokens, pages, out_pages, ok, combine)
    case 1n+_ False{}:
      create_tiktok_pages.while_exit_225(i, tokens, pages, out_pages, ok, combine)
    case 1n+_fuel_224 True{}:
      create_tiktok_pages.if_226(P.U64.is_ge(pages, P.U64.from_u32(P.List.len_u32(TikTokPage, out_pages))), ok, i, tokens, pages, out_pages, combine, _fuel_224)

def create_tiktok_pages.if_223(cond: Bool, +tokens: List<&2, CaptionTok>, +out_pages: List<&2, TikTokPage>, +combine: P.I64) -> TikTokPageResult:
  match cond:
    case True{}:
      {TikTokPageResult{{P.U64{0, 0} : P.U64}, {True{} : Bool}} : TikTokPageResult}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      +pages = {P.U64{0, 0} : P.U64}
      +ok = {True{} : Bool}
      create_tiktok_pages.while_224(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, pages, out_pages, ok, combine)

def create_tiktok_pages(+tokens: List<&2, CaptionTok>, +_pool: List<&2, U32>, +out_pages: List<&2, TikTokPage>, +_pool_page: List<&2, U32>, +combine_within_ms: P.I64) -> TikTokPageResult:
  +combine = create_tiktok_pages.if_222(P.I64.is_lt(combine_within_ms, {P.I64{0, 0} : P.I64}), combine_within_ms)
  create_tiktok_pages.if_223(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)), {P.U64{0, 0} : P.U64}), tokens, out_pages, combine)

def active_page.while_exit_229(+i: P.U64, +pages: List<&2, TikTokPage>, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  {None{} : Maybe<&2, P.U64>}

@unsafe def active_page.if_230(cond: Bool, +i: P.U64, +pages: List<&2, TikTokPage>, +_fuel_228: Nat, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {Some{i} : Maybe<&2, P.U64>}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_page.while_228(_fuel_228, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(TikTokPage, pages))), i, pages, t_ms)

@unsafe def active_page.while_228(_fuel_228: Nat, _cond: Bool, +i: P.U64, +pages: List<&2, TikTokPage>, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match _fuel_228 _cond:
    case 0n _:
      active_page.while_exit_229(i, pages, t_ms)
    case 1n+_ False{}:
      active_page.while_exit_229(i, pages, t_ms)
    case 1n+_fuel_228 True{}:
      +p = P.List.get_or(TikTokPage, pages, U32.to_nat(P.U64.to_u32(i)), {TikTokPage{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : TikTokPage})
      active_page.if_230((P.I64.is_ge(t_ms, TikTokPage.get_start_ms(p)) && P.I64.is_lt(t_ms, TikTokPage.get_end_ms(p))), i, pages, _fuel_228, t_ms)

def active_page(+pages: List<&2, TikTokPage>, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  +i = {P.U64{0, 0} : P.U64}
  active_page.while_228(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(TikTokPage, pages))), i, pages, t_ms)

def active_token_in_page.while_exit_233(+i: P.U64, +end: P.U64, +tokens: List<&2, CaptionTok>, +t_ms: P.I64, +found: Bool, +best_start: P.I64, +best: Maybe<&2, P.U64>) -> Maybe<&2, P.U64>:
  best

@unsafe def active_token_in_page.if_235(cond: Bool, +best: Maybe<&2, P.U64>, +i: P.U64, +best_start: P.I64, +tk: CaptionTok, +found: Bool, +end: P.U64, +tokens: List<&2, CaptionTok>, +_fuel_232: Nat, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      +best = {Some{i} : Maybe<&2, P.U64>}
      +best_start = CaptionTok.get_start_ms(tk)
      +found = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token_in_page.while_232(_fuel_232, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, t_ms, found, best_start, best)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token_in_page.while_232(_fuel_232, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, t_ms, found, best_start, best)

@unsafe def active_token_in_page.if_234(cond: Bool, +found: Bool, +tk: CaptionTok, +best_start: P.I64, +best: Maybe<&2, P.U64>, +i: P.U64, +end: P.U64, +tokens: List<&2, CaptionTok>, +_fuel_232: Nat, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      active_token_in_page.if_235((Bool.not(found) || P.I64.is_ge(CaptionTok.get_start_ms(tk), best_start)), best, i, best_start, tk, found, end, tokens, _fuel_232, t_ms)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token_in_page.while_232(_fuel_232, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, t_ms, found, best_start, best)

@unsafe def active_token_in_page.while_232(_fuel_232: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +tokens: List<&2, CaptionTok>, +t_ms: P.I64, +found: Bool, +best_start: P.I64, +best: Maybe<&2, P.U64>) -> Maybe<&2, P.U64>:
  match _fuel_232 _cond:
    case 0n _:
      active_token_in_page.while_exit_233(i, end, tokens, t_ms, found, best_start, best)
    case 1n+_ False{}:
      active_token_in_page.while_exit_233(i, end, tokens, t_ms, found, best_start, best)
    case 1n+_fuel_232 True{}:
      +tk = P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok})
      active_token_in_page.if_234((P.I64.is_ge(t_ms, CaptionTok.get_start_ms(tk)) && P.I64.is_lt(t_ms, CaptionTok.get_end_ms(tk))), found, tk, best_start, best, i, end, tokens, _fuel_232, t_ms)

def active_token_in_page.while_exit_237(+i: P.U64, +end: P.U64, +tokens: List<&2, CaptionTok>, +t_ms: P.I64, +found: Bool, +best_start: P.I64, +best: Maybe<&2, P.U64>) -> Maybe<&2, P.U64>:
  best

@unsafe def active_token_in_page.if_239(cond: Bool, +best: Maybe<&2, P.U64>, +i: P.U64, +best_start: P.I64, +tk: CaptionTok, +found: Bool, +end: P.U64, +tokens: List<&2, CaptionTok>, +_fuel_236: Nat, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      +best = {Some{i} : Maybe<&2, P.U64>}
      +best_start = CaptionTok.get_start_ms(tk)
      +found = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token_in_page.while_236(_fuel_236, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, t_ms, found, best_start, best)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token_in_page.while_236(_fuel_236, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, t_ms, found, best_start, best)

@unsafe def active_token_in_page.if_238(cond: Bool, +found: Bool, +tk: CaptionTok, +best_start: P.I64, +best: Maybe<&2, P.U64>, +i: P.U64, +end: P.U64, +tokens: List<&2, CaptionTok>, +_fuel_236: Nat, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      active_token_in_page.if_239((Bool.not(found) || P.I64.is_ge(CaptionTok.get_start_ms(tk), best_start)), best, i, best_start, tk, found, end, tokens, _fuel_236, t_ms)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token_in_page.while_236(_fuel_236, (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, t_ms, found, best_start, best)

@unsafe def active_token_in_page.while_236(_fuel_236: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +tokens: List<&2, CaptionTok>, +t_ms: P.I64, +found: Bool, +best_start: P.I64, +best: Maybe<&2, P.U64>) -> Maybe<&2, P.U64>:
  match _fuel_236 _cond:
    case 0n _:
      active_token_in_page.while_exit_237(i, end, tokens, t_ms, found, best_start, best)
    case 1n+_ False{}:
      active_token_in_page.while_exit_237(i, end, tokens, t_ms, found, best_start, best)
    case 1n+_fuel_236 True{}:
      +tk = P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok})
      active_token_in_page.if_238((P.I64.is_ge(t_ms, CaptionTok.get_start_ms(tk)) && P.I64.is_lt(t_ms, CaptionTok.get_end_ms(tk))), found, tk, best_start, best, i, end, tokens, _fuel_236, t_ms)

def active_token_in_page.if_231(cond: Bool, +end: P.U64, +tokens: List<&2, CaptionTok>, +start: P.U64, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      +end = P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))
      +best = {None{} : Maybe<&2, P.U64>}
      +best_start = {P.I64{0, 0} : P.I64}
      +found = {False{} : Bool}
      +i = start
      active_token_in_page.while_232(U32.to_nat(65536), (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, t_ms, found, best_start, best)
    case False{}:
      +best = {None{} : Maybe<&2, P.U64>}
      +best_start = {P.I64{0, 0} : P.I64}
      +found = {False{} : Bool}
      +i = start
      active_token_in_page.while_236(U32.to_nat(65536), (P.U64.is_lt(i, end) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens)))), i, end, tokens, t_ms, found, best_start, best)

def active_token_in_page(+tokens: List<&2, CaptionTok>, +page: TikTokPage, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  +start = P.U64.from_u32(TikTokPage.get_tok_start(page))
  +end = P.U64.add(start, P.U64.from_u32(TikTokPage.get_tok_count(page)))
  active_token_in_page.if_231(P.U64.is_gt(end, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), end, tokens, start, t_ms)

def active_token.while_exit_241(+i: P.U64, +tokens: List<&2, CaptionTok>, +t_ms: P.I64, +found: Bool, +best_start: P.I64, +best: Maybe<&2, P.U64>) -> Maybe<&2, P.U64>:
  best

@unsafe def active_token.if_243(cond: Bool, +best: Maybe<&2, P.U64>, +i: P.U64, +best_start: P.I64, +tk: CaptionTok, +found: Bool, +tokens: List<&2, CaptionTok>, +_fuel_240: Nat, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      +best = {Some{i} : Maybe<&2, P.U64>}
      +best_start = CaptionTok.get_start_ms(tk)
      +found = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token.while_240(_fuel_240, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, t_ms, found, best_start, best)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token.while_240(_fuel_240, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, t_ms, found, best_start, best)

@unsafe def active_token.if_242(cond: Bool, +found: Bool, +tk: CaptionTok, +best_start: P.I64, +best: Maybe<&2, P.U64>, +i: P.U64, +tokens: List<&2, CaptionTok>, +_fuel_240: Nat, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      active_token.if_243((Bool.not(found) || P.I64.is_ge(CaptionTok.get_start_ms(tk), best_start)), best, i, best_start, tk, found, tokens, _fuel_240, t_ms)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_token.while_240(_fuel_240, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, t_ms, found, best_start, best)

@unsafe def active_token.while_240(_fuel_240: Nat, _cond: Bool, +i: P.U64, +tokens: List<&2, CaptionTok>, +t_ms: P.I64, +found: Bool, +best_start: P.I64, +best: Maybe<&2, P.U64>) -> Maybe<&2, P.U64>:
  match _fuel_240 _cond:
    case 0n _:
      active_token.while_exit_241(i, tokens, t_ms, found, best_start, best)
    case 1n+_ False{}:
      active_token.while_exit_241(i, tokens, t_ms, found, best_start, best)
    case 1n+_fuel_240 True{}:
      +tk = P.List.get_or(CaptionTok, tokens, U32.to_nat(P.U64.to_u32(i)), {CaptionTok{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}} : CaptionTok})
      active_token.if_242((P.I64.is_ge(t_ms, CaptionTok.get_start_ms(tk)) && P.I64.is_lt(t_ms, CaptionTok.get_end_ms(tk))), found, tk, best_start, best, i, tokens, _fuel_240, t_ms)

def active_token(+tokens: List<&2, CaptionTok>, +t_ms: P.I64) -> Maybe<&2, P.U64>:
  +best = {None{} : Maybe<&2, P.U64>}
  +best_start = {P.I64{0, 0} : P.I64}
  +found = {False{} : Bool}
  +i = {P.U64{0, 0} : P.U64}
  active_token.while_240(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionTok, tokens))), i, tokens, t_ms, found, best_start, best)
