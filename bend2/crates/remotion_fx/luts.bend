import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_render/canvas.bend as C_remotion_render_canvas

type LutPreset is Data:
  LutPreset.None{}
  LutPreset.CinematicTealOrange{}
  LutPreset.LinearDark{}
  LutPreset.CyberNeon{}
  LutPreset.WarmFilm{}
  LutPreset.NoirMono{}

def clamp_u8_i64.if_2(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(v)

def clamp_u8_i64.if_1(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      clamp_u8_i64.if_2(P.I64.is_gt(v, {P.I64{0, 255} : P.I64}), v)

def clamp_u8_i64(+v: P.I64) -> U32:
  clamp_u8_i64.if_1(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v)

def s_curve(+v: P.I64, +pct: P.I64) -> P.I64:
  +vc = C_remotion_animate_fixed.clamp_i64(v, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})
  +sc = P.I64.div(P.I64.mul(P.I64.mul(vc, vc), P.I64.sub({P.I64{0, 765} : P.I64}, P.I64.mul({P.I64{0, 2} : P.I64}, vc))), {P.I64{0, 65025} : P.I64})
  P.I64.add(vc, P.I64.div(P.I64.mul(P.I64.sub(sc, vc), pct), {P.I64{0, 100} : P.I64}))

def luma_u8(+r: P.I64, +g: P.I64, +b: P.I64) -> P.I64:
  P.I64.div(P.I64.add(P.I64.add(P.I64.mul(r, {P.I64{0, 77} : P.I64}), P.I64.mul(g, {P.I64{0, 150} : P.I64})), P.I64.mul(b, {P.I64{0, 29} : P.I64})), {P.I64{0, 256} : P.I64})

def grade_teal_orange(+r: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<U32, U32, U32>:
  +sr = s_curve(r, {P.I64{0, 42} : P.I64})
  +sg = s_curve(g, {P.I64{0, 42} : P.I64})
  +sb = s_curve(b, {P.I64{0, 42} : P.I64})
  +l = luma_u8(sr, sg, sb)
  +sh = P.I64.sub({P.I64{0, 255} : P.I64}, l)
  +hi = l
  +nr = P.I64.add(P.I64.sub(sr, P.I64.div(P.I64.mul(sh, {P.I64{0, 18} : P.I64}), {P.I64{0, 255} : P.I64})), P.I64.div(P.I64.mul(hi, {P.I64{0, 24} : P.I64}), {P.I64{0, 255} : P.I64}))
  +ng = P.I64.add(P.I64.add(sg, P.I64.div(P.I64.mul(sh, {P.I64{0, 8} : P.I64}), {P.I64{0, 255} : P.I64})), P.I64.div(P.I64.mul(hi, {P.I64{0, 8} : P.I64}), {P.I64{0, 255} : P.I64}))
  +nb = P.I64.sub(P.I64.add(sb, P.I64.div(P.I64.mul(sh, {P.I64{0, 22} : P.I64}), {P.I64{0, 255} : P.I64})), P.I64.div(P.I64.mul(hi, {P.I64{0, 22} : P.I64}), {P.I64{0, 255} : P.I64}))
  P.Tup3{clamp_u8_i64(nr), clamp_u8_i64(ng), clamp_u8_i64(nb)}

def grade_linear_dark(+r: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<U32, U32, U32>:
  +sr = s_curve(r, {P.I64{0, 34} : P.I64})
  +sg = s_curve(g, {P.I64{0, 34} : P.I64})
  +sb = s_curve(b, {P.I64{0, 34} : P.I64})
  +l = luma_u8(sr, sg, sb)
  +sh = P.I64.sub({P.I64{0, 255} : P.I64}, l)
  +nr = P.I64.sub(P.I64.div(P.I64.mul(sr, {P.I64{0, 96} : P.I64}), {P.I64{0, 100} : P.I64}), P.I64.div(P.I64.mul(sh, {P.I64{0, 6} : P.I64}), {P.I64{0, 255} : P.I64}))
  +ng = P.I64.add(P.I64.div(P.I64.mul(sg, {P.I64{0, 98} : P.I64}), {P.I64{0, 100} : P.I64}), P.I64.div(P.I64.mul(sh, {P.I64{0, 2} : P.I64}), {P.I64{0, 255} : P.I64}))
  +nb = P.I64.add(P.I64.div(P.I64.mul(sb, {P.I64{0, 102} : P.I64}), {P.I64{0, 100} : P.I64}), P.I64.div(P.I64.mul(sh, {P.I64{0, 12} : P.I64}), {P.I64{0, 255} : P.I64}))
  P.Tup3{clamp_u8_i64(nr), clamp_u8_i64(ng), clamp_u8_i64(nb)}

def grade_cyber_neon(+r: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<U32, U32, U32>:
  +sr = s_curve(r, {P.I64{0, 52} : P.I64})
  +sg = s_curve(g, {P.I64{0, 52} : P.I64})
  +sb = s_curve(b, {P.I64{0, 52} : P.I64})
  +l = luma_u8(sr, sg, sb)
  +cr = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(sr, l), {P.I64{0, 130} : P.I64}), {P.I64{0, 100} : P.I64}))
  +cg = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(sg, l), {P.I64{0, 125} : P.I64}), {P.I64{0, 100} : P.I64}))
  +cb = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(sb, l), {P.I64{0, 135} : P.I64}), {P.I64{0, 100} : P.I64}))
  +sh = P.I64.sub({P.I64{0, 255} : P.I64}, l)
  +nr = P.I64.add(P.I64.add(cr, P.I64.div(P.I64.mul(sh, {P.I64{0, 14} : P.I64}), {P.I64{0, 255} : P.I64})), P.I64.div(P.I64.mul(l, {P.I64{0, 10} : P.I64}), {P.I64{0, 255} : P.I64}))
  +ng = P.I64.add(P.I64.sub(cg, P.I64.div(P.I64.mul(sh, {P.I64{0, 10} : P.I64}), {P.I64{0, 255} : P.I64})), P.I64.div(P.I64.mul(l, {P.I64{0, 14} : P.I64}), {P.I64{0, 255} : P.I64}))
  +nb = P.I64.add(P.I64.add(cb, P.I64.div(P.I64.mul(sh, {P.I64{0, 24} : P.I64}), {P.I64{0, 255} : P.I64})), P.I64.div(P.I64.mul(l, {P.I64{0, 12} : P.I64}), {P.I64{0, 255} : P.I64}))
  P.Tup3{clamp_u8_i64(nr), clamp_u8_i64(ng), clamp_u8_i64(nb)}

