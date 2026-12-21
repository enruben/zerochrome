import Base
import ../../rt/prim.bend as P
import ../remotion_animate/interpolate.bend as C_remotion_animate_interpolate

type Rgba is Data:
  Rgba{r: U32, g: U32, b: U32, a: U32}

def Rgba.get_r(s: Rgba) -> U32:
  match s:
    case Rgba{r, _, _, _}:
      r

def Rgba.get_g(s: Rgba) -> U32:
  match s:
    case Rgba{_, g, _, _}:
      g

def Rgba.get_b(s: Rgba) -> U32:
  match s:
    case Rgba{_, _, b, _}:
      b

def Rgba.get_a(s: Rgba) -> U32:
  match s:
    case Rgba{_, _, _, a}:
      a

type BlendMode is Data:
  BlendMode.Normal{}
  BlendMode.Multiply{}
  BlendMode.Screen{}
  BlendMode.Add{}
  BlendMode.Overlay{}

def Rgba.rgb(+r: U32, +g: U32, +b: U32) -> Rgba:
  {Rgba{r, g, b, {255 : U32}} : Rgba}

def Rgba.rgba(+r: U32, +g: U32, +b: U32, +a: U32) -> Rgba:
  {Rgba{r, g, b, a} : Rgba}

def Rgba.with_alpha(+self: Rgba, +a: U32) -> Rgba:
  {Rgba{Rgba.get_r(self), Rgba.get_g(self), Rgba.get_b(self), a} : Rgba}

def blend_u8(+dst: U32, +src: U32, +alpha: U32) -> U32:
  +a = alpha
  +inv = ({255 : U32} - a : U32)
  +num = (((dst * inv : U32) + (src * a : U32) : U32) + {127 : U32} : U32)
  (num / {255 : U32} : U32)

