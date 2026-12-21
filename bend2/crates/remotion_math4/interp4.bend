import Base
import ../../rt/prim.bend as P
import ./m4math.bend as M_m4math
import ./easing4.bend as M_easing4

def EXTRAP_EXTEND() -> U32:
  {0 : U32}

def EXTRAP_CLAMP() -> U32:
  {1 : U32}

def EXTRAP_IDENTITY() -> U32:
  {2 : U32}

def EXTRAP_WRAP() -> U32:
  {3 : U32}

def ratio_q16.if_2(cond: Bool, +p: P.I64, +half: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.add(p, half), den)
    case False{}:
      P.I64.neg(P.I64.div(P.I64.add(P.I64.neg(p), half), den))

def ratio_q16.if_1(cond: Bool, +num: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +p = P.I64.mul(num, M_m4math.SCALE_Q16())
      +half = P.I64.div(den, {P.I64{0, 2} : P.I64})
      ratio_q16.if_2(P.I64.is_ge(p, {P.I64{0, 0} : P.I64}), p, half, den)

def ratio_q16(+num: P.I64, +den: P.I64) -> P.I64:
  ratio_q16.if_1(P.I64.is_eq(den, {P.I64{0, 0} : P.I64}), num, den)

def interpolate_q16_eased.if_7(cond: Bool, +out_min: P.I64, +result: P.I64, +in_min: P.I64, +in_max: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      +t = ratio_q16(P.I64.sub(result, in_min), P.I64.sub(in_max, in_min))
      +eased = M_easing4.ease_remotion(ease_kind, t, ease_param)
      P.I64.add(out_min, M_m4math.mul_q16_round(eased, P.I64.sub(out_max, out_min)))

def interpolate_q16_eased.if_6(cond: Bool, +out_min: P.I64, +in_max: P.I64, +in_min: P.I64, +result: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      interpolate_q16_eased.if_7(P.I64.is_eq(in_max, in_min), out_min, result, in_min, in_max, ease_kind, ease_param, out_max)

def interpolate_q16_eased.if_9(cond: Bool, +out_min: P.I64, +result: P.I64, +in_min: P.I64, +in_max: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      +t = ratio_q16(P.I64.sub(result, in_min), P.I64.sub(in_max, in_min))
      +eased = M_easing4.ease_remotion(ease_kind, t, ease_param)
      P.I64.add(out_min, M_m4math.mul_q16_round(eased, P.I64.sub(out_max, out_min)))

def interpolate_q16_eased.if_8(cond: Bool, +out_min: P.I64, +in_max: P.I64, +in_min: P.I64, +result: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      interpolate_q16_eased.if_9(P.I64.is_eq(in_max, in_min), out_min, result, in_min, in_max, ease_kind, ease_param, out_max)

def interpolate_q16_eased.if_5(cond: Bool, +result: P.I64, +in_min: P.I64, +out_min: P.I64, +out_max: P.I64, +in_max: P.I64, +ease_kind: U32, +ease_param: P.I64) -> P.I64:
  match cond:
    case True{}:
      +result = in_min
      interpolate_q16_eased.if_6(P.I64.is_eq(out_min, out_max), out_min, in_max, in_min, result, ease_kind, ease_param, out_max)
    case False{}:
      interpolate_q16_eased.if_8(P.I64.is_eq(out_min, out_max), out_min, in_max, in_min, result, ease_kind, ease_param, out_max)

def interpolate_q16_eased.if_4(cond: Bool, +result: P.I64, +left_mode: U32, +in_min: P.I64, +out_min: P.I64, +out_max: P.I64, +in_max: P.I64, +ease_kind: U32, +ease_param: P.I64) -> P.I64:
  match cond:
    case True{}:
      result
    case False{}:
      interpolate_q16_eased.if_5(U32.is_eq(left_mode, EXTRAP_CLAMP()), result, in_min, out_min, out_max, in_max, ease_kind, ease_param)

def interpolate_q16_eased.if_14(cond: Bool, +out_min: P.I64, +result: P.I64, +in_min: P.I64, +in_max: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      +t = ratio_q16(P.I64.sub(result, in_min), P.I64.sub(in_max, in_min))
      +eased = M_easing4.ease_remotion(ease_kind, t, ease_param)
      P.I64.add(out_min, M_m4math.mul_q16_round(eased, P.I64.sub(out_max, out_min)))

def interpolate_q16_eased.if_13(cond: Bool, +out_min: P.I64, +in_max: P.I64, +in_min: P.I64, +result: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      interpolate_q16_eased.if_14(P.I64.is_eq(in_max, in_min), out_min, result, in_min, in_max, ease_kind, ease_param, out_max)

def interpolate_q16_eased.if_16(cond: Bool, +out_min: P.I64, +result: P.I64, +in_min: P.I64, +in_max: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      +t = ratio_q16(P.I64.sub(result, in_min), P.I64.sub(in_max, in_min))
      +eased = M_easing4.ease_remotion(ease_kind, t, ease_param)
      P.I64.add(out_min, M_m4math.mul_q16_round(eased, P.I64.sub(out_max, out_min)))

def interpolate_q16_eased.if_15(cond: Bool, +out_min: P.I64, +in_max: P.I64, +in_min: P.I64, +result: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      interpolate_q16_eased.if_16(P.I64.is_eq(in_max, in_min), out_min, result, in_min, in_max, ease_kind, ease_param, out_max)

def interpolate_q16_eased.if_12(cond: Bool, +result: P.I64, +in_max: P.I64, +out_min: P.I64, +out_max: P.I64, +in_min: P.I64, +ease_kind: U32, +ease_param: P.I64) -> P.I64:
  match cond:
    case True{}:
      +result = in_max
      interpolate_q16_eased.if_13(P.I64.is_eq(out_min, out_max), out_min, in_max, in_min, result, ease_kind, ease_param, out_max)
    case False{}:
      interpolate_q16_eased.if_15(P.I64.is_eq(out_min, out_max), out_min, in_max, in_min, result, ease_kind, ease_param, out_max)

def interpolate_q16_eased.if_11(cond: Bool, +result: P.I64, +right_mode: U32, +in_max: P.I64, +out_min: P.I64, +out_max: P.I64, +in_min: P.I64, +ease_kind: U32, +ease_param: P.I64) -> P.I64:
  match cond:
    case True{}:
      result
    case False{}:
      interpolate_q16_eased.if_12(U32.is_eq(right_mode, EXTRAP_CLAMP()), result, in_max, out_min, out_max, in_min, ease_kind, ease_param)

def interpolate_q16_eased.if_18(cond: Bool, +out_min: P.I64, +result: P.I64, +in_min: P.I64, +in_max: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      +t = ratio_q16(P.I64.sub(result, in_min), P.I64.sub(in_max, in_min))
      +eased = M_easing4.ease_remotion(ease_kind, t, ease_param)
      P.I64.add(out_min, M_m4math.mul_q16_round(eased, P.I64.sub(out_max, out_min)))

def interpolate_q16_eased.if_17(cond: Bool, +out_min: P.I64, +in_max: P.I64, +in_min: P.I64, +result: P.I64, +ease_kind: U32, +ease_param: P.I64, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      interpolate_q16_eased.if_18(P.I64.is_eq(in_max, in_min), out_min, result, in_min, in_max, ease_kind, ease_param, out_max)

def interpolate_q16_eased.if_10(cond: Bool, +right_mode: U32, +result: P.I64, +in_max: P.I64, +out_min: P.I64, +out_max: P.I64, +in_min: P.I64, +ease_kind: U32, +ease_param: P.I64) -> P.I64:
  match cond:
    case True{}:
      interpolate_q16_eased.if_11(U32.is_eq(right_mode, EXTRAP_IDENTITY()), result, right_mode, in_max, out_min, out_max, in_min, ease_kind, ease_param)
    case False{}:
      interpolate_q16_eased.if_17(P.I64.is_eq(out_min, out_max), out_min, in_max, in_min, result, ease_kind, ease_param, out_max)

def interpolate_q16_eased.if_3(cond: Bool, +left_mode: U32, +result: P.I64, +in_min: P.I64, +out_min: P.I64, +out_max: P.I64, +in_max: P.I64, +ease_kind: U32, +ease_param: P.I64, +right_mode: U32) -> P.I64:
  match cond:
    case True{}:
      interpolate_q16_eased.if_4(U32.is_eq(left_mode, EXTRAP_IDENTITY()), result, left_mode, in_min, out_min, out_max, in_max, ease_kind, ease_param)
    case False{}:
      interpolate_q16_eased.if_10(P.I64.is_gt(result, in_max), right_mode, result, in_max, out_min, out_max, in_min, ease_kind, ease_param)

def interpolate_q16_eased(+input: P.I64, +in_min: P.I64, +in_max: P.I64, +out_min: P.I64, +out_max: P.I64, +ease_kind: U32, +ease_param: P.I64, +left_mode: U32, +right_mode: U32) -> P.I64:
  +result = input
  interpolate_q16_eased.if_3(P.I64.is_lt(result, in_min), left_mode, result, in_min, out_min, out_max, in_max, ease_kind, ease_param, right_mode)

def find_segment.while_exit_20(+i: P.U64, +m: P.U64, +inputs: List<&2, P.I64>, +input: P.I64) -> P.U64:
  P.U64.sub(i, {P.U64{0, 1} : P.U64})

@unsafe def find_segment.if_21(cond: Bool, +i: P.U64, +m: P.U64, +_fuel_19: Nat, +inputs: List<&2, P.I64>, +input: P.I64) -> P.U64:
  match cond:
    case True{}:
      find_segment.while_exit_20(i, m, inputs, input)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      find_segment.while_19(_fuel_19, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), m), i, m, inputs, input)

@unsafe def find_segment.while_19(_fuel_19: Nat, _cond: Bool, +i: P.U64, +m: P.U64, +inputs: List<&2, P.I64>, +input: P.I64) -> P.U64:
  match _fuel_19 _cond:
    case 0n _:
      find_segment.while_exit_20(i, m, inputs, input)
    case 1n+_ False{}:
      find_segment.while_exit_20(i, m, inputs, input)
    case 1n+_fuel_19 True{}:
      find_segment.if_21(P.I64.is_ge(P.List.get_i64(inputs, P.U64.to_u32(i)), input), i, m, _fuel_19, inputs, input)

def find_segment(+input: P.I64, +inputs: List<&2, P.I64>, +m: P.U64) -> P.U64:
  +i = {P.U64{0, 1} : P.U64}
  find_segment.while_19(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), m), i, m, inputs, input)

def segment_kind.if_24(cond: Bool, +ease_kinds: List<&2, U32>, +seg: P.U64) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(ease_kinds, P.U64.to_u32(seg))
    case False{}:
      {0 : U32}

def segment_kind.if_23(cond: Bool, +ease_kinds: List<&2, U32>, +seg: P.U64, +n: P.U64) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(ease_kinds, {0 : U32})
    case False{}:
      segment_kind.if_24(P.U64.is_lt(seg, n), ease_kinds, seg)

def segment_kind.if_22(cond: Bool, +n: P.U64, +ease_kinds: List<&2, U32>, +seg: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      segment_kind.if_23(P.U64.is_eq(n, {P.U64{0, 1} : P.U64}), ease_kinds, seg, n)

def segment_kind(+ease_kinds: List<&2, U32>, +seg: P.U64) -> U32:
  +n = P.U64.from_u32(P.List.len_u32(U32, ease_kinds))
  segment_kind.if_22(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, ease_kinds, seg)

def interpolate_stops_eased.if_25(cond: Bool, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(P.I64, inputs))
    case False{}:
      P.U64.from_u32(P.List.len_u32(P.I64, outputs))

def interpolate_stops_eased.if_27(cond: Bool, +outputs: List<&2, P.I64>, +input: P.I64, +inputs: List<&2, P.I64>, +m: P.U64, +ease_kinds: List<&2, U32>, +ease_param: P.I64, +left_mode: U32, +right_mode: U32) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(outputs, {0 : U32})
    case False{}:
      +seg = find_segment(input, inputs, m)
      +kind = segment_kind(ease_kinds, seg)
      interpolate_q16_eased(input, P.List.get_i64(inputs, P.U64.to_u32(seg)), P.List.get_i64(inputs, P.U64.to_u32(P.U64.add(seg, {P.U64{0, 1} : P.U64}))), P.List.get_i64(outputs, P.U64.to_u32(seg)), P.List.get_i64(outputs, P.U64.to_u32(P.U64.add(seg, {P.U64{0, 1} : P.U64}))), kind, ease_param, left_mode, right_mode)

def interpolate_stops_eased.if_26(cond: Bool, +m: P.U64, +outputs: List<&2, P.I64>, +input: P.I64, +inputs: List<&2, P.I64>, +ease_kinds: List<&2, U32>, +ease_param: P.I64, +left_mode: U32, +right_mode: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      interpolate_stops_eased.if_27(P.U64.is_eq(m, {P.U64{0, 1} : P.U64}), outputs, input, inputs, m, ease_kinds, ease_param, left_mode, right_mode)

def interpolate_stops_eased(+input: P.I64, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>, +ease_kinds: List<&2, U32>, +ease_param: P.I64, +left_mode: U32, +right_mode: U32) -> P.I64:
  +m = interpolate_stops_eased.if_25(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, inputs)), P.U64.from_u32(P.List.len_u32(P.I64, outputs))), inputs, outputs)
  interpolate_stops_eased.if_26(P.U64.is_eq(m, {P.U64{0, 0} : P.U64}), m, outputs, input, inputs, ease_kinds, ease_param, left_mode, right_mode)
