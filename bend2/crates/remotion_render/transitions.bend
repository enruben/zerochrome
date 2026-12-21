import Base
import ../../rt/prim.bend as P
import ./color.bend as M_color
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed

type TransitionKind is Data:
  TransitionKind.Fade{}
  TransitionKind.SlideLeft{}
  TransitionKind.SlideRight{}
  TransitionKind.WipeLeft{}
  TransitionKind.WipeUp{}
  TransitionKind.IrisWipe{}

def copy_px.if_1(cond: Bool, +dst: List<&2, U32>, +d_idx: P.U64, +src: List<&2, U32>, +s_idx: P.U64) -> Unit:
  match cond:
    case True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(d_idx)), P.List.get_u32(src, P.U64.to_u32(s_idx)))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(d_idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(s_idx, {P.U64{0, 1} : P.U64}))))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(d_idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(s_idx, {P.U64{0, 2} : P.U64}))))
      Unit{}
    case False{}:
      Unit{}

def copy_px(+dst: List<&2, U32>, +d_idx: P.U64, +src: List<&2, U32>, +s_idx: P.U64) -> Unit:
  copy_px.if_1((P.U64.is_lt(P.U64.add(d_idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, dst))) && P.U64.is_lt(P.U64.add(s_idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src)))), dst, d_idx, src, s_idx)

def px_offset(+width: U32, +x: U32, +y: U32) -> P.U64:
  P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32(y), P.U64.from_u32(width)), P.U64.from_u32(x)), {P.U64{0, 3} : P.U64})

def composite_fade.while_exit_3(+i: P.U64, +total: P.U64, +idx: P.U64, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +alpha: U32) -> Unit:
  Unit{}

@unsafe def composite_fade.if_4(cond: Bool, +dst: List<&2, U32>, +idx: P.U64, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +alpha: U32, +i: P.U64, +total: P.U64, +_fuel_2: Nat) -> Unit:
  match cond:
    case True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(idx)), M_color.blend_u8(P.List.get_u32(frame_a, P.U64.to_u32(idx)), P.List.get_u32(frame_b, P.U64.to_u32(idx)), alpha))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_color.blend_u8(P.List.get_u32(frame_a, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(frame_b, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), alpha))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_color.blend_u8(P.List.get_u32(frame_a, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(frame_b, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), alpha))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      composite_fade.while_2(_fuel_2, P.U64.is_lt(i, total), i, total, idx, dst, frame_a, frame_b, alpha)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      composite_fade.while_2(_fuel_2, P.U64.is_lt(i, total), i, total, idx, dst, frame_a, frame_b, alpha)

@unsafe def composite_fade.while_2(_fuel_2: Nat, _cond: Bool, +i: P.U64, +total: P.U64, +idx: P.U64, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +alpha: U32) -> Unit:
  match _fuel_2 _cond:
    case 0n _:
      composite_fade.while_exit_3(i, total, idx, dst, frame_a, frame_b, alpha)
    case 1n+_ False{}:
      composite_fade.while_exit_3(i, total, idx, dst, frame_a, frame_b, alpha)
    case 1n+_fuel_2 True{}:
      composite_fade.if_4(((P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, dst))) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, frame_a)))) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, frame_b)))), dst, idx, frame_a, frame_b, alpha, i, total, _fuel_2)

def composite_fade(+dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32, +p: P.I64) -> Unit:
  +alpha = P.I64.to_u32(P.I64.div(P.I64.add(P.I64.mul(p, {P.I64{0, 255} : P.I64}), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64})), C_remotion_animate_fixed.SCALE()))
  +total = P.U64.mul(P.U64.from_u32(width), P.U64.from_u32(height))
  +i = {P.U64{0, 0} : P.U64}
  +idx = {P.U64{0, 0} : P.U64}
  composite_fade.while_2(U32.to_nat(65536), P.U64.is_lt(i, total), i, total, idx, dst, frame_a, frame_b, alpha)

