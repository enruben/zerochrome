import Base
import ../../rt/prim.bend as P
import ./blend2.bend as M_blend2
import ./util2.bend as M_util2

type Px is Data:
  Px{r: U32, g: U32, b: U32, a: U32}

def Px.get_r(s: Px) -> U32:
  match s:
    case Px{r, _, _, _}:
      r

def Px.get_g(s: Px) -> U32:
  match s:
    case Px{_, g, _, _}:
      g

def Px.get_b(s: Px) -> U32:
  match s:
    case Px{_, _, b, _}:
      b

def Px.get_a(s: Px) -> U32:
  match s:
    case Px{_, _, _, a}:
      a

def px_from_straight(+r: U32, +g: U32, +b: U32, +a: U32) -> Px:
  +a64 = P.I64.from_u32(a)
  +rp = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(r), a64), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  +gp = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(g), a64), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  +bp = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(b), a64), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  {Px{M_util2.clamp_u8_i64(rp), M_util2.clamp_u8_i64(gp), M_util2.clamp_u8_i64(bp), a} : Px}

def px_to_straight.if_1(cond: Bool, +p: Px) -> List<&2, U32>:
  match cond:
    case True{}:
      {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}
    case False{}:
      +a64 = P.I64.from_u32(Px.get_a(p))
      +r = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_r(p)), {P.I64{0, 255} : P.I64}), P.I64.div(a64, {P.I64{0, 2} : P.I64})), a64)
      +g = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_g(p)), {P.I64{0, 255} : P.I64}), P.I64.div(a64, {P.I64{0, 2} : P.I64})), a64)
      +b = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_b(p)), {P.I64{0, 255} : P.I64}), P.I64.div(a64, {P.I64{0, 2} : P.I64})), a64)
      {Con{M_util2.clamp_u8_i64(r), Con{M_util2.clamp_u8_i64(g), Con{M_util2.clamp_u8_i64(b), Con{Px.get_a(p), {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def px_to_straight(+p: Px) -> List<&2, U32>:
  px_to_straight.if_1(U32.is_eq(Px.get_a(p), {0 : U32}), p)

def px_clamp_premul(+p: Px) -> Px:
  +a = P.I64.from_u32(Px.get_a(p))
  +r = M_util2.min_i64(P.I64.from_u32(Px.get_r(p)), a)
  +g = M_util2.min_i64(P.I64.from_u32(Px.get_g(p)), a)
  +b = M_util2.min_i64(P.I64.from_u32(Px.get_b(p)), a)
  {Px{P.I64.to_u32(r), P.I64.to_u32(g), P.I64.to_u32(b), Px.get_a(p)} : Px}

def px_scale_alpha(+p: Px, +opacity_q16: P.I64) -> Px:
  +op = M_util2.clamp_q16(opacity_q16)
  +a64 = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_a(p)), op), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
  +r64 = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_r(p)), op), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
  +g64 = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_g(p)), op), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
  +b64 = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_b(p)), op), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
  +ao = P.I64.from_u32(M_util2.clamp_u8_i64(a64))
  {Px{P.I64.to_u32(M_util2.min_i64(r64, ao)), P.I64.to_u32(M_util2.min_i64(g64, ao)), P.I64.to_u32(M_util2.min_i64(b64, ao)), P.I64.to_u32(ao)} : Px}

def px_lerp(+a: Px, +b: Px, +t_q16: P.I64) -> Px:
  +t = M_util2.clamp_q16(t_q16)
  +inv = P.I64.sub({P.I64{0, 65536} : P.I64}, t)
  +r = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_r(a)), inv), P.I64.mul(P.I64.from_u32(Px.get_r(b)), t)), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
  +g = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_g(a)), inv), P.I64.mul(P.I64.from_u32(Px.get_g(b)), t)), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
  +bl = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_b(a)), inv), P.I64.mul(P.I64.from_u32(Px.get_b(b)), t)), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
  +al = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_a(a)), inv), P.I64.mul(P.I64.from_u32(Px.get_a(b)), t)), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
  +ao = P.I64.from_u32(M_util2.clamp_u8_i64(al))
  {Px{P.I64.to_u32(M_util2.min_i64(r, ao)), P.I64.to_u32(M_util2.min_i64(g, ao)), P.I64.to_u32(M_util2.min_i64(bl, ao)), P.I64.to_u32(ao)} : Px}

