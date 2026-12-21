import Base
import ../../rt/prim.bend as P
import ./color.bend as M_color
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_core/layout.bend as C_remotion_core_layout

type Canvas is Data:
  Canvas{width: U32, height: U32, clip: C_remotion_core_layout.Rect, pixels: List<&2, U32>}

def Canvas.get_width(s: Canvas) -> U32:
  match s:
    case Canvas{width, _, _, _}:
      width

def Canvas.get_height(s: Canvas) -> U32:
  match s:
    case Canvas{_, height, _, _}:
      height

def Canvas.get_clip(s: Canvas) -> C_remotion_core_layout.Rect:
  match s:
    case Canvas{_, _, clip, _}:
      clip

def Canvas.get_pixels(s: Canvas) -> List<&2, U32>:
  match s:
    case Canvas{_, _, _, pixels}:
      pixels

def clamp_coord.if_2(cond: Bool, +lim: P.I64, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I64.to_i32(lim)
    case False{}:
      P.I64.to_i32(v)

def clamp_coord.if_1(cond: Bool, +v: P.I64, +lim: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      clamp_coord.if_2(P.I64.is_gt(v, lim), lim, v)

def clamp_coord(+v: P.I64, +limit: U32) -> P.I32:
  +lim = P.I64.from_u32(limit)
  clamp_coord.if_1(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v, lim)

def Canvas.new(+width: U32, +height: U32, +pixels: List<&2, U32>) -> Canvas:
  +clip = C_remotion_core_layout.Rect.new(P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(width), P.I32.from_u32(height))
  {Canvas{width, height, clip, pixels} : Canvas}

def Canvas.set_clip(+self: Canvas, +clip: C_remotion_core_layout.Rect) -> Unit:
  +full = C_remotion_core_layout.Rect.new(P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(Canvas.get_width(self)), P.I32.from_u32(Canvas.get_height(self)))
  Unit{}

def Canvas.clear_clip(+self: Canvas) -> Unit:
  Unit{}

def Canvas.in_clip(+self: Canvas, +x: P.I32, +y: P.I32) -> Bool:
  (((P.I32.is_ge(x, C_remotion_core_layout.Rect.get_x(Canvas.get_clip(self))) && P.I32.is_ge(y, C_remotion_core_layout.Rect.get_y(Canvas.get_clip(self)))) && P.I32.is_lt(x, C_remotion_core_layout.Rect.right(Canvas.get_clip(self)))) && P.I32.is_lt(y, C_remotion_core_layout.Rect.bottom(Canvas.get_clip(self))))

def Canvas.clear.while_exit_4(+i: P.U64, +total: P.U64, +idx: P.U64, +len: P.U64, +self: Canvas, +color: M_color.Rgba) -> Unit:
  Unit{}

def Canvas.clear.while_3(_fuel_3: Nat, _cond: Bool, +i: P.U64, +total: P.U64, +idx: P.U64, +len: P.U64, +self: Canvas, +color: M_color.Rgba) -> Unit:
  match _fuel_3 _cond:
    case 0n _:
      Canvas.clear.while_exit_4(i, total, idx, len, self, color)
    case 1n+_ False{}:
      Canvas.clear.while_exit_4(i, total, idx, len, self, color)
    case 1n+_fuel_3 True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      Canvas.clear.while_3(_fuel_3, (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, self, color)

def Canvas.clear(+self: Canvas, +color: M_color.Rgba) -> Unit:
  +total = P.U64.mul(P.U64.from_u32(Canvas.get_width(self)), P.U64.from_u32(Canvas.get_height(self)))
  +len = P.U64.from_u32(P.List.len_u32(U32, Canvas.get_pixels(self)))
  +i = {P.U64{0, 0} : P.U64}
  +idx = {P.U64{0, 0} : P.U64}
  Canvas.clear.while_3(U32.to_nat(65536), (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, self, color)

def Canvas.set_pixel.if_7(cond: Bool, +self: Canvas, +idx: P.U64, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      Unit{}

def Canvas.set_pixel.if_6(cond: Bool, +uy: U32, +self: Canvas, +ux: U32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32(uy), P.U64.from_u32(Canvas.get_width(self))), P.U64.from_u32(ux)), {P.U64{0, 3} : P.U64})
      Canvas.set_pixel.if_7(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, Canvas.get_pixels(self)))), self, idx, color)

