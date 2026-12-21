import Base
import ../../rt/prim.bend as P
import ./math3d.bend as M_math3d
import ./raster3d.bend as M_raster3d
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/shapes.bend as C_remotion_render_shapes

type MeshKind is Data:
  MeshKind.Cube{}
  MeshKind.Octahedron{}
  MeshKind.Pyramid{}
  MeshKind.Diamond{}
  MeshKind.GridFloor{}

def tri(+a: M_math3d.Vec3, +b: M_math3d.Vec3, +c: M_math3d.Vec3) -> M_raster3d.Tri3D:
  {M_raster3d.Tri3D{a, b, c} : M_raster3d.Tri3D}

def build_cube() -> List<&2, M_raster3d.Tri3D>:
  +s = {P.I64{0, 49152} : P.I64}
  +p000 = M_math3d.vec3(P.I64.neg(s), P.I64.neg(s), P.I64.neg(s))
  +p100 = M_math3d.vec3(s, P.I64.neg(s), P.I64.neg(s))
  +p110 = M_math3d.vec3(s, s, P.I64.neg(s))
  +p010 = M_math3d.vec3(P.I64.neg(s), s, P.I64.neg(s))
  +p001 = M_math3d.vec3(P.I64.neg(s), P.I64.neg(s), s)
  +p101 = M_math3d.vec3(s, P.I64.neg(s), s)
  +p111 = M_math3d.vec3(s, s, s)
  +p011 = M_math3d.vec3(P.I64.neg(s), s, s)
  {Con{tri(p001, p101, p111), Con{tri(p001, p111, p011), Con{tri(p100, p000, p010), Con{tri(p100, p010, p110), Con{tri(p101, p100, p110), Con{tri(p101, p110, p111), Con{tri(p000, p001, p011), Con{tri(p000, p011, p010), Con{tri(p011, p111, p110), Con{tri(p011, p110, p010), Con{tri(p000, p100, p101), Con{tri(p000, p101, p001), {Nil{} : List<&2, M_raster3d.Tri3D>}}}}}}}}}}}}} : List<&2, M_raster3d.Tri3D>}

def build_octahedron() -> List<&2, M_raster3d.Tri3D>:
  +s = C_remotion_animate_fixed.SCALE()
  +top = M_math3d.vec3({P.I64{0, 0} : P.I64}, s, {P.I64{0, 0} : P.I64})
  +bot = M_math3d.vec3({P.I64{0, 0} : P.I64}, P.I64.neg(s), {P.I64{0, 0} : P.I64})
  +xp = M_math3d.vec3(s, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64})
  +xm = M_math3d.vec3(P.I64.neg(s), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64})
  +zp = M_math3d.vec3({P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, s)
  +zm = M_math3d.vec3({P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, P.I64.neg(s))
  {Con{tri(zp, xp, top), Con{tri(xp, zm, top), Con{tri(zm, xm, top), Con{tri(xm, zp, top), Con{tri(xp, zp, bot), Con{tri(zm, xp, bot), Con{tri(xm, zm, bot), Con{tri(zp, xm, bot), {Nil{} : List<&2, M_raster3d.Tri3D>}}}}}}}}} : List<&2, M_raster3d.Tri3D>}

def build_pyramid() -> List<&2, M_raster3d.Tri3D>:
  +h = C_remotion_animate_fixed.SCALE()
  +b = {P.I64{0, 45875} : P.I64}
  +r = {P.I64{0, 55705} : P.I64}
  +apex = M_math3d.vec3({P.I64{0, 0} : P.I64}, h, {P.I64{0, 0} : P.I64})
  +fl = M_math3d.vec3(P.I64.neg(r), P.I64.neg(b), r)
  +fr = M_math3d.vec3(r, P.I64.neg(b), r)
  +br = M_math3d.vec3(r, P.I64.neg(b), P.I64.neg(r))
  +bl = M_math3d.vec3(P.I64.neg(r), P.I64.neg(b), P.I64.neg(r))
  {Con{tri(fl, fr, apex), Con{tri(fr, br, apex), Con{tri(br, bl, apex), Con{tri(bl, fl, apex), Con{tri(bl, br, fr), Con{tri(bl, fr, fl), {Nil{} : List<&2, M_raster3d.Tri3D>}}}}}}} : List<&2, M_raster3d.Tri3D>}

def build_diamond.while_exit_4(+i: P.U64, +out: List<&2, M_raster3d.Tri3D>, +ring: List<&2, M_math3d.Vec3>, +top: M_math3d.Vec3, +bot: M_math3d.Vec3) -> List<&2, M_raster3d.Tri3D>:
  out

def build_diamond.if_5(cond: Bool, +i: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(i, {P.U64{0, 1} : P.U64})
    case False{}:
      {P.U64{0, 0} : P.U64}

def build_diamond.while_3(_fuel_3: Nat, _cond: Bool, +i: P.U64, +out: List<&2, M_raster3d.Tri3D>, +ring: List<&2, M_math3d.Vec3>, +top: M_math3d.Vec3, +bot: M_math3d.Vec3) -> List<&2, M_raster3d.Tri3D>:
  match _fuel_3 _cond:
    case 0n _:
      build_diamond.while_exit_4(i, out, ring, top, bot)
    case 1n+_ False{}:
      build_diamond.while_exit_4(i, out, ring, top, bot)
    case 1n+_fuel_3 True{}:
      +next = build_diamond.if_5(P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), {P.U64{0, 8} : P.U64}), i)
      +out = P.List.set_at(M_raster3d.Tri3D, out, U32.to_nat(P.U64.to_u32(i)), tri(P.List.get_or(M_math3d.Vec3, ring, U32.to_nat(P.U64.to_u32(i)), {M_math3d.Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_math3d.Vec3}), P.List.get_or(M_math3d.Vec3, ring, U32.to_nat(P.U64.to_u32(next)), {M_math3d.Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_math3d.Vec3}), top))
      +out = P.List.set_at(M_raster3d.Tri3D, out, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 8} : P.U64}))), tri(P.List.get_or(M_math3d.Vec3, ring, U32.to_nat(P.U64.to_u32(next)), {M_math3d.Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_math3d.Vec3}), P.List.get_or(M_math3d.Vec3, ring, U32.to_nat(P.U64.to_u32(i)), {M_math3d.Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_math3d.Vec3}), bot))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      build_diamond.while_3(_fuel_3, P.U64.is_lt(i, {P.U64{0, 8} : P.U64}), i, out, ring, top, bot)

