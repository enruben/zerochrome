import Base
import ../../rt/prim.bend as P

type FitLinesResult is Data:
  FitLinesResult{font_size_q16: P.I64, lines: U32}

def FitLinesResult.get_font_size_q16(s: FitLinesResult) -> P.I64:
  match s:
    case FitLinesResult{font_size_q16, _}:
      font_size_q16

def FitLinesResult.get_lines(s: FitLinesResult) -> U32:
  match s:
    case FitLinesResult{_, lines}:
      lines

type FillBoxResult is Data:
  FillBoxResult{count: U32, lines_used: U32, last_line_width_q16: P.I64, overflowed: Bool}

def FillBoxResult.get_count(s: FillBoxResult) -> U32:
  match s:
    case FillBoxResult{count, _, _, _}:
      count

def FillBoxResult.get_lines_used(s: FillBoxResult) -> U32:
  match s:
    case FillBoxResult{_, lines_used, _, _}:
      lines_used

def FillBoxResult.get_last_line_width_q16(s: FillBoxResult) -> P.I64:
  match s:
    case FillBoxResult{_, _, last_line_width_q16, _}:
      last_line_width_q16

def FillBoxResult.get_overflowed(s: FillBoxResult) -> Bool:
  match s:
    case FillBoxResult{_, _, _, overflowed}:
      overflowed

def Q16() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def ADV_WIDTH_CAP() -> P.I64:
  {P.I64{256, 0} : P.I64}

def min_u32.if_1(cond: Bool, +a: U32, +b: U32) -> U32:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_u32(+a: U32, +b: U32) -> U32:
  min_u32.if_1(U32.is_lt(a, b), a, b)