def Canvas.set_pixel.if_5(cond: Bool, +x: P.I32, +y: P.I32, +self: Canvas, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +ux = P.I32.to_u32(x)
      +uy = P.I32.to_u32(y)
      Canvas.set_pixel.if_6((U32.is_ge(ux, Canvas.get_width(self)) || U32.is_ge(uy, Canvas.get_height(self))), uy, self, ux, color)

def Canvas.set_pixel(+self: Canvas, +x: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  Canvas.set_pixel.if_5(((Bool.not(Canvas.in_clip(self, x, y)) || P.I32.is_lt(x, P.I32.from_u32(0))) || P.I32.is_lt(y, P.I32.from_u32(0))), x, y, self, color)

def Canvas.blend_pixel.if_12(cond: Bool, +self: Canvas, +idx: P.U64, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      Unit{}

def Canvas.blend_pixel.if_11(cond: Bool, +uy: U32, +self: Canvas, +ux: U32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32(uy), P.U64.from_u32(Canvas.get_width(self))), P.U64.from_u32(ux)), {P.U64{0, 3} : P.U64})
      Canvas.blend_pixel.if_12(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, Canvas.get_pixels(self)))), self, idx, color)

def Canvas.blend_pixel.if_10(cond: Bool, +x: P.I32, +y: P.I32, +self: Canvas, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +ux = P.I32.to_u32(x)
      +uy = P.I32.to_u32(y)
      Canvas.blend_pixel.if_11((U32.is_ge(ux, Canvas.get_width(self)) || U32.is_ge(uy, Canvas.get_height(self))), uy, self, ux, color)

def Canvas.blend_pixel.if_9(cond: Bool, +self: Canvas, +x: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      _ = Canvas.set_pixel(self, x, y, color)
      Unit{}
    case False{}:
      Canvas.blend_pixel.if_10(((Bool.not(Canvas.in_clip(self, x, y)) || P.I32.is_lt(x, P.I32.from_u32(0))) || P.I32.is_lt(y, P.I32.from_u32(0))), x, y, self, color)

def Canvas.blend_pixel.if_8(cond: Bool, +color: M_color.Rgba, +self: Canvas, +x: P.I32, +y: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      Canvas.blend_pixel.if_9(U32.is_eq(M_color.Rgba.get_a(color), {255 : U32}), self, x, y, color)

def Canvas.blend_pixel(+self: Canvas, +x: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  Canvas.blend_pixel.if_8(U32.is_eq(M_color.Rgba.get_a(color), {0 : U32}), color, self, x, y)

def Canvas.blend_pixel_mode.if_15(cond: Bool, +self: Canvas, +idx: P.U64, +color: M_color.Rgba, +mode: M_color.BlendMode) -> Unit:
  match cond:
    case True{}:
      +dst = M_color.Rgba.rgb(P.List.get_u32(Canvas.get_pixels(self), P.U64.to_u32(idx)), P.List.get_u32(Canvas.get_pixels(self), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(Canvas.get_pixels(self), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))))
      +out = M_color.blend_mode(dst, color, mode)
      Unit{}
    case False{}:
      Unit{}

def Canvas.blend_pixel_mode.if_14(cond: Bool, +uy: U32, +self: Canvas, +ux: U32, +color: M_color.Rgba, +mode: M_color.BlendMode) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32(uy), P.U64.from_u32(Canvas.get_width(self))), P.U64.from_u32(ux)), {P.U64{0, 3} : P.U64})
      Canvas.blend_pixel_mode.if_15(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, Canvas.get_pixels(self)))), self, idx, color, mode)

