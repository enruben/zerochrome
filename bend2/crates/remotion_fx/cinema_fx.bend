import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_core/random.bend as C_remotion_core_random
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/shapes.bend as C_remotion_render_shapes
import ./cinema.bend as M_cinema

def proj_hex_pt.if_1(cond: Bool, +persp: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 300} : P.I64}
    case False{}:
      persp

def proj_hex_pt(+cx: P.I32, +cy: P.I32, +radius: P.I64, +idx: P.U64, +scale_pct: P.I64, +yaw_q16: P.I64, +pitch_q16: P.I64) -> P.Tup2<P.I32, P.I32>:
  +ang = P.I64.sub(P.I64.div(P.I64.mul(P.I64.from_u64(idx), C_remotion_animate_trig.TURN_Q16()), {P.I64{0, 6} : P.I64}), {P.I64{0, 16384} : P.I64})
  +r = P.I64.div(P.I64.mul(radius, scale_pct), {P.I64{0, 100} : P.I64})
  +lx = P.I64.div(P.I64.mul(C_remotion_animate_trig.cos_q16(ang), r), C_remotion_animate_fixed.SCALE())
  +ly = P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(ang), r), C_remotion_animate_fixed.SCALE())
  +cyw = C_remotion_animate_trig.cos_q16(yaw_q16)
  +syw = C_remotion_animate_trig.sin_q16(yaw_q16)
  +cpi = C_remotion_animate_trig.cos_q16(pitch_q16)
  +spi = C_remotion_animate_trig.sin_q16(pitch_q16)
  +x1 = P.I64.div(P.I64.mul(lx, cyw), C_remotion_animate_fixed.SCALE())
  +z1 = P.I64.div(P.I64.mul(lx, syw), C_remotion_animate_fixed.SCALE())
  +y2 = P.I64.div(P.I64.sub(P.I64.mul(ly, cpi), P.I64.mul(z1, spi)), C_remotion_animate_fixed.SCALE())
  +z2 = P.I64.div(P.I64.add(P.I64.mul(ly, spi), P.I64.mul(z1, cpi)), C_remotion_animate_fixed.SCALE())
  +persp = P.I64.add({P.I64{0, 900} : P.I64}, z2)
  +denom = proj_hex_pt.if_1(P.I64.is_lt(persp, {P.I64{0, 300} : P.I64}), persp)
  +px = P.I64.add(P.I64.from_i32(cx), P.I64.div(P.I64.mul(x1, {P.I64{0, 900} : P.I64}), denom))
  +py = P.I64.add(P.I64.from_i32(cy), P.I64.div(P.I64.mul(y2, {P.I64{0, 900} : P.I64}), denom))
  P.Tup2{P.I64.to_i32(px), P.I64.to_i32(py)}

def draw_hex_ring.while_exit_3(+i: P.U64, +cx: P.I32, +cy: P.I32, +radius: P.I64, +scale_pct: P.I64, +yaw_q16: P.I64, +pitch_q16: P.I64, +canvas: C_remotion_render_canvas.Canvas, +col: C_remotion_render_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_hex_ring.unpack_5(tup: P.Tup2<P.I32, P.I32>, +canvas: C_remotion_render_canvas.Canvas, +x0: P.I32, +y0: P.I32, +col: C_remotion_render_color.Rgba, +i: P.U64, +_fuel_2: Nat, +cx: P.I32, +cy: P.I32, +radius: P.I64, +scale_pct: P.I64, +yaw_q16: P.I64, +pitch_q16: P.I64) -> Unit:
  match tup:
    case P.Tup2{+x1, +y1}:
      _ = C_remotion_render_shapes.draw_line(canvas, x0, y0, x1, y1, P.I32.from_u32(2), col)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_hex_ring.while_2(_fuel_2, P.U64.is_lt(i, {P.U64{0, 6} : P.U64}), i, cx, cy, radius, scale_pct, yaw_q16, pitch_q16, canvas, col)

def draw_hex_ring.unpack_4(tup: P.Tup2<P.I32, P.I32>, +cx: P.I32, +cy: P.I32, +radius: P.I64, +j: P.U64, +scale_pct: P.I64, +yaw_q16: P.I64, +pitch_q16: P.I64, +canvas: C_remotion_render_canvas.Canvas, +col: C_remotion_render_color.Rgba, +i: P.U64, +_fuel_2: Nat) -> Unit:
  match tup:
    case P.Tup2{+x0, +y0}:
      draw_hex_ring.unpack_5(proj_hex_pt(cx, cy, radius, j, scale_pct, yaw_q16, pitch_q16), canvas, x0, y0, col, i, _fuel_2, cx, cy, radius, scale_pct, yaw_q16, pitch_q16)

@unsafe def draw_hex_ring.while_2(_fuel_2: Nat, _cond: Bool, +i: P.U64, +cx: P.I32, +cy: P.I32, +radius: P.I64, +scale_pct: P.I64, +yaw_q16: P.I64, +pitch_q16: P.I64, +canvas: C_remotion_render_canvas.Canvas, +col: C_remotion_render_color.Rgba) -> Unit:
  match _fuel_2 _cond:
    case 0n _:
      draw_hex_ring.while_exit_3(i, cx, cy, radius, scale_pct, yaw_q16, pitch_q16, canvas, col)
    case 1n+_ False{}:
      draw_hex_ring.while_exit_3(i, cx, cy, radius, scale_pct, yaw_q16, pitch_q16, canvas, col)
    case 1n+_fuel_2 True{}:
      +j = P.U64.mod(P.U64.add(i, {P.U64{0, 1} : P.U64}), {P.U64{0, 6} : P.U64})
      draw_hex_ring.unpack_4(proj_hex_pt(cx, cy, radius, i, scale_pct, yaw_q16, pitch_q16), cx, cy, radius, j, scale_pct, yaw_q16, pitch_q16, canvas, col, i, _fuel_2)

def draw_hex_ring(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +radius: P.I64, +scale_pct: P.I64, +yaw_q16: P.I64, +pitch_q16: P.I64, +col: C_remotion_render_color.Rgba) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  draw_hex_ring.while_2(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 6} : P.U64}), i, cx, cy, radius, scale_pct, yaw_q16, pitch_q16, canvas, col)

