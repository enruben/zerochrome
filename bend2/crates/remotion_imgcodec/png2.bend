import Base
import ../../rt/prim.bend as P
import ./crc32.bend as M_crc32
import ./inflate.bend as M_inflate

type PngInfo is Data:
  PngInfo{width: U32, height: U32, bit_depth: U32, color_type: U32, interlace: U32, header_ok: Bool}

def PngInfo.get_width(s: PngInfo) -> U32:
  match s:
    case PngInfo{width, _, _, _, _, _}:
      width

def PngInfo.get_height(s: PngInfo) -> U32:
  match s:
    case PngInfo{_, height, _, _, _, _}:
      height

def PngInfo.get_bit_depth(s: PngInfo) -> U32:
  match s:
    case PngInfo{_, _, bit_depth, _, _, _}:
      bit_depth

def PngInfo.get_color_type(s: PngInfo) -> U32:
  match s:
    case PngInfo{_, _, _, color_type, _, _}:
      color_type

def PngInfo.get_interlace(s: PngInfo) -> U32:
  match s:
    case PngInfo{_, _, _, _, interlace, _}:
      interlace

def PngInfo.get_header_ok(s: PngInfo) -> Bool:
  match s:
    case PngInfo{_, _, _, _, _, header_ok}:
      header_ok

type PngDecodeResult is Data:
  PngDecodeResult{width: U32, height: U32, ok: Bool}

def PngDecodeResult.get_width(s: PngDecodeResult) -> U32:
  match s:
    case PngDecodeResult{width, _, _}:
      width

def PngDecodeResult.get_height(s: PngDecodeResult) -> U32:
  match s:
    case PngDecodeResult{_, height, _}:
      height

def PngDecodeResult.get_ok(s: PngDecodeResult) -> Bool:
  match s:
    case PngDecodeResult{_, _, ok}:
      ok

type PngChunks is Data:
  PngChunks{idat_len: P.U64, pal_entries: P.U64, iend: Bool}

def PngChunks.get_idat_len(s: PngChunks) -> P.U64:
  match s:
    case PngChunks{idat_len, _, _}:
      idat_len

def PngChunks.get_pal_entries(s: PngChunks) -> P.U64:
  match s:
    case PngChunks{_, pal_entries, _}:
      pal_entries

def PngChunks.get_iend(s: PngChunks) -> Bool:
  match s:
    case PngChunks{_, _, iend}:
      iend

type PngPixel is Data:
  PngPixel{r: U32, g: U32, b: U32, a: U32, ok: Bool}

def PngPixel.get_r(s: PngPixel) -> U32:
  match s:
    case PngPixel{r, _, _, _, _}:
      r

def PngPixel.get_g(s: PngPixel) -> U32:
  match s:
    case PngPixel{_, g, _, _, _}:
      g

def PngPixel.get_b(s: PngPixel) -> U32:
  match s:
    case PngPixel{_, _, b, _, _}:
      b

def PngPixel.get_a(s: PngPixel) -> U32:
  match s:
    case PngPixel{_, _, _, a, _}:
      a

def PngPixel.get_ok(s: PngPixel) -> Bool:
  match s:
    case PngPixel{_, _, _, _, ok}:
      ok

def PNG_SIG() -> List<&2, U32>:
  {Con{{137 : U32}, Con{{80 : U32}, Con{{78 : U32}, Con{{71 : U32}, Con{{13 : U32}, Con{{10 : U32}, Con{{26 : U32}, Con{{10 : U32}, {Nil{} : List<&2, U32>}}}}}}}}} : List<&2, U32>}

