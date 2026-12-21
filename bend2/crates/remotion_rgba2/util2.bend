import Base
import ../../rt/prim.bend as P

def Q16_ONE() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def clamp_q16.if_2(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 65536} : P.I64}
    case False{}:
      v

def clamp_q16.if_1(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      clamp_q16.if_2(P.I64.is_ge(v, {P.I64{0, 65536} : P.I64}), v)

def clamp_q16(+v: P.I64) -> P.I64:
  clamp_q16.if_1(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def clamp_u8_i64.if_4(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(v)

def clamp_u8_i64.if_3(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      clamp_u8_i64.if_4(P.I64.is_ge(v, {P.I64{0, 255} : P.I64}), v)

def clamp_u8_i64(+v: P.I64) -> U32:
  clamp_u8_i64.if_3(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def min_i64.if_5(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i64(+a: P.I64, +b: P.I64) -> P.I64:
  min_i64.if_5(P.I64.is_lt(a, b), a, b)

def max_i64.if_6(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def max_i64(+a: P.I64, +b: P.I64) -> P.I64:
  max_i64.if_6(P.I64.is_gt(a, b), a, b)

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
