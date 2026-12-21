import Base
import ../../rt/prim.bend as P

def RAND_ADD() -> U32:
  {1831565813 : U32}

def hash_seed_bytes.while_exit_2(+i: P.U64, +seed: List<&2, U32>, +h: U32) -> U32:
  h

def hash_seed_bytes.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +seed: List<&2, U32>, +h: U32) -> U32:
  match _fuel_1 _cond:
    case 0n _:
      hash_seed_bytes.while_exit_2(i, seed, h)
    case 1n+_ False{}:
      hash_seed_bytes.while_exit_2(i, seed, h)
    case 1n+_fuel_1 True{}:
      +ch = P.List.get_u32(seed, P.U64.to_u32(i))
      +h = ((h * {31 : U32} : U32) + ch : U32)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      hash_seed_bytes.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, seed))), i, seed, h)

def hash_seed_bytes(+seed: List<&2, U32>) -> U32:
  +h = {0 : U32}
  +i = {P.U64{0, 0} : P.U64}
  hash_seed_bytes.while_1(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, seed))), i, seed, h)

def mulberry_continue(+t0: U32) -> U32:
  +t = t0
  +a = (U32.xor(t, U32.shrn(t, U32.to_nat({15 : U32}))) * U32.or(t, {1 : U32}) : U32)
  +b = U32.xor(a, (a + (U32.xor(a, U32.shrn(a, U32.to_nat({7 : U32}))) * U32.or(a, {61 : U32}) : U32) : U32))
  U32.xor(b, U32.shrn(b, U32.to_nat({14 : U32})))

