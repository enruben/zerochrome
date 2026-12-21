import Base
import ../../rt/prim.bend as P
import ./math2.bend as M_math2
import ./types2.bend as M_types2

type Seg2 is Data:
  Seg2{x0: P.I64, y0: P.I64, x1: P.I64, y1: P.I64, cum_len: P.I64, cmd_index: U32, subpath: U32}

def Seg2.get_x0(s: Seg2) -> P.I64:
  match s:
    case Seg2{x0, _, _, _, _, _, _}:
      x0

def Seg2.get_y0(s: Seg2) -> P.I64:
  match s:
    case Seg2{_, y0, _, _, _, _, _}:
      y0

def Seg2.get_x1(s: Seg2) -> P.I64:
  match s:
    case Seg2{_, _, x1, _, _, _, _}:
      x1

def Seg2.get_y1(s: Seg2) -> P.I64:
  match s:
    case Seg2{_, _, _, y1, _, _, _}:
      y1

def Seg2.get_cum_len(s: Seg2) -> P.I64:
  match s:
    case Seg2{_, _, _, _, cum_len, _, _}:
      cum_len

def Seg2.get_cmd_index(s: Seg2) -> U32:
  match s:
    case Seg2{_, _, _, _, _, cmd_index, _}:
      cmd_index

def Seg2.get_subpath(s: Seg2) -> U32:
  match s:
    case Seg2{_, _, _, _, _, _, subpath}:
      subpath

type FlattenResult is Data:
  FlattenResult{count: P.U64, total_len: P.I64, closed_count: P.U64, ok: Bool}

def FlattenResult.get_count(s: FlattenResult) -> P.U64:
  match s:
    case FlattenResult{count, _, _, _}:
      count

def FlattenResult.get_total_len(s: FlattenResult) -> P.I64:
  match s:
    case FlattenResult{_, total_len, _, _}:
      total_len

def FlattenResult.get_closed_count(s: FlattenResult) -> P.U64:
  match s:
    case FlattenResult{_, _, closed_count, _}:
      closed_count

def FlattenResult.get_ok(s: FlattenResult) -> Bool:
  match s:
    case FlattenResult{_, _, _, ok}:
      ok

type ArcLutInfo is Data:
  ArcLutInfo{count: P.U64, ok: Bool}

def ArcLutInfo.get_count(s: ArcLutInfo) -> P.U64:
  match s:
    case ArcLutInfo{count, _}:
      count

def ArcLutInfo.get_ok(s: ArcLutInfo) -> Bool:
  match s:
    case ArcLutInfo{_, ok}:
      ok

type FlatState is Data:
  FlatState{n: P.U64, cx: P.I64, cy: P.I64, sx: P.I64, sy: P.I64, has: Bool, cum: P.I64, sub: U32, closed: P.U64, ok: Bool}

def FlatState.get_n(s: FlatState) -> P.U64:
  match s:
    case FlatState{n, _, _, _, _, _, _, _, _, _}:
      n

def FlatState.get_cx(s: FlatState) -> P.I64:
  match s:
    case FlatState{_, cx, _, _, _, _, _, _, _, _}:
      cx

def FlatState.get_cy(s: FlatState) -> P.I64:
  match s:
    case FlatState{_, _, cy, _, _, _, _, _, _, _}:
      cy

def FlatState.get_sx(s: FlatState) -> P.I64:
  match s:
    case FlatState{_, _, _, sx, _, _, _, _, _, _}:
      sx

def FlatState.get_sy(s: FlatState) -> P.I64:
  match s:
    case FlatState{_, _, _, _, sy, _, _, _, _, _}:
      sy

def FlatState.get_has(s: FlatState) -> Bool:
  match s:
    case FlatState{_, _, _, _, _, has, _, _, _, _}:
      has

def FlatState.get_cum(s: FlatState) -> P.I64:
  match s:
    case FlatState{_, _, _, _, _, _, cum, _, _, _}:
      cum

def FlatState.get_sub(s: FlatState) -> U32:
  match s:
    case FlatState{_, _, _, _, _, _, _, sub, _, _}:
      sub

def FlatState.get_closed(s: FlatState) -> P.U64:
  match s:
    case FlatState{_, _, _, _, _, _, _, _, closed, _}:
      closed

def FlatState.get_ok(s: FlatState) -> Bool:
  match s:
    case FlatState{_, _, _, _, _, _, _, _, _, ok}:
      ok

def DEFAULT_FLATTEN_TOL_Q16() -> P.I64:
  {P.I64{0, 16} : P.I64}

def dist_pts(+x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64) -> P.I64:
  +dx = P.I64.sub(x1, x0)
  +dy = P.I64.sub(y1, y0)
  M_math2.qsqrt(P.I64.add(M_math2.qmul(dx, dx), M_math2.qmul(dy, dy)))

def seg_len(+x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64) -> P.I64:
  dist_pts(x0, y0, x1, y1)

