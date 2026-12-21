import Base
import ../../rt/prim.bend as P
import ./canvas.bend as M_canvas
import ./color.bend as M_color
import ./shapes.bend as M_shapes
import ../remotion_core/layout.bend as C_remotion_core_layout

def FALLBACK_LINE_BYTES() -> P.U64:
  {P.U64{0, 65536} : P.U64}

def min_i64.if_1(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i64(+a: P.I64, +b: P.I64) -> P.I64:
  min_i64.if_1(P.I64.is_lt(a, b), a, b)

def clamp_range.if_2(cond: Bool, +start: P.I32, +clip_lo: P.I32) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(start)
    case False{}:
      P.I64.from_i32(clip_lo)

def clamp_range.if_3(cond: Bool, +lo64: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      lo64

def clamp_range.if_5(cond: Bool, +max_span: P.U64, +span: P.U64) -> P.U64:
  match cond:
    case True{}:
      max_span
    case False{}:
      span

def clamp_range.if_4(cond: Bool, +hi64: P.I64, +lo: P.I64, +max_span: P.U64) -> P.Tup2<P.U64, P.U64>:
  match cond:
    case True{}:
      P.Tup2{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}}
    case False{}:
      +span = P.I64.to_u64(P.I64.sub(hi64, lo))
      +clamped = clamp_range.if_5(P.U64.is_gt(span, max_span), max_span, span)
      P.Tup2{P.I64.to_u64(lo), clamped}

def clamp_range(+start: P.I32, +len: P.I32, +clip_lo: P.I32, +clip_hi: P.I32, +limit: U32, +max_span: P.U64) -> P.Tup2<P.U64, P.U64>:
  +lo64 = clamp_range.if_2(P.I64.is_gt(P.I64.from_i32(start), P.I64.from_i32(clip_lo)), start, clip_lo)
  +lo = clamp_range.if_3(P.I64.is_lt(lo64, {P.I64{0, 0} : P.I64}), lo64)
  +end64 = P.I64.add(P.I64.from_i32(start), P.I64.from_i32(len))
  +hi64 = min_i64(end64, min_i64(P.I64.from_i32(clip_hi), P.I64.from_u32(limit)))
  clamp_range.if_4(P.I64.is_le(hi64, lo), hi64, lo, max_span)

def init_window_sum.if_7(cond: Bool, +r: P.U64, +len: P.U64) -> P.U64:
  match cond:
    case True{}:
      r
    case False{}:
      P.U64.sub(len, {P.U64{0, 1} : P.U64})

def init_window_sum.while_exit_9(+k: P.U64, +hi: P.U64, +line: List<&2, U32>, +sr: P.U64, +sg: P.U64, +sb: P.U64) -> P.Tup4<P.U64, P.U64, P.U64, P.U64>:
  P.Tup4{sr, sg, sb, P.U64.add(hi, {P.U64{0, 1} : P.U64})}

@unsafe def init_window_sum.if_10(cond: Bool, +sr: P.U64, +line: List<&2, U32>, +idx: P.U64, +sg: P.U64, +sb: P.U64, +k: P.U64, +hi: P.U64, +_fuel_8: Nat) -> P.Tup4<P.U64, P.U64, P.U64, P.U64>:
  match cond:
    case True{}:
      +sr = P.U64.add(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(idx))))
      +sg = P.U64.add(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.add(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64})))))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      init_window_sum.while_8(_fuel_8, P.U64.is_le(k, hi), k, hi, line, sr, sg, sb)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      init_window_sum.while_8(_fuel_8, P.U64.is_le(k, hi), k, hi, line, sr, sg, sb)

@unsafe def init_window_sum.while_8(_fuel_8: Nat, _cond: Bool, +k: P.U64, +hi: P.U64, +line: List<&2, U32>, +sr: P.U64, +sg: P.U64, +sb: P.U64) -> P.Tup4<P.U64, P.U64, P.U64, P.U64>:
  match _fuel_8 _cond:
    case 0n _:
      init_window_sum.while_exit_9(k, hi, line, sr, sg, sb)
    case 1n+_ False{}:
      init_window_sum.while_exit_9(k, hi, line, sr, sg, sb)
    case 1n+_fuel_8 True{}:
      +idx = P.U64.mul(k, {P.U64{0, 3} : P.U64})
      init_window_sum.if_10(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line))), sr, line, idx, sg, sb, k, hi, _fuel_8)

