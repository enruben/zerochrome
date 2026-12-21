import Base
import ../../rt/prim.bend as P

def mblur_clear.while_exit_2(+i: P.U64, +accum: List<&2, U32>) -> Unit:
  Unit{}

def mblur_clear.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +accum: List<&2, U32>) -> Unit:
  match _fuel_1 _cond:
    case 0n _:
      mblur_clear.while_exit_2(i, accum)
    case 1n+_ False{}:
      mblur_clear.while_exit_2(i, accum)
    case 1n+_fuel_1 True{}:
      +accum = P.List.set_at(U32, accum, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      mblur_clear.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, accum))), i, accum)

def mblur_clear(+accum: List<&2, U32>) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  mblur_clear.while_1(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, accum))), i, accum)

def mblur_accumulate.if_3(cond: Bool, +accum: List<&2, U32>, +frame_rgb: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(U32, accum))
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, frame_rgb))

def mblur_accumulate.while_exit_5(+i: P.U64, +n: P.U64, +accum: List<&2, U32>, +frame_rgb: List<&2, U32>) -> Unit:
  Unit{}

def mblur_accumulate.while_4(_fuel_4: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +accum: List<&2, U32>, +frame_rgb: List<&2, U32>) -> Unit:
  match _fuel_4 _cond:
    case 0n _:
      mblur_accumulate.while_exit_5(i, n, accum, frame_rgb)
    case 1n+_ False{}:
      mblur_accumulate.while_exit_5(i, n, accum, frame_rgb)
    case 1n+_fuel_4 True{}:
      +accum = P.List.set_at(U32, accum, U32.to_nat(P.U64.to_u32(i)), (P.List.get_u32(accum, P.U64.to_u32(i)) + P.List.get_u32(frame_rgb, P.U64.to_u32(i)) : U32))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      mblur_accumulate.while_4(_fuel_4, P.U64.is_lt(i, n), i, n, accum, frame_rgb)

def mblur_accumulate(+accum: List<&2, U32>, +frame_rgb: List<&2, U32>) -> Unit:
  +n = mblur_accumulate.if_3(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, accum)), P.U64.from_u32(P.List.len_u32(U32, frame_rgb))), accum, frame_rgb)
  +i = {P.U64{0, 0} : P.U64}
  mblur_accumulate.while_4(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, accum, frame_rgb)

def mblur_resolve.if_6(cond: Bool, +accum: List<&2, U32>, +out_rgb: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(U32, accum))
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, out_rgb))

def mblur_resolve.while_exit_9(+i: P.U64, +n: P.U64, +out_rgb: List<&2, U32>) -> Unit:
  Unit{}

def mblur_resolve.while_8(_fuel_8: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +out_rgb: List<&2, U32>) -> Unit:
  match _fuel_8 _cond:
    case 0n _:
      mblur_resolve.while_exit_9(i, n, out_rgb)
    case 1n+_ False{}:
      mblur_resolve.while_exit_9(i, n, out_rgb)
    case 1n+_fuel_8 True{}:
      +out_rgb = P.List.set_at(U32, out_rgb, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      mblur_resolve.while_8(_fuel_8, P.U64.is_lt(i, n), i, n, out_rgb)

def mblur_resolve.while_exit_11(+i: P.U64, +n: P.U64, +accum: List<&2, U32>, +samples: U32, +out_rgb: List<&2, U32>) -> Unit:
  Unit{}

def mblur_resolve.if_12(cond: Bool, +v: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      v

def mblur_resolve.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +accum: List<&2, U32>, +samples: U32, +out_rgb: List<&2, U32>) -> Unit:
  match _fuel_10 _cond:
    case 0n _:
      mblur_resolve.while_exit_11(i, n, accum, samples, out_rgb)
    case 1n+_ False{}:
      mblur_resolve.while_exit_11(i, n, accum, samples, out_rgb)
    case 1n+_fuel_10 True{}:
      +v = (P.List.get_u32(accum, P.U64.to_u32(i)) / samples : U32)
      +out_rgb = P.List.set_at(U32, out_rgb, U32.to_nat(P.U64.to_u32(i)), mblur_resolve.if_12(U32.is_gt(v, {255 : U32}), v))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      mblur_resolve.while_10(_fuel_10, P.U64.is_lt(i, n), i, n, accum, samples, out_rgb)

def mblur_resolve.if_7(cond: Bool, +n: P.U64, +out_rgb: List<&2, U32>, +accum: List<&2, U32>, +samples: U32) -> Unit:
  match cond:
    case True{}:
      +i = {P.U64{0, 0} : P.U64}
      mblur_resolve.while_8(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, out_rgb)
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      mblur_resolve.while_10(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, accum, samples, out_rgb)

def mblur_resolve(+accum: List<&2, U32>, +samples: U32, +out_rgb: List<&2, U32>) -> Unit:
  +n = mblur_resolve.if_6(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, accum)), P.U64.from_u32(P.List.len_u32(U32, out_rgb))), accum, out_rgb)
  mblur_resolve.if_7(U32.is_eq(samples, {0 : U32}), n, out_rgb, accum, samples)
