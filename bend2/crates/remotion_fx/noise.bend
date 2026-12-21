import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_core/random.bend as C_remotion_core_random
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/color.bend as C_remotion_render_color

def coord_to_u32.if_1(cond: Bool, +m: P.I64) -> U32:
  match cond:
    case True{}:
      P.I64.to_u32(m)
    case False{}:
      U32.xor(P.I64.to_u32(P.I64.neg(m)), {2147483648 : U32})

def coord_to_u32(+v: P.I64) -> U32:
  +m = P.I64.mod(v, {P.I64{0, 2147483647} : P.I64})
  coord_to_u32.if_1(P.I64.is_ge(m, {P.I64{0, 0} : P.I64}), m)

def split_q16.if_2(cond: Bool, +ix: P.I64, +fx: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +ix = P.I64.sub(ix, {P.I64{0, 1} : P.I64})
      +fx = P.I64.add(fx, C_remotion_animate_fixed.SCALE())
      P.Tup2{ix, C_remotion_animate_fixed.clamp_i64(fx, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())}
    case False{}:
      P.Tup2{ix, C_remotion_animate_fixed.clamp_i64(fx, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())}

def split_q16(+v: P.I64) -> P.Tup2<P.I64, P.I64>:
  +ix = P.I64.div(v, C_remotion_animate_fixed.SCALE())
  +fx = P.I64.sub(v, P.I64.mul(ix, C_remotion_animate_fixed.SCALE()))
  split_q16.if_2(P.I64.is_lt(fx, {P.I64{0, 0} : P.I64}), ix, fx)

def fade_q16(+t: P.I64) -> P.I64:
  +tc = C_remotion_animate_fixed.clamp_i64(t, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +t2 = C_remotion_animate_fixed.mul_q16(tc, tc)
  C_remotion_animate_fixed.clamp_i64(C_remotion_animate_fixed.mul_q16(t2, P.I64.sub(P.I64.mul({P.I64{0, 3} : P.I64}, C_remotion_animate_fixed.SCALE()), P.I64.mul({P.I64{0, 2} : P.I64}, tc))), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())

def mix_q16(+a: P.I64, +b: P.I64, +t: P.I64) -> P.I64:
  P.I64.add(a, P.I64.div(P.I64.mul(P.I64.sub(b, a), t), C_remotion_animate_fixed.SCALE()))

def hash_2d_q16(+ix: P.I64, +iy: P.I64, +seed: U32) -> P.I64:
  +ux = (coord_to_u32(ix) * {374761393 : U32} : U32)
  +uy = (coord_to_u32(iy) * {668265263 : U32} : U32)
  +h = C_remotion_core_random.random_u32(U32.xor(U32.xor(seed, ux), uy))
  P.I64.from_u32(U32.and(h, {65535 : U32}))

def hash_3d_q16(+ix: P.I64, +iy: P.I64, +iz: P.I64, +seed: U32) -> P.I64:
  +ux = (coord_to_u32(ix) * {374761393 : U32} : U32)
  +uy = (coord_to_u32(iy) * {668265263 : U32} : U32)
  +uz = (coord_to_u32(iz) * {2147483647 : U32} : U32)
  +h = C_remotion_core_random.random_u32(U32.xor(U32.xor(U32.xor(seed, ux), uy), uz))
  P.I64.from_u32(U32.and(h, {65535 : U32}))

def noise_2d_q16.unpack_4(tup: P.Tup2<P.I64, P.I64>, +fx: P.I64, +ix: P.I64, +seed: U32) -> P.I64:
  match tup:
    case P.Tup2{+iy, +fy}:
      +ux = fade_q16(fx)
      +uy = fade_q16(fy)
      +n00 = hash_2d_q16(ix, iy, seed)
      +n10 = hash_2d_q16(P.I64.add(ix, {P.I64{0, 1} : P.I64}), iy, seed)
      +n01 = hash_2d_q16(ix, P.I64.add(iy, {P.I64{0, 1} : P.I64}), seed)
      +n11 = hash_2d_q16(P.I64.add(ix, {P.I64{0, 1} : P.I64}), P.I64.add(iy, {P.I64{0, 1} : P.I64}), seed)
      +nx0 = mix_q16(n00, n10, ux)
      +nx1 = mix_q16(n01, n11, ux)
      C_remotion_animate_fixed.clamp_i64(mix_q16(nx0, nx1, uy), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())

def noise_2d_q16.unpack_3(tup: P.Tup2<P.I64, P.I64>, +y_q16: P.I64, +seed: U32) -> P.I64:
  match tup:
    case P.Tup2{+ix, +fx}:
      noise_2d_q16.unpack_4(split_q16(y_q16), fx, ix, seed)

def noise_2d_q16(+x_q16: P.I64, +y_q16: P.I64, +seed: U32) -> P.I64:
  noise_2d_q16.unpack_3(split_q16(x_q16), y_q16, seed)

def noise_3d_slice(+ix: P.I64, +iy: P.I64, +iz: P.I64, +ux: P.I64, +uy: P.I64, +seed: U32) -> P.I64:
  +n00 = hash_3d_q16(ix, iy, iz, seed)
  +n10 = hash_3d_q16(P.I64.add(ix, {P.I64{0, 1} : P.I64}), iy, iz, seed)
  +n01 = hash_3d_q16(ix, P.I64.add(iy, {P.I64{0, 1} : P.I64}), iz, seed)
  +n11 = hash_3d_q16(P.I64.add(ix, {P.I64{0, 1} : P.I64}), P.I64.add(iy, {P.I64{0, 1} : P.I64}), iz, seed)
  +nx0 = mix_q16(n00, n10, ux)
  +nx1 = mix_q16(n01, n11, ux)
  mix_q16(nx0, nx1, uy)

def noise_3d_q16.unpack_7(tup: P.Tup2<P.I64, P.I64>, +fx: P.I64, +fy: P.I64, +ix: P.I64, +iy: P.I64, +seed: U32) -> P.I64:
  match tup:
    case P.Tup2{+iz, +fz}:
      +ux = fade_q16(fx)
      +uy = fade_q16(fy)
      +uz = fade_q16(fz)
      +s0 = noise_3d_slice(ix, iy, iz, ux, uy, seed)
      +s1 = noise_3d_slice(ix, iy, P.I64.add(iz, {P.I64{0, 1} : P.I64}), ux, uy, seed)
      C_remotion_animate_fixed.clamp_i64(mix_q16(s0, s1, uz), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())

def noise_3d_q16.unpack_6(tup: P.Tup2<P.I64, P.I64>, +z_q16: P.I64, +fx: P.I64, +ix: P.I64, +seed: U32) -> P.I64:
  match tup:
    case P.Tup2{+iy, +fy}:
      noise_3d_q16.unpack_7(split_q16(z_q16), fx, fy, ix, iy, seed)

def noise_3d_q16.unpack_5(tup: P.Tup2<P.I64, P.I64>, +y_q16: P.I64, +z_q16: P.I64, +seed: U32) -> P.I64:
  match tup:
    case P.Tup2{+ix, +fx}:
      noise_3d_q16.unpack_6(split_q16(y_q16), z_q16, fx, ix, seed)

def noise_3d_q16(+x_q16: P.I64, +y_q16: P.I64, +z_q16: P.I64, +seed: U32) -> P.I64:
  noise_3d_q16.unpack_5(split_q16(x_q16), y_q16, z_q16, seed)

def fbm_2d_q16.if_9(cond: Bool, +octaves: U32) -> U32:
  match cond:
    case True{}:
      {4 : U32}
    case False{}:
      octaves

def fbm_2d_q16.if_8(cond: Bool, +octaves: U32) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      fbm_2d_q16.if_9(U32.is_gt(octaves, {4 : U32}), octaves)

def fbm_2d_q16.if_12(cond: Bool, +sum: P.I64, +norm: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(sum, C_remotion_animate_fixed.SCALE()), norm), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())

def fbm_2d_q16.while_exit_11(+i: U32, +oct: U32, +seed: U32, +fx: P.I64, +fy: P.I64, +sum: P.I64, +amp: P.I64, +norm: P.I64) -> P.I64:
  fbm_2d_q16.if_12(P.I64.is_le(norm, {P.I64{0, 0} : P.I64}), sum, norm)

def fbm_2d_q16.while_10(_fuel_10: Nat, _cond: Bool, +i: U32, +oct: U32, +seed: U32, +fx: P.I64, +fy: P.I64, +sum: P.I64, +amp: P.I64, +norm: P.I64) -> P.I64:
  match _fuel_10 _cond:
    case 0n _:
      fbm_2d_q16.while_exit_11(i, oct, seed, fx, fy, sum, amp, norm)
    case 1n+_ False{}:
      fbm_2d_q16.while_exit_11(i, oct, seed, fx, fy, sum, amp, norm)
    case 1n+_fuel_10 True{}:
      +s = (seed + (i * {1013 : U32} : U32) : U32)
      +n = noise_2d_q16(fx, fy, s)
      +sum = P.I64.add(sum, P.I64.div(P.I64.mul(n, amp), C_remotion_animate_fixed.SCALE()))
      +norm = P.I64.add(norm, amp)
      +fx = P.I64.mul(fx, {P.I64{0, 2} : P.I64})
      +fy = P.I64.mul(fy, {P.I64{0, 2} : P.I64})
      +amp = P.I64.div(amp, {P.I64{0, 2} : P.I64})
      +i = (i + {1 : U32} : U32)
      fbm_2d_q16.while_10(_fuel_10, U32.is_lt(i, oct), i, oct, seed, fx, fy, sum, amp, norm)

def fbm_2d_q16(+x_q16: P.I64, +y_q16: P.I64, +seed: U32, +octaves: U32) -> P.I64:
  +oct = fbm_2d_q16.if_8(U32.is_eq(octaves, {0 : U32}), octaves)
  +sum = {P.I64{0, 0} : P.I64}
  +norm = {P.I64{0, 0} : P.I64}
  +amp = C_remotion_animate_fixed.SCALE()
  +fx = x_q16
  +fy = y_q16
  +i = {0 : U32}
  fbm_2d_q16.while_10(U32.to_nat(65536), U32.is_lt(i, oct), i, oct, seed, fx, fy, sum, amp, norm)

def noise_step_q16.if_13(cond: Bool, +scale_shift: U32) -> U32:
  match cond:
    case True{}:
      {10 : U32}
    case False{}:
      scale_shift

def noise_step_q16.if_16(cond: Bool, +div: P.I64) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.SCALE()
    case False{}:
      P.I64.div(C_remotion_animate_fixed.SCALE(), div)

def noise_step_q16.while_exit_15(+k: U32, +sh: U32, +div: P.I64) -> P.I64:
  noise_step_q16.if_16(P.I64.is_le(div, {P.I64{0, 0} : P.I64}), div)

def noise_step_q16.while_14(_fuel_14: Nat, _cond: Bool, +k: U32, +sh: U32, +div: P.I64) -> P.I64:
  match _fuel_14 _cond:
    case 0n _:
      noise_step_q16.while_exit_15(k, sh, div)
    case 1n+_ False{}:
      noise_step_q16.while_exit_15(k, sh, div)
    case 1n+_fuel_14 True{}:
      +div = P.I64.mul(div, {P.I64{0, 2} : P.I64})
      +k = (k + {1 : U32} : U32)
      noise_step_q16.while_14(_fuel_14, U32.is_lt(k, sh), k, sh, div)

def noise_step_q16(+scale_shift: U32) -> P.I64:
  +sh = noise_step_q16.if_13(U32.is_gt(scale_shift, {10 : U32}), scale_shift)
  +div = {P.I64{0, 1} : P.I64}
  +k = {0 : U32}
  noise_step_q16.while_14(U32.to_nat(65536), U32.is_lt(k, sh), k, sh, div)

def draw_block_2x2.if_19(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +c: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      C_remotion_render_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, P.I32.from_u32(1)), P.I32.add(py, P.I32.from_u32(1)), c)
    case False{}:
      Unit{}