def init_window_sum.if_6(cond: Bool, +r: P.U64, +len: P.U64, +line: List<&2, U32>) -> P.Tup4<P.U64, P.U64, P.U64, P.U64>:
  match cond:
    case True{}:
      P.Tup4{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}}
    case False{}:
      +hi = init_window_sum.if_7(P.U64.is_lt(r, len), r, len)
      +sr = {P.U64{0, 0} : P.U64}
      +sg = {P.U64{0, 0} : P.U64}
      +sb = {P.U64{0, 0} : P.U64}
      +k = {P.U64{0, 0} : P.U64}
      init_window_sum.while_8(U32.to_nat(65536), P.U64.is_le(k, hi), k, hi, line, sr, sg, sb)

def init_window_sum(+line: List<&2, U32>, +len: P.U64, +r: P.U64) -> P.Tup4<P.U64, P.U64, P.U64, P.U64>:
  init_window_sum.if_6(P.U64.is_eq(len, {P.U64{0, 0} : P.U64}), r, len, line)

def copy_horiz_row.while_exit_12(+i: P.U64, +rw: P.U64, +line: List<&2, U32>, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def copy_horiz_row.if_13(cond: Bool, +line: List<&2, U32>, +i: P.U64, +canvas: M_canvas.Canvas, +src: P.U64, +rw: P.U64, +_fuel_11: Nat, +row_base: P.U64, +x0: P.U64, +plen: P.U64) -> Unit:
  match cond:
    case True{}:
      +line = P.List.set_at(U32, line, U32.to_nat(P.U64.to_u32(P.U64.mul(i, {P.U64{0, 3} : P.U64}))), P.List.get_u32(M_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(src)))
      +line = P.List.set_at(U32, line, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64}))), P.List.get_u32(M_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(src, {P.U64{0, 1} : P.U64}))))
      +line = P.List.set_at(U32, line, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}))), P.List.get_u32(M_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(src, {P.U64{0, 2} : P.U64}))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_horiz_row.while_11(_fuel_11, (P.U64.is_lt(i, rw) && P.U64.is_lt(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), i, rw, line, row_base, x0, plen, canvas)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_horiz_row.while_11(_fuel_11, (P.U64.is_lt(i, rw) && P.U64.is_lt(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), i, rw, line, row_base, x0, plen, canvas)

@unsafe def copy_horiz_row.while_11(_fuel_11: Nat, _cond: Bool, +i: P.U64, +rw: P.U64, +line: List<&2, U32>, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match _fuel_11 _cond:
    case 0n _:
      copy_horiz_row.while_exit_12(i, rw, line, row_base, x0, plen, canvas)
    case 1n+_ False{}:
      copy_horiz_row.while_exit_12(i, rw, line, row_base, x0, plen, canvas)
    case 1n+_fuel_11 True{}:
      +src = P.U64.add(row_base, P.U64.mul(P.U64.add(x0, i), {P.U64{0, 3} : P.U64}))
      copy_horiz_row.if_13(P.U64.is_lt(P.U64.add(src, {P.U64{0, 2} : P.U64}), plen), line, i, canvas, src, rw, _fuel_11, row_base, x0, plen)

def copy_horiz_row(+canvas: M_canvas.Canvas, +py: P.U64, +x0: P.U64, +rw: P.U64, +line: List<&2, U32>) -> Unit:
  +row_base = P.U64.mul(P.U64.mul(py, P.U64.from_u32(M_canvas.Canvas.get_width(canvas))), {P.U64{0, 3} : P.U64})
  +plen = P.U64.from_u32(P.List.len_u32(U32, M_canvas.Canvas.get_pixels(canvas)))
  +i = {P.U64{0, 0} : P.U64}
  copy_horiz_row.while_11(U32.to_nat(65536), (P.U64.is_lt(i, rw) && P.U64.is_lt(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), i, rw, line, row_base, x0, plen, canvas)

def blur_horiz_row.while_exit_16(+x: P.U64, +rw: P.U64, +row_base: P.U64, +x0: P.U64, +count: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas, +sr: P.U64, +sg: P.U64, +sb: P.U64, +r: P.U64, +line: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def blur_horiz_row.if_19(cond: Bool, +x: P.U64, +r: P.U64, +sr: P.U64, +line: List<&2, U32>, +sg: P.U64, +sb: P.U64, +count: P.U64, +rw: P.U64, +_fuel_15: Nat, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sub = P.U64.mul(P.U64.sub(x, r), {P.U64{0, 3} : P.U64})
      +sr = P.U64.sub(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(sub))))
      +sg = P.U64.sub(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.sub(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 2} : P.U64})))))
      +count = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      blur_horiz_row.while_15(_fuel_15, P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)
    case False{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      blur_horiz_row.while_15(_fuel_15, P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)

@unsafe def blur_horiz_row.if_20(cond: Bool, +x: P.U64, +r: P.U64, +sr: P.U64, +line: List<&2, U32>, +sg: P.U64, +sb: P.U64, +count: P.U64, +rw: P.U64, +_fuel_15: Nat, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sub = P.U64.mul(P.U64.sub(x, r), {P.U64{0, 3} : P.U64})
      +sr = P.U64.sub(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(sub))))
      +sg = P.U64.sub(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.sub(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 2} : P.U64})))))
      +count = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      blur_horiz_row.while_15(_fuel_15, P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)
    case False{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      blur_horiz_row.while_15(_fuel_15, P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)

def blur_horiz_row.if_18(cond: Bool, +sr: P.U64, +line: List<&2, U32>, +add_i: P.U64, +sg: P.U64, +sb: P.U64, +count: P.U64, +x: P.U64, +r: P.U64, +rw: P.U64, +_fuel_15: Nat, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sr = P.U64.add(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.mul(add_i, {P.U64{0, 3} : P.U64})))))
      +sg = P.U64.add(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.add(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64})))))
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      blur_horiz_row.if_19(((P.U64.is_ge(x, r) && P.U64.is_gt(count, {P.U64{0, 1} : P.U64})) && P.U64.is_lt(P.U64.add(P.U64.mul(P.U64.sub(x, r), {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), x, r, sr, line, sg, sb, count, rw, _fuel_15, row_base, x0, plen, canvas)
    case False{}:
      blur_horiz_row.if_20(((P.U64.is_ge(x, r) && P.U64.is_gt(count, {P.U64{0, 1} : P.U64})) && P.U64.is_lt(P.U64.add(P.U64.mul(P.U64.sub(x, r), {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), x, r, sr, line, sg, sb, count, rw, _fuel_15, row_base, x0, plen, canvas)

@unsafe def blur_horiz_row.if_22(cond: Bool, +x: P.U64, +r: P.U64, +sr: P.U64, +line: List<&2, U32>, +sg: P.U64, +sb: P.U64, +count: P.U64, +rw: P.U64, +_fuel_15: Nat, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sub = P.U64.mul(P.U64.sub(x, r), {P.U64{0, 3} : P.U64})
      +sr = P.U64.sub(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(sub))))
      +sg = P.U64.sub(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.sub(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 2} : P.U64})))))
      +count = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      blur_horiz_row.while_15(_fuel_15, P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)
    case False{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      blur_horiz_row.while_15(_fuel_15, P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)

@unsafe def blur_horiz_row.if_23(cond: Bool, +x: P.U64, +r: P.U64, +sr: P.U64, +line: List<&2, U32>, +sg: P.U64, +sb: P.U64, +count: P.U64, +rw: P.U64, +_fuel_15: Nat, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sub = P.U64.mul(P.U64.sub(x, r), {P.U64{0, 3} : P.U64})
      +sr = P.U64.sub(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(sub))))
      +sg = P.U64.sub(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.sub(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 2} : P.U64})))))
      +count = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      blur_horiz_row.while_15(_fuel_15, P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)
    case False{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      blur_horiz_row.while_15(_fuel_15, P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)

def blur_horiz_row.if_21(cond: Bool, +sr: P.U64, +line: List<&2, U32>, +add_i: P.U64, +sg: P.U64, +sb: P.U64, +count: P.U64, +x: P.U64, +r: P.U64, +rw: P.U64, +_fuel_15: Nat, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sr = P.U64.add(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.mul(add_i, {P.U64{0, 3} : P.U64})))))
      +sg = P.U64.add(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.add(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64})))))
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      blur_horiz_row.if_22(((P.U64.is_ge(x, r) && P.U64.is_gt(count, {P.U64{0, 1} : P.U64})) && P.U64.is_lt(P.U64.add(P.U64.mul(P.U64.sub(x, r), {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), x, r, sr, line, sg, sb, count, rw, _fuel_15, row_base, x0, plen, canvas)
    case False{}:
      blur_horiz_row.if_23(((P.U64.is_ge(x, r) && P.U64.is_gt(count, {P.U64{0, 1} : P.U64})) && P.U64.is_lt(P.U64.add(P.U64.mul(P.U64.sub(x, r), {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), x, r, sr, line, sg, sb, count, rw, _fuel_15, row_base, x0, plen, canvas)

def blur_horiz_row.if_17(cond: Bool, +canvas: M_canvas.Canvas, +dst: P.U64, +sr: P.U64, +count: P.U64, +sg: P.U64, +sb: P.U64, +x: P.U64, +r: P.U64, +rw: P.U64, +line: List<&2, U32>, +_fuel_15: Nat, +row_base: P.U64, +x0: P.U64, +plen: P.U64) -> Unit:
  match cond:
    case True{}:
      +add_i = P.U64.add(P.U64.add(x, {P.U64{0, 1} : P.U64}), r)
      blur_horiz_row.if_18((P.U64.is_lt(add_i, rw) && P.U64.is_lt(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), sr, line, add_i, sg, sb, count, x, r, rw, _fuel_15, row_base, x0, plen, canvas)
    case False{}:
      +add_i = P.U64.add(P.U64.add(x, {P.U64{0, 1} : P.U64}), r)
      blur_horiz_row.if_21((P.U64.is_lt(add_i, rw) && P.U64.is_lt(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), sr, line, add_i, sg, sb, count, x, r, rw, _fuel_15, row_base, x0, plen, canvas)

@unsafe def blur_horiz_row.while_15(_fuel_15: Nat, _cond: Bool, +x: P.U64, +rw: P.U64, +row_base: P.U64, +x0: P.U64, +count: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas, +sr: P.U64, +sg: P.U64, +sb: P.U64, +r: P.U64, +line: List<&2, U32>) -> Unit:
  match _fuel_15 _cond:
    case 0n _:
      blur_horiz_row.while_exit_16(x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)
    case 1n+_ False{}:
      blur_horiz_row.while_exit_16(x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)
    case 1n+_fuel_15 True{}:
      +dst = P.U64.add(row_base, P.U64.mul(P.U64.add(x0, x), {P.U64{0, 3} : P.U64}))
      blur_horiz_row.if_17((P.U64.is_gt(count, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(P.U64.add(dst, {P.U64{0, 2} : P.U64}), plen)), canvas, dst, sr, count, sg, sb, x, r, rw, line, _fuel_15, row_base, x0, plen)

def blur_horiz_row.unpack_14(tup: P.Tup4<P.U64, P.U64, P.U64, P.U64>, +rw: P.U64, +row_base: P.U64, +x0: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas, +r: P.U64, +line: List<&2, U32>) -> Unit:
  match tup:
    case P.Tup4{+sr, +sg, +sb, +count}:
      +x = {P.U64{0, 0} : P.U64}
      blur_horiz_row.while_15(U32.to_nat(65536), P.U64.is_lt(x, rw), x, rw, row_base, x0, count, plen, canvas, sr, sg, sb, r, line)

def blur_horiz_row(+canvas: M_canvas.Canvas, +py: P.U64, +x0: P.U64, +rw: P.U64, +r: P.U64, +line: List<&2, U32>) -> Unit:
  _ = copy_horiz_row(canvas, py, x0, rw, line)
  +row_base = P.U64.mul(P.U64.mul(py, P.U64.from_u32(M_canvas.Canvas.get_width(canvas))), {P.U64{0, 3} : P.U64})
  +plen = P.U64.from_u32(P.List.len_u32(U32, M_canvas.Canvas.get_pixels(canvas)))
  blur_horiz_row.unpack_14(init_window_sum(line, rw, r), rw, row_base, x0, plen, canvas, r, line)

def copy_vert_col.while_exit_25(+i: P.U64, +rh: P.U64, +line: List<&2, U32>, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def copy_vert_col.if_26(cond: Bool, +line: List<&2, U32>, +i: P.U64, +canvas: M_canvas.Canvas, +src: P.U64, +rh: P.U64, +_fuel_24: Nat, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64) -> Unit:
  match cond:
    case True{}:
      +line = P.List.set_at(U32, line, U32.to_nat(P.U64.to_u32(P.U64.mul(i, {P.U64{0, 3} : P.U64}))), P.List.get_u32(M_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(src)))
      +line = P.List.set_at(U32, line, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64}))), P.List.get_u32(M_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(src, {P.U64{0, 1} : P.U64}))))
      +line = P.List.set_at(U32, line, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}))), P.List.get_u32(M_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(src, {P.U64{0, 2} : P.U64}))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_vert_col.while_24(_fuel_24, (P.U64.is_lt(i, rh) && P.U64.is_lt(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), i, rh, line, y0, stride, col_off, plen, canvas)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_vert_col.while_24(_fuel_24, (P.U64.is_lt(i, rh) && P.U64.is_lt(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), i, rh, line, y0, stride, col_off, plen, canvas)

@unsafe def copy_vert_col.while_24(_fuel_24: Nat, _cond: Bool, +i: P.U64, +rh: P.U64, +line: List<&2, U32>, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match _fuel_24 _cond:
    case 0n _:
      copy_vert_col.while_exit_25(i, rh, line, y0, stride, col_off, plen, canvas)
    case 1n+_ False{}:
      copy_vert_col.while_exit_25(i, rh, line, y0, stride, col_off, plen, canvas)
    case 1n+_fuel_24 True{}:
      +src = P.U64.add(P.U64.mul(P.U64.add(y0, i), stride), col_off)
      copy_vert_col.if_26(P.U64.is_lt(P.U64.add(src, {P.U64{0, 2} : P.U64}), plen), line, i, canvas, src, rh, _fuel_24, y0, stride, col_off, plen)

def copy_vert_col(+canvas: M_canvas.Canvas, +px: P.U64, +y0: P.U64, +rh: P.U64, +line: List<&2, U32>) -> Unit:
  +stride = P.U64.mul(P.U64.from_u32(M_canvas.Canvas.get_width(canvas)), {P.U64{0, 3} : P.U64})
  +col_off = P.U64.mul(px, {P.U64{0, 3} : P.U64})
  +plen = P.U64.from_u32(P.List.len_u32(U32, M_canvas.Canvas.get_pixels(canvas)))
  +i = {P.U64{0, 0} : P.U64}
  copy_vert_col.while_24(U32.to_nat(65536), (P.U64.is_lt(i, rh) && P.U64.is_lt(P.U64.add(P.U64.mul(i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), i, rh, line, y0, stride, col_off, plen, canvas)

def blur_vert_col.while_exit_29(+y: P.U64, +rh: P.U64, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +count: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas, +sr: P.U64, +sg: P.U64, +sb: P.U64, +r: P.U64, +line: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def blur_vert_col.if_32(cond: Bool, +y: P.U64, +r: P.U64, +sr: P.U64, +line: List<&2, U32>, +sg: P.U64, +sb: P.U64, +count: P.U64, +rh: P.U64, +_fuel_28: Nat, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sub = P.U64.mul(P.U64.sub(y, r), {P.U64{0, 3} : P.U64})
      +sr = P.U64.sub(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(sub))))
      +sg = P.U64.sub(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.sub(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 2} : P.U64})))))
      +count = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      blur_vert_col.while_28(_fuel_28, P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)
    case False{}:
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      blur_vert_col.while_28(_fuel_28, P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)

@unsafe def blur_vert_col.if_33(cond: Bool, +y: P.U64, +r: P.U64, +sr: P.U64, +line: List<&2, U32>, +sg: P.U64, +sb: P.U64, +count: P.U64, +rh: P.U64, +_fuel_28: Nat, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sub = P.U64.mul(P.U64.sub(y, r), {P.U64{0, 3} : P.U64})
      +sr = P.U64.sub(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(sub))))
      +sg = P.U64.sub(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.sub(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 2} : P.U64})))))
      +count = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      blur_vert_col.while_28(_fuel_28, P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)
    case False{}:
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      blur_vert_col.while_28(_fuel_28, P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)

