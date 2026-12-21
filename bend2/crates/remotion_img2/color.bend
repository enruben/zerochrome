import Base
import ../../rt/prim.bend as P
import ./jmeta.bend as M_jmeta

def clamp_u8_value.if_2(cond: Bool, +v: P.I32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I32.to_u32(v)

def clamp_u8_value.if_1(cond: Bool, +v: P.I32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      clamp_u8_value.if_2(P.I32.is_ge(v, P.I32.from_u32(255)), v)

def clamp_u8_value(+v: P.I32) -> U32:
  clamp_u8_value.if_1(P.I32.is_le(v, P.I32.from_u32(0)), v)

def clamp_idx.if_4(cond: Bool, +lim: P.U64, +v: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(lim, {P.U64{0, 1} : P.U64})
    case False{}:
      v

def clamp_idx.if_3(cond: Bool, +v: P.U64, +lim: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      clamp_idx.if_4(P.U64.is_ge(v, lim), lim, v)

def clamp_idx(+v: P.U64, +lim: P.U64) -> P.U64:
  clamp_idx.if_3(P.U64.is_eq(lim, {P.U64{0, 0} : P.U64}), v, lim)

def plane_at.if_6(cond: Bool, +planes: List<&2, U32>, +idx: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(P.List.get_u32(planes, P.U64.to_u32(idx)))
    case False{}:
      P.I32.from_u32(0)

def plane_at.if_5(cond: Bool, +poff: P.U64, +yy: P.U64, +cw: P.U64, +xx: P.U64, +planes: List<&2, U32>) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      +idx = P.U64.add(P.U64.add(poff, P.U64.mul(yy, cw)), xx)
      plane_at.if_6(P.U64.is_lt(idx, P.U64.from_u32(P.List.len_u32(U32, planes))), planes, idx)

def plane_at(+planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +xx: P.U64, +yy: P.U64) -> P.I32:
  plane_at.if_5((((P.U64.is_eq(cw, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(ch, {P.U64{0, 0} : P.U64})) || P.U64.is_ge(xx, cw)) || P.U64.is_ge(yy, ch)), poff, yy, cw, xx, planes)

def classify_kind.if_10(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(3)
    case False{}:
      P.I32.from_u32(4)

def classify_kind.if_9(cond: Bool, +hmax: P.U64, +hs: P.U64, +vmax: P.U64, +vs: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(2)
    case False{}:
      classify_kind.if_10((P.U64.is_eq(hmax, P.U64.mul({P.U64{0, 2} : P.U64}, hs)) && P.U64.is_eq(vmax, P.U64.mul({P.U64{0, 2} : P.U64}, vs))))

def classify_kind.if_8(cond: Bool, +hs: P.U64, +hmax: P.U64, +vmax: P.U64, +vs: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      classify_kind.if_9((P.U64.is_eq(hs, hmax) && P.U64.is_eq(vmax, P.U64.mul({P.U64{0, 2} : P.U64}, vs))), hmax, hs, vmax, vs)

def classify_kind.if_7(cond: Bool, +hmax: P.U64, +hs: P.U64, +vs: P.U64, +vmax: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      classify_kind.if_8((P.U64.is_eq(hmax, P.U64.mul({P.U64{0, 2} : P.U64}, hs)) && P.U64.is_eq(vs, vmax)), hs, hmax, vmax, vs)

def classify_kind(+hs: P.U64, +vs: P.U64, +hmax: P.U64, +vmax: P.U64) -> P.I32:
  classify_kind.if_7((P.U64.is_eq(hs, hmax) && P.U64.is_eq(vs, vmax)), hmax, hs, vs, vmax)

def sample_h2v1.if_16(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +j: P.U64, +r: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, j, r)), plane_at(planes, poff, cw, ch, P.U64.sub(j, {P.U64{0, 1} : P.U64}), r)), P.I32.from_u32(1)), {2 : U32})
    case False{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, j, r)), plane_at(planes, poff, cw, ch, P.U64.add(j, {P.U64{0, 1} : P.U64}), r)), P.I32.from_u32(2)), {2 : U32})

def sample_h2v1.if_15(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 1} : P.U64}), r)), plane_at(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 2} : P.U64}), r)), P.I32.from_u32(1)), {2 : U32})
    case False{}:
      +j = P.U64.shr(x, {1 : U32})
      sample_h2v1.if_16(P.U64.is_eq(P.U64.and(x, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), planes, poff, cw, ch, j, r)

def sample_h2v1.if_14(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, {P.U64{0, 0} : P.U64}, r)), plane_at(planes, poff, cw, ch, {P.U64{0, 1} : P.U64}, r)), P.I32.from_u32(2)), {2 : U32})
    case False{}:
      sample_h2v1.if_15(P.U64.is_eq(x, P.U64.sub(P.U64.mul({P.U64{0, 2} : P.U64}, cw), {P.U64{0, 2} : P.U64})), planes, poff, cw, ch, r, x)