def mod_u32.if_3(cond: Bool, +m: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(m, {P.I64{1, 0} : P.I64})
    case False{}:
      m

def mod_u32(+x: P.I64) -> U32:
  +m = P.I64.mod(x, {P.I64{1, 0} : P.I64})
  +p = mod_u32.if_3(P.I64.is_lt(m, {P.I64{0, 0} : P.I64}), m)
  P.I64.to_u32(p)

def random_remotion_q32(+seed: List<&2, U32>) -> U32:
  +h = hash_seed_bytes(seed)
  mulberry_continue((h + RAND_ADD() : U32))

def random_remotion_q16(+seed: List<&2, U32>) -> P.I64:
  P.I64.from_u32(U32.shrn(random_remotion_q32(seed), U32.to_nat({16 : U32})))

def round_double_i64.if_5(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(v)
    case False{}:
      v

def round_double_i64.if_12(cond: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(a)
    case False{}:
      a

def round_double_i64.if_13(cond: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(a)
    case False{}:
      a

def round_double_i64.if_11(cond: Bool, +a: P.I64, +q: P.I64, +unit: P.I64, +neg: Bool) -> P.I64:
  match cond:
    case True{}:
      +a = P.I64.mul(P.I64.add(q, {P.I64{0, 1} : P.I64}), unit)
      round_double_i64.if_12(neg, a)
    case False{}:
      +a = P.I64.mul(q, unit)
      round_double_i64.if_13(neg, a)

def round_double_i64.while_exit_10(+k: U32, +shift: U32, +unit: P.I64, +a: P.I64, +neg: Bool) -> P.I64:
  +q = P.I64.div(a, unit)
  +rem = P.I64.sub(a, P.I64.mul(q, unit))
  +half = P.I64.div(unit, {P.I64{0, 2} : P.I64})
  round_double_i64.if_11((P.I64.is_gt(rem, half) || (P.I64.is_eq(rem, half) && P.I64.is_ne(P.I64.mod(q, {P.I64{0, 2} : P.I64}), {P.I64{0, 0} : P.I64}))), a, q, unit, neg)

def round_double_i64.while_9(_fuel_9: Nat, _cond: Bool, +k: U32, +shift: U32, +unit: P.I64, +a: P.I64, +neg: Bool) -> P.I64:
  match _fuel_9 _cond:
    case 0n _:
      round_double_i64.while_exit_10(k, shift, unit, a, neg)
    case 1n+_ False{}:
      round_double_i64.while_exit_10(k, shift, unit, a, neg)
    case 1n+_fuel_9 True{}:
      +unit = P.I64.mul(unit, {P.I64{0, 2} : P.I64})
      +k = (k + {1 : U32} : U32)
      round_double_i64.while_9(_fuel_9, U32.is_lt(k, shift), k, shift, unit, a, neg)

def round_double_i64.if_14(cond: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(a)
    case False{}:
      a

def round_double_i64.if_8(cond: Bool, +bits: U32, +a: P.I64, +neg: Bool) -> P.I64:
  match cond:
    case True{}:
      +shift = (bits - {53 : U32} : U32)
      +unit = {P.I64{0, 1} : P.I64}
      +k = {0 : U32}
      round_double_i64.while_9(U32.to_nat(65536), U32.is_lt(k, shift), k, shift, unit, a, neg)
    case False{}:
      round_double_i64.if_14(neg, a)

def round_double_i64.while_exit_7(+t: P.I64, +bits: U32, +a: P.I64, +neg: Bool) -> P.I64:
  round_double_i64.if_8(U32.is_gt(bits, {53 : U32}), bits, a, neg)

def round_double_i64.while_6(_fuel_6: Nat, _cond: Bool, +t: P.I64, +bits: U32, +a: P.I64, +neg: Bool) -> P.I64:
  match _fuel_6 _cond:
    case 0n _:
      round_double_i64.while_exit_7(t, bits, a, neg)
    case 1n+_ False{}:
      round_double_i64.while_exit_7(t, bits, a, neg)
    case 1n+_fuel_6 True{}:
      +t = P.I64.div(t, {P.I64{0, 2} : P.I64})
      +bits = (bits + {1 : U32} : U32)
      round_double_i64.while_6(_fuel_6, P.I64.is_gt(t, {P.I64{0, 0} : P.I64}), t, bits, a, neg)

def round_double_i64.if_4(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +neg = P.I64.is_lt(v, {P.I64{0, 0} : P.I64})
      +a = round_double_i64.if_5(neg, v)
      +bits = {0 : U32}
      +t = a
      round_double_i64.while_6(U32.to_nat(65536), P.I64.is_gt(t, {P.I64{0, 0} : P.I64}), t, bits, a, neg)

def round_double_i64(+v: P.I64) -> P.I64:
  round_double_i64.if_4(P.I64.is_eq(v, {P.I64{0, 0} : P.I64}), v)

def random_number_int_q32.if_15(cond: Bool, +seed: P.I64) -> U32:
  match cond:
    case True{}:
      mulberry_continue((mod_u32(seed) + RAND_ADD() : U32))
    case False{}:
      +p = P.I64.mul(seed, {P.I64{2, 1410065408} : P.I64})
      +a = round_double_i64(p)
      +t = round_double_i64(P.I64.add(a, P.I64.from_u32(RAND_ADD())))
      mulberry_continue(mod_u32(t))

def random_number_int_q32(+seed: P.I64) -> U32:
  random_number_int_q32.if_15((P.I64.is_gt(seed, {P.I64{0, 900000000} : P.I64}) || P.I64.is_lt(seed, {P.I64{4294967295, 3394967296} : P.I64})), seed)

def random_number_q16_q32.if_16(cond: Bool, +seed_q16: P.I64) -> U32:
  match cond:
    case True{}:
      random_number_int_q32(P.I64.div(seed_q16, {P.I64{0, 65536} : P.I64}))
    case False{}:
      +n = P.I64.add(P.I64.mul(seed_q16, {P.I64{0, 9765625} : P.I64}), P.I64.mul(P.I64.from_u32(RAND_ADD()), {P.I64{0, 64} : P.I64}))
      +t = P.I64.div(n, {P.I64{0, 64} : P.I64})
      mulberry_continue(mod_u32(t))

def random_number_q16_q32(+seed_q16: P.I64) -> U32:
  random_number_q16_q32.if_16((P.I64.is_gt(seed_q16, {P.I64{15, 1111490560} : P.I64}) || P.I64.is_lt(seed_q16, {P.I64{4294967280, 3183476736} : P.I64})), seed_q16)

def random_number_int_q16(+seed: P.I64) -> P.I64:
  P.I64.from_u32(U32.shrn(random_number_int_q32(seed), U32.to_nat({16 : U32})))

def random_number_q16_q16(+seed_q16: P.I64) -> P.I64:
  P.I64.from_u32(U32.shrn(random_number_q16_q32(seed_q16), U32.to_nat({16 : U32})))

def prng_next(+state_in: U32) -> P.Tup2<U32, U32>:
  +state = (state_in + RAND_ADD() : U32)
  P.Tup2{state, mulberry_continue(state)}

def random_null_q16.unpack_17(tup: P.Tup2<U32, U32>) -> P.I64:
  match tup:
    case P.Tup2{+nst, +v}:
      +_unused = nst
      P.I64.from_u32(U32.shrn(v, U32.to_nat({16 : U32})))

def random_null_q16(+frame_seed: U32) -> P.I64:
  random_null_q16.unpack_17(prng_next((frame_seed + {2654435769 : U32} : U32)))

def prng_step.unpack_18(tup: P.Tup2<U32, U32>) -> U32:
  match tup:
    case P.Tup2{+nst, +v}:
      +_unused = nst
      v

def prng_step(+state_in: U32) -> U32:
  prng_step.unpack_18(prng_next(state_in))
