import Base
import ../../rt/prim.bend as P
import ./canvas.bend as M_canvas
import ./color.bend as M_color
import ./shapes.bend as M_shapes
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed

type PathCmd is Data:
  PathCmd.MoveTo{f0: P.I32, f1: P.I32}
  PathCmd.LineTo{f0: P.I32, f1: P.I32}
  PathCmd.QuadTo{f0: P.I32, f1: P.I32, f2: P.I32, f3: P.I32}
  PathCmd.CubicTo{f0: P.I32, f1: P.I32, f2: P.I32, f3: P.I32, f4: P.I32, f5: P.I32}
  PathCmd.Close{}

type StrokeCfg is Data:
  StrokeCfg{thickness: P.I32, color: M_color.Rgba, full_segs: P.U64, frac_q16: P.I64}

def StrokeCfg.get_thickness(s: StrokeCfg) -> P.I32:
  match s:
    case StrokeCfg{thickness, _, _, _}:
      thickness

def StrokeCfg.get_color(s: StrokeCfg) -> M_color.Rgba:
  match s:
    case StrokeCfg{_, color, _, _}:
      color

def StrokeCfg.get_full_segs(s: StrokeCfg) -> P.U64:
  match s:
    case StrokeCfg{_, _, full_segs, _}:
      full_segs

def StrokeCfg.get_frac_q16(s: StrokeCfg) -> P.I64:
  match s:
    case StrokeCfg{_, _, _, frac_q16}:
      frac_q16

type PathCursor is Data:
  PathCursor{cur_x: P.I32, cur_y: P.I32, start_x: P.I32, start_y: P.I32, has_subpath: Bool, idx: P.U64}

def PathCursor.get_cur_x(s: PathCursor) -> P.I32:
  match s:
    case PathCursor{cur_x, _, _, _, _, _}:
      cur_x

def PathCursor.get_cur_y(s: PathCursor) -> P.I32:
  match s:
    case PathCursor{_, cur_y, _, _, _, _}:
      cur_y

def PathCursor.get_start_x(s: PathCursor) -> P.I32:
  match s:
    case PathCursor{_, _, start_x, _, _, _}:
      start_x

def PathCursor.get_start_y(s: PathCursor) -> P.I32:
  match s:
    case PathCursor{_, _, _, start_y, _, _}:
      start_y

def PathCursor.get_has_subpath(s: PathCursor) -> Bool:
  match s:
    case PathCursor{_, _, _, _, has_subpath, _}:
      has_subpath

def PathCursor.get_idx(s: PathCursor) -> P.U64:
  match s:
    case PathCursor{_, _, _, _, _, idx}:
      idx

def QUAD_STEPS() -> P.I64:
  {P.I64{0, 8} : P.I64}

def CUBIC_STEPS() -> P.I64:
  {P.I64{0, 12} : P.I64}

def eval_quad_1d(+p0: P.I32, +p1: P.I32, +p2: P.I32, +t: P.I64) -> P.I32:
  +u = P.I64.sub(C_remotion_animate_fixed.SCALE(), t)
  +w0 = C_remotion_animate_fixed.mul_q16(u, u)
  +w1 = P.I64.mul({P.I64{0, 2} : P.I64}, C_remotion_animate_fixed.mul_q16(u, t))
  +w2 = C_remotion_animate_fixed.mul_q16(t, t)
  P.I64.to_i32(P.I64.div(P.I64.add(P.I64.add(P.I64.mul(w0, P.I64.from_i32(p0)), P.I64.mul(w1, P.I64.from_i32(p1))), P.I64.mul(w2, P.I64.from_i32(p2))), C_remotion_animate_fixed.SCALE()))

def eval_cubic_1d(+p0: P.I32, +p1: P.I32, +p2: P.I32, +p3: P.I32, +t: P.I64) -> P.I32:
  +u = P.I64.sub(C_remotion_animate_fixed.SCALE(), t)
  +u2 = C_remotion_animate_fixed.mul_q16(u, u)
  +t2 = C_remotion_animate_fixed.mul_q16(t, t)
  +w0 = C_remotion_animate_fixed.mul_q16(u2, u)
  +w1 = P.I64.mul({P.I64{0, 3} : P.I64}, C_remotion_animate_fixed.mul_q16(u2, t))
  +w2 = P.I64.mul({P.I64{0, 3} : P.I64}, C_remotion_animate_fixed.mul_q16(u, t2))
  +w3 = C_remotion_animate_fixed.mul_q16(t2, t)
  +sum = P.I64.add(P.I64.add(P.I64.add(P.I64.mul(w0, P.I64.from_i32(p0)), P.I64.mul(w1, P.I64.from_i32(p1))), P.I64.mul(w2, P.I64.from_i32(p2))), P.I64.mul(w3, P.I64.from_i32(p3)))
  P.I64.to_i32(P.I64.div(sum, C_remotion_animate_fixed.SCALE()))

