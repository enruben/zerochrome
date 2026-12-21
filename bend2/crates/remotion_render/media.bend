import Base
import ../../rt/prim.bend as P
import ./canvas.bend as M_canvas
import ./color.bend as M_color

type PpmInfo is Data:
  PpmInfo{width: U32, height: U32, data_offset: P.U64}

def PpmInfo.get_width(s: PpmInfo) -> U32:
  match s:
    case PpmInfo{width, _, _}:
      width

def PpmInfo.get_height(s: PpmInfo) -> U32:
  match s:
    case PpmInfo{_, height, _}:
      height

def PpmInfo.get_data_offset(s: PpmInfo) -> P.U64:
  match s:
    case PpmInfo{_, _, data_offset}:
      data_offset

def is_ascii_ws(+b: U32) -> Bool:
  (((((U32.is_eq(b, {32 : U32}) || U32.is_eq(b, {9 : U32})) || U32.is_eq(b, {10 : U32})) || U32.is_eq(b, {13 : U32})) || U32.is_eq(b, {11 : U32})) || U32.is_eq(b, {12 : U32}))

def skip_ws_and_comments.while_exit_2(+pos: P.U64, +bytes: List<&2, U32>) -> P.U64:
  pos

@unsafe def skip_ws_and_comments.if_7(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +_fuel_1: Nat) -> P.U64:
  match cond:
    case True{}:
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      skip_ws_and_comments.while_1(_fuel_1, P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes)
    case False{}:
      skip_ws_and_comments.while_1(_fuel_1, P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes)

def skip_ws_and_comments.while_exit_6(+pos: P.U64, +bytes: List<&2, U32>, +_fuel_1: Nat) -> P.U64:
  skip_ws_and_comments.if_7(P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes, _fuel_1)

def skip_ws_and_comments.while_5(_fuel_5: Nat, _cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +_fuel_1: Nat) -> P.U64:
  match _fuel_5 _cond:
    case 0n _:
      skip_ws_and_comments.while_exit_6(pos, bytes, _fuel_1)
    case 1n+_ False{}:
      skip_ws_and_comments.while_exit_6(pos, bytes, _fuel_1)
    case 1n+_fuel_5 True{}:
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      skip_ws_and_comments.while_5(_fuel_5, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) && U32.is_ne(P.List.get_u32(bytes, P.U64.to_u32(pos)), {10 : U32})), pos, bytes, _fuel_1)

def skip_ws_and_comments.if_4(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +_fuel_1: Nat) -> P.U64:
  match cond:
    case True{}:
      skip_ws_and_comments.while_5(U32.to_nat(65536), (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) && U32.is_ne(P.List.get_u32(bytes, P.U64.to_u32(pos)), {10 : U32})), pos, bytes, _fuel_1)
    case False{}:
      skip_ws_and_comments.while_exit_2(pos, bytes)

@unsafe def skip_ws_and_comments.if_3(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +_fuel_1: Nat, +b: U32) -> P.U64:
  match cond:
    case True{}:
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      skip_ws_and_comments.while_1(_fuel_1, P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes)
    case False{}:
      skip_ws_and_comments.if_4(U32.is_eq(b, {35 : U32}), pos, bytes, _fuel_1)

@unsafe def skip_ws_and_comments.while_1(_fuel_1: Nat, _cond: Bool, +pos: P.U64, +bytes: List<&2, U32>) -> P.U64:
  match _fuel_1 _cond:
    case 0n _:
      skip_ws_and_comments.while_exit_2(pos, bytes)
    case 1n+_ False{}:
      skip_ws_and_comments.while_exit_2(pos, bytes)
    case 1n+_fuel_1 True{}:
      +b = P.List.get_u32(bytes, P.U64.to_u32(pos))
      skip_ws_and_comments.if_3(is_ascii_ws(b), pos, bytes, _fuel_1, b)

def skip_ws_and_comments(+bytes: List<&2, U32>, +start: P.U64) -> P.U64:
  +pos = start
  skip_ws_and_comments.while_1(U32.to_nat(65536), P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes)

