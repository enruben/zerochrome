import Base
import ../../rt/prim.bend as P

type Sequence is Data:
  Sequence{from: U32, duration_in_frames: U32}

def Sequence.get_from(s: Sequence) -> U32:
  match s:
    case Sequence{from, _}:
      from

def Sequence.get_duration_in_frames(s: Sequence) -> U32:
  match s:
    case Sequence{_, duration_in_frames}:
      duration_in_frames

type Loop is Data:
  Loop{duration_in_frames: U32, times: U32}

def Loop.get_duration_in_frames(s: Loop) -> U32:
  match s:
    case Loop{duration_in_frames, _}:
      duration_in_frames

def Loop.get_times(s: Loop) -> U32:
  match s:
    case Loop{_, times}:
      times

type Freeze is Data:
  Freeze{frame: U32}

def Freeze.get_frame(s: Freeze) -> U32:
  match s:
    case Freeze{frame}:
      frame

def Sequence.new(+from: U32, +duration_in_frames: U32) -> Sequence:
  {Sequence{from, duration_in_frames} : Sequence}

def Sequence.local_frame.if_2(cond: Bool, +local: U32) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {Some{local} : Maybe<&2, U32>}
    case False{}:
      {None{} : Maybe<&2, U32>}

def Sequence.local_frame.if_1(cond: Bool, +global_frame: U32, +self: Sequence) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, U32>}
    case False{}:
      +local = (global_frame - Sequence.get_from(self) : U32)
      Sequence.local_frame.if_2(U32.is_lt(local, Sequence.get_duration_in_frames(self)), local)

def Sequence.local_frame(+self: Sequence, +global_frame: U32) -> Maybe<&2, U32>:
  Sequence.local_frame.if_1(U32.is_lt(global_frame, Sequence.get_from(self)), global_frame, self)

def Sequence.is_active.if_3(cond: Bool, +global_frame: U32, +self: Sequence) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      U32.is_lt((global_frame - Sequence.get_from(self) : U32), Sequence.get_duration_in_frames(self))

def Sequence.is_active(+self: Sequence, +global_frame: U32) -> Bool:
  Sequence.is_active.if_3(U32.is_lt(global_frame, Sequence.get_from(self)), global_frame, self)

def Sequence.end_frame(+self: Sequence) -> U32:
  (Sequence.get_from(self) + Sequence.get_duration_in_frames(self) : U32)

def Loop.new(+duration_in_frames: U32, +times: U32) -> Loop:
  {Loop{duration_in_frames, times} : Loop}

def Loop.loop_frame.if_5(cond: Bool, +frame: U32, +self: Loop) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, U32>}
    case False{}:
      {Some{(frame % Loop.get_duration_in_frames(self) : U32)} : Maybe<&2, U32>}

def Loop.loop_frame.if_4(cond: Bool, +self: Loop, +frame: U32) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, U32>}
    case False{}:
      Loop.loop_frame.if_5((U32.is_gt(Loop.get_times(self), {0 : U32}) && U32.is_ge((frame / Loop.get_duration_in_frames(self) : U32), Loop.get_times(self))), frame, self)

def Loop.loop_frame(+self: Loop, +frame: U32) -> Maybe<&2, U32>:
  Loop.loop_frame.if_4(U32.is_eq(Loop.get_duration_in_frames(self), {0 : U32}), self, frame)

def Freeze.new(+frame: U32) -> Freeze:
  {Freeze{frame} : Freeze}

def Freeze.frozen_frame(+self: Freeze, +_global_frame: U32) -> U32:
  Freeze.get_frame(self)

def apply_offset.if_6(cond: Bool, +cursor: U32, +offset: P.I32) -> U32:
  match cond:
    case True{}:
      (cursor + P.I32.to_u32(offset) : U32)
    case False{}:
      +mag = P.I64.to_u32(P.I64.neg(P.I64.from_i32(offset)))
      (cursor - mag : U32)

def apply_offset(+cursor: U32, +offset: P.I32) -> U32:
  apply_offset.if_6(P.I32.is_ge(offset, P.I32.from_u32(0)), cursor, offset)

def series_start.if_7(cond: Bool, +index: P.U64, +durations: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      index
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, durations))