def dist_to_line.if_1(cond: Bool, +vx: P.I64, +vy: P.I64, +dx: P.I64, +dy: P.I64, +len2: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_math2.qsqrt(P.I64.add(M_math2.qmul(vx, vx), M_math2.qmul(vy, vy)))
    case False{}:
      +cross = P.I64.sub(M_math2.qmul(dx, vy), M_math2.qmul(dy, vx))
      M_math2.qsqrt(M_math2.qdiv(M_math2.qmul(cross, cross), len2))

def dist_to_line(+px: P.I64, +py: P.I64, +x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64) -> P.I64:
  +dx = P.I64.sub(x1, x0)
  +dy = P.I64.sub(y1, y0)
  +vx = P.I64.sub(px, x0)
  +vy = P.I64.sub(py, y0)
  +len2 = P.I64.add(M_math2.qmul(dx, dx), M_math2.qmul(dy, dy))
  dist_to_line.if_1(P.I64.is_le(len2, {P.I64{0, 0} : P.I64}), vx, vy, dx, dy, len2)

def subdiv_count.while_exit_4(+n: P.I64, +d: P.I64, +tol: P.I64) -> P.I64:
  n

def subdiv_count.while_3(_fuel_3: Nat, _cond: Bool, +n: P.I64, +d: P.I64, +tol: P.I64) -> P.I64:
  match _fuel_3 _cond:
    case 0n _:
      subdiv_count.while_exit_4(n, d, tol)
    case 1n+_ False{}:
      subdiv_count.while_exit_4(n, d, tol)
    case 1n+_fuel_3 True{}:
      +n = P.I64.mul(n, {P.I64{0, 2} : P.I64})
      subdiv_count.while_3(_fuel_3, (P.I64.is_lt(n, {P.I64{0, 2048} : P.I64}) && P.I64.is_gt(P.I64.mul(d, {P.I64{0, 2} : P.I64}), P.I64.mul(P.I64.mul(tol, n), n))), n, d, tol)

def subdiv_count.if_2(cond: Bool, +d: P.I64, +tol: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      +n = {P.I64{0, 1} : P.I64}
      subdiv_count.while_3(U32.to_nat(65536), (P.I64.is_lt(n, {P.I64{0, 2048} : P.I64}) && P.I64.is_gt(P.I64.mul(d, {P.I64{0, 2} : P.I64}), P.I64.mul(P.I64.mul(tol, n), n))), n, d, tol)

def subdiv_count(+d: P.I64, +tol: P.I64) -> P.I64:
  subdiv_count.if_2((P.I64.is_le(d, {P.I64{0, 0} : P.I64}) || P.I64.is_gt(tol, {P.I64{0, 100000000} : P.I64})), d, tol)

def eval_quad_1d(+p0: P.I64, +p1: P.I64, +p2: P.I64, +t: P.I64) -> P.I64:
  +u = P.I64.sub(M_math2.SCALE_Q16(), t)
  +w0 = M_math2.qmul(u, u)
  +w1 = P.I64.mul({P.I64{0, 2} : P.I64}, M_math2.qmul(u, t))
  +w2 = M_math2.qmul(t, t)
  P.I64.add(P.I64.add(M_math2.qmul(w0, p0), M_math2.qmul(w1, p1)), M_math2.qmul(w2, p2))

def eval_cubic_1d(+p0: P.I64, +p1: P.I64, +p2: P.I64, +p3: P.I64, +t: P.I64) -> P.I64:
  +u = P.I64.sub(M_math2.SCALE_Q16(), t)
  +u2 = M_math2.qmul(u, u)
  +t2 = M_math2.qmul(t, t)
  +w0 = M_math2.qmul(u2, u)
  +w1 = P.I64.mul({P.I64{0, 3} : P.I64}, M_math2.qmul(u2, t))
  +w2 = P.I64.mul({P.I64{0, 3} : P.I64}, M_math2.qmul(u, t2))
  +w3 = M_math2.qmul(t2, t)
  P.I64.add(P.I64.add(P.I64.add(M_math2.qmul(w0, p0), M_math2.qmul(w1, p1)), M_math2.qmul(w2, p2)), M_math2.qmul(w3, p3))

def push_seg.if_5(cond: Bool, +st: FlatState, +out: List<&2, Seg2>, +x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64, +next: P.I64, +cmd_index: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out = P.List.set_at(Seg2, out, U32.to_nat(P.U64.to_u32(FlatState.get_n(st))), {Seg2{x0, y0, x1, y1, next, P.U64.to_u32(cmd_index), FlatState.get_sub(st)} : Seg2})
      {True{} : Bool}

def push_seg(+out: List<&2, Seg2>, +st: FlatState, +x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64, +cmd_index: P.U64) -> Bool:
  +l = seg_len(x0, y0, x1, y1)
  +next = P.I64.add(FlatState.get_cum(st), l)
  push_seg.if_5(P.U64.is_ge(FlatState.get_n(st), P.U64.from_u32(P.List.len_u32(Seg2, out))), st, out, x0, y0, x1, y1, next, cmd_index)

def quad_flatness.if_7(cond: Bool, +poly: P.I64, +chord: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(poly, chord)
    case False{}:
      {P.I64{0, 0} : P.I64}

def quad_flatness.if_6(cond: Bool, +d: P.I64, +x0: P.I64, +y0: P.I64, +cx: P.I64, +cy: P.I64, +x1: P.I64, +y1: P.I64) -> P.I64:
  match cond:
    case True{}:
      d
    case False{}:
      +poly = P.I64.add(dist_pts(x0, y0, cx, cy), dist_pts(cx, cy, x1, y1))
      +chord = dist_pts(x0, y0, x1, y1)
      quad_flatness.if_7(P.I64.is_gt(poly, chord), poly, chord)

def quad_flatness(+x0: P.I64, +y0: P.I64, +cx: P.I64, +cy: P.I64, +x1: P.I64, +y1: P.I64) -> P.I64:
  +d = dist_to_line(cx, cy, x0, y0, x1, y1)
  quad_flatness.if_6(P.I64.is_gt(d, {P.I64{0, 0} : P.I64}), d, x0, y0, cx, cy, x1, y1)

def cubic_flatness.if_8(cond: Bool, +d1: P.I64, +d2: P.I64) -> P.I64:
  match cond:
    case True{}:
      d1
    case False{}:
      d2

def cubic_flatness.if_10(cond: Bool, +poly: P.I64, +chord: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(poly, chord)
    case False{}:
      {P.I64{0, 0} : P.I64}

def cubic_flatness.if_9(cond: Bool, +d: P.I64, +x0: P.I64, +y0: P.I64, +c1x: P.I64, +c1y: P.I64, +c2x: P.I64, +c2y: P.I64, +x1: P.I64, +y1: P.I64) -> P.I64:
  match cond:
    case True{}:
      d
    case False{}:
      +poly = P.I64.add(P.I64.add(dist_pts(x0, y0, c1x, c1y), dist_pts(c1x, c1y, c2x, c2y)), dist_pts(c2x, c2y, x1, y1))
      +chord = dist_pts(x0, y0, x1, y1)
      cubic_flatness.if_10(P.I64.is_gt(poly, chord), poly, chord)

def cubic_flatness(+x0: P.I64, +y0: P.I64, +c1x: P.I64, +c1y: P.I64, +c2x: P.I64, +c2y: P.I64, +x1: P.I64, +y1: P.I64) -> P.I64:
  +d1 = dist_to_line(c1x, c1y, x0, y0, x1, y1)
  +d2 = dist_to_line(c2x, c2y, x0, y0, x1, y1)
  +d = cubic_flatness.if_8(P.I64.is_gt(d1, d2), d1, d2)
  cubic_flatness.if_9(P.I64.is_gt(d, {P.I64{0, 0} : P.I64}), d, x0, y0, c1x, c1y, c2x, c2y, x1, y1)

def emit_quad.while_exit_12(+k: P.I64, +n: P.I64, +x1: P.I64, +x0: P.I64, +cx: P.I64, +y1: P.I64, +y0: P.I64, +cy: P.I64, +out: List<&2, Seg2>, +st: FlatState, +ppx: P.I64, +ppy: P.I64, +ci: P.U64) -> Bool:
  {True{} : Bool}

def emit_quad.if_13(cond: Bool, +k: P.I64, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_math2.SCALE_Q16()
    case False{}:
      P.I64.div(P.I64.mul(k, M_math2.SCALE_Q16()), n)

def emit_quad.if_14(cond: Bool, +x1: P.I64, +x0: P.I64, +cx: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      x1
    case False{}:
      eval_quad_1d(x0, cx, x1, t)

def emit_quad.if_15(cond: Bool, +y1: P.I64, +y0: P.I64, +cy: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      y1
    case False{}:
      eval_quad_1d(y0, cy, y1, t)

@unsafe def emit_quad.if_16(cond: Bool, +ppx: P.I64, +nx: P.I64, +ppy: P.I64, +ny: P.I64, +k: P.I64, +n: P.I64, +_fuel_11: Nat, +x1: P.I64, +x0: P.I64, +cx: P.I64, +y1: P.I64, +y0: P.I64, +cy: P.I64, +out: List<&2, Seg2>, +st: FlatState, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ppx = nx
      +ppy = ny
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      emit_quad.while_11(_fuel_11, P.I64.is_le(k, n), k, n, x1, x0, cx, y1, y0, cy, out, st, ppx, ppy, ci)

@unsafe def emit_quad.while_11(_fuel_11: Nat, _cond: Bool, +k: P.I64, +n: P.I64, +x1: P.I64, +x0: P.I64, +cx: P.I64, +y1: P.I64, +y0: P.I64, +cy: P.I64, +out: List<&2, Seg2>, +st: FlatState, +ppx: P.I64, +ppy: P.I64, +ci: P.U64) -> Bool:
  match _fuel_11 _cond:
    case 0n _:
      emit_quad.while_exit_12(k, n, x1, x0, cx, y1, y0, cy, out, st, ppx, ppy, ci)
    case 1n+_ False{}:
      emit_quad.while_exit_12(k, n, x1, x0, cx, y1, y0, cy, out, st, ppx, ppy, ci)
    case 1n+_fuel_11 True{}:
      +t = emit_quad.if_13(P.I64.is_eq(k, n), k, n)
      +nx = emit_quad.if_14(P.I64.is_eq(k, n), x1, x0, cx, t)
      +ny = emit_quad.if_15(P.I64.is_eq(k, n), y1, y0, cy, t)
      emit_quad.if_16(Bool.not(push_seg(out, st, ppx, ppy, nx, ny, ci)), ppx, nx, ppy, ny, k, n, _fuel_11, x1, x0, cx, y1, y0, cy, out, st, ci)

def emit_quad(+out: List<&2, Seg2>, +st: FlatState, +ci: P.U64, +x0: P.I64, +y0: P.I64, +cx: P.I64, +cy: P.I64, +x1: P.I64, +y1: P.I64, +tol: P.I64) -> Bool:
  +d = quad_flatness(x0, y0, cx, cy, x1, y1)
  +n = subdiv_count(d, tol)
  +ppx = x0
  +ppy = y0
  +k = {P.I64{0, 1} : P.I64}
  emit_quad.while_11(U32.to_nat(65536), P.I64.is_le(k, n), k, n, x1, x0, cx, y1, y0, cy, out, st, ppx, ppy, ci)

def emit_cubic.while_exit_18(+k: P.I64, +n: P.I64, +x1: P.I64, +x0: P.I64, +c1x: P.I64, +c2x: P.I64, +y1: P.I64, +y0: P.I64, +c1y: P.I64, +c2y: P.I64, +out: List<&2, Seg2>, +st: FlatState, +ppx: P.I64, +ppy: P.I64, +ci: P.U64) -> Bool:
  {True{} : Bool}

def emit_cubic.if_19(cond: Bool, +k: P.I64, +n: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_math2.SCALE_Q16()
    case False{}:
      P.I64.div(P.I64.mul(k, M_math2.SCALE_Q16()), n)

def emit_cubic.if_20(cond: Bool, +x1: P.I64, +x0: P.I64, +c1x: P.I64, +c2x: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      x1
    case False{}:
      eval_cubic_1d(x0, c1x, c2x, x1, t)

def emit_cubic.if_21(cond: Bool, +y1: P.I64, +y0: P.I64, +c1y: P.I64, +c2y: P.I64, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      y1
    case False{}:
      eval_cubic_1d(y0, c1y, c2y, y1, t)

@unsafe def emit_cubic.if_22(cond: Bool, +ppx: P.I64, +nx: P.I64, +ppy: P.I64, +ny: P.I64, +k: P.I64, +n: P.I64, +_fuel_17: Nat, +x1: P.I64, +x0: P.I64, +c1x: P.I64, +c2x: P.I64, +y1: P.I64, +y0: P.I64, +c1y: P.I64, +c2y: P.I64, +out: List<&2, Seg2>, +st: FlatState, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ppx = nx
      +ppy = ny
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      emit_cubic.while_17(_fuel_17, P.I64.is_le(k, n), k, n, x1, x0, c1x, c2x, y1, y0, c1y, c2y, out, st, ppx, ppy, ci)

@unsafe def emit_cubic.while_17(_fuel_17: Nat, _cond: Bool, +k: P.I64, +n: P.I64, +x1: P.I64, +x0: P.I64, +c1x: P.I64, +c2x: P.I64, +y1: P.I64, +y0: P.I64, +c1y: P.I64, +c2y: P.I64, +out: List<&2, Seg2>, +st: FlatState, +ppx: P.I64, +ppy: P.I64, +ci: P.U64) -> Bool:
  match _fuel_17 _cond:
    case 0n _:
      emit_cubic.while_exit_18(k, n, x1, x0, c1x, c2x, y1, y0, c1y, c2y, out, st, ppx, ppy, ci)
    case 1n+_ False{}:
      emit_cubic.while_exit_18(k, n, x1, x0, c1x, c2x, y1, y0, c1y, c2y, out, st, ppx, ppy, ci)
    case 1n+_fuel_17 True{}:
      +t = emit_cubic.if_19(P.I64.is_eq(k, n), k, n)
      +nx = emit_cubic.if_20(P.I64.is_eq(k, n), x1, x0, c1x, c2x, t)
      +ny = emit_cubic.if_21(P.I64.is_eq(k, n), y1, y0, c1y, c2y, t)
      emit_cubic.if_22(Bool.not(push_seg(out, st, ppx, ppy, nx, ny, ci)), ppx, nx, ppy, ny, k, n, _fuel_17, x1, x0, c1x, c2x, y1, y0, c1y, c2y, out, st, ci)

def emit_cubic(+out: List<&2, Seg2>, +st: FlatState, +ci: P.U64, +x0: P.I64, +y0: P.I64, +c1x: P.I64, +c1y: P.I64, +c2x: P.I64, +c2y: P.I64, +x1: P.I64, +y1: P.I64, +tol: P.I64) -> Bool:
  +d = cubic_flatness(x0, y0, c1x, c1y, c2x, c2y, x1, y1)
  +n = subdiv_count(d, tol)
  +ppx = x0
  +ppy = y0
  +k = {P.I64{0, 1} : P.I64}
  emit_cubic.while_17(U32.to_nat(65536), P.I64.is_le(k, n), k, n, x1, x0, c1x, c2x, y1, y0, c1y, c2y, out, st, ppx, ppy, ci)

def apply_move(+st: FlatState, +x: P.I64, +y: P.I64) -> Unit:
  Unit{}

def apply_line.if_23(cond: Bool, +st: FlatState, +out: List<&2, Seg2>, +c: M_types2.PCmd, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ok = push_seg(out, st, FlatState.get_cx(st), FlatState.get_cy(st), P.List.get_i64(M_types2.PCmd.get_p(c), {0 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {1 : U32}), ci)
      ok

def apply_line(+out: List<&2, Seg2>, +st: FlatState, +c: M_types2.PCmd, +ci: P.U64) -> Bool:
  apply_line.if_23(Bool.not(FlatState.get_has(st)), st, out, c, ci)

def apply_quad.if_24(cond: Bool, +st: FlatState, +out: List<&2, Seg2>, +ci: P.U64, +c: M_types2.PCmd, +tol: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ok = emit_quad(out, st, ci, FlatState.get_cx(st), FlatState.get_cy(st), P.List.get_i64(M_types2.PCmd.get_p(c), {0 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {1 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {2 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {3 : U32}), tol)
      ok

def apply_quad(+out: List<&2, Seg2>, +st: FlatState, +c: M_types2.PCmd, +ci: P.U64, +tol: P.I64) -> Bool:
  apply_quad.if_24(Bool.not(FlatState.get_has(st)), st, out, ci, c, tol)

def apply_cubic.if_25(cond: Bool, +st: FlatState, +out: List<&2, Seg2>, +ci: P.U64, +c: M_types2.PCmd, +tol: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ok = emit_cubic(out, st, ci, FlatState.get_cx(st), FlatState.get_cy(st), P.List.get_i64(M_types2.PCmd.get_p(c), {0 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {1 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {2 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {3 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {4 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {5 : U32}), tol)
      ok

def apply_cubic(+out: List<&2, Seg2>, +st: FlatState, +c: M_types2.PCmd, +ci: P.U64, +tol: P.I64) -> Bool:
  apply_cubic.if_25(Bool.not(FlatState.get_has(st)), st, out, ci, c, tol)

def apply_close.if_26(cond: Bool, +st: FlatState, +out: List<&2, Seg2>, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ok = push_seg(out, st, FlatState.get_cx(st), FlatState.get_cy(st), FlatState.get_sx(st), FlatState.get_sy(st), ci)
      ok

def apply_close(+out: List<&2, Seg2>, +st: FlatState, +ci: P.U64) -> Bool:
  apply_close.if_26(Bool.not(FlatState.get_has(st)), st, out, ci)

def flatten_path.if_27(cond: Bool, +tol_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      tol_q16

def flatten_path.while_exit_29(+i: P.U64, +cmds: List<&2, M_types2.PCmd>, +st: FlatState, +segs: List<&2, Seg2>, +tol: P.I64) -> FlattenResult:
  {FlattenResult{FlatState.get_n(st), FlatState.get_cum(st), FlatState.get_closed(st), FlatState.get_ok(st)} : FlattenResult}

@unsafe def flatten_path.if_34(cond: Bool, +segs: List<&2, Seg2>, +st: FlatState, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_28: Nat, +tol: P.I64) -> FlattenResult:
  match cond:
    case True{}:
      _ = apply_close(segs, {FlatState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {0 : U32}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : FlatState}, i)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      flatten_path.while_28(_fuel_28, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))) && FlatState.get_ok(st)), i, cmds, st, segs, tol)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      flatten_path.while_28(_fuel_28, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))) && FlatState.get_ok(st)), i, cmds, st, segs, tol)

@unsafe def flatten_path.if_33(cond: Bool, +segs: List<&2, Seg2>, +st: FlatState, +c: M_types2.PCmd, +i: P.U64, +tol: P.I64, +cmds: List<&2, M_types2.PCmd>, +_fuel_28: Nat) -> FlattenResult:
  match cond:
    case True{}:
      _ = apply_cubic(segs, {FlatState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {0 : U32}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : FlatState}, c, i, tol)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      flatten_path.while_28(_fuel_28, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))) && FlatState.get_ok(st)), i, cmds, st, segs, tol)
    case False{}:
      flatten_path.if_34(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_CLOSE()), segs, st, i, cmds, _fuel_28, tol)

@unsafe def flatten_path.if_32(cond: Bool, +segs: List<&2, Seg2>, +st: FlatState, +c: M_types2.PCmd, +i: P.U64, +tol: P.I64, +cmds: List<&2, M_types2.PCmd>, +_fuel_28: Nat) -> FlattenResult:
  match cond:
    case True{}:
      _ = apply_quad(segs, {FlatState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {0 : U32}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : FlatState}, c, i, tol)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      flatten_path.while_28(_fuel_28, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))) && FlatState.get_ok(st)), i, cmds, st, segs, tol)
    case False{}:
      flatten_path.if_33(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_CUBIC()), segs, st, c, i, tol, cmds, _fuel_28)

@unsafe def flatten_path.if_31(cond: Bool, +segs: List<&2, Seg2>, +st: FlatState, +c: M_types2.PCmd, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_28: Nat, +tol: P.I64) -> FlattenResult:
  match cond:
    case True{}:
      _ = apply_line(segs, {FlatState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {0 : U32}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : FlatState}, c, i)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      flatten_path.while_28(_fuel_28, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))) && FlatState.get_ok(st)), i, cmds, st, segs, tol)
    case False{}:
      flatten_path.if_32(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_QUAD()), segs, st, c, i, tol, cmds, _fuel_28)

@unsafe def flatten_path.if_30(cond: Bool, +st: FlatState, +c: M_types2.PCmd, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_28: Nat, +segs: List<&2, Seg2>, +tol: P.I64) -> FlattenResult:
  match cond:
    case True{}:
      _ = apply_move({FlatState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {0 : U32}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : FlatState}, P.List.get_i64(M_types2.PCmd.get_p(c), {0 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {1 : U32}))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      flatten_path.while_28(_fuel_28, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))) && FlatState.get_ok(st)), i, cmds, st, segs, tol)
    case False{}:
      flatten_path.if_31(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_LINE()), segs, st, c, i, cmds, _fuel_28, tol)

