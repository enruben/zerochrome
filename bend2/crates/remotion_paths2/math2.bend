import Base
import ../../rt/prim.bend as P

def SCALE_Q16() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def HALF_Q16() -> P.I64:
  {P.I64{0, 32768} : P.I64}

def QTR_Q16() -> P.I64:
  {P.I64{0, 16384} : P.I64}

def TURN_Q16() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def OCT_Q16() -> P.I64:
  {P.I64{0, 8192} : P.I64}

def PI_QTR_RAD_Q16() -> P.I64:
  {P.I64{0, 51472} : P.I64}

def TAN_PI8_Q16() -> P.I64:
  {P.I64{0, 27146} : P.I64}

def RAD_TO_TURN_NUM() -> P.I64:
  {P.I64{0, 2670177} : P.I64}

def RAD_TO_TURN_SHIFT() -> P.I64:
  {P.I64{0, 16777216} : P.I64}

def TWO_PI_Q16() -> P.I64:
  {P.I64{0, 411775} : P.I64}

def abs_i64.if_1(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(x)
    case False{}:
      x

def abs_i64(+x: P.I64) -> P.I64:
  abs_i64.if_1(P.I64.is_lt(x, {P.I64{0, 0} : P.I64}), x)

def min_i64.if_2(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i64(+a: P.I64, +b: P.I64) -> P.I64:
  min_i64.if_2(P.I64.is_lt(a, b), a, b)

def max_i64.if_3(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def max_i64(+a: P.I64, +b: P.I64) -> P.I64:
  max_i64.if_3(P.I64.is_gt(a, b), a, b)

def clamp_q16.if_5(cond: Bool, +hi: P.I64, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      hi
    case False{}:
      x

def clamp_q16.if_4(cond: Bool, +lo: P.I64, +x: P.I64, +hi: P.I64) -> P.I64:
  match cond:
    case True{}:
      lo
    case False{}:
      clamp_q16.if_5(P.I64.is_gt(x, hi), hi, x)

def clamp_q16(+x: P.I64, +lo: P.I64, +hi: P.I64) -> P.I64:
  clamp_q16.if_4(P.I64.is_lt(x, lo), lo, x, hi)

def qmul.if_6(cond: Bool, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.add(p, {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
    case False{}:
      P.I64.neg(P.I64.div(P.I64.add(P.I64.neg(p), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64}))

def qmul(+a: P.I64, +b: P.I64) -> P.I64:
  +p = P.I64.mul(a, b)
  qmul.if_6(P.I64.is_ge(p, {P.I64{0, 0} : P.I64}), p)

def qdiv.if_9(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      {False{} : Bool}

def qdiv.if_10(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      {False{} : Bool}

def qdiv.if_8(cond: Bool, +b: P.I64) -> Bool:
  match cond:
    case True{}:
      qdiv.if_9(P.I64.is_gt(b, {P.I64{0, 0} : P.I64}))
    case False{}:
      qdiv.if_10(P.I64.is_lt(b, {P.I64{0, 0} : P.I64}))

def qdiv.if_11(cond: Bool, +q: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(q)
    case False{}:
      q

def qdiv.if_7(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +neg = qdiv.if_8(P.I64.is_lt(a, {P.I64{0, 0} : P.I64}), b)
      +an = P.I64.mul(abs_i64(a), SCALE_Q16())
      +bd = abs_i64(b)
      +q = P.I64.div(P.I64.add(an, P.I64.div(bd, {P.I64{0, 2} : P.I64})), bd)
      qdiv.if_11(neg, q)

def qdiv(+a: P.I64, +b: P.I64) -> P.I64:
  qdiv.if_7(P.I64.is_eq(b, {P.I64{0, 0} : P.I64}), a, b)

def isqrt_u64.while_exit_14(+y: P.U64, +x: P.U64, +n: P.U64) -> P.U64:
  x

def isqrt_u64.while_13(_fuel_13: Nat, _cond: Bool, +y: P.U64, +x: P.U64, +n: P.U64) -> P.U64:
  match _fuel_13 _cond:
    case 0n _:
      isqrt_u64.while_exit_14(y, x, n)
    case 1n+_ False{}:
      isqrt_u64.while_exit_14(y, x, n)
    case 1n+_fuel_13 True{}:
      +x = y
      +q = P.U64.div(n, x)
      +y = P.U64.add(P.U64.add(P.U64.div(x, {P.U64{0, 2} : P.U64}), P.U64.div(q, {P.U64{0, 2} : P.U64})), P.U64.div(P.U64.add(P.U64.mod(x, {P.U64{0, 2} : P.U64}), P.U64.mod(q, {P.U64{0, 2} : P.U64})), {P.U64{0, 2} : P.U64}))
      isqrt_u64.while_13(_fuel_13, P.U64.is_lt(y, x), y, x, n)

def isqrt_u64.if_12(cond: Bool, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +x = n
      +y = P.U64.add(P.U64.div(x, {P.U64{0, 2} : P.U64}), P.U64.mod(x, {P.U64{0, 2} : P.U64}))
      isqrt_u64.while_13(U32.to_nat(65536), P.U64.is_lt(y, x), y, x, n)

def isqrt_u64(+n: P.U64) -> P.U64:
  isqrt_u64.if_12(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n)

def qsqrt.if_15(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +n = P.U64.mul(P.I64.to_u64(x), {P.U64{0, 65536} : P.U64})
      P.I64.from_u64(isqrt_u64(n))

def qsqrt(+x: P.I64) -> P.I64:
  qsqrt.if_15(P.I64.is_le(x, {P.I64{0, 0} : P.I64}), x)

def sin_poly(+x: P.I64) -> P.I64:
  +x2 = qmul(x, x)
  +p = {P.I64{4294967295, 4294967283} : P.I64}
  +p = P.I64.add({P.I64{0, 546} : P.I64}, qmul(p, x2))
  +p = P.I64.add({P.I64{4294967295, 4294956373} : P.I64}, qmul(p, x2))
  +p = P.I64.add({P.I64{0, 65536} : P.I64}, qmul(p, x2))
  qmul(p, x)

def cos_poly(+x: P.I64) -> P.I64:
  +x2 = qmul(x, x)
  +p = {P.I64{4294967295, 4294967205} : P.I64}
  +p = P.I64.add({P.I64{0, 2731} : P.I64}, qmul(p, x2))
  +p = P.I64.add({P.I64{4294967295, 4294934528} : P.I64}, qmul(p, x2))
  +p = P.I64.add({P.I64{0, 65536} : P.I64}, qmul(p, x2))
  p

def sincos_turn.if_16(cond: Bool, +rem: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(rem, TURN_Q16())
    case False{}:
      rem

def sincos_turn.if_20(cond: Bool, +u: P.I64, +v: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{P.I64.neg(u), P.I64.neg(v)}
    case False{}:
      P.Tup2{P.I64.neg(v), u}

def sincos_turn.if_19(cond: Bool, +v: P.I64, +u: P.I64, +q: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{v, P.I64.neg(u)}
    case False{}:
      sincos_turn.if_20(P.I64.is_eq(q, {P.I64{0, 2} : P.I64}), u, v)

def sincos_turn.if_18(cond: Bool, +u: P.I64, +v: P.I64, +q: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{u, v}
    case False{}:
      sincos_turn.if_19(P.I64.is_eq(q, {P.I64{0, 1} : P.I64}), v, u, q)

def sincos_turn.if_23(cond: Bool, +u: P.I64, +v: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{P.I64.neg(u), P.I64.neg(v)}
    case False{}:
      P.Tup2{P.I64.neg(v), u}

def sincos_turn.if_22(cond: Bool, +v: P.I64, +u: P.I64, +q: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{v, P.I64.neg(u)}
    case False{}:
      sincos_turn.if_23(P.I64.is_eq(q, {P.I64{0, 2} : P.I64}), u, v)

def sincos_turn.if_21(cond: Bool, +u: P.I64, +v: P.I64, +q: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{u, v}
    case False{}:
      sincos_turn.if_22(P.I64.is_eq(q, {P.I64{0, 1} : P.I64}), v, u, q)

def sincos_turn.if_17(cond: Bool, +r: P.I64, +u: P.I64, +v: P.I64, +q: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +x = P.I64.div(P.I64.mul(r, PI_QTR_RAD_Q16()), OCT_Q16())
      +u = sin_poly(x)
      +v = cos_poly(x)
      sincos_turn.if_18(P.I64.is_eq(q, {P.I64{0, 0} : P.I64}), u, v, q)
    case False{}:
      +x = P.I64.div(P.I64.mul(P.I64.sub(QTR_Q16(), r), PI_QTR_RAD_Q16()), OCT_Q16())
      +u = cos_poly(x)
      +v = sin_poly(x)
      sincos_turn.if_21(P.I64.is_eq(q, {P.I64{0, 0} : P.I64}), u, v, q)

def sincos_turn(+angle: P.I64) -> P.Tup2<P.I64, P.I64>:
  +rem = P.I64.mod(angle, TURN_Q16())
  +a = sincos_turn.if_16(P.I64.is_lt(rem, {P.I64{0, 0} : P.I64}), rem)
  +q = P.I64.div(a, QTR_Q16())
  +r = P.I64.mod(a, QTR_Q16())
  +u = {P.I64{0, 0} : P.I64}
  +v = {P.I64{0, 0} : P.I64}
  sincos_turn.if_17(P.I64.is_le(r, OCT_Q16()), r, u, v, q)

def qsin_turn.unpack_24(tup: P.Tup2<P.I64, P.I64>) -> P.I64:
  match tup:
    case P.Tup2{+s, +_}:
      s

def qsin_turn(+angle: P.I64) -> P.I64:
  qsin_turn.unpack_24(sincos_turn(angle))

def qcos_turn.unpack_25(tup: P.Tup2<P.I64, P.I64>) -> P.I64:
  match tup:
    case P.Tup2{+_, +c}:
      c

def qcos_turn(+angle: P.I64) -> P.I64:
  qcos_turn.unpack_25(sincos_turn(angle))

def atan_small_rad(+r: P.I64) -> P.I64:
  +r2 = qmul(r, r)
  +p = {P.I64{0, 5041} : P.I64}
  +p = P.I64.add({P.I64{4294967295, 4294961338} : P.I64}, qmul(p, r2))
  +p = P.I64.add({P.I64{0, 7282} : P.I64}, qmul(p, r2))
  +p = P.I64.add({P.I64{4294967295, 4294957934} : P.I64}, qmul(p, r2))
  +p = P.I64.add({P.I64{0, 13107} : P.I64}, qmul(p, r2))
  +p = P.I64.add({P.I64{4294967295, 4294945451} : P.I64}, qmul(p, r2))
  +p = P.I64.add({P.I64{0, 65536} : P.I64}, qmul(p, r2))
  qmul(p, r)

def atan_ratio_rad.if_26(cond: Bool, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      +s = qdiv(P.I64.sub(r, SCALE_Q16()), P.I64.add(r, SCALE_Q16()))
      P.I64.add(PI_QTR_RAD_Q16(), atan_small_rad(s))
    case False{}:
      atan_small_rad(r)

def atan_ratio_rad(+r: P.I64) -> P.I64:
  atan_ratio_rad.if_26(P.I64.is_gt(r, TAN_PI8_Q16()), r)

def rad_to_turn_q16(+rad_q16: P.I64) -> P.I64:
  P.I64.div(P.I64.mul(rad_q16, RAD_TO_TURN_NUM()), RAD_TO_TURN_SHIFT())

def qatan2_turn.if_29(cond: Bool, +ay: P.I64, +ax: P.I64) -> P.I64:
  match cond:
    case True{}:
      QTR_Q16()
    case False{}:
      rad_to_turn_q16(atan_ratio_rad(qdiv(ay, ax)))

def qatan2_turn.if_30(cond: Bool, +ax: P.I64, +ay: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.sub(QTR_Q16(), rad_to_turn_q16(atan_ratio_rad(qdiv(ax, ay))))

def qatan2_turn.if_28(cond: Bool, +ax: P.I64, +ay: P.I64) -> P.I64:
  match cond:
    case True{}:
      qatan2_turn.if_29(P.I64.is_eq(ax, {P.I64{0, 0} : P.I64}), ay, ax)
    case False{}:
      qatan2_turn.if_30(P.I64.is_eq(ay, {P.I64{0, 0} : P.I64}), ax, ay)

def qatan2_turn.if_32(cond: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      P.I64.neg(a)

def qatan2_turn.if_33(cond: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(HALF_Q16(), a)
    case False{}:
      P.I64.add(P.I64.neg(HALF_Q16()), a)

def qatan2_turn.if_31(cond: Bool, +y: P.I64, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      qatan2_turn.if_32(P.I64.is_ge(y, {P.I64{0, 0} : P.I64}), a)
    case False{}:
      qatan2_turn.if_33(P.I64.is_ge(y, {P.I64{0, 0} : P.I64}), a)

def qatan2_turn.if_27(cond: Bool, +x: P.I64, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +ax = abs_i64(x)
      +ay = abs_i64(y)
      +a = qatan2_turn.if_28(P.I64.is_le(ay, ax), ax, ay)
      qatan2_turn.if_31(P.I64.is_ge(x, {P.I64{0, 0} : P.I64}), y, a)

def qatan2_turn(+y: P.I64, +x: P.I64) -> P.I64:
  qatan2_turn.if_27((P.I64.is_eq(x, {P.I64{0, 0} : P.I64}) && P.I64.is_eq(y, {P.I64{0, 0} : P.I64})), x, y)

def turn_to_rad_q16(+turns: P.I64) -> P.I64:
  P.I64.div(P.I64.mul(turns, TWO_PI_Q16()), {P.I64{0, 65536} : P.I64})

def floor_div_q16.if_34(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(x, SCALE_Q16())
    case False{}:
      P.I64.neg(P.I64.div(P.I64.sub(P.I64.add(P.I64.neg(x), SCALE_Q16()), {P.I64{0, 1} : P.I64}), SCALE_Q16()))

def floor_div_q16(+x: P.I64) -> P.I64:
  floor_div_q16.if_34(P.I64.is_ge(x, {P.I64{0, 0} : P.I64}), x)

def ceil_div_q16(+x: P.I64) -> P.I64:
  P.I64.neg(floor_div_q16(P.I64.neg(x)))