def count_path_segments.while_exit_2(+i: P.U64, +cmds: List<&2, PathCmd>, +has_subpath: Bool, +total: P.U64) -> P.U64:
  total

@unsafe def count_path_segments.if_4(cond: Bool, +total: P.U64, +i: P.U64, +cmds: List<&2, PathCmd>, +_fuel_1: Nat, +has_subpath: Bool) -> P.U64:
  match cond:
    case True{}:
      +total = P.U64.add(total, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)

@unsafe def count_path_segments.if_5(cond: Bool, +total: P.U64, +i: P.U64, +cmds: List<&2, PathCmd>, +_fuel_1: Nat, +has_subpath: Bool) -> P.U64:
  match cond:
    case True{}:
      +total = P.U64.add(total, P.I64.to_u64(QUAD_STEPS()))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)

@unsafe def count_path_segments.if_6(cond: Bool, +total: P.U64, +i: P.U64, +cmds: List<&2, PathCmd>, +_fuel_1: Nat, +has_subpath: Bool) -> P.U64:
  match cond:
    case True{}:
      +total = P.U64.add(total, P.I64.to_u64(CUBIC_STEPS()))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)

@unsafe def count_path_segments.if_7(cond: Bool, +total: P.U64, +i: P.U64, +cmds: List<&2, PathCmd>, +_fuel_1: Nat, +has_subpath: Bool) -> P.U64:
  match cond:
    case True{}:
      +total = P.U64.add(total, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)

@unsafe def count_path_segments.match_3(+scrut: PathCmd, +has_subpath: Bool, +i: P.U64, +cmds: List<&2, PathCmd>, +_fuel_1: Nat, +total: P.U64) -> P.U64:
  match scrut:
    case PathCmd.MoveTo{_, _}:
      +has_subpath = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_path_segments.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)
    case PathCmd.LineTo{_, _}:
      count_path_segments.if_4(has_subpath, total, i, cmds, _fuel_1, has_subpath)
    case PathCmd.QuadTo{_, _, _, _}:
      count_path_segments.if_5(has_subpath, total, i, cmds, _fuel_1, has_subpath)
    case PathCmd.CubicTo{_, _, _, _, _, _}:
      count_path_segments.if_6(has_subpath, total, i, cmds, _fuel_1, has_subpath)
    case PathCmd.Close{}:
      count_path_segments.if_7(has_subpath, total, i, cmds, _fuel_1, has_subpath)