def Canvas.blend_pixel_mode.if_13(cond: Bool, +x: P.I32, +y: P.I32, +self: Canvas, +color: M_color.Rgba, +mode: M_color.BlendMode) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +ux = P.I32.to_u32(x)
      +uy = P.I32.to_u32(y)
      Canvas.blend_pixel_mode.if_14((U32.is_ge(ux, Canvas.get_width(self)) || U32.is_ge(uy, Canvas.get_height(self))), uy, self, ux, color, mode)

def Canvas.blend_pixel_mode(+self: Canvas, +x: P.I32, +y: P.I32, +color: M_color.Rgba, +mode: M_color.BlendMode) -> Unit:
  Canvas.blend_pixel_mode.if_13((((U32.is_eq(M_color.Rgba.get_a(color), {0 : U32}) || Bool.not(Canvas.in_clip(self, x, y))) || P.I32.is_lt(x, P.I32.from_u32(0))) || P.I32.is_lt(y, P.I32.from_u32(0))), x, y, self, color, mode)

def Canvas.blit_rgb24.while_exit_18(+sy: U32, +src_h: U32, +dst_y: P.I32, +clip_top: P.I32, +clip_bot: P.I32, +src_w: U32, +slen: P.U64, +src: List<&2, U32>, +alpha: U32, +self: Canvas, +dst_x: P.I32) -> Unit:
  Unit{}

@unsafe def Canvas.blit_rgb24.while_exit_21(+sx: U32, +src_w: U32, +row_base: P.U64, +slen: P.U64, +src: List<&2, U32>, +alpha: U32, +self: Canvas, +dst_x: P.I32, +dy: P.I32, +sy: U32, +src_h: U32, +_fuel_17: Nat, +dst_y: P.I32, +clip_top: P.I32, +clip_bot: P.I32) -> Unit:
  +sy = (sy + {1 : U32} : U32)
  Canvas.blit_rgb24.while_17(_fuel_17, U32.is_lt(sy, src_h), sy, src_h, dst_y, clip_top, clip_bot, src_w, slen, src, alpha, self, dst_x)

@unsafe def Canvas.blit_rgb24.if_22(cond: Bool, +src: List<&2, U32>, +sidx: P.U64, +alpha: U32, +self: Canvas, +dst_x: P.I32, +sx: U32, +dy: P.I32, +src_w: U32, +_fuel_20: Nat, +row_base: P.U64, +slen: P.U64, +sy: U32, +src_h: U32, +_fuel_17: Nat, +dst_y: P.I32, +clip_top: P.I32, +clip_bot: P.I32) -> Unit:
  match cond:
    case True{}:
      +c = M_color.Rgba.rgba(P.List.get_u32(src, P.U64.to_u32(sidx)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(sidx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(sidx, {P.U64{0, 2} : P.U64}))), alpha)
      _ = Canvas.blend_pixel(self, P.I32.add(dst_x, P.I32.from_u32(sx)), dy, c)
      +sx = (sx + {1 : U32} : U32)
      Canvas.blit_rgb24.while_20(_fuel_20, U32.is_lt(sx, src_w), sx, src_w, row_base, slen, src, alpha, self, dst_x, dy, sy, src_h, _fuel_17, dst_y, clip_top, clip_bot)
    case False{}:
      +sx = (sx + {1 : U32} : U32)
      Canvas.blit_rgb24.while_20(_fuel_20, U32.is_lt(sx, src_w), sx, src_w, row_base, slen, src, alpha, self, dst_x, dy, sy, src_h, _fuel_17, dst_y, clip_top, clip_bot)

