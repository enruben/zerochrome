import Base
import ../../rt/prim.bend as P
import ./flex.bend as M_flex

type TrackSpan is Data:
  TrackSpan{offset: P.I64, size: P.I64}

def TrackSpan.get_offset(s: TrackSpan) -> P.I64:
  match s:
    case TrackSpan{offset, _}:
      offset

def TrackSpan.get_size(s: TrackSpan) -> P.I64:
  match s:
    case TrackSpan{_, size}:
      size

type GridCtx is Data:
  GridCtx{rst: M_flex.FlexStyle, content_x: P.I64, content_y: P.I64, col_gap: P.I64, row_gap: P.I64, ncols: U32, nrows: U32}

def GridCtx.get_rst(s: GridCtx) -> M_flex.FlexStyle:
  match s:
    case GridCtx{rst, _, _, _, _, _, _}:
      rst

def GridCtx.get_content_x(s: GridCtx) -> P.I64:
  match s:
    case GridCtx{_, content_x, _, _, _, _, _}:
      content_x

def GridCtx.get_content_y(s: GridCtx) -> P.I64:
  match s:
    case GridCtx{_, _, content_y, _, _, _, _}:
      content_y

def GridCtx.get_col_gap(s: GridCtx) -> P.I64:
  match s:
    case GridCtx{_, _, _, col_gap, _, _, _}:
      col_gap

def GridCtx.get_row_gap(s: GridCtx) -> P.I64:
  match s:
    case GridCtx{_, _, _, _, row_gap, _, _}:
      row_gap

def GridCtx.get_ncols(s: GridCtx) -> U32:
  match s:
    case GridCtx{_, _, _, _, _, ncols, _}:
      ncols

def GridCtx.get_nrows(s: GridCtx) -> U32:
  match s:
    case GridCtx{_, _, _, _, _, _, nrows}:
      nrows

