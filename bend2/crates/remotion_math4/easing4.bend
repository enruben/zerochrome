import Base
import ../../rt/prim.bend as P
import ./m4math.bend as M_m4math

def EASE_LINEAR() -> U32:
  {0 : U32}

def EASE_QUAD() -> U32:
  {1 : U32}

def EASE_CUBIC() -> U32:
  {2 : U32}

def EASE_SIN() -> U32:
  {3 : U32}

def EASE_CIRCLE() -> U32:
  {4 : U32}

def EASE_EXP() -> U32:
  {5 : U32}

def EASE_ELASTIC() -> U32:
  {6 : U32}

def EASE_BACK() -> U32:
  {7 : U32}

def EASE_BOUNCE() -> U32:
  {8 : U32}

def EASE_POLY() -> U32:
  {9 : U32}

def EASE_STEP0() -> U32:
  {10 : U32}

def EASE_STEP1() -> U32:
  {11 : U32}

def EASE_BEZIER_EASE() -> U32:
  {12 : U32}

def STEP10_Q24() -> P.I64:
  {P.I64{0, 1677722} : P.I64}

def MIN_SLOPE_Q24() -> P.I64:
  {P.I64{0, 16777} : P.I64}

def DEFAULT_BACK_Q24() -> P.I64:
  {P.I64{0, 28547775} : P.I64}

def EASE_BEZIER_X1_Q16() -> P.I64:
  {P.I64{0, 27525} : P.I64}

def BOUNCE_SCALE_Q24() -> P.I64:
  {P.I64{0, 126877696} : P.I64}

def BOUNCE_T1_Q24() -> P.I64:
  {P.I64{0, 6100806} : P.I64}

def BOUNCE_T2_Q24() -> P.I64:
  {P.I64{0, 12201612} : P.I64}

def BOUNCE_T3_Q24() -> P.I64:
  {P.I64{0, 15252015} : P.I64}

def BOUNCE_O1_Q24() -> P.I64:
  {P.I64{0, 9151209} : P.I64}

def BOUNCE_O2_Q24() -> P.I64:
  {P.I64{0, 13726813} : P.I64}

def BOUNCE_O3_Q24() -> P.I64:
  {P.I64{0, 16014615} : P.I64}

def BOUNCE_V1_Q24() -> P.I64:
  {P.I64{0, 12582912} : P.I64}

def BOUNCE_V2_Q24() -> P.I64:
  {P.I64{0, 15728640} : P.I64}

def BOUNCE_V3_Q24() -> P.I64:
  {P.I64{0, 16515072} : P.I64}

def bez_a(+a1: P.I64, +a2: P.I64) -> P.I64:
  P.I64.add(P.I64.sub(M_m4math.ONE_Q24(), P.I64.mul({P.I64{0, 3} : P.I64}, a2)), P.I64.mul({P.I64{0, 3} : P.I64}, a1))

def bez_b(+a1: P.I64, +a2: P.I64) -> P.I64:
  P.I64.sub(P.I64.mul({P.I64{0, 3} : P.I64}, a2), P.I64.mul({P.I64{0, 6} : P.I64}, a1))

def bez_calc(+t: P.I64, +a1: P.I64, +a2: P.I64) -> P.I64:
  +a = bez_a(a1, a2)
  +b = bez_b(a1, a2)
  +c = P.I64.mul({P.I64{0, 3} : P.I64}, a1)
  M_m4math.mul_q24(P.I64.add(M_m4math.mul_q24(P.I64.add(M_m4math.mul_q24(a, t), b), t), c), t)

def bez_slope(+t: P.I64, +a1: P.I64, +a2: P.I64) -> P.I64:
  +a = bez_a(a1, a2)
  +b = bez_b(a1, a2)
  +c = P.I64.mul({P.I64{0, 3} : P.I64}, a1)
  P.I64.add(P.I64.add(P.I64.mul({P.I64{0, 3} : P.I64}, M_m4math.mul_q24(a, M_m4math.mul_q24(t, t))), P.I64.mul({P.I64{0, 2} : P.I64}, M_m4math.mul_q24(b, t))), c)

def bez_samples.if_3(cond: Bool, +s: List<&2, P.I64>) -> List<&2, P.I64>:
  match cond:
    case True{}:
      +s = P.List.set_at(P.I64, s, U32.to_nat({10 : U32}), P.List.get_i64(s, {9 : U32}))
      s
    case False{}:
      s