def draw_block_2x2.if_18(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +c: C_remotion_render_color.Rgba, +w: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, px, P.I32.add(py, P.I32.from_u32(1)), c)
      draw_block_2x2.if_19(P.I32.is_lt(P.I32.add(px, P.I32.from_u32(1)), w), canvas, px, py, c)
    case False{}:
      Unit{}

def draw_block_2x2.if_21(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +c: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      C_remotion_render_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, P.I32.from_u32(1)), P.I32.add(py, P.I32.from_u32(1)), c)
    case False{}:
      Unit{}

def draw_block_2x2.if_20(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +c: C_remotion_render_color.Rgba, +w: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, px, P.I32.add(py, P.I32.from_u32(1)), c)
      draw_block_2x2.if_21(P.I32.is_lt(P.I32.add(px, P.I32.from_u32(1)), w), canvas, px, py, c)
    case False{}:
      Unit{}

def draw_block_2x2.if_17(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +c: C_remotion_render_color.Rgba, +h: P.I32, +w: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, P.I32.from_u32(1)), py, c)
      draw_block_2x2.if_18(P.I32.is_lt(P.I32.add(py, P.I32.from_u32(1)), h), canvas, px, py, c, w)
    case False{}:
      draw_block_2x2.if_20(P.I32.is_lt(P.I32.add(py, P.I32.from_u32(1)), h), canvas, px, py, c, w)

