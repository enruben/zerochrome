import Base
import ../../rt/prim.bend as P
import ./math3d.bend as M_math3d
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/shapes.bend as C_remotion_render_shapes

type Tri3D is Data:
  Tri3D{a: M_math3d.Vec3, b: M_math3d.Vec3, c: M_math3d.Vec3}

def Tri3D.get_a(s: Tri3D) -> M_math3d.Vec3:
  match s:
    case Tri3D{a, _, _}:
      a

def Tri3D.get_b(s: Tri3D) -> M_math3d.Vec3:
  match s:
    case Tri3D{_, b, _}:
      b

def Tri3D.get_c(s: Tri3D) -> M_math3d.Vec3:
  match s:
    case Tri3D{_, _, c}:
      c

type ProjTri is Data:
  ProjTri{x0: P.I32, y0: P.I32, x1: P.I32, y1: P.I32, x2: P.I32, y2: P.I32, depth_z: P.I64, color: C_remotion_render_color.Rgba}

def ProjTri.get_x0(s: ProjTri) -> P.I32:
  match s:
    case ProjTri{x0, _, _, _, _, _, _, _}:
      x0

def ProjTri.get_y0(s: ProjTri) -> P.I32:
  match s:
    case ProjTri{_, y0, _, _, _, _, _, _}:
      y0

def ProjTri.get_x1(s: ProjTri) -> P.I32:
  match s:
    case ProjTri{_, _, x1, _, _, _, _, _}:
      x1

def ProjTri.get_y1(s: ProjTri) -> P.I32:
  match s:
    case ProjTri{_, _, _, y1, _, _, _, _}:
      y1

def ProjTri.get_x2(s: ProjTri) -> P.I32:
  match s:
    case ProjTri{_, _, _, _, x2, _, _, _}:
      x2

def ProjTri.get_y2(s: ProjTri) -> P.I32:
  match s:
    case ProjTri{_, _, _, _, _, y2, _, _}:
      y2

def ProjTri.get_depth_z(s: ProjTri) -> P.I64:
  match s:
    case ProjTri{_, _, _, _, _, _, depth_z, _}:
      depth_z

def ProjTri.get_color(s: ProjTri) -> C_remotion_render_color.Rgba:
  match s:
    case ProjTri{_, _, _, _, _, _, _, color}:
      color

def CAM_Z_Q16() -> P.I64:
  P.I64.mul({P.I64{0, 4} : P.I64}, C_remotion_animate_fixed.SCALE())

def LIGHT_X() -> P.I64:
  {P.I64{4294967295, 4294941212} : P.I64}

def LIGHT_Y() -> P.I64:
  {P.I64{0, 45648} : P.I64}

def LIGHT_Z() -> P.I64:
  {P.I64{0, 39127} : P.I64}

def HALF_X() -> P.I64:
  {P.I64{4294967295, 4294952700} : P.I64}

def HALF_Y() -> P.I64:
  {P.I64{0, 25544} : P.I64}

def HALF_Z() -> P.I64:
  {P.I64{0, 58564} : P.I64}

def shade_channel.if_1(cond: Bool, +intensity_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      intensity_q16

def shade_channel(+base: U32, +intensity_q16: P.I64, +spec_add: P.I64) -> U32:
  +inten = shade_channel.if_1(P.I64.is_lt(intensity_q16, {P.I64{0, 0} : P.I64}), intensity_q16)
  +lit = P.I64.add(P.I64.div(P.I64.mul(P.I64.from_u32(base), inten), C_remotion_animate_fixed.SCALE()), spec_add)
  P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(lit, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))

