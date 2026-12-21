import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/paths.bend as C_remotion_render_paths
import ../remotion_render/shapes.bend as C_remotion_render_shapes

type PolyBuf is Data:
  PolyBuf{xs: List<&2, P.I32>, ys: List<&2, P.I32>, count: P.U64, cur_x: P.I32, cur_y: P.I32, start_x: P.I32, start_y: P.I32, active: Bool}

def PolyBuf.get_xs(s: PolyBuf) -> List<&2, P.I32>:
  match s:
    case PolyBuf{xs, _, _, _, _, _, _, _}:
      xs

def PolyBuf.get_ys(s: PolyBuf) -> List<&2, P.I32>:
  match s:
    case PolyBuf{_, ys, _, _, _, _, _, _}:
      ys

def PolyBuf.get_count(s: PolyBuf) -> P.U64:
  match s:
    case PolyBuf{_, _, count, _, _, _, _, _}:
      count

def PolyBuf.get_cur_x(s: PolyBuf) -> P.I32:
  match s:
    case PolyBuf{_, _, _, cur_x, _, _, _, _}:
      cur_x

def PolyBuf.get_cur_y(s: PolyBuf) -> P.I32:
  match s:
    case PolyBuf{_, _, _, _, cur_y, _, _, _}:
      cur_y

def PolyBuf.get_start_x(s: PolyBuf) -> P.I32:
  match s:
    case PolyBuf{_, _, _, _, _, start_x, _, _}:
      start_x

def PolyBuf.get_start_y(s: PolyBuf) -> P.I32:
  match s:
    case PolyBuf{_, _, _, _, _, _, start_y, _}:
      start_y

def PolyBuf.get_active(s: PolyBuf) -> Bool:
  match s:
    case PolyBuf{_, _, _, _, _, _, _, active}:
      active

def QUAD_FILL_STEPS() -> P.I64:
  {P.I64{0, 3} : P.I64}

def CUBIC_FILL_STEPS() -> P.I64:
  {P.I64{0, 4} : P.I64}