def sample_h2v1.if_13(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      plane_at(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 1} : P.U64}), r)
    case False{}:
      sample_h2v1.if_14(P.U64.is_eq(x, {P.U64{0, 1} : P.U64}), planes, poff, cw, ch, r, x)

def sample_h2v1.if_12(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      plane_at(planes, poff, cw, ch, {P.U64{0, 0} : P.U64}, r)
    case False{}:
      sample_h2v1.if_13(P.U64.is_eq(x, P.U64.sub(P.U64.mul({P.U64{0, 2} : P.U64}, cw), {P.U64{0, 1} : P.U64})), planes, poff, cw, ch, r, x)

def sample_h2v1.if_11(cond: Bool, +x: P.U64, +cw: P.U64, +planes: List<&2, U32>, +poff: P.U64, +ch: P.U64, +y: P.U64) -> P.I32:
  match cond:
    case True{}:
      +j = clamp_idx(P.U64.div(x, {P.U64{0, 2} : P.U64}), cw)
      plane_at(planes, poff, cw, ch, j, clamp_idx(y, ch))
    case False{}:
      +r = clamp_idx(y, ch)
      sample_h2v1.if_12(P.U64.is_eq(x, {P.U64{0, 0} : P.U64}), planes, poff, cw, ch, r, x)

def sample_h2v1(+planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +x: P.U64, +y: P.U64) -> P.I32:
  sample_h2v1.if_11((P.U64.is_le(cw, {P.U64{0, 2} : P.U64}) || P.U64.is_ge(x, P.U64.mul({P.U64{0, 2} : P.U64}, cw))), x, cw, planes, poff, ch, y)

def sample_h1v2.if_18(cond: Bool, +r: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(r, {P.U64{0, 1} : P.U64})
    case False{}:
      r

def sample_h1v2.if_19(cond: Bool, +r: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(r, {P.U64{0, 1} : P.U64})
    case False{}:
      r

def sample_h1v2.if_17(cond: Bool, +rb: P.U64, +r: P.U64, +bias: P.I32, +x: P.U64, +cw: P.U64, +planes: List<&2, U32>, +poff: P.U64, +ch: P.U64) -> P.I32:
  match cond:
    case True{}:
      +rb = sample_h1v2.if_18(P.U64.is_gt(r, {P.U64{0, 0} : P.U64}), r)
      +bias = P.I32.from_u32(1)
      +xx = clamp_idx(x, cw)
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, xx, r)), plane_at(planes, poff, cw, ch, xx, rb)), bias), {2 : U32})
    case False{}:
      +rb = sample_h1v2.if_19(P.U64.is_lt(P.U64.add(r, {P.U64{0, 1} : P.U64}), ch), r)
      +bias = P.I32.from_u32(2)
      +xx = clamp_idx(x, cw)
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, xx, r)), plane_at(planes, poff, cw, ch, xx, rb)), bias), {2 : U32})

def sample_h1v2(+planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +x: P.U64, +y: P.U64) -> P.I32:
  +r = clamp_idx(P.U64.shr(y, {1 : U32}), ch)
  +rb = {P.U64{0, 0} : P.U64}
  +bias = {P.I32{0} : P.I32}
  sample_h1v2.if_17(P.U64.is_eq(P.U64.and(y, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), rb, r, bias, x, cw, planes, poff, ch)

def h2v2_sum(+planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +i: P.U64, +r: P.U64, +rb: P.U64) -> P.I32:
  +ii = clamp_idx(i, cw)
  P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, ii, r)), plane_at(planes, poff, cw, ch, ii, rb))

def sample_h2v2.if_21(cond: Bool, +r: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(r, {P.U64{0, 1} : P.U64})
    case False{}:
      r

def sample_h2v2.if_27(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +j: P.U64, +r: P.U64, +rb: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, j, r, rb), P.I32.from_u32(3)), h2v2_sum(planes, poff, cw, ch, P.U64.sub(j, {P.U64{0, 1} : P.U64}), r, rb)), P.I32.from_u32(8)), {4 : U32})
    case False{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, j, r, rb), P.I32.from_u32(3)), h2v2_sum(planes, poff, cw, ch, P.U64.add(j, {P.U64{0, 1} : P.U64}), r, rb)), P.I32.from_u32(7)), {4 : U32})