def parse_u32_token.if_11(cond: Bool, +val: P.U64, +pos: P.U64) -> Maybe<&2, P.Tup2<U32, P.U64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup2<U32, P.U64>>}
    case False{}:
      {Some{P.Tup2{P.U64.to_u32(val), pos}} : Maybe<&2, P.Tup2<U32, P.U64>>}

def parse_u32_token.while_exit_10(+pos: P.U64, +bytes: List<&2, U32>, +val: P.U64, +digits: P.U64) -> Maybe<&2, P.Tup2<U32, P.U64>>:
  parse_u32_token.if_11(P.U64.is_eq(digits, {P.U64{0, 0} : P.U64}), val, pos)

@unsafe def parse_u32_token.if_13(cond: Bool, +digits: P.U64, +pos: P.U64, +bytes: List<&2, U32>, +_fuel_9: Nat, +val: P.U64) -> Maybe<&2, P.Tup2<U32, P.U64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup2<U32, P.U64>>}
    case False{}:
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      parse_u32_token.while_9(_fuel_9, P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes, val, digits)

def parse_u32_token.if_12(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +val: P.U64, +digits: P.U64, +b: U32, +_fuel_9: Nat) -> Maybe<&2, P.Tup2<U32, P.U64>>:
  match cond:
    case True{}:
      parse_u32_token.while_exit_10(pos, bytes, val, digits)
    case False{}:
      +val = P.U64.add(P.U64.mul(val, {P.U64{0, 10} : P.U64}), P.U64.from_u32((b - {48 : U32} : U32)))
      parse_u32_token.if_13(P.U64.is_gt(val, {P.U64{0, 4294967295} : P.U64}), digits, pos, bytes, _fuel_9, val)

@unsafe def parse_u32_token.while_9(_fuel_9: Nat, _cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +val: P.U64, +digits: P.U64) -> Maybe<&2, P.Tup2<U32, P.U64>>:
  match _fuel_9 _cond:
    case 0n _:
      parse_u32_token.while_exit_10(pos, bytes, val, digits)
    case 1n+_ False{}:
      parse_u32_token.while_exit_10(pos, bytes, val, digits)
    case 1n+_fuel_9 True{}:
      +b = P.List.get_u32(bytes, P.U64.to_u32(pos))
      parse_u32_token.if_12((U32.is_lt(b, {48 : U32}) || U32.is_gt(b, {57 : U32})), pos, bytes, val, digits, b, _fuel_9)

def parse_u32_token.if_8(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>) -> Maybe<&2, P.Tup2<U32, P.U64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup2<U32, P.U64>>}
    case False{}:
      +val = {P.U64{0, 0} : P.U64}
      +digits = {P.U64{0, 0} : P.U64}
      parse_u32_token.while_9(U32.to_nat(65536), P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes, val, digits)

def parse_u32_token(+bytes: List<&2, U32>, +start: P.U64) -> Maybe<&2, P.Tup2<U32, P.U64>>:
  +pos = skip_ws_and_comments(bytes, start)
  parse_u32_token.if_8(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes)

def parse_ppm.if_25(cond: Bool, +width: U32, +height: U32, +data_offset: P.U64) -> Maybe<&2, PpmInfo>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, PpmInfo>}
    case False{}:
      {Some{{PpmInfo{width, height, data_offset} : PpmInfo}} : Maybe<&2, PpmInfo>}

def parse_ppm.if_24(cond: Bool, +p3: P.U64, +bytes: List<&2, U32>, +width: U32, +height: U32) -> Maybe<&2, PpmInfo>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, PpmInfo>}
    case False{}:
      +data_offset = P.U64.add(p3, {P.U64{0, 1} : P.U64})
      +avail = P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), data_offset)
      +pixels = P.U64.mul(P.U64.from_u32(width), P.U64.from_u32(height))
      parse_ppm.if_25(P.U64.is_gt(pixels, P.U64.div(avail, {P.U64{0, 3} : P.U64})), width, height, data_offset)

