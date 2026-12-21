import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/color.bend as C_remotion_render_color

def isqrt_u64.while_exit_5(+it: U32, +r: P.U64, +n: P.U64) -> P.U64:
  r

@unsafe def isqrt_u64.if_7(cond: Bool, +r: P.U64, +next: P.U64, +it: U32, +_fuel_4: Nat, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      r
    case False{}:
      +r = next
      +it = (it + {1 : U32} : U32)
      isqrt_u64.while_4(_fuel_4, U32.is_lt(it, {8 : U32}), it, r, n)

def isqrt_u64.if_6(cond: Bool, +r: P.U64, +n: P.U64, +it: U32, +_fuel_4: Nat) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +next = P.U64.shr(P.U64.add(r, P.U64.div(n, r)), {1 : U32})
      isqrt_u64.if_7(P.U64.is_ge(next, r), r, next, it, _fuel_4, n)

@unsafe def isqrt_u64.while_4(_fuel_4: Nat, _cond: Bool, +it: U32, +r: P.U64, +n: P.U64) -> P.U64:
  match _fuel_4 _cond:
    case 0n _:
      isqrt_u64.while_exit_5(it, r, n)
    case 1n+_ False{}:
      isqrt_u64.while_exit_5(it, r, n)
    case 1n+_fuel_4 True{}:
      isqrt_u64.if_6(P.U64.is_eq(r, {P.U64{0, 0} : P.U64}), r, n, it, _fuel_4)

def isqrt_u64.while_exit_3(+x: P.U64, +shift: U32, +n: P.U64) -> P.U64:
  +r = P.U64.shl({P.U64{0, 1} : P.U64}, shift)
  +it = {0 : U32}
  isqrt_u64.while_4(U32.to_nat(65536), U32.is_lt(it, {8 : U32}), it, r, n)

def isqrt_u64.while_2(_fuel_2: Nat, _cond: Bool, +x: P.U64, +shift: U32, +n: P.U64) -> P.U64:
  match _fuel_2 _cond:
    case 0n _:
      isqrt_u64.while_exit_3(x, shift, n)
    case 1n+_ False{}:
      isqrt_u64.while_exit_3(x, shift, n)
    case 1n+_fuel_2 True{}:
      +x = P.U64.shr(x, {2 : U32})
      +shift = (shift + {1 : U32} : U32)
      isqrt_u64.while_2(_fuel_2, P.U64.is_gt(x, {P.U64{0, 0} : P.U64}), x, shift, n)

def isqrt_u64.if_1(cond: Bool, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      n
    case False{}:
      +x = n
      +shift = {0 : U32}
      isqrt_u64.while_2(U32.to_nat(65536), P.U64.is_gt(x, {P.U64{0, 0} : P.U64}), x, shift, n)

def isqrt_u64(+n: P.U64) -> P.U64:
  isqrt_u64.if_1(P.U64.is_lt(n, {P.U64{0, 2} : P.U64}), n)

def smoothstep_256.if_9(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 256} : P.I64}
    case False{}:
      {P.I64{0, 0} : P.I64}

def smoothstep_256.if_11(cond: Bool, +x: P.I64, +e0: P.I64, +e1: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 256} : P.I64}
    case False{}:
      +t = P.I64.div(P.I64.mul(P.I64.sub(x, e0), {P.I64{0, 256} : P.I64}), P.I64.sub(e1, e0))
      +t2 = P.I64.div(P.I64.mul(t, t), {P.I64{0, 256} : P.I64})
      +res = P.I64.div(P.I64.mul(t2, P.I64.sub({P.I64{0, 768} : P.I64}, P.I64.mul({P.I64{0, 2} : P.I64}, t))), {P.I64{0, 256} : P.I64})
      C_remotion_animate_fixed.clamp_i64(res, {P.I64{0, 0} : P.I64}, {P.I64{0, 256} : P.I64})

def smoothstep_256.if_10(cond: Bool, +x: P.I64, +e1: P.I64, +e0: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      smoothstep_256.if_11(P.I64.is_ge(x, e1), x, e0, e1)

def smoothstep_256.if_8(cond: Bool, +x: P.I64, +e1: P.I64, +e0: P.I64) -> P.I64:
  match cond:
    case True{}:
      smoothstep_256.if_9(P.I64.is_ge(x, e1))
    case False{}:
      smoothstep_256.if_10(P.I64.is_le(x, e0), x, e1, e0)

def smoothstep_256(+e0: P.I64, +e1: P.I64, +x: P.I64) -> P.I64:
  smoothstep_256.if_8(P.I64.is_le(e1, e0), x, e1, e0)

def atan_octant_q16.if_12(cond: Bool, +min_v: P.I64, +max_v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +t = P.I64.div(P.I64.mul(min_v, {P.I64{0, 1024} : P.I64}), max_v)
      +lin = P.I64.mul(t, {P.I64{0, 8} : P.I64})
      +corr = P.I64.div(P.I64.mul(P.I64.mul({P.I64{0, 2848} : P.I64}, t), P.I64.sub({P.I64{0, 1024} : P.I64}, t)), {P.I64{0, 1048576} : P.I64})
      C_remotion_animate_fixed.clamp_i64(P.I64.add(lin, corr), {P.I64{0, 0} : P.I64}, {P.I64{0, 8192} : P.I64})

def atan_octant_q16(+min_v: P.I64, +max_v: P.I64) -> P.I64:
  atan_octant_q16.if_12(P.I64.is_le(max_v, {P.I64{0, 0} : P.I64}), min_v, max_v)

def atan2_q16.if_14(cond: Bool, +dx: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(dx)
    case False{}:
      dx

def atan2_q16.if_15(cond: Bool, +dy: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(dy)
    case False{}:
      dy

def atan2_q16.if_16(cond: Bool, +ay: P.I64, +ax: P.I64) -> P.I64:
  match cond:
    case True{}:
      atan_octant_q16(ay, ax)
    case False{}:
      P.I64.sub({P.I64{0, 16384} : P.I64}, atan_octant_q16(ax, ay))

def atan2_q16.if_19(cond: Bool, +base: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add({P.I64{0, 32768} : P.I64}, base)
    case False{}:
      P.I64.sub({P.I64{0, 65536} : P.I64}, base)

def atan2_q16.if_18(cond: Bool, +base: P.I64, +dx: P.I64, +dy: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub({P.I64{0, 32768} : P.I64}, base)
    case False{}:
      atan2_q16.if_19((P.I64.is_lt(dx, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(dy, {P.I64{0, 0} : P.I64})), base)

def atan2_q16.if_17(cond: Bool, +base: P.I64, +dx: P.I64, +dy: P.I64) -> P.I64:
  match cond:
    case True{}:
      base
    case False{}:
      atan2_q16.if_18((P.I64.is_lt(dx, {P.I64{0, 0} : P.I64}) && P.I64.is_ge(dy, {P.I64{0, 0} : P.I64})), base, dx, dy)

def atan2_q16.if_13(cond: Bool, +dx: P.I64, +dy: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +ax = atan2_q16.if_14(P.I64.is_lt(dx, {P.I64{0, 0} : P.I64}), dx)
      +ay = atan2_q16.if_15(P.I64.is_lt(dy, {P.I64{0, 0} : P.I64}), dy)
      +base = atan2_q16.if_16(P.I64.is_ge(ax, ay), ay, ax)
      +ang = atan2_q16.if_17((P.I64.is_ge(dx, {P.I64{0, 0} : P.I64}) && P.I64.is_ge(dy, {P.I64{0, 0} : P.I64})), base, dx, dy)
      P.I64.mod(P.I64.add(P.I64.mod(ang, C_remotion_animate_trig.TURN_Q16()), C_remotion_animate_trig.TURN_Q16()), C_remotion_animate_trig.TURN_Q16())

def atan2_q16(+dy: P.I64, +dx: P.I64) -> P.I64:
  atan2_q16.if_13((P.I64.is_eq(dx, {P.I64{0, 0} : P.I64}) && P.I64.is_eq(dy, {P.I64{0, 0} : P.I64})), dx, dy)

def c_u8(+v: P.I64) -> U32:
  P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(v, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))

def lerp_rgb(+a: C_remotion_render_color.Rgba, +b: C_remotion_render_color.Rgba, +t256: P.I64) -> C_remotion_render_color.Rgba:
  +t = C_remotion_animate_fixed.clamp_i64(t256, {P.I64{0, 0} : P.I64}, {P.I64{0, 256} : P.I64})
  +inv = P.I64.sub({P.I64{0, 256} : P.I64}, t)
  C_remotion_render_color.Rgba.rgb(P.I64.to_u32(P.I64.sar(P.I64.add(P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_r(a)), inv), P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_r(b)), t)), {8 : U32})), P.I64.to_u32(P.I64.sar(P.I64.add(P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_g(a)), inv), P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_g(b)), t)), {8 : U32})), P.I64.to_u32(P.I64.sar(P.I64.add(P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_b(a)), inv), P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_b(b)), t)), {8 : U32})))

