import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_core/random.bend as C_remotion_core_random
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/color.bend as C_remotion_render_color

def clamp_axis.if_2(cond: Bool, +lim: P.I64, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I64.to_i32(lim)
    case False{}:
      P.I64.to_i32(v)

def clamp_axis.if_1(cond: Bool, +v: P.I64, +lim: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      clamp_axis.if_2(P.I64.is_gt(v, lim), lim, v)

def clamp_axis(+v: P.I64, +limit: U32) -> P.I32:
  +lim = P.I64.from_u32(limit)
  clamp_axis.if_1(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v, lim)

def scale_u8(+val: U32, +pct: P.I64) -> U32:
  +v = P.I64.div(P.I64.mul(P.I64.from_u32(val), pct), {P.I64{0, 100} : P.I64})
  P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(v, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))

def draw_bloom_ellipse.while_exit_5(+py: P.I32, +y1: P.I32, +cy: P.I32, +ry64: P.I64, +wave_phase: P.I64, +x0: P.I32, +x1: P.I32, +cx: P.I32, +rx64: P.I64, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_bloom_ellipse.while_exit_7(+px: P.I32, +x1: P.I32, +cx: P.I32, +rx64: P.I64, +ny2: P.I64, +wave: P.I64, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32, +color: C_remotion_render_color.Rgba, +y1: P.I32, +_fuel_4: Nat, +cy: P.I32, +ry64: P.I64, +wave_phase: P.I64, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_bloom_ellipse.while_4(_fuel_4, P.I32.is_lt(py, y1), py, y1, cy, ry64, wave_phase, x0, x1, cx, rx64, peak_a, canvas, color)

@unsafe def draw_bloom_ellipse.if_9(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +color: C_remotion_render_color.Rgba, +a: U32, +x1: P.I32, +_fuel_6: Nat, +cx: P.I32, +rx64: P.I64, +ny2: P.I64, +wave: P.I64, +peak_a: U32, +y1: P.I32, +_fuel_4: Nat, +cy: P.I32, +ry64: P.I64, +wave_phase: P.I64, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_canvas.Canvas.blend_pixel_mode(canvas, px, py, C_remotion_render_color.Rgba.with_alpha(color, a), C_remotion_render_color.BlendMode.Screen{})
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_bloom_ellipse.while_6(_fuel_6, P.I32.is_lt(px, x1), px, x1, cx, rx64, ny2, wave, peak_a, canvas, py, color, y1, _fuel_4, cy, ry64, wave_phase, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_bloom_ellipse.while_6(_fuel_6, P.I32.is_lt(px, x1), px, x1, cx, rx64, ny2, wave, peak_a, canvas, py, color, y1, _fuel_4, cy, ry64, wave_phase, x0)

@unsafe def draw_bloom_ellipse.if_8(cond: Bool, +d2: P.I64, +wave: P.I64, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +color: C_remotion_render_color.Rgba, +x1: P.I32, +_fuel_6: Nat, +cx: P.I32, +rx64: P.I64, +ny2: P.I64, +y1: P.I32, +_fuel_4: Nat, +cy: P.I32, +ry64: P.I64, +wave_phase: P.I64, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      +inv = P.I64.div(P.I64.sub({P.I64{0, 65536} : P.I64}, d2), {P.I64{0, 256} : P.I64})
      +fall = P.I64.div(P.I64.mul(inv, inv), {P.I64{0, 256} : P.I64})
      +mod_fall = P.I64.div(P.I64.mul(fall, wave), {P.I64{0, 256} : P.I64})
      +a = P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(P.I64.from_u32(peak_a), mod_fall), {P.I64{0, 256} : P.I64}), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))
      draw_bloom_ellipse.if_9(U32.is_gt(a, {0 : U32}), canvas, px, py, color, a, x1, _fuel_6, cx, rx64, ny2, wave, peak_a, y1, _fuel_4, cy, ry64, wave_phase, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_bloom_ellipse.while_6(_fuel_6, P.I32.is_lt(px, x1), px, x1, cx, rx64, ny2, wave, peak_a, canvas, py, color, y1, _fuel_4, cy, ry64, wave_phase, x0)

@unsafe def draw_bloom_ellipse.while_6(_fuel_6: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +cx: P.I32, +rx64: P.I64, +ny2: P.I64, +wave: P.I64, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32, +color: C_remotion_render_color.Rgba, +y1: P.I32, +_fuel_4: Nat, +cy: P.I32, +ry64: P.I64, +wave_phase: P.I64, +x0: P.I32) -> Unit:
  match _fuel_6 _cond:
    case 0n _:
      draw_bloom_ellipse.while_exit_7(px, x1, cx, rx64, ny2, wave, peak_a, canvas, py, color, y1, _fuel_4, cy, ry64, wave_phase, x0)
    case 1n+_ False{}:
      draw_bloom_ellipse.while_exit_7(px, x1, cx, rx64, ny2, wave, peak_a, canvas, py, color, y1, _fuel_4, cy, ry64, wave_phase, x0)
    case 1n+_fuel_6 True{}:
      +nx = P.I64.div(P.I64.mul(P.I64.from_i32(P.I32.sub(px, cx)), {P.I64{0, 256} : P.I64}), rx64)
      +d2 = P.I64.add(P.I64.mul(nx, nx), ny2)
      draw_bloom_ellipse.if_8(P.I64.is_lt(d2, {P.I64{0, 65536} : P.I64}), d2, wave, peak_a, canvas, px, py, color, x1, _fuel_6, cx, rx64, ny2, y1, _fuel_4, cy, ry64, wave_phase, x0)

@unsafe def draw_bloom_ellipse.while_4(_fuel_4: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +cy: P.I32, +ry64: P.I64, +wave_phase: P.I64, +x0: P.I32, +x1: P.I32, +cx: P.I32, +rx64: P.I64, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  match _fuel_4 _cond:
    case 0n _:
      draw_bloom_ellipse.while_exit_5(py, y1, cy, ry64, wave_phase, x0, x1, cx, rx64, peak_a, canvas, color)
    case 1n+_ False{}:
      draw_bloom_ellipse.while_exit_5(py, y1, cy, ry64, wave_phase, x0, x1, cx, rx64, peak_a, canvas, color)
    case 1n+_fuel_4 True{}:
      +ny = P.I64.div(P.I64.mul(P.I64.from_i32(P.I32.sub(py, cy)), {P.I64{0, 256} : P.I64}), ry64)
      +ny2 = P.I64.mul(ny, ny)
      +wave = P.I64.add({P.I64{0, 224} : P.I64}, P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(P.I64.add(wave_phase, P.I64.mul(P.I64.from_i32(py), {P.I64{0, 320} : P.I64}))), {P.I64{0, 31} : P.I64}), C_remotion_animate_fixed.SCALE()))
      +px = x0
      draw_bloom_ellipse.while_6(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, cx, rx64, ny2, wave, peak_a, canvas, py, color, y1, _fuel_4, cy, ry64, wave_phase, x0)

def draw_bloom_ellipse.if_3(cond: Bool, +rx: P.I32, +ry: P.I32, +cx: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cy: P.I32, +wave_phase: P.I64, +peak_a: U32, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +rx64 = P.I64.from_i32(rx)
      +ry64 = P.I64.from_i32(ry)
      +x0 = clamp_axis(P.I64.sub(P.I64.from_i32(cx), rx64), C_remotion_render_canvas.Canvas.get_width(canvas))
      +x1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(cx), rx64), {P.I64{0, 1} : P.I64}), C_remotion_render_canvas.Canvas.get_width(canvas))
      +y0 = clamp_axis(P.I64.sub(P.I64.from_i32(cy), ry64), C_remotion_render_canvas.Canvas.get_height(canvas))
      +y1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(cy), ry64), {P.I64{0, 1} : P.I64}), C_remotion_render_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_bloom_ellipse.while_4(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, cy, ry64, wave_phase, x0, x1, cx, rx64, peak_a, canvas, color)