def parse_ppm.unpack_23(tup: P.Tup2<U32, P.U64>, +bytes: List<&2, U32>, +width: U32, +height: U32) -> Maybe<&2, PpmInfo>:
  match tup:
    case P.Tup2{+maxval, +p3}:
      parse_ppm.if_24(((U32.is_ne(maxval, {255 : U32}) || P.U64.is_ge(p3, P.U64.from_u32(P.List.len_u32(U32, bytes)))) || Bool.not(is_ascii_ws(P.List.get_u32(bytes, P.U64.to_u32(p3))))), p3, bytes, width, height)

def parse_ppm.match_22(+scrut: Maybe<&2, P.Tup2<U32, P.U64>>, +v: P.Tup2<U32, P.U64>, +bytes: List<&2, U32>, +width: U32, +height: U32) -> Maybe<&2, PpmInfo>:
  match scrut:
    case Some{+v}:
      parse_ppm.unpack_23(v, bytes, width, height)
    case None{}:
      {None{} : Maybe<&2, PpmInfo>}

def parse_ppm.if_21(cond: Bool, +bytes: List<&2, U32>, +p2: P.U64, +v: P.Tup2<U32, P.U64>, +width: U32, +height: U32) -> Maybe<&2, PpmInfo>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, PpmInfo>}
    case False{}:
      parse_ppm.match_22(parse_u32_token(bytes, p2), v, bytes, width, height)

def parse_ppm.unpack_20(tup: P.Tup2<U32, P.U64>, +bytes: List<&2, U32>, +v: P.Tup2<U32, P.U64>, +width: U32) -> Maybe<&2, PpmInfo>:
  match tup:
    case P.Tup2{+height, +p2}:
      parse_ppm.if_21(((U32.is_eq(height, {0 : U32}) || P.U64.is_ge(p2, P.U64.from_u32(P.List.len_u32(U32, bytes)))) || (Bool.not(is_ascii_ws(P.List.get_u32(bytes, P.U64.to_u32(p2)))) && U32.is_ne(P.List.get_u32(bytes, P.U64.to_u32(p2)), {35 : U32}))), bytes, p2, v, width, height)

def parse_ppm.match_19(+scrut: Maybe<&2, P.Tup2<U32, P.U64>>, +v: P.Tup2<U32, P.U64>, +bytes: List<&2, U32>, +width: U32) -> Maybe<&2, PpmInfo>:
  match scrut:
    case Some{+v}:
      parse_ppm.unpack_20(v, bytes, v, width)
    case None{}:
      {None{} : Maybe<&2, PpmInfo>}

def parse_ppm.if_18(cond: Bool, +bytes: List<&2, U32>, +p1: P.U64, +v: P.Tup2<U32, P.U64>, +width: U32) -> Maybe<&2, PpmInfo>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, PpmInfo>}
    case False{}:
      parse_ppm.match_19(parse_u32_token(bytes, p1), v, bytes, width)

def parse_ppm.unpack_17(tup: P.Tup2<U32, P.U64>, +bytes: List<&2, U32>, +v: P.Tup2<U32, P.U64>) -> Maybe<&2, PpmInfo>:
  match tup:
    case P.Tup2{+width, +p1}:
      parse_ppm.if_18(((U32.is_eq(width, {0 : U32}) || P.U64.is_ge(p1, P.U64.from_u32(P.List.len_u32(U32, bytes)))) || (Bool.not(is_ascii_ws(P.List.get_u32(bytes, P.U64.to_u32(p1)))) && U32.is_ne(P.List.get_u32(bytes, P.U64.to_u32(p1)), {35 : U32}))), bytes, p1, v, width)

def parse_ppm.match_16(+scrut: Maybe<&2, P.Tup2<U32, P.U64>>, +bytes: List<&2, U32>) -> Maybe<&2, PpmInfo>:
  match scrut:
    case Some{+v}:
      parse_ppm.unpack_17(v, bytes, v)
    case None{}:
      {None{} : Maybe<&2, PpmInfo>}

def parse_ppm.if_15(cond: Bool, +bytes: List<&2, U32>) -> Maybe<&2, PpmInfo>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, PpmInfo>}
    case False{}:
      parse_ppm.match_16(parse_u32_token(bytes, {P.U64{0, 2} : P.U64}), bytes)

