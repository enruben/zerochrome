import Base
import ../../rt/prim.bend as P
import ./props.bend as M_props
import ../remotion_animate/easing.bend as C_remotion_animate_easing
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/spring.bend as C_remotion_animate_spring
import ../remotion_animate/interpolate.bend as C_remotion_animate_interpolate
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_core/sequence.bend as C_remotion_core_sequence
import ../remotion_core/random.bend as C_remotion_core_random
import ../remotion_core/layout.bend as C_remotion_core_layout
import ../remotion_render/audio.bend as C_remotion_render_audio
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/captions.bend as C_remotion_render_captions
import ../remotion_render/paths.bend as C_remotion_render_paths
import ../remotion_render/transitions.bend as C_remotion_render_transitions
import ../remotion_render/filters.bend as C_remotion_render_filters
import ../remotion_render/shapes.bend as C_remotion_render_shapes
import ../remotion_render/text.bend as C_remotion_render_text

def WIDTH() -> U32:
  {640 : U32}

def HEIGHT() -> U32:
  {360 : U32}

def FPS() -> U32:
  {30 : U32}

def DURATION() -> U32:
  {150 : U32}

def FRAME_BYTES() -> P.U64:
  {P.U64{0, 691200} : P.U64}

def AUDIO_SAMPLE_RATE() -> U32:
  {44100 : U32}

def AUDIO_SAMPLES_PER_FRAME() -> U32:
  {1470 : U32}

def AUDIO_STEREO_SAMPLES_PER_FRAME() -> P.U64:
  {P.U64{0, 2940} : P.U64}

def q16_to_alpha(+q: P.I64) -> U32:
  +c = C_remotion_animate_fixed.clamp_i64(q, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  P.I64.to_u32(P.I64.div(P.I64.mul(c, {P.I64{0, 255} : P.I64}), C_remotion_animate_fixed.SCALE()))

def delayed_spring.if_1(cond: Bool, +local: U32, +delay: U32, +cfg: C_remotion_animate_spring.SpringConfig) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      C_remotion_animate_spring.spring((local - delay : U32), FPS(), cfg)

def delayed_spring(+local: U32, +delay: U32, +cfg: C_remotion_animate_spring.SpringConfig) -> P.I64:
  delayed_spring.if_1(U32.is_lt(local, delay), local, delay, cfg)

def draw_circle_blend.if_3(cond: Bool, +r2_out: P.I32, +r2_in: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.sub(r2_out, r2_in)
    case False{}:
      P.I32.from_u32(1)

def draw_circle_blend.while_exit_5(+dy: P.I32, +r: P.I32, +r2_out: P.I32, +r2_in: P.I32, +color: C_remotion_render_color.Rgba, +span: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +mode: C_remotion_render_color.BlendMode) -> Unit:
  Unit{}

@unsafe def draw_circle_blend.while_exit_7(+dx: P.I32, +r: P.I32, +dy: P.I32, +r2_out: P.I32, +r2_in: P.I32, +color: C_remotion_render_color.Rgba, +span: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +mode: C_remotion_render_color.BlendMode, +_fuel_4: Nat) -> Unit:
  +dy = P.I32.add(dy, P.I32.from_u32(1))
  draw_circle_blend.while_4(_fuel_4, P.I32.is_le(dy, r), dy, r, r2_out, r2_in, color, span, canvas, cx, cy, mode)

def draw_circle_blend.if_9(cond: Bool, +color: C_remotion_render_color.Rgba, +r2_out: P.I32, +d2: P.I32, +span: P.I32) -> U32:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.get_a(color)
    case False{}:
      P.I32.to_u32(P.I32.div(P.I32.mul(P.I32.from_u32(C_remotion_render_color.Rgba.get_a(color)), P.I32.sub(r2_out, d2)), span))

@unsafe def draw_circle_blend.if_8(cond: Bool, +d2: P.I32, +r2_in: P.I32, +color: C_remotion_render_color.Rgba, +r2_out: P.I32, +span: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +dx: P.I32, +cy: P.I32, +dy: P.I32, +mode: C_remotion_render_color.BlendMode, +r: P.I32, +_fuel_6: Nat, +_fuel_4: Nat) -> Unit:
  match cond:
    case True{}:
      +a = draw_circle_blend.if_9(P.I32.is_le(d2, r2_in), color, r2_out, d2, span)
      _ = C_remotion_render_canvas.Canvas.blend_pixel_mode(canvas, P.I32.add(cx, dx), P.I32.add(cy, dy), C_remotion_render_color.Rgba.with_alpha(color, a), mode)
      +dx = P.I32.add(dx, P.I32.from_u32(1))
      draw_circle_blend.while_6(_fuel_6, P.I32.is_le(dx, r), dx, r, dy, r2_out, r2_in, color, span, canvas, cx, cy, mode, _fuel_4)
    case False{}:
      +dx = P.I32.add(dx, P.I32.from_u32(1))
      draw_circle_blend.while_6(_fuel_6, P.I32.is_le(dx, r), dx, r, dy, r2_out, r2_in, color, span, canvas, cx, cy, mode, _fuel_4)

@unsafe def draw_circle_blend.while_6(_fuel_6: Nat, _cond: Bool, +dx: P.I32, +r: P.I32, +dy: P.I32, +r2_out: P.I32, +r2_in: P.I32, +color: C_remotion_render_color.Rgba, +span: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +mode: C_remotion_render_color.BlendMode, +_fuel_4: Nat) -> Unit:
  match _fuel_6 _cond:
    case 0n _:
      draw_circle_blend.while_exit_7(dx, r, dy, r2_out, r2_in, color, span, canvas, cx, cy, mode, _fuel_4)
    case 1n+_ False{}:
      draw_circle_blend.while_exit_7(dx, r, dy, r2_out, r2_in, color, span, canvas, cx, cy, mode, _fuel_4)
    case 1n+_fuel_6 True{}:
      +d2 = P.I32.add(P.I32.mul(dx, dx), P.I32.mul(dy, dy))
      draw_circle_blend.if_8(P.I32.is_le(d2, r2_out), d2, r2_in, color, r2_out, span, canvas, cx, dx, cy, dy, mode, r, _fuel_6, _fuel_4)

@unsafe def draw_circle_blend.while_4(_fuel_4: Nat, _cond: Bool, +dy: P.I32, +r: P.I32, +r2_out: P.I32, +r2_in: P.I32, +color: C_remotion_render_color.Rgba, +span: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +mode: C_remotion_render_color.BlendMode) -> Unit:
  match _fuel_4 _cond:
    case 0n _:
      draw_circle_blend.while_exit_5(dy, r, r2_out, r2_in, color, span, canvas, cx, cy, mode)
    case 1n+_ False{}:
      draw_circle_blend.while_exit_5(dy, r, r2_out, r2_in, color, span, canvas, cx, cy, mode)
    case 1n+_fuel_4 True{}:
      +dx = P.I32.neg(r)
      draw_circle_blend.while_6(U32.to_nat(65536), P.I32.is_le(dx, r), dx, r, dy, r2_out, r2_in, color, span, canvas, cx, cy, mode, _fuel_4)

def draw_circle_blend.if_2(cond: Bool, +r: P.I32, +color: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +mode: C_remotion_render_color.BlendMode) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r2_in = P.I32.mul(P.I32.sub(r, P.I32.from_u32(1)), P.I32.sub(r, P.I32.from_u32(1)))
      +r2_out = P.I32.mul(r, r)
      +span = draw_circle_blend.if_3(P.I32.is_gt(r2_out, r2_in), r2_out, r2_in)
      +dy = P.I32.neg(r)
      draw_circle_blend.while_4(U32.to_nat(65536), P.I32.is_le(dy, r), dy, r, r2_out, r2_in, color, span, canvas, cx, cy, mode)

def draw_circle_blend(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +r: P.I32, +color: C_remotion_render_color.Rgba, +mode: C_remotion_render_color.BlendMode) -> Unit:
  draw_circle_blend.if_2(P.I32.is_le(r, P.I32.from_u32(0)), r, color, canvas, cx, cy, mode)

def draw_starfield.while_exit_11(+i: U32, +local: U32, +accent: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

def draw_starfield.if_12(cond: Bool, +phase: U32) -> U32:
  match cond:
    case True{}:
      phase
    case False{}:
      ({17 : U32} - phase : U32)

def draw_starfield.if_13(cond: Bool, +accent: C_remotion_render_color.Rgba, +alpha: U32) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.with_alpha(C_remotion_render_color.lerp_color(accent, C_remotion_render_color.Rgba.rgb({248 : U32}, {250 : U32}, {252 : U32}), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64})), alpha)
    case False{}:
      C_remotion_render_color.Rgba.rgba({226 : U32}, {232 : U32}, {240 : U32}, alpha)

@unsafe def draw_starfield.if_14(cond: Bool, +col: C_remotion_render_color.Rgba, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +sx: P.I32, +sy: P.I32, +i: U32, +_fuel_10: Nat, +local: U32, +accent: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      +dim = C_remotion_render_color.Rgba.with_alpha(col, (alpha / {2 : U32} : U32))
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, P.I32.add(sx, P.I32.from_u32(1)), sy, dim)
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, P.I32.sub(sx, P.I32.from_u32(1)), sy, dim)
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, sx, P.I32.add(sy, P.I32.from_u32(1)), dim)
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, sx, P.I32.sub(sy, P.I32.from_u32(1)), dim)
      +i = (i + {1 : U32} : U32)
      draw_starfield.while_10(_fuel_10, U32.is_lt(i, {48 : U32}), i, local, accent, canvas)
    case False{}:
      +i = (i + {1 : U32} : U32)
      draw_starfield.while_10(_fuel_10, U32.is_lt(i, {48 : U32}), i, local, accent, canvas)

