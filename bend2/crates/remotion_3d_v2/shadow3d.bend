import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ./math3d_v2.bend as M_math3d_v2

def SHADOW_Z_FAR() -> P.I32:
  P.I32.from_u32(1073741823)

def shadow_zbuf_clear.while_exit_2(+i: P.U64, +zbuf: List<&2, P.I32>) -> Unit:
  Unit{}

def shadow_zbuf_clear.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +zbuf: List<&2, P.I32>) -> Unit:
  match _fuel_1 _cond:
    case 0n _:
      shadow_zbuf_clear.while_exit_2(i, zbuf)
    case 1n+_ False{}:
      shadow_zbuf_clear.while_exit_2(i, zbuf)
    case 1n+_fuel_1 True{}:
      +zbuf = P.List.set_at(P.I32, zbuf, U32.to_nat(P.U64.to_u32(i)), SHADOW_Z_FAR())
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      shadow_zbuf_clear.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, zbuf))), i, zbuf)

def shadow_zbuf_clear(+zbuf: List<&2, P.I32>) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  shadow_zbuf_clear.while_1(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, zbuf))), i, zbuf)

def shadow_tap.if_4(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      {P.I64{0, 0} : P.I64}

def shadow_tap.if_3(cond: Bool, +cmp_depth: P.I64, +zbuf: List<&2, P.I32>, +idx: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      shadow_tap.if_4(P.I64.is_le(cmp_depth, P.I64.from_i32(P.List.get_i32(zbuf, P.U64.to_u32(idx)))))

def shadow_tap(+zbuf: List<&2, P.I32>, +sm_w: P.I64, +sm_h: P.I64, +tx: P.I64, +ty: P.I64, +cmp_depth: P.I64) -> P.I64:
  +cx = C_remotion_animate_fixed.clamp_i64(tx, {P.I64{0, 0} : P.I64}, P.I64.sub(sm_w, {P.I64{0, 1} : P.I64}))
  +cy = C_remotion_animate_fixed.clamp_i64(ty, {P.I64{0, 0} : P.I64}, P.I64.sub(sm_h, {P.I64{0, 1} : P.I64}))
  +idx = P.I64.to_u64(P.I64.add(P.I64.mul(cy, sm_w), cx))
  shadow_tap.if_3(P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I32, zbuf))), cmp_depth, zbuf, idx)

def sample_shadow.if_8(cond: Bool, +ndcx: P.I64, +sw: P.I64, +ndcy: P.I64, +sh: P.I64, +ndcz: P.I64, +bias: P.I64, +zbuf: List<&2, P.I32>) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.SCALE()
    case False{}:
      +sx = P.I64.div(P.I64.mul(P.I64.add(ndcx, C_remotion_animate_fixed.SCALE()), sw), {P.I64{0, 2} : P.I64})
      +sy = P.I64.div(P.I64.mul(P.I64.sub(C_remotion_animate_fixed.SCALE(), ndcy), sh), {P.I64{0, 2} : P.I64})
      +fx = P.I64.sub(sx, P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +fy = P.I64.sub(sy, P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +tx0 = P.I64.sar(fx, {16 : U32})
      +ty0 = P.I64.sar(fy, {16 : U32})
      +depth = P.I64.div(P.I64.add(ndcz, C_remotion_animate_fixed.SCALE()), {P.I64{0, 2} : P.I64})
      +cmp_q = P.I64.sub(depth, bias)
      +lit = P.I64.add(P.I64.add(P.I64.add(shadow_tap(zbuf, sw, sh, tx0, ty0, cmp_q), shadow_tap(zbuf, sw, sh, P.I64.add(tx0, {P.I64{0, 1} : P.I64}), ty0, cmp_q)), shadow_tap(zbuf, sw, sh, tx0, P.I64.add(ty0, {P.I64{0, 1} : P.I64}), cmp_q)), shadow_tap(zbuf, sw, sh, P.I64.add(tx0, {P.I64{0, 1} : P.I64}), P.I64.add(ty0, {P.I64{0, 1} : P.I64}), cmp_q))
      P.I64.mul(lit, P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 4} : P.I64}))

def sample_shadow.if_7(cond: Bool, +ndcz: P.I64, +ndcx: P.I64, +sw: P.I64, +ndcy: P.I64, +sh: P.I64, +bias: P.I64, +zbuf: List<&2, P.I32>) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.SCALE()
    case False{}:
      sample_shadow.if_8((P.I64.is_lt(ndcz, P.I64.neg(C_remotion_animate_fixed.SCALE())) || P.I64.is_gt(ndcz, C_remotion_animate_fixed.SCALE())), ndcx, sw, ndcy, sh, ndcz, bias, zbuf)

def sample_shadow.if_6(cond: Bool, +c: M_math3d_v2.Vec4, +sw: P.I64, +sh: P.I64, +bias: P.I64, +zbuf: List<&2, P.I32>) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.SCALE()
    case False{}:
      +ndcx = M_math3d_v2.q16_div(M_math3d_v2.Vec4.get_x(c), M_math3d_v2.Vec4.get_w(c))
      +ndcy = M_math3d_v2.q16_div(M_math3d_v2.Vec4.get_y(c), M_math3d_v2.Vec4.get_w(c))
      +ndcz = M_math3d_v2.q16_div(M_math3d_v2.Vec4.get_z(c), M_math3d_v2.Vec4.get_w(c))
      sample_shadow.if_7((((P.I64.is_lt(ndcx, P.I64.neg(C_remotion_animate_fixed.SCALE())) || P.I64.is_gt(ndcx, C_remotion_animate_fixed.SCALE())) || P.I64.is_lt(ndcy, P.I64.neg(C_remotion_animate_fixed.SCALE()))) || P.I64.is_gt(ndcy, C_remotion_animate_fixed.SCALE())), ndcz, ndcx, sw, ndcy, sh, bias, zbuf)

def sample_shadow.if_5(cond: Bool, +light_vp: M_math3d_v2.Mat4, +wx: P.I64, +wy: P.I64, +wz: P.I64, +sw: P.I64, +sh: P.I64, +bias: P.I64, +zbuf: List<&2, P.I32>) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.SCALE()
    case False{}:
      +c = M_math3d_v2.mat4_transform_point4(light_vp, wx, wy, wz)
      sample_shadow.if_6(P.I64.is_le(M_math3d_v2.Vec4.get_w(c), {P.I64{0, 0} : P.I64}), c, sw, sh, bias, zbuf)

def sample_shadow(+light_vp: M_math3d_v2.Mat4, +wx: P.I64, +wy: P.I64, +wz: P.I64, +sm_w: U32, +sm_h: U32, +bias: P.I64, +zbuf: List<&2, P.I32>) -> P.I64:
  +sw = P.I64.from_u32(sm_w)
  +sh = P.I64.from_u32(sm_h)
  sample_shadow.if_5(((P.I64.is_le(sw, {P.I64{0, 0} : P.I64}) || P.I64.is_le(sh, {P.I64{0, 0} : P.I64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, zbuf)), P.I64.to_u64(P.I64.mul(sw, sh)))), light_vp, wx, wy, wz, sw, sh, bias, zbuf)