def nonneg.if_3(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      ADV_WIDTH_CAP()
    case False{}:
      v

def nonneg.if_2(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      nonneg.if_3(P.I64.is_gt(v, ADV_WIDTH_CAP()), v)

def nonneg(+v: P.I64) -> P.I64:
  nonneg.if_2(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def nonneg_spacing.if_5(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      ADV_WIDTH_CAP()
    case False{}:
      v

def nonneg_spacing.if_4(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      nonneg_spacing.if_5(P.I64.is_gt(v, ADV_WIDTH_CAP()), v)

def nonneg_spacing(+v: P.I64) -> P.I64:
  nonneg_spacing.if_4(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def utf8_codepoint_count.while_exit_7(+i: P.U64, +text: List<&2, U32>, +n: U32) -> U32:
  n

@unsafe def utf8_codepoint_count.if_8(cond: Bool, +n: U32, +i: P.U64, +text: List<&2, U32>, +_fuel_6: Nat) -> U32:
  match cond:
    case True{}:
      +n = (n + {1 : U32} : U32)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      utf8_codepoint_count.while_6(_fuel_6, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, n)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      utf8_codepoint_count.while_6(_fuel_6, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, n)

@unsafe def utf8_codepoint_count.while_6(_fuel_6: Nat, _cond: Bool, +i: P.U64, +text: List<&2, U32>, +n: U32) -> U32:
  match _fuel_6 _cond:
    case 0n _:
      utf8_codepoint_count.while_exit_7(i, text, n)
    case 1n+_ False{}:
      utf8_codepoint_count.while_exit_7(i, text, n)
    case 1n+_fuel_6 True{}:
      utf8_codepoint_count.if_8(U32.is_ne(U32.and(P.List.get_u32(text, P.U64.to_u32(i)), {192 : U32}), {128 : U32}), n, i, text, _fuel_6)

def utf8_codepoint_count(+text: List<&2, U32>) -> U32:
  +n = {0 : U32}
  +i = {P.U64{0, 0} : P.U64}
  utf8_codepoint_count.while_6(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, n)

def count_lines.while_exit_11(+i: P.U64, +text: List<&2, U32>, +n: U32) -> U32:
  n

@unsafe def count_lines.if_12(cond: Bool, +n: U32, +i: P.U64, +text: List<&2, U32>, +_fuel_10: Nat) -> U32:
  match cond:
    case True{}:
      +n = (n + {1 : U32} : U32)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_lines.while_10(_fuel_10, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, n)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_lines.while_10(_fuel_10, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, n)

@unsafe def count_lines.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +text: List<&2, U32>, +n: U32) -> U32:
  match _fuel_10 _cond:
    case 0n _:
      count_lines.while_exit_11(i, text, n)
    case 1n+_ False{}:
      count_lines.while_exit_11(i, text, n)
    case 1n+_fuel_10 True{}:
      count_lines.if_12(U32.is_eq(P.List.get_u32(text, P.U64.to_u32(i)), {10 : U32}), n, i, text, _fuel_10)

def count_lines.if_9(cond: Bool, +text: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +n = {1 : U32}
      +i = {P.U64{0, 0} : P.U64}
      count_lines.while_10(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, n)

def count_lines(+text: List<&2, U32>) -> U32:
  count_lines.if_9(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, text)), {P.U64{0, 0} : P.U64}), text)

def multiline_height.if_14(cond: Bool, +line_height_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      Q16()
    case False{}:
      line_height_q16

def multiline_height.if_13(cond: Bool, +line_height_q16: P.I64, +font_size_q16: P.I64, +line_count: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +mult = multiline_height.if_14(P.I64.is_le(line_height_q16, {P.I64{0, 0} : P.I64}), line_height_q16)
      +line_h = P.I64.div(P.I64.mul(nonneg(font_size_q16), mult), Q16())
      P.I64.mul(line_h, P.I64.from_u32(line_count))

def multiline_height(+line_count: U32, +font_size_q16: P.I64, +line_height_q16: P.I64) -> P.I64:
  multiline_height.if_13((U32.is_eq(line_count, {0 : U32}) || P.I64.is_le(font_size_q16, {P.I64{0, 0} : P.I64})), line_height_q16, font_size_q16, line_count)

def measure_text.if_17(cond: Bool, +total: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      total

def measure_text.while_exit_16(+i: U32, +limit: U32, +char_gids: List<&2, U32>, +glyph_advances: List<&2, P.I64>, +fs: P.I64, +total: P.I64, +ls: P.I64) -> P.I64:
  measure_text.if_17(P.I64.is_lt(total, {P.I64{0, 0} : P.I64}), total)

def measure_text.if_18(cond: Bool, +glyph_advances: List<&2, P.I64>, +gid: P.U64) -> P.I64:
  match cond:
    case True{}:
      nonneg(P.List.get_i64(glyph_advances, P.U64.to_u32(gid)))
    case False{}:
      {P.I64{0, 0} : P.I64}

def measure_text.while_15(_fuel_15: Nat, _cond: Bool, +i: U32, +limit: U32, +char_gids: List<&2, U32>, +glyph_advances: List<&2, P.I64>, +fs: P.I64, +total: P.I64, +ls: P.I64) -> P.I64:
  match _fuel_15 _cond:
    case 0n _:
      measure_text.while_exit_16(i, limit, char_gids, glyph_advances, fs, total, ls)
    case 1n+_ False{}:
      measure_text.while_exit_16(i, limit, char_gids, glyph_advances, fs, total, ls)
    case 1n+_fuel_15 True{}:
      +gid = P.U64.from_u32(P.List.get_u32(char_gids, P.U64.to_u32(P.U64.from_u32(i))))
      +adv_em = measure_text.if_18(P.U64.is_lt(gid, P.U64.from_u32(P.List.len_u32(P.I64, glyph_advances))), glyph_advances, gid)
      +adv = P.I64.div(P.I64.mul(adv_em, fs), Q16())
      +total = P.I64.add(total, P.I64.add(adv, ls))
      +i = (i + {1 : U32} : U32)
      measure_text.while_15(_fuel_15, U32.is_lt(i, limit), i, limit, char_gids, glyph_advances, fs, total, ls)

def measure_text(+text_utf8: List<&2, U32>, +glyph_advances: List<&2, P.I64>, +char_gids: List<&2, U32>, +letter_spacing_q16: P.I64, +font_size_q16: P.I64) -> P.I64:
  +n_chars = utf8_codepoint_count(text_utf8)
  +limit = min_u32(n_chars, P.U64.to_u32(P.U64.from_u32(P.List.len_u32(U32, char_gids))))
  +fs = nonneg(font_size_q16)
  +ls = letter_spacing_q16
  +total = {P.I64{0, 0} : P.I64}
  +i = {0 : U32}
  measure_text.while_15(U32.to_nat(65536), U32.is_lt(i, limit), i, limit, char_gids, glyph_advances, fs, total, ls)

def measure_units.while_exit_21(+i: U32, +n: U32, +advances_units: List<&2, P.I64>, +total: P.I64, +fs: P.I64, +units_per_em: P.I64, +ls: P.I64) -> P.I64:
  total

def measure_units.while_20(_fuel_20: Nat, _cond: Bool, +i: U32, +n: U32, +advances_units: List<&2, P.I64>, +total: P.I64, +fs: P.I64, +units_per_em: P.I64, +ls: P.I64) -> P.I64:
  match _fuel_20 _cond:
    case 0n _:
      measure_units.while_exit_21(i, n, advances_units, total, fs, units_per_em, ls)
    case 1n+_ False{}:
      measure_units.while_exit_21(i, n, advances_units, total, fs, units_per_em, ls)
    case 1n+_fuel_20 True{}:
      +a = nonneg(P.List.get_i64(advances_units, P.U64.to_u32(P.U64.from_u32(i))))
      +total = P.I64.add(total, P.I64.add(P.I64.div(P.I64.mul(a, fs), units_per_em), ls))
      +i = (i + {1 : U32} : U32)
      measure_units.while_20(_fuel_20, (U32.is_lt(i, n) && P.U64.is_lt(P.U64.from_u32(i), P.U64.from_u32(P.List.len_u32(P.I64, advances_units)))), i, n, advances_units, total, fs, units_per_em, ls)

def measure_units.if_19(cond: Bool, +font_size_q16: P.I64, +letter_spacing_q16: P.I64, +n: U32, +advances_units: List<&2, P.I64>, +units_per_em: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +fs = nonneg(font_size_q16)
      +ls = nonneg_spacing(letter_spacing_q16)
      +total = {P.I64{0, 0} : P.I64}
      +i = {0 : U32}
      measure_units.while_20(U32.to_nat(65536), (U32.is_lt(i, n) && P.U64.is_lt(P.U64.from_u32(i), P.U64.from_u32(P.List.len_u32(P.I64, advances_units)))), i, n, advances_units, total, fs, units_per_em, ls)

def measure_units(+advances_units: List<&2, P.I64>, +n: U32, +units_per_em: P.I64, +font_size_q16: P.I64, +letter_spacing_q16: P.I64) -> P.I64:
  measure_units.if_19((P.I64.is_le(units_per_em, {P.I64{0, 0} : P.I64}) || P.I64.is_le(font_size_q16, {P.I64{0, 0} : P.I64})), font_size_q16, letter_spacing_q16, n, advances_units, units_per_em)

def measure_advance_units(+advances_units: List<&2, P.I64>, +n: U32, +units_per_em: P.I64, +font_size_q16: P.I64, +letter_spacing_q16: P.I64) -> P.I64:
  measure_units(advances_units, n, units_per_em, font_size_q16, letter_spacing_q16)

def fit_text.while_exit_26(+lo: P.I64, +hi: P.I64, +advances_units: List<&2, P.I64>, +n: U32, +units_per_em: P.I64, +letter_spacing_q16: P.I64, +max_width_q16: P.I64) -> P.I64:
  lo

@unsafe def fit_text.if_27(cond: Bool, +lo: P.I64, +mid: P.I64, +hi: P.I64, +_fuel_25: Nat, +advances_units: List<&2, P.I64>, +n: U32, +units_per_em: P.I64, +letter_spacing_q16: P.I64, +max_width_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      +lo = mid
      fit_text.while_25(_fuel_25, P.I64.is_lt(lo, hi), lo, hi, advances_units, n, units_per_em, letter_spacing_q16, max_width_q16)
    case False{}:
      +hi = P.I64.sub(mid, {P.I64{0, 1} : P.I64})
      fit_text.while_25(_fuel_25, P.I64.is_lt(lo, hi), lo, hi, advances_units, n, units_per_em, letter_spacing_q16, max_width_q16)

@unsafe def fit_text.while_25(_fuel_25: Nat, _cond: Bool, +lo: P.I64, +hi: P.I64, +advances_units: List<&2, P.I64>, +n: U32, +units_per_em: P.I64, +letter_spacing_q16: P.I64, +max_width_q16: P.I64) -> P.I64:
  match _fuel_25 _cond:
    case 0n _:
      fit_text.while_exit_26(lo, hi, advances_units, n, units_per_em, letter_spacing_q16, max_width_q16)
    case 1n+_ False{}:
      fit_text.while_exit_26(lo, hi, advances_units, n, units_per_em, letter_spacing_q16, max_width_q16)
    case 1n+_fuel_25 True{}:
      +mid = P.I64.add(lo, P.I64.div(P.I64.add(P.I64.sub(hi, lo), {P.I64{0, 1} : P.I64}), {P.I64{0, 2} : P.I64}))
      +w = measure_units(advances_units, n, units_per_em, mid, letter_spacing_q16)
      fit_text.if_27(P.I64.is_le(w, max_width_q16), lo, mid, hi, _fuel_25, advances_units, n, units_per_em, letter_spacing_q16, max_width_q16)

def fit_text.if_24(cond: Bool, +max_font_size_q16: P.I64, +advances_units: List<&2, P.I64>, +n: U32, +units_per_em: P.I64, +letter_spacing_q16: P.I64, +max_width_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +lo = {P.I64{0, 0} : P.I64}
      +hi = max_font_size_q16
      fit_text.while_25(U32.to_nat(65536), P.I64.is_lt(lo, hi), lo, hi, advances_units, n, units_per_em, letter_spacing_q16, max_width_q16)

def fit_text.if_23(cond: Bool, +max_font_size_q16: P.I64, +max_width_q16: P.I64, +advances_units: List<&2, P.I64>, +n: U32, +units_per_em: P.I64, +letter_spacing_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      max_font_size_q16
    case False{}:
      fit_text.if_24(P.I64.is_le(max_width_q16, {P.I64{0, 0} : P.I64}), max_font_size_q16, advances_units, n, units_per_em, letter_spacing_q16, max_width_q16)

def fit_text.if_22(cond: Bool, +text_utf8: List<&2, U32>, +char_gids: List<&2, U32>, +advances_units: List<&2, P.I64>, +units_per_em: P.I64, +max_font_size_q16: P.I64, +letter_spacing_q16: P.I64, +max_width_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +n = min_u32(utf8_codepoint_count(text_utf8), min_u32(P.U64.to_u32(P.U64.from_u32(P.List.len_u32(U32, char_gids))), P.U64.to_u32(P.U64.from_u32(P.List.len_u32(P.I64, advances_units)))))
      +w0 = measure_units(advances_units, n, units_per_em, max_font_size_q16, letter_spacing_q16)
      fit_text.if_23((P.I64.is_eq(w0, {P.I64{0, 0} : P.I64}) || P.I64.is_le(w0, max_width_q16)), max_font_size_q16, max_width_q16, advances_units, n, units_per_em, letter_spacing_q16)

def fit_text(+text_utf8: List<&2, U32>, +char_gids: List<&2, U32>, +advances_units: List<&2, P.I64>, +units_per_em: P.I64, +max_width_q16: P.I64, +max_font_size_q16: P.I64, +letter_spacing_q16: P.I64) -> P.I64:
  fit_text.if_22((P.I64.is_le(units_per_em, {P.I64{0, 0} : P.I64}) || P.I64.is_le(max_font_size_q16, {P.I64{0, 0} : P.I64})), text_utf8, char_gids, advances_units, units_per_em, max_font_size_q16, letter_spacing_q16, max_width_q16)

def scaled_word.if_29(cond: Bool, +w: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1073741824} : P.I64}
    case False{}:
      w

def scaled_word.if_28(cond: Bool, +w: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      scaled_word.if_29(P.I64.is_gt(w, {P.I64{0, 1073741824} : P.I64}), w)

def scaled_word(+w: P.I64, +font_size_q16: P.I64) -> P.I64:
  +ww = scaled_word.if_28(P.I64.is_le(w, {P.I64{0, 0} : P.I64}), w)
  +fs = nonneg(font_size_q16)
  P.I64.div(P.I64.mul(ww, fs), Q16())

def wrap_word_lines.while_exit_33(+i: P.U64, +word_widths: List<&2, P.I64>, +font_size_q16: P.I64, +max_width_q16: P.I64, +lines: U32, +line_w: P.I64) -> P.Tup2<U32, Bool>:
  P.Tup2{lines, {True{} : Bool}}

@unsafe def wrap_word_lines.if_36(cond: Bool, +line_w: P.I64, +w: P.I64, +i: P.U64, +word_widths: List<&2, P.I64>, +_fuel_32: Nat, +font_size_q16: P.I64, +max_width_q16: P.I64, +lines: U32) -> P.Tup2<U32, Bool>:
  match cond:
    case True{}:
      +line_w = P.I64.add(line_w, w)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      wrap_word_lines.while_32(_fuel_32, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, word_widths))), i, word_widths, font_size_q16, max_width_q16, lines, line_w)
    case False{}:
      +lines = (lines + {1 : U32} : U32)
      +line_w = w
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      wrap_word_lines.while_32(_fuel_32, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, word_widths))), i, word_widths, font_size_q16, max_width_q16, lines, line_w)

@unsafe def wrap_word_lines.if_35(cond: Bool, +lines: U32, +line_w: P.I64, +w: P.I64, +i: P.U64, +word_widths: List<&2, P.I64>, +_fuel_32: Nat, +font_size_q16: P.I64, +max_width_q16: P.I64) -> P.Tup2<U32, Bool>:
  match cond:
    case True{}:
      +lines = {1 : U32}
      +line_w = w
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      wrap_word_lines.while_32(_fuel_32, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, word_widths))), i, word_widths, font_size_q16, max_width_q16, lines, line_w)
    case False{}:
      wrap_word_lines.if_36(P.I64.is_le(P.I64.add(line_w, w), max_width_q16), line_w, w, i, word_widths, _fuel_32, font_size_q16, max_width_q16, lines)

def wrap_word_lines.if_34(cond: Bool, +lines: U32, +line_w: P.I64, +w: P.I64, +max_width_q16: P.I64, +i: P.U64, +word_widths: List<&2, P.I64>, +_fuel_32: Nat, +font_size_q16: P.I64) -> P.Tup2<U32, Bool>:
  match cond:
    case True{}:
      P.Tup2{(lines + {1 : U32} : U32), {False{} : Bool}}
    case False{}:
      wrap_word_lines.if_35(U32.is_eq(lines, {0 : U32}), lines, line_w, w, i, word_widths, _fuel_32, font_size_q16, max_width_q16)

@unsafe def wrap_word_lines.while_32(_fuel_32: Nat, _cond: Bool, +i: P.U64, +word_widths: List<&2, P.I64>, +font_size_q16: P.I64, +max_width_q16: P.I64, +lines: U32, +line_w: P.I64) -> P.Tup2<U32, Bool>:
  match _fuel_32 _cond:
    case 0n _:
      wrap_word_lines.while_exit_33(i, word_widths, font_size_q16, max_width_q16, lines, line_w)
    case 1n+_ False{}:
      wrap_word_lines.while_exit_33(i, word_widths, font_size_q16, max_width_q16, lines, line_w)
    case 1n+_fuel_32 True{}:
      +w = scaled_word(P.List.get_i64(word_widths, P.U64.to_u32(i)), font_size_q16)
      wrap_word_lines.if_34(P.I64.is_gt(w, max_width_q16), lines, line_w, w, max_width_q16, i, word_widths, _fuel_32, font_size_q16)

def wrap_word_lines.if_31(cond: Bool, +word_widths: List<&2, P.I64>, +font_size_q16: P.I64, +max_width_q16: P.I64) -> P.Tup2<U32, Bool>:
  match cond:
    case True{}:
      P.Tup2{{0 : U32}, {False{} : Bool}}
    case False{}:
      +lines = {0 : U32}
      +line_w = {P.I64{0, 0} : P.I64}
      +i = {P.U64{0, 0} : P.U64}
      wrap_word_lines.while_32(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, word_widths))), i, word_widths, font_size_q16, max_width_q16, lines, line_w)