def add_rgb_glow(+base: C_remotion_render_color.Rgba, +glow: C_remotion_render_color.Rgba, +w256: P.I64) -> C_remotion_render_color.Rgba:
  +w = C_remotion_animate_fixed.clamp_i64(w256, {P.I64{0, 0} : P.I64}, {P.I64{0, 512} : P.I64})
  C_remotion_render_color.Rgba.rgb(c_u8(P.I64.add(P.I64.from_u32(C_remotion_render_color.Rgba.get_r(base)), P.I64.sar(P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_r(glow)), w), {8 : U32}))), c_u8(P.I64.add(P.I64.from_u32(C_remotion_render_color.Rgba.get_g(base)), P.I64.sar(P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_g(glow)), w), {8 : U32}))), c_u8(P.I64.add(P.I64.from_u32(C_remotion_render_color.Rgba.get_b(base)), P.I64.sar(P.I64.mul(P.I64.from_u32(C_remotion_render_color.Rgba.get_b(glow)), w), {8 : U32}))))

def radial_w256.if_20(cond: Bool, +q: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +f = P.I64.sub({P.I64{0, 256} : P.I64}, q)
      +f2 = P.I64.sar(P.I64.mul(f, f), {8 : U32})
      P.I64.sar(P.I64.mul(f2, P.I64.sub({P.I64{0, 512} : P.I64}, q)), {9 : U32})

def radial_w256(+u: P.I64, +v: P.I64, +cx: P.I64, +cy: P.I64, +inv_r2: P.I64) -> P.I64:
  +dx = P.I64.sub(u, cx)
  +dy = P.I64.sub(v, cy)
  +d2 = P.I64.sar(P.I64.add(P.I64.mul(dx, dx), P.I64.mul(dy, dy)), {8 : U32})
  +q = P.I64.sar(P.I64.mul(d2, inv_r2), {8 : U32})
  radial_w256.if_20(P.I64.is_ge(q, {P.I64{0, 256} : P.I64}), q)

def eval_mesh_v3_hero(+u: P.I64, +v: P.I64, +ph: P.I64) -> C_remotion_render_color.Rgba:
  +sx = P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(ph), {P.I64{0, 20} : P.I64}), C_remotion_animate_fixed.SCALE())
  +cy = P.I64.div(P.I64.mul(C_remotion_animate_trig.cos_q16(P.I64.add(ph, {P.I64{0, 12000} : P.I64})), {P.I64{0, 16} : P.I64}), C_remotion_animate_fixed.SCALE())
  +diag = P.I64.add(u, P.I64.div(P.I64.mul(P.I64.sub(v, {P.I64{0, 512} : P.I64}), {P.I64{0, 22} : P.I64}), {P.I64{0, 100} : P.I64}))
  +t_x = smoothstep_256(P.I64.add({P.I64{0, 210} : P.I64}, sx), P.I64.add({P.I64{0, 760} : P.I64}, sx), diag)
  +c_left = lerp_rgb(C_remotion_render_color.Rgba.rgb({255 : U32}, {20 : U32}, {38 : U32}), C_remotion_render_color.Rgba.rgb({138 : U32}, {12 : U32}, {28 : U32}), P.I64.sar(v, {2 : U32}))
  +c_right = lerp_rgb(C_remotion_render_color.Rgba.rgb({14 : U32}, {200 : U32}, {250 : U32}), C_remotion_render_color.Rgba.rgb({52 : U32}, {184 : U32}, {248 : U32}), P.I64.sar(v, {2 : U32}))
  +col = lerp_rgb(c_left, c_right, t_x)
  +w_mag = radial_w256(u, v, P.I64.add({P.I64{0, 370} : P.I64}, sx), P.I64.add({P.I64{0, 160} : P.I64}, cy), {P.I64{0, 105} : P.I64})
  +col = lerp_rgb(col, C_remotion_render_color.Rgba.rgb({232 : U32}, {40 : U32}, {152 : U32}), P.I64.sar(P.I64.mul(w_mag, {P.I64{0, 165} : P.I64}), {8 : U32}))
  +w_vio = radial_w256(u, v, P.I64.add({P.I64{0, 535} : P.I64}, sx), P.I64.add({P.I64{0, 290} : P.I64}, cy), {P.I64{0, 100} : P.I64})
  +col = lerp_rgb(col, C_remotion_render_color.Rgba.rgb({112 : U32}, {92 : U32}, {236 : U32}), P.I64.sar(P.I64.mul(w_vio, {P.I64{0, 185} : P.I64}), {8 : U32}))
  +w_ice = radial_w256(u, v, P.I64.sub({P.I64{0, 1020} : P.I64}, P.I64.div(sx, {P.I64{0, 2} : P.I64})), P.I64.add({P.I64{0, 1000} : P.I64}, P.I64.div(cy, {P.I64{0, 2} : P.I64})), {P.I64{0, 58} : P.I64})
  +col = lerp_rgb(col, C_remotion_render_color.Rgba.rgb({234 : U32}, {250 : U32}, {255 : U32}), P.I64.sar(P.I64.mul(w_ice, {P.I64{0, 238} : P.I64}), {8 : U32}))
  +w_scar = radial_w256(u, v, P.I64.add({P.I64{0, 100} : P.I64}, P.I64.div(sx, {P.I64{0, 2} : P.I64})), P.I64.sub({P.I64{0, 130} : P.I64}, P.I64.div(cy, {P.I64{0, 2} : P.I64})), {P.I64{0, 95} : P.I64})
  lerp_rgb(col, C_remotion_render_color.Rgba.rgb({255 : U32}, {26 : U32}, {36 : U32}), P.I64.sar(P.I64.mul(w_scar, {P.I64{0, 180} : P.I64}), {8 : U32}))

def eval_mesh_purple.if_21(cond: Bool) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({3 : U32}, {1 : U32}, {7 : U32})
    case False{}:
      C_remotion_render_color.Rgba.rgb({7 : U32}, {4 : U32}, {15 : U32})

def eval_mesh_purple.if_22(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 52} : P.I64}
    case False{}:
      {P.I64{0, 42} : P.I64}

def eval_mesh_purple.if_23(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 48} : P.I64}
    case False{}:
      {P.I64{0, 40} : P.I64}

def eval_mesh_purple.if_24(cond: Bool) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({62 : U32}, {18 : U32}, {108 : U32})
    case False{}:
      C_remotion_render_color.Rgba.rgb({82 : U32}, {30 : U32}, {148 : U32})

def eval_mesh_purple.if_25(cond: Bool) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({48 : U32}, {14 : U32}, {92 : U32})
    case False{}:
      C_remotion_render_color.Rgba.rgb({64 : U32}, {22 : U32}, {128 : U32})

def eval_mesh_purple.if_26(cond: Bool) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({18 : U32}, {6 : U32}, {40 : U32})
    case False{}:
      C_remotion_render_color.Rgba.rgb({42 : U32}, {16 : U32}, {86 : U32})

def eval_mesh_purple(+u: P.I64, +v: P.I64, +ph: P.I64, +dark_stage: Bool) -> C_remotion_render_color.Rgba:
  +sx = P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(ph), {P.I64{0, 65} : P.I64}), C_remotion_animate_fixed.SCALE())
  +sy = P.I64.div(P.I64.mul(C_remotion_animate_trig.cos_q16(P.I64.add(P.I64.div(P.I64.mul(ph, {P.I64{0, 2} : P.I64}), {P.I64{0, 3} : P.I64}), {P.I64{0, 9000} : P.I64})), {P.I64{0, 45} : P.I64}), C_remotion_animate_fixed.SCALE())
  +base = eval_mesh_purple.if_21(dark_stage)
  +w1 = radial_w256(u, v, P.I64.add({P.I64{0, 160} : P.I64}, sx), P.I64.add({P.I64{0, 160} : P.I64}, sy), eval_mesh_purple.if_22(dark_stage))
  +w2 = radial_w256(u, v, P.I64.sub({P.I64{0, 860} : P.I64}, sx), P.I64.sub({P.I64{0, 860} : P.I64}, sy), eval_mesh_purple.if_23(dark_stage))
  +w3 = radial_w256(u, v, P.I64.add({P.I64{0, 512} : P.I64}, P.I64.div(sy, {P.I64{0, 2} : P.I64})), P.I64.sub({P.I64{0, 480} : P.I64}, P.I64.div(sx, {P.I64{0, 2} : P.I64})), {P.I64{0, 54} : P.I64})
  +g1 = eval_mesh_purple.if_24(dark_stage)
  +g2 = eval_mesh_purple.if_25(dark_stage)
  +g3 = eval_mesh_purple.if_26(dark_stage)
  +c1 = add_rgb_glow(base, g1, P.I64.sar(P.I64.mul(w1, {P.I64{0, 185} : P.I64}), {8 : U32}))
  +c2 = add_rgb_glow(c1, g2, P.I64.sar(P.I64.mul(w2, {P.I64{0, 175} : P.I64}), {8 : U32}))
  add_rgb_glow(c2, g3, P.I64.sar(P.I64.mul(w3, {P.I64{0, 135} : P.I64}), {8 : U32}))

