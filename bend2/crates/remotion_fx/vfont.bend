import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/color.bend as C_remotion_render_color

type GlyphSegs is Data:
  GlyphSegs{x0: List<&2, P.I64>, y0: List<&2, P.I64>, x1: List<&2, P.I64>, y1: List<&2, P.I64>, len: P.U64}

def GlyphSegs.get_x0(s: GlyphSegs) -> List<&2, P.I64>:
  match s:
    case GlyphSegs{x0, _, _, _, _}:
      x0

def GlyphSegs.get_y0(s: GlyphSegs) -> List<&2, P.I64>:
  match s:
    case GlyphSegs{_, y0, _, _, _}:
      y0

def GlyphSegs.get_x1(s: GlyphSegs) -> List<&2, P.I64>:
  match s:
    case GlyphSegs{_, _, x1, _, _}:
      x1

def GlyphSegs.get_y1(s: GlyphSegs) -> List<&2, P.I64>:
  match s:
    case GlyphSegs{_, _, _, y1, _}:
      y1

def GlyphSegs.get_len(s: GlyphSegs) -> P.U64:
  match s:
    case GlyphSegs{_, _, _, _, len}:
      len

def VFONT_SEGS() -> List<&2, U32>:
  {Con{{7777 : U32}, Con{{25022 : U32}, Con{{15002 : U32}, Con{{8494 : U32}, Con{{8561 : U32}, Con{{29074 : U32}, Con{{37525 : U32}, Con{{38263 : U32}, Con{{10119 : U32}, Con{{34729 : U32}, Con{{43436 : U32}, Con{{44174 : U32}, Con{{36398 : U32}, Con{{41857 : U32}, Con{{33089 : U32}, Con{{16675 : U32}, Con{{8982 : U32}, Con{{5657 : U32}, Con{{6444 : U32}, Con{{11342 : U32}, Con{{20110 : U32}, Con{{36524 : U32}, Con{{8494 : U32}, Con{{8545 : U32}, Con{{24979 : U32}, Con{{37798 : U32}, Con{{42665 : U32}, Con{{43420 : U32}, Con{{40046 : U32}, Con{{28206 : U32}, Con{{8494 : U32}, Con{{8609 : U32}, Con{{10135 : U32}, Con{{11950 : U32}, Con{{8494 : U32}, Con{{8609 : U32}, Con{{10135 : U32}, Con{{41857 : U32}, Con{{33089 : U32}, Con{{16675 : U32}, Con{{8982 : U32}, Con{{5657 : U32}, Con{{6444 : U32}, Con{{11342 : U32}, Con{{20110 : U32}, Con{{36524 : U32}, Con{{44200 : U32}, Con{{43112 : U32}, Con{{8494 : U32}, Con{{41390 : U32}, Con{{10151 : U32}, Con{{16769 : U32}, Con{{24942 : U32}, Con{{20110 : U32}, Con{{37274 : U32}, Con{{39565 : U32}, Con{{36206 : U32}, Con{{28238 : U32}, Con{{20012 : U32}, Con{{8494 : U32}, Con{{41256 : U32}, Con{{22190 : U32}, Con{{8494 : U32}, Con{{11950 : U32}, Con{{7697 : U32}, Con{{4457 : U32}, Con{{27057 : U32}, Con{{45502 : U32}, Con{{11809 : U32}, Con{{8622 : U32}, Con{{44705 : U32}, Con{{16769 : U32}, Con{{33187 : U32}, Con{{41910 : U32}, Con{{46777 : U32}, Con{{47532 : U32}, Con{{44174 : U32}, Con{{36430 : U32}, Con{{20012 : U32}, Con{{11289 : U32}, Con{{6422 : U32}, Con{{5667 : U32}, Con{{9025 : U32}, Con{{11809 : U32}, Con{{8561 : U32}, Con{{29091 : U32}, Con{{41894 : U32}, Con{{42616 : U32}, Con{{30760 : U32}, Con{{16769 : U32}, Con{{33187 : U32}, Con{{41910 : U32}, Con{{46777 : U32}, Con{{47532 : U32}, Con{{44174 : U32}, Con{{36430 : U32}, Con{{20012 : U32}, Con{{11289 : U32}, Con{{6422 : U32}, Con{{5667 : U32}, Con{{9025 : U32}, Con{{31679 : U32}, Con{{11809 : U32}, Con{{8561 : U32}, Con{{29091 : U32}, Con{{41894 : U32}, Con{{42616 : U32}, Con{{30760 : U32}, Con{{26798 : U32}, Con{{41857 : U32}, Con{{33089 : U32}, Con{{16675 : U32}, Con{{8997 : U32}, Con{{9543 : U32}, Con{{18312 : U32}, Con{{34986 : U32}, Con{{43692 : U32}, Con{{44174 : U32}, Con{{36430 : U32}, Con{{20012 : U32}, Con{{4529 : U32}, Con{{24942 : U32}, Con{{8490 : U32}, Con{{10813 : U32}, Con{{15710 : U32}, Con{{24190 : U32}, Con{{32413 : U32}, Con{{40362 : U32}, Con{{43681 : U32}, Con{{4462 : U32}, Con{{28337 : U32}, Con{{4414 : U32}, Con{{15974 : U32}, Con{{26270 : U32}, Con{{40625 : U32}, Con{{8622 : U32}, Con{{41262 : U32}, Con{{4455 : U32}, Con{{45415 : U32}, Con{{26478 : U32}, Con{{8609 : U32}, Con{{41262 : U32}, Con{{11950 : U32}, Con{{16769 : U32}, Con{{33187 : U32}, Con{{41900 : U32}, Con{{44174 : U32}, Con{{36430 : U32}, Con{{20012 : U32}, Con{{11299 : U32}, Con{{9025 : U32}, Con{{15252 : U32}, Con{{13409 : U32}, Con{{24942 : U32}, Con{{16030 : U32}, Con{{9281 : U32}, Con{{16769 : U32}, Con{{33187 : U32}, Con{{41894 : U32}, Con{{42542 : U32}, Con{{11950 : U32}, Con{{9025 : U32}, Con{{16769 : U32}, Con{{33187 : U32}, Con{{41893 : U32}, Con{{42375 : U32}, Con{{22407 : U32}, Con{{34729 : U32}, Con{{43436 : U32}, Con{{44174 : U32}, Con{{36430 : U32}, Con{{20012 : U32}, Con{{36481 : U32}, Con{{33050 : U32}, Con{{6842 : U32}, Con{{41265 : U32}, Con{{12582 : U32}, Con{{9846 : U32}, Con{{30376 : U32}, Con{{43180 : U32}, Con{{44174 : U32}, Con{{36430 : U32}, Con{{20012 : U32}, Con{{37489 : U32}, Con{{28993 : U32}, Con{{16676 : U32}, Con{{9260 : U32}, Con{{11342 : U32}, Con{{20110 : U32}, Con{{36524 : U32}, Con{{44201 : U32}, Con{{43399 : U32}, Con{{34631 : U32}, Con{{18217 : U32}, Con{{8609 : U32}, Con{{41294 : U32}, Con{{16769 : U32}, Con{{33187 : U32}, Con{{41893 : U32}, Con{{42375 : U32}, Con{{34631 : U32}, Con{{18213 : U32}, Con{{9507 : U32}, Con{{9025 : U32}, Con{{18217 : U32}, Con{{10540 : U32}, Con{{11342 : U32}, Con{{20110 : U32}, Con{{36524 : U32}, Con{{44201 : U32}, Con{{43399 : U32}, Con{{15710 : U32}, Con{{24206 : U32}, Con{{36523 : U32}, Con{{43939 : U32}, Con{{41857 : U32}, Con{{33089 : U32}, Con{{16675 : U32}, Con{{8998 : U32}, Con{{9800 : U32}, Con{{18568 : U32}, Con{{34982 : U32}, Con{{10408 : U32}, Con{{23918 : U32}, Con{{21861 : U32}, Con{{23660 : U32}, Con{{11937 : U32}, Con{{24938 : U32}, Con{{28014 : U32}, Con{{10408 : U32}, Con{{25708 : U32}, Con{{11937 : U32}, Con{{8770 : U32}, Con{{16964 : U32}, Con{{17444 : U32}, Con{{9250 : U32}, Con{{35755 : U32}, Con{{43949 : U32}, Con{{44429 : U32}, Con{{36235 : U32}, Con{{7870 : U32}, Con{{44598 : U32}, Con{{13875 : U32}, Con{{13137 : U32}, Con{{20849 : U32}, Con{{29059 : U32}, Con{{33653 : U32}, Con{{29993 : U32}, Con{{10540 : U32}, Con{{11342 : U32}, Con{{20094 : U32}, Con{{32426 : U32}, Con{{27743 : U32}, Con{{9025 : U32}, Con{{16769 : U32}, Con{{33187 : U32}, Con{{41893 : U32}, Con{{42344 : U32}, Con{{26730 : U32}, Con{{28014 : U32}, Con{{33108 : U32}, Con{{21576 : U32}, Con{{18524 : U32}, Con{{23695 : U32}, Con{{16756 : U32}, Con{{29832 : U32}, Con{{34940 : U32}, Con{{31823 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def VFONT_OFFSETS() -> List<&2, U32>:
  {Con{{0 : U32}, Con{{3 : U32}, Con{{13 : U32}, Con{{22 : U32}, Con{{30 : U32}, Con{{34 : U32}, Con{{37 : U32}, Con{{48 : U32}, Con{{51 : U32}, Con{{54 : U32}, Con{{59 : U32}, Con{{62 : U32}, Con{{64 : U32}, Con{{68 : U32}, Con{{71 : U32}, Con{{83 : U32}, Con{{89 : U32}, Con{{102 : U32}, Con{{109 : U32}, Con{{120 : U32}, Con{{122 : U32}, Con{{129 : U32}, Con{{131 : U32}, Con{{135 : U32}, Con{{137 : U32}, Con{{140 : U32}, Con{{143 : U32}, Con{{152 : U32}, Con{{155 : U32}, Con{{161 : U32}, Con{{172 : U32}, Con{{175 : U32}, Con{{183 : U32}, Con{{194 : U32}, Con{{196 : U32}, Con{{211 : U32}, Con{{222 : U32}, Con{{223 : U32}, Con{{224 : U32}, Con{{226 : U32}, Con{{227 : U32}, Con{{229 : U32}, Con{{231 : U32}, Con{{240 : U32}, Con{{241 : U32}, Con{{252 : U32}, Con{{253 : U32}, Con{{260 : U32}, Con{{264 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def VFONT_COUNTS() -> List<&2, U32>:
  {Con{{3 : U32}, Con{{10 : U32}, Con{{9 : U32}, Con{{8 : U32}, Con{{4 : U32}, Con{{3 : U32}, Con{{11 : U32}, Con{{3 : U32}, Con{{3 : U32}, Con{{5 : U32}, Con{{3 : U32}, Con{{2 : U32}, Con{{4 : U32}, Con{{3 : U32}, Con{{12 : U32}, Con{{6 : U32}, Con{{13 : U32}, Con{{7 : U32}, Con{{11 : U32}, Con{{2 : U32}, Con{{7 : U32}, Con{{2 : U32}, Con{{4 : U32}, Con{{2 : U32}, Con{{3 : U32}, Con{{3 : U32}, Con{{9 : U32}, Con{{3 : U32}, Con{{6 : U32}, Con{{11 : U32}, Con{{3 : U32}, Con{{8 : U32}, Con{{11 : U32}, Con{{2 : U32}, Con{{15 : U32}, Con{{11 : U32}, Con{{1 : U32}, Con{{1 : U32}, Con{{2 : U32}, Con{{1 : U32}, Con{{2 : U32}, Con{{2 : U32}, Con{{9 : U32}, Con{{1 : U32}, Con{{11 : U32}, Con{{1 : U32}, Con{{7 : U32}, Con{{4 : U32}, Con{{4 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def isqrt_i64.while_exit_3(+y: P.I64, +x: P.I64, +n: P.I64) -> P.I64:
  x

@unsafe def isqrt_i64.if_4(cond: Bool, +y: P.I64, +x: P.I64, +n: P.I64, +_fuel_2: Nat) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +y = P.I64.div(P.I64.add(x, P.I64.div(n, x)), {P.I64{0, 2} : P.I64})
      isqrt_i64.while_2(_fuel_2, P.I64.is_lt(y, x), y, x, n)

@unsafe def isqrt_i64.while_2(_fuel_2: Nat, _cond: Bool, +y: P.I64, +x: P.I64, +n: P.I64) -> P.I64:
  match _fuel_2 _cond:
    case 0n _:
      isqrt_i64.while_exit_3(y, x, n)
    case 1n+_ False{}:
      isqrt_i64.while_exit_3(y, x, n)
    case 1n+_fuel_2 True{}:
      +x = y
      isqrt_i64.if_4(P.I64.is_le(x, {P.I64{0, 0} : P.I64}), y, x, n, _fuel_2)

def isqrt_i64.if_1(cond: Bool, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +x = n
      +y = P.I64.div(P.I64.add(x, {P.I64{0, 1} : P.I64}), {P.I64{0, 2} : P.I64})
      isqrt_i64.while_2(U32.to_nat(65536), P.I64.is_lt(y, x), y, x, n)

def isqrt_i64(+n: P.I64) -> P.I64:
  isqrt_i64.if_1(P.I64.is_le(n, {P.I64{0, 0} : P.I64}), n)

def clamp_axis.if_6(cond: Bool, +lim: P.I64, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I64.to_i32(lim)
    case False{}:
      P.I64.to_i32(v)

def clamp_axis.if_5(cond: Bool, +v: P.I64, +lim: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      clamp_axis.if_6(P.I64.is_gt(v, lim), lim, v)

def clamp_axis(+v: P.I64, +limit: U32) -> P.I32:
  +lim = P.I64.from_u32(limit)
  clamp_axis.if_5(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v, lim)

def symbol_index.if_19(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(48)
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

def symbol_index.if_18(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(47)
    case False{}:
      symbol_index.if_19(U32.is_eq(ch, {41 : U32}))

def symbol_index.if_17(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(46)
    case False{}:
      symbol_index.if_18(U32.is_eq(ch, {40 : U32}), ch)

def symbol_index.if_16(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(45)
    case False{}:
      symbol_index.if_17(U32.is_eq(ch, {63 : U32}), ch)

def symbol_index.if_15(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(44)
    case False{}:
      symbol_index.if_16(U32.is_eq(ch, {44 : U32}), ch)

def symbol_index.if_14(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(43)
    case False{}:
      symbol_index.if_15(U32.is_eq(ch, {38 : U32}), ch)

def symbol_index.if_13(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(42)
    case False{}:
      symbol_index.if_14(U32.is_eq(ch, {95 : U32}), ch)

def symbol_index.if_12(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(41)
    case False{}:
      symbol_index.if_13(U32.is_eq(ch, {37 : U32}), ch)

def symbol_index.if_11(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(40)
    case False{}:
      symbol_index.if_12(U32.is_eq(ch, {43 : U32}), ch)

def symbol_index.if_10(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(39)
    case False{}:
      symbol_index.if_11(U32.is_eq(ch, {33 : U32}), ch)

def symbol_index.if_9(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(38)
    case False{}:
      symbol_index.if_10(U32.is_eq(ch, {47 : U32}), ch)

def symbol_index.if_8(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(37)
    case False{}:
      symbol_index.if_9(U32.is_eq(ch, {58 : U32}), ch)

def symbol_index.if_7(cond: Bool, +ch: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(36)
    case False{}:
      symbol_index.if_8(U32.is_eq(ch, {46 : U32}), ch)

def symbol_index(+ch: U32) -> P.I32:
  symbol_index.if_7(U32.is_eq(ch, {45 : U32}), ch)

def glyph_index.if_22(cond: Bool, +ch: U32) -> P.Tup2<P.I32, Bool>:
  match cond:
    case True{}:
      P.Tup2{P.I32.from_u32(((ch - {48 : U32} : U32) + {26 : U32} : U32)), {False{} : Bool}}
    case False{}:
      P.Tup2{symbol_index(ch), {False{} : Bool}}

def glyph_index.if_21(cond: Bool, +ch: U32) -> P.Tup2<P.I32, Bool>:
  match cond:
    case True{}:
      P.Tup2{P.I32.from_u32((ch - {97 : U32} : U32)), {True{} : Bool}}
    case False{}:
      glyph_index.if_22((U32.is_ge(ch, {48 : U32}) && U32.is_le(ch, {57 : U32})), ch)

def glyph_index.if_20(cond: Bool, +ch: U32) -> P.Tup2<P.I32, Bool>:
  match cond:
    case True{}:
      P.Tup2{P.I32.from_u32((ch - {65 : U32} : U32)), {False{} : Bool}}
    case False{}:
      glyph_index.if_21((U32.is_ge(ch, {97 : U32}) && U32.is_le(ch, {122 : U32})), ch)

def glyph_index(+ch: U32) -> P.Tup2<P.I32, Bool>:
  glyph_index.if_20((U32.is_ge(ch, {65 : U32}) && U32.is_le(ch, {90 : U32})), ch)

def seg_dist2_q8.if_25(cond: Bool, +px: P.I64, +x1: P.I64, +py: P.I64, +y1: P.I64, +x0: P.I64, +vx: P.I64, +dot: P.I64, +len2: P.I64, +y0: P.I64, +vy: P.I64) -> P.I64:
  match cond:
    case True{}:
      +ex = P.I64.sub(px, x1)
      +ey = P.I64.sub(py, y1)
      P.I64.add(P.I64.mul(ex, ex), P.I64.mul(ey, ey))
    case False{}:
      +cx = P.I64.add(x0, P.I64.div(P.I64.mul(vx, dot), len2))
      +cy = P.I64.add(y0, P.I64.div(P.I64.mul(vy, dot), len2))
      +dx = P.I64.sub(px, cx)
      +dy = P.I64.sub(py, cy)
      P.I64.add(P.I64.mul(dx, dx), P.I64.mul(dy, dy))

def seg_dist2_q8.if_24(cond: Bool, +wx: P.I64, +wy: P.I64, +dot: P.I64, +len2: P.I64, +px: P.I64, +x1: P.I64, +py: P.I64, +y1: P.I64, +x0: P.I64, +vx: P.I64, +y0: P.I64, +vy: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(P.I64.mul(wx, wx), P.I64.mul(wy, wy))
    case False{}:
      seg_dist2_q8.if_25(P.I64.is_ge(dot, len2), px, x1, py, y1, x0, vx, dot, len2, y0, vy)

def seg_dist2_q8.if_23(cond: Bool, +wx: P.I64, +wy: P.I64, +vx: P.I64, +vy: P.I64, +len2: P.I64, +px: P.I64, +x1: P.I64, +py: P.I64, +y1: P.I64, +x0: P.I64, +y0: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(P.I64.mul(wx, wx), P.I64.mul(wy, wy))
    case False{}:
      +dot = P.I64.add(P.I64.mul(wx, vx), P.I64.mul(wy, vy))
      seg_dist2_q8.if_24(P.I64.is_le(dot, {P.I64{0, 0} : P.I64}), wx, wy, dot, len2, px, x1, py, y1, x0, vx, y0, vy)

def seg_dist2_q8(+px: P.I64, +py: P.I64, +x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64) -> P.I64:
  +vx = P.I64.sub(x1, x0)
  +vy = P.I64.sub(y1, y0)
  +wx = P.I64.sub(px, x0)
  +wy = P.I64.sub(py, y0)
  +len2 = P.I64.add(P.I64.mul(vx, vx), P.I64.mul(vy, vy))
  seg_dist2_q8.if_23(P.I64.is_le(len2, {P.I64{0, 0} : P.I64}), wx, wy, vx, vy, len2, px, x1, py, y1, x0, y0)

def cov_from_dist2.if_28(cond: Bool, +d2: P.I64, +outer: P.I64, +span: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 255} : P.I64}
    case False{}:
      +dist = isqrt_i64(d2)
      C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(P.I64.sub(outer, dist), {P.I64{0, 255} : P.I64}), span), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})

def cov_from_dist2.if_27(cond: Bool, +span: P.I64, +d2: P.I64, +outer: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 255} : P.I64}
    case False{}:
      cov_from_dist2.if_28(P.I64.is_le(span, {P.I64{0, 0} : P.I64}), d2, outer, span)

def cov_from_dist2.if_26(cond: Bool, +d2: P.I64, +inner2: P.I64, +span: P.I64, +outer: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      cov_from_dist2.if_27(P.I64.is_le(d2, inner2), span, d2, outer)

def cov_from_dist2(+d2: P.I64, +inner2: P.I64, +outer: P.I64, +outer2: P.I64, +span: P.I64) -> P.I64:
  cov_from_dist2.if_26(P.I64.is_ge(d2, outer2), d2, inner2, span, outer)

def load_glyph_segs.if_30(cond: Bool, +cnt_raw: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 16} : P.U64}
    case False{}:
      cnt_raw

def load_glyph_segs.if_31(cond: Bool, +size_px: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul(P.I64.from_i32(size_px), {P.I64{0, 208} : P.I64})
    case False{}:
      P.I64.mul(P.I64.from_i32(size_px), {P.I64{0, 256} : P.I64})

def load_glyph_segs.if_32(cond: Bool, +size_px: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul(P.I64.from_i32(size_px), {P.I64{0, 44} : P.I64})
    case False{}:
      {P.I64{0, 0} : P.I64}

def load_glyph_segs.while_exit_34(+k: P.U64, +cnt: P.U64, +start: P.U64, +g: GlyphSegs, +x_base: P.I64, +w_q8: P.I64, +y_base: P.I64, +h_q8: P.I64) -> GlyphSegs:
  g

@unsafe def load_glyph_segs.if_35(cond: Bool, +si: P.U64, +g: GlyphSegs, +k: P.U64, +x_base: P.I64, +w_q8: P.I64, +y_base: P.I64, +h_q8: P.I64, +cnt: P.U64, +_fuel_33: Nat, +start: P.U64) -> GlyphSegs:
  match cond:
    case True{}:
      +p = P.List.get_u32(VFONT_SEGS(), P.U64.to_u32(si))
      +gx0 = P.I64.from_u32(U32.and(U32.shrn(p, U32.to_nat({12 : U32})), {15 : U32}))
      +gy0 = P.I64.from_u32(U32.and(U32.shrn(p, U32.to_nat({8 : U32})), {15 : U32}))
      +gx1 = P.I64.from_u32(U32.and(U32.shrn(p, U32.to_nat({4 : U32})), {15 : U32}))
      +gy1 = P.I64.from_u32(U32.and(p, {15 : U32}))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      load_glyph_segs.while_33(_fuel_33, P.U64.is_lt(k, cnt), k, cnt, start, g, x_base, w_q8, y_base, h_q8)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      load_glyph_segs.while_33(_fuel_33, P.U64.is_lt(k, cnt), k, cnt, start, g, x_base, w_q8, y_base, h_q8)

@unsafe def load_glyph_segs.while_33(_fuel_33: Nat, _cond: Bool, +k: P.U64, +cnt: P.U64, +start: P.U64, +g: GlyphSegs, +x_base: P.I64, +w_q8: P.I64, +y_base: P.I64, +h_q8: P.I64) -> GlyphSegs:
  match _fuel_33 _cond:
    case 0n _:
      load_glyph_segs.while_exit_34(k, cnt, start, g, x_base, w_q8, y_base, h_q8)
    case 1n+_ False{}:
      load_glyph_segs.while_exit_34(k, cnt, start, g, x_base, w_q8, y_base, h_q8)
    case 1n+_fuel_33 True{}:
      +si = P.U64.add(start, k)
      load_glyph_segs.if_35(P.U64.is_lt(si, {P.U64{0, 268} : P.U64}), si, g, k, x_base, w_q8, y_base, h_q8, cnt, _fuel_33, start)

def load_glyph_segs.if_29(cond: Bool, +g: GlyphSegs, +idx: P.U64, +size_px: P.I32, +is_lower: Bool, +x: P.I32, +y: P.I32) -> GlyphSegs:
  match cond:
    case True{}:
      g
    case False{}:
      +start = P.U64.from_u32(P.List.get_u32(VFONT_OFFSETS(), P.U64.to_u32(idx)))
      +cnt_raw = P.U64.from_u32(P.List.get_u32(VFONT_COUNTS(), P.U64.to_u32(idx)))
      +cnt = load_glyph_segs.if_30(P.U64.is_gt(cnt_raw, {P.U64{0, 16} : P.U64}), cnt_raw)
      +w_q8 = P.I64.div(P.I64.mul(P.I64.from_i32(size_px), {P.I64{0, 168} : P.I64}), {P.I64{0, 1} : P.I64})
      +h_q8 = load_glyph_segs.if_31(is_lower, size_px)
      +x_base = P.I64.mul(P.I64.from_i32(x), {P.I64{0, 256} : P.I64})
      +y_base = P.I64.add(P.I64.mul(P.I64.from_i32(y), {P.I64{0, 256} : P.I64}), load_glyph_segs.if_32(is_lower, size_px))
      +k = {P.U64{0, 0} : P.U64}
      load_glyph_segs.while_33(U32.to_nat(65536), P.U64.is_lt(k, cnt), k, cnt, start, g, x_base, w_q8, y_base, h_q8)

def load_glyph_segs(+idx: P.U64, +x: P.I32, +y: P.I32, +size_px: P.I32, +is_lower: Bool) -> GlyphSegs:
  +g = {GlyphSegs{P.List.repeat(P.I64, {16 : U32}, {P.I64{0, 0} : P.I64}), P.List.repeat(P.I64, {16 : U32}, {P.I64{0, 0} : P.I64}), P.List.repeat(P.I64, {16 : U32}, {P.I64{0, 0} : P.I64}), P.List.repeat(P.I64, {16 : U32}, {P.I64{0, 0} : P.I64}), {P.U64{0, 0} : P.U64}} : GlyphSegs}
  load_glyph_segs.if_29(P.U64.is_ge(idx, {P.U64{0, 49} : P.U64}), g, idx, size_px, is_lower, x, y)

def min_glyph_dist2.while_exit_37(+k: P.U64, +segs: GlyphSegs, +px_q8: P.I64, +py_q8: P.I64, +best: P.I64) -> P.I64:
  best

@unsafe def min_glyph_dist2.if_38(cond: Bool, +best: P.I64, +d2: P.I64, +k: P.U64, +segs: GlyphSegs, +_fuel_36: Nat, +px_q8: P.I64, +py_q8: P.I64) -> P.I64:
  match cond:
    case True{}:
      +best = d2
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      min_glyph_dist2.while_36(_fuel_36, (P.U64.is_lt(k, GlyphSegs.get_len(segs)) && P.U64.is_lt(k, {P.U64{0, 16} : P.U64})), k, segs, px_q8, py_q8, best)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      min_glyph_dist2.while_36(_fuel_36, (P.U64.is_lt(k, GlyphSegs.get_len(segs)) && P.U64.is_lt(k, {P.U64{0, 16} : P.U64})), k, segs, px_q8, py_q8, best)

@unsafe def min_glyph_dist2.while_36(_fuel_36: Nat, _cond: Bool, +k: P.U64, +segs: GlyphSegs, +px_q8: P.I64, +py_q8: P.I64, +best: P.I64) -> P.I64:
  match _fuel_36 _cond:
    case 0n _:
      min_glyph_dist2.while_exit_37(k, segs, px_q8, py_q8, best)
    case 1n+_ False{}:
      min_glyph_dist2.while_exit_37(k, segs, px_q8, py_q8, best)
    case 1n+_fuel_36 True{}:
      +d2 = seg_dist2_q8(px_q8, py_q8, P.List.get_i64(GlyphSegs.get_x0(segs), P.U64.to_u32(k)), P.List.get_i64(GlyphSegs.get_y0(segs), P.U64.to_u32(k)), P.List.get_i64(GlyphSegs.get_x1(segs), P.U64.to_u32(k)), P.List.get_i64(GlyphSegs.get_y1(segs), P.U64.to_u32(k)))
      min_glyph_dist2.if_38(P.I64.is_lt(d2, best), best, d2, k, segs, _fuel_36, px_q8, py_q8)

def min_glyph_dist2(+segs: GlyphSegs, +px_q8: P.I64, +py_q8: P.I64) -> P.I64:
  +best = {P.I64{2095, 2043514880} : P.I64}
  +k = {P.U64{0, 0} : P.U64}
  min_glyph_dist2.while_36(U32.to_nat(65536), (P.U64.is_lt(k, GlyphSegs.get_len(segs)) && P.U64.is_lt(k, {P.U64{0, 16} : P.U64})), k, segs, px_q8, py_q8, best)

def vchar_advance.if_39(cond: Bool, +adv: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      P.I64.to_i32(adv)

def vchar_advance(+size_px: P.I32) -> P.I32:
  +adv = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_i32(size_px), {P.I64{0, 76} : P.I64}), {P.I64{0, 50} : P.I64}), {P.I64{0, 100} : P.I64})
  vchar_advance.if_39(P.I64.is_lt(adv, {P.I64{0, 1} : P.I64}), adv)

def measure_vtext_width.if_41(cond: Bool, +gw: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      gw

def measure_vtext_width.if_40(cond: Bool, +size_px: P.I32, +len: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      +adv = P.I64.from_i32(vchar_advance(size_px))
      +gw = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_i32(size_px), {P.I64{0, 66} : P.I64}), {P.I64{0, 50} : P.I64}), {P.I64{0, 100} : P.I64})
      +glyph_w = measure_vtext_width.if_41(P.I64.is_lt(gw, {P.I64{0, 1} : P.I64}), gw)
      P.I64.to_i32(P.I64.add(P.I64.mul(P.I64.sub(P.I64.from_u64(len), {P.I64{0, 1} : P.I64}), adv), glyph_w))

def measure_vtext_width(+len: P.U64, +size_px: P.I32) -> P.I32:
  measure_vtext_width.if_40((P.U64.is_eq(len, {P.U64{0, 0} : P.U64}) || P.I32.is_le(size_px, P.I32.from_u32(0))), size_px, len)

def fit_vtext_size.while_exit_47(+s: P.I32, +len: P.U64, +max_width: P.I32) -> P.I32:
  s

def fit_vtext_size.while_46(_fuel_46: Nat, _cond: Bool, +s: P.I32, +len: P.U64, +max_width: P.I32) -> P.I32:
  match _fuel_46 _cond:
    case 0n _:
      fit_vtext_size.while_exit_47(s, len, max_width)
    case 1n+_ False{}:
      fit_vtext_size.while_exit_47(s, len, max_width)
    case 1n+_fuel_46 True{}:
      +s = P.I32.sub(s, P.I32.from_u32(1))
      fit_vtext_size.while_46(_fuel_46, (P.I32.is_gt(s, P.I32.from_u32(1)) && P.I32.is_gt(measure_vtext_width(len, s), max_width)), s, len, max_width)

def fit_vtext_size.if_45(cond: Bool, +max_size: P.I32, +max_width: P.I32, +denom: P.I64, +len: P.U64) -> P.I32:
  match cond:
    case True{}:
      max_size
    case False{}:
      +est = P.I64.div(P.I64.mul(P.I64.from_i32(max_width), {P.I64{0, 100} : P.I64}), denom)
      +s = P.I64.to_i32(C_remotion_animate_fixed.clamp_i64(est, {P.I64{0, 1} : P.I64}, P.I64.from_i32(max_size)))
      fit_vtext_size.while_46(U32.to_nat(65536), (P.I32.is_gt(s, P.I32.from_u32(1)) && P.I32.is_gt(measure_vtext_width(len, s), max_width)), s, len, max_width)

def fit_vtext_size.if_44(cond: Bool, +len: P.U64, +max_size: P.I32, +max_width: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      +denom = P.I64.add(P.I64.mul(P.I64.sub(P.I64.from_u64(len), {P.I64{0, 1} : P.I64}), {P.I64{0, 76} : P.I64}), {P.I64{0, 66} : P.I64})
      fit_vtext_size.if_45(P.I64.is_le(denom, {P.I64{0, 0} : P.I64}), max_size, max_width, denom, len)

def fit_vtext_size.if_43(cond: Bool, +max_size: P.I32, +max_width: P.I32, +len: P.U64) -> P.I32:
  match cond:
    case True{}:
      max_size
    case False{}:
      fit_vtext_size.if_44(P.I32.is_le(max_width, P.I32.from_u32(0)), len, max_size, max_width)

def fit_vtext_size.if_42(cond: Bool, +len: P.U64, +max_size: P.I32, +max_width: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      fit_vtext_size.if_43(P.U64.is_eq(len, {P.U64{0, 0} : P.U64}), max_size, max_width, len)

def fit_vtext_size(+len: P.U64, +max_width: P.I32, +max_size: P.I32) -> P.I32:
  fit_vtext_size.if_42(P.I32.is_le(max_size, P.I32.from_u32(1)), len, max_size, max_width)

def draw_vchar.if_52(cond: Bool, +r_raw: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 176} : P.I64}
    case False{}:
      r_raw

def draw_vchar.if_53(cond: Bool, +radius_q8: P.I64, +feather: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(radius_q8, feather)
    case False{}:
      {P.I64{0, 0} : P.I64}

def draw_vchar.while_exit_55(+py: P.I32, +y1: P.I32, +x0: P.I32, +x1: P.I32, +segs: GlyphSegs, +inner2: P.I64, +outer: P.I64, +outer2: P.I64, +span: P.I64, +color: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def draw_vchar.while_exit_57(+px: P.I32, +x1: P.I32, +segs: GlyphSegs, +py_q8: P.I64, +inner2: P.I64, +outer: P.I64, +outer2: P.I64, +span: P.I64, +color: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32, +y1: P.I32, +_fuel_54: Nat, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_vchar.while_54(_fuel_54, P.I32.is_lt(py, y1), py, y1, x0, x1, segs, inner2, outer, outer2, span, color, canvas)

@unsafe def draw_vchar.if_59(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +color: C_remotion_render_color.Rgba, +a: U32, +x1: P.I32, +_fuel_56: Nat, +segs: GlyphSegs, +py_q8: P.I64, +inner2: P.I64, +outer: P.I64, +outer2: P.I64, +span: P.I64, +y1: P.I32, +_fuel_54: Nat, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_canvas.Canvas.blend_pixel(canvas, px, py, C_remotion_render_color.Rgba.with_alpha(color, a))
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_vchar.while_56(_fuel_56, P.I32.is_lt(px, x1), px, x1, segs, py_q8, inner2, outer, outer2, span, color, canvas, py, y1, _fuel_54, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_vchar.while_56(_fuel_56, P.I32.is_lt(px, x1), px, x1, segs, py_q8, inner2, outer, outer2, span, color, canvas, py, y1, _fuel_54, x0)

@unsafe def draw_vchar.if_58(cond: Bool, +color: C_remotion_render_color.Rgba, +cov: P.I64, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +x1: P.I32, +_fuel_56: Nat, +segs: GlyphSegs, +py_q8: P.I64, +inner2: P.I64, +outer: P.I64, +outer2: P.I64, +span: P.I64, +y1: P.I32, +_fuel_54: Nat, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      +a = P.I64.to_u32(P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_a(color)), cov), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      draw_vchar.if_59(U32.is_gt(a, {0 : U32}), canvas, px, py, color, a, x1, _fuel_56, segs, py_q8, inner2, outer, outer2, span, y1, _fuel_54, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_vchar.while_56(_fuel_56, P.I32.is_lt(px, x1), px, x1, segs, py_q8, inner2, outer, outer2, span, color, canvas, py, y1, _fuel_54, x0)

@unsafe def draw_vchar.while_56(_fuel_56: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +segs: GlyphSegs, +py_q8: P.I64, +inner2: P.I64, +outer: P.I64, +outer2: P.I64, +span: P.I64, +color: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32, +y1: P.I32, +_fuel_54: Nat, +x0: P.I32) -> Unit:
  match _fuel_56 _cond:
    case 0n _:
      draw_vchar.while_exit_57(px, x1, segs, py_q8, inner2, outer, outer2, span, color, canvas, py, y1, _fuel_54, x0)
    case 1n+_ False{}:
      draw_vchar.while_exit_57(px, x1, segs, py_q8, inner2, outer, outer2, span, color, canvas, py, y1, _fuel_54, x0)
    case 1n+_fuel_56 True{}:
      +d2 = min_glyph_dist2(segs, P.I64.add(P.I64.mul(P.I64.from_i32(px), {P.I64{0, 256} : P.I64}), {P.I64{0, 128} : P.I64}), py_q8)
      +cov = cov_from_dist2(d2, inner2, outer, outer2, span)
      draw_vchar.if_58(P.I64.is_gt(cov, {P.I64{0, 0} : P.I64}), color, cov, canvas, px, py, x1, _fuel_56, segs, py_q8, inner2, outer, outer2, span, y1, _fuel_54, x0)

@unsafe def draw_vchar.while_54(_fuel_54: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +x0: P.I32, +x1: P.I32, +segs: GlyphSegs, +inner2: P.I64, +outer: P.I64, +outer2: P.I64, +span: P.I64, +color: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_54 _cond:
    case 0n _:
      draw_vchar.while_exit_55(py, y1, x0, x1, segs, inner2, outer, outer2, span, color, canvas)
    case 1n+_ False{}:
      draw_vchar.while_exit_55(py, y1, x0, x1, segs, inner2, outer, outer2, span, color, canvas)
    case 1n+_fuel_54 True{}:
      +py_q8 = P.I64.add(P.I64.mul(P.I64.from_i32(py), {P.I64{0, 256} : P.I64}), {P.I64{0, 128} : P.I64})
      +px = x0
      draw_vchar.while_56(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, segs, py_q8, inner2, outer, outer2, span, color, canvas, py, y1, _fuel_54, x0)

def draw_vchar.if_51(cond: Bool, +size_px: P.I32, +x: P.I32, +canvas: C_remotion_render_canvas.Canvas, +y: P.I32, +segs: GlyphSegs, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r_raw = P.I64.div(P.I64.mul(P.I64.from_i32(size_px), {P.I64{0, 256} : P.I64}), {P.I64{0, 17} : P.I64})
      +radius_q8 = draw_vchar.if_52(P.I64.is_lt(r_raw, {P.I64{0, 176} : P.I64}), r_raw)
      +feather = {P.I64{0, 160} : P.I64}
      +outer = P.I64.add(radius_q8, feather)
      +inner = draw_vchar.if_53(P.I64.is_gt(radius_q8, feather), radius_q8, feather)
      +outer2 = P.I64.mul(outer, outer)
      +inner2 = P.I64.mul(inner, inner)
      +span = P.I64.sub(outer, inner)
      +pad = P.I64.add(P.I64.div(outer, {P.I64{0, 256} : P.I64}), {P.I64{0, 2} : P.I64})
      +gw = P.I64.add(P.I64.div(P.I64.mul(P.I64.from_i32(size_px), {P.I64{0, 70} : P.I64}), {P.I64{0, 100} : P.I64}), {P.I64{0, 2} : P.I64})
      +x0 = clamp_axis(P.I64.sub(P.I64.from_i32(x), pad), C_remotion_render_canvas.Canvas.get_width(canvas))
      +x1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(x), gw), pad), C_remotion_render_canvas.Canvas.get_width(canvas))
      +y0 = clamp_axis(P.I64.sub(P.I64.from_i32(y), pad), C_remotion_render_canvas.Canvas.get_height(canvas))
      +y1 = clamp_axis(P.I64.add(P.I64.add(P.I64.from_i32(y), P.I64.from_i32(size_px)), pad), C_remotion_render_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_vchar.while_54(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, x0, x1, segs, inner2, outer, outer2, span, color, canvas)

def draw_vchar.if_50(cond: Bool, +idx_i32: P.I32, +x: P.I32, +y: P.I32, +size_px: P.I32, +is_lower: Bool, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +segs = load_glyph_segs(P.I64.to_u64(P.I64.from_i32(idx_i32)), x, y, size_px, is_lower)
      draw_vchar.if_51(P.U64.is_eq(GlyphSegs.get_len(segs), {P.U64{0, 0} : P.U64}), size_px, x, canvas, y, segs, color)

def draw_vchar.unpack_49(tup: P.Tup2<P.I32, Bool>, +x: P.I32, +y: P.I32, +size_px: P.I32, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  match tup:
    case P.Tup2{+idx_i32, +is_lower}:
      draw_vchar.if_50(P.I32.is_lt(idx_i32, P.I32.from_u32(0)), idx_i32, x, y, size_px, is_lower, canvas, color)

def draw_vchar.if_48(cond: Bool, +ch: U32, +x: P.I32, +y: P.I32, +size_px: P.I32, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      draw_vchar.unpack_49(glyph_index(ch), x, y, size_px, canvas, color)

def draw_vchar(+canvas: C_remotion_render_canvas.Canvas, +ch: U32, +x: P.I32, +y: P.I32, +size_px: P.I32, +color: C_remotion_render_color.Rgba) -> Unit:
  draw_vchar.if_48(((P.I32.is_le(size_px, P.I32.from_u32(0)) || U32.is_eq(C_remotion_render_color.Rgba.get_a(color), {0 : U32})) || U32.is_eq(ch, {32 : U32})), ch, x, y, size_px, canvas, color)

def draw_vtext.while_exit_62(+i: P.U64, +text: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +y: P.I32, +size_px: P.I32, +color: C_remotion_render_color.Rgba, +adv: P.I32) -> Unit:
  Unit{}

def draw_vtext.while_61(_fuel_61: Nat, _cond: Bool, +i: P.U64, +text: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +y: P.I32, +size_px: P.I32, +color: C_remotion_render_color.Rgba, +adv: P.I32) -> Unit:
  match _fuel_61 _cond:
    case 0n _:
      draw_vtext.while_exit_62(i, text, canvas, cx, y, size_px, color, adv)
    case 1n+_ False{}:
      draw_vtext.while_exit_62(i, text, canvas, cx, y, size_px, color, adv)
    case 1n+_fuel_61 True{}:
      _ = draw_vchar(canvas, P.List.get_u32(text, P.U64.to_u32(i)), cx, y, size_px, color)
      +cx = P.I32.add(cx, adv)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_vtext.while_61(_fuel_61, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, canvas, cx, y, size_px, color, adv)

def draw_vtext.if_60(cond: Bool, +size_px: P.I32, +x: P.I32, +text: List<&2, U32>, +canvas: C_remotion_render_canvas.Canvas, +y: P.I32, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +adv = vchar_advance(size_px)
      +cx = x
      +i = {P.U64{0, 0} : P.U64}
      draw_vtext.while_61(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, canvas, cx, y, size_px, color, adv)

def draw_vtext(+canvas: C_remotion_render_canvas.Canvas, +text: List<&2, U32>, +x: P.I32, +y: P.I32, +size_px: P.I32, +color: C_remotion_render_color.Rgba) -> Unit:
  draw_vtext.if_60((P.I32.is_le(size_px, P.I32.from_u32(0)) || U32.is_eq(C_remotion_render_color.Rgba.get_a(color), {0 : U32})), size_px, x, text, canvas, y, color)

def draw_vtext_centered(+canvas: C_remotion_render_canvas.Canvas, +text: List<&2, U32>, +cx: P.I32, +y: P.I32, +size_px: P.I32, +color: C_remotion_render_color.Rgba) -> Unit:
  +w = measure_vtext_width(P.U64.from_u32(P.List.len_u32(U32, text)), size_px)
  draw_vtext(canvas, text, P.I32.sub(cx, P.I32.div(w, P.I32.from_u32(2))), y, size_px, color)

def draw_vtext_shadow.if_64(cond: Bool, +size_px: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      P.I32.div(size_px, P.I32.from_u32(18))

def draw_vtext_shadow.if_65(cond: Bool, +size_px: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      P.I32.div(size_px, P.I32.from_u32(14))

def draw_vtext_shadow.if_63(cond: Bool, +size_px: P.I32, +canvas: C_remotion_render_canvas.Canvas, +text: List<&2, U32>, +cx: P.I32, +y: P.I32, +shadow: C_remotion_render_color.Rgba, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +off_x = draw_vtext_shadow.if_64(P.I32.is_lt(P.I32.div(size_px, P.I32.from_u32(18)), P.I32.from_u32(1)), size_px)
      +off_y = draw_vtext_shadow.if_65(P.I32.is_lt(P.I32.div(size_px, P.I32.from_u32(14)), P.I32.from_u32(1)), size_px)
      _ = draw_vtext_centered(canvas, text, P.I32.add(cx, off_x), P.I32.add(y, off_y), size_px, shadow)
      draw_vtext_centered(canvas, text, cx, y, size_px, color)

def draw_vtext_shadow(+canvas: C_remotion_render_canvas.Canvas, +text: List<&2, U32>, +cx: P.I32, +y: P.I32, +size_px: P.I32, +color: C_remotion_render_color.Rgba, +shadow: C_remotion_render_color.Rgba) -> Unit:
  draw_vtext_shadow.if_63(P.I32.is_le(size_px, P.I32.from_u32(0)), size_px, canvas, text, cx, y, shadow, color)
