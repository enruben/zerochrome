import Base
import ../../rt/prim.bend as P
import ./util2.bend as M_util2

def BLEND_NORMAL() -> U32:
  {0 : U32}

def BLEND_MULTIPLY() -> U32:
  {1 : U32}

def BLEND_SCREEN() -> U32:
  {2 : U32}

def BLEND_OVERLAY() -> U32:
  {3 : U32}

def BLEND_DARKEN() -> U32:
  {4 : U32}

def BLEND_LIGHTEN() -> U32:
  {5 : U32}

def BLEND_COLOR_DODGE() -> U32:
  {6 : U32}

def BLEND_COLOR_BURN() -> U32:
  {7 : U32}

def BLEND_HARD_LIGHT() -> U32:
  {8 : U32}

def BLEND_SOFT_LIGHT() -> U32:
  {9 : U32}

def BLEND_DIFFERENCE() -> U32:
  {10 : U32}

def BLEND_EXCLUSION() -> U32:
  {11 : U32}

def BLEND_HUE() -> U32:
  {12 : U32}

def BLEND_SATURATION() -> U32:
  {13 : U32}

def BLEND_COLOR() -> U32:
  {14 : U32}

def BLEND_LUMINOSITY() -> U32:
  {15 : U32}

def BLEND_PLUS_LIGHTER() -> U32:
  {16 : U32}

def BLEND_PLUS() -> U32:
  {17 : U32}

def BLEND_MODE_COUNT() -> U32:
  {18 : U32}

def max3_q16(+r: P.I64, +g: P.I64, +b: P.I64) -> P.I64:
  M_util2.max_i64(r, M_util2.max_i64(g, b))

def min3_q16(+r: P.I64, +g: P.I64, +b: P.I64) -> P.I64:
  M_util2.min_i64(r, M_util2.min_i64(g, b))

def lum_q16(+r: P.I64, +g: P.I64, +b: P.I64) -> P.I64:
  P.I64.div(P.I64.add(P.I64.add(P.I64.mul({P.I64{0, 30} : P.I64}, r), P.I64.mul({P.I64{0, 59} : P.I64}, g)), P.I64.mul({P.I64{0, 11} : P.I64}, b)), {P.I64{0, 100} : P.I64})

def sat_q16(+r: P.I64, +g: P.I64, +b: P.I64) -> P.I64:
  P.I64.sub(max3_q16(r, g, b), min3_q16(r, g, b))

def set_sat_chan.if_3(cond: Bool, +c: P.I64, +mn: P.I64, +s: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(P.I64.sub(c, mn), s), den)

def set_sat_chan.if_2(cond: Bool, +den: P.I64, +c: P.I64, +mn: P.I64, +s: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      set_sat_chan.if_3(P.I64.is_eq(den, {P.I64{0, 0} : P.I64}), c, mn, s, den)

def set_sat_chan.if_1(cond: Bool, +s: P.I64, +c: P.I64, +mn: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      s
    case False{}:
      set_sat_chan.if_2(P.I64.is_le(c, mn), den, c, mn, s)

def set_sat_chan(+c: P.I64, +mn: P.I64, +mx: P.I64, +den: P.I64, +s: P.I64) -> P.I64:
  set_sat_chan.if_1(P.I64.is_ge(c, mx), s, c, mn, den)

def set_sat_q16.if_4(cond: Bool, +mx: P.I64, +mn: P.I64, +r: P.I64, +s: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +den = P.I64.sub(mx, mn)
      +nr = set_sat_chan(r, mn, mx, den, s)
      +ng = set_sat_chan(g, mn, mx, den, s)
      +nb = set_sat_chan(b, mn, mx, den, s)
      P.Tup3{nr, ng, nb}

def set_sat_q16(+r: P.I64, +g: P.I64, +b: P.I64, +s: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +mx = max3_q16(r, g, b)
  +mn = min3_q16(r, g, b)
  set_sat_q16.if_4(P.I64.is_eq(mx, mn), mx, mn, r, s, g, b)

def clip_color_q16.if_8(cond: Bool, +l: P.I64, +rr: P.I64, +den: P.I64, +gg: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +span = P.I64.sub({P.I64{0, 65536} : P.I64}, l)
      +rr = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(rr, l), span), den))
      +gg = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(gg, l), span), den))
      +bb = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(bb, l), span), den))
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}
    case False{}:
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}