def wrap_word_lines.if_30(cond: Bool, +max_width_q16: P.I64, +word_widths: List<&2, P.I64>, +font_size_q16: P.I64) -> P.Tup2<U32, Bool>:
  match cond:
    case True{}:
      P.Tup2{{0 : U32}, {True{} : Bool}}
    case False{}:
      wrap_word_lines.if_31(P.I64.is_lt(max_width_q16, {P.I64{0, 0} : P.I64}), word_widths, font_size_q16, max_width_q16)

def wrap_word_lines(+word_widths: List<&2, P.I64>, +font_size_q16: P.I64, +max_width_q16: P.I64) -> P.Tup2<U32, Bool>:
  wrap_word_lines.if_30(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I64, word_widths)), {P.U64{0, 0} : P.U64}), max_width_q16, word_widths, font_size_q16)

def fit_text_on_n_lines.if_38(cond: Bool, +max_font_size_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      max_font_size_q16
    case False{}:
      {P.I64{0, 0} : P.I64}

def fit_text_on_n_lines.unpack_42(tup: P.Tup2<U32, Bool>, +lo: P.I64) -> FitLinesResult:
  match tup:
    case P.Tup2{+lines_final, +_}:
      {FitLinesResult{lo, lines_final} : FitLinesResult}

def fit_text_on_n_lines.while_exit_41(+lo: P.I64, +hi: P.I64, +word_widths: List<&2, P.I64>, +max_width_q16: P.I64, +max_lines: U32) -> FitLinesResult:
  fit_text_on_n_lines.unpack_42(wrap_word_lines(word_widths, lo, max_width_q16), lo)

@unsafe def fit_text_on_n_lines.if_44(cond: Bool, +lo: P.I64, +mid: P.I64, +hi: P.I64, +_fuel_40: Nat, +word_widths: List<&2, P.I64>, +max_width_q16: P.I64, +max_lines: U32) -> FitLinesResult:
  match cond:
    case True{}:
      +lo = mid
      fit_text_on_n_lines.while_40(_fuel_40, P.I64.is_lt(lo, hi), lo, hi, word_widths, max_width_q16, max_lines)
    case False{}:
      +hi = P.I64.sub(mid, {P.I64{0, 1} : P.I64})
      fit_text_on_n_lines.while_40(_fuel_40, P.I64.is_lt(lo, hi), lo, hi, word_widths, max_width_q16, max_lines)

def fit_text_on_n_lines.unpack_43(tup: P.Tup2<U32, Bool>, +max_lines: U32, +lo: P.I64, +mid: P.I64, +hi: P.I64, +_fuel_40: Nat, +word_widths: List<&2, P.I64>, +max_width_q16: P.I64) -> FitLinesResult:
  match tup:
    case P.Tup2{+lines, +okw}:
      fit_text_on_n_lines.if_44((okw && U32.is_le(lines, max_lines)), lo, mid, hi, _fuel_40, word_widths, max_width_q16, max_lines)

@unsafe def fit_text_on_n_lines.while_40(_fuel_40: Nat, _cond: Bool, +lo: P.I64, +hi: P.I64, +word_widths: List<&2, P.I64>, +max_width_q16: P.I64, +max_lines: U32) -> FitLinesResult:
  match _fuel_40 _cond:
    case 0n _:
      fit_text_on_n_lines.while_exit_41(lo, hi, word_widths, max_width_q16, max_lines)
    case 1n+_ False{}:
      fit_text_on_n_lines.while_exit_41(lo, hi, word_widths, max_width_q16, max_lines)
    case 1n+_fuel_40 True{}:
      +mid = P.I64.add(lo, P.I64.div(P.I64.add(P.I64.sub(hi, lo), {P.I64{0, 1} : P.I64}), {P.I64{0, 2} : P.I64}))
      fit_text_on_n_lines.unpack_43(wrap_word_lines(word_widths, mid, max_width_q16), max_lines, lo, mid, hi, _fuel_40, word_widths, max_width_q16)

def fit_text_on_n_lines.if_39(cond: Bool, +max_font_size_q16: P.I64, +word_widths: List<&2, P.I64>, +max_width_q16: P.I64, +max_lines: U32) -> FitLinesResult:
  match cond:
    case True{}:
      {FitLinesResult{{P.I64{0, 0} : P.I64}, {0 : U32}} : FitLinesResult}
    case False{}:
      +lo = {P.I64{0, 0} : P.I64}
      +hi = max_font_size_q16
      fit_text_on_n_lines.while_40(U32.to_nat(65536), P.I64.is_lt(lo, hi), lo, hi, word_widths, max_width_q16, max_lines)

def fit_text_on_n_lines.if_37(cond: Bool, +max_font_size_q16: P.I64, +max_lines: U32, +max_width_q16: P.I64, +word_widths: List<&2, P.I64>) -> FitLinesResult:
  match cond:
    case True{}:
      +fs = fit_text_on_n_lines.if_38(P.I64.is_gt(max_font_size_q16, {P.I64{0, 0} : P.I64}), max_font_size_q16)
      {FitLinesResult{fs, {0 : U32}} : FitLinesResult}
    case False{}:
      fit_text_on_n_lines.if_39(((U32.is_eq(max_lines, {0 : U32}) || P.I64.is_le(max_font_size_q16, {P.I64{0, 0} : P.I64})) || P.I64.is_lt(max_width_q16, {P.I64{0, 0} : P.I64})), max_font_size_q16, word_widths, max_width_q16, max_lines)

def fit_text_on_n_lines(+word_widths: List<&2, P.I64>, +max_lines: U32, +max_width_q16: P.I64, +max_font_size_q16: P.I64) -> FitLinesResult:
  fit_text_on_n_lines.if_37(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I64, word_widths)), {P.U64{0, 0} : P.U64}), max_font_size_q16, max_lines, max_width_q16, word_widths)