def emotion_weight_pct(+idx: P.U64, +local: U32) -> P.I64:
  +base = {Con{{P.I64{0, 88} : P.I64}, Con{{P.I64{0, 64} : P.I64}, Con{{P.I64{0, 58} : P.I64}, Con{{P.I64{0, 72} : P.I64}, Con{{P.I64{0, 62} : P.I64}, Con{{P.I64{0, 54} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}} : List<&2, P.I64>}
  +phase = P.I64.add(P.I64.mul(P.I64.from_u32(local), {P.I64{0, 2600} : P.I64}), P.I64.mul(P.I64.from_u64(idx), {P.I64{0, 11200} : P.I64}))
  +wave = P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(phase), {P.I64{0, 20} : P.I64}), C_remotion_animate_fixed.SCALE())
  +pulse = P.I64.div(P.I64.mul(C_remotion_animate_trig.cos_q16(P.I64.div(P.I64.mul(phase, {P.I64{0, 2} : P.I64}), {P.I64{0, 3} : P.I64})), {P.I64{0, 10} : P.I64}), C_remotion_animate_fixed.SCALE())
  C_remotion_animate_fixed.clamp_i64(P.I64.add(P.I64.add(P.List.get_i64(base, P.U64.to_u32(idx)), wave), pulse), {P.I64{0, 34} : P.I64}, {P.I64{0, 98} : P.I64})

def draw_hex_data_poly.while_exit_11(+e: P.U64, +canvas: C_remotion_render_canvas.Canvas, +pts_x: List<&2, P.I32>, +pts_y: List<&2, P.I32>, +edge_col: C_remotion_render_color.Rgba) -> Unit:
  Unit{}

def draw_hex_data_poly.while_10(_fuel_10: Nat, _cond: Bool, +e: P.U64, +canvas: C_remotion_render_canvas.Canvas, +pts_x: List<&2, P.I32>, +pts_y: List<&2, P.I32>, +edge_col: C_remotion_render_color.Rgba) -> Unit:
  match _fuel_10 _cond:
    case 0n _:
      draw_hex_data_poly.while_exit_11(e, canvas, pts_x, pts_y, edge_col)
    case 1n+_ False{}:
      draw_hex_data_poly.while_exit_11(e, canvas, pts_x, pts_y, edge_col)
    case 1n+_fuel_10 True{}:
      +n = P.U64.mod(P.U64.add(e, {P.U64{0, 1} : P.U64}), {P.U64{0, 6} : P.U64})
      _ = C_remotion_render_shapes.draw_line(canvas, P.List.get_i32(pts_x, P.U64.to_u32(e)), P.List.get_i32(pts_y, P.U64.to_u32(e)), P.List.get_i32(pts_x, P.U64.to_u32(n)), P.List.get_i32(pts_y, P.U64.to_u32(n)), P.I32.from_u32(3), edge_col)
      _ = C_remotion_render_shapes.draw_circle_aa(canvas, P.List.get_i32(pts_x, P.U64.to_u32(e)), P.List.get_i32(pts_y, P.U64.to_u32(e)), P.I32.from_u32(5), C_remotion_render_color.Rgba.rgba({255 : U32}, {224 : U32}, {255 : U32}, {245 : U32}))
      +e = P.U64.add(e, {P.U64{0, 1} : P.U64})
      draw_hex_data_poly.while_10(_fuel_10, P.U64.is_lt(e, {P.U64{0, 6} : P.U64}), e, canvas, pts_x, pts_y, edge_col)

def draw_hex_data_poly.while_exit_9(+t: P.U64, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +pts_x: List<&2, P.I32>, +pts_y: List<&2, P.I32>, +fill_col: C_remotion_render_color.Rgba, +edge_col: C_remotion_render_color.Rgba) -> Unit:
  +e = {P.U64{0, 0} : P.U64}
  draw_hex_data_poly.while_10(U32.to_nat(65536), P.U64.is_lt(e, {P.U64{0, 6} : P.U64}), e, canvas, pts_x, pts_y, edge_col)

def draw_hex_data_poly.while_8(_fuel_8: Nat, _cond: Bool, +t: P.U64, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +pts_x: List<&2, P.I32>, +pts_y: List<&2, P.I32>, +fill_col: C_remotion_render_color.Rgba, +edge_col: C_remotion_render_color.Rgba) -> Unit:
  match _fuel_8 _cond:
    case 0n _:
      draw_hex_data_poly.while_exit_9(t, canvas, cx, cy, pts_x, pts_y, fill_col, edge_col)
    case 1n+_ False{}:
      draw_hex_data_poly.while_exit_9(t, canvas, cx, cy, pts_x, pts_y, fill_col, edge_col)
    case 1n+_fuel_8 True{}:
      +n = P.U64.mod(P.U64.add(t, {P.U64{0, 1} : P.U64}), {P.U64{0, 6} : P.U64})
      _ = C_remotion_render_shapes.draw_triangle(canvas, cx, cy, P.List.get_i32(pts_x, P.U64.to_u32(t)), P.List.get_i32(pts_y, P.U64.to_u32(t)), P.List.get_i32(pts_x, P.U64.to_u32(n)), P.List.get_i32(pts_y, P.U64.to_u32(n)), fill_col)
      +t = P.U64.add(t, {P.U64{0, 1} : P.U64})
      draw_hex_data_poly.while_8(_fuel_8, P.U64.is_lt(t, {P.U64{0, 6} : P.U64}), t, canvas, cx, cy, pts_x, pts_y, fill_col, edge_col)

def draw_hex_data_poly.while_exit_7(+k: P.U64, +local: U32, +cx: P.I32, +cy: P.I32, +r64: P.I64, +yaw: P.I64, +pitch: P.I64, +pts_x: List<&2, P.I32>, +pts_y: List<&2, P.I32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  +fill_col = C_remotion_render_color.Rgba.rgba({232 : U32}, {48 : U32}, {198 : U32}, {86 : U32})
  +edge_col = C_remotion_render_color.Rgba.rgba({255 : U32}, {110 : U32}, {236 : U32}, {235 : U32})
  +t = {P.U64{0, 0} : P.U64}
  draw_hex_data_poly.while_8(U32.to_nat(65536), P.U64.is_lt(t, {P.U64{0, 6} : P.U64}), t, canvas, cx, cy, pts_x, pts_y, fill_col, edge_col)

@unsafe def draw_hex_data_poly.unpack_12(tup: P.Tup2<P.I32, P.I32>, +pts_x: List<&2, P.I32>, +k: P.U64, +pts_y: List<&2, P.I32>, +_fuel_6: Nat, +local: U32, +cx: P.I32, +cy: P.I32, +r64: P.I64, +yaw: P.I64, +pitch: P.I64, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match tup:
    case P.Tup2{+px, +py}:
      +pts_x = P.List.set_at(P.I32, pts_x, U32.to_nat(P.U64.to_u32(k)), px)
      +pts_y = P.List.set_at(P.I32, pts_y, U32.to_nat(P.U64.to_u32(k)), py)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      draw_hex_data_poly.while_6(_fuel_6, P.U64.is_lt(k, {P.U64{0, 6} : P.U64}), k, local, cx, cy, r64, yaw, pitch, pts_x, pts_y, canvas)

@unsafe def draw_hex_data_poly.while_6(_fuel_6: Nat, _cond: Bool, +k: P.U64, +local: U32, +cx: P.I32, +cy: P.I32, +r64: P.I64, +yaw: P.I64, +pitch: P.I64, +pts_x: List<&2, P.I32>, +pts_y: List<&2, P.I32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_6 _cond:
    case 0n _:
      draw_hex_data_poly.while_exit_7(k, local, cx, cy, r64, yaw, pitch, pts_x, pts_y, canvas)
    case 1n+_ False{}:
      draw_hex_data_poly.while_exit_7(k, local, cx, cy, r64, yaw, pitch, pts_x, pts_y, canvas)
    case 1n+_fuel_6 True{}:
      +w = emotion_weight_pct(k, local)
      draw_hex_data_poly.unpack_12(proj_hex_pt(cx, cy, r64, k, w, yaw, pitch), pts_x, k, pts_y, _fuel_6, local, cx, cy, r64, yaw, pitch, canvas)

def draw_hex_data_poly(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +r64: P.I64, +yaw: P.I64, +pitch: P.I64, +local: U32) -> Unit:
  +pts_x = P.List.repeat(P.I32, {6 : U32}, P.I32.from_u32(0))
  +pts_y = P.List.repeat(P.I32, {6 : U32}, P.I32.from_u32(0))
  +k = {P.U64{0, 0} : P.U64}
  draw_hex_data_poly.while_6(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 6} : P.U64}), k, local, cx, cy, r64, yaw, pitch, pts_x, pts_y, canvas)

def draw_hex_radar.if_16(cond: Bool, +radius: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(16)
    case False{}:
      P.I32.div(radius, P.I32.from_u32(5))

def draw_hex_radar.while_exit_15(+i: P.U64, +cx: P.I32, +cy: P.I32, +r64: P.I64, +yaw: P.I64, +pitch: P.I64, +canvas: C_remotion_render_canvas.Canvas, +local: U32, +radius: P.I32) -> Unit:
  _ = draw_hex_data_poly(canvas, cx, cy, r64, yaw, pitch, local)
  +orb_r = draw_hex_radar.if_16(P.I32.is_lt(P.I32.div(radius, P.I32.from_u32(5)), P.I32.from_u32(16)), radius)
  M_cinema.draw_pinwheel_orb(canvas, cx, cy, orb_r, P.I64.mul(P.I64.from_u32(local), {P.I64{0, 2400} : P.I64}), {3 : U32}, {250 : U32}, {0 : U32})

@unsafe def draw_hex_radar.unpack_17(tup: P.Tup2<P.I32, P.I32>, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +i: P.U64, +_fuel_14: Nat, +r64: P.I64, +yaw: P.I64, +pitch: P.I64, +local: U32, +radius: P.I32) -> Unit:
  match tup:
    case P.Tup2{+ox, +oy}:
      _ = C_remotion_render_shapes.draw_line(canvas, cx, cy, ox, oy, P.I32.from_u32(1), C_remotion_render_color.Rgba.rgba({138 : U32}, {108 : U32}, {212 : U32}, {85 : U32}))
      _ = C_remotion_render_shapes.draw_circle_aa(canvas, ox, oy, P.I32.from_u32(3), C_remotion_render_color.Rgba.rgba({220 : U32}, {200 : U32}, {255 : U32}, {195 : U32}))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_hex_radar.while_14(_fuel_14, P.U64.is_lt(i, {P.U64{0, 6} : P.U64}), i, cx, cy, r64, yaw, pitch, canvas, local, radius)

@unsafe def draw_hex_radar.while_14(_fuel_14: Nat, _cond: Bool, +i: P.U64, +cx: P.I32, +cy: P.I32, +r64: P.I64, +yaw: P.I64, +pitch: P.I64, +canvas: C_remotion_render_canvas.Canvas, +local: U32, +radius: P.I32) -> Unit:
  match _fuel_14 _cond:
    case 0n _:
      draw_hex_radar.while_exit_15(i, cx, cy, r64, yaw, pitch, canvas, local, radius)
    case 1n+_ False{}:
      draw_hex_radar.while_exit_15(i, cx, cy, r64, yaw, pitch, canvas, local, radius)
    case 1n+_fuel_14 True{}:
      draw_hex_radar.unpack_17(proj_hex_pt(cx, cy, r64, i, {P.I64{0, 100} : P.I64}, yaw, pitch), canvas, cx, cy, i, _fuel_14, r64, yaw, pitch, local, radius)

def draw_hex_radar.if_13(cond: Bool, +radius: P.I32, +local: U32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r64 = P.I64.from_i32(radius)
      +yaw = P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(P.I64.mul(P.I64.from_u32(local), {P.I64{0, 1100} : P.I64})), {P.I64{0, 5200} : P.I64}), C_remotion_animate_fixed.SCALE())
      +pitch = P.I64.add({P.I64{0, 3600} : P.I64}, P.I64.div(P.I64.mul(C_remotion_animate_trig.cos_q16(P.I64.mul(P.I64.from_u32(local), {P.I64{0, 850} : P.I64})), {P.I64{0, 1900} : P.I64}), C_remotion_animate_fixed.SCALE()))
      +ring_col = C_remotion_render_color.Rgba.rgba({148 : U32}, {122 : U32}, {224 : U32}, {105 : U32})
      +outer_col = C_remotion_render_color.Rgba.rgba({182 : U32}, {152 : U32}, {248 : U32}, {155 : U32})
      _ = draw_hex_ring(canvas, cx, cy, r64, {P.I64{0, 100} : P.I64}, yaw, pitch, outer_col)
      _ = draw_hex_ring(canvas, cx, cy, r64, {P.I64{0, 68} : P.I64}, yaw, pitch, ring_col)
      _ = draw_hex_ring(canvas, cx, cy, r64, {P.I64{0, 38} : P.I64}, yaw, pitch, ring_col)
      +i = {P.U64{0, 0} : P.U64}
      draw_hex_radar.while_14(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 6} : P.U64}), i, cx, cy, r64, yaw, pitch, canvas, local, radius)

