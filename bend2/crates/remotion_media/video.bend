import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/media.bend as C_remotion_render_media

type MaskShape is Data:
  MaskShape.None{}
  MaskShape.Circle{}
  MaskShape.RoundedRect{f0: P.I32}

type BlitRowCfg is Data:
  BlitRowCfg{src_w: P.I64, dst_x: P.I64, dst_w: P.I32, dst_h: P.I32, dy: P.I32, py: P.I32, x_start: P.I64, x_end: P.I64, alpha: U32, mask: MaskShape, mode: C_remotion_render_color.BlendMode}

def BlitRowCfg.get_src_w(s: BlitRowCfg) -> P.I64:
  match s:
    case BlitRowCfg{src_w, _, _, _, _, _, _, _, _, _, _}:
      src_w

def BlitRowCfg.get_dst_x(s: BlitRowCfg) -> P.I64:
  match s:
    case BlitRowCfg{_, dst_x, _, _, _, _, _, _, _, _, _}:
      dst_x

def BlitRowCfg.get_dst_w(s: BlitRowCfg) -> P.I32:
  match s:
    case BlitRowCfg{_, _, dst_w, _, _, _, _, _, _, _, _}:
      dst_w

def BlitRowCfg.get_dst_h(s: BlitRowCfg) -> P.I32:
  match s:
    case BlitRowCfg{_, _, _, dst_h, _, _, _, _, _, _, _}:
      dst_h

def BlitRowCfg.get_dy(s: BlitRowCfg) -> P.I32:
  match s:
    case BlitRowCfg{_, _, _, _, dy, _, _, _, _, _, _}:
      dy

def BlitRowCfg.get_py(s: BlitRowCfg) -> P.I32:
  match s:
    case BlitRowCfg{_, _, _, _, _, py, _, _, _, _, _}:
      py

def BlitRowCfg.get_x_start(s: BlitRowCfg) -> P.I64:
  match s:
    case BlitRowCfg{_, _, _, _, _, _, x_start, _, _, _, _}:
      x_start

def BlitRowCfg.get_x_end(s: BlitRowCfg) -> P.I64:
  match s:
    case BlitRowCfg{_, _, _, _, _, _, _, x_end, _, _, _}:
      x_end

def BlitRowCfg.get_alpha(s: BlitRowCfg) -> U32:
  match s:
    case BlitRowCfg{_, _, _, _, _, _, _, _, alpha, _, _}:
      alpha

def BlitRowCfg.get_mask(s: BlitRowCfg) -> MaskShape:
  match s:
    case BlitRowCfg{_, _, _, _, _, _, _, _, _, mask, _}:
      mask

def BlitRowCfg.get_mode(s: BlitRowCfg) -> C_remotion_render_color.BlendMode:
  match s:
    case BlitRowCfg{_, _, _, _, _, _, _, _, _, _, mode}:
      mode

type PpmBilerpRow is Data:
  PpmBilerpRow{data_off: P.U64, src_w: P.U64, src_h: P.U64, dst_x: P.I64, dst_w: P.I64, py: P.I32, y0: P.U64, y1: P.U64, fy: U32, x_start: P.I64, x_end: P.I64, alpha: U32, mode: C_remotion_render_color.BlendMode}

def PpmBilerpRow.get_data_off(s: PpmBilerpRow) -> P.U64:
  match s:
    case PpmBilerpRow{data_off, _, _, _, _, _, _, _, _, _, _, _, _}:
      data_off

def PpmBilerpRow.get_src_w(s: PpmBilerpRow) -> P.U64:
  match s:
    case PpmBilerpRow{_, src_w, _, _, _, _, _, _, _, _, _, _, _}:
      src_w

def PpmBilerpRow.get_src_h(s: PpmBilerpRow) -> P.U64:
  match s:
    case PpmBilerpRow{_, _, src_h, _, _, _, _, _, _, _, _, _, _}:
      src_h

def PpmBilerpRow.get_dst_x(s: PpmBilerpRow) -> P.I64:
  match s:
    case PpmBilerpRow{_, _, _, dst_x, _, _, _, _, _, _, _, _, _}:
      dst_x

def PpmBilerpRow.get_dst_w(s: PpmBilerpRow) -> P.I64:
  match s:
    case PpmBilerpRow{_, _, _, _, dst_w, _, _, _, _, _, _, _, _}:
      dst_w

def PpmBilerpRow.get_py(s: PpmBilerpRow) -> P.I32:
  match s:
    case PpmBilerpRow{_, _, _, _, _, py, _, _, _, _, _, _, _}:
      py

def PpmBilerpRow.get_y0(s: PpmBilerpRow) -> P.U64:
  match s:
    case PpmBilerpRow{_, _, _, _, _, _, y0, _, _, _, _, _, _}:
      y0

def PpmBilerpRow.get_y1(s: PpmBilerpRow) -> P.U64:
  match s:
    case PpmBilerpRow{_, _, _, _, _, _, _, y1, _, _, _, _, _}:
      y1

def PpmBilerpRow.get_fy(s: PpmBilerpRow) -> U32:
  match s:
    case PpmBilerpRow{_, _, _, _, _, _, _, _, fy, _, _, _, _}:
      fy

def PpmBilerpRow.get_x_start(s: PpmBilerpRow) -> P.I64:
  match s:
    case PpmBilerpRow{_, _, _, _, _, _, _, _, _, x_start, _, _, _}:
      x_start

def PpmBilerpRow.get_x_end(s: PpmBilerpRow) -> P.I64:
  match s:
    case PpmBilerpRow{_, _, _, _, _, _, _, _, _, _, x_end, _, _}:
      x_end

def PpmBilerpRow.get_alpha(s: PpmBilerpRow) -> U32:
  match s:
    case PpmBilerpRow{_, _, _, _, _, _, _, _, _, _, _, alpha, _}:
      alpha

def PpmBilerpRow.get_mode(s: PpmBilerpRow) -> C_remotion_render_color.BlendMode:
  match s:
    case PpmBilerpRow{_, _, _, _, _, _, _, _, _, _, _, _, mode}:
      mode

type SpriteAffine is Data:
  SpriteAffine{src_w: P.U64, src_h: P.U64, max_u: P.I64, max_v: P.I64, du_dx: P.I64, dv_dx: P.I64, x0: P.I32, x1: P.I32, alpha: U32, mode: C_remotion_render_color.BlendMode}

def SpriteAffine.get_src_w(s: SpriteAffine) -> P.U64:
  match s:
    case SpriteAffine{src_w, _, _, _, _, _, _, _, _, _}:
      src_w

def SpriteAffine.get_src_h(s: SpriteAffine) -> P.U64:
  match s:
    case SpriteAffine{_, src_h, _, _, _, _, _, _, _, _}:
      src_h

def SpriteAffine.get_max_u(s: SpriteAffine) -> P.I64:
  match s:
    case SpriteAffine{_, _, max_u, _, _, _, _, _, _, _}:
      max_u

def SpriteAffine.get_max_v(s: SpriteAffine) -> P.I64:
  match s:
    case SpriteAffine{_, _, _, max_v, _, _, _, _, _, _}:
      max_v

def SpriteAffine.get_du_dx(s: SpriteAffine) -> P.I64:
  match s:
    case SpriteAffine{_, _, _, _, du_dx, _, _, _, _, _}:
      du_dx

def SpriteAffine.get_dv_dx(s: SpriteAffine) -> P.I64:
  match s:
    case SpriteAffine{_, _, _, _, _, dv_dx, _, _, _, _}:
      dv_dx

def SpriteAffine.get_x0(s: SpriteAffine) -> P.I32:
  match s:
    case SpriteAffine{_, _, _, _, _, _, x0, _, _, _}:
      x0

def SpriteAffine.get_x1(s: SpriteAffine) -> P.I32:
  match s:
    case SpriteAffine{_, _, _, _, _, _, _, x1, _, _}:
      x1

def SpriteAffine.get_alpha(s: SpriteAffine) -> U32:
  match s:
    case SpriteAffine{_, _, _, _, _, _, _, _, alpha, _}:
      alpha

def SpriteAffine.get_mode(s: SpriteAffine) -> C_remotion_render_color.BlendMode:
  match s:
    case SpriteAffine{_, _, _, _, _, _, _, _, _, mode}:
      mode

def min_i32.if_1(cond: Bool, +a: P.I32, +b: P.I32) -> P.I32:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i32(+a: P.I32, +b: P.I32) -> P.I32:
  min_i32.if_1(P.I32.is_lt(a, b), a, b)