def sample_h2v2.if_26(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 1} : P.U64}), r, rb), P.I32.from_u32(3)), h2v2_sum(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 2} : P.U64}), r, rb)), P.I32.from_u32(8)), {4 : U32})
    case False{}:
      +j = P.U64.shr(x, {1 : U32})
      sample_h2v2.if_27(P.U64.is_eq(P.U64.and(x, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), planes, poff, cw, ch, j, r, rb)

def sample_h2v2.if_25(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, {P.U64{0, 0} : P.U64}, r, rb), P.I32.from_u32(3)), h2v2_sum(planes, poff, cw, ch, {P.U64{0, 1} : P.U64}, r, rb)), P.I32.from_u32(7)), {4 : U32})
    case False{}:
      sample_h2v2.if_26(P.U64.is_eq(x, P.U64.sub(P.U64.mul({P.U64{0, 2} : P.U64}, cw), {P.U64{0, 2} : P.U64})), planes, poff, cw, ch, r, rb, x)

def sample_h2v2.if_24(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 1} : P.U64}), r, rb), P.I32.from_u32(4)), P.I32.from_u32(7)), {4 : U32})
    case False{}:
      sample_h2v2.if_25(P.U64.is_eq(x, {P.U64{0, 1} : P.U64}), planes, poff, cw, ch, r, rb, x)

def sample_h2v2.if_23(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, {P.U64{0, 0} : P.U64}, r, rb), P.I32.from_u32(4)), P.I32.from_u32(8)), {4 : U32})
    case False{}:
      sample_h2v2.if_24(P.U64.is_eq(x, P.U64.sub(P.U64.mul({P.U64{0, 2} : P.U64}, cw), {P.U64{0, 1} : P.U64})), planes, poff, cw, ch, r, rb, x)

def sample_h2v2.if_22(cond: Bool, +x: P.U64, +cw: P.U64, +planes: List<&2, U32>, +poff: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64) -> P.I32:
  match cond:
    case True{}:
      +j = clamp_idx(P.U64.div(x, {P.U64{0, 2} : P.U64}), cw)
      +c0 = P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, j, r)), plane_at(planes, poff, cw, ch, j, rb))
      P.I32.sar(P.I32.add(c0, P.I32.from_u32(2)), {2 : U32})
    case False{}:
      sample_h2v2.if_23(P.U64.is_eq(x, {P.U64{0, 0} : P.U64}), planes, poff, cw, ch, r, rb, x)

def sample_h2v2.if_28(cond: Bool, +r: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(r, {P.U64{0, 1} : P.U64})
    case False{}:
      r

def sample_h2v2.if_34(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +j: P.U64, +r: P.U64, +rb: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, j, r, rb), P.I32.from_u32(3)), h2v2_sum(planes, poff, cw, ch, P.U64.sub(j, {P.U64{0, 1} : P.U64}), r, rb)), P.I32.from_u32(8)), {4 : U32})
    case False{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, j, r, rb), P.I32.from_u32(3)), h2v2_sum(planes, poff, cw, ch, P.U64.add(j, {P.U64{0, 1} : P.U64}), r, rb)), P.I32.from_u32(7)), {4 : U32})

def sample_h2v2.if_33(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 1} : P.U64}), r, rb), P.I32.from_u32(3)), h2v2_sum(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 2} : P.U64}), r, rb)), P.I32.from_u32(8)), {4 : U32})
    case False{}:
      +j = P.U64.shr(x, {1 : U32})
      sample_h2v2.if_34(P.U64.is_eq(P.U64.and(x, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), planes, poff, cw, ch, j, r, rb)

def sample_h2v2.if_32(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, {P.U64{0, 0} : P.U64}, r, rb), P.I32.from_u32(3)), h2v2_sum(planes, poff, cw, ch, {P.U64{0, 1} : P.U64}, r, rb)), P.I32.from_u32(7)), {4 : U32})
    case False{}:
      sample_h2v2.if_33(P.U64.is_eq(x, P.U64.sub(P.U64.mul({P.U64{0, 2} : P.U64}, cw), {P.U64{0, 2} : P.U64})), planes, poff, cw, ch, r, rb, x)