def draw_hex_radar(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +radius: P.I32, +local: U32) -> Unit:
  draw_hex_radar.if_13(P.I32.is_le(radius, P.I32.from_u32(10)), radius, local, canvas, cx, cy)

def bar_color_at(+norm_dist: P.I64) -> P.Tup2<C_remotion_render_color.Rgba, C_remotion_render_color.Rgba>:
  +t = C_remotion_animate_fixed.clamp_i64(norm_dist, {P.I64{0, 0} : P.I64}, {P.I64{0, 256} : P.I64})
  +inv = P.I64.sub({P.I64{0, 256} : P.I64}, t)
  +r = P.I64.to_u32(P.I64.sar(P.I64.add(P.I64.mul({P.I64{0, 252} : P.I64}, inv), P.I64.mul({P.I64{0, 148} : P.I64}, t)), {8 : U32}))
  +g = P.I64.to_u32(P.I64.sar(P.I64.add(P.I64.mul({P.I64{0, 248} : P.I64}, inv), P.I64.mul({P.I64{0, 66} : P.I64}, t)), {8 : U32}))
  +b = P.I64.to_u32(P.I64.sar(P.I64.add(P.I64.mul({P.I64{0, 255} : P.I64}, inv), P.I64.mul({P.I64{0, 244} : P.I64}, t)), {8 : U32}))
  P.Tup2{C_remotion_render_color.Rgba.rgba(r, g, b, {248 : U32}), C_remotion_render_color.Rgba.rgba({156 : U32}, {72 : U32}, {255 : U32}, {58 : U32})}