def min_i64.if_2(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i64(+a: P.I64, +b: P.I64) -> P.I64:
  min_i64.if_2(P.I64.is_lt(a, b), a, b)

def max_i64.if_3(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def max_i64(+a: P.I64, +b: P.I64) -> P.I64:
  max_i64.if_3(P.I64.is_gt(a, b), a, b)

def combine_alpha(+a: U32, +m: U32) -> U32:
  ((a * m : U32) / {255 : U32} : U32)

def isqrt_i64.while_exit_6(+y: P.I64, +x: P.I64, +n: P.I64) -> P.I64:
  x

@unsafe def isqrt_i64.if_7(cond: Bool, +y: P.I64, +x: P.I64, +n: P.I64, +_fuel_5: Nat) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +y = P.I64.div(P.I64.add(x, P.I64.div(n, x)), {P.I64{0, 2} : P.I64})
      isqrt_i64.while_5(_fuel_5, P.I64.is_lt(y, x), y, x, n)

@unsafe def isqrt_i64.while_5(_fuel_5: Nat, _cond: Bool, +y: P.I64, +x: P.I64, +n: P.I64) -> P.I64:
  match _fuel_5 _cond:
    case 0n _:
      isqrt_i64.while_exit_6(y, x, n)
    case 1n+_ False{}:
      isqrt_i64.while_exit_6(y, x, n)
    case 1n+_fuel_5 True{}:
      +x = y
      isqrt_i64.if_7(P.I64.is_le(x, {P.I64{0, 0} : P.I64}), y, x, n, _fuel_5)

def isqrt_i64.if_4(cond: Bool, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +x = n
      +y = P.I64.div(P.I64.add(x, {P.I64{0, 1} : P.I64}), {P.I64{0, 2} : P.I64})
      isqrt_i64.while_5(U32.to_nat(65536), P.I64.is_lt(y, x), y, x, n)

def isqrt_i64(+n: P.I64) -> P.I64:
  isqrt_i64.if_4(P.I64.is_le(n, {P.I64{0, 0} : P.I64}), n)

def circle_edge_alpha.if_9(cond: Bool, +r2_val: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(r2_val, {P.I64{0, 1} : P.I64})
    case False{}:
      {P.I64{0, 0} : P.I64}

def circle_edge_alpha.if_13(cond: Bool, +cov: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(cov)

def circle_edge_alpha.if_12(cond: Bool, +cov: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      circle_edge_alpha.if_13(P.I64.is_ge(cov, {P.I64{0, 255} : P.I64}), cov)

def circle_edge_alpha.if_11(cond: Bool, +d2: P.I64, +r2_val: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +dist_256 = isqrt_i64(P.I64.mul(d2, {P.I64{0, 16384} : P.I64}))
      +cov = P.I64.sub(P.I64.add(P.I64.mul(r2_val, {P.I64{0, 128} : P.I64}), {P.I64{0, 128} : P.I64}), dist_256)
      circle_edge_alpha.if_12(P.I64.is_le(cov, {P.I64{0, 0} : P.I64}), cov)

def circle_edge_alpha.if_10(cond: Bool, +r2_val: P.I64, +d2: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      +outer = P.I64.add(r2_val, {P.I64{0, 1} : P.I64})
      circle_edge_alpha.if_11(P.I64.is_ge(d2, P.I64.mul(outer, outer)), d2, r2_val)

def circle_edge_alpha.if_8(cond: Bool, +dx2: P.I64, +dy2: P.I64, +r2_val: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +d2 = P.I64.add(P.I64.mul(dx2, dx2), P.I64.mul(dy2, dy2))
      +inner = circle_edge_alpha.if_9(P.I64.is_gt(r2_val, {P.I64{0, 1} : P.I64}), r2_val)
      circle_edge_alpha.if_10(P.I64.is_le(d2, P.I64.mul(inner, inner)), r2_val, d2)

def circle_edge_alpha(+dx2: P.I64, +dy2: P.I64, +r2_val: P.I64) -> U32:
  circle_edge_alpha.if_8(P.I64.is_le(r2_val, {P.I64{0, 0} : P.I64}), dx2, dy2, r2_val)

def rounded_rect_alpha.if_17(cond: Bool, +dy: P.I32, +h: P.I32, +r: P.I32, +dx2: P.I64, +r2: P.I64) -> U32:
  match cond:
    case True{}:
      +dy2 = P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(dy), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.mul(P.I64.from_i32(P.I32.sub(h, r)), {P.I64{0, 2} : P.I64}))
      circle_edge_alpha(dx2, dy2, r2)
    case False{}:
      {255 : U32}

def rounded_rect_alpha.if_16(cond: Bool, +r2: P.I64, +dy: P.I32, +dx2: P.I64, +h: P.I32, +r: P.I32) -> U32:
  match cond:
    case True{}:
      +dy2 = P.I64.sub(r2, P.I64.add(P.I64.mul(P.I64.from_i32(dy), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
      circle_edge_alpha(dx2, dy2, r2)
    case False{}:
      rounded_rect_alpha.if_17(P.I32.is_ge(dy, P.I32.sub(h, r)), dy, h, r, dx2, r2)

def rounded_rect_alpha.if_20(cond: Bool, +dy: P.I32, +h: P.I32, +r: P.I32, +dx2: P.I64, +r2: P.I64) -> U32:
  match cond:
    case True{}:
      +dy2 = P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(dy), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.mul(P.I64.from_i32(P.I32.sub(h, r)), {P.I64{0, 2} : P.I64}))
      circle_edge_alpha(dx2, dy2, r2)
    case False{}:
      {255 : U32}

def rounded_rect_alpha.if_19(cond: Bool, +r2: P.I64, +dy: P.I32, +dx2: P.I64, +h: P.I32, +r: P.I32) -> U32:
  match cond:
    case True{}:
      +dy2 = P.I64.sub(r2, P.I64.add(P.I64.mul(P.I64.from_i32(dy), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
      circle_edge_alpha(dx2, dy2, r2)
    case False{}:
      rounded_rect_alpha.if_20(P.I32.is_ge(dy, P.I32.sub(h, r)), dy, h, r, dx2, r2)

def rounded_rect_alpha.if_18(cond: Bool, +dx: P.I32, +w: P.I32, +r: P.I32, +dy: P.I32, +r2: P.I64, +h: P.I32) -> U32:
  match cond:
    case True{}:
      +dx2 = P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(dx), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.mul(P.I64.from_i32(P.I32.sub(w, r)), {P.I64{0, 2} : P.I64}))
      rounded_rect_alpha.if_19(P.I32.is_lt(dy, r), r2, dy, dx2, h, r)
    case False{}:
      {255 : U32}

def rounded_rect_alpha.if_15(cond: Bool, +r2: P.I64, +dx: P.I32, +dy: P.I32, +r: P.I32, +h: P.I32, +w: P.I32) -> U32:
  match cond:
    case True{}:
      +dx2 = P.I64.sub(r2, P.I64.add(P.I64.mul(P.I64.from_i32(dx), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
      rounded_rect_alpha.if_16(P.I32.is_lt(dy, r), r2, dy, dx2, h, r)
    case False{}:
      rounded_rect_alpha.if_18(P.I32.is_ge(dx, P.I32.sub(w, r)), dx, w, r, dy, r2, h)

def rounded_rect_alpha.if_14(cond: Bool, +r: P.I32, +dx: P.I32, +w: P.I32, +dy: P.I32, +h: P.I32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      +r2 = P.I64.mul(P.I64.from_i32(r), {P.I64{0, 2} : P.I64})
      rounded_rect_alpha.if_15(P.I32.is_lt(dx, r), r2, dx, dy, r, h, w)

def rounded_rect_alpha(+dx: P.I32, +dy: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32) -> U32:
  +r = min_i32(radius, min_i32(P.I32.div(w, P.I32.from_u32(2)), P.I32.div(h, P.I32.from_u32(2))))
  rounded_rect_alpha.if_14(P.I32.is_le(r, P.I32.from_u32(0)), r, dx, w, dy, h)

def mask_alpha.match_22(+scrut: MaskShape, +dx: P.I32, +w: P.I32, +dy: P.I32, +h: P.I32) -> U32:
  match scrut:
    case MaskShape.None{}:
      {255 : U32}
    case MaskShape.Circle{}:
      +rx = P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(dx), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.from_i32(w))
      +ry = P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(dy), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.from_i32(h))
      +r2_val = P.I64.from_i32(min_i32(w, h))
      circle_edge_alpha(rx, ry, r2_val)
    case MaskShape.RoundedRect{+radius}:
      rounded_rect_alpha(dx, dy, w, h, radius)

def mask_alpha.if_21(cond: Bool, +mask: MaskShape, +dx: P.I32, +w: P.I32, +dy: P.I32, +h: P.I32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      mask_alpha.match_22(mask, dx, w, dy, h)

def mask_alpha(+dx: P.I32, +dy: P.I32, +w: P.I32, +h: P.I32, +mask: MaskShape) -> U32:
  mask_alpha.if_21((((((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))) || P.I32.is_lt(dx, P.I32.from_u32(0))) || P.I32.is_lt(dy, P.I32.from_u32(0))) || P.I32.is_ge(dx, w)) || P.I32.is_ge(dy, h)), mask, dx, w, dy, h)

def draw_rgba_row.while_exit_25(+dx: P.I64, +cfg: BlitRowCfg, +dw: P.I64, +row_off: P.U64, +rgba: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def draw_rgba_row.if_29(cond: Bool, +rgba: List<&2, U32>, +idx: P.U64, +eff_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cfg: BlitRowCfg, +dx: P.I64, +_fuel_24: Nat, +dw: P.I64, +row_off: P.U64) -> Unit:
  match cond:
    case True{}:
      +c = C_remotion_render_color.Rgba.rgba(P.List.get_u32(rgba, P.U64.to_u32(idx)), P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), eff_a)
      _ = C_remotion_render_canvas.Canvas.blend_pixel_mode(canvas, P.I64.to_i32(P.I64.add(BlitRowCfg.get_dst_x(cfg), dx)), BlitRowCfg.get_py(cfg), c, BlitRowCfg.get_mode(cfg))
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_rgba_row.while_24(_fuel_24, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, rgba, canvas)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_rgba_row.while_24(_fuel_24, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, rgba, canvas)

@unsafe def draw_rgba_row.if_28(cond: Bool, +rgba: List<&2, U32>, +idx: P.U64, +cfg: BlitRowCfg, +m: U32, +canvas: C_remotion_render_canvas.Canvas, +dx: P.I64, +_fuel_24: Nat, +dw: P.I64, +row_off: P.U64) -> Unit:
  match cond:
    case True{}:
      +a1 = combine_alpha(P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), BlitRowCfg.get_alpha(cfg))
      +eff_a = combine_alpha(a1, m)
      draw_rgba_row.if_29(U32.is_gt(eff_a, {0 : U32}), rgba, idx, eff_a, canvas, cfg, dx, _fuel_24, dw, row_off)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_rgba_row.while_24(_fuel_24, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, rgba, canvas)

@unsafe def draw_rgba_row.if_27(cond: Bool, +row_off: P.U64, +sx: P.I64, +rgba: List<&2, U32>, +cfg: BlitRowCfg, +m: U32, +canvas: C_remotion_render_canvas.Canvas, +dx: P.I64, +_fuel_24: Nat, +dw: P.I64) -> Unit:
  match cond:
    case True{}:
      +idx = P.U64.add(row_off, P.U64.mul(P.I64.to_u64(sx), {P.U64{0, 4} : P.U64}))
      draw_rgba_row.if_28(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, rgba))), rgba, idx, cfg, m, canvas, dx, _fuel_24, dw, row_off)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_rgba_row.while_24(_fuel_24, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, rgba, canvas)

@unsafe def draw_rgba_row.if_26(cond: Bool, +dx: P.I64, +cfg: BlitRowCfg, +dw: P.I64, +row_off: P.U64, +rgba: List<&2, U32>, +m: U32, +canvas: C_remotion_render_canvas.Canvas, +_fuel_24: Nat) -> Unit:
  match cond:
    case True{}:
      +sx = P.I64.div(P.I64.mul(dx, BlitRowCfg.get_src_w(cfg)), dw)
      draw_rgba_row.if_27((P.I64.is_ge(sx, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(sx, BlitRowCfg.get_src_w(cfg))), row_off, sx, rgba, cfg, m, canvas, dx, _fuel_24, dw)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_rgba_row.while_24(_fuel_24, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, rgba, canvas)

@unsafe def draw_rgba_row.while_24(_fuel_24: Nat, _cond: Bool, +dx: P.I64, +cfg: BlitRowCfg, +dw: P.I64, +row_off: P.U64, +rgba: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_24 _cond:
    case 0n _:
      draw_rgba_row.while_exit_25(dx, cfg, dw, row_off, rgba, canvas)
    case 1n+_ False{}:
      draw_rgba_row.while_exit_25(dx, cfg, dw, row_off, rgba, canvas)
    case 1n+_fuel_24 True{}:
      +m = mask_alpha(P.I64.to_i32(dx), BlitRowCfg.get_dy(cfg), BlitRowCfg.get_dst_w(cfg), BlitRowCfg.get_dst_h(cfg), BlitRowCfg.get_mask(cfg))
      draw_rgba_row.if_26(U32.is_gt(m, {0 : U32}), dx, cfg, dw, row_off, rgba, m, canvas, _fuel_24)

def draw_rgba_row.if_23(cond: Bool, +cfg: BlitRowCfg, +dw: P.I64, +row_off: P.U64, +rgba: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +dx = BlitRowCfg.get_x_start(cfg)
      draw_rgba_row.while_24(U32.to_nat(65536), P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, rgba, canvas)

def draw_rgba_row(+canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +row_off: P.U64, +cfg: BlitRowCfg) -> Unit:
  +dw = P.I64.from_i32(BlitRowCfg.get_dst_w(cfg))
  draw_rgba_row.if_23(P.I64.is_le(dw, {P.I64{0, 0} : P.I64}), cfg, dw, row_off, rgba, canvas)

def clip_span(+dst: P.I32, +len: P.I32, +limit: U32) -> P.Tup2<P.I64, P.I64>:
  +lo = max_i64({P.I64{0, 0} : P.I64}, P.I64.neg(P.I64.from_i32(dst)))
  +hi = min_i64(P.I64.from_i32(len), P.I64.sub(P.I64.from_u32(limit), P.I64.from_i32(dst)))
  P.Tup2{lo, hi}

def draw_rgba_masked_scaled.while_exit_36(+dy: P.I64, +y_end: P.I64, +src_h: U32, +dh: P.I64, +src_w: U32, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def draw_rgba_masked_scaled.if_37(cond: Bool, +sy: P.I64, +src_w: U32, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dy: P.I64, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +y_end: P.I64, +_fuel_35: Nat, +src_h: U32, +dh: P.I64) -> Bool:
  match cond:
    case True{}:
      +row_off = P.U64.mul(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(src_w)), {P.U64{0, 4} : P.U64})
      +cfg = {BlitRowCfg{P.I64.from_u32(src_w), P.I64.from_i32(dst_x), dst_w, dst_h, P.I64.to_i32(dy), P.I64.to_i32(P.I64.add(P.I64.from_i32(dst_y), dy)), x_start, x_end, alpha, mask, mode} : BlitRowCfg}
      _ = draw_rgba_row(canvas, rgba, row_off, cfg)
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_rgba_masked_scaled.while_35(_fuel_35, P.I64.is_lt(dy, y_end), dy, y_end, src_h, dh, src_w, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, rgba)
    case False{}:
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_rgba_masked_scaled.while_35(_fuel_35, P.I64.is_lt(dy, y_end), dy, y_end, src_h, dh, src_w, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, rgba)

@unsafe def draw_rgba_masked_scaled.while_35(_fuel_35: Nat, _cond: Bool, +dy: P.I64, +y_end: P.I64, +src_h: U32, +dh: P.I64, +src_w: U32, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>) -> Bool:
  match _fuel_35 _cond:
    case 0n _:
      draw_rgba_masked_scaled.while_exit_36(dy, y_end, src_h, dh, src_w, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, rgba)
    case 1n+_ False{}:
      draw_rgba_masked_scaled.while_exit_36(dy, y_end, src_h, dh, src_w, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, rgba)
    case 1n+_fuel_35 True{}:
      +sy = P.I64.div(P.I64.mul(dy, P.I64.from_u32(src_h)), dh)
      draw_rgba_masked_scaled.if_37((P.I64.is_ge(sy, {P.I64{0, 0} : P.I64}) && U32.is_lt(P.I64.to_u32(sy), src_h)), sy, src_w, dst_x, dst_w, dst_h, dy, dst_y, x_start, x_end, alpha, mask, mode, canvas, rgba, y_end, _fuel_35, src_h, dh)

def draw_rgba_masked_scaled.unpack_34(tup: P.Tup2<P.I64, P.I64>, +src_h: U32, +dh: P.I64, +src_w: U32, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>) -> Bool:
  match tup:
    case P.Tup2{+y_start, +y_end}:
      +dy = y_start
      draw_rgba_masked_scaled.while_35(U32.to_nat(65536), P.I64.is_lt(dy, y_end), dy, y_end, src_h, dh, src_w, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, rgba)

def draw_rgba_masked_scaled.unpack_33(tup: P.Tup2<P.I64, P.I64>, +dst_y: P.I32, +dst_h: P.I32, +canvas: C_remotion_render_canvas.Canvas, +src_h: U32, +dh: P.I64, +src_w: U32, +dst_x: P.I32, +dst_w: P.I32, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +rgba: List<&2, U32>) -> Bool:
  match tup:
    case P.Tup2{+x_start, +x_end}:
      draw_rgba_masked_scaled.unpack_34(clip_span(dst_y, dst_h, C_remotion_render_canvas.Canvas.get_height(canvas)), src_h, dh, src_w, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, rgba)

def draw_rgba_masked_scaled.if_32(cond: Bool, +dst_h: P.I32, +dst_x: P.I32, +dst_w: P.I32, +canvas: C_remotion_render_canvas.Canvas, +dst_y: P.I32, +src_h: U32, +src_w: U32, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +dh = P.I64.from_i32(dst_h)
      draw_rgba_masked_scaled.unpack_33(clip_span(dst_x, dst_w, C_remotion_render_canvas.Canvas.get_width(canvas)), dst_y, dst_h, canvas, src_h, dh, src_w, dst_x, dst_w, alpha, mask, mode, rgba)

def draw_rgba_masked_scaled.if_31(cond: Bool, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +dst_h: P.I32, +dst_x: P.I32, +dst_w: P.I32, +dst_y: P.I32, +src_h: U32, +src_w: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_rgba_masked_scaled.if_32(((U32.is_eq(alpha, {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), dst_h, dst_x, dst_w, canvas, dst_y, src_h, src_w, alpha, mask, mode, rgba)

def draw_rgba_masked_scaled.if_30(cond: Bool, +rgba: List<&2, U32>, +src_w: U32, +src_h: U32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +dst_h: P.I32, +dst_x: P.I32, +dst_w: P.I32, +dst_y: P.I32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_rgba_masked_scaled.if_31(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, rgba)), P.U64.mul(P.U64.mul(P.U64.from_u32(src_w), P.U64.from_u32(src_h)), {P.U64{0, 4} : P.U64})), alpha, canvas, dst_h, dst_x, dst_w, dst_y, src_h, src_w, mask, mode, rgba)

def draw_rgba_masked_scaled(+canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +src_w: U32, +src_h: U32, +dst_x: P.I32, +dst_y: P.I32, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode) -> Bool:
  draw_rgba_masked_scaled.if_30((((U32.is_eq(src_w, {0 : U32}) || U32.is_eq(src_h, {0 : U32})) || P.I32.is_le(dst_w, P.I32.from_u32(0))) || P.I32.is_le(dst_h, P.I32.from_u32(0))), rgba, src_w, src_h, alpha, canvas, dst_h, dst_x, dst_w, dst_y, mask, mode)

def draw_ppm_masked_row.while_exit_40(+dx: P.I64, +cfg: BlitRowCfg, +dw: P.I64, +row_off: P.U64, +ppm: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def draw_ppm_masked_row.if_43(cond: Bool, +ppm: List<&2, U32>, +idx: P.U64, +eff_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cfg: BlitRowCfg, +dx: P.I64, +_fuel_39: Nat, +dw: P.I64, +row_off: P.U64) -> Unit:
  match cond:
    case True{}:
      +c = C_remotion_render_color.Rgba.rgba(P.List.get_u32(ppm, P.U64.to_u32(idx)), P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), eff_a)
      _ = C_remotion_render_canvas.Canvas.blend_pixel_mode(canvas, P.I64.to_i32(P.I64.add(BlitRowCfg.get_dst_x(cfg), dx)), BlitRowCfg.get_py(cfg), c, BlitRowCfg.get_mode(cfg))
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_masked_row.while_39(_fuel_39, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, ppm, canvas)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_masked_row.while_39(_fuel_39, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, ppm, canvas)

@unsafe def draw_ppm_masked_row.if_42(cond: Bool, +row_off: P.U64, +sx: P.I64, +ppm: List<&2, U32>, +eff_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cfg: BlitRowCfg, +dx: P.I64, +_fuel_39: Nat, +dw: P.I64) -> Unit:
  match cond:
    case True{}:
      +idx = P.U64.add(row_off, P.U64.mul(P.I64.to_u64(sx), {P.U64{0, 3} : P.U64}))
      draw_ppm_masked_row.if_43(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, ppm))), ppm, idx, eff_a, canvas, cfg, dx, _fuel_39, dw, row_off)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_masked_row.while_39(_fuel_39, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, ppm, canvas)

@unsafe def draw_ppm_masked_row.if_41(cond: Bool, +dx: P.I64, +cfg: BlitRowCfg, +dw: P.I64, +row_off: P.U64, +ppm: List<&2, U32>, +eff_a: U32, +canvas: C_remotion_render_canvas.Canvas, +_fuel_39: Nat) -> Unit:
  match cond:
    case True{}:
      +sx = P.I64.div(P.I64.mul(dx, BlitRowCfg.get_src_w(cfg)), dw)
      draw_ppm_masked_row.if_42((P.I64.is_ge(sx, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(sx, BlitRowCfg.get_src_w(cfg))), row_off, sx, ppm, eff_a, canvas, cfg, dx, _fuel_39, dw)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_masked_row.while_39(_fuel_39, P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, ppm, canvas)

@unsafe def draw_ppm_masked_row.while_39(_fuel_39: Nat, _cond: Bool, +dx: P.I64, +cfg: BlitRowCfg, +dw: P.I64, +row_off: P.U64, +ppm: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_39 _cond:
    case 0n _:
      draw_ppm_masked_row.while_exit_40(dx, cfg, dw, row_off, ppm, canvas)
    case 1n+_ False{}:
      draw_ppm_masked_row.while_exit_40(dx, cfg, dw, row_off, ppm, canvas)
    case 1n+_fuel_39 True{}:
      +m = mask_alpha(P.I64.to_i32(dx), BlitRowCfg.get_dy(cfg), BlitRowCfg.get_dst_w(cfg), BlitRowCfg.get_dst_h(cfg), BlitRowCfg.get_mask(cfg))
      +eff_a = combine_alpha(BlitRowCfg.get_alpha(cfg), m)
      draw_ppm_masked_row.if_41(U32.is_gt(eff_a, {0 : U32}), dx, cfg, dw, row_off, ppm, eff_a, canvas, _fuel_39)

def draw_ppm_masked_row.if_38(cond: Bool, +cfg: BlitRowCfg, +dw: P.I64, +row_off: P.U64, +ppm: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +dx = BlitRowCfg.get_x_start(cfg)
      draw_ppm_masked_row.while_39(U32.to_nat(65536), P.I64.is_lt(dx, BlitRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, ppm, canvas)

def draw_ppm_masked_row(+canvas: C_remotion_render_canvas.Canvas, +ppm: List<&2, U32>, +row_off: P.U64, +cfg: BlitRowCfg) -> Unit:
  +dw = P.I64.from_i32(BlitRowCfg.get_dst_w(cfg))
  draw_ppm_masked_row.if_38(P.I64.is_le(dw, {P.I64{0, 0} : P.I64}), cfg, dw, row_off, ppm, canvas)

def draw_ppm_masked_scaled.while_exit_50(+dy: P.I64, +y_end: P.I64, +info: C_remotion_render_media.PpmInfo, +dh: P.I64, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def draw_ppm_masked_scaled.if_51(cond: Bool, +info: C_remotion_render_media.PpmInfo, +sy: P.I64, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dy: P.I64, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>, +y_end: P.I64, +_fuel_49: Nat, +dh: P.I64) -> Bool:
  match cond:
    case True{}:
      +row_off = P.U64.add(C_remotion_render_media.PpmInfo.get_data_offset(info), P.U64.mul(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(C_remotion_render_media.PpmInfo.get_width(info))), {P.U64{0, 3} : P.U64}))
      +cfg = {BlitRowCfg{P.I64.from_u32(C_remotion_render_media.PpmInfo.get_width(info)), P.I64.from_i32(dst_x), dst_w, dst_h, P.I64.to_i32(dy), P.I64.to_i32(P.I64.add(P.I64.from_i32(dst_y), dy)), x_start, x_end, alpha, mask, mode} : BlitRowCfg}
      _ = draw_ppm_masked_row(canvas, ppm_bytes, row_off, cfg)
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_ppm_masked_scaled.while_49(_fuel_49, P.I64.is_lt(dy, y_end), dy, y_end, info, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, ppm_bytes)
    case False{}:
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_ppm_masked_scaled.while_49(_fuel_49, P.I64.is_lt(dy, y_end), dy, y_end, info, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, ppm_bytes)

@unsafe def draw_ppm_masked_scaled.while_49(_fuel_49: Nat, _cond: Bool, +dy: P.I64, +y_end: P.I64, +info: C_remotion_render_media.PpmInfo, +dh: P.I64, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>) -> Bool:
  match _fuel_49 _cond:
    case 0n _:
      draw_ppm_masked_scaled.while_exit_50(dy, y_end, info, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, ppm_bytes)
    case 1n+_ False{}:
      draw_ppm_masked_scaled.while_exit_50(dy, y_end, info, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, ppm_bytes)
    case 1n+_fuel_49 True{}:
      +sy = P.I64.div(P.I64.mul(dy, P.I64.from_u32(C_remotion_render_media.PpmInfo.get_height(info))), dh)
      draw_ppm_masked_scaled.if_51((P.I64.is_ge(sy, {P.I64{0, 0} : P.I64}) && U32.is_lt(P.I64.to_u32(sy), C_remotion_render_media.PpmInfo.get_height(info))), info, sy, dst_x, dst_w, dst_h, dy, dst_y, x_start, x_end, alpha, mask, mode, canvas, ppm_bytes, y_end, _fuel_49, dh)

def draw_ppm_masked_scaled.unpack_48(tup: P.Tup2<P.I64, P.I64>, +info: C_remotion_render_media.PpmInfo, +dh: P.I64, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>) -> Bool:
  match tup:
    case P.Tup2{+y_start, +y_end}:
      +dy = y_start
      draw_ppm_masked_scaled.while_49(U32.to_nat(65536), P.I64.is_lt(dy, y_end), dy, y_end, info, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, ppm_bytes)

def draw_ppm_masked_scaled.unpack_47(tup: P.Tup2<P.I64, P.I64>, +dst_y: P.I32, +dst_h: P.I32, +canvas: C_remotion_render_canvas.Canvas, +info: C_remotion_render_media.PpmInfo, +dh: P.I64, +dst_x: P.I32, +dst_w: P.I32, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +ppm_bytes: List<&2, U32>) -> Bool:
  match tup:
    case P.Tup2{+x_start, +x_end}:
      draw_ppm_masked_scaled.unpack_48(clip_span(dst_y, dst_h, C_remotion_render_canvas.Canvas.get_height(canvas)), info, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, ppm_bytes)

def draw_ppm_masked_scaled.if_46(cond: Bool, +dst_h: P.I32, +dst_x: P.I32, +dst_w: P.I32, +canvas: C_remotion_render_canvas.Canvas, +dst_y: P.I32, +info: C_remotion_render_media.PpmInfo, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +ppm_bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +dh = P.I64.from_i32(dst_h)
      draw_ppm_masked_scaled.unpack_47(clip_span(dst_x, dst_w, C_remotion_render_canvas.Canvas.get_width(canvas)), dst_y, dst_h, canvas, info, dh, dst_x, dst_w, alpha, mask, mode, ppm_bytes)

def draw_ppm_masked_scaled.if_45(cond: Bool, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +dst_h: P.I32, +dst_x: P.I32, +dst_w: P.I32, +dst_y: P.I32, +info: C_remotion_render_media.PpmInfo, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +ppm_bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_ppm_masked_scaled.if_46(((U32.is_eq(alpha, {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), dst_h, dst_x, dst_w, canvas, dst_y, info, alpha, mask, mode, ppm_bytes)

def draw_ppm_masked_scaled.match_44(+scrut: Maybe<&2, C_remotion_render_media.PpmInfo>, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +dst_x: P.I32, +dst_y: P.I32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode, +ppm_bytes: List<&2, U32>) -> Bool:
  match scrut:
    case Some{+v}:
      +info = v
      draw_ppm_masked_scaled.if_45((P.I32.is_le(dst_w, P.I32.from_u32(0)) || P.I32.is_le(dst_h, P.I32.from_u32(0))), alpha, canvas, dst_h, dst_x, dst_w, dst_y, info, mask, mode, ppm_bytes)
    case None{}:
      {False{} : Bool}

def draw_ppm_masked_scaled(+canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>, +dst_x: P.I32, +dst_y: P.I32, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +mask: MaskShape, +mode: C_remotion_render_color.BlendMode) -> Bool:
  draw_ppm_masked_scaled.match_44(C_remotion_render_media.parse_ppm(ppm_bytes), dst_w, dst_h, alpha, canvas, dst_x, dst_y, mask, mode, ppm_bytes)

def video_source_frame.if_53(cond: Bool, +rate_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      rate_q16

def video_source_frame.if_55(cond: Bool, +total_source_frames: U32, +raw: P.I64) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {Some{(total_source_frames - {1 : U32} : U32)} : Maybe<&2, U32>}
    case False{}:
      {Some{P.I64.to_u32(raw)} : Maybe<&2, U32>}

def video_source_frame.if_54(cond: Bool, +raw: P.I64, +total: P.I64, +total_source_frames: U32) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {Some{P.I64.to_u32(P.I64.mod(raw, total))} : Maybe<&2, U32>}
    case False{}:
      video_source_frame.if_55(P.I64.is_ge(raw, total), total_source_frames, raw)

def video_source_frame.if_52(cond: Bool, +rate_q16: P.I64, +local_frame: U32, +trim_before: U32, +total_source_frames: U32, +loop_video: Bool) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, U32>}
    case False{}:
      +rate = video_source_frame.if_53(P.I64.is_lt(rate_q16, {P.I64{0, 0} : P.I64}), rate_q16)
      +scaled = P.I64.div(P.I64.mul(P.I64.from_u32(local_frame), rate), C_remotion_animate_fixed.SCALE())
      +raw = P.I64.add(P.I64.from_u32(trim_before), scaled)
      +total = P.I64.from_u32(total_source_frames)
      video_source_frame.if_54(loop_video, raw, total, total_source_frames)

def video_source_frame(+local_frame: U32, +trim_before: U32, +rate_q16: P.I64, +total_source_frames: U32, +loop_video: Bool) -> Maybe<&2, U32>:
  video_source_frame.if_52(U32.is_eq(total_source_frames, {0 : U32}), rate_q16, local_frame, trim_before, total_source_frames, loop_video)

def bilerp_u8.if_56(cond: Bool, +fx: U32) -> U32:
  match cond:
    case True{}:
      {256 : U32}
    case False{}:
      fx

def bilerp_u8.if_57(cond: Bool, +fy: U32) -> U32:
  match cond:
    case True{}:
      {256 : U32}
    case False{}:
      fy

def bilerp_u8.if_58(cond: Bool, +val: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      val

def bilerp_u8(+c00: U32, +c10: U32, +c01: U32, +c11: U32, +fx: U32, +fy: U32) -> U32:
  +fxc = bilerp_u8.if_56(U32.is_gt(fx, {256 : U32}), fx)
  +fyc = bilerp_u8.if_57(U32.is_gt(fy, {256 : U32}), fy)
  +ix = ({256 : U32} - fxc : U32)
  +iy = ({256 : U32} - fyc : U32)
  +top = ((c00 * ix : U32) + (c10 * fxc : U32) : U32)
  +bot = ((c01 * ix : U32) + (c11 * fxc : U32) : U32)
  +val = ((((top * iy : U32) + (bot * fyc : U32) : U32) + {32768 : U32} : U32) / {65536 : U32} : U32)
  bilerp_u8.if_58(U32.is_gt(val, {255 : U32}), val)

def clamp_q8_coord.if_60(cond: Bool, +max_q8: P.I64, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      max_q8
    case False{}:
      v

def clamp_q8_coord.if_59(cond: Bool, +v: P.I64, +max_q8: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      clamp_q8_coord.if_60(P.I64.is_gt(v, max_q8), max_q8, v)

def clamp_q8_coord(+v: P.I64, +max_q8: P.I64) -> P.I64:
  clamp_q8_coord.if_59(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v, max_q8)

def draw_ppm_bilerp_row.while_exit_63(+dx: P.I64, +r: PpmBilerpRow, +max_x: P.I64, +row0: P.U64, +row1: P.U64, +ppm: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

def draw_ppm_bilerp_row.if_64(cond: Bool, +x0: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(x0, {P.U64{0, 1} : P.U64})
    case False{}:
      x0

@unsafe def draw_ppm_bilerp_row.if_65(cond: Bool, +ppm: List<&2, U32>, +i00: P.U64, +i10: P.U64, +i01: P.U64, +i11: P.U64, +fx: U32, +r: PpmBilerpRow, +dx: P.I64, +canvas: C_remotion_render_canvas.Canvas, +_fuel_62: Nat, +max_x: P.I64, +row0: P.U64, +row1: P.U64) -> Unit:
  match cond:
    case True{}:
      +cr = bilerp_u8(P.List.get_u32(ppm, P.U64.to_u32(i00)), P.List.get_u32(ppm, P.U64.to_u32(i10)), P.List.get_u32(ppm, P.U64.to_u32(i01)), P.List.get_u32(ppm, P.U64.to_u32(i11)), fx, PpmBilerpRow.get_fy(r))
      +cg = bilerp_u8(P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(i00, {P.U64{0, 1} : P.U64}))), P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(i10, {P.U64{0, 1} : P.U64}))), P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(i01, {P.U64{0, 1} : P.U64}))), P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(i11, {P.U64{0, 1} : P.U64}))), fx, PpmBilerpRow.get_fy(r))
      +cb = bilerp_u8(P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(i00, {P.U64{0, 2} : P.U64}))), P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(i10, {P.U64{0, 2} : P.U64}))), P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(i01, {P.U64{0, 2} : P.U64}))), P.List.get_u32(ppm, P.U64.to_u32(P.U64.add(i11, {P.U64{0, 2} : P.U64}))), fx, PpmBilerpRow.get_fy(r))
      +px = P.I64.to_i32(P.I64.add(PpmBilerpRow.get_dst_x(r), dx))
      +col = C_remotion_render_color.Rgba.rgba(cr, cg, cb, PpmBilerpRow.get_alpha(r))
      _ = C_remotion_render_canvas.Canvas.blend_pixel_mode(canvas, px, PpmBilerpRow.get_py(r), col, PpmBilerpRow.get_mode(r))
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_bilerp_row.while_62(_fuel_62, P.I64.is_lt(dx, PpmBilerpRow.get_x_end(r)), dx, r, max_x, row0, row1, ppm, canvas)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_bilerp_row.while_62(_fuel_62, P.I64.is_lt(dx, PpmBilerpRow.get_x_end(r)), dx, r, max_x, row0, row1, ppm, canvas)

@unsafe def draw_ppm_bilerp_row.while_62(_fuel_62: Nat, _cond: Bool, +dx: P.I64, +r: PpmBilerpRow, +max_x: P.I64, +row0: P.U64, +row1: P.U64, +ppm: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_62 _cond:
    case 0n _:
      draw_ppm_bilerp_row.while_exit_63(dx, r, max_x, row0, row1, ppm, canvas)
    case 1n+_ False{}:
      draw_ppm_bilerp_row.while_exit_63(dx, r, max_x, row0, row1, ppm, canvas)
    case 1n+_fuel_62 True{}:
      +sx_q8 = clamp_q8_coord(P.I64.sub(P.I64.div(P.I64.mul(P.I64.mul(P.I64.add(P.I64.mul(dx, {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.from_u64(PpmBilerpRow.get_src_w(r))), {P.I64{0, 128} : P.I64}), PpmBilerpRow.get_dst_w(r)), {P.I64{0, 128} : P.I64}), max_x)
      +x0 = P.I64.to_u64(P.I64.div(sx_q8, {P.I64{0, 256} : P.I64}))
      +fx = P.I64.to_u32(P.I64.mod(sx_q8, {P.I64{0, 256} : P.I64}))
      +x1 = draw_ppm_bilerp_row.if_64(P.U64.is_lt(P.U64.add(x0, {P.U64{0, 1} : P.U64}), PpmBilerpRow.get_src_w(r)), x0)
      +i00 = P.U64.add(row0, P.U64.mul(x0, {P.U64{0, 3} : P.U64}))
      +i10 = P.U64.add(row0, P.U64.mul(x1, {P.U64{0, 3} : P.U64}))
      +i01 = P.U64.add(row1, P.U64.mul(x0, {P.U64{0, 3} : P.U64}))
      +i11 = P.U64.add(row1, P.U64.mul(x1, {P.U64{0, 3} : P.U64}))
      draw_ppm_bilerp_row.if_65(((P.U64.is_lt(P.U64.add(i11, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, ppm))) && P.U64.is_lt(P.U64.add(i10, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, ppm)))) && P.U64.is_lt(P.U64.add(i01, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, ppm)))), ppm, i00, i10, i01, i11, fx, r, dx, canvas, _fuel_62, max_x, row0, row1)

def draw_ppm_bilerp_row.if_61(cond: Bool, +r: PpmBilerpRow, +ppm: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +max_x = P.I64.mul(P.I64.from_u64(P.U64.sub(PpmBilerpRow.get_src_w(r), {P.U64{0, 1} : P.U64})), {P.I64{0, 256} : P.I64})
      +row0 = P.U64.add(PpmBilerpRow.get_data_off(r), P.U64.mul(P.U64.mul(PpmBilerpRow.get_y0(r), PpmBilerpRow.get_src_w(r)), {P.U64{0, 3} : P.U64}))
      +row1 = P.U64.add(PpmBilerpRow.get_data_off(r), P.U64.mul(P.U64.mul(PpmBilerpRow.get_y1(r), PpmBilerpRow.get_src_w(r)), {P.U64{0, 3} : P.U64}))
      +dx = PpmBilerpRow.get_x_start(r)
      draw_ppm_bilerp_row.while_62(U32.to_nat(65536), P.I64.is_lt(dx, PpmBilerpRow.get_x_end(r)), dx, r, max_x, row0, row1, ppm, canvas)

def draw_ppm_bilerp_row(+canvas: C_remotion_render_canvas.Canvas, +ppm: List<&2, U32>, +r: PpmBilerpRow) -> Unit:
  draw_ppm_bilerp_row.if_61(((P.I64.is_le(PpmBilerpRow.get_dst_w(r), {P.I64{0, 0} : P.I64}) || P.U64.is_eq(PpmBilerpRow.get_src_w(r), {P.U64{0, 0} : P.U64})) || P.U64.is_eq(PpmBilerpRow.get_src_h(r), {P.U64{0, 0} : P.U64})), r, ppm, canvas)

def draw_ppm_bilinear.while_exit_72(+dy: P.I64, +y_end: P.I64, +sh: P.U64, +dh: P.I64, +max_y: P.I64, +info: C_remotion_render_media.PpmInfo, +dst_x: P.I32, +dst_w: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>) -> Bool:
  {True{} : Bool}

def draw_ppm_bilinear.if_73(cond: Bool, +y0: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(y0, {P.U64{0, 1} : P.U64})
    case False{}:
      y0

def draw_ppm_bilinear.while_71(_fuel_71: Nat, _cond: Bool, +dy: P.I64, +y_end: P.I64, +sh: P.U64, +dh: P.I64, +max_y: P.I64, +info: C_remotion_render_media.PpmInfo, +dst_x: P.I32, +dst_w: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>) -> Bool:
  match _fuel_71 _cond:
    case 0n _:
      draw_ppm_bilinear.while_exit_72(dy, y_end, sh, dh, max_y, info, dst_x, dst_w, dst_y, x_start, x_end, alpha, mode, canvas, ppm_bytes)
    case 1n+_ False{}:
      draw_ppm_bilinear.while_exit_72(dy, y_end, sh, dh, max_y, info, dst_x, dst_w, dst_y, x_start, x_end, alpha, mode, canvas, ppm_bytes)
    case 1n+_fuel_71 True{}:
      +sy_q8 = clamp_q8_coord(P.I64.sub(P.I64.div(P.I64.mul(P.I64.mul(P.I64.add(P.I64.mul(dy, {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.from_u64(sh)), {P.I64{0, 128} : P.I64}), dh), {P.I64{0, 128} : P.I64}), max_y)
      +y0 = P.I64.to_u64(P.I64.div(sy_q8, {P.I64{0, 256} : P.I64}))
      +fy = P.I64.to_u32(P.I64.mod(sy_q8, {P.I64{0, 256} : P.I64}))
      +y1 = draw_ppm_bilinear.if_73(P.U64.is_lt(P.U64.add(y0, {P.U64{0, 1} : P.U64}), sh), y0)
      +r = {PpmBilerpRow{C_remotion_render_media.PpmInfo.get_data_offset(info), P.U64.from_u32(C_remotion_render_media.PpmInfo.get_width(info)), sh, P.I64.from_i32(dst_x), P.I64.from_i32(dst_w), P.I64.to_i32(P.I64.add(P.I64.from_i32(dst_y), dy)), y0, y1, fy, x_start, x_end, alpha, mode} : PpmBilerpRow}
      _ = draw_ppm_bilerp_row(canvas, ppm_bytes, r)
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_ppm_bilinear.while_71(_fuel_71, P.I64.is_lt(dy, y_end), dy, y_end, sh, dh, max_y, info, dst_x, dst_w, dst_y, x_start, x_end, alpha, mode, canvas, ppm_bytes)

def draw_ppm_bilinear.unpack_70(tup: P.Tup2<P.I64, P.I64>, +sh: P.U64, +dh: P.I64, +max_y: P.I64, +info: C_remotion_render_media.PpmInfo, +dst_x: P.I32, +dst_w: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>) -> Bool:
  match tup:
    case P.Tup2{+y_start, +y_end}:
      +dy = y_start
      draw_ppm_bilinear.while_71(U32.to_nat(65536), P.I64.is_lt(dy, y_end), dy, y_end, sh, dh, max_y, info, dst_x, dst_w, dst_y, x_start, x_end, alpha, mode, canvas, ppm_bytes)

def draw_ppm_bilinear.unpack_69(tup: P.Tup2<P.I64, P.I64>, +dst_y: P.I32, +dst_h: P.I32, +canvas: C_remotion_render_canvas.Canvas, +sh: P.U64, +dh: P.I64, +max_y: P.I64, +info: C_remotion_render_media.PpmInfo, +dst_x: P.I32, +dst_w: P.I32, +alpha: U32, +mode: C_remotion_render_color.BlendMode, +ppm_bytes: List<&2, U32>) -> Bool:
  match tup:
    case P.Tup2{+x_start, +x_end}:
      draw_ppm_bilinear.unpack_70(clip_span(dst_y, dst_h, C_remotion_render_canvas.Canvas.get_height(canvas)), sh, dh, max_y, info, dst_x, dst_w, dst_y, x_start, x_end, alpha, mode, canvas, ppm_bytes)

def draw_ppm_bilinear.if_68(cond: Bool, +dst_h: P.I32, +info: C_remotion_render_media.PpmInfo, +dst_x: P.I32, +dst_w: P.I32, +canvas: C_remotion_render_canvas.Canvas, +dst_y: P.I32, +alpha: U32, +mode: C_remotion_render_color.BlendMode, +ppm_bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +dh = P.I64.from_i32(dst_h)
      +sh = P.U64.from_u32(C_remotion_render_media.PpmInfo.get_height(info))
      +max_y = P.I64.mul(P.I64.from_u64(P.U64.sub(sh, {P.U64{0, 1} : P.U64})), {P.I64{0, 256} : P.I64})
      draw_ppm_bilinear.unpack_69(clip_span(dst_x, dst_w, C_remotion_render_canvas.Canvas.get_width(canvas)), dst_y, dst_h, canvas, sh, dh, max_y, info, dst_x, dst_w, alpha, mode, ppm_bytes)

def draw_ppm_bilinear.if_67(cond: Bool, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +dst_h: P.I32, +info: C_remotion_render_media.PpmInfo, +dst_x: P.I32, +dst_w: P.I32, +dst_y: P.I32, +mode: C_remotion_render_color.BlendMode, +ppm_bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_ppm_bilinear.if_68(((U32.is_eq(alpha, {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), dst_h, info, dst_x, dst_w, canvas, dst_y, alpha, mode, ppm_bytes)

def draw_ppm_bilinear.match_66(+scrut: Maybe<&2, C_remotion_render_media.PpmInfo>, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +dst_x: P.I32, +dst_y: P.I32, +mode: C_remotion_render_color.BlendMode, +ppm_bytes: List<&2, U32>) -> Bool:
  match scrut:
    case Some{+v}:
      +info = v
      draw_ppm_bilinear.if_67((((P.I32.is_le(dst_w, P.I32.from_u32(0)) || P.I32.is_le(dst_h, P.I32.from_u32(0))) || U32.is_eq(C_remotion_render_media.PpmInfo.get_width(info), {0 : U32})) || U32.is_eq(C_remotion_render_media.PpmInfo.get_height(info), {0 : U32})), alpha, canvas, dst_h, info, dst_x, dst_w, dst_y, mode, ppm_bytes)
    case None{}:
      {False{} : Bool}

def draw_ppm_bilinear(+canvas: C_remotion_render_canvas.Canvas, +ppm_bytes: List<&2, U32>, +dst_x: P.I32, +dst_y: P.I32, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +mode: C_remotion_render_color.BlendMode) -> Bool:
  draw_ppm_bilinear.match_66(C_remotion_render_media.parse_ppm(ppm_bytes), dst_w, dst_h, alpha, canvas, dst_x, dst_y, mode, ppm_bytes)

def sample_rgba_bilerp.if_74(cond: Bool, +x0: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(x0, {P.U64{0, 1} : P.U64})
    case False{}:
      x0

def sample_rgba_bilerp.if_75(cond: Bool, +y0: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(y0, {P.U64{0, 1} : P.U64})
    case False{}:
      y0

def sample_rgba_bilerp.if_77(cond: Bool, +rgba: List<&2, U32>, +i00: P.U64, +i10: P.U64, +i01: P.U64, +i11: P.U64, +fx: U32, +fy: U32, +a00: U32, +a10: U32, +a01: U32, +a11: U32) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {0 : U32})
    case False{}:
      +r = bilerp_u8(P.List.get_u32(rgba, P.U64.to_u32(i00)), P.List.get_u32(rgba, P.U64.to_u32(i10)), P.List.get_u32(rgba, P.U64.to_u32(i01)), P.List.get_u32(rgba, P.U64.to_u32(i11)), fx, fy)
      +g = bilerp_u8(P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i00, {P.U64{0, 1} : P.U64}))), P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i10, {P.U64{0, 1} : P.U64}))), P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i01, {P.U64{0, 1} : P.U64}))), P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i11, {P.U64{0, 1} : P.U64}))), fx, fy)
      +b = bilerp_u8(P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i00, {P.U64{0, 2} : P.U64}))), P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i10, {P.U64{0, 2} : P.U64}))), P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i01, {P.U64{0, 2} : P.U64}))), P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i11, {P.U64{0, 2} : P.U64}))), fx, fy)
      +a = bilerp_u8(a00, a10, a01, a11, fx, fy)
      C_remotion_render_color.Rgba.rgba(r, g, b, a)