@unsafe def flatten_path.while_28(_fuel_28: Nat, _cond: Bool, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +st: FlatState, +segs: List<&2, Seg2>, +tol: P.I64) -> FlattenResult:
  match _fuel_28 _cond:
    case 0n _:
      flatten_path.while_exit_29(i, cmds, st, segs, tol)
    case 1n+_ False{}:
      flatten_path.while_exit_29(i, cmds, st, segs, tol)
    case 1n+_fuel_28 True{}:
      +c = P.List.get_or(M_types2.PCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})
      flatten_path.if_30(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_MOVE()), st, c, i, cmds, _fuel_28, segs, tol)

def flatten_path(+cmds: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +tol_q16: P.I64) -> FlattenResult:
  +tol = flatten_path.if_27(P.I64.is_lt(tol_q16, {P.I64{0, 1} : P.I64}), tol_q16)
  +st = {FlatState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {P.I64{0, 0} : P.I64}, {0 : U32}, {P.U64{0, 0} : P.U64}, {True{} : Bool}} : FlatState}
  +i = {P.U64{0, 0} : P.U64}
  flatten_path.while_28(U32.to_nat(65536), (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))) && FlatState.get_ok(st)), i, cmds, st, segs, tol)

def find_seg.if_37(cond: Bool, +count: P.U64, +lo: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(count, {P.U64{0, 1} : P.U64})
    case False{}:
      lo

def find_seg.while_exit_36(+lo: P.U64, +hi: P.U64, +segs: List<&2, Seg2>, +length_q16: P.I64, +count: P.U64) -> P.U64:
  find_seg.if_37(P.U64.is_ge(lo, count), count, lo)

@unsafe def find_seg.if_38(cond: Bool, +lo: P.U64, +mid: P.U64, +hi: P.U64, +_fuel_35: Nat, +segs: List<&2, Seg2>, +length_q16: P.I64, +count: P.U64) -> P.U64:
  match cond:
    case True{}:
      +lo = P.U64.add(mid, {P.U64{0, 1} : P.U64})
      find_seg.while_35(_fuel_35, P.U64.is_lt(lo, hi), lo, hi, segs, length_q16, count)
    case False{}:
      +hi = mid
      find_seg.while_35(_fuel_35, P.U64.is_lt(lo, hi), lo, hi, segs, length_q16, count)

@unsafe def find_seg.while_35(_fuel_35: Nat, _cond: Bool, +lo: P.U64, +hi: P.U64, +segs: List<&2, Seg2>, +length_q16: P.I64, +count: P.U64) -> P.U64:
  match _fuel_35 _cond:
    case 0n _:
      find_seg.while_exit_36(lo, hi, segs, length_q16, count)
    case 1n+_ False{}:
      find_seg.while_exit_36(lo, hi, segs, length_q16, count)
    case 1n+_fuel_35 True{}:
      +mid = P.U64.add(lo, P.U64.div(P.U64.sub(hi, lo), {P.U64{0, 2} : P.U64}))
      find_seg.if_38(P.I64.is_lt(Seg2.get_cum_len(P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(mid)), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})), length_q16), lo, mid, hi, _fuel_35, segs, length_q16, count)

def find_seg(+segs: List<&2, Seg2>, +count: P.U64, +length_q16: P.I64) -> P.U64:
  +lo = {P.U64{0, 0} : P.U64}
  +hi = count
  find_seg.while_35(U32.to_nat(65536), P.U64.is_lt(lo, hi), lo, hi, segs, length_q16, count)

def point_tuple.if_40(cond: Bool, +segs: List<&2, Seg2>, +count: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(Seg2, segs))
    case False{}:
      count

def point_tuple.if_43(cond: Bool, +segs: List<&2, Seg2>, +idx: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      Seg2.get_cum_len(P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(P.U64.sub(idx, {P.U64{0, 1} : P.U64}))), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2}))

def point_tuple.if_44(cond: Bool, +length_q16: P.I64, +prev: P.I64, +sl: P.I64, +t: P.I64, +s: Seg2) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      +rel = M_math2.clamp_q16(P.I64.sub(length_q16, prev), {P.I64{0, 0} : P.I64}, sl)
      +t = P.I64.div(P.I64.mul(rel, M_math2.SCALE_Q16()), sl)
      +x = P.I64.add(Seg2.get_x0(s), M_math2.qmul(P.I64.sub(Seg2.get_x1(s), Seg2.get_x0(s)), t))
      +y = P.I64.add(Seg2.get_y0(s), M_math2.qmul(P.I64.sub(Seg2.get_y1(s), Seg2.get_y0(s)), t))
      P.Tup3{x, y, {True{} : Bool}}
    case False{}:
      +x = P.I64.add(Seg2.get_x0(s), M_math2.qmul(P.I64.sub(Seg2.get_x1(s), Seg2.get_x0(s)), t))
      +y = P.I64.add(Seg2.get_y0(s), M_math2.qmul(P.I64.sub(Seg2.get_y1(s), Seg2.get_y0(s)), t))
      P.Tup3{x, y, {True{} : Bool}}

def point_tuple.if_42(cond: Bool, +segs: List<&2, Seg2>, +n: P.U64, +length_q16: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup3{Seg2.get_x1(P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(P.U64.sub(n, {P.U64{0, 1} : P.U64}))), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})), Seg2.get_y1(P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(P.U64.sub(n, {P.U64{0, 1} : P.U64}))), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})), {True{} : Bool}}
    case False{}:
      +idx = find_seg(segs, n, length_q16)
      +s = P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(idx)), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})
      +prev = point_tuple.if_43(P.U64.is_eq(idx, {P.U64{0, 0} : P.U64}), segs, idx)
      +sl = P.I64.sub(Seg2.get_cum_len(s), prev)
      +t = {P.I64{0, 0} : P.I64}
      point_tuple.if_44(P.I64.is_gt(sl, {P.I64{0, 0} : P.I64}), length_q16, prev, sl, t, s)

def point_tuple.if_41(cond: Bool, +segs: List<&2, Seg2>, +length_q16: P.I64, +total_len: P.I64, +n: P.U64) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup3{Seg2.get_x0(P.List.get_or(Seg2, segs, U32.to_nat({0 : U32}), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})), Seg2.get_y0(P.List.get_or(Seg2, segs, U32.to_nat({0 : U32}), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})), {True{} : Bool}}
    case False{}:
      point_tuple.if_42(P.I64.is_ge(length_q16, total_len), segs, n, length_q16)

def point_tuple.if_39(cond: Bool, +count: P.U64, +segs: List<&2, Seg2>, +length_q16: P.I64, +total_len: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      +n = point_tuple.if_40(P.U64.is_gt(count, P.U64.from_u32(P.List.len_u32(Seg2, segs))), segs, count)
      point_tuple.if_41(P.I64.is_le(length_q16, {P.I64{0, 0} : P.I64}), segs, length_q16, total_len, n)

def point_tuple(+segs: List<&2, Seg2>, +count: P.U64, +total_len: P.I64, +length_q16: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  point_tuple.if_39((P.U64.is_eq(count, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(Seg2, segs)), {P.U64{0, 0} : P.U64})), count, segs, length_q16, total_len)

def get_point_at_length.if_47(cond: Bool, +out_xy: List<&2, P.I64>, +x: P.I64, +y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({0 : U32}), x)
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({1 : U32}), y)
      {True{} : Bool}

def get_point_at_length.unpack_46(tup: P.Tup3<P.I64, P.I64, Bool>, +out_xy: List<&2, P.I64>) -> Bool:
  match tup:
    case P.Tup3{+x, +y, +ok}:
      get_point_at_length.if_47(Bool.not(ok), out_xy, x, y)

def get_point_at_length.if_45(cond: Bool, +segs: List<&2, Seg2>, +count: P.U64, +total_len: P.I64, +length_q16: P.I64, +out_xy: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      get_point_at_length.unpack_46(point_tuple(segs, count, total_len, length_q16), out_xy)

def get_point_at_length(+segs: List<&2, Seg2>, +count: P.U64, +total_len: P.I64, +length_q16: P.I64, +out_xy: List<&2, P.I64>) -> Bool:
  get_point_at_length.if_45(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_xy)), {P.U64{0, 2} : P.U64}), segs, count, total_len, length_q16, out_xy)

def get_tangent_at_length.if_49(cond: Bool, +segs: List<&2, Seg2>, +count: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(Seg2, segs))
    case False{}:
      count

def get_tangent_at_length.if_56(cond: Bool, +out_tan: List<&2, P.I64>, +dx: P.I64, +len: P.I64, +dy: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out_tan = P.List.set_at(P.I64, out_tan, U32.to_nat({0 : U32}), M_math2.qdiv(dx, len))
      +out_tan = P.List.set_at(P.I64, out_tan, U32.to_nat({1 : U32}), M_math2.qdiv(dy, len))
      {True{} : Bool}

def get_tangent_at_length.if_55(cond: Bool, +segs: List<&2, Seg2>, +found: P.U64, +out_tan: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +s = P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(found)), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})
      +dx = P.I64.sub(Seg2.get_x1(s), Seg2.get_x0(s))
      +dy = P.I64.sub(Seg2.get_y1(s), Seg2.get_y0(s))
      +len = M_math2.qsqrt(P.I64.add(M_math2.qmul(dx, dx), M_math2.qmul(dy, dy)))
      get_tangent_at_length.if_56(P.I64.is_le(len, {P.I64{0, 0} : P.I64}), out_tan, dx, len, dy)

def get_tangent_at_length.while_exit_54(+j: P.U64, +segs: List<&2, Seg2>, +found: P.U64, +n: P.U64, +out_tan: List<&2, P.I64>) -> Bool:
  get_tangent_at_length.if_55(P.U64.is_ge(found, n), segs, found, out_tan)

@unsafe def get_tangent_at_length.if_57(cond: Bool, +found: P.U64, +j: P.U64, +segs: List<&2, Seg2>, +n: P.U64, +out_tan: List<&2, P.I64>, +_fuel_53: Nat) -> Bool:
  match cond:
    case True{}:
      +found = j
      get_tangent_at_length.while_exit_54(j, segs, found, n, out_tan)
    case False{}:
      get_tangent_at_length.while_53(_fuel_53, P.U64.is_gt(j, {P.U64{0, 0} : P.U64}), j, segs, found, n, out_tan)

@unsafe def get_tangent_at_length.while_53(_fuel_53: Nat, _cond: Bool, +j: P.U64, +segs: List<&2, Seg2>, +found: P.U64, +n: P.U64, +out_tan: List<&2, P.I64>) -> Bool:
  match _fuel_53 _cond:
    case 0n _:
      get_tangent_at_length.while_exit_54(j, segs, found, n, out_tan)
    case 1n+_ False{}:
      get_tangent_at_length.while_exit_54(j, segs, found, n, out_tan)
    case 1n+_fuel_53 True{}:
      +j = P.U64.sub(j, {P.U64{0, 1} : P.U64})
      +s = P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(j)), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})
      get_tangent_at_length.if_57((P.I64.is_ne(Seg2.get_x1(s), Seg2.get_x0(s)) || P.I64.is_ne(Seg2.get_y1(s), Seg2.get_y0(s))), found, j, segs, n, out_tan, _fuel_53)

