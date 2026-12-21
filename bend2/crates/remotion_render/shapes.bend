import Base
import ../../rt/prim.bend as P
import ./canvas.bend as M_canvas
import ./color.bend as M_color
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig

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

def min_i32.if_3(cond: Bool, +a: P.I32, +b: P.I32) -> P.I32:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i32(+a: P.I32, +b: P.I32) -> P.I32:
  min_i32.if_3(P.I32.is_lt(a, b), a, b)

def max_i32.if_4(cond: Bool, +a: P.I32, +b: P.I32) -> P.I32:
  match cond:
    case True{}:
      a
    case False{}:
      b

def max_i32(+a: P.I32, +b: P.I32) -> P.I32:
  max_i32.if_4(P.I32.is_gt(a, b), a, b)

def draw_rect.while_exit_7(+py: P.I32, +y1: P.I32, +x0: P.I32, +x1: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_rect.while_exit_9(+px: P.I32, +x1: P.I32, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +y1: P.I32, +_fuel_6: Nat, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_rect.while_6(_fuel_6, P.I32.is_lt(py, y1), py, y1, x0, x1, canvas, color)

def draw_rect.while_8(_fuel_8: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +y1: P.I32, +_fuel_6: Nat, +x0: P.I32) -> Unit:
  match _fuel_8 _cond:
    case 0n _:
      draw_rect.while_exit_9(px, x1, canvas, py, color, y1, _fuel_6, x0)
    case 1n+_ False{}:
      draw_rect.while_exit_9(px, x1, canvas, py, color, y1, _fuel_6, x0)
    case 1n+_fuel_8 True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, color)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_rect.while_8(_fuel_8, P.I32.is_lt(px, x1), px, x1, canvas, py, color, y1, _fuel_6, x0)

@unsafe def draw_rect.while_6(_fuel_6: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +x0: P.I32, +x1: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match _fuel_6 _cond:
    case 0n _:
      draw_rect.while_exit_7(py, y1, x0, x1, canvas, color)
    case 1n+_ False{}:
      draw_rect.while_exit_7(py, y1, x0, x1, canvas, color)
    case 1n+_fuel_6 True{}:
      +px = x0
      draw_rect.while_8(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, canvas, py, color, y1, _fuel_6, x0)

def draw_rect.if_5(cond: Bool, +x: P.I32, +canvas: M_canvas.Canvas, +y: P.I32, +w: P.I32, +h: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +x0 = clamp_axis(P.I64.from_i32(x), M_canvas.Canvas.get_width(canvas))
      +y0 = clamp_axis(P.I64.from_i32(y), M_canvas.Canvas.get_height(canvas))
      +x1 = clamp_axis(P.I64.add(P.I64.from_i32(x), P.I64.from_i32(w)), M_canvas.Canvas.get_width(canvas))
      +y1 = clamp_axis(P.I64.add(P.I64.from_i32(y), P.I64.from_i32(h)), M_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_rect.while_6(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, x0, x1, canvas, color)

def draw_rect(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +color: M_color.Rgba) -> Unit:
  draw_rect.if_5(((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), x, canvas, y, w, h, color)

def draw_rect_outline.if_11(cond: Bool, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +color: M_color.Rgba, +thickness: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = draw_rect(canvas, x, y, w, h, color)
      Unit{}
    case False{}:
      +inner_h = P.I32.sub(h, P.I32.mul(thickness, P.I32.from_u32(2)))
      _ = draw_rect(canvas, x, y, w, thickness, color)
      _ = draw_rect(canvas, x, P.I32.sub(P.I32.add(y, h), thickness), w, thickness, color)
      _ = draw_rect(canvas, x, P.I32.add(y, thickness), thickness, inner_h, color)
      draw_rect(canvas, P.I32.sub(P.I32.add(x, w), thickness), P.I32.add(y, thickness), thickness, inner_h, color)

def draw_rect_outline.if_10(cond: Bool, +thickness: P.I32, +w: P.I32, +h: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      draw_rect_outline.if_11((P.I64.is_ge(P.I64.mul(P.I64.from_i32(thickness), {P.I64{0, 2} : P.I64}), P.I64.from_i32(w)) || P.I64.is_ge(P.I64.mul(P.I64.from_i32(thickness), {P.I64{0, 2} : P.I64}), P.I64.from_i32(h))), canvas, x, y, w, h, color, thickness)

def draw_rect_outline(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +thickness: P.I32, +color: M_color.Rgba) -> Unit:
  draw_rect_outline.if_10((((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))) || P.I32.is_le(thickness, P.I32.from_u32(0))) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), thickness, w, h, canvas, x, y, color)

def in_rounded_corner.if_13(cond: Bool, +lx: P.I32, +w: P.I32, +r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(lx), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.mul(P.I64.from_i32(P.I32.sub(w, r)), {P.I64{0, 2} : P.I64}))
    case False{}:
      {True{} : Bool}

def in_rounded_corner.if_12(cond: Bool, +r2: P.I64, +lx: P.I32, +w: P.I32, +r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(r2, P.I64.add(P.I64.mul(P.I64.from_i32(lx), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
    case False{}:
      in_rounded_corner.if_13(P.I32.is_ge(lx, P.I32.sub(w, r)), lx, w, r)

def in_rounded_corner.if_15(cond: Bool, +ly: P.I32, +h: P.I32, +r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(ly), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.mul(P.I64.from_i32(P.I32.sub(h, r)), {P.I64{0, 2} : P.I64}))
    case False{}:
      {True{} : Bool}

def in_rounded_corner.if_14(cond: Bool, +r2: P.I64, +ly: P.I32, +h: P.I32, +r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(r2, P.I64.add(P.I64.mul(P.I64.from_i32(ly), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
    case False{}:
      in_rounded_corner.if_15(P.I32.is_ge(ly, P.I32.sub(h, r)), ly, h, r)

def in_rounded_corner(+lx: P.I32, +ly: P.I32, +w: P.I32, +h: P.I32, +r: P.I32) -> Bool:
  +r2 = P.I64.mul(P.I64.from_i32(r), {P.I64{0, 2} : P.I64})
  +dx2 = in_rounded_corner.if_12(P.I32.is_lt(lx, r), r2, lx, w, r)
  +dy2 = in_rounded_corner.if_14(P.I32.is_lt(ly, r), r2, ly, h, r)
  P.I64.is_le(P.I64.add(P.I64.mul(dx2, dx2), P.I64.mul(dy2, dy2)), P.I64.mul(r2, r2))

def draw_rounded_rect.while_exit_19(+py: P.I32, +y1: P.I32, +x0: P.I32, +x1: P.I32, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_rounded_rect.while_exit_21(+px: P.I32, +x1: P.I32, +x: P.I32, +py: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +y1: P.I32, +_fuel_18: Nat, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_rounded_rect.while_18(_fuel_18, P.I32.is_lt(py, y1), py, y1, x0, x1, x, y, w, h, r, canvas, color)

@unsafe def draw_rounded_rect.if_22(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +color: M_color.Rgba, +x1: P.I32, +_fuel_20: Nat, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +y1: P.I32, +_fuel_18: Nat, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, color)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_rounded_rect.while_20(_fuel_20, P.I32.is_lt(px, x1), px, x1, x, py, y, w, h, r, canvas, color, y1, _fuel_18, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_rounded_rect.while_20(_fuel_20, P.I32.is_lt(px, x1), px, x1, x, py, y, w, h, r, canvas, color, y1, _fuel_18, x0)

@unsafe def draw_rounded_rect.while_20(_fuel_20: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +x: P.I32, +py: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +y1: P.I32, +_fuel_18: Nat, +x0: P.I32) -> Unit:
  match _fuel_20 _cond:
    case 0n _:
      draw_rounded_rect.while_exit_21(px, x1, x, py, y, w, h, r, canvas, color, y1, _fuel_18, x0)
    case 1n+_ False{}:
      draw_rounded_rect.while_exit_21(px, x1, x, py, y, w, h, r, canvas, color, y1, _fuel_18, x0)
    case 1n+_fuel_20 True{}:
      draw_rounded_rect.if_22(in_rounded_corner(P.I32.sub(px, x), P.I32.sub(py, y), w, h, r), canvas, px, py, color, x1, _fuel_20, x, y, w, h, r, y1, _fuel_18, x0)

@unsafe def draw_rounded_rect.while_18(_fuel_18: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +x0: P.I32, +x1: P.I32, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match _fuel_18 _cond:
    case 0n _:
      draw_rounded_rect.while_exit_19(py, y1, x0, x1, x, y, w, h, r, canvas, color)
    case 1n+_ False{}:
      draw_rounded_rect.while_exit_19(py, y1, x0, x1, x, y, w, h, r, canvas, color)
    case 1n+_fuel_18 True{}:
      +px = x0
      draw_rounded_rect.while_20(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, x, py, y, w, h, r, canvas, color, y1, _fuel_18, x0)

def draw_rounded_rect.if_17(cond: Bool, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +color: M_color.Rgba, +r: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = draw_rect(canvas, x, y, w, h, color)
      Unit{}
    case False{}:
      +x0 = clamp_axis(P.I64.from_i32(x), M_canvas.Canvas.get_width(canvas))
      +y0 = clamp_axis(P.I64.from_i32(y), M_canvas.Canvas.get_height(canvas))
      +x1 = clamp_axis(P.I64.add(P.I64.from_i32(x), P.I64.from_i32(w)), M_canvas.Canvas.get_width(canvas))
      +y1 = clamp_axis(P.I64.add(P.I64.from_i32(y), P.I64.from_i32(h)), M_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_rounded_rect.while_18(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, x0, x1, x, y, w, h, r, canvas, color)

def draw_rounded_rect.if_16(cond: Bool, +radius: P.I32, +w: P.I32, +h: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r = min_i32(radius, min_i32(P.I32.div(w, P.I32.from_u32(2)), P.I32.div(h, P.I32.from_u32(2))))
      draw_rounded_rect.if_17(P.I32.is_le(r, P.I32.from_u32(0)), canvas, x, y, w, h, color, r)

def draw_rounded_rect(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32, +color: M_color.Rgba) -> Unit:
  draw_rounded_rect.if_16(((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), radius, w, h, canvas, x, y, color)

def draw_circle.while_exit_25(+py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +r2: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_circle.while_exit_27(+px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.I64, +r2: P.I64, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +y1: P.I32, +_fuel_24: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_circle.while_24(_fuel_24, P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, r2, canvas, color)

@unsafe def draw_circle.if_28(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +color: M_color.Rgba, +x1: P.I32, +_fuel_26: Nat, +cx: P.I32, +dy2: P.I64, +r2: P.I64, +y1: P.I32, +_fuel_24: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, color)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_circle.while_26(_fuel_26, P.I32.is_lt(px, x1), px, x1, cx, dy2, r2, canvas, py, color, y1, _fuel_24, cy, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_circle.while_26(_fuel_26, P.I32.is_lt(px, x1), px, x1, cx, dy2, r2, canvas, py, color, y1, _fuel_24, cy, x0)

@unsafe def draw_circle.while_26(_fuel_26: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.I64, +r2: P.I64, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +y1: P.I32, +_fuel_24: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match _fuel_26 _cond:
    case 0n _:
      draw_circle.while_exit_27(px, x1, cx, dy2, r2, canvas, py, color, y1, _fuel_24, cy, x0)
    case 1n+_ False{}:
      draw_circle.while_exit_27(px, x1, cx, dy2, r2, canvas, py, color, y1, _fuel_24, cy, x0)
    case 1n+_fuel_26 True{}:
      +dx = P.I64.from_i32(P.I32.sub(px, cx))
      draw_circle.if_28(P.I64.is_le(P.I64.add(P.I64.mul(dx, dx), dy2), r2), canvas, px, py, color, x1, _fuel_26, cx, dy2, r2, y1, _fuel_24, cy, x0)

@unsafe def draw_circle.while_24(_fuel_24: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +r2: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match _fuel_24 _cond:
    case 0n _:
      draw_circle.while_exit_25(py, y1, cy, x0, x1, cx, r2, canvas, color)
    case 1n+_ False{}:
      draw_circle.while_exit_25(py, y1, cy, x0, x1, cx, r2, canvas, color)
    case 1n+_fuel_24 True{}:
      +dy = P.I64.from_i32(P.I32.sub(py, cy))
      +dy2 = P.I64.mul(dy, dy)
      +px = x0
      draw_circle.while_26(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, cx, dy2, r2, canvas, py, color, y1, _fuel_24, cy, x0)

def draw_circle.if_23(cond: Bool, +radius: P.I32, +cx: P.I32, +canvas: M_canvas.Canvas, +cy: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r64 = P.I64.from_i32(radius)
      +r2 = P.I64.mul(r64, r64)
      +x0 = clamp_axis(P.I64.sub(P.I64.from_i32(cx), r64), M_canvas.Canvas.get_width(canvas))
      +x1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(cx), r64), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_width(canvas))
      +y0 = clamp_axis(P.I64.sub(P.I64.from_i32(cy), r64), M_canvas.Canvas.get_height(canvas))
      +y1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(cy), r64), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_circle.while_24(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, r2, canvas, color)

def draw_circle(+canvas: M_canvas.Canvas, +cx: P.I32, +cy: P.I32, +radius: P.I32, +color: M_color.Rgba) -> Unit:
  draw_circle.if_23((P.I32.is_le(radius, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), radius, cx, canvas, cy, color)

def draw_ring.if_30(cond: Bool, +inner_r: P.I32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.mul(P.I64.from_i32(inner_r), P.I64.from_i32(inner_r))

def draw_ring.while_exit_32(+py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +outer2: P.I64, +inner_r: P.I32, +inner2: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_ring.while_exit_34(+px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.I64, +outer2: P.I64, +inner_r: P.I32, +inner2: P.I64, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +y1: P.I32, +_fuel_31: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_ring.while_31(_fuel_31, P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, outer2, inner_r, inner2, canvas, color)

@unsafe def draw_ring.if_35(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +color: M_color.Rgba, +x1: P.I32, +_fuel_33: Nat, +cx: P.I32, +dy2: P.I64, +outer2: P.I64, +inner_r: P.I32, +inner2: P.I64, +y1: P.I32, +_fuel_31: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, color)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_ring.while_33(_fuel_33, P.I32.is_lt(px, x1), px, x1, cx, dy2, outer2, inner_r, inner2, canvas, py, color, y1, _fuel_31, cy, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_ring.while_33(_fuel_33, P.I32.is_lt(px, x1), px, x1, cx, dy2, outer2, inner_r, inner2, canvas, py, color, y1, _fuel_31, cy, x0)

@unsafe def draw_ring.while_33(_fuel_33: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.I64, +outer2: P.I64, +inner_r: P.I32, +inner2: P.I64, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +y1: P.I32, +_fuel_31: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match _fuel_33 _cond:
    case 0n _:
      draw_ring.while_exit_34(px, x1, cx, dy2, outer2, inner_r, inner2, canvas, py, color, y1, _fuel_31, cy, x0)
    case 1n+_ False{}:
      draw_ring.while_exit_34(px, x1, cx, dy2, outer2, inner_r, inner2, canvas, py, color, y1, _fuel_31, cy, x0)
    case 1n+_fuel_33 True{}:
      +dx = P.I64.from_i32(P.I32.sub(px, cx))
      +d2 = P.I64.add(P.I64.mul(dx, dx), dy2)
      draw_ring.if_35((P.I64.is_le(d2, outer2) && (P.I32.is_le(inner_r, P.I32.from_u32(0)) || P.I64.is_ge(d2, inner2))), canvas, px, py, color, x1, _fuel_33, cx, dy2, outer2, inner_r, inner2, y1, _fuel_31, cy, x0)

@unsafe def draw_ring.while_31(_fuel_31: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +outer2: P.I64, +inner_r: P.I32, +inner2: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match _fuel_31 _cond:
    case 0n _:
      draw_ring.while_exit_32(py, y1, cy, x0, x1, cx, outer2, inner_r, inner2, canvas, color)
    case 1n+_ False{}:
      draw_ring.while_exit_32(py, y1, cy, x0, x1, cx, outer2, inner_r, inner2, canvas, color)
    case 1n+_fuel_31 True{}:
      +dy = P.I64.from_i32(P.I32.sub(py, cy))
      +dy2 = P.I64.mul(dy, dy)
      +px = x0
      draw_ring.while_33(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, cx, dy2, outer2, inner_r, inner2, canvas, py, color, y1, _fuel_31, cy, x0)

def draw_ring.if_29(cond: Bool, +outer_r: P.I32, +inner_r: P.I32, +cx: P.I32, +canvas: M_canvas.Canvas, +cy: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +o64 = P.I64.from_i32(outer_r)
      +outer2 = P.I64.mul(o64, o64)
      +inner2 = draw_ring.if_30(P.I32.is_le(inner_r, P.I32.from_u32(0)), inner_r)
      +x0 = clamp_axis(P.I64.sub(P.I64.from_i32(cx), o64), M_canvas.Canvas.get_width(canvas))
      +x1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(cx), o64), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_width(canvas))
      +y0 = clamp_axis(P.I64.sub(P.I64.from_i32(cy), o64), M_canvas.Canvas.get_height(canvas))
      +y1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(cy), o64), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_ring.while_31(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, outer2, inner_r, inner2, canvas, color)

def draw_ring(+canvas: M_canvas.Canvas, +cx: P.I32, +cy: P.I32, +outer_r: P.I32, +inner_r: P.I32, +color: M_color.Rgba) -> Unit:
  draw_ring.if_29(((P.I32.is_le(outer_r, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})) || P.I32.is_ge(inner_r, outer_r)), outer_r, inner_r, cx, canvas, cy, color)

def point_near_segment.if_38(cond: Bool, +px: P.I32, +x1: P.I32, +py: P.I32, +y1: P.I32, +thresh: P.I64, +wx: P.I64, +vy: P.I64, +wy: P.I64, +vx: P.I64, +len2: P.I64) -> Bool:
  match cond:
    case True{}:
      +ex = P.I64.from_i32(P.I32.sub(px, x1))
      +ey = P.I64.from_i32(P.I32.sub(py, y1))
      P.I64.is_le(P.I64.mul({P.I64{0, 4} : P.I64}, P.I64.add(P.I64.mul(ex, ex), P.I64.mul(ey, ey))), thresh)
    case False{}:
      +cross = P.I64.sub(P.I64.mul(wx, vy), P.I64.mul(wy, vx))
      P.I64.is_le(P.I64.mul(P.I64.mul({P.I64{0, 4} : P.I64}, cross), cross), P.I64.mul(thresh, len2))

def point_near_segment.if_37(cond: Bool, +wx: P.I64, +wy: P.I64, +thresh: P.I64, +dot: P.I64, +len2: P.I64, +px: P.I32, +x1: P.I32, +py: P.I32, +y1: P.I32, +vy: P.I64, +vx: P.I64) -> Bool:
  match cond:
    case True{}:
      P.I64.is_le(P.I64.mul({P.I64{0, 4} : P.I64}, P.I64.add(P.I64.mul(wx, wx), P.I64.mul(wy, wy))), thresh)
    case False{}:
      point_near_segment.if_38(P.I64.is_ge(dot, len2), px, x1, py, y1, thresh, wx, vy, wy, vx, len2)

def point_near_segment.if_36(cond: Bool, +wx: P.I64, +wy: P.I64, +thresh: P.I64, +vx: P.I64, +vy: P.I64, +len2: P.I64, +px: P.I32, +x1: P.I32, +py: P.I32, +y1: P.I32) -> Bool:
  match cond:
    case True{}:
      P.I64.is_le(P.I64.mul({P.I64{0, 4} : P.I64}, P.I64.add(P.I64.mul(wx, wx), P.I64.mul(wy, wy))), thresh)
    case False{}:
      +dot = P.I64.add(P.I64.mul(wx, vx), P.I64.mul(wy, vy))
      point_near_segment.if_37(P.I64.is_le(dot, {P.I64{0, 0} : P.I64}), wx, wy, thresh, dot, len2, px, x1, py, y1, vy, vx)

def point_near_segment(+px: P.I32, +py: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +thresh: P.I64) -> Bool:
  +vx = P.I64.from_i32(P.I32.sub(x1, x0))
  +vy = P.I64.from_i32(P.I32.sub(y1, y0))
  +wx = P.I64.from_i32(P.I32.sub(px, x0))
  +wy = P.I64.from_i32(P.I32.sub(py, y0))
  +len2 = P.I64.add(P.I64.mul(vx, vx), P.I64.mul(vy, vy))
  point_near_segment.if_36(P.I64.is_eq(len2, {P.I64{0, 0} : P.I64}), wx, wy, thresh, vx, vy, len2, px, x1, py, y1)

def draw_line.if_40(cond: Bool, +t64: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 2} : P.I64}
    case False{}:
      P.I64.mul(t64, t64)

def draw_line.while_exit_42(+py: P.I32, +max_y: P.I32, +min_x: P.I32, +max_x: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +thresh: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_line.while_exit_44(+px: P.I32, +max_x: P.I32, +py: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +thresh: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +max_y: P.I32, +_fuel_41: Nat, +min_x: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_line.while_41(_fuel_41, P.I32.is_lt(py, max_y), py, max_y, min_x, max_x, x0, y0, x1, y1, thresh, canvas, color)

@unsafe def draw_line.if_45(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +color: M_color.Rgba, +max_x: P.I32, +_fuel_43: Nat, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +thresh: P.I64, +max_y: P.I32, +_fuel_41: Nat, +min_x: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, color)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_line.while_43(_fuel_43, P.I32.is_lt(px, max_x), px, max_x, py, x0, y0, x1, y1, thresh, canvas, color, max_y, _fuel_41, min_x)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_line.while_43(_fuel_43, P.I32.is_lt(px, max_x), px, max_x, py, x0, y0, x1, y1, thresh, canvas, color, max_y, _fuel_41, min_x)

@unsafe def draw_line.while_43(_fuel_43: Nat, _cond: Bool, +px: P.I32, +max_x: P.I32, +py: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +thresh: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +max_y: P.I32, +_fuel_41: Nat, +min_x: P.I32) -> Unit:
  match _fuel_43 _cond:
    case 0n _:
      draw_line.while_exit_44(px, max_x, py, x0, y0, x1, y1, thresh, canvas, color, max_y, _fuel_41, min_x)
    case 1n+_ False{}:
      draw_line.while_exit_44(px, max_x, py, x0, y0, x1, y1, thresh, canvas, color, max_y, _fuel_41, min_x)
    case 1n+_fuel_43 True{}:
      draw_line.if_45(point_near_segment(px, py, x0, y0, x1, y1, thresh), canvas, px, py, color, max_x, _fuel_43, x0, y0, x1, y1, thresh, max_y, _fuel_41, min_x)

@unsafe def draw_line.while_41(_fuel_41: Nat, _cond: Bool, +py: P.I32, +max_y: P.I32, +min_x: P.I32, +max_x: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +thresh: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match _fuel_41 _cond:
    case 0n _:
      draw_line.while_exit_42(py, max_y, min_x, max_x, x0, y0, x1, y1, thresh, canvas, color)
    case 1n+_ False{}:
      draw_line.while_exit_42(py, max_y, min_x, max_x, x0, y0, x1, y1, thresh, canvas, color)
    case 1n+_fuel_41 True{}:
      +px = min_x
      draw_line.while_43(U32.to_nat(65536), P.I32.is_lt(px, max_x), px, max_x, py, x0, y0, x1, y1, thresh, canvas, color, max_y, _fuel_41, min_x)

def draw_line.if_39(cond: Bool, +thickness: P.I32, +x0: P.I32, +x1: P.I32, +canvas: M_canvas.Canvas, +y0: P.I32, +y1: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +pad = P.I64.add(P.I64.div(P.I64.from_i32(thickness), {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64})
      +min_x = clamp_axis(P.I64.sub(P.I64.from_i32(min_i32(x0, x1)), pad), M_canvas.Canvas.get_width(canvas))
      +max_x = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(max_i32(x0, x1)), pad), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_width(canvas))
      +min_y = clamp_axis(P.I64.sub(P.I64.from_i32(min_i32(y0, y1)), pad), M_canvas.Canvas.get_height(canvas))
      +max_y = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(max_i32(y0, y1)), pad), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_height(canvas))
      +t64 = P.I64.from_i32(thickness)
      +thresh = draw_line.if_40(P.I32.is_eq(thickness, P.I32.from_u32(1)), t64)
      +py = min_y
      draw_line.while_41(U32.to_nat(65536), P.I32.is_lt(py, max_y), py, max_y, min_x, max_x, x0, y0, x1, y1, thresh, canvas, color)

def draw_line(+canvas: M_canvas.Canvas, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +thickness: P.I32, +color: M_color.Rgba) -> Unit:
  draw_line.if_39((P.I32.is_le(thickness, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), thickness, x0, x1, canvas, y0, y1, color)

def edge_fn(+ax: P.I32, +ay: P.I32, +bx: P.I32, +by: P.I32, +px: P.I32, +py: P.I32) -> P.I64:
  P.I64.sub(P.I64.mul(P.I64.from_i32(P.I32.sub(px, ax)), P.I64.from_i32(P.I32.sub(by, ay))), P.I64.mul(P.I64.from_i32(P.I32.sub(py, ay)), P.I64.from_i32(P.I32.sub(bx, ax))))

def draw_triangle.while_exit_48(+py: P.I32, +max_y: P.I32, +min_x: P.I32, +max_x: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +x2: P.I32, +y2: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_triangle.while_exit_50(+px: P.I32, +max_x: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +py: P.I32, +x2: P.I32, +y2: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +max_y: P.I32, +_fuel_47: Nat, +min_x: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_triangle.while_47(_fuel_47, P.I32.is_lt(py, max_y), py, max_y, min_x, max_x, x0, y0, x1, y1, x2, y2, canvas, color)

@unsafe def draw_triangle.if_51(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +color: M_color.Rgba, +max_x: P.I32, +_fuel_49: Nat, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +x2: P.I32, +y2: P.I32, +max_y: P.I32, +_fuel_47: Nat, +min_x: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, color)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_triangle.while_49(_fuel_49, P.I32.is_lt(px, max_x), px, max_x, x0, y0, x1, y1, py, x2, y2, canvas, color, max_y, _fuel_47, min_x)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_triangle.while_49(_fuel_49, P.I32.is_lt(px, max_x), px, max_x, x0, y0, x1, y1, py, x2, y2, canvas, color, max_y, _fuel_47, min_x)

@unsafe def draw_triangle.while_49(_fuel_49: Nat, _cond: Bool, +px: P.I32, +max_x: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +py: P.I32, +x2: P.I32, +y2: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +max_y: P.I32, +_fuel_47: Nat, +min_x: P.I32) -> Unit:
  match _fuel_49 _cond:
    case 0n _:
      draw_triangle.while_exit_50(px, max_x, x0, y0, x1, y1, py, x2, y2, canvas, color, max_y, _fuel_47, min_x)
    case 1n+_ False{}:
      draw_triangle.while_exit_50(px, max_x, x0, y0, x1, y1, py, x2, y2, canvas, color, max_y, _fuel_47, min_x)
    case 1n+_fuel_49 True{}:
      +e0 = edge_fn(x0, y0, x1, y1, px, py)
      +e1 = edge_fn(x1, y1, x2, y2, px, py)
      +e2 = edge_fn(x2, y2, x0, y0, px, py)
      draw_triangle.if_51((((P.I64.is_ge(e0, {P.I64{0, 0} : P.I64}) && P.I64.is_ge(e1, {P.I64{0, 0} : P.I64})) && P.I64.is_ge(e2, {P.I64{0, 0} : P.I64})) || ((P.I64.is_le(e0, {P.I64{0, 0} : P.I64}) && P.I64.is_le(e1, {P.I64{0, 0} : P.I64})) && P.I64.is_le(e2, {P.I64{0, 0} : P.I64}))), canvas, px, py, color, max_x, _fuel_49, x0, y0, x1, y1, x2, y2, max_y, _fuel_47, min_x)

@unsafe def draw_triangle.while_47(_fuel_47: Nat, _cond: Bool, +py: P.I32, +max_y: P.I32, +min_x: P.I32, +max_x: P.I32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +x2: P.I32, +y2: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match _fuel_47 _cond:
    case 0n _:
      draw_triangle.while_exit_48(py, max_y, min_x, max_x, x0, y0, x1, y1, x2, y2, canvas, color)
    case 1n+_ False{}:
      draw_triangle.while_exit_48(py, max_y, min_x, max_x, x0, y0, x1, y1, x2, y2, canvas, color)
    case 1n+_fuel_47 True{}:
      +px = min_x
      draw_triangle.while_49(U32.to_nat(65536), P.I32.is_lt(px, max_x), px, max_x, x0, y0, x1, y1, py, x2, y2, canvas, color, max_y, _fuel_47, min_x)

def draw_triangle.if_46(cond: Bool, +x0: P.I32, +x1: P.I32, +x2: P.I32, +canvas: M_canvas.Canvas, +y0: P.I32, +y1: P.I32, +y2: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +min_x = clamp_axis(P.I64.from_i32(min_i32(x0, min_i32(x1, x2))), M_canvas.Canvas.get_width(canvas))
      +max_x = clamp_axis(P.I64.add(P.I64.from_i32(max_i32(x0, max_i32(x1, x2))), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_width(canvas))
      +min_y = clamp_axis(P.I64.from_i32(min_i32(y0, min_i32(y1, y2))), M_canvas.Canvas.get_height(canvas))
      +max_y = clamp_axis(P.I64.add(P.I64.from_i32(max_i32(y0, max_i32(y1, y2))), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_height(canvas))
      +py = min_y
      draw_triangle.while_47(U32.to_nat(65536), P.I32.is_lt(py, max_y), py, max_y, min_x, max_x, x0, y0, x1, y1, x2, y2, canvas, color)

def draw_triangle(+canvas: M_canvas.Canvas, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +x2: P.I32, +y2: P.I32, +color: M_color.Rgba) -> Unit:
  draw_triangle.if_46(U32.is_eq(M_color.Rgba.get_a(color), {0 : U32}), x0, x1, x2, canvas, y0, y1, y2, color)

def draw_progress_bar.if_53(cond: Bool, +fill_w: P.I32, +r: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +h: P.I32, +fg: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      +fg_r = min_i32(P.I32.div(fill_w, P.I32.from_u32(2)), r)
      draw_rounded_rect(canvas, x, y, fill_w, h, fg_r, fg)
    case False{}:
      Unit{}

def draw_progress_bar.if_52(cond: Bool, +progress_q16: P.I64, +h: P.I32, +w: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +bg: M_color.Rgba, +fg: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +p = C_remotion_animate_fixed.clamp_i64(progress_q16, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +r = min_i32(P.I32.div(h, P.I32.from_u32(2)), P.I32.div(w, P.I32.from_u32(2)))
      _ = draw_rounded_rect(canvas, x, y, w, h, r, bg)
      +fill_w = P.I64.to_i32(P.I64.div(P.I64.mul(P.I64.from_i32(w), p), C_remotion_animate_fixed.SCALE()))
      draw_progress_bar.if_53(P.I32.is_gt(fill_w, P.I32.from_u32(0)), fill_w, r, canvas, x, y, h, fg)

def draw_progress_bar(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +progress_q16: P.I64, +bg: M_color.Rgba, +fg: M_color.Rgba) -> Unit:
  draw_progress_bar.if_52((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))), progress_q16, h, w, canvas, x, y, bg, fg)

def isqrt_i64.while_exit_56(+y: P.I64, +x: P.I64, +n: P.I64) -> P.I64:
  x

@unsafe def isqrt_i64.if_57(cond: Bool, +y: P.I64, +x: P.I64, +n: P.I64, +_fuel_55: Nat) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +y = P.I64.div(P.I64.add(x, P.I64.div(n, x)), {P.I64{0, 2} : P.I64})
      isqrt_i64.while_55(_fuel_55, P.I64.is_lt(y, x), y, x, n)

@unsafe def isqrt_i64.while_55(_fuel_55: Nat, _cond: Bool, +y: P.I64, +x: P.I64, +n: P.I64) -> P.I64:
  match _fuel_55 _cond:
    case 0n _:
      isqrt_i64.while_exit_56(y, x, n)
    case 1n+_ False{}:
      isqrt_i64.while_exit_56(y, x, n)
    case 1n+_fuel_55 True{}:
      +x = y
      isqrt_i64.if_57(P.I64.is_le(x, {P.I64{0, 0} : P.I64}), y, x, n, _fuel_55)

def isqrt_i64.if_54(cond: Bool, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +x = n
      +y = P.I64.div(P.I64.add(x, {P.I64{0, 1} : P.I64}), {P.I64{0, 2} : P.I64})
      isqrt_i64.while_55(U32.to_nat(65536), P.I64.is_lt(y, x), y, x, n)

def isqrt_i64(+n: P.I64) -> P.I64:
  isqrt_i64.if_54(P.I64.is_le(n, {P.I64{0, 0} : P.I64}), n)

def scale_alpha_16.if_59(cond: Bool, +a: U32, +cov: P.I64) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      P.I64.to_u32(P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(a), cov), {P.I64{0, 8} : P.I64}), {P.I64{0, 16} : P.I64}))

def scale_alpha_16.if_58(cond: Bool, +cov: P.I64, +a: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      scale_alpha_16.if_59(P.I64.is_ge(cov, {P.I64{0, 16} : P.I64}), a, cov)

def scale_alpha_16(+a: U32, +cov: P.I64) -> U32:
  scale_alpha_16.if_58(P.I64.is_le(cov, {P.I64{0, 0} : P.I64}), cov, a)

def draw_circle_aa.if_61(cond: Bool, +r64: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul(P.I64.sub(r64, {P.I64{0, 1} : P.I64}), P.I64.sub(r64, {P.I64{0, 1} : P.I64}))
    case False{}:
      {P.I64{0, 0} : P.I64}

def draw_circle_aa.while_exit_63(+py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +inner2: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +outer2: P.I64, +r16: P.I64) -> Unit:
  Unit{}

@unsafe def draw_circle_aa.while_exit_65(+px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.I64, +inner2: P.I64, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +outer2: P.I64, +r16: P.I64, +y1: P.I32, +_fuel_62: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_circle_aa.while_62(_fuel_62, P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, inner2, canvas, color, outer2, r16)

@unsafe def draw_circle_aa.if_68(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +color: M_color.Rgba, +a: U32, +x1: P.I32, +_fuel_64: Nat, +cx: P.I32, +dy2: P.I64, +inner2: P.I64, +outer2: P.I64, +r16: P.I64, +y1: P.I32, +_fuel_62: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, M_color.Rgba.with_alpha(color, a))
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_circle_aa.while_64(_fuel_64, P.I32.is_lt(px, x1), px, x1, cx, dy2, inner2, canvas, py, color, outer2, r16, y1, _fuel_62, cy, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_circle_aa.while_64(_fuel_64, P.I32.is_lt(px, x1), px, x1, cx, dy2, inner2, canvas, py, color, outer2, r16, y1, _fuel_62, cy, x0)

@unsafe def draw_circle_aa.if_67(cond: Bool, +d2: P.I64, +r16: P.I64, +color: M_color.Rgba, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +x1: P.I32, +_fuel_64: Nat, +cx: P.I32, +dy2: P.I64, +inner2: P.I64, +outer2: P.I64, +y1: P.I32, +_fuel_62: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      +dist16 = isqrt_i64(P.I64.mul(d2, {P.I64{0, 256} : P.I64}))
      +cov = C_remotion_animate_fixed.clamp_i64(P.I64.sub(P.I64.add(r16, {P.I64{0, 8} : P.I64}), dist16), {P.I64{0, 0} : P.I64}, {P.I64{0, 16} : P.I64})
      +a = scale_alpha_16(M_color.Rgba.get_a(color), cov)
      draw_circle_aa.if_68(U32.is_gt(a, {0 : U32}), canvas, px, py, color, a, x1, _fuel_64, cx, dy2, inner2, outer2, r16, y1, _fuel_62, cy, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_circle_aa.while_64(_fuel_64, P.I32.is_lt(px, x1), px, x1, cx, dy2, inner2, canvas, py, color, outer2, r16, y1, _fuel_62, cy, x0)

@unsafe def draw_circle_aa.if_66(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +color: M_color.Rgba, +x1: P.I32, +_fuel_64: Nat, +cx: P.I32, +dy2: P.I64, +inner2: P.I64, +outer2: P.I64, +r16: P.I64, +y1: P.I32, +_fuel_62: Nat, +cy: P.I32, +x0: P.I32, +d2: P.I64) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, color)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_circle_aa.while_64(_fuel_64, P.I32.is_lt(px, x1), px, x1, cx, dy2, inner2, canvas, py, color, outer2, r16, y1, _fuel_62, cy, x0)
    case False{}:
      draw_circle_aa.if_67(P.I64.is_lt(d2, outer2), d2, r16, color, canvas, px, py, x1, _fuel_64, cx, dy2, inner2, outer2, y1, _fuel_62, cy, x0)

@unsafe def draw_circle_aa.while_64(_fuel_64: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.I64, +inner2: P.I64, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +outer2: P.I64, +r16: P.I64, +y1: P.I32, +_fuel_62: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match _fuel_64 _cond:
    case 0n _:
      draw_circle_aa.while_exit_65(px, x1, cx, dy2, inner2, canvas, py, color, outer2, r16, y1, _fuel_62, cy, x0)
    case 1n+_ False{}:
      draw_circle_aa.while_exit_65(px, x1, cx, dy2, inner2, canvas, py, color, outer2, r16, y1, _fuel_62, cy, x0)
    case 1n+_fuel_64 True{}:
      +dx = P.I64.from_i32(P.I32.sub(px, cx))
      +d2 = P.I64.add(P.I64.mul(dx, dx), dy2)
      draw_circle_aa.if_66(P.I64.is_le(d2, inner2), canvas, px, py, color, x1, _fuel_64, cx, dy2, inner2, outer2, r16, y1, _fuel_62, cy, x0, d2)

@unsafe def draw_circle_aa.while_62(_fuel_62: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +inner2: P.I64, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +outer2: P.I64, +r16: P.I64) -> Unit:
  match _fuel_62 _cond:
    case 0n _:
      draw_circle_aa.while_exit_63(py, y1, cy, x0, x1, cx, inner2, canvas, color, outer2, r16)
    case 1n+_ False{}:
      draw_circle_aa.while_exit_63(py, y1, cy, x0, x1, cx, inner2, canvas, color, outer2, r16)
    case 1n+_fuel_62 True{}:
      +dy = P.I64.from_i32(P.I32.sub(py, cy))
      +dy2 = P.I64.mul(dy, dy)
      +px = x0
      draw_circle_aa.while_64(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, cx, dy2, inner2, canvas, py, color, outer2, r16, y1, _fuel_62, cy, x0)

def draw_circle_aa.if_60(cond: Bool, +radius: P.I32, +cx: P.I32, +canvas: M_canvas.Canvas, +cy: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r64 = P.I64.from_i32(radius)
      +r16 = P.I64.mul(r64, {P.I64{0, 16} : P.I64})
      +inner2 = draw_circle_aa.if_61(P.I64.is_gt(r64, {P.I64{0, 1} : P.I64}), r64)
      +outer2 = P.I64.mul(P.I64.add(r64, {P.I64{0, 1} : P.I64}), P.I64.add(r64, {P.I64{0, 1} : P.I64}))
      +x0 = clamp_axis(P.I64.sub(P.I64.sub(P.I64.from_i32(cx), r64), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_width(canvas))
      +x1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(cx), r64), {P.I64{0, 2} : P.I64}), M_canvas.Canvas.get_width(canvas))
      +y0 = clamp_axis(P.I64.sub(P.I64.sub(P.I64.from_i32(cy), r64), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_height(canvas))
      +y1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(cy), r64), {P.I64{0, 2} : P.I64}), M_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_circle_aa.while_62(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, inner2, canvas, color, outer2, r16)

def draw_circle_aa(+canvas: M_canvas.Canvas, +cx: P.I32, +cy: P.I32, +radius: P.I32, +color: M_color.Rgba) -> Unit:
  draw_circle_aa.if_60((P.I32.is_le(radius, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), radius, cx, canvas, cy, color)

def rounded_corner_cov16.if_70(cond: Bool, +lx: P.I32, +w: P.I32, +r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(lx), {P.I64{0, 16} : P.I64}), {P.I64{0, 8} : P.I64}), P.I64.mul(P.I64.from_i32(P.I32.sub(w, r)), {P.I64{0, 16} : P.I64}))
    case False{}:
      {P.I64{0, 16} : P.I64}

def rounded_corner_cov16.if_69(cond: Bool, +r16: P.I64, +lx: P.I32, +w: P.I32, +r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(r16, P.I64.add(P.I64.mul(P.I64.from_i32(lx), {P.I64{0, 16} : P.I64}), {P.I64{0, 8} : P.I64}))
    case False{}:
      rounded_corner_cov16.if_70(P.I32.is_ge(lx, P.I32.sub(w, r)), lx, w, r)

def rounded_corner_cov16.if_72(cond: Bool, +ly: P.I32, +h: P.I32, +r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.add(P.I64.mul(P.I64.from_i32(ly), {P.I64{0, 16} : P.I64}), {P.I64{0, 8} : P.I64}), P.I64.mul(P.I64.from_i32(P.I32.sub(h, r)), {P.I64{0, 16} : P.I64}))
    case False{}:
      {P.I64{0, 16} : P.I64}

def rounded_corner_cov16.if_71(cond: Bool, +r16: P.I64, +ly: P.I32, +h: P.I32, +r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(r16, P.I64.add(P.I64.mul(P.I64.from_i32(ly), {P.I64{0, 16} : P.I64}), {P.I64{0, 8} : P.I64}))
    case False{}:
      rounded_corner_cov16.if_72(P.I32.is_ge(ly, P.I32.sub(h, r)), ly, h, r)

def rounded_corner_cov16(+lx: P.I32, +ly: P.I32, +w: P.I32, +h: P.I32, +r: P.I32) -> P.I64:
  +r16 = P.I64.mul(P.I64.from_i32(r), {P.I64{0, 16} : P.I64})
  +dx16 = rounded_corner_cov16.if_69(P.I32.is_lt(lx, r), r16, lx, w, r)
  +dy16 = rounded_corner_cov16.if_71(P.I32.is_lt(ly, r), r16, ly, h, r)
  +dist16 = isqrt_i64(P.I64.add(P.I64.mul(dx16, dx16), P.I64.mul(dy16, dy16)))
  C_remotion_animate_fixed.clamp_i64(P.I64.sub(P.I64.add(r16, {P.I64{0, 8} : P.I64}), dist16), {P.I64{0, 0} : P.I64}, {P.I64{0, 16} : P.I64})

def draw_rounded_rect_aa.while_exit_76(+py: P.I32, +y1: P.I32, +x0: P.I32, +x1: P.I32, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +color: M_color.Rgba, +canvas: M_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def draw_rounded_rect_aa.while_exit_78(+px: P.I32, +x1: P.I32, +x: P.I32, +py: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +color: M_color.Rgba, +canvas: M_canvas.Canvas, +y1: P.I32, +_fuel_75: Nat, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_rounded_rect_aa.while_75(_fuel_75, P.I32.is_lt(py, y1), py, y1, x0, x1, x, y, w, h, r, color, canvas)

@unsafe def draw_rounded_rect_aa.if_79(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +color: M_color.Rgba, +a: U32, +x1: P.I32, +_fuel_77: Nat, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +y1: P.I32, +_fuel_75: Nat, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, M_color.Rgba.with_alpha(color, a))
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_rounded_rect_aa.while_77(_fuel_77, P.I32.is_lt(px, x1), px, x1, x, py, y, w, h, r, color, canvas, y1, _fuel_75, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_rounded_rect_aa.while_77(_fuel_77, P.I32.is_lt(px, x1), px, x1, x, py, y, w, h, r, color, canvas, y1, _fuel_75, x0)

@unsafe def draw_rounded_rect_aa.while_77(_fuel_77: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +x: P.I32, +py: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +color: M_color.Rgba, +canvas: M_canvas.Canvas, +y1: P.I32, +_fuel_75: Nat, +x0: P.I32) -> Unit:
  match _fuel_77 _cond:
    case 0n _:
      draw_rounded_rect_aa.while_exit_78(px, x1, x, py, y, w, h, r, color, canvas, y1, _fuel_75, x0)
    case 1n+_ False{}:
      draw_rounded_rect_aa.while_exit_78(px, x1, x, py, y, w, h, r, color, canvas, y1, _fuel_75, x0)
    case 1n+_fuel_77 True{}:
      +cov = rounded_corner_cov16(P.I32.sub(px, x), P.I32.sub(py, y), w, h, r)
      +a = scale_alpha_16(M_color.Rgba.get_a(color), cov)
      draw_rounded_rect_aa.if_79(U32.is_gt(a, {0 : U32}), canvas, px, py, color, a, x1, _fuel_77, x, y, w, h, r, y1, _fuel_75, x0)

@unsafe def draw_rounded_rect_aa.while_75(_fuel_75: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +x0: P.I32, +x1: P.I32, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +r: P.I32, +color: M_color.Rgba, +canvas: M_canvas.Canvas) -> Unit:
  match _fuel_75 _cond:
    case 0n _:
      draw_rounded_rect_aa.while_exit_76(py, y1, x0, x1, x, y, w, h, r, color, canvas)
    case 1n+_ False{}:
      draw_rounded_rect_aa.while_exit_76(py, y1, x0, x1, x, y, w, h, r, color, canvas)
    case 1n+_fuel_75 True{}:
      +px = x0
      draw_rounded_rect_aa.while_77(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, x, py, y, w, h, r, color, canvas, y1, _fuel_75, x0)

def draw_rounded_rect_aa.if_74(cond: Bool, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +color: M_color.Rgba, +r: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = draw_rect(canvas, x, y, w, h, color)
      Unit{}
    case False{}:
      +x0 = clamp_axis(P.I64.from_i32(x), M_canvas.Canvas.get_width(canvas))
      +y0 = clamp_axis(P.I64.from_i32(y), M_canvas.Canvas.get_height(canvas))
      +x1 = clamp_axis(P.I64.add(P.I64.from_i32(x), P.I64.from_i32(w)), M_canvas.Canvas.get_width(canvas))
      +y1 = clamp_axis(P.I64.add(P.I64.from_i32(y), P.I64.from_i32(h)), M_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_rounded_rect_aa.while_75(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, x0, x1, x, y, w, h, r, color, canvas)

def draw_rounded_rect_aa.if_73(cond: Bool, +radius: P.I32, +w: P.I32, +h: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r = min_i32(radius, min_i32(P.I32.div(w, P.I32.from_u32(2)), P.I32.div(h, P.I32.from_u32(2))))
      draw_rounded_rect_aa.if_74(P.I32.is_le(r, P.I32.from_u32(0)), canvas, x, y, w, h, color, r)

def draw_rounded_rect_aa(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32, +color: M_color.Rgba) -> Unit:
  draw_rounded_rect_aa.if_73(((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), radius, w, h, canvas, x, y, color)

def draw_shadow_rect.while_exit_84(+s: P.I32, +spread: P.I32, +steps: P.I32, +color: M_color.Rgba, +denom: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32) -> Unit:
  Unit{}

def draw_shadow_rect.if_86(cond: Bool, +a_i32: P.I32) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      P.I32.to_u32(a_i32)

def draw_shadow_rect.if_85(cond: Bool, +a_i32: P.I32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      draw_shadow_rect.if_86(P.I32.is_lt(a_i32, P.I32.from_u32(1)), a_i32)

def draw_shadow_rect.while_83(_fuel_83: Nat, _cond: Bool, +s: P.I32, +spread: P.I32, +steps: P.I32, +color: M_color.Rgba, +denom: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32) -> Unit:
  match _fuel_83 _cond:
    case 0n _:
      draw_shadow_rect.while_exit_84(s, spread, steps, color, denom, canvas, x, y, w, h, radius)
    case 1n+_ False{}:
      draw_shadow_rect.while_exit_84(s, spread, steps, color, denom, canvas, x, y, w, h, radius)
    case 1n+_fuel_83 True{}:
      +off = P.I32.div(P.I32.mul(s, spread), steps)
      +weight = P.I32.sub(P.I32.add(steps, P.I32.from_u32(1)), s)
      +a_i32 = P.I32.div(P.I32.add(P.I32.mul(P.I32.from_u32(M_color.Rgba.get_a(color)), weight), P.I32.div(denom, P.I32.from_u32(2))), denom)
      +layer_a = draw_shadow_rect.if_85(P.I32.is_gt(a_i32, P.I32.from_u32(255)), a_i32)
      _ = draw_rounded_rect_aa(canvas, P.I32.sub(x, off), P.I32.sub(y, off), P.I32.add(w, P.I32.mul(off, P.I32.from_u32(2))), P.I32.add(h, P.I32.mul(off, P.I32.from_u32(2))), P.I32.add(radius, off), M_color.Rgba.with_alpha(color, layer_a))
      +s = P.I32.sub(s, P.I32.from_u32(1))
      draw_shadow_rect.while_83(_fuel_83, P.I32.is_ge(s, P.I32.from_u32(1)), s, spread, steps, color, denom, canvas, x, y, w, h, radius)

def draw_shadow_rect.if_82(cond: Bool, +steps: P.I32, +spread: P.I32, +color: M_color.Rgba, +denom: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +s = steps
      draw_shadow_rect.while_83(U32.to_nat(65536), P.I32.is_ge(s, P.I32.from_u32(1)), s, spread, steps, color, denom, canvas, x, y, w, h, radius)

def draw_shadow_rect.if_81(cond: Bool, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32, +color: M_color.Rgba, +spread: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = draw_rounded_rect_aa(canvas, x, y, w, h, radius, color)
      Unit{}
    case False{}:
      +steps = min_i32(spread, P.I32.from_u32(8))
      +denom = P.I32.div(P.I32.mul(steps, P.I32.add(steps, P.I32.from_u32(1))), P.I32.from_u32(2))
      draw_shadow_rect.if_82((P.I32.is_le(steps, P.I32.from_u32(0)) || P.I32.is_le(denom, P.I32.from_u32(0))), steps, spread, color, denom, canvas, x, y, w, h, radius)

def draw_shadow_rect.if_80(cond: Bool, +spread: P.I32, +canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      draw_shadow_rect.if_81(P.I32.is_le(spread, P.I32.from_u32(0)), canvas, x, y, w, h, radius, color, spread)

def draw_shadow_rect(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32, +spread: P.I32, +color: M_color.Rgba) -> Unit:
  draw_shadow_rect.if_80(((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), spread, canvas, x, y, w, h, radius, color)

def collect_scanline_hits.while_exit_88(+i: P.U64, +n: P.U64, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +py: P.I32, +count: P.U64, hits: P.Buf) -> P.U64:
  count

def collect_scanline_hits.if_89(cond: Bool, +i: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(i, {P.U64{0, 1} : P.U64})
    case False{}:
      {P.U64{0, 0} : P.U64}

@unsafe def collect_scanline_hits.if_92(cond: Bool, +xs: List<&2, P.I32>, +i: P.U64, +j: P.U64, +py: P.I32, +y0: P.I32, +dy: P.I64, hits: P.Buf, +count: P.U64, +n: P.U64, +ys: List<&2, P.I32>, +_fuel_87: Nat) -> P.U64:
  match cond:
    case True{}:
      +x0 = P.I64.from_i32(P.List.get_i32(xs, P.U64.to_u32(i)))
      +x1 = P.I64.from_i32(P.List.get_i32(xs, P.U64.to_u32(j)))
      +ix = P.I64.add(x0, P.I64.div(P.I64.mul(P.I64.sub(P.I64.from_i32(py), P.I64.from_i32(y0)), P.I64.sub(x1, x0)), dy))
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      collect_scanline_hits.while_87(_fuel_87, ((P.U64.is_lt(i, n) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, xs)))) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, ys)))), i, n, xs, ys, py, count, hits)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      collect_scanline_hits.while_87(_fuel_87, ((P.U64.is_lt(i, n) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, xs)))) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, ys)))), i, n, xs, ys, py, count, hits)

@unsafe def collect_scanline_hits.if_91(cond: Bool, +y1: P.I32, +y0: P.I32, +count: P.U64, hits: P.Buf, +xs: List<&2, P.I32>, +i: P.U64, +j: P.U64, +py: P.I32, +n: P.U64, +ys: List<&2, P.I32>, +_fuel_87: Nat) -> P.U64:
  match cond:
    case True{}:
      +dy = P.I64.from_i32(P.I32.sub(y1, y0))
      collect_scanline_hits.if_92((P.I64.is_ne(dy, {P.I64{0, 0} : P.I64}) && P.U64.is_lt(count, P.U64{0, 0})), xs, i, j, py, y0, dy, hits, count, n, ys, _fuel_87)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      collect_scanline_hits.while_87(_fuel_87, ((P.U64.is_lt(i, n) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, xs)))) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, ys)))), i, n, xs, ys, py, count, hits)

@unsafe def collect_scanline_hits.if_90(cond: Bool, +ys: List<&2, P.I32>, +i: P.U64, +j: P.U64, +py: P.I32, +count: P.U64, hits: P.Buf, +xs: List<&2, P.I32>, +n: P.U64, +_fuel_87: Nat) -> P.U64:
  match cond:
    case True{}:
      +y0 = P.List.get_i32(ys, P.U64.to_u32(i))
      +y1 = P.List.get_i32(ys, P.U64.to_u32(j))
      collect_scanline_hits.if_91(((P.I32.is_le(y0, py) && P.I32.is_gt(y1, py)) || (P.I32.is_le(y1, py) && P.I32.is_gt(y0, py))), y1, y0, count, hits, xs, i, j, py, n, ys, _fuel_87)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      collect_scanline_hits.while_87(_fuel_87, ((P.U64.is_lt(i, n) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, xs)))) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, ys)))), i, n, xs, ys, py, count, hits)

@unsafe def collect_scanline_hits.while_87(_fuel_87: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +py: P.I32, +count: P.U64, hits: P.Buf) -> P.U64:
  match _fuel_87 _cond:
    case 0n _:
      collect_scanline_hits.while_exit_88(i, n, xs, ys, py, count, hits)
    case 1n+_ False{}:
      collect_scanline_hits.while_exit_88(i, n, xs, ys, py, count, hits)
    case 1n+_fuel_87 True{}:
      +j = collect_scanline_hits.if_89(P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), n), i)
      collect_scanline_hits.if_90((P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(P.I32, xs))) && P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(P.I32, ys)))), ys, i, j, py, count, hits, xs, n, _fuel_87)

def collect_scanline_hits(+xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +n: P.U64, +py: P.I32, hits: P.Buf) -> P.U64:
  +count = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  collect_scanline_hits.while_87(U32.to_nat(65536), ((P.U64.is_lt(i, n) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, xs)))) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, ys)))), i, n, xs, ys, py, count, hits)

def sort_hits.if_93(cond: Bool, hits: P.Buf, +count: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64{0, 0}
    case False{}:
      count

def sort_hits.while_exit_95(+i: P.U64, +lim: P.U64, hits: P.Buf) -> Unit:
  Unit{}

@unsafe def sort_hits.while_exit_97(+j: P.U64, hits: P.Buf, +key: U32, +i: P.U64, +lim: P.U64, +_fuel_94: Nat) -> Unit:
  +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
  sort_hits.while_94(_fuel_94, P.U64.is_lt(i, lim), i, lim, hits)

def sort_hits.while_96(_fuel_96: Nat, _cond: Bool, +j: P.U64, hits: P.Buf, +key: U32, +i: P.U64, +lim: P.U64, +_fuel_94: Nat) -> Unit:
  match _fuel_96 _cond:
    case 0n _:
      sort_hits.while_exit_97(j, hits, key, i, lim, _fuel_94)
    case 1n+_ False{}:
      sort_hits.while_exit_97(j, hits, key, i, lim, _fuel_94)
    case 1n+_fuel_96 True{}:
      +j = P.U64.sub(j, {P.U64{0, 1} : P.U64})
      sort_hits.while_96(_fuel_96, (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && U32.is_gt(0, key)), j, hits, key, i, lim, _fuel_94)

@unsafe def sort_hits.while_94(_fuel_94: Nat, _cond: Bool, +i: P.U64, +lim: P.U64, hits: P.Buf) -> Unit:
  match _fuel_94 _cond:
    case 0n _:
      sort_hits.while_exit_95(i, lim, hits)
    case 1n+_ False{}:
      sort_hits.while_exit_95(i, lim, hits)
    case 1n+_fuel_94 True{}:
      +key = 0
      +j = i
      sort_hits.while_96(U32.to_nat(65536), (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && U32.is_gt(0, key)), j, hits, key, i, lim, _fuel_94)

def sort_hits(hits: P.Buf, +count: P.U64) -> Unit:
  +lim = sort_hits.if_93(P.U64.is_gt(count, P.U64{0, 0}), hits, count)
  +i = {P.U64{0, 1} : P.U64}
  sort_hits.while_94(U32.to_nat(65536), P.U64.is_lt(i, lim), i, lim, hits)

def draw_polygon_scratch.if_98(cond: Bool, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(P.I32, xs))
    case False{}:
      P.U64.from_u32(P.List.len_u32(P.I32, ys))

def draw_polygon_scratch.while_exit_104(+py: P.I32, +y1: P.I32, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +n: P.U64, hits: P.Buf, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Bool:
  {True{} : Bool}

@unsafe def draw_polygon_scratch.while_exit_106(+k: P.U64, +hc: P.U64, hits: P.Buf, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +y1: P.I32, +_fuel_103: Nat, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +n: P.U64) -> Bool:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_polygon_scratch.while_103(_fuel_103, P.I32.is_lt(py, y1), py, y1, xs, ys, n, hits, canvas, color)

@unsafe def draw_polygon_scratch.while_exit_108(+px: P.I32, +sx1: P.I32, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +k: P.U64, +hc: P.U64, +_fuel_105: Nat, hits: P.Buf, +y1: P.I32, +_fuel_103: Nat, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +n: P.U64) -> Bool:
  +k = P.U64.add(k, {P.U64{0, 2} : P.U64})
  draw_polygon_scratch.while_105(_fuel_105, P.U64.is_lt(P.U64.add(k, {P.U64{0, 1} : P.U64}), hc), k, hc, hits, canvas, py, color, y1, _fuel_103, xs, ys, n)

def draw_polygon_scratch.while_107(_fuel_107: Nat, _cond: Bool, +px: P.I32, +sx1: P.I32, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +k: P.U64, +hc: P.U64, +_fuel_105: Nat, hits: P.Buf, +y1: P.I32, +_fuel_103: Nat, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +n: P.U64) -> Bool:
  match _fuel_107 _cond:
    case 0n _:
      draw_polygon_scratch.while_exit_108(px, sx1, canvas, py, color, k, hc, _fuel_105, hits, y1, _fuel_103, xs, ys, n)
    case 1n+_ False{}:
      draw_polygon_scratch.while_exit_108(px, sx1, canvas, py, color, k, hc, _fuel_105, hits, y1, _fuel_103, xs, ys, n)
    case 1n+_fuel_107 True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, color)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_polygon_scratch.while_107(_fuel_107, P.I32.is_lt(px, sx1), px, sx1, canvas, py, color, k, hc, _fuel_105, hits, y1, _fuel_103, xs, ys, n)

@unsafe def draw_polygon_scratch.while_105(_fuel_105: Nat, _cond: Bool, +k: P.U64, +hc: P.U64, hits: P.Buf, +canvas: M_canvas.Canvas, +py: P.I32, +color: M_color.Rgba, +y1: P.I32, +_fuel_103: Nat, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +n: P.U64) -> Bool:
  match _fuel_105 _cond:
    case 0n _:
      draw_polygon_scratch.while_exit_106(k, hc, hits, canvas, py, color, y1, _fuel_103, xs, ys, n)
    case 1n+_ False{}:
      draw_polygon_scratch.while_exit_106(k, hc, hits, canvas, py, color, y1, _fuel_103, xs, ys, n)
    case 1n+_fuel_105 True{}:
      +sx0 = clamp_axis(P.I64.from_u32(0), M_canvas.Canvas.get_width(canvas))
      +sx1 = clamp_axis(P.I64.from_u32(0), M_canvas.Canvas.get_width(canvas))
      +px = sx0
      draw_polygon_scratch.while_107(U32.to_nat(65536), P.I32.is_lt(px, sx1), px, sx1, canvas, py, color, k, hc, _fuel_105, hits, y1, _fuel_103, xs, ys, n)

@unsafe def draw_polygon_scratch.while_103(_fuel_103: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +n: P.U64, hits: P.Buf, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Bool:
  match _fuel_103 _cond:
    case 0n _:
      draw_polygon_scratch.while_exit_104(py, y1, xs, ys, n, hits, canvas, color)
    case 1n+_ False{}:
      draw_polygon_scratch.while_exit_104(py, y1, xs, ys, n, hits, canvas, color)
    case 1n+_fuel_103 True{}:
      +hc = collect_scanline_hits(xs, ys, n, py, hits)
      _ = sort_hits(hits, hc)
      +k = {P.U64{0, 0} : P.U64}
      draw_polygon_scratch.while_105(U32.to_nat(65536), P.U64.is_lt(P.U64.add(k, {P.U64{0, 1} : P.U64}), hc), k, hc, hits, canvas, py, color, y1, _fuel_103, xs, ys, n)

def draw_polygon_scratch.while_exit_102(+i: P.U64, +n: P.U64, +min_y: P.I32, +ys: List<&2, P.I32>, +max_y: P.I32, +canvas: M_canvas.Canvas, +xs: List<&2, P.I32>, hits: P.Buf, +color: M_color.Rgba) -> Bool:
  +y0 = clamp_axis(P.I64.from_i32(min_y), M_canvas.Canvas.get_height(canvas))
  +y1 = clamp_axis(P.I64.add(P.I64.from_i32(max_y), {P.I64{0, 1} : P.I64}), M_canvas.Canvas.get_height(canvas))
  +py = y0
  draw_polygon_scratch.while_103(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, xs, ys, n, hits, canvas, color)

def draw_polygon_scratch.while_101(_fuel_101: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +min_y: P.I32, +ys: List<&2, P.I32>, +max_y: P.I32, +canvas: M_canvas.Canvas, +xs: List<&2, P.I32>, hits: P.Buf, +color: M_color.Rgba) -> Bool:
  match _fuel_101 _cond:
    case 0n _:
      draw_polygon_scratch.while_exit_102(i, n, min_y, ys, max_y, canvas, xs, hits, color)
    case 1n+_ False{}:
      draw_polygon_scratch.while_exit_102(i, n, min_y, ys, max_y, canvas, xs, hits, color)
    case 1n+_fuel_101 True{}:
      +min_y = min_i32(min_y, P.List.get_i32(ys, P.U64.to_u32(i)))
      +max_y = max_i32(max_y, P.List.get_i32(ys, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_polygon_scratch.while_101(_fuel_101, P.U64.is_lt(i, n), i, n, min_y, ys, max_y, canvas, xs, hits, color)

def draw_polygon_scratch.if_100(cond: Bool, +ys: List<&2, P.I32>, +n: P.U64, +canvas: M_canvas.Canvas, +xs: List<&2, P.I32>, hits: P.Buf, +color: M_color.Rgba) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +min_y = P.List.get_i32(ys, {0 : U32})
      +max_y = P.List.get_i32(ys, {0 : U32})
      +i = {P.U64{0, 1} : P.U64}
      draw_polygon_scratch.while_101(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, min_y, ys, max_y, canvas, xs, hits, color)

def draw_polygon_scratch.if_99(cond: Bool, +n0: P.U64, +color: M_color.Rgba, +ys: List<&2, P.I32>, +canvas: M_canvas.Canvas, +xs: List<&2, P.I32>, hits: P.Buf) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +n = n0
      draw_polygon_scratch.if_100((P.U64.is_lt(n, {P.U64{0, 3} : P.U64}) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), ys, n, canvas, xs, hits, color)

def draw_polygon_scratch(+canvas: M_canvas.Canvas, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, hits: P.Buf, +color: M_color.Rgba) -> Bool:
  +n0 = draw_polygon_scratch.if_98(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, xs)), P.U64.from_u32(P.List.len_u32(P.I32, ys))), xs, ys)
  draw_polygon_scratch.if_99(P.U64.is_lt(P.U64{0, 0}, n0), n0, color, ys, canvas, xs, hits)

def draw_polygon(+canvas: M_canvas.Canvas, +xs: List<&2, P.I32>, +ys: List<&2, P.I32>, +color: M_color.Rgba) -> Unit:
  +hits = P.List.repeat(U32, {1024 : U32}, {0 : U32})
  +_ = draw_polygon_scratch(canvas, xs, ys, 0, color)
  Unit{}

def draw_star_scratch.while_exit_114(+i: P.U64, +n: P.U64, +angle_turns_q16: P.I64, +outer_r: P.I32, +inner_r: P.I32, +xs: U32, +cx: P.I32, +ys: U32, +cy: P.I32, +canvas: M_canvas.Canvas, +hits: U32, +color: M_color.Rgba) -> Bool:
  draw_polygon_scratch(canvas, xs, ys, hits, color)

def draw_star_scratch.if_115(cond: Bool, +outer_r: P.I32, +inner_r: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(outer_r)
    case False{}:
      P.I64.from_i32(inner_r)

def draw_star_scratch.while_113(_fuel_113: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +angle_turns_q16: P.I64, +outer_r: P.I32, +inner_r: P.I32, +xs: U32, +cx: P.I32, +ys: U32, +cy: P.I32, +canvas: M_canvas.Canvas, +hits: U32, +color: M_color.Rgba) -> Bool:
  match _fuel_113 _cond:
    case 0n _:
      draw_star_scratch.while_exit_114(i, n, angle_turns_q16, outer_r, inner_r, xs, cx, ys, cy, canvas, hits, color)
    case 1n+_ False{}:
      draw_star_scratch.while_exit_114(i, n, angle_turns_q16, outer_r, inner_r, xs, cx, ys, cy, canvas, hits, color)
    case 1n+_fuel_113 True{}:
      +angle = P.I64.add(P.I64.sub(angle_turns_q16, P.I64.div(C_remotion_animate_trig.TURN_Q16(), {P.I64{0, 4} : P.I64})), P.I64.div(P.I64.mul(P.I64.from_u64(i), C_remotion_animate_trig.TURN_Q16()), P.I64.from_u64(n)))
      +r = draw_star_scratch.if_115(P.U64.is_eq(P.U64.mod(i, {P.U64{0, 2} : P.U64}), {P.U64{0, 0} : P.U64}), outer_r, inner_r)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_star_scratch.while_113(_fuel_113, P.U64.is_lt(i, n), i, n, angle_turns_q16, outer_r, inner_r, xs, cx, ys, cy, canvas, hits, color)

def draw_star_scratch.unpack_112(tup: U32, +two_p: P.U64, +angle_turns_q16: P.I64, +outer_r: P.I32, +inner_r: P.I32, +xs: U32, +cx: P.I32, +cy: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Bool:
  match tup:
    case (ys, hits):
      +n = two_p
      +i = {P.U64{0, 0} : P.U64}
      draw_star_scratch.while_113(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, angle_turns_q16, outer_r, inner_r, xs, cx, ys, cy, canvas, hits, color)

def draw_star_scratch.unpack_111(tup: U32, +two_p: P.U64, +angle_turns_q16: P.I64, +outer_r: P.I32, +inner_r: P.I32, +cx: P.I32, +cy: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Bool:
  match tup:
    case (xs, rest):
      draw_star_scratch.unpack_112(U32.split_at_mut(rest, two_p), two_p, angle_turns_q16, outer_r, inner_r, xs, cx, cy, canvas, color)

def draw_star_scratch.if_110(cond: Bool, buf: P.Buf, +two_p: P.U64, +angle_turns_q16: P.I64, +outer_r: P.I32, +inner_r: P.I32, +cx: P.I32, +cy: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_star_scratch.unpack_111(P.Buf.split_at_mut(buf, two_p), two_p, angle_turns_q16, outer_r, inner_r, cx, cy, canvas, color)

def draw_star_scratch.if_109(cond: Bool, +points: U32, buf: P.Buf, +angle_turns_q16: P.I64, +outer_r: P.I32, +inner_r: P.I32, +cx: P.I32, +cy: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +two_p = P.U64.mul(P.U64.from_u32(points), {P.U64{0, 2} : P.U64})
      draw_star_scratch.if_110(P.U64.is_lt(P.U64{0, 0}, P.U64.mul(two_p, {P.U64{0, 3} : P.U64})), buf, two_p, angle_turns_q16, outer_r, inner_r, cx, cy, canvas, color)

def draw_star_scratch(+canvas: M_canvas.Canvas, +cx: P.I32, +cy: P.I32, +outer_r: P.I32, +inner_r: P.I32, +points: U32, +angle_turns_q16: P.I64, +color: M_color.Rgba, buf: P.Buf) -> Bool:
  draw_star_scratch.if_109(((U32.is_lt(points, {3 : U32}) || P.I32.is_le(outer_r, P.I32.from_u32(0))) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), points, buf, angle_turns_q16, outer_r, inner_r, cx, cy, canvas, color)

def draw_star(+canvas: M_canvas.Canvas, +cx: P.I32, +cy: P.I32, +outer_r: P.I32, +inner_r: P.I32, +points: U32, +angle_turns_q16: P.I64, +color: M_color.Rgba) -> Unit:
  +buf = P.List.repeat(U32, {3072 : U32}, {0 : U32})
  +_ = draw_star_scratch(canvas, cx, cy, outer_r, inner_r, points, angle_turns_q16, color, 0)
  Unit{}

def draw_transformed_rect.unpack_120(tup: P.Tup2<P.I32, P.I32>, +x0: P.I32, +x1: P.I32, +x2: P.I32, +y0: P.I32, +y1: P.I32, +y2: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match tup:
    case P.Tup2{+x3, +y3}:
      +xs = Con{x0, Con{x1, Con{x2, Con{x3, {Nil{} : List<&2, P.I32>}}}}}
      +ys = Con{y0, Con{y1, Con{y2, Con{y3, {Nil{} : List<&2, P.I32>}}}}}
      draw_polygon(canvas, 0, 0, color)

def draw_transformed_rect.unpack_119(tup: P.Tup2<P.I32, P.I32>, +xform: C_remotion_animate_trig.Transform2D, +x: P.I32, +y: P.I32, +h: P.I32, +x0: P.I32, +x1: P.I32, +y0: P.I32, +y1: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match tup:
    case P.Tup2{+x2, +y2}:
      draw_transformed_rect.unpack_120(C_remotion_animate_trig.Transform2D.apply_i32(xform, x, P.I32.add(y, h)), x0, x1, x2, y0, y1, y2, canvas, color)

def draw_transformed_rect.unpack_118(tup: P.Tup2<P.I32, P.I32>, +xform: C_remotion_animate_trig.Transform2D, +x: P.I32, +w: P.I32, +y: P.I32, +h: P.I32, +x0: P.I32, +y0: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match tup:
    case P.Tup2{+x1, +y1}:
      draw_transformed_rect.unpack_119(C_remotion_animate_trig.Transform2D.apply_i32(xform, P.I32.add(x, w), P.I32.add(y, h)), xform, x, y, h, x0, x1, y0, y1, canvas, color)

def draw_transformed_rect.unpack_117(tup: P.Tup2<P.I32, P.I32>, +xform: C_remotion_animate_trig.Transform2D, +x: P.I32, +w: P.I32, +y: P.I32, +h: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match tup:
    case P.Tup2{+x0, +y0}:
      draw_transformed_rect.unpack_118(C_remotion_animate_trig.Transform2D.apply_i32(xform, P.I32.add(x, w), y), xform, x, w, y, h, x0, y0, canvas, color)

def draw_transformed_rect.if_116(cond: Bool, +xform: C_remotion_animate_trig.Transform2D, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +canvas: M_canvas.Canvas, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      draw_transformed_rect.unpack_117(C_remotion_animate_trig.Transform2D.apply_i32(xform, x, y), xform, x, w, y, h, canvas, color)

def draw_transformed_rect(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +xform: C_remotion_animate_trig.Transform2D, +color: M_color.Rgba) -> Unit:
  draw_transformed_rect.if_116(((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), xform, x, y, w, h, canvas, color)
