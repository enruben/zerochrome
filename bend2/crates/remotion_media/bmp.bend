import Base
import ../../rt/prim.bend as P
import ./video.bend as M_video
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/canvas.bend as C_remotion_render_canvas

type BmpHeader is Data:
  BmpHeader{width: U32, height: U32, bpp: U32, data_offset: P.U64, top_down: Bool}

def BmpHeader.get_width(s: BmpHeader) -> U32:
  match s:
    case BmpHeader{width, _, _, _, _}:
      width

def BmpHeader.get_height(s: BmpHeader) -> U32:
  match s:
    case BmpHeader{_, height, _, _, _}:
      height

def BmpHeader.get_bpp(s: BmpHeader) -> U32:
  match s:
    case BmpHeader{_, _, bpp, _, _}:
      bpp

def BmpHeader.get_data_offset(s: BmpHeader) -> P.U64:
  match s:
    case BmpHeader{_, _, _, data_offset, _}:
      data_offset

def BmpHeader.get_top_down(s: BmpHeader) -> Bool:
  match s:
    case BmpHeader{_, _, _, _, top_down}:
      top_down

type BmpRowCfg is Data:
  BmpRowCfg{src_w: P.I64, bpp: U32, dst_x: P.I64, dst_w: P.I32, dst_h: P.I32, dy: P.I32, py: P.I32, x_start: P.I64, x_end: P.I64, alpha: U32, mask: M_video.MaskShape, mode: C_remotion_render_color.BlendMode}

def BmpRowCfg.get_src_w(s: BmpRowCfg) -> P.I64:
  match s:
    case BmpRowCfg{src_w, _, _, _, _, _, _, _, _, _, _, _}:
      src_w

def BmpRowCfg.get_bpp(s: BmpRowCfg) -> U32:
  match s:
    case BmpRowCfg{_, bpp, _, _, _, _, _, _, _, _, _, _}:
      bpp

def BmpRowCfg.get_dst_x(s: BmpRowCfg) -> P.I64:
  match s:
    case BmpRowCfg{_, _, dst_x, _, _, _, _, _, _, _, _, _}:
      dst_x

def BmpRowCfg.get_dst_w(s: BmpRowCfg) -> P.I32:
  match s:
    case BmpRowCfg{_, _, _, dst_w, _, _, _, _, _, _, _, _}:
      dst_w

def BmpRowCfg.get_dst_h(s: BmpRowCfg) -> P.I32:
  match s:
    case BmpRowCfg{_, _, _, _, dst_h, _, _, _, _, _, _, _}:
      dst_h

def BmpRowCfg.get_dy(s: BmpRowCfg) -> P.I32:
  match s:
    case BmpRowCfg{_, _, _, _, _, dy, _, _, _, _, _, _}:
      dy

def BmpRowCfg.get_py(s: BmpRowCfg) -> P.I32:
  match s:
    case BmpRowCfg{_, _, _, _, _, _, py, _, _, _, _, _}:
      py

def BmpRowCfg.get_x_start(s: BmpRowCfg) -> P.I64:
  match s:
    case BmpRowCfg{_, _, _, _, _, _, _, x_start, _, _, _, _}:
      x_start

def BmpRowCfg.get_x_end(s: BmpRowCfg) -> P.I64:
  match s:
    case BmpRowCfg{_, _, _, _, _, _, _, _, x_end, _, _, _}:
      x_end

def BmpRowCfg.get_alpha(s: BmpRowCfg) -> U32:
  match s:
    case BmpRowCfg{_, _, _, _, _, _, _, _, _, alpha, _, _}:
      alpha

def BmpRowCfg.get_mask(s: BmpRowCfg) -> M_video.MaskShape:
  match s:
    case BmpRowCfg{_, _, _, _, _, _, _, _, _, _, mask, _}:
      mask

def BmpRowCfg.get_mode(s: BmpRowCfg) -> C_remotion_render_color.BlendMode:
  match s:
    case BmpRowCfg{_, _, _, _, _, _, _, _, _, _, _, mode}:
      mode

def read_u16_le.if_1(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({8 : U32})))