def draw_waveform_bars.if_18(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(35)
    case False{}:
      P.I32.from_u32(31)

def draw_waveform_bars.if_20(cond: Bool, +pitch: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.div(P.I32.mul(pitch, P.I32.from_u32(58)), P.I32.from_u32(100))
    case False{}:
      P.I32.div(P.I32.mul(pitch, P.I32.from_u32(64)), P.I32.from_u32(100))

def draw_waveform_bars.if_21(cond: Bool, +bar_w: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(3)
    case False{}:
      bar_w

def draw_waveform_bars.if_22(cond: Bool, +mid: P.I64) -> P.I64:
  match cond:
    case True{}:
      mid
    case False{}:
      {P.I64{0, 1} : P.I64}

def draw_waveform_bars.while_exit_24(+i: P.I32, +count: P.I32, +mid: P.I64, +mid_div: P.I64, +local: U32, +max_h: P.I32, +start_x: P.I32, +pitch: P.I32, +bw: P.I32, +cy: P.I32, +mode: U32, +canvas: C_remotion_render_canvas.Canvas, +rad: P.I32) -> Unit:
  Unit{}

def draw_waveform_bars.if_25(cond: Bool, +ii: P.I64, +mid: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(ii, mid)
    case False{}:
      P.I64.sub(mid, ii)

def draw_waveform_bars.if_26(cond: Bool, +max_h: P.I32, +bh_raw: P.I32) -> P.I32:
  match cond:
    case True{}:
      max_h
    case False{}:
      bh_raw

@unsafe def draw_waveform_bars.if_28(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +bx: P.I32, +by: P.I32, +bw: P.I32, +bh: P.I32, +rad: P.I32, +glow_col: C_remotion_render_color.Rgba, +bar_col: C_remotion_render_color.Rgba, +i: P.I32, +count: P.I32, +_fuel_23: Nat, +mid: P.I64, +mid_div: P.I64, +local: U32, +max_h: P.I32, +start_x: P.I32, +pitch: P.I32, +cy: P.I32, +mode: U32) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, P.I32.sub(bx, P.I32.from_u32(4)), P.I32.sub(by, P.I32.from_u32(5)), P.I32.add(bw, P.I32.from_u32(8)), P.I32.add(bh, P.I32.from_u32(10)), P.I32.add(rad, P.I32.from_u32(4)), glow_col)
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, bx, by, bw, bh, rad, bar_col)
      +i = P.I32.add(i, P.I32.from_u32(1))
      draw_waveform_bars.while_23(_fuel_23, P.I32.is_lt(i, count), i, count, mid, mid_div, local, max_h, start_x, pitch, bw, cy, mode, canvas, rad)
    case False{}:
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, bx, by, bw, bh, rad, bar_col)
      +i = P.I32.add(i, P.I32.from_u32(1))
      draw_waveform_bars.while_23(_fuel_23, P.I32.is_lt(i, count), i, count, mid, mid_div, local, max_h, start_x, pitch, bw, cy, mode, canvas, rad)

def draw_waveform_bars.unpack_27(tup: P.Tup2<C_remotion_render_color.Rgba, C_remotion_render_color.Rgba>, +mode: U32, +canvas: C_remotion_render_canvas.Canvas, +bx: P.I32, +by: P.I32, +bw: P.I32, +bh: P.I32, +rad: P.I32, +i: P.I32, +count: P.I32, +_fuel_23: Nat, +mid: P.I64, +mid_div: P.I64, +local: U32, +max_h: P.I32, +start_x: P.I32, +pitch: P.I32, +cy: P.I32) -> Unit:
  match tup:
    case P.Tup2{+bar_col, +glow_col}:
      draw_waveform_bars.if_28(U32.is_ne(mode, {0 : U32}), canvas, bx, by, bw, bh, rad, glow_col, bar_col, i, count, _fuel_23, mid, mid_div, local, max_h, start_x, pitch, cy, mode)

@unsafe def draw_waveform_bars.while_23(_fuel_23: Nat, _cond: Bool, +i: P.I32, +count: P.I32, +mid: P.I64, +mid_div: P.I64, +local: U32, +max_h: P.I32, +start_x: P.I32, +pitch: P.I32, +bw: P.I32, +cy: P.I32, +mode: U32, +canvas: C_remotion_render_canvas.Canvas, +rad: P.I32) -> Unit:
  match _fuel_23 _cond:
    case 0n _:
      draw_waveform_bars.while_exit_24(i, count, mid, mid_div, local, max_h, start_x, pitch, bw, cy, mode, canvas, rad)
    case 1n+_ False{}:
      draw_waveform_bars.while_exit_24(i, count, mid, mid_div, local, max_h, start_x, pitch, bw, cy, mode, canvas, rad)
    case 1n+_fuel_23 True{}:
      +ii = P.I64.from_i32(i)
      +dist = draw_waveform_bars.if_25(P.I64.is_ge(ii, mid), ii, mid)
      +norm = P.I64.div(P.I64.mul(dist, {P.I64{0, 256} : P.I64}), mid_div)
      +inv_n = P.I64.sub({P.I64{0, 256} : P.I64}, norm)
      +env = P.I64.add({P.I64{0, 68} : P.I64}, P.I64.sar(P.I64.mul(inv_n, {P.I64{0, 188} : P.I64}), {8 : U32}))
      +ph1 = P.I64.add(P.I64.mul(P.I64.from_u32(local), {P.I64{0, 5200} : P.I64}), P.I64.mul(ii, {P.I64{0, 14500} : P.I64}))
      +ph2 = P.I64.sub(P.I64.mul(P.I64.from_u32(local), {P.I64{0, 9400} : P.I64}), P.I64.mul(ii, {P.I64{0, 19200} : P.I64}))
      +beat = P.I64.add({P.I64{0, 195} : P.I64}, P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(P.I64.mul(P.I64.from_u32(local), {P.I64{0, 4400} : P.I64})), {P.I64{0, 55} : P.I64}), C_remotion_animate_fixed.SCALE()))
      +w1 = P.I64.sar(P.I64.add(C_remotion_animate_trig.sin_q16(ph1), C_remotion_animate_fixed.SCALE()), {9 : U32})
      +w2 = P.I64.sar(P.I64.add(C_remotion_animate_trig.cos_q16(ph2), C_remotion_animate_fixed.SCALE()), {9 : U32})
      +mod_w = P.I64.add({P.I64{0, 135} : P.I64}, P.I64.sar(P.I64.add(P.I64.mul(w1, {P.I64{0, 75} : P.I64}), P.I64.mul(w2, {P.I64{0, 46} : P.I64})), {8 : U32}))
      +amp = P.I64.sar(P.I64.mul(env, mod_w), {8 : U32})
      +shaped = P.I64.sar(P.I64.mul(amp, beat), {8 : U32})
      +bh_raw = P.I32.add(P.I32.from_u32(14), P.I64.to_i32(P.I64.sar(P.I64.mul(P.I64.from_i32(max_h), shaped), {8 : U32})))
      +bh = draw_waveform_bars.if_26(P.I32.is_gt(bh_raw, max_h), max_h, bh_raw)
      +bx = P.I32.add(P.I32.add(start_x, P.I32.mul(i, pitch)), P.I32.div(P.I32.sub(pitch, bw), P.I32.from_u32(2)))
      +by = P.I32.sub(cy, P.I32.div(bh, P.I32.from_u32(2)))
      draw_waveform_bars.unpack_27(bar_color_at(norm), mode, canvas, bx, by, bw, bh, rad, i, count, _fuel_23, mid, mid_div, local, max_h, start_x, pitch, cy)