def shade_color(+base: C_remotion_render_color.Rgba, +intensity_q16: P.I64, +spec_q16: P.I64) -> C_remotion_render_color.Rgba:
  +inten = C_remotion_animate_fixed.clamp_i64(intensity_q16, {P.I64{0, 0} : P.I64}, P.I64.mul({P.I64{0, 2} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +spec_clamped = C_remotion_animate_fixed.clamp_i64(spec_q16, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +spec_add = P.I64.div(P.I64.mul(spec_clamped, {P.I64{0, 255} : P.I64}), C_remotion_animate_fixed.SCALE())
  {C_remotion_render_color.Rgba{shade_channel(C_remotion_render_color.Rgba.get_r(base), inten, spec_add), shade_channel(C_remotion_render_color.Rgba.get_g(base), inten, spec_add), shade_channel(C_remotion_render_color.Rgba.get_b(base), inten, spec_add), C_remotion_render_color.Rgba.get_a(base)} : C_remotion_render_color.Rgba}

def empty_proj_tri() -> ProjTri:
  {ProjTri{P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), {P.I64{0, 0} : P.I64}, C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {0 : U32})} : ProjTri}

def compute_face_color(+base_color: C_remotion_render_color.Rgba, +normal: M_math3d.Vec3) -> C_remotion_render_color.Rgba:
  +light_dir = M_math3d.vec3(LIGHT_X(), LIGHT_Y(), LIGHT_Z())
  +half_dir = M_math3d.vec3(HALF_X(), HALF_Y(), HALF_Z())
  +diff = C_remotion_animate_fixed.clamp_i64(M_math3d.dot3(normal, light_dir), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +ambient = {P.I64{0, 16384} : P.I64}
  +intensity = P.I64.add(ambient, P.I64.div(P.I64.mul(diff, {P.I64{0, 55705} : P.I64}), C_remotion_animate_fixed.SCALE()))
  +s1 = C_remotion_animate_fixed.clamp_i64(M_math3d.dot3(normal, half_dir), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +s2 = P.I64.div(P.I64.mul(s1, s1), C_remotion_animate_fixed.SCALE())
  +s4 = P.I64.div(P.I64.mul(s2, s2), C_remotion_animate_fixed.SCALE())
  +s8 = P.I64.div(P.I64.mul(s4, s4), C_remotion_animate_fixed.SCALE())
  +spec = P.I64.div(P.I64.mul(s8, {P.I64{0, 32768} : P.I64}), C_remotion_animate_fixed.SCALE())
  shade_color(base_color, intensity, spec)

def build_proj_tri.unpack_8(tup: P.Tup2<P.I32, P.I32>, +base_color: C_remotion_render_color.Rgba, +raw_n: M_math3d.Vec3, +ra: M_math3d.Vec3, +rb: M_math3d.Vec3, +rc: M_math3d.Vec3, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32) -> Maybe<&2, ProjTri>:
  match tup:
    case P.Tup2{+x2, +y2}:
      +color = compute_face_color(base_color, M_math3d.normalize3(raw_n))
      +depth_z = P.I64.div(P.I64.add(P.I64.add(M_math3d.Vec3.get_z(ra), M_math3d.Vec3.get_z(rb)), M_math3d.Vec3.get_z(rc)), {P.I64{0, 3} : P.I64})
      {Some{{ProjTri{x0, y0, x1, y1, x2, y2, depth_z, color} : ProjTri}} : Maybe<&2, ProjTri>}

def build_proj_tri.match_7(+scrut: Maybe<&2, P.Tup2<P.I32, P.I32>>, +p: P.Tup2<P.I32, P.I32>, +base_color: C_remotion_render_color.Rgba, +raw_n: M_math3d.Vec3, +ra: M_math3d.Vec3, +rb: M_math3d.Vec3, +rc: M_math3d.Vec3, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32) -> Maybe<&2, ProjTri>:
  match scrut:
    case Some{+p}:
      build_proj_tri.unpack_8(p, base_color, raw_n, ra, rb, rc, x0, y0, x1, y1)
    case None{}:
      {None{} : Maybe<&2, ProjTri>}

def build_proj_tri.unpack_6(tup: P.Tup2<P.I32, P.I32>, +rc: M_math3d.Vec3, +cx: P.I32, +cy: P.I32, +focal: P.I64, +p: P.Tup2<P.I32, P.I32>, +base_color: C_remotion_render_color.Rgba, +raw_n: M_math3d.Vec3, +ra: M_math3d.Vec3, +rb: M_math3d.Vec3, +x0: P.I32, +y0: P.I32) -> Maybe<&2, ProjTri>:
  match tup:
    case P.Tup2{+x1, +y1}:
      build_proj_tri.match_7(M_math3d.project_point(M_math3d.vec3(M_math3d.Vec3.get_x(rc), M_math3d.Vec3.get_y(rc), P.I64.neg(M_math3d.Vec3.get_z(rc))), cx, cy, focal, CAM_Z_Q16()), p, base_color, raw_n, ra, rb, rc, x0, y0, x1, y1)

def build_proj_tri.match_5(+scrut: Maybe<&2, P.Tup2<P.I32, P.I32>>, +p: P.Tup2<P.I32, P.I32>, +rc: M_math3d.Vec3, +cx: P.I32, +cy: P.I32, +focal: P.I64, +base_color: C_remotion_render_color.Rgba, +raw_n: M_math3d.Vec3, +ra: M_math3d.Vec3, +rb: M_math3d.Vec3, +x0: P.I32, +y0: P.I32) -> Maybe<&2, ProjTri>:
  match scrut:
    case Some{+p}:
      build_proj_tri.unpack_6(p, rc, cx, cy, focal, p, base_color, raw_n, ra, rb, x0, y0)
    case None{}:
      {None{} : Maybe<&2, ProjTri>}

def build_proj_tri.unpack_4(tup: P.Tup2<P.I32, P.I32>, +rb: M_math3d.Vec3, +cx: P.I32, +cy: P.I32, +focal: P.I64, +p: P.Tup2<P.I32, P.I32>, +rc: M_math3d.Vec3, +base_color: C_remotion_render_color.Rgba, +raw_n: M_math3d.Vec3, +ra: M_math3d.Vec3) -> Maybe<&2, ProjTri>:
  match tup:
    case P.Tup2{+x0, +y0}:
      build_proj_tri.match_5(M_math3d.project_point(M_math3d.vec3(M_math3d.Vec3.get_x(rb), M_math3d.Vec3.get_y(rb), P.I64.neg(M_math3d.Vec3.get_z(rb))), cx, cy, focal, CAM_Z_Q16()), p, rc, cx, cy, focal, base_color, raw_n, ra, rb, x0, y0)

def build_proj_tri.match_3(+scrut: Maybe<&2, P.Tup2<P.I32, P.I32>>, +rb: M_math3d.Vec3, +cx: P.I32, +cy: P.I32, +focal: P.I64, +rc: M_math3d.Vec3, +base_color: C_remotion_render_color.Rgba, +raw_n: M_math3d.Vec3, +ra: M_math3d.Vec3) -> Maybe<&2, ProjTri>:
  match scrut:
    case Some{+p}:
      build_proj_tri.unpack_4(p, rb, cx, cy, focal, p, rc, base_color, raw_n, ra)
    case None{}:
      {None{} : Maybe<&2, ProjTri>}

def build_proj_tri.if_2(cond: Bool, +ra: M_math3d.Vec3, +cx: P.I32, +cy: P.I32, +focal: P.I64, +rb: M_math3d.Vec3, +rc: M_math3d.Vec3, +base_color: C_remotion_render_color.Rgba, +raw_n: M_math3d.Vec3) -> Maybe<&2, ProjTri>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, ProjTri>}
    case False{}:
      build_proj_tri.match_3(M_math3d.project_point(M_math3d.vec3(M_math3d.Vec3.get_x(ra), M_math3d.Vec3.get_y(ra), P.I64.neg(M_math3d.Vec3.get_z(ra))), cx, cy, focal, CAM_Z_Q16()), rb, cx, cy, focal, rc, base_color, raw_n, ra)

def build_proj_tri(+tri: Tri3D, +cx: P.I32, +cy: P.I32, +focal: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba) -> Maybe<&2, ProjTri>:
  +ra = M_math3d.rotate_xyz(Tri3D.get_a(tri), rx, ry, rz)
  +rb = M_math3d.rotate_xyz(Tri3D.get_b(tri), rx, ry, rz)
  +rc = M_math3d.rotate_xyz(Tri3D.get_c(tri), rx, ry, rz)
  +raw_n = M_math3d.cross3(M_math3d.sub3(rb, ra), M_math3d.sub3(rc, ra))
  build_proj_tri.if_2(P.I64.is_le(M_math3d.Vec3.get_z(raw_n), {P.I64{0, 0} : P.I64}), ra, cx, cy, focal, rb, rc, base_color, raw_n)

def sort_proj_tris.if_9(cond: Bool, +buf: List<&2, ProjTri>, +count: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(ProjTri, buf))
    case False{}:
      count

def sort_proj_tris.while_exit_11(+i: P.U64, +lim: P.U64, +buf: List<&2, ProjTri>) -> Unit:
  Unit{}

@unsafe def sort_proj_tris.while_exit_13(+j: P.U64, +buf: List<&2, ProjTri>, +key: ProjTri, +i: P.U64, +lim: P.U64, +_fuel_10: Nat) -> Unit:
  +buf = P.List.set_at(ProjTri, buf, U32.to_nat(P.U64.to_u32(j)), key)
  +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
  sort_proj_tris.while_10(_fuel_10, P.U64.is_lt(i, lim), i, lim, buf)

def sort_proj_tris.while_12(_fuel_12: Nat, _cond: Bool, +j: P.U64, +buf: List<&2, ProjTri>, +key: ProjTri, +i: P.U64, +lim: P.U64, +_fuel_10: Nat) -> Unit:
  match _fuel_12 _cond:
    case 0n _:
      sort_proj_tris.while_exit_13(j, buf, key, i, lim, _fuel_10)
    case 1n+_ False{}:
      sort_proj_tris.while_exit_13(j, buf, key, i, lim, _fuel_10)
    case 1n+_fuel_12 True{}:
      +buf = P.List.set_at(ProjTri, buf, U32.to_nat(P.U64.to_u32(j)), P.List.get_or(ProjTri, buf, U32.to_nat(P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), {ProjTri{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I64{0, 0} : P.I64}, {C_remotion_render_color.Rgba{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : C_remotion_render_color.Rgba}} : ProjTri}))
      +j = P.U64.sub(j, {P.U64{0, 1} : P.U64})
      sort_proj_tris.while_12(_fuel_12, (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && P.I64.is_gt(ProjTri.get_depth_z(P.List.get_or(ProjTri, buf, U32.to_nat(P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), {ProjTri{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I64{0, 0} : P.I64}, {C_remotion_render_color.Rgba{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : C_remotion_render_color.Rgba}} : ProjTri})), ProjTri.get_depth_z(key))), j, buf, key, i, lim, _fuel_10)

@unsafe def sort_proj_tris.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +lim: P.U64, +buf: List<&2, ProjTri>) -> Unit:
  match _fuel_10 _cond:
    case 0n _:
      sort_proj_tris.while_exit_11(i, lim, buf)
    case 1n+_ False{}:
      sort_proj_tris.while_exit_11(i, lim, buf)
    case 1n+_fuel_10 True{}:
      +key = P.List.get_or(ProjTri, buf, U32.to_nat(P.U64.to_u32(i)), {ProjTri{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I64{0, 0} : P.I64}, {C_remotion_render_color.Rgba{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : C_remotion_render_color.Rgba}} : ProjTri})
      +j = i
      sort_proj_tris.while_12(U32.to_nat(65536), (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && P.I64.is_gt(ProjTri.get_depth_z(P.List.get_or(ProjTri, buf, U32.to_nat(P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), {ProjTri{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I64{0, 0} : P.I64}, {C_remotion_render_color.Rgba{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : C_remotion_render_color.Rgba}} : ProjTri})), ProjTri.get_depth_z(key))), j, buf, key, i, lim, _fuel_10)

def sort_proj_tris(+buf: List<&2, ProjTri>, +count: P.U64) -> Unit:
  +lim = sort_proj_tris.if_9(P.U64.is_gt(count, P.U64.from_u32(P.List.len_u32(ProjTri, buf))), buf, count)
  +i = {P.U64{0, 1} : P.U64}
  sort_proj_tris.while_10(U32.to_nat(65536), P.U64.is_lt(i, lim), i, lim, buf)

def rasterize_proj_tri.if_14(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +t: ProjTri, +wire_color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      _ = C_remotion_render_shapes.draw_line(canvas, ProjTri.get_x0(t), ProjTri.get_y0(t), ProjTri.get_x1(t), ProjTri.get_y1(t), P.I32.from_u32(1), wire_color)
      _ = C_remotion_render_shapes.draw_line(canvas, ProjTri.get_x1(t), ProjTri.get_y1(t), ProjTri.get_x2(t), ProjTri.get_y2(t), P.I32.from_u32(1), wire_color)
      C_remotion_render_shapes.draw_line(canvas, ProjTri.get_x2(t), ProjTri.get_y2(t), ProjTri.get_x0(t), ProjTri.get_y0(t), P.I32.from_u32(1), wire_color)
    case False{}:
      Unit{}

def rasterize_proj_tri(+canvas: C_remotion_render_canvas.Canvas, +t: ProjTri, +wire_color: C_remotion_render_color.Rgba) -> Unit:
  _ = C_remotion_render_shapes.draw_triangle(canvas, ProjTri.get_x0(t), ProjTri.get_y0(t), ProjTri.get_x1(t), ProjTri.get_y1(t), ProjTri.get_x2(t), ProjTri.get_y2(t), ProjTri.get_color(t))
  rasterize_proj_tri.if_14(U32.is_gt(C_remotion_render_color.Rgba.get_a(wire_color), {0 : U32}), canvas, t, wire_color)

def draw_mesh_tris_scratch.while_exit_21(+k: P.U64, +count: P.U64, +canvas: C_remotion_render_canvas.Canvas, +proj_buf: List<&2, ProjTri>, +wire_color: C_remotion_render_color.Rgba) -> Bool:
  {True{} : Bool}

def draw_mesh_tris_scratch.while_20(_fuel_20: Nat, _cond: Bool, +k: P.U64, +count: P.U64, +canvas: C_remotion_render_canvas.Canvas, +proj_buf: List<&2, ProjTri>, +wire_color: C_remotion_render_color.Rgba) -> Bool:
  match _fuel_20 _cond:
    case 0n _:
      draw_mesh_tris_scratch.while_exit_21(k, count, canvas, proj_buf, wire_color)
    case 1n+_ False{}:
      draw_mesh_tris_scratch.while_exit_21(k, count, canvas, proj_buf, wire_color)
    case 1n+_fuel_20 True{}:
      _ = rasterize_proj_tri(canvas, P.List.get_or(ProjTri, proj_buf, U32.to_nat(P.U64.to_u32(k)), {ProjTri{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I64{0, 0} : P.I64}, {C_remotion_render_color.Rgba{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : C_remotion_render_color.Rgba}} : ProjTri}), wire_color)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      draw_mesh_tris_scratch.while_20(_fuel_20, P.U64.is_lt(k, count), k, count, canvas, proj_buf, wire_color)

def draw_mesh_tris_scratch.while_exit_19(+i: P.U64, +tris: List<&2, Tri3D>, +cx: P.I32, +cy: P.I32, +focal: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +proj_buf: List<&2, ProjTri>, +count: P.U64, +canvas: C_remotion_render_canvas.Canvas, +wire_color: C_remotion_render_color.Rgba) -> Bool:
  _ = sort_proj_tris(proj_buf, count)
  +k = {P.U64{0, 0} : P.U64}
  draw_mesh_tris_scratch.while_20(U32.to_nat(65536), P.U64.is_lt(k, count), k, count, canvas, proj_buf, wire_color)

@unsafe def draw_mesh_tris_scratch.match_22(+scrut: Maybe<&2, ProjTri>, +proj_buf: List<&2, ProjTri>, +count: P.U64, +i: P.U64, +tris: List<&2, Tri3D>, +_fuel_18: Nat, +cx: P.I32, +cy: P.I32, +focal: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas, +wire_color: C_remotion_render_color.Rgba) -> Bool:
  match scrut:
    case Some{+pt}:
      +proj_buf = P.List.set_at(ProjTri, proj_buf, U32.to_nat(P.U64.to_u32(count)), pt)
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_mesh_tris_scratch.while_18(_fuel_18, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(Tri3D, tris))), i, tris, cx, cy, focal, rx, ry, rz, base_color, proj_buf, count, canvas, wire_color)
    case None{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_mesh_tris_scratch.while_18(_fuel_18, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(Tri3D, tris))), i, tris, cx, cy, focal, rx, ry, rz, base_color, proj_buf, count, canvas, wire_color)