def grid_compute_tracks.if_5(cond: Bool, +avail: P.I64, +fixed: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(avail, fixed)
    case False{}:
      {P.I64{0, 0} : P.I64}

def grid_compute_tracks.if_6(cond: Bool, +leftover: P.I64, +fr_sum: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(leftover, fr_sum)
    case False{}:
      {P.I64{0, 0} : P.I64}

def grid_compute_tracks.while_exit_8(+i: P.U64, +n: P.U64, +tracks: List<&2, P.I64>, +out_sizes: List<&2, P.I64>, +fr_unit: P.I64) -> Bool:
  {True{} : Bool}

def grid_compute_tracks.if_11(cond: Bool, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      P.I64.neg(t)

@unsafe def grid_compute_tracks.if_10(cond: Bool, +t: P.I64, +out_sizes: List<&2, P.I64>, +i: P.U64, +fr_unit: P.I64, +n: P.U64, +_fuel_7: Nat, +tracks: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +w = grid_compute_tracks.if_11(P.I64.is_eq(t, {P.I64{2147483648, 0} : P.I64}), t)
      +out_sizes = P.List.set_at(P.I64, out_sizes, U32.to_nat(P.U64.to_u32(i)), P.I64.mul(fr_unit, w))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_7(_fuel_7, P.U64.is_lt(i, n), i, n, tracks, out_sizes, fr_unit)
    case False{}:
      +out_sizes = P.List.set_at(P.I64, out_sizes, U32.to_nat(P.U64.to_u32(i)), {P.I64{0, 0} : P.I64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_7(_fuel_7, P.U64.is_lt(i, n), i, n, tracks, out_sizes, fr_unit)

@unsafe def grid_compute_tracks.if_9(cond: Bool, +out_sizes: List<&2, P.I64>, +i: P.U64, +t: P.I64, +n: P.U64, +_fuel_7: Nat, +tracks: List<&2, P.I64>, +fr_unit: P.I64) -> Bool:
  match cond:
    case True{}:
      +out_sizes = P.List.set_at(P.I64, out_sizes, U32.to_nat(P.U64.to_u32(i)), t)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_7(_fuel_7, P.U64.is_lt(i, n), i, n, tracks, out_sizes, fr_unit)
    case False{}:
      grid_compute_tracks.if_10(P.I64.is_lt(t, {P.I64{0, 0} : P.I64}), t, out_sizes, i, fr_unit, n, _fuel_7, tracks)

@unsafe def grid_compute_tracks.while_7(_fuel_7: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +tracks: List<&2, P.I64>, +out_sizes: List<&2, P.I64>, +fr_unit: P.I64) -> Bool:
  match _fuel_7 _cond:
    case 0n _:
      grid_compute_tracks.while_exit_8(i, n, tracks, out_sizes, fr_unit)
    case 1n+_ False{}:
      grid_compute_tracks.while_exit_8(i, n, tracks, out_sizes, fr_unit)
    case 1n+_fuel_7 True{}:
      +t = P.List.get_i64(tracks, P.U64.to_u32(i))
      grid_compute_tracks.if_9(P.I64.is_gt(t, {P.I64{0, 0} : P.I64}), out_sizes, i, t, n, _fuel_7, tracks, fr_unit)

def grid_compute_tracks.while_exit_4(+i: P.U64, +n: P.U64, +tracks: List<&2, P.I64>, +fixed: P.I64, +fr_sum: P.I64, +avail: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  +leftover = grid_compute_tracks.if_5(P.I64.is_gt(avail, fixed), avail, fixed)
  +fr_unit = grid_compute_tracks.if_6(P.I64.is_gt(fr_sum, {P.I64{0, 0} : P.I64}), leftover, fr_sum)
  +i = {P.U64{0, 0} : P.U64}
  grid_compute_tracks.while_7(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, tracks, out_sizes, fr_unit)

def grid_compute_tracks.if_14(cond: Bool, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      P.I64.neg(t)

@unsafe def grid_compute_tracks.if_13(cond: Bool, +fr_sum: P.I64, +t: P.I64, +i: P.U64, +n: P.U64, +_fuel_3: Nat, +tracks: List<&2, P.I64>, +fixed: P.I64, +avail: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +fr_sum = P.I64.add(fr_sum, grid_compute_tracks.if_14(P.I64.is_eq(t, {P.I64{2147483648, 0} : P.I64}), t))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_3(_fuel_3, P.U64.is_lt(i, n), i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_3(_fuel_3, P.U64.is_lt(i, n), i, n, tracks, fixed, fr_sum, avail, out_sizes)

@unsafe def grid_compute_tracks.if_12(cond: Bool, +fixed: P.I64, +t: P.I64, +i: P.U64, +n: P.U64, +_fuel_3: Nat, +tracks: List<&2, P.I64>, +fr_sum: P.I64, +avail: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +fixed = P.I64.add(fixed, t)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_3(_fuel_3, P.U64.is_lt(i, n), i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case False{}:
      grid_compute_tracks.if_13(P.I64.is_lt(t, {P.I64{0, 0} : P.I64}), fr_sum, t, i, n, _fuel_3, tracks, fixed, avail, out_sizes)

@unsafe def grid_compute_tracks.while_3(_fuel_3: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +tracks: List<&2, P.I64>, +fixed: P.I64, +fr_sum: P.I64, +avail: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  match _fuel_3 _cond:
    case 0n _:
      grid_compute_tracks.while_exit_4(i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case 1n+_ False{}:
      grid_compute_tracks.while_exit_4(i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case 1n+_fuel_3 True{}:
      +t = P.List.get_i64(tracks, P.U64.to_u32(i))
      grid_compute_tracks.if_12(P.I64.is_gt(t, {P.I64{0, 0} : P.I64}), fixed, t, i, n, _fuel_3, tracks, fr_sum, avail, out_sizes)

def grid_compute_tracks.if_17(cond: Bool, +avail: P.I64, +fixed: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(avail, fixed)
    case False{}:
      {P.I64{0, 0} : P.I64}

def grid_compute_tracks.if_18(cond: Bool, +leftover: P.I64, +fr_sum: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(leftover, fr_sum)
    case False{}:
      {P.I64{0, 0} : P.I64}

def grid_compute_tracks.while_exit_20(+i: P.U64, +n: P.U64, +tracks: List<&2, P.I64>, +out_sizes: List<&2, P.I64>, +fr_unit: P.I64) -> Bool:
  {True{} : Bool}

def grid_compute_tracks.if_23(cond: Bool, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      P.I64.neg(t)

@unsafe def grid_compute_tracks.if_22(cond: Bool, +t: P.I64, +out_sizes: List<&2, P.I64>, +i: P.U64, +fr_unit: P.I64, +n: P.U64, +_fuel_19: Nat, +tracks: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +w = grid_compute_tracks.if_23(P.I64.is_eq(t, {P.I64{2147483648, 0} : P.I64}), t)
      +out_sizes = P.List.set_at(P.I64, out_sizes, U32.to_nat(P.U64.to_u32(i)), P.I64.mul(fr_unit, w))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_19(_fuel_19, P.U64.is_lt(i, n), i, n, tracks, out_sizes, fr_unit)
    case False{}:
      +out_sizes = P.List.set_at(P.I64, out_sizes, U32.to_nat(P.U64.to_u32(i)), {P.I64{0, 0} : P.I64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_19(_fuel_19, P.U64.is_lt(i, n), i, n, tracks, out_sizes, fr_unit)

@unsafe def grid_compute_tracks.if_21(cond: Bool, +out_sizes: List<&2, P.I64>, +i: P.U64, +t: P.I64, +n: P.U64, +_fuel_19: Nat, +tracks: List<&2, P.I64>, +fr_unit: P.I64) -> Bool:
  match cond:
    case True{}:
      +out_sizes = P.List.set_at(P.I64, out_sizes, U32.to_nat(P.U64.to_u32(i)), t)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_19(_fuel_19, P.U64.is_lt(i, n), i, n, tracks, out_sizes, fr_unit)
    case False{}:
      grid_compute_tracks.if_22(P.I64.is_lt(t, {P.I64{0, 0} : P.I64}), t, out_sizes, i, fr_unit, n, _fuel_19, tracks)

@unsafe def grid_compute_tracks.while_19(_fuel_19: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +tracks: List<&2, P.I64>, +out_sizes: List<&2, P.I64>, +fr_unit: P.I64) -> Bool:
  match _fuel_19 _cond:
    case 0n _:
      grid_compute_tracks.while_exit_20(i, n, tracks, out_sizes, fr_unit)
    case 1n+_ False{}:
      grid_compute_tracks.while_exit_20(i, n, tracks, out_sizes, fr_unit)
    case 1n+_fuel_19 True{}:
      +t = P.List.get_i64(tracks, P.U64.to_u32(i))
      grid_compute_tracks.if_21(P.I64.is_gt(t, {P.I64{0, 0} : P.I64}), out_sizes, i, t, n, _fuel_19, tracks, fr_unit)

def grid_compute_tracks.while_exit_16(+i: P.U64, +n: P.U64, +tracks: List<&2, P.I64>, +fixed: P.I64, +fr_sum: P.I64, +avail: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  +leftover = grid_compute_tracks.if_17(P.I64.is_gt(avail, fixed), avail, fixed)
  +fr_unit = grid_compute_tracks.if_18(P.I64.is_gt(fr_sum, {P.I64{0, 0} : P.I64}), leftover, fr_sum)
  +i = {P.U64{0, 0} : P.U64}
  grid_compute_tracks.while_19(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, tracks, out_sizes, fr_unit)

def grid_compute_tracks.if_26(cond: Bool, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      P.I64.neg(t)

@unsafe def grid_compute_tracks.if_25(cond: Bool, +fr_sum: P.I64, +t: P.I64, +i: P.U64, +n: P.U64, +_fuel_15: Nat, +tracks: List<&2, P.I64>, +fixed: P.I64, +avail: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +fr_sum = P.I64.add(fr_sum, grid_compute_tracks.if_26(P.I64.is_eq(t, {P.I64{2147483648, 0} : P.I64}), t))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_15(_fuel_15, P.U64.is_lt(i, n), i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_15(_fuel_15, P.U64.is_lt(i, n), i, n, tracks, fixed, fr_sum, avail, out_sizes)

@unsafe def grid_compute_tracks.if_24(cond: Bool, +fixed: P.I64, +t: P.I64, +i: P.U64, +n: P.U64, +_fuel_15: Nat, +tracks: List<&2, P.I64>, +fr_sum: P.I64, +avail: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +fixed = P.I64.add(fixed, t)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_compute_tracks.while_15(_fuel_15, P.U64.is_lt(i, n), i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case False{}:
      grid_compute_tracks.if_25(P.I64.is_lt(t, {P.I64{0, 0} : P.I64}), fr_sum, t, i, n, _fuel_15, tracks, fixed, avail, out_sizes)

@unsafe def grid_compute_tracks.while_15(_fuel_15: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +tracks: List<&2, P.I64>, +fixed: P.I64, +fr_sum: P.I64, +avail: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  match _fuel_15 _cond:
    case 0n _:
      grid_compute_tracks.while_exit_16(i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case 1n+_ False{}:
      grid_compute_tracks.while_exit_16(i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case 1n+_fuel_15 True{}:
      +t = P.List.get_i64(tracks, P.U64.to_u32(i))
      grid_compute_tracks.if_24(P.I64.is_gt(t, {P.I64{0, 0} : P.I64}), fixed, t, i, n, _fuel_15, tracks, fr_sum, avail, out_sizes)

def grid_compute_tracks.if_2(cond: Bool, +avail: P.I64, +n: P.U64, +tracks: List<&2, P.I64>, +out_sizes: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +avail = {P.I64{0, 0} : P.I64}
      +fixed = {P.I64{0, 0} : P.I64}
      +fr_sum = {P.I64{0, 0} : P.I64}
      +i = {P.U64{0, 0} : P.U64}
      grid_compute_tracks.while_3(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, tracks, fixed, fr_sum, avail, out_sizes)
    case False{}:
      +fixed = {P.I64{0, 0} : P.I64}
      +fr_sum = {P.I64{0, 0} : P.I64}
      +i = {P.U64{0, 0} : P.U64}
      grid_compute_tracks.while_15(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, tracks, fixed, fr_sum, avail, out_sizes)

def grid_compute_tracks.if_1(cond: Bool, +gap_q16: P.I64, +n: P.U64, +available_q16: P.I64, +tracks: List<&2, P.I64>, +out_sizes: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +gap = M_flex.nonneg(gap_q16)
      +gap_total = P.I64.mul(gap, P.I64.from_u64(P.U64.sub(n, {P.U64{0, 1} : P.U64})))
      +avail = P.I64.sub(M_flex.nonneg(available_q16), gap_total)
      grid_compute_tracks.if_2(P.I64.is_lt(avail, {P.I64{0, 0} : P.I64}), avail, n, tracks, out_sizes)

def grid_compute_tracks(+tracks: List<&2, P.I64>, +available_q16: P.I64, +gap_q16: P.I64, +out_sizes: List<&2, P.I64>) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, tracks))
  grid_compute_tracks.if_1((P.U64.is_eq(n, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_sizes)), n)), gap_q16, n, available_q16, tracks, out_sizes)

def grid_track_span.while_exit_31(+k: P.U64, +span: U32, +start: P.U64, +n: P.U64, +size: P.I64, +gap: P.I64, +sizes: List<&2, P.I64>, +offset: P.I64) -> TrackSpan:
  {TrackSpan{offset, size} : TrackSpan}

@unsafe def grid_track_span.if_32(cond: Bool, +size: P.I64, +gap: P.I64, +sizes: List<&2, P.I64>, +start: P.U64, +k: P.U64, +span: U32, +n: P.U64, +_fuel_30: Nat, +offset: P.I64) -> TrackSpan:
  match cond:
    case True{}:
      +size = P.I64.add(size, gap)
      +size = P.I64.add(size, P.List.get_i64(sizes, P.U64.to_u32(P.U64.add(start, k))))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      grid_track_span.while_30(_fuel_30, (P.U64.is_lt(k, P.U64.from_u32(span)) && P.U64.is_lt(P.U64.add(start, k), n)), k, span, start, n, size, gap, sizes, offset)
    case False{}:
      +size = P.I64.add(size, P.List.get_i64(sizes, P.U64.to_u32(P.U64.add(start, k))))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      grid_track_span.while_30(_fuel_30, (P.U64.is_lt(k, P.U64.from_u32(span)) && P.U64.is_lt(P.U64.add(start, k), n)), k, span, start, n, size, gap, sizes, offset)

@unsafe def grid_track_span.while_30(_fuel_30: Nat, _cond: Bool, +k: P.U64, +span: U32, +start: P.U64, +n: P.U64, +size: P.I64, +gap: P.I64, +sizes: List<&2, P.I64>, +offset: P.I64) -> TrackSpan:
  match _fuel_30 _cond:
    case 0n _:
      grid_track_span.while_exit_31(k, span, start, n, size, gap, sizes, offset)
    case 1n+_ False{}:
      grid_track_span.while_exit_31(k, span, start, n, size, gap, sizes, offset)
    case 1n+_fuel_30 True{}:
      grid_track_span.if_32(P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), size, gap, sizes, start, k, span, n, _fuel_30, offset)

def grid_track_span.while_exit_29(+i: P.U64, +idx: U32, +offset: P.I64, +sizes: List<&2, P.I64>, +gap: P.I64, +span: U32, +n: P.U64) -> TrackSpan:
  +size = {P.I64{0, 0} : P.I64}
  +k = {P.U64{0, 0} : P.U64}
  +start = P.U64.from_u32(idx)
  grid_track_span.while_30(U32.to_nat(65536), (P.U64.is_lt(k, P.U64.from_u32(span)) && P.U64.is_lt(P.U64.add(start, k), n)), k, span, start, n, size, gap, sizes, offset)

def grid_track_span.while_28(_fuel_28: Nat, _cond: Bool, +i: P.U64, +idx: U32, +offset: P.I64, +sizes: List<&2, P.I64>, +gap: P.I64, +span: U32, +n: P.U64) -> TrackSpan:
  match _fuel_28 _cond:
    case 0n _:
      grid_track_span.while_exit_29(i, idx, offset, sizes, gap, span, n)
    case 1n+_ False{}:
      grid_track_span.while_exit_29(i, idx, offset, sizes, gap, span, n)
    case 1n+_fuel_28 True{}:
      +offset = P.I64.add(offset, P.I64.add(P.List.get_i64(sizes, P.U64.to_u32(i)), gap))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      grid_track_span.while_28(_fuel_28, P.U64.is_lt(i, P.U64.from_u32(idx)), i, idx, offset, sizes, gap, span, n)

def grid_track_span.if_27(cond: Bool, +gap_q16: P.I64, +idx: U32, +sizes: List<&2, P.I64>, +span: U32, +n: P.U64) -> TrackSpan:
  match cond:
    case True{}:
      {TrackSpan{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : TrackSpan}
    case False{}:
      +gap = M_flex.nonneg(gap_q16)
      +offset = {P.I64{0, 0} : P.I64}
      +i = {P.U64{0, 0} : P.U64}
      grid_track_span.while_28(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(idx)), i, idx, offset, sizes, gap, span, n)

def grid_track_span(+sizes: List<&2, P.I64>, +idx: U32, +span: U32, +gap_q16: P.I64) -> TrackSpan:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, sizes))
  grid_track_span.if_27((P.U64.is_ge(P.U64.from_u32(idx), n) || U32.is_eq(span, {0 : U32})), gap_q16, idx, sizes, span, n)

def grid_cell_rect(+sizes: List<&2, P.I64>, +idx: U32, +span: U32, +gap: P.I64) -> P.Tup2<P.I64, P.I64>:
  +ts = grid_track_span(sizes, idx, span, gap)
  P.Tup2{TrackSpan.get_offset(ts), TrackSpan.get_size(ts)}

def grid_store_rect.if_34(cond: Bool, +ox: List<&2, P.I64>, +i: P.U64, +x: P.I64, +oy: List<&2, P.I64>, +y: P.I64, +ow: List<&2, P.I64>, +w: P.I64, +oh: List<&2, P.I64>, +h: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ox = P.List.set_at(P.I64, ox, U32.to_nat(P.U64.to_u32(i)), x)
      +oy = P.List.set_at(P.I64, oy, U32.to_nat(P.U64.to_u32(i)), y)
      +ow = P.List.set_at(P.I64, ow, U32.to_nat(P.U64.to_u32(i)), w)
      +oh = P.List.set_at(P.I64, oh, U32.to_nat(P.U64.to_u32(i)), h)
      {True{} : Bool}

def grid_store_rect.if_33(cond: Bool, +idx: P.I32, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.I64.to_u64(P.I64.from_i32(idx))
      grid_store_rect.if_34((((P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(P.I64, ox))) || P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(P.I64, oy)))) || P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(P.I64, ow)))) || P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(P.I64, oh)))), ox, i, x, oy, y, ow, w, oh, h)

def grid_store_rect(+ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +idx: P.I32, +x: P.I64, +y: P.I64, +w: P.I64, +h: P.I64) -> Bool:
  grid_store_rect.if_33(P.I32.is_lt(idx, P.I32.from_u32(0)), idx, ox, oy, ow, oh, x, y, w, h)

def grid_axis_align.if_37(cond: Bool, +slack: P.I64) -> P.I64:
  match cond:
    case True{}:
      slack
    case False{}:
      {P.I64{0, 0} : P.I64}

def grid_axis_align.if_36(cond: Bool, +slack: P.I64, +code: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(slack, {P.I64{0, 2} : P.I64})
    case False{}:
      grid_axis_align.if_37(U32.is_eq(code, {3 : U32}), slack)

def grid_axis_align.if_35(cond: Bool, +code: U32, +slack: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      grid_axis_align.if_36(U32.is_eq(code, {2 : U32}), slack, code)

def grid_axis_align(+size: P.I64, +cell: P.I64, +code: U32) -> P.I64:
  +slack = P.I64.sub(M_flex.nonneg(cell), M_flex.nonneg(size))
  grid_axis_align.if_35(P.I64.is_le(slack, {P.I64{0, 0} : P.I64}), code, slack)

def place_grid_item.if_40(cond: Bool, +st: M_flex.FlexStyle, +ctx: GridCtx) -> U32:
  match cond:
    case True{}:
      M_flex.FlexStyle.get_align_self(st)
    case False{}:
      M_flex.FlexStyle.get_align_items(GridCtx.get_rst(ctx))

def place_grid_item.if_42(cond: Bool, +col_w: P.I64, +nd: M_flex.NodeBox) -> P.I64:
  match cond:
    case True{}:
      M_flex.nonneg(col_w)
    case False{}:
      M_flex.nonneg(M_flex.NodeBox.get_intrinsic_w_q16(nd))

def place_grid_item.if_41(cond: Bool, +st: M_flex.FlexStyle, +just: U32, +col_w: P.I64, +nd: M_flex.NodeBox) -> P.I64:
  match cond:
    case True{}:
      M_flex.nonneg(M_flex.FlexStyle.get_width_q16(st))
    case False{}:
      place_grid_item.if_42(U32.is_eq(just, {0 : U32}), col_w, nd)

def place_grid_item.if_44(cond: Bool, +row_h: P.I64, +nd: M_flex.NodeBox) -> P.I64:
  match cond:
    case True{}:
      M_flex.nonneg(row_h)
    case False{}:
      M_flex.nonneg(M_flex.NodeBox.get_intrinsic_h_q16(nd))

def place_grid_item.if_43(cond: Bool, +st: M_flex.FlexStyle, +align: U32, +row_h: P.I64, +nd: M_flex.NodeBox) -> P.I64:
  match cond:
    case True{}:
      M_flex.nonneg(M_flex.FlexStyle.get_height_q16(st))
    case False{}:
      place_grid_item.if_44(U32.is_eq(align, {0 : U32}), row_h, nd)

def place_grid_item.unpack_39(tup: P.Tup2<P.I64, P.I64>, +nodes: List<&2, M_flex.NodeBox>, +ci: P.I32, +styles: List<&2, M_flex.FlexStyle>, +ctx: GridCtx, +col_w: P.I64, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +col_x: P.I64) -> Bool:
  match tup:
    case P.Tup2{+row_y, +row_h}:
      +nd = M_flex.node_at(nodes, ci)
      +st = M_flex.style_for(styles, nd)
      +just = U32.and(M_flex.FlexStyle.get_justify(GridCtx.get_rst(ctx)), {3 : U32})
      +align = place_grid_item.if_40(U32.is_ne(M_flex.FlexStyle.get_align_self(st), M_flex.ALIGN_AUTO()), st, ctx)
      +w_raw = place_grid_item.if_41(M_flex.FlexStyle.get_has_w(st), st, just, col_w, nd)
      +h_raw = place_grid_item.if_43(M_flex.FlexStyle.get_has_h(st), st, align, row_h, nd)
      +w = M_flex.clamp_size_i64(w_raw, M_flex.nonneg(M_flex.FlexStyle.get_min_w(st)), M_flex.clamp_max(M_flex.FlexStyle.get_max_w(st)))
      +h = M_flex.clamp_size_i64(h_raw, M_flex.nonneg(M_flex.FlexStyle.get_min_h(st)), M_flex.clamp_max(M_flex.FlexStyle.get_max_h(st)))
      +dx = grid_axis_align(w, col_w, just)
      +dy = grid_axis_align(h, row_h, align)
      grid_store_rect(ox, oy, ow, oh, ci, P.I64.add(P.I64.add(GridCtx.get_content_x(ctx), col_x), dx), P.I64.add(P.I64.add(GridCtx.get_content_y(ctx), row_y), dy), w, h)

def place_grid_item.unpack_38(tup: P.Tup2<P.I64, P.I64>, +row_sizes: List<&2, P.I64>, +row: U32, +rspan: U32, +ctx: GridCtx, +nodes: List<&2, M_flex.NodeBox>, +ci: P.I32, +styles: List<&2, M_flex.FlexStyle>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match tup:
    case P.Tup2{+col_x, +col_w}:
      place_grid_item.unpack_39(grid_cell_rect(row_sizes, row, rspan, GridCtx.get_row_gap(ctx)), nodes, ci, styles, ctx, col_w, ox, oy, ow, oh, col_x)

def place_grid_item(+styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +ctx: GridCtx, +ci: P.I32, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +row: U32, +col: U32, +cspan: U32, +rspan: U32, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  place_grid_item.unpack_38(grid_cell_rect(col_sizes, col, cspan, GridCtx.get_col_gap(ctx)), row_sizes, row, rspan, ctx, nodes, ci, styles, ox, oy, ow, oh)

def grid_placement.if_45(cond: Bool, +cspan_in: U32) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      cspan_in

def grid_placement.if_46(cond: Bool, +rspan_in: U32) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      rspan_in

def grid_placement.if_51(cond: Bool, +rs: U32, +nrows: U32, +r: U32, +c: U32, +cs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +rs = (nrows - r : U32)
      (r, (c, (cs, (rs, {True{} : Bool}))))
    case False{}:
      (r, (c, (cs, (rs, {True{} : Bool}))))

def grid_placement.if_50(cond: Bool, +r: U32, +c: U32, +cs: U32, +rs: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      (r, (c, (cs, (rs, {False{} : Bool}))))
    case False{}:
      grid_placement.if_51(U32.is_gt(rs, (nrows - r : U32)), rs, nrows, r, c, cs)

def grid_placement.if_53(cond: Bool, +rs: U32, +nrows: U32, +r: U32, +c: U32, +cs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +rs = (nrows - r : U32)
      (r, (c, (cs, (rs, {True{} : Bool}))))
    case False{}:
      (r, (c, (cs, (rs, {True{} : Bool}))))

def grid_placement.if_52(cond: Bool, +r: U32, +c: U32, +cs: U32, +rs: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      (r, (c, (cs, (rs, {False{} : Bool}))))
    case False{}:
      grid_placement.if_53(U32.is_gt(rs, (nrows - r : U32)), rs, nrows, r, c, cs)

def grid_placement.if_49(cond: Bool, +c: U32, +r: U32, +nrows: U32, +ncols: U32, +cs: U32, +rs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +c = {0 : U32}
      +r = (r + {1 : U32} : U32)
      grid_placement.if_50((U32.is_ge(r, nrows) || U32.is_ge(c, ncols)), r, c, cs, rs, nrows)
    case False{}:
      grid_placement.if_52((U32.is_ge(r, nrows) || U32.is_ge(c, ncols)), r, c, cs, rs, nrows)

def grid_placement.if_56(cond: Bool, +rs: U32, +nrows: U32, +r: U32, +c: U32, +cs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +rs = (nrows - r : U32)
      (r, (c, (cs, (rs, {True{} : Bool}))))
    case False{}:
      (r, (c, (cs, (rs, {True{} : Bool}))))

def grid_placement.if_55(cond: Bool, +r: U32, +c: U32, +cs: U32, +rs: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      (r, (c, (cs, (rs, {False{} : Bool}))))
    case False{}:
      grid_placement.if_56(U32.is_gt(rs, (nrows - r : U32)), rs, nrows, r, c, cs)

def grid_placement.if_58(cond: Bool, +rs: U32, +nrows: U32, +r: U32, +c: U32, +cs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +rs = (nrows - r : U32)
      (r, (c, (cs, (rs, {True{} : Bool}))))
    case False{}:
      (r, (c, (cs, (rs, {True{} : Bool}))))

def grid_placement.if_57(cond: Bool, +r: U32, +c: U32, +cs: U32, +rs: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      (r, (c, (cs, (rs, {False{} : Bool}))))
    case False{}:
      grid_placement.if_58(U32.is_gt(rs, (nrows - r : U32)), rs, nrows, r, c, cs)

def grid_placement.if_54(cond: Bool, +c: U32, +r: U32, +nrows: U32, +ncols: U32, +cs: U32, +rs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +c = {0 : U32}
      +r = (r + {1 : U32} : U32)
      grid_placement.if_55((U32.is_ge(r, nrows) || U32.is_ge(c, ncols)), r, c, cs, rs, nrows)
    case False{}:
      grid_placement.if_57((U32.is_ge(r, nrows) || U32.is_ge(c, ncols)), r, c, cs, rs, nrows)

def grid_placement.if_48(cond: Bool, +cs: U32, +ncols: U32, +c: U32, +r: U32, +nrows: U32, +rs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +cs = ncols
      grid_placement.if_49(U32.is_gt((c + cs : U32), ncols), c, r, nrows, ncols, cs, rs)
    case False{}:
      grid_placement.if_54(U32.is_gt((c + cs : U32), ncols), c, r, nrows, ncols, cs, rs)

def grid_placement.if_62(cond: Bool, +rs: U32, +nrows: U32, +r: U32, +c: U32, +cs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +rs = (nrows - r : U32)
      (r, (c, (cs, (rs, {True{} : Bool}))))
    case False{}:
      (r, (c, (cs, (rs, {True{} : Bool}))))

def grid_placement.if_61(cond: Bool, +r: U32, +c: U32, +cs: U32, +rs: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      (r, (c, (cs, (rs, {False{} : Bool}))))
    case False{}:
      grid_placement.if_62(U32.is_gt(rs, (nrows - r : U32)), rs, nrows, r, c, cs)

def grid_placement.if_64(cond: Bool, +rs: U32, +nrows: U32, +r: U32, +c: U32, +cs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +rs = (nrows - r : U32)
      (r, (c, (cs, (rs, {True{} : Bool}))))
    case False{}:
      (r, (c, (cs, (rs, {True{} : Bool}))))

def grid_placement.if_63(cond: Bool, +r: U32, +c: U32, +cs: U32, +rs: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      (r, (c, (cs, (rs, {False{} : Bool}))))
    case False{}:
      grid_placement.if_64(U32.is_gt(rs, (nrows - r : U32)), rs, nrows, r, c, cs)

def grid_placement.if_60(cond: Bool, +c: U32, +r: U32, +nrows: U32, +ncols: U32, +cs: U32, +rs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +c = {0 : U32}
      +r = (r + {1 : U32} : U32)
      grid_placement.if_61((U32.is_ge(r, nrows) || U32.is_ge(c, ncols)), r, c, cs, rs, nrows)
    case False{}:
      grid_placement.if_63((U32.is_ge(r, nrows) || U32.is_ge(c, ncols)), r, c, cs, rs, nrows)

def grid_placement.if_67(cond: Bool, +rs: U32, +nrows: U32, +r: U32, +c: U32, +cs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +rs = (nrows - r : U32)
      (r, (c, (cs, (rs, {True{} : Bool}))))
    case False{}:
      (r, (c, (cs, (rs, {True{} : Bool}))))

def grid_placement.if_66(cond: Bool, +r: U32, +c: U32, +cs: U32, +rs: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      (r, (c, (cs, (rs, {False{} : Bool}))))
    case False{}:
      grid_placement.if_67(U32.is_gt(rs, (nrows - r : U32)), rs, nrows, r, c, cs)

def grid_placement.if_69(cond: Bool, +rs: U32, +nrows: U32, +r: U32, +c: U32, +cs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +rs = (nrows - r : U32)
      (r, (c, (cs, (rs, {True{} : Bool}))))
    case False{}:
      (r, (c, (cs, (rs, {True{} : Bool}))))

def grid_placement.if_68(cond: Bool, +r: U32, +c: U32, +cs: U32, +rs: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      (r, (c, (cs, (rs, {False{} : Bool}))))
    case False{}:
      grid_placement.if_69(U32.is_gt(rs, (nrows - r : U32)), rs, nrows, r, c, cs)

def grid_placement.if_65(cond: Bool, +c: U32, +r: U32, +nrows: U32, +ncols: U32, +cs: U32, +rs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +c = {0 : U32}
      +r = (r + {1 : U32} : U32)
      grid_placement.if_66((U32.is_ge(r, nrows) || U32.is_ge(c, ncols)), r, c, cs, rs, nrows)
    case False{}:
      grid_placement.if_68((U32.is_ge(r, nrows) || U32.is_ge(c, ncols)), r, c, cs, rs, nrows)

def grid_placement.if_59(cond: Bool, +cs: U32, +ncols: U32, +c: U32, +r: U32, +nrows: U32, +rs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +cs = ncols
      grid_placement.if_60(U32.is_gt((c + cs : U32), ncols), c, r, nrows, ncols, cs, rs)
    case False{}:
      grid_placement.if_65(U32.is_gt((c + cs : U32), ncols), c, r, nrows, ncols, cs, rs)

def grid_placement.if_47(cond: Bool, +c: U32, +r: U32, +cs: U32, +ncols: U32, +nrows: U32, +rs: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  match cond:
    case True{}:
      +c = {0 : U32}
      +r = (r + {1 : U32} : U32)
      grid_placement.if_48(U32.is_gt(cs, ncols), cs, ncols, c, r, nrows, rs)
    case False{}:
      grid_placement.if_59(U32.is_gt(cs, ncols), cs, ncols, c, r, nrows, rs)

def grid_placement(+row: U32, +col: U32, +cspan_in: U32, +rspan_in: U32, +ncols: U32, +nrows: U32) -> U32 & (U32 & (U32 & (U32 & Bool))):
  +r = row
  +c = col
  +cs = grid_placement.if_45(U32.is_eq(cspan_in, {0 : U32}), cspan_in)
  +rs = grid_placement.if_46(U32.is_eq(rspan_in, {0 : U32}), rspan_in)
  grid_placement.if_47(U32.is_ge(c, ncols), c, r, cs, ncols, nrows, rs)

def grid_padding.if_70(cond: Bool, +cw: P.I64) -> P.I64:
  match cond:
    case True{}:
      cw
    case False{}:
      {P.I64{0, 0} : P.I64}

def grid_padding.if_71(cond: Bool, +ch: P.I64) -> P.I64:
  match cond:
    case True{}:
      ch
    case False{}:
      {P.I64{0, 0} : P.I64}

def grid_padding(+rst: M_flex.FlexStyle, +rw: P.I64, +rh: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  +pl = M_flex.nonneg(M_flex.FlexStyle.get_pad_l(rst))
  +pr = M_flex.nonneg(M_flex.FlexStyle.get_pad_r(rst))
  +pt = M_flex.nonneg(M_flex.FlexStyle.get_pad_t(rst))
  +pb = M_flex.nonneg(M_flex.FlexStyle.get_pad_b(rst))
  +cw = P.I64.sub(P.I64.sub(rw, pl), pr)
  +ch = P.I64.sub(P.I64.sub(rh, pt), pb)
  P.Tup4{pl, pt, grid_padding.if_70(P.I64.is_gt(cw, {P.I64{0, 0} : P.I64}), cw), grid_padding.if_71(P.I64.is_gt(ch, {P.I64{0, 0} : P.I64}), ch)}

def grid_step.if_75(cond: Bool, +nc2: U32, +nr2: U32) -> P.Tup3<Bool, U32, U32>:
  match cond:
    case True{}:
      +nc2 = {0 : U32}
      +nr2 = (nr2 + {1 : U32} : U32)
      P.Tup3{{True{} : Bool}, nr2, nc2}
    case False{}:
      P.Tup3{{True{} : Bool}, nr2, nc2}

def grid_step.if_74(cond: Bool, +row: U32, +col: U32, +nc: U32, +cs: U32, +nr: U32, +ctx: GridCtx) -> P.Tup3<Bool, U32, U32>:
  match cond:
    case True{}:
      P.Tup3{{False{} : Bool}, row, col}
    case False{}:
      +nc2 = (nc + cs : U32)
      +nr2 = nr
      grid_step.if_75(U32.is_ge(nc2, GridCtx.get_ncols(ctx)), nc2, nr2)

def grid_step.if_73(cond: Bool, +row: U32, +col: U32, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +ctx: GridCtx, +ci: P.U64, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +nr: U32, +nc: U32, +cs: U32, +rs: U32, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> P.Tup3<Bool, U32, U32>:
  match cond:
    case True{}:
      P.Tup3{{False{} : Bool}, row, col}
    case False{}:
      +ok_item = place_grid_item(styles, nodes, ctx, P.I32.from_u32(P.U64.to_u32(ci)), col_sizes, row_sizes, nr, nc, cs, rs, ox, oy, ow, oh)
      grid_step.if_74(Bool.not(ok_item), row, col, nc, cs, nr, ctx)

def grid_step.unpack_72(tup: U32 & (U32 & (U32 & (U32 & Bool))), +row: U32, +col: U32, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +ctx: GridCtx, +ci: P.U64, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> P.Tup3<Bool, U32, U32>:
  match tup:
    case (nr, (nc, (cs, (rs, okp)))):
      grid_step.if_73(Bool.not(okp), row, col, styles, nodes, ctx, ci, col_sizes, row_sizes, nr, nc, cs, rs, ox, oy, ow, oh)

def grid_step(+styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +ctx: GridCtx, +ci: P.U64, +word: U32, +row: U32, +col: U32, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> P.Tup3<Bool, U32, U32>:
  grid_step.unpack_72(grid_placement(row, col, U32.and(word, {65535 : U32}), U32.and(U32.shrn(word, U32.to_nat({16 : U32})), {65535 : U32}), GridCtx.get_ncols(ctx), GridCtx.get_nrows(ctx)), row, col, styles, nodes, ctx, ci, col_sizes, row_sizes, ox, oy, ow, oh)

def grid_place_children.while_exit_77(+cur: P.I32, +guard: U32, +cap: U32, +n: P.U64, +grid_spans: List<&2, U32>, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +ctx: GridCtx, +row: U32, +col: U32, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  P.I32.is_lt(cur, P.I32.from_u32(0))

def grid_place_children.if_79(cond: Bool, +grid_spans: List<&2, U32>, +ci: P.U64) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(grid_spans, P.U64.to_u32(ci))
    case False{}:
      {0 : U32}

@unsafe def grid_place_children.if_81(cond: Bool, +row: U32, +nr: U32, +col: U32, +nc: U32, +cur: P.I32, +nodes: List<&2, M_flex.NodeBox>, +ci: P.U64, +guard: U32, +cap: U32, +_fuel_76: Nat, +n: P.U64, +grid_spans: List<&2, U32>, +styles: List<&2, M_flex.FlexStyle>, +ctx: GridCtx, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +row = nr
      +col = nc
      +cur = M_flex.NodeBox.get_next_sibling(P.List.get_or(M_flex.NodeBox, nodes, U32.to_nat(P.U64.to_u32(ci)), {M_flex.NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_flex.NodeBox}))
      +guard = (guard + {1 : U32} : U32)
      grid_place_children.while_76(_fuel_76, (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(guard, cap)), cur, guard, cap, n, grid_spans, styles, nodes, ctx, row, col, col_sizes, row_sizes, ox, oy, ow, oh)

def grid_place_children.unpack_80(tup: P.Tup3<Bool, U32, U32>, +row: U32, +col: U32, +cur: P.I32, +nodes: List<&2, M_flex.NodeBox>, +ci: P.U64, +guard: U32, +cap: U32, +_fuel_76: Nat, +n: P.U64, +grid_spans: List<&2, U32>, +styles: List<&2, M_flex.FlexStyle>, +ctx: GridCtx, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match tup:
    case P.Tup3{+ok, +nr, +nc}:
      grid_place_children.if_81(Bool.not(ok), row, nr, col, nc, cur, nodes, ci, guard, cap, _fuel_76, n, grid_spans, styles, ctx, col_sizes, row_sizes, ox, oy, ow, oh)

def grid_place_children.if_78(cond: Bool, +ci: P.U64, +grid_spans: List<&2, U32>, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +ctx: GridCtx, +row: U32, +col: U32, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>, +cur: P.I32, +guard: U32, +cap: U32, +_fuel_76: Nat, +n: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +word = grid_place_children.if_79(P.U64.is_lt(ci, P.U64.from_u32(P.List.len_u32(U32, grid_spans))), grid_spans, ci)
      grid_place_children.unpack_80(grid_step(styles, nodes, ctx, ci, word, row, col, col_sizes, row_sizes, ox, oy, ow, oh), row, col, cur, nodes, ci, guard, cap, _fuel_76, n, grid_spans, styles, ctx, col_sizes, row_sizes, ox, oy, ow, oh)

@unsafe def grid_place_children.while_76(_fuel_76: Nat, _cond: Bool, +cur: P.I32, +guard: U32, +cap: U32, +n: P.U64, +grid_spans: List<&2, U32>, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +ctx: GridCtx, +row: U32, +col: U32, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  match _fuel_76 _cond:
    case 0n _:
      grid_place_children.while_exit_77(cur, guard, cap, n, grid_spans, styles, nodes, ctx, row, col, col_sizes, row_sizes, ox, oy, ow, oh)
    case 1n+_ False{}:
      grid_place_children.while_exit_77(cur, guard, cap, n, grid_spans, styles, nodes, ctx, row, col, col_sizes, row_sizes, ox, oy, ow, oh)
    case 1n+_fuel_76 True{}:
      +ci = P.I64.to_u64(P.I64.from_i32(cur))
      grid_place_children.if_78(P.U64.is_ge(ci, n), ci, grid_spans, styles, nodes, ctx, row, col, col_sizes, row_sizes, ox, oy, ow, oh, cur, guard, cap, _fuel_76, n)

def grid_place_children(+styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +ctx: GridCtx, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +grid_spans: List<&2, U32>, +ox: List<&2, P.I64>, +oy: List<&2, P.I64>, +ow: List<&2, P.I64>, +oh: List<&2, P.I64>) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(M_flex.NodeBox, nodes))
  +row = {0 : U32}
  +col = {0 : U32}
  +cur = M_flex.NodeBox.get_first_child(P.List.get_or(M_flex.NodeBox, nodes, U32.to_nat({0 : U32}), {M_flex.NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_flex.NodeBox}))
  +guard = {0 : U32}
  +cap = (P.U64.to_u32(n) + {1 : U32} : U32)
  grid_place_children.while_76(U32.to_nat(65536), (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(guard, cap)), cur, guard, cap, n, grid_spans, styles, nodes, ctx, row, col, col_sizes, row_sizes, ox, oy, ow, oh)

def grid_layout.if_88(cond: Bool, +rst: M_flex.FlexStyle, +content_x: P.I64, +content_y: P.I64, +col_gap_q16: P.I64, +row_gap_q16: P.I64, +col_tracks: List<&2, P.I64>, +row_tracks: List<&2, P.I64>, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +grid_spans: List<&2, U32>, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ctx = {GridCtx{rst, content_x, content_y, M_flex.nonneg(col_gap_q16), M_flex.nonneg(row_gap_q16), P.U64.to_u32(P.U64.from_u32(P.List.len_u32(P.I64, col_tracks))), P.U64.to_u32(P.U64.from_u32(P.List.len_u32(P.I64, row_tracks)))} : GridCtx}
      grid_place_children(styles, nodes, ctx, col_sizes, row_sizes, grid_spans, out_x, out_y, out_w, out_h)

def grid_layout.if_87(cond: Bool, +row_tracks: List<&2, P.I64>, +ch: P.I64, +row_gap_q16: P.I64, +row_sizes: List<&2, P.I64>, +rst: M_flex.FlexStyle, +content_x: P.I64, +content_y: P.I64, +col_gap_q16: P.I64, +col_tracks: List<&2, P.I64>, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +col_sizes: List<&2, P.I64>, +grid_spans: List<&2, U32>, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      grid_layout.if_88(Bool.not(grid_compute_tracks(row_tracks, ch, row_gap_q16, row_sizes)), rst, content_x, content_y, col_gap_q16, row_gap_q16, col_tracks, row_tracks, styles, nodes, col_sizes, row_sizes, grid_spans, out_x, out_y, out_w, out_h)

def grid_layout.unpack_86(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +col_tracks: List<&2, P.I64>, +col_gap_q16: P.I64, +col_sizes: List<&2, P.I64>, +row_tracks: List<&2, P.I64>, +row_gap_q16: P.I64, +row_sizes: List<&2, P.I64>, +rst: M_flex.FlexStyle, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +grid_spans: List<&2, U32>, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>) -> Bool:
  match tup:
    case P.Tup4{+content_x, +content_y, +cw, +ch}:
      grid_layout.if_87(Bool.not(grid_compute_tracks(col_tracks, cw, col_gap_q16, col_sizes)), row_tracks, ch, row_gap_q16, row_sizes, rst, content_x, content_y, col_gap_q16, col_tracks, styles, nodes, col_sizes, grid_spans, out_x, out_y, out_w, out_h)

def grid_layout.if_85(cond: Bool, +rst: M_flex.FlexStyle, +rw: P.I64, +rh: P.I64, +col_tracks: List<&2, P.I64>, +col_gap_q16: P.I64, +col_sizes: List<&2, P.I64>, +row_tracks: List<&2, P.I64>, +row_gap_q16: P.I64, +row_sizes: List<&2, P.I64>, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +grid_spans: List<&2, U32>, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      grid_layout.unpack_86(grid_padding(rst, rw, rh), col_tracks, col_gap_q16, col_sizes, row_tracks, row_gap_q16, row_sizes, rst, styles, nodes, grid_spans, out_x, out_y, out_w, out_h)

def grid_layout.if_84(cond: Bool, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +root_w_q16: P.I64, +root_h_q16: P.I64, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>, +col_tracks: List<&2, P.I64>, +col_gap_q16: P.I64, +col_sizes: List<&2, P.I64>, +row_tracks: List<&2, P.I64>, +row_gap_q16: P.I64, +row_sizes: List<&2, P.I64>, +grid_spans: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +rst = M_flex.style_for(styles, P.List.get_or(M_flex.NodeBox, nodes, U32.to_nat({0 : U32}), {M_flex.NodeBox{{P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : M_flex.NodeBox}))
      +rw = M_flex.clamp_size_i64(M_flex.nonneg(root_w_q16), M_flex.nonneg(M_flex.FlexStyle.get_min_w(rst)), M_flex.clamp_max(M_flex.FlexStyle.get_max_w(rst)))
      +rh = M_flex.clamp_size_i64(M_flex.nonneg(root_h_q16), M_flex.nonneg(M_flex.FlexStyle.get_min_h(rst)), M_flex.clamp_max(M_flex.FlexStyle.get_max_h(rst)))
      grid_layout.if_85(Bool.not(grid_store_rect(out_x, out_y, out_w, out_h, P.I32.from_u32(0), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, rw, rh)), rst, rw, rh, col_tracks, col_gap_q16, col_sizes, row_tracks, row_gap_q16, row_sizes, styles, nodes, grid_spans, out_x, out_y, out_w, out_h)

def grid_layout.if_83(cond: Bool, +col_sizes: List<&2, P.I64>, +col_tracks: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +row_tracks: List<&2, P.I64>, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +root_w_q16: P.I64, +root_h_q16: P.I64, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>, +col_gap_q16: P.I64, +row_gap_q16: P.I64, +grid_spans: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      grid_layout.if_84((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, col_sizes)), P.U64.from_u32(P.List.len_u32(P.I64, col_tracks))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, row_sizes)), P.U64.from_u32(P.List.len_u32(P.I64, row_tracks)))), styles, nodes, root_w_q16, root_h_q16, out_x, out_y, out_w, out_h, col_tracks, col_gap_q16, col_sizes, row_tracks, row_gap_q16, row_sizes, grid_spans)

def grid_layout.if_82(cond: Bool, +out_x: List<&2, P.I64>, +n: P.U64, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>, +col_sizes: List<&2, P.I64>, +col_tracks: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +row_tracks: List<&2, P.I64>, +styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +root_w_q16: P.I64, +root_h_q16: P.I64, +col_gap_q16: P.I64, +row_gap_q16: P.I64, +grid_spans: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      grid_layout.if_83((((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_x)), n) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_y)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_w)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_h)), n)), col_sizes, col_tracks, row_sizes, row_tracks, styles, nodes, root_w_q16, root_h_q16, out_x, out_y, out_w, out_h, col_gap_q16, row_gap_q16, grid_spans)

def grid_layout(+styles: List<&2, M_flex.FlexStyle>, +nodes: List<&2, M_flex.NodeBox>, +col_tracks: List<&2, P.I64>, +row_tracks: List<&2, P.I64>, +col_gap_q16: P.I64, +row_gap_q16: P.I64, +grid_spans: List<&2, U32>, +root_w_q16: P.I64, +root_h_q16: P.I64, +col_sizes: List<&2, P.I64>, +row_sizes: List<&2, P.I64>, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +out_w: List<&2, P.I64>, +out_h: List<&2, P.I64>) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(M_flex.NodeBox, nodes))
  grid_layout.if_82(((P.U64.is_eq(n, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I64, col_tracks)), {P.U64{0, 0} : P.U64})) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I64, row_tracks)), {P.U64{0, 0} : P.U64})), out_x, n, out_y, out_w, out_h, col_sizes, col_tracks, row_sizes, row_tracks, styles, nodes, root_w_q16, root_h_q16, col_gap_q16, row_gap_q16, grid_spans)
