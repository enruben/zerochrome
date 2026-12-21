import Base
import ../../rt/prim.bend as P
import ./fixed.bend as M_fixed

type ExtrapolateMode is Data:
  ExtrapolateMode.Clamp{}
  ExtrapolateMode.Extend{}
  ExtrapolateMode.Identity{}

def interpolate.match_5(+scrut: ExtrapolateMode, +out_max: P.I64, +input: P.I64, +in_max: P.I64, +in_min: P.I64, +out_min: P.I64) -> P.I64:
  match scrut:
    case ExtrapolateMode.Clamp{}:
      out_max
    case ExtrapolateMode.Identity{}:
      input
    case ExtrapolateMode.Extend{}:
      +span_in = P.I64.sub(in_max, in_min)
      +span_out = P.I64.sub(out_max, out_min)
      P.I64.add(out_min, P.I64.div(P.I64.mul(P.I64.sub(input, in_min), span_out), span_in))

def interpolate.if_4(cond: Bool, +right: ExtrapolateMode, +out_max: P.I64, +input: P.I64, +in_max: P.I64, +in_min: P.I64, +out_min: P.I64) -> P.I64:
  match cond:
    case True{}:
      interpolate.match_5(right, out_max, input, in_max, in_min, out_min)
    case False{}:
      +span_in = P.I64.sub(in_max, in_min)
      +span_out = P.I64.sub(out_max, out_min)
      P.I64.add(out_min, P.I64.div(P.I64.mul(P.I64.sub(input, in_min), span_out), span_in))

def interpolate.match_3(+scrut: ExtrapolateMode, +out_min: P.I64, +input: P.I64, +in_max: P.I64, +right: ExtrapolateMode, +out_max: P.I64, +in_min: P.I64) -> P.I64:
  match scrut:
    case ExtrapolateMode.Clamp{}:
      out_min
    case ExtrapolateMode.Identity{}:
      input
    case ExtrapolateMode.Extend{}:
      interpolate.if_4(P.I64.is_gt(input, in_max), right, out_max, input, in_max, in_min, out_min)

def interpolate.match_7(+scrut: ExtrapolateMode, +out_max: P.I64, +input: P.I64, +in_max: P.I64, +in_min: P.I64, +out_min: P.I64) -> P.I64:
  match scrut:
    case ExtrapolateMode.Clamp{}:
      out_max
    case ExtrapolateMode.Identity{}:
      input
    case ExtrapolateMode.Extend{}:
      +span_in = P.I64.sub(in_max, in_min)
      +span_out = P.I64.sub(out_max, out_min)
      P.I64.add(out_min, P.I64.div(P.I64.mul(P.I64.sub(input, in_min), span_out), span_in))

def interpolate.if_6(cond: Bool, +right: ExtrapolateMode, +out_max: P.I64, +input: P.I64, +in_max: P.I64, +in_min: P.I64, +out_min: P.I64) -> P.I64:
  match cond:
    case True{}:
      interpolate.match_7(right, out_max, input, in_max, in_min, out_min)
    case False{}:
      +span_in = P.I64.sub(in_max, in_min)
      +span_out = P.I64.sub(out_max, out_min)
      P.I64.add(out_min, P.I64.div(P.I64.mul(P.I64.sub(input, in_min), span_out), span_in))

def interpolate.if_2(cond: Bool, +left: ExtrapolateMode, +out_min: P.I64, +input: P.I64, +in_max: P.I64, +right: ExtrapolateMode, +out_max: P.I64, +in_min: P.I64) -> P.I64:
  match cond:
    case True{}:
      interpolate.match_3(left, out_min, input, in_max, right, out_max, in_min)
    case False{}:
      interpolate.if_6(P.I64.is_gt(input, in_max), right, out_max, input, in_max, in_min, out_min)

def interpolate.if_1(cond: Bool, +out_min: P.I64, +input: P.I64, +in_min: P.I64, +left: ExtrapolateMode, +in_max: P.I64, +right: ExtrapolateMode, +out_max: P.I64) -> P.I64:
  match cond:
    case True{}:
      out_min
    case False{}:
      interpolate.if_2(P.I64.is_lt(input, in_min), left, out_min, input, in_max, right, out_max, in_min)