def push_pt.if_1(cond: Bool, +buf: PolyBuf, +x: P.I32, +y: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      Unit{}

def push_pt(+buf: PolyBuf, +x: P.I32, +y: P.I32) -> Unit:
  push_pt.if_1(P.U64.is_lt(PolyBuf.get_count(buf), {P.U64{0, 16} : P.U64}), buf, x, y)

def flush_poly.while_exit_4(+k: P.U64, +buf: PolyBuf, +last_x: P.I32, +last_y: P.I32, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  _ = C_remotion_render_shapes.draw_polygon(canvas, {Nil{} : List<&2, P.I32>}, {Nil{} : List<&2, P.I32>}, color)
  Unit{}

def flush_poly.while_3(_fuel_3: Nat, _cond: Bool, +k: P.U64, +buf: PolyBuf, +last_x: P.I32, +last_y: P.I32, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  match _fuel_3 _cond:
    case 0n _:
      flush_poly.while_exit_4(k, buf, last_x, last_y, canvas, color)
    case 1n+_ False{}:
      flush_poly.while_exit_4(k, buf, last_x, last_y, canvas, color)
    case 1n+_fuel_3 True{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      flush_poly.while_3(_fuel_3, P.U64.is_lt(k, {P.U64{0, 16} : P.U64}), k, buf, last_x, last_y, canvas, color)

def flush_poly.if_2(cond: Bool, +buf: PolyBuf, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      +last_x = P.List.get_i32(PolyBuf.get_xs(buf), P.U64.to_u32(P.U64.sub(PolyBuf.get_count(buf), {P.U64{0, 1} : P.U64})))
      +last_y = P.List.get_i32(PolyBuf.get_ys(buf), P.U64.to_u32(P.U64.sub(PolyBuf.get_count(buf), {P.U64{0, 1} : P.U64})))
      +k = PolyBuf.get_count(buf)
      flush_poly.while_3(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 16} : P.U64}), k, buf, last_x, last_y, canvas, color)
    case False{}:
      Unit{}

def flush_poly(+canvas: C_remotion_render_canvas.Canvas, +buf: PolyBuf, +color: C_remotion_render_color.Rgba) -> Unit:
  flush_poly.if_2((P.U64.is_ge(PolyBuf.get_count(buf), {P.U64{0, 3} : P.U64}) && P.U64.is_le(PolyBuf.get_count(buf), {P.U64{0, 16} : P.U64})), buf, canvas, color)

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

def flatten_quad.while_exit_6(+k: P.I64, +x2: P.I32, +x0: P.I32, +cx: P.I32, +y2: P.I32, +y0: P.I32, +cy: P.I32, +buf: PolyBuf) -> Unit:
  Unit{}

def flatten_quad.if_7(cond: Bool, +x2: P.I32, +x0: P.I32, +cx: P.I32, +t: P.I64) -> P.I32:
  match cond:
    case True{}:
      x2
    case False{}:
      eval_quad_1d(x0, cx, x2, t)

def flatten_quad.if_8(cond: Bool, +y2: P.I32, +y0: P.I32, +cy: P.I32, +t: P.I64) -> P.I32:
  match cond:
    case True{}:
      y2
    case False{}:
      eval_quad_1d(y0, cy, y2, t)

def flatten_quad.while_5(_fuel_5: Nat, _cond: Bool, +k: P.I64, +x2: P.I32, +x0: P.I32, +cx: P.I32, +y2: P.I32, +y0: P.I32, +cy: P.I32, +buf: PolyBuf) -> Unit:
  match _fuel_5 _cond:
    case 0n _:
      flatten_quad.while_exit_6(k, x2, x0, cx, y2, y0, cy, buf)
    case 1n+_ False{}:
      flatten_quad.while_exit_6(k, x2, x0, cx, y2, y0, cy, buf)
    case 1n+_fuel_5 True{}:
      +t = P.I64.div(P.I64.mul(k, C_remotion_animate_fixed.SCALE()), QUAD_FILL_STEPS())
      +nx = flatten_quad.if_7(P.I64.is_eq(k, QUAD_FILL_STEPS()), x2, x0, cx, t)
      +ny = flatten_quad.if_8(P.I64.is_eq(k, QUAD_FILL_STEPS()), y2, y0, cy, t)
      _ = push_pt(buf, nx, ny)
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      flatten_quad.while_5(_fuel_5, P.I64.is_le(k, QUAD_FILL_STEPS()), k, x2, x0, cx, y2, y0, cy, buf)

def flatten_quad(+buf: PolyBuf, +cx: P.I32, +cy: P.I32, +x2: P.I32, +y2: P.I32) -> Unit:
  +x0 = PolyBuf.get_cur_x(buf)
  +y0 = PolyBuf.get_cur_y(buf)
  +k = {P.I64{0, 1} : P.I64}
  flatten_quad.while_5(U32.to_nat(65536), P.I64.is_le(k, QUAD_FILL_STEPS()), k, x2, x0, cx, y2, y0, cy, buf)

def flatten_cubic.while_exit_10(+k: P.I64, +x3: P.I32, +x0: P.I32, +c1x: P.I32, +c2x: P.I32, +y3: P.I32, +y0: P.I32, +c1y: P.I32, +c2y: P.I32, +buf: PolyBuf) -> Unit:
  Unit{}

def flatten_cubic.if_11(cond: Bool, +x3: P.I32, +x0: P.I32, +c1x: P.I32, +c2x: P.I32, +t: P.I64) -> P.I32:
  match cond:
    case True{}:
      x3
    case False{}:
      eval_cubic_1d(x0, c1x, c2x, x3, t)

def flatten_cubic.if_12(cond: Bool, +y3: P.I32, +y0: P.I32, +c1y: P.I32, +c2y: P.I32, +t: P.I64) -> P.I32:
  match cond:
    case True{}:
      y3
    case False{}:
      eval_cubic_1d(y0, c1y, c2y, y3, t)

def flatten_cubic.while_9(_fuel_9: Nat, _cond: Bool, +k: P.I64, +x3: P.I32, +x0: P.I32, +c1x: P.I32, +c2x: P.I32, +y3: P.I32, +y0: P.I32, +c1y: P.I32, +c2y: P.I32, +buf: PolyBuf) -> Unit:
  match _fuel_9 _cond:
    case 0n _:
      flatten_cubic.while_exit_10(k, x3, x0, c1x, c2x, y3, y0, c1y, c2y, buf)
    case 1n+_ False{}:
      flatten_cubic.while_exit_10(k, x3, x0, c1x, c2x, y3, y0, c1y, c2y, buf)
    case 1n+_fuel_9 True{}:
      +t = P.I64.div(P.I64.mul(k, C_remotion_animate_fixed.SCALE()), CUBIC_FILL_STEPS())
      +nx = flatten_cubic.if_11(P.I64.is_eq(k, CUBIC_FILL_STEPS()), x3, x0, c1x, c2x, t)
      +ny = flatten_cubic.if_12(P.I64.is_eq(k, CUBIC_FILL_STEPS()), y3, y0, c1y, c2y, t)
      _ = push_pt(buf, nx, ny)
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      flatten_cubic.while_9(_fuel_9, P.I64.is_le(k, CUBIC_FILL_STEPS()), k, x3, x0, c1x, c2x, y3, y0, c1y, c2y, buf)

def flatten_cubic(+buf: PolyBuf, +c1x: P.I32, +c1y: P.I32, +c2x: P.I32, +c2y: P.I32, +x3: P.I32, +y3: P.I32) -> Unit:
  +x0 = PolyBuf.get_cur_x(buf)
  +y0 = PolyBuf.get_cur_y(buf)
  +k = {P.I64{0, 1} : P.I64}
  flatten_cubic.while_9(U32.to_nat(65536), P.I64.is_le(k, CUBIC_FILL_STEPS()), k, x3, x0, c1x, c2x, y3, y0, c1y, c2y, buf)

def step_fill_cmd.if_14(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +buf: PolyBuf, +color: C_remotion_render_color.Rgba, +x: U32, +y: U32) -> Unit:
  match cond:
    case True{}:
      _ = flush_poly(canvas, buf, color)
      push_pt(buf, P.I32.from_u32(x), P.I32.from_u32(y))
    case False{}:
      push_pt(buf, P.I32.from_u32(x), P.I32.from_u32(y))

def step_fill_cmd.if_15(cond: Bool, +buf: PolyBuf, +x: U32, +y: U32) -> Unit:
  match cond:
    case True{}:
      _ = push_pt(buf, P.I32.from_u32(x), P.I32.from_u32(y))
      Unit{}
    case False{}:
      Unit{}

def step_fill_cmd.if_16(cond: Bool, +buf: PolyBuf, +cx: U32, +cy: U32, +x: U32, +y: U32) -> Unit:
  match cond:
    case True{}:
      flatten_quad(buf, P.I32.from_u32(cx), P.I32.from_u32(cy), P.I32.from_u32(x), P.I32.from_u32(y))
    case False{}:
      Unit{}

def step_fill_cmd.if_17(cond: Bool, +buf: PolyBuf, +c1x: U32, +c1y: U32, +c2x: U32, +c2y: U32, +x: U32, +y: U32) -> Unit:
  match cond:
    case True{}:
      flatten_cubic(buf, P.I32.from_u32(c1x), P.I32.from_u32(c1y), P.I32.from_u32(c2x), P.I32.from_u32(c2y), P.I32.from_u32(x), P.I32.from_u32(y))
    case False{}:
      Unit{}

def step_fill_cmd.if_18(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +buf: PolyBuf, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      _ = flush_poly(canvas, buf, color)
      Unit{}
    case False{}:
      Unit{}

def step_fill_cmd.match_13(+scrut: C_remotion_render_paths.PathCmd, +buf: PolyBuf, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  match scrut:
    case C_remotion_render_paths.PathCmd.MoveTo{+x, +y}:
      step_fill_cmd.if_14(P.U64.is_ge(PolyBuf.get_count(buf), {P.U64{0, 3} : P.U64}), canvas, buf, color, x, y)
    case C_remotion_render_paths.PathCmd.LineTo{+x, +y}:
      step_fill_cmd.if_15(PolyBuf.get_active(buf), buf, x, y)
    case C_remotion_render_paths.PathCmd.QuadTo{+cx, +cy, +x, +y}:
      step_fill_cmd.if_16(PolyBuf.get_active(buf), buf, cx, cy, x, y)
    case C_remotion_render_paths.PathCmd.CubicTo{+c1x, +c1y, +c2x, +c2y, +x, +y}:
      step_fill_cmd.if_17(PolyBuf.get_active(buf), buf, c1x, c1y, c2x, c2y, x, y)
    case C_remotion_render_paths.PathCmd.Close{}:
      step_fill_cmd.if_18(PolyBuf.get_active(buf), canvas, buf, color)

def step_fill_cmd(+canvas: C_remotion_render_canvas.Canvas, +buf: PolyBuf, +cmd: C_remotion_render_paths.PathCmd, +color: C_remotion_render_color.Rgba) -> Unit:
  step_fill_cmd.match_13(cmd, buf, canvas, color)

def draw_path_fill.while_exit_21(+i: P.U64, +cmds: List<&2, C_remotion_render_paths.PathCmd>, +canvas: C_remotion_render_canvas.Canvas, +buf: PolyBuf, +color: C_remotion_render_color.Rgba) -> Unit:
  flush_poly(canvas, {PolyBuf{{Nil{} : List<&2, P.I32>}, {Nil{} : List<&2, P.I32>}, {P.U64{0, 0} : P.U64}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {False{} : Bool}} : PolyBuf}, color)

def draw_path_fill.while_20(_fuel_20: Nat, _cond: Bool, +i: P.U64, +cmds: List<&2, C_remotion_render_paths.PathCmd>, +canvas: C_remotion_render_canvas.Canvas, +buf: PolyBuf, +color: C_remotion_render_color.Rgba) -> Unit:
  match _fuel_20 _cond:
    case 0n _:
      draw_path_fill.while_exit_21(i, cmds, canvas, buf, color)
    case 1n+_ False{}:
      draw_path_fill.while_exit_21(i, cmds, canvas, buf, color)
    case 1n+_fuel_20 True{}:
      _ = step_fill_cmd(canvas, {PolyBuf{{Nil{} : List<&2, P.I32>}, {Nil{} : List<&2, P.I32>}, {P.U64{0, 0} : P.U64}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {False{} : Bool}} : PolyBuf}, P.List.get_or(C_remotion_render_paths.PathCmd, cmds, U32.to_nat(P.U64.to_u32(i)), {C_remotion_render_paths.PathCmd.MoveTo{} : C_remotion_render_paths.PathCmd}), color)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_path_fill.while_20(_fuel_20, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(C_remotion_render_paths.PathCmd, cmds))), i, cmds, canvas, buf, color)

def draw_path_fill.if_19(cond: Bool, +cmds: List<&2, C_remotion_render_paths.PathCmd>, +canvas: C_remotion_render_canvas.Canvas, +color: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +buf = {PolyBuf{P.List.repeat(P.I32, {16 : U32}, P.I32.from_u32(0)), P.List.repeat(P.I32, {16 : U32}, P.I32.from_u32(0)), {P.U64{0, 0} : P.U64}, P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), {False{} : Bool}} : PolyBuf}
      +i = {P.U64{0, 0} : P.U64}
      draw_path_fill.while_20(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(C_remotion_render_paths.PathCmd, cmds))), i, cmds, canvas, buf, color)

def draw_path_fill(+canvas: C_remotion_render_canvas.Canvas, +cmds: List<&2, C_remotion_render_paths.PathCmd>, +color: C_remotion_render_color.Rgba) -> Unit:
  draw_path_fill.if_19((U32.is_eq(C_remotion_render_color.Rgba.get_a(color), {0 : U32}) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(C_remotion_render_paths.PathCmd, cmds)), {P.U64{0, 0} : P.U64})), cmds, canvas, color)