def eval_mesh_pearl_outro.if_27(cond: Bool, +u: P.I64, +v: P.I64, +ph: P.I64) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      +base = C_remotion_render_color.Rgba.rgb({248 : U32}, {249 : U32}, {252 : U32})
      +w = radial_w256(u, v, {P.I64{0, 512} : P.I64}, {P.I64{0, 512} : P.I64}, {P.I64{0, 95} : P.I64})
      +fade = C_remotion_animate_fixed.clamp_i64(P.I64.sub({P.I64{0, 256} : P.I64}, P.I64.div(P.I64.mul(ph, {P.I64{0, 256} : P.I64}), {P.I64{0, 16000} : P.I64})), {P.I64{0, 42} : P.I64}, {P.I64{0, 230} : P.I64})
      lerp_rgb(base, C_remotion_render_color.Rgba.rgb({214 : U32}, {236 : U32}, {255 : U32}), P.I64.sar(P.I64.mul(w, fade), {8 : U32}))
    case False{}:
      +sx = P.I64.div(P.I64.mul(C_remotion_animate_trig.sin_q16(ph), {P.I64{0, 32} : P.I64}), C_remotion_animate_fixed.SCALE())
      +sy = P.I64.div(P.I64.mul(C_remotion_animate_trig.cos_q16(P.I64.add(ph, {P.I64{0, 15000} : P.I64})), {P.I64{0, 24} : P.I64}), C_remotion_animate_fixed.SCALE())
      +col = C_remotion_render_color.Rgba.rgb({244 : U32}, {245 : U32}, {252 : U32})
      +w_cy = radial_w256(u, v, P.I64.add({P.I64{0, 210} : P.I64}, sx), P.I64.add({P.I64{0, 190} : P.I64}, sy), {P.I64{0, 48} : P.I64})
      +w_pk = radial_w256(u, v, P.I64.sub({P.I64{0, 260} : P.I64}, sx), P.I64.sub({P.I64{0, 830} : P.I64}, sy), {P.I64{0, 52} : P.I64})
      +col = lerp_rgb(col, C_remotion_render_color.Rgba.rgb({220 : U32}, {240 : U32}, {255 : U32}), P.I64.sar(P.I64.mul(w_cy, {P.I64{0, 155} : P.I64}), {8 : U32}))
      +col = lerp_rgb(col, C_remotion_render_color.Rgba.rgb({244 : U32}, {224 : U32}, {248 : U32}), P.I64.sar(P.I64.mul(w_pk, {P.I64{0, 145} : P.I64}), {8 : U32}))
      +du = P.I64.sub(u, {P.I64{0, 512} : P.I64})
      +dv = P.I64.sub(v, {P.I64{0, 512} : P.I64})
      +r2 = P.I64.div(P.I64.sar(P.I64.add(P.I64.mul(du, du), P.I64.mul(dv, dv)), {8 : U32}), {P.I64{0, 18} : P.I64})
      +vig = smoothstep_256({P.I64{0, 65} : P.I64}, {P.I64{0, 225} : P.I64}, r2)
      lerp_rgb(col, C_remotion_render_color.Rgba.rgb({196 : U32}, {194 : U32}, {214 : U32}), P.I64.sar(P.I64.mul(vig, {P.I64{0, 175} : P.I64}), {8 : U32}))

def eval_mesh_pearl_outro(+u: P.I64, +v: P.I64, +ph: P.I64, +lockoff: Bool) -> C_remotion_render_color.Rgba:
  eval_mesh_pearl_outro.if_27(lockoff, u, v, ph)

def eval_mesh_pixel.if_33(cond: Bool, +u: P.I64, +v: P.I64, +ph: P.I64, +intensity: U32, +tint: C_remotion_render_color.Rgba) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      eval_mesh_pearl_outro(u, v, ph, {True{} : Bool})
    case False{}:
      +w = radial_w256(u, v, {P.I64{0, 512} : P.I64}, {P.I64{0, 512} : P.I64}, {P.I64{0, 46} : P.I64})
      +gain = P.I64.sar(P.I64.mul(w, P.I64.from_u32(intensity)), {8 : U32})
      add_rgb_glow(C_remotion_render_color.Rgba.rgb({3 : U32}, {2 : U32}, {6 : U32}), tint, gain)

def eval_mesh_pixel.if_32(cond: Bool, +u: P.I64, +v: P.I64, +ph: P.I64, +preset: U32, +intensity: U32, +tint: C_remotion_render_color.Rgba) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      eval_mesh_pearl_outro(u, v, ph, {False{} : Bool})
    case False{}:
      eval_mesh_pixel.if_33(U32.is_eq(preset, {6 : U32}), u, v, ph, intensity, tint)

def eval_mesh_pixel.if_31(cond: Bool, +u: P.I64, +v: P.I64, +preset: U32, +ph: P.I64, +intensity: U32, +tint: C_remotion_render_color.Rgba) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      +w = radial_w256(u, v, {P.I64{0, 512} : P.I64}, {P.I64{0, 512} : P.I64}, {P.I64{0, 55} : P.I64})
      add_rgb_glow(C_remotion_render_color.Rgba.rgb({5 : U32}, {6 : U32}, {16 : U32}), C_remotion_render_color.Rgba.rgb({54 : U32}, {22 : U32}, {108 : U32}), P.I64.sar(P.I64.mul(w, {P.I64{0, 205} : P.I64}), {8 : U32}))
    case False{}:
      eval_mesh_pixel.if_32(U32.is_eq(preset, {5 : U32}), u, v, ph, preset, intensity, tint)

def eval_mesh_pixel.if_30(cond: Bool, +u: P.I64, +v: P.I64, +ph: P.I64, +preset: U32, +intensity: U32, +tint: C_remotion_render_color.Rgba) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      eval_mesh_purple(u, v, ph, {True{} : Bool})
    case False{}:
      eval_mesh_pixel.if_31(U32.is_eq(preset, {4 : U32}), u, v, preset, ph, intensity, tint)

def eval_mesh_pixel.if_29(cond: Bool, +u: P.I64, +v: P.I64, +ph: P.I64, +preset: U32, +intensity: U32, +tint: C_remotion_render_color.Rgba) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      eval_mesh_purple(u, v, ph, {False{} : Bool})
    case False{}:
      eval_mesh_pixel.if_30(U32.is_eq(preset, {3 : U32}), u, v, ph, preset, intensity, tint)

def eval_mesh_pixel.if_28(cond: Bool, +u: P.I64, +v: P.I64, +ph: P.I64, +preset: U32, +intensity: U32, +tint: C_remotion_render_color.Rgba) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      eval_mesh_v3_hero(u, v, ph)
    case False{}:
      eval_mesh_pixel.if_29(U32.is_eq(preset, {2 : U32}), u, v, ph, preset, intensity, tint)

def eval_mesh_pixel(+u: P.I64, +v: P.I64, +preset: U32, +ph: P.I64, +tint: C_remotion_render_color.Rgba, +intensity: U32) -> C_remotion_render_color.Rgba:
  eval_mesh_pixel.if_28(U32.is_eq(preset, {1 : U32}), u, v, ph, preset, intensity, tint)

def fill_block_8x8.while_exit_35(+dy: U32, +by: U32, +canvas: C_remotion_render_canvas.Canvas, +rl: P.I32, +gl: P.I32, +bl: P.I32, +rr: P.I32, +gr: P.I32, +br: P.I32, +w: P.U64, +bx: U32, +len: P.U64, +dr_l: P.I32, +dg_l: P.I32, +db_l: P.I32, +dr_r: P.I32, +dg_r: P.I32, +db_r: P.I32) -> Unit:
  Unit{}

@unsafe def fill_block_8x8.while_exit_37(+dx: U32, +bx: U32, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +len: P.U64, +r: P.I32, +g: P.I32, +b: P.I32, +dr: P.I32, +dg: P.I32, +db: P.I32, +rl: P.I32, +dr_l: P.I32, +gl: P.I32, +dg_l: P.I32, +bl: P.I32, +db_l: P.I32, +rr: P.I32, +dr_r: P.I32, +gr: P.I32, +dg_r: P.I32, +br: P.I32, +db_r: P.I32, +dy: U32, +by: U32, +_fuel_34: Nat, +w: P.U64) -> Unit:
  +rl = P.I32.add(rl, dr_l)
  +gl = P.I32.add(gl, dg_l)
  +bl = P.I32.add(bl, db_l)
  +rr = P.I32.add(rr, dr_r)
  +gr = P.I32.add(gr, dg_r)
  +br = P.I32.add(br, db_r)
  +dy = (dy + {1 : U32} : U32)
  fill_block_8x8.while_34(_fuel_34, (U32.is_lt(dy, {8 : U32}) && U32.is_lt((by + dy : U32), C_remotion_render_canvas.Canvas.get_height(canvas))), dy, by, canvas, rl, gl, bl, rr, gr, br, w, bx, len, dr_l, dg_l, db_l, dr_r, dg_r, db_r)

