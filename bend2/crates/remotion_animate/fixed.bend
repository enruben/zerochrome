import Base
import ../../rt/prim.bend as P

def SCALE() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def from_int(+n: P.I32) -> P.I64:
  P.I64.mul(P.I64.from_i32(n), SCALE())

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

def to_int(+x: P.I64) -> P.I32:
  +q = P.I64.div(x, SCALE())
  +clamped = clamp_i64(q, {P.I64{4294967295, 2147483648} : P.I64}, {P.I64{0, 2147483647} : P.I64})
  P.I64.to_i32(clamped)

def mul_q16(+a: P.I64, +b: P.I64) -> P.I64:
  P.I64.div(P.I64.mul(a, b), SCALE())

def div_q16.if_3(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(a, SCALE()), b)

def div_q16(+a: P.I64, +b: P.I64) -> P.I64:
  div_q16.if_3(P.I64.is_eq(b, {P.I64{0, 0} : P.I64}), a, b)

def clamp_u32.if_5(cond: Bool, +hi: U32, +x: U32) -> U32:
  match cond:
    case True{}:
      hi
    case False{}:
      x

def clamp_u32.if_4(cond: Bool, +lo: U32, +x: U32, +hi: U32) -> U32:
  match cond:
    case True{}:
      lo
    case False{}:
      clamp_u32.if_5(U32.is_gt(x, hi), hi, x)

def clamp_u32(+x: U32, +lo: U32, +hi: U32) -> U32:
  clamp_u32.if_4(U32.is_lt(x, lo), lo, x, hi)

def lerp_q16(+a: P.I64, +b: P.I64, +t: P.I64) -> P.I64:
  P.I64.add(a, mul_q16(P.I64.sub(b, a), t))
