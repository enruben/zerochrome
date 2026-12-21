import Base
import ../../rt/prim.bend as P
import ./math2.bend as M_math2
import ./types2.bend as M_types2

type PolySpec is Data:
  PolySpec{is_star: Bool, cx: P.I64, cy: P.I64, r_outer: P.I64, r_inner: P.I64, n_vertices: U32, edge_roundness: P.I64}

def PolySpec.get_is_star(s: PolySpec) -> Bool:
  match s:
    case PolySpec{is_star, _, _, _, _, _, _}:
      is_star

def PolySpec.get_cx(s: PolySpec) -> P.I64:
  match s:
    case PolySpec{_, cx, _, _, _, _, _}:
      cx

def PolySpec.get_cy(s: PolySpec) -> P.I64:
  match s:
    case PolySpec{_, _, cy, _, _, _, _}:
      cy

def PolySpec.get_r_outer(s: PolySpec) -> P.I64:
  match s:
    case PolySpec{_, _, _, r_outer, _, _, _}:
      r_outer

def PolySpec.get_r_inner(s: PolySpec) -> P.I64:
  match s:
    case PolySpec{_, _, _, _, r_inner, _, _}:
      r_inner

def PolySpec.get_n_vertices(s: PolySpec) -> U32:
  match s:
    case PolySpec{_, _, _, _, _, n_vertices, _}:
      n_vertices

def PolySpec.get_edge_roundness(s: PolySpec) -> P.I64:
  match s:
    case PolySpec{_, _, _, _, _, _, edge_roundness}:
      edge_roundness

type Corner is Data:
  Corner{ax: P.I64, ay: P.I64, bx: P.I64, by: P.I64, c1x: P.I64, c1y: P.I64, c2x: P.I64, c2y: P.I64}

def Corner.get_ax(s: Corner) -> P.I64:
  match s:
    case Corner{ax, _, _, _, _, _, _, _}:
      ax

def Corner.get_ay(s: Corner) -> P.I64:
  match s:
    case Corner{_, ay, _, _, _, _, _, _}:
      ay

def Corner.get_bx(s: Corner) -> P.I64:
  match s:
    case Corner{_, _, bx, _, _, _, _, _}:
      bx

def Corner.get_by(s: Corner) -> P.I64:
  match s:
    case Corner{_, _, _, by, _, _, _, _}:
      by

def Corner.get_c1x(s: Corner) -> P.I64:
  match s:
    case Corner{_, _, _, _, c1x, _, _, _}:
      c1x

def Corner.get_c1y(s: Corner) -> P.I64:
  match s:
    case Corner{_, _, _, _, _, c1y, _, _}:
      c1y

def Corner.get_c2x(s: Corner) -> P.I64:
  match s:
    case Corner{_, _, _, _, _, _, c2x, _}:
      c2x

def Corner.get_c2y(s: Corner) -> P.I64:
  match s:
    case Corner{_, _, _, _, _, _, _, c2y}:
      c2y

def KAPPA_Q16() -> P.I64:
  {P.I64{0, 36195} : P.I64}

def ARC_STEP_Q16() -> P.I64:
  {P.I64{0, 364} : P.I64}

def POLY_MAX_STEPS() -> P.I64:
  {P.I64{0, 256} : P.I64}