@unsafe def Canvas.blit_rgb24.while_20(_fuel_20: Nat, _cond: Bool, +sx: U32, +src_w: U32, +row_base: P.U64, +slen: P.U64, +src: List<&2, U32>, +alpha: U32, +self: Canvas, +dst_x: P.I32, +dy: P.I32, +sy: U32, +src_h: U32, +_fuel_17: Nat, +dst_y: P.I32, +clip_top: P.I32, +clip_bot: P.I32) -> Unit:
  match _fuel_20 _cond:
    case 0n _:
      Canvas.blit_rgb24.while_exit_21(sx, src_w, row_base, slen, src, alpha, self, dst_x, dy, sy, src_h, _fuel_17, dst_y, clip_top, clip_bot)
    case 1n+_ False{}:
      Canvas.blit_rgb24.while_exit_21(sx, src_w, row_base, slen, src, alpha, self, dst_x, dy, sy, src_h, _fuel_17, dst_y, clip_top, clip_bot)
    case 1n+_fuel_20 True{}:
      +sidx = P.U64.add(row_base, P.U64.mul(P.U64.from_u32(sx), {P.U64{0, 3} : P.U64}))
      Canvas.blit_rgb24.if_22(P.U64.is_lt(P.U64.add(sidx, {P.U64{0, 2} : P.U64}), slen), src, sidx, alpha, self, dst_x, sx, dy, src_w, _fuel_20, row_base, slen, sy, src_h, _fuel_17, dst_y, clip_top, clip_bot)

@unsafe def Canvas.blit_rgb24.if_19(cond: Bool, +sy: U32, +src_w: U32, +slen: P.U64, +src: List<&2, U32>, +alpha: U32, +self: Canvas, +dst_x: P.I32, +dy: P.I32, +src_h: U32, +_fuel_17: Nat, +dst_y: P.I32, +clip_top: P.I32, +clip_bot: P.I32) -> Unit:
  match cond:
    case True{}:
      +row_base = P.U64.mul(P.U64.mul(P.U64.from_u32(sy), P.U64.from_u32(src_w)), {P.U64{0, 3} : P.U64})
      +sx = {0 : U32}
      Canvas.blit_rgb24.while_20(U32.to_nat(65536), U32.is_lt(sx, src_w), sx, src_w, row_base, slen, src, alpha, self, dst_x, dy, sy, src_h, _fuel_17, dst_y, clip_top, clip_bot)
    case False{}:
      +sy = (sy + {1 : U32} : U32)
      Canvas.blit_rgb24.while_17(_fuel_17, U32.is_lt(sy, src_h), sy, src_h, dst_y, clip_top, clip_bot, src_w, slen, src, alpha, self, dst_x)

@unsafe def Canvas.blit_rgb24.while_17(_fuel_17: Nat, _cond: Bool, +sy: U32, +src_h: U32, +dst_y: P.I32, +clip_top: P.I32, +clip_bot: P.I32, +src_w: U32, +slen: P.U64, +src: List<&2, U32>, +alpha: U32, +self: Canvas, +dst_x: P.I32) -> Unit:
  match _fuel_17 _cond:
    case 0n _:
      Canvas.blit_rgb24.while_exit_18(sy, src_h, dst_y, clip_top, clip_bot, src_w, slen, src, alpha, self, dst_x)
    case 1n+_ False{}:
      Canvas.blit_rgb24.while_exit_18(sy, src_h, dst_y, clip_top, clip_bot, src_w, slen, src, alpha, self, dst_x)
    case 1n+_fuel_17 True{}:
      +dy = P.I32.add(dst_y, P.I32.from_u32(sy))
      Canvas.blit_rgb24.if_19((P.I32.is_ge(dy, clip_top) && P.I32.is_lt(dy, clip_bot)), sy, src_w, slen, src, alpha, self, dst_x, dy, src_h, _fuel_17, dst_y, clip_top, clip_bot)

def Canvas.blit_rgb24.if_16(cond: Bool, +src: List<&2, U32>, +self: Canvas, +src_h: U32, +dst_y: P.I32, +src_w: U32, +alpha: U32, +dst_x: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +slen = P.U64.from_u32(P.List.len_u32(U32, src))
      +clip_top = C_remotion_core_layout.Rect.get_y(Canvas.get_clip(self))
      +clip_bot = C_remotion_core_layout.Rect.bottom(Canvas.get_clip(self))
      +sy = {0 : U32}
      Canvas.blit_rgb24.while_17(U32.to_nat(65536), U32.is_lt(sy, src_h), sy, src_h, dst_y, clip_top, clip_bot, src_w, slen, src, alpha, self, dst_x)

def Canvas.blit_rgb24(+self: Canvas, +src: List<&2, U32>, +src_w: U32, +src_h: U32, +dst_x: P.I32, +dst_y: P.I32, +alpha: U32) -> Unit:
  Canvas.blit_rgb24.if_16(((U32.is_eq(alpha, {0 : U32}) || U32.is_eq(src_w, {0 : U32})) || U32.is_eq(src_h, {0 : U32})), src, self, src_h, dst_y, src_w, alpha, dst_x)

def Canvas.get_pixel.if_24(cond: Bool, +self: Canvas, +idx: P.U64) -> M_color.Rgba:
  match cond:
    case True{}:
      M_color.Rgba.rgb(P.List.get_u32(Canvas.get_pixels(self), P.U64.to_u32(idx)), P.List.get_u32(Canvas.get_pixels(self), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(Canvas.get_pixels(self), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))))
    case False{}:
      M_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {0 : U32})

