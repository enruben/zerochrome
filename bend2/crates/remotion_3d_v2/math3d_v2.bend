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

type Vec4 is Data:
  Vec4{x: P.I64, y: P.I64, z: P.I64, w: P.I64}

def Vec4.get_x(s: Vec4) -> P.I64:
  match s:
    case Vec4{x, _, _, _}:
      x

def Vec4.get_y(s: Vec4) -> P.I64:
  match s:
    case Vec4{_, y, _, _}:
      y

def Vec4.get_z(s: Vec4) -> P.I64:
  match s:
    case Vec4{_, _, z, _}:
      z

def Vec4.get_w(s: Vec4) -> P.I64:
  match s:
    case Vec4{_, _, _, w}:
      w

type Mat4 is Data:
  Mat4{m: List<&2, P.I64>}

def Mat4.get_m(s: Mat4) -> List<&2, P.I64>:
  match s:
    case Mat4{m}:
      m

def MAT_EPS() -> P.I64:
  {P.I64{0, 64} : P.I64}

def PI_Q16() -> P.I64:
  {P.I64{0, 205887} : P.I64}

def INV_PI_Q16() -> P.I64:
  {P.I64{0, 20861} : P.I64}

def q16_mul(+a: P.I64, +b: P.I64) -> P.I64:
  P.I64.sar(P.I64.mul(a, b), {16 : U32})

def q16_div.if_1(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(a, C_remotion_animate_fixed.SCALE()), b)

def q16_div(+a: P.I64, +b: P.I64) -> P.I64:
  q16_div.if_1(P.I64.is_eq(b, {P.I64{0, 0} : P.I64}), a, b)

def vec3(+x: P.I64, +y: P.I64, +z: P.I64) -> Vec3:
  {Vec3{x, y, z} : Vec3}

def vec3_add(+a: Vec3, +b: Vec3) -> Vec3:
  {Vec3{P.I64.add(Vec3.get_x(a), Vec3.get_x(b)), P.I64.add(Vec3.get_y(a), Vec3.get_y(b)), P.I64.add(Vec3.get_z(a), Vec3.get_z(b))} : Vec3}

def vec3_sub(+a: Vec3, +b: Vec3) -> Vec3:
  {Vec3{P.I64.sub(Vec3.get_x(a), Vec3.get_x(b)), P.I64.sub(Vec3.get_y(a), Vec3.get_y(b)), P.I64.sub(Vec3.get_z(a), Vec3.get_z(b))} : Vec3}

def vec3_scale(+a: Vec3, +s: P.I64) -> Vec3:
  {Vec3{P.I64.sar(P.I64.mul(Vec3.get_x(a), s), {16 : U32}), P.I64.sar(P.I64.mul(Vec3.get_y(a), s), {16 : U32}), P.I64.sar(P.I64.mul(Vec3.get_z(a), s), {16 : U32})} : Vec3}

def vec3_dot(+a: Vec3, +b: Vec3) -> P.I64:
  P.I64.sar(P.I64.add(P.I64.add(P.I64.mul(Vec3.get_x(a), Vec3.get_x(b)), P.I64.mul(Vec3.get_y(a), Vec3.get_y(b))), P.I64.mul(Vec3.get_z(a), Vec3.get_z(b))), {16 : U32})

def vec3_cross(+a: Vec3, +b: Vec3) -> Vec3:
  {Vec3{P.I64.sar(P.I64.sub(P.I64.mul(Vec3.get_y(a), Vec3.get_z(b)), P.I64.mul(Vec3.get_z(a), Vec3.get_y(b))), {16 : U32}), P.I64.sar(P.I64.sub(P.I64.mul(Vec3.get_z(a), Vec3.get_x(b)), P.I64.mul(Vec3.get_x(a), Vec3.get_z(b))), {16 : U32}), P.I64.sar(P.I64.sub(P.I64.mul(Vec3.get_x(a), Vec3.get_y(b)), P.I64.mul(Vec3.get_y(a), Vec3.get_x(b))), {16 : U32})} : Vec3}

def abs_u64.if_2(cond: Bool, +v: P.I64) -> P.U64:
  match cond:
    case True{}:
      P.I64.to_u64(v)
    case False{}:
      P.I64.to_u64(P.I64.neg(v))

def abs_u64(+v: P.I64) -> P.U64:
  abs_u64.if_2(P.I64.is_ge(v, {P.I64{0, 0} : P.I64}), v)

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