def sample_rgba_bilerp.if_76(cond: Bool, +rgba: List<&2, U32>, +i00: P.U64, +i10: P.U64, +i01: P.U64, +i11: P.U64, +fx: U32, +fy: U32) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {0 : U32})
    case False{}:
      +a00 = P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i00, {P.U64{0, 3} : P.U64})))
      +a10 = P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i10, {P.U64{0, 3} : P.U64})))
      +a01 = P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i01, {P.U64{0, 3} : P.U64})))
      +a11 = P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i11, {P.U64{0, 3} : P.U64})))
      sample_rgba_bilerp.if_77((((U32.is_eq(a00, {0 : U32}) && U32.is_eq(a10, {0 : U32})) && U32.is_eq(a01, {0 : U32})) && U32.is_eq(a11, {0 : U32})), rgba, i00, i10, i01, i11, fx, fy, a00, a10, a01, a11)

def sample_rgba_bilerp(+rgba: List<&2, U32>, +src_w: P.U64, +src_h: P.U64, +u: P.I64, +v: P.I64) -> C_remotion_render_color.Rgba:
  +x0 = P.I64.to_u64(P.I64.div(u, {P.I64{0, 256} : P.I64}))
  +y0 = P.I64.to_u64(P.I64.div(v, {P.I64{0, 256} : P.I64}))
  +fx = P.I64.to_u32(P.I64.mod(u, {P.I64{0, 256} : P.I64}))
  +fy = P.I64.to_u32(P.I64.mod(v, {P.I64{0, 256} : P.I64}))
  +x1 = sample_rgba_bilerp.if_74(P.U64.is_lt(P.U64.add(x0, {P.U64{0, 1} : P.U64}), src_w), x0)
  +y1 = sample_rgba_bilerp.if_75(P.U64.is_lt(P.U64.add(y0, {P.U64{0, 1} : P.U64}), src_h), y0)
  +i00 = P.U64.mul(P.U64.add(P.U64.mul(y0, src_w), x0), {P.U64{0, 4} : P.U64})
  +i10 = P.U64.mul(P.U64.add(P.U64.mul(y0, src_w), x1), {P.U64{0, 4} : P.U64})
  +i01 = P.U64.mul(P.U64.add(P.U64.mul(y1, src_w), x0), {P.U64{0, 4} : P.U64})
  +i11 = P.U64.mul(P.U64.add(P.U64.mul(y1, src_w), x1), {P.U64{0, 4} : P.U64})
  sample_rgba_bilerp.if_76(((P.U64.is_ge(P.U64.add(i11, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, rgba))) || P.U64.is_ge(P.U64.add(i10, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, rgba)))) || P.U64.is_ge(P.U64.add(i01, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, rgba)))), rgba, i00, i10, i01, i11, fx, fy)