@unsafe def draw_starfield.while_10(_fuel_10: Nat, _cond: Bool, +i: U32, +local: U32, +accent: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_10 _cond:
    case 0n _:
      draw_starfield.while_exit_11(i, local, accent, canvas)
    case 1n+_ False{}:
      draw_starfield.while_exit_11(i, local, accent, canvas)
    case 1n+_fuel_10 True{}:
      +sx = C_remotion_core_random.random_range(((i * {19 : U32} : U32) + {11 : U32} : U32), P.I32.from_u32(14), P.I32.from_u32(625))
      +sy = C_remotion_core_random.random_range(((i * {37 : U32} : U32) + {29 : U32} : U32), P.I32.from_u32(12), P.I32.from_u32(336))
      +phase = ((local + (i * {5 : U32} : U32) : U32) % {18 : U32} : U32)
      +pulse = draw_starfield.if_12(U32.is_lt(phase, {9 : U32}), phase)
      +alpha = ({56 : U32} + (pulse * {21 : U32} : U32) : U32)
      +col = draw_starfield.if_13(U32.is_eq((i % {3 : U32} : U32), {0 : U32}), accent, alpha)
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, sx, sy, col)
      draw_starfield.if_14(U32.is_eq((i % {4 : U32} : U32), {0 : U32}), col, alpha, canvas, sx, sy, i, _fuel_10, local, accent)

def draw_starfield(+canvas: C_remotion_render_canvas.Canvas, +local: U32, +accent: C_remotion_render_color.Rgba) -> Unit:
  +i = {0 : U32}
  draw_starfield.while_10(U32.to_nat(65536), U32.is_lt(i, {48 : U32}), i, local, accent, canvas)

def draw_hero_emblem.if_16(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +cx: U32, +cy: U32) -> Unit:
  match cond:
    case True{}:
      C_remotion_render_shapes.draw_triangle(canvas, P.I32.from_u32((cx - {14 : U32} : U32)), P.I32.from_u32((cy - {16 : U32} : U32)), P.I32.from_u32((cx - {14 : U32} : U32)), P.I32.from_u32((cy + {16 : U32} : U32)), P.I32.from_u32((cx + {20 : U32} : U32)), P.I32.from_u32(cy), C_remotion_render_color.Rgba.rgb({255 : U32}, {255 : U32}, {255 : U32}))
    case False{}:
      Unit{}

def draw_hero_emblem.if_15(cond: Bool, +pill_w: P.I32, +pill_h: P.I32, +canvas: C_remotion_render_canvas.Canvas, +accent: C_remotion_render_color.Rgba, +cx: U32, +cy: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +box_r = C_remotion_core_layout.center_in(C_remotion_core_layout.Rect.new(P.I32.from_u32(250), P.I32.from_u32(44), P.I32.from_u32(140), P.I32.from_u32(72)), pill_w, pill_h)
      _ = C_remotion_render_shapes.draw_shadow_rect(canvas, P.I32.add(C_remotion_core_layout.Rect.get_x(box_r), P.I32.from_u32(2)), P.I32.add(C_remotion_core_layout.Rect.get_y(box_r), P.I32.from_u32(4)), C_remotion_core_layout.Rect.get_w(box_r), C_remotion_core_layout.Rect.get_h(box_r), P.I32.from_u32(16), P.I32.from_u32(10), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {120 : U32}))
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, C_remotion_core_layout.Rect.get_x(box_r), C_remotion_core_layout.Rect.get_y(box_r), C_remotion_core_layout.Rect.get_w(box_r), C_remotion_core_layout.Rect.get_h(box_r), P.I32.from_u32(16), accent)
      _ = C_remotion_render_shapes.draw_rect_outline(canvas, P.I32.add(C_remotion_core_layout.Rect.get_x(box_r), P.I32.from_u32(4)), P.I32.add(C_remotion_core_layout.Rect.get_y(box_r), P.I32.from_u32(4)), P.I32.sub(C_remotion_core_layout.Rect.get_w(box_r), P.I32.from_u32(8)), P.I32.sub(C_remotion_core_layout.Rect.get_h(box_r), P.I32.from_u32(8)), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({226 : U32}, {232 : U32}, {240 : U32}, {150 : U32}))
      draw_hero_emblem.if_16(P.I32.is_ge(pill_w, P.I32.from_u32(64)), canvas, cx, cy)

def draw_hero_emblem(+canvas: C_remotion_render_canvas.Canvas, +local: U32, +accent: C_remotion_render_color.Rgba) -> Unit:
  +cx = {320 : U32}
  +cy = {80 : U32}
  +angle = P.I64.mul(P.I64.from_u32(local), P.I64.div(C_remotion_animate_trig.TURN_Q16(), {P.I64{0, 96} : P.I64}))
  _ = C_remotion_render_shapes.draw_star(canvas, P.I32.from_u32(cx), P.I32.from_u32(cy), P.I32.from_u32(52), P.I32.from_u32(24), {5 : U32}, angle, C_remotion_render_color.Rgba.with_alpha(accent, {85 : U32}))
  _ = C_remotion_render_shapes.draw_star(canvas, P.I32.from_u32(cx), P.I32.from_u32(cy), P.I32.from_u32(38), P.I32.from_u32(18), {5 : U32}, P.I64.mul(P.I64.neg(angle), {P.I64{0, 2} : P.I64}), C_remotion_render_color.Rgba.rgba({34 : U32}, {211 : U32}, {238 : U32}, {70 : U32}))
  +s = C_remotion_animate_fixed.clamp_i64(C_remotion_animate_spring.spring(local, FPS(), C_remotion_animate_spring.SpringConfig.snappy()), {P.I64{0, 0} : P.I64}, P.I64.add(C_remotion_animate_fixed.SCALE(), {P.I64{0, 12000} : P.I64}))
  +pill_w = C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(108)), s))
  +pill_h = C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(62)), s))
  draw_hero_emblem.if_15((P.I32.is_lt(pill_w, P.I32.from_u32(14)) || P.I32.is_lt(pill_h, P.I32.from_u32(12))), pill_w, pill_h, canvas, accent, cx, cy)

def draw_hero_wave(+canvas: C_remotion_render_canvas.Canvas, +local: U32, +accent: C_remotion_render_color.Rgba) -> Unit:
  +prog = C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.CubicOut{}, C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(local), {P.I64{0, 4} : P.I64}, {P.I64{0, 30} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +wave_a = {Con{C_remotion_render_paths.PathCmd.MoveTo({56 : U32}, {286 : U32}), Con{C_remotion_render_paths.PathCmd.CubicTo({160 : U32}, {256 : U32}, {250 : U32}, {308 : U32}, {320 : U32}, {284 : U32}), Con{C_remotion_render_paths.PathCmd.CubicTo({390 : U32}, {260 : U32}, {480 : U32}, {308 : U32}, {584 : U32}, {282 : U32}), {Nil{} : List<&2, U32>}}}} : List<&2, U32>}
  +wave_b = {Con{C_remotion_render_paths.PathCmd.MoveTo({76 : U32}, {294 : U32}), Con{C_remotion_render_paths.PathCmd.CubicTo({180 : U32}, {314 : U32}, {270 : U32}, {264 : U32}, {340 : U32}, {290 : U32}), Con{C_remotion_render_paths.PathCmd.CubicTo({410 : U32}, {312 : U32}, {496 : U32}, {266 : U32}, {564 : U32}, {292 : U32}), {Nil{} : List<&2, U32>}}}} : List<&2, U32>}
  _ = C_remotion_render_paths.draw_path_stroke(canvas, {Nil{} : List<&2, C_remotion_render_paths.PathCmd>}, P.I32.from_u32(3), C_remotion_render_color.Rgba.with_alpha(accent, {210 : U32}), prog)
  C_remotion_render_paths.draw_path_stroke(canvas, {Nil{} : List<&2, C_remotion_render_paths.PathCmd>}, P.I32.from_u32(2), C_remotion_render_color.Rgba.rgba({34 : U32}, {211 : U32}, {238 : U32}, {175 : U32}), prog)

def draw_hero_text(+canvas: C_remotion_render_canvas.Canvas, +local: U32, +props: M_props.RenderProps, +accent: C_remotion_render_color.Rgba) -> Unit:
  +title = M_props.RenderProps.title_slice(props)
  +s1 = delayed_spring(local, {3 : U32}, C_remotion_animate_spring.SpringConfig.snappy())
  +sc1 = C_remotion_render_text.fit_text_scale(P.U64.from_u32(P.List.len_u32(U32, title)), P.I32.from_u32(560), P.I32.from_u32(5))
  +y1 = P.I32.sub(P.I32.from_u32(152), C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(22)), s1)))
  +a1 = q16_to_alpha(s1)
  _ = C_remotion_render_text.draw_text_centered_smooth(canvas, title, P.I32.from_u32(320), y1, sc1, C_remotion_render_color.Rgba.rgba({248 : U32}, {250 : U32}, {252 : U32}, a1), C_remotion_render_color.Rgba.rgba({4 : U32}, {6 : U32}, {18 : U32}, a1))
  +sub = M_props.RenderProps.subtitle_slice(props)
  +s2 = delayed_spring(local, {7 : U32}, C_remotion_animate_spring.SpringConfig.snappy())
  +sc2 = C_remotion_render_text.fit_text_scale(P.U64.from_u32(P.List.len_u32(U32, sub)), P.I32.from_u32(520), P.I32.from_u32(3))
  +y2 = P.I32.sub(P.I32.from_u32(204), C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(20)), s2)))
  +a2 = q16_to_alpha(s2)
  +sub_col = C_remotion_render_color.Rgba.with_alpha(C_remotion_render_color.lerp_color(C_remotion_render_color.Rgba.rgb({34 : U32}, {211 : U32}, {238 : U32}), accent, P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 4} : P.I64})), a2)
  _ = C_remotion_render_text.draw_text_centered_smooth(canvas, sub, P.I32.from_u32(320), y2, sc2, sub_col, C_remotion_render_color.Rgba.rgba({4 : U32}, {6 : U32}, {18 : U32}, a2))
  +tag = M_props.RenderProps.tagline_slice(props)
  +t3 = C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.CubicOut{}, C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(local), {P.I64{0, 12} : P.I64}, {P.I64{0, 28} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +sc3 = C_remotion_render_text.fit_text_scale(P.U64.from_u32(P.List.len_u32(U32, tag)), P.I32.from_u32(560), P.I32.from_u32(2))
  +a3 = q16_to_alpha(t3)
  C_remotion_render_text.draw_text_centered_shadow(canvas, tag, P.I32.from_u32(320), P.I32.from_u32(240), sc3, C_remotion_render_color.Rgba.rgba({203 : U32}, {213 : U32}, {225 : U32}, a3), C_remotion_render_color.Rgba.rgba({4 : U32}, {6 : U32}, {18 : U32}, a3))

def render_scene_hero(+pixels: List<&2, U32>, +local: U32, +props: M_props.RenderProps) -> Unit:
  +canvas = C_remotion_render_canvas.Canvas.new(M_props.RenderProps.get_width(props), M_props.RenderProps.get_height(props), pixels)
  +accent = C_remotion_render_color.Rgba.rgb(M_props.RenderProps.get_accent_r(props), M_props.RenderProps.get_accent_g(props), M_props.RenderProps.get_accent_b(props))
  +bg_top = C_remotion_render_color.lerp_color(C_remotion_render_color.Rgba.rgb({12 : U32}, {10 : U32}, {32 : U32}), accent, P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 6} : P.I64}))
  _ = C_remotion_render_canvas.Canvas.fill_linear_gradient_v(canvas, bg_top, C_remotion_render_color.Rgba.rgb({5 : U32}, {8 : U32}, {22 : U32}))
  +glow_s = C_remotion_animate_fixed.clamp_i64(C_remotion_animate_spring.spring(local, FPS(), C_remotion_animate_spring.SpringConfig.smooth()), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +glow_r = P.I32.add(P.I32.from_u32(110), C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(96)), glow_s)))
  _ = C_remotion_render_canvas.Canvas.fill_radial_glow(canvas, P.I32.from_u32(320), P.I32.from_u32(146), glow_r, C_remotion_render_color.Rgba.with_alpha(accent, {115 : U32}))
  _ = C_remotion_render_canvas.Canvas.fill_radial_glow(canvas, P.I32.from_u32(520), P.I32.from_u32(74), P.I32.from_u32(110), C_remotion_render_color.Rgba.rgba({34 : U32}, {211 : U32}, {238 : U32}, {55 : U32}))
  _ = draw_starfield({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, local, accent)
  _ = draw_hero_emblem({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, local, accent)
  _ = draw_hero_text({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, local, props, accent)
  draw_hero_wave({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, local, accent)

def draw_lab_track.if_17(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +bar_x: P.I32, +bar_y: P.I32, +fill_w: P.I32, +bar_h: U32, +accent: C_remotion_render_color.Rgba, +val_q16: P.I64, +bar_w: P.I32, +row: C_remotion_core_layout.Rect) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, bar_x, bar_y, fill_w, P.I32.from_u32(bar_h), P.I32.from_u32(11), accent)
      +orb_q16 = C_remotion_animate_fixed.clamp_i64(val_q16, {P.I64{0, 0} : P.I64}, P.I64.add(C_remotion_animate_fixed.SCALE(), {P.I64{0, 10000} : P.I64}))
      +orb_x = P.I32.add(bar_x, C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(bar_w), orb_q16)))
      +orb_y = C_remotion_core_layout.Rect.center_y(row)
      _ = draw_circle_blend(canvas, orb_x, orb_y, P.I32.from_u32(15), C_remotion_render_color.Rgba.with_alpha(accent, {110 : U32}), C_remotion_render_color.BlendMode.Screen{})
      _ = C_remotion_render_shapes.draw_circle_aa(canvas, orb_x, orb_y, P.I32.from_u32(8), accent)
      C_remotion_render_shapes.draw_circle_aa(canvas, orb_x, orb_y, P.I32.from_u32(3), C_remotion_render_color.Rgba.rgb({255 : U32}, {255 : U32}, {255 : U32}))
    case False{}:
      +orb_q16 = C_remotion_animate_fixed.clamp_i64(val_q16, {P.I64{0, 0} : P.I64}, P.I64.add(C_remotion_animate_fixed.SCALE(), {P.I64{0, 10000} : P.I64}))
      +orb_x = P.I32.add(bar_x, C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(bar_w), orb_q16)))
      +orb_y = C_remotion_core_layout.Rect.center_y(row)
      _ = draw_circle_blend(canvas, orb_x, orb_y, P.I32.from_u32(15), C_remotion_render_color.Rgba.with_alpha(accent, {110 : U32}), C_remotion_render_color.BlendMode.Screen{})
      _ = C_remotion_render_shapes.draw_circle_aa(canvas, orb_x, orb_y, P.I32.from_u32(8), accent)
      C_remotion_render_shapes.draw_circle_aa(canvas, orb_x, orb_y, P.I32.from_u32(3), C_remotion_render_color.Rgba.rgb({255 : U32}, {255 : U32}, {255 : U32}))

