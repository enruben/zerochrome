import Base
import ../../rt/prim.bend as P

type SeqNode is Data:
  SeqNode{from_q16: P.I64, dur_q16: P.I64, premount_q16: P.I64, postmount_q16: P.I64}

def SeqNode.get_from_q16(s: SeqNode) -> P.I64:
  match s:
    case SeqNode{from_q16, _, _, _}:
      from_q16

def SeqNode.get_dur_q16(s: SeqNode) -> P.I64:
  match s:
    case SeqNode{_, dur_q16, _, _}:
      dur_q16

def SeqNode.get_premount_q16(s: SeqNode) -> P.I64:
  match s:
    case SeqNode{_, _, premount_q16, _}:
      premount_q16

def SeqNode.get_postmount_q16(s: SeqNode) -> P.I64:
  match s:
    case SeqNode{_, _, _, postmount_q16}:
      postmount_q16

type Freeze is Data:
  Freeze{frame_q16: P.I64, active: Bool}

def Freeze.get_frame_q16(s: Freeze) -> P.I64:
  match s:
    case Freeze{frame_q16, _}:
      frame_q16

def Freeze.get_active(s: Freeze) -> Bool:
  match s:
    case Freeze{_, active}:
      active

def seq_local_frame(+node: SeqNode, +global_q16: P.I64) -> P.Tup2<Bool, P.I64>:
  +start = P.I64.sub(SeqNode.get_from_q16(node), SeqNode.get_premount_q16(node))
  +end = P.I64.add(P.I64.add(SeqNode.get_from_q16(node), SeqNode.get_dur_q16(node)), SeqNode.get_postmount_q16(node))
  +local = P.I64.sub(global_q16, SeqNode.get_from_q16(node))
  +active = (P.I64.is_ge(global_q16, start) && P.I64.is_lt(global_q16, end))
  P.Tup2{active, local}

def loop_local.if_3(cond: Bool, +frame_q16: P.I64, +period_q16: P.I64) -> P.Tup2<Bool, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{False{} : Bool}, frame_q16}
    case False{}:
      P.Tup2{{True{} : Bool}, P.I64.mod(frame_q16, period_q16)}

def loop_local.if_2(cond: Bool, +frame_q16: P.I64, +period_q16: P.I64, +times: U32) -> P.Tup2<Bool, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{False{} : Bool}, frame_q16}
    case False{}:
      +lap = P.I64.div(frame_q16, period_q16)
      loop_local.if_3((U32.is_gt(times, {0 : U32}) && P.I64.is_ge(lap, P.I64.from_u32(times))), frame_q16, period_q16)

def loop_local.if_1(cond: Bool, +frame_q16: P.I64, +period_q16: P.I64, +times: U32) -> P.Tup2<Bool, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{True{} : Bool}, frame_q16}
    case False{}:
      loop_local.if_2((P.I64.is_le(period_q16, {P.I64{0, 0} : P.I64}) || P.I64.is_lt(frame_q16, {P.I64{0, 0} : P.I64})), frame_q16, period_q16, times)

def loop_local(+frame_q16: P.I64, +period_q16: P.I64, +times: U32, +active: Bool) -> P.Tup2<Bool, P.I64>:
  loop_local.if_1(Bool.not(active), frame_q16, period_q16, times)