def fill_block_8x8.while_36(_fuel_36: Nat, _cond: Bool, +dx: U32, +bx: U32, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +len: P.U64, +r: P.I32, +g: P.I32, +b: P.I32, +dr: P.I32, +dg: P.I32, +db: P.I32, +rl: P.I32, +dr_l: P.I32, +gl: P.I32, +dg_l: P.I32, +bl: P.I32, +db_l: P.I32, +rr: P.I32, +dr_r: P.I32, +gr: P.I32, +dg_r: P.I32, +br: P.I32, +db_r: P.I32, +dy: U32, +by: U32, +_fuel_34: Nat, +w: P.U64) -> Unit:
  match _fuel_36 _cond:
    case 0n _:
      fill_block_8x8.while_exit_37(dx, bx, canvas, idx, len, r, g, b, dr, dg, db, rl, dr_l, gl, dg_l, bl, db_l, rr, dr_r, gr, dg_r, br, db_r, dy, by, _fuel_34, w)
    case 1n+_ False{}:
      fill_block_8x8.while_exit_37(dx, bx, canvas, idx, len, r, g, b, dr, dg, db, rl, dr_l, gl, dg_l, bl, db_l, rr, dr_r, gr, dg_r, br, db_r, dy, by, _fuel_34, w)
    case 1n+_fuel_36 True{}:
      +r = P.I32.add(r, dr)
      +g = P.I32.add(g, dg)
      +b = P.I32.add(b, db)
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      +dx = (dx + {1 : U32} : U32)
      fill_block_8x8.while_36(_fuel_36, ((U32.is_lt(dx, {8 : U32}) && U32.is_lt((bx + dx : U32), C_remotion_render_canvas.Canvas.get_width(canvas))) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), dx, bx, canvas, idx, len, r, g, b, dr, dg, db, rl, dr_l, gl, dg_l, bl, db_l, rr, dr_r, gr, dg_r, br, db_r, dy, by, _fuel_34, w)

@unsafe def fill_block_8x8.while_34(_fuel_34: Nat, _cond: Bool, +dy: U32, +by: U32, +canvas: C_remotion_render_canvas.Canvas, +rl: P.I32, +gl: P.I32, +bl: P.I32, +rr: P.I32, +gr: P.I32, +br: P.I32, +w: P.U64, +bx: U32, +len: P.U64, +dr_l: P.I32, +dg_l: P.I32, +db_l: P.I32, +dr_r: P.I32, +dg_r: P.I32, +db_r: P.I32) -> Unit:
  match _fuel_34 _cond:
    case 0n _:
      fill_block_8x8.while_exit_35(dy, by, canvas, rl, gl, bl, rr, gr, br, w, bx, len, dr_l, dg_l, db_l, dr_r, dg_r, db_r)
    case 1n+_ False{}:
      fill_block_8x8.while_exit_35(dy, by, canvas, rl, gl, bl, rr, gr, br, w, bx, len, dr_l, dg_l, db_l, dr_r, dg_r, db_r)
    case 1n+_fuel_34 True{}:
      +r = P.I32.shl(rl, {3 : U32})
      +g = P.I32.shl(gl, {3 : U32})
      +b = P.I32.shl(bl, {3 : U32})
      +dr = P.I32.sub(rr, rl)
      +dg = P.I32.sub(gr, gl)
      +db = P.I32.sub(br, bl)
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32((by + dy : U32)), w), P.U64.from_u32(bx)), {P.U64{0, 3} : P.U64})
      +dx = {0 : U32}
      fill_block_8x8.while_36(U32.to_nat(65536), ((U32.is_lt(dx, {8 : U32}) && U32.is_lt((bx + dx : U32), C_remotion_render_canvas.Canvas.get_width(canvas))) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), dx, bx, canvas, idx, len, r, g, b, dr, dg, db, rl, dr_l, gl, dg_l, bl, db_l, rr, dr_r, gr, dg_r, br, db_r, dy, by, _fuel_34, w)

def fill_block_8x8(+canvas: C_remotion_render_canvas.Canvas, +bx: U32, +by: U32, +c00: C_remotion_render_color.Rgba, +c10: C_remotion_render_color.Rgba, +c01: C_remotion_render_color.Rgba, +c11: C_remotion_render_color.Rgba) -> Unit:
  +w = P.U64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))
  +len = P.U64.from_u32(P.List.len_u32(U32, C_remotion_render_canvas.Canvas.get_pixels(canvas)))
  +r00 = P.I32.shl(P.I32.from_u32(C_remotion_render_color.Rgba.get_r(c00)), {6 : U32})
  +g00 = P.I32.shl(P.I32.from_u32(C_remotion_render_color.Rgba.get_g(c00)), {6 : U32})
  +b00 = P.I32.shl(P.I32.from_u32(C_remotion_render_color.Rgba.get_b(c00)), {6 : U32})
  +dr_l = P.I32.shl(P.I32.sub(P.I32.from_u32(C_remotion_render_color.Rgba.get_r(c01)), P.I32.from_u32(C_remotion_render_color.Rgba.get_r(c00))), {3 : U32})
  +dg_l = P.I32.shl(P.I32.sub(P.I32.from_u32(C_remotion_render_color.Rgba.get_g(c01)), P.I32.from_u32(C_remotion_render_color.Rgba.get_g(c00))), {3 : U32})
  +db_l = P.I32.shl(P.I32.sub(P.I32.from_u32(C_remotion_render_color.Rgba.get_b(c01)), P.I32.from_u32(C_remotion_render_color.Rgba.get_b(c00))), {3 : U32})
  +r10 = P.I32.shl(P.I32.from_u32(C_remotion_render_color.Rgba.get_r(c10)), {6 : U32})
  +g10 = P.I32.shl(P.I32.from_u32(C_remotion_render_color.Rgba.get_g(c10)), {6 : U32})
  +b10 = P.I32.shl(P.I32.from_u32(C_remotion_render_color.Rgba.get_b(c10)), {6 : U32})
  +dr_r = P.I32.shl(P.I32.sub(P.I32.from_u32(C_remotion_render_color.Rgba.get_r(c11)), P.I32.from_u32(C_remotion_render_color.Rgba.get_r(c10))), {3 : U32})
  +dg_r = P.I32.shl(P.I32.sub(P.I32.from_u32(C_remotion_render_color.Rgba.get_g(c11)), P.I32.from_u32(C_remotion_render_color.Rgba.get_g(c10))), {3 : U32})
  +db_r = P.I32.shl(P.I32.sub(P.I32.from_u32(C_remotion_render_color.Rgba.get_b(c11)), P.I32.from_u32(C_remotion_render_color.Rgba.get_b(c10))), {3 : U32})
  +rl = r00
  +gl = g00
  +bl = b00
  +rr = r10
  +gr = g10
  +br = b10
  +dy = {0 : U32}
  fill_block_8x8.while_34(U32.to_nat(65536), (U32.is_lt(dy, {8 : U32}) && U32.is_lt((by + dy : U32), C_remotion_render_canvas.Canvas.get_height(canvas))), dy, by, canvas, rl, gl, bl, rr, gr, br, w, bx, len, dr_l, dg_l, db_l, dr_r, dg_r, db_r)

def draw_mesh_bg.while_exit_40(+by: U32, +canvas: C_remotion_render_canvas.Canvas, +h: P.I64, +preset: U32, +ph: P.I64, +tint: C_remotion_render_color.Rgba, +intensity: U32, +w: P.I64) -> Unit:
  Unit{}

def draw_mesh_bg.if_41(cond: Bool, +by: U32, +canvas: C_remotion_render_canvas.Canvas) -> U32:
  match cond:
    case True{}:
      (by + {8 : U32} : U32)
    case False{}:
      (C_remotion_render_canvas.Canvas.get_height(canvas) - {1 : U32} : U32)

@unsafe def draw_mesh_bg.while_exit_43(+bx: U32, +canvas: C_remotion_render_canvas.Canvas, +w: P.I64, +v0: P.I64, +preset: U32, +ph: P.I64, +tint: C_remotion_render_color.Rgba, +intensity: U32, +v1: P.I64, +by: U32, +c00: C_remotion_render_color.Rgba, +c01: C_remotion_render_color.Rgba, +_fuel_39: Nat, +h: P.I64) -> Unit:
  +by = (by + {8 : U32} : U32)
  draw_mesh_bg.while_39(_fuel_39, U32.is_lt(by, C_remotion_render_canvas.Canvas.get_height(canvas)), by, canvas, h, preset, ph, tint, intensity, w)