def clip_color_q16.if_7(cond: Bool, +x: P.I64, +l: P.I64, +den: P.I64, +rr: P.I64, +gg: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +den = P.I64.sub(x, l)
      clip_color_q16.if_8(P.I64.is_ne(den, {P.I64{0, 0} : P.I64}), l, rr, den, gg, bb)
    case False{}:
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}

def clip_color_q16.if_10(cond: Bool, +l: P.I64, +rr: P.I64, +den: P.I64, +gg: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +span = P.I64.sub({P.I64{0, 65536} : P.I64}, l)
      +rr = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(rr, l), span), den))
      +gg = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(gg, l), span), den))
      +bb = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(bb, l), span), den))
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}
    case False{}:
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}

def clip_color_q16.if_9(cond: Bool, +x: P.I64, +l: P.I64, +den: P.I64, +rr: P.I64, +gg: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +den = P.I64.sub(x, l)
      clip_color_q16.if_10(P.I64.is_ne(den, {P.I64{0, 0} : P.I64}), l, rr, den, gg, bb)
    case False{}:
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}

def clip_color_q16.if_6(cond: Bool, +rr: P.I64, +l: P.I64, +den: P.I64, +gg: P.I64, +bb: P.I64, +x: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +rr = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(rr, l), l), den))
      +gg = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(gg, l), l), den))
      +bb = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(bb, l), l), den))
      clip_color_q16.if_7(P.I64.is_gt(x, {P.I64{0, 65536} : P.I64}), x, l, den, rr, gg, bb)
    case False{}:
      clip_color_q16.if_9(P.I64.is_gt(x, {P.I64{0, 65536} : P.I64}), x, l, den, rr, gg, bb)

def clip_color_q16.if_12(cond: Bool, +l: P.I64, +rr: P.I64, +den: P.I64, +gg: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +span = P.I64.sub({P.I64{0, 65536} : P.I64}, l)
      +rr = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(rr, l), span), den))
      +gg = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(gg, l), span), den))
      +bb = P.I64.add(l, P.I64.div(P.I64.mul(P.I64.sub(bb, l), span), den))
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}
    case False{}:
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}

def clip_color_q16.if_11(cond: Bool, +x: P.I64, +l: P.I64, +rr: P.I64, +gg: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +den = P.I64.sub(x, l)
      clip_color_q16.if_12(P.I64.is_ne(den, {P.I64{0, 0} : P.I64}), l, rr, den, gg, bb)
    case False{}:
      P.Tup3{M_util2.clamp_q16(rr), M_util2.clamp_q16(gg), M_util2.clamp_q16(bb)}

def clip_color_q16.if_5(cond: Bool, +l: P.I64, +n: P.I64, +rr: P.I64, +gg: P.I64, +bb: P.I64, +x: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +den = P.I64.sub(l, n)
      clip_color_q16.if_6(P.I64.is_ne(den, {P.I64{0, 0} : P.I64}), rr, l, den, gg, bb, x)
    case False{}:
      clip_color_q16.if_11(P.I64.is_gt(x, {P.I64{0, 65536} : P.I64}), x, l, rr, gg, bb)

def clip_color_q16(+r: P.I64, +g: P.I64, +b: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +l = lum_q16(r, g, b)
  +n = min3_q16(r, g, b)
  +x = max3_q16(r, g, b)
  +rr = r
  +gg = g
  +bb = b
  clip_color_q16.if_5(P.I64.is_lt(n, {P.I64{0, 0} : P.I64}), l, n, rr, gg, bb, x)

def set_lum_q16(+r: P.I64, +g: P.I64, +b: P.I64, +l: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +d = P.I64.sub(l, lum_q16(r, g, b))
  clip_color_q16(P.I64.add(r, d), P.I64.add(g, d), P.I64.add(b, d))

def soft_light_q16.if_14(cond: Bool, +cb: P.I64) -> P.I64:
  match cond:
    case True{}:
      +a = P.I64.add(P.I64.div(P.I64.mul(P.I64.sub(P.I64.mul({P.I64{0, 16} : P.I64}, cb), P.I64.mul({P.I64{0, 12} : P.I64}, {P.I64{0, 65536} : P.I64})), cb), {P.I64{0, 65536} : P.I64}), P.I64.mul({P.I64{0, 4} : P.I64}, {P.I64{0, 65536} : P.I64}))
      P.I64.div(P.I64.mul(a, cb), {P.I64{0, 65536} : P.I64})
    case False{}:
      P.I64.from_u64(M_util2.isqrt_u64(P.I64.to_u64(P.I64.mul(cb, {P.I64{0, 65536} : P.I64}))))

def soft_light_q16.if_13(cond: Bool, +cs: P.I64, +cb: P.I64) -> P.I64:
  match cond:
    case True{}:
      +t = P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 65536} : P.I64}, P.I64.mul({P.I64{0, 2} : P.I64}, cs)), cb), {P.I64{0, 65536} : P.I64})
      +t2 = P.I64.div(P.I64.mul(t, P.I64.sub({P.I64{0, 65536} : P.I64}, cb)), {P.I64{0, 65536} : P.I64})
      M_util2.clamp_q16(P.I64.sub(cb, t2))
    case False{}:
      +d = soft_light_q16.if_14(P.I64.is_le(cb, {P.I64{0, 16384} : P.I64}), cb)
      M_util2.clamp_q16(P.I64.add(cb, P.I64.div(P.I64.mul(P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, cs), {P.I64{0, 65536} : P.I64}), P.I64.sub(d, cb)), {P.I64{0, 65536} : P.I64})))

