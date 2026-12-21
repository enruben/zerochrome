import Base
import ../../rt/prim.bend as P
import ./canvas.bend as M_canvas
import ./color.bend as M_color
import ./shapes.bend as M_shapes

def FONT_UPPER() -> List<&2, P.U64>:
  {Con{{P.U64{1118481, 521212174} : P.U64}, Con{{P.U64{1970449, 504434974} : P.U64}, Con{{P.U64{921872, 269488398} : P.U64}, Con{{P.U64{1839633, 286331420} : P.U64}, Con{{P.U64{2035728, 504369183} : P.U64}, Con{{P.U64{1052688, 504369183} : P.U64}, Con{{P.U64{921873, 386928910} : P.U64}, Con{{P.U64{1118481, 521212177} : P.U64}, Con{{P.U64{918532, 67372046} : P.U64}, Con{{P.U64{791058, 33686023} : P.U64}, Con{{P.U64{1118740, 403968529} : P.U64}, Con{{P.U64{2035728, 269488144} : P.U64}, Con{{P.U64{1118481, 353704721} : P.U64}, Con{{P.U64{1118481, 320149777} : P.U64}, Con{{P.U64{921873, 286331150} : P.U64}, Con{{P.U64{1052688, 504434974} : P.U64}, Con{{P.U64{856597, 286331150} : P.U64}, Con{{P.U64{1118740, 504434974} : P.U64}, Con{{P.U64{1966337, 235933711} : P.U64}, Con{{P.U64{263172, 67372063} : P.U64}, Con{{P.U64{921873, 286331153} : P.U64}, Con{{P.U64{264721, 286331153} : P.U64}, Con{{P.U64{1121045, 353440017} : P.U64}, Con{{P.U64{1118474, 67768593} : P.U64}, Con{{P.U64{263172, 67768593} : P.U64}, Con{{P.U64{2035720, 67240223} : P.U64}, {Nil{} : List<&2, P.U64>}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, P.U64>}

def FONT_DIGITS() -> List<&2, P.U64>:
  {Con{{P.U64{921881, 353571086} : P.U64}, Con{{P.U64{918532, 67374084} : P.U64}, Con{{P.U64{2035720, 100733198} : P.U64}, Con{{P.U64{1966337, 234946846} : P.U64}, Con{{P.U64{131615, 302646786} : P.U64}, Con{{P.U64{921857, 18747423} : P.U64}, Con{{P.U64{921873, 287182862} : P.U64}, Con{{P.U64{526344, 67240223} : P.U64}, Con{{P.U64{921873, 235999502} : P.U64}, Con{{P.U64{917761, 252776718} : P.U64}, {Nil{} : List<&2, P.U64>}}}}}}}}}}} : List<&2, P.U64>}

def glyph_symbol.if_8(cond: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{2031616, 0} : P.U64}
    case False{}:
      {P.U64{0, 0} : P.U64}

def glyph_symbol.if_7(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{1248008, 67246617} : P.U64}
    case False{}:
      glyph_symbol.if_8(U32.is_eq(ch, {95 : U32}))

def glyph_symbol.if_6(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{1028, 520356864} : P.U64}
    case False{}:
      glyph_symbol.if_7(U32.is_eq(ch, {37 : U32}), ch)

def glyph_symbol.if_5(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{262148, 67372036} : P.U64}
    case False{}:
      glyph_symbol.if_6(U32.is_eq(ch, {43 : U32}), ch)

def glyph_symbol.if_4(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{1050632, 67240449} : P.U64}
    case False{}:
      glyph_symbol.if_5(U32.is_eq(ch, {33 : U32}), ch)

def glyph_symbol.if_3(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{789504, 0} : P.U64}
    case False{}:
      glyph_symbol.if_4(U32.is_eq(ch, {47 : U32}), ch)

def glyph_symbol.if_2(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{1028, 263168} : P.U64}
    case False{}:
      glyph_symbol.if_3(U32.is_eq(ch, {46 : U32}), ch)

def glyph_symbol.if_1(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 520093696} : P.U64}
    case False{}:
      glyph_symbol.if_2(U32.is_eq(ch, {58 : U32}), ch)

def glyph_symbol(+ch: U32) -> P.U64:
  glyph_symbol.if_1(U32.is_eq(ch, {45 : U32}), ch)

def glyph_bitmap.if_11(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      P.List.get_u64(FONT_DIGITS(), P.U64.to_u32(P.U64.from_u32((ch - {48 : U32} : U32))))
    case False{}:
      glyph_symbol(ch)

def glyph_bitmap.if_10(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      P.List.get_u64(FONT_UPPER(), P.U64.to_u32(P.U64.from_u32((ch - {97 : U32} : U32))))
    case False{}:
      glyph_bitmap.if_11((U32.is_ge(ch, {48 : U32}) && U32.is_le(ch, {57 : U32})), ch)

def glyph_bitmap.if_9(cond: Bool, +ch: U32) -> P.U64:
  match cond:
    case True{}:
      P.List.get_u64(FONT_UPPER(), P.U64.to_u32(P.U64.from_u32((ch - {65 : U32} : U32))))
    case False{}:
      glyph_bitmap.if_10((U32.is_ge(ch, {97 : U32}) && U32.is_le(ch, {122 : U32})), ch)

def glyph_bitmap(+ch: U32) -> P.U64:
  glyph_bitmap.if_9((U32.is_ge(ch, {65 : U32}) && U32.is_le(ch, {90 : U32})), ch)

def draw_char.while_exit_15(+row: P.I32, +bits: P.U64, +canvas: M_canvas.Canvas, +x: P.I32, +scale: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_char.while_exit_18(+col: P.I32, +row_bits: P.U64, +canvas: M_canvas.Canvas, +x: P.I32, +scale: P.I32, +y: P.I32, +row: P.I32, +color: M_color.Rgba, +_fuel_14: Nat, +bits: P.U64) -> Unit:
  +row = P.I32.add(row, P.I32.from_u32(1))
  draw_char.while_14(_fuel_14, P.I32.is_lt(row, P.I32.from_u32(7)), row, bits, canvas, x, scale, y, color)

@unsafe def draw_char.if_19(cond: Bool, +canvas: M_canvas.Canvas, +x: P.I32, +col: P.I32, +scale: P.I32, +y: P.I32, +row: P.I32, +color: M_color.Rgba, +_fuel_17: Nat, +row_bits: P.U64, +_fuel_14: Nat, +bits: P.U64) -> Unit:
  match cond:
    case True{}:
      _ = M_shapes.draw_rect(canvas, P.I32.add(x, P.I32.mul(col, scale)), P.I32.add(y, P.I32.mul(row, scale)), scale, scale, color)
      +col = P.I32.add(col, P.I32.from_u32(1))
      draw_char.while_17(_fuel_17, P.I32.is_lt(col, P.I32.from_u32(5)), col, row_bits, canvas, x, scale, y, row, color, _fuel_14, bits)
    case False{}:
      +col = P.I32.add(col, P.I32.from_u32(1))
      draw_char.while_17(_fuel_17, P.I32.is_lt(col, P.I32.from_u32(5)), col, row_bits, canvas, x, scale, y, row, color, _fuel_14, bits)

@unsafe def draw_char.while_17(_fuel_17: Nat, _cond: Bool, +col: P.I32, +row_bits: P.U64, +canvas: M_canvas.Canvas, +x: P.I32, +scale: P.I32, +y: P.I32, +row: P.I32, +color: M_color.Rgba, +_fuel_14: Nat, +bits: P.U64) -> Unit:
  match _fuel_17 _cond:
    case 0n _:
      draw_char.while_exit_18(col, row_bits, canvas, x, scale, y, row, color, _fuel_14, bits)
    case 1n+_ False{}:
      draw_char.while_exit_18(col, row_bits, canvas, x, scale, y, row, color, _fuel_14, bits)
    case 1n+_fuel_17 True{}:
      +mask = P.U64.shl({P.U64{0, 1} : P.U64}, P.U64.to_u32(P.I64.to_u64(P.I64.from_i32(P.I32.sub(P.I32.from_u32(4), col)))))
      draw_char.if_19(P.U64.is_ne(P.U64.and(row_bits, mask), {P.U64{0, 0} : P.U64}), canvas, x, col, scale, y, row, color, _fuel_17, row_bits, _fuel_14, bits)

@unsafe def draw_char.if_16(cond: Bool, +row_bits: P.U64, +canvas: M_canvas.Canvas, +x: P.I32, +scale: P.I32, +y: P.I32, +row: P.I32, +color: M_color.Rgba, +_fuel_14: Nat, +bits: P.U64) -> Unit:
  match cond:
    case True{}:
      +col = P.I32.from_u32(0)
      draw_char.while_17(U32.to_nat(65536), P.I32.is_lt(col, P.I32.from_u32(5)), col, row_bits, canvas, x, scale, y, row, color, _fuel_14, bits)
    case False{}:
      +row = P.I32.add(row, P.I32.from_u32(1))
      draw_char.while_14(_fuel_14, P.I32.is_lt(row, P.I32.from_u32(7)), row, bits, canvas, x, scale, y, color)

@unsafe def draw_char.while_14(_fuel_14: Nat, _cond: Bool, +row: P.I32, +bits: P.U64, +canvas: M_canvas.Canvas, +x: P.I32, +scale: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match _fuel_14 _cond:
    case 0n _:
      draw_char.while_exit_15(row, bits, canvas, x, scale, y, color)
    case 1n+_ False{}:
      draw_char.while_exit_15(row, bits, canvas, x, scale, y, color)
    case 1n+_fuel_14 True{}:
      +row_bits = P.U64.and(P.U64.shr(bits, P.U64.to_u32(P.U64.mul(P.I64.to_u64(P.I64.from_i32(row)), {P.U64{0, 8} : P.U64}))), {P.U64{0, 31} : P.U64})
      draw_char.if_16(P.U64.is_ne(row_bits, {P.U64{0, 0} : P.U64}), row_bits, canvas, x, scale, y, row, color, _fuel_14, bits)

def draw_char.if_13(cond: Bool, +bits: P.U64, +canvas: M_canvas.Canvas, +x: P.I32, +scale: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +row = P.I32.from_u32(0)
      draw_char.while_14(U32.to_nat(65536), P.I32.is_lt(row, P.I32.from_u32(7)), row, bits, canvas, x, scale, y, color)

def draw_char.if_12(cond: Bool, +ch: U32, +canvas: M_canvas.Canvas, +x: P.I32, +scale: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +bits = glyph_bitmap(ch)
      draw_char.if_13(P.U64.is_eq(bits, {P.U64{0, 0} : P.U64}), bits, canvas, x, scale, y, color)

def draw_char(+canvas: M_canvas.Canvas, +ch: U32, +x: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba) -> Unit:
  draw_char.if_12((P.I32.is_le(scale, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), ch, canvas, x, scale, y, color)

def measure_text_width.if_20(cond: Bool, +len: P.U64, +scale: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      P.I32.mul(P.I32.sub(P.I32.mul(P.I32.from_u32(P.U64.to_u32(len)), P.I32.from_u32(6)), P.I32.from_u32(1)), scale)

def measure_text_width(+len: P.U64, +scale: P.I32) -> P.I32:
  measure_text_width.if_20((P.U64.is_eq(len, {P.U64{0, 0} : P.U64}) || P.I32.is_le(scale, P.I32.from_u32(0))), len, scale)

def draw_text.while_exit_23(+i: P.U64, +text: List<&2, U32>, +canvas: M_canvas.Canvas, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +advance: P.I32) -> Unit:
  Unit{}

def draw_text.while_22(_fuel_22: Nat, _cond: Bool, +i: P.U64, +text: List<&2, U32>, +canvas: M_canvas.Canvas, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +advance: P.I32) -> Unit:
  match _fuel_22 _cond:
    case 0n _:
      draw_text.while_exit_23(i, text, canvas, cx, y, scale, color, advance)
    case 1n+_ False{}:
      draw_text.while_exit_23(i, text, canvas, cx, y, scale, color, advance)
    case 1n+_fuel_22 True{}:
      _ = draw_char(canvas, P.List.get_u32(text, P.U64.to_u32(i)), cx, y, scale, color)
      +cx = P.I32.add(cx, advance)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_text.while_22(_fuel_22, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, canvas, cx, y, scale, color, advance)

def draw_text.if_21(cond: Bool, +scale: P.I32, +x: P.I32, +text: List<&2, U32>, +canvas: M_canvas.Canvas, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +advance = P.I32.mul(P.I32.from_u32(6), scale)
      +i = {P.U64{0, 0} : P.U64}
      +cx = x
      draw_text.while_22(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, canvas, cx, y, scale, color, advance)

def draw_text(+canvas: M_canvas.Canvas, +text: List<&2, U32>, +x: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba) -> Unit:
  draw_text.if_21((P.I32.is_le(scale, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), scale, x, text, canvas, y, color)

def draw_text_centered(+canvas: M_canvas.Canvas, +text: List<&2, U32>, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba) -> Unit:
  +w = measure_text_width(P.U64.from_u32(P.List.len_u32(U32, text)), scale)
  draw_text(canvas, text, P.I32.sub(cx, P.I32.div(w, P.I32.from_u32(2))), y, scale, color)

def draw_u32.while_exit_27(+i: P.U64, +canvas: M_canvas.Canvas, +buf: List<&2, U32>, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +advance: P.I32) -> Unit:
  Unit{}

def draw_u32.while_26(_fuel_26: Nat, _cond: Bool, +i: P.U64, +canvas: M_canvas.Canvas, +buf: List<&2, U32>, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +advance: P.I32) -> Unit:
  match _fuel_26 _cond:
    case 0n _:
      draw_u32.while_exit_27(i, canvas, buf, cx, y, scale, color, advance)
    case 1n+_ False{}:
      draw_u32.while_exit_27(i, canvas, buf, cx, y, scale, color, advance)
    case 1n+_fuel_26 True{}:
      _ = draw_char(canvas, P.List.get_u32(buf, P.U64.to_u32(i)), cx, y, scale, color)
      +cx = P.I32.add(cx, advance)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_u32.while_26(_fuel_26, P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, canvas, buf, cx, y, scale, color, advance)

def draw_u32.while_exit_31(+i: P.U64, +canvas: M_canvas.Canvas, +buf: List<&2, U32>, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +advance: P.I32) -> Unit:
  Unit{}

def draw_u32.while_30(_fuel_30: Nat, _cond: Bool, +i: P.U64, +canvas: M_canvas.Canvas, +buf: List<&2, U32>, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +advance: P.I32) -> Unit:
  match _fuel_30 _cond:
    case 0n _:
      draw_u32.while_exit_31(i, canvas, buf, cx, y, scale, color, advance)
    case 1n+_ False{}:
      draw_u32.while_exit_31(i, canvas, buf, cx, y, scale, color, advance)
    case 1n+_fuel_30 True{}:
      _ = draw_char(canvas, P.List.get_u32(buf, P.U64.to_u32(i)), cx, y, scale, color)
      +cx = P.I32.add(cx, advance)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_u32.while_30(_fuel_30, P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, canvas, buf, cx, y, scale, color, advance)

def draw_u32.while_exit_29(+n: U32, +pos: P.U64, +buf: List<&2, U32>, +scale: P.I32, +x: P.I32, +canvas: M_canvas.Canvas, +y: P.I32, +color: M_color.Rgba) -> Unit:
  +advance = P.I32.mul(P.I32.from_u32(6), scale)
  +i = pos
  +cx = x
  draw_u32.while_30(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, canvas, buf, cx, y, scale, color, advance)

def draw_u32.while_28(_fuel_28: Nat, _cond: Bool, +n: U32, +pos: P.U64, +buf: List<&2, U32>, +scale: P.I32, +x: P.I32, +canvas: M_canvas.Canvas, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      draw_u32.while_exit_29(n, pos, buf, scale, x, canvas, y, color)
    case 1n+_ False{}:
      draw_u32.while_exit_29(n, pos, buf, scale, x, canvas, y, color)
    case 1n+_fuel_28 True{}:
      +pos = P.U64.sub(pos, {P.U64{0, 1} : P.U64})
      +buf = P.List.set_at(U32, buf, U32.to_nat(P.U64.to_u32(pos)), ({48 : U32} + (n % {10 : U32} : U32) : U32))
      +n = (n / {10 : U32} : U32)
      draw_u32.while_28(_fuel_28, (U32.is_gt(n, {0 : U32}) && P.U64.is_gt(pos, {P.U64{0, 0} : P.U64})), n, pos, buf, scale, x, canvas, y, color)

def draw_u32.if_25(cond: Bool, +pos: P.U64, +buf: List<&2, U32>, +scale: P.I32, +x: P.I32, +canvas: M_canvas.Canvas, +y: P.I32, +color: M_color.Rgba, +n: U32) -> Unit:
  match cond:
    case True{}:
      +pos = {P.U64{0, 9} : P.U64}
      +buf = P.List.set_at(U32, buf, U32.to_nat({9 : U32}), {48 : U32})
      +advance = P.I32.mul(P.I32.from_u32(6), scale)
      +i = pos
      +cx = x
      draw_u32.while_26(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 10} : P.U64}), i, canvas, buf, cx, y, scale, color, advance)
    case False{}:
      draw_u32.while_28(U32.to_nat(65536), (U32.is_gt(n, {0 : U32}) && P.U64.is_gt(pos, {P.U64{0, 0} : P.U64})), n, pos, buf, scale, x, canvas, y, color)

def draw_u32.if_24(cond: Bool, +val: U32, +scale: P.I32, +x: P.I32, +canvas: M_canvas.Canvas, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +buf = P.List.repeat(U32, {10 : U32}, {48 : U32})
      +n = val
      +pos = {P.U64{0, 10} : P.U64}
      draw_u32.if_25(U32.is_eq(n, {0 : U32}), pos, buf, scale, x, canvas, y, color, n)

def draw_u32(+canvas: M_canvas.Canvas, +val: U32, +x: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba) -> Unit:
  draw_u32.if_24((P.I32.is_le(scale, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), val, scale, x, canvas, y, color)

def draw_text_shadow.if_32(cond: Bool, +canvas: M_canvas.Canvas, +text: List<&2, U32>, +x: P.I32, +scale: P.I32, +y: P.I32, +shadow: M_color.Rgba, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      _ = draw_text(canvas, text, P.I32.add(x, scale), P.I32.add(y, scale), scale, shadow)
      draw_text(canvas, text, x, y, scale, color)

def draw_text_shadow(+canvas: M_canvas.Canvas, +text: List<&2, U32>, +x: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +shadow: M_color.Rgba) -> Unit:
  draw_text_shadow.if_32(P.I32.is_le(scale, P.I32.from_u32(0)), canvas, text, x, scale, y, shadow, color)

def draw_text_centered_shadow(+canvas: M_canvas.Canvas, +text: List<&2, U32>, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +shadow: M_color.Rgba) -> Unit:
  +w = measure_text_width(P.U64.from_u32(P.List.len_u32(U32, text)), scale)
  draw_text_shadow(canvas, text, P.I32.sub(cx, P.I32.div(w, P.I32.from_u32(2))), y, scale, color, shadow)

def fit_text_scale.if_35(cond: Bool, +max_scale: P.I32) -> P.I32:
  match cond:
    case True{}:
      max_scale
    case False{}:
      P.I32.from_u32(1)

def fit_text_scale.if_39(cond: Bool, +max_scale: P.I32, +fit: P.I64) -> P.I32:
  match cond:
    case True{}:
      max_scale
    case False{}:
      P.I64.to_i32(fit)

def fit_text_scale.if_38(cond: Bool, +fit: P.I64, +max_scale: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      fit_text_scale.if_39(P.I64.is_ge(fit, P.I64.from_i32(max_scale)), max_scale, fit)

def fit_text_scale.if_37(cond: Bool, +max_scale: P.I32, +max_width: P.I32, +base: P.I64) -> P.I32:
  match cond:
    case True{}:
      max_scale
    case False{}:
      +fit = P.I64.div(P.I64.from_i32(max_width), base)
      fit_text_scale.if_38(P.I64.is_le(fit, {P.I64{0, 1} : P.I64}), fit, max_scale)

def fit_text_scale.if_36(cond: Bool, +text_len: P.U64, +max_scale: P.I32, +max_width: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      +base = P.I64.sub(P.I64.mul(P.I64.from_u64(text_len), {P.I64{0, 6} : P.I64}), {P.I64{0, 1} : P.I64})
      fit_text_scale.if_37(P.I64.is_le(base, {P.I64{0, 0} : P.I64}), max_scale, max_width, base)

def fit_text_scale.if_34(cond: Bool, +max_width: P.I32, +max_scale: P.I32, +text_len: P.U64) -> P.I32:
  match cond:
    case True{}:
      fit_text_scale.if_35(P.I32.is_ge(max_width, P.I32.from_u32(0)), max_scale)
    case False{}:
      fit_text_scale.if_36(P.I32.is_le(max_width, P.I32.from_u32(0)), text_len, max_scale, max_width)

def fit_text_scale.if_33(cond: Bool, +text_len: P.U64, +max_width: P.I32, +max_scale: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      fit_text_scale.if_34(P.U64.is_eq(text_len, {P.U64{0, 0} : P.U64}), max_width, max_scale, text_len)

def fit_text_scale(+text_len: P.U64, +max_width: P.I32, +max_scale: P.I32) -> P.I32:
  fit_text_scale.if_33(P.I32.is_le(max_scale, P.I32.from_u32(1)), text_len, max_width, max_scale)

def glyph_bit.if_40(cond: Bool, +bits: P.U64, +row: P.I32, +col: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +row_bits = P.U64.and(P.U64.shr(bits, P.U64.to_u32(P.U64.mul(P.I64.to_u64(P.I64.from_i32(row)), {P.U64{0, 8} : P.U64}))), {P.U64{0, 31} : P.U64})
      P.U64.is_ne(P.U64.and(row_bits, P.U64.shl({P.U64{0, 1} : P.U64}, P.U64.to_u32(P.I64.to_u64(P.I64.from_i32(P.I32.sub(P.I32.from_u32(4), col)))))), {P.U64{0, 0} : P.U64})

def glyph_bit(+bits: P.U64, +col: P.I32, +row: P.I32) -> Bool:
  glyph_bit.if_40((((P.I32.is_lt(col, P.I32.from_u32(0)) || P.I32.is_ge(col, P.I32.from_u32(5))) || P.I32.is_lt(row, P.I32.from_u32(0))) || P.I32.is_ge(row, P.I32.from_u32(7))), bits, row, col)

def draw_set_cell_smooth.while_exit_42(+dy: P.I32, +scale: P.I32, +up: Bool, +lt: Bool, +last: P.I32, +rt: Bool, +dn: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +corner_col: M_color.Rgba, +color: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_set_cell_smooth.while_exit_44(+dx: P.I32, +scale: P.I32, +dy: P.I32, +up: Bool, +lt: Bool, +last: P.I32, +rt: Bool, +dn: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +corner_col: M_color.Rgba, +color: M_color.Rgba, +_fuel_41: Nat) -> Unit:
  +dy = P.I32.add(dy, P.I32.from_u32(1))
  draw_set_cell_smooth.while_41(_fuel_41, P.I32.is_lt(dy, scale), dy, scale, up, lt, last, rt, dn, canvas, px, py, corner_col, color)

def draw_set_cell_smooth.if_45(cond: Bool, +corner_col: M_color.Rgba, +color: M_color.Rgba) -> M_color.Rgba:
  match cond:
    case True{}:
      corner_col
    case False{}:
      color

def draw_set_cell_smooth.while_43(_fuel_43: Nat, _cond: Bool, +dx: P.I32, +scale: P.I32, +dy: P.I32, +up: Bool, +lt: Bool, +last: P.I32, +rt: Bool, +dn: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +corner_col: M_color.Rgba, +color: M_color.Rgba, +_fuel_41: Nat) -> Unit:
  match _fuel_43 _cond:
    case 0n _:
      draw_set_cell_smooth.while_exit_44(dx, scale, dy, up, lt, last, rt, dn, canvas, px, py, corner_col, color, _fuel_41)
    case 1n+_ False{}:
      draw_set_cell_smooth.while_exit_44(dx, scale, dy, up, lt, last, rt, dn, canvas, px, py, corner_col, color, _fuel_41)
    case 1n+_fuel_43 True{}:
      +chamfer = ((((((P.I32.is_eq(dx, P.I32.from_u32(0)) && P.I32.is_eq(dy, P.I32.from_u32(0))) && Bool.not(up)) && Bool.not(lt)) || (((P.I32.is_eq(dx, last) && P.I32.is_eq(dy, P.I32.from_u32(0))) && Bool.not(up)) && Bool.not(rt))) || (((P.I32.is_eq(dx, P.I32.from_u32(0)) && P.I32.is_eq(dy, last)) && Bool.not(dn)) && Bool.not(lt))) || (((P.I32.is_eq(dx, last) && P.I32.is_eq(dy, last)) && Bool.not(dn)) && Bool.not(rt)))
      _ = M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, dx), P.I32.add(py, dy), draw_set_cell_smooth.if_45(chamfer, corner_col, color))
      +dx = P.I32.add(dx, P.I32.from_u32(1))
      draw_set_cell_smooth.while_43(_fuel_43, P.I32.is_lt(dx, scale), dx, scale, dy, up, lt, last, rt, dn, canvas, px, py, corner_col, color, _fuel_41)

@unsafe def draw_set_cell_smooth.while_41(_fuel_41: Nat, _cond: Bool, +dy: P.I32, +scale: P.I32, +up: Bool, +lt: Bool, +last: P.I32, +rt: Bool, +dn: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +corner_col: M_color.Rgba, +color: M_color.Rgba) -> Unit:
  match _fuel_41 _cond:
    case 0n _:
      draw_set_cell_smooth.while_exit_42(dy, scale, up, lt, last, rt, dn, canvas, px, py, corner_col, color)
    case 1n+_ False{}:
      draw_set_cell_smooth.while_exit_42(dy, scale, up, lt, last, rt, dn, canvas, px, py, corner_col, color)
    case 1n+_fuel_41 True{}:
      +dx = P.I32.from_u32(0)
      draw_set_cell_smooth.while_43(U32.to_nat(65536), P.I32.is_lt(dx, scale), dx, scale, dy, up, lt, last, rt, dn, canvas, px, py, corner_col, color, _fuel_41)

def draw_set_cell_smooth(+canvas: M_canvas.Canvas, +bits: P.U64, +col: P.I32, +row: P.I32, +px: P.I32, +py: P.I32, +scale: P.I32, +color: M_color.Rgba) -> Unit:
  +up = glyph_bit(bits, col, P.I32.sub(row, P.I32.from_u32(1)))
  +dn = glyph_bit(bits, col, P.I32.add(row, P.I32.from_u32(1)))
  +lt = glyph_bit(bits, P.I32.sub(col, P.I32.from_u32(1)), row)
  +rt = glyph_bit(bits, P.I32.add(col, P.I32.from_u32(1)), row)
  +corner_col = M_color.Rgba.with_alpha(color, ((M_color.Rgba.get_a(color) * {2 : U32} : U32) / {3 : U32} : U32))
  +last = P.I32.sub(scale, P.I32.from_u32(1))
  +dy = P.I32.from_u32(0)
  draw_set_cell_smooth.while_41(U32.to_nat(65536), P.I32.is_lt(dy, scale), dy, scale, up, lt, last, rt, dn, canvas, px, py, corner_col, color)

def draw_empty_cell_aa.if_49(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), P.I32.add(py, last), soft)
    case False{}:
      Unit{}

def draw_empty_cell_aa.if_50(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), P.I32.add(py, last), soft)
    case False{}:
      Unit{}

def draw_empty_cell_aa.if_48(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +last: P.I32, +soft: M_color.Rgba, +dn: Bool, +rt: Bool) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, P.I32.add(py, last), soft)
      draw_empty_cell_aa.if_49((dn && rt), canvas, px, last, py, soft)
    case False{}:
      draw_empty_cell_aa.if_50((dn && rt), canvas, px, last, py, soft)

def draw_empty_cell_aa.if_52(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), P.I32.add(py, last), soft)
    case False{}:
      Unit{}

def draw_empty_cell_aa.if_53(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), P.I32.add(py, last), soft)
    case False{}:
      Unit{}

def draw_empty_cell_aa.if_51(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +last: P.I32, +soft: M_color.Rgba, +dn: Bool, +rt: Bool) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, P.I32.add(py, last), soft)
      draw_empty_cell_aa.if_52((dn && rt), canvas, px, last, py, soft)
    case False{}:
      draw_empty_cell_aa.if_53((dn && rt), canvas, px, last, py, soft)

def draw_empty_cell_aa.if_47(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba, +dn: Bool, +lt: Bool, +rt: Bool) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), py, soft)
      draw_empty_cell_aa.if_48((dn && lt), canvas, px, py, last, soft, dn, rt)
    case False{}:
      draw_empty_cell_aa.if_51((dn && lt), canvas, px, py, last, soft, dn, rt)

def draw_empty_cell_aa.if_56(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), P.I32.add(py, last), soft)
    case False{}:
      Unit{}

def draw_empty_cell_aa.if_57(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), P.I32.add(py, last), soft)
    case False{}:
      Unit{}

def draw_empty_cell_aa.if_55(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +last: P.I32, +soft: M_color.Rgba, +dn: Bool, +rt: Bool) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, P.I32.add(py, last), soft)
      draw_empty_cell_aa.if_56((dn && rt), canvas, px, last, py, soft)
    case False{}:
      draw_empty_cell_aa.if_57((dn && rt), canvas, px, last, py, soft)

def draw_empty_cell_aa.if_59(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), P.I32.add(py, last), soft)
    case False{}:
      Unit{}

def draw_empty_cell_aa.if_60(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), P.I32.add(py, last), soft)
    case False{}:
      Unit{}

def draw_empty_cell_aa.if_58(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +last: P.I32, +soft: M_color.Rgba, +dn: Bool, +rt: Bool) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, P.I32.add(py, last), soft)
      draw_empty_cell_aa.if_59((dn && rt), canvas, px, last, py, soft)
    case False{}:
      draw_empty_cell_aa.if_60((dn && rt), canvas, px, last, py, soft)

def draw_empty_cell_aa.if_54(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +last: P.I32, +py: P.I32, +soft: M_color.Rgba, +dn: Bool, +lt: Bool, +rt: Bool) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, P.I32.add(px, last), py, soft)
      draw_empty_cell_aa.if_55((dn && lt), canvas, px, py, last, soft, dn, rt)
    case False{}:
      draw_empty_cell_aa.if_58((dn && lt), canvas, px, py, last, soft, dn, rt)

def draw_empty_cell_aa.if_46(cond: Bool, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +soft: M_color.Rgba, +up: Bool, +rt: Bool, +last: P.I32, +dn: Bool, +lt: Bool) -> Unit:
  match cond:
    case True{}:
      _ = M_canvas.Canvas.blend_pixel(canvas, px, py, soft)
      draw_empty_cell_aa.if_47((up && rt), canvas, px, last, py, soft, dn, lt, rt)
    case False{}:
      draw_empty_cell_aa.if_54((up && rt), canvas, px, last, py, soft, dn, lt, rt)

def draw_empty_cell_aa(+canvas: M_canvas.Canvas, +bits: P.U64, +col: P.I32, +row: P.I32, +px: P.I32, +py: P.I32, +scale: P.I32, +soft: M_color.Rgba) -> Unit:
  +up = glyph_bit(bits, col, P.I32.sub(row, P.I32.from_u32(1)))
  +dn = glyph_bit(bits, col, P.I32.add(row, P.I32.from_u32(1)))
  +lt = glyph_bit(bits, P.I32.sub(col, P.I32.from_u32(1)), row)
  +rt = glyph_bit(bits, P.I32.add(col, P.I32.from_u32(1)), row)
  +last = P.I32.sub(scale, P.I32.from_u32(1))
  draw_empty_cell_aa.if_46((up && lt), canvas, px, py, soft, up, rt, last, dn, lt)

def draw_char_smooth.while_exit_65(+row: P.I32, +x: P.I32, +scale: P.I32, +y: P.I32, +bits: P.U64, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +soft: M_color.Rgba) -> Unit:
  Unit{}

@unsafe def draw_char_smooth.while_exit_67(+col: P.I32, +x: P.I32, +scale: P.I32, +y: P.I32, +row: P.I32, +bits: P.U64, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +soft: M_color.Rgba, +_fuel_64: Nat) -> Unit:
  +row = P.I32.add(row, P.I32.from_u32(1))
  draw_char_smooth.while_64(_fuel_64, P.I32.is_lt(row, P.I32.from_u32(7)), row, x, scale, y, bits, canvas, color, soft)

@unsafe def draw_char_smooth.if_68(cond: Bool, +canvas: M_canvas.Canvas, +bits: P.U64, +col: P.I32, +row: P.I32, +px: P.I32, +py: P.I32, +scale: P.I32, +color: M_color.Rgba, +_fuel_66: Nat, +x: P.I32, +y: P.I32, +soft: M_color.Rgba, +_fuel_64: Nat) -> Unit:
  match cond:
    case True{}:
      _ = draw_set_cell_smooth(canvas, bits, col, row, px, py, scale, color)
      +col = P.I32.add(col, P.I32.from_u32(1))
      draw_char_smooth.while_66(_fuel_66, P.I32.is_lt(col, P.I32.from_u32(5)), col, x, scale, y, row, bits, canvas, color, soft, _fuel_64)
    case False{}:
      _ = draw_empty_cell_aa(canvas, bits, col, row, px, py, scale, soft)
      +col = P.I32.add(col, P.I32.from_u32(1))
      draw_char_smooth.while_66(_fuel_66, P.I32.is_lt(col, P.I32.from_u32(5)), col, x, scale, y, row, bits, canvas, color, soft, _fuel_64)

@unsafe def draw_char_smooth.while_66(_fuel_66: Nat, _cond: Bool, +col: P.I32, +x: P.I32, +scale: P.I32, +y: P.I32, +row: P.I32, +bits: P.U64, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +soft: M_color.Rgba, +_fuel_64: Nat) -> Unit:
  match _fuel_66 _cond:
    case 0n _:
      draw_char_smooth.while_exit_67(col, x, scale, y, row, bits, canvas, color, soft, _fuel_64)
    case 1n+_ False{}:
      draw_char_smooth.while_exit_67(col, x, scale, y, row, bits, canvas, color, soft, _fuel_64)
    case 1n+_fuel_66 True{}:
      +px = P.I32.add(x, P.I32.mul(col, scale))
      +py = P.I32.add(y, P.I32.mul(row, scale))
      draw_char_smooth.if_68(glyph_bit(bits, col, row), canvas, bits, col, row, px, py, scale, color, _fuel_66, x, y, soft, _fuel_64)

@unsafe def draw_char_smooth.while_64(_fuel_64: Nat, _cond: Bool, +row: P.I32, +x: P.I32, +scale: P.I32, +y: P.I32, +bits: P.U64, +canvas: M_canvas.Canvas, +color: M_color.Rgba, +soft: M_color.Rgba) -> Unit:
  match _fuel_64 _cond:
    case 0n _:
      draw_char_smooth.while_exit_65(row, x, scale, y, bits, canvas, color, soft)
    case 1n+_ False{}:
      draw_char_smooth.while_exit_65(row, x, scale, y, bits, canvas, color, soft)
    case 1n+_fuel_64 True{}:
      +col = P.I32.from_u32(0)
      draw_char_smooth.while_66(U32.to_nat(65536), P.I32.is_lt(col, P.I32.from_u32(5)), col, x, scale, y, row, bits, canvas, color, soft, _fuel_64)

def draw_char_smooth.if_63(cond: Bool, +color: M_color.Rgba, +x: P.I32, +scale: P.I32, +y: P.I32, +bits: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +soft = M_color.Rgba.with_alpha(color, (M_color.Rgba.get_a(color) / {2 : U32} : U32))
      +row = P.I32.from_u32(0)
      draw_char_smooth.while_64(U32.to_nat(65536), P.I32.is_lt(row, P.I32.from_u32(7)), row, x, scale, y, bits, canvas, color, soft)

def draw_char_smooth.if_62(cond: Bool, +canvas: M_canvas.Canvas, +ch: U32, +x: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      _ = draw_char(canvas, ch, x, y, scale, color)
      Unit{}
    case False{}:
      +bits = glyph_bitmap(ch)
      draw_char_smooth.if_63(P.U64.is_eq(bits, {P.U64{0, 0} : P.U64}), color, x, scale, y, bits, canvas)

def draw_char_smooth.if_61(cond: Bool, +scale: P.I32, +canvas: M_canvas.Canvas, +ch: U32, +x: P.I32, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      draw_char_smooth.if_62(P.I32.is_lt(scale, P.I32.from_u32(2)), canvas, ch, x, y, scale, color)

def draw_char_smooth(+canvas: M_canvas.Canvas, +ch: U32, +x: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba) -> Unit:
  draw_char_smooth.if_61((P.I32.is_le(scale, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), scale, canvas, ch, x, y, color)

def draw_text_smooth.while_exit_71(+i: P.U64, +text: List<&2, U32>, +canvas: M_canvas.Canvas, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +advance: P.I32) -> Unit:
  Unit{}

def draw_text_smooth.while_70(_fuel_70: Nat, _cond: Bool, +i: P.U64, +text: List<&2, U32>, +canvas: M_canvas.Canvas, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +advance: P.I32) -> Unit:
  match _fuel_70 _cond:
    case 0n _:
      draw_text_smooth.while_exit_71(i, text, canvas, cx, y, scale, color, advance)
    case 1n+_ False{}:
      draw_text_smooth.while_exit_71(i, text, canvas, cx, y, scale, color, advance)
    case 1n+_fuel_70 True{}:
      _ = draw_char_smooth(canvas, P.List.get_u32(text, P.U64.to_u32(i)), cx, y, scale, color)
      +cx = P.I32.add(cx, advance)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_text_smooth.while_70(_fuel_70, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, canvas, cx, y, scale, color, advance)

def draw_text_smooth.if_69(cond: Bool, +scale: P.I32, +x: P.I32, +text: List<&2, U32>, +canvas: M_canvas.Canvas, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +advance = P.I32.mul(P.I32.from_u32(6), scale)
      +i = {P.U64{0, 0} : P.U64}
      +cx = x
      draw_text_smooth.while_70(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, canvas, cx, y, scale, color, advance)

def draw_text_smooth(+canvas: M_canvas.Canvas, +text: List<&2, U32>, +x: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba) -> Unit:
  draw_text_smooth.if_69((P.I32.is_le(scale, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})), scale, x, text, canvas, y, color)

def draw_text_centered_smooth.if_73(cond: Bool, +canvas: M_canvas.Canvas, +text: List<&2, U32>, +x: P.I32, +scale: P.I32, +y: P.I32, +shadow: M_color.Rgba, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      _ = draw_text_smooth(canvas, text, P.I32.add(x, scale), P.I32.add(y, scale), scale, shadow)
      draw_text_smooth(canvas, text, x, y, scale, color)
    case False{}:
      draw_text_smooth(canvas, text, x, y, scale, color)

def draw_text_centered_smooth.if_72(cond: Bool, +text: List<&2, U32>, +scale: P.I32, +cx: P.I32, +shadow: M_color.Rgba, +canvas: M_canvas.Canvas, +y: P.I32, +color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +w = measure_text_width(P.U64.from_u32(P.List.len_u32(U32, text)), scale)
      +x = P.I32.sub(cx, P.I32.div(w, P.I32.from_u32(2)))
      draw_text_centered_smooth.if_73(U32.is_gt(M_color.Rgba.get_a(shadow), {0 : U32}), canvas, text, x, scale, y, shadow, color)

def draw_text_centered_smooth(+canvas: M_canvas.Canvas, +text: List<&2, U32>, +cx: P.I32, +y: P.I32, +scale: P.I32, +color: M_color.Rgba, +shadow: M_color.Rgba) -> Unit:
  draw_text_centered_smooth.if_72(P.I32.is_le(scale, P.I32.from_u32(0)), text, scale, cx, shadow, canvas, y, color)

def find_wrap_end.while_exit_77(+k: P.U64, +start: P.U64, +text: List<&2, U32>, +limit: P.U64) -> P.U64:
  limit

def find_wrap_end.if_81(cond: Bool, +end: P.U64, +k: P.U64, +start: P.U64, +text: List<&2, U32>, +limit: P.U64) -> P.U64:
  match cond:
    case True{}:
      end
    case False{}:
      find_wrap_end.while_exit_77(k, start, text, limit)

def find_wrap_end.while_exit_80(+end: P.U64, +start: P.U64, +text: List<&2, U32>, +k: P.U64, +limit: P.U64) -> P.U64:
  find_wrap_end.if_81(P.U64.is_gt(end, start), end, k, start, text, limit)

def find_wrap_end.while_79(_fuel_79: Nat, _cond: Bool, +end: P.U64, +start: P.U64, +text: List<&2, U32>, +k: P.U64, +limit: P.U64) -> P.U64:
  match _fuel_79 _cond:
    case 0n _:
      find_wrap_end.while_exit_80(end, start, text, k, limit)
    case 1n+_ False{}:
      find_wrap_end.while_exit_80(end, start, text, k, limit)
    case 1n+_fuel_79 True{}:
      +end = P.U64.sub(end, {P.U64{0, 1} : P.U64})
      find_wrap_end.while_79(_fuel_79, (P.U64.is_gt(end, start) && U32.is_eq(P.List.get_u32(text, P.U64.to_u32(P.U64.sub(end, {P.U64{0, 1} : P.U64}))), {32 : U32})), end, start, text, k, limit)

@unsafe def find_wrap_end.if_78(cond: Bool, +k: P.U64, +start: P.U64, +text: List<&2, U32>, +limit: P.U64, +_fuel_76: Nat) -> P.U64:
  match cond:
    case True{}:
      +end = P.U64.sub(k, {P.U64{0, 1} : P.U64})
      find_wrap_end.while_79(U32.to_nat(65536), (P.U64.is_gt(end, start) && U32.is_eq(P.List.get_u32(text, P.U64.to_u32(P.U64.sub(end, {P.U64{0, 1} : P.U64}))), {32 : U32})), end, start, text, k, limit)
    case False{}:
      +k = P.U64.sub(k, {P.U64{0, 1} : P.U64})
      find_wrap_end.while_76(_fuel_76, P.U64.is_gt(k, start), k, start, text, limit)

@unsafe def find_wrap_end.while_76(_fuel_76: Nat, _cond: Bool, +k: P.U64, +start: P.U64, +text: List<&2, U32>, +limit: P.U64) -> P.U64:
  match _fuel_76 _cond:
    case 0n _:
      find_wrap_end.while_exit_77(k, start, text, limit)
    case 1n+_ False{}:
      find_wrap_end.while_exit_77(k, start, text, limit)
    case 1n+_fuel_76 True{}:
      find_wrap_end.if_78(U32.is_eq(P.List.get_u32(text, P.U64.to_u32(P.U64.sub(k, {P.U64{0, 1} : P.U64}))), {32 : U32}), k, start, text, limit, _fuel_76)

def find_wrap_end.if_75(cond: Bool, +limit: P.U64, +start: P.U64, +text: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      limit
    case False{}:
      +k = limit
      find_wrap_end.while_76(U32.to_nat(65536), P.U64.is_gt(k, start), k, start, text, limit)

def find_wrap_end.if_74(cond: Bool, +text: List<&2, U32>, +start: P.U64, +max_chars: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(U32, text))
    case False{}:
      +limit = P.U64.add(start, max_chars)
      find_wrap_end.if_75((P.U64.is_lt(limit, P.U64.from_u32(P.List.len_u32(U32, text))) && U32.is_eq(P.List.get_u32(text, P.U64.to_u32(limit)), {32 : U32})), limit, start, text)

def find_wrap_end(+text: List<&2, U32>, +start: P.U64, +max_chars: P.U64) -> P.U64:
  +rem = P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, text)), start)
  find_wrap_end.if_74(P.U64.is_le(rem, max_chars), text, start, max_chars)

def skip_spaces.while_exit_83(+pos: P.U64, +text: List<&2, U32>) -> P.U64:
  pos

def skip_spaces.while_82(_fuel_82: Nat, _cond: Bool, +pos: P.U64, +text: List<&2, U32>) -> P.U64:
  match _fuel_82 _cond:
    case 0n _:
      skip_spaces.while_exit_83(pos, text)
    case 1n+_ False{}:
      skip_spaces.while_exit_83(pos, text)
    case 1n+_fuel_82 True{}:
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      skip_spaces.while_82(_fuel_82, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, text))) && U32.is_eq(P.List.get_u32(text, P.U64.to_u32(pos)), {32 : U32})), pos, text)

def skip_spaces(+text: List<&2, U32>, +pos: P.U64) -> P.U64:
  skip_spaces.while_82(U32.to_nat(65536), (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, text))) && U32.is_eq(P.List.get_u32(text, P.U64.to_u32(pos)), {32 : U32})), pos, text)

def draw_text_wrapped.if_85(cond: Bool, +raw_max: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 1} : P.U64}
    case False{}:
      P.I64.to_u64(raw_max)

def draw_text_wrapped.if_86(cond: Bool, +line_gap: P.I32) -> P.I32:
  match cond:
    case True{}:
      line_gap
    case False{}:
      P.I32.from_u32(0)

def draw_text_wrapped.if_89(cond: Bool, +lines: P.I32, +line_h: P.I32, +gap: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      P.I32.add(P.I32.mul(lines, line_h), P.I32.mul(P.I32.sub(lines, P.I32.from_u32(1)), gap))

def draw_text_wrapped.while_exit_88(+pos: P.U64, +text: List<&2, U32>, +max_chars: P.U64, +color: M_color.Rgba, +canvas: M_canvas.Canvas, +x: P.I32, +cur_y: P.I32, +scale: P.I32, +lines: P.I32, +step_y: P.I32, +line_h: P.I32, +gap: P.I32) -> P.I32:
  draw_text_wrapped.if_89(P.I32.is_eq(lines, P.I32.from_u32(0)), lines, line_h, gap)

@unsafe def draw_text_wrapped.if_90(cond: Bool, +canvas: M_canvas.Canvas, +slice: List<&2, U32>, +x: P.I32, +cur_y: P.I32, +scale: P.I32, +color: M_color.Rgba, +pos: P.U64, +text: List<&2, U32>, +end: P.U64, +lines: P.I32, +step_y: P.I32, +_fuel_87: Nat, +max_chars: P.U64, +line_h: P.I32, +gap: P.I32) -> P.I32:
  match cond:
    case True{}:
      _ = draw_text_smooth(canvas, slice, x, cur_y, scale, color)
      +pos = skip_spaces(text, end)
      +lines = P.I32.add(lines, P.I32.from_u32(1))
      +cur_y = P.I32.add(cur_y, step_y)
      draw_text_wrapped.while_87(_fuel_87, P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, text))), pos, text, max_chars, color, canvas, x, cur_y, scale, lines, step_y, line_h, gap)
    case False{}:
      +pos = skip_spaces(text, end)
      +lines = P.I32.add(lines, P.I32.from_u32(1))
      +cur_y = P.I32.add(cur_y, step_y)
      draw_text_wrapped.while_87(_fuel_87, P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, text))), pos, text, max_chars, color, canvas, x, cur_y, scale, lines, step_y, line_h, gap)

@unsafe def draw_text_wrapped.while_87(_fuel_87: Nat, _cond: Bool, +pos: P.U64, +text: List<&2, U32>, +max_chars: P.U64, +color: M_color.Rgba, +canvas: M_canvas.Canvas, +x: P.I32, +cur_y: P.I32, +scale: P.I32, +lines: P.I32, +step_y: P.I32, +line_h: P.I32, +gap: P.I32) -> P.I32:
  match _fuel_87 _cond:
    case 0n _:
      draw_text_wrapped.while_exit_88(pos, text, max_chars, color, canvas, x, cur_y, scale, lines, step_y, line_h, gap)
    case 1n+_ False{}:
      draw_text_wrapped.while_exit_88(pos, text, max_chars, color, canvas, x, cur_y, scale, lines, step_y, line_h, gap)
    case 1n+_fuel_87 True{}:
      +end = find_wrap_end(text, pos, max_chars)
      +slice = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, text, P.U64.to_u32(pos))), P.U64.to_u32(P.U64.sub(end, pos))))
      draw_text_wrapped.if_90(U32.is_gt(M_color.Rgba.get_a(color), {0 : U32}), canvas, slice, x, cur_y, scale, color, pos, text, end, lines, step_y, _fuel_87, max_chars, line_h, gap)

def draw_text_wrapped.if_84(cond: Bool, +max_width: P.I32, +scale: P.I32, +line_gap: P.I32, +y: P.I32, +text: List<&2, U32>, +color: M_color.Rgba, +canvas: M_canvas.Canvas, +x: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      +raw_max = P.I64.div(P.I64.add(P.I64.from_i32(max_width), P.I64.from_i32(scale)), P.I64.mul({P.I64{0, 6} : P.I64}, P.I64.from_i32(scale)))
      +max_chars = draw_text_wrapped.if_85(P.I64.is_lt(raw_max, {P.I64{0, 1} : P.I64}), raw_max)
      +gap = draw_text_wrapped.if_86(P.I32.is_gt(line_gap, P.I32.from_u32(0)), line_gap)
      +line_h = P.I32.mul(P.I32.from_u32(7), scale)
      +step_y = P.I32.add(line_h, gap)
      +pos = {P.U64{0, 0} : P.U64}
      +cur_y = y
      +lines = P.I32.from_u32(0)
      draw_text_wrapped.while_87(U32.to_nat(65536), P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, text))), pos, text, max_chars, color, canvas, x, cur_y, scale, lines, step_y, line_h, gap)

def draw_text_wrapped(+canvas: M_canvas.Canvas, +text: List<&2, U32>, +x: P.I32, +y: P.I32, +max_width: P.I32, +scale: P.I32, +line_gap: P.I32, +color: M_color.Rgba) -> P.I32:
  draw_text_wrapped.if_84(((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, text)), {P.U64{0, 0} : P.U64}) || P.I32.is_le(scale, P.I32.from_u32(0))) || P.I32.is_le(max_width, P.I32.from_u32(0))), max_width, scale, line_gap, y, text, color, canvas, x)