def fill_box_scan.while_exit_46(+i: P.U64, +word_widths: List<&2, P.I64>, +fs: P.I64, +box_width_q16: P.I64, +lines: U32, +line_w: P.I64, +cap: U32, +count: U32) -> P.Tup3<U32, U32, P.I64>:
  P.Tup3{count, lines, line_w}

@unsafe def fill_box_scan.if_50(cond: Bool, +i: P.U64, +word_widths: List<&2, P.I64>, +fs: P.I64, +box_width_q16: P.I64, +lines: U32, +line_w: P.I64, +cap: U32, +count: U32, +w: P.I64, +_fuel_45: Nat) -> P.Tup3<U32, U32, P.I64>:
  match cond:
    case True{}:
      fill_box_scan.while_exit_46(i, word_widths, fs, box_width_q16, lines, line_w, cap, count)
    case False{}:
      +lines = (lines + {1 : U32} : U32)
      +line_w = w
      +count = (count + {1 : U32} : U32)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      fill_box_scan.while_45(_fuel_45, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, word_widths))), i, word_widths, fs, box_width_q16, lines, line_w, cap, count)

@unsafe def fill_box_scan.if_49(cond: Bool, +line_w: P.I64, +w: P.I64, +count: U32, +i: P.U64, +word_widths: List<&2, P.I64>, +_fuel_45: Nat, +fs: P.I64, +box_width_q16: P.I64, +lines: U32, +cap: U32) -> P.Tup3<U32, U32, P.I64>:
  match cond:
    case True{}:
      +line_w = P.I64.add(line_w, w)
      +count = (count + {1 : U32} : U32)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      fill_box_scan.while_45(_fuel_45, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, word_widths))), i, word_widths, fs, box_width_q16, lines, line_w, cap, count)
    case False{}:
      fill_box_scan.if_50(U32.is_ge(lines, cap), i, word_widths, fs, box_width_q16, lines, line_w, cap, count, w, _fuel_45)