def draw_waveform_bars.if_19(cond: Bool, +width: P.I32, +count: P.I32, +mode: U32, +cx: P.I32, +local: U32, +max_h: P.I32, +cy: P.I32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +pitch = P.I32.div(width, count)
      +bar_w = draw_waveform_bars.if_20(U32.is_eq(mode, {0 : U32}), pitch)
      +bw = draw_waveform_bars.if_21(P.I32.is_lt(bar_w, P.I32.from_u32(3)), bar_w)
      +rad = P.I32.div(bw, P.I32.from_u32(2))
      +start_x = P.I32.sub(cx, P.I32.div(P.I32.mul(count, pitch), P.I32.from_u32(2)))
      +mid = P.I64.from_i32(P.I32.div(count, P.I32.from_u32(2)))
      +mid_div = draw_waveform_bars.if_22(P.I64.is_gt(mid, {P.I64{0, 0} : P.I64}), mid)
      +i = P.I32.from_u32(0)
      draw_waveform_bars.while_23(U32.to_nat(65536), P.I32.is_lt(i, count), i, count, mid, mid_div, local, max_h, start_x, pitch, bw, cy, mode, canvas, rad)

def draw_waveform_bars(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +width: P.I32, +max_h: P.I32, +local: U32, +mode: U32) -> Unit:
  +count = draw_waveform_bars.if_18(U32.is_eq(mode, {0 : U32}))
  draw_waveform_bars.if_19((P.I32.is_lt(width, P.I32.mul(count, P.I32.from_u32(2))) || P.I32.is_lt(max_h, P.I32.from_u32(6))), width, count, mode, cx, local, max_h, cy, canvas)

def draw_rain_streaks.while_exit_31(+i: P.I32, +count: P.I32, +w: P.I32, +local: U32, +slant: P.I32, +h: P.I32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

def draw_rain_streaks.if_32(cond: Bool) -> U32:
  match cond:
    case True{}:
      {38 : U32}
    case False{}:
      {22 : U32}

def draw_rain_streaks.if_33(cond: Bool, +h2: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.add(P.I32.from_u32(64), P.I32.from_u32((h2 % {40 : U32} : U32)))
    case False{}:
      P.I32.add(P.I32.from_u32(36), P.I32.from_u32((h2 % {28 : U32} : U32)))

def draw_rain_streaks.if_34(cond: Bool, +x0: P.I32, +w: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.add(P.I32.add(x0, w), P.I32.from_u32(240))
    case False{}:
      x0

def draw_rain_streaks.if_35(cond: Bool, +alpha: U32) -> U32:
  match cond:
    case True{}:
      alpha
    case False{}:
      ((alpha * {58 : U32} : U32) / {100 : U32} : U32)

def draw_rain_streaks.if_36(cond: Bool, +a: U32) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgba({218 : U32}, {226 : U32}, {255 : U32}, a)
    case False{}:
      C_remotion_render_color.Rgba.rgba({146 : U32}, {152 : U32}, {218 : U32}, a)

def draw_rain_streaks.if_37(cond: Bool) -> U32:
  match cond:
    case True{}:
      {2 : U32}
    case False{}:
      {1 : U32}

def draw_rain_streaks.while_30(_fuel_30: Nat, _cond: Bool, +i: P.I32, +count: P.I32, +w: P.I32, +local: U32, +slant: P.I32, +h: P.I32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_30 _cond:
    case 0n _:
      draw_rain_streaks.while_exit_31(i, count, w, local, slant, h, alpha, canvas)
    case 1n+_ False{}:
      draw_rain_streaks.while_exit_31(i, count, w, local, slant, h, alpha, canvas)
    case 1n+_fuel_30 True{}:
      +h1 = C_remotion_core_random.random_u32(((P.I32.to_u32(i) * {2654435761 : U32} : U32) + {17 : U32} : U32))
      +h2 = C_remotion_core_random.random_u32(((h1 * {2246822519 : U32} : U32) + {97 : U32} : U32))
      +near = U32.is_eq(U32.and(h1, {3 : U32}), {0 : U32})
      +speed = draw_rain_streaks.if_32(near)
      +len = draw_rain_streaks.if_33(near, h2)
      +x0 = P.I32.mod(P.I32.sub(P.I32.sub(P.I32.from_u32((h1 % (P.I32.to_u32(w) + {240 : U32} : U32) : U32)), P.I32.from_u32(80)), P.I32.div(P.I32.mul(P.I32.from_u32(local), slant), P.I32.from_u32(4))), P.I32.add(w, P.I32.from_u32(240)))
      +sx = draw_rain_streaks.if_34(P.I32.is_lt(x0, P.I32.neg(P.I32.from_u32(80))), x0, w)
      +sy = P.I32.sub(P.I32.mod(P.I32.add(P.I32.from_u32((h2 % (P.I32.to_u32(h) + {120 : U32} : U32) : U32)), P.I32.mul(P.I32.from_u32(local), P.I32.from_u32(speed))), P.I32.add(h, P.I32.from_u32(120))), P.I32.from_u32(60))
      +dx = P.I32.div(P.I32.neg(P.I32.mul(len, slant)), P.I32.from_u32(100))
      +a = draw_rain_streaks.if_35(near, alpha)
      +col = draw_rain_streaks.if_36(near, a)
      +thick = draw_rain_streaks.if_37(near)
      _ = C_remotion_render_shapes.draw_line(canvas, sx, sy, P.I32.add(sx, dx), P.I32.add(sy, len), P.I32.from_u32(thick), col)
      +i = P.I32.add(i, P.I32.from_u32(1))
      draw_rain_streaks.while_30(_fuel_30, P.I32.is_lt(i, count), i, count, w, local, slant, h, alpha, canvas)

def draw_rain_streaks.if_29(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +count: P.I32, +local: U32, +slant: P.I32, +alpha: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +w = P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))
      +h = P.I32.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas))
      +i = P.I32.from_u32(0)
      draw_rain_streaks.while_30(U32.to_nat(65536), P.I32.is_lt(i, count), i, count, w, local, slant, h, alpha, canvas)

def draw_rain_streaks(+canvas: C_remotion_render_canvas.Canvas, +local: U32, +count: P.I32, +slant: P.I32, +alpha: U32) -> Unit:
  draw_rain_streaks.if_29((((P.I32.is_le(count, P.I32.from_u32(0)) || U32.is_eq(alpha, {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), canvas, count, local, slant, alpha)

def draw_star_flare.while_exit_40(+dy: P.I32, +rad: P.I32, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +col: C_remotion_render_color.Rgba) -> Unit:
  Unit{}

def draw_star_flare.if_41(cond: Bool, +dy: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(dy)
    case False{}:
      dy

@unsafe def draw_star_flare.while_exit_43(+dx: P.I32, +rad: P.I32, +ay: P.I64, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +dy: P.I32, +col: C_remotion_render_color.Rgba, +_fuel_39: Nat) -> Unit:
  +dy = P.I32.add(dy, P.I32.from_u32(1))
  draw_star_flare.while_39(_fuel_39, P.I32.is_le(dy, rad), dy, rad, peak_a, canvas, cx, cy, col)

def draw_star_flare.if_44(cond: Bool, +dx: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(dx)
    case False{}:
      dx

def draw_star_flare.if_45(cond: Bool, +r64: P.I64, +ax: P.I64, +ay: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(P.I64.sub(r64, ax), P.I64.sub({P.I64{0, 255} : P.I64}, P.I64.mul(ay, {P.I64{0, 60} : P.I64}))), r64)
    case False{}:
      {P.I64{0, 0} : P.I64}

def draw_star_flare.if_46(cond: Bool, +r64: P.I64, +ay: P.I64, +ax: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(P.I64.sub(r64, ay), P.I64.sub({P.I64{0, 255} : P.I64}, P.I64.mul(ax, {P.I64{0, 60} : P.I64}))), r64)
    case False{}:
      {P.I64{0, 0} : P.I64}

def draw_star_flare.if_47(cond: Bool, +halo_lim: P.I64, +dist2: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(P.I64.sub(halo_lim, dist2), {P.I64{0, 140} : P.I64}), halo_lim)
    case False{}:
      {P.I64{0, 0} : P.I64}

def draw_star_flare.if_48(cond: Bool, +spike_h: P.I64, +spike_v: P.I64) -> P.I64:
  match cond:
    case True{}:
      spike_h
    case False{}:
      spike_v

def draw_star_flare.if_50(cond: Bool, +sum: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 255} : P.I64}
    case False{}:
      sum

@unsafe def draw_star_flare.if_49(cond: Bool, +sum: P.I64, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +dx: P.I32, +cy: P.I32, +dy: P.I32, +col: C_remotion_render_color.Rgba, +rad: P.I32, +_fuel_42: Nat, +ay: P.I64, +_fuel_39: Nat) -> Unit:
  match cond:
    case True{}:
      +clamped = draw_star_flare.if_50(P.I64.is_gt(sum, {P.I64{0, 255} : P.I64}), sum)
      +a = P.I64.to_u32(P.I64.sar(P.I64.mul(clamped, P.I64.from_u32(peak_a)), {8 : U32}))
      _ = M_cinema.blend_pixel_additive_fast(canvas, P.I32.add(cx, dx), P.I32.add(cy, dy), C_remotion_render_color.Rgba.with_alpha(col, a))
      +dx = P.I32.add(dx, P.I32.from_u32(1))
      draw_star_flare.while_42(_fuel_42, P.I32.is_le(dx, rad), dx, rad, ay, peak_a, canvas, cx, cy, dy, col, _fuel_39)
    case False{}:
      +dx = P.I32.add(dx, P.I32.from_u32(1))
      draw_star_flare.while_42(_fuel_42, P.I32.is_le(dx, rad), dx, rad, ay, peak_a, canvas, cx, cy, dy, col, _fuel_39)

@unsafe def draw_star_flare.while_42(_fuel_42: Nat, _cond: Bool, +dx: P.I32, +rad: P.I32, +ay: P.I64, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +dy: P.I32, +col: C_remotion_render_color.Rgba, +_fuel_39: Nat) -> Unit:
  match _fuel_42 _cond:
    case 0n _:
      draw_star_flare.while_exit_43(dx, rad, ay, peak_a, canvas, cx, cy, dy, col, _fuel_39)
    case 1n+_ False{}:
      draw_star_flare.while_exit_43(dx, rad, ay, peak_a, canvas, cx, cy, dy, col, _fuel_39)
    case 1n+_fuel_42 True{}:
      +ax = P.I64.from_i32(draw_star_flare.if_44(P.I32.is_lt(dx, P.I32.from_u32(0)), dx))
      +r64 = P.I64.from_i32(rad)
      +spike_h = draw_star_flare.if_45(P.I64.is_le(ay, {P.I64{0, 3} : P.I64}), r64, ax, ay)
      +spike_v = draw_star_flare.if_46(P.I64.is_le(ax, {P.I64{0, 3} : P.I64}), r64, ay, ax)
      +dist2 = P.I64.add(P.I64.mul(ax, ax), P.I64.mul(ay, ay))
      +halo_lim = P.I64.div(P.I64.mul(r64, r64), {P.I64{0, 2} : P.I64})
      +halo = draw_star_flare.if_47(P.I64.is_lt(dist2, halo_lim), halo_lim, dist2)
      +best = draw_star_flare.if_48(P.I64.is_gt(spike_h, spike_v), spike_h, spike_v)
      +sum = P.I64.add(best, halo)
      draw_star_flare.if_49(P.I64.is_gt(sum, {P.I64{0, 10} : P.I64}), sum, peak_a, canvas, cx, dx, cy, dy, col, rad, _fuel_42, ay, _fuel_39)

@unsafe def draw_star_flare.while_39(_fuel_39: Nat, _cond: Bool, +dy: P.I32, +rad: P.I32, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +col: C_remotion_render_color.Rgba) -> Unit:
  match _fuel_39 _cond:
    case 0n _:
      draw_star_flare.while_exit_40(dy, rad, peak_a, canvas, cx, cy, col)
    case 1n+_ False{}:
      draw_star_flare.while_exit_40(dy, rad, peak_a, canvas, cx, cy, col)
    case 1n+_fuel_39 True{}:
      +ay = P.I64.from_i32(draw_star_flare.if_41(P.I32.is_lt(dy, P.I32.from_u32(0)), dy))
      +dx = P.I32.neg(rad)
      draw_star_flare.while_42(U32.to_nat(65536), P.I32.is_le(dx, rad), dx, rad, ay, peak_a, canvas, cx, cy, dy, col, _fuel_39)

def draw_star_flare.if_38(cond: Bool, +rad: P.I32, +peak_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +col: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +dy = P.I32.neg(rad)
      draw_star_flare.while_39(U32.to_nat(65536), P.I32.is_le(dy, rad), dy, rad, peak_a, canvas, cx, cy, col)

def draw_star_flare(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +rad: P.I32, +col: C_remotion_render_color.Rgba, +peak_a: U32) -> Unit:
  draw_star_flare.if_38((P.I32.is_le(rad, P.I32.from_u32(1)) || U32.is_eq(peak_a, {0 : U32})), rad, peak_a, canvas, cx, cy, col)

def draw_wire_arcs.while_exit_52(+curve: P.I64, +w: P.I64, +h: P.I64, +t: P.I64, +canvas: C_remotion_render_canvas.Canvas, +col: C_remotion_render_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_wire_arcs.while_exit_54(+s: P.I64, +w: P.I64, +h: P.I64, +curve: P.I64, +t: P.I64, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +col: C_remotion_render_color.Rgba, +_fuel_51: Nat) -> Unit:
  +curve = P.I64.add(curve, {P.I64{0, 1} : P.I64})
  draw_wire_arcs.while_51(_fuel_51, P.I64.is_lt(curve, {P.I64{0, 4} : P.I64}), curve, w, h, t, canvas, col)

@unsafe def draw_wire_arcs.if_55(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +nx: P.I32, +ny: P.I32, +col: C_remotion_render_color.Rgba, +s: P.I64, +_fuel_53: Nat, +w: P.I64, +h: P.I64, +curve: P.I64, +t: P.I64, +_fuel_51: Nat) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_shapes.draw_line(canvas, px, py, nx, ny, P.I32.from_u32(2), col)
      +px = nx
      +py = ny
      +s = P.I64.add(s, {P.I64{0, 1} : P.I64})
      draw_wire_arcs.while_53(_fuel_53, P.I64.is_le(s, {P.I64{0, 32} : P.I64}), s, w, h, curve, t, canvas, px, py, col, _fuel_51)
    case False{}:
      +px = nx
      +py = ny
      +s = P.I64.add(s, {P.I64{0, 1} : P.I64})
      draw_wire_arcs.while_53(_fuel_53, P.I64.is_le(s, {P.I64{0, 32} : P.I64}), s, w, h, curve, t, canvas, px, py, col, _fuel_51)

@unsafe def draw_wire_arcs.while_53(_fuel_53: Nat, _cond: Bool, +s: P.I64, +w: P.I64, +h: P.I64, +curve: P.I64, +t: P.I64, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +col: C_remotion_render_color.Rgba, +_fuel_51: Nat) -> Unit:
  match _fuel_53 _cond:
    case 0n _:
      draw_wire_arcs.while_exit_54(s, w, h, curve, t, canvas, px, py, col, _fuel_51)
    case 1n+_ False{}:
      draw_wire_arcs.while_exit_54(s, w, h, curve, t, canvas, px, py, col, _fuel_51)
    case 1n+_fuel_53 True{}:
      +u = P.I64.div(P.I64.mul(s, w), {P.I64{0, 32} : P.I64})
      +base_y = P.I64.div(P.I64.mul(h, P.I64.add({P.I64{0, 20} : P.I64}, P.I64.mul(curve, {P.I64{0, 20} : P.I64}))), {P.I64{0, 100} : P.I64})
      +wave = P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(P.I64.add(P.I64.add(P.I64.mul(s, {P.I64{0, 2400} : P.I64}), t), P.I64.mul(curve, {P.I64{0, 14000} : P.I64}))), P.I64.div(h, {P.I64{0, 7} : P.I64})), C_remotion_animate_fixed.SCALE())
      +nx = P.I64.to_i32(u)
      +ny = P.I64.to_i32(P.I64.add(base_y, wave))
      draw_wire_arcs.if_55(P.I64.is_gt(s, {P.I64{0, 0} : P.I64}), canvas, px, py, nx, ny, col, s, _fuel_53, w, h, curve, t, _fuel_51)

@unsafe def draw_wire_arcs.while_51(_fuel_51: Nat, _cond: Bool, +curve: P.I64, +w: P.I64, +h: P.I64, +t: P.I64, +canvas: C_remotion_render_canvas.Canvas, +col: C_remotion_render_color.Rgba) -> Unit:
  match _fuel_51 _cond:
    case 0n _:
      draw_wire_arcs.while_exit_52(curve, w, h, t, canvas, col)
    case 1n+_ False{}:
      draw_wire_arcs.while_exit_52(curve, w, h, t, canvas, col)
    case 1n+_fuel_51 True{}:
      +s = {P.I64{0, 0} : P.I64}
      +px = P.I32.from_u32(0)
      +py = P.I32.from_u32(0)
      draw_wire_arcs.while_53(U32.to_nat(65536), P.I64.is_le(s, {P.I64{0, 32} : P.I64}), s, w, h, curve, t, canvas, px, py, col, _fuel_51)

def draw_wire_arcs(+canvas: C_remotion_render_canvas.Canvas, +local: U32, +alpha: U32) -> Unit:
  +w = P.I64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))
  +h = P.I64.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas))
  +t = P.I64.mul(P.I64.from_u32(local), {P.I64{0, 1800} : P.I64})
  +col = C_remotion_render_color.Rgba.rgba({248 : U32}, {248 : U32}, {255 : U32}, alpha)
  +curve = {P.I64{0, 0} : P.I64}
  draw_wire_arcs.while_51(U32.to_nat(65536), P.I64.is_lt(curve, {P.I64{0, 4} : P.I64}), curve, w, h, t, canvas, col)

def draw_sparkle_field.while_exit_60(+i: P.U64, +local: U32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +rs: List<&2, P.I32>) -> Unit:
  Unit{}

def draw_sparkle_field.if_61(cond: Bool) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({255 : U32}, {224 : U32}, {112 : U32})
    case False{}:
      C_remotion_render_color.Rgba.rgb({255 : U32}, {246 : U32}, {206 : U32})

def draw_sparkle_field.while_59(_fuel_59: Nat, _cond: Bool, +i: P.U64, +local: U32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +rs: List<&2, P.I32>) -> Unit:
  match _fuel_59 _cond:
    case 0n _:
      draw_sparkle_field.while_exit_60(i, local, alpha, canvas, xs, ys, rs)
    case 1n+_ False{}:
      draw_sparkle_field.while_exit_60(i, local, alpha, canvas, xs, ys, rs)
    case 1n+_fuel_59 True{}:
      +tw = P.I64.add({P.I64{0, 165} : P.I64}, P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(P.I64.add(P.I64.mul(P.I64.from_u32(local), {P.I64{0, 5800} : P.I64}), P.I64.mul(P.I64.from_u64(i), {P.I64{0, 12500} : P.I64}))), {P.I64{0, 90} : P.I64}), C_remotion_animate_fixed.SCALE()))
      +a = P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(P.I64.sar(P.I64.mul(P.I64.from_u32(alpha), tw), {8 : U32}), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))
      +col = draw_sparkle_field.if_61(P.U64.is_eq(P.U64.and(i, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}))
      _ = draw_star_flare(canvas, P.List.get_i32(xs, P.U64.to_u32(i)), P.List.get_i32(ys, P.U64.to_u32(i)), P.List.get_i32(rs, P.U64.to_u32(i)), col, a)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_sparkle_field.while_59(_fuel_59, P.U64.is_lt(i, {P.U64{0, 6} : P.U64}), i, local, alpha, canvas, xs, ys, rs)