def Canvas.get_pixel.if_23(cond: Bool, +y: U32, +self: Canvas, +x: U32) -> M_color.Rgba:
  match cond:
    case True{}:
      M_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {0 : U32})
    case False{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32(y), P.U64.from_u32(Canvas.get_width(self))), P.U64.from_u32(x)), {P.U64{0, 3} : P.U64})
      Canvas.get_pixel.if_24(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, Canvas.get_pixels(self)))), self, idx)

def Canvas.get_pixel(+self: Canvas, +x: U32, +y: U32) -> M_color.Rgba:
  Canvas.get_pixel.if_23((U32.is_ge(x, Canvas.get_width(self)) || U32.is_ge(y, Canvas.get_height(self))), y, self, x)

def Canvas.fill_linear_gradient_v.while_exit_26(+y: U32, +self: Canvas, +top: M_color.Rgba, +bottom: M_color.Rgba, +len: P.U64) -> Unit:
  Unit{}

def Canvas.fill_linear_gradient_v.if_27(cond: Bool, +y: U32, +self: Canvas) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(P.I64.from_u32(y), C_remotion_animate_fixed.SCALE()), P.I64.from_u32((Canvas.get_height(self) - {1 : U32} : U32)))

@unsafe def Canvas.fill_linear_gradient_v.while_exit_29(+x: U32, +self: Canvas, +row_base: P.U64, +len: P.U64, +c: M_color.Rgba, +y: U32, +_fuel_25: Nat, +top: M_color.Rgba, +bottom: M_color.Rgba) -> Unit:
  +y = (y + {1 : U32} : U32)
  Canvas.fill_linear_gradient_v.while_25(_fuel_25, U32.is_lt(y, Canvas.get_height(self)), y, self, top, bottom, len)

@unsafe def Canvas.fill_linear_gradient_v.if_30(cond: Bool, +self: Canvas, +idx: P.U64, +c: M_color.Rgba, +x: U32, +_fuel_28: Nat, +row_base: P.U64, +len: P.U64, +y: U32, +_fuel_25: Nat, +top: M_color.Rgba, +bottom: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      +x = (x + {1 : U32} : U32)
      Canvas.fill_linear_gradient_v.while_28(_fuel_28, U32.is_lt(x, Canvas.get_width(self)), x, self, row_base, len, c, y, _fuel_25, top, bottom)
    case False{}:
      +x = (x + {1 : U32} : U32)
      Canvas.fill_linear_gradient_v.while_28(_fuel_28, U32.is_lt(x, Canvas.get_width(self)), x, self, row_base, len, c, y, _fuel_25, top, bottom)

@unsafe def Canvas.fill_linear_gradient_v.while_28(_fuel_28: Nat, _cond: Bool, +x: U32, +self: Canvas, +row_base: P.U64, +len: P.U64, +c: M_color.Rgba, +y: U32, +_fuel_25: Nat, +top: M_color.Rgba, +bottom: M_color.Rgba) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      Canvas.fill_linear_gradient_v.while_exit_29(x, self, row_base, len, c, y, _fuel_25, top, bottom)
    case 1n+_ False{}:
      Canvas.fill_linear_gradient_v.while_exit_29(x, self, row_base, len, c, y, _fuel_25, top, bottom)
    case 1n+_fuel_28 True{}:
      +idx = P.U64.add(row_base, P.U64.mul(P.U64.from_u32(x), {P.U64{0, 3} : P.U64}))
      Canvas.fill_linear_gradient_v.if_30(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len), self, idx, c, x, _fuel_28, row_base, len, y, _fuel_25, top, bottom)

