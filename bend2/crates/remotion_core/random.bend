import Base
import ../../rt/prim.bend as P

def random_u32(+seed: U32) -> U32:
  +z = (seed + {2654435769 : U32} : U32)
  +z = (U32.xor(z, U32.shrn(z, U32.to_nat({16 : U32}))) * {2246822507 : U32} : U32)
  +z = (U32.xor(z, U32.shrn(z, U32.to_nat({13 : U32}))) * {3266489909 : U32} : U32)
  U32.xor(z, U32.shrn(z, U32.to_nat({16 : U32})))

def random_q16(+seed: U32) -> U32:
  U32.and(random_u32(seed), {65535 : U32})

def random_range.if_1(cond: Bool, +lo: P.I32, +hi: P.I32, +seed: U32) -> P.I32:
  match cond:
    case True{}:
      lo
    case False{}:
      +span = P.U64.add(P.I64.to_u64(P.I64.sub(P.I64.from_i32(hi), P.I64.from_i32(lo))), {P.U64{0, 1} : P.U64})
      +offset = P.U64.mod(P.U64.from_u32(random_u32(seed)), span)
      +res = P.I64.add(P.I64.from_i32(lo), P.I64.from_u64(offset))
      P.I64.to_i32(res)

def random_range(+seed: U32, +lo: P.I32, +hi: P.I32) -> P.I32:
  random_range.if_1(P.I32.is_gt(lo, hi), lo, hi, seed)