def draw_sparkle_field.while_exit_63(+i: U32, +local: U32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def draw_sparkle_field.if_64(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +x: P.I32, +y: P.I32, +a: U32, +i: U32, +_fuel_62: Nat, +local: U32, +alpha: U32) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_shapes.draw_circle_aa(canvas, x, y, P.I32.from_u32(2), C_remotion_render_color.Rgba.rgba({255 : U32}, {245 : U32}, {255 : U32}, a))
      +i = (i + {1 : U32} : U32)
      draw_sparkle_field.while_62(_fuel_62, U32.is_lt(i, {18 : U32}), i, local, alpha, canvas)
    case False{}:
      +i = (i + {1 : U32} : U32)
      draw_sparkle_field.while_62(_fuel_62, U32.is_lt(i, {18 : U32}), i, local, alpha, canvas)

@unsafe def draw_sparkle_field.while_62(_fuel_62: Nat, _cond: Bool, +i: U32, +local: U32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_62 _cond:
    case 0n _:
      draw_sparkle_field.while_exit_63(i, local, alpha, canvas)
    case 1n+_ False{}:
      draw_sparkle_field.while_exit_63(i, local, alpha, canvas)
    case 1n+_fuel_62 True{}:
      +h1 = C_remotion_core_random.random_u32(((i * {1664525 : U32} : U32) + {1013904223 : U32} : U32))
      +ang = P.I64.add(P.I64.from_u32(U32.and(h1, {65535 : U32})), P.I64.mul(P.I64.from_u32(local), {P.I64{0, 280} : P.I64}))
      +rad = P.I64.add({P.I64{0, 212} : P.I64}, P.I64.from_u32((U32.shrn(h1, U32.to_nat({16 : U32})) % {130 : U32} : U32)))
      +x = P.I32.add(P.I32.from_u32(640), P.I64.to_i32(P.I64.div(P.I64.mul(C_remotion_animate_trig.cos_q16(ang), rad), C_remotion_animate_fixed.SCALE())))
      +y = P.I32.add(P.I32.from_u32(300), P.I64.to_i32(P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(ang), P.I64.div(P.I64.mul(rad, {P.I64{0, 84} : P.I64}), {P.I64{0, 100} : P.I64})), C_remotion_animate_fixed.SCALE())))
      +tw = P.I64.add({P.I64{0, 110} : P.I64}, P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(P.I64.add(P.I64.mul(P.I64.from_u32(local), {P.I64{0, 7200} : P.I64}), P.I64.mul(P.I64.from_u32(i), {P.I64{0, 8900} : P.I64}))), {P.I64{0, 140} : P.I64}), C_remotion_animate_fixed.SCALE()))
      +a = P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(P.I64.sar(P.I64.mul(P.I64.from_u32(alpha), tw), {8 : U32}), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))
      _ = C_remotion_render_canvas.Canvas.blend_pixel_mode(canvas, x, y, C_remotion_render_color.Rgba.rgba({255 : U32}, {255 : U32}, {255 : U32}, a), C_remotion_render_color.BlendMode.Normal{})
      draw_sparkle_field.if_64(U32.is_eq(U32.and(i, {3 : U32}), {0 : U32}), canvas, x, y, a, i, _fuel_62, local, alpha)