def get_tangent_at_length.if_59(cond: Bool, +out_tan: List<&2, P.I64>, +dx: P.I64, +len: P.I64, +dy: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out_tan = P.List.set_at(P.I64, out_tan, U32.to_nat({0 : U32}), M_math2.qdiv(dx, len))
      +out_tan = P.List.set_at(P.I64, out_tan, U32.to_nat({1 : U32}), M_math2.qdiv(dy, len))
      {True{} : Bool}

def get_tangent_at_length.if_58(cond: Bool, +segs: List<&2, Seg2>, +found: P.U64, +out_tan: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +s = P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(found)), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})
      +dx = P.I64.sub(Seg2.get_x1(s), Seg2.get_x0(s))
      +dy = P.I64.sub(Seg2.get_y1(s), Seg2.get_y0(s))
      +len = M_math2.qsqrt(P.I64.add(M_math2.qmul(dx, dx), M_math2.qmul(dy, dy)))
      get_tangent_at_length.if_59(P.I64.is_le(len, {P.I64{0, 0} : P.I64}), out_tan, dx, len, dy)

def get_tangent_at_length.if_52(cond: Bool, +idx: P.U64, +segs: List<&2, Seg2>, +found: P.U64, +n: P.U64, +out_tan: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +j = idx
      get_tangent_at_length.while_53(U32.to_nat(65536), P.U64.is_gt(j, {P.U64{0, 0} : P.U64}), j, segs, found, n, out_tan)
    case False{}:
      get_tangent_at_length.if_58(P.U64.is_ge(found, n), segs, found, out_tan)

def get_tangent_at_length.while_exit_51(+k: P.U64, +n: P.U64, +segs: List<&2, Seg2>, +found: P.U64, +idx: P.U64, +out_tan: List<&2, P.I64>) -> Bool:
  get_tangent_at_length.if_52(P.U64.is_eq(found, n), idx, segs, found, n, out_tan)

@unsafe def get_tangent_at_length.if_60(cond: Bool, +found: P.U64, +k: P.U64, +n: P.U64, +segs: List<&2, Seg2>, +idx: P.U64, +out_tan: List<&2, P.I64>, +_fuel_50: Nat) -> Bool:
  match cond:
    case True{}:
      +found = k
      get_tangent_at_length.while_exit_51(k, n, segs, found, idx, out_tan)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      get_tangent_at_length.while_50(_fuel_50, P.U64.is_lt(k, n), k, n, segs, found, idx, out_tan)

@unsafe def get_tangent_at_length.while_50(_fuel_50: Nat, _cond: Bool, +k: P.U64, +n: P.U64, +segs: List<&2, Seg2>, +found: P.U64, +idx: P.U64, +out_tan: List<&2, P.I64>) -> Bool:
  match _fuel_50 _cond:
    case 0n _:
      get_tangent_at_length.while_exit_51(k, n, segs, found, idx, out_tan)
    case 1n+_ False{}:
      get_tangent_at_length.while_exit_51(k, n, segs, found, idx, out_tan)
    case 1n+_fuel_50 True{}:
      +s = P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(k)), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})
      get_tangent_at_length.if_60((P.I64.is_ne(Seg2.get_x1(s), Seg2.get_x0(s)) || P.I64.is_ne(Seg2.get_y1(s), Seg2.get_y0(s))), found, k, n, segs, idx, out_tan, _fuel_50)

def get_tangent_at_length.if_48(cond: Bool, +count: P.U64, +segs: List<&2, Seg2>, +length_q16: P.I64, +total_len: P.I64, +out_tan: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +n = get_tangent_at_length.if_49(P.U64.is_gt(count, P.U64.from_u32(P.List.len_u32(Seg2, segs))), segs, count)
      +l = M_math2.clamp_q16(length_q16, {P.I64{0, 0} : P.I64}, P.I64.sub(total_len, {P.I64{0, 1} : P.I64}))
      +idx = find_seg(segs, n, l)
      +found = n
      +k = idx
      get_tangent_at_length.while_50(U32.to_nat(65536), P.U64.is_lt(k, n), k, n, segs, found, idx, out_tan)

def get_tangent_at_length(+segs: List<&2, Seg2>, +count: P.U64, +total_len: P.I64, +length_q16: P.I64, +out_tan: List<&2, P.I64>) -> Bool:
  get_tangent_at_length.if_48((((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_tan)), {P.U64{0, 2} : P.U64}) || P.U64.is_eq(count, {P.U64{0, 0} : P.U64})) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(Seg2, segs)), {P.U64{0, 0} : P.U64})) || P.I64.is_le(total_len, {P.I64{0, 0} : P.I64})), count, segs, length_q16, total_len, out_tan)

def get_path_length.if_61(cond: Bool, +r: FlattenResult) -> P.I64:
  match cond:
    case True{}:
      FlattenResult.get_total_len(r)
    case False{}:
      {P.I64{0, 0} : P.I64}

def get_path_length(+cmds: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>) -> P.I64:
  +r = flatten_path(cmds, segs, DEFAULT_FLATTEN_TOL_Q16())
  get_path_length.if_61(FlattenResult.get_ok(r), r)

def path_point_at_length.if_62(cond: Bool, +segs: List<&2, Seg2>, +r: FlattenResult, +length_q16: P.I64, +out_xy: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      get_point_at_length(segs, FlattenResult.get_count(r), FlattenResult.get_total_len(r), length_q16, out_xy)

def path_point_at_length(+cmds: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +length_q16: P.I64, +out_xy: List<&2, P.I64>) -> Bool:
  +r = flatten_path(cmds, segs, DEFAULT_FLATTEN_TOL_Q16())
  path_point_at_length.if_62(Bool.not(FlattenResult.get_ok(r)), segs, r, length_q16, out_xy)

def path_tangent_at_length.if_63(cond: Bool, +segs: List<&2, Seg2>, +r: FlattenResult, +length_q16: P.I64, +out_tan: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      get_tangent_at_length(segs, FlattenResult.get_count(r), FlattenResult.get_total_len(r), length_q16, out_tan)

def path_tangent_at_length(+cmds: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +length_q16: P.I64, +out_tan: List<&2, P.I64>) -> Bool:
  +r = flatten_path(cmds, segs, DEFAULT_FLATTEN_TOL_Q16())
  path_tangent_at_length.if_63(Bool.not(FlattenResult.get_ok(r)), segs, r, length_q16, out_tan)

def build_arc_lut.if_64(cond: Bool, +segs: List<&2, Seg2>, +count: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(Seg2, segs))
    case False{}:
      count

def build_arc_lut.while_exit_68(+k: P.U64, +n: P.U64, +segs: List<&2, Seg2>, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +lens: List<&2, P.I64>, +total: P.U64) -> ArcLutInfo:
  {ArcLutInfo{total, {True{} : Bool}} : ArcLutInfo}

def build_arc_lut.while_67(_fuel_67: Nat, _cond: Bool, +k: P.U64, +n: P.U64, +segs: List<&2, Seg2>, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +lens: List<&2, P.I64>, +total: P.U64) -> ArcLutInfo:
  match _fuel_67 _cond:
    case 0n _:
      build_arc_lut.while_exit_68(k, n, segs, xs, ys, lens, total)
    case 1n+_ False{}:
      build_arc_lut.while_exit_68(k, n, segs, xs, ys, lens, total)
    case 1n+_fuel_67 True{}:
      +s = P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(k)), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})
      +xs = P.List.set_at(P.I64, xs, U32.to_nat(P.U64.to_u32(P.U64.add(k, {P.U64{0, 1} : P.U64}))), Seg2.get_x1(s))
      +ys = P.List.set_at(P.I64, ys, U32.to_nat(P.U64.to_u32(P.U64.add(k, {P.U64{0, 1} : P.U64}))), Seg2.get_y1(s))
      +lens = P.List.set_at(P.I64, lens, U32.to_nat(P.U64.to_u32(P.U64.add(k, {P.U64{0, 1} : P.U64}))), Seg2.get_cum_len(s))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      build_arc_lut.while_67(_fuel_67, P.U64.is_lt(k, n), k, n, segs, xs, ys, lens, total)

def build_arc_lut.if_66(cond: Bool, +xs: List<&2, P.I64>, +segs: List<&2, Seg2>, +ys: List<&2, P.I64>, +lens: List<&2, P.I64>, +n: P.U64, +total: P.U64) -> ArcLutInfo:
  match cond:
    case True{}:
      {ArcLutInfo{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : ArcLutInfo}
    case False{}:
      +xs = P.List.set_at(P.I64, xs, U32.to_nat({0 : U32}), Seg2.get_x0(P.List.get_or(Seg2, segs, U32.to_nat({0 : U32}), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})))
      +ys = P.List.set_at(P.I64, ys, U32.to_nat({0 : U32}), Seg2.get_y0(P.List.get_or(Seg2, segs, U32.to_nat({0 : U32}), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})))
      +lens = P.List.set_at(P.I64, lens, U32.to_nat({0 : U32}), {P.I64{0, 0} : P.I64})
      +k = {P.U64{0, 0} : P.U64}
      build_arc_lut.while_67(U32.to_nat(65536), P.U64.is_lt(k, n), k, n, segs, xs, ys, lens, total)

def build_arc_lut.if_65(cond: Bool, +n: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +lens: List<&2, P.I64>, +segs: List<&2, Seg2>) -> ArcLutInfo:
  match cond:
    case True{}:
      {ArcLutInfo{{P.U64{0, 0} : P.U64}, {True{} : Bool}} : ArcLutInfo}
    case False{}:
      +total = P.U64.add(n, {P.U64{0, 1} : P.U64})
      build_arc_lut.if_66(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, xs)), total) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, ys)), total)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, lens)), total)), xs, segs, ys, lens, n, total)

def build_arc_lut(+segs: List<&2, Seg2>, +count: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +lens: List<&2, P.I64>) -> ArcLutInfo:
  +n = build_arc_lut.if_64(P.U64.is_gt(count, P.U64.from_u32(P.List.len_u32(Seg2, segs))), segs, count)
  build_arc_lut.if_65(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, xs, ys, lens, segs)

def lut_point_at_length.if_74(cond: Bool, +length_q16: P.I64, +lens: List<&2, P.I64>, +p: P.U64, +span: P.I64, +t: P.I64, +out_xy: List<&2, P.I64>, +xs: List<&2, P.I64>, +k: P.U64, +ys: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +rel = M_math2.clamp_q16(P.I64.sub(length_q16, P.List.get_i64(lens, P.U64.to_u32(p))), {P.I64{0, 0} : P.I64}, span)
      +t = P.I64.div(P.I64.mul(rel, M_math2.SCALE_Q16()), span)
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({0 : U32}), P.I64.add(P.List.get_i64(xs, P.U64.to_u32(p)), M_math2.qmul(P.I64.sub(P.List.get_i64(xs, P.U64.to_u32(k)), P.List.get_i64(xs, P.U64.to_u32(p))), t)))
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({1 : U32}), P.I64.add(P.List.get_i64(ys, P.U64.to_u32(p)), M_math2.qmul(P.I64.sub(P.List.get_i64(ys, P.U64.to_u32(k)), P.List.get_i64(ys, P.U64.to_u32(p))), t)))
      {True{} : Bool}
    case False{}:
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({0 : U32}), P.I64.add(P.List.get_i64(xs, P.U64.to_u32(p)), M_math2.qmul(P.I64.sub(P.List.get_i64(xs, P.U64.to_u32(k)), P.List.get_i64(xs, P.U64.to_u32(p))), t)))
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({1 : U32}), P.I64.add(P.List.get_i64(ys, P.U64.to_u32(p)), M_math2.qmul(P.I64.sub(P.List.get_i64(ys, P.U64.to_u32(k)), P.List.get_i64(ys, P.U64.to_u32(p))), t)))
      {True{} : Bool}

def lut_point_at_length.while_exit_73(+lo: P.U64, +hi: P.U64, +lens: List<&2, P.I64>, +length_q16: P.I64, +out_xy: List<&2, P.I64>, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>) -> Bool:
  +k = lo
  +p = P.U64.sub(k, {P.U64{0, 1} : P.U64})
  +span = P.I64.sub(P.List.get_i64(lens, P.U64.to_u32(k)), P.List.get_i64(lens, P.U64.to_u32(p)))
  +t = {P.I64{0, 0} : P.I64}
  lut_point_at_length.if_74(P.I64.is_gt(span, {P.I64{0, 0} : P.I64}), length_q16, lens, p, span, t, out_xy, xs, k, ys)