def parse_ppm.if_14(cond: Bool, +bytes: List<&2, U32>) -> Maybe<&2, PpmInfo>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, PpmInfo>}
    case False{}:
      parse_ppm.if_15((Bool.not(is_ascii_ws(P.List.get_u32(bytes, {2 : U32}))) && U32.is_ne(P.List.get_u32(bytes, {2 : U32}), {35 : U32})), bytes)

def parse_ppm(+bytes: List<&2, U32>) -> Maybe<&2, PpmInfo>:
  parse_ppm.if_14(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 3} : P.U64}) || U32.is_ne(P.List.get_u32(bytes, {0 : U32}), {80 : U32})) || U32.is_ne(P.List.get_u32(bytes, {1 : U32}), {54 : U32})), bytes)

def min_i64.if_26(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i64(+a: P.I64, +b: P.I64) -> P.I64:
  min_i64.if_26(P.I64.is_lt(a, b), a, b)

def max_i64.if_27(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def max_i64(+a: P.I64, +b: P.I64) -> P.I64:
  max_i64.if_27(P.I64.is_gt(a, b), a, b)

def draw_ppm_row.while_exit_29(+dx: P.I64, +x_end: P.I64, +src_w: P.I64, +dst_w: P.I64, +row_off: P.U64, +ppm_bytes: List<&2, U32>, +alpha: U32, +canvas: M_canvas.Canvas, +dst_x: P.I64, +py: P.I32, +mode: M_color.BlendMode) -> Unit:
  Unit{}

@unsafe def draw_ppm_row.if_31(cond: Bool, +ppm_bytes: List<&2, U32>, +idx: P.U64, +alpha: U32, +canvas: M_canvas.Canvas, +dst_x: P.I64, +dx: P.I64, +py: P.I32, +mode: M_color.BlendMode, +x_end: P.I64, +_fuel_28: Nat, +src_w: P.I64, +dst_w: P.I64, +row_off: P.U64) -> Unit:
  match cond:
    case True{}:
      +c = M_color.Rgba.rgba(P.List.get_u32(ppm_bytes, P.U64.to_u32(idx)), P.List.get_u32(ppm_bytes, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(ppm_bytes, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), alpha)
      _ = M_canvas.Canvas.blend_pixel_mode(canvas, P.I64.to_i32(P.I64.add(dst_x, dx)), py, c, mode)
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_row.while_28(_fuel_28, P.I64.is_lt(dx, x_end), dx, x_end, src_w, dst_w, row_off, ppm_bytes, alpha, canvas, dst_x, py, mode)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_row.while_28(_fuel_28, P.I64.is_lt(dx, x_end), dx, x_end, src_w, dst_w, row_off, ppm_bytes, alpha, canvas, dst_x, py, mode)

@unsafe def draw_ppm_row.if_30(cond: Bool, +row_off: P.U64, +sx: P.I64, +ppm_bytes: List<&2, U32>, +alpha: U32, +canvas: M_canvas.Canvas, +dst_x: P.I64, +dx: P.I64, +py: P.I32, +mode: M_color.BlendMode, +x_end: P.I64, +_fuel_28: Nat, +src_w: P.I64, +dst_w: P.I64) -> Unit:
  match cond:
    case True{}:
      +idx = P.U64.add(row_off, P.U64.mul(P.I64.to_u64(sx), {P.U64{0, 3} : P.U64}))
      draw_ppm_row.if_31(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, ppm_bytes))), ppm_bytes, idx, alpha, canvas, dst_x, dx, py, mode, x_end, _fuel_28, src_w, dst_w, row_off)
    case False{}:
      +dx = P.I64.add(dx, {P.I64{0, 1} : P.I64})
      draw_ppm_row.while_28(_fuel_28, P.I64.is_lt(dx, x_end), dx, x_end, src_w, dst_w, row_off, ppm_bytes, alpha, canvas, dst_x, py, mode)