def draw_block_2x2(+canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +c: C_remotion_render_color.Rgba) -> Unit:
  +w = P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))
  +h = P.I32.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas))
  _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, px, py, c)
  draw_block_2x2.if_17(P.I32.is_lt(P.I32.add(px, P.I32.from_u32(1)), w), canvas, px, py, c, h, w)

def draw_noise_field.while_exit_24(+py: P.I32, +h: P.I32, +step: P.I64, +w: P.I32, +drift_x: P.I64, +drift_y: P.I64, +time_q16: P.I64, +seed: U32, +color_a: C_remotion_render_color.Rgba, +color_b: C_remotion_render_color.Rgba, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def draw_noise_field.while_exit_26(+px: P.I32, +w: P.I32, +step: P.I64, +drift_x: P.I64, +ny: P.I64, +drift_y: P.I64, +time_q16: P.I64, +seed: U32, +color_a: C_remotion_render_color.Rgba, +color_b: C_remotion_render_color.Rgba, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32, +h: P.I32, +_fuel_23: Nat) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(2))
  draw_noise_field.while_23(_fuel_23, P.I32.is_lt(py, h), py, h, step, w, drift_x, drift_y, time_q16, seed, color_a, color_b, alpha, canvas)

def draw_noise_field.while_25(_fuel_25: Nat, _cond: Bool, +px: P.I32, +w: P.I32, +step: P.I64, +drift_x: P.I64, +ny: P.I64, +drift_y: P.I64, +time_q16: P.I64, +seed: U32, +color_a: C_remotion_render_color.Rgba, +color_b: C_remotion_render_color.Rgba, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32, +h: P.I32, +_fuel_23: Nat) -> Unit:
  match _fuel_25 _cond:
    case 0n _:
      draw_noise_field.while_exit_26(px, w, step, drift_x, ny, drift_y, time_q16, seed, color_a, color_b, alpha, canvas, py, h, _fuel_23)
    case 1n+_ False{}:
      draw_noise_field.while_exit_26(px, w, step, drift_x, ny, drift_y, time_q16, seed, color_a, color_b, alpha, canvas, py, h, _fuel_23)
    case 1n+_fuel_25 True{}:
      +nx = P.I64.mul(P.I64.from_i32(px), step)
      +n0 = noise_3d_q16(P.I64.add(nx, drift_x), P.I64.sub(ny, drift_y), time_q16, seed)
      +n1 = noise_2d_q16(P.I64.sub(P.I64.mul(nx, {P.I64{0, 2} : P.I64}), time_q16), P.I64.add(P.I64.mul(ny, {P.I64{0, 2} : P.I64}), drift_x), (seed + {97 : U32} : U32))
      +val = C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.add(P.I64.mul(n0, {P.I64{0, 3} : P.I64}), n1), {P.I64{0, 4} : P.I64}), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +col = C_remotion_render_color.Rgba.with_alpha(C_remotion_render_color.lerp_color(color_a, color_b, val), alpha)
      _ = draw_block_2x2(canvas, px, py, col)
      +px = P.I32.add(px, P.I32.from_u32(2))
      draw_noise_field.while_25(_fuel_25, P.I32.is_lt(px, w), px, w, step, drift_x, ny, drift_y, time_q16, seed, color_a, color_b, alpha, canvas, py, h, _fuel_23)