@unsafe def lut_point_at_length.if_75(cond: Bool, +hi: P.U64, +mid: P.U64, +lo: P.U64, +_fuel_72: Nat, +lens: List<&2, P.I64>, +length_q16: P.I64, +out_xy: List<&2, P.I64>, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +hi = mid
      lut_point_at_length.while_72(_fuel_72, P.U64.is_lt(lo, hi), lo, hi, lens, length_q16, out_xy, xs, ys)
    case False{}:
      +lo = P.U64.add(mid, {P.U64{0, 1} : P.U64})
      lut_point_at_length.while_72(_fuel_72, P.U64.is_lt(lo, hi), lo, hi, lens, length_q16, out_xy, xs, ys)

@unsafe def lut_point_at_length.while_72(_fuel_72: Nat, _cond: Bool, +lo: P.U64, +hi: P.U64, +lens: List<&2, P.I64>, +length_q16: P.I64, +out_xy: List<&2, P.I64>, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>) -> Bool:
  match _fuel_72 _cond:
    case 0n _:
      lut_point_at_length.while_exit_73(lo, hi, lens, length_q16, out_xy, xs, ys)
    case 1n+_ False{}:
      lut_point_at_length.while_exit_73(lo, hi, lens, length_q16, out_xy, xs, ys)
    case 1n+_fuel_72 True{}:
      +mid = P.U64.add(lo, P.U64.div(P.U64.sub(hi, lo), {P.U64{0, 2} : P.U64}))
      lut_point_at_length.if_75(P.I64.is_ge(P.List.get_i64(lens, P.U64.to_u32(mid)), length_q16), hi, mid, lo, _fuel_72, lens, length_q16, out_xy, xs, ys)

def lut_point_at_length.if_71(cond: Bool, +out_xy: List<&2, P.I64>, +xs: List<&2, P.I64>, +count: P.U64, +ys: List<&2, P.I64>, +lens: List<&2, P.I64>, +length_q16: P.I64) -> Bool:
  match cond:
    case True{}:
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({0 : U32}), P.List.get_i64(xs, P.U64.to_u32(P.U64.sub(count, {P.U64{0, 1} : P.U64}))))
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({1 : U32}), P.List.get_i64(ys, P.U64.to_u32(P.U64.sub(count, {P.U64{0, 1} : P.U64}))))
      {True{} : Bool}
    case False{}:
      +lo = {P.U64{0, 1} : P.U64}
      +hi = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      lut_point_at_length.while_72(U32.to_nat(65536), P.U64.is_lt(lo, hi), lo, hi, lens, length_q16, out_xy, xs, ys)

def lut_point_at_length.if_70(cond: Bool, +out_xy: List<&2, P.I64>, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +length_q16: P.I64, +lens: List<&2, P.I64>, +count: P.U64) -> Bool:
  match cond:
    case True{}:
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({0 : U32}), P.List.get_i64(xs, {0 : U32}))
      +out_xy = P.List.set_at(P.I64, out_xy, U32.to_nat({1 : U32}), P.List.get_i64(ys, {0 : U32}))
      {True{} : Bool}
    case False{}:
      lut_point_at_length.if_71(P.I64.is_ge(length_q16, P.List.get_i64(lens, P.U64.to_u32(P.U64.sub(count, {P.U64{0, 1} : P.U64})))), out_xy, xs, count, ys, lens, length_q16)

def lut_point_at_length.if_69(cond: Bool, +length_q16: P.I64, +lens: List<&2, P.I64>, +out_xy: List<&2, P.I64>, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +count: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      lut_point_at_length.if_70(P.I64.is_le(length_q16, P.List.get_i64(lens, {0 : U32})), out_xy, xs, ys, length_q16, lens, count)

def lut_point_at_length(+xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +lens: List<&2, P.I64>, +count: P.U64, +length_q16: P.I64, +out_xy: List<&2, P.I64>) -> Bool:
  lut_point_at_length.if_69(((((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_xy)), {P.U64{0, 2} : P.U64}) || P.U64.is_lt(count, {P.U64{0, 2} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, xs)), count)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, ys)), count)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, lens)), count)), length_q16, lens, out_xy, xs, ys, count)

def evolve_body.if_78(cond: Bool, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      n
    case False{}:
      {P.U64{0, 0} : P.U64}

def evolve_body.while_exit_77(+k: P.U64, +count: P.U64, +n: P.U64, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +l0: P.I64, +l1: P.I64, +prev: P.I64, +start_n: P.U64) -> P.U64:
  evolve_body.if_78(P.U64.is_gt(n, P.U64.add(start_n, {P.U64{0, 1} : P.U64})), n)

def evolve_body.if_80(cond: Bool, +l1: P.I64, +s: Seg2) -> P.I64:
  match cond:
    case True{}:
      l1
    case False{}:
      Seg2.get_cum_len(s)

@unsafe def evolve_body.if_84(cond: Bool, +k: P.U64, +count: P.U64, +n: P.U64, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +l0: P.I64, +l1: P.I64, +prev: P.I64, +start_n: P.U64, +s: Seg2, +_fuel_76: Nat) -> P.U64:
  match cond:
    case True{}:
      evolve_body.while_exit_77(k, count, n, out, segs, l0, l1, prev, start_n)
    case False{}:
      +prev = Seg2.get_cum_len(s)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      evolve_body.while_76(_fuel_76, (P.U64.is_lt(k, count) && P.U64.is_lt(n, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, out)))), k, count, n, out, segs, l0, l1, prev, start_n)

def evolve_body.if_83(cond: Bool, +n: P.U64, +nn: P.U64, +target: P.I64, +l1: P.I64, +k: P.U64, +count: P.U64, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +l0: P.I64, +prev: P.I64, +start_n: P.U64, +s: Seg2, +_fuel_76: Nat) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = nn
      evolve_body.if_84(P.I64.is_ge(target, l1), k, count, n, out, segs, l0, l1, prev, start_n, s, _fuel_76)

def evolve_body.unpack_82(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +target: P.I64, +l1: P.I64, +k: P.U64, +count: P.U64, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +l0: P.I64, +prev: P.I64, +start_n: P.U64, +s: Seg2, +_fuel_76: Nat) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      evolve_body.if_83(Bool.not(ok), n, nn, target, l1, k, count, out, segs, l0, prev, start_n, s, _fuel_76)

@unsafe def evolve_body.if_87(cond: Bool, +k: P.U64, +count: P.U64, +n: P.U64, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +l0: P.I64, +l1: P.I64, +prev: P.I64, +start_n: P.U64, +s: Seg2, +_fuel_76: Nat) -> P.U64:
  match cond:
    case True{}:
      evolve_body.while_exit_77(k, count, n, out, segs, l0, l1, prev, start_n)
    case False{}:
      +prev = Seg2.get_cum_len(s)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      evolve_body.while_76(_fuel_76, (P.U64.is_lt(k, count) && P.U64.is_lt(n, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, out)))), k, count, n, out, segs, l0, l1, prev, start_n)

def evolve_body.if_86(cond: Bool, +n: P.U64, +nn: P.U64, +target: P.I64, +l1: P.I64, +k: P.U64, +count: P.U64, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +l0: P.I64, +prev: P.I64, +start_n: P.U64, +s: Seg2, +_fuel_76: Nat) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = nn
      evolve_body.if_87(P.I64.is_ge(target, l1), k, count, n, out, segs, l0, l1, prev, start_n, s, _fuel_76)

def evolve_body.unpack_85(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +target: P.I64, +l1: P.I64, +k: P.U64, +count: P.U64, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +l0: P.I64, +prev: P.I64, +start_n: P.U64, +s: Seg2, +_fuel_76: Nat) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      evolve_body.if_86(Bool.not(ok), n, nn, target, l1, k, count, out, segs, l0, prev, start_n, s, _fuel_76)

def evolve_body.if_81(cond: Bool, +target: P.I64, +prev: P.I64, +sl: P.I64, +t: P.I64, +s: Seg2, +out: List<&2, M_types2.PCmd>, +n: P.U64, +l1: P.I64, +k: P.U64, +count: P.U64, +segs: List<&2, Seg2>, +l0: P.I64, +start_n: P.U64, +_fuel_76: Nat) -> P.U64:
  match cond:
    case True{}:
      +rel = M_math2.clamp_q16(P.I64.sub(target, prev), {P.I64{0, 0} : P.I64}, sl)
      +t = P.I64.div(P.I64.mul(rel, M_math2.SCALE_Q16()), sl)
      +x = P.I64.add(Seg2.get_x0(s), M_math2.qmul(P.I64.sub(Seg2.get_x1(s), Seg2.get_x0(s)), t))
      +y = P.I64.add(Seg2.get_y0(s), M_math2.qmul(P.I64.sub(Seg2.get_y1(s), Seg2.get_y0(s)), t))
      evolve_body.unpack_82(M_types2.pc_push_line(out, n, x, y), n, target, l1, k, count, out, segs, l0, prev, start_n, s, _fuel_76)
    case False{}:
      +x = P.I64.add(Seg2.get_x0(s), M_math2.qmul(P.I64.sub(Seg2.get_x1(s), Seg2.get_x0(s)), t))
      +y = P.I64.add(Seg2.get_y0(s), M_math2.qmul(P.I64.sub(Seg2.get_y1(s), Seg2.get_y0(s)), t))
      evolve_body.unpack_85(M_types2.pc_push_line(out, n, x, y), n, target, l1, k, count, out, segs, l0, prev, start_n, s, _fuel_76)

@unsafe def evolve_body.if_79(cond: Bool, +s: Seg2, +l1: P.I64, +prev: P.I64, +out: List<&2, M_types2.PCmd>, +n: P.U64, +k: P.U64, +count: P.U64, +segs: List<&2, Seg2>, +l0: P.I64, +start_n: P.U64, +_fuel_76: Nat) -> P.U64:
  match cond:
    case True{}:
      +target = evolve_body.if_80(P.I64.is_gt(Seg2.get_cum_len(s), l1), l1, s)
      +sl = P.I64.sub(Seg2.get_cum_len(s), prev)
      +t = {P.I64{0, 0} : P.I64}
      evolve_body.if_81(P.I64.is_gt(sl, {P.I64{0, 0} : P.I64}), target, prev, sl, t, s, out, n, l1, k, count, segs, l0, start_n, _fuel_76)
    case False{}:
      +prev = Seg2.get_cum_len(s)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      evolve_body.while_76(_fuel_76, (P.U64.is_lt(k, count) && P.U64.is_lt(n, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, out)))), k, count, n, out, segs, l0, l1, prev, start_n)

@unsafe def evolve_body.while_76(_fuel_76: Nat, _cond: Bool, +k: P.U64, +count: P.U64, +n: P.U64, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +l0: P.I64, +l1: P.I64, +prev: P.I64, +start_n: P.U64) -> P.U64:
  match _fuel_76 _cond:
    case 0n _:
      evolve_body.while_exit_77(k, count, n, out, segs, l0, l1, prev, start_n)
    case 1n+_ False{}:
      evolve_body.while_exit_77(k, count, n, out, segs, l0, l1, prev, start_n)
    case 1n+_fuel_76 True{}:
      +s = P.List.get_or(Seg2, segs, U32.to_nat(P.U64.to_u32(k)), {Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : Seg2})
      evolve_body.if_79(P.I64.is_gt(Seg2.get_cum_len(s), l0), s, l1, prev, out, n, k, count, segs, l0, start_n, _fuel_76)

def evolve_body(+segs: List<&2, Seg2>, +count: P.U64, +l0: P.I64, +l1: P.I64, +out: List<&2, M_types2.PCmd>, +start_n: P.U64) -> P.U64:
  +n = start_n
  +k = {P.U64{0, 0} : P.U64}
  +prev = {P.I64{0, 0} : P.I64}
  evolve_body.while_76(U32.to_nat(65536), (P.U64.is_lt(k, count) && P.U64.is_lt(n, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, out)))), k, count, n, out, segs, l0, l1, prev, start_n)

def evolve_path.if_90(cond: Bool, +fr: FlattenResult, +sf: P.I64) -> P.I64:
  match cond:
    case True{}:
      FlattenResult.get_total_len(fr)
    case False{}:
      M_math2.qmul(FlattenResult.get_total_len(fr), sf)

def evolve_path.if_91(cond: Bool, +fr: FlattenResult, +ef: P.I64) -> P.I64:
  match cond:
    case True{}:
      FlattenResult.get_total_len(fr)
    case False{}:
      M_math2.qmul(FlattenResult.get_total_len(fr), ef)