def freeze_eval.if_4(cond: Bool, +fz: Freeze, +frame_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      Freeze.get_frame_q16(fz)
    case False{}:
      frame_q16

def freeze_eval(+fz: Freeze, +frame_q16: P.I64) -> P.I64:
  freeze_eval.if_4(Freeze.get_active(fz), fz, frame_q16)

def series_starts.if_5(cond: Bool, +durations: List<&2, P.I64>, +out: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(P.I64, durations))
    case False{}:
      P.U64.from_u32(P.List.len_u32(P.I64, out))

def series_starts.while_exit_7(+i: P.U64, +count: P.U64, +offsets: List<&2, P.I64>, +cursor: P.I64, +out: List<&2, P.I64>, +durations: List<&2, P.I64>) -> P.U64:
  count

def series_starts.if_8(cond: Bool, +offsets: List<&2, P.I64>, +i: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(offsets, P.U64.to_u32(i))
    case False{}:
      {P.I64{0, 0} : P.I64}

def series_starts.while_6(_fuel_6: Nat, _cond: Bool, +i: P.U64, +count: P.U64, +offsets: List<&2, P.I64>, +cursor: P.I64, +out: List<&2, P.I64>, +durations: List<&2, P.I64>) -> P.U64:
  match _fuel_6 _cond:
    case 0n _:
      series_starts.while_exit_7(i, count, offsets, cursor, out, durations)
    case 1n+_ False{}:
      series_starts.while_exit_7(i, count, offsets, cursor, out, durations)
    case 1n+_fuel_6 True{}:
      +off = series_starts.if_8(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, offsets))), offsets, i)
      +start = P.I64.add(cursor, off)
      +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(i)), start)
      +cursor = P.I64.add(start, P.List.get_i64(durations, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      series_starts.while_6(_fuel_6, P.U64.is_lt(i, count), i, count, offsets, cursor, out, durations)

def series_starts(+durations: List<&2, P.I64>, +offsets: List<&2, P.I64>, +out: List<&2, P.I64>) -> P.U64:
  +count = series_starts.if_5(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, durations)), P.U64.from_u32(P.List.len_u32(P.I64, out))), durations, out)
  +cursor = {P.I64{0, 0} : P.I64}
  +i = {P.U64{0, 0} : P.U64}
  series_starts.while_6(U32.to_nat(65536), P.U64.is_lt(i, count), i, count, offsets, cursor, out, durations)

def series_total.while_exit_10(+i: P.U64, +durations: List<&2, P.I64>, +offsets: List<&2, P.I64>, +cursor: P.I64, +max_end: P.I64) -> P.I64:
  max_end

def series_total.if_11(cond: Bool, +offsets: List<&2, P.I64>, +i: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(offsets, P.U64.to_u32(i))
    case False{}:
      {P.I64{0, 0} : P.I64}

@unsafe def series_total.if_12(cond: Bool, +max_end: P.I64, +end: P.I64, +i: P.U64, +durations: List<&2, P.I64>, +_fuel_9: Nat, +offsets: List<&2, P.I64>, +cursor: P.I64) -> P.I64:
  match cond:
    case True{}:
      +max_end = end
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      series_total.while_9(_fuel_9, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, durations))), i, durations, offsets, cursor, max_end)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      series_total.while_9(_fuel_9, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, durations))), i, durations, offsets, cursor, max_end)

@unsafe def series_total.while_9(_fuel_9: Nat, _cond: Bool, +i: P.U64, +durations: List<&2, P.I64>, +offsets: List<&2, P.I64>, +cursor: P.I64, +max_end: P.I64) -> P.I64:
  match _fuel_9 _cond:
    case 0n _:
      series_total.while_exit_10(i, durations, offsets, cursor, max_end)
    case 1n+_ False{}:
      series_total.while_exit_10(i, durations, offsets, cursor, max_end)
    case 1n+_fuel_9 True{}:
      +off = series_total.if_11(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, offsets))), offsets, i)
      +start = P.I64.add(cursor, off)
      +end = P.I64.add(start, P.List.get_i64(durations, P.U64.to_u32(i)))
      +cursor = end
      series_total.if_12(P.I64.is_gt(end, max_end), max_end, end, i, durations, _fuel_9, offsets, cursor)

def series_total(+durations: List<&2, P.I64>, +offsets: List<&2, P.I64>) -> P.I64:
  +cursor = {P.I64{0, 0} : P.I64}
  +max_end = {P.I64{0, 0} : P.I64}
  +i = {P.U64{0, 0} : P.U64}
  series_total.while_9(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, durations))), i, durations, offsets, cursor, max_end)

