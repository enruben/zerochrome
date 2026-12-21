import Base
import ../../rt/prim.bend as P
import ./m4math.bend as M_m4math

def HALF_Q24() -> P.I64:
  {P.I64{0, 8388608} : P.I64}

def SIXTH_Q24() -> P.I64:
  {P.I64{0, 2796203} : P.I64}

def THIRD_Q24() -> P.I64:
  {P.I64{0, 5592405} : P.I64}

def TWO_THIRDS_Q24() -> P.I64:
  {P.I64{0, 11184811} : P.I64}

def Q12_92() -> P.I64:
  {P.I64{0, 216761631} : P.I64}

def Q00031308() -> P.I64:
  {P.I64{0, 52526} : P.I64}

def Q004045() -> P.I64:
  {P.I64{0, 678638} : P.I64}

def Q1055() -> P.I64:
  {P.I64{0, 17699963} : P.I64}

def Q0055() -> P.I64:
  {P.I64{0, 922747} : P.I64}

def Q2_4() -> P.I64:
  {P.I64{0, 40265318} : P.I64}

def QINV24() -> P.I64:
  {P.I64{0, 6990507} : P.I64}

def VAL255_Q24() -> P.I64:
  {P.I64{0, 4278190080} : P.I64}

def R255_Q16() -> P.I64:
  {P.I64{0, 16711680} : P.I64}

def P100_Q16() -> P.I64:
  {P.I64{0, 6553600} : P.I64}

def DEG360_Q24() -> P.I64:
  {P.I64{1, 1744830464} : P.I64}

def OK1() -> P.I64:
  {P.I64{0, 6649445} : P.I64}

def OK2() -> P.I64:
  {P.I64{0, 3620586} : P.I64}

def OK3() -> P.I64:
  {P.I64{4294967295, 4293196271} : P.I64}

def OK4() -> P.I64:
  {P.I64{4294967295, 4293896001} : P.I64}

def OK5() -> P.I64:
  {P.I64{4294967295, 4293466001} : P.I64}

def OK6() -> P.I64:
  {P.I64{4294967295, 4273299764} : P.I64}

def OK7() -> P.I64:
  {P.I64{0, 68396375} : P.I64}

def OK8() -> P.I64:
  {P.I64{4294967295, 4239473104} : P.I64}

def OK9() -> P.I64:
  {P.I64{0, 3875032} : P.I64}

def OK10() -> P.I64:
  {P.I64{4294967295, 4273686438} : P.I64}

def OK11() -> P.I64:
  {P.I64{0, 43784464} : P.I64}

def OK12() -> P.I64:
  {P.I64{4294967295, 4289240907} : P.I64}

def OK13() -> P.I64:
  {P.I64{4294967295, 4294896897} : P.I64}

def OK14() -> P.I64:
  {P.I64{4294967295, 4283165890} : P.I64}

def OK15() -> P.I64:
  {P.I64{0, 28649021} : P.I64}

def L2O1() -> P.I64:
  {P.I64{0, 6915929} : P.I64}

def L2O2() -> P.I64:
  {P.I64{0, 8998167} : P.I64}

def L2O3() -> P.I64:
  {P.I64{0, 863121} : P.I64}

def L2O4() -> P.I64:
  {P.I64{0, 3555151} : P.I64}

def L2O5() -> P.I64:
  {P.I64{0, 11420243} : P.I64}

def L2O6() -> P.I64:
  {P.I64{0, 1801822} : P.I64}

def L2O7() -> P.I64:
  {P.I64{0, 1481469} : P.I64}

def L2O8() -> P.I64:
  {P.I64{0, 4726458} : P.I64}

def L2O9() -> P.I64:
  {P.I64{0, 10569289} : P.I64}

def L2O10() -> P.I64:
  {P.I64{0, 3530836} : P.I64}

def L2O11() -> P.I64:
  {P.I64{0, 13314697} : P.I64}

def L2O12() -> P.I64:
  {P.I64{4294967295, 4294898978} : P.I64}

def L2O13() -> P.I64:
  {P.I64{0, 33185308} : P.I64}

def L2O14() -> P.I64:
  {P.I64{4294967295, 4254222280} : P.I64}

def L2O15() -> P.I64:
  {P.I64{0, 7559708} : P.I64}

def L2O16() -> P.I64:
  {P.I64{0, 434598} : P.I64}

def L2O17() -> P.I64:
  {P.I64{0, 13132731} : P.I64}

def L2O18() -> P.I64:
  {P.I64{4294967295, 4281399968} : P.I64}

def bytes_eq.while_exit_3(+i: P.U64, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def bytes_eq.if_4(cond: Bool, +i: P.U64, +a: List<&2, U32>, +_fuel_2: Nat, +b: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bytes_eq.while_2(_fuel_2, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, a))), i, a, b)

@unsafe def bytes_eq.while_2(_fuel_2: Nat, _cond: Bool, +i: P.U64, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  match _fuel_2 _cond:
    case 0n _:
      bytes_eq.while_exit_3(i, a, b)
    case 1n+_ False{}:
      bytes_eq.while_exit_3(i, a, b)
    case 1n+_fuel_2 True{}:
      bytes_eq.if_4(U32.is_ne(P.List.get_u32(a, P.U64.to_u32(i)), P.List.get_u32(b, P.U64.to_u32(i))), i, a, _fuel_2, b)

def bytes_eq.if_1(cond: Bool, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      bytes_eq.while_2(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, a))), i, a, b)

def bytes_eq(+a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  bytes_eq.if_1(P.U64.is_ne(P.U64.from_u32(P.List.len_u32(U32, a)), P.U64.from_u32(P.List.len_u32(U32, b))), a, b)

def lower_byte.if_5(cond: Bool, +b: U32) -> U32:
  match cond:
    case True{}:
      (b + {32 : U32} : U32)
    case False{}:
      b

def lower_byte(+b: U32) -> U32:
  lower_byte.if_5((U32.is_ge(b, {65 : U32}) && U32.is_le(b, {90 : U32})), b)

def starts_with_bytes.while_exit_8(+i: P.U64, +lit: List<&2, U32>, +s: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def starts_with_bytes.if_9(cond: Bool, +i: P.U64, +lit: List<&2, U32>, +_fuel_7: Nat, +s: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      starts_with_bytes.while_7(_fuel_7, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, lit))), i, lit, s)

@unsafe def starts_with_bytes.while_7(_fuel_7: Nat, _cond: Bool, +i: P.U64, +lit: List<&2, U32>, +s: List<&2, U32>) -> Bool:
  match _fuel_7 _cond:
    case 0n _:
      starts_with_bytes.while_exit_8(i, lit, s)
    case 1n+_ False{}:
      starts_with_bytes.while_exit_8(i, lit, s)
    case 1n+_fuel_7 True{}:
      starts_with_bytes.if_9(U32.is_ne(P.List.get_u32(s, P.U64.to_u32(i)), P.List.get_u32(lit, P.U64.to_u32(i))), i, lit, _fuel_7, s)

def starts_with_bytes.if_6(cond: Bool, +lit: List<&2, U32>, +s: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      starts_with_bytes.while_7(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, lit))), i, lit, s)

def starts_with_bytes(+s: List<&2, U32>, +lit: List<&2, U32>) -> Bool:
  starts_with_bytes.if_6(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, s)), P.U64.from_u32(P.List.len_u32(U32, lit))), lit, s)

def is_space_byte(+b: U32) -> Bool:
  (((U32.is_eq(b, {32 : U32}) || U32.is_eq(b, {9 : U32})) || U32.is_eq(b, {10 : U32})) || U32.is_eq(b, {13 : U32}))

def skip_ws.while_exit_11(+p: P.U64, +s: List<&2, U32>) -> P.U64:
  p

def skip_ws.while_10(_fuel_10: Nat, _cond: Bool, +p: P.U64, +s: List<&2, U32>) -> P.U64:
  match _fuel_10 _cond:
    case 0n _:
      skip_ws.while_exit_11(p, s)
    case 1n+_ False{}:
      skip_ws.while_exit_11(p, s)
    case 1n+_fuel_10 True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      skip_ws.while_10(_fuel_10, (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && is_space_byte(P.List.get_u32(s, P.U64.to_u32(p)))), p, s)

def skip_ws(+s: List<&2, U32>, +start: P.U64) -> P.U64:
  +p = start
  skip_ws.while_10(U32.to_nat(65536), (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && is_space_byte(P.List.get_u32(s, P.U64.to_u32(p)))), p, s)