@unsafe def fill_box_scan.if_48(cond: Bool, +lines: U32, +line_w: P.I64, +w: P.I64, +count: U32, +i: P.U64, +word_widths: List<&2, P.I64>, +_fuel_45: Nat, +fs: P.I64, +box_width_q16: P.I64, +cap: U32) -> P.Tup3<U32, U32, P.I64>:
  match cond:
    case True{}:
      +lines = {1 : U32}
      +line_w = w
      +count = (count + {1 : U32} : U32)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      fill_box_scan.while_45(_fuel_45, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, word_widths))), i, word_widths, fs, box_width_q16, lines, line_w, cap, count)
    case False{}:
      fill_box_scan.if_49(P.I64.is_le(P.I64.add(line_w, w), box_width_q16), line_w, w, count, i, word_widths, _fuel_45, fs, box_width_q16, lines, cap)

def fill_box_scan.if_47(cond: Bool, +i: P.U64, +word_widths: List<&2, P.I64>, +fs: P.I64, +box_width_q16: P.I64, +lines: U32, +line_w: P.I64, +cap: U32, +count: U32, +w: P.I64, +_fuel_45: Nat) -> P.Tup3<U32, U32, P.I64>:
  match cond:
    case True{}:
      fill_box_scan.while_exit_46(i, word_widths, fs, box_width_q16, lines, line_w, cap, count)
    case False{}:
      fill_box_scan.if_48(U32.is_eq(lines, {0 : U32}), lines, line_w, w, count, i, word_widths, _fuel_45, fs, box_width_q16, cap)

