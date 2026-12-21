import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig

type Vec3 is Data:
  Vec3{x: P.I64, y: P.I64, z: P.I64}

def Vec3.get_x(s: Vec3) -> P.I64:
  match s:
    case Vec3{x, _, _}:
      x

def Vec3.get_y(s: Vec3) -> P.I64:
  match s:
    case Vec3{_, y, _}:
      y

def Vec3.get_z(s: Vec3) -> P.I64:
  match s:
    case Vec3{_, _, z}:
      z

def SAFE_MUL_LIM() -> P.I64:
  {P.I64{0, 1000000000} : P.I64}

def NEAR_CLIP_Q16() -> P.I64:
  {P.I64{0, 4096} : P.I64}

def vec3(+x: P.I64, +y: P.I64, +z: P.I64) -> Vec3:
  {Vec3{x, y, z} : Vec3}

def add3(+a: Vec3, +b: Vec3) -> Vec3:
  {Vec3{P.I64.add(Vec3.get_x(a), Vec3.get_x(b)), P.I64.add(Vec3.get_y(a), Vec3.get_y(b)), P.I64.add(Vec3.get_z(a), Vec3.get_z(b))} : Vec3}

def sub3(+a: Vec3, +b: Vec3) -> Vec3:
  {Vec3{P.I64.sub(Vec3.get_x(a), Vec3.get_x(b)), P.I64.sub(Vec3.get_y(a), Vec3.get_y(b)), P.I64.sub(Vec3.get_z(a), Vec3.get_z(b))} : Vec3}

def mul_q16_safe.if_1(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(a, b), C_remotion_animate_fixed.SCALE())
    case False{}:
      P.I64.mul(P.I64.div(a, {P.I64{0, 256} : P.I64}), P.I64.div(b, {P.I64{0, 256} : P.I64}))

def mul_q16_safe(+a: P.I64, +b: P.I64) -> P.I64:
  +big_a = (P.I64.is_gt(a, SAFE_MUL_LIM()) || P.I64.is_lt(a, P.I64.neg(SAFE_MUL_LIM())))
  +big_b = (P.I64.is_gt(b, SAFE_MUL_LIM()) || P.I64.is_lt(b, P.I64.neg(SAFE_MUL_LIM())))
  mul_q16_safe.if_1((Bool.not(big_a) && Bool.not(big_b)), a, b)

def in_safe_range(+v: Vec3) -> Bool:
  (((((P.I64.is_le(Vec3.get_x(v), SAFE_MUL_LIM()) && P.I64.is_ge(Vec3.get_x(v), P.I64.neg(SAFE_MUL_LIM()))) && P.I64.is_le(Vec3.get_y(v), SAFE_MUL_LIM())) && P.I64.is_ge(Vec3.get_y(v), P.I64.neg(SAFE_MUL_LIM()))) && P.I64.is_le(Vec3.get_z(v), SAFE_MUL_LIM())) && P.I64.is_ge(Vec3.get_z(v), P.I64.neg(SAFE_MUL_LIM())))

def dot3.if_2(cond: Bool, +a: Vec3, +b: Vec3) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.add(P.I64.add(P.I64.mul(Vec3.get_x(a), Vec3.get_x(b)), P.I64.mul(Vec3.get_y(a), Vec3.get_y(b))), P.I64.mul(Vec3.get_z(a), Vec3.get_z(b))), C_remotion_animate_fixed.SCALE())
    case False{}:
      P.I64.add(P.I64.add(mul_q16_safe(Vec3.get_x(a), Vec3.get_x(b)), mul_q16_safe(Vec3.get_y(a), Vec3.get_y(b))), mul_q16_safe(Vec3.get_z(a), Vec3.get_z(b)))

def dot3(+a: Vec3, +b: Vec3) -> P.I64:
  dot3.if_2((in_safe_range(a) && in_safe_range(b)), a, b)

def cross3(+a: Vec3, +b: Vec3) -> Vec3:
  {Vec3{P.I64.sub(mul_q16_safe(Vec3.get_y(a), Vec3.get_z(b)), mul_q16_safe(Vec3.get_z(a), Vec3.get_y(b))), P.I64.sub(mul_q16_safe(Vec3.get_z(a), Vec3.get_x(b)), mul_q16_safe(Vec3.get_x(a), Vec3.get_z(b))), P.I64.sub(mul_q16_safe(Vec3.get_x(a), Vec3.get_y(b)), mul_q16_safe(Vec3.get_y(a), Vec3.get_x(b)))} : Vec3}