def composite_slide_left.while_exit_6(+y: U32, +height: U32, +width: U32, +split: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +shift: U32, +frame_b: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def composite_slide_left.while_exit_8(+x: U32, +width: U32, +y: U32, +split: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +shift: U32, +frame_b: List<&2, U32>, +height: U32, +_fuel_5: Nat) -> Unit:
  +y = (y + {1 : U32} : U32)
  composite_slide_left.while_5(_fuel_5, U32.is_lt(y, height), y, height, width, split, dst, frame_a, shift, frame_b)

@unsafe def composite_slide_left.if_9(cond: Bool, +dst: List<&2, U32>, +d: P.U64, +frame_a: List<&2, U32>, +width: U32, +x: U32, +shift: U32, +y: U32, +_fuel_7: Nat, +split: U32, +frame_b: List<&2, U32>, +height: U32, +_fuel_5: Nat) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(dst, d, frame_a, px_offset(width, (x + shift : U32), y))
      +x = (x + {1 : U32} : U32)
      composite_slide_left.while_7(_fuel_7, U32.is_lt(x, width), x, width, y, split, dst, frame_a, shift, frame_b, height, _fuel_5)
    case False{}:
      _ = copy_px(dst, d, frame_b, px_offset(width, (x - split : U32), y))
      +x = (x + {1 : U32} : U32)
      composite_slide_left.while_7(_fuel_7, U32.is_lt(x, width), x, width, y, split, dst, frame_a, shift, frame_b, height, _fuel_5)

@unsafe def composite_slide_left.while_7(_fuel_7: Nat, _cond: Bool, +x: U32, +width: U32, +y: U32, +split: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +shift: U32, +frame_b: List<&2, U32>, +height: U32, +_fuel_5: Nat) -> Unit:
  match _fuel_7 _cond:
    case 0n _:
      composite_slide_left.while_exit_8(x, width, y, split, dst, frame_a, shift, frame_b, height, _fuel_5)
    case 1n+_ False{}:
      composite_slide_left.while_exit_8(x, width, y, split, dst, frame_a, shift, frame_b, height, _fuel_5)
    case 1n+_fuel_7 True{}:
      +d = px_offset(width, x, y)
      composite_slide_left.if_9(U32.is_lt(x, split), dst, d, frame_a, width, x, shift, y, _fuel_7, split, frame_b, height, _fuel_5)

@unsafe def composite_slide_left.while_5(_fuel_5: Nat, _cond: Bool, +y: U32, +height: U32, +width: U32, +split: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +shift: U32, +frame_b: List<&2, U32>) -> Unit:
  match _fuel_5 _cond:
    case 0n _:
      composite_slide_left.while_exit_6(y, height, width, split, dst, frame_a, shift, frame_b)
    case 1n+_ False{}:
      composite_slide_left.while_exit_6(y, height, width, split, dst, frame_a, shift, frame_b)
    case 1n+_fuel_5 True{}:
      +x = {0 : U32}
      composite_slide_left.while_7(U32.to_nat(65536), U32.is_lt(x, width), x, width, y, split, dst, frame_a, shift, frame_b, height, _fuel_5)

def composite_slide_left(+dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32, +p: P.I64) -> Unit:
  +shift = P.I64.to_u32(P.I64.div(P.I64.mul(P.I64.from_u32(width), p), C_remotion_animate_fixed.SCALE()))
  +split = (width - shift : U32)
  +y = {0 : U32}
  composite_slide_left.while_5(U32.to_nat(65536), U32.is_lt(y, height), y, height, width, split, dst, frame_a, shift, frame_b)

def composite_slide_right.while_exit_11(+y: U32, +height: U32, +width: U32, +shift: U32, +dst: List<&2, U32>, +frame_b: List<&2, U32>, +frame_a: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def composite_slide_right.while_exit_13(+x: U32, +width: U32, +y: U32, +shift: U32, +dst: List<&2, U32>, +frame_b: List<&2, U32>, +frame_a: List<&2, U32>, +height: U32, +_fuel_10: Nat) -> Unit:
  +y = (y + {1 : U32} : U32)
  composite_slide_right.while_10(_fuel_10, U32.is_lt(y, height), y, height, width, shift, dst, frame_b, frame_a)

@unsafe def composite_slide_right.if_14(cond: Bool, +dst: List<&2, U32>, +d: P.U64, +frame_b: List<&2, U32>, +width: U32, +shift: U32, +x: U32, +y: U32, +_fuel_12: Nat, +frame_a: List<&2, U32>, +height: U32, +_fuel_10: Nat) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(dst, d, frame_b, px_offset(width, ((width - shift : U32) + x : U32), y))
      +x = (x + {1 : U32} : U32)
      composite_slide_right.while_12(_fuel_12, U32.is_lt(x, width), x, width, y, shift, dst, frame_b, frame_a, height, _fuel_10)
    case False{}:
      _ = copy_px(dst, d, frame_a, px_offset(width, (x - shift : U32), y))
      +x = (x + {1 : U32} : U32)
      composite_slide_right.while_12(_fuel_12, U32.is_lt(x, width), x, width, y, shift, dst, frame_b, frame_a, height, _fuel_10)

@unsafe def composite_slide_right.while_12(_fuel_12: Nat, _cond: Bool, +x: U32, +width: U32, +y: U32, +shift: U32, +dst: List<&2, U32>, +frame_b: List<&2, U32>, +frame_a: List<&2, U32>, +height: U32, +_fuel_10: Nat) -> Unit:
  match _fuel_12 _cond:
    case 0n _:
      composite_slide_right.while_exit_13(x, width, y, shift, dst, frame_b, frame_a, height, _fuel_10)
    case 1n+_ False{}:
      composite_slide_right.while_exit_13(x, width, y, shift, dst, frame_b, frame_a, height, _fuel_10)
    case 1n+_fuel_12 True{}:
      +d = px_offset(width, x, y)
      composite_slide_right.if_14(U32.is_lt(x, shift), dst, d, frame_b, width, shift, x, y, _fuel_12, frame_a, height, _fuel_10)

@unsafe def composite_slide_right.while_10(_fuel_10: Nat, _cond: Bool, +y: U32, +height: U32, +width: U32, +shift: U32, +dst: List<&2, U32>, +frame_b: List<&2, U32>, +frame_a: List<&2, U32>) -> Unit:
  match _fuel_10 _cond:
    case 0n _:
      composite_slide_right.while_exit_11(y, height, width, shift, dst, frame_b, frame_a)
    case 1n+_ False{}:
      composite_slide_right.while_exit_11(y, height, width, shift, dst, frame_b, frame_a)
    case 1n+_fuel_10 True{}:
      +x = {0 : U32}
      composite_slide_right.while_12(U32.to_nat(65536), U32.is_lt(x, width), x, width, y, shift, dst, frame_b, frame_a, height, _fuel_10)

def composite_slide_right(+dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32, +p: P.I64) -> Unit:
  +shift = P.I64.to_u32(P.I64.div(P.I64.mul(P.I64.from_u32(width), p), C_remotion_animate_fixed.SCALE()))
  +y = {0 : U32}
  composite_slide_right.while_10(U32.to_nat(65536), U32.is_lt(y, height), y, height, width, shift, dst, frame_b, frame_a)

def composite_wipe_left.while_exit_16(+y: U32, +height: U32, +width: U32, +threshold: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def composite_wipe_left.while_exit_18(+x: U32, +width: U32, +y: U32, +threshold: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +height: U32, +_fuel_15: Nat) -> Unit:
  +y = (y + {1 : U32} : U32)
  composite_wipe_left.while_15(_fuel_15, U32.is_lt(y, height), y, height, width, threshold, dst, frame_a, frame_b)

@unsafe def composite_wipe_left.if_19(cond: Bool, +dst: List<&2, U32>, +idx: P.U64, +frame_a: List<&2, U32>, +x: U32, +width: U32, +_fuel_17: Nat, +y: U32, +threshold: U32, +frame_b: List<&2, U32>, +height: U32, +_fuel_15: Nat) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(dst, idx, frame_a, idx)
      +x = (x + {1 : U32} : U32)
      composite_wipe_left.while_17(_fuel_17, U32.is_lt(x, width), x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_15)
    case False{}:
      _ = copy_px(dst, idx, frame_b, idx)
      +x = (x + {1 : U32} : U32)
      composite_wipe_left.while_17(_fuel_17, U32.is_lt(x, width), x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_15)

@unsafe def composite_wipe_left.while_17(_fuel_17: Nat, _cond: Bool, +x: U32, +width: U32, +y: U32, +threshold: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +height: U32, +_fuel_15: Nat) -> Unit:
  match _fuel_17 _cond:
    case 0n _:
      composite_wipe_left.while_exit_18(x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_15)
    case 1n+_ False{}:
      composite_wipe_left.while_exit_18(x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_15)
    case 1n+_fuel_17 True{}:
      +idx = px_offset(width, x, y)
      composite_wipe_left.if_19(U32.is_lt(x, threshold), dst, idx, frame_a, x, width, _fuel_17, y, threshold, frame_b, height, _fuel_15)

@unsafe def composite_wipe_left.while_15(_fuel_15: Nat, _cond: Bool, +y: U32, +height: U32, +width: U32, +threshold: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>) -> Unit:
  match _fuel_15 _cond:
    case 0n _:
      composite_wipe_left.while_exit_16(y, height, width, threshold, dst, frame_a, frame_b)
    case 1n+_ False{}:
      composite_wipe_left.while_exit_16(y, height, width, threshold, dst, frame_a, frame_b)
    case 1n+_fuel_15 True{}:
      +x = {0 : U32}
      composite_wipe_left.while_17(U32.to_nat(65536), U32.is_lt(x, width), x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_15)

def composite_wipe_left(+dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32, +p: P.I64) -> Unit:
  +shift = P.I64.to_u32(P.I64.div(P.I64.mul(P.I64.from_u32(width), p), C_remotion_animate_fixed.SCALE()))
  +threshold = (width - shift : U32)
  +y = {0 : U32}
  composite_wipe_left.while_15(U32.to_nat(65536), U32.is_lt(y, height), y, height, width, threshold, dst, frame_a, frame_b)

def composite_wipe_up.while_exit_21(+y: U32, +height: U32, +width: U32, +threshold: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def composite_wipe_up.while_exit_23(+x: U32, +width: U32, +y: U32, +threshold: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +height: U32, +_fuel_20: Nat) -> Unit:
  +y = (y + {1 : U32} : U32)
  composite_wipe_up.while_20(_fuel_20, U32.is_lt(y, height), y, height, width, threshold, dst, frame_a, frame_b)

@unsafe def composite_wipe_up.if_24(cond: Bool, +dst: List<&2, U32>, +idx: P.U64, +frame_a: List<&2, U32>, +x: U32, +width: U32, +_fuel_22: Nat, +y: U32, +threshold: U32, +frame_b: List<&2, U32>, +height: U32, +_fuel_20: Nat) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(dst, idx, frame_a, idx)
      +x = (x + {1 : U32} : U32)
      composite_wipe_up.while_22(_fuel_22, U32.is_lt(x, width), x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_20)
    case False{}:
      _ = copy_px(dst, idx, frame_b, idx)
      +x = (x + {1 : U32} : U32)
      composite_wipe_up.while_22(_fuel_22, U32.is_lt(x, width), x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_20)

@unsafe def composite_wipe_up.while_22(_fuel_22: Nat, _cond: Bool, +x: U32, +width: U32, +y: U32, +threshold: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +height: U32, +_fuel_20: Nat) -> Unit:
  match _fuel_22 _cond:
    case 0n _:
      composite_wipe_up.while_exit_23(x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_20)
    case 1n+_ False{}:
      composite_wipe_up.while_exit_23(x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_20)
    case 1n+_fuel_22 True{}:
      +idx = px_offset(width, x, y)
      composite_wipe_up.if_24(U32.is_lt(y, threshold), dst, idx, frame_a, x, width, _fuel_22, y, threshold, frame_b, height, _fuel_20)

@unsafe def composite_wipe_up.while_20(_fuel_20: Nat, _cond: Bool, +y: U32, +height: U32, +width: U32, +threshold: U32, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>) -> Unit:
  match _fuel_20 _cond:
    case 0n _:
      composite_wipe_up.while_exit_21(y, height, width, threshold, dst, frame_a, frame_b)
    case 1n+_ False{}:
      composite_wipe_up.while_exit_21(y, height, width, threshold, dst, frame_a, frame_b)
    case 1n+_fuel_20 True{}:
      +x = {0 : U32}
      composite_wipe_up.while_22(U32.to_nat(65536), U32.is_lt(x, width), x, width, y, threshold, dst, frame_a, frame_b, height, _fuel_20)

def composite_wipe_up(+dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32, +p: P.I64) -> Unit:
  +shift = P.I64.to_u32(P.I64.div(P.I64.mul(P.I64.from_u32(height), p), C_remotion_animate_fixed.SCALE()))
  +threshold = (height - shift : U32)
  +y = {0 : U32}
  composite_wipe_up.while_20(U32.to_nat(65536), U32.is_lt(y, height), y, height, width, threshold, dst, frame_a, frame_b)

def composite_iris_wipe.while_exit_26(+y: U32, +height: U32, +cy: P.I64, +width: U32, +cx: P.I64, +r2: P.I64, +dst: List<&2, U32>, +frame_b: List<&2, U32>, +frame_a: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def composite_iris_wipe.while_exit_28(+x: U32, +width: U32, +cx: P.I64, +y: U32, +dy2: P.I64, +r2: P.I64, +dst: List<&2, U32>, +frame_b: List<&2, U32>, +frame_a: List<&2, U32>, +height: U32, +_fuel_25: Nat, +cy: P.I64) -> Unit:
  +y = (y + {1 : U32} : U32)
  composite_iris_wipe.while_25(_fuel_25, U32.is_lt(y, height), y, height, cy, width, cx, r2, dst, frame_b, frame_a)

@unsafe def composite_iris_wipe.if_29(cond: Bool, +dst: List<&2, U32>, +idx: P.U64, +frame_b: List<&2, U32>, +x: U32, +width: U32, +_fuel_27: Nat, +cx: P.I64, +y: U32, +dy2: P.I64, +r2: P.I64, +frame_a: List<&2, U32>, +height: U32, +_fuel_25: Nat, +cy: P.I64) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(dst, idx, frame_b, idx)
      +x = (x + {1 : U32} : U32)
      composite_iris_wipe.while_27(_fuel_27, U32.is_lt(x, width), x, width, cx, y, dy2, r2, dst, frame_b, frame_a, height, _fuel_25, cy)
    case False{}:
      _ = copy_px(dst, idx, frame_a, idx)
      +x = (x + {1 : U32} : U32)
      composite_iris_wipe.while_27(_fuel_27, U32.is_lt(x, width), x, width, cx, y, dy2, r2, dst, frame_b, frame_a, height, _fuel_25, cy)

@unsafe def composite_iris_wipe.while_27(_fuel_27: Nat, _cond: Bool, +x: U32, +width: U32, +cx: P.I64, +y: U32, +dy2: P.I64, +r2: P.I64, +dst: List<&2, U32>, +frame_b: List<&2, U32>, +frame_a: List<&2, U32>, +height: U32, +_fuel_25: Nat, +cy: P.I64) -> Unit:
  match _fuel_27 _cond:
    case 0n _:
      composite_iris_wipe.while_exit_28(x, width, cx, y, dy2, r2, dst, frame_b, frame_a, height, _fuel_25, cy)
    case 1n+_ False{}:
      composite_iris_wipe.while_exit_28(x, width, cx, y, dy2, r2, dst, frame_b, frame_a, height, _fuel_25, cy)
    case 1n+_fuel_27 True{}:
      +dx = P.I64.sub(P.I64.from_u32(x), cx)
      +idx = px_offset(width, x, y)
      composite_iris_wipe.if_29(P.I64.is_lt(P.I64.add(P.I64.mul(dx, dx), dy2), r2), dst, idx, frame_b, x, width, _fuel_27, cx, y, dy2, r2, frame_a, height, _fuel_25, cy)

@unsafe def composite_iris_wipe.while_25(_fuel_25: Nat, _cond: Bool, +y: U32, +height: U32, +cy: P.I64, +width: U32, +cx: P.I64, +r2: P.I64, +dst: List<&2, U32>, +frame_b: List<&2, U32>, +frame_a: List<&2, U32>) -> Unit:
  match _fuel_25 _cond:
    case 0n _:
      composite_iris_wipe.while_exit_26(y, height, cy, width, cx, r2, dst, frame_b, frame_a)
    case 1n+_ False{}:
      composite_iris_wipe.while_exit_26(y, height, cy, width, cx, r2, dst, frame_b, frame_a)
    case 1n+_fuel_25 True{}:
      +dy = P.I64.sub(P.I64.from_u32(y), cy)
      +dy2 = P.I64.mul(dy, dy)
      +x = {0 : U32}
      composite_iris_wipe.while_27(U32.to_nat(65536), U32.is_lt(x, width), x, width, cx, y, dy2, r2, dst, frame_b, frame_a, height, _fuel_25, cy)

def composite_iris_wipe(+dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32, +p: P.I64) -> Unit:
  +cx = P.I64.from_u32((width / {2 : U32} : U32))
  +cy = P.I64.from_u32((height / {2 : U32} : U32))
  +max_r2 = P.I64.add(P.I64.add(P.I64.mul(P.I64.add(cx, {P.I64{0, 1} : P.I64}), P.I64.add(cx, {P.I64{0, 1} : P.I64})), P.I64.mul(P.I64.add(cy, {P.I64{0, 1} : P.I64}), P.I64.add(cy, {P.I64{0, 1} : P.I64}))), {P.I64{0, 2} : P.I64})
  +p2 = C_remotion_animate_fixed.mul_q16(p, p)
  +r2 = P.I64.div(P.I64.mul(max_r2, p2), C_remotion_animate_fixed.SCALE())
  +y = {0 : U32}
  composite_iris_wipe.while_25(U32.to_nat(65536), U32.is_lt(y, height), y, height, cy, width, cx, r2, dst, frame_b, frame_a)

def composite_transition.match_31(+scrut: TransitionKind, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32, +p: P.I64) -> Unit:
  match scrut:
    case TransitionKind.Fade{}:
      composite_fade(dst, frame_a, frame_b, width, height, p)
    case TransitionKind.SlideLeft{}:
      composite_slide_left(dst, frame_a, frame_b, width, height, p)
    case TransitionKind.SlideRight{}:
      composite_slide_right(dst, frame_a, frame_b, width, height, p)
    case TransitionKind.WipeLeft{}:
      composite_wipe_left(dst, frame_a, frame_b, width, height, p)
    case TransitionKind.WipeUp{}:
      composite_wipe_up(dst, frame_a, frame_b, width, height, p)
    case TransitionKind.IrisWipe{}:
      composite_iris_wipe(dst, frame_a, frame_b, width, height, p)

def composite_transition.if_30(cond: Bool, +progress_q16: P.I64, +kind: TransitionKind, +dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +p = C_remotion_animate_fixed.clamp_i64(progress_q16, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      composite_transition.match_31(kind, dst, frame_a, frame_b, width, height, p)

def composite_transition(+dst: List<&2, U32>, +frame_a: List<&2, U32>, +frame_b: List<&2, U32>, +width: U32, +height: U32, +progress_q16: P.I64, +kind: TransitionKind) -> Unit:
  composite_transition.if_30((U32.is_eq(width, {0 : U32}) || U32.is_eq(height, {0 : U32})), progress_q16, kind, dst, frame_a, frame_b, width, height)