def shape_bad() -> M_types2.ShapeOut:
  {M_types2.ShapeOut{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : M_types2.ShapeOut}

def shape_ok.if_1(cond: Bool, +n: P.U64, +w: P.I64, +h: P.I64, +ox: P.I64, +oy: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      {M_types2.ShapeOut{n, w, h, ox, oy, {True{} : Bool}} : M_types2.ShapeOut}

def shape_ok(+n: P.U64, +w: P.I64, +h: P.I64, +ox: P.I64, +oy: P.I64) -> M_types2.ShapeOut:
  shape_ok.if_1(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, w, h, ox, oy)

def sline.if_4(cond: Bool, +nn: P.U64) -> P.U64:
  match cond:
    case True{}:
      nn
    case False{}:
      {P.U64{0, 0} : P.U64}

def sline.unpack_3(tup: P.Tup2<P.U64, Bool>) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      sline.if_4(ok, nn)

def sline.if_2(cond: Bool, +out: List<&2, M_types2.PCmd>, +n: P.U64, +x: P.I64, +y: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      sline.unpack_3(M_types2.pc_push_line(out, n, x, y))

def sline(+out: List<&2, M_types2.PCmd>, +n: P.U64, +x: P.I64, +y: P.I64) -> P.U64:
  sline.if_2(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), out, n, x, y)

def scubic.if_7(cond: Bool, +nn: P.U64) -> P.U64:
  match cond:
    case True{}:
      nn
    case False{}:
      {P.U64{0, 0} : P.U64}

def scubic.unpack_6(tup: P.Tup2<P.U64, Bool>) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      scubic.if_7(ok, nn)

def scubic.if_5(cond: Bool, +out: List<&2, M_types2.PCmd>, +n: P.U64, +c1x: P.I64, +c1y: P.I64, +c2x: P.I64, +c2y: P.I64, +x: P.I64, +y: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      scubic.unpack_6(M_types2.pc_push_cubic(out, n, c1x, c1y, c2x, c2y, x, y))

def scubic(+out: List<&2, M_types2.PCmd>, +n: P.U64, +c1x: P.I64, +c1y: P.I64, +c2x: P.I64, +c2y: P.I64, +x: P.I64, +y: P.I64) -> P.U64:
  scubic.if_5(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), out, n, c1x, c1y, c2x, c2y, x, y)

def sclose.if_10(cond: Bool, +nn: P.U64) -> P.U64:
  match cond:
    case True{}:
      nn
    case False{}:
      {P.U64{0, 0} : P.U64}

def sclose.unpack_9(tup: P.Tup2<P.U64, Bool>) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      sclose.if_10(ok, nn)

def sclose.if_8(cond: Bool, +out: List<&2, M_types2.PCmd>, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      sclose.unpack_9(M_types2.pc_push_close(out, n))

def sclose(+out: List<&2, M_types2.PCmd>, +n: P.U64) -> P.U64:
  sclose.if_8(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), out, n)

def emit_rect_sharp.if_12(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +x: P.I64, +w: P.I64, +y: P.I64, +h: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = sline(out, n, P.I64.add(x, w), y)
      +n = sline(out, n, P.I64.add(x, w), P.I64.add(y, h))
      +n = sline(out, n, x, P.I64.add(y, h))
      sclose(out, n)

def emit_rect_sharp.unpack_11(tup: P.Tup2<P.U64, Bool>, +out: List<&2, M_types2.PCmd>, +x: P.I64, +w: P.I64, +y: P.I64, +h: P.I64) -> P.U64:
  match tup:
    case P.Tup2{+n, +ok}:
      emit_rect_sharp.if_12(Bool.not(ok), n, out, x, w, y, h)

def emit_rect_sharp(+out: List<&2, M_types2.PCmd>, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64) -> P.U64:
  emit_rect_sharp.unpack_11(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, x, y), out, x, w, y, h)

def emit_rect_round.if_14(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +x: P.I64, +w: P.I64, +rx: P.I64, +y: P.I64, +kx: P.I64, +ry: P.I64, +ky: P.I64, +h: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = sline(out, n, P.I64.sub(P.I64.add(x, w), rx), y)
      +n = scubic(out, n, P.I64.add(P.I64.sub(P.I64.add(x, w), rx), kx), y, P.I64.add(x, w), P.I64.sub(P.I64.add(y, ry), ky), P.I64.add(x, w), P.I64.add(y, ry))
      +n = sline(out, n, P.I64.add(x, w), P.I64.sub(P.I64.add(y, h), ry))
      +n = scubic(out, n, P.I64.add(x, w), P.I64.add(P.I64.sub(P.I64.add(y, h), ry), ky), P.I64.add(P.I64.sub(P.I64.add(x, w), rx), kx), P.I64.add(y, h), P.I64.sub(P.I64.add(x, w), rx), P.I64.add(y, h))
      +n = sline(out, n, P.I64.add(x, rx), P.I64.add(y, h))
      +n = scubic(out, n, P.I64.sub(P.I64.add(x, rx), kx), P.I64.add(y, h), x, P.I64.add(P.I64.sub(P.I64.add(y, h), ry), ky), x, P.I64.sub(P.I64.add(y, h), ry))
      +n = sline(out, n, x, P.I64.add(y, ry))
      +n = scubic(out, n, x, P.I64.sub(P.I64.add(y, ry), ky), P.I64.sub(P.I64.add(x, rx), kx), y, P.I64.add(x, rx), y)
      sclose(out, n)

def emit_rect_round.unpack_13(tup: P.Tup2<P.U64, Bool>, +out: List<&2, M_types2.PCmd>, +x: P.I64, +w: P.I64, +rx: P.I64, +y: P.I64, +kx: P.I64, +ry: P.I64, +ky: P.I64, +h: P.I64) -> P.U64:
  match tup:
    case P.Tup2{+n, +ok}:
      emit_rect_round.if_14(Bool.not(ok), n, out, x, w, rx, y, kx, ry, ky, h)

def emit_rect_round(+out: List<&2, M_types2.PCmd>, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64, +rx: P.I64, +ry: P.I64) -> P.U64:
  +kx = M_math2.qmul(rx, KAPPA_Q16())
  +ky = M_math2.qmul(ry, KAPPA_Q16())
  emit_rect_round.unpack_13(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, P.I64.add(x, rx), y), out, x, w, rx, y, kx, ry, ky, h)

def make_rect_rx_ry.if_16(cond: Bool, +out: List<&2, M_types2.PCmd>, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64, +rx: P.I64, +ry: P.I64) -> P.U64:
  match cond:
    case True{}:
      emit_rect_sharp(out, x, y, w, h)
    case False{}:
      emit_rect_round(out, x, y, w, h, rx, ry)

def make_rect_rx_ry.if_15(cond: Bool, +rx_in: P.I64, +w: P.I64, +ry_in: P.I64, +h: P.I64, +out: List<&2, M_types2.PCmd>, +x: P.I64, +y: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +rx = M_math2.clamp_q16(rx_in, {P.I64{0, 0} : P.I64}, P.I64.div(w, {P.I64{0, 2} : P.I64}))
      +ry = M_math2.clamp_q16(ry_in, {P.I64{0, 0} : P.I64}, P.I64.div(h, {P.I64{0, 2} : P.I64}))
      +n = make_rect_rx_ry.if_16((P.I64.is_eq(rx, {P.I64{0, 0} : P.I64}) || P.I64.is_eq(ry, {P.I64{0, 0} : P.I64})), out, x, y, w, h, rx, ry)
      shape_ok(n, w, h, x, y)

def make_rect_rx_ry(+out: List<&2, M_types2.PCmd>, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64, +rx_in: P.I64, +ry_in: P.I64) -> M_types2.ShapeOut:
  make_rect_rx_ry.if_15((P.I64.is_le(w, {P.I64{0, 0} : P.I64}) || P.I64.is_le(h, {P.I64{0, 0} : P.I64})), rx_in, w, ry_in, h, out, x, y)

def make_rect(+out: List<&2, M_types2.PCmd>, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64, +corner_radius: P.I64) -> M_types2.ShapeOut:
  make_rect_rx_ry(out, x, y, w, h, corner_radius, corner_radius)

def emit_ellipse.if_18(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +rx: P.I64, +cy: P.I64, +ky: P.I64, +kx: P.I64, +ry: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = scubic(out, n, P.I64.add(cx, rx), P.I64.add(cy, ky), P.I64.add(cx, kx), P.I64.add(cy, ry), cx, P.I64.add(cy, ry))
      +n = scubic(out, n, P.I64.sub(cx, kx), P.I64.add(cy, ry), P.I64.sub(cx, rx), P.I64.add(cy, ky), P.I64.sub(cx, rx), cy)
      +n = scubic(out, n, P.I64.sub(cx, rx), P.I64.sub(cy, ky), P.I64.sub(cx, kx), P.I64.sub(cy, ry), cx, P.I64.sub(cy, ry))
      +n = scubic(out, n, P.I64.add(cx, kx), P.I64.sub(cy, ry), P.I64.add(cx, rx), P.I64.sub(cy, ky), P.I64.add(cx, rx), cy)
      sclose(out, n)

def emit_ellipse.unpack_17(tup: P.Tup2<P.U64, Bool>, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +rx: P.I64, +cy: P.I64, +ky: P.I64, +kx: P.I64, +ry: P.I64) -> P.U64:
  match tup:
    case P.Tup2{+n, +ok}:
      emit_ellipse.if_18(Bool.not(ok), n, out, cx, rx, cy, ky, kx, ry)

def emit_ellipse(+out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64) -> P.U64:
  +kx = M_math2.qmul(rx, KAPPA_Q16())
  +ky = M_math2.qmul(ry, KAPPA_Q16())
  emit_ellipse.unpack_17(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, P.I64.add(cx, rx), cy), out, cx, rx, cy, ky, kx, ry)

def make_circle.if_19(cond: Bool, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = emit_ellipse(out, cx, cy, r, r)
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.sub(cx, r), P.I64.sub(cy, r))

def make_circle(+out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64) -> M_types2.ShapeOut:
  make_circle.if_19(P.I64.is_le(r, {P.I64{0, 0} : P.I64}), out, cx, cy, r)

def make_ellipse.if_20(cond: Bool, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = emit_ellipse(out, cx, cy, rx, ry)
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, rx), P.I64.mul({P.I64{0, 2} : P.I64}, ry), P.I64.sub(cx, rx), P.I64.sub(cy, ry))

def make_ellipse(+out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +rx: P.I64, +ry: P.I64) -> M_types2.ShapeOut:
  make_ellipse.if_20((P.I64.is_le(rx, {P.I64{0, 0} : P.I64}) || P.I64.is_le(ry, {P.I64{0, 0} : P.I64})), out, cx, cy, rx, ry)

def corner_from_pts.if_22(cond: Bool, +lp: P.I64, +ln: P.I64) -> P.I64:
  match cond:
    case True{}:
      lp
    case False{}:
      ln

def corner_from_pts.if_21(cond: Bool, +vx: P.I64, +vy: P.I64, +lp: P.I64, +ln: P.I64, +er: P.I64, +dpx: P.I64, +dpy: P.I64, +dnx: P.I64, +dny: P.I64) -> Corner:
  match cond:
    case True{}:
      {Corner{vx, vy, vx, vy, vx, vy, vx, vy} : Corner}
    case False{}:
      +min_side = corner_from_pts.if_22(P.I64.is_lt(lp, ln), lp, ln)
      +r = M_math2.qmul(er, P.I64.div(min_side, {P.I64{0, 2} : P.I64}))
      +ax = P.I64.add(vx, M_math2.qmul(dpx, M_math2.qdiv(r, lp)))
      +ay = P.I64.add(vy, M_math2.qmul(dpy, M_math2.qdiv(r, lp)))
      +bx = P.I64.add(vx, M_math2.qmul(dnx, M_math2.qdiv(r, ln)))
      +by = P.I64.add(vy, M_math2.qmul(dny, M_math2.qdiv(r, ln)))
      +c1x = P.I64.add(ax, M_math2.qmul(P.I64.sub(vx, ax), KAPPA_Q16()))
      +c1y = P.I64.add(ay, M_math2.qmul(P.I64.sub(vy, ay), KAPPA_Q16()))
      +c2x = P.I64.add(bx, M_math2.qmul(P.I64.sub(vx, bx), KAPPA_Q16()))
      +c2y = P.I64.add(by, M_math2.qmul(P.I64.sub(vy, by), KAPPA_Q16()))
      {Corner{ax, ay, bx, by, c1x, c1y, c2x, c2y} : Corner}

def corner_from_pts(+px: P.I64, +py: P.I64, +vx: P.I64, +vy: P.I64, +nx: P.I64, +ny: P.I64, +er: P.I64) -> Corner:
  +dpx = P.I64.sub(px, vx)
  +dpy = P.I64.sub(py, vy)
  +dnx = P.I64.sub(nx, vx)
  +dny = P.I64.sub(ny, vy)
  +lp = M_math2.qsqrt(P.I64.add(M_math2.qmul(dpx, dpx), M_math2.qmul(dpy, dpy)))
  +ln = M_math2.qsqrt(P.I64.add(M_math2.qmul(dnx, dnx), M_math2.qmul(dny, dny)))
  corner_from_pts.if_21((P.I64.is_le(lp, {P.I64{0, 0} : P.I64}) || P.I64.is_le(ln, {P.I64{0, 0} : P.I64})), vx, vy, lp, ln, er, dpx, dpy, dnx, dny)

def spec_vertex.if_26(cond: Bool, +spec: PolySpec) -> P.I64:
  match cond:
    case True{}:
      PolySpec.get_r_outer(spec)
    case False{}:
      PolySpec.get_r_inner(spec)

def spec_vertex.if_25(cond: Bool, +i: P.U64, +spec: PolySpec) -> P.I64:
  match cond:
    case True{}:
      spec_vertex.if_26(P.U64.is_eq(P.U64.mod(i, {P.U64{0, 2} : P.U64}), {P.U64{0, 0} : P.U64}), spec)
    case False{}:
      PolySpec.get_r_outer(spec)

def spec_vertex.unpack_24(tup: P.Tup2<P.I64, P.I64>, +spec: PolySpec, +i: P.U64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+s, +c}:
      +rad = spec_vertex.if_25(PolySpec.get_is_star(spec), i, spec)
      P.Tup2{P.I64.add(PolySpec.get_cx(spec), M_math2.qmul(rad, c)), P.I64.add(PolySpec.get_cy(spec), M_math2.qmul(rad, s))}

def spec_vertex.if_23(cond: Bool, +spec: PolySpec, +idx: P.U64, +n: P.U64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{PolySpec.get_cx(spec), PolySpec.get_cy(spec)}
    case False{}:
      +i = P.U64.mod(idx, n)
      +ang = P.I64.add(P.I64.neg(M_math2.QTR_Q16()), P.I64.div(P.I64.mul(P.I64.from_u64(i), M_math2.TURN_Q16()), P.I64.from_u64(n)))
      spec_vertex.unpack_24(M_math2.sincos_turn(ang), spec, i)

def spec_vertex(+spec: PolySpec, +idx: P.U64) -> P.Tup2<P.I64, P.I64>:
  +n = P.U64.from_u32(PolySpec.get_n_vertices(spec))
  spec_vertex.if_23(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), spec, idx, n)

def spec_corner.if_27(cond: Bool, +n: P.U64, +idx: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(n, {P.U64{0, 1} : P.U64})
    case False{}:
      P.U64.sub(idx, {P.U64{0, 1} : P.U64})

def spec_corner.if_28(cond: Bool, +idx: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.add(idx, {P.U64{0, 1} : P.U64})

def spec_corner.unpack_31(tup: P.Tup2<P.I64, P.I64>, +px: P.I64, +py: P.I64, +vx: P.I64, +vy: P.I64, +spec: PolySpec) -> Corner:
  match tup:
    case P.Tup2{+nx, +ny}:
      corner_from_pts(px, py, vx, vy, nx, ny, PolySpec.get_edge_roundness(spec))

def spec_corner.unpack_30(tup: P.Tup2<P.I64, P.I64>, +spec: PolySpec, +next: P.U64, +vx: P.I64, +vy: P.I64) -> Corner:
  match tup:
    case P.Tup2{+px, +py}:
      spec_corner.unpack_31(spec_vertex(spec, next), px, py, vx, vy, spec)

def spec_corner.unpack_29(tup: P.Tup2<P.I64, P.I64>, +spec: PolySpec, +prev: P.U64, +next: P.U64) -> Corner:
  match tup:
    case P.Tup2{+vx, +vy}:
      spec_corner.unpack_30(spec_vertex(spec, prev), spec, next, vx, vy)

def spec_corner(+spec: PolySpec, +idx: P.U64) -> Corner:
  +n = P.U64.from_u32(PolySpec.get_n_vertices(spec))
  +prev = spec_corner.if_27(P.U64.is_eq(idx, {P.U64{0, 0} : P.U64}), n, idx)
  +next = spec_corner.if_28(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 1} : P.U64}), n), idx)
  spec_corner.unpack_29(spec_vertex(spec, idx), spec, prev, next)