def draw_mesh_bg.if_44(cond: Bool, +bx: U32, +canvas: C_remotion_render_canvas.Canvas) -> U32:
  match cond:
    case True{}:
      (bx + {8 : U32} : U32)
    case False{}:
      (C_remotion_render_canvas.Canvas.get_width(canvas) - {1 : U32} : U32)

def draw_mesh_bg.while_42(_fuel_42: Nat, _cond: Bool, +bx: U32, +canvas: C_remotion_render_canvas.Canvas, +w: P.I64, +v0: P.I64, +preset: U32, +ph: P.I64, +tint: C_remotion_render_color.Rgba, +intensity: U32, +v1: P.I64, +by: U32, +c00: C_remotion_render_color.Rgba, +c01: C_remotion_render_color.Rgba, +_fuel_39: Nat, +h: P.I64) -> Unit:
  match _fuel_42 _cond:
    case 0n _:
      draw_mesh_bg.while_exit_43(bx, canvas, w, v0, preset, ph, tint, intensity, v1, by, c00, c01, _fuel_39, h)
    case 1n+_ False{}:
      draw_mesh_bg.while_exit_43(bx, canvas, w, v0, preset, ph, tint, intensity, v1, by, c00, c01, _fuel_39, h)
    case 1n+_fuel_42 True{}:
      +bx1 = draw_mesh_bg.if_44(U32.is_lt((bx + {8 : U32} : U32), C_remotion_render_canvas.Canvas.get_width(canvas)), bx, canvas)
      +u1 = P.I64.div(P.I64.mul(P.I64.from_u32(bx1), {P.I64{0, 1024} : P.I64}), w)
      +c10 = eval_mesh_pixel(u1, v0, preset, ph, tint, intensity)
      +c11 = eval_mesh_pixel(u1, v1, preset, ph, tint, intensity)
      _ = fill_block_8x8(canvas, bx, by, c00, c10, c01, c11)
      +c00 = c10
      +c01 = c11
      +bx = (bx + {8 : U32} : U32)
      draw_mesh_bg.while_42(_fuel_42, U32.is_lt(bx, C_remotion_render_canvas.Canvas.get_width(canvas)), bx, canvas, w, v0, preset, ph, tint, intensity, v1, by, c00, c01, _fuel_39, h)

@unsafe def draw_mesh_bg.while_39(_fuel_39: Nat, _cond: Bool, +by: U32, +canvas: C_remotion_render_canvas.Canvas, +h: P.I64, +preset: U32, +ph: P.I64, +tint: C_remotion_render_color.Rgba, +intensity: U32, +w: P.I64) -> Unit:
  match _fuel_39 _cond:
    case 0n _:
      draw_mesh_bg.while_exit_40(by, canvas, h, preset, ph, tint, intensity, w)
    case 1n+_ False{}:
      draw_mesh_bg.while_exit_40(by, canvas, h, preset, ph, tint, intensity, w)
    case 1n+_fuel_39 True{}:
      +v0 = P.I64.div(P.I64.mul(P.I64.from_u32(by), {P.I64{0, 1024} : P.I64}), h)
      +by1 = draw_mesh_bg.if_41(U32.is_lt((by + {8 : U32} : U32), C_remotion_render_canvas.Canvas.get_height(canvas)), by, canvas)
      +v1 = P.I64.div(P.I64.mul(P.I64.from_u32(by1), {P.I64{0, 1024} : P.I64}), h)
      +bx = {0 : U32}
      +c00 = eval_mesh_pixel({P.I64{0, 0} : P.I64}, v0, preset, ph, tint, intensity)
      +c01 = eval_mesh_pixel({P.I64{0, 0} : P.I64}, v1, preset, ph, tint, intensity)
      draw_mesh_bg.while_42(U32.to_nat(65536), U32.is_lt(bx, C_remotion_render_canvas.Canvas.get_width(canvas)), bx, canvas, w, v0, preset, ph, tint, intensity, v1, by, c00, c01, _fuel_39, h)

def draw_mesh_bg.if_38(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +local: U32, +preset: U32, +tint: C_remotion_render_color.Rgba, +intensity: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +w = P.I64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))
      +h = P.I64.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas))
      +ph = P.I64.mul(P.I64.from_u32(local), {P.I64{0, 820} : P.I64})
      +by = {0 : U32}
      draw_mesh_bg.while_39(U32.to_nat(65536), U32.is_lt(by, C_remotion_render_canvas.Canvas.get_height(canvas)), by, canvas, h, preset, ph, tint, intensity, w)

def draw_mesh_bg(+canvas: C_remotion_render_canvas.Canvas, +preset: U32, +local: U32, +tint: C_remotion_render_color.Rgba, +intensity: U32) -> Unit:
  draw_mesh_bg.if_38((U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), canvas, local, preset, tint, intensity)

def orb_palette_stops.if_48(cond: Bool) -> P.Tup4<C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba>:
  match cond:
    case True{}:
      P.Tup4{C_remotion_render_color.Rgba.rgb({96 : U32}, {36 : U32}, {182 : U32}), C_remotion_render_color.Rgba.rgb({226 : U32}, {124 : U32}, {248 : U32}), C_remotion_render_color.Rgba.rgb({252 : U32}, {236 : U32}, {252 : U32}), C_remotion_render_color.Rgba.rgb({168 : U32}, {86 : U32}, {238 : U32})}
    case False{}:
      P.Tup4{C_remotion_render_color.Rgba.rgb({78 : U32}, {182 : U32}, {255 : U32}), C_remotion_render_color.Rgba.rgb({255 : U32}, {96 : U32}, {242 : U32}), C_remotion_render_color.Rgba.rgb({206 : U32}, {250 : U32}, {255 : U32}), C_remotion_render_color.Rgba.rgb({138 : U32}, {152 : U32}, {255 : U32})}

def orb_palette_stops.if_47(cond: Bool, +palette: U32) -> P.Tup4<C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba>:
  match cond:
    case True{}:
      P.Tup4{C_remotion_render_color.Rgba.rgb({112 : U32}, {8 : U32}, {36 : U32}), C_remotion_render_color.Rgba.rgb({252 : U32}, {102 : U32}, {106 : U32}), C_remotion_render_color.Rgba.rgb({255 : U32}, {234 : U32}, {226 : U32}), C_remotion_render_color.Rgba.rgb({228 : U32}, {52 : U32}, {78 : U32})}
    case False{}:
      orb_palette_stops.if_48(U32.is_eq(palette, {3 : U32}))

def orb_palette_stops.if_46(cond: Bool, +palette: U32) -> P.Tup4<C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba>:
  match cond:
    case True{}:
      P.Tup4{C_remotion_render_color.Rgba.rgb({82 : U32}, {192 : U32}, {22 : U32}), C_remotion_render_color.Rgba.rgb({252 : U32}, {128 : U32}, {86 : U32}), C_remotion_render_color.Rgba.rgb({255 : U32}, {248 : U32}, {238 : U32}), C_remotion_render_color.Rgba.rgb({242 : U32}, {178 : U32}, {112 : U32})}
    case False{}:
      orb_palette_stops.if_47(U32.is_eq(palette, {2 : U32}), palette)

def orb_palette_stops.if_45(cond: Bool, +palette: U32) -> P.Tup4<C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba>:
  match cond:
    case True{}:
      P.Tup4{C_remotion_render_color.Rgba.rgb({10 : U32}, {42 : U32}, {198 : U32}), C_remotion_render_color.Rgba.rgb({68 : U32}, {186 : U32}, {255 : U32}), C_remotion_render_color.Rgba.rgb({242 : U32}, {252 : U32}, {255 : U32}), C_remotion_render_color.Rgba.rgb({16 : U32}, {108 : U32}, {252 : U32})}
    case False{}:
      orb_palette_stops.if_46(U32.is_eq(palette, {1 : U32}), palette)

def orb_palette_stops(+palette: U32) -> P.Tup4<C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba>:
  orb_palette_stops.if_45(U32.is_eq(palette, {0 : U32}), palette)