def interpolate(+input: P.I64, +in_min: P.I64, +in_max: P.I64, +out_min: P.I64, +out_max: P.I64, +left: ExtrapolateMode, +right: ExtrapolateMode) -> P.I64:
  interpolate.if_1(P.I64.is_eq(in_min, in_max), out_min, input, in_min, left, in_max, right, out_max)

def interpolate_clamped(+input: P.I64, +in_min: P.I64, +in_max: P.I64, +out_min: P.I64, +out_max: P.I64) -> P.I64:
  interpolate(input, in_min, in_max, out_min, out_max, ExtrapolateMode.Clamp{}, ExtrapolateMode.Clamp{})

def extrapolate_single.match_9(+scrut: ExtrapolateMode, +input: P.I64, +val: P.I64) -> P.I64:
  match scrut:
    case ExtrapolateMode.Identity{}:
      input
    case ExtrapolateMode.Clamp{}:
      val
    case ExtrapolateMode.Extend{}:
      val

def extrapolate_single.match_11(+scrut: ExtrapolateMode, +input: P.I64, +val: P.I64) -> P.I64:
  match scrut:
    case ExtrapolateMode.Identity{}:
      input
    case ExtrapolateMode.Clamp{}:
      val
    case ExtrapolateMode.Extend{}:
      val

def extrapolate_single.if_10(cond: Bool, +right: ExtrapolateMode, +input: P.I64, +val: P.I64) -> P.I64:
  match cond:
    case True{}:
      extrapolate_single.match_11(right, input, val)
    case False{}:
      val

def extrapolate_single.if_8(cond: Bool, +left: ExtrapolateMode, +input: P.I64, +val: P.I64, +key: P.I64, +right: ExtrapolateMode) -> P.I64:
  match cond:
    case True{}:
      extrapolate_single.match_9(left, input, val)
    case False{}:
      extrapolate_single.if_10(P.I64.is_gt(input, key), right, input, val)

def extrapolate_single(+input: P.I64, +key: P.I64, +val: P.I64, +left: ExtrapolateMode, +right: ExtrapolateMode) -> P.I64:
  extrapolate_single.if_8(P.I64.is_lt(input, key), left, input, val, key, right)

def interpolate_keyframes.if_12(cond: Bool, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(P.I64, inputs))
    case False{}:
      P.U64.from_u32(P.List.len_u32(P.I64, outputs))

def interpolate_keyframes.while_exit_18(+i: P.U64, +n: P.U64, +input: P.I64, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>, +left: ExtrapolateMode, +right: ExtrapolateMode) -> P.I64:
  P.List.get_i64(outputs, P.U64.to_u32(P.U64.sub(n, {P.U64{0, 1} : P.U64})))

@unsafe def interpolate_keyframes.if_19(cond: Bool, +input: P.I64, +inputs: List<&2, P.I64>, +i: P.U64, +outputs: List<&2, P.I64>, +left: ExtrapolateMode, +right: ExtrapolateMode, +n: P.U64, +_fuel_17: Nat) -> P.I64:
  match cond:
    case True{}:
      interpolate(input, P.List.get_i64(inputs, P.U64.to_u32(i)), P.List.get_i64(inputs, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), P.List.get_i64(outputs, P.U64.to_u32(i)), P.List.get_i64(outputs, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), left, right)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      interpolate_keyframes.while_17(_fuel_17, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), n), i, n, input, inputs, outputs, left, right)

@unsafe def interpolate_keyframes.while_17(_fuel_17: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +input: P.I64, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>, +left: ExtrapolateMode, +right: ExtrapolateMode) -> P.I64:
  match _fuel_17 _cond:
    case 0n _:
      interpolate_keyframes.while_exit_18(i, n, input, inputs, outputs, left, right)
    case 1n+_ False{}:
      interpolate_keyframes.while_exit_18(i, n, input, inputs, outputs, left, right)
    case 1n+_fuel_17 True{}:
      interpolate_keyframes.if_19(P.I64.is_le(input, P.List.get_i64(inputs, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64})))), input, inputs, i, outputs, left, right, n, _fuel_17)