def soft_light_q16(+cb: P.I64, +cs: P.I64) -> P.I64:
  soft_light_q16.if_13(P.I64.is_le(cs, {P.I64{0, 32768} : P.I64}), cs, cb)

def hard_light_q16.if_15(cond: Bool, +cb: P.I64, +cs: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_util2.clamp_q16(P.I64.div(P.I64.mul(P.I64.mul({P.I64{0, 2} : P.I64}, cb), cs), {P.I64{0, 65536} : P.I64}))
    case False{}:
      +t = P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, cs), {P.I64{0, 65536} : P.I64})
      M_util2.clamp_q16(P.I64.sub({P.I64{0, 65536} : P.I64}, P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 65536} : P.I64}, cb), P.I64.sub({P.I64{0, 65536} : P.I64}, t)), {P.I64{0, 65536} : P.I64})))

def hard_light_q16(+cb: P.I64, +cs: P.I64) -> P.I64:
  hard_light_q16.if_15(P.I64.is_le(cs, {P.I64{0, 32768} : P.I64}), cb, cs)

def overlay_q16.if_16(cond: Bool, +cb: P.I64, +cs: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_util2.clamp_q16(P.I64.div(P.I64.mul(P.I64.mul({P.I64{0, 2} : P.I64}, cb), cs), {P.I64{0, 65536} : P.I64}))
    case False{}:
      +t = P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, cb), {P.I64{0, 65536} : P.I64})
      M_util2.clamp_q16(P.I64.sub({P.I64{0, 65536} : P.I64}, P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 65536} : P.I64}, cs), P.I64.sub({P.I64{0, 65536} : P.I64}, t)), {P.I64{0, 65536} : P.I64})))

def overlay_q16(+cb: P.I64, +cs: P.I64) -> P.I64:
  overlay_q16.if_16(P.I64.is_le(cb, {P.I64{0, 32768} : P.I64}), cb, cs)

def blend_advanced_q16.if_19(cond: Bool, +cb: P.I64, +cs: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 65536} : P.I64}
    case False{}:
      M_util2.clamp_q16(P.I64.div(P.I64.mul(cb, {P.I64{0, 65536} : P.I64}), P.I64.sub({P.I64{0, 65536} : P.I64}, cs)))

def blend_advanced_q16.if_18(cond: Bool, +cs: P.I64, +cb: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      blend_advanced_q16.if_19(P.I64.is_ge(cs, {P.I64{0, 65536} : P.I64}), cb, cs)

def blend_advanced_q16.if_23(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.sub({P.I64{0, 65536} : P.I64}, v)

def blend_advanced_q16.if_22(cond: Bool, +cb: P.I64, +cs: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +v = P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 65536} : P.I64}, cb), {P.I64{0, 65536} : P.I64}), cs)
      blend_advanced_q16.if_23(P.I64.is_ge(v, {P.I64{0, 65536} : P.I64}), v)

def blend_advanced_q16.if_21(cond: Bool, +cs: P.I64, +cb: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 65536} : P.I64}
    case False{}:
      blend_advanced_q16.if_22(P.I64.is_le(cs, {P.I64{0, 0} : P.I64}), cb, cs)