@unsafe def draw_ppm_row.while_28(_fuel_28: Nat, _cond: Bool, +dx: P.I64, +x_end: P.I64, +src_w: P.I64, +dst_w: P.I64, +row_off: P.U64, +ppm_bytes: List<&2, U32>, +alpha: U32, +canvas: M_canvas.Canvas, +dst_x: P.I64, +py: P.I32, +mode: M_color.BlendMode) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      draw_ppm_row.while_exit_29(dx, x_end, src_w, dst_w, row_off, ppm_bytes, alpha, canvas, dst_x, py, mode)
    case 1n+_ False{}:
      draw_ppm_row.while_exit_29(dx, x_end, src_w, dst_w, row_off, ppm_bytes, alpha, canvas, dst_x, py, mode)
    case 1n+_fuel_28 True{}:
      +sx = P.I64.div(P.I64.mul(dx, src_w), dst_w)
      draw_ppm_row.if_30((P.I64.is_ge(sx, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(sx, src_w)), row_off, sx, ppm_bytes, alpha, canvas, dst_x, dx, py, mode, x_end, _fuel_28, src_w, dst_w)

def draw_ppm_row(+canvas: M_canvas.Canvas, +ppm_bytes: List<&2, U32>, +row_off: P.U64, +src_w: P.I64, +dst_x: P.I64, +py: P.I32, +x_start: P.I64, +x_end: P.I64, +dst_w: P.I64, +alpha: U32, +mode: M_color.BlendMode) -> Unit:
  +dx = x_start
  draw_ppm_row.while_28(U32.to_nat(65536), P.I64.is_lt(dx, x_end), dx, x_end, src_w, dst_w, row_off, ppm_bytes, alpha, canvas, dst_x, py, mode)

def draw_ppm_scaled.while_exit_36(+dy: P.I64, +y_end: P.I64, +info: PpmInfo, +dh: P.I64, +canvas: M_canvas.Canvas, +ppm_bytes: List<&2, U32>, +dst_x: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +dw: P.I64, +alpha: U32, +mode: M_color.BlendMode) -> Bool:
  {True{} : Bool}

@unsafe def draw_ppm_scaled.if_37(cond: Bool, +info: PpmInfo, +sy: P.I64, +canvas: M_canvas.Canvas, +ppm_bytes: List<&2, U32>, +dst_x: P.I32, +dst_y: P.I32, +dy: P.I64, +x_start: P.I64, +x_end: P.I64, +dw: P.I64, +alpha: U32, +mode: M_color.BlendMode, +y_end: P.I64, +_fuel_35: Nat, +dh: P.I64) -> Bool:
  match cond:
    case True{}:
      +row_off = P.U64.add(PpmInfo.get_data_offset(info), P.U64.mul(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(PpmInfo.get_width(info))), {P.U64{0, 3} : P.U64}))
      _ = draw_ppm_row(canvas, ppm_bytes, row_off, P.I64.from_u32(PpmInfo.get_width(info)), P.I64.from_i32(dst_x), P.I64.to_i32(P.I64.add(P.I64.from_i32(dst_y), dy)), x_start, x_end, dw, alpha, mode)
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_ppm_scaled.while_35(_fuel_35, P.I64.is_lt(dy, y_end), dy, y_end, info, dh, canvas, ppm_bytes, dst_x, dst_y, x_start, x_end, dw, alpha, mode)
    case False{}:
      +dy = P.I64.add(dy, {P.I64{0, 1} : P.I64})
      draw_ppm_scaled.while_35(_fuel_35, P.I64.is_lt(dy, y_end), dy, y_end, info, dh, canvas, ppm_bytes, dst_x, dst_y, x_start, x_end, dw, alpha, mode)