@unsafe def draw_mesh_tris_scratch.while_18(_fuel_18: Nat, _cond: Bool, +i: P.U64, +tris: List<&2, Tri3D>, +cx: P.I32, +cy: P.I32, +focal: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +proj_buf: List<&2, ProjTri>, +count: P.U64, +canvas: C_remotion_render_canvas.Canvas, +wire_color: C_remotion_render_color.Rgba) -> Bool:
  match _fuel_18 _cond:
    case 0n _:
      draw_mesh_tris_scratch.while_exit_19(i, tris, cx, cy, focal, rx, ry, rz, base_color, proj_buf, count, canvas, wire_color)
    case 1n+_ False{}:
      draw_mesh_tris_scratch.while_exit_19(i, tris, cx, cy, focal, rx, ry, rz, base_color, proj_buf, count, canvas, wire_color)
    case 1n+_fuel_18 True{}:
      draw_mesh_tris_scratch.match_22(build_proj_tri(P.List.get_or(Tri3D, tris, U32.to_nat(P.U64.to_u32(i)), {Tri3D{{M_math3d.Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_math3d.Vec3}, {M_math3d.Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_math3d.Vec3}, {M_math3d.Vec3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_math3d.Vec3}} : Tri3D}), cx, cy, focal, rx, ry, rz, base_color), proj_buf, count, i, tris, _fuel_18, cx, cy, focal, rx, ry, rz, base_color, canvas, wire_color)