def vec3_len.if_9(cond: Bool, +ax: P.U64, +ay: P.U64, +az: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u64(isqrt_u64(P.U64.add(P.U64.add(P.U64.mul(ax, ax), P.U64.mul(ay, ay)), P.U64.mul(az, az))))
    case False{}:
      +sx = P.U64.shr(ax, {16 : U32})
      +sy = P.U64.shr(ay, {16 : U32})
      +sz = P.U64.shr(az, {16 : U32})
      P.I64.from_u64(P.U64.shl(isqrt_u64(P.U64.add(P.U64.add(P.U64.mul(sx, sx), P.U64.mul(sy, sy)), P.U64.mul(sz, sz))), {16 : U32}))

def vec3_len(+v: Vec3) -> P.I64:
  +ax = abs_u64(Vec3.get_x(v))
  +ay = abs_u64(Vec3.get_y(v))
  +az = abs_u64(Vec3.get_z(v))
  vec3_len.if_9(((P.U64.is_le(ax, {P.U64{0, 2400000000} : P.U64}) && P.U64.is_le(ay, {P.U64{0, 2400000000} : P.U64})) && P.U64.is_le(az, {P.U64{0, 2400000000} : P.U64})), ax, ay, az)

def vec3_normalize.if_10(cond: Bool, +v: Vec3, +len: P.I64) -> Vec3:
  match cond:
    case True{}:
      {Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()} : Vec3}
    case False{}:
      +nx = C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(Vec3.get_x(v), C_remotion_animate_fixed.SCALE()), len), P.I64.neg(C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE())
      +ny = C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(Vec3.get_y(v), C_remotion_animate_fixed.SCALE()), len), P.I64.neg(C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE())
      +nz = C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(Vec3.get_z(v), C_remotion_animate_fixed.SCALE()), len), P.I64.neg(C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE())
      {Vec3{nx, ny, nz} : Vec3}

def vec3_normalize(+v: Vec3) -> Vec3:
  +len = vec3_len(v)
  vec3_normalize.if_10(P.I64.is_le(len, {P.I64{0, 0} : P.I64}), v, len)

def mat4_identity() -> Mat4:
  {Mat4{{Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}} : List<&2, P.I64>}} : Mat4}