def blend_bilerp_px.if_78(cond: Bool, +pixels: List<&2, U32>, +pidx: P.U64, +sr: U32, +sg: U32, +sb: U32, +sa_eff: U32) -> Unit:
  match cond:
    case True{}:
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(pidx)), sr)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(pidx, {P.U64{0, 1} : P.U64}))), sg)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(pidx, {P.U64{0, 2} : P.U64}))), sb)
      Unit{}
    case False{}:
      +inv = ({255 : U32} - sa_eff : U32)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(pidx)), U32.shrn((((P.List.get_u32(pixels, P.U64.to_u32(pidx)) * inv : U32) + (sr * sa_eff : U32) : U32) + {127 : U32} : U32), U32.to_nat({8 : U32})))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(pidx, {P.U64{0, 1} : P.U64}))), U32.shrn((((P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(pidx, {P.U64{0, 1} : P.U64}))) * inv : U32) + (sg * sa_eff : U32) : U32) + {127 : U32} : U32), U32.to_nat({8 : U32})))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(pidx, {P.U64{0, 2} : P.U64}))), U32.shrn((((P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(pidx, {P.U64{0, 2} : P.U64}))) * inv : U32) + (sb * sa_eff : U32) : U32) + {127 : U32} : U32), U32.to_nat({8 : U32})))
      Unit{}