def eval_orb_pearl_soft(+ang: P.I64, +rn: P.I64) -> C_remotion_render_color.Rgba:
  +a = P.I64.mod(P.I64.add(P.I64.mod(ang, C_remotion_animate_trig.TURN_Q16()), C_remotion_animate_trig.TURN_Q16()), C_remotion_animate_trig.TURN_Q16())
  +w_pink = smoothstep_256({P.I64{0, 40} : P.I64}, {P.I64{0, 240} : P.I64}, P.I64.sar(P.I64.add(C_remotion_animate_trig.sin_q16(P.I64.sub(a, {P.I64{0, 14000} : P.I64})), C_remotion_animate_fixed.SCALE()), {9 : U32}))
  +w_aqua = smoothstep_256({P.I64{0, 60} : P.I64}, {P.I64{0, 245} : P.I64}, P.I64.sar(P.I64.add(C_remotion_animate_trig.cos_q16(P.I64.add(a, {P.I64{0, 2000} : P.I64})), C_remotion_animate_fixed.SCALE()), {9 : U32}))
  +w_satin = P.I64.sar(P.I64.add(C_remotion_animate_trig.sin_q16(P.I64.add(P.I64.mul(a, {P.I64{0, 3} : P.I64}), P.I64.mul(rn, {P.I64{0, 12} : P.I64}))), C_remotion_animate_fixed.SCALE()), {9 : U32})
  +w_pleat = P.I64.sar(P.I64.add(C_remotion_animate_trig.cos_q16(P.I64.sub(P.I64.mul(a, {P.I64{0, 5} : P.I64}), P.I64.mul(rn, {P.I64{0, 18} : P.I64}))), C_remotion_animate_fixed.SCALE()), {9 : U32})
  +base = C_remotion_render_color.Rgba.rgb({76 : U32}, {168 : U32}, {255 : U32})
  +c1 = lerp_rgb(base, C_remotion_render_color.Rgba.rgb({255 : U32}, {88 : U32}, {242 : U32}), P.I64.sar(P.I64.mul(w_pink, {P.I64{0, 228} : P.I64}), {8 : U32}))
  +c2 = lerp_rgb(c1, C_remotion_render_color.Rgba.rgb({186 : U32}, {248 : U32}, {255 : U32}), P.I64.sar(P.I64.mul(w_aqua, {P.I64{0, 220} : P.I64}), {8 : U32}))
  +hl = P.I64.add(P.I64.mul(P.I64.sar(P.I64.mul(w_satin, w_satin), {8 : U32}), {P.I64{0, 90} : P.I64}), P.I64.mul(w_pleat, {P.I64{0, 45} : P.I64}))
  +c3 = lerp_rgb(c2, C_remotion_render_color.Rgba.rgb({248 : U32}, {250 : U32}, {255 : U32}), C_remotion_animate_fixed.clamp_i64(P.I64.sar(hl, {8 : U32}), {P.I64{0, 0} : P.I64}, {P.I64{0, 150} : P.I64}))
  +veil = smoothstep_256({P.I64{0, 188} : P.I64}, {P.I64{0, 256} : P.I64}, rn)
  lerp_rgb(c3, C_remotion_render_color.Rgba.rgb({240 : U32}, {242 : U32}, {252 : U32}), P.I64.sar(P.I64.mul(veil, {P.I64{0, 165} : P.I64}), {8 : U32}))

def eval_orb_core_color.unpack_50(tup: P.Tup4<C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba, C_remotion_render_color.Rgba>, +ang: P.I64, +rn: P.I64) -> C_remotion_render_color.Rgba:
  match tup:
    case P.Tup4{+c0, +c1, +c2, +c3}:
      +a = P.I64.add(ang, P.I64.mul(rn, {P.I64{0, 9} : P.I64}))
      +w1 = P.I64.sar(P.I64.add(C_remotion_animate_trig.sin_q16(P.I64.add(P.I64.mul(a, {P.I64{0, 2} : P.I64}), {P.I64{0, 6000} : P.I64})), C_remotion_animate_fixed.SCALE()), {9 : U32})
      +w2 = P.I64.sar(P.I64.add(C_remotion_animate_trig.cos_q16(P.I64.sub(P.I64.mul(a, {P.I64{0, 3} : P.I64}), {P.I64{0, 9000} : P.I64})), C_remotion_animate_fixed.SCALE()), {9 : U32})
      +ridge = P.I64.sar(P.I64.add(C_remotion_animate_trig.sin_q16(P.I64.add(P.I64.mul(a, {P.I64{0, 5} : P.I64}), {P.I64{0, 3000} : P.I64})), C_remotion_animate_fixed.SCALE()), {9 : U32})
      +sharp = P.I64.sar(P.I64.mul(ridge, ridge), {8 : U32})
      +valley = P.I64.sar(P.I64.add(C_remotion_animate_trig.cos_q16(P.I64.sub(P.I64.mul(a, {P.I64{0, 7} : P.I64}), {P.I64{0, 5000} : P.I64})), C_remotion_animate_fixed.SCALE()), {9 : U32})
      +base_ab = lerp_rgb(c0, c1, w1)
      +base_cd = lerp_rgb(base_ab, c3, P.I64.sar(P.I64.mul(w2, {P.I64{0, 145} : P.I64}), {8 : U32}))
      +notch = smoothstep_256({P.I64{0, 175} : P.I64}, {P.I64{0, 245} : P.I64}, valley)
      +shadowed = lerp_rgb(base_cd, C_remotion_render_color.Rgba.rgb((C_remotion_render_color.Rgba.get_r(c0) / {2 : U32} : U32), (C_remotion_render_color.Rgba.get_g(c0) / {2 : U32} : U32), (C_remotion_render_color.Rgba.get_b(c0) / {2 : U32} : U32)), P.I64.sar(P.I64.mul(notch, {P.I64{0, 115} : P.I64}), {8 : U32}))
      +spec = C_remotion_animate_fixed.clamp_i64(P.I64.add(P.I64.sar(P.I64.mul(sharp, {P.I64{0, 215} : P.I64}), {8 : U32}), P.I64.sar(P.I64.mul(w2, {P.I64{0, 48} : P.I64}), {8 : U32})), {P.I64{0, 0} : P.I64}, {P.I64{0, 240} : P.I64})
      +col = lerp_rgb(shadowed, c2, spec)
      +rim = smoothstep_256({P.I64{0, 216} : P.I64}, {P.I64{0, 248} : P.I64}, rn)
      +col = lerp_rgb(col, C_remotion_render_color.Rgba.rgb({255 : U32}, {253 : U32}, {255 : U32}), P.I64.sar(P.I64.mul(rim, {P.I64{0, 195} : P.I64}), {8 : U32}))
      col

def eval_orb_core_color.if_49(cond: Bool, +ang: P.I64, +rn: P.I64, +palette: U32) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      eval_orb_pearl_soft(ang, rn)
    case False{}:
      eval_orb_core_color.unpack_50(orb_palette_stops(palette), ang, rn)

def eval_orb_core_color(+ang: P.I64, +rn: P.I64, +palette: U32, +soft_edge: U32) -> C_remotion_render_color.Rgba:
  eval_orb_core_color.if_49(U32.is_ne(soft_edge, {0 : U32}), ang, rn, palette)

def orb_glow_tint.if_54(cond: Bool) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({192 : U32}, {112 : U32}, {248 : U32})
    case False{}:
      C_remotion_render_color.Rgba.rgb({218 : U32}, {224 : U32}, {248 : U32})

def orb_glow_tint.if_53(cond: Bool, +palette: U32) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({232 : U32}, {68 : U32}, {92 : U32})
    case False{}:
      orb_glow_tint.if_54(U32.is_eq(palette, {3 : U32}))

def orb_glow_tint.if_52(cond: Bool, +palette: U32) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({176 : U32}, {206 : U32}, {92 : U32})
    case False{}:
      orb_glow_tint.if_53(U32.is_eq(palette, {2 : U32}), palette)

def orb_glow_tint.if_51(cond: Bool, +palette: U32) -> C_remotion_render_color.Rgba:
  match cond:
    case True{}:
      C_remotion_render_color.Rgba.rgb({48 : U32}, {162 : U32}, {255 : U32})
    case False{}:
      orb_glow_tint.if_52(U32.is_eq(palette, {1 : U32}), palette)

def orb_glow_tint(+palette: U32) -> C_remotion_render_color.Rgba:
  orb_glow_tint.if_51(U32.is_eq(palette, {0 : U32}), palette)