def read_u16_le(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_u16_le.if_1(P.U64.is_ge(P.U64.add(off, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def read_u32_le.if_2(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(U32.or(U32.or(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({8 : U32}))), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), U32.to_nat({16 : U32}))), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))), U32.to_nat({24 : U32})))

def read_u32_le(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_u32_le.if_2(P.U64.is_ge(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def bmp_row_stride(+width: U32, +bpp: U32) -> P.U64:
  +raw = P.U64.mul(P.U64.from_u32(width), P.U64.from_u32((bpp / {8 : U32} : U32)))
  P.U64.mul(P.U64.div(P.U64.add(raw, {P.U64{0, 3} : P.U64}), {P.U64{0, 4} : P.U64}), {P.U64{0, 4} : P.U64})

def parse_bmp_header.if_6(cond: Bool, +raw_h: P.I32) -> U32:
  match cond:
    case True{}:
      P.I32.to_u32(P.I32.neg(raw_h))
    case False{}:
      P.I32.to_u32(raw_h)

def parse_bmp_header.if_8(cond: Bool, +width: U32, +height: U32, +bpp: U32, +data_offset: P.U64, +top_down: Bool) -> Maybe<&2, BmpHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, BmpHeader>}
    case False{}:
      {Some{{BmpHeader{width, height, bpp, data_offset, top_down} : BmpHeader}} : Maybe<&2, BmpHeader>}

def parse_bmp_header.if_7(cond: Bool, +bytes: List<&2, U32>, +data_offset: P.U64, +width: U32, +bpp: U32, +height: U32, +top_down: Bool) -> Maybe<&2, BmpHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, BmpHeader>}
    case False{}:
      +avail = P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), data_offset)
      +stride = bmp_row_stride(width, bpp)
      +raw_row = P.U64.mul(P.U64.from_u32(width), P.U64.from_u32((bpp / {8 : U32} : U32)))
      +needed = P.U64.add(P.U64.mul(P.U64.sub(P.U64.from_u32(height), {P.U64{0, 1} : P.U64}), stride), raw_row)
      parse_bmp_header.if_8(P.U64.is_gt(needed, avail), width, height, bpp, data_offset, top_down)

def parse_bmp_header.if_5(cond: Bool, +raw_w: P.I32, +raw_h: P.I32, +data_offset: P.U64, +bytes: List<&2, U32>, +bpp: U32) -> Maybe<&2, BmpHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, BmpHeader>}
    case False{}:
      +width = P.I32.to_u32(raw_w)
      +top_down = P.I32.is_lt(raw_h, P.I32.from_u32(0))
      +height = parse_bmp_header.if_6(top_down, raw_h)
      parse_bmp_header.if_7(P.U64.is_ge(data_offset, P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, data_offset, width, bpp, height, top_down)

def parse_bmp_header.if_4(cond: Bool, +planes: U32, +bpp: U32, +compression: U32, +raw_w: P.I32, +raw_h: P.I32, +data_offset: P.U64, +bytes: List<&2, U32>) -> Maybe<&2, BmpHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, BmpHeader>}
    case False{}:
      parse_bmp_header.if_5(((U32.is_ne(planes, {1 : U32}) || (U32.is_ne(bpp, {24 : U32}) && U32.is_ne(bpp, {32 : U32}))) || U32.is_ne(compression, {0 : U32})), raw_w, raw_h, data_offset, bytes, bpp)

def parse_bmp_header.if_3(cond: Bool, +bytes: List<&2, U32>) -> Maybe<&2, BmpHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, BmpHeader>}
    case False{}:
      +data_offset = P.U64.from_u32(read_u32_le(bytes, {P.U64{0, 10} : P.U64}))
      +dib_size = read_u32_le(bytes, {P.U64{0, 14} : P.U64})
      +raw_w = P.I32.from_u32(read_u32_le(bytes, {P.U64{0, 18} : P.U64}))
      +raw_h = P.I32.from_u32(read_u32_le(bytes, {P.U64{0, 22} : P.U64}))
      +planes = read_u16_le(bytes, {P.U64{0, 26} : P.U64})
      +bpp = read_u16_le(bytes, {P.U64{0, 28} : P.U64})
      +compression = read_u32_le(bytes, {P.U64{0, 30} : P.U64})
      parse_bmp_header.if_4((((U32.is_lt(dib_size, {40 : U32}) || P.I32.is_le(raw_w, P.I32.from_u32(0))) || P.I32.is_eq(raw_h, P.I32.from_u32(0))) || P.I32.is_eq(raw_h, P.I32.neg(P.I32.from_u32(2147483648)))), planes, bpp, compression, raw_w, raw_h, data_offset, bytes)