def evolve_path.if_96(cond: Bool, +segs: List<&2, Seg2>, +fr: FlattenResult, +l0: P.I64, +l1: P.I64, +out: List<&2, M_types2.PCmd>, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      evolve_body(segs, FlattenResult.get_count(fr), l0, l1, out, n)

def evolve_path.unpack_95(tup: P.Tup2<P.U64, Bool>, +segs: List<&2, Seg2>, +fr: FlattenResult, +l0: P.I64, +l1: P.I64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match tup:
    case P.Tup2{+n, +ok}:
      evolve_path.if_96(Bool.not(ok), segs, fr, l0, l1, out, n)

def evolve_path.if_94(cond: Bool, +out: List<&2, M_types2.PCmd>, +sx: P.I64, +sy: P.I64, +segs: List<&2, Seg2>, +fr: FlattenResult, +l0: P.I64, +l1: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      evolve_path.unpack_95(M_types2.pc_push_move(out, {P.U64{0, 0} : P.U64}, sx, sy), segs, fr, l0, l1, out)

def evolve_path.unpack_93(tup: P.Tup3<P.I64, P.I64, Bool>, +out: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +fr: FlattenResult, +l0: P.I64, +l1: P.I64) -> P.U64:
  match tup:
    case P.Tup3{+sx, +sy, +okp}:
      evolve_path.if_94(Bool.not(okp), out, sx, sy, segs, fr, l0, l1)

def evolve_path.if_92(cond: Bool, +segs: List<&2, Seg2>, +fr: FlattenResult, +l0: P.I64, +out: List<&2, M_types2.PCmd>, +l1: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      evolve_path.unpack_93(point_tuple(segs, FlattenResult.get_count(fr), FlattenResult.get_total_len(fr), l0), out, segs, fr, l0, l1)

def evolve_path.if_89(cond: Bool, +sf: P.I64, +fr: FlattenResult, +ef: P.I64, +segs: List<&2, Seg2>, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +l0 = evolve_path.if_90(P.I64.is_ge(sf, M_math2.SCALE_Q16()), fr, sf)
      +l1 = evolve_path.if_91(P.I64.is_ge(ef, M_math2.SCALE_Q16()), fr, ef)
      evolve_path.if_92(P.I64.is_le(l1, l0), segs, fr, l0, out, l1)

def evolve_path.if_88(cond: Bool, +path: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +sf: P.I64, +ef: P.I64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +fr = flatten_path(path, segs, DEFAULT_FLATTEN_TOL_Q16())
      evolve_path.if_89(((Bool.not(FlattenResult.get_ok(fr)) || P.U64.is_eq(FlattenResult.get_count(fr), {P.U64{0, 0} : P.U64})) || P.I64.is_le(FlattenResult.get_total_len(fr), {P.I64{0, 0} : P.I64})), sf, fr, ef, segs, out)

def evolve_path(+path: List<&2, M_types2.PCmd>, +segs: List<&2, Seg2>, +start_frac_q16: P.I64, +end_frac_q16: P.I64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  +sf = M_math2.clamp_q16(start_frac_q16, {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16())
  +ef = M_math2.clamp_q16(end_frac_q16, {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16())
  evolve_path.if_88((P.I64.is_le(ef, sf) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, out)), {P.U64{0, 2} : P.U64})), path, segs, sf, ef, out)

def same_kinds.while_exit_99(+i: P.U64, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>) -> Bool:
  {True{} : Bool}

@unsafe def same_kinds.if_100(cond: Bool, +i: P.U64, +a: List<&2, M_types2.PCmd>, +_fuel_98: Nat, +b: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      same_kinds.while_98(_fuel_98, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a))), i, a, b)

@unsafe def same_kinds.while_98(_fuel_98: Nat, _cond: Bool, +i: P.U64, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>) -> Bool:
  match _fuel_98 _cond:
    case 0n _:
      same_kinds.while_exit_99(i, a, b)
    case 1n+_ False{}:
      same_kinds.while_exit_99(i, a, b)
    case 1n+_fuel_98 True{}:
      same_kinds.if_100(U32.is_ne(M_types2.PCmd.get_kind(P.List.get_or(M_types2.PCmd, a, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})), M_types2.PCmd.get_kind(P.List.get_or(M_types2.PCmd, b, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd}))), i, a, _fuel_98, b)

def same_kinds.if_97(cond: Bool, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      same_kinds.while_98(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a))), i, a, b)

def same_kinds(+a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>) -> Bool:
  same_kinds.if_97(P.U64.is_ne(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a)), P.U64.from_u32(P.List.len_u32(M_types2.PCmd, b))), a, b)

def interp_same.while_exit_102(+i: P.U64, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>, +n: P.U64) -> P.U64:
  n

@unsafe def interp_same.if_106(cond: Bool, +n: P.U64, +nn: P.U64, +i: P.U64, +a: List<&2, M_types2.PCmd>, +_fuel_101: Nat, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = nn
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      interp_same.while_101(_fuel_101, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a))), i, a, b, t, out, n)

def interp_same.unpack_105(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +i: P.U64, +a: List<&2, M_types2.PCmd>, +_fuel_101: Nat, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      interp_same.if_106(Bool.not(ok), n, nn, i, a, _fuel_101, b, t, out)

def interp_same.while_exit_104(+k: P.U64, +q: List<&2, P.I64>, +a: List<&2, M_types2.PCmd>, +i: P.U64, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>, +n: P.U64, +_fuel_101: Nat) -> P.U64:
  +cmd = {M_types2.PCmd{M_types2.PCmd.get_kind(P.List.get_or(M_types2.PCmd, a, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})), q} : M_types2.PCmd}
  interp_same.unpack_105(M_types2.pc_push(out, n, cmd), n, i, a, _fuel_101, b, t, out)

def interp_same.while_103(_fuel_103: Nat, _cond: Bool, +k: P.U64, +q: List<&2, P.I64>, +a: List<&2, M_types2.PCmd>, +i: P.U64, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>, +n: P.U64, +_fuel_101: Nat) -> P.U64:
  match _fuel_103 _cond:
    case 0n _:
      interp_same.while_exit_104(k, q, a, i, b, t, out, n, _fuel_101)
    case 1n+_ False{}:
      interp_same.while_exit_104(k, q, a, i, b, t, out, n, _fuel_101)
    case 1n+_fuel_103 True{}:
      +q = P.List.set_at(P.I64, q, U32.to_nat(P.U64.to_u32(k)), P.I64.add(P.List.get_i64(M_types2.PCmd.get_p(P.List.get_or(M_types2.PCmd, a, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})), P.U64.to_u32(k)), M_math2.qmul(P.I64.sub(P.List.get_i64(M_types2.PCmd.get_p(P.List.get_or(M_types2.PCmd, b, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})), P.U64.to_u32(k)), P.List.get_i64(M_types2.PCmd.get_p(P.List.get_or(M_types2.PCmd, a, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})), P.U64.to_u32(k))), t)))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      interp_same.while_103(_fuel_103, P.U64.is_lt(k, {P.U64{0, 8} : P.U64}), k, q, a, i, b, t, out, n, _fuel_101)

@unsafe def interp_same.while_101(_fuel_101: Nat, _cond: Bool, +i: P.U64, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>, +n: P.U64) -> P.U64:
  match _fuel_101 _cond:
    case 0n _:
      interp_same.while_exit_102(i, a, b, t, out, n)
    case 1n+_ False{}:
      interp_same.while_exit_102(i, a, b, t, out, n)
    case 1n+_fuel_101 True{}:
      +q = P.List.repeat(P.I64, {8 : U32}, {P.I64{0, 0} : P.I64})
      +k = {P.U64{0, 0} : P.U64}
      interp_same.while_103(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 8} : P.U64}), k, q, a, i, b, t, out, n, _fuel_101)

def interp_same(+a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>) -> P.U64:
  +n = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  interp_same.while_101(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a))), i, a, b, t, out, n)