def PASS_X0() -> List<&2, U32>:
  {Con{{0 : U32}, Con{{4 : U32}, Con{{0 : U32}, Con{{2 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}

def PASS_Y0() -> List<&2, U32>:
  {Con{{0 : U32}, Con{{0 : U32}, Con{{4 : U32}, Con{{0 : U32}, Con{{2 : U32}, Con{{0 : U32}, Con{{1 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}

def PASS_DX() -> List<&2, U32>:
  {Con{{8 : U32}, Con{{8 : U32}, Con{{4 : U32}, Con{{4 : U32}, Con{{2 : U32}, Con{{2 : U32}, Con{{1 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}

def PASS_DY() -> List<&2, U32>:
  {Con{{8 : U32}, Con{{8 : U32}, Con{{8 : U32}, Con{{4 : U32}, Con{{4 : U32}, Con{{2 : U32}, Con{{2 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}

def read_u32_be.if_1(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(U32.or(U32.or(U32.shln(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.to_nat({24 : U32})), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({16 : U32}))), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), U32.to_nat({8 : U32}))), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))))

def read_u32_be(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_u32_be.if_1(P.U64.is_ge(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def tag_eq4(+bytes: List<&2, U32>, +off: P.U64, +a: U32, +b: U32, +c: U32, +d: U32) -> Bool:
  ((((P.U64.is_lt(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))) && U32.is_eq(P.List.get_u32(bytes, P.U64.to_u32(off)), a)) && U32.is_eq(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), b)) && U32.is_eq(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), c)) && U32.is_eq(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))), d))

def png_info_fail() -> PngInfo:
  {PngInfo{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {False{} : Bool}} : PngInfo}

def png_valid_format.if_6(cond: Bool, +depth: U32) -> Bool:
  match cond:
    case True{}:
      (U32.is_eq(depth, {8 : U32}) || U32.is_eq(depth, {16 : U32}))
    case False{}:
      {False{} : Bool}

def png_valid_format.if_5(cond: Bool, +depth: U32, +color: U32) -> Bool:
  match cond:
    case True{}:
      (U32.is_eq(depth, {8 : U32}) || U32.is_eq(depth, {16 : U32}))
    case False{}:
      png_valid_format.if_6(U32.is_eq(color, {6 : U32}), depth)

def png_valid_format.if_4(cond: Bool, +depth: U32, +color: U32) -> Bool:
  match cond:
    case True{}:
      (((U32.is_eq(depth, {1 : U32}) || U32.is_eq(depth, {2 : U32})) || U32.is_eq(depth, {4 : U32})) || U32.is_eq(depth, {8 : U32}))
    case False{}:
      png_valid_format.if_5(U32.is_eq(color, {4 : U32}), depth, color)

def png_valid_format.if_3(cond: Bool, +depth: U32, +color: U32) -> Bool:
  match cond:
    case True{}:
      (U32.is_eq(depth, {8 : U32}) || U32.is_eq(depth, {16 : U32}))
    case False{}:
      png_valid_format.if_4(U32.is_eq(color, {3 : U32}), depth, color)

def png_valid_format.if_2(cond: Bool, +depth: U32, +color: U32) -> Bool:
  match cond:
    case True{}:
      ((((U32.is_eq(depth, {1 : U32}) || U32.is_eq(depth, {2 : U32})) || U32.is_eq(depth, {4 : U32})) || U32.is_eq(depth, {8 : U32})) || U32.is_eq(depth, {16 : U32}))
    case False{}:
      png_valid_format.if_3(U32.is_eq(color, {2 : U32}), depth, color)

def png_valid_format(+color: U32, +depth: U32) -> Bool:
  png_valid_format.if_2(U32.is_eq(color, {0 : U32}), depth, color)

def parse_png_info.if_15(cond: Bool, +width: U32, +height: U32, +depth: U32, +color: U32, +interlace: U32) -> PngInfo:
  match cond:
    case True{}:
      png_info_fail()
    case False{}:
      {PngInfo{width, height, depth, color, interlace, {True{} : Bool}} : PngInfo}

def parse_png_info.if_14(cond: Bool, +src: List<&2, U32>, +width: U32, +height: U32, +depth: U32, +color: U32, +interlace: U32) -> PngInfo:
  match cond:
    case True{}:
      png_info_fail()
    case False{}:
      +stored = read_u32_be(src, {P.U64{0, 29} : P.U64})
      +calc = M_crc32.crc32_range(src, {P.U64{0, 12} : P.U64}, {P.U64{0, 17} : P.U64})
      parse_png_info.if_15(U32.is_ne(stored, calc), width, height, depth, color, interlace)

def parse_png_info.if_13(cond: Bool, +color: U32, +depth: U32, +src: List<&2, U32>, +width: U32, +height: U32, +interlace: U32) -> PngInfo:
  match cond:
    case True{}:
      png_info_fail()
    case False{}:
      parse_png_info.if_14(Bool.not(png_valid_format(color, depth)), src, width, height, depth, color, interlace)

def parse_png_info.if_12(cond: Bool, +width: U32, +height: U32, +color: U32, +depth: U32, +src: List<&2, U32>, +interlace: U32) -> PngInfo:
  match cond:
    case True{}:
      png_info_fail()
    case False{}:
      parse_png_info.if_13(P.U64.is_gt(P.U64.mul(P.U64.from_u32(width), P.U64.from_u32(height)), {P.U64{1, 0} : P.U64}), color, depth, src, width, height, interlace)

def parse_png_info.if_11(cond: Bool, +width: U32, +height: U32, +color: U32, +depth: U32, +src: List<&2, U32>, +interlace: U32) -> PngInfo:
  match cond:
    case True{}:
      png_info_fail()
    case False{}:
      parse_png_info.if_12((((U32.is_eq(width, {0 : U32}) || U32.is_eq(height, {0 : U32})) || U32.is_gt(width, {2147483647 : U32})) || U32.is_gt(height, {2147483647 : U32})), width, height, color, depth, src, interlace)

def parse_png_info.if_10(cond: Bool, +src: List<&2, U32>) -> PngInfo:
  match cond:
    case True{}:
      png_info_fail()
    case False{}:
      +width = read_u32_be(src, {P.U64{0, 16} : P.U64})
      +height = read_u32_be(src, {P.U64{0, 20} : P.U64})
      +depth = P.List.get_u32(src, {24 : U32})
      +color = P.List.get_u32(src, {25 : U32})
      +interlace = P.List.get_u32(src, {28 : U32})
      parse_png_info.if_11(((U32.is_ne(P.List.get_u32(src, {26 : U32}), {0 : U32}) || U32.is_ne(P.List.get_u32(src, {27 : U32}), {0 : U32})) || U32.is_gt(interlace, {1 : U32})), width, height, color, depth, src, interlace)

def parse_png_info.while_exit_9(+i: P.U64, +src: List<&2, U32>) -> PngInfo:
  parse_png_info.if_10((U32.is_ne(read_u32_be(src, {P.U64{0, 8} : P.U64}), {13 : U32}) || Bool.not(tag_eq4(src, {P.U64{0, 12} : P.U64}, {73 : U32}, {72 : U32}, {68 : U32}, {82 : U32}))), src)

@unsafe def parse_png_info.if_16(cond: Bool, +i: P.U64, +_fuel_8: Nat, +src: List<&2, U32>) -> PngInfo:
  match cond:
    case True{}:
      png_info_fail()
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_png_info.while_8(_fuel_8, P.U64.is_lt(i, {P.U64{0, 8} : P.U64}), i, src)

@unsafe def parse_png_info.while_8(_fuel_8: Nat, _cond: Bool, +i: P.U64, +src: List<&2, U32>) -> PngInfo:
  match _fuel_8 _cond:
    case 0n _:
      parse_png_info.while_exit_9(i, src)
    case 1n+_ False{}:
      parse_png_info.while_exit_9(i, src)
    case 1n+_fuel_8 True{}:
      parse_png_info.if_16(U32.is_ne(P.List.get_u32(src, P.U64.to_u32(i)), P.List.get_u32(PNG_SIG(), P.U64.to_u32(i))), i, _fuel_8, src)

def parse_png_info.if_7(cond: Bool, +src: List<&2, U32>) -> PngInfo:
  match cond:
    case True{}:
      png_info_fail()
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      parse_png_info.while_8(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 8} : P.U64}), i, src)

def parse_png_info(+src: List<&2, U32>) -> PngInfo:
  parse_png_info.if_7(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), {P.U64{0, 33} : P.U64}), src)

def png_channel_count.if_20(cond: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 4} : P.U64}
    case False{}:
      {P.U64{0, 0} : P.U64}

def png_channel_count.if_19(cond: Bool, +color: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 2} : P.U64}
    case False{}:
      png_channel_count.if_20(U32.is_eq(color, {6 : U32}))

def png_channel_count.if_18(cond: Bool, +color: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 3} : P.U64}
    case False{}:
      png_channel_count.if_19(U32.is_eq(color, {4 : U32}), color)

def png_channel_count.if_17(cond: Bool, +color: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 1} : P.U64}
    case False{}:
      png_channel_count.if_18(U32.is_eq(color, {2 : U32}), color)

def png_channel_count(+color: U32) -> P.U64:
  png_channel_count.if_17((U32.is_eq(color, {0 : U32}) || U32.is_eq(color, {3 : U32})), color)

def png_filter_bpp.if_21(cond: Bool, +b: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 1} : P.U64}
    case False{}:
      b

def png_filter_bpp(+channels: P.U64, +depth: U32) -> P.U64:
  +bits = P.U64.mul(channels, P.U64.from_u32(depth))
  +b = P.U64.div(P.U64.add(bits, {P.U64{0, 7} : P.U64}), {P.U64{0, 8} : P.U64})
  png_filter_bpp.if_21(P.U64.is_lt(b, {P.U64{0, 1} : P.U64}), b)

def png_row_bytes(+w: U32, +channels: P.U64, +depth: U32) -> P.U64:
  +bits = P.U64.mul(P.U64.mul(P.U64.from_u32(w), channels), P.U64.from_u32(depth))
  P.U64.div(P.U64.add(bits, {P.U64{0, 7} : P.U64}), {P.U64{0, 8} : P.U64})

def png_pass_len.if_22(cond: Bool, +w: U32, +start: U32, +step: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      ((((w - start : U32) + step : U32) - {1 : U32} : U32) / step : U32)

def png_pass_len(+w: U32, +start: U32, +step: U32) -> U32:
  png_pass_len.if_22(U32.is_le(w, start), w, start, step)

def png_expected_raw.while_exit_25(+p: P.U64, +w: U32, +h: U32, +channels: P.U64, +depth: U32, +total: P.U64) -> P.U64:
  total

@unsafe def png_expected_raw.if_26(cond: Bool, +pw: U32, +channels: P.U64, +depth: U32, +total: P.U64, +ph: U32, +p: P.U64, +_fuel_24: Nat, +w: U32, +h: U32) -> P.U64:
  match cond:
    case True{}:
      +rb = png_row_bytes(pw, channels, depth)
      +total = P.U64.add(total, P.U64.mul(P.U64.add(rb, {P.U64{0, 1} : P.U64}), P.U64.from_u32(ph)))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      png_expected_raw.while_24(_fuel_24, P.U64.is_lt(p, {P.U64{0, 7} : P.U64}), p, w, h, channels, depth, total)
    case False{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      png_expected_raw.while_24(_fuel_24, P.U64.is_lt(p, {P.U64{0, 7} : P.U64}), p, w, h, channels, depth, total)

@unsafe def png_expected_raw.while_24(_fuel_24: Nat, _cond: Bool, +p: P.U64, +w: U32, +h: U32, +channels: P.U64, +depth: U32, +total: P.U64) -> P.U64:
  match _fuel_24 _cond:
    case 0n _:
      png_expected_raw.while_exit_25(p, w, h, channels, depth, total)
    case 1n+_ False{}:
      png_expected_raw.while_exit_25(p, w, h, channels, depth, total)
    case 1n+_fuel_24 True{}:
      +pw = png_pass_len(w, P.List.get_u32(PASS_X0(), P.U64.to_u32(p)), P.List.get_u32(PASS_DX(), P.U64.to_u32(p)))
      +ph = png_pass_len(h, P.List.get_u32(PASS_Y0(), P.U64.to_u32(p)), P.List.get_u32(PASS_DY(), P.U64.to_u32(p)))
      png_expected_raw.if_26((U32.is_ne(pw, {0 : U32}) && U32.is_ne(ph, {0 : U32})), pw, channels, depth, total, ph, p, _fuel_24, w, h)

def png_expected_raw.if_23(cond: Bool, +w: U32, +channels: P.U64, +depth: U32, +h: U32) -> P.U64:
  match cond:
    case True{}:
      +rb = png_row_bytes(w, channels, depth)
      P.U64.mul(P.U64.add(rb, {P.U64{0, 1} : P.U64}), P.U64.from_u32(h))
    case False{}:
      +total = {P.U64{0, 0} : P.U64}
      +p = {P.U64{0, 0} : P.U64}
      png_expected_raw.while_24(U32.to_nat(65536), P.U64.is_lt(p, {P.U64{0, 7} : P.U64}), p, w, h, channels, depth, total)

def png_expected_raw(+w: U32, +h: U32, +channels: P.U64, +depth: U32, +interlace: U32) -> P.U64:
  png_expected_raw.if_23(U32.is_eq(interlace, {0 : U32}), w, channels, depth, h)

def png_take_plte.while_exit_29(+i: P.U64, +len: P.U64, +palette: List<&2, U32>, +src: List<&2, U32>, +off: P.U64, +st: PngChunks) -> Bool:
  {True{} : Bool}

def png_take_plte.while_28(_fuel_28: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +palette: List<&2, U32>, +src: List<&2, U32>, +off: P.U64, +st: PngChunks) -> Bool:
  match _fuel_28 _cond:
    case 0n _:
      png_take_plte.while_exit_29(i, len, palette, src, off, st)
    case 1n+_ False{}:
      png_take_plte.while_exit_29(i, len, palette, src, off, st)
    case 1n+_fuel_28 True{}:
      +palette = P.List.set_at(U32, palette, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(off, i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      png_take_plte.while_28(_fuel_28, P.U64.is_lt(i, len), i, len, palette, src, off, st)

def png_take_plte.if_27(cond: Bool, +len: P.U64, +palette: List<&2, U32>, +src: List<&2, U32>, +off: P.U64, +st: PngChunks) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      png_take_plte.while_28(U32.to_nat(65536), P.U64.is_lt(i, len), i, len, palette, src, off, st)

def png_take_plte(+src: List<&2, U32>, +off: P.U64, +len: P.U64, +palette: List<&2, U32>, +st: PngChunks) -> Bool:
  png_take_plte.if_27((((P.U64.is_eq(len, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(len, {P.U64{0, 768} : P.U64})) || P.U64.is_ne(P.U64.mod(len, {P.U64{0, 3} : P.U64}), {P.U64{0, 0} : P.U64})) || P.U64.is_gt(P.U64.add(off, len), P.U64.from_u32(P.List.len_u32(U32, src)))), len, palette, src, off, st)

def png_take_trns.while_exit_33(+i: P.U64, +len: P.U64, +trns: List<&2, U32>, +src: List<&2, U32>, +off: P.U64) -> Bool:
  {True{} : Bool}

def png_take_trns.while_32(_fuel_32: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +trns: List<&2, U32>, +src: List<&2, U32>, +off: P.U64) -> Bool:
  match _fuel_32 _cond:
    case 0n _:
      png_take_trns.while_exit_33(i, len, trns, src, off)
    case 1n+_ False{}:
      png_take_trns.while_exit_33(i, len, trns, src, off)
    case 1n+_fuel_32 True{}:
      +trns = P.List.set_at(U32, trns, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(off, i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      png_take_trns.while_32(_fuel_32, P.U64.is_lt(i, len), i, len, trns, src, off)

def png_take_trns.if_31(cond: Bool, +len: P.U64, +trns: List<&2, U32>, +src: List<&2, U32>, +off: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      png_take_trns.while_32(U32.to_nat(65536), P.U64.is_lt(i, len), i, len, trns, src, off)

def png_take_trns.if_30(cond: Bool, +len: P.U64, +off: P.U64, +src: List<&2, U32>, +trns: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      png_take_trns.if_31((P.U64.is_gt(len, {P.U64{0, 256} : P.U64}) || P.U64.is_gt(P.U64.add(off, len), P.U64.from_u32(P.List.len_u32(U32, src)))), len, trns, src, off)

def png_take_trns(+src: List<&2, U32>, +off: P.U64, +len: P.U64, +color_type: U32, +trns: List<&2, U32>) -> Bool:
  png_take_trns.if_30(U32.is_ne(color_type, {3 : U32}), len, off, src, trns)

def png_take_idat.while_exit_36(+i: P.U64, +len: P.U64, +idat_scratch: List<&2, U32>, +st: PngChunks, +src: List<&2, U32>, +off: P.U64) -> Bool:
  {True{} : Bool}

def png_take_idat.while_35(_fuel_35: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +idat_scratch: List<&2, U32>, +st: PngChunks, +src: List<&2, U32>, +off: P.U64) -> Bool:
  match _fuel_35 _cond:
    case 0n _:
      png_take_idat.while_exit_36(i, len, idat_scratch, st, src, off)
    case 1n+_ False{}:
      png_take_idat.while_exit_36(i, len, idat_scratch, st, src, off)
    case 1n+_fuel_35 True{}:
      +idat_scratch = P.List.set_at(U32, idat_scratch, U32.to_nat(P.U64.to_u32(P.U64.add(PngChunks.get_idat_len(st), i))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(off, i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      png_take_idat.while_35(_fuel_35, P.U64.is_lt(i, len), i, len, idat_scratch, st, src, off)

def png_take_idat.if_34(cond: Bool, +len: P.U64, +idat_scratch: List<&2, U32>, +st: PngChunks, +src: List<&2, U32>, +off: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      png_take_idat.while_35(U32.to_nat(65536), P.U64.is_lt(i, len), i, len, idat_scratch, st, src, off)

def png_take_idat(+src: List<&2, U32>, +off: P.U64, +len: P.U64, +idat_scratch: List<&2, U32>, +st: PngChunks) -> Bool:
  png_take_idat.if_34((P.U64.is_gt(len, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, idat_scratch)), PngChunks.get_idat_len(st))) || P.U64.is_gt(P.U64.add(off, len), P.U64.from_u32(P.List.len_u32(U32, src)))), len, idat_scratch, st, src, off)

def png_collect_chunks.while_exit_38(+off: P.U64, +src: List<&2, U32>, +done: Bool, +ok: Bool, +palette: List<&2, U32>, +st: PngChunks, +info: PngInfo, +trns: List<&2, U32>, +idat_scratch: List<&2, U32>) -> Bool:
  (ok && done)

@unsafe def png_collect_chunks.if_42(cond: Bool, +ok: Bool, +off: P.U64, +qlen: P.U64, +src: List<&2, U32>, +done: Bool, +_fuel_37: Nat, +palette: List<&2, U32>, +st: PngChunks, +info: PngInfo, +trns: List<&2, U32>, +idat_scratch: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      +off = P.U64.add(off, P.U64.add({P.U64{0, 12} : P.U64}, qlen))
      png_collect_chunks.while_37(_fuel_37, ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)
    case False{}:
      +done = {True{} : Bool}
      +off = P.U64.add(off, P.U64.add({P.U64{0, 12} : P.U64}, qlen))
      png_collect_chunks.while_37(_fuel_37, ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)

@unsafe def png_collect_chunks.if_45(cond: Bool, +ok: Bool, +src: List<&2, U32>, +off: P.U64, +qlen: P.U64, +idat_scratch: List<&2, U32>, +st: PngChunks, +done: Bool, +_fuel_37: Nat, +palette: List<&2, U32>, +info: PngInfo, +trns: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +ok = png_take_idat(src, P.U64.add(off, {P.U64{0, 8} : P.U64}), qlen, idat_scratch, st)
      +off = P.U64.add(off, P.U64.add({P.U64{0, 12} : P.U64}, qlen))
      png_collect_chunks.while_37(_fuel_37, ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)
    case False{}:
      +off = P.U64.add(off, P.U64.add({P.U64{0, 12} : P.U64}, qlen))
      png_collect_chunks.while_37(_fuel_37, ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)

@unsafe def png_collect_chunks.if_44(cond: Bool, +ok: Bool, +src: List<&2, U32>, +off: P.U64, +qlen: P.U64, +info: PngInfo, +trns: List<&2, U32>, +done: Bool, +_fuel_37: Nat, +palette: List<&2, U32>, +st: PngChunks, +idat_scratch: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +ok = png_take_trns(src, P.U64.add(off, {P.U64{0, 8} : P.U64}), qlen, PngInfo.get_color_type(info), trns)
      +off = P.U64.add(off, P.U64.add({P.U64{0, 12} : P.U64}, qlen))
      png_collect_chunks.while_37(_fuel_37, ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)
    case False{}:
      png_collect_chunks.if_45(tag_eq4(src, P.U64.add(off, {P.U64{0, 4} : P.U64}), {73 : U32}, {68 : U32}, {65 : U32}, {84 : U32}), ok, src, off, qlen, idat_scratch, st, done, _fuel_37, palette, info, trns)

@unsafe def png_collect_chunks.if_43(cond: Bool, +ok: Bool, +src: List<&2, U32>, +off: P.U64, +qlen: P.U64, +palette: List<&2, U32>, +st: PngChunks, +done: Bool, +_fuel_37: Nat, +info: PngInfo, +trns: List<&2, U32>, +idat_scratch: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +ok = png_take_plte(src, P.U64.add(off, {P.U64{0, 8} : P.U64}), qlen, palette, st)
      +off = P.U64.add(off, P.U64.add({P.U64{0, 12} : P.U64}, qlen))
      png_collect_chunks.while_37(_fuel_37, ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)
    case False{}:
      png_collect_chunks.if_44(tag_eq4(src, P.U64.add(off, {P.U64{0, 4} : P.U64}), {116 : U32}, {82 : U32}, {78 : U32}, {83 : U32}), ok, src, off, qlen, info, trns, done, _fuel_37, palette, st, idat_scratch)

def png_collect_chunks.if_41(cond: Bool, +qlen: P.U64, +ok: Bool, +done: Bool, +off: P.U64, +src: List<&2, U32>, +_fuel_37: Nat, +palette: List<&2, U32>, +st: PngChunks, +info: PngInfo, +trns: List<&2, U32>, +idat_scratch: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      png_collect_chunks.if_42(P.U64.is_ne(qlen, {P.U64{0, 0} : P.U64}), ok, off, qlen, src, done, _fuel_37, palette, st, info, trns, idat_scratch)
    case False{}:
      png_collect_chunks.if_43(tag_eq4(src, P.U64.add(off, {P.U64{0, 4} : P.U64}), {80 : U32}, {76 : U32}, {84 : U32}, {69 : U32}), ok, src, off, qlen, palette, st, done, _fuel_37, info, trns, idat_scratch)

@unsafe def png_collect_chunks.if_40(cond: Bool, +ok: Bool, +off: P.U64, +qlen: P.U64, +src: List<&2, U32>, +done: Bool, +_fuel_37: Nat, +palette: List<&2, U32>, +st: PngChunks, +info: PngInfo, +trns: List<&2, U32>, +idat_scratch: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      +off = P.U64.add(off, P.U64.add({P.U64{0, 12} : P.U64}, qlen))
      png_collect_chunks.while_37(_fuel_37, ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)
    case False{}:
      png_collect_chunks.if_41(tag_eq4(src, P.U64.add(off, {P.U64{0, 4} : P.U64}), {73 : U32}, {69 : U32}, {78 : U32}, {68 : U32}), qlen, ok, done, off, src, _fuel_37, palette, st, info, trns, idat_scratch)

@unsafe def png_collect_chunks.if_39(cond: Bool, +ok: Bool, +off: P.U64, +src: List<&2, U32>, +done: Bool, +_fuel_37: Nat, +palette: List<&2, U32>, +st: PngChunks, +info: PngInfo, +trns: List<&2, U32>, +idat_scratch: List<&2, U32>, +len32: U32) -> Bool:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      png_collect_chunks.while_37(_fuel_37, ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)
    case False{}:
      +qlen = P.U64.from_u32(len32)
      +stored = read_u32_be(src, P.U64.add(P.U64.add(off, {P.U64{0, 8} : P.U64}), qlen))
      +calc = M_crc32.crc32_range(src, P.U64.add(off, {P.U64{0, 4} : P.U64}), P.U64.add(qlen, {P.U64{0, 4} : P.U64}))
      png_collect_chunks.if_40(U32.is_ne(stored, calc), ok, off, qlen, src, done, _fuel_37, palette, st, info, trns, idat_scratch)

@unsafe def png_collect_chunks.while_37(_fuel_37: Nat, _cond: Bool, +off: P.U64, +src: List<&2, U32>, +done: Bool, +ok: Bool, +palette: List<&2, U32>, +st: PngChunks, +info: PngInfo, +trns: List<&2, U32>, +idat_scratch: List<&2, U32>) -> Bool:
  match _fuel_37 _cond:
    case 0n _:
      png_collect_chunks.while_exit_38(off, src, done, ok, palette, st, info, trns, idat_scratch)
    case 1n+_ False{}:
      png_collect_chunks.while_exit_38(off, src, done, ok, palette, st, info, trns, idat_scratch)
    case 1n+_fuel_37 True{}:
      +len32 = read_u32_be(src, off)
      png_collect_chunks.if_39(P.U64.is_gt(P.U64.add(P.U64.from_u32(len32), {P.U64{0, 12} : P.U64}), P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, src)), off)), ok, off, src, done, _fuel_37, palette, st, info, trns, idat_scratch, len32)

def png_collect_chunks(+src: List<&2, U32>, +info: PngInfo, +idat_scratch: List<&2, U32>, +palette: List<&2, U32>, +trns: List<&2, U32>, +st: PngChunks) -> Bool:
  +off = {P.U64{0, 8} : P.U64}
  +ok = {True{} : Bool}
  +done = {False{} : Bool}
  png_collect_chunks.while_37(U32.to_nat(65536), ((P.U64.is_le(P.U64.add(off, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok), off, src, done, ok, palette, st, info, trns, idat_scratch)

def paeth_predictor.if_50(cond: Bool, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      b
    case False{}:
      c

def paeth_predictor.if_49(cond: Bool, +a: U32, +pb: P.I32, +pc: P.I32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      paeth_predictor.if_50(P.I32.is_le(pb, pc), b, c)

def paeth_predictor.if_52(cond: Bool, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      b
    case False{}:
      c

def paeth_predictor.if_51(cond: Bool, +a: U32, +pb: P.I32, +pc: P.I32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      paeth_predictor.if_52(P.I32.is_le(pb, pc), b, c)

def paeth_predictor.if_48(cond: Bool, +pc: P.I32, +pa: P.I32, +pb: P.I32, +a: U32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      +pc = P.I32.neg(pc)
      paeth_predictor.if_49((P.I32.is_le(pa, pb) && P.I32.is_le(pa, pc)), a, pb, pc, b, c)
    case False{}:
      paeth_predictor.if_51((P.I32.is_le(pa, pb) && P.I32.is_le(pa, pc)), a, pb, pc, b, c)

def paeth_predictor.if_55(cond: Bool, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      b
    case False{}:
      c

def paeth_predictor.if_54(cond: Bool, +a: U32, +pb: P.I32, +pc: P.I32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      paeth_predictor.if_55(P.I32.is_le(pb, pc), b, c)

def paeth_predictor.if_57(cond: Bool, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      b
    case False{}:
      c

def paeth_predictor.if_56(cond: Bool, +a: U32, +pb: P.I32, +pc: P.I32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      paeth_predictor.if_57(P.I32.is_le(pb, pc), b, c)

def paeth_predictor.if_53(cond: Bool, +pc: P.I32, +pa: P.I32, +pb: P.I32, +a: U32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      +pc = P.I32.neg(pc)
      paeth_predictor.if_54((P.I32.is_le(pa, pb) && P.I32.is_le(pa, pc)), a, pb, pc, b, c)
    case False{}:
      paeth_predictor.if_56((P.I32.is_le(pa, pb) && P.I32.is_le(pa, pc)), a, pb, pc, b, c)

def paeth_predictor.if_47(cond: Bool, +pb: P.I32, +p: P.I32, +ci: P.I32, +pa: P.I32, +a: U32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      +pb = P.I32.neg(pb)
      +pc = P.I32.sub(p, ci)
      paeth_predictor.if_48(P.I32.is_lt(pc, P.I32.from_u32(0)), pc, pa, pb, a, b, c)
    case False{}:
      +pc = P.I32.sub(p, ci)
      paeth_predictor.if_53(P.I32.is_lt(pc, P.I32.from_u32(0)), pc, pa, pb, a, b, c)

def paeth_predictor.if_61(cond: Bool, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      b
    case False{}:
      c

def paeth_predictor.if_60(cond: Bool, +a: U32, +pb: P.I32, +pc: P.I32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      paeth_predictor.if_61(P.I32.is_le(pb, pc), b, c)

def paeth_predictor.if_63(cond: Bool, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      b
    case False{}:
      c

def paeth_predictor.if_62(cond: Bool, +a: U32, +pb: P.I32, +pc: P.I32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      paeth_predictor.if_63(P.I32.is_le(pb, pc), b, c)

def paeth_predictor.if_59(cond: Bool, +pc: P.I32, +pa: P.I32, +pb: P.I32, +a: U32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      +pc = P.I32.neg(pc)
      paeth_predictor.if_60((P.I32.is_le(pa, pb) && P.I32.is_le(pa, pc)), a, pb, pc, b, c)
    case False{}:
      paeth_predictor.if_62((P.I32.is_le(pa, pb) && P.I32.is_le(pa, pc)), a, pb, pc, b, c)

def paeth_predictor.if_66(cond: Bool, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      b
    case False{}:
      c

def paeth_predictor.if_65(cond: Bool, +a: U32, +pb: P.I32, +pc: P.I32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      paeth_predictor.if_66(P.I32.is_le(pb, pc), b, c)

def paeth_predictor.if_68(cond: Bool, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      b
    case False{}:
      c

def paeth_predictor.if_67(cond: Bool, +a: U32, +pb: P.I32, +pc: P.I32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      paeth_predictor.if_68(P.I32.is_le(pb, pc), b, c)

def paeth_predictor.if_64(cond: Bool, +pc: P.I32, +pa: P.I32, +pb: P.I32, +a: U32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      +pc = P.I32.neg(pc)
      paeth_predictor.if_65((P.I32.is_le(pa, pb) && P.I32.is_le(pa, pc)), a, pb, pc, b, c)
    case False{}:
      paeth_predictor.if_67((P.I32.is_le(pa, pb) && P.I32.is_le(pa, pc)), a, pb, pc, b, c)

def paeth_predictor.if_58(cond: Bool, +pb: P.I32, +p: P.I32, +ci: P.I32, +pa: P.I32, +a: U32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      +pb = P.I32.neg(pb)
      +pc = P.I32.sub(p, ci)
      paeth_predictor.if_59(P.I32.is_lt(pc, P.I32.from_u32(0)), pc, pa, pb, a, b, c)
    case False{}:
      +pc = P.I32.sub(p, ci)
      paeth_predictor.if_64(P.I32.is_lt(pc, P.I32.from_u32(0)), pc, pa, pb, a, b, c)

def paeth_predictor.if_46(cond: Bool, +pa: P.I32, +p: P.I32, +bi: P.I32, +ci: P.I32, +a: U32, +b: U32, +c: U32) -> U32:
  match cond:
    case True{}:
      +pa = P.I32.neg(pa)
      +pb = P.I32.sub(p, bi)
      paeth_predictor.if_47(P.I32.is_lt(pb, P.I32.from_u32(0)), pb, p, ci, pa, a, b, c)
    case False{}:
      +pb = P.I32.sub(p, bi)
      paeth_predictor.if_58(P.I32.is_lt(pb, P.I32.from_u32(0)), pb, p, ci, pa, a, b, c)

def paeth_predictor(+a: U32, +b: U32, +c: U32) -> U32:
  +ai = P.I32.from_u32(a)
  +bi = P.I32.from_u32(b)
  +ci = P.I32.from_u32(c)
  +p = P.I32.sub(P.I32.add(ai, bi), ci)
  +pa = P.I32.sub(p, ai)
  paeth_predictor.if_46(P.I32.is_lt(pa, P.I32.from_u32(0)), pa, p, bi, ci, a, b, c)

def unfilter_predict.if_73(cond: Bool, +r: P.I32, +a: U32, +b: U32, +c: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.and(P.I32.add(r, P.I32.from_u32(paeth_predictor(a, b, c))), P.I32.from_u32(255))
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

def unfilter_predict.if_72(cond: Bool, +r: P.I32, +a: U32, +b: U32, +filter: U32, +c: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.and(P.I32.add(r, P.I32.div(P.I32.add(P.I32.from_u32(a), P.I32.from_u32(b)), P.I32.from_u32(2))), P.I32.from_u32(255))
    case False{}:
      unfilter_predict.if_73(U32.is_eq(filter, {4 : U32}), r, a, b, c)

def unfilter_predict.if_71(cond: Bool, +r: P.I32, +b: U32, +filter: U32, +a: U32, +c: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.and(P.I32.add(r, P.I32.from_u32(b)), P.I32.from_u32(255))
    case False{}:
      unfilter_predict.if_72(U32.is_eq(filter, {3 : U32}), r, a, b, filter, c)

def unfilter_predict.if_70(cond: Bool, +r: P.I32, +a: U32, +filter: U32, +b: U32, +c: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.and(P.I32.add(r, P.I32.from_u32(a)), P.I32.from_u32(255))
    case False{}:
      unfilter_predict.if_71(U32.is_eq(filter, {2 : U32}), r, b, filter, a, c)

def unfilter_predict.if_69(cond: Bool, +r: P.I32, +filter: U32, +a: U32, +b: U32, +c: U32) -> P.I32:
  match cond:
    case True{}:
      r
    case False{}:
      unfilter_predict.if_70(U32.is_eq(filter, {1 : U32}), r, a, filter, b, c)

def unfilter_predict(+filter: U32, +raw: U32, +a: U32, +b: U32, +c: U32) -> P.I32:
  +r = P.I32.from_u32(raw)
  unfilter_predict.if_69(U32.is_eq(filter, {0 : U32}), r, filter, a, b, c)

def unfilter_row.while_exit_76(+x: P.U64, +row_bytes: P.U64, +data_off: P.U64, +buf: List<&2, U32>, +bpp: P.U64, +has_prev: Bool, +prev_off: P.U64, +filter: U32) -> Bool:
  {True{} : Bool}

def unfilter_row.if_78(cond: Bool, +buf: List<&2, U32>, +idx: P.U64, +bpp: P.U64) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(buf, P.U64.to_u32(P.U64.sub(idx, bpp)))
    case False{}:
      {0 : U32}

def unfilter_row.if_79(cond: Bool, +buf: List<&2, U32>, +prev_off: P.U64, +x: P.U64) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(buf, P.U64.to_u32(P.U64.add(prev_off, x)))
    case False{}:
      {0 : U32}

def unfilter_row.if_80(cond: Bool, +buf: List<&2, U32>, +prev_off: P.U64, +x: P.U64, +bpp: P.U64) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(buf, P.U64.to_u32(P.U64.sub(P.U64.add(prev_off, x), bpp)))
    case False{}:
      {0 : U32}

@unsafe def unfilter_row.if_81(cond: Bool, +buf: List<&2, U32>, +idx: P.U64, +recon: P.I32, +x: P.U64, +row_bytes: P.U64, +_fuel_75: Nat, +data_off: P.U64, +bpp: P.U64, +has_prev: Bool, +prev_off: P.U64, +filter: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +buf = P.List.set_at(U32, buf, U32.to_nat(P.U64.to_u32(idx)), P.I32.to_u32(recon))
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      unfilter_row.while_75(_fuel_75, P.U64.is_lt(x, row_bytes), x, row_bytes, data_off, buf, bpp, has_prev, prev_off, filter)

def unfilter_row.if_77(cond: Bool, +buf: List<&2, U32>, +idx: P.U64, +x: P.U64, +bpp: P.U64, +has_prev: Bool, +prev_off: P.U64, +filter: U32, +row_bytes: P.U64, +_fuel_75: Nat, +data_off: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +raw = P.List.get_u32(buf, P.U64.to_u32(idx))
      +a = unfilter_row.if_78(P.U64.is_ge(x, bpp), buf, idx, bpp)
      +b = unfilter_row.if_79((has_prev && P.U64.is_lt(P.U64.add(prev_off, x), P.U64.from_u32(P.List.len_u32(U32, buf)))), buf, prev_off, x)
      +c = unfilter_row.if_80(((has_prev && P.U64.is_ge(x, bpp)) && P.U64.is_lt(P.U64.sub(P.U64.add(prev_off, x), bpp), P.U64.from_u32(P.List.len_u32(U32, buf)))), buf, prev_off, x, bpp)
      +recon = unfilter_predict(filter, raw, a, b, c)
      unfilter_row.if_81(P.I32.is_lt(recon, P.I32.from_u32(0)), buf, idx, recon, x, row_bytes, _fuel_75, data_off, bpp, has_prev, prev_off, filter)

@unsafe def unfilter_row.while_75(_fuel_75: Nat, _cond: Bool, +x: P.U64, +row_bytes: P.U64, +data_off: P.U64, +buf: List<&2, U32>, +bpp: P.U64, +has_prev: Bool, +prev_off: P.U64, +filter: U32) -> Bool:
  match _fuel_75 _cond:
    case 0n _:
      unfilter_row.while_exit_76(x, row_bytes, data_off, buf, bpp, has_prev, prev_off, filter)
    case 1n+_ False{}:
      unfilter_row.while_exit_76(x, row_bytes, data_off, buf, bpp, has_prev, prev_off, filter)
    case 1n+_fuel_75 True{}:
      +idx = P.U64.add(data_off, x)
      unfilter_row.if_77(P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(U32, buf))), buf, idx, x, bpp, has_prev, prev_off, filter, row_bytes, _fuel_75, data_off)

def unfilter_row.if_74(cond: Bool, +row_bytes: P.U64, +data_off: P.U64, +buf: List<&2, U32>, +bpp: P.U64, +has_prev: Bool, +prev_off: P.U64, +filter: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +x = {P.U64{0, 0} : P.U64}
      unfilter_row.while_75(U32.to_nat(65536), P.U64.is_lt(x, row_bytes), x, row_bytes, data_off, buf, bpp, has_prev, prev_off, filter)

def unfilter_row(+buf: List<&2, U32>, +filter: U32, +data_off: P.U64, +prev_off: P.U64, +has_prev: Bool, +row_bytes: P.U64, +bpp: P.U64) -> Bool:
  unfilter_row.if_74(U32.is_gt(filter, {4 : U32}), row_bytes, data_off, buf, bpp, has_prev, prev_off, filter)

def png_raw_sample.if_83(cond: Bool, +buf: List<&2, U32>, +bpos: P.U64, +shift: P.U64, +mask: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.and(U32.shrn(P.List.get_u32(buf, P.U64.to_u32(bpos)), U32.to_nat(P.U64.to_u32(shift))), mask)

def png_raw_sample.if_84(cond: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 2} : P.U64}
    case False{}:
      {P.U64{0, 1} : P.U64}

def png_raw_sample.if_85(cond: Bool, +buf: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.List.get_u32(buf, P.U64.to_u32(off))

def png_raw_sample.if_82(cond: Bool, +x: P.U64, +depth: U32, +row_off: P.U64, +buf: List<&2, U32>, +nch: P.U64, +ch: P.U64) -> U32:
  match cond:
    case True{}:
      +bit = P.U64.mul(x, P.U64.from_u32(depth))
      +bpos = P.U64.add(row_off, P.U64.div(bit, {P.U64{0, 8} : P.U64}))
      +shift = P.U64.sub(P.U64.sub({P.U64{0, 8} : P.U64}, P.U64.from_u32(depth)), P.U64.mod(bit, {P.U64{0, 8} : P.U64}))
      +mask = (U32.shln({1 : U32}, U32.to_nat(depth)) - {1 : U32} : U32)
      png_raw_sample.if_83(P.U64.is_ge(bpos, P.U64.from_u32(P.List.len_u32(U32, buf))), buf, bpos, shift, mask)
    case False{}:
      +bytes = png_raw_sample.if_84(U32.is_eq(depth, {16 : U32}))
      +off = P.U64.add(row_off, P.U64.mul(P.U64.add(P.U64.mul(x, nch), ch), bytes))
      png_raw_sample.if_85(P.U64.is_ge(off, P.U64.from_u32(P.List.len_u32(U32, buf))), buf, off)

def png_raw_sample(+buf: List<&2, U32>, +row_off: P.U64, +x: P.U64, +depth: U32, +nch: P.U64, +ch: P.U64) -> U32:
  png_raw_sample.if_82(U32.is_lt(depth, {8 : U32}), x, depth, row_off, buf, nch, ch)

def png_gray_scale.if_86(cond: Bool, +v: U32, +depth: U32) -> U32:
  match cond:
    case True{}:
      v
    case False{}:
      ((v * {255 : U32} : U32) / (U32.shln({1 : U32}, U32.to_nat(depth)) - {1 : U32} : U32) : U32)

def png_gray_scale(+v: U32, +depth: U32) -> U32:
  png_gray_scale.if_86((U32.is_eq(depth, {8 : U32}) || U32.is_eq(depth, {16 : U32})), v, depth)

def png_pixel.if_90(cond: Bool, +p: PngPixel, +palette: List<&2, U32>, +idx: P.U64, +trns: List<&2, U32>) -> PngPixel:
  match cond:
    case True{}:
      p
    case False{}:
      p

def png_pixel.if_92(cond: Bool, +p: PngPixel, +buf: List<&2, U32>, +row_off: P.U64, +x: P.U64, +depth: U32) -> PngPixel:
  match cond:
    case True{}:
      p
    case False{}:
      p

def png_pixel.if_91(cond: Bool, +buf: List<&2, U32>, +row_off: P.U64, +x: P.U64, +depth: U32, +p: PngPixel, +color: U32) -> PngPixel:
  match cond:
    case True{}:
      +g = png_gray_scale(png_raw_sample(buf, row_off, x, depth, {P.U64{0, 2} : P.U64}, {P.U64{0, 0} : P.U64}), depth)
      p
    case False{}:
      png_pixel.if_92(U32.is_eq(color, {6 : U32}), p, buf, row_off, x, depth)

def png_pixel.if_89(cond: Bool, +buf: List<&2, U32>, +row_off: P.U64, +x: P.U64, +depth: U32, +pal_entries: P.U64, +palette: List<&2, U32>, +trns: List<&2, U32>, +p: PngPixel, +color: U32) -> PngPixel:
  match cond:
    case True{}:
      +idx = P.U64.from_u32(png_raw_sample(buf, row_off, x, depth, {P.U64{0, 1} : P.U64}, {P.U64{0, 0} : P.U64}))
      png_pixel.if_90(((P.U64.is_ge(idx, pal_entries) || P.U64.is_ge(P.U64.add(P.U64.mul(idx, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, palette)))) || P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(U32, trns)))), p, palette, idx, trns)
    case False{}:
      png_pixel.if_91(U32.is_eq(color, {4 : U32}), buf, row_off, x, depth, p, color)

def png_pixel.if_88(cond: Bool, +p: PngPixel, +buf: List<&2, U32>, +row_off: P.U64, +x: P.U64, +depth: U32, +color: U32, +pal_entries: P.U64, +palette: List<&2, U32>, +trns: List<&2, U32>) -> PngPixel:
  match cond:
    case True{}:
      p
    case False{}:
      png_pixel.if_89(U32.is_eq(color, {3 : U32}), buf, row_off, x, depth, pal_entries, palette, trns, p, color)

def png_pixel.if_87(cond: Bool, +buf: List<&2, U32>, +row_off: P.U64, +x: P.U64, +depth: U32, +p: PngPixel, +color: U32, +pal_entries: P.U64, +palette: List<&2, U32>, +trns: List<&2, U32>) -> PngPixel:
  match cond:
    case True{}:
      +g = png_gray_scale(png_raw_sample(buf, row_off, x, depth, {P.U64{0, 1} : P.U64}, {P.U64{0, 0} : P.U64}), depth)
      p
    case False{}:
      png_pixel.if_88(U32.is_eq(color, {2 : U32}), p, buf, row_off, x, depth, color, pal_entries, palette, trns)

def png_pixel(+buf: List<&2, U32>, +row_off: P.U64, +x: P.U64, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64) -> PngPixel:
  +p = {PngPixel{{0 : U32}, {0 : U32}, {0 : U32}, {255 : U32}, {True{} : Bool}} : PngPixel}
  png_pixel.if_87(U32.is_eq(color, {0 : U32}), buf, row_off, x, depth, p, color, pal_entries, palette, trns)

def png_store_pixel.if_93(cond: Bool, +out_rgba: List<&2, U32>, +dst: P.U64, +px: PngPixel) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(dst)), PngPixel.get_r(px))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 1} : P.U64}))), PngPixel.get_g(px))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 2} : P.U64}))), PngPixel.get_b(px))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 3} : P.U64}))), PngPixel.get_a(px))
      {True{} : Bool}

def png_store_pixel(+out_rgba: List<&2, U32>, +dst: P.U64, +px: PngPixel) -> Bool:
  png_store_pixel.if_93((Bool.not(PngPixel.get_ok(px)) || P.U64.is_ge(P.U64.add(dst, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba)))), out_rgba, dst, px)

def png_convert_row.while_exit_95(+x: P.U64, +w: U32, +buf: List<&2, U32>, +row_off: P.U64, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +out_off: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def png_convert_row.if_96(cond: Bool, +x: P.U64, +w: U32, +_fuel_94: Nat, +buf: List<&2, U32>, +row_off: P.U64, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +out_off: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      png_convert_row.while_94(_fuel_94, U32.is_lt(P.U64.to_u32(x), w), x, w, buf, row_off, depth, color, palette, trns, pal_entries, out_rgba, out_off)

@unsafe def png_convert_row.while_94(_fuel_94: Nat, _cond: Bool, +x: P.U64, +w: U32, +buf: List<&2, U32>, +row_off: P.U64, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +out_off: P.U64) -> Bool:
  match _fuel_94 _cond:
    case 0n _:
      png_convert_row.while_exit_95(x, w, buf, row_off, depth, color, palette, trns, pal_entries, out_rgba, out_off)
    case 1n+_ False{}:
      png_convert_row.while_exit_95(x, w, buf, row_off, depth, color, palette, trns, pal_entries, out_rgba, out_off)
    case 1n+_fuel_94 True{}:
      +px = png_pixel(buf, row_off, x, depth, color, palette, trns, pal_entries)
      png_convert_row.if_96(Bool.not(png_store_pixel(out_rgba, P.U64.add(out_off, P.U64.mul(x, {P.U64{0, 4} : P.U64})), px)), x, w, _fuel_94, buf, row_off, depth, color, palette, trns, pal_entries, out_rgba, out_off)

def png_convert_row(+buf: List<&2, U32>, +row_off: P.U64, +w: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +out_off: P.U64) -> Bool:
  +x = {P.U64{0, 0} : P.U64}
  png_convert_row.while_94(U32.to_nat(65536), U32.is_lt(P.U64.to_u32(x), w), x, w, buf, row_off, depth, color, palette, trns, pal_entries, out_rgba, out_off)

def png_scatter_row.while_exit_98(+c: P.U64, +pass_w: U32, +buf: List<&2, U32>, +row_off: P.U64, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +x0: U32, +dx: U32, +ty: U32, +w: U32, +out_rgba: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def png_scatter_row.if_99(cond: Bool, +c: P.U64, +pass_w: U32, +_fuel_97: Nat, +buf: List<&2, U32>, +row_off: P.U64, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +x0: U32, +dx: U32, +ty: U32, +w: U32, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +c = P.U64.add(c, {P.U64{0, 1} : P.U64})
      png_scatter_row.while_97(_fuel_97, U32.is_lt(P.U64.to_u32(c), pass_w), c, pass_w, buf, row_off, depth, color, palette, trns, pal_entries, x0, dx, ty, w, out_rgba)

@unsafe def png_scatter_row.while_97(_fuel_97: Nat, _cond: Bool, +c: P.U64, +pass_w: U32, +buf: List<&2, U32>, +row_off: P.U64, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +x0: U32, +dx: U32, +ty: U32, +w: U32, +out_rgba: List<&2, U32>) -> Bool:
  match _fuel_97 _cond:
    case 0n _:
      png_scatter_row.while_exit_98(c, pass_w, buf, row_off, depth, color, palette, trns, pal_entries, x0, dx, ty, w, out_rgba)
    case 1n+_ False{}:
      png_scatter_row.while_exit_98(c, pass_w, buf, row_off, depth, color, palette, trns, pal_entries, x0, dx, ty, w, out_rgba)
    case 1n+_fuel_97 True{}:
      +px = png_pixel(buf, row_off, c, depth, color, palette, trns, pal_entries)
      +tx = (x0 + (P.U64.to_u32(c) * dx : U32) : U32)
      +dst = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32(ty), P.U64.from_u32(w)), P.U64.from_u32(tx)), {P.U64{0, 4} : P.U64})
      png_scatter_row.if_99(Bool.not(png_store_pixel(out_rgba, dst, px)), c, pass_w, _fuel_97, buf, row_off, depth, color, palette, trns, pal_entries, x0, dx, ty, w, out_rgba)

def png_scatter_row(+buf: List<&2, U32>, +row_off: P.U64, +pass_w: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +w: U32, +x0: U32, +dx: U32, +ty: U32) -> Bool:
  +c = {P.U64{0, 0} : P.U64}
  png_scatter_row.while_97(U32.to_nat(65536), U32.is_lt(P.U64.to_u32(c), pass_w), c, pass_w, buf, row_off, depth, color, palette, trns, pal_entries, x0, dx, ty, w, out_rgba)

def png_decode_rows.while_exit_101(+y: P.U64, +h: U32, +stride: P.U64, +buf: List<&2, U32>, +row_bytes: P.U64, +bpp: P.U64, +w: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  {True{} : Bool}

def png_decode_rows.if_103(cond: Bool, +y: P.U64, +stride: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.add(P.U64.mul(P.U64.sub(y, {P.U64{0, 1} : P.U64}), stride), {P.U64{0, 1} : P.U64})

@unsafe def png_decode_rows.if_105(cond: Bool, +y: P.U64, +h: U32, +_fuel_100: Nat, +stride: P.U64, +buf: List<&2, U32>, +row_bytes: P.U64, +bpp: P.U64, +w: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      png_decode_rows.while_100(_fuel_100, P.U64.is_lt(y, P.U64.from_u32(h)), y, h, stride, buf, row_bytes, bpp, w, depth, color, palette, trns, pal_entries, out_rgba)

def png_decode_rows.if_104(cond: Bool, +buf: List<&2, U32>, +data_off: P.U64, +w: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +y: P.U64, +h: U32, +_fuel_100: Nat, +stride: P.U64, +row_bytes: P.U64, +bpp: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      png_decode_rows.if_105(Bool.not(png_convert_row(buf, data_off, w, depth, color, palette, trns, pal_entries, out_rgba, P.U64.mul(P.U64.mul(y, P.U64.from_u32(w)), {P.U64{0, 4} : P.U64}))), y, h, _fuel_100, stride, buf, row_bytes, bpp, w, depth, color, palette, trns, pal_entries, out_rgba)

def png_decode_rows.if_102(cond: Bool, +buf: List<&2, U32>, +row_off: P.U64, +y: P.U64, +stride: P.U64, +row_bytes: P.U64, +bpp: P.U64, +w: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +h: U32, +_fuel_100: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +filter = P.List.get_u32(buf, P.U64.to_u32(row_off))
      +data_off = P.U64.add(row_off, {P.U64{0, 1} : P.U64})
      +prev_off = png_decode_rows.if_103(P.U64.is_eq(y, {P.U64{0, 0} : P.U64}), y, stride)
      png_decode_rows.if_104(Bool.not(unfilter_row(buf, filter, data_off, prev_off, P.U64.is_gt(y, {P.U64{0, 0} : P.U64}), row_bytes, bpp)), buf, data_off, w, depth, color, palette, trns, pal_entries, out_rgba, y, h, _fuel_100, stride, row_bytes, bpp)

@unsafe def png_decode_rows.while_100(_fuel_100: Nat, _cond: Bool, +y: P.U64, +h: U32, +stride: P.U64, +buf: List<&2, U32>, +row_bytes: P.U64, +bpp: P.U64, +w: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  match _fuel_100 _cond:
    case 0n _:
      png_decode_rows.while_exit_101(y, h, stride, buf, row_bytes, bpp, w, depth, color, palette, trns, pal_entries, out_rgba)
    case 1n+_ False{}:
      png_decode_rows.while_exit_101(y, h, stride, buf, row_bytes, bpp, w, depth, color, palette, trns, pal_entries, out_rgba)
    case 1n+_fuel_100 True{}:
      +row_off = P.U64.mul(y, stride)
      png_decode_rows.if_102(P.U64.is_gt(P.U64.add(row_off, stride), P.U64.from_u32(P.List.len_u32(U32, buf))), buf, row_off, y, stride, row_bytes, bpp, w, depth, color, palette, trns, pal_entries, out_rgba, h, _fuel_100)

def png_decode_rows(+buf: List<&2, U32>, +w: U32, +h: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  +channels = png_channel_count(color)
  +row_bytes = png_row_bytes(w, channels, depth)
  +bpp = png_filter_bpp(channels, depth)
  +stride = P.U64.add(row_bytes, {P.U64{0, 1} : P.U64})
  +y = {P.U64{0, 0} : P.U64}
  png_decode_rows.while_100(U32.to_nat(65536), P.U64.is_lt(y, P.U64.from_u32(h)), y, h, stride, buf, row_bytes, bpp, w, depth, color, palette, trns, pal_entries, out_rgba)

def png_decode_adam7.while_exit_107(+p: P.U64, +w: U32, +h: U32, +channels: P.U64, +depth: U32, +raw_off: P.U64, +buf: List<&2, U32>, +bpp: P.U64, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def png_decode_adam7.while_exit_110(+ry: P.U64, +ph: U32, +raw_off: P.U64, +stride: P.U64, +buf: List<&2, U32>, +rb: P.U64, +bpp: P.U64, +y0: U32, +dy: U32, +pw: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +w: U32, +x0: U32, +dx: U32, +p: P.U64, +_fuel_106: Nat, +h: U32, +channels: P.U64) -> Bool:
  +raw_off = P.U64.add(raw_off, P.U64.mul(stride, P.U64.from_u32(ph)))
  +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
  png_decode_adam7.while_106(_fuel_106, P.U64.is_lt(p, {P.U64{0, 7} : P.U64}), p, w, h, channels, depth, raw_off, buf, bpp, color, palette, trns, pal_entries, out_rgba)

def png_decode_adam7.if_112(cond: Bool, +raw_off: P.U64, +ry: P.U64, +stride: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.add(P.U64.add(raw_off, P.U64.mul(P.U64.sub(ry, {P.U64{0, 1} : P.U64}), stride)), {P.U64{0, 1} : P.U64})

@unsafe def png_decode_adam7.if_114(cond: Bool, +ry: P.U64, +ph: U32, +_fuel_109: Nat, +raw_off: P.U64, +stride: P.U64, +buf: List<&2, U32>, +rb: P.U64, +bpp: P.U64, +y0: U32, +dy: U32, +pw: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +w: U32, +x0: U32, +dx: U32, +p: P.U64, +_fuel_106: Nat, +h: U32, +channels: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ry = P.U64.add(ry, {P.U64{0, 1} : P.U64})
      png_decode_adam7.while_109(_fuel_109, P.U64.is_lt(ry, P.U64.from_u32(ph)), ry, ph, raw_off, stride, buf, rb, bpp, y0, dy, pw, depth, color, palette, trns, pal_entries, out_rgba, w, x0, dx, p, _fuel_106, h, channels)

def png_decode_adam7.if_113(cond: Bool, +y0: U32, +ry: P.U64, +dy: U32, +buf: List<&2, U32>, +data_off: P.U64, +pw: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +w: U32, +x0: U32, +dx: U32, +ph: U32, +_fuel_109: Nat, +raw_off: P.U64, +stride: P.U64, +rb: P.U64, +bpp: P.U64, +p: P.U64, +_fuel_106: Nat, +h: U32, +channels: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ty = (y0 + (P.U64.to_u32(ry) * dy : U32) : U32)
      png_decode_adam7.if_114(Bool.not(png_scatter_row(buf, data_off, pw, depth, color, palette, trns, pal_entries, out_rgba, w, x0, dx, ty)), ry, ph, _fuel_109, raw_off, stride, buf, rb, bpp, y0, dy, pw, depth, color, palette, trns, pal_entries, out_rgba, w, x0, dx, p, _fuel_106, h, channels)

def png_decode_adam7.if_111(cond: Bool, +buf: List<&2, U32>, +row_off: P.U64, +ry: P.U64, +raw_off: P.U64, +stride: P.U64, +rb: P.U64, +bpp: P.U64, +y0: U32, +dy: U32, +pw: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +w: U32, +x0: U32, +dx: U32, +ph: U32, +_fuel_109: Nat, +p: P.U64, +_fuel_106: Nat, +h: U32, +channels: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +filter = P.List.get_u32(buf, P.U64.to_u32(row_off))
      +data_off = P.U64.add(row_off, {P.U64{0, 1} : P.U64})
      +prev_off = png_decode_adam7.if_112(P.U64.is_eq(ry, {P.U64{0, 0} : P.U64}), raw_off, ry, stride)
      png_decode_adam7.if_113(Bool.not(unfilter_row(buf, filter, data_off, prev_off, P.U64.is_gt(ry, {P.U64{0, 0} : P.U64}), rb, bpp)), y0, ry, dy, buf, data_off, pw, depth, color, palette, trns, pal_entries, out_rgba, w, x0, dx, ph, _fuel_109, raw_off, stride, rb, bpp, p, _fuel_106, h, channels)

@unsafe def png_decode_adam7.while_109(_fuel_109: Nat, _cond: Bool, +ry: P.U64, +ph: U32, +raw_off: P.U64, +stride: P.U64, +buf: List<&2, U32>, +rb: P.U64, +bpp: P.U64, +y0: U32, +dy: U32, +pw: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +w: U32, +x0: U32, +dx: U32, +p: P.U64, +_fuel_106: Nat, +h: U32, +channels: P.U64) -> Bool:
  match _fuel_109 _cond:
    case 0n _:
      png_decode_adam7.while_exit_110(ry, ph, raw_off, stride, buf, rb, bpp, y0, dy, pw, depth, color, palette, trns, pal_entries, out_rgba, w, x0, dx, p, _fuel_106, h, channels)
    case 1n+_ False{}:
      png_decode_adam7.while_exit_110(ry, ph, raw_off, stride, buf, rb, bpp, y0, dy, pw, depth, color, palette, trns, pal_entries, out_rgba, w, x0, dx, p, _fuel_106, h, channels)
    case 1n+_fuel_109 True{}:
      +row_off = P.U64.add(raw_off, P.U64.mul(ry, stride))
      png_decode_adam7.if_111(P.U64.is_gt(P.U64.add(row_off, stride), P.U64.from_u32(P.List.len_u32(U32, buf))), buf, row_off, ry, raw_off, stride, rb, bpp, y0, dy, pw, depth, color, palette, trns, pal_entries, out_rgba, w, x0, dx, ph, _fuel_109, p, _fuel_106, h, channels)

@unsafe def png_decode_adam7.if_108(cond: Bool, +pw: U32, +channels: P.U64, +depth: U32, +ph: U32, +raw_off: P.U64, +buf: List<&2, U32>, +bpp: P.U64, +y0: U32, +dy: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>, +w: U32, +x0: U32, +dx: U32, +p: P.U64, +_fuel_106: Nat, +h: U32) -> Bool:
  match cond:
    case True{}:
      +rb = png_row_bytes(pw, channels, depth)
      +stride = P.U64.add(rb, {P.U64{0, 1} : P.U64})
      +ry = {P.U64{0, 0} : P.U64}
      png_decode_adam7.while_109(U32.to_nat(65536), P.U64.is_lt(ry, P.U64.from_u32(ph)), ry, ph, raw_off, stride, buf, rb, bpp, y0, dy, pw, depth, color, palette, trns, pal_entries, out_rgba, w, x0, dx, p, _fuel_106, h, channels)
    case False{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      png_decode_adam7.while_106(_fuel_106, P.U64.is_lt(p, {P.U64{0, 7} : P.U64}), p, w, h, channels, depth, raw_off, buf, bpp, color, palette, trns, pal_entries, out_rgba)

@unsafe def png_decode_adam7.while_106(_fuel_106: Nat, _cond: Bool, +p: P.U64, +w: U32, +h: U32, +channels: P.U64, +depth: U32, +raw_off: P.U64, +buf: List<&2, U32>, +bpp: P.U64, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  match _fuel_106 _cond:
    case 0n _:
      png_decode_adam7.while_exit_107(p, w, h, channels, depth, raw_off, buf, bpp, color, palette, trns, pal_entries, out_rgba)
    case 1n+_ False{}:
      png_decode_adam7.while_exit_107(p, w, h, channels, depth, raw_off, buf, bpp, color, palette, trns, pal_entries, out_rgba)
    case 1n+_fuel_106 True{}:
      +x0 = P.List.get_u32(PASS_X0(), P.U64.to_u32(p))
      +y0 = P.List.get_u32(PASS_Y0(), P.U64.to_u32(p))
      +dx = P.List.get_u32(PASS_DX(), P.U64.to_u32(p))
      +dy = P.List.get_u32(PASS_DY(), P.U64.to_u32(p))
      +pw = png_pass_len(w, x0, dx)
      +ph = png_pass_len(h, y0, dy)
      png_decode_adam7.if_108((U32.is_ne(pw, {0 : U32}) && U32.is_ne(ph, {0 : U32})), pw, channels, depth, ph, raw_off, buf, bpp, y0, dy, color, palette, trns, pal_entries, out_rgba, w, x0, dx, p, _fuel_106, h)

def png_decode_adam7(+buf: List<&2, U32>, +w: U32, +h: U32, +depth: U32, +color: U32, +palette: List<&2, U32>, +trns: List<&2, U32>, +pal_entries: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  +channels = png_channel_count(color)
  +bpp = png_filter_bpp(channels, depth)
  +raw_off = {P.U64{0, 0} : P.U64}
  +p = {P.U64{0, 0} : P.U64}
  png_decode_adam7.while_106(U32.to_nat(65536), P.U64.is_lt(p, {P.U64{0, 7} : P.U64}), p, w, h, channels, depth, raw_off, buf, bpp, color, palette, trns, pal_entries, out_rgba)

def decode_png.if_124(cond: Bool, +inflate_tmp: List<&2, U32>, +info: PngInfo, +palette: List<&2, U32>, +trns: List<&2, U32>, +st: PngChunks, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      png_decode_rows(inflate_tmp, PngInfo.get_width(info), PngInfo.get_height(info), PngInfo.get_bit_depth(info), PngInfo.get_color_type(info), palette, trns, PngChunks.get_pal_entries(st), out_rgba)
    case False{}:
      png_decode_adam7(inflate_tmp, PngInfo.get_width(info), PngInfo.get_height(info), PngInfo.get_bit_depth(info), PngInfo.get_color_type(info), palette, trns, PngChunks.get_pal_entries(st), out_rgba)

def decode_png.if_125(cond: Bool, +fail: PngDecodeResult, +info: PngInfo) -> PngDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      {PngDecodeResult{PngInfo.get_width(info), PngInfo.get_height(info), {True{} : Bool}} : PngDecodeResult}

def decode_png.if_123(cond: Bool, +fail: PngDecodeResult, +info: PngInfo, +inflate_tmp: List<&2, U32>, +palette: List<&2, U32>, +trns: List<&2, U32>, +st: PngChunks, +out_rgba: List<&2, U32>) -> PngDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +ok = decode_png.if_124(U32.is_eq(PngInfo.get_interlace(info), {0 : U32}), inflate_tmp, info, palette, trns, st, out_rgba)
      decode_png.if_125(Bool.not(ok), fail, info)

def decode_png.if_122(cond: Bool, +fail: PngDecodeResult, +info: PngInfo, +out_rgba: List<&2, U32>, +inflate_tmp: List<&2, U32>, +palette: List<&2, U32>, +trns: List<&2, U32>, +st: PngChunks) -> PngDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      decode_png.if_123(P.U64.is_gt(P.U64.mul(P.U64.mul(P.U64.from_u32(PngInfo.get_width(info)), P.U64.from_u32(PngInfo.get_height(info))), {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba))), fail, info, inflate_tmp, palette, trns, st, out_rgba)

def decode_png.if_121(cond: Bool, +fail: PngDecodeResult, +idat_scratch: List<&2, U32>, +st: PngChunks, +inflate_tmp: List<&2, U32>, +expected: P.U64, +info: PngInfo, +out_rgba: List<&2, U32>, +palette: List<&2, U32>, +trns: List<&2, U32>) -> PngDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +zres = M_inflate.inflate_zlib_prefix(idat_scratch, PngChunks.get_idat_len(st), inflate_tmp)
      decode_png.if_122((Bool.not(M_inflate.InflateResult.get_ok(zres)) || P.U64.is_ne(M_inflate.InflateResult.get_written(zres), expected)), fail, info, out_rgba, inflate_tmp, palette, trns, st)

def decode_png.if_120(cond: Bool, +fail: PngDecodeResult, +info: PngInfo, +inflate_tmp: List<&2, U32>, +idat_scratch: List<&2, U32>, +st: PngChunks, +out_rgba: List<&2, U32>, +palette: List<&2, U32>, +trns: List<&2, U32>) -> PngDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +channels = png_channel_count(PngInfo.get_color_type(info))
      +expected = png_expected_raw(PngInfo.get_width(info), PngInfo.get_height(info), channels, PngInfo.get_bit_depth(info), PngInfo.get_interlace(info))
      decode_png.if_121((P.U64.is_eq(expected, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(expected, P.U64.from_u32(P.List.len_u32(U32, inflate_tmp)))), fail, idat_scratch, st, inflate_tmp, expected, info, out_rgba, palette, trns)

def decode_png.while_exit_119(+t: P.U64, +trns: List<&2, U32>, +src: List<&2, U32>, +info: PngInfo, +idat_scratch: List<&2, U32>, +palette: List<&2, U32>, +fail: PngDecodeResult, +inflate_tmp: List<&2, U32>, +out_rgba: List<&2, U32>) -> PngDecodeResult:
  +st = {PngChunks{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : PngChunks}
  decode_png.if_120(Bool.not(png_collect_chunks(src, info, idat_scratch, palette, trns, {PngChunks{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : PngChunks})), fail, info, inflate_tmp, idat_scratch, st, out_rgba, palette, trns)

def decode_png.while_118(_fuel_118: Nat, _cond: Bool, +t: P.U64, +trns: List<&2, U32>, +src: List<&2, U32>, +info: PngInfo, +idat_scratch: List<&2, U32>, +palette: List<&2, U32>, +fail: PngDecodeResult, +inflate_tmp: List<&2, U32>, +out_rgba: List<&2, U32>) -> PngDecodeResult:
  match _fuel_118 _cond:
    case 0n _:
      decode_png.while_exit_119(t, trns, src, info, idat_scratch, palette, fail, inflate_tmp, out_rgba)
    case 1n+_ False{}:
      decode_png.while_exit_119(t, trns, src, info, idat_scratch, palette, fail, inflate_tmp, out_rgba)
    case 1n+_fuel_118 True{}:
      +trns = P.List.set_at(U32, trns, U32.to_nat(P.U64.to_u32(t)), {255 : U32})
      +t = P.U64.add(t, {P.U64{0, 1} : P.U64})
      decode_png.while_118(_fuel_118, P.U64.is_lt(t, {P.U64{0, 256} : P.U64}), t, trns, src, info, idat_scratch, palette, fail, inflate_tmp, out_rgba)

def decode_png.while_exit_117(+z: P.U64, +palette: List<&2, U32>, +trns: List<&2, U32>, +src: List<&2, U32>, +info: PngInfo, +idat_scratch: List<&2, U32>, +fail: PngDecodeResult, +inflate_tmp: List<&2, U32>, +out_rgba: List<&2, U32>) -> PngDecodeResult:
  +t = {P.U64{0, 0} : P.U64}
  decode_png.while_118(U32.to_nat(65536), P.U64.is_lt(t, {P.U64{0, 256} : P.U64}), t, trns, src, info, idat_scratch, palette, fail, inflate_tmp, out_rgba)

def decode_png.while_116(_fuel_116: Nat, _cond: Bool, +z: P.U64, +palette: List<&2, U32>, +trns: List<&2, U32>, +src: List<&2, U32>, +info: PngInfo, +idat_scratch: List<&2, U32>, +fail: PngDecodeResult, +inflate_tmp: List<&2, U32>, +out_rgba: List<&2, U32>) -> PngDecodeResult:
  match _fuel_116 _cond:
    case 0n _:
      decode_png.while_exit_117(z, palette, trns, src, info, idat_scratch, fail, inflate_tmp, out_rgba)
    case 1n+_ False{}:
      decode_png.while_exit_117(z, palette, trns, src, info, idat_scratch, fail, inflate_tmp, out_rgba)
    case 1n+_fuel_116 True{}:
      +palette = P.List.set_at(U32, palette, U32.to_nat(P.U64.to_u32(z)), {0 : U32})
      +z = P.U64.add(z, {P.U64{0, 1} : P.U64})
      decode_png.while_116(_fuel_116, P.U64.is_lt(z, {P.U64{0, 768} : P.U64}), z, palette, trns, src, info, idat_scratch, fail, inflate_tmp, out_rgba)

def decode_png.if_115(cond: Bool, +fail: PngDecodeResult, +palette: List<&2, U32>, +trns: List<&2, U32>, +src: List<&2, U32>, +info: PngInfo, +idat_scratch: List<&2, U32>, +inflate_tmp: List<&2, U32>, +out_rgba: List<&2, U32>) -> PngDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +z = {P.U64{0, 0} : P.U64}
      decode_png.while_116(U32.to_nat(65536), P.U64.is_lt(z, {P.U64{0, 768} : P.U64}), z, palette, trns, src, info, idat_scratch, fail, inflate_tmp, out_rgba)

def decode_png(+src: List<&2, U32>, +out_rgba: List<&2, U32>, +idat_scratch: List<&2, U32>, +inflate_tmp: List<&2, U32>, +palette: List<&2, U32>, +trns: List<&2, U32>) -> PngDecodeResult:
  +info = parse_png_info(src)
  +fail = {PngDecodeResult{{0 : U32}, {0 : U32}, {False{} : Bool}} : PngDecodeResult}
  decode_png.if_115(((Bool.not(PngInfo.get_header_ok(info)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, palette)), {P.U64{0, 768} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, trns)), {P.U64{0, 256} : P.U64})), fail, palette, trns, src, info, idat_scratch, inflate_tmp, out_rgba)