@unsafe def count_path_segments.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +cmds: List<&2, PathCmd>, +has_subpath: Bool, +total: P.U64) -> P.U64:
  match _fuel_1 _cond:
    case 0n _:
      count_path_segments.while_exit_2(i, cmds, has_subpath, total)
    case 1n+_ False{}:
      count_path_segments.while_exit_2(i, cmds, has_subpath, total)
    case 1n+_fuel_1 True{}:
      count_path_segments.match_3(P.List.get_or(PathCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {PathCmd.MoveTo{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : PathCmd}), has_subpath, i, cmds, _fuel_1, total)

def count_path_segments(+cmds: List<&2, PathCmd>) -> P.U64:
  +total = {P.U64{0, 0} : P.U64}
  +has_subpath = {False{} : Bool}
  +i = {P.U64{0, 0} : P.U64}
  count_path_segments.while_1(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, has_subpath, total)

def emit_segment.if_9(cond: Bool, +x0: P.I32, +x1: P.I32, +cfg: StrokeCfg, +y0: P.I32, +y1: P.I32, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +ex = P.I32.add(x0, P.I64.to_i32(P.I64.div(P.I64.mul(P.I64.from_i32(P.I32.sub(x1, x0)), StrokeCfg.get_frac_q16(cfg)), C_remotion_animate_fixed.SCALE())))
      +ey = P.I32.add(y0, P.I64.to_i32(P.I64.div(P.I64.mul(P.I64.from_i32(P.I32.sub(y1, y0)), StrokeCfg.get_frac_q16(cfg)), C_remotion_animate_fixed.SCALE())))
      M_shapes.draw_line(canvas, x0, y0, ex, ey, StrokeCfg.get_thickness(cfg), StrokeCfg.get_color(cfg))
    case False{}:
      Unit{}

def emit_segment.if_8(cond: Bool, +canvas: M_canvas.Canvas, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +cfg: StrokeCfg, +seg_idx: P.U64) -> Unit:
  match cond:
    case True{}:
      M_shapes.draw_line(canvas, x0, y0, x1, y1, StrokeCfg.get_thickness(cfg), StrokeCfg.get_color(cfg))
    case False{}:
      emit_segment.if_9((P.U64.is_eq(seg_idx, StrokeCfg.get_full_segs(cfg)) && P.I64.is_gt(StrokeCfg.get_frac_q16(cfg), {P.I64{0, 0} : P.I64})), x0, x1, cfg, y0, y1, canvas)

def emit_segment(+canvas: M_canvas.Canvas, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +seg_idx: P.U64, +cfg: StrokeCfg) -> Unit:
  emit_segment.if_8(P.U64.is_lt(seg_idx, StrokeCfg.get_full_segs(cfg)), canvas, x0, y0, x1, y1, cfg, seg_idx)

def draw_quad_segs.while_exit_11(+k: P.I64, +x2: P.I32, +x0: P.I32, +cx: P.I32, +y2: P.I32, +y0: P.I32, +cy: P.I32, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +idx: P.U64, +cfg: StrokeCfg) -> P.U64:
  idx

def draw_quad_segs.if_12(cond: Bool, +x2: P.I32, +x0: P.I32, +cx: P.I32, +t: P.I64) -> P.I32:
  match cond:
    case True{}:
      x2
    case False{}:
      eval_quad_1d(x0, cx, x2, t)

def draw_quad_segs.if_13(cond: Bool, +y2: P.I32, +y0: P.I32, +cy: P.I32, +t: P.I64) -> P.I32:
  match cond:
    case True{}:
      y2
    case False{}:
      eval_quad_1d(y0, cy, y2, t)

def draw_quad_segs.while_10(_fuel_10: Nat, _cond: Bool, +k: P.I64, +x2: P.I32, +x0: P.I32, +cx: P.I32, +y2: P.I32, +y0: P.I32, +cy: P.I32, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +idx: P.U64, +cfg: StrokeCfg) -> P.U64:
  match _fuel_10 _cond:
    case 0n _:
      draw_quad_segs.while_exit_11(k, x2, x0, cx, y2, y0, cy, canvas, px, py, idx, cfg)
    case 1n+_ False{}:
      draw_quad_segs.while_exit_11(k, x2, x0, cx, y2, y0, cy, canvas, px, py, idx, cfg)
    case 1n+_fuel_10 True{}:
      +t = P.I64.div(P.I64.mul(k, C_remotion_animate_fixed.SCALE()), QUAD_STEPS())
      +nx = draw_quad_segs.if_12(P.I64.is_eq(k, QUAD_STEPS()), x2, x0, cx, t)
      +ny = draw_quad_segs.if_13(P.I64.is_eq(k, QUAD_STEPS()), y2, y0, cy, t)
      _ = emit_segment(canvas, px, py, nx, ny, idx, cfg)
      +px = nx
      +py = ny
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      draw_quad_segs.while_10(_fuel_10, P.I64.is_le(k, QUAD_STEPS()), k, x2, x0, cx, y2, y0, cy, canvas, px, py, idx, cfg)

def draw_quad_segs(+canvas: M_canvas.Canvas, +x0: P.I32, +y0: P.I32, +cx: P.I32, +cy: P.I32, +x2: P.I32, +y2: P.I32, +start_idx: P.U64, +cfg: StrokeCfg) -> P.U64:
  +px = x0
  +py = y0
  +idx = start_idx
  +k = {P.I64{0, 1} : P.I64}
  draw_quad_segs.while_10(U32.to_nat(65536), P.I64.is_le(k, QUAD_STEPS()), k, x2, x0, cx, y2, y0, cy, canvas, px, py, idx, cfg)

def draw_cubic_segs.while_exit_15(+k: P.I64, +x3: P.I32, +x0: P.I32, +c1x: P.I32, +c2x: P.I32, +y3: P.I32, +y0: P.I32, +c1y: P.I32, +c2y: P.I32, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +idx: P.U64, +cfg: StrokeCfg) -> P.U64:
  idx

def draw_cubic_segs.if_16(cond: Bool, +x3: P.I32, +x0: P.I32, +c1x: P.I32, +c2x: P.I32, +t: P.I64) -> P.I32:
  match cond:
    case True{}:
      x3
    case False{}:
      eval_cubic_1d(x0, c1x, c2x, x3, t)

def draw_cubic_segs.if_17(cond: Bool, +y3: P.I32, +y0: P.I32, +c1y: P.I32, +c2y: P.I32, +t: P.I64) -> P.I32:
  match cond:
    case True{}:
      y3
    case False{}:
      eval_cubic_1d(y0, c1y, c2y, y3, t)

def draw_cubic_segs.while_14(_fuel_14: Nat, _cond: Bool, +k: P.I64, +x3: P.I32, +x0: P.I32, +c1x: P.I32, +c2x: P.I32, +y3: P.I32, +y0: P.I32, +c1y: P.I32, +c2y: P.I32, +canvas: M_canvas.Canvas, +px: P.I32, +py: P.I32, +idx: P.U64, +cfg: StrokeCfg) -> P.U64:
  match _fuel_14 _cond:
    case 0n _:
      draw_cubic_segs.while_exit_15(k, x3, x0, c1x, c2x, y3, y0, c1y, c2y, canvas, px, py, idx, cfg)
    case 1n+_ False{}:
      draw_cubic_segs.while_exit_15(k, x3, x0, c1x, c2x, y3, y0, c1y, c2y, canvas, px, py, idx, cfg)
    case 1n+_fuel_14 True{}:
      +t = P.I64.div(P.I64.mul(k, C_remotion_animate_fixed.SCALE()), CUBIC_STEPS())
      +nx = draw_cubic_segs.if_16(P.I64.is_eq(k, CUBIC_STEPS()), x3, x0, c1x, c2x, t)
      +ny = draw_cubic_segs.if_17(P.I64.is_eq(k, CUBIC_STEPS()), y3, y0, c1y, c2y, t)
      _ = emit_segment(canvas, px, py, nx, ny, idx, cfg)
      +px = nx
      +py = ny
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      draw_cubic_segs.while_14(_fuel_14, P.I64.is_le(k, CUBIC_STEPS()), k, x3, x0, c1x, c2x, y3, y0, c1y, c2y, canvas, px, py, idx, cfg)

def draw_cubic_segs(+canvas: M_canvas.Canvas, +x0: P.I32, +y0: P.I32, +c1x: P.I32, +c1y: P.I32, +c2x: P.I32, +c2y: P.I32, +x3: P.I32, +y3: P.I32, +start_idx: P.U64, +cfg: StrokeCfg) -> P.U64:
  +px = x0
  +py = y0
  +idx = start_idx
  +k = {P.I64{0, 1} : P.I64}
  draw_cubic_segs.while_14(U32.to_nat(65536), P.I64.is_le(k, CUBIC_STEPS()), k, x3, x0, c1x, c2x, y3, y0, c1y, c2y, canvas, px, py, idx, cfg)

def step_path_cmd.if_19(cond: Bool, +canvas: M_canvas.Canvas, +cur: PathCursor, +x: P.I32, +y: P.I32, +cfg: StrokeCfg) -> PathCursor:
  match cond:
    case True{}:
      _ = emit_segment(canvas, PathCursor.get_cur_x(cur), PathCursor.get_cur_y(cur), x, y, PathCursor.get_idx(cur), cfg)
      cur
    case False{}:
      cur

def step_path_cmd.if_20(cond: Bool, +cur: PathCursor, +canvas: M_canvas.Canvas, +cx: P.I32, +cy: P.I32, +x: P.I32, +y: P.I32, +cfg: StrokeCfg) -> PathCursor:
  match cond:
    case True{}:
      cur
    case False{}:
      cur

def step_path_cmd.if_21(cond: Bool, +cur: PathCursor, +canvas: M_canvas.Canvas, +c1x: P.I32, +c1y: P.I32, +c2x: P.I32, +c2y: P.I32, +x: P.I32, +y: P.I32, +cfg: StrokeCfg) -> PathCursor:
  match cond:
    case True{}:
      cur
    case False{}:
      cur

def step_path_cmd.if_22(cond: Bool, +canvas: M_canvas.Canvas, +cur: PathCursor, +cfg: StrokeCfg) -> PathCursor:
  match cond:
    case True{}:
      _ = emit_segment(canvas, PathCursor.get_cur_x(cur), PathCursor.get_cur_y(cur), PathCursor.get_start_x(cur), PathCursor.get_start_y(cur), PathCursor.get_idx(cur), cfg)
      cur
    case False{}:
      cur

def step_path_cmd.match_18(+scrut: PathCmd, +cur: PathCursor, +canvas: M_canvas.Canvas, +cfg: StrokeCfg) -> PathCursor:
  match scrut:
    case PathCmd.MoveTo{+x, +y}:
      cur
    case PathCmd.LineTo{+x, +y}:
      step_path_cmd.if_19(PathCursor.get_has_subpath(cur), canvas, cur, x, y, cfg)
    case PathCmd.QuadTo{+cx, +cy, +x, +y}:
      step_path_cmd.if_20(PathCursor.get_has_subpath(cur), cur, canvas, cx, cy, x, y, cfg)
    case PathCmd.CubicTo{+c1x, +c1y, +c2x, +c2y, +x, +y}:
      step_path_cmd.if_21(PathCursor.get_has_subpath(cur), cur, canvas, c1x, c1y, c2x, c2y, x, y, cfg)
    case PathCmd.Close{}:
      step_path_cmd.if_22(PathCursor.get_has_subpath(cur), canvas, cur, cfg)

def step_path_cmd(+canvas: M_canvas.Canvas, +cur: PathCursor, +cmd: PathCmd, +cfg: StrokeCfg) -> PathCursor:
  step_path_cmd.match_18(cmd, cur, canvas, cfg)

def draw_path_stroke.while_exit_26(+i: P.U64, +cmds: List<&2, PathCmd>, +cur: PathCursor, +canvas: M_canvas.Canvas, +cfg: StrokeCfg) -> Unit:
  Unit{}

def draw_path_stroke.while_25(_fuel_25: Nat, _cond: Bool, +i: P.U64, +cmds: List<&2, PathCmd>, +cur: PathCursor, +canvas: M_canvas.Canvas, +cfg: StrokeCfg) -> Unit:
  match _fuel_25 _cond:
    case 0n _:
      draw_path_stroke.while_exit_26(i, cmds, cur, canvas, cfg)
    case 1n+_ False{}:
      draw_path_stroke.while_exit_26(i, cmds, cur, canvas, cfg)
    case 1n+_fuel_25 True{}:
      +cur = step_path_cmd(canvas, cur, P.List.get_or(PathCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {PathCmd.MoveTo{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}} : PathCmd}), cfg)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_path_stroke.while_25(_fuel_25, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, cur, canvas, cfg)

def draw_path_stroke.if_24(cond: Bool, +total_segs: P.U64, +p: P.I64, +thickness: P.I32, +color: M_color.Rgba, +cmds: List<&2, PathCmd>, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +scaled = P.I64.mul(P.I64.from_u64(total_segs), p)
      +full_segs = P.I64.to_u64(P.I64.div(scaled, C_remotion_animate_fixed.SCALE()))
      +cfg = {StrokeCfg{thickness, color, full_segs, P.I64.sub(scaled, P.I64.mul(P.I64.from_u64(full_segs), C_remotion_animate_fixed.SCALE()))} : StrokeCfg}
      +cur = {PathCursor{P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), {False{} : Bool}, {P.U64{0, 0} : P.U64}} : PathCursor}
      +i = {P.U64{0, 0} : P.U64}
      draw_path_stroke.while_25(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(PathCmd, cmds))), i, cmds, cur, canvas, cfg)

def draw_path_stroke.if_23(cond: Bool, +cmds: List<&2, PathCmd>, +p: P.I64, +thickness: P.I32, +color: M_color.Rgba, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +total_segs = count_path_segments(cmds)
      draw_path_stroke.if_24(P.U64.is_eq(total_segs, {P.U64{0, 0} : P.U64}), total_segs, p, thickness, color, cmds, canvas)

def draw_path_stroke(+canvas: M_canvas.Canvas, +cmds: List<&2, PathCmd>, +thickness: P.I32, +color: M_color.Rgba, +progress_q16: P.I64) -> Unit:
  +p = C_remotion_animate_fixed.clamp_i64(progress_q16, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  draw_path_stroke.if_23(((P.I32.is_le(thickness, P.I32.from_u32(0)) || U32.is_eq(M_color.Rgba.get_a(color), {0 : U32})) || P.I64.is_le(p, {P.I64{0, 0} : P.I64})), cmds, p, thickness, color, canvas)