def bez_samples.while_exit_2(+i: P.U64, +x1: P.I64, +x2: P.I64, +s: List<&2, P.I64>) -> List<&2, P.I64>:
  bez_samples.if_3(P.I64.is_lt(P.List.get_i64(s, {10 : U32}), P.List.get_i64(s, {9 : U32})), s)

@unsafe def bez_samples.if_5(cond: Bool, +s: List<&2, P.I64>, +i: P.U64, +_fuel_1: Nat, +x1: P.I64, +x2: P.I64, +v: P.I64) -> List<&2, P.I64>:
  match cond:
    case True{}:
      +s = P.List.set_at(P.I64, s, U32.to_nat(P.U64.to_u32(i)), P.List.get_i64(s, P.U64.to_u32(P.U64.sub(i, {P.U64{0, 1} : P.U64}))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bez_samples.while_1(_fuel_1, P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, x1, x2, s)
    case False{}:
      +s = P.List.set_at(P.I64, s, U32.to_nat(P.U64.to_u32(i)), v)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bez_samples.while_1(_fuel_1, P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, x1, x2, s)

@unsafe def bez_samples.if_6(cond: Bool, +s: List<&2, P.I64>, +i: P.U64, +_fuel_1: Nat, +x1: P.I64, +x2: P.I64, +v: P.I64) -> List<&2, P.I64>:
  match cond:
    case True{}:
      +s = P.List.set_at(P.I64, s, U32.to_nat(P.U64.to_u32(i)), P.List.get_i64(s, P.U64.to_u32(P.U64.sub(i, {P.U64{0, 1} : P.U64}))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bez_samples.while_1(_fuel_1, P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, x1, x2, s)
    case False{}:
      +s = P.List.set_at(P.I64, s, U32.to_nat(P.U64.to_u32(i)), v)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bez_samples.while_1(_fuel_1, P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, x1, x2, s)

def bez_samples.if_4(cond: Bool, +ti: P.I64, +x1: P.I64, +x2: P.I64, +s: List<&2, P.I64>, +i: P.U64, +_fuel_1: Nat) -> List<&2, P.I64>:
  match cond:
    case True{}:
      +ti = M_m4math.ONE_Q24()
      +v = bez_calc(ti, x1, x2)
      bez_samples.if_5(P.I64.is_lt(v, P.List.get_i64(s, P.U64.to_u32(P.U64.sub(i, {P.U64{0, 1} : P.U64})))), s, i, _fuel_1, x1, x2, v)
    case False{}:
      +v = bez_calc(ti, x1, x2)
      bez_samples.if_6(P.I64.is_lt(v, P.List.get_i64(s, P.U64.to_u32(P.U64.sub(i, {P.U64{0, 1} : P.U64})))), s, i, _fuel_1, x1, x2, v)

@unsafe def bez_samples.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +x1: P.I64, +x2: P.I64, +s: List<&2, P.I64>) -> List<&2, P.I64>:
  match _fuel_1 _cond:
    case 0n _:
      bez_samples.while_exit_2(i, x1, x2, s)
    case 1n+_ False{}:
      bez_samples.while_exit_2(i, x1, x2, s)
    case 1n+_fuel_1 True{}:
      +ti = P.I64.mul(P.I64.from_u64(i), STEP10_Q24())
      bez_samples.if_4(P.I64.is_gt(ti, M_m4math.ONE_Q24()), ti, x1, x2, s, i, _fuel_1)

def bez_samples(+x1: P.I64, +x2: P.I64) -> List<&2, P.I64>:
  +s = P.List.repeat(P.I64, {11 : U32}, {P.I64{0, 0} : P.I64})
  +s = P.List.set_at(P.I64, s, U32.to_nat({0 : U32}), {P.I64{0, 0} : P.I64})
  +s = P.List.set_at(P.I64, s, U32.to_nat({10 : U32}), M_m4math.ONE_Q24())
  +i = {P.U64{0, 1} : P.U64}
  bez_samples.while_1(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, x1, x2, s)

def bez_bisect.while_exit_8(+i: P.I64, +hi: P.I64, +lo: P.I64, +x1: P.I64, +x2: P.I64, +x: P.I64) -> P.I64:
  P.I64.div(P.I64.add(lo, hi), {P.I64{0, 2} : P.I64})

@unsafe def bez_bisect.if_9(cond: Bool, +lo: P.I64, +mid: P.I64, +i: P.I64, +hi: P.I64, +_fuel_7: Nat, +x1: P.I64, +x2: P.I64, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      +lo = mid
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      bez_bisect.while_7(_fuel_7, (P.I64.is_lt(i, {P.I64{0, 26} : P.I64}) && P.I64.is_gt(P.I64.sub(hi, lo), {P.I64{0, 1} : P.I64})), i, hi, lo, x1, x2, x)
    case False{}:
      +hi = mid
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      bez_bisect.while_7(_fuel_7, (P.I64.is_lt(i, {P.I64{0, 26} : P.I64}) && P.I64.is_gt(P.I64.sub(hi, lo), {P.I64{0, 1} : P.I64})), i, hi, lo, x1, x2, x)

@unsafe def bez_bisect.while_7(_fuel_7: Nat, _cond: Bool, +i: P.I64, +hi: P.I64, +lo: P.I64, +x1: P.I64, +x2: P.I64, +x: P.I64) -> P.I64:
  match _fuel_7 _cond:
    case 0n _:
      bez_bisect.while_exit_8(i, hi, lo, x1, x2, x)
    case 1n+_ False{}:
      bez_bisect.while_exit_8(i, hi, lo, x1, x2, x)
    case 1n+_fuel_7 True{}:
      +mid = P.I64.div(P.I64.add(lo, hi), {P.I64{0, 2} : P.I64})
      bez_bisect.if_9(P.I64.is_lt(bez_calc(mid, x1, x2), x), lo, mid, i, hi, _fuel_7, x1, x2, x)

def bez_bisect(+x: P.I64, +lo_in: P.I64, +hi_in: P.I64, +x1: P.I64, +x2: P.I64) -> P.I64:
  +lo = lo_in
  +hi = hi_in
  +i = {P.I64{0, 0} : P.I64}
  bez_bisect.while_7(U32.to_nat(65536), (P.I64.is_lt(i, {P.I64{0, 26} : P.I64}) && P.I64.is_gt(P.I64.sub(hi, lo), {P.I64{0, 1} : P.I64})), i, hi, lo, x1, x2, x)

def bez_newton.while_exit_11(+i: P.I64, +t: P.I64, +x1: P.I64, +x2: P.I64, +x: P.I64, +q0: P.I64, +q1: P.I64) -> P.Tup2<P.I64, Bool>:
  P.Tup2{t, {True{} : Bool}}

@unsafe def bez_newton.if_14(cond: Bool, +t: P.I64, +nt: P.I64, +i: P.I64, +_fuel_10: Nat, +x1: P.I64, +x2: P.I64, +x: P.I64, +q0: P.I64, +q1: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{t, {False{} : Bool}}
    case False{}:
      +t = nt
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      bez_newton.while_10(_fuel_10, P.I64.is_lt(i, {P.I64{0, 8} : P.I64}), i, t, x1, x2, x, q0, q1)

def bez_newton.if_13(cond: Bool, +t: P.I64, +cx: P.I64, +sl: P.I64, +q0: P.I64, +q1: P.I64, +i: P.I64, +_fuel_10: Nat, +x1: P.I64, +x2: P.I64, +x: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{t, {True{} : Bool}}
    case False{}:
      +step = M_m4math.div_q24(cx, sl)
      +nt = P.I64.sub(t, step)
      +slack = STEP10_Q24()
      bez_newton.if_14((((P.I64.is_lt(nt, P.I64.sub(q0, slack)) || P.I64.is_gt(nt, P.I64.add(q1, slack))) || P.I64.is_lt(nt, {P.I64{0, 0} : P.I64})) || P.I64.is_gt(nt, M_m4math.ONE_Q24())), t, nt, i, _fuel_10, x1, x2, x, q0, q1)

def bez_newton.if_12(cond: Bool, +t: P.I64, +x1: P.I64, +x2: P.I64, +x: P.I64, +sl: P.I64, +q0: P.I64, +q1: P.I64, +i: P.I64, +_fuel_10: Nat) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{t, {False{} : Bool}}
    case False{}:
      +cx = P.I64.sub(bez_calc(t, x1, x2), x)
      bez_newton.if_13(P.I64.is_eq(cx, {P.I64{0, 0} : P.I64}), t, cx, sl, q0, q1, i, _fuel_10, x1, x2, x)

@unsafe def bez_newton.while_10(_fuel_10: Nat, _cond: Bool, +i: P.I64, +t: P.I64, +x1: P.I64, +x2: P.I64, +x: P.I64, +q0: P.I64, +q1: P.I64) -> P.Tup2<P.I64, Bool>:
  match _fuel_10 _cond:
    case 0n _:
      bez_newton.while_exit_11(i, t, x1, x2, x, q0, q1)
    case 1n+_ False{}:
      bez_newton.while_exit_11(i, t, x1, x2, x, q0, q1)
    case 1n+_fuel_10 True{}:
      +sl = bez_slope(t, x1, x2)
      bez_newton.if_12(P.I64.is_le(sl, {P.I64{0, 0} : P.I64}), t, x1, x2, x, sl, q0, q1, i, _fuel_10)

def bez_newton(+x: P.I64, +guess: P.I64, +q0: P.I64, +q1: P.I64, +x1: P.I64, +x2: P.I64) -> P.Tup2<P.I64, Bool>:
  +t = guess
  +i = {P.I64{0, 0} : P.I64}
  bez_newton.while_10(U32.to_nat(65536), P.I64.is_lt(i, {P.I64{0, 8} : P.I64}), i, t, x1, x2, x, q0, q1)

def bez_guess_q24.if_19(cond: Bool, +t: P.I64, +s: List<&2, P.I64>, +cur: P.U64, +denom: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.div_q24(P.I64.sub(t, P.List.get_i64(s, P.U64.to_u32(cur))), denom)
    case False{}:
      {P.I64{0, 0} : P.I64}

def bez_guess_q24.if_20(cond: Bool, +t: P.I64, +s: List<&2, P.I64>, +cur: P.U64, +denom: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.div_q24(P.I64.sub(t, P.List.get_i64(s, P.U64.to_u32(cur))), denom)
    case False{}:
      {P.I64{0, 0} : P.I64}

def bez_guess_q24.if_18(cond: Bool, +q1: P.I64, +s: List<&2, P.I64>, +cur: P.U64, +t: P.I64, +q0: P.I64, +x1: P.I64, +x2: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +q1 = M_m4math.ONE_Q24()
      +denom = P.I64.sub(P.List.get_i64(s, P.U64.to_u32(P.U64.add(cur, {P.U64{0, 1} : P.U64}))), P.List.get_i64(s, P.U64.to_u32(cur)))
      +dist = bez_guess_q24.if_19(P.I64.is_gt(denom, {P.I64{0, 0} : P.I64}), t, s, cur, denom)
      +dist = M_m4math.clamp_i64(dist, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      +guess = P.I64.add(q0, M_m4math.mul_q24(dist, P.I64.sub(q1, q0)))
      +sl = bez_slope(guess, x1, x2)
      P.Tup4{q0, q1, guess, sl}
    case False{}:
      +denom = P.I64.sub(P.List.get_i64(s, P.U64.to_u32(P.U64.add(cur, {P.U64{0, 1} : P.U64}))), P.List.get_i64(s, P.U64.to_u32(cur)))
      +dist = bez_guess_q24.if_20(P.I64.is_gt(denom, {P.I64{0, 0} : P.I64}), t, s, cur, denom)
      +dist = M_m4math.clamp_i64(dist, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      +guess = P.I64.add(q0, M_m4math.mul_q24(dist, P.I64.sub(q1, q0)))
      +sl = bez_slope(guess, x1, x2)
      P.Tup4{q0, q1, guess, sl}

def bez_guess_q24.if_22(cond: Bool, +t: P.I64, +s: List<&2, P.I64>, +cur: P.U64, +denom: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.div_q24(P.I64.sub(t, P.List.get_i64(s, P.U64.to_u32(cur))), denom)
    case False{}:
      {P.I64{0, 0} : P.I64}

def bez_guess_q24.if_23(cond: Bool, +t: P.I64, +s: List<&2, P.I64>, +cur: P.U64, +denom: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.div_q24(P.I64.sub(t, P.List.get_i64(s, P.U64.to_u32(cur))), denom)
    case False{}:
      {P.I64{0, 0} : P.I64}

def bez_guess_q24.if_21(cond: Bool, +q1: P.I64, +s: List<&2, P.I64>, +cur: P.U64, +t: P.I64, +q0: P.I64, +x1: P.I64, +x2: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +q1 = M_m4math.ONE_Q24()
      +denom = P.I64.sub(P.List.get_i64(s, P.U64.to_u32(P.U64.add(cur, {P.U64{0, 1} : P.U64}))), P.List.get_i64(s, P.U64.to_u32(cur)))
      +dist = bez_guess_q24.if_22(P.I64.is_gt(denom, {P.I64{0, 0} : P.I64}), t, s, cur, denom)
      +dist = M_m4math.clamp_i64(dist, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      +guess = P.I64.add(q0, M_m4math.mul_q24(dist, P.I64.sub(q1, q0)))
      +sl = bez_slope(guess, x1, x2)
      P.Tup4{q0, q1, guess, sl}
    case False{}:
      +denom = P.I64.sub(P.List.get_i64(s, P.U64.to_u32(P.U64.add(cur, {P.U64{0, 1} : P.U64}))), P.List.get_i64(s, P.U64.to_u32(cur)))
      +dist = bez_guess_q24.if_23(P.I64.is_gt(denom, {P.I64{0, 0} : P.I64}), t, s, cur, denom)
      +dist = M_m4math.clamp_i64(dist, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      +guess = P.I64.add(q0, M_m4math.mul_q24(dist, P.I64.sub(q1, q0)))
      +sl = bez_slope(guess, x1, x2)
      P.Tup4{q0, q1, guess, sl}

def bez_guess_q24.if_17(cond: Bool, +cur: P.U64, +s: List<&2, P.I64>, +t: P.I64, +x1: P.I64, +x2: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +cur = P.U64.sub(cur, {P.U64{0, 1} : P.U64})
      +q0 = P.I64.mul(P.I64.from_u64(cur), STEP10_Q24())
      +q1 = P.I64.mul(P.I64.add(P.I64.from_u64(cur), {P.I64{0, 1} : P.I64}), STEP10_Q24())
      bez_guess_q24.if_18(P.I64.is_gt(q1, M_m4math.ONE_Q24()), q1, s, cur, t, q0, x1, x2)
    case False{}:
      +q0 = P.I64.mul(P.I64.from_u64(cur), STEP10_Q24())
      +q1 = P.I64.mul(P.I64.add(P.I64.from_u64(cur), {P.I64{0, 1} : P.I64}), STEP10_Q24())
      bez_guess_q24.if_21(P.I64.is_gt(q1, M_m4math.ONE_Q24()), q1, s, cur, t, q0, x1, x2)

def bez_guess_q24.while_exit_16(+cur: P.U64, +s: List<&2, P.I64>, +t: P.I64, +x1: P.I64, +x2: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  bez_guess_q24.if_17(P.U64.is_gt(cur, {P.U64{0, 0} : P.U64}), cur, s, t, x1, x2)

def bez_guess_q24.while_15(_fuel_15: Nat, _cond: Bool, +cur: P.U64, +s: List<&2, P.I64>, +t: P.I64, +x1: P.I64, +x2: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match _fuel_15 _cond:
    case 0n _:
      bez_guess_q24.while_exit_16(cur, s, t, x1, x2)
    case 1n+_ False{}:
      bez_guess_q24.while_exit_16(cur, s, t, x1, x2)
    case 1n+_fuel_15 True{}:
      +cur = P.U64.add(cur, {P.U64{0, 1} : P.U64})
      bez_guess_q24.while_15(_fuel_15, (P.U64.is_lt(cur, {P.U64{0, 10} : P.U64}) && P.I64.is_le(P.List.get_i64(s, P.U64.to_u32(cur)), t)), cur, s, t, x1, x2)

def bez_guess_q24(+t: P.I64, +x1: P.I64, +x2: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  +s = bez_samples(x1, x2)
  +cur = {P.U64{0, 1} : P.U64}
  bez_guess_q24.while_15(U32.to_nat(65536), (P.U64.is_lt(cur, {P.U64{0, 10} : P.U64}) && P.I64.is_le(P.List.get_i64(s, P.U64.to_u32(cur)), t)), cur, s, t, x1, x2)

def bezier_q24.if_30(cond: Bool, +tt: P.I64, +t: P.I64, +q0: P.I64, +q1: P.I64, +x1: P.I64, +x2: P.I64, +y1: P.I64, +y2: P.I64) -> P.I64:
  match cond:
    case True{}:
      +tt = bez_bisect(t, q0, q1, x1, x2)
      +tc = M_m4math.clamp_i64(tt, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      bez_calc(tc, y1, y2)
    case False{}:
      +tc = M_m4math.clamp_i64(tt, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      bez_calc(tc, y1, y2)

def bezier_q24.unpack_29(tup: P.Tup2<P.I64, Bool>, +tt: P.I64, +x1: P.I64, +x2: P.I64, +t: P.I64, +q0: P.I64, +q1: P.I64, +y1: P.I64, +y2: P.I64) -> P.I64:
  match tup:
    case P.Tup2{+nt, +ok}:
      +tt = nt
      +resid = P.I64.sub(bez_calc(tt, x1, x2), t)
      bezier_q24.if_30(((Bool.not(ok) || P.I64.is_gt(resid, {P.I64{0, 8} : P.I64})) || P.I64.is_lt(resid, {P.I64{4294967295, 4294967288} : P.I64})), tt, t, q0, q1, x1, x2, y1, y2)

def bezier_q24.if_28(cond: Bool, +t: P.I64, +guess: P.I64, +q0: P.I64, +q1: P.I64, +x1: P.I64, +x2: P.I64, +tt: P.I64, +y1: P.I64, +y2: P.I64) -> P.I64:
  match cond:
    case True{}:
      bezier_q24.unpack_29(bez_newton(t, guess, q0, q1, x1, x2), tt, x1, x2, t, q0, q1, y1, y2)
    case False{}:
      +tt = bez_bisect(t, q0, q1, x1, x2)
      +tc = M_m4math.clamp_i64(tt, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      bez_calc(tc, y1, y2)

def bezier_q24.unpack_27(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +t: P.I64, +x1: P.I64, +x2: P.I64, +y1: P.I64, +y2: P.I64) -> P.I64:
  match tup:
    case P.Tup4{+q0, +q1, +guess, +sl}:
      +tt = guess
      bezier_q24.if_28(P.I64.is_ge(sl, MIN_SLOPE_Q24()), t, guess, q0, q1, x1, x2, tt, y1, y2)

def bezier_q24.if_26(cond: Bool, +t_in: P.I64, +x1: P.I64, +x2: P.I64, +y1: P.I64, +y2: P.I64) -> P.I64:
  match cond:
    case True{}:
      t_in
    case False{}:
      +t = t_in
      bezier_q24.unpack_27(bez_guess_q24(t, x1, x2), t, x1, x2, y1, y2)

def bezier_q24.if_25(cond: Bool, +x1_in: P.I64, +x2_in: P.I64, +y1: P.I64, +y2: P.I64, +t_in: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.ONE_Q24()
    case False{}:
      +x1 = M_m4math.clamp_i64(x1_in, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      +x2 = M_m4math.clamp_i64(x2_in, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      bezier_q24.if_26((P.I64.is_eq(x1, y1) && P.I64.is_eq(x2, y2)), t_in, x1, x2, y1, y2)

def bezier_q24.if_24(cond: Bool, +t_in: P.I64, +x1_in: P.I64, +x2_in: P.I64, +y1: P.I64, +y2: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      bezier_q24.if_25(P.I64.is_ge(t_in, M_m4math.ONE_Q24()), x1_in, x2_in, y1, y2, t_in)

def bezier_q24(+t_in: P.I64, +x1_in: P.I64, +y1: P.I64, +x2_in: P.I64, +y2: P.I64) -> P.I64:
  bezier_q24.if_24(P.I64.is_le(t_in, {P.I64{0, 0} : P.I64}), t_in, x1_in, x2_in, y1, y2)

def bezier_q16(+t_q16: P.I64, +x1_q16: P.I64, +y1_q16: P.I64, +x2_q16: P.I64, +y2_q16: P.I64) -> P.I64:
  +r = bezier_q24(M_m4math.q16_to_q24(t_q16), M_m4math.q16_to_q24(x1_q16), M_m4math.q16_to_q24(y1_q16), M_m4math.q16_to_q24(x2_q16), M_m4math.q16_to_q24(y2_q16))
  M_m4math.q24_to_q16(r)

def ease_quad(+t: P.I64) -> P.I64:
  M_m4math.mul_q24(t, t)

def ease_cubic(+t: P.I64) -> P.I64:
  M_m4math.mul_q24(M_m4math.mul_q24(t, t), t)

def ease_sin.unpack_31(tup: P.Tup2<P.I64, P.I64>) -> P.I64:
  match tup:
    case P.Tup2{+s_unused, +c}:
      +_u = s_unused
      P.I64.sub(M_m4math.ONE_Q24(), c)

def ease_sin(+t: P.I64) -> P.I64:
  +ang = M_m4math.mul_q24(t, M_m4math.HALF_PI_Q24())
  ease_sin.unpack_31(M_m4math.sin_cos_q24(ang))

def ease_circle(+t_in: P.I64) -> P.I64:
  +u = M_m4math.clamp_i64(t_in, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
  +inside = P.I64.sub(M_m4math.ONE_Q24(), M_m4math.mul_q24(u, u))
  P.I64.sub(M_m4math.ONE_Q24(), M_m4math.sqrt_q24(inside))

def ease_exp(+t: P.I64) -> P.I64:
  +e = P.I64.mul({P.I64{0, 10} : P.I64}, P.I64.sub(t, M_m4math.ONE_Q24()))
  M_m4math.exp_q24(M_m4math.mul_q24(e, {P.I64{0, 11629080} : P.I64}))

def ease_elastic.if_32(cond: Bool, +param_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.ONE_Q24()
    case False{}:
      M_m4math.q16_to_q24(param_q16)

def ease_elastic.unpack_34(tup: P.Tup2<P.I64, P.I64>, +sin_a: P.I64, +c1: P.I64) -> P.I64:
  match tup:
    case P.Tup2{+sin_b, +c2}:
      +_ua = sin_a
      +_ub = sin_b
      +c3 = M_m4math.mul_q24(M_m4math.mul_q24(c1, c1), c1)
      P.I64.sub(M_m4math.ONE_Q24(), M_m4math.mul_q24(c3, c2))

def ease_elastic.unpack_33(tup: P.Tup2<P.I64, P.I64>, +t: P.I64, +p: P.I64) -> P.I64:
  match tup:
    case P.Tup2{+sin_a, +c1}:
      ease_elastic.unpack_34(M_m4math.sin_cos_q24(M_m4math.mul_q24(t, p)), sin_a, c1)

def ease_elastic(+t: P.I64, +param_q16: P.I64) -> P.I64:
  +b = ease_elastic.if_32(P.I64.is_eq(param_q16, {P.I64{0, 0} : P.I64}), param_q16)
  +p = M_m4math.mul_q24(b, M_m4math.PI_Q24())
  +ang = M_m4math.mul_q24(t, M_m4math.HALF_PI_Q24())
  ease_elastic.unpack_33(M_m4math.sin_cos_q24(ang), t, p)

def ease_back.if_35(cond: Bool, +param_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      DEFAULT_BACK_Q24()
    case False{}:
      M_m4math.q16_to_q24(param_q16)

def ease_back(+t: P.I64, +param_q16: P.I64) -> P.I64:
  +s = ease_back.if_35(P.I64.is_eq(param_q16, {P.I64{0, 0} : P.I64}), param_q16)
  +t2 = M_m4math.mul_q24(t, t)
  +inner = P.I64.sub(M_m4math.mul_q24(P.I64.add(s, M_m4math.ONE_Q24()), t), s)
  M_m4math.mul_q24(t2, inner)

def ease_bounce.if_38(cond: Bool, +u: P.I64) -> P.I64:
  match cond:
    case True{}:
      +d = P.I64.sub(u, BOUNCE_O2_Q24())
      P.I64.add(M_m4math.mul_q24(BOUNCE_SCALE_Q24(), M_m4math.mul_q24(d, d)), BOUNCE_V2_Q24())
    case False{}:
      +d = P.I64.sub(u, BOUNCE_O3_Q24())
      P.I64.add(M_m4math.mul_q24(BOUNCE_SCALE_Q24(), M_m4math.mul_q24(d, d)), BOUNCE_V3_Q24())

def ease_bounce.if_37(cond: Bool, +u: P.I64) -> P.I64:
  match cond:
    case True{}:
      +d = P.I64.sub(u, BOUNCE_O1_Q24())
      P.I64.add(M_m4math.mul_q24(BOUNCE_SCALE_Q24(), M_m4math.mul_q24(d, d)), BOUNCE_V1_Q24())
    case False{}:
      ease_bounce.if_38(P.I64.is_lt(u, BOUNCE_T3_Q24()), u)

def ease_bounce.if_36(cond: Bool, +u: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.mul_q24(BOUNCE_SCALE_Q24(), M_m4math.mul_q24(u, u))
    case False{}:
      ease_bounce.if_37(P.I64.is_lt(u, BOUNCE_T2_Q24()), u)

def ease_bounce(+t_in: P.I64) -> P.I64:
  +u = M_m4math.clamp_i64(t_in, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
  ease_bounce.if_36(P.I64.is_lt(u, BOUNCE_T1_Q24()), u)

def ease_poly.while_exit_41(+i: P.I64, +n_in: P.I64, +acc: P.I64, +t: P.I64) -> P.I64:
  acc

def ease_poly.while_40(_fuel_40: Nat, _cond: Bool, +i: P.I64, +n_in: P.I64, +acc: P.I64, +t: P.I64) -> P.I64:
  match _fuel_40 _cond:
    case 0n _:
      ease_poly.while_exit_41(i, n_in, acc, t)
    case 1n+_ False{}:
      ease_poly.while_exit_41(i, n_in, acc, t)
    case 1n+_fuel_40 True{}:
      +acc = M_m4math.mul_q24(acc, t)
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      ease_poly.while_40(_fuel_40, (P.I64.is_lt(i, n_in) && P.I64.is_lt(i, {P.I64{0, 64} : P.I64})), i, n_in, acc, t)

def ease_poly.if_39(cond: Bool, +n_in: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +acc = M_m4math.ONE_Q24()
      +i = {P.I64{0, 0} : P.I64}
      ease_poly.while_40(U32.to_nat(65536), (P.I64.is_lt(i, n_in) && P.I64.is_lt(i, {P.I64{0, 64} : P.I64})), i, n_in, acc, t)

def ease_poly(+t: P.I64, +n_in: P.I64) -> P.I64:
  ease_poly.if_39(P.I64.is_lt(n_in, {P.I64{0, 0} : P.I64}), n_in, t)

def ease_engine_q24.if_43(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      M_m4math.ONE_Q24()
    case False{}:
      {P.I64{0, 0} : P.I64}

def ease_engine_q24.if_44(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      M_m4math.ONE_Q24()
    case False{}:
      {P.I64{0, 0} : P.I64}

def ease_engine_q24.match_42(+scrut: U32, +t: P.I64, +param: P.I64) -> P.I64:
  match scrut:
    case _:
      t
    case _:
      ease_quad(t)
    case _:
      ease_cubic(t)
    case _:
      ease_sin(t)
    case _:
      ease_circle(t)
    case _:
      ease_exp(t)
    case _:
      ease_elastic(t, param)
    case _:
      ease_back(t, param)
    case _:
      ease_bounce(t)
    case _:
      ease_poly(t, param)
    case _:
      ease_engine_q24.if_43(P.I64.is_gt(t, {P.I64{0, 0} : P.I64}))
    case _:
      ease_engine_q24.if_44(P.I64.is_ge(t, M_m4math.ONE_Q24()))
    case _:
      bezier_q24(t, {P.I64{0, 7046431} : P.I64}, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24(), M_m4math.ONE_Q24())

def ease_engine_q24(+kind: U32, +t: P.I64, +param: P.I64) -> P.I64:
  ease_engine_q24.match_42(kind, t, param)

def ease_remotion(+kind: U32, +t_q16: P.I64, +param: P.I64) -> P.I64:
  +r = ease_engine_q24(kind, M_m4math.q16_to_q24(t_q16), param)
  M_m4math.q24_to_q16(r)

def ease_in(+kind: U32, +t_q16: P.I64, +param: P.I64) -> P.I64:
  ease_remotion(kind, t_q16, param)

def ease_out(+kind: U32, +t_q16: P.I64, +param: P.I64) -> P.I64:
  P.I64.sub(M_m4math.SCALE_Q16(), ease_remotion(kind, P.I64.sub(M_m4math.SCALE_Q16(), t_q16), param))

def ease_in_out.if_45(cond: Bool, +kind: U32, +t_q16: P.I64, +param: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(ease_remotion(kind, P.I64.mul(t_q16, {P.I64{0, 2} : P.I64}), param), {P.I64{0, 2} : P.I64})
    case False{}:
      P.I64.sub(M_m4math.SCALE_Q16(), P.I64.div(ease_remotion(kind, P.I64.mul(P.I64.sub(M_m4math.SCALE_Q16(), t_q16), {P.I64{0, 2} : P.I64}), param), {P.I64{0, 2} : P.I64}))

def ease_in_out(+kind: U32, +t_q16: P.I64, +param: P.I64) -> P.I64:
  ease_in_out.if_45(P.I64.is_lt(t_q16, P.I64.div(M_m4math.SCALE_Q16(), {P.I64{0, 2} : P.I64})), kind, t_q16, param)

def ease_combinator.if_47(cond: Bool, +kind: U32, +t_q16: P.I64, +param: P.I64) -> P.I64:
  match cond:
    case True{}:
      ease_out(kind, t_q16, param)
    case False{}:
      ease_in_out(kind, t_q16, param)

def ease_combinator.if_46(cond: Bool, +kind: U32, +t_q16: P.I64, +param: P.I64, +comb: U32) -> P.I64:
  match cond:
    case True{}:
      ease_in(kind, t_q16, param)
    case False{}:
      ease_combinator.if_47(U32.is_eq(comb, {1 : U32}), kind, t_q16, param)

def ease_combinator(+comb: U32, +kind: U32, +t_q16: P.I64, +param: P.I64) -> P.I64:
  ease_combinator.if_46(U32.is_eq(comb, {0 : U32}), kind, t_q16, param, comb)