def clamp_box.if_56(cond: Bool, +lim: P.I64, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I64.to_i32(lim)
    case False{}:
      P.I64.to_i32(v)

def clamp_box.if_55(cond: Bool, +v: P.I64, +lim: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      clamp_box.if_56(P.I64.is_gt(v, lim), lim, v)

def clamp_box(+v: P.I64, +limit: U32) -> P.I32:
  +lim = P.I64.from_u32(limit)
  clamp_box.if_55(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v, lim)

def write_orb_px.if_58(cond: Bool, +dr: U32, +col: C_remotion_render_color.Rgba) -> U32:
  match cond:
    case True{}:
      ({255 : U32} - U32.shrn((({255 : U32} - dr : U32) * ({255 : U32} - C_remotion_render_color.Rgba.get_r(col) : U32) : U32), U32.to_nat({8 : U32})) : U32)
    case False{}:
      C_remotion_render_color.Rgba.get_r(col)

def write_orb_px.if_59(cond: Bool, +dg: U32, +col: C_remotion_render_color.Rgba) -> U32:
  match cond:
    case True{}:
      ({255 : U32} - U32.shrn((({255 : U32} - dg : U32) * ({255 : U32} - C_remotion_render_color.Rgba.get_g(col) : U32) : U32), U32.to_nat({8 : U32})) : U32)
    case False{}:
      C_remotion_render_color.Rgba.get_g(col)

def write_orb_px.if_60(cond: Bool, +db: U32, +col: C_remotion_render_color.Rgba) -> U32:
  match cond:
    case True{}:
      ({255 : U32} - U32.shrn((({255 : U32} - db : U32) * ({255 : U32} - C_remotion_render_color.Rgba.get_b(col) : U32) : U32), U32.to_nat({8 : U32})) : U32)
    case False{}:
      C_remotion_render_color.Rgba.get_b(col)

def write_orb_px.if_61(cond: Bool, +pixels: List<&2, U32>, +idx: P.U64, +sr: U32, +sg: U32, +sb: U32, +a: U32, +dr: U32, +dg: U32, +db: U32) -> Unit:
  match cond:
    case True{}:
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), sr)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), sg)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), sb)
      Unit{}
    case False{}:
      +inv = ({255 : U32} - a : U32)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), U32.shrn((((dr * inv : U32) + (sr * a : U32) : U32) + {127 : U32} : U32), U32.to_nat({8 : U32})))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), U32.shrn((((dg * inv : U32) + (sg * a : U32) : U32) + {127 : U32} : U32), U32.to_nat({8 : U32})))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), U32.shrn((((db * inv : U32) + (sb * a : U32) : U32) + {127 : U32} : U32), U32.to_nat({8 : U32})))
      Unit{}

def write_orb_px.if_57(cond: Bool, +pixels: List<&2, U32>, +idx: P.U64, +screen_mode: Bool, +col: C_remotion_render_color.Rgba, +a: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +dr = P.List.get_u32(pixels, P.U64.to_u32(idx))
      +dg = P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64})))
      +db = P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64})))
      +sr = write_orb_px.if_58(screen_mode, dr, col)
      +sg = write_orb_px.if_59(screen_mode, dg, col)
      +sb = write_orb_px.if_60(screen_mode, db, col)
      write_orb_px.if_61(U32.is_ge(a, {255 : U32}), pixels, idx, sr, sg, sb, a, dr, dg, db)

def write_orb_px(+pixels: List<&2, U32>, +idx: P.U64, +col: C_remotion_render_color.Rgba, +a: U32, +screen_mode: Bool) -> Unit:
  write_orb_px.if_57((P.U64.is_ge(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, pixels))) || U32.is_eq(a, {0 : U32})), pixels, idx, screen_mode, col, a)

def draw_orb_pixel.if_62(cond: Bool) -> U32:
  match cond:
    case True{}:
      {290 : U32}
    case False{}:
      {365 : U32}

def draw_orb_pixel.if_65(cond: Bool, +rn: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub({P.I64{0, 256} : P.I64}, smoothstep_256({P.I64{0, 212} : P.I64}, {P.I64{0, 262} : P.I64}, rn))
    case False{}:
      P.I64.sub({P.I64{0, 256} : P.I64}, smoothstep_256({P.I64{0, 248} : P.I64}, {P.I64{0, 258} : P.I64}, rn))

def draw_orb_pixel.if_66(cond: Bool, +outer_lim: U32, +rn: P.I64, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +palette: U32) -> Unit:
  match cond:
    case True{}:
      +inv = (outer_lim - P.I64.to_u32(rn) : U32)
      +norm = ((inv * {256 : U32} : U32) / (outer_lim - {218 : U32} : U32) : U32)
      +fall = U32.shrn((norm * norm : U32), U32.to_nat({8 : U32}))
      +ga = P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(P.I64.sar(P.I64.mul(P.I64.from_u32(alpha), P.I64.from_u32(fall)), {8 : U32}), {P.I64{0, 96} : P.I64}), {P.I64{0, 256} : P.I64}), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))
      write_orb_px(C_remotion_render_canvas.Canvas.get_pixels(canvas), idx, orb_glow_tint(palette), ga, {True{} : Bool})
    case False{}:
      Unit{}

def draw_orb_pixel.if_67(cond: Bool, +outer_lim: U32, +rn: P.I64, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +palette: U32) -> Unit:
  match cond:
    case True{}:
      +inv = (outer_lim - P.I64.to_u32(rn) : U32)
      +norm = ((inv * {256 : U32} : U32) / (outer_lim - {218 : U32} : U32) : U32)
      +fall = U32.shrn((norm * norm : U32), U32.to_nat({8 : U32}))
      +ga = P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(P.I64.sar(P.I64.mul(P.I64.from_u32(alpha), P.I64.from_u32(fall)), {8 : U32}), {P.I64{0, 96} : P.I64}), {P.I64{0, 256} : P.I64}), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))
      write_orb_px(C_remotion_render_canvas.Canvas.get_pixels(canvas), idx, orb_glow_tint(palette), ga, {True{} : Bool})
    case False{}:
      Unit{}

def draw_orb_pixel.if_64(cond: Bool, +dy: P.I64, +dx: P.I64, +rot_q16: P.I64, +rn: P.I64, +palette: U32, +soft_edge: U32, +alpha: U32, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +outer_lim: U32) -> Unit:
  match cond:
    case True{}:
      +ang = P.I64.add(atan2_q16(dy, dx), rot_q16)
      +col = eval_orb_core_color(ang, C_remotion_animate_fixed.clamp_i64(rn, {P.I64{0, 0} : P.I64}, {P.I64{0, 256} : P.I64}), palette, soft_edge)
      +edge_a = draw_orb_pixel.if_65(U32.is_ne(soft_edge, {0 : U32}), rn)
      +fa = P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(P.I64.sar(P.I64.mul(P.I64.from_u32(alpha), edge_a), {8 : U32}), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))
      _ = write_orb_px(C_remotion_render_canvas.Canvas.get_pixels(canvas), idx, col, fa, {False{} : Bool})
      draw_orb_pixel.if_66((U32.is_eq(soft_edge, {0 : U32}) && P.I64.is_gt(rn, {P.I64{0, 218} : P.I64})), outer_lim, rn, alpha, canvas, idx, palette)
    case False{}:
      draw_orb_pixel.if_67((U32.is_eq(soft_edge, {0 : U32}) && P.I64.is_gt(rn, {P.I64{0, 218} : P.I64})), outer_lim, rn, alpha, canvas, idx, palette)

def draw_orb_pixel.if_63(cond: Bool, +py: P.I32, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +rn: P.I64, +dy: P.I64, +dx: P.I64, +rot_q16: P.I64, +palette: U32, +soft_edge: U32, +alpha: U32, +outer_lim: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(P.I64.from_i32(py)), P.U64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))), P.I64.to_u64(P.I64.from_i32(px))), {P.U64{0, 3} : P.U64})
      draw_orb_pixel.if_64(P.I64.is_le(rn, {P.I64{0, 262} : P.I64}), dy, dx, rot_q16, rn, palette, soft_edge, alpha, canvas, idx, outer_lim)

def draw_orb_pixel(+canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +dx: P.I64, +dy: P.I64, +rn: P.I64, +rot_q16: P.I64, +palette: U32, +alpha: U32, +soft_edge: U32) -> Unit:
  +outer_lim = draw_orb_pixel.if_62(U32.is_ne(soft_edge, {0 : U32}))
  draw_orb_pixel.if_63(P.I64.is_ge(rn, P.I64.from_u32(outer_lim)), py, canvas, px, rn, dy, dx, rot_q16, palette, soft_edge, alpha, outer_lim)