def blend_bilerp_px(+rgba: List<&2, U32>, +i00: P.U64, +i10: P.U64, +i01: P.U64, +i11: P.U64, +fx: U32, +fy: U32, +sa_eff: U32, +pixels: List<&2, U32>, +pidx: P.U64) -> Unit:
  +ix = ({256 : U32} - fx : U32)
  +iy = ({256 : U32} - fy : U32)
  +w00 = (ix * iy : U32)
  +w10 = (fx * iy : U32)
  +w01 = (ix * fy : U32)
  +w11 = (fx * fy : U32)
  +sr = U32.shrn((((((P.List.get_u32(rgba, P.U64.to_u32(i00)) * w00 : U32) + (P.List.get_u32(rgba, P.U64.to_u32(i10)) * w10 : U32) : U32) + (P.List.get_u32(rgba, P.U64.to_u32(i01)) * w01 : U32) : U32) + (P.List.get_u32(rgba, P.U64.to_u32(i11)) * w11 : U32) : U32) + {32768 : U32} : U32), U32.to_nat({16 : U32}))
  +sg = U32.shrn((((((P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i00, {P.U64{0, 1} : P.U64}))) * w00 : U32) + (P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i10, {P.U64{0, 1} : P.U64}))) * w10 : U32) : U32) + (P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i01, {P.U64{0, 1} : P.U64}))) * w01 : U32) : U32) + (P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i11, {P.U64{0, 1} : P.U64}))) * w11 : U32) : U32) + {32768 : U32} : U32), U32.to_nat({16 : U32}))
  +sb = U32.shrn((((((P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i00, {P.U64{0, 2} : P.U64}))) * w00 : U32) + (P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i10, {P.U64{0, 2} : P.U64}))) * w10 : U32) : U32) + (P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i01, {P.U64{0, 2} : P.U64}))) * w01 : U32) : U32) + (P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i11, {P.U64{0, 2} : P.U64}))) * w11 : U32) : U32) + {32768 : U32} : U32), U32.to_nat({16 : U32}))
  blend_bilerp_px.if_78(U32.is_ge(sa_eff, {255 : U32}), pixels, pidx, sr, sg, sb, sa_eff)