def parse_bmp_header(+bytes: List<&2, U32>) -> Maybe<&2, BmpHeader>:
  parse_bmp_header.if_3(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 54} : P.U64}) || U32.is_ne(P.List.get_u32(bytes, {0 : U32}), {66 : U32})) || U32.is_ne(P.List.get_u32(bytes, {1 : U32}), {77 : U32})), bytes)

def min_i64.if_9(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i64(+a: P.I64, +b: P.I64) -> P.I64:
  min_i64.if_9(P.I64.is_lt(a, b), a, b)

def max_i64.if_10(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def max_i64(+a: P.I64, +b: P.I64) -> P.I64:
  max_i64.if_10(P.I64.is_gt(a, b), a, b)

def read_bmp_pixel.if_12(cond: Bool, +bmp: List<&2, U32>, +idx: P.U64) -> Maybe<&2, C_remotion_render_color.Rgba>:
  match cond:
    case True{}:
      {Some{C_remotion_render_color.Rgba.rgba(P.List.get_u32(bmp, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(bmp, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(bmp, P.U64.to_u32(idx)), P.List.get_u32(bmp, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))))} : Maybe<&2, C_remotion_render_color.Rgba>}
    case False{}:
      {None{} : Maybe<&2, C_remotion_render_color.Rgba>}

def read_bmp_pixel.if_13(cond: Bool, +bmp: List<&2, U32>, +idx: P.U64) -> Maybe<&2, C_remotion_render_color.Rgba>:
  match cond:
    case True{}:
      {Some{C_remotion_render_color.Rgba.rgba(P.List.get_u32(bmp, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(bmp, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(bmp, P.U64.to_u32(idx)), {255 : U32})} : Maybe<&2, C_remotion_render_color.Rgba>}
    case False{}:
      {None{} : Maybe<&2, C_remotion_render_color.Rgba>}

def read_bmp_pixel.if_11(cond: Bool, +idx: P.U64, +bmp: List<&2, U32>) -> Maybe<&2, C_remotion_render_color.Rgba>:
  match cond:
    case True{}:
      read_bmp_pixel.if_12(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bmp))), bmp, idx)
    case False{}:
      read_bmp_pixel.if_13(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bmp))), bmp, idx)

def read_bmp_pixel(+bmp: List<&2, U32>, +idx: P.U64, +bpp: U32) -> Maybe<&2, C_remotion_render_color.Rgba>:
  read_bmp_pixel.if_11(U32.is_eq(bpp, {32 : U32}), idx, bmp)