@unsafe def draw_noise_field.while_23(_fuel_23: Nat, _cond: Bool, +py: P.I32, +h: P.I32, +step: P.I64, +w: P.I32, +drift_x: P.I64, +drift_y: P.I64, +time_q16: P.I64, +seed: U32, +color_a: C_remotion_render_color.Rgba, +color_b: C_remotion_render_color.Rgba, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_23 _cond:
    case 0n _:
      draw_noise_field.while_exit_24(py, h, step, w, drift_x, drift_y, time_q16, seed, color_a, color_b, alpha, canvas)
    case 1n+_ False{}:
      draw_noise_field.while_exit_24(py, h, step, w, drift_x, drift_y, time_q16, seed, color_a, color_b, alpha, canvas)
    case 1n+_fuel_23 True{}:
      +ny = P.I64.mul(P.I64.from_i32(py), step)
      +px = P.I32.from_u32(0)
      draw_noise_field.while_25(U32.to_nat(65536), P.I32.is_lt(px, w), px, w, step, drift_x, ny, drift_y, time_q16, seed, color_a, color_b, alpha, canvas, py, h, _fuel_23)

def draw_noise_field.if_22(cond: Bool, +scale_shift: U32, +canvas: C_remotion_render_canvas.Canvas, +time_q16: P.I64, +seed: U32, +color_a: C_remotion_render_color.Rgba, +color_b: C_remotion_render_color.Rgba, +alpha: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +step = noise_step_q16(scale_shift)
      +w = P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))
      +h = P.I32.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas))
      +drift_x = P.I64.div(time_q16, {P.I64{0, 2} : P.I64})
      +drift_y = P.I64.div(time_q16, {P.I64{0, 3} : P.I64})
      +py = P.I32.from_u32(0)
      draw_noise_field.while_23(U32.to_nat(65536), P.I32.is_lt(py, h), py, h, step, w, drift_x, drift_y, time_q16, seed, color_a, color_b, alpha, canvas)

def draw_noise_field(+canvas: C_remotion_render_canvas.Canvas, +seed: U32, +time_q16: P.I64, +scale_shift: U32, +color_a: C_remotion_render_color.Rgba, +color_b: C_remotion_render_color.Rgba, +alpha: U32) -> Unit:
  draw_noise_field.if_22(((U32.is_eq(alpha, {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), scale_shift, canvas, time_q16, seed, color_a, color_b, alpha)