def draw_sprite_row_normal.while_exit_81(+px: P.I32, +aff: SpriteAffine, +pidx: P.U64, +plen: P.U64, +u: P.I64, +v: P.I64, +sw: P.U64, +sh: P.U64, +rlen: P.U64, +rgba: List<&2, U32>, +a_scale: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

def draw_sprite_row_normal.if_83(cond: Bool, +x0: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(x0, {P.U64{0, 1} : P.U64})
    case False{}:
      x0

def draw_sprite_row_normal.if_84(cond: Bool, +y0: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(y0, {P.U64{0, 1} : P.U64})
    case False{}:
      y0

def draw_sprite_row_normal.if_87(cond: Bool, +sa: U32, +a_scale: U32) -> U32:
  match cond:
    case True{}:
      sa
    case False{}:
      (((sa * a_scale : U32) + {127 : U32} : U32) / {255 : U32} : U32)

@unsafe def draw_sprite_row_normal.if_88(cond: Bool, +rgba: List<&2, U32>, +i00: P.U64, +i10: P.U64, +i01: P.U64, +i11: P.U64, +fx: U32, +fy: U32, +eff: U32, +canvas: C_remotion_render_canvas.Canvas, +pidx: P.U64, +u: P.I64, +aff: SpriteAffine, +v: P.I64, +px: P.I32, +plen: P.U64, +_fuel_80: Nat, +sw: P.U64, +sh: P.U64, +rlen: P.U64, +a_scale: U32) -> Unit:
  match cond:
    case True{}:
      _ = blend_bilerp_px(rgba, i00, i10, i01, i11, fx, fy, eff, C_remotion_render_canvas.Canvas.get_pixels(canvas), pidx)
      +u = P.I64.add(u, SpriteAffine.get_du_dx(aff))
      +v = P.I64.add(v, SpriteAffine.get_dv_dx(aff))
      +pidx = P.U64.add(pidx, {P.U64{0, 3} : P.U64})
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_sprite_row_normal.while_80(_fuel_80, (P.I32.is_lt(px, SpriteAffine.get_x1(aff)) && P.U64.is_lt(P.U64.add(pidx, {P.U64{0, 2} : P.U64}), plen)), px, aff, pidx, plen, u, v, sw, sh, rlen, rgba, a_scale, canvas)
    case False{}:
      +u = P.I64.add(u, SpriteAffine.get_du_dx(aff))
      +v = P.I64.add(v, SpriteAffine.get_dv_dx(aff))
      +pidx = P.U64.add(pidx, {P.U64{0, 3} : P.U64})
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_sprite_row_normal.while_80(_fuel_80, (P.I32.is_lt(px, SpriteAffine.get_x1(aff)) && P.U64.is_lt(P.U64.add(pidx, {P.U64{0, 2} : P.U64}), plen)), px, aff, pidx, plen, u, v, sw, sh, rlen, rgba, a_scale, canvas)

@unsafe def draw_sprite_row_normal.if_86(cond: Bool, +u: P.I64, +v: P.I64, +a00: U32, +a10: U32, +a01: U32, +a11: U32, +a_scale: U32, +rgba: List<&2, U32>, +i00: P.U64, +i10: P.U64, +i01: P.U64, +i11: P.U64, +canvas: C_remotion_render_canvas.Canvas, +pidx: P.U64, +aff: SpriteAffine, +px: P.I32, +plen: P.U64, +_fuel_80: Nat, +sw: P.U64, +sh: P.U64, +rlen: P.U64) -> Unit:
  match cond:
    case True{}:
      +fx = P.I64.to_u32(P.I64.and(u, {P.I64{0, 255} : P.I64}))
      +fy = P.I64.to_u32(P.I64.and(v, {P.I64{0, 255} : P.I64}))
      +ix = ({256 : U32} - fx : U32)
      +iy = ({256 : U32} - fy : U32)
      +sa = U32.shrn((((((a00 * ix : U32) + (a10 * fx : U32) : U32) * iy : U32) + (((a01 * ix : U32) + (a11 * fx : U32) : U32) * fy : U32) : U32) + {32768 : U32} : U32), U32.to_nat({16 : U32}))
      +eff = draw_sprite_row_normal.if_87(U32.is_ge(a_scale, {255 : U32}), sa, a_scale)
      draw_sprite_row_normal.if_88(U32.is_gt(eff, {0 : U32}), rgba, i00, i10, i01, i11, fx, fy, eff, canvas, pidx, u, aff, v, px, plen, _fuel_80, sw, sh, rlen, a_scale)
    case False{}:
      +u = P.I64.add(u, SpriteAffine.get_du_dx(aff))
      +v = P.I64.add(v, SpriteAffine.get_dv_dx(aff))
      +pidx = P.U64.add(pidx, {P.U64{0, 3} : P.U64})
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_sprite_row_normal.while_80(_fuel_80, (P.I32.is_lt(px, SpriteAffine.get_x1(aff)) && P.U64.is_lt(P.U64.add(pidx, {P.U64{0, 2} : P.U64}), plen)), px, aff, pidx, plen, u, v, sw, sh, rlen, rgba, a_scale, canvas)

@unsafe def draw_sprite_row_normal.if_85(cond: Bool, +rgba: List<&2, U32>, +i00: P.U64, +i10: P.U64, +i01: P.U64, +i11: P.U64, +u: P.I64, +v: P.I64, +a_scale: U32, +canvas: C_remotion_render_canvas.Canvas, +pidx: P.U64, +aff: SpriteAffine, +px: P.I32, +plen: P.U64, +_fuel_80: Nat, +sw: P.U64, +sh: P.U64, +rlen: P.U64) -> Unit:
  match cond:
    case True{}:
      +a00 = P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i00, {P.U64{0, 3} : P.U64})))
      +a10 = P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i10, {P.U64{0, 3} : P.U64})))
      +a01 = P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i01, {P.U64{0, 3} : P.U64})))
      +a11 = P.List.get_u32(rgba, P.U64.to_u32(P.U64.add(i11, {P.U64{0, 3} : P.U64})))
      draw_sprite_row_normal.if_86(U32.is_ne(U32.or(U32.or(U32.or(a00, a10), a01), a11), {0 : U32}), u, v, a00, a10, a01, a11, a_scale, rgba, i00, i10, i01, i11, canvas, pidx, aff, px, plen, _fuel_80, sw, sh, rlen)
    case False{}:
      +u = P.I64.add(u, SpriteAffine.get_du_dx(aff))
      +v = P.I64.add(v, SpriteAffine.get_dv_dx(aff))
      +pidx = P.U64.add(pidx, {P.U64{0, 3} : P.U64})
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_sprite_row_normal.while_80(_fuel_80, (P.I32.is_lt(px, SpriteAffine.get_x1(aff)) && P.U64.is_lt(P.U64.add(pidx, {P.U64{0, 2} : P.U64}), plen)), px, aff, pidx, plen, u, v, sw, sh, rlen, rgba, a_scale, canvas)