@unsafe def draw_ppm_scaled.while_35(_fuel_35: Nat, _cond: Bool, +dy: P.I64, +y_end: P.I64, +info: PpmInfo, +dh: P.I64, +canvas: M_canvas.Canvas, +ppm_bytes: List<&2, U32>, +dst_x: P.I32, +dst_y: P.I32, +x_start: P.I64, +x_end: P.I64, +dw: P.I64, +alpha: U32, +mode: M_color.BlendMode) -> Bool:
  match _fuel_35 _cond:
    case 0n _:
      draw_ppm_scaled.while_exit_36(dy, y_end, info, dh, canvas, ppm_bytes, dst_x, dst_y, x_start, x_end, dw, alpha, mode)
    case 1n+_ False{}:
      draw_ppm_scaled.while_exit_36(dy, y_end, info, dh, canvas, ppm_bytes, dst_x, dst_y, x_start, x_end, dw, alpha, mode)
    case 1n+_fuel_35 True{}:
      +sy = P.I64.div(P.I64.mul(dy, P.I64.from_u32(PpmInfo.get_height(info))), dh)
      draw_ppm_scaled.if_37((P.I64.is_ge(sy, {P.I64{0, 0} : P.I64}) && U32.is_lt(P.I64.to_u32(sy), PpmInfo.get_height(info))), info, sy, canvas, ppm_bytes, dst_x, dst_y, dy, x_start, x_end, dw, alpha, mode, y_end, _fuel_35, dh)

def draw_ppm_scaled.if_34(cond: Bool, +dst_w: P.I32, +dst_h: P.I32, +dst_x: P.I32, +canvas: M_canvas.Canvas, +dst_y: P.I32, +info: PpmInfo, +ppm_bytes: List<&2, U32>, +alpha: U32, +mode: M_color.BlendMode) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +dw = P.I64.from_i32(dst_w)
      +dh = P.I64.from_i32(dst_h)
      +x_start = max_i64({P.I64{0, 0} : P.I64}, P.I64.neg(P.I64.from_i32(dst_x)))
      +x_end = min_i64(dw, P.I64.sub(P.I64.from_u32(M_canvas.Canvas.get_width(canvas)), P.I64.from_i32(dst_x)))
      +y_start = max_i64({P.I64{0, 0} : P.I64}, P.I64.neg(P.I64.from_i32(dst_y)))
      +y_end = min_i64(dh, P.I64.sub(P.I64.from_u32(M_canvas.Canvas.get_height(canvas)), P.I64.from_i32(dst_y)))
      +dy = y_start
      draw_ppm_scaled.while_35(U32.to_nat(65536), P.I64.is_lt(dy, y_end), dy, y_end, info, dh, canvas, ppm_bytes, dst_x, dst_y, x_start, x_end, dw, alpha, mode)

def draw_ppm_scaled.if_33(cond: Bool, +alpha: U32, +canvas: M_canvas.Canvas, +dst_w: P.I32, +dst_h: P.I32, +dst_x: P.I32, +dst_y: P.I32, +info: PpmInfo, +ppm_bytes: List<&2, U32>, +mode: M_color.BlendMode) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      draw_ppm_scaled.if_34(((U32.is_eq(alpha, {0 : U32}) || U32.is_eq(M_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(M_canvas.Canvas.get_height(canvas), {0 : U32})), dst_w, dst_h, dst_x, canvas, dst_y, info, ppm_bytes, alpha, mode)

def draw_ppm_scaled.match_32(+scrut: Maybe<&2, PpmInfo>, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +canvas: M_canvas.Canvas, +dst_x: P.I32, +dst_y: P.I32, +ppm_bytes: List<&2, U32>, +mode: M_color.BlendMode) -> Bool:
  match scrut:
    case Some{+v}:
      +info = v
      draw_ppm_scaled.if_33((P.I32.is_le(dst_w, P.I32.from_u32(0)) || P.I32.is_le(dst_h, P.I32.from_u32(0))), alpha, canvas, dst_w, dst_h, dst_x, dst_y, info, ppm_bytes, mode)
    case None{}:
      {False{} : Bool}

def draw_ppm_scaled(+canvas: M_canvas.Canvas, +ppm_bytes: List<&2, U32>, +dst_x: P.I32, +dst_y: P.I32, +dst_w: P.I32, +dst_h: P.I32, +alpha: U32, +mode: M_color.BlendMode) -> Bool:
  draw_ppm_scaled.match_32(parse_ppm(ppm_bytes), dst_w, dst_h, alpha, canvas, dst_x, dst_y, ppm_bytes, mode)