@unsafe def Canvas.fill_linear_gradient_v.while_25(_fuel_25: Nat, _cond: Bool, +y: U32, +self: Canvas, +top: M_color.Rgba, +bottom: M_color.Rgba, +len: P.U64) -> Unit:
  match _fuel_25 _cond:
    case 0n _:
      Canvas.fill_linear_gradient_v.while_exit_26(y, self, top, bottom, len)
    case 1n+_ False{}:
      Canvas.fill_linear_gradient_v.while_exit_26(y, self, top, bottom, len)
    case 1n+_fuel_25 True{}:
      +t = Canvas.fill_linear_gradient_v.if_27(U32.is_le(Canvas.get_height(self), {1 : U32}), y, self)
      +c = M_color.lerp_color(top, bottom, t)
      +row_base = P.U64.mul(P.U64.mul(P.U64.from_u32(y), P.U64.from_u32(Canvas.get_width(self))), {P.U64{0, 3} : P.U64})
      +x = {0 : U32}
      Canvas.fill_linear_gradient_v.while_28(U32.to_nat(65536), U32.is_lt(x, Canvas.get_width(self)), x, self, row_base, len, c, y, _fuel_25, top, bottom)

def Canvas.fill_linear_gradient_v(+self: Canvas, +top: M_color.Rgba, +bottom: M_color.Rgba) -> Unit:
  +len = P.U64.from_u32(P.List.len_u32(U32, Canvas.get_pixels(self)))
  +y = {0 : U32}
  Canvas.fill_linear_gradient_v.while_25(U32.to_nat(65536), U32.is_lt(y, Canvas.get_height(self)), y, self, top, bottom, len)

def Canvas.fill_linear_gradient_h.while_exit_32(+x: U32, +self: Canvas, +left: M_color.Rgba, +right: M_color.Rgba, +stride: P.U64, +len: P.U64) -> Unit:
  Unit{}

def Canvas.fill_linear_gradient_h.if_33(cond: Bool, +x: U32, +self: Canvas) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(P.I64.from_u32(x), C_remotion_animate_fixed.SCALE()), P.I64.from_u32((Canvas.get_width(self) - {1 : U32} : U32)))

@unsafe def Canvas.fill_linear_gradient_h.while_exit_35(+y: U32, +self: Canvas, +stride: P.U64, +x: U32, +len: P.U64, +c: M_color.Rgba, +_fuel_31: Nat, +left: M_color.Rgba, +right: M_color.Rgba) -> Unit:
  +x = (x + {1 : U32} : U32)
  Canvas.fill_linear_gradient_h.while_31(_fuel_31, U32.is_lt(x, Canvas.get_width(self)), x, self, left, right, stride, len)

@unsafe def Canvas.fill_linear_gradient_h.if_36(cond: Bool, +self: Canvas, +idx: P.U64, +c: M_color.Rgba, +y: U32, +_fuel_34: Nat, +stride: P.U64, +x: U32, +len: P.U64, +_fuel_31: Nat, +left: M_color.Rgba, +right: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      +y = (y + {1 : U32} : U32)
      Canvas.fill_linear_gradient_h.while_34(_fuel_34, U32.is_lt(y, Canvas.get_height(self)), y, self, stride, x, len, c, _fuel_31, left, right)
    case False{}:
      +y = (y + {1 : U32} : U32)
      Canvas.fill_linear_gradient_h.while_34(_fuel_34, U32.is_lt(y, Canvas.get_height(self)), y, self, stride, x, len, c, _fuel_31, left, right)

@unsafe def Canvas.fill_linear_gradient_h.while_34(_fuel_34: Nat, _cond: Bool, +y: U32, +self: Canvas, +stride: P.U64, +x: U32, +len: P.U64, +c: M_color.Rgba, +_fuel_31: Nat, +left: M_color.Rgba, +right: M_color.Rgba) -> Unit:
  match _fuel_34 _cond:
    case 0n _:
      Canvas.fill_linear_gradient_h.while_exit_35(y, self, stride, x, len, c, _fuel_31, left, right)
    case 1n+_ False{}:
      Canvas.fill_linear_gradient_h.while_exit_35(y, self, stride, x, len, c, _fuel_31, left, right)
    case 1n+_fuel_34 True{}:
      +idx = P.U64.add(P.U64.mul(P.U64.from_u32(y), stride), P.U64.mul(P.U64.from_u32(x), {P.U64{0, 3} : P.U64}))
      Canvas.fill_linear_gradient_h.if_36(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len), self, idx, c, y, _fuel_34, stride, x, len, _fuel_31, left, right)

