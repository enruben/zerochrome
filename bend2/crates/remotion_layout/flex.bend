import Base
import ../../rt/prim.bend as P

type FlexStyle is Data:
  FlexStyle{width_q16: P.I64, height_q16: P.I64, flex_basis_q16: P.I64, flex_grow_q16: P.I64, flex_shrink_q16: P.I64, flex_wrap: U32, flex_dir: U32, justify: U32, align_items: U32, align_self: U32, margin_l: P.I64, margin_t: P.I64, margin_r: P.I64, margin_b: P.I64, pad_l: P.I64, pad_t: P.I64, pad_r: P.I64, pad_b: P.I64, gap_q16: P.I64, min_w: P.I64, max_w: P.I64, min_h: P.I64, max_h: P.I64, has_w: Bool, has_h: Bool, has_basis: Bool}

def FlexStyle.get_width_q16(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{width_q16, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      width_q16

def FlexStyle.get_height_q16(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, height_q16, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      height_q16

def FlexStyle.get_flex_basis_q16(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, flex_basis_q16, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      flex_basis_q16

def FlexStyle.get_flex_grow_q16(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, flex_grow_q16, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      flex_grow_q16

def FlexStyle.get_flex_shrink_q16(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, flex_shrink_q16, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      flex_shrink_q16

def FlexStyle.get_flex_wrap(s: FlexStyle) -> U32:
  match s:
    case FlexStyle{_, _, _, _, _, flex_wrap, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      flex_wrap

def FlexStyle.get_flex_dir(s: FlexStyle) -> U32:
  match s:
    case FlexStyle{_, _, _, _, _, _, flex_dir, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      flex_dir

def FlexStyle.get_justify(s: FlexStyle) -> U32:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, justify, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      justify

def FlexStyle.get_align_items(s: FlexStyle) -> U32:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, align_items, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      align_items

def FlexStyle.get_align_self(s: FlexStyle) -> U32:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, align_self, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      align_self

def FlexStyle.get_margin_l(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, margin_l, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      margin_l

def FlexStyle.get_margin_t(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, margin_t, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      margin_t

def FlexStyle.get_margin_r(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, margin_r, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      margin_r

def FlexStyle.get_margin_b(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, margin_b, _, _, _, _, _, _, _, _, _, _, _, _}:
      margin_b

def FlexStyle.get_pad_l(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, pad_l, _, _, _, _, _, _, _, _, _, _, _}:
      pad_l

def FlexStyle.get_pad_t(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, pad_t, _, _, _, _, _, _, _, _, _, _}:
      pad_t

def FlexStyle.get_pad_r(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, pad_r, _, _, _, _, _, _, _, _, _}:
      pad_r

def FlexStyle.get_pad_b(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, pad_b, _, _, _, _, _, _, _, _}:
      pad_b

def FlexStyle.get_gap_q16(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, gap_q16, _, _, _, _, _, _, _}:
      gap_q16

def FlexStyle.get_min_w(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, min_w, _, _, _, _, _, _}:
      min_w

def FlexStyle.get_max_w(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, max_w, _, _, _, _, _}:
      max_w

def FlexStyle.get_min_h(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, min_h, _, _, _, _}:
      min_h

def FlexStyle.get_max_h(s: FlexStyle) -> P.I64:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, max_h, _, _, _}:
      max_h

def FlexStyle.get_has_w(s: FlexStyle) -> Bool:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, has_w, _, _}:
      has_w

def FlexStyle.get_has_h(s: FlexStyle) -> Bool:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, has_h, _}:
      has_h

def FlexStyle.get_has_basis(s: FlexStyle) -> Bool:
  match s:
    case FlexStyle{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, has_basis}:
      has_basis

type NodeBox is Data:
  NodeBox{parent: P.I32, first_child: P.I32, next_sibling: P.I32, style_idx: U32, intrinsic_w_q16: P.I64, intrinsic_h_q16: P.I64}

def NodeBox.get_parent(s: NodeBox) -> P.I32:
  match s:
    case NodeBox{parent, _, _, _, _, _}:
      parent

def NodeBox.get_first_child(s: NodeBox) -> P.I32:
  match s:
    case NodeBox{_, first_child, _, _, _, _}:
      first_child

def NodeBox.get_next_sibling(s: NodeBox) -> P.I32:
  match s:
    case NodeBox{_, _, next_sibling, _, _, _}:
      next_sibling

def NodeBox.get_style_idx(s: NodeBox) -> U32:
  match s:
    case NodeBox{_, _, _, style_idx, _, _}:
      style_idx

def NodeBox.get_intrinsic_w_q16(s: NodeBox) -> P.I64:
  match s:
    case NodeBox{_, _, _, _, intrinsic_w_q16, _}:
      intrinsic_w_q16

def NodeBox.get_intrinsic_h_q16(s: NodeBox) -> P.I64:
  match s:
    case NodeBox{_, _, _, _, _, intrinsic_h_q16}:
      intrinsic_h_q16

type LineSums is Data:
  LineSums{sum_outer: P.I64, grow_sum: P.I64, weight_sum: P.I64, line_cross: P.I64}

def LineSums.get_sum_outer(s: LineSums) -> P.I64:
  match s:
    case LineSums{sum_outer, _, _, _}:
      sum_outer

def LineSums.get_grow_sum(s: LineSums) -> P.I64:
  match s:
    case LineSums{_, grow_sum, _, _}:
      grow_sum

def LineSums.get_weight_sum(s: LineSums) -> P.I64:
  match s:
    case LineSums{_, _, weight_sum, _}:
      weight_sum

def LineSums.get_line_cross(s: LineSums) -> P.I64:
  match s:
    case LineSums{_, _, _, line_cross}:
      line_cross

type LineCtx is Data:
  LineCtx{row: Bool, main_size: P.I64, gap: P.I64, free: P.I64, grow_sum: P.I64, weight_sum: P.I64, leftover: P.I64, justify: U32, align_items: U32, main_start: P.I64, cross_start: P.I64, line_cross: P.I64, extra_gap: P.I64}

def LineCtx.get_row(s: LineCtx) -> Bool:
  match s:
    case LineCtx{row, _, _, _, _, _, _, _, _, _, _, _, _}:
      row

def LineCtx.get_main_size(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, main_size, _, _, _, _, _, _, _, _, _, _, _}:
      main_size

def LineCtx.get_gap(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, gap, _, _, _, _, _, _, _, _, _, _}:
      gap

def LineCtx.get_free(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, _, free, _, _, _, _, _, _, _, _, _}:
      free

def LineCtx.get_grow_sum(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, _, _, grow_sum, _, _, _, _, _, _, _, _}:
      grow_sum

def LineCtx.get_weight_sum(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, _, _, _, weight_sum, _, _, _, _, _, _, _}:
      weight_sum

def LineCtx.get_leftover(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, _, _, _, _, leftover, _, _, _, _, _, _}:
      leftover

def LineCtx.get_justify(s: LineCtx) -> U32:
  match s:
    case LineCtx{_, _, _, _, _, _, _, justify, _, _, _, _, _}:
      justify

def LineCtx.get_align_items(s: LineCtx) -> U32:
  match s:
    case LineCtx{_, _, _, _, _, _, _, _, align_items, _, _, _, _}:
      align_items

def LineCtx.get_main_start(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, _, _, _, _, _, _, _, main_start, _, _, _}:
      main_start

def LineCtx.get_cross_start(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, _, _, _, _, _, _, _, _, cross_start, _, _}:
      cross_start

def LineCtx.get_line_cross(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, _, _, _, _, _, _, _, _, _, line_cross, _}:
      line_cross

def LineCtx.get_extra_gap(s: LineCtx) -> P.I64:
  match s:
    case LineCtx{_, _, _, _, _, _, _, _, _, _, _, _, extra_gap}:
      extra_gap

def Q16() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def NO_MAX() -> P.I64:
  {P.I64{1073741824, 0} : P.I64}

def MAX_LAYOUT() -> P.I64:
  {P.I64{256, 0} : P.I64}

def MAX_FACTOR() -> P.I64:
  {P.I64{0, 1048576} : P.I64}

def DIR_ROW() -> U32:
  {0 : U32}

def DIR_COL() -> U32:
  {1 : U32}

def WRAP_NOWRAP() -> U32:
  {0 : U32}

def WRAP_WRAP() -> U32:
  {1 : U32}

def JUSTIFY_START() -> U32:
  {0 : U32}

def JUSTIFY_CENTER() -> U32:
  {1 : U32}

def JUSTIFY_END() -> U32:
  {2 : U32}

def JUSTIFY_SPACE_BETWEEN() -> U32:
  {3 : U32}

def JUSTIFY_SPACE_AROUND() -> U32:
  {4 : U32}

def JUSTIFY_SPACE_EVENLY() -> U32:
  {5 : U32}

def ALIGN_STRETCH() -> U32:
  {0 : U32}

def ALIGN_START() -> U32:
  {1 : U32}

def ALIGN_CENTER() -> U32:
  {2 : U32}

def ALIGN_END() -> U32:
  {3 : U32}

def ALIGN_AUTO() -> U32:
  {4 : U32}

def default_flex_style() -> FlexStyle:
  {FlexStyle{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, Q16(), WRAP_NOWRAP(), DIR_ROW(), JUSTIFY_START(), ALIGN_STRETCH(), ALIGN_AUTO(), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, NO_MAX(), {P.I64{0, 0} : P.I64}, NO_MAX(), {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FlexStyle}

def FlexStyle.new() -> FlexStyle:
  default_flex_style()

def node_box_empty() -> NodeBox:
  {NodeBox{P.I32.neg(P.I32.from_u32(1)), P.I32.neg(P.I32.from_u32(1)), P.I32.neg(P.I32.from_u32(1)), {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : NodeBox}

def nonneg.if_2(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      MAX_LAYOUT()
    case False{}:
      v

def nonneg.if_1(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      nonneg.if_2(P.I64.is_gt(v, MAX_LAYOUT()), v)

def nonneg(+v: P.I64) -> P.I64:
  nonneg.if_1(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def clamp_factor.if_4(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      MAX_FACTOR()
    case False{}:
      v

def clamp_factor.if_3(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      clamp_factor.if_4(P.I64.is_gt(v, MAX_FACTOR()), v)

def clamp_factor(+v: P.I64) -> P.I64:
  clamp_factor.if_3(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def clamp_max.if_6(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      MAX_LAYOUT()
    case False{}:
      v

def clamp_max.if_5(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      clamp_max.if_6(P.I64.is_gt(v, MAX_LAYOUT()), v)

def clamp_max(+v: P.I64) -> P.I64:
  clamp_max.if_5(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def clamp_size_i64.if_10(cond: Bool, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      r

def clamp_size_i64.if_11(cond: Bool, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      r

def clamp_size_i64.if_9(cond: Bool, +r: P.I64, +min_v: P.I64) -> P.I64:
  match cond:
    case True{}:
      +r = min_v
      clamp_size_i64.if_10(P.I64.is_lt(r, {P.I64{0, 0} : P.I64}), r)
    case False{}:
      clamp_size_i64.if_11(P.I64.is_lt(r, {P.I64{0, 0} : P.I64}), r)

def clamp_size_i64.if_13(cond: Bool, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      r

def clamp_size_i64.if_14(cond: Bool, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      r

def clamp_size_i64.if_12(cond: Bool, +r: P.I64, +min_v: P.I64) -> P.I64:
  match cond:
    case True{}:
      +r = min_v
      clamp_size_i64.if_13(P.I64.is_lt(r, {P.I64{0, 0} : P.I64}), r)
    case False{}:
      clamp_size_i64.if_14(P.I64.is_lt(r, {P.I64{0, 0} : P.I64}), r)

def clamp_size_i64.if_8(cond: Bool, +r: P.I64, +max_v: P.I64, +min_v: P.I64) -> P.I64:
  match cond:
    case True{}:
      +r = max_v
      clamp_size_i64.if_9((P.I64.is_gt(min_v, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(r, min_v)), r, min_v)
    case False{}:
      clamp_size_i64.if_12((P.I64.is_gt(min_v, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(r, min_v)), r, min_v)

def clamp_size_i64.if_7(cond: Bool, +v: P.I64, +max_v: P.I64, +min_v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +r = v
      clamp_size_i64.if_8((P.I64.is_ge(max_v, {P.I64{0, 0} : P.I64}) && P.I64.is_gt(r, max_v)), r, max_v, min_v)

def clamp_size_i64(+v: P.I64, +min_v: P.I64, +max_v: P.I64) -> P.I64:
  clamp_size_i64.if_7(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v, max_v, min_v)

def node_at.if_16(cond: Bool, +nodes: List<&2, NodeBox>, +i: P.U64) -> NodeBox:
  match cond:
    case True{}:
      node_box_empty()
    case False{}:
      P.List.get_or(NodeBox, nodes, U32.to_nat(P.U64.to_u32(i)), {NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : NodeBox})

def node_at.if_15(cond: Bool, +idx: P.I32, +nodes: List<&2, NodeBox>) -> NodeBox:
  match cond:
    case True{}:
      node_box_empty()
    case False{}:
      +i = P.I64.to_u64(P.I64.from_i32(idx))
      node_at.if_16(P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(NodeBox, nodes))), nodes, i)

def node_at(+nodes: List<&2, NodeBox>, +idx: P.I32) -> NodeBox:
  node_at.if_15(P.I32.is_lt(idx, P.I32.from_u32(0)), idx, nodes)

def style_for.if_17(cond: Bool, +styles: List<&2, FlexStyle>, +i: P.U64) -> FlexStyle:
  match cond:
    case True{}:
      default_flex_style()
    case False{}:
      P.List.get_or(FlexStyle, styles, U32.to_nat(P.U64.to_u32(i)), {FlexStyle{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FlexStyle})

def style_for(+styles: List<&2, FlexStyle>, +nd: NodeBox) -> FlexStyle:
  +i = P.U64.from_u32(NodeBox.get_style_idx(nd))
  style_for.if_17(P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(FlexStyle, styles))), styles, i)

def axis_main_basis.if_20(cond: Bool, +st: FlexStyle, +nd: NodeBox) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_width_q16(st)
    case False{}:
      NodeBox.get_intrinsic_w_q16(nd)

def axis_main_basis.if_21(cond: Bool, +st: FlexStyle, +nd: NodeBox) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_height_q16(st)
    case False{}:
      NodeBox.get_intrinsic_h_q16(nd)

def axis_main_basis.if_19(cond: Bool, +st: FlexStyle, +nd: NodeBox) -> P.I64:
  match cond:
    case True{}:
      axis_main_basis.if_20(FlexStyle.get_has_w(st), st, nd)
    case False{}:
      axis_main_basis.if_21(FlexStyle.get_has_h(st), st, nd)

def axis_main_basis.if_18(cond: Bool, +st: FlexStyle, +row: Bool, +nd: NodeBox) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_flex_basis_q16(st)
    case False{}:
      axis_main_basis.if_19(row, st, nd)

def axis_main_basis(+st: FlexStyle, +nd: NodeBox, +row: Bool) -> P.I64:
  +raw = axis_main_basis.if_18(FlexStyle.get_has_basis(st), st, row, nd)
  nonneg(raw)

def axis_min_main.if_22(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_min_w(st)
    case False{}:
      FlexStyle.get_min_h(st)

def axis_min_main(+st: FlexStyle, +row: Bool) -> P.I64:
  nonneg(axis_min_main.if_22(row, st))

def axis_max_main.if_23(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_max_w(st)
    case False{}:
      FlexStyle.get_max_h(st)

def axis_max_main(+st: FlexStyle, +row: Bool) -> P.I64:
  clamp_max(axis_max_main.if_23(row, st))

def axis_min_cross.if_24(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_min_h(st)
    case False{}:
      FlexStyle.get_min_w(st)

def axis_min_cross(+st: FlexStyle, +row: Bool) -> P.I64:
  nonneg(axis_min_cross.if_24(row, st))

def axis_max_cross.if_25(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_max_h(st)
    case False{}:
      FlexStyle.get_max_w(st)

def axis_max_cross(+st: FlexStyle, +row: Bool) -> P.I64:
  clamp_max(axis_max_cross.if_25(row, st))

def axis_margin_main_start.if_26(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_margin_l(st)
    case False{}:
      FlexStyle.get_margin_t(st)

def axis_margin_main_start(+st: FlexStyle, +row: Bool) -> P.I64:
  nonneg(axis_margin_main_start.if_26(row, st))

def axis_margin_main_end.if_27(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_margin_r(st)
    case False{}:
      FlexStyle.get_margin_b(st)

def axis_margin_main_end(+st: FlexStyle, +row: Bool) -> P.I64:
  nonneg(axis_margin_main_end.if_27(row, st))

def axis_margin_cross_start.if_28(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_margin_t(st)
    case False{}:
      FlexStyle.get_margin_l(st)

def axis_margin_cross_start(+st: FlexStyle, +row: Bool) -> P.I64:
  nonneg(axis_margin_cross_start.if_28(row, st))

def axis_margin_cross_end.if_29(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_margin_b(st)
    case False{}:
      FlexStyle.get_margin_r(st)

def axis_margin_cross_end(+st: FlexStyle, +row: Bool) -> P.I64:
  nonneg(axis_margin_cross_end.if_29(row, st))

def has_cross_dim.if_30(cond: Bool, +st: FlexStyle) -> Bool:
  match cond:
    case True{}:
      FlexStyle.get_has_h(st)
    case False{}:
      FlexStyle.get_has_w(st)

def has_cross_dim(+st: FlexStyle, +row: Bool) -> Bool:
  has_cross_dim.if_30(row, st)

def cross_explicit_dim.if_31(cond: Bool, +st: FlexStyle) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_height_q16(st)
    case False{}:
      FlexStyle.get_width_q16(st)

def cross_explicit_dim(+st: FlexStyle, +row: Bool) -> P.I64:
  nonneg(cross_explicit_dim.if_31(row, st))

def natural_cross.if_33(cond: Bool, +nd: NodeBox) -> P.I64:
  match cond:
    case True{}:
      NodeBox.get_intrinsic_h_q16(nd)
    case False{}:
      NodeBox.get_intrinsic_w_q16(nd)

def natural_cross.if_32(cond: Bool, +st: FlexStyle, +row: Bool, +nd: NodeBox) -> P.I64:
  match cond:
    case True{}:
      cross_explicit_dim(st, row)
    case False{}:
      nonneg(natural_cross.if_33(row, nd))

def natural_cross(+st: FlexStyle, +nd: NodeBox, +row: Bool) -> P.I64:
  natural_cross.if_32(has_cross_dim(st, row), st, row, nd)

def child_count.while_exit_35(+cur: P.I32, +guard: U32, +cap: U32, +nodes: List<&2, NodeBox>, +count: U32) -> U32:
  count

@unsafe def child_count.if_36(cond: Bool, +count: U32, +cur: P.I32, +nodes: List<&2, NodeBox>, +i: P.U64, +guard: U32, +cap: U32, +_fuel_34: Nat) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +count = (count + {1 : U32} : U32)
      +cur = NodeBox.get_next_sibling(P.List.get_or(NodeBox, nodes, U32.to_nat(P.U64.to_u32(i)), {NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : NodeBox}))
      +guard = (guard + {1 : U32} : U32)
      child_count.while_34(_fuel_34, (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(guard, cap)), cur, guard, cap, nodes, count)

@unsafe def child_count.while_34(_fuel_34: Nat, _cond: Bool, +cur: P.I32, +guard: U32, +cap: U32, +nodes: List<&2, NodeBox>, +count: U32) -> U32:
  match _fuel_34 _cond:
    case 0n _:
      child_count.while_exit_35(cur, guard, cap, nodes, count)
    case 1n+_ False{}:
      child_count.while_exit_35(cur, guard, cap, nodes, count)
    case 1n+_fuel_34 True{}:
      +i = P.I64.to_u64(P.I64.from_i32(cur))
      child_count.if_36(P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(NodeBox, nodes))), count, cur, nodes, i, guard, cap, _fuel_34)

def child_count(+nodes: List<&2, NodeBox>, +first: P.I32) -> U32:
  +count = {0 : U32}
  +cur = first
  +guard = {0 : U32}
  +cap = (P.U64.to_u32(P.U64.from_u32(P.List.len_u32(NodeBox, nodes))) + {1 : U32} : U32)
  child_count.while_34(U32.to_nat(65536), (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(guard, cap)), cur, guard, cap, nodes, count)

def child_at.if_39(cond: Bool, +cur: P.I32) -> P.I32:
  match cond:
    case True{}:
      cur
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

def child_at.while_exit_38(+cur: P.I32, +i: U32, +k: U32, +guard: U32, +cap: U32, +nodes: List<&2, NodeBox>) -> P.I32:
  child_at.if_39(U32.is_eq(i, k), cur)

@unsafe def child_at.if_40(cond: Bool, +cur: P.I32, +nodes: List<&2, NodeBox>, +idx: P.U64, +i: U32, +guard: U32, +k: U32, +cap: U32, +_fuel_37: Nat) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +cur = NodeBox.get_next_sibling(P.List.get_or(NodeBox, nodes, U32.to_nat(P.U64.to_u32(idx)), {NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : NodeBox}))
      +i = (i + {1 : U32} : U32)
      +guard = (guard + {1 : U32} : U32)
      child_at.while_37(_fuel_37, ((P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(i, k)) && U32.is_lt(guard, cap)), cur, i, k, guard, cap, nodes)

@unsafe def child_at.while_37(_fuel_37: Nat, _cond: Bool, +cur: P.I32, +i: U32, +k: U32, +guard: U32, +cap: U32, +nodes: List<&2, NodeBox>) -> P.I32:
  match _fuel_37 _cond:
    case 0n _:
      child_at.while_exit_38(cur, i, k, guard, cap, nodes)
    case 1n+_ False{}:
      child_at.while_exit_38(cur, i, k, guard, cap, nodes)
    case 1n+_fuel_37 True{}:
      +idx = P.I64.to_u64(P.I64.from_i32(cur))
      child_at.if_40(P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(NodeBox, nodes))), cur, nodes, idx, i, guard, k, cap, _fuel_37)

def child_at(+nodes: List<&2, NodeBox>, +first: P.I32, +k: U32) -> P.I32:
  +cur = first
  +i = {0 : U32}
  +guard = {0 : U32}
  +cap = (P.U64.to_u32(P.U64.from_u32(P.List.len_u32(NodeBox, nodes))) + {1 : U32} : U32)
  child_at.while_37(U32.to_nat(65536), ((P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(i, k)) && U32.is_lt(guard, cap)), cur, i, k, guard, cap, nodes)

def justify_spacing.if_45(cond: Bool, +rem: P.I64, +count: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, P.I64.div(rem, P.I64.from_u32((count - {1 : U32} : U32)))}
    case False{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}

def justify_spacing.if_47(cond: Bool, +count: U32, +rem: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +c = P.I64.from_u32(count)
      +unit = P.I64.div(rem, P.I64.add(c, {P.I64{0, 1} : P.I64}))
      P.Tup2{unit, unit}
    case False{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}

def justify_spacing.if_46(cond: Bool, +count: U32, +rem: P.I64, +justify: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +c = P.I64.from_u32(count)
      +unit = P.I64.div(rem, c)
      P.Tup2{P.I64.div(unit, {P.I64{0, 2} : P.I64}), unit}
    case False{}:
      justify_spacing.if_47(U32.is_eq(justify, JUSTIFY_SPACE_EVENLY()), count, rem)

def justify_spacing.if_44(cond: Bool, +count: U32, +rem: P.I64, +justify: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      justify_spacing.if_45(U32.is_gt(count, {1 : U32}), rem, count)
    case False{}:
      justify_spacing.if_46(U32.is_eq(justify, JUSTIFY_SPACE_AROUND()), count, rem, justify)

def justify_spacing.if_43(cond: Bool, +rem: P.I64, +justify: U32, +count: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{rem, {P.I64{0, 0} : P.I64}}
    case False{}:
      justify_spacing.if_44(U32.is_eq(justify, JUSTIFY_SPACE_BETWEEN()), count, rem, justify)

def justify_spacing.if_42(cond: Bool, +rem: P.I64, +justify: U32, +count: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{P.I64.div(rem, {P.I64{0, 2} : P.I64}), {P.I64{0, 0} : P.I64}}
    case False{}:
      justify_spacing.if_43(U32.is_eq(justify, JUSTIFY_END()), rem, justify, count)

def justify_spacing.if_41(cond: Bool, +remaining: P.I64, +justify: U32, +count: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +rem = remaining
      justify_spacing.if_42(U32.is_eq(justify, JUSTIFY_CENTER()), rem, justify, count)

def justify_spacing(+justify: U32, +remaining: P.I64, +count: U32) -> P.Tup2<P.I64, P.I64>:
  justify_spacing.if_41((U32.is_eq(count, {0 : U32}) || P.I64.is_le(remaining, {P.I64{0, 0} : P.I64})), remaining, justify, count)

def sum_line.if_50(cond: Bool, +natural_max: P.I64, +cross_size: P.I64) -> P.I64:
  match cond:
    case True{}:
      natural_max
    case False{}:
      nonneg(cross_size)

def sum_line.while_exit_49(+i: U32, +le: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +sum_outer: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +natural_max: P.I64, +wrap: Bool, +cross_size: P.I64) -> LineSums:
  +line_cross = sum_line.if_50(wrap, natural_max, cross_size)
  {LineSums{sum_outer, grow_sum, weight_sum, line_cross} : LineSums}

@unsafe def sum_line.if_52(cond: Bool, +natural_max: P.I64, +ext: P.I64, +i: U32, +le: U32, +_fuel_48: Nat, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +sum_outer: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +wrap: Bool, +cross_size: P.I64) -> LineSums:
  match cond:
    case True{}:
      +natural_max = ext
      +i = (i + {1 : U32} : U32)
      sum_line.while_48(_fuel_48, U32.is_lt(i, le), i, le, nodes, first, styles, row, sum_outer, grow_sum, weight_sum, natural_max, wrap, cross_size)
    case False{}:
      +i = (i + {1 : U32} : U32)
      sum_line.while_48(_fuel_48, U32.is_lt(i, le), i, le, nodes, first, styles, row, sum_outer, grow_sum, weight_sum, natural_max, wrap, cross_size)

@unsafe def sum_line.if_51(cond: Bool, +nodes: List<&2, NodeBox>, +ci: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +sum_outer: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +natural_max: P.I64, +i: U32, +le: U32, +_fuel_48: Nat, +first: P.I32, +wrap: Bool, +cross_size: P.I64) -> LineSums:
  match cond:
    case True{}:
      +nd = node_at(nodes, ci)
      +st = style_for(styles, nd)
      +basis = axis_main_basis(st, nd, row)
      +sum_outer = P.I64.add(sum_outer, P.I64.add(P.I64.add(basis, axis_margin_main_start(st, row)), axis_margin_main_end(st, row)))
      +grow_sum = P.I64.add(grow_sum, clamp_factor(FlexStyle.get_flex_grow_q16(st)))
      +weight_sum = P.I64.add(weight_sum, P.I64.div(P.I64.mul(clamp_factor(FlexStyle.get_flex_shrink_q16(st)), basis), Q16()))
      +ext = P.I64.add(P.I64.add(natural_cross(st, nd, row), axis_margin_cross_start(st, row)), axis_margin_cross_end(st, row))
      sum_line.if_52(P.I64.is_gt(ext, natural_max), natural_max, ext, i, le, _fuel_48, nodes, first, styles, row, sum_outer, grow_sum, weight_sum, wrap, cross_size)
    case False{}:
      +i = (i + {1 : U32} : U32)
      sum_line.while_48(_fuel_48, U32.is_lt(i, le), i, le, nodes, first, styles, row, sum_outer, grow_sum, weight_sum, natural_max, wrap, cross_size)

@unsafe def sum_line.while_48(_fuel_48: Nat, _cond: Bool, +i: U32, +le: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +sum_outer: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +natural_max: P.I64, +wrap: Bool, +cross_size: P.I64) -> LineSums:
  match _fuel_48 _cond:
    case 0n _:
      sum_line.while_exit_49(i, le, nodes, first, styles, row, sum_outer, grow_sum, weight_sum, natural_max, wrap, cross_size)
    case 1n+_ False{}:
      sum_line.while_exit_49(i, le, nodes, first, styles, row, sum_outer, grow_sum, weight_sum, natural_max, wrap, cross_size)
    case 1n+_fuel_48 True{}:
      +ci = child_at(nodes, first, i)
      sum_line.if_51(P.I32.is_ge(ci, P.I32.from_u32(0)), nodes, ci, styles, row, sum_outer, grow_sum, weight_sum, natural_max, i, le, _fuel_48, first, wrap, cross_size)

def sum_line(+nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +le: U32, +row: Bool, +cross_size: P.I64, +wrap: Bool) -> LineSums:
  +sum_outer = {P.I64{0, 0} : P.I64}
  +grow_sum = {P.I64{0, 0} : P.I64}
  +weight_sum = {P.I64{0, 0} : P.I64}
  +natural_max = {P.I64{0, 0} : P.I64}
  +i = ls
  sum_line.while_48(U32.to_nat(65536), U32.is_lt(i, le), i, le, nodes, first, styles, row, sum_outer, grow_sum, weight_sum, natural_max, wrap, cross_size)

def pass1_size.if_55(cond: Bool, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      t

def pass1_size.if_54(cond: Bool, +st: FlexStyle, +basis: P.I64, +free: P.I64, +weight_sum: P.I64) -> P.I64:
  match cond:
    case True{}:
      +weight = P.I64.div(P.I64.mul(clamp_factor(FlexStyle.get_flex_shrink_q16(st)), basis), Q16())
      +shr = P.I64.div(P.I64.mul(P.I64.neg(free), weight), weight_sum)
      +t = P.I64.sub(basis, shr)
      pass1_size.if_55(P.I64.is_lt(t, {P.I64{0, 0} : P.I64}), t)
    case False{}:
      basis

def pass1_size.if_53(cond: Bool, +basis: P.I64, +free: P.I64, +st: FlexStyle, +grow_sum: P.I64, +weight_sum: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(basis, P.I64.div(P.I64.mul(free, clamp_factor(FlexStyle.get_flex_grow_q16(st))), grow_sum))
    case False{}:
      pass1_size.if_54((P.I64.is_lt(free, {P.I64{0, 0} : P.I64}) && P.I64.is_gt(weight_sum, {P.I64{0, 0} : P.I64})), st, basis, free, weight_sum)

def pass1_size(+st: FlexStyle, +nd: NodeBox, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64) -> P.I64:
  +basis = axis_main_basis(st, nd, row)
  +raw = pass1_size.if_53((P.I64.is_gt(free, {P.I64{0, 0} : P.I64}) && P.I64.is_gt(grow_sum, {P.I64{0, 0} : P.I64})), basis, free, st, grow_sum, weight_sum)
  clamp_size_i64(raw, axis_min_main(st, row), axis_max_main(st, row))

def final_size.if_57(cond: Bool, +st: FlexStyle, +nd: NodeBox, +row: Bool, +size: P.I64, +leftover: P.I64, +weight_sum: P.I64) -> P.I64:
  match cond:
    case True{}:
      +basis = axis_main_basis(st, nd, row)
      +weight = P.I64.div(P.I64.mul(clamp_factor(FlexStyle.get_flex_shrink_q16(st)), basis), Q16())
      +size = P.I64.sub(size, P.I64.div(P.I64.mul(P.I64.neg(leftover), weight), weight_sum))
      clamp_size_i64(size, axis_min_main(st, row), axis_max_main(st, row))
    case False{}:
      clamp_size_i64(size, axis_min_main(st, row), axis_max_main(st, row))

def final_size.if_56(cond: Bool, +size: P.I64, +leftover: P.I64, +st: FlexStyle, +grow_sum: P.I64, +row: Bool, +weight_sum: P.I64, +nd: NodeBox) -> P.I64:
  match cond:
    case True{}:
      +size = P.I64.add(size, P.I64.div(P.I64.mul(leftover, clamp_factor(FlexStyle.get_flex_grow_q16(st))), grow_sum))
      clamp_size_i64(size, axis_min_main(st, row), axis_max_main(st, row))
    case False{}:
      final_size.if_57((P.I64.is_lt(leftover, {P.I64{0, 0} : P.I64}) && P.I64.is_gt(weight_sum, {P.I64{0, 0} : P.I64})), st, nd, row, size, leftover, weight_sum)

def final_size(+st: FlexStyle, +nd: NodeBox, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +leftover: P.I64) -> P.I64:
  +base = pass1_size(st, nd, row, free, grow_sum, weight_sum)
  +size = base
  final_size.if_56((P.I64.is_gt(leftover, {P.I64{0, 0} : P.I64}) && P.I64.is_gt(grow_sum, {P.I64{0, 0} : P.I64})), size, leftover, st, grow_sum, row, weight_sum, nd)

def sum_clamped_line.while_exit_59(+i: U32, +le: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +total: P.I64) -> P.I64:
  total

@unsafe def sum_clamped_line.if_60(cond: Bool, +nodes: List<&2, NodeBox>, +ci: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +total: P.I64, +i: U32, +le: U32, +_fuel_58: Nat, +first: P.I32) -> P.I64:
  match cond:
    case True{}:
      +nd = node_at(nodes, ci)
      +st = style_for(styles, nd)
      +s = pass1_size(st, nd, row, free, grow_sum, weight_sum)
      +total = P.I64.add(total, P.I64.add(P.I64.add(s, axis_margin_main_start(st, row)), axis_margin_main_end(st, row)))
      +i = (i + {1 : U32} : U32)
      sum_clamped_line.while_58(_fuel_58, U32.is_lt(i, le), i, le, nodes, first, styles, row, free, grow_sum, weight_sum, total)
    case False{}:
      +i = (i + {1 : U32} : U32)
      sum_clamped_line.while_58(_fuel_58, U32.is_lt(i, le), i, le, nodes, first, styles, row, free, grow_sum, weight_sum, total)

@unsafe def sum_clamped_line.while_58(_fuel_58: Nat, _cond: Bool, +i: U32, +le: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +total: P.I64) -> P.I64:
  match _fuel_58 _cond:
    case 0n _:
      sum_clamped_line.while_exit_59(i, le, nodes, first, styles, row, free, grow_sum, weight_sum, total)
    case 1n+_ False{}:
      sum_clamped_line.while_exit_59(i, le, nodes, first, styles, row, free, grow_sum, weight_sum, total)
    case 1n+_fuel_58 True{}:
      +ci = child_at(nodes, first, i)
      sum_clamped_line.if_60(P.I32.is_ge(ci, P.I32.from_u32(0)), nodes, ci, styles, row, free, grow_sum, weight_sum, total, i, le, _fuel_58, first)

def sum_clamped_line(+nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +le: U32, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64) -> P.I64:
  +total = {P.I64{0, 0} : P.I64}
  +i = ls
  sum_clamped_line.while_58(U32.to_nat(65536), U32.is_lt(i, le), i, le, nodes, first, styles, row, free, grow_sum, weight_sum, total)

def sum_final_line.while_exit_62(+i: U32, +le: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +leftover: P.I64, +total: P.I64) -> P.I64:
  total

@unsafe def sum_final_line.if_63(cond: Bool, +nodes: List<&2, NodeBox>, +ci: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +leftover: P.I64, +total: P.I64, +i: U32, +le: U32, +_fuel_61: Nat, +first: P.I32) -> P.I64:
  match cond:
    case True{}:
      +nd = node_at(nodes, ci)
      +st = style_for(styles, nd)
      +s = final_size(st, nd, row, free, grow_sum, weight_sum, leftover)
      +total = P.I64.add(total, P.I64.add(P.I64.add(s, axis_margin_main_start(st, row)), axis_margin_main_end(st, row)))
      +i = (i + {1 : U32} : U32)
      sum_final_line.while_61(_fuel_61, U32.is_lt(i, le), i, le, nodes, first, styles, row, free, grow_sum, weight_sum, leftover, total)
    case False{}:
      +i = (i + {1 : U32} : U32)
      sum_final_line.while_61(_fuel_61, U32.is_lt(i, le), i, le, nodes, first, styles, row, free, grow_sum, weight_sum, leftover, total)

@unsafe def sum_final_line.while_61(_fuel_61: Nat, _cond: Bool, +i: U32, +le: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +leftover: P.I64, +total: P.I64) -> P.I64:
  match _fuel_61 _cond:
    case 0n _:
      sum_final_line.while_exit_62(i, le, nodes, first, styles, row, free, grow_sum, weight_sum, leftover, total)
    case 1n+_ False{}:
      sum_final_line.while_exit_62(i, le, nodes, first, styles, row, free, grow_sum, weight_sum, leftover, total)
    case 1n+_fuel_61 True{}:
      +ci = child_at(nodes, first, i)
      sum_final_line.if_63(P.I32.is_ge(ci, P.I32.from_u32(0)), nodes, ci, styles, row, free, grow_sum, weight_sum, leftover, total, i, le, _fuel_61, first)

def sum_final_line(+nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +le: U32, +row: Bool, +free: P.I64, +grow_sum: P.I64, +weight_sum: P.I64, +leftover: P.I64) -> P.I64:
  +total = {P.I64{0, 0} : P.I64}
  +i = ls
  sum_final_line.while_61(U32.to_nat(65536), U32.is_lt(i, le), i, le, nodes, first, styles, row, free, grow_sum, weight_sum, leftover, total)

def cross_layout.if_64(cond: Bool, +st: FlexStyle, +align_items: U32) -> U32:
  match cond:
    case True{}:
      FlexStyle.get_align_self(st)
    case False{}:
      align_items

def cross_layout.if_66(cond: Bool, +avail: P.I64) -> P.I64:
  match cond:
    case True{}:
      avail
    case False{}:
      {P.I64{0, 0} : P.I64}

def cross_layout.if_65(cond: Bool, +avail: P.I64, +st: FlexStyle, +nd: NodeBox, +row: Bool) -> P.I64:
  match cond:
    case True{}:
      cross_layout.if_66(P.I64.is_gt(avail, {P.I64{0, 0} : P.I64}), avail)
    case False{}:
      clamp_size_i64(natural_cross(st, nd, row), axis_min_cross(st, row), axis_max_cross(st, row))

def cross_layout.if_69(cond: Bool, +cs: P.I64, +free_cross: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(cs, free_cross)
    case False{}:
      cs

def cross_layout.if_68(cond: Bool, +cs: P.I64, +free_cross: P.I64, +align: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(cs, P.I64.div(free_cross, {P.I64{0, 2} : P.I64}))
    case False{}:
      cross_layout.if_69(U32.is_eq(align, ALIGN_END()), cs, free_cross)

def cross_layout.if_67(cond: Bool, +align: U32, +cs: P.I64, +free_cross: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      cross_layout.if_68(U32.is_eq(align, ALIGN_CENTER()), cs, free_cross, align)

def cross_layout(+st: FlexStyle, +nd: NodeBox, +row: Bool, +align_items: U32, +line_cross: P.I64) -> P.Tup2<P.I64, P.I64>:
  +align = cross_layout.if_64(U32.is_ne(FlexStyle.get_align_self(st), ALIGN_AUTO()), st, align_items)
  +cs = axis_margin_cross_start(st, row)
  +ce = axis_margin_cross_end(st, row)
  +avail = P.I64.sub(P.I64.sub(line_cross, cs), ce)
  +cross_size = cross_layout.if_65((U32.is_eq(align, ALIGN_STRETCH()) && Bool.not(has_cross_dim(st, row))), avail, st, nd, row)
  +free_cross = P.I64.sub(avail, cross_size)
  +off = cross_layout.if_67(P.I64.is_le(free_cross, {P.I64{0, 0} : P.I64}), align, cs, free_cross)
  P.Tup2{cross_size, off}

def store_rect.if_71(cond: Bool, +ox: List<&2, P.I64>, +i: P.U64, +x: P.I64, +oy: List<&2, P.I64>, +y: P.I64, +ow: List<&2, P.I64>, +w: P.I64, +oh: List<&2, P.I64>, +h: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ox = P.List.set_at(P.I64, ox, U32.to_nat(P.U64.to_u32(i)), x)
      +oy = P.List.set_at(P.I64, oy, U32.to_nat(P.U64.to_u32(i)), y)
      +ow = P.List.set_at(P.I64, ow, U32.to_nat(P.U64.to_u32(i)), w)
      +oh = P.List.set_at(P.I64, oh, U32.to_nat(P.U64.to_u32(i)), h)
      {True{} : Bool}

def store_rect.if_70(cond: Bool, +idx: P.I32, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.I64.to_u64(P.I64.from_i32(idx))
      store_rect.if_71((((P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(P.I64, ox))) || P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(P.I64, oy)))) || P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(P.I64, ow)))) || P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(P.I64, oh)))), ox, i, x, oy, y, ow, w, oh, h)

def store_rect(+ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +idx: P.I32, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64) -> Bool:
  store_rect.if_70(P.I32.is_lt(idx, P.I32.from_u32(0)), idx, ox, oy, ow, oh, x, y, w, h)

def place_line.while_exit_73(+i: U32, +le: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +ctx: LineCtx, +main_pos: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

def place_line.if_76(cond: Bool, +box_main: P.I64, +ctx: LineCtx, +cross_off: P.I64, +size: P.I64, +cross_size: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup4{box_main, P.I64.add(LineCtx.get_cross_start(ctx), cross_off), size, cross_size}
    case False{}:
      P.Tup4{P.I64.add(LineCtx.get_cross_start(ctx), cross_off), box_main, cross_size, size}

@unsafe def place_line.if_78(cond: Bool, +main_pos: P.I64, +box_main: P.I64, +size: P.I64, +me: P.I64, +ctx: LineCtx, +i: U32, +le: U32, +_fuel_72: Nat, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +main_pos = P.I64.add(P.I64.add(P.I64.add(P.I64.add(box_main, size), me), LineCtx.get_gap(ctx)), LineCtx.get_extra_gap(ctx))
      +i = (i + {1 : U32} : U32)
      place_line.while_72(_fuel_72, U32.is_lt(i, le), i, le, nodes, first, styles, ctx, main_pos, ox, oy, ow, oh)

def place_line.unpack_77(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +ci: P.I32, +main_pos: P.I64, +box_main: P.I64, +size: P.I64, +me: P.I64, +ctx: LineCtx, +i: U32, +le: U32, +_fuel_72: Nat, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>) -> Bool:
  match tup:
    case P.Tup4{+bx, +by, +bw, +bh}:
      place_line.if_78(Bool.not(store_rect(ox, oy, ow, oh, ci, bx, by, bw, bh)), main_pos, box_main, size, me, ctx, i, le, _fuel_72, nodes, first, styles, ox, oy, ow, oh)

def place_line.unpack_75(tup: P.Tup2<P.I64, P.I64>, +main_pos: P.I64, +ms: P.I64, +ctx: LineCtx, +size: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +ci: P.I32, +me: P.I64, +i: U32, +le: U32, +_fuel_72: Nat, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>) -> Bool:
  match tup:
    case P.Tup2{+cross_size, +cross_off}:
      +box_main = P.I64.add(main_pos, ms)
      place_line.unpack_77(place_line.if_76(LineCtx.get_row(ctx), box_main, ctx, cross_off, size, cross_size), ox, oy, ow, oh, ci, main_pos, box_main, size, me, ctx, i, le, _fuel_72, nodes, first, styles)

def place_line.if_74(cond: Bool, +nodes: List<&2, NodeBox>, +ci: P.I32, +styles: List<&2, FlexStyle>, +ctx: LineCtx, +main_pos: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +i: U32, +le: U32, +_fuel_72: Nat, +first: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +nd = node_at(nodes, ci)
      +st = style_for(styles, nd)
      +size = final_size(st, nd, LineCtx.get_row(ctx), LineCtx.get_free(ctx), LineCtx.get_grow_sum(ctx), LineCtx.get_weight_sum(ctx), LineCtx.get_leftover(ctx))
      +ms = axis_margin_main_start(st, LineCtx.get_row(ctx))
      +me = axis_margin_main_end(st, LineCtx.get_row(ctx))
      place_line.unpack_75(cross_layout(st, nd, LineCtx.get_row(ctx), LineCtx.get_align_items(ctx), LineCtx.get_line_cross(ctx)), main_pos, ms, ctx, size, ox, oy, ow, oh, ci, me, i, le, _fuel_72, nodes, first, styles)

@unsafe def place_line.while_72(_fuel_72: Nat, _cond: Bool, +i: U32, +le: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +ctx: LineCtx, +main_pos: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match _fuel_72 _cond:
    case 0n _:
      place_line.while_exit_73(i, le, nodes, first, styles, ctx, main_pos, ox, oy, ow, oh)
    case 1n+_ False{}:
      place_line.while_exit_73(i, le, nodes, first, styles, ctx, main_pos, ox, oy, ow, oh)
    case 1n+_fuel_72 True{}:
      +ci = child_at(nodes, first, i)
      place_line.if_74(P.I32.is_lt(ci, P.I32.from_u32(0)), nodes, ci, styles, ctx, main_pos, ox, oy, ow, oh, i, le, _fuel_72, first)

def place_line(+nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +le: U32, +ctx: LineCtx, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  +main_pos = LineCtx.get_main_start(ctx)
  +i = ls
  place_line.while_72(U32.to_nat(65536), U32.is_lt(i, le), i, le, nodes, first, styles, ctx, main_pos, ox, oy, ow, oh)

def layout_line.if_80(cond: Bool, +cw: P.I64, +ch: P.I64) -> P.I64:
  match cond:
    case True{}:
      cw
    case False{}:
      ch

def layout_line.if_81(cond: Bool, +ch: P.I64, +cw: P.I64) -> P.I64:
  match cond:
    case True{}:
      ch
    case False{}:
      cw

def layout_line.unpack_82(tup: P.Tup2<P.I64, P.I64>, +row: Bool, +main_size: P.I64, +gap: P.I64, +free: P.I64, +sums: LineSums, +leftover: P.I64, +cst: FlexStyle, +main_base: P.I64, +cross_base: P.I64, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +le: U32, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> P.Tup2<Bool, P.I64>:
  match tup:
    case P.Tup2{+j_off, +j_extra}:
      +ctx = {LineCtx{row, main_size, gap, free, LineSums.get_grow_sum(sums), LineSums.get_weight_sum(sums), leftover, FlexStyle.get_justify(cst), FlexStyle.get_align_items(cst), P.I64.add(main_base, j_off), cross_base, LineSums.get_line_cross(sums), j_extra} : LineCtx}
      +ok = place_line(nodes, styles, first, ls, le, ctx, ox, oy, ow, oh)
      P.Tup2{ok, LineSums.get_line_cross(sums)}

def layout_line.if_79(cond: Bool, +cst: FlexStyle, +row: Bool, +cw: P.I64, +ch: P.I64, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +le: U32, +gap: P.I64, +count: U32, +main_base: P.I64, +cross_base: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> P.Tup2<Bool, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{True{} : Bool}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +wrap = U32.is_ne(FlexStyle.get_flex_wrap(cst), WRAP_NOWRAP())
      +main_size = nonneg(layout_line.if_80(row, cw, ch))
      +cross_size = nonneg(layout_line.if_81(row, ch, cw))
      +sums = sum_line(nodes, styles, first, ls, le, row, cross_size, wrap)
      +gap_total = P.I64.mul(gap, P.I64.from_u32((count - {1 : U32} : U32)))
      +free = P.I64.sub(P.I64.sub(main_size, gap_total), LineSums.get_sum_outer(sums))
      +sum_clamped = sum_clamped_line(nodes, styles, first, ls, le, row, free, LineSums.get_grow_sum(sums), LineSums.get_weight_sum(sums))
      +leftover = P.I64.sub(P.I64.sub(main_size, gap_total), sum_clamped)
      +total_final = sum_final_line(nodes, styles, first, ls, le, row, free, LineSums.get_grow_sum(sums), LineSums.get_weight_sum(sums), leftover)
      +remaining = P.I64.sub(P.I64.sub(main_size, gap_total), total_final)
      layout_line.unpack_82(justify_spacing(FlexStyle.get_justify(cst), remaining, count), row, main_size, gap, free, sums, leftover, cst, main_base, cross_base, nodes, styles, first, ls, le, ox, oy, ow, oh)

def layout_line(+nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +le: U32, +cst: FlexStyle, +row: Bool, +main_base: P.I64, +cross_base: P.I64, +cw: P.I64, +ch: P.I64, +gap: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> P.Tup2<Bool, P.I64>:
  +count = (le - ls : U32)
  layout_line.if_79(U32.is_eq(count, {0 : U32}), cst, row, cw, ch, nodes, styles, first, ls, le, gap, count, main_base, cross_base, ox, oy, ow, oh)

def line_end.while_exit_84(+i: U32, +total: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +ls: U32, +used: P.I64, +gap: P.I64, +wrap: Bool, +main_size: P.I64) -> U32:
  i

def line_end.if_86(cond: Bool, +outer: P.I64, +used: P.I64, +gap: P.I64) -> P.I64:
  match cond:
    case True{}:
      outer
    case False{}:
      P.I64.add(P.I64.add(used, gap), outer)

@unsafe def line_end.if_87(cond: Bool, +i: U32, +total: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +ls: U32, +used: P.I64, +gap: P.I64, +wrap: Bool, +main_size: P.I64, +with_gap: P.I64, +_fuel_83: Nat) -> U32:
  match cond:
    case True{}:
      line_end.while_exit_84(i, total, nodes, first, styles, row, ls, used, gap, wrap, main_size)
    case False{}:
      +used = with_gap
      +i = (i + {1 : U32} : U32)
      line_end.while_83(_fuel_83, U32.is_lt(i, total), i, total, nodes, first, styles, row, ls, used, gap, wrap, main_size)

def line_end.if_85(cond: Bool, +i: U32, +nodes: List<&2, NodeBox>, +ci: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +ls: U32, +used: P.I64, +gap: P.I64, +wrap: Bool, +main_size: P.I64, +total: U32, +first: P.I32, +_fuel_83: Nat) -> U32:
  match cond:
    case True{}:
      i
    case False{}:
      +nd = node_at(nodes, ci)
      +st = style_for(styles, nd)
      +basis = axis_main_basis(st, nd, row)
      +outer = P.I64.add(P.I64.add(basis, axis_margin_main_start(st, row)), axis_margin_main_end(st, row))
      +with_gap = line_end.if_86(U32.is_eq(i, ls), outer, used, gap)
      line_end.if_87(((wrap && U32.is_gt(i, ls)) && P.I64.is_gt(with_gap, main_size)), i, total, nodes, first, styles, row, ls, used, gap, wrap, main_size, with_gap, _fuel_83)

@unsafe def line_end.while_83(_fuel_83: Nat, _cond: Bool, +i: U32, +total: U32, +nodes: List<&2, NodeBox>, +first: P.I32, +styles: List<&2, FlexStyle>, +row: Bool, +ls: U32, +used: P.I64, +gap: P.I64, +wrap: Bool, +main_size: P.I64) -> U32:
  match _fuel_83 _cond:
    case 0n _:
      line_end.while_exit_84(i, total, nodes, first, styles, row, ls, used, gap, wrap, main_size)
    case 1n+_ False{}:
      line_end.while_exit_84(i, total, nodes, first, styles, row, ls, used, gap, wrap, main_size)
    case 1n+_fuel_83 True{}:
      +ci = child_at(nodes, first, i)
      line_end.if_85(P.I32.is_lt(ci, P.I32.from_u32(0)), i, nodes, ci, styles, row, ls, used, gap, wrap, main_size, total, first, _fuel_83)

def line_end(+nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +total: U32, +row: Bool, +main_size: P.I64, +gap: P.I64, +wrap: Bool) -> U32:
  +i = ls
  +used = {P.I64{0, 0} : P.I64}
  line_end.while_83(U32.to_nat(65536), U32.is_lt(i, total), i, total, nodes, first, styles, row, ls, used, gap, wrap, main_size)

def content_box.if_88(cond: Bool, +cw_raw: P.I64) -> P.I64:
  match cond:
    case True{}:
      cw_raw
    case False{}:
      {P.I64{0, 0} : P.I64}

def content_box.if_89(cond: Bool, +ch_raw: P.I64) -> P.I64:
  match cond:
    case True{}:
      ch_raw
    case False{}:
      {P.I64{0, 0} : P.I64}

def content_box(+bw: P.I64, +bh: P.I64, +st: FlexStyle) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  +pl = nonneg(FlexStyle.get_pad_l(st))
  +pr = nonneg(FlexStyle.get_pad_r(st))
  +pt = nonneg(FlexStyle.get_pad_t(st))
  +pb = nonneg(FlexStyle.get_pad_b(st))
  +cw_raw = P.I64.sub(P.I64.sub(bw, pl), pr)
  +ch_raw = P.I64.sub(P.I64.sub(bh, pt), pb)
  P.Tup4{pl, pt, content_box.if_88(P.I64.is_gt(cw_raw, {P.I64{0, 0} : P.I64}), cw_raw), content_box.if_89(P.I64.is_gt(ch_raw, {P.I64{0, 0} : P.I64}), ch_raw)}

def layout_children.if_91(cond: Bool, +cw: P.I64, +ch: P.I64) -> P.I64:
  match cond:
    case True{}:
      nonneg(cw)
    case False{}:
      nonneg(ch)

def layout_children.if_92(cond: Bool, +cx: P.I64, +cy: P.I64) -> P.I64:
  match cond:
    case True{}:
      cx
    case False{}:
      cy

def layout_children.if_93(cond: Bool, +cy: P.I64, +cx: P.I64) -> P.I64:
  match cond:
    case True{}:
      cy
    case False{}:
      cx

def layout_children.while_exit_95(+ls: U32, +total: U32, +guard: U32, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +row: Bool, +main_size: P.I64, +gap: P.I64, +wrap: Bool, +cst: FlexStyle, +main_base: P.I64, +cross_pos: P.I64, +cw: P.I64, +ch: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  U32.is_ge(ls, total)

@unsafe def layout_children.if_98(cond: Bool, +cross_pos: P.I64, +line_cross: P.I64, +gap: P.I64, +ls: U32, +le: U32, +guard: U32, +total: U32, +_fuel_94: Nat, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +row: Bool, +main_size: P.I64, +wrap: Bool, +cst: FlexStyle, +main_base: P.I64, +cw: P.I64, +ch: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cross_pos = P.I64.add(cross_pos, P.I64.add(line_cross, gap))
      +ls = le
      +guard = (guard + {1 : U32} : U32)
      layout_children.while_94(_fuel_94, (U32.is_lt(ls, total) && U32.is_le(guard, total)), ls, total, guard, nodes, styles, first, row, main_size, gap, wrap, cst, main_base, cross_pos, cw, ch, ox, oy, ow, oh)

def layout_children.unpack_97(tup: P.Tup2<Bool, P.I64>, +cross_pos: P.I64, +gap: P.I64, +ls: U32, +le: U32, +guard: U32, +total: U32, +_fuel_94: Nat, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +row: Bool, +main_size: P.I64, +wrap: Bool, +cst: FlexStyle, +main_base: P.I64, +cw: P.I64, +ch: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match tup:
    case P.Tup2{+ok, +line_cross}:
      layout_children.if_98(Bool.not(ok), cross_pos, line_cross, gap, ls, le, guard, total, _fuel_94, nodes, styles, first, row, main_size, wrap, cst, main_base, cw, ch, ox, oy, ow, oh)

def layout_children.if_96(cond: Bool, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ls: U32, +le: U32, +cst: FlexStyle, +row: Bool, +main_base: P.I64, +cross_pos: P.I64, +cw: P.I64, +ch: P.I64, +gap: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +guard: U32, +total: U32, +_fuel_94: Nat, +main_size: P.I64, +wrap: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      layout_children.unpack_97(layout_line(nodes, styles, first, ls, le, cst, row, main_base, cross_pos, cw, ch, gap, ox, oy, ow, oh), cross_pos, gap, ls, le, guard, total, _fuel_94, nodes, styles, first, row, main_size, wrap, cst, main_base, cw, ch, ox, oy, ow, oh)

@unsafe def layout_children.while_94(_fuel_94: Nat, _cond: Bool, +ls: U32, +total: U32, +guard: U32, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +row: Bool, +main_size: P.I64, +gap: P.I64, +wrap: Bool, +cst: FlexStyle, +main_base: P.I64, +cross_pos: P.I64, +cw: P.I64, +ch: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match _fuel_94 _cond:
    case 0n _:
      layout_children.while_exit_95(ls, total, guard, nodes, styles, first, row, main_size, gap, wrap, cst, main_base, cross_pos, cw, ch, ox, oy, ow, oh)
    case 1n+_ False{}:
      layout_children.while_exit_95(ls, total, guard, nodes, styles, first, row, main_size, gap, wrap, cst, main_base, cross_pos, cw, ch, ox, oy, ow, oh)
    case 1n+_fuel_94 True{}:
      +le = line_end(nodes, styles, first, ls, total, row, main_size, gap, wrap)
      layout_children.if_96(U32.is_le(le, ls), nodes, styles, first, ls, le, cst, row, main_base, cross_pos, cw, ch, gap, ox, oy, ow, oh, guard, total, _fuel_94, main_size, wrap)

def layout_children.if_90(cond: Bool, +cst: FlexStyle, +row: Bool, +cw: P.I64, +ch: P.I64, +cx: P.I64, +cy: P.I64, +total: U32, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +wrap = U32.is_ne(FlexStyle.get_flex_wrap(cst), WRAP_NOWRAP())
      +gap = nonneg(FlexStyle.get_gap_q16(cst))
      +main_size = layout_children.if_91(row, cw, ch)
      +main_base = layout_children.if_92(row, cx, cy)
      +cross_pos = layout_children.if_93(row, cy, cx)
      +ls = {0 : U32}
      +guard = {0 : U32}
      layout_children.while_94(U32.to_nat(65536), (U32.is_lt(ls, total) && U32.is_le(guard, total)), ls, total, guard, nodes, styles, first, row, main_size, gap, wrap, cst, main_base, cross_pos, cw, ch, ox, oy, ow, oh)

def layout_children(+nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +first: P.I32, +cx: P.I64, +cy: P.I64, +cw: P.I64, +ch: P.I64, +row: Bool, +cst: FlexStyle, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  +total = child_count(nodes, first)
  layout_children.if_90(U32.is_eq(total, {0 : U32}), cst, row, cw, ch, cx, cy, total, nodes, styles, first, ox, oy, ow, oh)

def layout_node.while_exit_106(+cur: P.I32, +guard: U32, +cap: U32, +nodes: List<&2, NodeBox>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +styles: List<&2, FlexStyle>, +depth: U32) -> Bool:
  P.I32.is_lt(cur, P.I32.from_u32(0))

@unsafe def layout_node.if_108(cond: Bool, +cur: P.I32, +nodes: List<&2, NodeBox>, +ci: P.U64, +guard: U32, +cap: U32, +_fuel_105: Nat, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +styles: List<&2, FlexStyle>, +depth: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cur = NodeBox.get_next_sibling(P.List.get_or(NodeBox, nodes, U32.to_nat(P.U64.to_u32(ci)), {NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : NodeBox}))
      +guard = (guard + {1 : U32} : U32)
      layout_node.while_105(_fuel_105, (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(guard, cap)), cur, guard, cap, nodes, ox, oy, ow, oh, styles, depth)

@unsafe def layout_node.if_107(cond: Bool, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +cur: P.I32, +ox: List<&2, P.I64>, +ci: P.U64, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +depth: U32, +guard: U32, +cap: U32, +_fuel_105: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      layout_node.if_108(Bool.not(layout_node(nodes, styles, cur, P.List.get_i64(ox, P.U64.to_u32(ci)), P.List.get_i64(oy, P.U64.to_u32(ci)), P.List.get_i64(ow, P.U64.to_u32(ci)), P.List.get_i64(oh, P.U64.to_u32(ci)), (depth + {1 : U32} : U32), ox, oy, ow, oh)), cur, nodes, ci, guard, cap, _fuel_105, ox, oy, ow, oh, styles, depth)

@unsafe def layout_node.while_105(_fuel_105: Nat, _cond: Bool, +cur: P.I32, +guard: U32, +cap: U32, +nodes: List<&2, NodeBox>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +styles: List<&2, FlexStyle>, +depth: U32) -> Bool:
  match _fuel_105 _cond:
    case 0n _:
      layout_node.while_exit_106(cur, guard, cap, nodes, ox, oy, ow, oh, styles, depth)
    case 1n+_ False{}:
      layout_node.while_exit_106(cur, guard, cap, nodes, ox, oy, ow, oh, styles, depth)
    case 1n+_fuel_105 True{}:
      +ci = P.I64.to_u64(P.I64.from_i32(cur))
      layout_node.if_107(((((P.U64.is_ge(ci, P.U64.from_u32(P.List.len_u32(NodeBox, nodes))) || P.U64.is_ge(ci, P.U64.from_u32(P.List.len_u32(P.I64, ox)))) || P.U64.is_ge(ci, P.U64.from_u32(P.List.len_u32(P.I64, oy)))) || P.U64.is_ge(ci, P.U64.from_u32(P.List.len_u32(P.I64, ow)))) || P.U64.is_ge(ci, P.U64.from_u32(P.List.len_u32(P.I64, oh)))), nodes, styles, cur, ox, ci, oy, ow, oh, depth, guard, cap, _fuel_105)

def layout_node.if_104(cond: Bool, +nd: NodeBox, +nodes: List<&2, NodeBox>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +styles: List<&2, FlexStyle>, +depth: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cur = NodeBox.get_first_child(nd)
      +guard = {0 : U32}
      +cap = (P.U64.to_u32(P.U64.from_u32(P.List.len_u32(NodeBox, nodes))) + {1 : U32} : U32)
      layout_node.while_105(U32.to_nat(65536), (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(guard, cap)), cur, guard, cap, nodes, ox, oy, ow, oh, styles, depth)

def layout_node.unpack_103(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +st: FlexStyle, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +nd: NodeBox, +x: P.I64, +y: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +depth: U32) -> Bool:
  match tup:
    case P.Tup4{+ox_off, +oy_off, +cw, +ch}:
      +row = U32.is_ne(FlexStyle.get_flex_dir(st), DIR_COL())
      layout_node.if_104(Bool.not(layout_children(nodes, styles, NodeBox.get_first_child(nd), P.I64.add(x, ox_off), P.I64.add(y, oy_off), cw, ch, row, st, ox, oy, ow, oh)), nd, nodes, ox, oy, ow, oh, styles, depth)

def layout_node.if_102(cond: Bool, +bw: P.I64, +bh: P.I64, +st: FlexStyle, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +nd: NodeBox, +x: P.I64, +y: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +depth: U32) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      layout_node.unpack_103(content_box(bw, bh, st), st, nodes, styles, nd, x, y, ox, oy, ow, oh, depth)

def layout_node.if_101(cond: Bool, +nd: NodeBox, +bw: P.I64, +bh: P.I64, +st: FlexStyle, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +x: P.I64, +y: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +depth: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      layout_node.if_102(P.I32.is_lt(NodeBox.get_first_child(nd), P.I32.from_u32(0)), bw, bh, st, nodes, styles, nd, x, y, ox, oy, ow, oh, depth)

def layout_node.if_100(cond: Bool, +nodes: List<&2, NodeBox>, +i: P.U64, +styles: List<&2, FlexStyle>, +w: P.I64, +h: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +idx: P.I32, +x: P.I64, +y: P.I64, +depth: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +nd = P.List.get_or(NodeBox, nodes, U32.to_nat(P.U64.to_u32(i)), {NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : NodeBox})
      +st = style_for(styles, nd)
      +bw = clamp_size_i64(nonneg(w), nonneg(FlexStyle.get_min_w(st)), clamp_max(FlexStyle.get_max_w(st)))
      +bh = clamp_size_i64(nonneg(h), nonneg(FlexStyle.get_min_h(st)), clamp_max(FlexStyle.get_max_h(st)))
      layout_node.if_101(Bool.not(store_rect(ox, oy, ow, oh, idx, x, y, bw, bh)), nd, bw, bh, st, nodes, styles, x, y, ox, oy, ow, oh, depth)

def layout_node.if_99(cond: Bool, +idx: P.I32, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +w: P.I64, +h: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +x: P.I64, +y: P.I64, +depth: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.I64.to_u64(P.I64.from_i32(idx))
      layout_node.if_100(P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(NodeBox, nodes))), nodes, i, styles, w, h, ox, oy, ow, oh, idx, x, y, depth)

@unsafe def layout_node(+nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +idx: P.I32, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64, +depth: U32, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  layout_node.if_99((U32.is_gt(depth, {32 : U32}) || P.I32.is_lt(idx, P.I32.from_u32(0))), idx, nodes, styles, w, h, ox, oy, ow, oh, x, y, depth)

def flex_layout.if_110(cond: Bool, +rst: FlexStyle, +root_w_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_width_q16(rst)
    case False{}:
      root_w_q16

def flex_layout.if_111(cond: Bool, +rst: FlexStyle, +root_h_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      FlexStyle.get_height_q16(rst)
    case False{}:
      root_h_q16

def flex_layout.if_109(cond: Bool, +nodes: List<&2, NodeBox>, +styles: List<&2, FlexStyle>, +root_w_q16: P.I64, +root_h_q16: P.I64, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +root = P.List.get_or(NodeBox, nodes, U32.to_nat({0 : U32}), {NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : NodeBox})
      +rst = style_for(styles, root)
      +rw_raw = flex_layout.if_110(FlexStyle.get_has_w(rst), rst, root_w_q16)
      +rh_raw = flex_layout.if_111(FlexStyle.get_has_h(rst), rst, root_h_q16)
      +rw = clamp_size_i64(nonneg(rw_raw), nonneg(FlexStyle.get_min_w(rst)), clamp_max(FlexStyle.get_max_w(rst)))
      +rh = clamp_size_i64(nonneg(rh_raw), nonneg(FlexStyle.get_min_h(rst)), clamp_max(FlexStyle.get_max_h(rst)))
      layout_node(nodes, styles, P.I32.from_u32(0), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, rw, rh, {0 : U32}, out_x, out_y, out_w, out_h)

def flex_layout(+styles: List<&2, FlexStyle>, +nodes: List<&2, NodeBox>, +root_w_q16: P.I64, +root_h_q16: P.I64, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(NodeBox, nodes))
  flex_layout.if_109(((((P.U64.is_eq(n, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_x)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_y)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_w)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_h)), n)), nodes, styles, root_w_q16, root_h_q16, out_x, out_y, out_w, out_h)