def draw_pinwheel_orb.if_69(cond: Bool, +r64: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(P.I64.div(P.I64.mul(r64, {P.I64{0, 116} : P.I64}), {P.I64{0, 100} : P.I64}), {P.I64{0, 2} : P.I64})
    case False{}:
      P.I64.add(P.I64.div(P.I64.mul(r64, {P.I64{0, 144} : P.I64}), {P.I64{0, 100} : P.I64}), {P.I64{0, 2} : P.I64})

def draw_pinwheel_orb.while_exit_71(+py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +outer_r2: P.U64, +r64: P.I64, +canvas: C_remotion_render_canvas.Canvas, +rot_q16: P.I64, +palette: U32, +alpha: U32, +soft_edge: U32) -> Unit:
  Unit{}

@unsafe def draw_pinwheel_orb.while_exit_73(+px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.U64, +outer_r2: P.U64, +r64: P.I64, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32, +dy: P.I64, +rot_q16: P.I64, +palette: U32, +alpha: U32, +soft_edge: U32, +y1: P.I32, +_fuel_70: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  +py = P.I32.add(py, P.I32.from_u32(1))
  draw_pinwheel_orb.while_70(_fuel_70, P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, outer_r2, r64, canvas, rot_q16, palette, alpha, soft_edge)

@unsafe def draw_pinwheel_orb.if_74(cond: Bool, +d2: P.U64, +r64: P.I64, +canvas: C_remotion_render_canvas.Canvas, +px: P.I32, +py: P.I32, +dx: P.I64, +dy: P.I64, +rot_q16: P.I64, +palette: U32, +alpha: U32, +soft_edge: U32, +x1: P.I32, +_fuel_72: Nat, +cx: P.I32, +dy2: P.U64, +outer_r2: P.U64, +y1: P.I32, +_fuel_70: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match cond:
    case True{}:
      +dist = P.I64.from_u64(isqrt_u64(P.U64.shl(d2, {16 : U32})))
      +rn = P.I64.div(dist, r64)
      _ = draw_orb_pixel(canvas, px, py, dx, dy, rn, rot_q16, palette, alpha, soft_edge)
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_pinwheel_orb.while_72(_fuel_72, P.I32.is_lt(px, x1), px, x1, cx, dy2, outer_r2, r64, canvas, py, dy, rot_q16, palette, alpha, soft_edge, y1, _fuel_70, cy, x0)
    case False{}:
      +px = P.I32.add(px, P.I32.from_u32(1))
      draw_pinwheel_orb.while_72(_fuel_72, P.I32.is_lt(px, x1), px, x1, cx, dy2, outer_r2, r64, canvas, py, dy, rot_q16, palette, alpha, soft_edge, y1, _fuel_70, cy, x0)

@unsafe def draw_pinwheel_orb.while_72(_fuel_72: Nat, _cond: Bool, +px: P.I32, +x1: P.I32, +cx: P.I32, +dy2: P.U64, +outer_r2: P.U64, +r64: P.I64, +canvas: C_remotion_render_canvas.Canvas, +py: P.I32, +dy: P.I64, +rot_q16: P.I64, +palette: U32, +alpha: U32, +soft_edge: U32, +y1: P.I32, +_fuel_70: Nat, +cy: P.I32, +x0: P.I32) -> Unit:
  match _fuel_72 _cond:
    case 0n _:
      draw_pinwheel_orb.while_exit_73(px, x1, cx, dy2, outer_r2, r64, canvas, py, dy, rot_q16, palette, alpha, soft_edge, y1, _fuel_70, cy, x0)
    case 1n+_ False{}:
      draw_pinwheel_orb.while_exit_73(px, x1, cx, dy2, outer_r2, r64, canvas, py, dy, rot_q16, palette, alpha, soft_edge, y1, _fuel_70, cy, x0)
    case 1n+_fuel_72 True{}:
      +dx = P.I64.from_i32(P.I32.sub(px, cx))
      +d2 = P.U64.add(P.I64.to_u64(P.I64.mul(dx, dx)), dy2)
      draw_pinwheel_orb.if_74(P.U64.is_le(d2, outer_r2), d2, r64, canvas, px, py, dx, dy, rot_q16, palette, alpha, soft_edge, x1, _fuel_72, cx, dy2, outer_r2, y1, _fuel_70, cy, x0)

@unsafe def draw_pinwheel_orb.while_70(_fuel_70: Nat, _cond: Bool, +py: P.I32, +y1: P.I32, +cy: P.I32, +x0: P.I32, +x1: P.I32, +cx: P.I32, +outer_r2: P.U64, +r64: P.I64, +canvas: C_remotion_render_canvas.Canvas, +rot_q16: P.I64, +palette: U32, +alpha: U32, +soft_edge: U32) -> Unit:
  match _fuel_70 _cond:
    case 0n _:
      draw_pinwheel_orb.while_exit_71(py, y1, cy, x0, x1, cx, outer_r2, r64, canvas, rot_q16, palette, alpha, soft_edge)
    case 1n+_ False{}:
      draw_pinwheel_orb.while_exit_71(py, y1, cy, x0, x1, cx, outer_r2, r64, canvas, rot_q16, palette, alpha, soft_edge)
    case 1n+_fuel_70 True{}:
      +dy = P.I64.from_i32(P.I32.sub(py, cy))
      +dy2 = P.I64.to_u64(P.I64.mul(dy, dy))
      +px = x0
      draw_pinwheel_orb.while_72(U32.to_nat(65536), P.I32.is_lt(px, x1), px, x1, cx, dy2, outer_r2, r64, canvas, py, dy, rot_q16, palette, alpha, soft_edge, y1, _fuel_70, cy, x0)

def draw_pinwheel_orb.if_68(cond: Bool, +radius: P.I32, +soft_edge: U32, +cx: P.I32, +canvas: C_remotion_render_canvas.Canvas, +cy: P.I32, +rot_q16: P.I64, +palette: U32, +alpha: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +r64 = P.I64.from_i32(radius)
      +outer_r = draw_pinwheel_orb.if_69(U32.is_ne(soft_edge, {0 : U32}), r64)
      +outer_r2 = P.U64.mul(P.I64.to_u64(outer_r), P.I64.to_u64(outer_r))
      +x0 = clamp_box(P.I64.sub(P.I64.from_i32(cx), outer_r), C_remotion_render_canvas.Canvas.get_width(canvas))
      +x1 = clamp_box(P.I64.add(P.I64.add(P.I64.from_i32(cx), outer_r), {P.I64{0, 1} : P.I64}), C_remotion_render_canvas.Canvas.get_width(canvas))
      +y0 = clamp_box(P.I64.sub(P.I64.from_i32(cy), outer_r), C_remotion_render_canvas.Canvas.get_height(canvas))
      +y1 = clamp_box(P.I64.add(P.I64.add(P.I64.from_i32(cy), outer_r), {P.I64{0, 1} : P.I64}), C_remotion_render_canvas.Canvas.get_height(canvas))
      +py = y0
      draw_pinwheel_orb.while_70(U32.to_nat(65536), P.I32.is_lt(py, y1), py, y1, cy, x0, x1, cx, outer_r2, r64, canvas, rot_q16, palette, alpha, soft_edge)

def draw_pinwheel_orb(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +radius: P.I32, +rot_q16: P.I64, +palette: U32, +alpha: U32, +soft_edge: U32) -> Unit:
  draw_pinwheel_orb.if_68((P.I32.is_le(radius, P.I32.from_u32(2)) || U32.is_eq(alpha, {0 : U32})), radius, soft_edge, cx, canvas, cy, rot_q16, palette, alpha)

def blend_pixel_additive_fast.if_77(cond: Bool, +col: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64) -> Unit:
  match cond:
    case True{}:
      +a = C_remotion_render_color.Rgba.get_a(col)
      +r = (P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(idx)) + U32.shrn((C_remotion_render_color.Rgba.get_r(col) * a : U32), U32.to_nat({8 : U32})) : U32)
      +g = (P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))) + U32.shrn((C_remotion_render_color.Rgba.get_g(col) * a : U32), U32.to_nat({8 : U32})) : U32)
      +b = (P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))) + U32.shrn((C_remotion_render_color.Rgba.get_b(col) * a : U32), U32.to_nat({8 : U32})) : U32)
      Unit{}
    case False{}:
      Unit{}

def blend_pixel_additive_fast.if_76(cond: Bool, +uy: U32, +canvas: C_remotion_render_canvas.Canvas, +ux: U32, +col: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32(uy), P.U64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))), P.U64.from_u32(ux)), {P.U64{0, 3} : P.U64})
      blend_pixel_additive_fast.if_77(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, C_remotion_render_canvas.Canvas.get_pixels(canvas)))), col, canvas, idx)

def blend_pixel_additive_fast.if_75(cond: Bool, +x: P.I32, +y: P.I32, +canvas: C_remotion_render_canvas.Canvas, +col: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +ux = P.I32.to_u32(x)
      +uy = P.I32.to_u32(y)
      blend_pixel_additive_fast.if_76((U32.is_ge(ux, C_remotion_render_canvas.Canvas.get_width(canvas)) || U32.is_ge(uy, C_remotion_render_canvas.Canvas.get_height(canvas))), uy, canvas, ux, col)

def blend_pixel_additive_fast(+canvas: C_remotion_render_canvas.Canvas, +x: P.I32, +y: P.I32, +col: C_remotion_render_color.Rgba) -> Unit:
  blend_pixel_additive_fast.if_75(((U32.is_eq(C_remotion_render_color.Rgba.get_a(col), {0 : U32}) || P.I32.is_lt(x, P.I32.from_u32(0))) || P.I32.is_lt(y, P.I32.from_u32(0))), x, y, canvas, col)

def blend_u8_linear(+dst: U32, +src: U32, +alpha: U32) -> U32:
  C_remotion_render_color.blend_u8(dst, src, alpha)