def interpolate_keyframes.if_16(cond: Bool, +input: P.I64, +inputs: List<&2, P.I64>, +n: P.U64, +outputs: List<&2, P.I64>, +left: ExtrapolateMode, +right: ExtrapolateMode) -> P.I64:
  match cond:
    case True{}:
      interpolate(input, P.List.get_i64(inputs, P.U64.to_u32(P.U64.sub(n, {P.U64{0, 2} : P.U64}))), P.List.get_i64(inputs, P.U64.to_u32(P.U64.sub(n, {P.U64{0, 1} : P.U64}))), P.List.get_i64(outputs, P.U64.to_u32(P.U64.sub(n, {P.U64{0, 2} : P.U64}))), P.List.get_i64(outputs, P.U64.to_u32(P.U64.sub(n, {P.U64{0, 1} : P.U64}))), left, right)
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      interpolate_keyframes.while_17(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), n), i, n, input, inputs, outputs, left, right)

def interpolate_keyframes.if_15(cond: Bool, +input: P.I64, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>, +left: ExtrapolateMode, +right: ExtrapolateMode, +n: P.U64) -> P.I64:
  match cond:
    case True{}:
      interpolate(input, P.List.get_i64(inputs, {0 : U32}), P.List.get_i64(inputs, {1 : U32}), P.List.get_i64(outputs, {0 : U32}), P.List.get_i64(outputs, {1 : U32}), left, right)
    case False{}:
      interpolate_keyframes.if_16(P.I64.is_ge(input, P.List.get_i64(inputs, P.U64.to_u32(P.U64.sub(n, {P.U64{0, 1} : P.U64})))), input, inputs, n, outputs, left, right)

def interpolate_keyframes.if_14(cond: Bool, +input: P.I64, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>, +left: ExtrapolateMode, +right: ExtrapolateMode, +n: P.U64) -> P.I64:
  match cond:
    case True{}:
      extrapolate_single(input, P.List.get_i64(inputs, {0 : U32}), P.List.get_i64(outputs, {0 : U32}), left, right)
    case False{}:
      interpolate_keyframes.if_15(P.I64.is_le(input, P.List.get_i64(inputs, {0 : U32})), input, inputs, outputs, left, right, n)

def interpolate_keyframes.if_13(cond: Bool, +n: P.U64, +input: P.I64, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>, +left: ExtrapolateMode, +right: ExtrapolateMode) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      interpolate_keyframes.if_14(P.U64.is_eq(n, {P.U64{0, 1} : P.U64}), input, inputs, outputs, left, right, n)

def interpolate_keyframes(+input: P.I64, +inputs: List<&2, P.I64>, +outputs: List<&2, P.I64>, +left: ExtrapolateMode, +right: ExtrapolateMode) -> P.I64:
  +n = interpolate_keyframes.if_12(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, inputs)), P.U64.from_u32(P.List.len_u32(P.I64, outputs))), inputs, outputs)
  interpolate_keyframes.if_13(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, input, inputs, outputs, left, right)

def interpolate_channel(+a: U32, +b: U32, +t_q16: P.I64) -> U32:
  +t = M_fixed.clamp_i64(t_q16, {P.I64{0, 0} : P.I64}, M_fixed.SCALE())
  +a_i = P.I64.from_u32(a)
  +b_i = P.I64.from_u32(b)
  +val = P.I64.div(P.I64.add(P.I64.mul(a_i, P.I64.sub(M_fixed.SCALE(), t)), P.I64.mul(b_i, t)), M_fixed.SCALE())
  +clamped = M_fixed.clamp_i64(val, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})
  P.I64.to_u32(clamped)

def interpolate_rgba(+r1: U32, +g1: U32, +b1: U32, +a1: U32, +r2: U32, +g2: U32, +b2: U32, +a2: U32, +t_q16: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  +r = interpolate_channel(r1, r2, t_q16)
  +g = interpolate_channel(g1, g2, t_q16)
  +b = interpolate_channel(b1, b2, t_q16)
  +a = interpolate_channel(a1, a2, t_q16)
  P.Tup4{r, g, b, a}