@unsafe def draw_sprite_row_normal.if_82(cond: Bool, +u: P.I64, +v: P.I64, +sw: P.U64, +sh: P.U64, +rlen: P.U64, +rgba: List<&2, U32>, +a_scale: U32, +canvas: C_remotion_render_canvas.Canvas, +pidx: P.U64, +aff: SpriteAffine, +px: P.I32, +plen: P.U64, +_fuel_80: Nat) -> Unit:
  match cond:
    case True{}:
      +x0 = P.I64.to_u64(P.I64.sar(u, {8 : U32}))
      +y0 = P.I64.to_u64(P.I64.sar(v, {8 : U32}))
      +x1 = draw_sprite_row_normal.if_83(P.U64.is_lt(P.U64.add(x0, {P.U64{0, 1} : P.U64}), sw), x0)
      +y1 = draw_sprite_row_normal.if_84(P.U64.is_lt(P.U64.add(y0, {P.U64{0, 1} : P.U64}), sh), y0)
      +row0 = P.U64.mul(y0, sw)
      +row1 = P.U64.mul(y1, sw)
      +i00 = P.U64.shl(P.U64.add(row0, x0), {2 : U32})
      +i10 = P.U64.shl(P.U64.add(row0, x1), {2 : U32})
      +i01 = P.U64.shl(P.U64.add(row1, x0), {2 : U32})
      +i11 = P.U64.shl(P.U64.add(row1, x1), {2 : U32})
      draw_sprite_row_normal.if_85(P.U64.is_lt(P.U64.add(i11, {P.U64{0, 3} : P.U64}), rlen), rgba, i00, i10, i01, i11, u, v, a_scale, canvas, pidx, aff, px, plen, _fuel_80, sw, sh, rlen)
    case False{}:
      +u = P.I64.add(u, SpriteAffine.get_du_dx(aff))
      +v = P.I64.add(v, SpriteAffine.get_dv_dx(aff))
      +pidx = P.U64.add(pidx, {P.U64{0, 3} : P.U64})
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_sprite_row_normal.while_80(_fuel_80, (P.I32.is_lt(px, SpriteAffine.get_x1(aff)) && P.U64.is_lt(P.U64.add(pidx, {P.U64{0, 2} : P.U64}), plen)), px, aff, pidx, plen, u, v, sw, sh, rlen, rgba, a_scale, canvas)

@unsafe def draw_sprite_row_normal.while_80(_fuel_80: Nat, _cond: Bool, +px: P.I32, +aff: SpriteAffine, +pidx: P.U64, +plen: P.U64, +u: P.I64, +v: P.I64, +sw: P.U64, +sh: P.U64, +rlen: P.U64, +rgba: List<&2, U32>, +a_scale: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_80 _cond:
    case 0n _:
      draw_sprite_row_normal.while_exit_81(px, aff, pidx, plen, u, v, sw, sh, rlen, rgba, a_scale, canvas)
    case 1n+_ False{}:
      draw_sprite_row_normal.while_exit_81(px, aff, pidx, plen, u, v, sw, sh, rlen, rgba, a_scale, canvas)
    case 1n+_fuel_80 True{}:
      draw_sprite_row_normal.if_82((((P.I64.is_ge(u, {P.I64{0, 0} : P.I64}) && P.I64.is_ge(v, {P.I64{0, 0} : P.I64})) && P.I64.is_le(u, SpriteAffine.get_max_u(aff))) && P.I64.is_le(v, SpriteAffine.get_max_v(aff))), u, v, sw, sh, rlen, rgba, a_scale, canvas, pidx, aff, px, plen, _fuel_80)

def draw_sprite_row_normal.if_79(cond: Bool, +rgba: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas, +aff: SpriteAffine, +py: P.I32, +u: P.I64, +v: P.I64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +rlen = P.U64.from_u32(P.List.len_u32(U32, rgba))
      +plen = P.U64.from_u32(P.List.len_u32(U32, C_remotion_render_canvas.Canvas.get_pixels(canvas)))
      +sw = SpriteAffine.get_src_w(aff)
      +sh = SpriteAffine.get_src_h(aff)
      +pidx = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(P.I64.from_i32(py)), P.U64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))), P.I64.to_u64(P.I64.from_i32(SpriteAffine.get_x0(aff)))), {P.U64{0, 3} : P.U64})
      +a_scale = SpriteAffine.get_alpha(aff)
      +px = SpriteAffine.get_x0(aff)
      draw_sprite_row_normal.while_80(U32.to_nat(65536), (P.I32.is_lt(px, SpriteAffine.get_x1(aff)) && P.U64.is_lt(P.U64.add(pidx, {P.U64{0, 2} : P.U64}), plen)), px, aff, pidx, plen, u, v, sw, sh, rlen, rgba, a_scale, canvas)

def draw_sprite_row_normal(+canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +py: P.I32, +u: P.I64, +v: P.I64, +aff: SpriteAffine) -> Unit:
  draw_sprite_row_normal.if_79((P.I32.is_lt(py, P.I32.from_u32(0)) || U32.is_ge(P.I32.to_u32(py), C_remotion_render_canvas.Canvas.get_height(canvas))), rgba, canvas, aff, py, u, v)

def draw_sprite_row.while_exit_91(+px: P.I32, +aff: SpriteAffine, +u: P.I64, +v: P.I64, +rgba: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32) -> Unit:
  Unit{}