def interp_point.if_111(cond: Bool, +bx: P.I64, +by: P.I64, +ax: P.I64, +t: P.I64, +ay: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup3{bx, by, {True{} : Bool}}
    case False{}:
      P.Tup3{P.I64.add(ax, M_math2.qmul(P.I64.sub(bx, ax), t)), P.I64.add(ay, M_math2.qmul(P.I64.sub(by, ay), t)), {True{} : Bool}}

def interp_point.if_110(cond: Bool, +ax: P.I64, +ay: P.I64, +t: P.I64, +bx: P.I64, +by: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup3{ax, ay, {True{} : Bool}}
    case False{}:
      interp_point.if_111(P.I64.is_ge(t, M_math2.SCALE_Q16()), bx, by, ax, t, ay)

def interp_point.if_109(cond: Bool, +t: P.I64, +ax: P.I64, +ay: P.I64, +bx: P.I64, +by: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      interp_point.if_110(P.I64.is_le(t, {P.I64{0, 0} : P.I64}), ax, ay, t, bx, by)

def interp_point.unpack_108(tup: P.Tup3<P.I64, P.I64, Bool>, +oka: Bool, +t: P.I64, +ax: P.I64, +ay: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match tup:
    case P.Tup3{+bx, +by, +okb}:
      interp_point.if_109((Bool.not(oka) || Bool.not(okb)), t, ax, ay, bx, by)

def interp_point.unpack_107(tup: P.Tup3<P.I64, P.I64, Bool>, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +lb: P.I64, +t: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  match tup:
    case P.Tup3{+ax, +ay, +oka}:
      interp_point.unpack_108(point_tuple(segs_b, cb, tb, lb), oka, t, ax, ay)

def interp_point(+segs_a: List<&2, Seg2>, +ca: P.U64, +ta: P.I64, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +frac: P.I64, +t: P.I64) -> P.Tup3<P.I64, P.I64, Bool>:
  +la = M_math2.qmul(ta, frac)
  +lb = M_math2.qmul(tb, frac)
  interp_point.unpack_107(point_tuple(segs_a, ca, ta, la), segs_b, cb, tb, lb, t)

def interp_resampled.if_116(cond: Bool, +cnt: P.U64, +nn: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +cnt = nn
      cnt

def interp_resampled.unpack_115(tup: P.Tup2<P.U64, Bool>, +cnt: P.U64) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      interp_resampled.if_116(Bool.not(ok), cnt, nn)

def interp_resampled.if_114(cond: Bool, +out: List<&2, M_types2.PCmd>, +cnt: P.U64) -> P.U64:
  match cond:
    case True{}:
      interp_resampled.unpack_115(M_types2.pc_push_close(out, cnt), cnt)
    case False{}:
      cnt

def interp_resampled.while_exit_113(+k: P.U64, +n: P.U64, +segs_a: List<&2, Seg2>, +ca: P.U64, +ta: P.I64, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +t: P.I64, +out: List<&2, M_types2.PCmd>, +cnt: P.U64, +closed: Bool) -> P.U64:
  interp_resampled.if_114(closed, out, cnt)

def interp_resampled.if_118(cond: Bool, +k: P.U64, +n: P.U64) -> P.I64:
  match cond:
    case True{}:
      M_math2.SCALE_Q16()
    case False{}:
      P.I64.div(P.I64.mul(P.I64.from_u64(k), M_math2.SCALE_Q16()), P.I64.from_u64(P.U64.sub(n, {P.U64{0, 1} : P.U64})))

def interp_resampled.if_117(cond: Bool, +k: P.U64, +n: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      interp_resampled.if_118(P.U64.is_eq(P.U64.add(k, {P.U64{0, 1} : P.U64}), n), k, n)

def interp_resampled.if_121(cond: Bool, +out: List<&2, M_types2.PCmd>, +cnt: P.U64, +x: P.I64, +y: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      M_types2.pc_push_move(out, cnt, x, y)
    case False{}:
      M_types2.pc_push_line(out, cnt, x, y)

@unsafe def interp_resampled.if_123(cond: Bool, +cnt: P.U64, +nn: P.U64, +k: P.U64, +n: P.U64, +_fuel_112: Nat, +segs_a: List<&2, Seg2>, +ca: P.U64, +ta: P.I64, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +t: P.I64, +out: List<&2, M_types2.PCmd>, +closed: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +cnt = nn
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      interp_resampled.while_112(_fuel_112, P.U64.is_lt(k, n), k, n, segs_a, ca, ta, segs_b, cb, tb, t, out, cnt, closed)

def interp_resampled.unpack_122(tup: P.Tup2<P.U64, Bool>, +cnt: P.U64, +k: P.U64, +n: P.U64, +_fuel_112: Nat, +segs_a: List<&2, Seg2>, +ca: P.U64, +ta: P.I64, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +t: P.I64, +out: List<&2, M_types2.PCmd>, +closed: Bool) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      interp_resampled.if_123(Bool.not(ok), cnt, nn, k, n, _fuel_112, segs_a, ca, ta, segs_b, cb, tb, t, out, closed)

def interp_resampled.if_120(cond: Bool, +k: P.U64, +out: List<&2, M_types2.PCmd>, +cnt: P.U64, +x: P.I64, +y: P.I64, +n: P.U64, +_fuel_112: Nat, +segs_a: List<&2, Seg2>, +ca: P.U64, +ta: P.I64, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +t: P.I64, +closed: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +res = interp_resampled.if_121(P.U64.is_eq(k, {P.U64{0, 0} : P.U64}), out, cnt, x, y)
      interp_resampled.unpack_122(res, cnt, k, n, _fuel_112, segs_a, ca, ta, segs_b, cb, tb, t, out, closed)

def interp_resampled.unpack_119(tup: P.Tup3<P.I64, P.I64, Bool>, +k: P.U64, +out: List<&2, M_types2.PCmd>, +cnt: P.U64, +n: P.U64, +_fuel_112: Nat, +segs_a: List<&2, Seg2>, +ca: P.U64, +ta: P.I64, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +t: P.I64, +closed: Bool) -> P.U64:
  match tup:
    case P.Tup3{+x, +y, +okp}:
      interp_resampled.if_120(Bool.not(okp), k, out, cnt, x, y, n, _fuel_112, segs_a, ca, ta, segs_b, cb, tb, t, closed)

@unsafe def interp_resampled.while_112(_fuel_112: Nat, _cond: Bool, +k: P.U64, +n: P.U64, +segs_a: List<&2, Seg2>, +ca: P.U64, +ta: P.I64, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +t: P.I64, +out: List<&2, M_types2.PCmd>, +cnt: P.U64, +closed: Bool) -> P.U64:
  match _fuel_112 _cond:
    case 0n _:
      interp_resampled.while_exit_113(k, n, segs_a, ca, ta, segs_b, cb, tb, t, out, cnt, closed)
    case 1n+_ False{}:
      interp_resampled.while_exit_113(k, n, segs_a, ca, ta, segs_b, cb, tb, t, out, cnt, closed)
    case 1n+_fuel_112 True{}:
      +frac = interp_resampled.if_117(P.U64.is_eq(k, {P.U64{0, 0} : P.U64}), k, n)
      interp_resampled.unpack_119(interp_point(segs_a, ca, ta, segs_b, cb, tb, frac, t), k, out, cnt, n, _fuel_112, segs_a, ca, ta, segs_b, cb, tb, t, closed)

def interp_resampled(+n: P.U64, +segs_a: List<&2, Seg2>, +ca: P.U64, +ta: P.I64, +segs_b: List<&2, Seg2>, +cb: P.U64, +tb: P.I64, +t: P.I64, +closed: Bool, +out: List<&2, M_types2.PCmd>) -> P.U64:
  +cnt = {P.U64{0, 0} : P.U64}
  +k = {P.U64{0, 0} : P.U64}
  interp_resampled.while_112(U32.to_nat(65536), P.U64.is_lt(k, n), k, n, segs_a, ca, ta, segs_b, cb, tb, t, out, cnt, closed)

def interpolate_path.if_127(cond: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 1} : P.U64}
    case False{}:
      {P.U64{0, 0} : P.U64}

def interpolate_path.if_129(cond: Bool, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a))
    case False{}:
      P.U64.from_u32(P.List.len_u32(M_types2.PCmd, b))

def interpolate_path.if_130(cond: Bool, +mc: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 100000000} : P.U64}
    case False{}:
      P.U64.add(P.U64.mul(mc, {P.U64{0, 8} : P.U64}), {P.U64{0, 8} : P.U64})

def interpolate_path.if_132(cond: Bool, +want: P.U64, +segs_a: List<&2, Seg2>, +ra: FlattenResult, +segs_b: List<&2, Seg2>, +rb: FlattenResult, +t: P.I64, +closed: Bool, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      interp_resampled(want, segs_a, FlattenResult.get_count(ra), FlattenResult.get_total_len(ra), segs_b, FlattenResult.get_count(rb), FlattenResult.get_total_len(rb), t, closed, out)

def interpolate_path.if_133(cond: Bool, +want: P.U64, +segs_a: List<&2, Seg2>, +ra: FlattenResult, +segs_b: List<&2, Seg2>, +rb: FlattenResult, +t: P.I64, +closed: Bool, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      interp_resampled(want, segs_a, FlattenResult.get_count(ra), FlattenResult.get_total_len(ra), segs_b, FlattenResult.get_count(rb), FlattenResult.get_total_len(rb), t, closed, out)

def interpolate_path.if_131(cond: Bool, +want: P.U64, +max_n: P.U64, +segs_a: List<&2, Seg2>, +ra: FlattenResult, +segs_b: List<&2, Seg2>, +rb: FlattenResult, +t: P.I64, +closed: Bool, +out: List<&2, M_types2.PCmd>) -> P.U64:
  match cond:
    case True{}:
      +want = max_n
      interpolate_path.if_132(P.U64.is_lt(want, {P.U64{0, 2} : P.U64}), want, segs_a, ra, segs_b, rb, t, closed, out)
    case False{}:
      interpolate_path.if_133(P.U64.is_lt(want, {P.U64{0, 2} : P.U64}), want, segs_a, ra, segs_b, rb, t, closed, out)

def interpolate_path.if_128(cond: Bool, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>, +out: List<&2, M_types2.PCmd>, +reserve: P.U64, +segs_a: List<&2, Seg2>, +ra: FlattenResult, +segs_b: List<&2, Seg2>, +rb: FlattenResult, +t: P.I64, +closed: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +mc = interpolate_path.if_129(P.U64.is_gt(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a)), P.U64.from_u32(P.List.len_u32(M_types2.PCmd, b))), a, b)
      +want = interpolate_path.if_130(P.U64.is_gt(mc, {P.U64{0, 100000000} : P.U64}), mc)
      +max_n = P.U64.sub(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, out)), reserve)
      interpolate_path.if_131(P.U64.is_gt(want, max_n), want, max_n, segs_a, ra, segs_b, rb, t, closed, out)

def interpolate_path.if_126(cond: Bool, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>, +out: List<&2, M_types2.PCmd>, +segs_a: List<&2, Seg2>, +ra: FlattenResult, +segs_b: List<&2, Seg2>, +rb: FlattenResult, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +closed = (M_types2.pc_is_close(P.List.get_or(M_types2.PCmd, a, U32.to_nat(P.U64.to_u32(P.U64.sub(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a)), {P.U64{0, 1} : P.U64}))), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})) && M_types2.pc_is_close(P.List.get_or(M_types2.PCmd, b, U32.to_nat(P.U64.to_u32(P.U64.sub(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, b)), {P.U64{0, 1} : P.U64}))), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd})))
      +reserve = interpolate_path.if_127(closed)
      interpolate_path.if_128(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, out)), P.U64.add(reserve, {P.U64{0, 2} : P.U64})), a, b, out, reserve, segs_a, ra, segs_b, rb, t, closed)

def interpolate_path.if_125(cond: Bool, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>, +segs_a: List<&2, Seg2>, +segs_b: List<&2, Seg2>) -> P.U64:
  match cond:
    case True{}:
      interp_same(a, b, t, out)
    case False{}:
      +ra = flatten_path(a, segs_a, DEFAULT_FLATTEN_TOL_Q16())
      +rb = flatten_path(b, segs_b, DEFAULT_FLATTEN_TOL_Q16())
      interpolate_path.if_126((((Bool.not(FlattenResult.get_ok(ra)) || Bool.not(FlattenResult.get_ok(rb))) || P.U64.is_eq(FlattenResult.get_count(ra), {P.U64{0, 0} : P.U64})) || P.U64.is_eq(FlattenResult.get_count(rb), {P.U64{0, 0} : P.U64})), a, b, out, segs_a, ra, segs_b, rb, t)

def interpolate_path.if_124(cond: Bool, +a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>, +t: P.I64, +out: List<&2, M_types2.PCmd>, +segs_a: List<&2, Seg2>, +segs_b: List<&2, Seg2>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      interpolate_path.if_125(same_kinds(a, b), a, b, t, out, segs_a, segs_b)

def interpolate_path(+a: List<&2, M_types2.PCmd>, +b: List<&2, M_types2.PCmd>, +t_q16: P.I64, +segs_a: List<&2, Seg2>, +segs_b: List<&2, Seg2>, +out: List<&2, M_types2.PCmd>) -> P.U64:
  +t = M_math2.clamp_q16(t_q16, {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16())
  interpolate_path.if_124((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, a)), {P.U64{0, 0} : P.U64}) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(M_types2.PCmd, b)), {P.U64{0, 0} : P.U64})), a, b, t, out, segs_a, segs_b)

def transform_cmd.unpack_137(tup: P.Tup2<P.I64, P.I64>, +q: List<&2, P.I64>, +c: M_types2.PCmd) -> M_types2.PCmd:
  match tup:
    case P.Tup2{+x1, +y1}:
      +q = P.List.set_at(P.I64, q, U32.to_nat({2 : U32}), x1)
      +q = P.List.set_at(P.I64, q, U32.to_nat({3 : U32}), y1)
      {M_types2.PCmd{M_types2.PCmd.get_kind(c), q} : M_types2.PCmd}

def transform_cmd.unpack_140(tup: P.Tup2<P.I64, P.I64>, +q: List<&2, P.I64>, +c: M_types2.PCmd) -> M_types2.PCmd:
  match tup:
    case P.Tup2{+x2, +y2}:
      +q = P.List.set_at(P.I64, q, U32.to_nat({4 : U32}), x2)
      +q = P.List.set_at(P.I64, q, U32.to_nat({5 : U32}), y2)
      {M_types2.PCmd{M_types2.PCmd.get_kind(c), q} : M_types2.PCmd}

def transform_cmd.unpack_139(tup: P.Tup2<P.I64, P.I64>, +q: List<&2, P.I64>, +m: M_types2.Affine2, +c: M_types2.PCmd) -> M_types2.PCmd:
  match tup:
    case P.Tup2{+x1, +y1}:
      +q = P.List.set_at(P.I64, q, U32.to_nat({2 : U32}), x1)
      +q = P.List.set_at(P.I64, q, U32.to_nat({3 : U32}), y1)
      transform_cmd.unpack_140(M_types2.affine_apply(m, P.List.get_i64(M_types2.PCmd.get_p(c), {4 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {5 : U32})), q, c)

def transform_cmd.if_138(cond: Bool, +m: M_types2.Affine2, +c: M_types2.PCmd, +q: List<&2, P.I64>) -> M_types2.PCmd:
  match cond:
    case True{}:
      transform_cmd.unpack_139(M_types2.affine_apply(m, P.List.get_i64(M_types2.PCmd.get_p(c), {2 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {3 : U32})), q, m, c)
    case False{}:
      {M_types2.PCmd{M_types2.PCmd.get_kind(c), q} : M_types2.PCmd}

def transform_cmd.if_136(cond: Bool, +m: M_types2.Affine2, +c: M_types2.PCmd, +q: List<&2, P.I64>) -> M_types2.PCmd:
  match cond:
    case True{}:
      transform_cmd.unpack_137(M_types2.affine_apply(m, P.List.get_i64(M_types2.PCmd.get_p(c), {2 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {3 : U32})), q, c)
    case False{}:
      transform_cmd.if_138(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_CUBIC()), m, c, q)

def transform_cmd.unpack_135(tup: P.Tup2<P.I64, P.I64>, +q: List<&2, P.I64>, +c: M_types2.PCmd, +m: M_types2.Affine2) -> M_types2.PCmd:
  match tup:
    case P.Tup2{+x0, +y0}:
      +q = P.List.set_at(P.I64, q, U32.to_nat({0 : U32}), x0)
      +q = P.List.set_at(P.I64, q, U32.to_nat({1 : U32}), y0)
      transform_cmd.if_136(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_QUAD()), m, c, q)

def transform_cmd.if_134(cond: Bool, +c: M_types2.PCmd, +m: M_types2.Affine2) -> M_types2.PCmd:
  match cond:
    case True{}:
      c
    case False{}:
      +q = P.List.repeat(P.I64, {8 : U32}, {P.I64{0, 0} : P.I64})
      transform_cmd.unpack_135(M_types2.affine_apply(m, P.List.get_i64(M_types2.PCmd.get_p(c), {0 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {1 : U32})), q, c, m)

def transform_cmd(+c: M_types2.PCmd, +m: M_types2.Affine2) -> M_types2.PCmd:
  transform_cmd.if_134(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_CLOSE()), c, m)

def transform_path.while_exit_142(+i: P.U64, +cmds: List<&2, M_types2.PCmd>, +out: List<&2, M_types2.PCmd>, +n: P.U64, +m: M_types2.Affine2) -> P.U64:
  n

@unsafe def transform_path.if_144(cond: Bool, +n: P.U64, +nn: P.U64, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_141: Nat, +out: List<&2, M_types2.PCmd>, +m: M_types2.Affine2) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = nn
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_path.while_141(_fuel_141, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))), i, cmds, out, n, m)