def series_start.if_10(cond: Bool, +cursor: U32, +offsets: List<&2, P.I32>, +index: P.U64) -> U32:
  match cond:
    case True{}:
      apply_offset(cursor, P.List.get_i32(offsets, P.U64.to_u32(index)))
    case False{}:
      cursor

def series_start.while_exit_9(+i: P.U64, +limit: P.U64, +offsets: List<&2, P.I32>, +cursor: U32, +durations: List<&2, U32>, +index: P.U64) -> U32:
  series_start.if_10(P.U64.is_lt(index, P.U64.from_u32(P.List.len_u32(P.I32, offsets))), cursor, offsets, index)

def series_start.if_11(cond: Bool, +offsets: List<&2, P.I32>, +i: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.List.get_i32(offsets, P.U64.to_u32(i))
    case False{}:
      P.I32.from_u32(0)

def series_start.while_8(_fuel_8: Nat, _cond: Bool, +i: P.U64, +limit: P.U64, +offsets: List<&2, P.I32>, +cursor: U32, +durations: List<&2, U32>, +index: P.U64) -> U32:
  match _fuel_8 _cond:
    case 0n _:
      series_start.while_exit_9(i, limit, offsets, cursor, durations, index)
    case 1n+_ False{}:
      series_start.while_exit_9(i, limit, offsets, cursor, durations, index)
    case 1n+_fuel_8 True{}:
      +off = series_start.if_11(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, offsets))), offsets, i)
      +start = apply_offset(cursor, off)
      +cursor = (start + P.List.get_u32(durations, P.U64.to_u32(i)) : U32)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      series_start.while_8(_fuel_8, P.U64.is_lt(i, limit), i, limit, offsets, cursor, durations, index)

def series_start(+durations: List<&2, U32>, +offsets: List<&2, P.I32>, +index: P.U64) -> U32:
  +cursor = {0 : U32}
  +i = {P.U64{0, 0} : P.U64}
  +limit = series_start.if_7(P.U64.is_lt(index, P.U64.from_u32(P.List.len_u32(U32, durations))), index, durations)
  series_start.while_8(U32.to_nat(65536), P.U64.is_lt(i, limit), i, limit, offsets, cursor, durations, index)

def series_total_duration.while_exit_13(+i: P.U64, +durations: List<&2, U32>, +offsets: List<&2, P.I32>, +cursor: U32, +max_end: U32) -> U32:
  max_end

def series_total_duration.if_14(cond: Bool, +offsets: List<&2, P.I32>, +i: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.List.get_i32(offsets, P.U64.to_u32(i))
    case False{}:
      P.I32.from_u32(0)

@unsafe def series_total_duration.if_15(cond: Bool, +max_end: U32, +end: U32, +i: P.U64, +durations: List<&2, U32>, +_fuel_12: Nat, +offsets: List<&2, P.I32>, +cursor: U32) -> U32:
  match cond:
    case True{}:
      +max_end = end
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      series_total_duration.while_12(_fuel_12, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, durations))), i, durations, offsets, cursor, max_end)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      series_total_duration.while_12(_fuel_12, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, durations))), i, durations, offsets, cursor, max_end)

@unsafe def series_total_duration.while_12(_fuel_12: Nat, _cond: Bool, +i: P.U64, +durations: List<&2, U32>, +offsets: List<&2, P.I32>, +cursor: U32, +max_end: U32) -> U32:
  match _fuel_12 _cond:
    case 0n _:
      series_total_duration.while_exit_13(i, durations, offsets, cursor, max_end)
    case 1n+_ False{}:
      series_total_duration.while_exit_13(i, durations, offsets, cursor, max_end)
    case 1n+_fuel_12 True{}:
      +off = series_total_duration.if_14(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, offsets))), offsets, i)
      +start = apply_offset(cursor, off)
      +end = (start + P.List.get_u32(durations, P.U64.to_u32(i)) : U32)
      +cursor = end
      series_total_duration.if_15(U32.is_gt(end, max_end), max_end, end, i, durations, _fuel_12, offsets, cursor)

def series_total_duration(+durations: List<&2, U32>, +offsets: List<&2, P.I32>) -> U32:
  +cursor = {0 : U32}
  +max_end = {0 : U32}
  +i = {P.U64{0, 0} : P.U64}
  series_total_duration.while_12(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, durations))), i, durations, offsets, cursor, max_end)