def skip_sep.if_12(cond: Bool, +p: P.U64, +s: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      skip_ws(s, p)
    case False{}:
      skip_ws(s, p)

def skip_sep(+s: List<&2, U32>, +start: P.U64) -> P.U64:
  +p = skip_ws(s, start)
  skip_sep.if_12((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_eq(P.List.get_u32(s, P.U64.to_u32(p)), {44 : U32})), p, s)

def skip_pct_space.while_exit_14(+p: P.U64, +s: List<&2, U32>) -> P.U64:
  p

def skip_pct_space.while_13(_fuel_13: Nat, _cond: Bool, +p: P.U64, +s: List<&2, U32>) -> P.U64:
  match _fuel_13 _cond:
    case 0n _:
      skip_pct_space.while_exit_14(p, s)
    case 1n+_ False{}:
      skip_pct_space.while_exit_14(p, s)
    case 1n+_fuel_13 True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      skip_pct_space.while_13(_fuel_13, (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && (U32.is_eq(P.List.get_u32(s, P.U64.to_u32(p)), {37 : U32}) || is_space_byte(P.List.get_u32(s, P.U64.to_u32(p))))), p, s)

def skip_pct_space(+s: List<&2, U32>, +start: P.U64) -> P.U64:
  +p = start
  skip_pct_space.while_13(U32.to_nat(65536), (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && (U32.is_eq(P.List.get_u32(s, P.U64.to_u32(p)), {37 : U32}) || is_space_byte(P.List.get_u32(s, P.U64.to_u32(p))))), p, s)

def parse_num_q16.if_21(cond: Bool, +val: P.I64, +p: P.U64) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      +val = P.I64.neg(val)
      P.Tup2{val, p}
    case False{}:
      P.Tup2{val, p}

def parse_num_q16.while_exit_20(+p: P.U64, +s: List<&2, U32>, +fd: P.I64, +fq: P.I64, +fscale: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  +val = P.I64.add(P.I64.mul(ip, M_m4math.SCALE_Q16()), P.I64.div(P.I64.mul(fq, M_m4math.SCALE_Q16()), fscale))
  parse_num_q16.if_21(neg, val, p)

def parse_num_q16.while_19(_fuel_19: Nat, _cond: Bool, +p: P.U64, +s: List<&2, U32>, +fd: P.I64, +fq: P.I64, +fscale: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  match _fuel_19 _cond:
    case 0n _:
      parse_num_q16.while_exit_20(p, s, fd, fq, fscale, ip, neg)
    case 1n+_ False{}:
      parse_num_q16.while_exit_20(p, s, fd, fq, fscale, ip, neg)
    case 1n+_fuel_19 True{}:
      +fq = P.I64.add(P.I64.mul(fq, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(s, P.U64.to_u32(p)) - {48 : U32} : U32)))
      +fscale = P.I64.mul(fscale, {P.I64{0, 10} : P.I64})
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +fd = P.I64.add(fd, {P.I64{0, 1} : P.I64})
      parse_num_q16.while_19(_fuel_19, (((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_ge(P.List.get_u32(s, P.U64.to_u32(p)), {48 : U32})) && U32.is_le(P.List.get_u32(s, P.U64.to_u32(p)), {57 : U32})) && P.I64.is_lt(fd, {P.I64{0, 6} : P.I64})), p, s, fd, fq, fscale, ip, neg)

def parse_num_q16.if_22(cond: Bool, +val: P.I64, +p: P.U64) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      +val = P.I64.neg(val)
      P.Tup2{val, p}
    case False{}:
      P.Tup2{val, p}

def parse_num_q16.if_18(cond: Bool, +p: P.U64, +s: List<&2, U32>, +fd: P.I64, +fq: P.I64, +fscale: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      parse_num_q16.while_19(U32.to_nat(65536), (((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_ge(P.List.get_u32(s, P.U64.to_u32(p)), {48 : U32})) && U32.is_le(P.List.get_u32(s, P.U64.to_u32(p)), {57 : U32})) && P.I64.is_lt(fd, {P.I64{0, 6} : P.I64})), p, s, fd, fq, fscale, ip, neg)
    case False{}:
      +val = P.I64.add(P.I64.mul(ip, M_m4math.SCALE_Q16()), P.I64.div(P.I64.mul(fq, M_m4math.SCALE_Q16()), fscale))
      parse_num_q16.if_22(neg, val, p)

def parse_num_q16.while_exit_17(+p: P.U64, +s: List<&2, U32>, +digits: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  +fq = {P.I64{0, 0} : P.I64}
  +fscale = {P.I64{0, 1} : P.I64}
  +fd = {P.I64{0, 0} : P.I64}
  parse_num_q16.if_18((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_eq(P.List.get_u32(s, P.U64.to_u32(p)), {46 : U32})), p, s, fd, fq, fscale, ip, neg)

def parse_num_q16.while_16(_fuel_16: Nat, _cond: Bool, +p: P.U64, +s: List<&2, U32>, +digits: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  match _fuel_16 _cond:
    case 0n _:
      parse_num_q16.while_exit_17(p, s, digits, ip, neg)
    case 1n+_ False{}:
      parse_num_q16.while_exit_17(p, s, digits, ip, neg)
    case 1n+_fuel_16 True{}:
      +ip = P.I64.add(P.I64.mul(ip, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(s, P.U64.to_u32(p)) - {48 : U32} : U32)))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +digits = P.I64.add(digits, {P.I64{0, 1} : P.I64})
      parse_num_q16.while_16(_fuel_16, (((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_ge(P.List.get_u32(s, P.U64.to_u32(p)), {48 : U32})) && U32.is_le(P.List.get_u32(s, P.U64.to_u32(p)), {57 : U32})) && P.I64.is_lt(digits, {P.I64{0, 9} : P.I64})), p, s, digits, ip, neg)

def parse_num_q16.if_28(cond: Bool, +val: P.I64, +p: P.U64) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      +val = P.I64.neg(val)
      P.Tup2{val, p}
    case False{}:
      P.Tup2{val, p}

def parse_num_q16.while_exit_27(+p: P.U64, +s: List<&2, U32>, +fd: P.I64, +fq: P.I64, +fscale: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  +val = P.I64.add(P.I64.mul(ip, M_m4math.SCALE_Q16()), P.I64.div(P.I64.mul(fq, M_m4math.SCALE_Q16()), fscale))
  parse_num_q16.if_28(neg, val, p)

def parse_num_q16.while_26(_fuel_26: Nat, _cond: Bool, +p: P.U64, +s: List<&2, U32>, +fd: P.I64, +fq: P.I64, +fscale: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  match _fuel_26 _cond:
    case 0n _:
      parse_num_q16.while_exit_27(p, s, fd, fq, fscale, ip, neg)
    case 1n+_ False{}:
      parse_num_q16.while_exit_27(p, s, fd, fq, fscale, ip, neg)
    case 1n+_fuel_26 True{}:
      +fq = P.I64.add(P.I64.mul(fq, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(s, P.U64.to_u32(p)) - {48 : U32} : U32)))
      +fscale = P.I64.mul(fscale, {P.I64{0, 10} : P.I64})
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +fd = P.I64.add(fd, {P.I64{0, 1} : P.I64})
      parse_num_q16.while_26(_fuel_26, (((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_ge(P.List.get_u32(s, P.U64.to_u32(p)), {48 : U32})) && U32.is_le(P.List.get_u32(s, P.U64.to_u32(p)), {57 : U32})) && P.I64.is_lt(fd, {P.I64{0, 6} : P.I64})), p, s, fd, fq, fscale, ip, neg)

def parse_num_q16.if_29(cond: Bool, +val: P.I64, +p: P.U64) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      +val = P.I64.neg(val)
      P.Tup2{val, p}
    case False{}:
      P.Tup2{val, p}

def parse_num_q16.if_25(cond: Bool, +p: P.U64, +s: List<&2, U32>, +fd: P.I64, +fq: P.I64, +fscale: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      parse_num_q16.while_26(U32.to_nat(65536), (((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_ge(P.List.get_u32(s, P.U64.to_u32(p)), {48 : U32})) && U32.is_le(P.List.get_u32(s, P.U64.to_u32(p)), {57 : U32})) && P.I64.is_lt(fd, {P.I64{0, 6} : P.I64})), p, s, fd, fq, fscale, ip, neg)
    case False{}:
      +val = P.I64.add(P.I64.mul(ip, M_m4math.SCALE_Q16()), P.I64.div(P.I64.mul(fq, M_m4math.SCALE_Q16()), fscale))
      parse_num_q16.if_29(neg, val, p)

def parse_num_q16.while_exit_24(+p: P.U64, +s: List<&2, U32>, +digits: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  +fq = {P.I64{0, 0} : P.I64}
  +fscale = {P.I64{0, 1} : P.I64}
  +fd = {P.I64{0, 0} : P.I64}
  parse_num_q16.if_25((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_eq(P.List.get_u32(s, P.U64.to_u32(p)), {46 : U32})), p, s, fd, fq, fscale, ip, neg)

def parse_num_q16.while_23(_fuel_23: Nat, _cond: Bool, +p: P.U64, +s: List<&2, U32>, +digits: P.I64, +ip: P.I64, +neg: Bool) -> P.Tup2<P.I64, P.U64>:
  match _fuel_23 _cond:
    case 0n _:
      parse_num_q16.while_exit_24(p, s, digits, ip, neg)
    case 1n+_ False{}:
      parse_num_q16.while_exit_24(p, s, digits, ip, neg)
    case 1n+_fuel_23 True{}:
      +ip = P.I64.add(P.I64.mul(ip, {P.I64{0, 10} : P.I64}), P.I64.from_u32((P.List.get_u32(s, P.U64.to_u32(p)) - {48 : U32} : U32)))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +digits = P.I64.add(digits, {P.I64{0, 1} : P.I64})
      parse_num_q16.while_23(_fuel_23, (((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_ge(P.List.get_u32(s, P.U64.to_u32(p)), {48 : U32})) && U32.is_le(P.List.get_u32(s, P.U64.to_u32(p)), {57 : U32})) && P.I64.is_lt(digits, {P.I64{0, 9} : P.I64})), p, s, digits, ip, neg)

def parse_num_q16.if_15(cond: Bool, +neg: Bool, +s: List<&2, U32>, +p: P.U64) -> P.Tup2<P.I64, P.U64>:
  match cond:
    case True{}:
      +neg = U32.is_eq(P.List.get_u32(s, P.U64.to_u32(p)), {45 : U32})
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +ip = {P.I64{0, 0} : P.I64}
      +digits = {P.I64{0, 0} : P.I64}
      parse_num_q16.while_16(U32.to_nat(65536), (((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_ge(P.List.get_u32(s, P.U64.to_u32(p)), {48 : U32})) && U32.is_le(P.List.get_u32(s, P.U64.to_u32(p)), {57 : U32})) && P.I64.is_lt(digits, {P.I64{0, 9} : P.I64})), p, s, digits, ip, neg)
    case False{}:
      +ip = {P.I64{0, 0} : P.I64}
      +digits = {P.I64{0, 0} : P.I64}
      parse_num_q16.while_23(U32.to_nat(65536), (((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && U32.is_ge(P.List.get_u32(s, P.U64.to_u32(p)), {48 : U32})) && U32.is_le(P.List.get_u32(s, P.U64.to_u32(p)), {57 : U32})) && P.I64.is_lt(digits, {P.I64{0, 9} : P.I64})), p, s, digits, ip, neg)

def parse_num_q16(+s: List<&2, U32>, +start: P.U64) -> P.Tup2<P.I64, P.U64>:
  +p = skip_ws(s, start)
  +neg = {False{} : Bool}
  parse_num_q16.if_15((P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, s))) && (U32.is_eq(P.List.get_u32(s, P.U64.to_u32(p)), {45 : U32}) || U32.is_eq(P.List.get_u32(s, P.U64.to_u32(p)), {43 : U32}))), neg, s, p)

def hex_nibble_low.if_30(cond: Bool, +b: U32) -> U32:
  match cond:
    case True{}:
      (b + {32 : U32} : U32)
    case False{}:
      b

def hex_nibble_low.if_32(cond: Bool, +v: U32) -> U32:
  match cond:
    case True{}:
      ((v - {97 : U32} : U32) + {10 : U32} : U32)
    case False{}:
      {0 : U32}

def hex_nibble_low.if_31(cond: Bool, +v: U32) -> U32:
  match cond:
    case True{}:
      (v - {48 : U32} : U32)
    case False{}:
      hex_nibble_low.if_32((U32.is_ge(v, {97 : U32}) && U32.is_le(v, {102 : U32})), v)

def hex_nibble_low(+s: List<&2, U32>, +idx: P.U64) -> U32:
  +b = P.List.get_u32(s, P.U64.to_u32(idx))
  +v = hex_nibble_low.if_30((U32.is_ge(b, {65 : U32}) && U32.is_le(b, {70 : U32})), b)
  hex_nibble_low.if_31((U32.is_ge(v, {48 : U32}) && U32.is_le(v, {57 : U32})), v)

def parse_hex_color.if_36(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      +r = ((hex_nibble_low(s, {P.U64{0, 1} : P.U64}) * {16 : U32} : U32) + hex_nibble_low(s, {P.U64{0, 2} : P.U64}) : U32)
      +g = ((hex_nibble_low(s, {P.U64{0, 3} : P.U64}) * {16 : U32} : U32) + hex_nibble_low(s, {P.U64{0, 4} : P.U64}) : U32)
      +b = ((hex_nibble_low(s, {P.U64{0, 5} : P.U64}) * {16 : U32} : U32) + hex_nibble_low(s, {P.U64{0, 6} : P.U64}) : U32)
      +a = ((hex_nibble_low(s, {P.U64{0, 7} : P.U64}) * {16 : U32} : U32) + hex_nibble_low(s, {P.U64{0, 8} : P.U64}) : U32)
      {Con{r, Con{g, Con{b, Con{a, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def parse_hex_color.if_35(cond: Bool, +s: List<&2, U32>, +n: P.U64) -> List<&2, U32>:
  match cond:
    case True{}:
      +r = ((hex_nibble_low(s, {P.U64{0, 1} : P.U64}) * {16 : U32} : U32) + hex_nibble_low(s, {P.U64{0, 2} : P.U64}) : U32)
      +g = ((hex_nibble_low(s, {P.U64{0, 3} : P.U64}) * {16 : U32} : U32) + hex_nibble_low(s, {P.U64{0, 4} : P.U64}) : U32)
      +b = ((hex_nibble_low(s, {P.U64{0, 5} : P.U64}) * {16 : U32} : U32) + hex_nibble_low(s, {P.U64{0, 6} : P.U64}) : U32)
      {Con{r, Con{g, Con{b, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      parse_hex_color.if_36(P.U64.is_eq(n, {P.U64{0, 8} : P.U64}), s)

def parse_hex_color.if_34(cond: Bool, +s: List<&2, U32>, +n: P.U64) -> List<&2, U32>:
  match cond:
    case True{}:
      +r = hex_nibble_low(s, {P.U64{0, 1} : P.U64})
      +g = hex_nibble_low(s, {P.U64{0, 2} : P.U64})
      +b = hex_nibble_low(s, {P.U64{0, 3} : P.U64})
      +a = hex_nibble_low(s, {P.U64{0, 4} : P.U64})
      {Con{(r * {17 : U32} : U32), Con{(g * {17 : U32} : U32), Con{(b * {17 : U32} : U32), Con{(a * {17 : U32} : U32), {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      parse_hex_color.if_35(P.U64.is_eq(n, {P.U64{0, 6} : P.U64}), s, n)

def parse_hex_color.if_33(cond: Bool, +s: List<&2, U32>, +n: P.U64) -> List<&2, U32>:
  match cond:
    case True{}:
      +r = hex_nibble_low(s, {P.U64{0, 1} : P.U64})
      +g = hex_nibble_low(s, {P.U64{0, 2} : P.U64})
      +b = hex_nibble_low(s, {P.U64{0, 3} : P.U64})
      {Con{(r * {17 : U32} : U32), Con{(g * {17 : U32} : U32), Con{(b * {17 : U32} : U32), Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      parse_hex_color.if_34(P.U64.is_eq(n, {P.U64{0, 4} : P.U64}), s, n)

def parse_hex_color(+s: List<&2, U32>) -> List<&2, U32>:
  +n = P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, s)), {P.U64{0, 1} : P.U64})
  parse_hex_color.if_33(P.U64.is_eq(n, {P.U64{0, 3} : P.U64}), s, n)

def named_color_c0.if_44(cond: Bool) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{255 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def named_color_c0.if_43(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c0.if_44(bytes_eq(s, {Con{{121 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{108 : U32}, Con{{111 : U32}, Con{{119 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}))

def named_color_c0.if_42(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{255 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c0.if_43(bytes_eq(s, {Con{{98 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c0.if_41(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{128 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c0.if_42(bytes_eq(s, {Con{{108 : U32}, Con{{105 : U32}, Con{{109 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c0.if_40(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c0.if_41(bytes_eq(s, {Con{{103 : U32}, Con{{114 : U32}, Con{{101 : U32}, Con{{101 : U32}, Con{{110 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c0.if_39(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{255 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c0.if_40(bytes_eq(s, {Con{{114 : U32}, Con{{101 : U32}, Con{{100 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}), s)

def named_color_c0.if_38(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c0.if_39(bytes_eq(s, {Con{{119 : U32}, Con{{104 : U32}, Con{{105 : U32}, Con{{116 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c0.if_37(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c0.if_38(bytes_eq(s, {Con{{98 : U32}, Con{{108 : U32}, Con{{97 : U32}, Con{{99 : U32}, Con{{107 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c0(+s: List<&2, U32>) -> List<&2, U32>:
  named_color_c0.if_37(bytes_eq(s, {Con{{116 : U32}, Con{{114 : U32}, Con{{97 : U32}, Con{{110 : U32}, Con{{115 : U32}, Con{{112 : U32}, Con{{97 : U32}, Con{{114 : U32}, Con{{101 : U32}, Con{{110 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c1.if_52(cond: Bool) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{128 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def named_color_c1.if_51(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{192 : U32}, Con{{192 : U32}, Con{{192 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c1.if_52(bytes_eq(s, {Con{{109 : U32}, Con{{97 : U32}, Con{{114 : U32}, Con{{111 : U32}, Con{{111 : U32}, Con{{110 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}))

def named_color_c1.if_50(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{128 : U32}, Con{{128 : U32}, Con{{128 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c1.if_51(bytes_eq(s, {Con{{115 : U32}, Con{{105 : U32}, Con{{108 : U32}, Con{{118 : U32}, Con{{101 : U32}, Con{{114 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), s)

def named_color_c1.if_49(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{128 : U32}, Con{{128 : U32}, Con{{128 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c1.if_50(bytes_eq(s, {Con{{103 : U32}, Con{{114 : U32}, Con{{101 : U32}, Con{{121 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c1.if_48(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{0 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c1.if_49(bytes_eq(s, {Con{{103 : U32}, Con{{114 : U32}, Con{{97 : U32}, Con{{121 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c1.if_47(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{0 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c1.if_48(bytes_eq(s, {Con{{102 : U32}, Con{{117 : U32}, Con{{99 : U32}, Con{{104 : U32}, Con{{115 : U32}, Con{{105 : U32}, Con{{97 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}), s)

def named_color_c1.if_46(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{255 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c1.if_47(bytes_eq(s, {Con{{109 : U32}, Con{{97 : U32}, Con{{103 : U32}, Con{{101 : U32}, Con{{110 : U32}, Con{{116 : U32}, Con{{97 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}), s)

def named_color_c1.if_45(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{255 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c1.if_46(bytes_eq(s, {Con{{97 : U32}, Con{{113 : U32}, Con{{117 : U32}, Con{{97 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c1(+s: List<&2, U32>) -> List<&2, U32>:
  named_color_c1.if_45(bytes_eq(s, {Con{{99 : U32}, Con{{121 : U32}, Con{{97 : U32}, Con{{110 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c2.if_60(cond: Bool) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{215 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def named_color_c2.if_59(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{165 : U32}, Con{{42 : U32}, Con{{42 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c2.if_60(bytes_eq(s, {Con{{103 : U32}, Con{{111 : U32}, Con{{108 : U32}, Con{{100 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}))

def named_color_c2.if_58(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{192 : U32}, Con{{203 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c2.if_59(bytes_eq(s, {Con{{98 : U32}, Con{{114 : U32}, Con{{111 : U32}, Con{{119 : U32}, Con{{110 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c2.if_57(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{165 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c2.if_58(bytes_eq(s, {Con{{112 : U32}, Con{{105 : U32}, Con{{110 : U32}, Con{{107 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c2.if_56(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{128 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c2.if_57(bytes_eq(s, {Con{{111 : U32}, Con{{114 : U32}, Con{{97 : U32}, Con{{110 : U32}, Con{{103 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), s)

def named_color_c2.if_55(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{128 : U32}, Con{{128 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c2.if_56(bytes_eq(s, {Con{{110 : U32}, Con{{97 : U32}, Con{{118 : U32}, Con{{121 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c2.if_54(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{128 : U32}, Con{{0 : U32}, Con{{128 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c2.if_55(bytes_eq(s, {Con{{116 : U32}, Con{{101 : U32}, Con{{97 : U32}, Con{{108 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c2.if_53(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{128 : U32}, Con{{128 : U32}, Con{{0 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c2.if_54(bytes_eq(s, {Con{{112 : U32}, Con{{117 : U32}, Con{{114 : U32}, Con{{112 : U32}, Con{{108 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), s)

def named_color_c2(+s: List<&2, U32>) -> List<&2, U32>:
  named_color_c2.if_53(bytes_eq(s, {Con{{111 : U32}, Con{{108 : U32}, Con{{105 : U32}, Con{{118 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c3.if_68(cond: Bool) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{173 : U32}, Con{{216 : U32}, Con{{230 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def named_color_c3.if_67(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{139 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c3.if_68(bytes_eq(s, {Con{{108 : U32}, Con{{105 : U32}, Con{{103 : U32}, Con{{104 : U32}, Con{{116 : U32}, Con{{98 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}))

def named_color_c3.if_66(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{220 : U32}, Con{{20 : U32}, Con{{60 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c3.if_67(bytes_eq(s, {Con{{100 : U32}, Con{{97 : U32}, Con{{114 : U32}, Con{{107 : U32}, Con{{98 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}} : List<&2, U32>}), s)

def named_color_c3.if_65(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{127 : U32}, Con{{80 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c3.if_66(bytes_eq(s, {Con{{99 : U32}, Con{{114 : U32}, Con{{105 : U32}, Con{{109 : U32}, Con{{115 : U32}, Con{{111 : U32}, Con{{110 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}), s)

def named_color_c3.if_64(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{99 : U32}, Con{{71 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c3.if_65(bytes_eq(s, {Con{{99 : U32}, Con{{111 : U32}, Con{{114 : U32}, Con{{97 : U32}, Con{{108 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c3.if_63(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{102 : U32}, Con{{51 : U32}, Con{{153 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c3.if_64(bytes_eq(s, {Con{{116 : U32}, Con{{111 : U32}, Con{{109 : U32}, Con{{97 : U32}, Con{{116 : U32}, Con{{111 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), s)

def named_color_c3.if_62(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{238 : U32}, Con{{130 : U32}, Con{{238 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c3.if_63(bytes_eq(s, {Con{{114 : U32}, Con{{101 : U32}, Con{{98 : U32}, Con{{101 : U32}, Con{{99 : U32}, Con{{99 : U32}, Con{{97 : U32}, Con{{112 : U32}, Con{{117 : U32}, Con{{114 : U32}, Con{{112 : U32}, Con{{108 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c3.if_61(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{75 : U32}, Con{{0 : U32}, Con{{130 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c3.if_62(bytes_eq(s, {Con{{118 : U32}, Con{{105 : U32}, Con{{111 : U32}, Con{{108 : U32}, Con{{101 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), s)

def named_color_c3(+s: List<&2, U32>) -> List<&2, U32>:
  named_color_c3.if_61(bytes_eq(s, {Con{{105 : U32}, Con{{110 : U32}, Con{{100 : U32}, Con{{105 : U32}, Con{{103 : U32}, Con{{111 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), s)

def named_color_c4.if_76(cond: Bool) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{230 : U32}, Con{{230 : U32}, Con{{250 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def named_color_c4.if_75(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{240 : U32}, Con{{230 : U32}, Con{{140 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c4.if_76(bytes_eq(s, {Con{{108 : U32}, Con{{97 : U32}, Con{{118 : U32}, Con{{101 : U32}, Con{{110 : U32}, Con{{100 : U32}, Con{{101 : U32}, Con{{114 : U32}, {Nil{} : List<&2, U32>}}}}}}}}} : List<&2, U32>}))

def named_color_c4.if_74(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{105 : U32}, Con{{180 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c4.if_75(bytes_eq(s, {Con{{107 : U32}, Con{{104 : U32}, Con{{97 : U32}, Con{{107 : U32}, Con{{105 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c4.if_73(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{210 : U32}, Con{{105 : U32}, Con{{30 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c4.if_74(bytes_eq(s, {Con{{104 : U32}, Con{{111 : U32}, Con{{116 : U32}, Con{{112 : U32}, Con{{105 : U32}, Con{{110 : U32}, Con{{107 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}), s)

def named_color_c4.if_72(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{127 : U32}, Con{{255 : U32}, Con{{212 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c4.if_73(bytes_eq(s, {Con{{99 : U32}, Con{{104 : U32}, Con{{111 : U32}, Con{{99 : U32}, Con{{111 : U32}, Con{{108 : U32}, Con{{97 : U32}, Con{{116 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c4.if_71(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{240 : U32}, Con{{248 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c4.if_72(bytes_eq(s, {Con{{97 : U32}, Con{{113 : U32}, Con{{117 : U32}, Con{{97 : U32}, Con{{109 : U32}, Con{{97 : U32}, Con{{114 : U32}, Con{{105 : U32}, Con{{110 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c4.if_70(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{70 : U32}, Con{{130 : U32}, Con{{180 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c4.if_71(bytes_eq(s, {Con{{97 : U32}, Con{{108 : U32}, Con{{105 : U32}, Con{{99 : U32}, Con{{101 : U32}, Con{{98 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c4.if_69(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{135 : U32}, Con{{206 : U32}, Con{{235 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c4.if_70(bytes_eq(s, {Con{{115 : U32}, Con{{116 : U32}, Con{{101 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{98 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c4(+s: List<&2, U32>) -> List<&2, U32>:
  named_color_c4.if_69(bytes_eq(s, {Con{{115 : U32}, Con{{107 : U32}, Con{{121 : U32}, Con{{98 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}), s)

def named_color_c5.if_84(cond: Bool) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{30 : U32}, Con{{144 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def named_color_c5.if_83(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{218 : U32}, Con{{112 : U32}, Con{{214 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c5.if_84(bytes_eq(s, {Con{{100 : U32}, Con{{111 : U32}, Con{{100 : U32}, Con{{103 : U32}, Con{{101 : U32}, Con{{114 : U32}, Con{{98 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}} : List<&2, U32>}))

def named_color_c5.if_82(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{210 : U32}, Con{{180 : U32}, Con{{140 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c5.if_83(bytes_eq(s, {Con{{111 : U32}, Con{{114 : U32}, Con{{99 : U32}, Con{{104 : U32}, Con{{105 : U32}, Con{{100 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), s)

def named_color_c5.if_81(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{255 : U32}, Con{{255 : U32}, Con{{240 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c5.if_82(bytes_eq(s, {Con{{116 : U32}, Con{{97 : U32}, Con{{110 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}), s)

def named_color_c5.if_80(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{245 : U32}, Con{{245 : U32}, Con{{220 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c5.if_81(bytes_eq(s, {Con{{105 : U32}, Con{{118 : U32}, Con{{111 : U32}, Con{{114 : U32}, Con{{121 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c5.if_79(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{64 : U32}, Con{{224 : U32}, Con{{208 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c5.if_80(bytes_eq(s, {Con{{98 : U32}, Con{{101 : U32}, Con{{105 : U32}, Con{{103 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s)

def named_color_c5.if_78(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{250 : U32}, Con{{128 : U32}, Con{{114 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c5.if_79(bytes_eq(s, {Con{{116 : U32}, Con{{117 : U32}, Con{{114 : U32}, Con{{113 : U32}, Con{{117 : U32}, Con{{111 : U32}, Con{{105 : U32}, Con{{115 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c5.if_77(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{221 : U32}, Con{{160 : U32}, Con{{221 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c5.if_78(bytes_eq(s, {Con{{115 : U32}, Con{{97 : U32}, Con{{108 : U32}, Con{{109 : U32}, Con{{111 : U32}, Con{{110 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), s)

def named_color_c5(+s: List<&2, U32>) -> List<&2, U32>:
  named_color_c5.if_77(bytes_eq(s, {Con{{112 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{109 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def named_color_c6.if_88(cond: Bool) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{245 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def named_color_c6.if_87(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{25 : U32}, Con{{25 : U32}, Con{{112 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c6.if_88(bytes_eq(s, {Con{{119 : U32}, Con{{104 : U32}, Con{{105 : U32}, Con{{116 : U32}, Con{{101 : U32}, Con{{115 : U32}, Con{{109 : U32}, Con{{111 : U32}, Con{{107 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}} : List<&2, U32>}))

def named_color_c6.if_86(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{218 : U32}, Con{{165 : U32}, Con{{32 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c6.if_87(bytes_eq(s, {Con{{109 : U32}, Con{{105 : U32}, Con{{100 : U32}, Con{{110 : U32}, Con{{105 : U32}, Con{{103 : U32}, Con{{104 : U32}, Con{{116 : U32}, Con{{98 : U32}, Con{{108 : U32}, Con{{117 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c6.if_85(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{34 : U32}, Con{{139 : U32}, Con{{34 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      named_color_c6.if_86(bytes_eq(s, {Con{{103 : U32}, Con{{111 : U32}, Con{{108 : U32}, Con{{100 : U32}, Con{{101 : U32}, Con{{110 : U32}, Con{{114 : U32}, Con{{111 : U32}, Con{{100 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}), s)

def named_color_c6(+s: List<&2, U32>) -> List<&2, U32>:
  named_color_c6.if_85(bytes_eq(s, {Con{{102 : U32}, Con{{111 : U32}, Con{{114 : U32}, Con{{101 : U32}, Con{{115 : U32}, Con{{116 : U32}, Con{{103 : U32}, Con{{114 : U32}, Con{{101 : U32}, Con{{101 : U32}, Con{{110 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}} : List<&2, U32>}), s)

def parse255_q16.if_90(cond: Bool, +raw: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(P.I64.div(P.I64.add(raw, {P.I64{0, 32768} : P.I64}), M_m4math.SCALE_Q16()))

def parse255_q16.if_89(cond: Bool, +raw: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      parse255_q16.if_90(P.I64.is_ge(raw, R255_Q16()), raw)

def parse255_q16(+raw: P.I64) -> U32:
  parse255_q16.if_89(P.I64.is_le(raw, {P.I64{0, 0} : P.I64}), raw)

def alpha_q16_to_u8.if_91(cond: Bool, +c: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.I64.to_u32(P.I64.div(P.I64.add(P.I64.mul(c, {P.I64{0, 255} : P.I64}), {P.I64{0, 32768} : P.I64}), M_m4math.SCALE_Q16()))

def alpha_q16_to_u8(+raw: P.I64) -> U32:
  +c = M_m4math.clamp_i64(raw, {P.I64{0, 0} : P.I64}, M_m4math.SCALE_Q16())
  alpha_q16_to_u8.if_91(P.I64.is_le(c, {P.I64{0, 0} : P.I64}), c)

def hue_q16_to_turns_q24.if_92(cond: Bool, +m: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(m, DEG360_Q24())
    case False{}:
      m

def hue_q16_to_turns_q24(+raw: P.I64) -> P.I64:
  +deg24 = P.I64.mul(raw, {P.I64{0, 256} : P.I64})
  +m = P.I64.mod(deg24, DEG360_Q24())
  +p = hue_q16_to_turns_q24.if_92(P.I64.is_lt(m, {P.I64{0, 0} : P.I64}), m)
  P.I64.div(p, {P.I64{0, 360} : P.I64})

def pct_q16_to_frac_q24(+raw: P.I64) -> P.I64:
  +c = M_m4math.clamp_i64(raw, {P.I64{0, 0} : P.I64}, P100_Q16())
  P.I64.div(P.I64.mul(c, {P.I64{0, 256} : P.I64}), {P.I64{0, 100} : P.I64})

def parse_rgb_color.unpack_97(tup: P.Tup2<P.I64, P.U64>, +a: U32, +rraw: P.I64, +graw: P.I64, +braw: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup2{+araw, +_p4}:
      +a = alpha_q16_to_u8(araw)
      {Con{parse255_q16(rraw), Con{parse255_q16(graw), Con{parse255_q16(braw), Con{a, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def parse_rgb_color.if_96(cond: Bool, +s: List<&2, U32>, +p3: P.U64, +a: U32, +rraw: P.I64, +graw: P.I64, +braw: P.I64) -> List<&2, U32>:
  match cond:
    case True{}:
      parse_rgb_color.unpack_97(parse_num_q16(s, skip_sep(s, p3)), a, rraw, graw, braw)
    case False{}:
      {Con{parse255_q16(rraw), Con{parse255_q16(graw), Con{parse255_q16(braw), Con{a, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def parse_rgb_color.unpack_95(tup: P.Tup2<P.I64, P.U64>, +has_alpha: Bool, +s: List<&2, U32>, +rraw: P.I64, +graw: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup2{+braw, +p3}:
      +a = {255 : U32}
      parse_rgb_color.if_96(has_alpha, s, p3, a, rraw, graw, braw)

def parse_rgb_color.unpack_94(tup: P.Tup2<P.I64, P.U64>, +s: List<&2, U32>, +has_alpha: Bool, +rraw: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup2{+graw, +p2}:
      parse_rgb_color.unpack_95(parse_num_q16(s, skip_sep(s, p2)), has_alpha, s, rraw, graw)

def parse_rgb_color.unpack_93(tup: P.Tup2<P.I64, P.U64>, +s: List<&2, U32>, +has_alpha: Bool) -> List<&2, U32>:
  match tup:
    case P.Tup2{+rraw, +p1}:
      parse_rgb_color.unpack_94(parse_num_q16(s, skip_sep(s, p1)), s, has_alpha, rraw)

def parse_rgb_color(+s: List<&2, U32>, +start: P.U64, +has_alpha: Bool) -> List<&2, U32>:
  parse_rgb_color.unpack_93(parse_num_q16(s, start), s, has_alpha)

def hue2rgb_q24.if_102(cond: Bool, +q: P.I64, +p: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      +d = M_m4math.mul_q24(P.I64.sub(q, p), P.I64.sub(TWO_THIRDS_Q24(), t))
      P.I64.add(p, P.I64.mul({P.I64{0, 6} : P.I64}, d))
    case False{}:
      p

def hue2rgb_q24.if_101(cond: Bool, +q: P.I64, +t: P.I64, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      q
    case False{}:
      hue2rgb_q24.if_102(P.I64.is_lt(t, TWO_THIRDS_Q24()), q, p, t)

def hue2rgb_q24.if_100(cond: Bool, +p: P.I64, +q: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(p, M_m4math.mul_q24(P.I64.sub(q, p), P.I64.mul({P.I64{0, 6} : P.I64}, t)))
    case False{}:
      hue2rgb_q24.if_101(P.I64.is_lt(t, HALF_Q24()), q, t, p)

def hue2rgb_q24.if_105(cond: Bool, +q: P.I64, +p: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      +d = M_m4math.mul_q24(P.I64.sub(q, p), P.I64.sub(TWO_THIRDS_Q24(), t))
      P.I64.add(p, P.I64.mul({P.I64{0, 6} : P.I64}, d))
    case False{}:
      p

def hue2rgb_q24.if_104(cond: Bool, +q: P.I64, +t: P.I64, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      q
    case False{}:
      hue2rgb_q24.if_105(P.I64.is_lt(t, TWO_THIRDS_Q24()), q, p, t)

def hue2rgb_q24.if_103(cond: Bool, +p: P.I64, +q: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(p, M_m4math.mul_q24(P.I64.sub(q, p), P.I64.mul({P.I64{0, 6} : P.I64}, t)))
    case False{}:
      hue2rgb_q24.if_104(P.I64.is_lt(t, HALF_Q24()), q, t, p)

def hue2rgb_q24.if_99(cond: Bool, +t: P.I64, +p: P.I64, +q: P.I64) -> P.I64:
  match cond:
    case True{}:
      +t = P.I64.sub(t, M_m4math.ONE_Q24())
      hue2rgb_q24.if_100(P.I64.is_lt(t, SIXTH_Q24()), p, q, t)
    case False{}:
      hue2rgb_q24.if_103(P.I64.is_lt(t, SIXTH_Q24()), p, q, t)

def hue2rgb_q24.if_109(cond: Bool, +q: P.I64, +p: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      +d = M_m4math.mul_q24(P.I64.sub(q, p), P.I64.sub(TWO_THIRDS_Q24(), t))
      P.I64.add(p, P.I64.mul({P.I64{0, 6} : P.I64}, d))
    case False{}:
      p

def hue2rgb_q24.if_108(cond: Bool, +q: P.I64, +t: P.I64, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      q
    case False{}:
      hue2rgb_q24.if_109(P.I64.is_lt(t, TWO_THIRDS_Q24()), q, p, t)

def hue2rgb_q24.if_107(cond: Bool, +p: P.I64, +q: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(p, M_m4math.mul_q24(P.I64.sub(q, p), P.I64.mul({P.I64{0, 6} : P.I64}, t)))
    case False{}:
      hue2rgb_q24.if_108(P.I64.is_lt(t, HALF_Q24()), q, t, p)

def hue2rgb_q24.if_112(cond: Bool, +q: P.I64, +p: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      +d = M_m4math.mul_q24(P.I64.sub(q, p), P.I64.sub(TWO_THIRDS_Q24(), t))
      P.I64.add(p, P.I64.mul({P.I64{0, 6} : P.I64}, d))
    case False{}:
      p

def hue2rgb_q24.if_111(cond: Bool, +q: P.I64, +t: P.I64, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      q
    case False{}:
      hue2rgb_q24.if_112(P.I64.is_lt(t, TWO_THIRDS_Q24()), q, p, t)

def hue2rgb_q24.if_110(cond: Bool, +p: P.I64, +q: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(p, M_m4math.mul_q24(P.I64.sub(q, p), P.I64.mul({P.I64{0, 6} : P.I64}, t)))
    case False{}:
      hue2rgb_q24.if_111(P.I64.is_lt(t, HALF_Q24()), q, t, p)

def hue2rgb_q24.if_106(cond: Bool, +t: P.I64, +p: P.I64, +q: P.I64) -> P.I64:
  match cond:
    case True{}:
      +t = P.I64.sub(t, M_m4math.ONE_Q24())
      hue2rgb_q24.if_107(P.I64.is_lt(t, SIXTH_Q24()), p, q, t)
    case False{}:
      hue2rgb_q24.if_110(P.I64.is_lt(t, SIXTH_Q24()), p, q, t)

def hue2rgb_q24.if_98(cond: Bool, +t: P.I64, +p: P.I64, +q: P.I64) -> P.I64:
  match cond:
    case True{}:
      +t = P.I64.add(t, M_m4math.ONE_Q24())
      hue2rgb_q24.if_99(P.I64.is_gt(t, M_m4math.ONE_Q24()), t, p, q)
    case False{}:
      hue2rgb_q24.if_106(P.I64.is_gt(t, M_m4math.ONE_Q24()), t, p, q)

def hue2rgb_q24(+p: P.I64, +q: P.I64, +t_in: P.I64) -> P.I64:
  +t = t_in
  hue2rgb_q24.if_98(P.I64.is_lt(t, {P.I64{0, 0} : P.I64}), t, p, q)

def q24_to_byte_q.if_114(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(P.I64.div(P.I64.add(P.I64.mul(v, {P.I64{0, 255} : P.I64}), HALF_Q24()), M_m4math.ONE_Q24()))

def q24_to_byte_q.if_113(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      q24_to_byte_q.if_114(P.I64.is_ge(v, M_m4math.ONE_Q24()), v)

def q24_to_byte_q(+v: P.I64) -> U32:
  q24_to_byte_q.if_113(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def hsl_to_rgb_bytes.if_115(cond: Bool, +l: P.I64, +s: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.mul_q24(l, P.I64.add(M_m4math.ONE_Q24(), s))
    case False{}:
      P.I64.sub(P.I64.add(l, s), M_m4math.mul_q24(l, s))

def hsl_to_rgb_bytes(+h: P.I64, +s: P.I64, +l: P.I64) -> List<&2, U32>:
  +q = hsl_to_rgb_bytes.if_115(P.I64.is_lt(l, HALF_Q24()), l, s)
  +p = P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, l), q)
  +r = hue2rgb_q24(p, q, P.I64.add(h, THIRD_Q24()))
  +g = hue2rgb_q24(p, q, h)
  +b = hue2rgb_q24(p, q, P.I64.sub(h, THIRD_Q24()))
  {Con{q24_to_byte_q(r), Con{q24_to_byte_q(g), Con{q24_to_byte_q(b), Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def parse_hsl_color.unpack_120(tup: P.Tup2<P.I64, P.U64>, +a: U32, +hraw: P.I64, +sraw: P.I64, +lraw: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup2{+araw, +_p4}:
      +a = alpha_q16_to_u8(araw)
      +h = hue_q16_to_turns_q24(hraw)
      +sf = pct_q16_to_frac_q24(sraw)
      +lf = pct_q16_to_frac_q24(lraw)
      +rgb = hsl_to_rgb_bytes(h, sf, lf)
      {Con{P.List.get_u32(rgb, {0 : U32}), Con{P.List.get_u32(rgb, {1 : U32}), Con{P.List.get_u32(rgb, {2 : U32}), Con{a, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def parse_hsl_color.if_119(cond: Bool, +s: List<&2, U32>, +p3b: P.U64, +a: U32, +hraw: P.I64, +sraw: P.I64, +lraw: P.I64) -> List<&2, U32>:
  match cond:
    case True{}:
      parse_hsl_color.unpack_120(parse_num_q16(s, skip_sep(s, p3b)), a, hraw, sraw, lraw)
    case False{}:
      +h = hue_q16_to_turns_q24(hraw)
      +sf = pct_q16_to_frac_q24(sraw)
      +lf = pct_q16_to_frac_q24(lraw)
      +rgb = hsl_to_rgb_bytes(h, sf, lf)
      {Con{P.List.get_u32(rgb, {0 : U32}), Con{P.List.get_u32(rgb, {1 : U32}), Con{P.List.get_u32(rgb, {2 : U32}), Con{a, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def parse_hsl_color.unpack_118(tup: P.Tup2<P.I64, P.U64>, +s: List<&2, U32>, +has_alpha: Bool, +hraw: P.I64, +sraw: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup2{+lraw, +p3}:
      +p3b = skip_pct_space(s, p3)
      +a = {255 : U32}
      parse_hsl_color.if_119(has_alpha, s, p3b, a, hraw, sraw, lraw)

def parse_hsl_color.unpack_117(tup: P.Tup2<P.I64, P.U64>, +s: List<&2, U32>, +has_alpha: Bool, +hraw: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup2{+sraw, +p2}:
      +p2b = skip_pct_space(s, p2)
      parse_hsl_color.unpack_118(parse_num_q16(s, skip_sep(s, p2b)), s, has_alpha, hraw, sraw)

def parse_hsl_color.unpack_116(tup: P.Tup2<P.I64, P.U64>, +s: List<&2, U32>, +has_alpha: Bool) -> List<&2, U32>:
  match tup:
    case P.Tup2{+hraw, +p1}:
      parse_hsl_color.unpack_117(parse_num_q16(s, skip_sep(s, p1)), s, has_alpha, hraw)

def parse_hsl_color(+s: List<&2, U32>, +start: P.U64, +has_alpha: Bool) -> List<&2, U32>:
  parse_hsl_color.unpack_116(parse_num_q16(s, start), s, has_alpha)

def named_color_lookup.if_127(cond: Bool, +c: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      c
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def named_color_lookup.if_126(cond: Bool, +c: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      c
    case False{}:
      +c = named_color_c6(ls)
      named_color_lookup.if_127(U32.is_ne(P.List.get_u32(c, {3 : U32}), {0 : U32}), c)

def named_color_lookup.if_125(cond: Bool, +c: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      c
    case False{}:
      +c = named_color_c5(ls)
      named_color_lookup.if_126(U32.is_ne(P.List.get_u32(c, {3 : U32}), {0 : U32}), c, ls)

def named_color_lookup.if_124(cond: Bool, +c: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      c
    case False{}:
      +c = named_color_c4(ls)
      named_color_lookup.if_125(U32.is_ne(P.List.get_u32(c, {3 : U32}), {0 : U32}), c, ls)

def named_color_lookup.if_123(cond: Bool, +c: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      c
    case False{}:
      +c = named_color_c3(ls)
      named_color_lookup.if_124(U32.is_ne(P.List.get_u32(c, {3 : U32}), {0 : U32}), c, ls)

def named_color_lookup.if_122(cond: Bool, +c: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      c
    case False{}:
      +c = named_color_c2(ls)
      named_color_lookup.if_123(U32.is_ne(P.List.get_u32(c, {3 : U32}), {0 : U32}), c, ls)

def named_color_lookup.if_121(cond: Bool, +c: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      c
    case False{}:
      +c = named_color_c1(ls)
      named_color_lookup.if_122(U32.is_ne(P.List.get_u32(c, {3 : U32}), {0 : U32}), c, ls)

def named_color_lookup(+ls: List<&2, U32>) -> List<&2, U32>:
  +c = named_color_c0(ls)
  named_color_lookup.if_121(U32.is_ne(P.List.get_u32(c, {3 : U32}), {0 : U32}), c, ls)

def parse_color_rgba.if_130(cond: Bool, +s: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(U32, s))
    case False{}:
      {P.U64{0, 40} : P.U64}

def parse_color_rgba.if_138(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      parse_hsl_color(s, {P.U64{0, 4} : P.U64}, {False{} : Bool})
    case False{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def parse_color_rgba.if_137(cond: Bool, +s: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      parse_hsl_color(s, {P.U64{0, 5} : P.U64}, {True{} : Bool})
    case False{}:
      parse_color_rgba.if_138(starts_with_bytes(ls, {Con{{104 : U32}, Con{{115 : U32}, Con{{108 : U32}, Con{{40 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s)

def parse_color_rgba.if_136(cond: Bool, +s: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      parse_rgb_color(s, {P.U64{0, 4} : P.U64}, {False{} : Bool})
    case False{}:
      parse_color_rgba.if_137(starts_with_bytes(ls, {Con{{104 : U32}, Con{{115 : U32}, Con{{108 : U32}, Con{{97 : U32}, Con{{40 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s, ls)

def parse_color_rgba.if_135(cond: Bool, +s: List<&2, U32>, +ls: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      parse_rgb_color(s, {P.U64{0, 5} : P.U64}, {True{} : Bool})
    case False{}:
      parse_color_rgba.if_136(starts_with_bytes(ls, {Con{{114 : U32}, Con{{103 : U32}, Con{{98 : U32}, Con{{40 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), s, ls)

def parse_color_rgba.if_134(cond: Bool, +nc: List<&2, U32>, +ls: List<&2, U32>, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      nc
    case False{}:
      parse_color_rgba.if_135(starts_with_bytes(ls, {Con{{114 : U32}, Con{{103 : U32}, Con{{98 : U32}, Con{{97 : U32}, Con{{40 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), s, ls)

def parse_color_rgba.if_133(cond: Bool, +ls: List<&2, U32>, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      +nc = named_color_lookup(ls)
      parse_color_rgba.if_134(U32.is_ne(P.List.get_u32(nc, {3 : U32}), {0 : U32}), nc, ls, s)

def parse_color_rgba.while_exit_132(+i: P.U64, +n: P.U64, +low: List<&2, U32>, +s: List<&2, U32>) -> List<&2, U32>:
  +ls = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, low, P.U64.to_u32(n)))
  parse_color_rgba.if_133(bytes_eq(ls, {Con{{116 : U32}, Con{{114 : U32}, Con{{97 : U32}, Con{{110 : U32}, Con{{115 : U32}, Con{{112 : U32}, Con{{97 : U32}, Con{{114 : U32}, Con{{101 : U32}, Con{{110 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}} : List<&2, U32>}), ls, s)

def parse_color_rgba.while_131(_fuel_131: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +low: List<&2, U32>, +s: List<&2, U32>) -> List<&2, U32>:
  match _fuel_131 _cond:
    case 0n _:
      parse_color_rgba.while_exit_132(i, n, low, s)
    case 1n+_ False{}:
      parse_color_rgba.while_exit_132(i, n, low, s)
    case 1n+_fuel_131 True{}:
      +low = P.List.set_at(U32, low, U32.to_nat(P.U64.to_u32(i)), lower_byte(P.List.get_u32(s, P.U64.to_u32(i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_color_rgba.while_131(_fuel_131, P.U64.is_lt(i, n), i, n, low, s)

def parse_color_rgba.if_129(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      parse_hex_color(s)
    case False{}:
      +low = P.List.repeat(U32, {40 : U32}, {0 : U32})
      +n = parse_color_rgba.if_130(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, s)), {P.U64{0, 40} : P.U64}), s)
      +i = {P.U64{0, 0} : P.U64}
      parse_color_rgba.while_131(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, low, s)

def parse_color_rgba.if_128(cond: Bool, +s: List<&2, U32>) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      parse_color_rgba.if_129(U32.is_eq(P.List.get_u32(s, {0 : U32}), {35 : U32}), s)

def parse_color_rgba(+s: List<&2, U32>) -> List<&2, U32>:
  parse_color_rgba.if_128(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, s)), {P.U64{0, 0} : P.U64}), s)

def byte_to_q24(+b: U32) -> P.I64:
  P.I64.div(P.I64.mul(P.I64.from_u32(b), M_m4math.ONE_Q24()), {P.I64{0, 255} : P.I64})

def srgb_to_linear.if_139(cond: Bool, +c: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.div_q24(c, Q12_92())
    case False{}:
      +t = M_m4math.div_q24(P.I64.add(c, Q0055()), Q1055())
      M_m4math.pow_q24(t, Q2_4())

def srgb_to_linear(+c_in: P.I64) -> P.I64:
  +c = M_m4math.clamp_i64(c_in, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
  srgb_to_linear.if_139(P.I64.is_le(c, Q004045()), c)

def linear_to_srgb.if_140(cond: Bool, +c: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.mul_q24(c, Q12_92())
    case False{}:
      +cc = M_m4math.clamp_i64(c, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      P.I64.sub(M_m4math.mul_q24(M_m4math.pow_q24(cc, QINV24()), Q1055()), Q0055())

def linear_to_srgb(+c: P.I64) -> P.I64:
  linear_to_srgb.if_140(P.I64.is_le(c, Q00031308()), c)

def byte_to_linear_q24(+b: U32) -> P.I64:
  srgb_to_linear(byte_to_q24(b))

def linear_q24_to_byte(+v: P.I64) -> U32:
  q24_to_byte_q(linear_to_srgb(v))

def rgb_bytes_to_hsl.if_141(cond: Bool, +r: P.I64, +g: P.I64) -> P.I64:
  match cond:
    case True{}:
      r
    case False{}:
      g

def rgb_bytes_to_hsl.if_142(cond: Bool, +mx: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      mx
    case False{}:
      b

def rgb_bytes_to_hsl.if_143(cond: Bool, +r: P.I64, +g: P.I64) -> P.I64:
  match cond:
    case True{}:
      r
    case False{}:
      g

def rgb_bytes_to_hsl.if_144(cond: Bool, +mn: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      mn
    case False{}:
      b

def rgb_bytes_to_hsl.if_146(cond: Bool, +d: P.I64, +maxv: P.I64, +minv: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.div_q24(d, P.I64.sub(P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, M_m4math.ONE_Q24()), maxv), minv))
    case False{}:
      M_m4math.div_q24(d, P.I64.add(maxv, minv))

def rgb_bytes_to_hsl.if_148(cond: Bool, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(t, P.I64.mul({P.I64{0, 6} : P.I64}, M_m4math.ONE_Q24()))
    case False{}:
      t

def rgb_bytes_to_hsl.if_149(cond: Bool, +h: U32, +b: P.I64, +r: P.I64, +d: P.I64, +s: P.I64, +l: P.I64, +g: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +h = P.I64.to_u32(P.I64.div(P.I64.add(M_m4math.div_q24(P.I64.sub(b, r), d), P.I64.mul({P.I64{0, 2} : P.I64}, M_m4math.ONE_Q24())), {P.I64{0, 6} : P.I64}))
      P.Tup3{P.I64.from_u32(h), s, l}
    case False{}:
      +h = P.I64.to_u32(P.I64.div(P.I64.add(M_m4math.div_q24(P.I64.sub(r, g), d), P.I64.mul({P.I64{0, 4} : P.I64}, M_m4math.ONE_Q24())), {P.I64{0, 6} : P.I64}))
      P.Tup3{P.I64.from_u32(h), s, l}

def rgb_bytes_to_hsl.if_147(cond: Bool, +g: P.I64, +b: P.I64, +d: P.I64, +h: U32, +s: P.I64, +l: P.I64, +maxv: P.I64, +r: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +t = M_m4math.div_q24(P.I64.sub(g, b), d)
      +h = P.I64.to_u32(P.I64.div(rgb_bytes_to_hsl.if_148(P.I64.is_lt(g, b), t), {P.I64{0, 6} : P.I64}))
      P.Tup3{P.I64.from_u32(h), s, l}
    case False{}:
      rgb_bytes_to_hsl.if_149(P.I64.is_eq(maxv, g), h, b, r, d, s, l, g)

def rgb_bytes_to_hsl.if_145(cond: Bool, +l: P.I64, +maxv: P.I64, +minv: P.I64, +r: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, l}
    case False{}:
      +d = P.I64.sub(maxv, minv)
      +s = rgb_bytes_to_hsl.if_146(P.I64.is_gt(l, HALF_Q24()), d, maxv, minv)
      +h = {0 : U32}
      rgb_bytes_to_hsl.if_147(P.I64.is_eq(maxv, r), g, b, d, h, s, l, maxv, r)

def rgb_bytes_to_hsl(+rb: U32, +gb: U32, +bb: U32) -> P.Tup3<P.I64, P.I64, P.I64>:
  +r = byte_to_q24(rb)
  +g = byte_to_q24(gb)
  +b = byte_to_q24(bb)
  +mx = rgb_bytes_to_hsl.if_141(P.I64.is_gt(r, g), r, g)
  +maxv = rgb_bytes_to_hsl.if_142(P.I64.is_gt(mx, b), mx, b)
  +mn = rgb_bytes_to_hsl.if_143(P.I64.is_lt(r, g), r, g)
  +minv = rgb_bytes_to_hsl.if_144(P.I64.is_lt(mn, b), mn, b)
  +l = P.I64.div(P.I64.add(maxv, minv), {P.I64{0, 2} : P.I64})
  rgb_bytes_to_hsl.if_145(P.I64.is_eq(maxv, minv), l, maxv, minv, r, g, b)

def linear_rgb_to_oklab(+r: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +l = P.I64.add(P.I64.add(M_m4math.mul_q24(L2O1(), r), M_m4math.mul_q24(L2O2(), g)), M_m4math.mul_q24(L2O3(), b))
  +m = P.I64.add(P.I64.add(M_m4math.mul_q24(L2O4(), r), M_m4math.mul_q24(L2O5(), g)), M_m4math.mul_q24(L2O6(), b))
  +s = P.I64.add(P.I64.add(M_m4math.mul_q24(L2O7(), r), M_m4math.mul_q24(L2O8(), g)), M_m4math.mul_q24(L2O9(), b))
  +l_ = M_m4math.cbrt_q24(l)
  +m_ = M_m4math.cbrt_q24(m)
  +s_ = M_m4math.cbrt_q24(s)
  +big_l = P.I64.add(P.I64.add(M_m4math.mul_q24(L2O10(), l_), M_m4math.mul_q24(L2O11(), m_)), M_m4math.mul_q24(L2O12(), s_))
  +aa = P.I64.add(P.I64.add(M_m4math.mul_q24(L2O13(), l_), M_m4math.mul_q24(L2O14(), m_)), M_m4math.mul_q24(L2O15(), s_))
  +bb = P.I64.add(P.I64.add(M_m4math.mul_q24(L2O16(), l_), M_m4math.mul_q24(L2O17(), m_)), M_m4math.mul_q24(L2O18(), s_))
  P.Tup3{big_l, aa, bb}

def oklab_to_linear_rgb(+big_l: P.I64, +aa: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +l_ = P.I64.add(P.I64.add(big_l, M_m4math.mul_q24(OK1(), aa)), M_m4math.mul_q24(OK2(), bb))
  +m_ = P.I64.add(P.I64.add(big_l, M_m4math.mul_q24(OK3(), aa)), M_m4math.mul_q24(OK4(), bb))
  +s_ = P.I64.add(P.I64.add(big_l, M_m4math.mul_q24(OK5(), aa)), M_m4math.mul_q24(OK6(), bb))
  +l = M_m4math.mul_q24(M_m4math.mul_q24(l_, l_), l_)
  +m = M_m4math.mul_q24(M_m4math.mul_q24(m_, m_), m_)
  +s = M_m4math.mul_q24(M_m4math.mul_q24(s_, s_), s_)
  +r = P.I64.add(P.I64.add(M_m4math.mul_q24(OK7(), l), M_m4math.mul_q24(OK8(), m)), M_m4math.mul_q24(OK9(), s))
  +g = P.I64.add(P.I64.add(M_m4math.mul_q24(OK10(), l), M_m4math.mul_q24(OK11(), m)), M_m4math.mul_q24(OK12(), s))
  +bl = P.I64.add(P.I64.add(M_m4math.mul_q24(OK13(), l), M_m4math.mul_q24(OK14(), m)), M_m4math.mul_q24(OK15(), s))
  P.Tup3{r, g, bl}

def rgb_bytes_to_oklch.unpack_150(tup: P.Tup3<P.I64, P.I64, P.I64>) -> P.Tup3<P.I64, P.I64, P.I64>:
  match tup:
    case P.Tup3{+big_l, +aa, +bbv}:
      +c = M_m4math.sqrt_q24(P.I64.add(M_m4math.mul_q24(aa, aa), M_m4math.mul_q24(bbv, bbv)))
      +h = M_m4math.atan2_q24(bbv, aa)
      P.Tup3{big_l, c, h}

def rgb_bytes_to_oklch(+rb: U32, +gb: U32, +bb: U32) -> P.Tup3<P.I64, P.I64, P.I64>:
  +rl = byte_to_linear_q24(rb)
  +gl = byte_to_linear_q24(gb)
  +bl = byte_to_linear_q24(bb)
  rgb_bytes_to_oklch.unpack_150(linear_rgb_to_oklab(rl, gl, bl))

def oklch_to_rgb_bytes.unpack_152(tup: P.Tup3<P.I64, P.I64, P.I64>) -> List<&2, U32>:
  match tup:
    case P.Tup3{+rl, +gl, +bl}:
      {Con{linear_q24_to_byte(rl), Con{linear_q24_to_byte(gl), Con{linear_q24_to_byte(bl), Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def oklch_to_rgb_bytes.unpack_151(tup: P.Tup2<P.I64, P.I64>, +c: P.I64, +big_l: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup2{+sin_h, +cos_h}:
      +aa = M_m4math.mul_q24(c, cos_h)
      +bbv = M_m4math.mul_q24(c, sin_h)
      oklch_to_rgb_bytes.unpack_152(oklab_to_linear_rgb(big_l, aa, bbv))

def oklch_to_rgb_bytes(+big_l: P.I64, +c: P.I64, +h: P.I64) -> List<&2, U32>:
  oklch_to_rgb_bytes.unpack_151(M_m4math.sin_cos_q24(h), c, big_l)

def lerp_q24(+a: P.I64, +b: P.I64, +t: P.I64) -> P.I64:
  P.I64.add(a, M_m4math.mul_q24(P.I64.sub(b, a), t))

def lerp_hue_short.if_154(cond: Bool, +d: P.I64, +period: P.I64, +a: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      +d = P.I64.add(d, period)
      P.I64.add(a, M_m4math.mul_q24(d, t))
    case False{}:
      P.I64.add(a, M_m4math.mul_q24(d, t))

def lerp_hue_short.if_153(cond: Bool, +d: P.I64, +period: P.I64, +a: P.I64, +t: P.I64, +half: P.I64) -> P.I64:
  match cond:
    case True{}:
      +d = P.I64.sub(d, period)
      P.I64.add(a, M_m4math.mul_q24(d, t))
    case False{}:
      lerp_hue_short.if_154(P.I64.is_lt(d, P.I64.neg(half)), d, period, a, t)

def lerp_hue_short(+a: P.I64, +b: P.I64, +t: P.I64, +period: P.I64) -> P.I64:
  +half = P.I64.div(period, {P.I64{0, 2} : P.I64})
  +d = P.I64.sub(b, a)
  lerp_hue_short.if_153(P.I64.is_gt(d, half), d, period, a, t, half)

def interp_byte_lerp.if_156(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(v)

def interp_byte_lerp.if_155(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      interp_byte_lerp.if_156(P.I64.is_gt(v, {P.I64{0, 255} : P.I64}), v)

def interp_byte_lerp(+a: U32, +b: U32, +t_q16: P.I64) -> U32:
  +t = M_m4math.clamp_i64(t_q16, {P.I64{0, 0} : P.I64}, M_m4math.SCALE_Q16())
  +num = P.I64.add(P.I64.add(P.I64.mul(P.I64.from_u32(a), P.I64.sub(M_m4math.SCALE_Q16(), t)), P.I64.mul(P.I64.from_u32(b), t)), P.I64.div(M_m4math.SCALE_Q16(), {P.I64{0, 2} : P.I64}))
  +v = P.I64.div(num, M_m4math.SCALE_Q16())
  interp_byte_lerp.if_155(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v)

def interp_space_srgb(+c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  +r = interp_byte_lerp(P.List.get_u32(c1, {0 : U32}), P.List.get_u32(c2, {0 : U32}), t_q16)
  +g = interp_byte_lerp(P.List.get_u32(c1, {1 : U32}), P.List.get_u32(c2, {1 : U32}), t_q16)
  +b = interp_byte_lerp(P.List.get_u32(c1, {2 : U32}), P.List.get_u32(c2, {2 : U32}), t_q16)
  +a = interp_byte_lerp(P.List.get_u32(c1, {3 : U32}), P.List.get_u32(c2, {3 : U32}), t_q16)
  {Con{r, Con{g, Con{b, Con{a, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def q16_to_t24(+t_q16: P.I64) -> P.I64:
  P.I64.mul(t_q16, {P.I64{0, 256} : P.I64})

def interp_space_linear(+c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  +t = q16_to_t24(M_m4math.clamp_i64(t_q16, {P.I64{0, 0} : P.I64}, M_m4math.SCALE_Q16()))
  +rl = lerp_q24(byte_to_linear_q24(P.List.get_u32(c1, {0 : U32})), byte_to_linear_q24(P.List.get_u32(c2, {0 : U32})), t)
  +gl = lerp_q24(byte_to_linear_q24(P.List.get_u32(c1, {1 : U32})), byte_to_linear_q24(P.List.get_u32(c2, {1 : U32})), t)
  +bl = lerp_q24(byte_to_linear_q24(P.List.get_u32(c1, {2 : U32})), byte_to_linear_q24(P.List.get_u32(c2, {2 : U32})), t)
  +a = interp_byte_lerp(P.List.get_u32(c1, {3 : U32}), P.List.get_u32(c2, {3 : U32}), t_q16)
  {Con{linear_q24_to_byte(rl), Con{linear_q24_to_byte(gl), Con{linear_q24_to_byte(bl), Con{a, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def interp_space_hsl.unpack_158(tup: P.Tup3<P.I64, P.I64, P.I64>, +h1: P.I64, +t: P.I64, +s1: P.I64, +l1: P.I64, +c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup3{+h2, +s2, +l2}:
      +h = lerp_hue_short(h1, h2, t, M_m4math.ONE_Q24())
      +s = lerp_q24(s1, s2, t)
      +l = lerp_q24(l1, l2, t)
      +rgb = hsl_to_rgb_bytes(h, s, l)
      {Con{P.List.get_u32(rgb, {0 : U32}), Con{P.List.get_u32(rgb, {1 : U32}), Con{P.List.get_u32(rgb, {2 : U32}), Con{interp_byte_lerp(P.List.get_u32(c1, {3 : U32}), P.List.get_u32(c2, {3 : U32}), t_q16), {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def interp_space_hsl.unpack_157(tup: P.Tup3<P.I64, P.I64, P.I64>, +c2: List<&2, U32>, +t: P.I64, +c1: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup3{+h1, +s1, +l1}:
      interp_space_hsl.unpack_158(rgb_bytes_to_hsl(P.List.get_u32(c2, {0 : U32}), P.List.get_u32(c2, {1 : U32}), P.List.get_u32(c2, {2 : U32})), h1, t, s1, l1, c1, c2, t_q16)

def interp_space_hsl(+c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  +t = q16_to_t24(M_m4math.clamp_i64(t_q16, {P.I64{0, 0} : P.I64}, M_m4math.SCALE_Q16()))
  interp_space_hsl.unpack_157(rgb_bytes_to_hsl(P.List.get_u32(c1, {0 : U32}), P.List.get_u32(c1, {1 : U32}), P.List.get_u32(c1, {2 : U32})), c2, t, c1, t_q16)

def interp_space_oklch.unpack_160(tup: P.Tup3<P.I64, P.I64, P.I64>, +l1: P.I64, +t: P.I64, +c_1: P.I64, +h1: P.I64, +c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup3{+l2, +c_2, +h2}:
      +big_l = lerp_q24(l1, l2, t)
      +c = lerp_q24(c_1, c_2, t)
      +h = lerp_hue_short(h1, h2, t, P.I64.mul({P.I64{0, 2} : P.I64}, M_m4math.PI_Q24()))
      +rgb = oklch_to_rgb_bytes(big_l, c, h)
      {Con{P.List.get_u32(rgb, {0 : U32}), Con{P.List.get_u32(rgb, {1 : U32}), Con{P.List.get_u32(rgb, {2 : U32}), Con{interp_byte_lerp(P.List.get_u32(c1, {3 : U32}), P.List.get_u32(c2, {3 : U32}), t_q16), {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def interp_space_oklch.unpack_159(tup: P.Tup3<P.I64, P.I64, P.I64>, +c2: List<&2, U32>, +t: P.I64, +c1: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  match tup:
    case P.Tup3{+l1, +c_1, +h1}:
      interp_space_oklch.unpack_160(rgb_bytes_to_oklch(P.List.get_u32(c2, {0 : U32}), P.List.get_u32(c2, {1 : U32}), P.List.get_u32(c2, {2 : U32})), l1, t, c_1, h1, c1, c2, t_q16)

def interp_space_oklch(+c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  +t = q16_to_t24(M_m4math.clamp_i64(t_q16, {P.I64{0, 0} : P.I64}, M_m4math.SCALE_Q16()))
  interp_space_oklch.unpack_159(rgb_bytes_to_oklch(P.List.get_u32(c1, {0 : U32}), P.List.get_u32(c1, {1 : U32}), P.List.get_u32(c1, {2 : U32})), c2, t, c1, t_q16)

def interpolate_space.if_163(cond: Bool, +c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  match cond:
    case True{}:
      interp_space_oklch(c1, c2, t_q16)
    case False{}:
      interp_space_srgb(c1, c2, t_q16)

def interpolate_space.if_162(cond: Bool, +c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64, +space: U32) -> List<&2, U32>:
  match cond:
    case True{}:
      interp_space_hsl(c1, c2, t_q16)
    case False{}:
      interpolate_space.if_163(U32.is_eq(space, {3 : U32}), c1, c2, t_q16)

def interpolate_space.if_161(cond: Bool, +c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64, +space: U32) -> List<&2, U32>:
  match cond:
    case True{}:
      interp_space_linear(c1, c2, t_q16)
    case False{}:
      interpolate_space.if_162(U32.is_eq(space, {2 : U32}), c1, c2, t_q16, space)

def interpolate_space(+space: U32, +c1: List<&2, U32>, +c2: List<&2, U32>, +t_q16: P.I64) -> List<&2, U32>:
  interpolate_space.if_161(U32.is_eq(space, {1 : U32}), c1, c2, t_q16, space)

def read_color_at.if_164(cond: Bool, +colors_rgba: List<&2, U32>, +base: P.U64) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      {Con{P.List.get_u32(colors_rgba, P.U64.to_u32(base)), Con{P.List.get_u32(colors_rgba, P.U64.to_u32(P.U64.add(base, {P.U64{0, 1} : P.U64}))), Con{P.List.get_u32(colors_rgba, P.U64.to_u32(P.U64.add(base, {P.U64{0, 2} : P.U64}))), Con{P.List.get_u32(colors_rgba, P.U64.to_u32(P.U64.add(base, {P.U64{0, 3} : P.U64}))), {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def read_color_at(+colors_rgba: List<&2, U32>, +idx: P.U64) -> List<&2, U32>:
  +base = P.U64.mul(idx, {P.U64{0, 4} : P.U64})
  read_color_at.if_164(P.U64.is_gt(P.U64.add(base, {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, colors_rgba))), colors_rgba, base)

def color_count_for.if_165(cond: Bool, +inputs_len: P.U64, +c: P.U64) -> P.U64:
  match cond:
    case True{}:
      inputs_len
    case False{}:
      c

def color_count_for(+inputs_len: P.U64, +colors_len: P.U64) -> P.U64:
  +c = P.U64.div(colors_len, {P.U64{0, 4} : P.U64})
  color_count_for.if_165(P.U64.is_lt(inputs_len, c), inputs_len, c)

def find_color_segment.while_exit_167(+i: P.U64, +m: P.U64, +inputs: List<&2, P.I64>, +input: P.I64) -> P.U64:
  P.U64.sub(i, {P.U64{0, 1} : P.U64})

@unsafe def find_color_segment.if_168(cond: Bool, +i: P.U64, +m: P.U64, +inputs: List<&2, P.I64>, +input: P.I64, +_fuel_166: Nat) -> P.U64:
  match cond:
    case True{}:
      find_color_segment.while_exit_167(i, m, inputs, input)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      find_color_segment.while_166(_fuel_166, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), m), i, m, inputs, input)

@unsafe def find_color_segment.while_166(_fuel_166: Nat, _cond: Bool, +i: P.U64, +m: P.U64, +inputs: List<&2, P.I64>, +input: P.I64) -> P.U64:
  match _fuel_166 _cond:
    case 0n _:
      find_color_segment.while_exit_167(i, m, inputs, input)
    case 1n+_ False{}:
      find_color_segment.while_exit_167(i, m, inputs, input)
    case 1n+_fuel_166 True{}:
      find_color_segment.if_168(P.I64.is_ge(P.List.get_i64(inputs, P.U64.to_u32(i)), input), i, m, inputs, input, _fuel_166)

def find_color_segment(+input: P.I64, +inputs: List<&2, P.I64>, +m: P.U64) -> P.U64:
  +i = {P.U64{0, 1} : P.U64}
  find_color_segment.while_166(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), m), i, m, inputs, input)

def interpolate_color_q16.if_173(cond: Bool, +v: P.I64, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(P.I64.sub(v, a), M_m4math.SCALE_Q16()), P.I64.sub(b, a))
    case False{}:
      {P.I64{0, 0} : P.I64}

def interpolate_color_q16.if_174(cond: Bool, +v: P.I64, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(P.I64.sub(v, a), M_m4math.SCALE_Q16()), P.I64.sub(b, a))
    case False{}:
      {P.I64{0, 0} : P.I64}

def interpolate_color_q16.if_172(cond: Bool, +v: P.I64, +b: P.I64, +a: P.I64, +colors_rgba: List<&2, U32>, +seg: P.U64, +space: U32) -> List<&2, U32>:
  match cond:
    case True{}:
      +v = b
      +t = interpolate_color_q16.if_173(P.I64.is_gt(b, a), v, a, b)
      +c1 = read_color_at(colors_rgba, seg)
      +c2 = read_color_at(colors_rgba, P.U64.add(seg, {P.U64{0, 1} : P.U64}))
      interpolate_space(space, c1, c2, t)
    case False{}:
      +t = interpolate_color_q16.if_174(P.I64.is_gt(b, a), v, a, b)
      +c1 = read_color_at(colors_rgba, seg)
      +c2 = read_color_at(colors_rgba, P.U64.add(seg, {P.U64{0, 1} : P.U64}))
      interpolate_space(space, c1, c2, t)

def interpolate_color_q16.if_176(cond: Bool, +v: P.I64, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(P.I64.sub(v, a), M_m4math.SCALE_Q16()), P.I64.sub(b, a))
    case False{}:
      {P.I64{0, 0} : P.I64}

def interpolate_color_q16.if_177(cond: Bool, +v: P.I64, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(P.I64.sub(v, a), M_m4math.SCALE_Q16()), P.I64.sub(b, a))
    case False{}:
      {P.I64{0, 0} : P.I64}

def interpolate_color_q16.if_175(cond: Bool, +v: P.I64, +b: P.I64, +a: P.I64, +colors_rgba: List<&2, U32>, +seg: P.U64, +space: U32) -> List<&2, U32>:
  match cond:
    case True{}:
      +v = b
      +t = interpolate_color_q16.if_176(P.I64.is_gt(b, a), v, a, b)
      +c1 = read_color_at(colors_rgba, seg)
      +c2 = read_color_at(colors_rgba, P.U64.add(seg, {P.U64{0, 1} : P.U64}))
      interpolate_space(space, c1, c2, t)
    case False{}:
      +t = interpolate_color_q16.if_177(P.I64.is_gt(b, a), v, a, b)
      +c1 = read_color_at(colors_rgba, seg)
      +c2 = read_color_at(colors_rgba, P.U64.add(seg, {P.U64{0, 1} : P.U64}))
      interpolate_space(space, c1, c2, t)

def interpolate_color_q16.if_171(cond: Bool, +v: P.I64, +a: P.I64, +b: P.I64, +colors_rgba: List<&2, U32>, +seg: P.U64, +space: U32) -> List<&2, U32>:
  match cond:
    case True{}:
      +v = a
      interpolate_color_q16.if_172(P.I64.is_gt(v, b), v, b, a, colors_rgba, seg, space)
    case False{}:
      interpolate_color_q16.if_175(P.I64.is_gt(v, b), v, b, a, colors_rgba, seg, space)

def interpolate_color_q16.if_170(cond: Bool, +colors_rgba: List<&2, U32>, +input: P.I64, +inputs: List<&2, P.I64>, +m: P.U64, +space: U32) -> List<&2, U32>:
  match cond:
    case True{}:
      read_color_at(colors_rgba, {P.U64{0, 0} : P.U64})
    case False{}:
      +seg = find_color_segment(input, inputs, m)
      +a = P.List.get_i64(inputs, P.U64.to_u32(seg))
      +b = P.List.get_i64(inputs, P.U64.to_u32(P.U64.add(seg, {P.U64{0, 1} : P.U64})))
      +v = input
      interpolate_color_q16.if_171(P.I64.is_lt(v, a), v, a, b, colors_rgba, seg, space)

def interpolate_color_q16.if_169(cond: Bool, +m: P.U64, +colors_rgba: List<&2, U32>, +input: P.I64, +inputs: List<&2, P.I64>, +space: U32) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      interpolate_color_q16.if_170(P.U64.is_eq(m, {P.U64{0, 1} : P.U64}), colors_rgba, input, inputs, m, space)

def interpolate_color_q16(+input: P.I64, +inputs: List<&2, P.I64>, +colors_rgba: List<&2, U32>, +space: U32) -> List<&2, U32>:
  +m = color_count_for(P.U64.from_u32(P.List.len_u32(P.I64, inputs)), P.U64.from_u32(P.List.len_u32(U32, colors_rgba)))
  interpolate_color_q16.if_169(P.U64.is_eq(m, {P.U64{0, 0} : P.U64}), m, colors_rgba, input, inputs, space)

def interpolate_color_alpha_lerp(+a: U32, +b: U32, +t_q16: P.I64) -> U32:
  interp_byte_lerp(a, b, t_q16)