def source_over.if_5(cond: Bool, +r: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      r

def source_over.if_6(cond: Bool, +g: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      g

def source_over.if_7(cond: Bool, +b: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      b

def source_over.if_8(cond: Bool, +out_a: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      out_a

def source_over.if_4(cond: Bool, +src: Rgba, +sa: U32, +dst: Rgba, +da_scaled: U32, +out_a: U32) -> Rgba:
  match cond:
    case True{}:
      Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {0 : U32})
    case False{}:
      +r = ((((Rgba.get_r(src) * sa : U32) + (Rgba.get_r(dst) * da_scaled : U32) : U32) + (out_a / {2 : U32} : U32) : U32) / out_a : U32)
      +g = ((((Rgba.get_g(src) * sa : U32) + (Rgba.get_g(dst) * da_scaled : U32) : U32) + (out_a / {2 : U32} : U32) : U32) / out_a : U32)
      +b = ((((Rgba.get_b(src) * sa : U32) + (Rgba.get_b(dst) * da_scaled : U32) : U32) + (out_a / {2 : U32} : U32) : U32) / out_a : U32)
      {Rgba{source_over.if_5(U32.is_gt(r, {255 : U32}), r), source_over.if_6(U32.is_gt(g, {255 : U32}), g), source_over.if_7(U32.is_gt(b, {255 : U32}), b), source_over.if_8(U32.is_gt(out_a, {255 : U32}), out_a)} : Rgba}

def source_over.if_3(cond: Bool, +dst: Rgba, +src: Rgba) -> Rgba:
  match cond:
    case True{}:
      {Rgba{blend_u8(Rgba.get_r(dst), Rgba.get_r(src), Rgba.get_a(src)), blend_u8(Rgba.get_g(dst), Rgba.get_g(src), Rgba.get_a(src)), blend_u8(Rgba.get_b(dst), Rgba.get_b(src), Rgba.get_a(src)), {255 : U32}} : Rgba}
    case False{}:
      +sa = Rgba.get_a(src)
      +da = Rgba.get_a(dst)
      +da_scaled = (((da * ({255 : U32} - sa : U32) : U32) + {127 : U32} : U32) / {255 : U32} : U32)
      +out_a = (sa + da_scaled : U32)
      source_over.if_4(U32.is_eq(out_a, {0 : U32}), src, sa, dst, da_scaled, out_a)

def source_over.if_2(cond: Bool, +src: Rgba, +dst: Rgba) -> Rgba:
  match cond:
    case True{}:
      src
    case False{}:
      source_over.if_3(U32.is_eq(Rgba.get_a(dst), {255 : U32}), dst, src)

def source_over.if_1(cond: Bool, +dst: Rgba, +src: Rgba) -> Rgba:
  match cond:
    case True{}:
      dst
    case False{}:
      source_over.if_2((U32.is_eq(Rgba.get_a(src), {255 : U32}) || U32.is_eq(Rgba.get_a(dst), {0 : U32})), src, dst)

def source_over(+dst: Rgba, +src: Rgba) -> Rgba:
  source_over.if_1(U32.is_eq(Rgba.get_a(src), {0 : U32}), dst, src)

def lerp_color.unpack_9(tup: P.Tup4<U32, U32, U32, U32>) -> Rgba:
  match tup:
    case P.Tup4{+r, +g, +bl, +al}:
      {Rgba{r, g, bl, al} : Rgba}

def lerp_color(+a: Rgba, +b: Rgba, +t_q16: P.I64) -> Rgba:
  lerp_color.unpack_9(C_remotion_animate_interpolate.interpolate_rgba(Rgba.get_r(a), Rgba.get_g(a), Rgba.get_b(a), Rgba.get_a(a), Rgba.get_r(b), Rgba.get_g(b), Rgba.get_b(b), Rgba.get_a(b), t_q16))

def blend_channel_mode.if_11(cond: Bool, +sum: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      sum

def blend_channel_mode.if_13(cond: Bool, +v: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      v

def blend_channel_mode.if_14(cond: Bool, +inv: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      ({255 : U32} - inv : U32)

def blend_channel_mode.if_12(cond: Bool, +d: U32, +s: U32) -> U32:
  match cond:
    case True{}:
      +v = (((({2 : U32} * d : U32) * s : U32) + {127 : U32} : U32) / {255 : U32} : U32)
      blend_channel_mode.if_13(U32.is_gt(v, {255 : U32}), v)
    case False{}:
      +inv = (((({2 : U32} * ({255 : U32} - d : U32) : U32) * ({255 : U32} - s : U32) : U32) + {127 : U32} : U32) / {255 : U32} : U32)
      blend_channel_mode.if_14(U32.is_ge(inv, {255 : U32}), inv)

def blend_channel_mode.match_10(+scrut: BlendMode, +src: U32, +d: U32, +s: U32) -> U32:
  match scrut:
    case BlendMode.Normal{}:
      src
    case BlendMode.Multiply{}:
      (((d * s : U32) + {127 : U32} : U32) / {255 : U32} : U32)
    case BlendMode.Screen{}:
      ({255 : U32} - (((({255 : U32} - d : U32) * ({255 : U32} - s : U32) : U32) + {127 : U32} : U32) / {255 : U32} : U32) : U32)
    case BlendMode.Add{}:
      +sum = (d + s : U32)
      blend_channel_mode.if_11(U32.is_gt(sum, {255 : U32}), sum)
    case BlendMode.Overlay{}:
      blend_channel_mode.if_12(U32.is_lt(d, {128 : U32}), d, s)

def blend_channel_mode(+dst: U32, +src: U32, +mode: BlendMode) -> U32:
  +d = dst
  +s = src
  blend_channel_mode.match_10(mode, src, d, s)

def blend_mode.if_16(cond: Bool, +dst: Rgba, +src: Rgba) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      blend_u8(Rgba.get_a(dst), {255 : U32}, Rgba.get_a(src))

def blend_mode.if_17(cond: Bool, +mr: U32, +mg: U32, +mb: U32, +out_a: U32, +dst: Rgba, +src: Rgba) -> Rgba:
  match cond:
    case True{}:
      {Rgba{mr, mg, mb, out_a} : Rgba}
    case False{}:
      {Rgba{blend_u8(Rgba.get_r(dst), mr, Rgba.get_a(src)), blend_u8(Rgba.get_g(dst), mg, Rgba.get_a(src)), blend_u8(Rgba.get_b(dst), mb, Rgba.get_a(src)), out_a} : Rgba}

def blend_mode.if_15(cond: Bool, +dst: Rgba, +src: Rgba, +mode: BlendMode) -> Rgba:
  match cond:
    case True{}:
      dst
    case False{}:
      +mr = blend_channel_mode(Rgba.get_r(dst), Rgba.get_r(src), mode)
      +mg = blend_channel_mode(Rgba.get_g(dst), Rgba.get_g(src), mode)
      +mb = blend_channel_mode(Rgba.get_b(dst), Rgba.get_b(src), mode)
      +out_a = blend_mode.if_16((U32.is_eq(Rgba.get_a(dst), {255 : U32}) || U32.is_eq(Rgba.get_a(src), {255 : U32})), dst, src)
      blend_mode.if_17(U32.is_eq(Rgba.get_a(src), {255 : U32}), mr, mg, mb, out_a, dst, src)

def blend_mode(+dst: Rgba, +src: Rgba, +mode: BlendMode) -> Rgba:
  blend_mode.if_15(U32.is_eq(Rgba.get_a(src), {0 : U32}), dst, src, mode)