def draw_lab_track(+canvas: C_remotion_render_canvas.Canvas, +row: C_remotion_core_layout.Rect, +label: List<&2, U32>, +val_q16: P.I64, +accent: C_remotion_render_color.Rgba) -> Unit:
  +text_y = P.I32.sub(C_remotion_core_layout.Rect.center_y(row), P.I32.from_u32(7))
  _ = C_remotion_render_text.draw_text_shadow(canvas, label, C_remotion_core_layout.Rect.get_x(row), text_y, P.I32.from_u32(2), C_remotion_render_color.Rgba.rgb({226 : U32}, {232 : U32}, {240 : U32}), C_remotion_render_color.Rgba.rgba({4 : U32}, {6 : U32}, {16 : U32}, {190 : U32}))
  +bar_x = P.I32.add(C_remotion_core_layout.Rect.get_x(row), P.I32.from_u32(106))
  +bar_w = P.I32.sub(C_remotion_core_layout.Rect.get_w(row), P.I32.from_u32(116))
  +bar_h = {22 : U32}
  +bar_y = P.I32.sub(C_remotion_core_layout.Rect.center_y(row), P.I32.from_u32((bar_h / {2 : U32} : U32)))
  _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, bar_x, bar_y, bar_w, P.I32.from_u32(bar_h), P.I32.from_u32(11), C_remotion_render_color.Rgba.rgb({24 : U32}, {34 : U32}, {54 : U32}))
  +fill_q16 = C_remotion_animate_fixed.clamp_i64(val_q16, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +fill_w = C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(bar_w), fill_q16))
  draw_lab_track.if_17(P.I32.is_gt(fill_w, P.I32.from_u32(4)), canvas, bar_x, bar_y, fill_w, bar_h, accent, val_q16, bar_w, row)

def draw_bezier_card.while_exit_19(+g: P.I32, +plot: C_remotion_core_layout.Rect, +canvas: C_remotion_render_canvas.Canvas, +accent: C_remotion_render_color.Rgba, +t_q16: P.I64) -> Unit:
  +p0x = P.I32.add(C_remotion_core_layout.Rect.get_x(plot), P.I32.from_u32(6))
  +p0y = P.I32.sub(C_remotion_core_layout.Rect.bottom(plot), P.I32.from_u32(8))
  +p3x = P.I32.sub(C_remotion_core_layout.Rect.right(plot), P.I32.from_u32(6))
  +p3y = P.I32.add(C_remotion_core_layout.Rect.get_y(plot), P.I32.from_u32(8))
  +c1x = P.I32.add(C_remotion_core_layout.Rect.get_x(plot), P.I32.div(C_remotion_core_layout.Rect.get_w(plot), P.I32.from_u32(3)))
  +c2x = P.I32.sub(C_remotion_core_layout.Rect.right(plot), P.I32.div(C_remotion_core_layout.Rect.get_w(plot), P.I32.from_u32(3)))
  _ = C_remotion_render_shapes.draw_line(canvas, p0x, p0y, c1x, p0y, P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({148 : U32}, {163 : U32}, {184 : U32}, {120 : U32}))
  _ = C_remotion_render_shapes.draw_line(canvas, p3x, p3y, c2x, p3y, P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({148 : U32}, {163 : U32}, {184 : U32}, {120 : U32}))
  +curve = {Con{C_remotion_render_paths.PathCmd.MoveTo(p0x, p0y), Con{C_remotion_render_paths.PathCmd.CubicTo(c1x, p0y, c2x, p3y, p3x, p3y), {Nil{} : List<&2, U32>}}} : List<&2, U32>}
  _ = C_remotion_render_paths.draw_path_stroke(canvas, {Nil{} : List<&2, C_remotion_render_paths.PathCmd>}, P.I32.from_u32(3), accent, t_q16)
  _ = C_remotion_render_shapes.draw_circle_aa(canvas, p0x, p0y, P.I32.from_u32(4), C_remotion_render_color.Rgba.rgb({56 : U32}, {189 : U32}, {248 : U32}))
  C_remotion_render_shapes.draw_circle_aa(canvas, p3x, p3y, P.I32.from_u32(4), C_remotion_render_color.Rgba.rgb({52 : U32}, {211 : U32}, {153 : U32}))

def draw_bezier_card.while_18(_fuel_18: Nat, _cond: Bool, +g: P.I32, +plot: C_remotion_core_layout.Rect, +canvas: C_remotion_render_canvas.Canvas, +accent: C_remotion_render_color.Rgba, +t_q16: P.I64) -> Unit:
  match _fuel_18 _cond:
    case 0n _:
      draw_bezier_card.while_exit_19(g, plot, canvas, accent, t_q16)
    case 1n+_ False{}:
      draw_bezier_card.while_exit_19(g, plot, canvas, accent, t_q16)
    case 1n+_fuel_18 True{}:
      +gx = P.I32.add(C_remotion_core_layout.Rect.get_x(plot), P.I32.div(P.I32.mul(C_remotion_core_layout.Rect.get_w(plot), g), P.I32.from_u32(4)))
      +gy = P.I32.add(C_remotion_core_layout.Rect.get_y(plot), P.I32.div(P.I32.mul(C_remotion_core_layout.Rect.get_h(plot), g), P.I32.from_u32(4)))
      _ = C_remotion_render_shapes.draw_line(canvas, gx, C_remotion_core_layout.Rect.get_y(plot), gx, C_remotion_core_layout.Rect.bottom(plot), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({51 : U32}, {65 : U32}, {85 : U32}, {110 : U32}))
      _ = C_remotion_render_shapes.draw_line(canvas, C_remotion_core_layout.Rect.get_x(plot), gy, C_remotion_core_layout.Rect.right(plot), gy, P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({51 : U32}, {65 : U32}, {85 : U32}, {110 : U32}))
      +g = P.I32.add(g, P.I32.from_u32(1))
      draw_bezier_card.while_18(_fuel_18, P.I32.is_le(g, P.I32.from_u32(4)), g, plot, canvas, accent, t_q16)