def transform_path.unpack_143(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_141: Nat, +out: List<&2, M_types2.PCmd>, +m: M_types2.Affine2) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      transform_path.if_144(Bool.not(ok), n, nn, i, cmds, _fuel_141, out, m)

@unsafe def transform_path.while_141(_fuel_141: Nat, _cond: Bool, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +out: List<&2, M_types2.PCmd>, +n: P.U64, +m: M_types2.Affine2) -> P.U64:
  match _fuel_141 _cond:
    case 0n _:
      transform_path.while_exit_142(i, cmds, out, n, m)
    case 1n+_ False{}:
      transform_path.while_exit_142(i, cmds, out, n, m)
    case 1n+_fuel_141 True{}:
      transform_path.unpack_143(M_types2.pc_push(out, n, transform_cmd(P.List.get_or(M_types2.PCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd}), m)), n, i, cmds, _fuel_141, out, m)

def transform_path(+cmds: List<&2, M_types2.PCmd>, +m: M_types2.Affine2, +out: List<&2, M_types2.PCmd>) -> P.U64:
  +n = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  transform_path.while_141(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))), i, cmds, out, n, m)

def warp_xy(+x: P.I64, +y: P.I64, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> P.Tup2<P.I64, P.I64>:
  +u = M_math2.clamp_q16(M_math2.qdiv(P.I64.sub(x, sx0), sw), {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16())
  +v = M_math2.clamp_q16(M_math2.qdiv(P.I64.sub(y, sy0), sh), {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16())
  +u1 = P.I64.sub(M_math2.SCALE_Q16(), u)
  +v1 = P.I64.sub(M_math2.SCALE_Q16(), v)
  +w00 = M_math2.qmul(u1, v1)
  +w10 = M_math2.qmul(u, v1)
  +w11 = M_math2.qmul(u, v)
  +w01 = M_math2.qmul(u1, v)
  +nx = P.I64.add(P.I64.add(P.I64.add(M_math2.qmul(w00, P.List.get_i64(quad, {0 : U32})), M_math2.qmul(w10, P.List.get_i64(quad, {2 : U32}))), M_math2.qmul(w11, P.List.get_i64(quad, {4 : U32}))), M_math2.qmul(w01, P.List.get_i64(quad, {6 : U32})))
  +ny = P.I64.add(P.I64.add(P.I64.add(M_math2.qmul(w00, P.List.get_i64(quad, {1 : U32})), M_math2.qmul(w10, P.List.get_i64(quad, {3 : U32}))), M_math2.qmul(w11, P.List.get_i64(quad, {5 : U32}))), M_math2.qmul(w01, P.List.get_i64(quad, {7 : U32})))
  P.Tup2{nx, ny}

def warp_points.while_exit_147(+i: P.U64, +n: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def warp_points.unpack_148(tup: P.Tup2<P.I64, P.I64>, +xs: List<&2, P.I64>, +i: P.U64, +ys: List<&2, P.I64>, +n: P.U64, +_fuel_146: Nat, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> Bool:
  match tup:
    case P.Tup2{+nx, +ny}:
      +xs = P.List.set_at(P.I64, xs, U32.to_nat(P.U64.to_u32(i)), nx)
      +ys = P.List.set_at(P.I64, ys, U32.to_nat(P.U64.to_u32(i)), ny)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      warp_points.while_146(_fuel_146, P.U64.is_lt(i, n), i, n, xs, ys, sx0, sy0, sw, sh, quad)

@unsafe def warp_points.while_146(_fuel_146: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> Bool:
  match _fuel_146 _cond:
    case 0n _:
      warp_points.while_exit_147(i, n, xs, ys, sx0, sy0, sw, sh, quad)
    case 1n+_ False{}:
      warp_points.while_exit_147(i, n, xs, ys, sx0, sy0, sw, sh, quad)
    case 1n+_fuel_146 True{}:
      warp_points.unpack_148(warp_xy(P.List.get_i64(xs, P.U64.to_u32(i)), P.List.get_i64(ys, P.U64.to_u32(i)), sx0, sy0, sw, sh, quad), xs, i, ys, n, _fuel_146, sx0, sy0, sw, sh, quad)

def warp_points.if_145(cond: Bool, +n: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      warp_points.while_146(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, xs, ys, sx0, sy0, sw, sh, quad)

def warp_points(+xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +n: P.U64, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> Bool:
  warp_points.if_145(((((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, quad)), {P.U64{0, 8} : P.U64}) || P.I64.is_eq(sw, {P.I64{0, 0} : P.I64})) || P.I64.is_eq(sh, {P.I64{0, 0} : P.I64})) || P.U64.is_gt(n, P.U64.from_u32(P.List.len_u32(P.I64, xs)))) || P.U64.is_gt(n, P.U64.from_u32(P.List.len_u32(P.I64, ys)))), n, xs, ys, sx0, sy0, sw, sh, quad)

def warp_cmd.unpack_152(tup: P.Tup2<P.I64, P.I64>, +q: List<&2, P.I64>, +c: M_types2.PCmd) -> M_types2.PCmd:
  match tup:
    case P.Tup2{+x1, +y1}:
      +q = P.List.set_at(P.I64, q, U32.to_nat({2 : U32}), x1)
      +q = P.List.set_at(P.I64, q, U32.to_nat({3 : U32}), y1)
      {M_types2.PCmd{M_types2.PCmd.get_kind(c), q} : M_types2.PCmd}

def warp_cmd.unpack_155(tup: P.Tup2<P.I64, P.I64>, +q: List<&2, P.I64>, +c: M_types2.PCmd) -> M_types2.PCmd:
  match tup:
    case P.Tup2{+x2, +y2}:
      +q = P.List.set_at(P.I64, q, U32.to_nat({4 : U32}), x2)
      +q = P.List.set_at(P.I64, q, U32.to_nat({5 : U32}), y2)
      {M_types2.PCmd{M_types2.PCmd.get_kind(c), q} : M_types2.PCmd}

def warp_cmd.unpack_154(tup: P.Tup2<P.I64, P.I64>, +q: List<&2, P.I64>, +c: M_types2.PCmd, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> M_types2.PCmd:
  match tup:
    case P.Tup2{+x1, +y1}:
      +q = P.List.set_at(P.I64, q, U32.to_nat({2 : U32}), x1)
      +q = P.List.set_at(P.I64, q, U32.to_nat({3 : U32}), y1)
      warp_cmd.unpack_155(warp_xy(P.List.get_i64(M_types2.PCmd.get_p(c), {4 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {5 : U32}), sx0, sy0, sw, sh, quad), q, c)

def warp_cmd.if_153(cond: Bool, +c: M_types2.PCmd, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>, +q: List<&2, P.I64>) -> M_types2.PCmd:
  match cond:
    case True{}:
      warp_cmd.unpack_154(warp_xy(P.List.get_i64(M_types2.PCmd.get_p(c), {2 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {3 : U32}), sx0, sy0, sw, sh, quad), q, c, sx0, sy0, sw, sh, quad)
    case False{}:
      {M_types2.PCmd{M_types2.PCmd.get_kind(c), q} : M_types2.PCmd}

def warp_cmd.if_151(cond: Bool, +c: M_types2.PCmd, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>, +q: List<&2, P.I64>) -> M_types2.PCmd:
  match cond:
    case True{}:
      warp_cmd.unpack_152(warp_xy(P.List.get_i64(M_types2.PCmd.get_p(c), {2 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {3 : U32}), sx0, sy0, sw, sh, quad), q, c)
    case False{}:
      warp_cmd.if_153(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_CUBIC()), c, sx0, sy0, sw, sh, quad, q)

def warp_cmd.unpack_150(tup: P.Tup2<P.I64, P.I64>, +q: List<&2, P.I64>, +c: M_types2.PCmd, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> M_types2.PCmd:
  match tup:
    case P.Tup2{+x0, +y0}:
      +q = P.List.set_at(P.I64, q, U32.to_nat({0 : U32}), x0)
      +q = P.List.set_at(P.I64, q, U32.to_nat({1 : U32}), y0)
      warp_cmd.if_151(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_QUAD()), c, sx0, sy0, sw, sh, quad, q)

def warp_cmd.if_149(cond: Bool, +c: M_types2.PCmd, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> M_types2.PCmd:
  match cond:
    case True{}:
      c
    case False{}:
      +q = P.List.repeat(P.I64, {8 : U32}, {P.I64{0, 0} : P.I64})
      warp_cmd.unpack_150(warp_xy(P.List.get_i64(M_types2.PCmd.get_p(c), {0 : U32}), P.List.get_i64(M_types2.PCmd.get_p(c), {1 : U32}), sx0, sy0, sw, sh, quad), q, c, sx0, sy0, sw, sh, quad)

def warp_cmd(+c: M_types2.PCmd, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> M_types2.PCmd:
  warp_cmd.if_149(U32.is_eq(M_types2.PCmd.get_kind(c), M_types2.KIND_CLOSE()), c, sx0, sy0, sw, sh, quad)

def warp_path_bilinear.while_exit_158(+i: P.U64, +cmds: List<&2, M_types2.PCmd>, +out: List<&2, M_types2.PCmd>, +n: P.U64, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> P.U64:
  n

@unsafe def warp_path_bilinear.if_160(cond: Bool, +n: P.U64, +nn: P.U64, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_157: Nat, +out: List<&2, M_types2.PCmd>, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = nn
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      warp_path_bilinear.while_157(_fuel_157, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))), i, cmds, out, n, sx0, sy0, sw, sh, quad)

def warp_path_bilinear.unpack_159(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +_fuel_157: Nat, +out: List<&2, M_types2.PCmd>, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> P.U64:
  match tup:
    case P.Tup2{+nn, +ok}:
      warp_path_bilinear.if_160(Bool.not(ok), n, nn, i, cmds, _fuel_157, out, sx0, sy0, sw, sh, quad)

@unsafe def warp_path_bilinear.while_157(_fuel_157: Nat, _cond: Bool, +i: P.U64, +cmds: List<&2, M_types2.PCmd>, +out: List<&2, M_types2.PCmd>, +n: P.U64, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> P.U64:
  match _fuel_157 _cond:
    case 0n _:
      warp_path_bilinear.while_exit_158(i, cmds, out, n, sx0, sy0, sw, sh, quad)
    case 1n+_ False{}:
      warp_path_bilinear.while_exit_158(i, cmds, out, n, sx0, sy0, sw, sh, quad)
    case 1n+_fuel_157 True{}:
      warp_path_bilinear.unpack_159(M_types2.pc_push(out, n, warp_cmd(P.List.get_or(M_types2.PCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {M_types2.PCmd{{0 : U32}, {Nil{} : List<&2, P.I64>}} : M_types2.PCmd}), sx0, sy0, sw, sh, quad)), n, i, cmds, _fuel_157, out, sx0, sy0, sw, sh, quad)

def warp_path_bilinear.if_156(cond: Bool, +cmds: List<&2, M_types2.PCmd>, +out: List<&2, M_types2.PCmd>, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      warp_path_bilinear.while_157(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(M_types2.PCmd, cmds))), i, cmds, out, n, sx0, sy0, sw, sh, quad)

def warp_path_bilinear(+cmds: List<&2, M_types2.PCmd>, +sx0: P.I64, +sy0: P.I64, +sw: P.I64, +sh: P.I64, +quad: List<&2, P.I64>, +out: List<&2, M_types2.PCmd>) -> P.U64:
  warp_path_bilinear.if_156(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, quad)), {P.U64{0, 8} : P.U64}) || P.I64.is_eq(sw, {P.I64{0, 0} : P.I64})) || P.I64.is_eq(sh, {P.I64{0, 0} : P.I64})), cmds, out, sx0, sy0, sw, sh, quad)