def sample_h2v2.if_31(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, P.U64.sub(cw, {P.U64{0, 1} : P.U64}), r, rb), P.I32.from_u32(4)), P.I32.from_u32(7)), {4 : U32})
    case False{}:
      sample_h2v2.if_32(P.U64.is_eq(x, {P.U64{0, 1} : P.U64}), planes, poff, cw, ch, r, rb, x)

def sample_h2v2.if_30(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64, +x: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.sar(P.I32.add(P.I32.mul(h2v2_sum(planes, poff, cw, ch, {P.U64{0, 0} : P.U64}, r, rb), P.I32.from_u32(4)), P.I32.from_u32(8)), {4 : U32})
    case False{}:
      sample_h2v2.if_31(P.U64.is_eq(x, P.U64.sub(P.U64.mul({P.U64{0, 2} : P.U64}, cw), {P.U64{0, 1} : P.U64})), planes, poff, cw, ch, r, rb, x)

def sample_h2v2.if_29(cond: Bool, +x: P.U64, +cw: P.U64, +planes: List<&2, U32>, +poff: P.U64, +ch: P.U64, +r: P.U64, +rb: P.U64) -> P.I32:
  match cond:
    case True{}:
      +j = clamp_idx(P.U64.div(x, {P.U64{0, 2} : P.U64}), cw)
      +c0 = P.I32.add(P.I32.mul(P.I32.from_u32(3), plane_at(planes, poff, cw, ch, j, r)), plane_at(planes, poff, cw, ch, j, rb))
      P.I32.sar(P.I32.add(c0, P.I32.from_u32(2)), {2 : U32})
    case False{}:
      sample_h2v2.if_30(P.U64.is_eq(x, {P.U64{0, 0} : P.U64}), planes, poff, cw, ch, r, rb, x)

def sample_h2v2.if_20(cond: Bool, +rb: P.U64, +r: P.U64, +cw: P.U64, +x: P.U64, +planes: List<&2, U32>, +poff: P.U64, +ch: P.U64) -> P.I32:
  match cond:
    case True{}:
      +rb = sample_h2v2.if_21(P.U64.is_gt(r, {P.U64{0, 0} : P.U64}), r)
      sample_h2v2.if_22((P.U64.is_le(cw, {P.U64{0, 2} : P.U64}) || P.U64.is_ge(x, P.U64.mul({P.U64{0, 2} : P.U64}, cw))), x, cw, planes, poff, ch, r, rb)
    case False{}:
      +rb = sample_h2v2.if_28(P.U64.is_lt(P.U64.add(r, {P.U64{0, 1} : P.U64}), ch), r)
      sample_h2v2.if_29((P.U64.is_le(cw, {P.U64{0, 2} : P.U64}) || P.U64.is_ge(x, P.U64.mul({P.U64{0, 2} : P.U64}, cw))), x, cw, planes, poff, ch, r, rb)

def sample_h2v2(+planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +x: P.U64, +y: P.U64) -> P.I32:
  +r = clamp_idx(P.U64.shr(y, {1 : U32}), ch)
  +rb = {P.U64{0, 0} : P.U64}
  sample_h2v2.if_20(P.U64.is_eq(P.U64.and(y, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), rb, r, cw, x, planes, poff, ch)

def sample_plane.if_39(cond: Bool, +x: P.U64, +hs: P.U64, +hmax: P.U64, +cw: P.U64, +y: P.U64, +vs: P.U64, +vmax: P.U64, +ch: P.U64, +planes: List<&2, U32>, +poff: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      +sx = clamp_idx(P.U64.div(P.U64.mul(x, hs), hmax), cw)
      +sy = clamp_idx(P.U64.div(P.U64.mul(y, vs), vmax), ch)
      plane_at(planes, poff, cw, ch, sx, sy)

def sample_plane.if_38(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +x: P.U64, +y: P.U64, +hmax: P.U64, +vmax: P.U64, +hs: P.U64, +vs: P.U64) -> P.I32:
  match cond:
    case True{}:
      sample_h2v2(planes, poff, cw, ch, x, y)
    case False{}:
      sample_plane.if_39((P.U64.is_eq(hmax, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(vmax, {P.U64{0, 0} : P.U64})), x, hs, hmax, cw, y, vs, vmax, ch, planes, poff)

def sample_plane.if_37(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +x: P.U64, +y: P.U64, +kind: P.I32, +hmax: P.U64, +vmax: P.U64, +hs: P.U64, +vs: P.U64) -> P.I32:
  match cond:
    case True{}:
      sample_h1v2(planes, poff, cw, ch, x, y)
    case False{}:
      sample_plane.if_38(P.I32.is_eq(kind, P.I32.from_u32(3)), planes, poff, cw, ch, x, y, hmax, vmax, hs, vs)

def sample_plane.if_36(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +x: P.U64, +y: P.U64, +kind: P.I32, +hmax: P.U64, +vmax: P.U64, +hs: P.U64, +vs: P.U64) -> P.I32:
  match cond:
    case True{}:
      sample_h2v1(planes, poff, cw, ch, x, y)
    case False{}:
      sample_plane.if_37(P.I32.is_eq(kind, P.I32.from_u32(2)), planes, poff, cw, ch, x, y, kind, hmax, vmax, hs, vs)

def sample_plane.if_35(cond: Bool, +planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +x: P.U64, +y: P.U64, +kind: P.I32, +hmax: P.U64, +vmax: P.U64, +hs: P.U64, +vs: P.U64) -> P.I32:
  match cond:
    case True{}:
      plane_at(planes, poff, cw, ch, clamp_idx(x, cw), clamp_idx(y, ch))
    case False{}:
      sample_plane.if_36(P.I32.is_eq(kind, P.I32.from_u32(1)), planes, poff, cw, ch, x, y, kind, hmax, vmax, hs, vs)

def sample_plane(+planes: List<&2, U32>, +poff: P.U64, +cw: P.U64, +ch: P.U64, +kind: P.I32, +hs: P.U64, +vs: P.U64, +hmax: P.U64, +vmax: P.U64, +x: P.U64, +y: P.U64) -> P.I32:
  sample_plane.if_35(P.I32.is_eq(kind, P.I32.from_u32(0)), planes, poff, cw, ch, x, y, kind, hmax, vmax, hs, vs)

def sample_comp(+meta: List<&2, P.I32>, +planes: List<&2, U32>, +ci: P.U64, +x: P.U64, +y: P.U64) -> P.I32:
  +base = P.U64.mul(ci, M_jmeta.M_STRIDE())
  +hs = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_H())))))
  +vs = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_V())))))
  +hmax = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_HMAX()))))
  +vmax = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_VMAX()))))
  +cw = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_CW())))))
  +ch = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_CH())))))
  +poff = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_POFF())))))
  +kind = classify_kind(hs, vs, hmax, vmax)
  sample_plane(planes, poff, cw, ch, kind, hs, vs, hmax, vmax, x, y)