def draw_bloom_ellipse(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +rx: P.I32, +ry: P.I32, +color: C_remotion_render_color.Rgba, +peak_a: U32, +wave_phase: P.I64) -> Unit:
  draw_bloom_ellipse.if_3(((P.I32.is_le(rx, P.I32.from_u32(0)) || P.I32.is_le(ry, P.I32.from_u32(0))) || U32.is_eq(peak_a, {0 : U32})), rx, ry, cx, canvas, cy, wave_phase, peak_a, color)

def draw_light_leak.if_10(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +progress_q16: P.I64, +seed: U32, +warm: C_remotion_render_color.Rgba, +intensity: U32, +cool: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +w = P.I64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))
      +h = P.I64.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas))
      +p = C_remotion_animate_fixed.clamp_i64(progress_q16, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +h1 = P.I64.from_u32(U32.and(C_remotion_core_random.random_u32(seed), {65535 : U32}))
      +h2 = P.I64.from_u32(U32.and(C_remotion_core_random.random_u32((seed + {17 : U32} : U32)), {65535 : U32}))
      +s1 = C_remotion_animate_trig.sin_q16(P.I64.add(p, h1))
      +c1 = C_remotion_animate_trig.cos_q16(P.I64.add(P.I64.div(p, {P.I64{0, 2} : P.I64}), h2))
      +sweep_x = P.I64.to_i32(P.I64.div(P.I64.mul(w, P.I64.sub(P.I64.div(P.I64.mul(p, {P.I64{0, 120} : P.I64}), {P.I64{0, 100} : P.I64}), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 10} : P.I64}))), C_remotion_animate_fixed.SCALE()))
      +y_a = P.I64.to_i32(P.I64.add(P.I64.div(h, {P.I64{0, 2} : P.I64}), P.I64.div(P.I64.mul(h, s1), P.I64.mul(C_remotion_animate_fixed.SCALE(), {P.I64{0, 3} : P.I64}))))
      +rx_a = P.I64.to_i32(P.I64.add(P.I64.div(P.I64.mul(w, {P.I64{0, 42} : P.I64}), {P.I64{0, 100} : P.I64}), P.I64.div(P.I64.mul(w, c1), P.I64.mul(C_remotion_animate_fixed.SCALE(), {P.I64{0, 12} : P.I64}))))
      +ry_a = P.I64.to_i32(P.I64.div(P.I64.mul(h, {P.I64{0, 72} : P.I64}), {P.I64{0, 100} : P.I64}))
      _ = draw_bloom_ellipse(canvas, sweep_x, y_a, rx_a, ry_a, warm, intensity, P.I64.add(P.I64.mul(p, {P.I64{0, 2} : P.I64}), h1))
      +cx_b = P.I64.to_i32(P.I64.add(P.I64.sub(w, P.I64.from_i32(sweep_x)), P.I64.div(P.I64.mul(w, c1), P.I64.mul(C_remotion_animate_fixed.SCALE(), {P.I64{0, 6} : P.I64}))))
      +cy_b = P.I64.to_i32(P.I64.sub(P.I64.div(h, {P.I64{0, 2} : P.I64}), P.I64.div(P.I64.mul(h, s1), P.I64.mul(C_remotion_animate_fixed.SCALE(), {P.I64{0, 4} : P.I64}))))
      +rx_b = P.I64.to_i32(P.I64.div(P.I64.mul(w, {P.I64{0, 36} : P.I64}), {P.I64{0, 100} : P.I64}))
      +ry_b = P.I64.to_i32(P.I64.div(P.I64.mul(h, {P.I64{0, 58} : P.I64}), {P.I64{0, 100} : P.I64}))
      _ = draw_bloom_ellipse(canvas, cx_b, cy_b, rx_b, ry_b, cool, scale_u8(intensity, {P.I64{0, 80} : P.I64}), P.I64.add(p, h2))
      +flare_y = P.I64.to_i32(P.I64.add(P.I64.div(h, {P.I64{0, 3} : P.I64}), P.I64.div(P.I64.mul(h, c1), P.I64.mul(C_remotion_animate_fixed.SCALE(), {P.I64{0, 5} : P.I64}))))
      +flare_rx = P.I64.to_i32(P.I64.div(P.I64.mul(w, {P.I64{0, 55} : P.I64}), {P.I64{0, 100} : P.I64}))
      +flare_ry = P.I64.to_i32(P.I64.div(P.I64.mul(h, {P.I64{0, 18} : P.I64}), {P.I64{0, 100} : P.I64}))
      draw_bloom_ellipse(canvas, P.I32.add(sweep_x, P.I64.to_i32(P.I64.div(w, {P.I64{0, 10} : P.I64}))), flare_y, flare_rx, flare_ry, warm, scale_u8(intensity, {P.I64{0, 55} : P.I64}), P.I64.mul(p, {P.I64{0, 3} : P.I64}))

def draw_light_leak(+canvas: C_remotion_render_canvas.Canvas, +seed: U32, +progress_q16: P.I64, +warm: C_remotion_render_color.Rgba, +cool: C_remotion_render_color.Rgba, +intensity: U32) -> Unit:
  draw_light_leak.if_10(((U32.is_eq(intensity, {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), canvas, progress_q16, seed, warm, intensity, cool)