def draw_bezier_card(+canvas: C_remotion_render_canvas.Canvas, +card: C_remotion_core_layout.Rect, +t_q16: P.I64, +accent: C_remotion_render_color.Rgba) -> Unit:
  _ = C_remotion_render_shapes.draw_shadow_rect(canvas, P.I32.add(C_remotion_core_layout.Rect.get_x(card), P.I32.from_u32(2)), P.I32.add(C_remotion_core_layout.Rect.get_y(card), P.I32.from_u32(4)), C_remotion_core_layout.Rect.get_w(card), C_remotion_core_layout.Rect.get_h(card), P.I32.from_u32(12), P.I32.from_u32(8), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {125 : U32}))
  _ = C_remotion_render_filters.box_blur_rect(canvas, C_remotion_core_layout.Rect.get_x(card), C_remotion_core_layout.Rect.get_y(card), C_remotion_core_layout.Rect.get_w(card), C_remotion_core_layout.Rect.get_h(card), P.I32.from_u32(4))
  _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, C_remotion_core_layout.Rect.get_x(card), C_remotion_core_layout.Rect.get_y(card), C_remotion_core_layout.Rect.get_w(card), C_remotion_core_layout.Rect.get_h(card), P.I32.from_u32(12), C_remotion_render_color.Rgba.rgba({16 : U32}, {24 : U32}, {42 : U32}, {185 : U32}))
  _ = C_remotion_render_shapes.draw_rect_outline(canvas, C_remotion_core_layout.Rect.get_x(card), C_remotion_core_layout.Rect.get_y(card), C_remotion_core_layout.Rect.get_w(card), C_remotion_core_layout.Rect.get_h(card), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({71 : U32}, {85 : U32}, {105 : U32}, {170 : U32}))
  _ = C_remotion_render_text.draw_text_centered(canvas, {Nil{} : List<&2, U32>}, C_remotion_core_layout.Rect.center_x(card), P.I32.add(C_remotion_core_layout.Rect.get_y(card), P.I32.from_u32(12)), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgb({148 : U32}, {163 : U32}, {184 : U32}))
  +plot = C_remotion_core_layout.Rect.inset(card, P.I32.from_u32(18), P.I32.from_u32(34))
  +g = P.I32.from_u32(0)
  draw_bezier_card.while_18(U32.to_nat(65536), P.I32.is_le(g, P.I32.from_u32(4)), g, plot, canvas, accent, t_q16)

def render_scene_lab(+pixels: List<&2, U32>, +local: U32, +global_frame: U32, +props: M_props.RenderProps) -> Unit:
  +canvas = C_remotion_render_canvas.Canvas.new(M_props.RenderProps.get_width(props), M_props.RenderProps.get_height(props), pixels)
  +accent = C_remotion_render_color.Rgba.rgb(M_props.RenderProps.get_accent_r(props), M_props.RenderProps.get_accent_g(props), M_props.RenderProps.get_accent_b(props))
  _ = C_remotion_render_canvas.Canvas.fill_linear_gradient_v(canvas, C_remotion_render_color.Rgba.rgb({13 : U32}, {20 : U32}, {38 : U32}), C_remotion_render_color.Rgba.rgb({7 : U32}, {11 : U32}, {24 : U32}))
  _ = C_remotion_render_canvas.Canvas.fill_radial_glow(canvas, P.I32.from_u32(520), P.I32.from_u32(175), P.I32.from_u32(160), C_remotion_render_color.Rgba.with_alpha(accent, {75 : U32}))
  _ = C_remotion_render_canvas.Canvas.fill_radial_glow(canvas, P.I32.from_u32(450), P.I32.from_u32(105), P.I32.from_u32(90), C_remotion_render_color.Rgba.rgba({34 : U32}, {211 : U32}, {238 : U32}, {70 : U32}))
  _ = C_remotion_render_text.draw_text_centered_shadow({0 : U32}, {Nil{} : List<&2, U32>}, P.I32.from_u32(320), P.I32.from_u32(14), P.I32.from_u32(2), C_remotion_render_color.Rgba.rgb({241 : U32}, {245 : U32}, {249 : U32}), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {180 : U32}))
  _ = C_remotion_render_shapes.draw_rect({0 : U32}, P.I32.from_u32(24), P.I32.from_u32(38), P.I32.from_u32(592), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({71 : U32}, {85 : U32}, {105 : U32}, {160 : U32}))
  +tracks_box = C_remotion_core_layout.Rect.new(P.I32.from_u32(24), P.I32.from_u32(52), P.I32.from_u32(360), P.I32.from_u32(218))
  +t = C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(local), {P.I64{0, 2} : P.I64}, {P.I64{0, 36} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +r0 = C_remotion_core_layout.flex_col_item(tracks_box, {4 : U32}, P.I32.from_u32(10), {0 : U32})
  +r1 = C_remotion_core_layout.flex_col_item(tracks_box, {4 : U32}, P.I32.from_u32(10), {1 : U32})
  +r2 = C_remotion_core_layout.flex_col_item(tracks_box, {4 : U32}, P.I32.from_u32(10), {2 : U32})
  +r3 = C_remotion_core_layout.flex_col_item(tracks_box, {4 : U32}, P.I32.from_u32(10), {3 : U32})
  _ = draw_lab_track({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, r0, {Nil{} : List<&2, U32>}, C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.Linear{}, t), C_remotion_render_color.Rgba.rgb({56 : U32}, {189 : U32}, {248 : U32}))
  _ = draw_lab_track({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, r1, {Nil{} : List<&2, U32>}, C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.QuadOut{}, t), C_remotion_render_color.Rgba.rgb({52 : U32}, {211 : U32}, {153 : U32}))
  _ = draw_lab_track({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, r2, {Nil{} : List<&2, U32>}, C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.CubicInOut{}, t), C_remotion_render_color.Rgba.rgb({251 : U32}, {191 : U32}, {36 : U32}))
  _ = draw_lab_track({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, r3, {Nil{} : List<&2, U32>}, C_remotion_animate_spring.spring(local, FPS(), C_remotion_animate_spring.SpringConfig.bouncy()), C_remotion_render_color.Rgba.rgb({244 : U32}, {114 : U32}, {182 : U32}))
  _ = draw_bezier_card({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, C_remotion_core_layout.Rect.new(P.I32.from_u32(400), P.I32.from_u32(52), P.I32.from_u32(216), P.I32.from_u32(218)), t, accent)
  _ = C_remotion_render_text.draw_text({0 : U32}, {Nil{} : List<&2, U32>}, P.I32.from_u32(24), P.I32.from_u32(282), P.I32.from_u32(2), C_remotion_render_color.Rgba.rgb({148 : U32}, {163 : U32}, {184 : U32}))
  +lbl_w = C_remotion_render_text.measure_text_width({P.U64{0, 6} : P.U64}, P.I32.from_u32(2))
  _ = C_remotion_render_text.draw_text({0 : U32}, {Nil{} : List<&2, U32>}, P.I32.from_u32(444), P.I32.from_u32(282), P.I32.from_u32(2), C_remotion_render_color.Rgba.rgb({148 : U32}, {163 : U32}, {184 : U32}))
  C_remotion_render_text.draw_u32({0 : U32}, global_frame, P.I32.add(P.I32.add(P.I32.from_u32(444), lbl_w), P.I32.from_u32(8)), P.I32.from_u32(282), P.I32.from_u32(2), C_remotion_render_color.Rgba.rgb({56 : U32}, {189 : U32}, {248 : U32}))

def draw_transform_panel.match_20(+scrut: Maybe<&2, U32>) -> U32:
  match scrut:
    case Some{+v}:
      v
    case None{}:
      {0 : U32}

def draw_transform_panel.while_exit_22(+k: U32, +lf: U32, +accent: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +local: U32) -> Unit:
  +ang = P.I64.mul(P.I64.from_u32(local), P.I64.div(C_remotion_animate_trig.TURN_Q16(), {P.I64{0, 60} : P.I64}))
  +xf_outer = C_remotion_animate_trig.Transform2D.rotate_around(cx, cy, ang)
  +xf_inner = C_remotion_animate_trig.Transform2D.rotate_around(cx, cy, P.I64.mul(P.I64.neg(ang), {P.I64{0, 2} : P.I64}))
  _ = C_remotion_render_shapes.draw_transformed_rect(canvas, P.I32.sub(cx, P.I32.from_u32(34)), P.I32.sub(cy, P.I32.from_u32(34)), P.I32.from_u32(68), P.I32.from_u32(68), xf_outer, C_remotion_render_color.Rgba.with_alpha(accent, {150 : U32}))
  _ = C_remotion_render_shapes.draw_transformed_rect(canvas, P.I32.sub(cx, P.I32.from_u32(22)), P.I32.sub(cy, P.I32.from_u32(22)), P.I32.from_u32(44), P.I32.from_u32(44), xf_inner, C_remotion_render_color.Rgba.rgba({34 : U32}, {211 : U32}, {238 : U32}, {210 : U32}))
  +orbit_x = P.I32.add(cx, C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(56)), C_remotion_animate_trig.cos_q16(ang))))
  +orbit_y = P.I32.add(cy, C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(44)), C_remotion_animate_trig.sin_q16(ang))))
  _ = C_remotion_render_shapes.draw_star(canvas, orbit_x, orbit_y, P.I32.from_u32(13), P.I32.from_u32(6), {5 : U32}, P.I64.mul(ang, {P.I64{0, 3} : P.I64}), C_remotion_render_color.Rgba.rgb({250 : U32}, {204 : U32}, {21 : U32}))
  C_remotion_render_canvas.Canvas.clear_clip(canvas)

def draw_transform_panel.while_21(_fuel_21: Nat, _cond: Bool, +k: U32, +lf: U32, +accent: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +local: U32) -> Unit:
  match _fuel_21 _cond:
    case 0n _:
      draw_transform_panel.while_exit_22(k, lf, accent, canvas, cx, cy, local)
    case 1n+_ False{}:
      draw_transform_panel.while_exit_22(k, lf, accent, canvas, cx, cy, local)
    case 1n+_fuel_21 True{}:
      +phase = ((lf + (k * {7 : U32} : U32) : U32) % {20 : U32} : U32)
      +t = C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.QuadOut{}, C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(phase), {P.I64{0, 0} : P.I64}, {P.I64{0, 20} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()))
      +outer = P.I32.add(P.I32.from_u32(16), C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(56)), t)))
      +col = C_remotion_render_color.Rgba.with_alpha(C_remotion_render_color.lerp_color(C_remotion_render_color.Rgba.rgb({45 : U32}, {212 : U32}, {191 : U32}), accent, t), q16_to_alpha(P.I64.sub(C_remotion_animate_fixed.SCALE(), t)))
      _ = C_remotion_render_shapes.draw_ring(canvas, cx, cy, outer, P.I32.sub(outer, P.I32.from_u32(3)), col)
      +k = (k + {1 : U32} : U32)
      draw_transform_panel.while_21(_fuel_21, U32.is_lt(k, {3 : U32}), k, lf, accent, canvas, cx, cy, local)