def draw_mesh_tris_scratch.if_17(cond: Bool, +tris: List<&2, Tri3D>, +cx: P.I32, +cy: P.I32, +focal: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +proj_buf: List<&2, ProjTri>, +canvas: C_remotion_render_canvas.Canvas, +wire_color: C_remotion_render_color.Rgba) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +count = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      draw_mesh_tris_scratch.while_18(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(Tri3D, tris))), i, tris, cx, cy, focal, rx, ry, rz, base_color, proj_buf, count, canvas, wire_color)

def draw_mesh_tris_scratch.if_16(cond: Bool, +scale_q16: P.I64, +tris: List<&2, Tri3D>, +cx: P.I32, +cy: P.I32, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +proj_buf: List<&2, ProjTri>, +canvas: C_remotion_render_canvas.Canvas, +wire_color: C_remotion_render_color.Rgba) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +focal = P.I64.div(P.I64.mul(scale_q16, {P.I64{0, 4} : P.I64}), C_remotion_animate_fixed.SCALE())
      draw_mesh_tris_scratch.if_17(P.I64.is_le(focal, {P.I64{0, 0} : P.I64}), tris, cx, cy, focal, rx, ry, rz, base_color, proj_buf, canvas, wire_color)

def draw_mesh_tris_scratch.if_15(cond: Bool, +proj_buf: List<&2, ProjTri>, +tris: List<&2, Tri3D>, +scale_q16: P.I64, +cx: P.I32, +cy: P.I32, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +canvas: C_remotion_render_canvas.Canvas, +wire_color: C_remotion_render_color.Rgba) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      draw_mesh_tris_scratch.if_16(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(ProjTri, proj_buf)), P.U64.from_u32(P.List.len_u32(Tri3D, tris))), scale_q16, tris, cx, cy, rx, ry, rz, base_color, proj_buf, canvas, wire_color)

def draw_mesh_tris_scratch(+canvas: C_remotion_render_canvas.Canvas, +tris: List<&2, Tri3D>, +cx: P.I32, +cy: P.I32, +scale_q16: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +wire_color: C_remotion_render_color.Rgba, +proj_buf: List<&2, ProjTri>) -> Bool:
  draw_mesh_tris_scratch.if_15((P.I64.is_le(scale_q16, {P.I64{0, 0} : P.I64}) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(Tri3D, tris)), {P.U64{0, 0} : P.U64})), proj_buf, tris, scale_q16, cx, cy, rx, ry, rz, base_color, canvas, wire_color)

def draw_mesh_tris(+canvas: C_remotion_render_canvas.Canvas, +tris: List<&2, Tri3D>, +cx: P.I32, +cy: P.I32, +scale_q16: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +base_color: C_remotion_render_color.Rgba, +wire_color: C_remotion_render_color.Rgba) -> Unit:
  +buf = P.List.repeat(ProjTri, {256 : U32}, empty_proj_tri())
  +_ = draw_mesh_tris_scratch(canvas, tris, cx, cy, scale_q16, rx, ry, rz, base_color, wire_color, {Nil{} : List<&2, ProjTri>})
  Unit{}