def blend_advanced_q16.if_27(cond: Bool, +d: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(d)
    case False{}:
      d

def blend_advanced_q16.if_28(cond: Bool, +cb: P.I64, +cs: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_util2.clamp_q16(P.I64.sub(P.I64.add(cb, cs), P.I64.div(P.I64.mul(P.I64.mul({P.I64{0, 2} : P.I64}, cb), cs), {P.I64{0, 65536} : P.I64})))
    case False{}:
      cs

def blend_advanced_q16.if_26(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      +d = P.I64.sub(cb, cs)
      blend_advanced_q16.if_27(P.I64.is_lt(d, {P.I64{0, 0} : P.I64}), d)
    case False{}:
      blend_advanced_q16.if_28(U32.is_eq(mode, BLEND_EXCLUSION()), cb, cs)

def blend_advanced_q16.if_25(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      soft_light_q16(cb, cs)
    case False{}:
      blend_advanced_q16.if_26(U32.is_eq(mode, BLEND_DIFFERENCE()), cb, cs, mode)

def blend_advanced_q16.if_24(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      hard_light_q16(cb, cs)
    case False{}:
      blend_advanced_q16.if_25(U32.is_eq(mode, BLEND_SOFT_LIGHT()), cb, cs, mode)

def blend_advanced_q16.if_20(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      blend_advanced_q16.if_21(P.I64.is_ge(cb, {P.I64{0, 65536} : P.I64}), cs, cb)
    case False{}:
      blend_advanced_q16.if_24(U32.is_eq(mode, BLEND_HARD_LIGHT()), cb, cs, mode)

def blend_advanced_q16.if_17(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      blend_advanced_q16.if_18(P.I64.is_le(cb, {P.I64{0, 0} : P.I64}), cs, cb)
    case False{}:
      blend_advanced_q16.if_20(U32.is_eq(mode, BLEND_COLOR_BURN()), cb, cs, mode)

def blend_advanced_q16(+mode: U32, +cb: P.I64, +cs: P.I64) -> P.I64:
  blend_advanced_q16.if_17(U32.is_eq(mode, BLEND_COLOR_DODGE()), cb, cs, mode)

def blend_separable_q16.if_35(cond: Bool, +mode: U32, +cb: P.I64, +cs: P.I64) -> P.I64:
  match cond:
    case True{}:
      blend_advanced_q16(mode, cb, cs)
    case False{}:
      cs

def blend_separable_q16.if_34(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      M_util2.max_i64(cb, cs)
    case False{}:
      blend_separable_q16.if_35((U32.is_ge(mode, BLEND_COLOR_DODGE()) && U32.is_le(mode, BLEND_EXCLUSION())), mode, cb, cs)

def blend_separable_q16.if_33(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      M_util2.min_i64(cb, cs)
    case False{}:
      blend_separable_q16.if_34(U32.is_eq(mode, BLEND_LIGHTEN()), cb, cs, mode)

def blend_separable_q16.if_32(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      overlay_q16(cb, cs)
    case False{}:
      blend_separable_q16.if_33(U32.is_eq(mode, BLEND_DARKEN()), cb, cs, mode)

def blend_separable_q16.if_31(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      M_util2.clamp_q16(P.I64.sub({P.I64{0, 65536} : P.I64}, P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 65536} : P.I64}, cb), P.I64.sub({P.I64{0, 65536} : P.I64}, cs)), {P.I64{0, 65536} : P.I64})))
    case False{}:
      blend_separable_q16.if_32(U32.is_eq(mode, BLEND_OVERLAY()), cb, cs, mode)

def blend_separable_q16.if_30(cond: Bool, +cb: P.I64, +cs: P.I64, +mode: U32) -> P.I64:
  match cond:
    case True{}:
      M_util2.clamp_q16(P.I64.div(P.I64.mul(cb, cs), {P.I64{0, 65536} : P.I64}))
    case False{}:
      blend_separable_q16.if_31(U32.is_eq(mode, BLEND_SCREEN()), cb, cs, mode)

def blend_separable_q16.if_29(cond: Bool, +cs: P.I64, +mode: U32, +cb: P.I64) -> P.I64:
  match cond:
    case True{}:
      cs
    case False{}:
      blend_separable_q16.if_30(U32.is_eq(mode, BLEND_MULTIPLY()), cb, cs, mode)

def blend_separable_q16(+mode: U32, +cb: P.I64, +cs: P.I64) -> P.I64:
  blend_separable_q16.if_29(U32.is_eq(mode, BLEND_NORMAL()), cs, mode, cb)

def blend_channel_q16(+mode: U32, +cb: P.I64, +cs: P.I64) -> P.I64:
  blend_separable_q16(mode, M_util2.clamp_q16(cb), M_util2.clamp_q16(cs))

def blend_hue_q16.unpack_36(tup: P.Tup3<P.I64, P.I64, P.I64>, +br: P.I64, +bg: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match tup:
    case P.Tup3{+tr, +tg, +tb}:
      set_lum_q16(tr, tg, tb, lum_q16(br, bg, bb))

def blend_hue_q16(+br: P.I64, +bg: P.I64, +bb: P.I64, +sr: P.I64, +sg: P.I64, +sb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +sat = sat_q16(br, bg, bb)
  blend_hue_q16.unpack_36(set_sat_q16(sr, sg, sb, sat), br, bg, bb)

def blend_saturation_q16.unpack_37(tup: P.Tup3<P.I64, P.I64, P.I64>, +br: P.I64, +bg: P.I64, +bb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match tup:
    case P.Tup3{+tr, +tg, +tb}:
      set_lum_q16(tr, tg, tb, lum_q16(br, bg, bb))

def blend_saturation_q16(+br: P.I64, +bg: P.I64, +bb: P.I64, +sr: P.I64, +sg: P.I64, +sb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +sat = sat_q16(sr, sg, sb)
  blend_saturation_q16.unpack_37(set_sat_q16(br, bg, bb, sat), br, bg, bb)

def blend_color_q16(+br: P.I64, +bg: P.I64, +bb: P.I64, +sr: P.I64, +sg: P.I64, +sb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  set_lum_q16(sr, sg, sb, lum_q16(br, bg, bb))

def blend_luminosity_q16(+br: P.I64, +bg: P.I64, +bb: P.I64, +sr: P.I64, +sg: P.I64, +sb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  set_lum_q16(br, bg, bb, lum_q16(sr, sg, sb))

def blend_rgb_q16.if_41(cond: Bool, +cr: P.I64, +cg: P.I64, +cb: P.I64, +xr: P.I64, +xg: P.I64, +xb: P.I64, +mode: U32) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      blend_luminosity_q16(cr, cg, cb, xr, xg, xb)
    case False{}:
      P.Tup3{blend_separable_q16(mode, cr, xr), blend_separable_q16(mode, cg, xg), blend_separable_q16(mode, cb, xb)}

def blend_rgb_q16.if_40(cond: Bool, +cr: P.I64, +cg: P.I64, +cb: P.I64, +xr: P.I64, +xg: P.I64, +xb: P.I64, +mode: U32) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      blend_color_q16(cr, cg, cb, xr, xg, xb)
    case False{}:
      blend_rgb_q16.if_41(U32.is_eq(mode, BLEND_LUMINOSITY()), cr, cg, cb, xr, xg, xb, mode)

def blend_rgb_q16.if_39(cond: Bool, +cr: P.I64, +cg: P.I64, +cb: P.I64, +xr: P.I64, +xg: P.I64, +xb: P.I64, +mode: U32) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      blend_saturation_q16(cr, cg, cb, xr, xg, xb)
    case False{}:
      blend_rgb_q16.if_40(U32.is_eq(mode, BLEND_COLOR()), cr, cg, cb, xr, xg, xb, mode)

def blend_rgb_q16.if_38(cond: Bool, +cr: P.I64, +cg: P.I64, +cb: P.I64, +xr: P.I64, +xg: P.I64, +xb: P.I64, +mode: U32) -> P.Tup3<P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      blend_hue_q16(cr, cg, cb, xr, xg, xb)
    case False{}:
      blend_rgb_q16.if_39(U32.is_eq(mode, BLEND_SATURATION()), cr, cg, cb, xr, xg, xb, mode)

def blend_rgb_q16(+mode: U32, +br: P.I64, +bg: P.I64, +bb: P.I64, +sr: P.I64, +sg: P.I64, +sb: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +cr = M_util2.clamp_q16(br)
  +cg = M_util2.clamp_q16(bg)
  +cb = M_util2.clamp_q16(bb)
  +xr = M_util2.clamp_q16(sr)
  +xg = M_util2.clamp_q16(sg)
  +xb = M_util2.clamp_q16(sb)
  blend_rgb_q16.if_38(U32.is_eq(mode, BLEND_HUE()), cr, cg, cb, xr, xg, xb, mode)