def draw_transform_panel(+canvas: C_remotion_render_canvas.Canvas, +panel: C_remotion_core_layout.Rect, +local: U32, +accent: C_remotion_render_color.Rgba) -> Unit:
  _ = C_remotion_render_shapes.draw_shadow_rect(canvas, P.I32.add(C_remotion_core_layout.Rect.get_x(panel), P.I32.from_u32(2)), P.I32.add(C_remotion_core_layout.Rect.get_y(panel), P.I32.from_u32(4)), C_remotion_core_layout.Rect.get_w(panel), C_remotion_core_layout.Rect.get_h(panel), P.I32.from_u32(12), P.I32.from_u32(8), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {120 : U32}))
  _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, C_remotion_core_layout.Rect.get_x(panel), C_remotion_core_layout.Rect.get_y(panel), C_remotion_core_layout.Rect.get_w(panel), C_remotion_core_layout.Rect.get_h(panel), P.I32.from_u32(12), C_remotion_render_color.Rgba.rgb({12 : U32}, {24 : U32}, {40 : U32}))
  _ = C_remotion_render_shapes.draw_rect_outline(canvas, C_remotion_core_layout.Rect.get_x(panel), C_remotion_core_layout.Rect.get_y(panel), C_remotion_core_layout.Rect.get_w(panel), C_remotion_core_layout.Rect.get_h(panel), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({45 : U32}, {212 : U32}, {191 : U32}, {95 : U32}))
  _ = C_remotion_render_text.draw_text_centered(canvas, {Nil{} : List<&2, U32>}, C_remotion_core_layout.Rect.center_x(panel), P.I32.add(C_remotion_core_layout.Rect.get_y(panel), P.I32.from_u32(10)), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgb({165 : U32}, {243 : U32}, {252 : U32}))
  _ = C_remotion_render_canvas.Canvas.set_clip(canvas, C_remotion_core_layout.Rect.inset(panel, P.I32.from_u32(4), P.I32.from_u32(24)))
  +cx = C_remotion_core_layout.Rect.center_x(panel)
  +cy = P.I32.add(C_remotion_core_layout.Rect.center_y(panel), P.I32.from_u32(10))
  +pulse_loop = C_remotion_core_sequence.Loop.new({20 : U32}, {0 : U32})
  +lf = draw_transform_panel.match_20(C_remotion_core_sequence.Loop.loop_frame(pulse_loop, local))
  +k = {0 : U32}
  draw_transform_panel.while_21(U32.to_nat(65536), U32.is_lt(k, {3 : U32}), k, lf, accent, canvas, cx, cy, local)

def draw_blend_panel.match_23(+scrut: Maybe<&2, U32>) -> U32:
  match scrut:
    case Some{+v}:
      v
    case None{}:
      {0 : U32}

def draw_blend_panel.if_24(cond: Bool, +wf: U32) -> U32:
  match cond:
    case True{}:
      wf
    case False{}:
      ({28 : U32} - wf : U32)