def draw_sparkle_field.if_58(cond: Bool, +local: U32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +xs = {Con{P.I32.from_u32(348), Con{P.I32.from_u32(386), Con{P.I32.from_u32(902), Con{P.I32.from_u32(938), Con{P.I32.from_u32(424), Con{P.I32.from_u32(868), {Nil{} : List<&2, P.I32>}}}}}}} : List<&2, P.I32>}
      +ys = {Con{P.I32.from_u32(286), Con{P.I32.from_u32(426), Con{P.I32.from_u32(280), Con{P.I32.from_u32(422), Con{P.I32.from_u32(232), Con{P.I32.from_u32(466), {Nil{} : List<&2, P.I32>}}}}}}} : List<&2, P.I32>}
      +rs = {Con{P.I32.from_u32(28), Con{P.I32.from_u32(20), Con{P.I32.from_u32(26), Con{P.I32.from_u32(30), Con{P.I32.from_u32(16), Con{P.I32.from_u32(18), {Nil{} : List<&2, P.I32>}}}}}}} : List<&2, P.I32>}
      +i = {P.U64{0, 0} : P.U64}
      draw_sparkle_field.while_59(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 6} : P.U64}), i, local, alpha, canvas, xs, ys, rs)
    case False{}:
      +i = {0 : U32}
      draw_sparkle_field.while_62(U32.to_nat(65536), U32.is_lt(i, {18 : U32}), i, local, alpha, canvas)

def draw_sparkle_field.if_57(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +local: U32, +alpha: U32, +preset: U32) -> Unit:
  match cond:
    case True{}:
      _ = draw_wire_arcs(canvas, local, alpha)
      Unit{}
    case False{}:
      draw_sparkle_field.if_58(U32.is_eq(preset, {0 : U32}), local, alpha, canvas)

def draw_sparkle_field.if_56(cond: Bool, +preset: U32, +canvas: C_remotion_render_canvas.Canvas, +local: U32, +alpha: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      draw_sparkle_field.if_57(U32.is_eq(preset, {2 : U32}), canvas, local, alpha, preset)

def draw_sparkle_field(+canvas: C_remotion_render_canvas.Canvas, +local: U32, +preset: U32, +alpha: U32) -> Unit:
  draw_sparkle_field.if_56(U32.is_eq(alpha, {0 : U32}), preset, canvas, local, alpha)