def draw_bmp_row.while_exit_16(+dx: P.I64, +cfg: BmpRowCfg, +dw: P.I64, +row_off: P.U64, +step: P.U64, +bmp: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def draw_bmp_row.if_20(cond: Bool, +px: C_remotion_render_color.Rgba, +eff_a: U32, +canvas: C_remotion_render_canvas.Canvas, +cfg: BmpRowCfg, +dx: P.I64, +_fuel_15: Nat, +dw: P.I64, +row_off: P.U64, +step: P.U64, +bmp: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      +c = C_remotion_render_color.Rgba.rgba(C_remotion_render_color.Rgba.get_r(px), C_remotion_render_color.Rgba.get_g(px), C_remotion_render_color.Rgba.get_b(px), eff_a)
      _ = C_remotion_render_canvas.Canvas.blend_pixel_mode(canvas, P.I64.to_i32(P.I64.add(BmpRowCfg.get_dst_x(cfg), dx)), BmpRowCfg.get_py(cfg), c, BmpRowCfg.get_mode(cfg))
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_bmp_row.while_15(_fuel_15, P.I64.is_lt(dx, BmpRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, step, bmp, canvas)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_bmp_row.while_15(_fuel_15, P.I64.is_lt(dx, BmpRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, step, bmp, canvas)

@unsafe def draw_bmp_row.match_19(+scrut: Maybe<&2, C_remotion_render_color.Rgba>, +cfg: BmpRowCfg, +m: U32, +canvas: C_remotion_render_canvas.Canvas, +dx: P.I64, +_fuel_15: Nat, +dw: P.I64, +row_off: P.U64, +step: P.U64, +bmp: List<&2, U32>) -> Unit:
  match scrut:
    case Some{+px}:
      +a1 = M_video.combine_alpha(C_remotion_render_color.Rgba.get_a(px), BmpRowCfg.get_alpha(cfg))
      +eff_a = M_video.combine_alpha(a1, m)
      draw_bmp_row.if_20(U32.is_gt(eff_a, {0 : U32}), px, eff_a, canvas, cfg, dx, _fuel_15, dw, row_off, step, bmp)
    case _:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_bmp_row.while_15(_fuel_15, P.I64.is_lt(dx, BmpRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, step, bmp, canvas)

@unsafe def draw_bmp_row.if_18(cond: Bool, +row_off: P.U64, +sx: P.I64, +step: P.U64, +bmp: List<&2, U32>, +cfg: BmpRowCfg, +m: U32, +canvas: C_remotion_render_canvas.Canvas, +dx: P.I64, +_fuel_15: Nat, +dw: P.I64) -> Unit:
  match cond:
    case True{}:
      +idx = P.U64.add(row_off, P.U64.mul(P.I64.to_u64(sx), step))
      draw_bmp_row.match_19(read_bmp_pixel(bmp, idx, BmpRowCfg.get_bpp(cfg)), cfg, m, canvas, dx, _fuel_15, dw, row_off, step, bmp)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_bmp_row.while_15(_fuel_15, P.I64.is_lt(dx, BmpRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, step, bmp, canvas)

@unsafe def draw_bmp_row.if_17(cond: Bool, +dx: P.I64, +cfg: BmpRowCfg, +dw: P.I64, +row_off: P.U64, +step: P.U64, +bmp: List<&2, U32>, +m: U32, +canvas: C_remotion_render_canvas.Canvas, +_fuel_15: Nat) -> Unit:
  match cond:
    case True{}:
      +sx = P.I64.div(P.I64.mul(dx, BmpRowCfg.get_src_w(cfg)), dw)
      draw_bmp_row.if_18((P.I64.is_ge(sx, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(sx, BmpRowCfg.get_src_w(cfg))), row_off, sx, step, bmp, cfg, m, canvas, dx, _fuel_15, dw)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_bmp_row.while_15(_fuel_15, P.I64.is_lt(dx, BmpRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, step, bmp, canvas)

@unsafe def draw_bmp_row.while_15(_fuel_15: Nat, _cond: Bool, +dx: P.I64, +cfg: BmpRowCfg, +dw: P.I64, +row_off: P.U64, +step: P.U64, +bmp: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_15 _cond:
    case 0n _:
      draw_bmp_row.while_exit_16(dx, cfg, dw, row_off, step, bmp, canvas)
    case 1n+_ False{}:
      draw_bmp_row.while_exit_16(dx, cfg, dw, row_off, step, bmp, canvas)
    case 1n+_fuel_15 True{}:
      +m = M_video.mask_alpha(P.I64.to_i32(dx), BmpRowCfg.get_dy(cfg), BmpRowCfg.get_dst_w(cfg), BmpRowCfg.get_dst_h(cfg), BmpRowCfg.get_mask(cfg))
      draw_bmp_row.if_17(U32.is_gt(m, {0 : U32}), dx, cfg, dw, row_off, step, bmp, m, canvas, _fuel_15)

def draw_bmp_row.if_14(cond: Bool, +cfg: BmpRowCfg, +dw: P.I64, +row_off: P.U64, +bmp: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +step = P.U64.from_u32((BmpRowCfg.get_bpp(cfg) / {8 : U32} : U32))
      +dx = BmpRowCfg.get_x_start(cfg)
      draw_bmp_row.while_15(U32.to_nat(65536), P.I64.is_lt(dx, BmpRowCfg.get_x_end(cfg)), dx, cfg, dw, row_off, step, bmp, canvas)

def draw_bmp_row(+canvas: C_remotion_render_canvas.Canvas, +bmp: List<&2, U32>, +row_off: P.U64, +cfg: BmpRowCfg) -> Unit:
  +dw = P.I64.from_i32(BmpRowCfg.get_dst_w(cfg))
  draw_bmp_row.if_14(P.I64.is_le(dw, {P.I64{0, 0} : P.I64}), cfg, dw, row_off, bmp, canvas)

def clip_span(+dst: P.I32, +len: P.I32, +limit: U32) -> P.Tup2<P.I64, P.I64>:
  +lo = max_i64({P.I64{0, 0} : P.I64}, P.I64.neg(P.I64.from_i32(dst)))
  +hi = min_i64(P.I64.from_i32(len), P.I64.sub(P.I64.from_u32(limit), P.I64.from_i32(dst)))
  P.Tup2{lo, hi}

def draw_bmp_masked_scaled.while_exit_27(+dy: P.I64, +y_end: P.I64, +hdr: BmpHeader, +dh: P.I64, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +bmp_bytes: List<&2, U32>, +stride: P.U64) -> Bool:
  {True{} : Bool}

def draw_bmp_masked_scaled.if_29(cond: Bool, +sy: P.I64, +hdr: BmpHeader) -> P.U64:
  match cond:
    case True{}:
      P.I64.to_u64(sy)
    case False{}:
      P.U64.sub(P.U64.sub(P.U64.from_u32(BmpHeader.get_height(hdr)), {P.U64{0, 1} : P.U64}), P.I64.to_u64(sy))

@unsafe def draw_bmp_masked_scaled.if_28(cond: Bool, +hdr: BmpHeader, +sy: P.I64, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dy: P.I64, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +bmp_bytes: List<&2, U32>, +stride: P.U64, +y_end: P.I64, +_fuel_26: Nat, +dh: P.I64) -> Bool:
  match cond:
    case True{}:
      +row = draw_bmp_masked_scaled.if_29(BmpHeader.get_top_down(hdr), sy, hdr)
      +cfg = {BmpRowCfg{P.I64.from_u32(BmpHeader.get_width(hdr)), BmpHeader.get_bpp(hdr), P.I64.from_i32(dst_x), dst_w, dst_h, P.I64.to_i32(dy), P.I64.to_i32(P.I64.add(P.I64.from_i32(dst_y), dy)), x_start, x_end, alpha, mask, mode} : BmpRowCfg}
      _ = draw_bmp_row(canvas, bmp_bytes, P.U64.add(BmpHeader.get_data_offset(hdr), P.U64.mul(row, stride)), cfg)
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_bmp_masked_scaled.while_26(_fuel_26, P.I64.is_lt(dy, y_end), dy, y_end, hdr, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, bmp_bytes, stride)
    case False{}:
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_bmp_masked_scaled.while_26(_fuel_26, P.I64.is_lt(dy, y_end), dy, y_end, hdr, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, bmp_bytes, stride)

@unsafe def draw_bmp_masked_scaled.while_26(_fuel_26: Nat, _cond: Bool, +dy: P.I64, +y_end: P.I64, +hdr: BmpHeader, +dh: P.I64, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +bmp_bytes: List<&2, U32>, +stride: P.U64) -> Bool:
  match _fuel_26 _cond:
    case 0n _:
      draw_bmp_masked_scaled.while_exit_27(dy, y_end, hdr, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, bmp_bytes, stride)
    case 1n+_ False{}:
      draw_bmp_masked_scaled.while_exit_27(dy, y_end, hdr, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, bmp_bytes, stride)
    case 1n+_fuel_26 True{}:
      +sy = P.I64.div(P.I64.mul(dy, P.I64.from_u32(BmpHeader.get_height(hdr))), dh)
      draw_bmp_masked_scaled.if_28((P.I64.is_ge(sy, {P.I64{0, 0} : P.I64}) && U32.is_lt(P.I64.to_u32(sy), BmpHeader.get_height(hdr))), hdr, sy, dst_x, dst_w, dst_h, dy, dst_y, x_start, x_end, alpha, mask, mode, canvas, bmp_bytes, stride, y_end, _fuel_26, dh)

def draw_bmp_masked_scaled.unpack_25(tup: P.Tup2<P.I64, P.I64>, +hdr: BmpHeader, +dh: P.I64, +dst_x: P.I32, +dst_w: P.I32, +dst_h: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +alpha: U32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode, +canvas: C_remotion_render_canvas.Canvas, +bmp_bytes: List<&2, U32>, +stride: P.U64) -> Bool:
  match tup:
    case P.Tup2{+y_start, +y_end}:
      +dy = y_start
      draw_bmp_masked_scaled.while_26(U32.to_nat(65536), P.I64.is_lt(dy, y_end), dy, y_end, hdr, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, bmp_bytes, stride)

def draw_bmp_masked_scaled.unpack_24(tup: P.Tup2<P.I64, P.I64>, +dst_y: P.I32, +dst_h: P.I32, +canvas: C_remotion_render_canvas.Canvas, +hdr: BmpHeader, +dh: P.I64, +dst_x: P.I32, +dst_w: P.I32, +alpha: U32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode, +bmp_bytes: List<&2, U32>, +stride: P.U64) -> Bool:
  match tup:
    case P.Tup2{+x_start, +x_end}:
      draw_bmp_masked_scaled.unpack_25(clip_span(dst_y, dst_h, C_remotion_render_canvas.Canvas.get_height(canvas)), hdr, dh, dst_x, dst_w, dst_h, dst_y, x_start, x_end, alpha, mask, mode, canvas, bmp_bytes, stride)

def draw_bmp_masked_scaled.if_23(cond: Bool, +hdr: BmpHeader, +dst_h: P.I32, +dst_x: P.I32, +dst_w: P.I32, +canvas: C_remotion_render_canvas.Canvas, +dst_y: P.I32, +alpha: U32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode, +bmp_bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +stride = bmp_row_stride(BmpHeader.get_width(hdr), BmpHeader.get_bpp(hdr))
      +dh = P.I64.from_i32(dst_h)
      draw_bmp_masked_scaled.unpack_24(clip_span(dst_x, dst_w, C_remotion_render_canvas.Canvas.get_width(canvas)), dst_y, dst_h, canvas, hdr, dh, dst_x, dst_w, alpha, mask, mode, bmp_bytes, stride)

def draw_bmp_masked_scaled.if_22(cond: Bool, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +hdr: BmpHeader, +dst_h: P.I32, +dst_x: P.I32, +dst_w: P.I32, +dst_y: P.I32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode, +bmp_bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_bmp_masked_scaled.if_23(((U32.is_eq(alpha, {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), hdr, dst_h, dst_x, dst_w, canvas, dst_y, alpha, mask, mode, bmp_bytes)

def draw_bmp_masked_scaled.match_21(+scrut: Maybe<&2, BmpHeader>, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +dst_x: P.I32, +dst_y: P.I32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode, +bmp_bytes: List<&2, U32>) -> Bool:
  match scrut:
    case Some{+v}:
      +hdr = v
      draw_bmp_masked_scaled.if_22((P.I32.is_le(dst_w, P.I32.from_u32(0)) || P.I32.is_le(dst_h, P.I32.from_u32(0))), alpha, canvas, hdr, dst_h, dst_x, dst_w, dst_y, mask, mode, bmp_bytes)
    case None{}:
      {False{} : Bool}

def draw_bmp_masked_scaled(+canvas: C_remotion_render_canvas.Canvas, +bmp_bytes: List<&2, U32>, +dst_x: P.I32, +dst_y: P.I32, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +mask: M_video.MaskShape, +mode: C_remotion_render_color.BlendMode) -> Bool:
  draw_bmp_masked_scaled.match_21(parse_bmp_header(bmp_bytes), dst_w, dst_h, alpha, canvas, dst_x, dst_y, mask, mode, bmp_bytes)