def mat4_translate(+x: P.I64, +y: P.I64, +z: P.I64) -> Mat4:
  {Mat4{{Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{x, Con{y, Con{z, Con{C_remotion_animate_fixed.SCALE(), {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}} : List<&2, P.I64>}} : Mat4}

def mat4_scale(+sx: P.I64, +sy: P.I64, +sz: P.I64) -> Mat4:
  {Mat4{{Con{sx, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{sy, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{sz, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}} : List<&2, P.I64>}} : Mat4}

def mat4_rotate_x(+angle_turns_q16: P.I64) -> Mat4:
  +s = C_remotion_animate_trig.sin_q16(angle_turns_q16)
  +c = C_remotion_animate_trig.cos_q16(angle_turns_q16)
  {Mat4{{Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{c, Con{s, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{P.I64.neg(s), Con{c, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}} : List<&2, P.I64>}} : Mat4}

def mat4_rotate_y(+angle_turns_q16: P.I64) -> Mat4:
  +s = C_remotion_animate_trig.sin_q16(angle_turns_q16)
  +c = C_remotion_animate_trig.cos_q16(angle_turns_q16)
  {Mat4{{Con{c, Con{{P.I64{0, 0} : P.I64}, Con{P.I64.neg(s), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{s, Con{{P.I64{0, 0} : P.I64}, Con{c, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}} : List<&2, P.I64>}} : Mat4}

def mat4_rotate_z(+angle_turns_q16: P.I64) -> Mat4:
  +s = C_remotion_animate_trig.sin_q16(angle_turns_q16)
  +c = C_remotion_animate_trig.cos_q16(angle_turns_q16)
  {Mat4{{Con{c, Con{s, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{P.I64.neg(s), Con{c, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}} : List<&2, P.I64>}} : Mat4}

def mat4_mul.while_exit_12(+c: P.U64, +a: Mat4, +b: Mat4, +out: List<&2, P.I64>) -> Mat4:
  {Mat4{out} : Mat4}

@unsafe def mat4_mul.while_exit_14(+r: P.U64, +a: Mat4, +b: Mat4, +c: P.U64, +out: List<&2, P.I64>, +_fuel_11: Nat) -> Mat4:
  +c = P.U64.add(c, {P.U64{0, 1} : P.U64})
  mat4_mul.while_11(_fuel_11, P.U64.is_lt(c, {P.U64{0, 4} : P.U64}), c, a, b, out)

@unsafe def mat4_mul.while_exit_16(+k: P.U64, +s: P.I64, +a: Mat4, +r: P.U64, +b: Mat4, +c: P.U64, +out: List<&2, P.I64>, +_fuel_13: Nat, +_fuel_11: Nat) -> Mat4:
  +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(c, {P.U64{0, 4} : P.U64}), r))), s)
  +r = P.U64.add(r, {P.U64{0, 1} : P.U64})
  mat4_mul.while_13(_fuel_13, P.U64.is_lt(r, {P.U64{0, 4} : P.U64}), r, a, b, c, out, _fuel_11)

def mat4_mul.while_15(_fuel_15: Nat, _cond: Bool, +k: P.U64, +s: P.I64, +a: Mat4, +r: P.U64, +b: Mat4, +c: P.U64, +out: List<&2, P.I64>, +_fuel_13: Nat, +_fuel_11: Nat) -> Mat4:
  match _fuel_15 _cond:
    case 0n _:
      mat4_mul.while_exit_16(k, s, a, r, b, c, out, _fuel_13, _fuel_11)
    case 1n+_ False{}:
      mat4_mul.while_exit_16(k, s, a, r, b, c, out, _fuel_13, _fuel_11)
    case 1n+_fuel_15 True{}:
      +s = P.I64.add(s, P.I64.sar(P.I64.mul(P.List.get_i64(Mat4.get_m(a), P.U64.to_u32(P.U64.add(P.U64.mul(k, {P.U64{0, 4} : P.U64}), r))), P.List.get_i64(Mat4.get_m(b), P.U64.to_u32(P.U64.add(P.U64.mul(c, {P.U64{0, 4} : P.U64}), k)))), {16 : U32}))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      mat4_mul.while_15(_fuel_15, P.U64.is_lt(k, {P.U64{0, 4} : P.U64}), k, s, a, r, b, c, out, _fuel_13, _fuel_11)

@unsafe def mat4_mul.while_13(_fuel_13: Nat, _cond: Bool, +r: P.U64, +a: Mat4, +b: Mat4, +c: P.U64, +out: List<&2, P.I64>, +_fuel_11: Nat) -> Mat4:
  match _fuel_13 _cond:
    case 0n _:
      mat4_mul.while_exit_14(r, a, b, c, out, _fuel_11)
    case 1n+_ False{}:
      mat4_mul.while_exit_14(r, a, b, c, out, _fuel_11)
    case 1n+_fuel_13 True{}:
      +s = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      mat4_mul.while_15(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 4} : P.U64}), k, s, a, r, b, c, out, _fuel_13, _fuel_11)

@unsafe def mat4_mul.while_11(_fuel_11: Nat, _cond: Bool, +c: P.U64, +a: Mat4, +b: Mat4, +out: List<&2, P.I64>) -> Mat4:
  match _fuel_11 _cond:
    case 0n _:
      mat4_mul.while_exit_12(c, a, b, out)
    case 1n+_ False{}:
      mat4_mul.while_exit_12(c, a, b, out)
    case 1n+_fuel_11 True{}:
      +r = {P.U64{0, 0} : P.U64}
      mat4_mul.while_13(U32.to_nat(65536), P.U64.is_lt(r, {P.U64{0, 4} : P.U64}), r, a, b, c, out, _fuel_11)

def mat4_mul(+a: Mat4, +b: Mat4) -> Mat4:
  +out = P.List.repeat(P.I64, {16 : U32}, {P.I64{0, 0} : P.I64})
  +c = {P.U64{0, 0} : P.U64}
  mat4_mul.while_11(U32.to_nat(65536), P.U64.is_lt(c, {P.U64{0, 4} : P.U64}), c, a, b, out)

def mat4_transform_point4(+m: Mat4, +x: P.I64, +y: P.I64, +z: P.I64) -> Vec4:
  +ox = P.I64.add(P.I64.sar(P.I64.add(P.I64.add(P.I64.mul(P.List.get_i64(Mat4.get_m(m), {0 : U32}), x), P.I64.mul(P.List.get_i64(Mat4.get_m(m), {4 : U32}), y)), P.I64.mul(P.List.get_i64(Mat4.get_m(m), {8 : U32}), z)), {16 : U32}), P.List.get_i64(Mat4.get_m(m), {12 : U32}))
  +oy = P.I64.add(P.I64.sar(P.I64.add(P.I64.add(P.I64.mul(P.List.get_i64(Mat4.get_m(m), {1 : U32}), x), P.I64.mul(P.List.get_i64(Mat4.get_m(m), {5 : U32}), y)), P.I64.mul(P.List.get_i64(Mat4.get_m(m), {9 : U32}), z)), {16 : U32}), P.List.get_i64(Mat4.get_m(m), {13 : U32}))
  +oz = P.I64.add(P.I64.sar(P.I64.add(P.I64.add(P.I64.mul(P.List.get_i64(Mat4.get_m(m), {2 : U32}), x), P.I64.mul(P.List.get_i64(Mat4.get_m(m), {6 : U32}), y)), P.I64.mul(P.List.get_i64(Mat4.get_m(m), {10 : U32}), z)), {16 : U32}), P.List.get_i64(Mat4.get_m(m), {14 : U32}))
  +ow = P.I64.add(P.I64.sar(P.I64.add(P.I64.add(P.I64.mul(P.List.get_i64(Mat4.get_m(m), {3 : U32}), x), P.I64.mul(P.List.get_i64(Mat4.get_m(m), {7 : U32}), y)), P.I64.mul(P.List.get_i64(Mat4.get_m(m), {11 : U32}), z)), {16 : U32}), P.List.get_i64(Mat4.get_m(m), {15 : U32}))
  {Vec4{ox, oy, oz, ow} : Vec4}

def mat4_normal_matrix.if_17(cond: Bool, +c00: P.I64, +det: P.I64, +c01: P.I64, +c02: P.I64, +c10: P.I64, +c11: P.I64, +c12: P.I64, +c20: P.I64, +c21: P.I64, +c22: P.I64) -> List<&2, P.I64>:
  match cond:
    case True{}:
      {Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{C_remotion_animate_fixed.SCALE(), {Nil{} : List<&2, P.I64>}}}}}}}}}} : List<&2, P.I64>}
    case False{}:
      {Con{P.I64.div(P.I64.mul(c00, C_remotion_animate_fixed.SCALE()), det), Con{P.I64.div(P.I64.mul(c01, C_remotion_animate_fixed.SCALE()), det), Con{P.I64.div(P.I64.mul(c02, C_remotion_animate_fixed.SCALE()), det), Con{P.I64.div(P.I64.mul(c10, C_remotion_animate_fixed.SCALE()), det), Con{P.I64.div(P.I64.mul(c11, C_remotion_animate_fixed.SCALE()), det), Con{P.I64.div(P.I64.mul(c12, C_remotion_animate_fixed.SCALE()), det), Con{P.I64.div(P.I64.mul(c20, C_remotion_animate_fixed.SCALE()), det), Con{P.I64.div(P.I64.mul(c21, C_remotion_animate_fixed.SCALE()), det), Con{P.I64.div(P.I64.mul(c22, C_remotion_animate_fixed.SCALE()), det), {Nil{} : List<&2, P.I64>}}}}}}}}}} : List<&2, P.I64>}