def blur_vert_col.if_31(cond: Bool, +sr: P.U64, +line: List<&2, U32>, +add_i: P.U64, +sg: P.U64, +sb: P.U64, +count: P.U64, +y: P.U64, +r: P.U64, +rh: P.U64, +_fuel_28: Nat, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sr = P.U64.add(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.mul(add_i, {P.U64{0, 3} : P.U64})))))
      +sg = P.U64.add(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.add(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64})))))
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      blur_vert_col.if_32(((P.U64.is_ge(y, r) && P.U64.is_gt(count, {P.U64{0, 1} : P.U64})) && P.U64.is_lt(P.U64.add(P.U64.mul(P.U64.sub(y, r), {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), y, r, sr, line, sg, sb, count, rh, _fuel_28, y0, stride, col_off, plen, canvas)
    case False{}:
      blur_vert_col.if_33(((P.U64.is_ge(y, r) && P.U64.is_gt(count, {P.U64{0, 1} : P.U64})) && P.U64.is_lt(P.U64.add(P.U64.mul(P.U64.sub(y, r), {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), y, r, sr, line, sg, sb, count, rh, _fuel_28, y0, stride, col_off, plen, canvas)

@unsafe def blur_vert_col.if_35(cond: Bool, +y: P.U64, +r: P.U64, +sr: P.U64, +line: List<&2, U32>, +sg: P.U64, +sb: P.U64, +count: P.U64, +rh: P.U64, +_fuel_28: Nat, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sub = P.U64.mul(P.U64.sub(y, r), {P.U64{0, 3} : P.U64})
      +sr = P.U64.sub(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(sub))))
      +sg = P.U64.sub(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.sub(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 2} : P.U64})))))
      +count = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      blur_vert_col.while_28(_fuel_28, P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)
    case False{}:
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      blur_vert_col.while_28(_fuel_28, P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)

@unsafe def blur_vert_col.if_36(cond: Bool, +y: P.U64, +r: P.U64, +sr: P.U64, +line: List<&2, U32>, +sg: P.U64, +sb: P.U64, +count: P.U64, +rh: P.U64, +_fuel_28: Nat, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sub = P.U64.mul(P.U64.sub(y, r), {P.U64{0, 3} : P.U64})
      +sr = P.U64.sub(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(sub))))
      +sg = P.U64.sub(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.sub(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(sub, {P.U64{0, 2} : P.U64})))))
      +count = P.U64.sub(count, {P.U64{0, 1} : P.U64})
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      blur_vert_col.while_28(_fuel_28, P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)
    case False{}:
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      blur_vert_col.while_28(_fuel_28, P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)