@unsafe def fill_box_scan.while_45(_fuel_45: Nat, _cond: Bool, +i: P.U64, +word_widths: List<&2, P.I64>, +fs: P.I64, +box_width_q16: P.I64, +lines: U32, +line_w: P.I64, +cap: U32, +count: U32) -> P.Tup3<U32, U32, P.I64>:
  match _fuel_45 _cond:
    case 0n _:
      fill_box_scan.while_exit_46(i, word_widths, fs, box_width_q16, lines, line_w, cap, count)
    case 1n+_ False{}:
      fill_box_scan.while_exit_46(i, word_widths, fs, box_width_q16, lines, line_w, cap, count)
    case 1n+_fuel_45 True{}:
      +w = scaled_word(P.List.get_i64(word_widths, P.U64.to_u32(i)), fs)
      fill_box_scan.if_47(P.I64.is_gt(w, box_width_q16), i, word_widths, fs, box_width_q16, lines, line_w, cap, count, w, _fuel_45)

def fill_box_scan(+word_widths: List<&2, P.I64>, +box_width_q16: P.I64, +fs: P.I64, +cap: U32) -> P.Tup3<U32, U32, P.I64>:
  +count = {0 : U32}
  +lines = {0 : U32}
  +line_w = {P.I64{0, 0} : P.I64}
  +i = {P.U64{0, 0} : P.U64}
  fill_box_scan.while_45(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, word_widths))), i, word_widths, fs, box_width_q16, lines, line_w, cap, count)