def px_plus_lighter_px(+d: Px, +s: Px) -> Px:
  +a = M_util2.min_i64({P.I64{0, 255} : P.I64}, P.I64.add(P.I64.from_u32(Px.get_a(d)), P.I64.from_u32(Px.get_a(s))))
  +r = M_util2.min_i64(a, M_util2.min_i64({P.I64{0, 255} : P.I64}, P.I64.add(P.I64.from_u32(Px.get_r(d)), P.I64.from_u32(Px.get_r(s)))))
  +g = M_util2.min_i64(a, M_util2.min_i64({P.I64{0, 255} : P.I64}, P.I64.add(P.I64.from_u32(Px.get_g(d)), P.I64.from_u32(Px.get_g(s)))))
  +b = M_util2.min_i64(a, M_util2.min_i64({P.I64{0, 255} : P.I64}, P.I64.add(P.I64.from_u32(Px.get_b(d)), P.I64.from_u32(Px.get_b(s)))))
  {Px{P.I64.to_u32(r), P.I64.to_u32(g), P.I64.to_u32(b), P.I64.to_u32(a)} : Px}

def px_plus_px(+d: Px, +s: Px) -> Px:
  +sa = P.I64.from_u32(Px.get_a(s))
  +da = P.I64.from_u32(Px.get_a(d))
  +a = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(sa, {P.I64{0, 255} : P.I64}), P.I64.mul(da, P.I64.sub({P.I64{0, 255} : P.I64}, sa))), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  +r = M_util2.min_i64(a, M_util2.min_i64({P.I64{0, 255} : P.I64}, P.I64.add(P.I64.from_u32(Px.get_r(d)), P.I64.from_u32(Px.get_r(s)))))
  +g = M_util2.min_i64(a, M_util2.min_i64({P.I64{0, 255} : P.I64}, P.I64.add(P.I64.from_u32(Px.get_g(d)), P.I64.from_u32(Px.get_g(s)))))
  +b = M_util2.min_i64(a, M_util2.min_i64({P.I64{0, 255} : P.I64}, P.I64.add(P.I64.from_u32(Px.get_b(d)), P.I64.from_u32(Px.get_b(s)))))
  {Px{P.I64.to_u32(r), P.I64.to_u32(g), P.I64.to_u32(b), P.I64.to_u32(a)} : Px}

def premul_over_normal(+d: Px, +s: Px) -> Px:
  +sa = P.I64.from_u32(Px.get_a(s))
  +da = P.I64.from_u32(Px.get_a(d))
  +ao = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(sa, {P.I64{0, 255} : P.I64}), P.I64.mul(da, P.I64.sub({P.I64{0, 255} : P.I64}, sa))), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  +r = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_r(s)), {P.I64{0, 255} : P.I64}), P.I64.mul(P.I64.from_u32(Px.get_r(d)), P.I64.sub({P.I64{0, 255} : P.I64}, sa))), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  +g = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_g(s)), {P.I64{0, 255} : P.I64}), P.I64.mul(P.I64.from_u32(Px.get_g(d)), P.I64.sub({P.I64{0, 255} : P.I64}, sa))), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  +b = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_b(s)), {P.I64{0, 255} : P.I64}), P.I64.mul(P.I64.from_u32(Px.get_b(d)), P.I64.sub({P.I64{0, 255} : P.I64}, sa))), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  {Px{P.I64.to_u32(M_util2.min_i64(r, ao)), P.I64.to_u32(M_util2.min_i64(g, ao)), P.I64.to_u32(M_util2.min_i64(b, ao)), P.I64.to_u32(ao)} : Px}