def build_diamond.while_exit_2(+k: P.U64, +ring: List<&2, M_math3d.Vec3>, +r: P.I64, +top: M_math3d.Vec3, +bot: M_math3d.Vec3) -> List<&2, M_raster3d.Tri3D>:
  +zero_t = tri(top, top, top)
  +out = P.List.repeat(M_raster3d.Tri3D, {16 : U32}, zero_t)
  +i = {P.U64{0, 0} : P.U64}
  build_diamond.while_3(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 8} : P.U64}), i, out, ring, top, bot)

def build_diamond.while_1(_fuel_1: Nat, _cond: Bool, +k: P.U64, +ring: List<&2, M_math3d.Vec3>, +r: P.I64, +top: M_math3d.Vec3, +bot: M_math3d.Vec3) -> List<&2, M_raster3d.Tri3D>:
  match _fuel_1 _cond:
    case 0n _:
      build_diamond.while_exit_2(k, ring, r, top, bot)
    case 1n+_ False{}:
      build_diamond.while_exit_2(k, ring, r, top, bot)
    case 1n+_fuel_1 True{}:
      +ang = P.I64.div(P.I64.mul(P.I64.from_u64(k), C_remotion_animate_trig.TURN_Q16()), {P.I64{0, 8} : P.I64})
      +ring = P.List.set_at(M_math3d.Vec3, ring, U32.to_nat(P.U64.to_u32(k)), M_math3d.vec3(P.I64.div(P.I64.mul(r, C_remotion_animate_trig.sin_q16(ang)), C_remotion_animate_fixed.SCALE()), {P.I64{0, 0} : P.I64}, P.I64.div(P.I64.mul(r, C_remotion_animate_trig.cos_q16(ang)), C_remotion_animate_fixed.SCALE())))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      build_diamond.while_1(_fuel_1, P.U64.is_lt(k, {P.U64{0, 8} : P.U64}), k, ring, r, top, bot)

def build_diamond() -> List<&2, M_raster3d.Tri3D>:
  +r = {P.I64{0, 55705} : P.I64}
  +h = {P.I64{0, 72089} : P.I64}
  +top = M_math3d.vec3({P.I64{0, 0} : P.I64}, h, {P.I64{0, 0} : P.I64})
  +bot = M_math3d.vec3({P.I64{0, 0} : P.I64}, P.I64.neg(h), {P.I64{0, 0} : P.I64})
  +ring = P.List.repeat(M_math3d.Vec3, {8 : U32}, M_math3d.vec3({P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}))
  +k = {P.U64{0, 0} : P.U64}
  build_diamond.while_1(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 8} : P.U64}), k, ring, r, top, bot)