def series_local.if_16(cond: Bool, +offsets: List<&2, P.I64>, +index: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(offsets, P.U64.to_u32(index))
    case False{}:
      {P.I64{0, 0} : P.I64}

def series_local.while_exit_15(+i: P.U64, +index: P.U64, +offsets: List<&2, P.I64>, +cursor: P.I64, +durations: List<&2, P.I64>, +global_q16: P.I64) -> P.Tup2<Bool, P.I64>:
  +off = series_local.if_16(P.U64.is_lt(index, P.U64.from_u32(P.List.len_u32(P.I64, offsets))), offsets, index)
  +start = P.I64.add(cursor, off)
  +local = P.I64.sub(global_q16, start)
  +dur = P.List.get_i64(durations, P.U64.to_u32(index))
  P.Tup2{(P.I64.is_ge(local, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(local, dur)), local}

def series_local.if_17(cond: Bool, +offsets: List<&2, P.I64>, +i: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(offsets, P.U64.to_u32(i))
    case False{}:
      {P.I64{0, 0} : P.I64}

def series_local.while_14(_fuel_14: Nat, _cond: Bool, +i: P.U64, +index: P.U64, +offsets: List<&2, P.I64>, +cursor: P.I64, +durations: List<&2, P.I64>, +global_q16: P.I64) -> P.Tup2<Bool, P.I64>:
  match _fuel_14 _cond:
    case 0n _:
      series_local.while_exit_15(i, index, offsets, cursor, durations, global_q16)
    case 1n+_ False{}:
      series_local.while_exit_15(i, index, offsets, cursor, durations, global_q16)
    case 1n+_fuel_14 True{}:
      +off = series_local.if_17(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, offsets))), offsets, i)
      +cursor = P.I64.add(P.I64.add(cursor, off), P.List.get_i64(durations, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      series_local.while_14(_fuel_14, P.U64.is_lt(i, index), i, index, offsets, cursor, durations, global_q16)

def series_local.if_13(cond: Bool, +index: P.U64, +offsets: List<&2, P.I64>, +durations: List<&2, P.I64>, +global_q16: P.I64) -> P.Tup2<Bool, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{False{} : Bool}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +cursor = {P.I64{0, 0} : P.I64}
      +i = {P.U64{0, 0} : P.U64}
      series_local.while_14(U32.to_nat(65536), P.U64.is_lt(i, index), i, index, offsets, cursor, durations, global_q16)

def series_local(+durations: List<&2, P.I64>, +offsets: List<&2, P.I64>, +index: P.U64, +global_q16: P.I64) -> P.Tup2<Bool, P.I64>:
  series_local.if_13(P.U64.is_ge(index, P.U64.from_u32(P.List.len_u32(P.I64, durations))), index, offsets, durations, global_q16)

def transition_offsets.if_18(cond: Bool, +durations: List<&2, P.I64>, +out: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(P.I64, durations))
    case False{}:
      P.U64.from_u32(P.List.len_u32(P.I64, out))

def transition_offsets.while_exit_21(+i: P.U64, +count: P.U64, +overlaps: List<&2, P.I64>, +out: List<&2, P.I64>, +durations: List<&2, P.I64>) -> P.U64:
  count

def transition_offsets.if_22(cond: Bool, +overlaps: List<&2, P.I64>, +i: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(overlaps, P.U64.to_u32(P.U64.sub(i, {P.U64{0, 1} : P.U64})))
    case False{}:
      {P.I64{0, 0} : P.I64}

def transition_offsets.while_20(_fuel_20: Nat, _cond: Bool, +i: P.U64, +count: P.U64, +overlaps: List<&2, P.I64>, +out: List<&2, P.I64>, +durations: List<&2, P.I64>) -> P.U64:
  match _fuel_20 _cond:
    case 0n _:
      transition_offsets.while_exit_21(i, count, overlaps, out, durations)
    case 1n+_ False{}:
      transition_offsets.while_exit_21(i, count, overlaps, out, durations)
    case 1n+_fuel_20 True{}:
      +ov = transition_offsets.if_22(P.U64.is_lt(P.U64.sub(i, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, overlaps))), overlaps, i)
      +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(i)), P.I64.sub(P.I64.add(P.List.get_i64(out, P.U64.to_u32(P.U64.sub(i, {P.U64{0, 1} : P.U64}))), P.List.get_i64(durations, P.U64.to_u32(P.U64.sub(i, {P.U64{0, 1} : P.U64})))), ov))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transition_offsets.while_20(_fuel_20, P.U64.is_lt(i, count), i, count, overlaps, out, durations)