def blend_over_general.unpack_2(tup: P.Tup3<P.I64, P.I64, P.I64>, +da: P.I64, +sa: P.I64, +srq: P.I64, +drq: P.I64, +sgq: P.I64, +dgq: P.I64, +sbq: P.I64, +dbq: P.I64, +ao: P.I64) -> Px:
  match tup:
    case P.Tup3{+br, +bg, +bb}:
      +denom = {P.I64{0, 16711680} : P.I64}
      +half = {P.I64{0, 8355840} : P.I64}
      +rn = P.I64.add(P.I64.add(P.I64.mul(P.I64.mul(P.I64.sub({P.I64{0, 255} : P.I64}, da), sa), srq), P.I64.mul(P.I64.mul(sa, da), br)), P.I64.mul(P.I64.mul(P.I64.sub({P.I64{0, 255} : P.I64}, sa), da), drq))
      +gn = P.I64.add(P.I64.add(P.I64.mul(P.I64.mul(P.I64.sub({P.I64{0, 255} : P.I64}, da), sa), sgq), P.I64.mul(P.I64.mul(sa, da), bg)), P.I64.mul(P.I64.mul(P.I64.sub({P.I64{0, 255} : P.I64}, sa), da), dgq))
      +bn = P.I64.add(P.I64.add(P.I64.mul(P.I64.mul(P.I64.sub({P.I64{0, 255} : P.I64}, da), sa), sbq), P.I64.mul(P.I64.mul(sa, da), bb)), P.I64.mul(P.I64.mul(P.I64.sub({P.I64{0, 255} : P.I64}, sa), da), dbq))
      +r = P.I64.div(P.I64.add(rn, half), denom)
      +g = P.I64.div(P.I64.add(gn, half), denom)
      +b = P.I64.div(P.I64.add(bn, half), denom)
      {Px{P.I64.to_u32(M_util2.min_i64(r, ao)), P.I64.to_u32(M_util2.min_i64(g, ao)), P.I64.to_u32(M_util2.min_i64(b, ao)), P.I64.to_u32(ao)} : Px}

def blend_over_general(+d: Px, +s: Px, +blend: U32) -> Px:
  +sa = P.I64.from_u32(Px.get_a(s))
  +da = P.I64.from_u32(Px.get_a(d))
  +ao = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(sa, {P.I64{0, 255} : P.I64}), P.I64.mul(da, P.I64.sub({P.I64{0, 255} : P.I64}, sa))), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
  +srq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_r(s)), {P.I64{0, 65536} : P.I64}), P.I64.div(sa, {P.I64{0, 2} : P.I64})), sa)
  +sgq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_g(s)), {P.I64{0, 65536} : P.I64}), P.I64.div(sa, {P.I64{0, 2} : P.I64})), sa)
  +sbq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_b(s)), {P.I64{0, 65536} : P.I64}), P.I64.div(sa, {P.I64{0, 2} : P.I64})), sa)
  +drq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_r(d)), {P.I64{0, 65536} : P.I64}), P.I64.div(da, {P.I64{0, 2} : P.I64})), da)
  +dgq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_g(d)), {P.I64{0, 65536} : P.I64}), P.I64.div(da, {P.I64{0, 2} : P.I64})), da)
  +dbq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(Px.get_b(d)), {P.I64{0, 65536} : P.I64}), P.I64.div(da, {P.I64{0, 2} : P.I64})), da)
  blend_over_general.unpack_2(M_blend2.blend_rgb_q16(blend, drq, dgq, dbq, srq, sgq, sbq), da, sa, srq, drq, sgq, dgq, sbq, dbq, ao)

def source_over.if_6(cond: Bool, +d: Px, +s: Px, +blend: U32) -> Px:
  match cond:
    case True{}:
      premul_over_normal(d, s)
    case False{}:
      blend_over_general(d, s, blend)

def source_over.if_5(cond: Bool, +d: Px, +s: Px, +blend: U32) -> Px:
  match cond:
    case True{}:
      px_plus_px(d, s)
    case False{}:
      source_over.if_6((U32.is_eq(blend, {0 : U32}) || U32.is_eq(Px.get_a(d), {0 : U32})), d, s, blend)

def source_over.if_4(cond: Bool, +d: Px, +s: Px, +blend: U32) -> Px:
  match cond:
    case True{}:
      px_plus_lighter_px(d, s)
    case False{}:
      source_over.if_5(U32.is_eq(blend, {17 : U32}), d, s, blend)

def source_over.if_3(cond: Bool, +d: Px, +blend: U32, +s: Px) -> Px:
  match cond:
    case True{}:
      d
    case False{}:
      source_over.if_4(U32.is_eq(blend, {16 : U32}), d, s, blend)

def source_over(+dst: Px, +src: Px, +blend: U32) -> Px:
  +d = px_clamp_premul(dst)
  +s = px_clamp_premul(src)
  source_over.if_3(U32.is_eq(Px.get_a(s), {0 : U32}), d, blend, s)