def emit_poly_sharp.while_exit_37(+i: P.U64, +n: P.U64, +spec: PolySpec, +cnt: P.U64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  sclose(out, cnt)

@unsafe def emit_poly_sharp.if_39(cond: Bool, +i: P.U64, +n: P.U64, +_fuel_36: Nat, +spec: PolySpec, +cnt: P.U64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      emit_poly_sharp.while_36(_fuel_36, P.U64.is_lt(i, n), i, n, spec, cnt, out)

def emit_poly_sharp.unpack_38(tup: P.Tup2<P.I64, P.I64>, +cnt: P.U64, +out: List<&2, M_types2.PCmd>, +i: P.U64, +n: P.U64, +_fuel_36: Nat, +spec: PolySpec) -> P.U64:
  match tup:
    case P.Tup2{+x, +y}:
      +cnt = sline(out, cnt, x, y)
      emit_poly_sharp.if_39(P.U64.is_eq(cnt, {P.U64{0, 0} : P.U64}), i, n, _fuel_36, spec, cnt, out)

@unsafe def emit_poly_sharp.while_36(_fuel_36: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +spec: PolySpec, +cnt: P.U64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match _fuel_36 _cond:
    case 0n _:
      emit_poly_sharp.while_exit_37(i, n, spec, cnt, out)
    case 1n+_ False{}:
      emit_poly_sharp.while_exit_37(i, n, spec, cnt, out)
    case 1n+_fuel_36 True{}:
      emit_poly_sharp.unpack_38(spec_vertex(spec, i), cnt, out, i, n, _fuel_36, spec)

def emit_poly_sharp.if_35(cond: Bool, +n: P.U64, +spec: PolySpec, +cnt: P.U64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +i = {P.U64{0, 1} : P.U64}
      emit_poly_sharp.while_36(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, spec, cnt, out)

def emit_poly_sharp.unpack_34(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +spec: PolySpec, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match tup:
    case P.Tup2{+cnt, +ok}:
      emit_poly_sharp.if_35(Bool.not(ok), n, spec, cnt, out)

def emit_poly_sharp.unpack_33(tup: P.Tup2<P.I64, P.I64>, +out: List<&2, M_types2.PCmd>, +n: P.U64, +spec: PolySpec) -> P.U64:
  match tup:
    case P.Tup2{+x0, +y0}:
      emit_poly_sharp.unpack_34(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, x0, y0), n, spec, out)

def emit_poly_sharp.if_32(cond: Bool, +spec: PolySpec, +out: List<&2, M_types2.PCmd>, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      emit_poly_sharp.unpack_33(spec_vertex(spec, {P.U64{0, 0} : P.U64}), out, n, spec)

def emit_poly_sharp(+out: List<&2, M_types2.PCmd>, +spec: PolySpec) -> P.U64:
  +n = P.U64.from_u32(PolySpec.get_n_vertices(spec))
  emit_poly_sharp.if_32(P.U64.is_lt(n, {P.U64{0, 3} : P.U64}), spec, out, n)

def emit_poly_round.if_46(cond: Bool, +out: List<&2, M_types2.PCmd>, +cnt: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      sclose(out, cnt)

def emit_poly_round.while_exit_45(+i: P.U64, +n: P.U64, +spec: PolySpec, +cnt: P.U64, +out: List<&2, M_types2.PCmd>, +c0: Corner) -> P.U64:
  +cnt = sline(out, cnt, Corner.get_ax(c0), Corner.get_ay(c0))
  emit_poly_round.if_46(P.U64.is_eq(cnt, {P.U64{0, 0} : P.U64}), out, cnt)

@unsafe def emit_poly_round.if_48(cond: Bool, +i: P.U64, +n: P.U64, +_fuel_44: Nat, +spec: PolySpec, +cnt: P.U64, +out: List<&2, M_types2.PCmd>, +c0: Corner) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      emit_poly_round.while_44(_fuel_44, P.U64.is_lt(i, n), i, n, spec, cnt, out, c0)

def emit_poly_round.if_47(cond: Bool, +cnt: P.U64, +out: List<&2, M_types2.PCmd>, +c: Corner, +i: P.U64, +n: P.U64, +_fuel_44: Nat, +spec: PolySpec, +c0: Corner) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +cnt = scubic(out, cnt, Corner.get_c1x(c), Corner.get_c1y(c), Corner.get_c2x(c), Corner.get_c2y(c), Corner.get_bx(c), Corner.get_by(c))
      emit_poly_round.if_48(P.U64.is_eq(cnt, {P.U64{0, 0} : P.U64}), i, n, _fuel_44, spec, cnt, out, c0)

@unsafe def emit_poly_round.while_44(_fuel_44: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +spec: PolySpec, +cnt: P.U64, +out: List<&2, M_types2.PCmd>, +c0: Corner) -> P.U64:
  match _fuel_44 _cond:
    case 0n _:
      emit_poly_round.while_exit_45(i, n, spec, cnt, out, c0)
    case 1n+_ False{}:
      emit_poly_round.while_exit_45(i, n, spec, cnt, out, c0)
    case 1n+_fuel_44 True{}:
      +c = spec_corner(spec, i)
      +cnt = sline(out, cnt, Corner.get_ax(c), Corner.get_ay(c))
      emit_poly_round.if_47(P.U64.is_eq(cnt, {P.U64{0, 0} : P.U64}), cnt, out, c, i, n, _fuel_44, spec, c0)

def emit_poly_round.if_43(cond: Bool, +n: P.U64, +spec: PolySpec, +cnt: P.U64, +out: List<&2, M_types2.PCmd>, +c0: Corner) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +i = {P.U64{0, 1} : P.U64}
      emit_poly_round.while_44(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, spec, cnt, out, c0)

def emit_poly_round.if_42(cond: Bool, +cnt: P.U64, +out: List<&2, M_types2.PCmd>, +c0: Corner, +n: P.U64, +spec: PolySpec) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +cnt = scubic(out, cnt, Corner.get_c1x(c0), Corner.get_c1y(c0), Corner.get_c2x(c0), Corner.get_c2y(c0), Corner.get_bx(c0), Corner.get_by(c0))
      emit_poly_round.if_43(P.U64.is_eq(cnt, {P.U64{0, 0} : P.U64}), n, spec, cnt, out, c0)

def emit_poly_round.unpack_41(tup: P.Tup2<P.U64, Bool>, +out: List<&2, M_types2.PCmd>, +c0: Corner, +n: P.U64, +spec: PolySpec) -> P.U64:
  match tup:
    case P.Tup2{+cnt, +ok}:
      emit_poly_round.if_42(Bool.not(ok), cnt, out, c0, n, spec)

def emit_poly_round.if_40(cond: Bool, +spec: PolySpec, +out: List<&2, M_types2.PCmd>, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +c0 = spec_corner(spec, {P.U64{0, 0} : P.U64})
      emit_poly_round.unpack_41(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, Corner.get_ax(c0), Corner.get_ay(c0)), out, c0, n, spec)

def emit_poly_round(+out: List<&2, M_types2.PCmd>, +spec: PolySpec) -> P.U64:
  +n = P.U64.from_u32(PolySpec.get_n_vertices(spec))
  emit_poly_round.if_40(P.U64.is_lt(n, {P.U64{0, 3} : P.U64}), spec, out, n)

def make_polygon.if_50(cond: Bool, +out: List<&2, M_types2.PCmd>, +spec: PolySpec) -> P.U64:
  match cond:
    case True{}:
      emit_poly_sharp(out, spec)
    case False{}:
      emit_poly_round(out, spec)

def make_polygon.if_49(cond: Bool, +edge_roundness: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +sides: U32, +out: List<&2, M_types2.PCmd>) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +er = M_math2.clamp_q16(edge_roundness, {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16())
      +spec = {PolySpec{{False{} : Bool}, cx, cy, r, r, sides, er} : PolySpec}
      +n = make_polygon.if_50(P.I64.is_eq(er, {P.I64{0, 0} : P.I64}), out, spec)
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.sub(cx, r), P.I64.sub(cy, r))

def make_polygon(+out: List<&2, M_types2.PCmd>, +sides: U32, +cx: P.I64, +cy: P.I64, +r: P.I64, +edge_roundness: P.I64) -> M_types2.ShapeOut:
  make_polygon.if_49(((U32.is_lt(sides, {3 : U32}) || U32.is_gt(sides, {1000000 : U32})) || P.I64.is_le(r, {P.I64{0, 0} : P.I64})), edge_roundness, cx, cy, r, sides, out)

def make_star.if_52(cond: Bool, +out: List<&2, M_types2.PCmd>, +spec: PolySpec) -> P.U64:
  match cond:
    case True{}:
      emit_poly_sharp(out, spec)
    case False{}:
      emit_poly_round(out, spec)

def make_star.if_51(cond: Bool, +edge_roundness: P.I64, +outer_r: P.I64, +inner_r: P.I64, +points: U32, +out: List<&2, M_types2.PCmd>) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +er = M_math2.clamp_q16(edge_roundness, {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16())
      +spec = {PolySpec{{True{} : Bool}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, outer_r, inner_r, (points * {2 : U32} : U32), er} : PolySpec}
      +n = make_star.if_52(P.I64.is_eq(er, {P.I64{0, 0} : P.I64}), out, spec)
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, outer_r), P.I64.mul({P.I64{0, 2} : P.I64}, outer_r), P.I64.neg(outer_r), P.I64.neg(outer_r))

def make_star(+out: List<&2, M_types2.PCmd>, +inner_r: P.I64, +outer_r: P.I64, +points: U32, +edge_roundness: P.I64) -> M_types2.ShapeOut:
  make_star.if_51((((U32.is_lt(points, {2 : U32}) || P.I64.is_le(inner_r, {P.I64{0, 0} : P.I64})) || P.I64.is_le(outer_r, {P.I64{0, 0} : P.I64})) || U32.is_gt(points, {1000000 : U32})), edge_roundness, outer_r, inner_r, points, out)

def tri_corner.if_53(cond: Bool, +idx: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 2} : P.U64}
    case False{}:
      P.U64.sub(idx, {P.U64{0, 1} : P.U64})

def tri_corner.if_54(cond: Bool, +idx: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.add(idx, {P.U64{0, 1} : P.U64})

def tri_corner(+xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +idx: P.U64, +er: P.I64) -> Corner:
  +prev = tri_corner.if_53(P.U64.is_eq(idx, {P.U64{0, 0} : P.U64}), idx)
  +next = tri_corner.if_54(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 1} : P.U64}), {P.U64{0, 3} : P.U64}), idx)
  corner_from_pts(P.List.get_i64(xs, P.U64.to_u32(prev)), P.List.get_i64(ys, P.U64.to_u32(prev)), P.List.get_i64(xs, P.U64.to_u32(idx)), P.List.get_i64(ys, P.U64.to_u32(idx)), P.List.get_i64(xs, P.U64.to_u32(next)), P.List.get_i64(ys, P.U64.to_u32(next)), er)

def make_triangle.if_58(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +nn: P.U64, +xsl: List<&2, P.I64>, +ysl: List<&2, P.I64>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = sline(out, nn, P.List.get_i64(xsl, {1 : U32}), P.List.get_i64(ysl, {1 : U32}))
      +n = sline(out, n, P.List.get_i64(xsl, {2 : U32}), P.List.get_i64(ysl, {2 : U32}))
      +n = sclose(out, n)
      shape_ok(n, w, h, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64})

def make_triangle.unpack_57(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +out: List<&2, M_types2.PCmd>, +xsl: List<&2, P.I64>, +ysl: List<&2, P.I64>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match tup:
    case P.Tup2{+nn, +ok}:
      make_triangle.if_58(Bool.not(ok), n, out, nn, xsl, ysl, w, h)

def make_triangle.while_exit_62(+i: P.U64, +n: P.U64, +xsl: List<&2, P.I64>, +ysl: List<&2, P.I64>, +er: P.I64, +out: List<&2, M_types2.PCmd>, +c0: Corner, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  +n = sline(out, n, Corner.get_ax(c0), Corner.get_ay(c0))
  +n = sclose(out, n)
  shape_ok(n, w, h, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64})

def make_triangle.while_61(_fuel_61: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +xsl: List<&2, P.I64>, +ysl: List<&2, P.I64>, +er: P.I64, +out: List<&2, M_types2.PCmd>, +c0: Corner, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match _fuel_61 _cond:
    case 0n _:
      make_triangle.while_exit_62(i, n, xsl, ysl, er, out, c0, w, h)
    case 1n+_ False{}:
      make_triangle.while_exit_62(i, n, xsl, ysl, er, out, c0, w, h)
    case 1n+_fuel_61 True{}:
      +c = tri_corner(xsl, ysl, i, er)
      +n = sline(out, n, Corner.get_ax(c), Corner.get_ay(c))
      +n = scubic(out, n, Corner.get_c1x(c), Corner.get_c1y(c), Corner.get_c2x(c), Corner.get_c2y(c), Corner.get_bx(c), Corner.get_by(c))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      make_triangle.while_61(_fuel_61, (P.U64.is_lt(i, {P.U64{0, 3} : P.U64}) && P.U64.is_ne(n, {P.U64{0, 0} : P.U64})), i, n, xsl, ysl, er, out, c0, w, h)

def make_triangle.if_60(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +nn: P.U64, +c0: Corner, +xsl: List<&2, P.I64>, +ysl: List<&2, P.I64>, +er: P.I64, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = scubic(out, nn, Corner.get_c1x(c0), Corner.get_c1y(c0), Corner.get_c2x(c0), Corner.get_c2y(c0), Corner.get_bx(c0), Corner.get_by(c0))
      +i = {P.U64{0, 1} : P.U64}
      make_triangle.while_61(U32.to_nat(65536), (P.U64.is_lt(i, {P.U64{0, 3} : P.U64}) && P.U64.is_ne(n, {P.U64{0, 0} : P.U64})), i, n, xsl, ysl, er, out, c0, w, h)

def make_triangle.unpack_59(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +out: List<&2, M_types2.PCmd>, +c0: Corner, +xsl: List<&2, P.I64>, +ysl: List<&2, P.I64>, +er: P.I64, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match tup:
    case P.Tup2{+nn, +ok}:
      make_triangle.if_60(Bool.not(ok), n, out, nn, c0, xsl, ysl, er, w, h)

def make_triangle.if_56(cond: Bool, +out: List<&2, M_types2.PCmd>, +xsl: List<&2, P.I64>, +ysl: List<&2, P.I64>, +n: P.U64, +w: P.I64, +h: P.I64, +er: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      make_triangle.unpack_57(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, P.List.get_i64(xsl, {0 : U32}), P.List.get_i64(ysl, {0 : U32})), n, out, xsl, ysl, w, h)
    case False{}:
      +c0 = tri_corner(xsl, ysl, {P.U64{0, 0} : P.U64}, er)
      make_triangle.unpack_59(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, Corner.get_ax(c0), Corner.get_ay(c0)), n, out, c0, xsl, ysl, er, w, h)

def make_triangle.if_55(cond: Bool, +w: P.I64, +h: P.I64, +edge_roundness: P.I64, +out: List<&2, M_types2.PCmd>) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +xs = {Con{P.I64.div(w, {P.I64{0, 2} : P.I64}), Con{w, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}} : List<&2, P.I64>}
      +ys = {Con{{P.I64{0, 0} : P.I64}, Con{h, Con{h, {Nil{} : List<&2, P.I64>}}}} : List<&2, P.I64>}
      +xsl = P.Tup2.get_0(List<&2, P.I64>, List<&2, P.I64>, P.List.split_at(P.I64, xs, {3 : U32}))
      +ysl = P.Tup2.get_0(List<&2, P.I64>, List<&2, P.I64>, P.List.split_at(P.I64, ys, {3 : U32}))
      +er = M_math2.clamp_q16(edge_roundness, {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16())
      +n = {P.U64{0, 0} : P.U64}
      make_triangle.if_56(P.I64.is_eq(er, {P.I64{0, 0} : P.I64}), out, xsl, ysl, n, w, h, er)

def make_triangle(+out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64, +edge_roundness: P.I64) -> M_types2.ShapeOut:
  make_triangle.if_55((P.I64.is_le(w, {P.I64{0, 0} : P.I64}) || P.I64.is_le(h, {P.I64{0, 0} : P.I64})), w, h, edge_roundness, out)

def pie_steps.if_64(cond: Bool, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      POLY_MAX_STEPS()
    case False{}:
      n

def pie_steps.if_63(cond: Bool, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      pie_steps.if_64(P.I64.is_gt(n, POLY_MAX_STEPS()), n)

def pie_steps(+sweep: P.I64) -> P.I64:
  +abs_s = M_math2.abs_i64(sweep)
  +n = P.I64.div(P.I64.sub(P.I64.add(abs_s, ARC_STEP_Q16()), {P.I64{0, 1} : P.I64}), ARC_STEP_Q16())
  pie_steps.if_63(P.I64.is_lt(n, {P.I64{0, 1} : P.I64}), n)

def circle_pt.unpack_65(tup: P.Tup2<P.I64, P.I64>, +cx: P.I64, +r: P.I64, +cy: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+s, +c}:
      P.Tup2{P.I64.add(cx, M_math2.qmul(r, c)), P.I64.add(cy, M_math2.qmul(r, s))}

def circle_pt(+cx: P.I64, +cy: P.I64, +r: P.I64, +angle_turn: P.I64) -> P.Tup2<P.I64, P.I64>:
  circle_pt.unpack_65(M_math2.sincos_turn(angle_turn), cx, r, cy)

def emit_circle_arc_cubics.while_exit_67(+k: P.I64, +steps: P.I64, +a_start: P.I64, +sweep: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +px: P.I64, +py: P.I64, +n: P.U64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  n

def emit_circle_arc_cubics.if_68(cond: Bool, +a_start: P.I64, +sweep: P.I64, +k1: P.I64, +steps: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(a_start, sweep)
    case False{}:
      P.I64.add(a_start, P.I64.div(P.I64.mul(sweep, k1), steps))

def emit_circle_arc_cubics.if_69(cond: Bool, +cx: P.I64, +cy: P.I64, +r: P.I64, +a_start: P.I64, +sweep: P.I64, +a1: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      circle_pt(cx, cy, r, P.I64.add(a_start, sweep))
    case False{}:
      circle_pt(cx, cy, r, a1)

@unsafe def emit_circle_arc_cubics.if_73(cond: Bool, +px: P.I64, +ex: P.I64, +py: P.I64, +ey: P.I64, +k: P.I64, +k1: P.I64, +steps: P.I64, +_fuel_66: Nat, +a_start: P.I64, +sweep: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +n: P.U64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +px = ex
      +py = ey
      +k = k1
      emit_circle_arc_cubics.while_66(_fuel_66, P.I64.is_lt(k, steps), k, steps, a_start, sweep, cx, cy, r, px, py, n, out)

def emit_circle_arc_cubics.unpack_72(tup: P.Tup2<P.I64, P.I64>, +a1: P.I64, +a0: P.I64, +px: P.I64, +r: P.I64, +s0: P.I64, +py: P.I64, +c0: P.I64, +ex: P.I64, +ey: P.I64, +n: P.U64, +out: List<&2, M_types2.PCmd>, +k: P.I64, +k1: P.I64, +steps: P.I64, +_fuel_66: Nat, +a_start: P.I64, +sweep: P.I64, +cx: P.I64, +cy: P.I64) -> P.U64:
  match tup:
    case P.Tup2{+s1, +c1}:
      +da = P.I64.div(M_math2.turn_to_rad_q16(P.I64.sub(a1, a0)), {P.I64{0, 3} : P.I64})
      +c1x = P.I64.add(px, M_math2.qmul(da, P.I64.neg(M_math2.qmul(r, s0))))
      +c1y = P.I64.add(py, M_math2.qmul(da, M_math2.qmul(r, c0)))
      +c2x = P.I64.sub(ex, M_math2.qmul(da, P.I64.neg(M_math2.qmul(r, s1))))
      +c2y = P.I64.sub(ey, M_math2.qmul(da, M_math2.qmul(r, c1)))
      +n = scubic(out, n, c1x, c1y, c2x, c2y, ex, ey)
      emit_circle_arc_cubics.if_73(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), px, ex, py, ey, k, k1, steps, _fuel_66, a_start, sweep, cx, cy, r, n, out)

def emit_circle_arc_cubics.unpack_71(tup: P.Tup2<P.I64, P.I64>, +a1: P.I64, +a0: P.I64, +px: P.I64, +r: P.I64, +py: P.I64, +ex: P.I64, +ey: P.I64, +n: P.U64, +out: List<&2, M_types2.PCmd>, +k: P.I64, +k1: P.I64, +steps: P.I64, +_fuel_66: Nat, +a_start: P.I64, +sweep: P.I64, +cx: P.I64, +cy: P.I64) -> P.U64:
  match tup:
    case P.Tup2{+s0, +c0}:
      emit_circle_arc_cubics.unpack_72(M_math2.sincos_turn(a1), a1, a0, px, r, s0, py, c0, ex, ey, n, out, k, k1, steps, _fuel_66, a_start, sweep, cx, cy)

def emit_circle_arc_cubics.unpack_70(tup: P.Tup2<P.I64, P.I64>, +a0: P.I64, +a1: P.I64, +px: P.I64, +r: P.I64, +py: P.I64, +n: P.U64, +out: List<&2, M_types2.PCmd>, +k: P.I64, +k1: P.I64, +steps: P.I64, +_fuel_66: Nat, +a_start: P.I64, +sweep: P.I64, +cx: P.I64, +cy: P.I64) -> P.U64:
  match tup:
    case P.Tup2{+ex, +ey}:
      emit_circle_arc_cubics.unpack_71(M_math2.sincos_turn(a0), a1, a0, px, r, py, ex, ey, n, out, k, k1, steps, _fuel_66, a_start, sweep, cx, cy)

@unsafe def emit_circle_arc_cubics.while_66(_fuel_66: Nat, _cond: Bool, +k: P.I64, +steps: P.I64, +a_start: P.I64, +sweep: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +px: P.I64, +py: P.I64, +n: P.U64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match _fuel_66 _cond:
    case 0n _:
      emit_circle_arc_cubics.while_exit_67(k, steps, a_start, sweep, cx, cy, r, px, py, n, out)
    case 1n+_ False{}:
      emit_circle_arc_cubics.while_exit_67(k, steps, a_start, sweep, cx, cy, r, px, py, n, out)
    case 1n+_fuel_66 True{}:
      +k1 = P.I64.add(k, {P.I64{0, 1} : P.I64})
      +a0 = P.I64.add(a_start, P.I64.div(P.I64.mul(sweep, k), steps))
      +a1 = emit_circle_arc_cubics.if_68(P.I64.is_ge(k1, steps), a_start, sweep, k1, steps)
      emit_circle_arc_cubics.unpack_70(emit_circle_arc_cubics.if_69(P.I64.is_ge(k1, steps), cx, cy, r, a_start, sweep, a1), a0, a1, px, r, py, n, out, k, k1, steps, _fuel_66, a_start, sweep, cx, cy)

def emit_circle_arc_cubics(+out: List<&2, M_types2.PCmd>, +start_n: P.U64, +cx: P.I64, +cy: P.I64, +r: P.I64, +a_start: P.I64, +sweep: P.I64, +steps: P.I64, +x0: P.I64, +y0: P.I64) -> P.U64:
  +n = start_n
  +px = x0
  +py = y0
  +k = {P.I64{0, 0} : P.I64}
  emit_circle_arc_cubics.while_66(U32.to_nat(65536), P.I64.is_lt(k, steps), k, steps, a_start, sweep, cx, cy, r, px, py, n, out)

def pie_start.if_76(cond: Bool, +out: List<&2, M_types2.PCmd>, +nn: P.U64, +sx: P.I64, +sy: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      sline(out, nn, sx, sy)

def pie_start.unpack_75(tup: P.Tup2<P.U64, Bool>, +out: List<&2, M_types2.PCmd>, +sx: P.I64, +sy: P.I64) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      pie_start.if_76(Bool.not(ok), out, nn, sx, sy)

def pie_start.if_78(cond: Bool, +nn: P.U64) -> P.U64:
  match cond:
    case True{}:
      nn
    case False{}:
      {P.U64{0, 0} : P.U64}

def pie_start.unpack_77(tup: P.Tup2<P.U64, Bool>) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      pie_start.if_78(ok, nn)

def pie_start.if_74(cond: Bool, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +sx: P.I64, +sy: P.I64) -> P.U64:
  match cond:
    case True{}:
      pie_start.unpack_75(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, cx, cy), out, sx, sy)
    case False{}:
      pie_start.unpack_77(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, sx, sy))

def pie_start(+out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +sx: P.I64, +sy: P.I64, +close: Bool) -> P.U64:
  pie_start.if_74(close, out, cx, cy, sx, sy)

def make_pie.if_85(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      +n = sline(out, n, cx, cy)
      +n = sclose(out, n)
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.sub(cx, r), P.I64.sub(cy, r))
    case False{}:
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.sub(cx, r), P.I64.sub(cy, r))

def make_pie.if_84(cond: Bool, +close_to_center: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      make_pie.if_85(close_to_center, n, out, cx, cy, r)

def make_pie.if_83(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +sweep: P.I64, +steps: P.I64, +sx: P.I64, +sy: P.I64, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = emit_circle_arc_cubics(out, n, cx, cy, r, start_angle_q16, sweep, steps, sx, sy)
      make_pie.if_84(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), close_to_center, n, out, cx, cy, r)

def make_pie.unpack_82(tup: P.Tup2<P.I64, P.I64>, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +close_to_center: Bool, +r: P.I64, +start_angle_q16: P.I64, +sweep: P.I64, +steps: P.I64) -> M_types2.ShapeOut:
  match tup:
    case P.Tup2{+sx, +sy}:
      +n = pie_start(out, cx, cy, sx, sy, close_to_center)
      make_pie.if_83(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, cx, cy, r, start_angle_q16, sweep, steps, sx, sy, close_to_center)

def make_pie.if_81(cond: Bool, +sweep: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +out: List<&2, M_types2.PCmd>, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +steps = pie_steps(sweep)
      make_pie.unpack_82(circle_pt(cx, cy, r, start_angle_q16), out, cx, cy, close_to_center, r, start_angle_q16, sweep, steps)

def make_pie.if_91(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      +n = sline(out, n, cx, cy)
      +n = sclose(out, n)
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.sub(cx, r), P.I64.sub(cy, r))
    case False{}:
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.sub(cx, r), P.I64.sub(cy, r))

def make_pie.if_90(cond: Bool, +close_to_center: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      make_pie.if_91(close_to_center, n, out, cx, cy, r)

def make_pie.if_89(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +sweep: P.I64, +steps: P.I64, +sx: P.I64, +sy: P.I64, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = emit_circle_arc_cubics(out, n, cx, cy, r, start_angle_q16, sweep, steps, sx, sy)
      make_pie.if_90(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), close_to_center, n, out, cx, cy, r)

def make_pie.unpack_88(tup: P.Tup2<P.I64, P.I64>, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +close_to_center: Bool, +r: P.I64, +start_angle_q16: P.I64, +sweep: P.I64, +steps: P.I64) -> M_types2.ShapeOut:
  match tup:
    case P.Tup2{+sx, +sy}:
      +n = pie_start(out, cx, cy, sx, sy, close_to_center)
      make_pie.if_89(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, cx, cy, r, start_angle_q16, sweep, steps, sx, sy, close_to_center)

def make_pie.if_87(cond: Bool, +sweep: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +out: List<&2, M_types2.PCmd>, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +steps = pie_steps(sweep)
      make_pie.unpack_88(circle_pt(cx, cy, r, start_angle_q16), out, cx, cy, close_to_center, r, start_angle_q16, sweep, steps)

def make_pie.if_96(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      +n = sline(out, n, cx, cy)
      +n = sclose(out, n)
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.sub(cx, r), P.I64.sub(cy, r))
    case False{}:
      shape_ok(n, P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.mul({P.I64{0, 2} : P.I64}, r), P.I64.sub(cx, r), P.I64.sub(cy, r))

def make_pie.if_95(cond: Bool, +close_to_center: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      make_pie.if_96(close_to_center, n, out, cx, cy, r)

def make_pie.if_94(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +sweep: P.I64, +steps: P.I64, +sx: P.I64, +sy: P.I64, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = emit_circle_arc_cubics(out, n, cx, cy, r, start_angle_q16, sweep, steps, sx, sy)
      make_pie.if_95(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), close_to_center, n, out, cx, cy, r)

def make_pie.unpack_93(tup: P.Tup2<P.I64, P.I64>, +out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +close_to_center: Bool, +r: P.I64, +start_angle_q16: P.I64, +sweep: P.I64, +steps: P.I64) -> M_types2.ShapeOut:
  match tup:
    case P.Tup2{+sx, +sy}:
      +n = pie_start(out, cx, cy, sx, sy, close_to_center)
      make_pie.if_94(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, cx, cy, r, start_angle_q16, sweep, steps, sx, sy, close_to_center)

def make_pie.if_92(cond: Bool, +sweep: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +out: List<&2, M_types2.PCmd>, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +steps = pie_steps(sweep)
      make_pie.unpack_93(circle_pt(cx, cy, r, start_angle_q16), out, cx, cy, close_to_center, r, start_angle_q16, sweep, steps)

def make_pie.if_86(cond: Bool, +sweep: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +out: List<&2, M_types2.PCmd>, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      +sweep = P.I64.neg(M_math2.TURN_Q16())
      make_pie.if_87(P.I64.is_eq(sweep, {P.I64{0, 0} : P.I64}), sweep, cx, cy, r, start_angle_q16, out, close_to_center)
    case False{}:
      make_pie.if_92(P.I64.is_eq(sweep, {P.I64{0, 0} : P.I64}), sweep, cx, cy, r, start_angle_q16, out, close_to_center)

def make_pie.if_80(cond: Bool, +sweep: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +out: List<&2, M_types2.PCmd>, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      +sweep = M_math2.TURN_Q16()
      make_pie.if_81(P.I64.is_eq(sweep, {P.I64{0, 0} : P.I64}), sweep, cx, cy, r, start_angle_q16, out, close_to_center)
    case False{}:
      make_pie.if_86(P.I64.is_lt(sweep, P.I64.neg(M_math2.TURN_Q16())), sweep, cx, cy, r, start_angle_q16, out, close_to_center)

def make_pie.if_79(cond: Bool, +end_angle_q16: P.I64, +start_angle_q16: P.I64, +cx: P.I64, +cy: P.I64, +r: P.I64, +out: List<&2, M_types2.PCmd>, +close_to_center: Bool) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +sweep = P.I64.sub(end_angle_q16, start_angle_q16)
      make_pie.if_80(P.I64.is_gt(sweep, M_math2.TURN_Q16()), sweep, cx, cy, r, start_angle_q16, out, close_to_center)

def make_pie(+out: List<&2, M_types2.PCmd>, +cx: P.I64, +cy: P.I64, +r: P.I64, +start_angle_q16: P.I64, +end_angle_q16: P.I64, +close_to_center: Bool) -> M_types2.ShapeOut:
  make_pie.if_79(P.I64.is_le(r, {P.I64{0, 0} : P.I64}), end_angle_q16, start_angle_q16, cx, cy, r, out, close_to_center)

def heart_cubic(+out: List<&2, M_types2.PCmd>, +n: P.U64, +w: P.I64, +h: P.I64, +c1x: P.I64, +c1y: P.I64, +c2x: P.I64, +c2y: P.I64, +ex: P.I64, +ey: P.I64) -> P.U64:
  +nx = M_math2.qmul(w, c1x)
  +ny = M_math2.qmul(h, c1y)
  +px = M_math2.qmul(w, c2x)
  +py = M_math2.qmul(h, c2y)
  +qx = M_math2.qmul(w, ex)
  +qy = M_math2.qmul(h, ey)
  scubic(out, n, nx, ny, px, py, qx, qy)

def make_heart.if_105(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = sclose(out, n)
      shape_ok(n, w, h, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64})

def make_heart.if_104(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = heart_cubic(out, n, w, h, {P.I64{0, 65536} : P.I64}, {P.I64{0, 42598} : P.I64}, {P.I64{0, 42598} : P.I64}, {P.I64{0, 58982} : P.I64}, {P.I64{0, 32768} : P.I64}, {P.I64{0, 65536} : P.I64})
      make_heart.if_105(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, w, h)

def make_heart.if_103(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = heart_cubic(out, n, w, h, {P.I64{0, 55706} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 65536} : P.I64}, {P.I64{0, 9830} : P.I64}, {P.I64{0, 65536} : P.I64}, {P.I64{0, 22938} : P.I64})
      make_heart.if_104(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, w, h)

def make_heart.if_102(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = heart_cubic(out, n, w, h, {P.I64{0, 34079} : P.I64}, {P.I64{0, 4588} : P.I64}, {P.I64{0, 37356} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 44564} : P.I64}, {P.I64{0, 0} : P.I64})
      make_heart.if_103(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, w, h)

def make_heart.if_101(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = heart_cubic(out, n, w, h, {P.I64{0, 28180} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 31457} : P.I64}, {P.I64{0, 4588} : P.I64}, {P.I64{0, 32768} : P.I64}, {P.I64{0, 9830} : P.I64})
      make_heart.if_102(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, w, h)

def make_heart.if_100(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = heart_cubic(out, n, w, h, {P.I64{0, 0} : P.I64}, {P.I64{0, 9830} : P.I64}, {P.I64{0, 9830} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 20972} : P.I64}, {P.I64{0, 0} : P.I64})
      make_heart.if_101(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, w, h)

def make_heart.if_99(cond: Bool, +n: P.U64, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      +n = heart_cubic(out, n, w, h, {P.I64{0, 22938} : P.I64}, {P.I64{0, 58982} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 42598} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 22938} : P.I64})
      make_heart.if_100(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, out, w, h)

def make_heart.unpack_98(tup: P.Tup2<P.U64, Bool>, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match tup:
    case P.Tup2{+n, +ok}:
      make_heart.if_99(Bool.not(ok), n, out, w, h)

def make_heart.if_97(cond: Bool, +out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  match cond:
    case True{}:
      shape_bad()
    case False{}:
      make_heart.unpack_98(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, M_math2.qmul(w, {P.I64{0, 32768} : P.I64}), h), out, w, h)

def make_heart(+out: List<&2, M_types2.PCmd>, +w: P.I64, +h: P.I64) -> M_types2.ShapeOut:
  make_heart.if_97((P.I64.is_le(w, {P.I64{0, 0} : P.I64}) || P.I64.is_le(h, {P.I64{0, 0} : P.I64})), out, w, h)