def mat4_normal_matrix(+m: Mat4) -> List<&2, P.I64>:
  +a00 = P.List.get_i64(Mat4.get_m(m), {0 : U32})
  +a01 = P.List.get_i64(Mat4.get_m(m), {4 : U32})
  +a02 = P.List.get_i64(Mat4.get_m(m), {8 : U32})
  +a10 = P.List.get_i64(Mat4.get_m(m), {1 : U32})
  +a11 = P.List.get_i64(Mat4.get_m(m), {5 : U32})
  +a12 = P.List.get_i64(Mat4.get_m(m), {9 : U32})
  +a20 = P.List.get_i64(Mat4.get_m(m), {2 : U32})
  +a21 = P.List.get_i64(Mat4.get_m(m), {6 : U32})
  +a22 = P.List.get_i64(Mat4.get_m(m), {10 : U32})
  +c00 = P.I64.sub(q16_mul(a11, a22), q16_mul(a12, a21))
  +c01 = P.I64.sub(q16_mul(a12, a20), q16_mul(a10, a22))
  +c02 = P.I64.sub(q16_mul(a10, a21), q16_mul(a11, a20))
  +c10 = P.I64.sub(q16_mul(a02, a21), q16_mul(a01, a22))
  +c11 = P.I64.sub(q16_mul(a00, a22), q16_mul(a02, a20))
  +c12 = P.I64.sub(q16_mul(a01, a20), q16_mul(a00, a21))
  +c20 = P.I64.sub(q16_mul(a01, a12), q16_mul(a02, a11))
  +c21 = P.I64.sub(q16_mul(a02, a10), q16_mul(a00, a12))
  +c22 = P.I64.sub(q16_mul(a00, a11), q16_mul(a01, a10))
  +det = P.I64.add(P.I64.add(q16_mul(a00, c00), q16_mul(a01, c01)), q16_mul(a02, c02))
  mat4_normal_matrix.if_17((P.I64.is_gt(det, P.I64.neg(MAT_EPS())) && P.I64.is_lt(det, MAT_EPS())), c00, det, c01, c02, c10, c11, c12, c20, c21, c22)