def fill_text_box.if_52(cond: Bool, +line_height_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      Q16()
    case False{}:
      line_height_q16

def fill_text_box.unpack_55(tup: P.Tup3<U32, U32, P.I64>, +word_widths: List<&2, P.I64>) -> FillBoxResult:
  match tup:
    case P.Tup3{+count, +lines, +line_w}:
      {FillBoxResult{count, lines, line_w, U32.is_lt(count, P.U64.to_u32(P.U64.from_u32(P.List.len_u32(P.I64, word_widths))))} : FillBoxResult}

def fill_text_box.if_54(cond: Bool, +word_widths: List<&2, P.I64>, +box_width_q16: P.I64, +fs: P.I64, +cap: U32) -> FillBoxResult:
  match cond:
    case True{}:
      {FillBoxResult{{0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {True{} : Bool}} : FillBoxResult}
    case False{}:
      fill_text_box.unpack_55(fill_box_scan(word_widths, box_width_q16, fs, cap), word_widths)

def fill_text_box.if_53(cond: Bool, +box_height_q16: P.I64, +line_h: P.I64, +max_lines: U32, +word_widths: List<&2, P.I64>, +box_width_q16: P.I64, +fs: P.I64) -> FillBoxResult:
  match cond:
    case True{}:
      {FillBoxResult{{0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {True{} : Bool}} : FillBoxResult}
    case False{}:
      +height_lines = P.I64.to_u32(P.I64.div(box_height_q16, line_h))
      +cap = min_u32(max_lines, height_lines)
      fill_text_box.if_54(U32.is_eq(cap, {0 : U32}), word_widths, box_width_q16, fs, cap)

def fill_text_box.if_51(cond: Bool, +font_size_q16: P.I64, +line_height_q16: P.I64, +box_width_q16: P.I64, +box_height_q16: P.I64, +max_lines: U32, +word_widths: List<&2, P.I64>) -> FillBoxResult:
  match cond:
    case True{}:
      {FillBoxResult{{0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : FillBoxResult}
    case False{}:
      +fs = nonneg(font_size_q16)
      +mult = fill_text_box.if_52(P.I64.is_le(line_height_q16, {P.I64{0, 0} : P.I64}), line_height_q16)
      +line_h = P.I64.div(P.I64.mul(fs, mult), Q16())
      fill_text_box.if_53(((((P.I64.is_le(fs, {P.I64{0, 0} : P.I64}) || P.I64.is_le(line_h, {P.I64{0, 0} : P.I64})) || P.I64.is_lt(box_width_q16, {P.I64{0, 0} : P.I64})) || P.I64.is_lt(box_height_q16, {P.I64{0, 0} : P.I64})) || U32.is_eq(max_lines, {0 : U32})), box_height_q16, line_h, max_lines, word_widths, box_width_q16, fs)

def fill_text_box(+word_widths: List<&2, P.I64>, +box_width_q16: P.I64, +box_height_q16: P.I64, +font_size_q16: P.I64, +line_height_q16: P.I64, +max_lines: U32) -> FillBoxResult:
  fill_text_box.if_51(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I64, word_widths)), {P.U64{0, 0} : P.U64}), font_size_q16, line_height_q16, box_width_q16, box_height_q16, max_lines, word_widths)