def grid_fade_alpha.if_6(cond: Bool, +base_a: U32, +num: P.I64, +den: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +scaled = P.I64.div(P.I64.mul(P.I64.from_u32(base_a), num), den)
      P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(scaled, {P.I64{0, 18} : P.I64}, P.I64.from_u32(base_a)))

def grid_fade_alpha(+base_a: U32, +num: P.I64, +den: P.I64) -> U32:
  grid_fade_alpha.if_6((P.I64.is_le(den, {P.I64{0, 0} : P.I64}) || U32.is_eq(base_a, {0 : U32})), base_a, num, den)

def draw_grid_horiz.while_exit_8(+i: P.I64, +frac: P.I64, +color: C_remotion_render_color.Rgba, +z_far: P.I64, +half_w: P.I64, +floor_y: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def draw_grid_horiz.unpack_12(tup: P.Tup2<P.I32, P.I32>, +canvas: C_remotion_render_canvas.Canvas, +x0: P.I32, +y0: P.I32, +color: C_remotion_render_color.Rgba, +a: U32, +i: P.I64, +_fuel_7: Nat, +frac: P.I64, +z_far: P.I64, +half_w: P.I64, +floor_y: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64) -> Unit:
  match tup:
    case P.Tup2{+x1, +y1}:
      _ = C_remotion_render_shapes.draw_line(canvas, x0, y0, x1, y1, P.I32.from_u32(1), C_remotion_render_color.Rgba.with_alpha(color, a))
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      draw_grid_horiz.while_7(_fuel_7, P.I64.is_lt(i, {P.I64{0, 13} : P.I64}), i, frac, color, z_far, half_w, floor_y, cx, cy, focal, canvas)

@unsafe def draw_grid_horiz.match_11(+scrut: Maybe<&2, P.Tup2<P.I32, P.I32>>, +canvas: C_remotion_render_canvas.Canvas, +x0: P.I32, +y0: P.I32, +color: C_remotion_render_color.Rgba, +a: U32, +i: P.I64, +_fuel_7: Nat, +frac: P.I64, +z_far: P.I64, +half_w: P.I64, +floor_y: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64) -> Unit:
  match scrut:
    case Some{+_ptup_11}:
      draw_grid_horiz.unpack_12(_ptup_11, canvas, x0, y0, color, a, i, _fuel_7, frac, z_far, half_w, floor_y, cx, cy, focal)
    case None{}:
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      draw_grid_horiz.while_7(_fuel_7, P.I64.is_lt(i, {P.I64{0, 13} : P.I64}), i, frac, color, z_far, half_w, floor_y, cx, cy, focal, canvas)

def draw_grid_horiz.unpack_10(tup: P.Tup2<P.I32, P.I32>, +p1: Maybe<&2, P.Tup2<P.I32, P.I32>>, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba, +a: U32, +i: P.I64, +_fuel_7: Nat, +frac: P.I64, +z_far: P.I64, +half_w: P.I64, +floor_y: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64) -> Unit:
  match tup:
    case P.Tup2{+x0, +y0}:
      draw_grid_horiz.match_11(p1, canvas, x0, y0, color, a, i, _fuel_7, frac, z_far, half_w, floor_y, cx, cy, focal)

@unsafe def draw_grid_horiz.match_9(+scrut: Maybe<&2, P.Tup2<P.I32, P.I32>>, +p1: Maybe<&2, P.Tup2<P.I32, P.I32>>, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba, +a: U32, +i: P.I64, +_fuel_7: Nat, +frac: P.I64, +z_far: P.I64, +half_w: P.I64, +floor_y: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64) -> Unit:
  match scrut:
    case Some{+_ptup_9}:
      draw_grid_horiz.unpack_10(_ptup_9, p1, canvas, color, a, i, _fuel_7, frac, z_far, half_w, floor_y, cx, cy, focal)
    case None{}:
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      draw_grid_horiz.while_7(_fuel_7, P.I64.is_lt(i, {P.I64{0, 13} : P.I64}), i, frac, color, z_far, half_w, floor_y, cx, cy, focal, canvas)

@unsafe def draw_grid_horiz.while_7(_fuel_7: Nat, _cond: Bool, +i: P.I64, +frac: P.I64, +color: C_remotion_render_color.Rgba, +z_far: P.I64, +half_w: P.I64, +floor_y: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_7 _cond:
    case 0n _:
      draw_grid_horiz.while_exit_8(i, frac, color, z_far, half_w, floor_y, cx, cy, focal, canvas)
    case 1n+_ False{}:
      draw_grid_horiz.while_exit_8(i, frac, color, z_far, half_w, floor_y, cx, cy, focal, canvas)
    case 1n+_fuel_7 True{}:
      +z = P.I64.add(P.I64.sub(P.I64.mul(P.I64.add(i, {P.I64{0, 1} : P.I64}), C_remotion_animate_fixed.SCALE()), frac), {P.I64{0, 16384} : P.I64})
      +a = grid_fade_alpha(C_remotion_render_color.Rgba.get_a(color), P.I64.sub(z_far, z), z_far)
      +p0 = M_math3d.project_point(M_math3d.vec3(P.I64.neg(half_w), floor_y, z), cx, cy, focal, {P.I64{0, 0} : P.I64})
      +p1 = M_math3d.project_point(M_math3d.vec3(half_w, floor_y, z), cx, cy, focal, {P.I64{0, 0} : P.I64})
      draw_grid_horiz.match_9(p0, p1, canvas, color, a, i, _fuel_7, frac, z_far, half_w, floor_y, cx, cy, focal)

def draw_grid_horiz(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +focal: P.I64, +scroll_q16: P.I64, +color: C_remotion_render_color.Rgba) -> Unit:
  +floor_y = {P.I64{4294967295, 4294888653} : P.I64}
  +half_w = P.I64.mul({P.I64{0, 9} : P.I64}, C_remotion_animate_fixed.SCALE())
  +z_far = P.I64.mul({P.I64{0, 14} : P.I64}, C_remotion_animate_fixed.SCALE())
  +frac = P.I64.mod(P.I64.add(P.I64.mod(scroll_q16, C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE())
  +i = {P.I64{0, 0} : P.I64}
  draw_grid_horiz.while_7(U32.to_nat(65536), P.I64.is_lt(i, {P.I64{0, 13} : P.I64}), i, frac, color, z_far, half_w, floor_y, cx, cy, focal, canvas)

def draw_grid_radials.while_exit_14(+ix: P.I64, +color: C_remotion_render_color.Rgba, +floor_y: P.I64, +z_near: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64, +z_far: P.I64, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

def draw_grid_radials.if_15(cond: Bool, +ix: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(ix)
    case False{}:
      ix

@unsafe def draw_grid_radials.unpack_19(tup: P.Tup2<P.I32, P.I32>, +canvas: C_remotion_render_canvas.Canvas, +x0: P.I32, +y0: P.I32, +color: C_remotion_render_color.Rgba, +a: U32, +ix: P.I64, +_fuel_13: Nat, +floor_y: P.I64, +z_near: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64, +z_far: P.I64) -> Unit:
  match tup:
    case P.Tup2{+x1, +y1}:
      _ = C_remotion_render_shapes.draw_line(canvas, x0, y0, x1, y1, P.I32.from_u32(1), C_remotion_render_color.Rgba.with_alpha(color, a))
      +ix = P.I64.add(ix, {P.I64{0, 1} : P.I64})
      draw_grid_radials.while_13(_fuel_13, P.I64.is_le(ix, {P.I64{0, 9} : P.I64}), ix, color, floor_y, z_near, cx, cy, focal, z_far, canvas)

@unsafe def draw_grid_radials.match_18(+scrut: Maybe<&2, P.Tup2<P.I32, P.I32>>, +canvas: C_remotion_render_canvas.Canvas, +x0: P.I32, +y0: P.I32, +color: C_remotion_render_color.Rgba, +a: U32, +ix: P.I64, +_fuel_13: Nat, +floor_y: P.I64, +z_near: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64, +z_far: P.I64) -> Unit:
  match scrut:
    case Some{+_ptup_18}:
      draw_grid_radials.unpack_19(_ptup_18, canvas, x0, y0, color, a, ix, _fuel_13, floor_y, z_near, cx, cy, focal, z_far)
    case None{}:
      +ix = P.I64.add(ix, {P.I64{0, 1} : P.I64})
      draw_grid_radials.while_13(_fuel_13, P.I64.is_le(ix, {P.I64{0, 9} : P.I64}), ix, color, floor_y, z_near, cx, cy, focal, z_far, canvas)

def draw_grid_radials.unpack_17(tup: P.Tup2<P.I32, P.I32>, +p1: Maybe<&2, P.Tup2<P.I32, P.I32>>, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba, +a: U32, +ix: P.I64, +_fuel_13: Nat, +floor_y: P.I64, +z_near: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64, +z_far: P.I64) -> Unit:
  match tup:
    case P.Tup2{+x0, +y0}:
      draw_grid_radials.match_18(p1, canvas, x0, y0, color, a, ix, _fuel_13, floor_y, z_near, cx, cy, focal, z_far)

@unsafe def draw_grid_radials.match_16(+scrut: Maybe<&2, P.Tup2<P.I32, P.I32>>, +p1: Maybe<&2, P.Tup2<P.I32, P.I32>>, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba, +a: U32, +ix: P.I64, +_fuel_13: Nat, +floor_y: P.I64, +z_near: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64, +z_far: P.I64) -> Unit:
  match scrut:
    case Some{+_ptup_16}:
      draw_grid_radials.unpack_17(_ptup_16, p1, canvas, color, a, ix, _fuel_13, floor_y, z_near, cx, cy, focal, z_far)
    case None{}:
      +ix = P.I64.add(ix, {P.I64{0, 1} : P.I64})
      draw_grid_radials.while_13(_fuel_13, P.I64.is_le(ix, {P.I64{0, 9} : P.I64}), ix, color, floor_y, z_near, cx, cy, focal, z_far, canvas)

@unsafe def draw_grid_radials.while_13(_fuel_13: Nat, _cond: Bool, +ix: P.I64, +color: C_remotion_render_color.Rgba, +floor_y: P.I64, +z_near: P.I64, +cx: P.I32, +cy: P.I32, +focal: P.I64, +z_far: P.I64, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_13 _cond:
    case 0n _:
      draw_grid_radials.while_exit_14(ix, color, floor_y, z_near, cx, cy, focal, z_far, canvas)
    case 1n+_ False{}:
      draw_grid_radials.while_exit_14(ix, color, floor_y, z_near, cx, cy, focal, z_far, canvas)
    case 1n+_fuel_13 True{}:
      +x = P.I64.mul(ix, C_remotion_animate_fixed.SCALE())
      +dist = draw_grid_radials.if_15(P.I64.is_lt(ix, {P.I64{0, 0} : P.I64}), ix)
      +a = grid_fade_alpha(C_remotion_render_color.Rgba.get_a(color), P.I64.sub({P.I64{0, 12} : P.I64}, dist), {P.I64{0, 12} : P.I64})
      +p0 = M_math3d.project_point(M_math3d.vec3(x, floor_y, z_near), cx, cy, focal, {P.I64{0, 0} : P.I64})
      +p1 = M_math3d.project_point(M_math3d.vec3(x, floor_y, z_far), cx, cy, focal, {P.I64{0, 0} : P.I64})
      draw_grid_radials.match_16(p0, p1, canvas, color, a, ix, _fuel_13, floor_y, z_near, cx, cy, focal, z_far)

def draw_grid_radials(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +focal: P.I64, +color: C_remotion_render_color.Rgba) -> Unit:
  +floor_y = {P.I64{4294967295, 4294888653} : P.I64}
  +z_near = C_remotion_animate_fixed.SCALE()
  +z_far = P.I64.mul({P.I64{0, 14} : P.I64}, C_remotion_animate_fixed.SCALE())
  +ix = {P.I64{4294967295, 4294967287} : P.I64}
  draw_grid_radials.while_13(U32.to_nat(65536), P.I64.is_le(ix, {P.I64{0, 9} : P.I64}), ix, color, floor_y, z_near, cx, cy, focal, z_far, canvas)

def draw_grid_floor_3d.if_21(cond: Bool, +raw_focal: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 180} : P.I64}
    case False{}:
      raw_focal

def draw_grid_floor_3d.if_20(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba, +cy: P.I32, +cx: P.I32, +scroll_q16: P.I64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +raw_focal = P.I64.div(P.I64.mul(P.I64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas)), {P.I64{0, 3} : P.I64}), {P.I64{0, 8} : P.I64})
      +focal = draw_grid_floor_3d.if_21(P.I64.is_lt(raw_focal, {P.I64{0, 180} : P.I64}), raw_focal)
      +horizon_a = grid_fade_alpha(C_remotion_render_color.Rgba.get_a(color), {P.I64{0, 1} : P.I64}, {P.I64{0, 2} : P.I64})
      _ = C_remotion_render_shapes.draw_line(canvas, P.I32.from_u32(0), cy, P.I32.sub(P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas)), P.I32.from_u32(1)), cy, P.I32.from_u32(1), C_remotion_render_color.Rgba.with_alpha(color, horizon_a))
      _ = draw_grid_radials(canvas, cx, cy, focal, color)
      draw_grid_horiz(canvas, cx, cy, focal, scroll_q16, color)

def draw_grid_floor_3d(+canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +scroll_q16: P.I64, +color: C_remotion_render_color.Rgba) -> Unit:
  draw_grid_floor_3d.if_20(((U32.is_eq(C_remotion_render_color.Rgba.get_a(color), {0 : U32}) || U32.is_eq(C_remotion_render_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(C_remotion_render_canvas.Canvas.get_height(canvas), {0 : U32})), canvas, color, cy, cx, scroll_q16)

def draw_mesh_3d_scratch.match_23(+scrut: MeshKind, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +scale_q16: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +wire_color: C_remotion_render_color.Rgba, +proj_buf: List<&2, M_raster3d.ProjTri>) -> Bool:
  match scrut:
    case MeshKind.Cube{}:
      +tris = build_cube()
      M_raster3d.draw_mesh_tris_scratch(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color, proj_buf)
    case MeshKind.Octahedron{}:
      +tris = build_octahedron()
      M_raster3d.draw_mesh_tris_scratch(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color, proj_buf)
    case MeshKind.Pyramid{}:
      +tris = build_pyramid()
      M_raster3d.draw_mesh_tris_scratch(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color, proj_buf)
    case MeshKind.Diamond{}:
      +tris = build_diamond()
      M_raster3d.draw_mesh_tris_scratch(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color, proj_buf)
    case MeshKind.GridFloor{}:
      _ = draw_grid_floor_3d(canvas, cx, cy, P.I64.add(P.I64.add(rx, ry), rz), base_color)
      {True{} : Bool}

def draw_mesh_3d_scratch.if_22(cond: Bool, +scale_px: P.I32, +kind: MeshKind, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +wire_color: C_remotion_render_color.Rgba, +proj_buf: List<&2, M_raster3d.ProjTri>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +scale_q16 = P.I64.mul(P.I64.from_i32(scale_px), C_remotion_animate_fixed.SCALE())
      draw_mesh_3d_scratch.match_23(kind, canvas, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color, proj_buf)

def draw_mesh_3d_scratch(+canvas: C_remotion_render_canvas.Canvas, +kind: MeshKind, +cx: P.I32, +cy: P.I32, +scale_px: P.I32, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +wire_color: C_remotion_render_color.Rgba, +proj_buf: List<&2, M_raster3d.ProjTri>) -> Bool:
  draw_mesh_3d_scratch.if_22(P.I32.is_le(scale_px, P.I32.from_u32(0)), scale_px, kind, canvas, cx, cy, rx, ry, rz, base_color, wire_color, proj_buf)

def draw_mesh_3d.match_25(+scrut: MeshKind, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +scale_q16: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +wire_color: C_remotion_render_color.Rgba) -> Unit:
  match scrut:
    case MeshKind.Cube{}:
      +tris = build_cube()
      M_raster3d.draw_mesh_tris(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color)
    case MeshKind.Octahedron{}:
      +tris = build_octahedron()
      M_raster3d.draw_mesh_tris(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color)
    case MeshKind.Pyramid{}:
      +tris = build_pyramid()
      M_raster3d.draw_mesh_tris(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color)
    case MeshKind.Diamond{}:
      +tris = build_diamond()
      M_raster3d.draw_mesh_tris(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color)
    case MeshKind.GridFloor{}:
      draw_grid_floor_3d(canvas, cx, cy, P.I64.add(P.I64.add(rx, ry), rz), base_color)

def draw_mesh_3d.if_24(cond: Bool, +scale_px: P.I32, +kind: MeshKind, +canvas: C_remotion_render_canvas.Canvas, +cx: P.I32, +cy: P.I32, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +wire_color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +scale_q16 = P.I64.mul(P.I64.from_i32(scale_px), C_remotion_animate_fixed.SCALE())
      draw_mesh_3d.match_25(kind, canvas, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color)

def draw_mesh_3d(+canvas: C_remotion_render_canvas.Canvas, +kind: MeshKind, +cx: P.I32, +cy: P.I32, +scale_px: P.I32, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +wire_color: C_remotion_render_color.Rgba) -> Unit:
  draw_mesh_3d.if_24(P.I32.is_le(scale_px, P.I32.from_u32(0)), scale_px, kind, canvas, cx, cy, rx, ry, rz, base_color, wire_color)