def blur_vert_col.if_34(cond: Bool, +sr: P.U64, +line: List<&2, U32>, +add_i: P.U64, +sg: P.U64, +sb: P.U64, +count: P.U64, +y: P.U64, +r: P.U64, +rh: P.U64, +_fuel_28: Nat, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +sr = P.U64.add(sr, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.mul(add_i, {P.U64{0, 3} : P.U64})))))
      +sg = P.U64.add(sg, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64})))))
      +sb = P.U64.add(sb, P.U64.from_u32(P.List.get_u32(line, P.U64.to_u32(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64})))))
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      blur_vert_col.if_35(((P.U64.is_ge(y, r) && P.U64.is_gt(count, {P.U64{0, 1} : P.U64})) && P.U64.is_lt(P.U64.add(P.U64.mul(P.U64.sub(y, r), {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), y, r, sr, line, sg, sb, count, rh, _fuel_28, y0, stride, col_off, plen, canvas)
    case False{}:
      blur_vert_col.if_36(((P.U64.is_ge(y, r) && P.U64.is_gt(count, {P.U64{0, 1} : P.U64})) && P.U64.is_lt(P.U64.add(P.U64.mul(P.U64.sub(y, r), {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), y, r, sr, line, sg, sb, count, rh, _fuel_28, y0, stride, col_off, plen, canvas)

def blur_vert_col.if_30(cond: Bool, +canvas: M_canvas.Canvas, +dst: P.U64, +sr: P.U64, +count: P.U64, +sg: P.U64, +sb: P.U64, +y: P.U64, +r: P.U64, +rh: P.U64, +line: List<&2, U32>, +_fuel_28: Nat, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64) -> Unit:
  match cond:
    case True{}:
      +add_i = P.U64.add(P.U64.add(y, {P.U64{0, 1} : P.U64}), r)
      blur_vert_col.if_31((P.U64.is_lt(add_i, rh) && P.U64.is_lt(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), sr, line, add_i, sg, sb, count, y, r, rh, _fuel_28, y0, stride, col_off, plen, canvas)
    case False{}:
      +add_i = P.U64.add(P.U64.add(y, {P.U64{0, 1} : P.U64}), r)
      blur_vert_col.if_34((P.U64.is_lt(add_i, rh) && P.U64.is_lt(P.U64.add(P.U64.mul(add_i, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, line)))), sr, line, add_i, sg, sb, count, y, r, rh, _fuel_28, y0, stride, col_off, plen, canvas)

@unsafe def blur_vert_col.while_28(_fuel_28: Nat, _cond: Bool, +y: P.U64, +rh: P.U64, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +count: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas, +sr: P.U64, +sg: P.U64, +sb: P.U64, +r: P.U64, +line: List<&2, U32>) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      blur_vert_col.while_exit_29(y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)
    case 1n+_ False{}:
      blur_vert_col.while_exit_29(y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)
    case 1n+_fuel_28 True{}:
      +dst = P.U64.add(P.U64.mul(P.U64.add(y0, y), stride), col_off)
      blur_vert_col.if_30((P.U64.is_gt(count, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(P.U64.add(dst, {P.U64{0, 2} : P.U64}), plen)), canvas, dst, sr, count, sg, sb, y, r, rh, line, _fuel_28, y0, stride, col_off, plen)

def blur_vert_col.unpack_27(tup: P.Tup4<P.U64, P.U64, P.U64, P.U64>, +rh: P.U64, +y0: P.U64, +stride: P.U64, +col_off: P.U64, +plen: P.U64, +canvas: M_canvas.Canvas, +r: P.U64, +line: List<&2, U32>) -> Unit:
  match tup:
    case P.Tup4{+sr, +sg, +sb, +count}:
      +y = {P.U64{0, 0} : P.U64}
      blur_vert_col.while_28(U32.to_nat(65536), P.U64.is_lt(y, rh), y, rh, y0, stride, col_off, count, plen, canvas, sr, sg, sb, r, line)

def blur_vert_col(+canvas: M_canvas.Canvas, +px: P.U64, +y0: P.U64, +rh: P.U64, +r: P.U64, +line: List<&2, U32>) -> Unit:
  _ = copy_vert_col(canvas, px, y0, rh, line)
  +stride = P.U64.mul(P.U64.from_u32(M_canvas.Canvas.get_width(canvas)), {P.U64{0, 3} : P.U64})
  +col_off = P.U64.mul(px, {P.U64{0, 3} : P.U64})
  +plen = P.U64.from_u32(P.List.len_u32(U32, M_canvas.Canvas.get_pixels(canvas)))
  blur_vert_col.unpack_27(init_window_sum(line, rh, r), rh, y0, stride, col_off, plen, canvas, r, line)

def box_blur_rect_scratch.if_41(cond: Bool, +rw: P.U64, +rh: P.U64) -> P.U64:
  match cond:
    case True{}:
      rw
    case False{}:
      rh

def box_blur_rect_scratch.while_exit_46(+px: P.U64, +x0: P.U64, +rw: P.U64, +scratch: List<&2, U32>, +rh: P.U64, +canvas: M_canvas.Canvas, +y0: P.U64, +r: P.U64) -> Bool:
  {True{} : Bool}

def box_blur_rect_scratch.while_45(_fuel_45: Nat, _cond: Bool, +px: P.U64, +x0: P.U64, +rw: P.U64, +scratch: List<&2, U32>, +rh: P.U64, +canvas: M_canvas.Canvas, +y0: P.U64, +r: P.U64) -> Bool:
  match _fuel_45 _cond:
    case 0n _:
      box_blur_rect_scratch.while_exit_46(px, x0, rw, scratch, rh, canvas, y0, r)
    case 1n+_ False{}:
      box_blur_rect_scratch.while_exit_46(px, x0, rw, scratch, rh, canvas, y0, r)
    case 1n+_fuel_45 True{}:
      +line = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, scratch, P.U64.to_u32(P.U64.mul(rh, {P.U64{0, 3} : P.U64}))))
      _ = blur_vert_col(canvas, px, y0, rh, r, line)
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      box_blur_rect_scratch.while_45(_fuel_45, P.U64.is_lt(px, P.U64.add(x0, rw)), px, x0, rw, scratch, rh, canvas, y0, r)

def box_blur_rect_scratch.while_exit_44(+py: P.U64, +y0: P.U64, +rh: P.U64, +scratch: List<&2, U32>, +rw: P.U64, +canvas: M_canvas.Canvas, +x0: P.U64, +r: P.U64) -> Bool:
  +px = x0
  box_blur_rect_scratch.while_45(U32.to_nat(65536), P.U64.is_lt(px, P.U64.add(x0, rw)), px, x0, rw, scratch, rh, canvas, y0, r)

def box_blur_rect_scratch.while_43(_fuel_43: Nat, _cond: Bool, +py: P.U64, +y0: P.U64, +rh: P.U64, +scratch: List<&2, U32>, +rw: P.U64, +canvas: M_canvas.Canvas, +x0: P.U64, +r: P.U64) -> Bool:
  match _fuel_43 _cond:
    case 0n _:
      box_blur_rect_scratch.while_exit_44(py, y0, rh, scratch, rw, canvas, x0, r)
    case 1n+_ False{}:
      box_blur_rect_scratch.while_exit_44(py, y0, rh, scratch, rw, canvas, x0, r)
    case 1n+_fuel_43 True{}:
      +line = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, scratch, P.U64.to_u32(P.U64.mul(rw, {P.U64{0, 3} : P.U64}))))
      _ = blur_horiz_row(canvas, py, x0, rw, r, line)
      +py = P.U64.add(py, {P.U64{0, 1} : P.U64})
      box_blur_rect_scratch.while_43(_fuel_43, P.U64.is_lt(py, P.U64.add(y0, rh)), py, y0, rh, scratch, rw, canvas, x0, r)

def box_blur_rect_scratch.if_42(cond: Bool, +y0: P.U64, +rh: P.U64, +scratch: List<&2, U32>, +rw: P.U64, +canvas: M_canvas.Canvas, +x0: P.U64, +r: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +py = y0
      box_blur_rect_scratch.while_43(U32.to_nat(65536), P.U64.is_lt(py, P.U64.add(y0, rh)), py, y0, rh, scratch, rw, canvas, x0, r)

def box_blur_rect_scratch.if_40(cond: Bool, +rw: P.U64, +rh: P.U64, +scratch: List<&2, U32>, +y0: P.U64, +canvas: M_canvas.Canvas, +x0: P.U64, +r: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +max_span = box_blur_rect_scratch.if_41(P.U64.is_gt(rw, rh), rw, rh)
      box_blur_rect_scratch.if_42(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, scratch)), P.U64.mul(max_span, {P.U64{0, 3} : P.U64})), y0, rh, scratch, rw, canvas, x0, r)

def box_blur_rect_scratch.unpack_39(tup: P.Tup2<P.U64, P.U64>, +rw: P.U64, +scratch: List<&2, U32>, +canvas: M_canvas.Canvas, +x0: P.U64, +r: P.U64) -> Bool:
  match tup:
    case P.Tup2{+y0, +rh}:
      box_blur_rect_scratch.if_40((P.U64.is_eq(rw, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(rh, {P.U64{0, 0} : P.U64})), rw, rh, scratch, y0, canvas, x0, r)

def box_blur_rect_scratch.unpack_38(tup: P.Tup2<P.U64, P.U64>, +y: P.I32, +h: P.I32, +canvas: M_canvas.Canvas, +scratch: List<&2, U32>, +r: P.U64) -> Bool:
  match tup:
    case P.Tup2{+x0, +rw}:
      box_blur_rect_scratch.unpack_39(clamp_range(y, h, C_remotion_core_layout.Rect.get_y(M_canvas.Canvas.get_clip(canvas)), C_remotion_core_layout.Rect.bottom(M_canvas.Canvas.get_clip(canvas)), M_canvas.Canvas.get_height(canvas), P.U64.from_u32(M_canvas.Canvas.get_height(canvas))), rw, scratch, canvas, x0, r)

def box_blur_rect_scratch.if_37(cond: Bool, +radius: P.I32, +x: P.I32, +w: P.I32, +canvas: M_canvas.Canvas, +y: P.I32, +h: P.I32, +scratch: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +r = P.I64.to_u64(P.I64.from_i32(radius))
      box_blur_rect_scratch.unpack_38(clamp_range(x, w, C_remotion_core_layout.Rect.get_x(M_canvas.Canvas.get_clip(canvas)), C_remotion_core_layout.Rect.right(M_canvas.Canvas.get_clip(canvas)), M_canvas.Canvas.get_width(canvas), P.U64.from_u32(M_canvas.Canvas.get_width(canvas))), y, h, canvas, scratch, r)

def box_blur_rect_scratch(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32, +scratch: List<&2, U32>) -> Bool:
  box_blur_rect_scratch.if_37(((((P.I32.is_le(w, P.I32.from_u32(0)) || P.I32.is_le(h, P.I32.from_u32(0))) || P.I32.is_le(radius, P.I32.from_u32(0))) || U32.is_eq(M_canvas.Canvas.get_width(canvas), {0 : U32})) || U32.is_eq(M_canvas.Canvas.get_height(canvas), {0 : U32})), radius, x, w, canvas, y, h, scratch)

def box_blur_rect(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +radius: P.I32) -> Unit:
  +line = P.List.repeat(U32, P.U64.to_u32(FALLBACK_LINE_BYTES()), {0 : U32})
  +_ = box_blur_rect_scratch(canvas, x, y, w, h, radius, line)
  Unit{}

def tint_rect(+canvas: M_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +tint: M_color.Rgba) -> Unit:
  M_shapes.draw_rect(canvas, x, y, w, h, tint)