@unsafe def Canvas.fill_linear_gradient_h.while_31(_fuel_31: Nat, _cond: Bool, +x: U32, +self: Canvas, +left: M_color.Rgba, +right: M_color.Rgba, +stride: P.U64, +len: P.U64) -> Unit:
  match _fuel_31 _cond:
    case 0n _:
      Canvas.fill_linear_gradient_h.while_exit_32(x, self, left, right, stride, len)
    case 1n+_ False{}:
      Canvas.fill_linear_gradient_h.while_exit_32(x, self, left, right, stride, len)
    case 1n+_fuel_31 True{}:
      +t = Canvas.fill_linear_gradient_h.if_33(U32.is_le(Canvas.get_width(self), {1 : U32}), x, self)
      +c = M_color.lerp_color(left, right, t)
      +y = {0 : U32}
      Canvas.fill_linear_gradient_h.while_34(U32.to_nat(65536), U32.is_lt(y, Canvas.get_height(self)), y, self, stride, x, len, c, _fuel_31, left, right)

def Canvas.fill_linear_gradient_h(+self: Canvas, +left: M_color.Rgba, +right: M_color.Rgba) -> Unit:
  +len = P.U64.from_u32(P.List.len_u32(U32, Canvas.get_pixels(self)))
  +stride = P.U64.mul(P.U64.from_u32(Canvas.get_width(self)), {P.U64{0, 3} : P.U64})
  +x = {0 : U32}
  Canvas.fill_linear_gradient_h.while_31(U32.to_nat(65536), U32.is_lt(x, Canvas.get_width(self)), x, self, left, right, stride, len)

def Canvas.fill_radial_glow.while_exit_39(+py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +r2: P.I64, +inner: M_color.Rgba, +self: Canvas) -> Unit:
  Unit{}