def transition_offsets.if_19(cond: Bool, +out: List<&2, P.I64>, +count: P.U64, +overlaps: List<&2, P.I64>, +durations: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +out = P.List.set_at(P.I64, out, U32.to_nat({0 : U32}), {P.I64{0, 0} : P.I64})
      +i = {P.U64{0, 1} : P.U64}
      transition_offsets.while_20(U32.to_nat(65536), P.U64.is_lt(i, count), i, count, overlaps, out, durations)

def transition_offsets(+durations: List<&2, P.I64>, +overlaps: List<&2, P.I64>, +out: List<&2, P.I64>) -> P.U64:
  +count = transition_offsets.if_18(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, durations)), P.U64.from_u32(P.List.len_u32(P.I64, out))), durations, out)
  transition_offsets.if_19(P.U64.is_eq(count, {P.U64{0, 0} : P.U64}), out, count, overlaps, durations)

def transition_total_duration.if_25(cond: Bool, +durations: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(P.U64.from_u32(P.List.len_u32(P.I64, durations)), {P.U64{0, 1} : P.U64})
    case False{}:
      {P.U64{0, 0} : P.U64}

def transition_total_duration.if_26(cond: Bool, +n: P.U64, +overlaps: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      n
    case False{}:
      P.U64.from_u32(P.List.len_u32(P.I64, overlaps))

def transition_total_duration.if_29(cond: Bool, +total: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      total

def transition_total_duration.while_exit_28(+j: P.U64, +m: P.U64, +total: P.I64, +overlaps: List<&2, P.I64>) -> P.I64:
  transition_total_duration.if_29(P.I64.is_lt(total, {P.I64{0, 0} : P.I64}), total)

def transition_total_duration.while_27(_fuel_27: Nat, _cond: Bool, +j: P.U64, +m: P.U64, +total: P.I64, +overlaps: List<&2, P.I64>) -> P.I64:
  match _fuel_27 _cond:
    case 0n _:
      transition_total_duration.while_exit_28(j, m, total, overlaps)
    case 1n+_ False{}:
      transition_total_duration.while_exit_28(j, m, total, overlaps)
    case 1n+_fuel_27 True{}:
      +total = P.I64.sub(total, P.List.get_i64(overlaps, P.U64.to_u32(j)))
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      transition_total_duration.while_27(_fuel_27, P.U64.is_lt(j, m), j, m, total, overlaps)

def transition_total_duration.while_exit_24(+i: P.U64, +durations: List<&2, P.I64>, +total: P.I64, +overlaps: List<&2, P.I64>) -> P.I64:
  +n = transition_total_duration.if_25(P.U64.is_gt(P.U64.from_u32(P.List.len_u32(P.I64, durations)), {P.U64{0, 0} : P.U64}), durations)
  +m = transition_total_duration.if_26(P.U64.is_lt(n, P.U64.from_u32(P.List.len_u32(P.I64, overlaps))), n, overlaps)
  +j = {P.U64{0, 0} : P.U64}
  transition_total_duration.while_27(U32.to_nat(65536), P.U64.is_lt(j, m), j, m, total, overlaps)

def transition_total_duration.while_23(_fuel_23: Nat, _cond: Bool, +i: P.U64, +durations: List<&2, P.I64>, +total: P.I64, +overlaps: List<&2, P.I64>) -> P.I64:
  match _fuel_23 _cond:
    case 0n _:
      transition_total_duration.while_exit_24(i, durations, total, overlaps)
    case 1n+_ False{}:
      transition_total_duration.while_exit_24(i, durations, total, overlaps)
    case 1n+_fuel_23 True{}:
      +total = P.I64.add(total, P.List.get_i64(durations, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transition_total_duration.while_23(_fuel_23, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, durations))), i, durations, total, overlaps)

def transition_total_duration(+durations: List<&2, P.I64>, +overlaps: List<&2, P.I64>) -> P.I64:
  +total = {P.I64{0, 0} : P.I64}
  +i = {P.U64{0, 0} : P.U64}
  transition_total_duration.while_23(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, durations))), i, durations, total, overlaps)