def isqrt_u64.while_exit_7(+bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  res

@unsafe def isqrt_u64.if_8(cond: Bool, +rem: P.U64, +res: P.U64, +bit: P.U64, +_fuel_6: Nat) -> P.U64:
  match cond:
    case True{}:
      +rem = P.U64.sub(rem, P.U64.add(res, bit))
      +res = P.U64.add(P.U64.shr(res, {1 : U32}), bit)
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_6(_fuel_6, P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, rem, res)
    case False{}:
      +res = P.U64.shr(res, {1 : U32})
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_6(_fuel_6, P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, rem, res)

@unsafe def isqrt_u64.while_6(_fuel_6: Nat, _cond: Bool, +bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  match _fuel_6 _cond:
    case 0n _:
      isqrt_u64.while_exit_7(bit, rem, res)
    case 1n+_ False{}:
      isqrt_u64.while_exit_7(bit, rem, res)
    case 1n+_fuel_6 True{}:
      isqrt_u64.if_8(P.U64.is_ge(rem, P.U64.add(res, bit)), rem, res, bit, _fuel_6)

def isqrt_u64.while_exit_5(+bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  isqrt_u64.while_6(U32.to_nat(65536), P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, rem, res)

def isqrt_u64.while_4(_fuel_4: Nat, _cond: Bool, +bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  match _fuel_4 _cond:
    case 0n _:
      isqrt_u64.while_exit_5(bit, rem, res)
    case 1n+_ False{}:
      isqrt_u64.while_exit_5(bit, rem, res)
    case 1n+_fuel_4 True{}:
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_4(_fuel_4, P.U64.is_gt(bit, rem), bit, rem, res)

def isqrt_u64.if_3(cond: Bool, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +rem = n
      +res = {P.U64{0, 0} : P.U64}
      +bit = P.U64.shl({P.U64{0, 1} : P.U64}, {62 : U32})
      isqrt_u64.while_4(U32.to_nat(65536), P.U64.is_gt(bit, rem), bit, rem, res)

def isqrt_u64(+n: P.U64) -> P.U64:
  isqrt_u64.if_3(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n)

def abs_u64.if_10(cond: Bool, +v: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{2095475792, 3800301568} : P.U64}
    case False{}:
      P.I64.to_u64(P.I64.neg(v))

def abs_u64.if_9(cond: Bool, +v: P.I64) -> P.U64:
  match cond:
    case True{}:
      P.I64.to_u64(v)
    case False{}:
      abs_u64.if_10(P.I64.is_le(v, {P.I64{2199491503, 494665728} : P.I64}), v)

def abs_u64(+v: P.I64) -> P.U64:
  abs_u64.if_9(P.I64.is_ge(v, {P.I64{0, 0} : P.I64}), v)

def len3_q16.if_11(cond: Bool, +ax: P.U64, +ay: P.U64, +az: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u64(isqrt_u64(P.U64.add(P.U64.add(P.U64.mul(ax, ax), P.U64.mul(ay, ay)), P.U64.mul(az, az))))
    case False{}:
      +sx = P.U64.shr(ax, {16 : U32})
      +sy = P.U64.shr(ay, {16 : U32})
      +sz = P.U64.shr(az, {16 : U32})
      P.I64.from_u64(P.U64.shl(isqrt_u64(P.U64.add(P.U64.add(P.U64.mul(sx, sx), P.U64.mul(sy, sy)), P.U64.mul(sz, sz))), {16 : U32}))

def len3_q16(+v: Vec3) -> P.I64:
  +ax = abs_u64(Vec3.get_x(v))
  +ay = abs_u64(Vec3.get_y(v))
  +az = abs_u64(Vec3.get_z(v))
  len3_q16.if_11(((P.U64.is_le(ax, {P.U64{0, 2400000000} : P.U64}) && P.U64.is_le(ay, {P.U64{0, 2400000000} : P.U64})) && P.U64.is_le(az, {P.U64{0, 2400000000} : P.U64})), ax, ay, az)

def normalize3.if_15(cond: Bool, +vx: P.I64, +d: P.I64, +vy: P.I64, +vz: P.I64) -> Vec3:
  match cond:
    case True{}:
      {Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()} : Vec3}
    case False{}:
      {Vec3{P.I64.div(P.I64.mul(vx, C_remotion_animate_fixed.SCALE()), d), P.I64.div(P.I64.mul(vy, C_remotion_animate_fixed.SCALE()), d), P.I64.div(P.I64.mul(vz, C_remotion_animate_fixed.SCALE()), d)} : Vec3}

def normalize3.while_exit_14(+d: P.I64, +vx: P.I64, +vy: P.I64, +vz: P.I64) -> Vec3:
  normalize3.if_15(P.I64.is_le(d, {P.I64{0, 0} : P.I64}), vx, d, vy, vz)

def normalize3.while_13(_fuel_13: Nat, _cond: Bool, +d: P.I64, +vx: P.I64, +vy: P.I64, +vz: P.I64) -> Vec3:
  match _fuel_13 _cond:
    case 0n _:
      normalize3.while_exit_14(d, vx, vy, vz)
    case 1n+_ False{}:
      normalize3.while_exit_14(d, vx, vy, vz)
    case 1n+_fuel_13 True{}:
      +vx = P.I64.div(vx, {P.I64{0, 256} : P.I64})
      +vy = P.I64.div(vy, {P.I64{0, 256} : P.I64})
      +vz = P.I64.div(vz, {P.I64{0, 256} : P.I64})
      +d = P.I64.div(d, {P.I64{0, 256} : P.I64})
      normalize3.while_13(_fuel_13, P.I64.is_gt(d, {P.I64{0, 100000000} : P.I64}), d, vx, vy, vz)

def normalize3.if_12(cond: Bool, +v: Vec3, +len: P.I64) -> Vec3:
  match cond:
    case True{}:
      {Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()} : Vec3}
    case False{}:
      +vx = Vec3.get_x(v)
      +vy = Vec3.get_y(v)
      +vz = Vec3.get_z(v)
      +d = len
      normalize3.while_13(U32.to_nat(65536), P.I64.is_gt(d, {P.I64{0, 100000000} : P.I64}), d, vx, vy, vz)

def normalize3(+v: Vec3) -> Vec3:
  +len = len3_q16(v)
  normalize3.if_12(P.I64.is_le(len, {P.I64{0, 0} : P.I64}), v, len)

def rotate_xyz(+v: Vec3, +rx_q16: P.I64, +ry_q16: P.I64, +rz_q16: P.I64) -> Vec3:
  +sx = C_remotion_animate_trig.sin_q16(rx_q16)
  +cx = C_remotion_animate_trig.cos_q16(rx_q16)
  +y1 = P.I64.sub(mul_q16_safe(Vec3.get_y(v), cx), mul_q16_safe(Vec3.get_z(v), sx))
  +z1 = P.I64.add(mul_q16_safe(Vec3.get_y(v), sx), mul_q16_safe(Vec3.get_z(v), cx))
  +sy = C_remotion_animate_trig.sin_q16(ry_q16)
  +cy = C_remotion_animate_trig.cos_q16(ry_q16)
  +x2 = P.I64.add(mul_q16_safe(Vec3.get_x(v), cy), mul_q16_safe(z1, sy))
  +z2 = P.I64.add(P.I64.neg(mul_q16_safe(Vec3.get_x(v), sy)), mul_q16_safe(z1, cy))
  +sz = C_remotion_animate_trig.sin_q16(rz_q16)
  +cz = C_remotion_animate_trig.cos_q16(rz_q16)
  +x3 = P.I64.sub(mul_q16_safe(x2, cz), mul_q16_safe(y1, sz))
  +y3 = P.I64.add(mul_q16_safe(x2, sz), mul_q16_safe(y1, cz))
  {Vec3{x3, y3, z2} : Vec3}

def proj_axis.if_17(cond: Bool, +coord: P.I64, +focal: P.I64, +d: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(P.I64.div(coord, {P.I64{0, 256} : P.I64}), focal), d)

def proj_axis.if_16(cond: Bool, +coord: P.I64, +focal: P.I64, +denom: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(coord, focal), denom)
    case False{}:
      +d = P.I64.div(denom, {P.I64{0, 256} : P.I64})
      proj_axis.if_17(P.I64.is_le(d, {P.I64{0, 0} : P.I64}), coord, focal, d)

def proj_axis(+coord: P.I64, +focal: P.I64, +denom: P.I64) -> P.I64:
  +big_c = (P.I64.is_gt(coord, SAFE_MUL_LIM()) || P.I64.is_lt(coord, P.I64.neg(SAFE_MUL_LIM())))
  +big_f = (P.I64.is_gt(focal, SAFE_MUL_LIM()) || P.I64.is_lt(focal, P.I64.neg(SAFE_MUL_LIM())))
  proj_axis.if_16((Bool.not(big_c) && Bool.not(big_f)), coord, focal, denom)

def project_point.if_18(cond: Bool, +cx: P.I32, +v: Vec3, +focal: P.I64, +denom: P.I64, +cy: P.I32) -> Maybe<&2, P.Tup2<P.I32, P.I32>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup2<P.I32, P.I32>>}
    case False{}:
      +sx = P.I64.add(P.I64.from_i32(cx), proj_axis(Vec3.get_x(v), focal, denom))
      +sy = P.I64.sub(P.I64.from_i32(cy), proj_axis(Vec3.get_y(v), focal, denom))
      +px = P.I64.to_i32(C_remotion_animate_fixed.clamp_i64(sx, {P.I64{4294967295, 4294934528} : P.I64}, {P.I64{0, 32767} : P.I64}))
      +py = P.I64.to_i32(C_remotion_animate_fixed.clamp_i64(sy, {P.I64{4294967295, 4294934528} : P.I64}, {P.I64{0, 32767} : P.I64}))
      {Some{P.Tup2{px, py}} : Maybe<&2, P.Tup2<P.I32, P.I32>>}

def project_point(+v: Vec3, +cx: P.I32, +cy: P.I32, +focal: P.I64, +cam_z: P.I64) -> Maybe<&2, P.Tup2<P.I32, P.I32>>:
  +denom = P.I64.add(Vec3.get_z(v), cam_z)
  project_point.if_18(P.I64.is_le(denom, NEAR_CLIP_Q16()), cx, v, focal, denom, cy)