def mat4_perspective.if_18(cond: Bool, +cs: P.I64, +sn: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(cs, C_remotion_animate_fixed.SCALE()), sn)

def mat4_perspective.if_19(cond: Bool, +f: P.I64, +aspect_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(f, C_remotion_animate_fixed.SCALE()), aspect_q16)

def mat4_perspective.if_20(cond: Bool, +far_q16: P.I64, +near_q16: P.I64, +nf: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(P.I64.add(far_q16, near_q16), C_remotion_animate_fixed.SCALE()), nf)

def mat4_perspective.if_21(cond: Bool, +far_q16: P.I64, +near_q16: P.I64, +nf: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(P.I64.mul({P.I64{0, 2} : P.I64}, far_q16), near_q16), nf)

def mat4_perspective(+fovy_q16: P.I64, +aspect_q16: P.I64, +near_q16: P.I64, +far_q16: P.I64) -> Mat4:
  +half = P.I64.div(fovy_q16, {P.I64{0, 2} : P.I64})
  +sn = C_remotion_animate_trig.sin_q16(half)
  +cs = C_remotion_animate_trig.cos_q16(half)
  +f = mat4_perspective.if_18(P.I64.is_eq(sn, {P.I64{0, 0} : P.I64}), cs, sn)
  +m0 = mat4_perspective.if_19(P.I64.is_eq(aspect_q16, {P.I64{0, 0} : P.I64}), f, aspect_q16)
  +nf = P.I64.sub(near_q16, far_q16)
  +m10 = mat4_perspective.if_20(P.I64.is_eq(nf, {P.I64{0, 0} : P.I64}), far_q16, near_q16, nf)
  +m14 = mat4_perspective.if_21(P.I64.is_eq(nf, {P.I64{0, 0} : P.I64}), far_q16, near_q16, nf)
  {Mat4{{Con{m0, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{f, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{m10, Con{P.I64.neg(C_remotion_animate_fixed.SCALE()), Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{m14, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}} : List<&2, P.I64>}} : Mat4}

def mat4_look_at(+eye: Vec3, +target: Vec3, +up: Vec3) -> Mat4:
  +fwd = vec3_normalize(vec3_sub(target, eye))
  +side = vec3_normalize(vec3_cross(fwd, up))
  +up2 = vec3_cross(side, fwd)
  +tx = P.I64.neg(vec3_dot(side, eye))
  +ty = P.I64.neg(vec3_dot(up2, eye))
  +tz = vec3_dot(fwd, eye)
  {Mat4{{Con{Vec3.get_x(side), Con{Vec3.get_x(up2), Con{P.I64.neg(Vec3.get_x(fwd)), Con{{P.I64{0, 0} : P.I64}, Con{Vec3.get_y(side), Con{Vec3.get_y(up2), Con{P.I64.neg(Vec3.get_y(fwd)), Con{{P.I64{0, 0} : P.I64}, Con{Vec3.get_z(side), Con{Vec3.get_z(up2), Con{P.I64.neg(Vec3.get_z(fwd)), Con{{P.I64{0, 0} : P.I64}, Con{tx, Con{ty, Con{tz, Con{C_remotion_animate_fixed.SCALE(), {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}} : List<&2, P.I64>}} : Mat4}