def grade_warm_film(+r: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<U32, U32, U32>:
  +sr = P.I64.add({P.I64{0, 10} : P.I64}, P.I64.div(P.I64.mul(s_curve(r, {P.I64{0, 28} : P.I64}), {P.I64{0, 245} : P.I64}), {P.I64{0, 255} : P.I64}))
  +sg = P.I64.add({P.I64{0, 8} : P.I64}, P.I64.div(P.I64.mul(s_curve(g, {P.I64{0, 28} : P.I64}), {P.I64{0, 247} : P.I64}), {P.I64{0, 255} : P.I64}))
  +sb = P.I64.add({P.I64{0, 6} : P.I64}, P.I64.div(P.I64.mul(s_curve(b, {P.I64{0, 28} : P.I64}), {P.I64{0, 244} : P.I64}), {P.I64{0, 255} : P.I64}))
  +l = luma_u8(sr, sg, sb)
  +nr = P.I64.add(P.I64.add(sr, P.I64.div(P.I64.mul(l, {P.I64{0, 18} : P.I64}), {P.I64{0, 255} : P.I64})), {P.I64{0, 4} : P.I64})
  +ng = P.I64.add(sg, P.I64.div(P.I64.mul(l, {P.I64{0, 8} : P.I64}), {P.I64{0, 255} : P.I64}))
  +nb = P.I64.sub(sb, P.I64.div(P.I64.mul(l, {P.I64{0, 14} : P.I64}), {P.I64{0, 255} : P.I64}))
  P.Tup3{clamp_u8_i64(nr), clamp_u8_i64(ng), clamp_u8_i64(nb)}

def grade_noir_mono.if_3(cond: Bool, +c: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul(P.I64.sub(c, {P.I64{0, 128} : P.I64}), {P.I64{0, 2} : P.I64})
    case False{}:
      P.I64.mul(P.I64.sub({P.I64{0, 128} : P.I64}, c), {P.I64{0, 2} : P.I64})

def grade_noir_mono(+r: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<U32, U32, U32>:
  +l = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(r, {P.I64{0, 90} : P.I64}), P.I64.mul(g, {P.I64{0, 135} : P.I64})), P.I64.mul(b, {P.I64{0, 31} : P.I64})), {P.I64{0, 256} : P.I64})
  +c = s_curve(l, {P.I64{0, 64} : P.I64})
  +mid = P.I64.sub({P.I64{0, 255} : P.I64}, grade_noir_mono.if_3(P.I64.is_gt(c, {P.I64{0, 128} : P.I64}), c))
  +nr = P.I64.sub(c, P.I64.div(P.I64.mul(mid, {P.I64{0, 3} : P.I64}), {P.I64{0, 255} : P.I64}))
  +ng = c
  +nb = P.I64.add(c, P.I64.div(P.I64.mul(mid, {P.I64{0, 6} : P.I64}), {P.I64{0, 255} : P.I64}))
  P.Tup3{clamp_u8_i64(nr), clamp_u8_i64(ng), clamp_u8_i64(nb)}

