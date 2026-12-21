import Base
import ../../rt/prim.bend as P

def ONE_Q24() -> P.I64:
  {P.I64{0, 16777216} : P.I64}

def SCALE_Q16() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def PI_Q24() -> P.I64:
  {P.I64{0, 52707179} : P.I64}

def HALF_PI_Q24() -> P.I64:
  {P.I64{0, 26353589} : P.I64}

def QUARTER_PI_Q24() -> P.I64:
  {P.I64{0, 13176795} : P.I64}

def LN2_Q24() -> P.I64:
  {P.I64{0, 11629080} : P.I64}

def TAN_PI8_Q24() -> P.I64:
  {P.I64{0, 6949350} : P.I64}

def Q16_SHIFT() -> P.I64:
  {P.I64{0, 256} : P.I64}

def HALF_Q24() -> P.I64:
  {P.I64{0, 8388608} : P.I64}

def clamp_i64.if_2(cond: Bool, +hi: P.I64, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      hi
    case False{}:
      x

def clamp_i64.if_1(cond: Bool, +lo: P.I64, +x: P.I64, +hi: P.I64) -> P.I64:
  match cond:
    case True{}:
      lo
    case False{}:
      clamp_i64.if_2(P.I64.is_gt(x, hi), hi, x)

def clamp_i64(+x: P.I64, +lo: P.I64, +hi: P.I64) -> P.I64:
  clamp_i64.if_1(P.I64.is_lt(x, lo), lo, x, hi)

def abs_i64.if_3(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(x)
    case False{}:
      x

def abs_i64(+x: P.I64) -> P.I64:
  abs_i64.if_3(P.I64.is_lt(x, {P.I64{0, 0} : P.I64}), x)

def mul_q24(+a: P.I64, +b: P.I64) -> P.I64:
  P.I64.div(P.I64.mul(a, b), ONE_Q24())

def div_q24.if_4(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(a, ONE_Q24()), b)

def div_q24(+a: P.I64, +b: P.I64) -> P.I64:
  div_q24.if_4(P.I64.is_eq(b, {P.I64{0, 0} : P.I64}), a, b)

def q16_to_q24(+x: P.I64) -> P.I64:
  P.I64.mul(x, Q16_SHIFT())

def q24_to_q16.if_5(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.add(x, {P.I64{0, 128} : P.I64}), Q16_SHIFT())
    case False{}:
      P.I64.neg(P.I64.div(P.I64.add(P.I64.neg(x), {P.I64{0, 128} : P.I64}), Q16_SHIFT()))

def q24_to_q16(+x: P.I64) -> P.I64:
  q24_to_q16.if_5(P.I64.is_ge(x, {P.I64{0, 0} : P.I64}), x)

def mul_q16_round.if_6(cond: Bool, +prod: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.add(prod, {P.I64{0, 32768} : P.I64}), SCALE_Q16())
    case False{}:
      P.I64.neg(P.I64.div(P.I64.add(P.I64.neg(prod), {P.I64{0, 32768} : P.I64}), SCALE_Q16()))

def mul_q16_round(+a: P.I64, +b: P.I64) -> P.I64:
  +prod = P.I64.mul(a, b)
  mul_q16_round.if_6(P.I64.is_ge(prod, {P.I64{0, 0} : P.I64}), prod)

def isqrt_u64.while_exit_11(+bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  res

@unsafe def isqrt_u64.if_12(cond: Bool, +rem: P.U64, +res: P.U64, +bit: P.U64, +_fuel_10: Nat) -> P.U64:
  match cond:
    case True{}:
      +rem = P.U64.sub(rem, P.U64.add(res, bit))
      +res = P.U64.add(P.U64.shr(res, {1 : U32}), bit)
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_10(_fuel_10, P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, rem, res)
    case False{}:
      +res = P.U64.shr(res, {1 : U32})
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_10(_fuel_10, P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, rem, res)

@unsafe def isqrt_u64.while_10(_fuel_10: Nat, _cond: Bool, +bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  match _fuel_10 _cond:
    case 0n _:
      isqrt_u64.while_exit_11(bit, rem, res)
    case 1n+_ False{}:
      isqrt_u64.while_exit_11(bit, rem, res)
    case 1n+_fuel_10 True{}:
      isqrt_u64.if_12(P.U64.is_ge(rem, P.U64.add(res, bit)), rem, res, bit, _fuel_10)

def isqrt_u64.while_exit_9(+bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  isqrt_u64.while_10(U32.to_nat(65536), P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, rem, res)

def isqrt_u64.while_8(_fuel_8: Nat, _cond: Bool, +bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  match _fuel_8 _cond:
    case 0n _:
      isqrt_u64.while_exit_9(bit, rem, res)
    case 1n+_ False{}:
      isqrt_u64.while_exit_9(bit, rem, res)
    case 1n+_fuel_8 True{}:
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_8(_fuel_8, P.U64.is_gt(bit, rem), bit, rem, res)

def isqrt_u64.if_7(cond: Bool, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +rem = n
      +res = {P.U64{0, 0} : P.U64}
      +bit = P.U64.shl({P.U64{0, 1} : P.U64}, {62 : U32})
      isqrt_u64.while_8(U32.to_nat(65536), P.U64.is_gt(bit, rem), bit, rem, res)

def isqrt_u64(+n: P.U64) -> P.U64:
  isqrt_u64.if_7(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n)

def sqrt_q24.if_14(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{232, 3567587328} : P.I64}
    case False{}:
      x

def sqrt_q24.if_13(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +capped = sqrt_q24.if_14(P.I64.is_gt(x, {P.I64{232, 3567587328} : P.I64}), x)
      +target = P.U64.mul(P.I64.to_u64(capped), P.I64.to_u64(ONE_Q24()))
      P.I64.from_u64(isqrt_u64(target))

def sqrt_q24(+x: P.I64) -> P.I64:
  sqrt_q24.if_13(P.I64.is_le(x, {P.I64{0, 0} : P.I64}), x)

def exp_pos_q24.while_exit_21(+k: P.I64, +n: P.I64, +sum: P.I64) -> P.I64:
  sum

def exp_pos_q24.while_20(_fuel_20: Nat, _cond: Bool, +k: P.I64, +n: P.I64, +sum: P.I64) -> P.I64:
  match _fuel_20 _cond:
    case 0n _:
      exp_pos_q24.while_exit_21(k, n, sum)
    case 1n+_ False{}:
      exp_pos_q24.while_exit_21(k, n, sum)
    case 1n+_fuel_20 True{}:
      +sum = P.I64.mul(sum, {P.I64{0, 2} : P.I64})
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      exp_pos_q24.while_20(_fuel_20, P.I64.is_lt(k, n), k, n, sum)

def exp_pos_q24.while_exit_19(+i: P.I64, +term: P.I64, +r: P.I64, +sum: P.I64, +n: P.I64) -> P.I64:
  +k = {P.I64{0, 0} : P.I64}
  exp_pos_q24.while_20(U32.to_nat(65536), P.I64.is_lt(k, n), k, n, sum)

def exp_pos_q24.while_18(_fuel_18: Nat, _cond: Bool, +i: P.I64, +term: P.I64, +r: P.I64, +sum: P.I64, +n: P.I64) -> P.I64:
  match _fuel_18 _cond:
    case 0n _:
      exp_pos_q24.while_exit_19(i, term, r, sum, n)
    case 1n+_ False{}:
      exp_pos_q24.while_exit_19(i, term, r, sum, n)
    case 1n+_fuel_18 True{}:
      +den = P.I64.mul(ONE_Q24(), i)
      +term = P.I64.div(P.I64.add(P.I64.mul(term, r), P.I64.div(den, {P.I64{0, 2} : P.I64})), den)
      +sum = P.I64.add(sum, term)
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      exp_pos_q24.while_18(_fuel_18, P.I64.is_le(i, {P.I64{0, 14} : P.I64}), i, term, r, sum, n)

def exp_pos_q24.while_exit_25(+k: P.I64, +n: P.I64, +sum: P.I64) -> P.I64:
  sum

def exp_pos_q24.while_24(_fuel_24: Nat, _cond: Bool, +k: P.I64, +n: P.I64, +sum: P.I64) -> P.I64:
  match _fuel_24 _cond:
    case 0n _:
      exp_pos_q24.while_exit_25(k, n, sum)
    case 1n+_ False{}:
      exp_pos_q24.while_exit_25(k, n, sum)
    case 1n+_fuel_24 True{}:
      +sum = P.I64.mul(sum, {P.I64{0, 2} : P.I64})
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      exp_pos_q24.while_24(_fuel_24, P.I64.is_lt(k, n), k, n, sum)

def exp_pos_q24.while_exit_23(+i: P.I64, +term: P.I64, +r: P.I64, +sum: P.I64, +n: P.I64) -> P.I64:
  +k = {P.I64{0, 0} : P.I64}
  exp_pos_q24.while_24(U32.to_nat(65536), P.I64.is_lt(k, n), k, n, sum)

def exp_pos_q24.while_22(_fuel_22: Nat, _cond: Bool, +i: P.I64, +term: P.I64, +r: P.I64, +sum: P.I64, +n: P.I64) -> P.I64:
  match _fuel_22 _cond:
    case 0n _:
      exp_pos_q24.while_exit_23(i, term, r, sum, n)
    case 1n+_ False{}:
      exp_pos_q24.while_exit_23(i, term, r, sum, n)
    case 1n+_fuel_22 True{}:
      +den = P.I64.mul(ONE_Q24(), i)
      +term = P.I64.div(P.I64.add(P.I64.mul(term, r), P.I64.div(den, {P.I64{0, 2} : P.I64})), den)
      +sum = P.I64.add(sum, term)
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      exp_pos_q24.while_22(_fuel_22, P.I64.is_le(i, {P.I64{0, 14} : P.I64}), i, term, r, sum, n)

def exp_pos_q24.if_17(cond: Bool, +n: P.I64, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      +n = {P.I64{0, 0} : P.I64}
      +r = P.I64.sub(x, P.I64.mul(n, LN2_Q24()))
      +term = ONE_Q24()
      +sum = ONE_Q24()
      +i = {P.I64{0, 1} : P.I64}
      exp_pos_q24.while_18(U32.to_nat(65536), P.I64.is_le(i, {P.I64{0, 14} : P.I64}), i, term, r, sum, n)
    case False{}:
      +r = P.I64.sub(x, P.I64.mul(n, LN2_Q24()))
      +term = ONE_Q24()
      +sum = ONE_Q24()
      +i = {P.I64{0, 1} : P.I64}
      exp_pos_q24.while_22(U32.to_nat(65536), P.I64.is_le(i, {P.I64{0, 14} : P.I64}), i, term, r, sum, n)

def exp_pos_q24.if_16(cond: Bool, +n: P.I64, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul(ONE_Q24(), {P.I64{0, 1048576} : P.I64})
    case False{}:
      exp_pos_q24.if_17(P.I64.is_lt(n, {P.I64{0, 0} : P.I64}), n, x)

def exp_pos_q24.if_15(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      ONE_Q24()
    case False{}:
      +n = P.I64.div(x, LN2_Q24())
      exp_pos_q24.if_16(P.I64.is_gt(n, {P.I64{0, 20} : P.I64}), n, x)

def exp_pos_q24(+x: P.I64) -> P.I64:
  exp_pos_q24.if_15(P.I64.is_le(x, {P.I64{0, 0} : P.I64}), x)

def exp_q24.if_29(cond: Bool, +e: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(ONE_Q24(), ONE_Q24()), e)

def exp_q24.if_28(cond: Bool, +d: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +e = exp_pos_q24(d)
      exp_q24.if_29(P.I64.is_eq(e, {P.I64{0, 0} : P.I64}), e)

def exp_q24.if_27(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      exp_pos_q24(x)
    case False{}:
      +d = P.I64.neg(x)
      exp_q24.if_28(P.I64.is_gt(d, P.I64.mul({P.I64{0, 20} : P.I64}, ONE_Q24())), d)

def exp_q24.if_26(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      ONE_Q24()
    case False{}:
      exp_q24.if_27(P.I64.is_gt(x, {P.I64{0, 0} : P.I64}), x)

def exp_q24(+x: P.I64) -> P.I64:
  exp_q24.if_26(P.I64.is_eq(x, {P.I64{0, 0} : P.I64}), x)

def sin_poly_q24.while_exit_31(+i: P.I64, +term: P.I64, +r2: P.I64, +sum: P.I64) -> P.I64:
  sum

def sin_poly_q24.while_30(_fuel_30: Nat, _cond: Bool, +i: P.I64, +term: P.I64, +r2: P.I64, +sum: P.I64) -> P.I64:
  match _fuel_30 _cond:
    case 0n _:
      sin_poly_q24.while_exit_31(i, term, r2, sum)
    case 1n+_ False{}:
      sin_poly_q24.while_exit_31(i, term, r2, sum)
    case 1n+_fuel_30 True{}:
      +p = mul_q24(term, r2)
      +d = P.I64.mul(P.I64.mul({P.I64{0, 2} : P.I64}, i), P.I64.add(P.I64.mul({P.I64{0, 2} : P.I64}, i), {P.I64{0, 1} : P.I64}))
      +term = P.I64.neg(P.I64.div(p, d))
      +sum = P.I64.add(sum, term)
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      sin_poly_q24.while_30(_fuel_30, P.I64.is_le(i, {P.I64{0, 8} : P.I64}), i, term, r2, sum)

def sin_poly_q24(+r: P.I64, +r2: P.I64) -> P.I64:
  +term = r
  +sum = r
  +i = {P.I64{0, 1} : P.I64}
  sin_poly_q24.while_30(U32.to_nat(65536), P.I64.is_le(i, {P.I64{0, 8} : P.I64}), i, term, r2, sum)

def cos_poly_q24.while_exit_33(+i: P.I64, +term: P.I64, +r2: P.I64, +sum: P.I64) -> P.I64:
  sum

def cos_poly_q24.while_32(_fuel_32: Nat, _cond: Bool, +i: P.I64, +term: P.I64, +r2: P.I64, +sum: P.I64) -> P.I64:
  match _fuel_32 _cond:
    case 0n _:
      cos_poly_q24.while_exit_33(i, term, r2, sum)
    case 1n+_ False{}:
      cos_poly_q24.while_exit_33(i, term, r2, sum)
    case 1n+_fuel_32 True{}:
      +p = mul_q24(term, r2)
      +d = P.I64.mul(P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, i), {P.I64{0, 1} : P.I64}), P.I64.mul({P.I64{0, 2} : P.I64}, i))
      +term = P.I64.neg(P.I64.div(p, d))
      +sum = P.I64.add(sum, term)
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      cos_poly_q24.while_32(_fuel_32, P.I64.is_le(i, {P.I64{0, 8} : P.I64}), i, term, r2, sum)

def cos_poly_q24(+r2: P.I64) -> P.I64:
  +term = ONE_Q24()
  +sum = ONE_Q24()
  +i = {P.I64{0, 1} : P.I64}
  cos_poly_q24.while_32(U32.to_nat(65536), P.I64.is_le(i, {P.I64{0, 8} : P.I64}), i, term, r2, sum)

def sin_cos_q24.if_37(cond: Bool, +s: P.I64, +c: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{P.I64.neg(s), P.I64.neg(c)}
    case False{}:
      P.Tup2{P.I64.neg(c), s}

def sin_cos_q24.if_36(cond: Bool, +c: P.I64, +s: P.I64, +m: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{c, P.I64.neg(s)}
    case False{}:
      sin_cos_q24.if_37(P.I64.is_eq(m, {P.I64{0, 2} : P.I64}), s, c)

def sin_cos_q24.if_35(cond: Bool, +s: P.I64, +c: P.I64, +m: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{s, c}
    case False{}:
      sin_cos_q24.if_36(P.I64.is_eq(m, {P.I64{0, 1} : P.I64}), c, s, m)

def sin_cos_q24.if_41(cond: Bool, +s: P.I64, +c: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{P.I64.neg(s), P.I64.neg(c)}
    case False{}:
      P.Tup2{P.I64.neg(c), s}

def sin_cos_q24.if_40(cond: Bool, +c: P.I64, +s: P.I64, +m: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{c, P.I64.neg(s)}
    case False{}:
      sin_cos_q24.if_41(P.I64.is_eq(m, {P.I64{0, 2} : P.I64}), s, c)

def sin_cos_q24.if_39(cond: Bool, +s: P.I64, +c: P.I64, +m: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{s, c}
    case False{}:
      sin_cos_q24.if_40(P.I64.is_eq(m, {P.I64{0, 1} : P.I64}), c, s, m)

def sin_cos_q24.if_44(cond: Bool, +s: P.I64, +c: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{P.I64.neg(s), P.I64.neg(c)}
    case False{}:
      P.Tup2{P.I64.neg(c), s}

def sin_cos_q24.if_43(cond: Bool, +c: P.I64, +s: P.I64, +m: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{c, P.I64.neg(s)}
    case False{}:
      sin_cos_q24.if_44(P.I64.is_eq(m, {P.I64{0, 2} : P.I64}), s, c)

def sin_cos_q24.if_42(cond: Bool, +s: P.I64, +c: P.I64, +m: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{s, c}
    case False{}:
      sin_cos_q24.if_43(P.I64.is_eq(m, {P.I64{0, 1} : P.I64}), c, s, m)

def sin_cos_q24.if_38(cond: Bool, +q: P.I64, +r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +q = P.I64.sub(q, {P.I64{0, 1} : P.I64})
      +r = P.I64.add(r, HALF_PI_Q24())
      +r2 = mul_q24(r, r)
      +s = sin_poly_q24(r, r2)
      +c = cos_poly_q24(r2)
      +m = P.I64.mod(P.I64.add(P.I64.mod(q, {P.I64{0, 4} : P.I64}), {P.I64{0, 4} : P.I64}), {P.I64{0, 4} : P.I64})
      sin_cos_q24.if_39(P.I64.is_eq(m, {P.I64{0, 0} : P.I64}), s, c, m)
    case False{}:
      +r2 = mul_q24(r, r)
      +s = sin_poly_q24(r, r2)
      +c = cos_poly_q24(r2)
      +m = P.I64.mod(P.I64.add(P.I64.mod(q, {P.I64{0, 4} : P.I64}), {P.I64{0, 4} : P.I64}), {P.I64{0, 4} : P.I64})
      sin_cos_q24.if_42(P.I64.is_eq(m, {P.I64{0, 0} : P.I64}), s, c, m)

def sin_cos_q24.if_34(cond: Bool, +q: P.I64, +r: P.I64, +half: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +q = P.I64.add(q, {P.I64{0, 1} : P.I64})
      +r = P.I64.sub(r, HALF_PI_Q24())
      +r2 = mul_q24(r, r)
      +s = sin_poly_q24(r, r2)
      +c = cos_poly_q24(r2)
      +m = P.I64.mod(P.I64.add(P.I64.mod(q, {P.I64{0, 4} : P.I64}), {P.I64{0, 4} : P.I64}), {P.I64{0, 4} : P.I64})
      sin_cos_q24.if_35(P.I64.is_eq(m, {P.I64{0, 0} : P.I64}), s, c, m)
    case False{}:
      sin_cos_q24.if_38(P.I64.is_lt(r, P.I64.neg(half)), q, r)

def sin_cos_q24(+x: P.I64) -> P.Tup2<P.I64, P.I64>:
  +q = P.I64.div(x, HALF_PI_Q24())
  +r = P.I64.sub(x, P.I64.mul(q, HALF_PI_Q24()))
  +half = P.I64.div(HALF_PI_Q24(), {P.I64{0, 2} : P.I64})
  sin_cos_q24.if_34(P.I64.is_gt(r, half), q, r, half)

def atan_series_q24.while_exit_46(+i: P.I64, +term: P.I64, +r2: P.I64, +sum: P.I64) -> P.I64:
  sum

def atan_series_q24.while_45(_fuel_45: Nat, _cond: Bool, +i: P.I64, +term: P.I64, +r2: P.I64, +sum: P.I64) -> P.I64:
  match _fuel_45 _cond:
    case 0n _:
      atan_series_q24.while_exit_46(i, term, r2, sum)
    case 1n+_ False{}:
      atan_series_q24.while_exit_46(i, term, r2, sum)
    case 1n+_fuel_45 True{}:
      +term = P.I64.neg(mul_q24(term, r2))
      +sum = P.I64.add(sum, P.I64.div(term, P.I64.add(P.I64.mul({P.I64{0, 2} : P.I64}, i), {P.I64{0, 1} : P.I64})))
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      atan_series_q24.while_45(_fuel_45, P.I64.is_le(i, {P.I64{0, 14} : P.I64}), i, term, r2, sum)

def atan_series_q24(+r: P.I64) -> P.I64:
  +r2 = mul_q24(r, r)
  +term = r
  +sum = r
  +i = {P.I64{0, 1} : P.I64}
  atan_series_q24.while_45(U32.to_nat(65536), P.I64.is_le(i, {P.I64{0, 14} : P.I64}), i, term, r2, sum)

def atan_small_q24.if_47(cond: Bool, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      +t = div_q24(P.I64.sub(r, ONE_Q24()), P.I64.add(r, ONE_Q24()))
      P.I64.add(QUARTER_PI_Q24(), atan_series_q24(t))
    case False{}:
      atan_series_q24(r)

def atan_small_q24(+r: P.I64) -> P.I64:
  atan_small_q24.if_47(P.I64.is_gt(r, TAN_PI8_Q24()), r)

def atan2_q24.if_49(cond: Bool, +ay: P.I64, +ax: P.I64) -> P.I64:
  match cond:
    case True{}:
      atan_small_q24(div_q24(ay, ax))
    case False{}:
      P.I64.sub(HALF_PI_Q24(), atan_small_q24(div_q24(ax, ay)))

def atan2_q24.if_51(cond: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      +a = P.I64.neg(a)
      a
    case False{}:
      a

def atan2_q24.if_52(cond: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      +a = P.I64.neg(a)
      a
    case False{}:
      a

def atan2_q24.if_50(cond: Bool, +a: P.I64, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      +a = P.I64.sub(PI_Q24(), a)
      atan2_q24.if_51(P.I64.is_lt(y, {P.I64{0, 0} : P.I64}), a)
    case False{}:
      atan2_q24.if_52(P.I64.is_lt(y, {P.I64{0, 0} : P.I64}), a)

def atan2_q24.if_48(cond: Bool, +x: P.I64, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +ax = abs_i64(x)
      +ay = abs_i64(y)
      +a = atan2_q24.if_49(P.I64.is_ge(ax, ay), ay, ax)
      atan2_q24.if_50(P.I64.is_lt(x, {P.I64{0, 0} : P.I64}), a, y)

def atan2_q24(+y: P.I64, +x: P.I64) -> P.I64:
  atan2_q24.if_48((P.I64.is_eq(x, {P.I64{0, 0} : P.I64}) && P.I64.is_eq(y, {P.I64{0, 0} : P.I64})), x, y)

def cbrt_q24.if_55(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul({P.I64{0, 2} : P.I64}, ONE_Q24())
    case False{}:
      ONE_Q24()

def cbrt_q24.if_54(cond: Bool, +ax: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(ONE_Q24(), {P.I64{0, 2} : P.I64})
    case False{}:
      cbrt_q24.if_55(P.I64.is_gt(ax, P.I64.mul({P.I64{0, 8} : P.I64}, ONE_Q24())))

def cbrt_q24.if_58(cond: Bool, +g: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(g)
    case False{}:
      g

def cbrt_q24.while_exit_57(+i: P.I64, +g: P.I64, +ax: P.I64, +neg: Bool) -> P.I64:
  cbrt_q24.if_58(neg, g)

@unsafe def cbrt_q24.if_60(cond: Bool, +g: P.I64, +ng: P.I64, +i: P.I64, +_fuel_56: Nat, +ax: P.I64, +neg: Bool) -> P.I64:
  match cond:
    case True{}:
      cbrt_q24.while_exit_57(i, g, ax, neg)
    case False{}:
      +g = ng
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      cbrt_q24.while_56(_fuel_56, P.I64.is_lt(i, {P.I64{0, 20} : P.I64}), i, g, ax, neg)

def cbrt_q24.if_59(cond: Bool, +g: P.I64, +ax: P.I64, +g2: P.I64, +i: P.I64, +_fuel_56: Nat, +neg: Bool) -> P.I64:
  match cond:
    case True{}:
      cbrt_q24.while_exit_57(i, g, ax, neg)
    case False{}:
      +ng = P.I64.div(P.I64.add(P.I64.mul({P.I64{0, 2} : P.I64}, g), div_q24(ax, g2)), {P.I64{0, 3} : P.I64})
      cbrt_q24.if_60(P.I64.is_eq(ng, g), g, ng, i, _fuel_56, ax, neg)

@unsafe def cbrt_q24.while_56(_fuel_56: Nat, _cond: Bool, +i: P.I64, +g: P.I64, +ax: P.I64, +neg: Bool) -> P.I64:
  match _fuel_56 _cond:
    case 0n _:
      cbrt_q24.while_exit_57(i, g, ax, neg)
    case 1n+_ False{}:
      cbrt_q24.while_exit_57(i, g, ax, neg)
    case 1n+_fuel_56 True{}:
      +g2 = mul_q24(g, g)
      cbrt_q24.if_59(P.I64.is_le(g2, {P.I64{0, 0} : P.I64}), g, ax, g2, i, _fuel_56, neg)

def cbrt_q24.if_53(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +neg = P.I64.is_lt(x, {P.I64{0, 0} : P.I64})
      +ax = abs_i64(x)
      +g = cbrt_q24.if_54(P.I64.is_lt(ax, P.I64.div(ONE_Q24(), {P.I64{0, 8} : P.I64})), ax)
      +i = {P.I64{0, 0} : P.I64}
      cbrt_q24.while_56(U32.to_nat(65536), P.I64.is_lt(i, {P.I64{0, 20} : P.I64}), i, g, ax, neg)

def cbrt_q24(+x: P.I64) -> P.I64:
  cbrt_q24.if_53(P.I64.is_eq(x, {P.I64{0, 0} : P.I64}), x)

def ln_q24.while_exit_67(+i: P.I64, +term: P.I64, +y2: P.I64, +sum: P.I64, +k: P.I64) -> P.I64:
  +sum = P.I64.mul(sum, {P.I64{0, 2} : P.I64})
  P.I64.add(sum, P.I64.mul(k, LN2_Q24()))

def ln_q24.while_66(_fuel_66: Nat, _cond: Bool, +i: P.I64, +term: P.I64, +y2: P.I64, +sum: P.I64, +k: P.I64) -> P.I64:
  match _fuel_66 _cond:
    case 0n _:
      ln_q24.while_exit_67(i, term, y2, sum, k)
    case 1n+_ False{}:
      ln_q24.while_exit_67(i, term, y2, sum, k)
    case 1n+_fuel_66 True{}:
      +term = mul_q24(term, y2)
      +sum = P.I64.add(sum, P.I64.div(term, P.I64.add(P.I64.mul({P.I64{0, 2} : P.I64}, i), {P.I64{0, 1} : P.I64})))
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      ln_q24.while_66(_fuel_66, P.I64.is_le(i, {P.I64{0, 12} : P.I64}), i, term, y2, sum, k)

def ln_q24.while_exit_65(+m: P.I64, +k: P.I64) -> P.I64:
  +y = div_q24(P.I64.sub(m, ONE_Q24()), P.I64.add(m, ONE_Q24()))
  +y2 = mul_q24(y, y)
  +term = y
  +sum = y
  +i = {P.I64{0, 1} : P.I64}
  ln_q24.while_66(U32.to_nat(65536), P.I64.is_le(i, {P.I64{0, 12} : P.I64}), i, term, y2, sum, k)

def ln_q24.while_64(_fuel_64: Nat, _cond: Bool, +m: P.I64, +k: P.I64) -> P.I64:
  match _fuel_64 _cond:
    case 0n _:
      ln_q24.while_exit_65(m, k)
    case 1n+_ False{}:
      ln_q24.while_exit_65(m, k)
    case 1n+_fuel_64 True{}:
      +m = P.I64.mul(m, {P.I64{0, 2} : P.I64})
      +k = P.I64.sub(k, {P.I64{0, 1} : P.I64})
      ln_q24.while_64(_fuel_64, P.I64.is_lt(m, ONE_Q24()), m, k)

def ln_q24.while_exit_63(+m: P.I64, +k: P.I64) -> P.I64:
  ln_q24.while_64(U32.to_nat(65536), P.I64.is_lt(m, ONE_Q24()), m, k)

def ln_q24.while_62(_fuel_62: Nat, _cond: Bool, +m: P.I64, +k: P.I64) -> P.I64:
  match _fuel_62 _cond:
    case 0n _:
      ln_q24.while_exit_63(m, k)
    case 1n+_ False{}:
      ln_q24.while_exit_63(m, k)
    case 1n+_fuel_62 True{}:
      +m = P.I64.div(m, {P.I64{0, 2} : P.I64})
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      ln_q24.while_62(_fuel_62, P.I64.is_ge(m, P.I64.mul({P.I64{0, 2} : P.I64}, ONE_Q24())), m, k)

def ln_q24.if_61(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul({P.I64{4294967295, 4294967276} : P.I64}, ONE_Q24())
    case False{}:
      +k = {P.I64{0, 0} : P.I64}
      +m = x
      ln_q24.while_62(U32.to_nat(65536), P.I64.is_ge(m, P.I64.mul({P.I64{0, 2} : P.I64}, ONE_Q24())), m, k)

def ln_q24(+x: P.I64) -> P.I64:
  ln_q24.if_61(P.I64.is_le(x, {P.I64{0, 0} : P.I64}), x)

def pow_q24.if_68(cond: Bool, +e: P.I64, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      exp_q24(mul_q24(e, ln_q24(x)))

def pow_q24(+x: P.I64, +e: P.I64) -> P.I64:
  pow_q24.if_68(P.I64.is_le(x, {P.I64{0, 0} : P.I64}), e, x)

def floor_q24.if_69(cond: Bool, +q: P.I64) -> P.I64:
  match cond:
    case True{}:
      +q = P.I64.sub(q, {P.I64{0, 1} : P.I64})
      q
    case False{}:
      q

def floor_q24(+x: P.I64) -> P.I64:
  +q = P.I64.div(x, ONE_Q24())
  floor_q24.if_69((P.I64.is_lt(x, {P.I64{0, 0} : P.I64}) && P.I64.is_ne(P.I64.mul(q, ONE_Q24()), x)), q)