@unsafe def Canvas.fill_radial_glow.while_exit_41(+px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.I64, +r2: P.I64, +inner: M_color.Rgba, +self: Canvas, +py: P.I32, +y1: P.I32, +_fuel_38: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  Canvas.fill_radial_glow.while_38(_fuel_38, P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, r2, inner, self)

@unsafe def Canvas.fill_radial_glow.if_43(cond: Bool, +self: Canvas, +px: P.I32, +py: P.I32, +inner: M_color.Rgba, +a: U32, +x1: P.I32, +_fuel_40: Nat, +cx: P.I32, +dy2: P.I64, +r2: P.I64, +y1: P.I32, +_fuel_38: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = Canvas.blend_pixel(self, px, py, M_color.Rgba.with_alpha(inner, a))
      +px = P.I32.add(px, P.I32.from_u32(1))
      Canvas.fill_radial_glow.while_40(_fuel_40, P.I32.is_lt(px, x1), px, x1, cx, dy2, r2, inner, self, py, y1, _fuel_38, cy, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      Canvas.fill_radial_glow.while_40(_fuel_40, P.I32.is_lt(px, x1), px, x1, cx, dy2, r2, inner, self, py, y1, _fuel_38, cy, x0)

@unsafe def Canvas.fill_radial_glow.if_42(cond: Bool, +inner: M_color.Rgba, +r2: P.I64, +dist2: P.I64, +self: Canvas, +px: P.I32, +py: P.I32, +x1: P.I32, +_fuel_40: Nat, +cx: P.I32, +dy2: P.I64, +y1: P.I32, +_fuel_38: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      +a = P.I64.to_u32(P.I64.div(P.I64.mul(P.I64.from_u32(M_color.Rgba.get_a(inner)), P.I64.sub(r2, dist2)), r2))
      Canvas.fill_radial_glow.if_43(U32.is_gt(a, {0 : U32}), self, px, py, inner, a, x1, _fuel_40, cx, dy2, r2, y1, _fuel_38, cy, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      Canvas.fill_radial_glow.while_40(_fuel_40, P.I32.is_lt(px, x1), px, x1, cx, dy2, r2, inner, self, py, y1, _fuel_38, cy, x0)

@unsafe def Canvas.fill_radial_glow.while_40(_fuel_40: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.I64, +r2: P.I64, +inner: M_color.Rgba, +self: Canvas, +py: P.I32, +y1: P.I32, +_fuel_38: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match _fuel_40 _cond:
    case 0n _:
      Canvas.fill_radial_glow.while_exit_41(px, x1, cx, dy2, r2, inner, self, py, y1, _fuel_38, cy, x0)
    case 1n+_ False{}:
      Canvas.fill_radial_glow.while_exit_41(px, x1, cx, dy2, r2, inner, self, py, y1, _fuel_38, cy, x0)
    case 1n+_fuel_40 True{}:
      +dx = P.I64.from_i32(P.I32.sub(px, cx))
      +dist2 = P.I64.add(P.I64.mul(dx, dx), dy2)
      Canvas.fill_radial_glow.if_42(P.I64.is_lt(dist2, r2), inner, r2, dist2, self, px, py, x1, _fuel_40, cx, dy2, y1, _fuel_38, cy, x0)

@unsafe def Canvas.fill_radial_glow.while_38(_fuel_38: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +r2: P.I64, +inner: M_color.Rgba, +self: Canvas) -> Unit:
  match _fuel_38 _cond:
    case 0n _:
      Canvas.fill_radial_glow.while_exit_39(py, y1, cy, x0, x1, cx, r2, inner, self)
    case 1n+_ False{}:
      Canvas.fill_radial_glow.while_exit_39(py, y1, cy, x0, x1, cx, r2, inner, self)
    case 1n+_fuel_38 True{}:
      +dy = P.I64.from_i32(P.I32.sub(py, cy))
      +dy2 = P.I64.mul(dy, dy)
      +px = x0
      Canvas.fill_radial_glow.while_40(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, cx, dy2, r2, inner, self, py, y1, _fuel_38, cy, x0)

def Canvas.fill_radial_glow.if_37(cond: Bool, +radius: P.I32, +cx: P.I32, +self: Canvas, +cy: P.I32, +inner: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r64 = P.I64.from_i32(radius)
      +x0 = clamp_coord(P.I64.sub(P.I64.from_i32(cx), r64), Canvas.get_width(self))
      +x1 = clamp_coord(P.I64.add(P.I64.add(P.I64.from_i32(cx), r64), {P.I64{0, 1} : P.I64}), Canvas.get_width(self))
      +y0 = clamp_coord(P.I64.sub(P.I64.from_i32(cy), r64), Canvas.get_height(self))
      +y1 = clamp_coord(P.I64.add(P.I64.add(P.I64.from_i32(cy), r64), {P.I64{0, 1} : P.I64}), Canvas.get_height(self))
      +r2 = P.I64.mul(r64, r64)
      +py = y0
      Canvas.fill_radial_glow.while_38(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, r2, inner, self)

def Canvas.fill_radial_glow(+self: Canvas, +cx: P.I32, +cy: P.I32, +radius: P.I32, +inner: M_color.Rgba) -> Unit:
  Canvas.fill_radial_glow.if_37((((P.I32.is_le(radius, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(inner), {0 : U32})) || U32.is_eq(Canvas.get_width(self), {0 : U32})) || U32.is_eq(Canvas.get_height(self), {0 : U32})), radius, cx, self, cy, inner)