def grade_pixel.match_4(+scrut: LutPreset, +r: U32, +g: U32, +b: U32, +ri: P.I64, +gi: P.I64, +bi: P.I64) -> P.Tup3<U32, U32, U32>:
  match scrut:
    case LutPreset.None{}:
      P.Tup3{r, g, b}
    case LutPreset.CinematicTealOrange{}:
      grade_teal_orange(ri, gi, bi)
    case LutPreset.LinearDark{}:
      grade_linear_dark(ri, gi, bi)
    case LutPreset.CyberNeon{}:
      grade_cyber_neon(ri, gi, bi)
    case LutPreset.WarmFilm{}:
      grade_warm_film(ri, gi, bi)
    case LutPreset.NoirMono{}:
      grade_noir_mono(ri, gi, bi)

def grade_pixel(+r: U32, +g: U32, +b: U32, +preset: LutPreset) -> P.Tup3<U32, U32, U32>:
  +ri = P.I64.from_u32(r)
  +gi = P.I64.from_u32(g)
  +bi = P.I64.from_u32(b)
  grade_pixel.match_4(preset, r, g, b, ri, gi, bi)

def vignette_factor.if_6(cond: Bool, +d2: P.I64, +vig: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 255} : P.I64}
    case False{}:
      +excess = C_remotion_animate_fixed.clamp_i64(P.I64.sub(d2, {P.I64{0, 64} : P.I64}), {P.I64{0, 0} : P.I64}, {P.I64{0, 448} : P.I64})
      +dark = P.I64.div(P.I64.mul(P.I64.mul(excess, vig), {P.I64{0, 255} : P.I64}), {P.I64{0, 44800} : P.I64})
      C_remotion_animate_fixed.clamp_i64(P.I64.sub({P.I64{0, 255} : P.I64}, dark), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})

def vignette_factor.if_5(cond: Bool, +px: P.I64, +cx: P.I64, +rx: P.I64, +py: P.I64, +cy: P.I64, +ry: P.I64, +vig: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 255} : P.I64}
    case False{}:
      +nx = P.I64.div(P.I64.mul(P.I64.sub(px, cx), {P.I64{0, 256} : P.I64}), rx)
      +ny = P.I64.div(P.I64.mul(P.I64.sub(py, cy), {P.I64{0, 256} : P.I64}), ry)
      +d2 = P.I64.div(P.I64.add(P.I64.mul(nx, nx), P.I64.mul(ny, ny)), {P.I64{0, 256} : P.I64})
      vignette_factor.if_6(P.I64.is_le(d2, {P.I64{0, 64} : P.I64}), d2, vig)

def vignette_factor(+px: P.I64, +py: P.I64, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +vig: P.I64) -> P.I64:
  vignette_factor.if_5(((P.I64.is_le(vig, {P.I64{0, 0} : P.I64}) || P.I64.is_le(rx, {P.I64{0, 0} : P.I64})) || P.I64.is_le(ry, {P.I64{0, 0} : P.I64})), px, cx, rx, py, cy, ry, vig)

def apply_lut_and_vignette.if_8(cond: Bool, +cx: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      cx

def apply_lut_and_vignette.if_9(cond: Bool, +cy: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      cy

def apply_lut_and_vignette.if_10(cond: Bool, +vignette_pct: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 100} : P.I64}
    case False{}:
      P.I64.from_u32(vignette_pct)

def apply_lut_and_vignette.while_exit_12(+py: P.I64, +h: P.I64, +canvas: C_remotion_render_canvas.Canvas, +w: P.I64, +plen: P.U64, +preset: LutPreset, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +vig: P.I64) -> Unit:
  Unit{}

@unsafe def apply_lut_and_vignette.while_exit_14(+px: P.I64, +w: P.I64, +row_base: P.U64, +plen: P.U64, +canvas: C_remotion_render_canvas.Canvas, +preset: LutPreset, +py: P.I64, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +vig: P.I64, +h: P.I64, +_fuel_11: Nat) -> Unit:
  +py = P.I64.add(py, {P.I64{0, 1} : P.I64})
  apply_lut_and_vignette.while_11(_fuel_11, P.I64.is_lt(py, h), py, h, canvas, w, plen, preset, cx, cy, rx, ry, vig)

@unsafe def apply_lut_and_vignette.unpack_16(tup: P.Tup3<U32, U32, U32>, +px: P.I64, +py: P.I64, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +vig: P.I64, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +w: P.I64, +_fuel_13: Nat, +row_base: P.U64, +plen: P.U64, +preset: LutPreset, +h: P.I64, +_fuel_11: Nat) -> Unit:
  match tup:
    case P.Tup3{+gr, +gg, +gb}:
      +f = vignette_factor(px, py, cx, cy, rx, ry, vig)
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      apply_lut_and_vignette.while_13(_fuel_13, P.I64.is_lt(px, w), px, w, row_base, plen, canvas, preset, py, cx, cy, rx, ry, vig, h, _fuel_11)

@unsafe def apply_lut_and_vignette.if_15(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +preset: LutPreset, +px: P.I64, +py: P.I64, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +vig: P.I64, +w: P.I64, +_fuel_13: Nat, +row_base: P.U64, +plen: P.U64, +h: P.I64, +_fuel_11: Nat) -> Unit:
  match cond:
    case True{}:
      apply_lut_and_vignette.unpack_16(grade_pixel(P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(idx)), P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), preset), px, py, cx, cy, rx, ry, vig, canvas, idx, w, _fuel_13, row_base, plen, preset, h, _fuel_11)
    case False{}:
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      apply_lut_and_vignette.while_13(_fuel_13, P.I64.is_lt(px, w), px, w, row_base, plen, canvas, preset, py, cx, cy, rx, ry, vig, h, _fuel_11)