@unsafe def draw_sprite_row.if_93(cond: Bool, +s: C_remotion_render_color.Rgba, +eff_a: U32, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +aff: SpriteAffine, +u: P.I64, +v: P.I64, +_fuel_90: Nat, +rgba: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      +col = C_remotion_render_color.Rgba.rgba(C_remotion_render_color.Rgba.get_r(s), C_remotion_render_color.Rgba.get_g(s), C_remotion_render_color.Rgba.get_b(s), eff_a)
      _ = C_remotion_render_canvas.Canvas.blend_pixel_mode(canvas, px, py, col, SpriteAffine.get_mode(aff))
      +u = P.I64.add(u, SpriteAffine.get_du_dx(aff))
      +v = P.I64.add(v, SpriteAffine.get_dv_dx(aff))
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_sprite_row.while_90(_fuel_90, P.I32.is_lt(px, SpriteAffine.get_x1(aff)), px, aff, u, v, rgba, canvas, py)
    case False{}:
      +u = P.I64.add(u, SpriteAffine.get_du_dx(aff))
      +v = P.I64.add(v, SpriteAffine.get_dv_dx(aff))
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_sprite_row.while_90(_fuel_90, P.I32.is_lt(px, SpriteAffine.get_x1(aff)), px, aff, u, v, rgba, canvas, py)

@unsafe def draw_sprite_row.if_92(cond: Bool, +rgba: List<&2, U32>, +aff: SpriteAffine, +u: P.I64, +v: P.I64, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +_fuel_90: Nat) -> Unit:
  match cond:
    case True{}:
      +s = sample_rgba_bilerp(rgba, SpriteAffine.get_src_w(aff), SpriteAffine.get_src_h(aff), u, v)
      +eff_a = combine_alpha(C_remotion_render_color.Rgba.get_a(s), SpriteAffine.get_alpha(aff))
      draw_sprite_row.if_93(U32.is_gt(eff_a, {0 : U32}), s, eff_a, canvas, px, py, aff, u, v, _fuel_90, rgba)
    case False{}:
      +u = P.I64.add(u, SpriteAffine.get_du_dx(aff))
      +v = P.I64.add(v, SpriteAffine.get_dv_dx(aff))
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_sprite_row.while_90(_fuel_90, P.I32.is_lt(px, SpriteAffine.get_x1(aff)), px, aff, u, v, rgba, canvas, py)

@unsafe def draw_sprite_row.while_90(_fuel_90: Nat, _cond: Bool, +px: P.I32, +aff: SpriteAffine, +u: P.I64, +v: P.I64, +rgba: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32) -> Unit:
  match _fuel_90 _cond:
    case 0n _:
      draw_sprite_row.while_exit_91(px, aff, u, v, rgba, canvas, py)
    case 1n+_ False{}:
      draw_sprite_row.while_exit_91(px, aff, u, v, rgba, canvas, py)
    case 1n+_fuel_90 True{}:
      draw_sprite_row.if_92((((P.I64.is_ge(u, {P.I64{0, 0} : P.I64}) && P.I64.is_ge(v, {P.I64{0, 0} : P.I64})) && P.I64.is_le(u, SpriteAffine.get_max_u(aff))) && P.I64.is_le(v, SpriteAffine.get_max_v(aff))), rgba, aff, u, v, canvas, px, py, _fuel_90)

def draw_sprite_row.match_89(+scrut: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +py: P.I32, +u: P.I64, +v: P.I64, +aff: SpriteAffine) -> Unit:
  match scrut:
    case C_remotion_render_color.BlendMode.Normal{}:
      _ = draw_sprite_row_normal(canvas, rgba, py, u, v, aff)
      Unit{}
    case _:
      +px = SpriteAffine.get_x0(aff)
      draw_sprite_row.while_90(U32.to_nat(65536), P.I32.is_lt(px, SpriteAffine.get_x1(aff)), px, aff, u, v, rgba, canvas, py)

def draw_sprite_row(+canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +py: P.I32, +u: P.I64, +v: P.I64, +aff: SpriteAffine) -> Unit:
  draw_sprite_row.match_89(SpriteAffine.get_mode(aff), canvas, rgba, py, u, v, aff)

def abs_i64.if_94(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(v)
    case False{}:
      v

def abs_i64(+v: P.I64) -> P.I64:
  abs_i64.if_94(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v)

def sprite_half_extents(+src_w: U32, +src_h: U32, +ca: P.I64, +sa: P.I64, +scale_q16: P.I64) -> P.Tup2<P.I64, P.I64>:
  +hw = P.I64.add(P.I64.div(P.I64.from_u32(src_w), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64})
  +hh = P.I64.add(P.I64.div(P.I64.from_u32(src_h), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64})
  +ac = abs_i64(ca)
  +a_s = abs_i64(sa)
  +bw = P.I64.add(P.I64.div(P.I64.mul(P.I64.div(P.I64.add(P.I64.mul(hw, ac), P.I64.mul(hh, a_s)), C_remotion_animate_fixed.SCALE()), scale_q16), C_remotion_animate_fixed.SCALE()), {P.I64{0, 2} : P.I64})
  +bh = P.I64.add(P.I64.div(P.I64.mul(P.I64.div(P.I64.add(P.I64.mul(hw, a_s), P.I64.mul(hh, ac)), C_remotion_animate_fixed.SCALE()), scale_q16), C_remotion_animate_fixed.SCALE()), {P.I64{0, 2} : P.I64})
  P.Tup2{bw, bh}

def draw_rgba_transformed.while_exit_100(+py: P.I32, +y1: P.I32, +cy: P.I32, +dx0: P.I64, +du_dx: P.I64, +du_dy: P.I64, +half_u: P.I64, +half_v: P.I64, +canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +aff: SpriteAffine) -> Bool:
  {True{} : Bool}

def draw_rgba_transformed.while_99(_fuel_99: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +cy: P.I32, +dx0: P.I64, +du_dx: P.I64, +du_dy: P.I64, +half_u: P.I64, +half_v: P.I64, +canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +aff: SpriteAffine) -> Bool:
  match _fuel_99 _cond:
    case 0n _:
      draw_rgba_transformed.while_exit_100(py, y1, cy, dx0, du_dx, du_dy, half_u, half_v, canvas, rgba, aff)
    case 1n+_ False{}:
      draw_rgba_transformed.while_exit_100(py, y1, cy, dx0, du_dx, du_dy, half_u, half_v, canvas, rgba, aff)
    case 1n+_fuel_99 True{}:
      +dy = P.I64.sub(P.I64.from_i32(py), P.I64.from_i32(cy))
      +u0 = P.I64.add(P.I64.add(P.I64.mul(dx0, du_dx), P.I64.mul(dy, du_dy)), half_u)
      +v0 = P.I64.add(P.I64.add(P.I64.mul(dx0, P.I64.neg(du_dy)), P.I64.mul(dy, du_dx)), half_v)
      _ = draw_sprite_row(canvas, rgba, py, u0, v0, aff)
      +py = P.I32.add(py, P.I32.from_u32(1))
      draw_rgba_transformed.while_99(_fuel_99, P.I32.is_lt(py, y1), py, y1, cy, dx0, du_dx, du_dy, half_u, half_v, canvas, rgba, aff)

def draw_rgba_transformed.unpack_98(tup: P.Tup2<P.I64, P.I64>, +cx: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cy: P.I32, +src_w: U32, +src_h: U32, +du_dx: P.I64, +du_dy: P.I64, +alpha: U32, +mode: C_remotion_render_color.BlendMode, +rgba: List<&2, U32>) -> Bool:
  match tup:
    case P.Tup2{+bw, +bh}:
      +x0 = P.I64.to_i32(max_i64({P.I64{0, 0} : P.I64}, P.I64.sub(P.I64.from_i32(cx), bw)))
      +x1 = P.I64.to_i32(min_i64(P.I64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas)), P.I64.add(P.I64.add(P.I64.from_i32(cx), bw), {P.I64{0, 1} : P.I64})))
      +y0 = P.I64.to_i32(max_i64({P.I64{0, 0} : P.I64}, P.I64.sub(P.I64.from_i32(cy), bh)))
      +y1 = P.I64.to_i32(min_i64(P.I64.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas)), P.I64.add(P.I64.add(P.I64.from_i32(cy), bh), {P.I64{0, 1} : P.I64})))
      +half_u = P.I64.mul(P.I64.sub(P.I64.from_u32(src_w), {P.I64{0, 1} : P.I64}), {P.I64{0, 128} : P.I64})
      +half_v = P.I64.mul(P.I64.sub(P.I64.from_u32(src_h), {P.I64{0, 1} : P.I64}), {P.I64{0, 128} : P.I64})
      +aff = {SpriteAffine{P.U64.from_u32(src_w), P.U64.from_u32(src_h), P.I64.mul(P.I64.from_u32((src_w - {1 : U32} : U32)), {P.I64{0, 256} : P.I64}), P.I64.mul(P.I64.from_u32((src_h - {1 : U32} : U32)), {P.I64{0, 256} : P.I64}), du_dx, P.I64.neg(du_dy), x0, x1, alpha, mode} : SpriteAffine}
      +dx0 = P.I64.sub(P.I64.from_i32(x0), P.I64.from_i32(cx))
      +py = y0
      draw_rgba_transformed.while_99(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, cy, dx0, du_dx, du_dy, half_u, half_v, canvas, rgba, aff)

def draw_rgba_transformed.if_97(cond: Bool, +scale_q16: P.I64, +angle_turns_q16: P.I64, +src_w: U32, +src_h: U32, +cx: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cy: P.I32, +alpha: U32, +mode: C_remotion_render_color.BlendMode, +rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +inv_s = P.I64.div(P.I64.mul(C_remotion_animate_fixed.SCALE(), C_remotion_animate_fixed.SCALE()), scale_q16)
      +ca = C_remotion_animate_trig.cos_q16(angle_turns_q16)
      +sa = C_remotion_animate_trig.sin_q16(angle_turns_q16)
      +du_dx = P.I64.div(P.I64.mul(ca, inv_s), {P.I64{0, 16777216} : P.I64})
      +du_dy = P.I64.div(P.I64.mul(sa, inv_s), {P.I64{0, 16777216} : P.I64})
      draw_rgba_transformed.unpack_98(sprite_half_extents(src_w, src_h, ca, sa, scale_q16), cx, canvas, cy, src_w, src_h, du_dx, du_dy, alpha, mode, rgba)

def draw_rgba_transformed.if_96(cond: Bool, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +scale_q16: P.I64, +angle_turns_q16: P.I64, +src_w: U32, +src_h: U32, +cx: P.I32, +cy: P.I32, +mode: C_remotion_render_color.BlendMode, +rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_rgba_transformed.if_97(((U32.is_eq(alpha, {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), scale_q16, angle_turns_q16, src_w, src_h, cx, canvas, cy, alpha, mode, rgba)

def draw_rgba_transformed.if_95(cond: Bool, +rgba: List<&2, U32>, +src_w: U32, +src_h: U32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +scale_q16: P.I64, +angle_turns_q16: P.I64, +cx: P.I32, +cy: P.I32, +mode: C_remotion_render_color.BlendMode) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_rgba_transformed.if_96(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, rgba)), P.U64.mul(P.U64.mul(P.U64.from_u32(src_w), P.U64.from_u32(src_h)), {P.U64{0, 4} : P.U64})), alpha, canvas, scale_q16, angle_turns_q16, src_w, src_h, cx, cy, mode, rgba)

def draw_rgba_transformed(+canvas: C_remotion_render_canvas.Canvas, +rgba: List<&2, U32>, +src_w: U32, +src_h: U32, +cx: P.I32, +cy: P.I32, +scale_q16: P.I64, +angle_turns_q16: P.I64, +alpha: U32, +mode: C_remotion_render_color.BlendMode) -> Bool:
  draw_rgba_transformed.if_95(((U32.is_eq(src_w, {0 : U32}) || U32.is_eq(src_h, {0 : U32})) || P.I64.is_le(scale_q16, {P.I64{0, 16} : P.I64})), rgba, src_w, src_h, alpha, canvas, scale_q16, angle_turns_q16, cx, cy, mode)