def write_px.if_40(cond: Bool, +out_rgba: List<&2, U32>, +off: P.U64, +r: U32, +g: U32, +b: U32, +a: U32) -> Unit:
  match cond:
    case True{}:
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(off)), r)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), g)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), b)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))), a)
      Unit{}
    case False{}:
      Unit{}

def write_px(+out_rgba: List<&2, U32>, +off: P.U64, +r: U32, +g: U32, +b: U32, +a: U32) -> Unit:
  write_px.if_40(P.U64.is_lt(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba))), out_rgba, off, r, g, b, a)

def climb_sample(+meta: List<&2, P.I32>, +planes: List<&2, U32>, +x: P.U64, +y: P.U64) -> U32:
  clamp_u8_value(sample_comp(meta, planes, {P.U64{0, 0} : P.U64}, x, y))

def convert_gray.while_exit_42(+y: P.U64, +h: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def convert_gray.while_exit_44(+x: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +y: P.U64, +out_rgba: List<&2, U32>, +h: P.U64, +_fuel_41: Nat) -> Unit:
  +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
  convert_gray.while_41(_fuel_41, P.U64.is_lt(y, h), y, h, w, meta, planes, out_rgba)

def convert_gray.while_43(_fuel_43: Nat, _cond: Bool, +x: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +y: P.U64, +out_rgba: List<&2, U32>, +h: P.U64, +_fuel_41: Nat) -> Unit:
  match _fuel_43 _cond:
    case 0n _:
      convert_gray.while_exit_44(x, w, meta, planes, y, out_rgba, h, _fuel_41)
    case 1n+_ False{}:
      convert_gray.while_exit_44(x, w, meta, planes, y, out_rgba, h, _fuel_41)
    case 1n+_fuel_43 True{}:
      +g = climb_sample(meta, planes, x, y)
      _ = write_px(out_rgba, P.U64.mul(P.U64.add(P.U64.mul(y, w), x), {P.U64{0, 4} : P.U64}), g, g, g, {255 : U32})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      convert_gray.while_43(_fuel_43, P.U64.is_lt(x, w), x, w, meta, planes, y, out_rgba, h, _fuel_41)

@unsafe def convert_gray.while_41(_fuel_41: Nat, _cond: Bool, +y: P.U64, +h: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Unit:
  match _fuel_41 _cond:
    case 0n _:
      convert_gray.while_exit_42(y, h, w, meta, planes, out_rgba)
    case 1n+_ False{}:
      convert_gray.while_exit_42(y, h, w, meta, planes, out_rgba)
    case 1n+_fuel_41 True{}:
      +x = {P.U64{0, 0} : P.U64}
      convert_gray.while_43(U32.to_nat(65536), P.U64.is_lt(x, w), x, w, meta, planes, y, out_rgba, h, _fuel_41)

def convert_gray(+meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +w: P.U64, +h: P.U64) -> Unit:
  +y = {P.U64{0, 0} : P.U64}
  convert_gray.while_41(U32.to_nat(65536), P.U64.is_lt(y, h), y, h, w, meta, planes, out_rgba)

def ycbcr_pixel(+yv: P.I32, +cbv: P.I32, +crv: P.I32) -> P.Tup3<U32, U32, U32>:
  +cb = P.I32.sub(cbv, P.I32.from_u32(128))
  +cr = P.I32.sub(crv, P.I32.from_u32(128))
  +r = P.I32.add(yv, P.I32.sar(P.I32.add(P.I32.mul(P.I32.from_u32(91881), cr), P.I32.from_u32(32768)), {16 : U32}))
  +g = P.I32.add(yv, P.I32.sar(P.I32.add(P.I32.sub(P.I32.mul(P.I32.neg(P.I32.from_u32(22553)), cb), P.I32.mul(P.I32.from_u32(46801), cr)), P.I32.from_u32(32768)), {16 : U32}))
  +b = P.I32.add(yv, P.I32.sar(P.I32.add(P.I32.mul(P.I32.from_u32(116130), cb), P.I32.from_u32(32768)), {16 : U32}))
  P.Tup3{clamp_u8_value(r), clamp_u8_value(g), clamp_u8_value(b)}

def convert_ycbcr.while_exit_46(+y: P.U64, +h: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def convert_ycbcr.while_exit_48(+x: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +y: P.U64, +out_rgba: List<&2, U32>, +h: P.U64, +_fuel_45: Nat) -> Unit:
  +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
  convert_ycbcr.while_45(_fuel_45, P.U64.is_lt(y, h), y, h, w, meta, planes, out_rgba)

@unsafe def convert_ycbcr.unpack_49(tup: P.Tup3<U32, U32, U32>, +out_rgba: List<&2, U32>, +y: P.U64, +w: P.U64, +x: P.U64, +_fuel_47: Nat, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +h: P.U64, +_fuel_45: Nat) -> Unit:
  match tup:
    case P.Tup3{+r, +g, +b}:
      _ = write_px(out_rgba, P.U64.mul(P.U64.add(P.U64.mul(y, w), x), {P.U64{0, 4} : P.U64}), r, g, b, {255 : U32})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      convert_ycbcr.while_47(_fuel_47, P.U64.is_lt(x, w), x, w, meta, planes, y, out_rgba, h, _fuel_45)

@unsafe def convert_ycbcr.while_47(_fuel_47: Nat, _cond: Bool, +x: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +y: P.U64, +out_rgba: List<&2, U32>, +h: P.U64, +_fuel_45: Nat) -> Unit:
  match _fuel_47 _cond:
    case 0n _:
      convert_ycbcr.while_exit_48(x, w, meta, planes, y, out_rgba, h, _fuel_45)
    case 1n+_ False{}:
      convert_ycbcr.while_exit_48(x, w, meta, planes, y, out_rgba, h, _fuel_45)
    case 1n+_fuel_47 True{}:
      +yv = sample_comp(meta, planes, {P.U64{0, 0} : P.U64}, x, y)
      +cbv = sample_comp(meta, planes, {P.U64{0, 1} : P.U64}, x, y)
      +crv = sample_comp(meta, planes, {P.U64{0, 2} : P.U64}, x, y)
      convert_ycbcr.unpack_49(ycbcr_pixel(yv, cbv, crv), out_rgba, y, w, x, _fuel_47, meta, planes, h, _fuel_45)

@unsafe def convert_ycbcr.while_45(_fuel_45: Nat, _cond: Bool, +y: P.U64, +h: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Unit:
  match _fuel_45 _cond:
    case 0n _:
      convert_ycbcr.while_exit_46(y, h, w, meta, planes, out_rgba)
    case 1n+_ False{}:
      convert_ycbcr.while_exit_46(y, h, w, meta, planes, out_rgba)
    case 1n+_fuel_45 True{}:
      +x = {P.U64{0, 0} : P.U64}
      convert_ycbcr.while_47(U32.to_nat(65536), P.U64.is_lt(x, w), x, w, meta, planes, y, out_rgba, h, _fuel_45)

def convert_ycbcr(+meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +w: P.U64, +h: P.U64) -> Unit:
  +y = {P.U64{0, 0} : P.U64}
  convert_ycbcr.while_45(U32.to_nat(65536), P.U64.is_lt(y, h), y, h, w, meta, planes, out_rgba)

def cmyk_to_rgb.unpack_51(tup: P.Tup3<U32, U32, U32>, +c: P.I32, +m: P.I32, +ych: P.I32, +kv: P.I32) -> P.Tup3<U32, U32, U32>:
  match tup:
    case P.Tup3{+rr, +gg, +bb}:
      +c = P.I32.sub(P.I32.from_u32(255), P.I32.from_u32(rr))
      +m = P.I32.sub(P.I32.from_u32(255), P.I32.from_u32(gg))
      +ych = P.I32.sub(P.I32.from_u32(255), P.I32.from_u32(bb))
      +r = P.I32.div(P.I32.add(P.I32.mul(c, kv), P.I32.from_u32(127)), P.I32.from_u32(255))
      +g = P.I32.div(P.I32.add(P.I32.mul(m, kv), P.I32.from_u32(127)), P.I32.from_u32(255))
      +b = P.I32.div(P.I32.add(P.I32.mul(ych, kv), P.I32.from_u32(127)), P.I32.from_u32(255))
      P.Tup3{clamp_u8_value(r), clamp_u8_value(g), clamp_u8_value(b)}

def cmyk_to_rgb.if_50(cond: Bool, +cv: P.I32, +mv: P.I32, +yv: P.I32, +c: P.I32, +m: P.I32, +ych: P.I32, +kv: P.I32) -> P.Tup3<U32, U32, U32>:
  match cond:
    case True{}:
      cmyk_to_rgb.unpack_51(ycbcr_pixel(cv, mv, yv), c, m, ych, kv)
    case False{}:
      +r = P.I32.div(P.I32.add(P.I32.mul(c, kv), P.I32.from_u32(127)), P.I32.from_u32(255))
      +g = P.I32.div(P.I32.add(P.I32.mul(m, kv), P.I32.from_u32(127)), P.I32.from_u32(255))
      +b = P.I32.div(P.I32.add(P.I32.mul(ych, kv), P.I32.from_u32(127)), P.I32.from_u32(255))
      P.Tup3{clamp_u8_value(r), clamp_u8_value(g), clamp_u8_value(b)}

def cmyk_to_rgb(+cv: P.I32, +mv: P.I32, +yv: P.I32, +kv: P.I32, +adobe: P.I32) -> P.Tup3<U32, U32, U32>:
  +c = cv
  +m = mv
  +ych = yv
  cmyk_to_rgb.if_50(P.I32.is_eq(adobe, P.I32.from_u32(2)), cv, mv, yv, c, m, ych, kv)

def convert_cmyk.while_exit_53(+y: P.U64, +h: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +adobe: P.I32, +out_rgba: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def convert_cmyk.while_exit_55(+x: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +y: P.U64, +adobe: P.I32, +out_rgba: List<&2, U32>, +h: P.U64, +_fuel_52: Nat) -> Unit:
  +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
  convert_cmyk.while_52(_fuel_52, P.U64.is_lt(y, h), y, h, w, meta, planes, adobe, out_rgba)

@unsafe def convert_cmyk.unpack_56(tup: P.Tup3<U32, U32, U32>, +out_rgba: List<&2, U32>, +y: P.U64, +w: P.U64, +x: P.U64, +_fuel_54: Nat, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +adobe: P.I32, +h: P.U64, +_fuel_52: Nat) -> Unit:
  match tup:
    case P.Tup3{+r, +g, +bl}:
      _ = write_px(out_rgba, P.U64.mul(P.U64.add(P.U64.mul(y, w), x), {P.U64{0, 4} : P.U64}), r, g, bl, {255 : U32})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      convert_cmyk.while_54(_fuel_54, P.U64.is_lt(x, w), x, w, meta, planes, y, adobe, out_rgba, h, _fuel_52)

@unsafe def convert_cmyk.while_54(_fuel_54: Nat, _cond: Bool, +x: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +y: P.U64, +adobe: P.I32, +out_rgba: List<&2, U32>, +h: P.U64, +_fuel_52: Nat) -> Unit:
  match _fuel_54 _cond:
    case 0n _:
      convert_cmyk.while_exit_55(x, w, meta, planes, y, adobe, out_rgba, h, _fuel_52)
    case 1n+_ False{}:
      convert_cmyk.while_exit_55(x, w, meta, planes, y, adobe, out_rgba, h, _fuel_52)
    case 1n+_fuel_54 True{}:
      +a = sample_comp(meta, planes, {P.U64{0, 0} : P.U64}, x, y)
      +b = sample_comp(meta, planes, {P.U64{0, 1} : P.U64}, x, y)
      +c = sample_comp(meta, planes, {P.U64{0, 2} : P.U64}, x, y)
      +k = sample_comp(meta, planes, {P.U64{0, 3} : P.U64}, x, y)
      convert_cmyk.unpack_56(cmyk_to_rgb(a, b, c, k, adobe), out_rgba, y, w, x, _fuel_54, meta, planes, adobe, h, _fuel_52)

@unsafe def convert_cmyk.while_52(_fuel_52: Nat, _cond: Bool, +y: P.U64, +h: P.U64, +w: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +adobe: P.I32, +out_rgba: List<&2, U32>) -> Unit:
  match _fuel_52 _cond:
    case 0n _:
      convert_cmyk.while_exit_53(y, h, w, meta, planes, adobe, out_rgba)
    case 1n+_ False{}:
      convert_cmyk.while_exit_53(y, h, w, meta, planes, adobe, out_rgba)
    case 1n+_fuel_52 True{}:
      +x = {P.U64{0, 0} : P.U64}
      convert_cmyk.while_54(U32.to_nat(65536), P.U64.is_lt(x, w), x, w, meta, planes, y, adobe, out_rgba, h, _fuel_52)

def convert_cmyk(+meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +w: P.U64, +h: P.U64) -> Unit:
  +adobe = P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_ADOBE()))
  +y = {P.U64{0, 0} : P.U64}
  convert_cmyk.while_52(U32.to_nat(65536), P.U64.is_lt(y, h), y, h, w, meta, planes, adobe, out_rgba)

def convert_planes_rgba.if_61(cond: Bool, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +w: P.U64, +h: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = convert_cmyk(meta, planes, out_rgba, w, h)
      {True{} : Bool}
    case False{}:
      {False{} : Bool}

def convert_planes_rgba.if_60(cond: Bool, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +w: P.U64, +h: P.U64, +nf: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = convert_ycbcr(meta, planes, out_rgba, w, h)
      {True{} : Bool}
    case False{}:
      convert_planes_rgba.if_61(P.U64.is_eq(nf, {P.U64{0, 4} : P.U64}), meta, planes, out_rgba, w, h)

def convert_planes_rgba.if_59(cond: Bool, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +w: P.U64, +h: P.U64, +nf: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = convert_gray(meta, planes, out_rgba, w, h)
      {True{} : Bool}
    case False{}:
      convert_planes_rgba.if_60(P.U64.is_eq(nf, {P.U64{0, 3} : P.U64}), meta, planes, out_rgba, w, h, nf)

def convert_planes_rgba.if_58(cond: Bool, +nf: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +w: P.U64, +h: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      convert_planes_rgba.if_59(P.U64.is_eq(nf, {P.U64{0, 1} : P.U64}), meta, planes, out_rgba, w, h, nf)

def convert_planes_rgba.if_57(cond: Bool, +w: P.U64, +h: P.U64, +out_rgba: List<&2, U32>, +nf: P.U64, +meta: List<&2, P.I32>, +planes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      convert_planes_rgba.if_58(P.U64.is_gt(P.U64.mul(P.U64.mul(w, h), {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba))), nf, meta, planes, out_rgba, w, h)

def convert_planes_rgba(+meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  +w = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_W()))))
  +h = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_H()))))
  +nf = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NCOMP()))))
  convert_planes_rgba.if_57((((P.U64.is_eq(w, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(h, {P.U64{0, 0} : P.U64})) || P.U64.is_lt(nf, {P.U64{0, 1} : P.U64})) || P.U64.is_gt(nf, {P.U64{0, 4} : P.U64})), w, h, out_rgba, nf, meta, planes)