@unsafe def apply_lut_and_vignette.while_13(_fuel_13: Nat, _cond: Bool, +px: P.I64, +w: P.I64, +row_base: P.U64, +plen: P.U64, +canvas: C_remotion_render_canvas.Canvas, +preset: LutPreset, +py: P.I64, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +vig: P.I64, +h: P.I64, +_fuel_11: Nat) -> Unit:
  match _fuel_13 _cond:
    case 0n _:
      apply_lut_and_vignette.while_exit_14(px, w, row_base, plen, canvas, preset, py, cx, cy, rx, ry, vig, h, _fuel_11)
    case 1n+_ False{}:
      apply_lut_and_vignette.while_exit_14(px, w, row_base, plen, canvas, preset, py, cx, cy, rx, ry, vig, h, _fuel_11)
    case 1n+_fuel_13 True{}:
      +idx = P.U64.add(row_base, P.U64.mul(P.I64.to_u64(px), {P.U64{0, 3} : P.U64}))
      apply_lut_and_vignette.if_15(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), plen), canvas, idx, preset, px, py, cx, cy, rx, ry, vig, w, _fuel_13, row_base, plen, h, _fuel_11)

@unsafe def apply_lut_and_vignette.while_11(_fuel_11: Nat, _cond: Bool, +py: P.I64, +h: P.I64, +canvas: C_remotion_render_canvas.Canvas, +w: P.I64, +plen: P.U64, +preset: LutPreset, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64, +vig: P.I64) -> Unit:
  match _fuel_11 _cond:
    case 0n _:
      apply_lut_and_vignette.while_exit_12(py, h, canvas, w, plen, preset, cx, cy, rx, ry, vig)
    case 1n+_ False{}:
      apply_lut_and_vignette.while_exit_12(py, h, canvas, w, plen, preset, cx, cy, rx, ry, vig)
    case 1n+_fuel_11 True{}:
      +row_base = P.U64.mul(P.U64.mul(P.I64.to_u64(py), P.U64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))), {P.U64{0, 3} : P.U64})
      +px = {P.I64{0, 0} : P.I64}
      apply_lut_and_vignette.while_13(U32.to_nat(65536), P.I64.is_lt(px, w), px, w, row_base, plen, canvas, preset, py, cx, cy, rx, ry, vig, h, _fuel_11)

def apply_lut_and_vignette.if_7(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +vignette_pct: U32, +preset: LutPreset) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +w = P.I64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))
      +h = P.I64.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas))
      +cx = P.I64.div(w, {P.I64{0, 2} : P.I64})
      +cy = P.I64.div(h, {P.I64{0, 2} : P.I64})
      +rx = apply_lut_and_vignette.if_8(P.I64.is_lt(cx, {P.I64{0, 1} : P.I64}), cx)
      +ry = apply_lut_and_vignette.if_9(P.I64.is_lt(cy, {P.I64{0, 1} : P.I64}), cy)
      +vig = apply_lut_and_vignette.if_10(U32.is_gt(vignette_pct, {100 : U32}), vignette_pct)
      +plen = P.U64.from_u32(P.List.len_u32(U32, C_remotion_render_canvas.Canvas.get_pixels(canvas)))
      +py = {P.I64{0, 0} : P.I64}
      apply_lut_and_vignette.while_11(U32.to_nat(65536), P.I64.is_lt(py, h), py, h, canvas, w, plen, preset, cx, cy, rx, ry, vig)

def apply_lut_and_vignette(+canvas: C_remotion_render_canvas.Canvas, +preset: LutPreset, +vignette_pct: U32) -> Unit:
  apply_lut_and_vignette.if_7((U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), canvas, vignette_pct, preset)