def draw_blend_panel(+canvas: C_remotion_render_canvas.Canvas, +panel: C_remotion_core_layout.Rect, +local: U32) -> Unit:
  _ = C_remotion_render_shapes.draw_shadow_rect(canvas, P.I32.add(C_remotion_core_layout.Rect.get_x(panel), P.I32.from_u32(2)), P.I32.add(C_remotion_core_layout.Rect.get_y(panel), P.I32.from_u32(4)), C_remotion_core_layout.Rect.get_w(panel), C_remotion_core_layout.Rect.get_h(panel), P.I32.from_u32(12), P.I32.from_u32(8), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {120 : U32}))
  _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, C_remotion_core_layout.Rect.get_x(panel), C_remotion_core_layout.Rect.get_y(panel), C_remotion_core_layout.Rect.get_w(panel), C_remotion_core_layout.Rect.get_h(panel), P.I32.from_u32(12), C_remotion_render_color.Rgba.rgb({12 : U32}, {24 : U32}, {40 : U32}))
  _ = C_remotion_render_shapes.draw_rect_outline(canvas, C_remotion_core_layout.Rect.get_x(panel), C_remotion_core_layout.Rect.get_y(panel), C_remotion_core_layout.Rect.get_w(panel), C_remotion_core_layout.Rect.get_h(panel), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({129 : U32}, {140 : U32}, {248 : U32}, {95 : U32}))
  _ = C_remotion_render_text.draw_text_centered(canvas, {Nil{} : List<&2, U32>}, C_remotion_core_layout.Rect.center_x(panel), P.I32.add(C_remotion_core_layout.Rect.get_y(panel), P.I32.from_u32(10)), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgb({199 : U32}, {210 : U32}, {254 : U32}))
  +cx = C_remotion_core_layout.Rect.center_x(panel)
  +cy = P.I32.add(C_remotion_core_layout.Rect.center_y(panel), P.I32.from_u32(4))
  +wave_loop = C_remotion_core_sequence.Loop.new({28 : U32}, {0 : U32})
  +wf = draw_blend_panel.match_23(C_remotion_core_sequence.Loop.loop_frame(wave_loop, local))
  +half = draw_blend_panel.if_24(U32.is_lt(wf, {14 : U32}), wf)
  +spread = C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.Smoothstep{}, C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(half), {P.I64{0, 0} : P.I64}, {P.I64{0, 14} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +off = P.I32.add(P.I32.from_u32(18), C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(14)), spread)))
  _ = C_remotion_render_shapes.draw_circle_aa(canvas, cx, P.I32.sub(cy, off), P.I32.from_u32(34), C_remotion_render_color.Rgba.rgba({34 : U32}, {211 : U32}, {238 : U32}, {175 : U32}))
  _ = draw_circle_blend(canvas, P.I32.sub(cx, off), P.I32.add(cy, P.I32.div(off, P.I32.from_u32(2))), P.I32.from_u32(34), C_remotion_render_color.Rgba.rgba({236 : U32}, {72 : U32}, {153 : U32}, {185 : U32}), C_remotion_render_color.BlendMode.Screen{})
  _ = draw_circle_blend(canvas, P.I32.add(cx, off), P.I32.add(cy, P.I32.div(off, P.I32.from_u32(2))), P.I32.from_u32(34), C_remotion_render_color.Rgba.rgba({250 : U32}, {204 : U32}, {21 : U32}, {165 : U32}), C_remotion_render_color.BlendMode.Add{})
  +prog = C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.CubicOut{}, C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(local), {P.I64{0, 2} : P.I64}, {P.I64{0, 34} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +ribbon = {Con{C_remotion_render_paths.PathCmd.MoveTo(P.I32.add(C_remotion_core_layout.Rect.get_x(panel), P.I32.from_u32(18)), P.I32.sub(C_remotion_core_layout.Rect.bottom(panel), P.I32.from_u32(18))), Con{C_remotion_render_paths.PathCmd.CubicTo(P.I32.sub(cx, P.I32.from_u32(46)), P.I32.sub(C_remotion_core_layout.Rect.bottom(panel), P.I32.from_u32(48)), P.I32.add(cx, P.I32.from_u32(46)), P.I32.sub(C_remotion_core_layout.Rect.bottom(panel), P.I32.from_u32(2)), P.I32.sub(C_remotion_core_layout.Rect.right(panel), P.I32.from_u32(18)), P.I32.sub(C_remotion_core_layout.Rect.bottom(panel), P.I32.from_u32(20))), {Nil{} : List<&2, U32>}}} : List<&2, U32>}
  C_remotion_render_paths.draw_path_stroke(canvas, {Nil{} : List<&2, C_remotion_render_paths.PathCmd>}, P.I32.from_u32(3), C_remotion_render_color.Rgba.rgba({45 : U32}, {212 : U32}, {191 : U32}, {225 : U32}), prog)

def draw_waveform_panel.while_exit_26(+i: U32, +local: U32, +panel: C_remotion_core_layout.Rect, +accent: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

def draw_waveform_panel.if_27(cond: Bool, +sample: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(sample)
    case False{}:
      sample

def draw_waveform_panel.while_25(_fuel_25: Nat, _cond: Bool, +i: U32, +local: U32, +panel: C_remotion_core_layout.Rect, +accent: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_25 _cond:
    case 0n _:
      draw_waveform_panel.while_exit_26(i, local, panel, accent, canvas)
    case 1n+_ False{}:
      draw_waveform_panel.while_exit_26(i, local, panel, accent, canvas)
    case 1n+_fuel_25 True{}:
      +freq = ({180 : U32} + ((i % {8 : U32} : U32) * {55 : U32} : U32) : U32)
      +sample = C_remotion_render_audio.synth_sample(((local * {147 : U32} : U32) + (i * {37 : U32} : U32) : U32), AUDIO_SAMPLE_RATE(), freq, P.I32.from_u32(44))
      +mag = draw_waveform_panel.if_27(P.I32.is_lt(sample, P.I32.from_u32(0)), sample)
      +bar_h = P.I32.add(P.I32.from_u32(5), mag)
      +bx = P.I32.add(P.I32.add(C_remotion_core_layout.Rect.get_x(panel), P.I32.from_u32(16)), P.I32.mul(P.I32.from_u32(i), P.I32.from_u32(16)))
      +by = P.I32.sub(P.I32.sub(C_remotion_core_layout.Rect.bottom(panel), P.I32.from_u32(8)), bar_h)
      +t_bar = C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(i), {P.I64{0, 0} : P.I64}, {P.I64{0, 35} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +col = C_remotion_render_color.lerp_color(C_remotion_render_color.Rgba.rgb({45 : U32}, {212 : U32}, {191 : U32}), accent, t_bar)
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, bx, by, P.I32.from_u32(10), bar_h, P.I32.from_u32(3), col)
      +i = (i + {1 : U32} : U32)
      draw_waveform_panel.while_25(_fuel_25, U32.is_lt(i, {36 : U32}), i, local, panel, accent, canvas)

def draw_waveform_panel(+canvas: C_remotion_render_canvas.Canvas, +panel: C_remotion_core_layout.Rect, +local: U32, +accent: C_remotion_render_color.Rgba) -> Unit:
  _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, C_remotion_core_layout.Rect.get_x(panel), C_remotion_core_layout.Rect.get_y(panel), C_remotion_core_layout.Rect.get_w(panel), C_remotion_core_layout.Rect.get_h(panel), P.I32.from_u32(10), C_remotion_render_color.Rgba.rgb({10 : U32}, {19 : U32}, {34 : U32}))
  _ = C_remotion_render_shapes.draw_rect_outline(canvas, C_remotion_core_layout.Rect.get_x(panel), C_remotion_core_layout.Rect.get_y(panel), C_remotion_core_layout.Rect.get_w(panel), C_remotion_core_layout.Rect.get_h(panel), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({51 : U32}, {65 : U32}, {85 : U32}, {140 : U32}))
  _ = C_remotion_render_text.draw_text(canvas, {Nil{} : List<&2, U32>}, P.I32.add(C_remotion_core_layout.Rect.get_x(panel), P.I32.from_u32(14)), P.I32.add(C_remotion_core_layout.Rect.get_y(panel), P.I32.from_u32(8)), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgb({148 : U32}, {163 : U32}, {184 : U32}))
  +i = {0 : U32}
  draw_waveform_panel.while_25(U32.to_nat(65536), U32.is_lt(i, {36 : U32}), i, local, panel, accent, canvas)

def render_scene_shapes(+pixels: List<&2, U32>, +local: U32, +props: M_props.RenderProps) -> Unit:
  +canvas = C_remotion_render_canvas.Canvas.new(M_props.RenderProps.get_width(props), M_props.RenderProps.get_height(props), pixels)
  +accent = C_remotion_render_color.Rgba.rgb(M_props.RenderProps.get_accent_r(props), M_props.RenderProps.get_accent_g(props), M_props.RenderProps.get_accent_b(props))
  _ = C_remotion_render_canvas.Canvas.fill_linear_gradient_v(canvas, C_remotion_render_color.Rgba.rgb({8 : U32}, {42 : U32}, {58 : U32}), C_remotion_render_color.Rgba.rgb({6 : U32}, {12 : U32}, {26 : U32}))
  _ = C_remotion_render_text.draw_text_centered_shadow({0 : U32}, {Nil{} : List<&2, U32>}, P.I32.from_u32(320), P.I32.from_u32(12), P.I32.from_u32(2), C_remotion_render_color.Rgba.rgb({207 : U32}, {250 : U32}, {254 : U32}), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {180 : U32}))
  _ = C_remotion_render_shapes.draw_rect({0 : U32}, P.I32.from_u32(24), P.I32.from_u32(34), P.I32.from_u32(592), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({45 : U32}, {212 : U32}, {191 : U32}, {95 : U32}))
  +top_row = C_remotion_core_layout.Rect.new(P.I32.from_u32(24), P.I32.from_u32(42), P.I32.from_u32(592), P.I32.from_u32(168))
  +left_panel = C_remotion_core_layout.flex_row_item(top_row, {2 : U32}, P.I32.from_u32(18), {0 : U32})
  +right_panel = C_remotion_core_layout.flex_row_item(top_row, {2 : U32}, P.I32.from_u32(18), {1 : U32})
  _ = draw_transform_panel({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, left_panel, local, accent)
  _ = draw_blend_panel({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, right_panel, local)
  draw_waveform_panel({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, C_remotion_core_layout.Rect.new(P.I32.from_u32(24), P.I32.from_u32(218), P.I32.from_u32(592), P.I32.from_u32(82)), local, accent)

def draw_badge_card.if_28(cond: Bool, +s: P.I64, +card: C_remotion_core_layout.Rect, +canvas: C_remotion_render_canvas.Canvas, +accent: C_remotion_render_color.Rgba, +local: U32, +label: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +lift = C_remotion_animate_fixed.to_int(C_remotion_animate_fixed.mul_q16(C_remotion_animate_fixed.from_int(P.I32.from_u32(84)), P.I64.sub(C_remotion_animate_fixed.SCALE(), s)))
      +y = P.I32.add(C_remotion_core_layout.Rect.get_y(card), lift)
      +alpha = q16_to_alpha(s)
      _ = C_remotion_render_shapes.draw_shadow_rect(canvas, P.I32.add(C_remotion_core_layout.Rect.get_x(card), P.I32.from_u32(3)), P.I32.add(y, P.I32.from_u32(6)), C_remotion_core_layout.Rect.get_w(card), C_remotion_core_layout.Rect.get_h(card), P.I32.from_u32(14), P.I32.from_u32(10), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, (alpha / {2 : U32} : U32)))
      _ = C_remotion_render_filters.box_blur_rect(canvas, C_remotion_core_layout.Rect.get_x(card), y, C_remotion_core_layout.Rect.get_w(card), C_remotion_core_layout.Rect.get_h(card), P.I32.from_u32(4))
      +glass_a = ((alpha * {185 : U32} : U32) / {255 : U32} : U32)
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, C_remotion_core_layout.Rect.get_x(card), y, C_remotion_core_layout.Rect.get_w(card), C_remotion_core_layout.Rect.get_h(card), P.I32.from_u32(14), C_remotion_render_color.Rgba.rgba({14 : U32}, {28 : U32}, {36 : U32}, glass_a))
      _ = C_remotion_render_shapes.draw_rect_outline(canvas, C_remotion_core_layout.Rect.get_x(card), y, C_remotion_core_layout.Rect.get_w(card), C_remotion_core_layout.Rect.get_h(card), P.I32.from_u32(1), C_remotion_render_color.Rgba.with_alpha(accent, alpha))
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, P.I32.add(C_remotion_core_layout.Rect.get_x(card), P.I32.from_u32(22)), P.I32.add(y, P.I32.from_u32(14)), P.I32.sub(C_remotion_core_layout.Rect.get_w(card), P.I32.from_u32(44)), P.I32.from_u32(5), P.I32.from_u32(2), C_remotion_render_color.Rgba.with_alpha(accent, alpha))
      +cx = C_remotion_core_layout.Rect.center_x(card)
      +badge_cy = P.I32.add(y, P.I32.from_u32(58))
      +hx = {Con{cx, Con{P.I32.add(cx, P.I32.from_u32(22)), Con{P.I32.add(cx, P.I32.from_u32(22)), Con{cx, Con{P.I32.sub(cx, P.I32.from_u32(22)), Con{P.I32.sub(cx, P.I32.from_u32(22)), {Nil{} : List<&2, P.I32>}}}}}}} : List<&2, P.I32>}
      +hy = {Con{P.I32.sub(badge_cy, P.I32.from_u32(24)), Con{P.I32.sub(badge_cy, P.I32.from_u32(12)), Con{P.I32.add(badge_cy, P.I32.from_u32(12)), Con{P.I32.add(badge_cy, P.I32.from_u32(24)), Con{P.I32.add(badge_cy, P.I32.from_u32(12)), Con{P.I32.sub(badge_cy, P.I32.from_u32(12)), {Nil{} : List<&2, P.I32>}}}}}}} : List<&2, P.I32>}
      _ = C_remotion_render_shapes.draw_polygon(canvas, {Nil{} : List<&2, P.I32>}, {Nil{} : List<&2, P.I32>}, C_remotion_render_color.Rgba.with_alpha(accent, (alpha / {3 : U32} : U32)))
      _ = C_remotion_render_shapes.draw_star(canvas, cx, badge_cy, P.I32.from_u32(15), P.I32.from_u32(7), {5 : U32}, P.I64.mul(P.I64.from_u32(local), {P.I64{0, 320} : P.I64}), C_remotion_render_color.Rgba.with_alpha(accent, alpha))
      +sc = C_remotion_render_text.fit_text_scale(P.U64.from_u32(P.List.len_u32(U32, label)), P.I32.sub(C_remotion_core_layout.Rect.get_w(card), P.I32.from_u32(20)), P.I32.from_u32(2))
      C_remotion_render_text.draw_text_centered_shadow(canvas, label, cx, P.I32.add(y, P.I32.from_u32(104)), sc, C_remotion_render_color.Rgba.rgba({241 : U32}, {245 : U32}, {249 : U32}, alpha), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, alpha))

def draw_badge_card(+canvas: C_remotion_render_canvas.Canvas, +card: C_remotion_core_layout.Rect, +label: List<&2, U32>, +accent: C_remotion_render_color.Rgba, +local: U32, +delay: U32) -> Unit:
  +s = delayed_spring(local, delay, C_remotion_animate_spring.SpringConfig.snappy())
  draw_badge_card.if_28(P.I64.is_le(s, {P.I64{0, 0} : P.I64}), s, card, canvas, accent, local, label)

def render_scene_outro(+pixels: List<&2, U32>, +local: U32, +props: M_props.RenderProps) -> Unit:
  +canvas = C_remotion_render_canvas.Canvas.new(M_props.RenderProps.get_width(props), M_props.RenderProps.get_height(props), pixels)
  +accent = C_remotion_render_color.Rgba.rgb(M_props.RenderProps.get_accent_r(props), M_props.RenderProps.get_accent_g(props), M_props.RenderProps.get_accent_b(props))
  _ = C_remotion_render_canvas.Canvas.fill_linear_gradient_v(canvas, C_remotion_render_color.Rgba.rgb({6 : U32}, {44 : U32}, {36 : U32}), C_remotion_render_color.Rgba.rgb({5 : U32}, {11 : U32}, {18 : U32}))
  _ = C_remotion_render_canvas.Canvas.fill_radial_glow(canvas, P.I32.from_u32(320), P.I32.from_u32(148), P.I32.from_u32(210), C_remotion_render_color.Rgba.rgba({16 : U32}, {185 : U32}, {129 : U32}, {95 : U32}))
  _ = C_remotion_render_canvas.Canvas.fill_radial_glow(canvas, P.I32.from_u32(130), P.I32.from_u32(150), P.I32.from_u32(100), C_remotion_render_color.Rgba.rgba({34 : U32}, {211 : U32}, {238 : U32}, {70 : U32}))
  _ = C_remotion_render_canvas.Canvas.fill_radial_glow(canvas, P.I32.from_u32(510), P.I32.from_u32(150), P.I32.from_u32(100), C_remotion_render_color.Rgba.with_alpha(accent, {80 : U32}))
  _ = C_remotion_render_text.draw_text_centered_smooth({0 : U32}, {Nil{} : List<&2, U32>}, P.I32.from_u32(320), P.I32.from_u32(18), P.I32.from_u32(3), C_remotion_render_color.Rgba.rgb({167 : U32}, {243 : U32}, {208 : U32}), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {190 : U32}))
  _ = C_remotion_render_shapes.draw_rect({0 : U32}, P.I32.from_u32(120), P.I32.from_u32(50), P.I32.from_u32(400), P.I32.from_u32(2), C_remotion_render_color.Rgba.rgba({16 : U32}, {185 : U32}, {129 : U32}, {140 : U32}))
  +cards_box = C_remotion_core_layout.Rect.new(P.I32.from_u32(28), P.I32.from_u32(70), P.I32.from_u32(584), P.I32.from_u32(150))
  +c0 = C_remotion_core_layout.flex_row_item(cards_box, {3 : U32}, P.I32.from_u32(18), {0 : U32})
  +c1 = C_remotion_core_layout.flex_row_item(cards_box, {3 : U32}, P.I32.from_u32(18), {1 : U32})
  +c2 = C_remotion_core_layout.flex_row_item(cards_box, {3 : U32}, P.I32.from_u32(18), {2 : U32})
  _ = draw_badge_card({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, c0, M_props.RenderProps.badge1_slice(props), C_remotion_render_color.Rgba.rgb({16 : U32}, {185 : U32}, {129 : U32}), local, {0 : U32})
  _ = draw_badge_card({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, c1, M_props.RenderProps.badge2_slice(props), C_remotion_render_color.Rgba.rgb({34 : U32}, {211 : U32}, {238 : U32}), local, {5 : U32})
  _ = draw_badge_card({C_remotion_render_canvas.Canvas{{0 : U32}, {0 : U32}, {C_remotion_core_layout.Rect{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : C_remotion_core_layout.Rect}, {Nil{} : List<&2, U32>}} : C_remotion_render_canvas.Canvas}, c2, M_props.RenderProps.badge3_slice(props), accent, local, {10 : U32})
  +t_foot = C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.CubicOut{}, C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(local), {P.I64{0, 10} : P.I64}, {P.I64{0, 26} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +fa = q16_to_alpha(t_foot)
  _ = C_remotion_render_text.draw_text_centered_shadow({0 : U32}, {Nil{} : List<&2, U32>}, P.I32.from_u32(320), P.I32.from_u32(242), P.I32.from_u32(2), C_remotion_render_color.Rgba.rgba({226 : U32}, {232 : U32}, {240 : U32}, fa), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, fa))
  C_remotion_render_text.draw_text_centered({0 : U32}, {Nil{} : List<&2, U32>}, P.I32.from_u32(320), P.I32.from_u32(276), P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({148 : U32}, {163 : U32}, {184 : U32}, fa))

def draw_global_captions.match_29(+scrut: Maybe<&2, P.U64>, +props: M_props.RenderProps, +canvas: C_remotion_render_canvas.Canvas, +cues: List<&2, C_remotion_render_captions.CaptionCue>, +frame: U32) -> Unit:
  match scrut:
    case Some{+idx}:
      +accent = C_remotion_render_color.Rgba.rgb(M_props.RenderProps.get_accent_r(props), M_props.RenderProps.get_accent_g(props), M_props.RenderProps.get_accent_b(props))
      +hi = C_remotion_render_color.lerp_color(C_remotion_render_color.Rgba.rgb({56 : U32}, {224 : U32}, {255 : U32}), accent, P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 4} : P.I64}))
      C_remotion_render_captions.draw_caption_bar({0 : U32}, {C_remotion_render_captions.CaptionCue{{0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}} : C_remotion_render_captions.CaptionCue}, frame, P.I32.from_u32(320), P.I32.from_u32(308), P.I32.from_u32(596), C_remotion_render_color.Rgba.rgba({6 : U32}, {10 : U32}, {24 : U32}, {210 : U32}), C_remotion_render_color.Rgba.rgb({226 : U32}, {232 : U32}, {240 : U32}), hi)
    case _:
      Unit{}

def draw_global_captions(+pixels: List<&2, U32>, +frame: U32, +props: M_props.RenderProps) -> Unit:
  +canvas = C_remotion_render_canvas.Canvas.new(M_props.RenderProps.get_width(props), M_props.RenderProps.get_height(props), pixels)
  +cues = {Con{{C_remotion_render_captions.CaptionCue{{0 : U32}, {38 : U32}, {Nil{} : List<&2, U32>}} : C_remotion_render_captions.CaptionCue}, Con{{C_remotion_render_captions.CaptionCue{{38 : U32}, {76 : U32}, {Nil{} : List<&2, U32>}} : C_remotion_render_captions.CaptionCue}, Con{{C_remotion_render_captions.CaptionCue{{76 : U32}, {114 : U32}, {Nil{} : List<&2, U32>}} : C_remotion_render_captions.CaptionCue}, Con{{C_remotion_render_captions.CaptionCue{{114 : U32}, {150 : U32}, {Nil{} : List<&2, U32>}} : C_remotion_render_captions.CaptionCue}, {Nil{} : List<&2, C_remotion_render_captions.CaptionCue>}}}}} : List<&2, C_remotion_render_captions.CaptionCue>}
  draw_global_captions.match_29(C_remotion_render_captions.active_caption_index({Nil{} : List<&2, C_remotion_render_captions.CaptionCue>}, frame), props, canvas, cues, frame)

def draw_global_timeline_bar.if_30(cond: Bool, +props: M_props.RenderProps) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u32((M_props.RenderProps.get_duration(props) - {1 : U32} : U32))
    case False{}:
      {P.I64{0, 1} : P.I64}

def draw_global_timeline_bar(+pixels: List<&2, U32>, +frame: U32, +props: M_props.RenderProps) -> Unit:
  +canvas = C_remotion_render_canvas.Canvas.new(M_props.RenderProps.get_width(props), M_props.RenderProps.get_height(props), pixels)
  +accent = C_remotion_render_color.Rgba.rgb(M_props.RenderProps.get_accent_r(props), M_props.RenderProps.get_accent_g(props), M_props.RenderProps.get_accent_b(props))
  +dspan = draw_global_timeline_bar.if_30(U32.is_gt(M_props.RenderProps.get_duration(props), {1 : U32}), props)
  +progress = C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(frame), {P.I64{0, 0} : P.I64}, dspan, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +col = C_remotion_render_color.lerp_color(accent, C_remotion_render_color.Rgba.rgb({52 : U32}, {211 : U32}, {153 : U32}), progress)
  C_remotion_render_shapes.draw_progress_bar({0 : U32}, P.I32.from_u32(16), P.I32.from_u32(344), P.I32.from_u32(608), P.I32.from_u32(6), progress, C_remotion_render_color.Rgba.rgba({30 : U32}, {41 : U32}, {59 : U32}, {185 : U32}), col)

def transition_progress(+frame: U32, +start: U32, +end: U32, +kind: C_remotion_animate_easing.Easing) -> P.I64:
  +raw = C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(frame), P.I64.from_u32(start), P.I64.from_u32(end), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  C_remotion_animate_easing.ease(kind, raw)

def render_slot.if_34(cond: Bool, +pixels: List<&2, U32>, +lf: U32, +props: M_props.RenderProps) -> Unit:
  match cond:
    case True{}:
      render_scene_shapes(pixels, lf, props)
    case False{}:
      render_scene_outro(pixels, lf, props)

def render_slot.if_33(cond: Bool, +pixels: List<&2, U32>, +lf: U32, +frame: U32, +props: M_props.RenderProps, +slot: U32) -> Unit:
  match cond:
    case True{}:
      render_scene_lab(pixels, lf, frame, props)
    case False{}:
      render_slot.if_34(U32.is_eq(slot, {2 : U32}), pixels, lf, props)

def render_slot.if_32(cond: Bool, +pixels: List<&2, U32>, +lf: U32, +props: M_props.RenderProps, +slot: U32, +frame: U32) -> Unit:
  match cond:
    case True{}:
      render_scene_hero(pixels, lf, props)
    case False{}:
      render_slot.if_33(U32.is_eq(slot, {1 : U32}), pixels, lf, frame, props, slot)

def render_slot.match_31(+scrut: Maybe<&2, U32>, +slot: U32, +pixels: List<&2, U32>, +props: M_props.RenderProps, +frame: U32) -> Unit:
  match scrut:
    case Some{+lf}:
      render_slot.if_32(U32.is_eq(slot, {0 : U32}), pixels, lf, props, slot, frame)
    case _:
      Unit{}

def render_slot(+slot: U32, +seq: C_remotion_core_sequence.Sequence, +frame: U32, +props: M_props.RenderProps, +pixels: List<&2, U32>) -> Unit:
  render_slot.match_31(C_remotion_core_sequence.Sequence.local_frame(seq, frame), slot, pixels, props, frame)

def render_blend(+slot_a: U32, +seq_a: C_remotion_core_sequence.Sequence, +slot_b: U32, +seq_b: C_remotion_core_sequence.Sequence, +frame: U32, +start: U32, +end: U32, +easing: C_remotion_animate_easing.Easing, +kind: C_remotion_render_transitions.TransitionKind, +props: M_props.RenderProps, +buf_a: List<&2, U32>, +buf_b: List<&2, U32>, +out: List<&2, U32>) -> Unit:
  _ = render_slot(slot_a, seq_a, frame, props, buf_a)
  _ = render_slot(slot_b, seq_b, frame, props, buf_b)
  +p = transition_progress(frame, start, end, easing)
  C_remotion_render_transitions.composite_transition(out, buf_a, buf_b, M_props.RenderProps.get_width(props), M_props.RenderProps.get_height(props), p, kind)

def render_frame.if_40(cond: Bool, +s3: C_remotion_core_sequence.Sequence, +s4: C_remotion_core_sequence.Sequence, +frame: U32, +props: M_props.RenderProps, +buf_a: List<&2, U32>, +buf_b: List<&2, U32>, +out: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      _ = render_blend({2 : U32}, s3, {3 : U32}, s4, frame, {110 : U32}, {118 : U32}, C_remotion_animate_easing.Easing.CubicOut{}, C_remotion_render_transitions.TransitionKind.IrisWipe{}, props, buf_a, buf_b, out)
      _ = draw_global_captions(out, frame, props)
      draw_global_timeline_bar(out, frame, props)
    case False{}:
      _ = render_slot({3 : U32}, s4, frame, props, out)
      _ = draw_global_captions(out, frame, props)
      draw_global_timeline_bar(out, frame, props)

def render_frame.if_39(cond: Bool, +s3: C_remotion_core_sequence.Sequence, +frame: U32, +props: M_props.RenderProps, +out: List<&2, U32>, +s4: C_remotion_core_sequence.Sequence, +buf_a: List<&2, U32>, +buf_b: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      _ = render_slot({2 : U32}, s3, frame, props, out)
      _ = draw_global_captions(out, frame, props)
      draw_global_timeline_bar(out, frame, props)
    case False{}:
      render_frame.if_40(U32.is_lt(frame, {118 : U32}), s3, s4, frame, props, buf_a, buf_b, out)

def render_frame.if_38(cond: Bool, +s2: C_remotion_core_sequence.Sequence, +s3: C_remotion_core_sequence.Sequence, +frame: U32, +props: M_props.RenderProps, +buf_a: List<&2, U32>, +buf_b: List<&2, U32>, +out: List<&2, U32>, +s4: C_remotion_core_sequence.Sequence) -> Unit:
  match cond:
    case True{}:
      _ = render_blend({1 : U32}, s2, {2 : U32}, s3, frame, {72 : U32}, {80 : U32}, C_remotion_animate_easing.Easing.Smoothstep{}, C_remotion_render_transitions.TransitionKind.WipeLeft{}, props, buf_a, buf_b, out)
      _ = draw_global_captions(out, frame, props)
      draw_global_timeline_bar(out, frame, props)
    case False{}:
      render_frame.if_39(U32.is_lt(frame, {110 : U32}), s3, frame, props, out, s4, buf_a, buf_b)

def render_frame.if_37(cond: Bool, +s2: C_remotion_core_sequence.Sequence, +frame: U32, +props: M_props.RenderProps, +out: List<&2, U32>, +s3: C_remotion_core_sequence.Sequence, +buf_a: List<&2, U32>, +buf_b: List<&2, U32>, +s4: C_remotion_core_sequence.Sequence) -> Unit:
  match cond:
    case True{}:
      _ = render_slot({1 : U32}, s2, frame, props, out)
      _ = draw_global_captions(out, frame, props)
      draw_global_timeline_bar(out, frame, props)
    case False{}:
      render_frame.if_38(U32.is_lt(frame, {80 : U32}), s2, s3, frame, props, buf_a, buf_b, out, s4)

def render_frame.if_36(cond: Bool, +s1: C_remotion_core_sequence.Sequence, +s2: C_remotion_core_sequence.Sequence, +frame: U32, +props: M_props.RenderProps, +buf_a: List<&2, U32>, +buf_b: List<&2, U32>, +out: List<&2, U32>, +s3: C_remotion_core_sequence.Sequence, +s4: C_remotion_core_sequence.Sequence) -> Unit:
  match cond:
    case True{}:
      _ = render_blend({0 : U32}, s1, {1 : U32}, s2, frame, {34 : U32}, {42 : U32}, C_remotion_animate_easing.Easing.CubicInOut{}, C_remotion_render_transitions.TransitionKind.SlideLeft{}, props, buf_a, buf_b, out)
      _ = draw_global_captions(out, frame, props)
      draw_global_timeline_bar(out, frame, props)
    case False{}:
      render_frame.if_37(U32.is_lt(frame, {72 : U32}), s2, frame, props, out, s3, buf_a, buf_b, s4)

def render_frame.if_35(cond: Bool, +s1: C_remotion_core_sequence.Sequence, +frame: U32, +props: M_props.RenderProps, +out: List<&2, U32>, +s2: C_remotion_core_sequence.Sequence, +buf_a: List<&2, U32>, +buf_b: List<&2, U32>, +s3: C_remotion_core_sequence.Sequence, +s4: C_remotion_core_sequence.Sequence) -> Unit:
  match cond:
    case True{}:
      _ = render_slot({0 : U32}, s1, frame, props, out)
      _ = draw_global_captions(out, frame, props)
      draw_global_timeline_bar(out, frame, props)
    case False{}:
      render_frame.if_36(U32.is_lt(frame, {42 : U32}), s1, s2, frame, props, buf_a, buf_b, out, s3, s4)

def render_frame(+frame: U32, +props: M_props.RenderProps, +buf_a: List<&2, U32>, +buf_b: List<&2, U32>, +out: List<&2, U32>) -> Unit:
  +s1 = C_remotion_core_sequence.Sequence.new({0 : U32}, {42 : U32})
  +s2 = C_remotion_core_sequence.Sequence.new({34 : U32}, {46 : U32})
  +s3 = C_remotion_core_sequence.Sequence.new({72 : U32}, {46 : U32})
  +s4 = C_remotion_core_sequence.Sequence.new({110 : U32}, {40 : U32})
  render_frame.if_35(U32.is_lt(frame, {34 : U32}), s1, frame, props, out, s2, buf_a, buf_b, s3, s4)

def make_clip(+start: U32, +dur: U32, +f0: U32, +f1: U32, +amp: P.I32, +fi: U32, +fo: U32, +wf: C_remotion_render_audio.AudioWaveform, +pan: P.I64) -> C_remotion_render_audio.AudioClip:
  {C_remotion_render_audio.AudioClip{start, dur, f0, f1, amp, fi, fo, wf, pan} : C_remotion_render_audio.AudioClip}

def render_soundtrack_frame(+frame: U32, +out_stereo: List<&2, P.I32>) -> P.U64:
  +clips = {Con{make_clip({0 : U32}, {42 : U32}, {110 : U32}, {110 : U32}, P.I32.from_u32(3800), {6 : U32}, {6 : U32}, C_remotion_render_audio.AudioWaveform.Sine{}, {P.I64{0, 32768} : P.I64}), Con{make_clip({36 : U32}, {44 : U32}, {98 : U32}, {110 : U32}, P.I32.from_u32(3600), {6 : U32}, {6 : U32}, C_remotion_render_audio.AudioWaveform.Sine{}, {P.I64{0, 32768} : P.I64}), Con{make_clip({74 : U32}, {44 : U32}, {131 : U32}, {131 : U32}, P.I32.from_u32(3600), {6 : U32}, {6 : U32}, C_remotion_render_audio.AudioWaveform.Sine{}, {P.I64{0, 32768} : P.I64}), Con{make_clip({112 : U32}, {38 : U32}, {110 : U32}, {110 : U32}, P.I32.from_u32(4000), {6 : U32}, {12 : U32}, C_remotion_render_audio.AudioWaveform.Sine{}, {P.I64{0, 32768} : P.I64}), Con{make_clip({4 : U32}, {14 : U32}, {220 : U32}, {220 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 20000} : P.I64}), Con{make_clip({14 : U32}, {14 : U32}, {330 : U32}, {330 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 45536} : P.I64}), Con{make_clip({24 : U32}, {14 : U32}, {440 : U32}, {440 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 22000} : P.I64}), Con{make_clip({42 : U32}, {14 : U32}, {392 : U32}, {392 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 44000} : P.I64}), Con{make_clip({52 : U32}, {14 : U32}, {440 : U32}, {440 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 20000} : P.I64}), Con{make_clip({62 : U32}, {14 : U32}, {523 : U32}, {523 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 45536} : P.I64}), Con{make_clip({80 : U32}, {14 : U32}, {330 : U32}, {330 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 20000} : P.I64}), Con{make_clip({90 : U32}, {14 : U32}, {440 : U32}, {440 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 45536} : P.I64}), Con{make_clip({100 : U32}, {14 : U32}, {659 : U32}, {659 : U32}, P.I32.from_u32(2600), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 24000} : P.I64}), Con{make_clip({34 : U32}, {8 : U32}, {220 : U32}, {880 : U32}, P.I32.from_u32(3000), {2 : U32}, {3 : U32}, C_remotion_render_audio.AudioWaveform.Sine{}, {P.I64{0, 18000} : P.I64}), Con{make_clip({34 : U32}, {8 : U32}, {400 : U32}, {400 : U32}, P.I32.from_u32(1400), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Noise{}, {P.I64{0, 46000} : P.I64}), Con{make_clip({72 : U32}, {8 : U32}, {260 : U32}, {960 : U32}, P.I32.from_u32(3000), {2 : U32}, {3 : U32}, C_remotion_render_audio.AudioWaveform.Sine{}, {P.I64{0, 48000} : P.I64}), Con{make_clip({72 : U32}, {8 : U32}, {400 : U32}, {400 : U32}, P.I32.from_u32(1400), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Noise{}, {P.I64{0, 18000} : P.I64}), Con{make_clip({110 : U32}, {8 : U32}, {300 : U32}, {1040 : U32}, P.I32.from_u32(3200), {2 : U32}, {3 : U32}, C_remotion_render_audio.AudioWaveform.Sine{}, {P.I64{0, 32768} : P.I64}), Con{make_clip({110 : U32}, {8 : U32}, {400 : U32}, {400 : U32}, P.I32.from_u32(1500), {2 : U32}, {4 : U32}, C_remotion_render_audio.AudioWaveform.Noise{}, {P.I64{0, 32768} : P.I64}), Con{make_clip({118 : U32}, {30 : U32}, {440 : U32}, {440 : U32}, P.I32.from_u32(2400), {4 : U32}, {12 : U32}, C_remotion_render_audio.AudioWaveform.Sine{}, {P.I64{0, 22000} : P.I64}), Con{make_clip({122 : U32}, {26 : U32}, {659 : U32}, {659 : U32}, P.I32.from_u32(2000), {4 : U32}, {12 : U32}, C_remotion_render_audio.AudioWaveform.Triangle{}, {P.I64{0, 43536} : P.I64}), {Nil{} : List<&2, C_remotion_render_audio.AudioClip>}}}}}}}}}}}}}}}}}}}}}} : List<&2, C_remotion_render_audio.AudioClip>}
  C_remotion_render_audio.render_audio_frame(frame, FPS(), AUDIO_SAMPLE_RATE(), {Nil{} : List<&2, C_remotion_render_audio.AudioClip>}, out_stereo)
