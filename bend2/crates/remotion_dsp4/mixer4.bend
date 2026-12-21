import Base
import ../../rt/prim.bend as P
import ./fft4.bend as M_fft4
import ./rates4.bend as M_rates4
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed

def Q824_ONE() -> P.I64:
  {P.I64{0, 16777216} : P.I64}

def Q824_FULL_SCALE() -> P.I64:
  P.I64.mul({P.I64{0, 32767} : P.I64}, {P.I64{0, 256} : P.I64})

def SINC8_Q15() -> List<&2, P.I32>:
  {Con{P.I32.from_u32(0), Con{P.I32.from_u32(0), Con{P.I32.from_u32(0), Con{P.I32.from_u32(32768), Con{P.I32.from_u32(0), Con{P.I32.from_u32(0), Con{P.I32.from_u32(0), Con{P.I32.from_u32(0), Con{P.I32.neg(P.I32.from_u32(185)), Con{P.I32.from_u32(608), Con{P.I32.neg(P.I32.from_u32(1700)), Con{P.I32.from_u32(32541), Con{P.I32.from_u32(1979), Con{P.I32.neg(P.I32.from_u32(689)), Con{P.I32.from_u32(222), Con{P.I32.neg(P.I32.from_u32(8)), Con{P.I32.neg(P.I32.from_u32(330)), Con{P.I32.from_u32(1120), Con{P.I32.neg(P.I32.from_u32(3103)), Con{P.I32.from_u32(31868), Con{P.I32.from_u32(4209), Con{P.I32.neg(P.I32.from_u32(1438)), Con{P.I32.from_u32(475), Con{P.I32.neg(P.I32.from_u32(33)), Con{P.I32.neg(P.I32.from_u32(432)), Con{P.I32.from_u32(1524), Con{P.I32.neg(P.I32.from_u32(4199)), Con{P.I32.from_u32(30768), Con{P.I32.from_u32(6652), Con{P.I32.neg(P.I32.from_u32(2220)), Con{P.I32.from_u32(749), Con{P.I32.neg(P.I32.from_u32(74)), Con{P.I32.neg(P.I32.from_u32(493)), Con{P.I32.from_u32(1817), Con{P.I32.neg(P.I32.from_u32(4991)), Con{P.I32.from_u32(29275), Con{P.I32.from_u32(9263), Con{P.I32.neg(P.I32.from_u32(3004)), Con{P.I32.from_u32(1031), Con{P.I32.neg(P.I32.from_u32(130)), Con{P.I32.neg(P.I32.from_u32(516)), Con{P.I32.from_u32(2000), Con{P.I32.neg(P.I32.from_u32(5488)), Con{P.I32.from_u32(27425), Con{P.I32.from_u32(11990), Con{P.I32.neg(P.I32.from_u32(3755)), Con{P.I32.from_u32(1309), Con{P.I32.neg(P.I32.from_u32(197)), Con{P.I32.neg(P.I32.from_u32(507)), Con{P.I32.from_u32(2077), Con{P.I32.neg(P.I32.from_u32(5711)), Con{P.I32.from_u32(25274), Con{P.I32.from_u32(14775), Con{P.I32.neg(P.I32.from_u32(4437)), Con{P.I32.from_u32(1567), Con{P.I32.neg(P.I32.from_u32(270)), Con{P.I32.neg(P.I32.from_u32(470)), Con{P.I32.from_u32(2059), Con{P.I32.neg(P.I32.from_u32(5685)), Con{P.I32.from_u32(22871), Con{P.I32.from_u32(17560), Con{P.I32.neg(P.I32.from_u32(5011)), Con{P.I32.from_u32(1789), Con{P.I32.neg(P.I32.from_u32(345)), Con{P.I32.neg(P.I32.from_u32(414)), Con{P.I32.from_u32(1958), Con{P.I32.neg(P.I32.from_u32(5440)), Con{P.I32.from_u32(20281), Con{P.I32.from_u32(20279), Con{P.I32.neg(P.I32.from_u32(5440)), Con{P.I32.from_u32(1958), Con{P.I32.neg(P.I32.from_u32(414)), Con{P.I32.neg(P.I32.from_u32(345)), Con{P.I32.from_u32(1789), Con{P.I32.neg(P.I32.from_u32(5011)), Con{P.I32.from_u32(17559), Con{P.I32.from_u32(22872), Con{P.I32.neg(P.I32.from_u32(5685)), Con{P.I32.from_u32(2059), Con{P.I32.neg(P.I32.from_u32(470)), Con{P.I32.neg(P.I32.from_u32(270)), Con{P.I32.from_u32(1567), Con{P.I32.neg(P.I32.from_u32(4437)), Con{P.I32.from_u32(14775), Con{P.I32.from_u32(25274), Con{P.I32.neg(P.I32.from_u32(5711)), Con{P.I32.from_u32(2077), Con{P.I32.neg(P.I32.from_u32(507)), Con{P.I32.neg(P.I32.from_u32(197)), Con{P.I32.from_u32(1309), Con{P.I32.neg(P.I32.from_u32(3755)), Con{P.I32.from_u32(11988), Con{P.I32.from_u32(27427), Con{P.I32.neg(P.I32.from_u32(5488)), Con{P.I32.from_u32(2000), Con{P.I32.neg(P.I32.from_u32(516)), Con{P.I32.neg(P.I32.from_u32(130)), Con{P.I32.from_u32(1031), Con{P.I32.neg(P.I32.from_u32(3004)), Con{P.I32.from_u32(9263), Con{P.I32.from_u32(29275), Con{P.I32.neg(P.I32.from_u32(4991)), Con{P.I32.from_u32(1817), Con{P.I32.neg(P.I32.from_u32(493)), Con{P.I32.neg(P.I32.from_u32(74)), Con{P.I32.from_u32(749), Con{P.I32.neg(P.I32.from_u32(2220)), Con{P.I32.from_u32(6651), Con{P.I32.from_u32(30769), Con{P.I32.neg(P.I32.from_u32(4199)), Con{P.I32.from_u32(1524), Con{P.I32.neg(P.I32.from_u32(432)), Con{P.I32.neg(P.I32.from_u32(33)), Con{P.I32.from_u32(475), Con{P.I32.neg(P.I32.from_u32(1438)), Con{P.I32.from_u32(4209), Con{P.I32.from_u32(31868), Con{P.I32.neg(P.I32.from_u32(3103)), Con{P.I32.from_u32(1120), Con{P.I32.neg(P.I32.from_u32(330)), Con{P.I32.neg(P.I32.from_u32(8)), Con{P.I32.from_u32(222), Con{P.I32.neg(P.I32.from_u32(689)), Con{P.I32.from_u32(1979), Con{P.I32.from_u32(32541), Con{P.I32.neg(P.I32.from_u32(1700)), Con{P.I32.from_u32(608), Con{P.I32.neg(P.I32.from_u32(185)), {Nil{} : List<&2, P.I32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, P.I32>}

def clamp_i16_val.if_2(cond: Bool, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(32768))
    case False{}:
      P.I64.to_i32(v)

def clamp_i16_val.if_1(cond: Bool, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(32767)
    case False{}:
      clamp_i16_val.if_2(P.I64.is_lt(v, {P.I64{4294967295, 4294934528} : P.I64}), v)

def clamp_i16_val(+v: P.I64) -> P.I32:
  clamp_i16_val.if_1(P.I64.is_gt(v, {P.I64{0, 32767} : P.I64}), v)

def q824_to_i16_sat(+q: P.I64) -> P.I32:
  +v = P.I64.div(q, {P.I64{0, 256} : P.I64})
  +c = C_remotion_animate_fixed.clamp_i64(v, {P.I64{4294967295, 4294934528} : P.I64}, {P.I64{0, 32767} : P.I64})
  P.I64.to_i32(c)

def pan_gains_q16(+pan_q16: P.I64) -> P.Tup2<P.I64, P.I64>:
  +p = C_remotion_animate_fixed.clamp_i64(pan_q16, {P.I64{4294967295, 4294901760} : P.I64}, {P.I64{0, 65536} : P.I64})
  +lv = P.U64.mul(P.I64.to_u64(P.I64.sub({P.I64{0, 65536} : P.I64}, p)), {P.U64{0, 32768} : P.U64})
  +rv = P.U64.mul(P.I64.to_u64(P.I64.add({P.I64{0, 65536} : P.I64}, p)), {P.U64{0, 32768} : P.U64})
  P.Tup2{P.I64.from_u64(M_fft4.isqrt_u64(lv)), P.I64.from_u64(M_fft4.isqrt_u64(rv))}

def volume_at_frame_q16.if_5(cond: Bool, +volume_curve: List<&2, P.I64>, +n: P.U64, +frame_pos_q16: P.I64, +idx: P.U64) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.clamp_i64(P.List.get_i64(volume_curve, P.U64.to_u32(P.U64.sub(n, {P.U64{0, 1} : P.U64}))), {P.I64{0, 0} : P.I64}, {P.I64{0, 262144} : P.I64})
    case False{}:
      +frac = P.I64.and(frame_pos_q16, {P.I64{0, 65535} : P.I64})
      +a = P.List.get_i64(volume_curve, P.U64.to_u32(idx))
      +b = P.List.get_i64(volume_curve, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64})))
      C_remotion_animate_fixed.clamp_i64(P.I64.add(a, P.I64.div(P.I64.mul(P.I64.sub(b, a), frac), {P.I64{0, 65536} : P.I64})), {P.I64{0, 0} : P.I64}, {P.I64{0, 262144} : P.I64})

def volume_at_frame_q16.if_4(cond: Bool, +volume_curve: List<&2, P.I64>, +frame_pos_q16: P.I64, +n: P.U64) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.clamp_i64(P.List.get_i64(volume_curve, {0 : U32}), {P.I64{0, 0} : P.I64}, {P.I64{0, 262144} : P.I64})
    case False{}:
      +idx = P.I64.to_u64(P.I64.sar(frame_pos_q16, {16 : U32}))
      volume_at_frame_q16.if_5(P.U64.is_ge(idx, P.U64.sub(n, {P.U64{0, 1} : P.U64})), volume_curve, n, frame_pos_q16, idx)

def volume_at_frame_q16.if_3(cond: Bool, +frame_pos_q16: P.I64, +volume_curve: List<&2, P.I64>, +n: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 65536} : P.I64}
    case False{}:
      volume_at_frame_q16.if_4(P.I64.is_le(frame_pos_q16, {P.I64{0, 0} : P.I64}), volume_curve, frame_pos_q16, n)

def volume_at_frame_q16(+volume_curve: List<&2, P.I64>, +frame_pos_q16: P.I64) -> P.I64:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, volume_curve))
  volume_at_frame_q16.if_3(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), frame_pos_q16, volume_curve, n)

def interp_sample.if_12(cond: Bool, +pcm: List<&2, P.I32>, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, {0 : U32}))
    case False{}:
      a

def interp_sample.if_11(cond: Bool, +pcm: List<&2, P.I32>, +idx: P.U64, +loop_audio: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))))
    case False{}:
      interp_sample.if_12(loop_audio, pcm, a)

def interp_sample.if_10(cond: Bool, +s: P.I64, +pcm: List<&2, P.I32>, +idx: P.U64, +n: P.U64, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +frac = P.I64.and(s, {P.I64{0, 65535} : P.I64})
      +a = P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(idx)))
      +next = interp_sample.if_11(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), n), pcm, idx, loop_audio, a)
      P.I64.add(P.I64.mul(a, {P.I64{0, 65536} : P.I64}), P.I64.mul(P.I64.sub(next, a), frac))

def interp_sample.if_15(cond: Bool, +pcm: List<&2, P.I32>, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, {0 : U32}))
    case False{}:
      a

def interp_sample.if_14(cond: Bool, +pcm: List<&2, P.I32>, +idx: P.U64, +loop_audio: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))))
    case False{}:
      interp_sample.if_15(loop_audio, pcm, a)

def interp_sample.if_13(cond: Bool, +s: P.I64, +pcm: List<&2, P.I32>, +idx: P.U64, +n: P.U64, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +frac = P.I64.and(s, {P.I64{0, 65535} : P.I64})
      +a = P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(idx)))
      +next = interp_sample.if_14(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), n), pcm, idx, loop_audio, a)
      P.I64.add(P.I64.mul(a, {P.I64{0, 65536} : P.I64}), P.I64.mul(P.I64.sub(next, a), frac))

def interp_sample.if_9(cond: Bool, +s: P.I64, +period: P.I64, +n: P.U64, +pcm: List<&2, P.I32>, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      +s = P.I64.add(s, period)
      +idx = P.I64.to_u64(P.I64.sar(s, {16 : U32}))
      interp_sample.if_10(P.U64.is_ge(idx, n), s, pcm, idx, n, loop_audio)
    case False{}:
      +idx = P.I64.to_u64(P.I64.sar(s, {16 : U32}))
      interp_sample.if_13(P.U64.is_ge(idx, n), s, pcm, idx, n, loop_audio)

def interp_sample.if_19(cond: Bool, +pcm: List<&2, P.I32>, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, {0 : U32}))
    case False{}:
      a

def interp_sample.if_18(cond: Bool, +pcm: List<&2, P.I32>, +idx: P.U64, +loop_audio: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))))
    case False{}:
      interp_sample.if_19(loop_audio, pcm, a)

def interp_sample.if_17(cond: Bool, +s: P.I64, +pcm: List<&2, P.I32>, +idx: P.U64, +n: P.U64, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +frac = P.I64.and(s, {P.I64{0, 65535} : P.I64})
      +a = P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(idx)))
      +next = interp_sample.if_18(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), n), pcm, idx, loop_audio, a)
      P.I64.add(P.I64.mul(a, {P.I64{0, 65536} : P.I64}), P.I64.mul(P.I64.sub(next, a), frac))

def interp_sample.if_22(cond: Bool, +pcm: List<&2, P.I32>, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, {0 : U32}))
    case False{}:
      a

def interp_sample.if_21(cond: Bool, +pcm: List<&2, P.I32>, +idx: P.U64, +loop_audio: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))))
    case False{}:
      interp_sample.if_22(loop_audio, pcm, a)

def interp_sample.if_20(cond: Bool, +s: P.I64, +pcm: List<&2, P.I32>, +idx: P.U64, +n: P.U64, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +frac = P.I64.and(s, {P.I64{0, 65535} : P.I64})
      +a = P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(idx)))
      +next = interp_sample.if_21(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), n), pcm, idx, loop_audio, a)
      P.I64.add(P.I64.mul(a, {P.I64{0, 65536} : P.I64}), P.I64.mul(P.I64.sub(next, a), frac))

def interp_sample.if_16(cond: Bool, +s: P.I64, +period: P.I64, +n: P.U64, +pcm: List<&2, P.I32>, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      +s = P.I64.add(s, period)
      +idx = P.I64.to_u64(P.I64.sar(s, {16 : U32}))
      interp_sample.if_17(P.U64.is_ge(idx, n), s, pcm, idx, n, loop_audio)
    case False{}:
      +idx = P.I64.to_u64(P.I64.sar(s, {16 : U32}))
      interp_sample.if_20(P.U64.is_ge(idx, n), s, pcm, idx, n, loop_audio)

def interp_sample.if_8(cond: Bool, +s: P.I64, +period: P.I64, +n: P.U64, +pcm: List<&2, P.I32>, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      +s = P.I64.mod(s, period)
      interp_sample.if_9(P.I64.is_lt(s, {P.I64{0, 0} : P.I64}), s, period, n, pcm, loop_audio)
    case False{}:
      interp_sample.if_16(P.I64.is_lt(s, {P.I64{0, 0} : P.I64}), s, period, n, pcm, loop_audio)

def interp_sample.if_26(cond: Bool, +pcm: List<&2, P.I32>, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, {0 : U32}))
    case False{}:
      a

def interp_sample.if_25(cond: Bool, +pcm: List<&2, P.I32>, +idx: P.U64, +loop_audio: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))))
    case False{}:
      interp_sample.if_26(loop_audio, pcm, a)

def interp_sample.if_24(cond: Bool, +s: P.I64, +pcm: List<&2, P.I32>, +idx: P.U64, +n: P.U64, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +frac = P.I64.and(s, {P.I64{0, 65535} : P.I64})
      +a = P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(idx)))
      +next = interp_sample.if_25(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), n), pcm, idx, loop_audio, a)
      P.I64.add(P.I64.mul(a, {P.I64{0, 65536} : P.I64}), P.I64.mul(P.I64.sub(next, a), frac))

def interp_sample.if_23(cond: Bool, +s: P.I64, +n: P.U64, +pcm: List<&2, P.I32>, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +idx = P.I64.to_u64(P.I64.sar(s, {16 : U32}))
      interp_sample.if_24(P.U64.is_ge(idx, n), s, pcm, idx, n, loop_audio)

def interp_sample.if_7(cond: Bool, +period: P.I64, +s: P.I64, +n: P.U64, +pcm: List<&2, P.I32>, +loop_audio: Bool) -> P.I64:
  match cond:
    case True{}:
      interp_sample.if_8(P.I64.is_ne(period, {P.I64{0, 0} : P.I64}), s, period, n, pcm, loop_audio)
    case False{}:
      interp_sample.if_23((P.I64.is_lt(s, {P.I64{0, 0} : P.I64}) || P.I64.is_ge(s, period)), s, n, pcm, loop_audio)

def interp_sample.if_6(cond: Bool, +n: P.U64, +src_q16: P.I64, +loop_audio: Bool, +pcm: List<&2, P.I32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +period = P.I64.mul(P.I64.from_u64(n), {P.I64{0, 65536} : P.I64})
      +s = src_q16
      interp_sample.if_7(loop_audio, period, s, n, pcm, loop_audio)

def interp_sample(+pcm: List<&2, P.I32>, +src_q16: P.I64, +loop_audio: Bool) -> P.I64:
  +n = P.U64.from_u32(P.List.len_u32(P.I32, pcm))
  interp_sample.if_6(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, src_q16, loop_audio, pcm)

def track_sample_bounds.if_28(cond: Bool, +s1: P.U64, +sb: P.U64, +s0: P.U64) -> P.Tup2<P.U64, P.U64>:
  match cond:
    case True{}:
      +s1 = sb
      P.Tup2{s0, s1}
    case False{}:
      P.Tup2{s0, s1}

def track_sample_bounds.if_27(cond: Bool, +start_frame: P.I64, +total_frames: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +s1: P.U64, +s0: P.U64) -> P.Tup2<P.U64, P.U64>:
  match cond:
    case True{}:
      +sb = M_rates4.sample_boundary(P.I64.add(start_frame, total_frames), out_sr, fps_num, fps_den)
      track_sample_bounds.if_28(P.U64.is_lt(sb, s1), s1, sb, s0)
    case False{}:
      P.Tup2{s0, s1}

def track_sample_bounds(+start_frame: P.I64, +total_frames: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +bus_frames: P.U64) -> P.Tup2<P.U64, P.U64>:
  +s0 = M_rates4.sample_boundary(start_frame, out_sr, fps_num, fps_den)
  +s1 = bus_frames
  track_sample_bounds.if_27((P.I64.is_gt(total_frames, {P.I64{0, 0} : P.I64}) && P.I64.is_gt(P.I64.add(start_frame, total_frames), start_frame)), start_frame, total_frames, out_sr, fps_num, fps_den, s1, s0)

def track_gains_q16.if_29(cond: Bool, +volume_curve: List<&2, P.I64>, +s: P.U64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +default_volume_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      volume_at_frame_q16(volume_curve, M_rates4.sample_to_frame_q16(s, out_sr, fps_num, fps_den))
    case False{}:
      C_remotion_animate_fixed.clamp_i64(default_volume_q16, {P.I64{0, 0} : P.I64}, {P.I64{0, 262144} : P.I64})

def track_gains_q16(+volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +s: P.U64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +pl: P.I64, +pr: P.I64) -> P.Tup2<P.I64, P.I64>:
  +vol = track_gains_q16.if_29(P.U64.is_gt(P.U64.from_u32(P.List.len_u32(P.I64, volume_curve)), {P.U64{0, 0} : P.U64}), volume_curve, s, out_sr, fps_num, fps_den, default_volume_q16)
  P.Tup2{P.I64.div(P.I64.mul(vol, pl), {P.I64{0, 65536} : P.I64}), P.I64.div(P.I64.mul(vol, pr), {P.I64{0, 65536} : P.I64})}

def mix_pcm_track.while_exit_36(+s: P.U64, +s1: P.U64, +out: List<&2, P.I64>, +s0: P.U64, +max_dt: P.I64, +trim_frames: P.I64, +playback_rate_q16: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +pl: P.I64, +pr: P.I64, +mixed: P.U64) -> P.U64:
  mixed

@unsafe def mix_pcm_track.unpack_39(tup: P.Tup2<P.I64, P.I64>, +out: List<&2, P.I64>, +out_i: P.U64, +s824: P.I64, +mixed: P.U64, +s: P.U64, +s1: P.U64, +_fuel_35: Nat, +s0: P.U64, +max_dt: P.I64, +trim_frames: P.I64, +playback_rate_q16: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +pl: P.I64, +pr: P.I64) -> P.U64:
  match tup:
    case P.Tup2{+gl, +gr}:
      +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(out_i)), P.I64.add(P.List.get_i64(out, P.U64.to_u32(out_i)), P.I64.div(P.I64.mul(s824, gl), {P.I64{0, 65536} : P.I64})))
      +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(P.U64.add(out_i, {P.U64{0, 1} : P.U64}))), P.I64.add(P.List.get_i64(out, P.U64.to_u32(P.U64.add(out_i, {P.U64{0, 1} : P.U64}))), P.I64.div(P.I64.mul(s824, gr), {P.I64{0, 65536} : P.I64})))
      +mixed = P.U64.add(mixed, {P.U64{0, 1} : P.U64})
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      mix_pcm_track.while_35(_fuel_35, P.U64.is_lt(s, s1), s, s1, out, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr, mixed)

def mix_pcm_track.if_38(cond: Bool, +s: P.U64, +s1: P.U64, +out: List<&2, P.I64>, +s0: P.U64, +max_dt: P.I64, +trim_frames: P.I64, +playback_rate_q16: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +pl: P.I64, +pr: P.I64, +mixed: P.U64, +dt: P.I64, +out_i: P.U64, +_fuel_35: Nat) -> P.U64:
  match cond:
    case True{}:
      mix_pcm_track.while_exit_36(s, s1, out, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr, mixed)
    case False{}:
      +src_q16 = P.I64.add(P.I64.mul(trim_frames, {P.I64{0, 65536} : P.I64}), P.I64.mul(dt, playback_rate_q16))
      +s824 = P.I64.div(interp_sample(pcm, src_q16, loop_audio), {P.I64{0, 256} : P.I64})
      mix_pcm_track.unpack_39(track_gains_q16(volume_curve, default_volume_q16, s, out_sr, fps_num, fps_den, pl, pr), out, out_i, s824, mixed, s, s1, _fuel_35, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr)

def mix_pcm_track.if_37(cond: Bool, +s: P.U64, +s1: P.U64, +out: List<&2, P.I64>, +s0: P.U64, +max_dt: P.I64, +trim_frames: P.I64, +playback_rate_q16: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +pl: P.I64, +pr: P.I64, +mixed: P.U64, +out_i: P.U64, +_fuel_35: Nat) -> P.U64:
  match cond:
    case True{}:
      mix_pcm_track.while_exit_36(s, s1, out, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr, mixed)
    case False{}:
      +dt = P.I64.from_u64(P.U64.sub(s, s0))
      mix_pcm_track.if_38(P.I64.is_gt(dt, max_dt), s, s1, out, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr, mixed, dt, out_i, _fuel_35)

@unsafe def mix_pcm_track.while_35(_fuel_35: Nat, _cond: Bool, +s: P.U64, +s1: P.U64, +out: List<&2, P.I64>, +s0: P.U64, +max_dt: P.I64, +trim_frames: P.I64, +playback_rate_q16: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +pl: P.I64, +pr: P.I64, +mixed: P.U64) -> P.U64:
  match _fuel_35 _cond:
    case 0n _:
      mix_pcm_track.while_exit_36(s, s1, out, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr, mixed)
    case 1n+_ False{}:
      mix_pcm_track.while_exit_36(s, s1, out, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr, mixed)
    case 1n+_fuel_35 True{}:
      +out_i = P.U64.mul(s, {P.U64{0, 2} : P.U64})
      mix_pcm_track.if_37(P.U64.is_ge(P.U64.add(out_i, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, out))), s, s1, out, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr, mixed, out_i, _fuel_35)

def mix_pcm_track.unpack_34(tup: P.Tup2<P.I64, P.I64>, +playback_rate_q16: P.I64, +s0: P.U64, +s1: P.U64, +out: List<&2, P.I64>, +trim_frames: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32) -> P.U64:
  match tup:
    case P.Tup2{+pl, +pr}:
      +max_dt = P.I64.div({P.I64{2147483647, 4294967295} : P.I64}, playback_rate_q16)
      +s = s0
      +mixed = {P.U64{0, 0} : P.U64}
      mix_pcm_track.while_35(U32.to_nat(65536), P.U64.is_lt(s, s1), s, s1, out, s0, max_dt, trim_frames, playback_rate_q16, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den, pl, pr, mixed)

def mix_pcm_track.if_33(cond: Bool, +pan_q16: P.I64, +playback_rate_q16: P.I64, +s0: P.U64, +s1: P.U64, +out: List<&2, P.I64>, +trim_frames: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      mix_pcm_track.unpack_34(pan_gains_q16(pan_q16), playback_rate_q16, s0, s1, out, trim_frames, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den)

def mix_pcm_track.unpack_32(tup: P.Tup2<P.U64, P.U64>, +bus_frames: P.U64, +pan_q16: P.I64, +playback_rate_q16: P.I64, +out: List<&2, P.I64>, +trim_frames: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32) -> P.U64:
  match tup:
    case P.Tup2{+s0, +s1}:
      mix_pcm_track.if_33((P.U64.is_ge(s0, bus_frames) || P.U64.is_le(s1, s0)), pan_q16, playback_rate_q16, s0, s1, out, trim_frames, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den)

def mix_pcm_track.if_31(cond: Bool, +out: List<&2, P.I64>, +start_frame: P.I64, +total_frames: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32, +pan_q16: P.I64, +playback_rate_q16: P.I64, +trim_frames: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +bus_frames = P.U64.div(P.U64.from_u32(P.List.len_u32(P.I64, out)), {P.U64{0, 2} : P.U64})
      mix_pcm_track.unpack_32(track_sample_bounds(start_frame, total_frames, out_sr, fps_num, fps_den, bus_frames), bus_frames, pan_q16, playback_rate_q16, out, trim_frames, pcm, loop_audio, volume_curve, default_volume_q16, out_sr, fps_num, fps_den)

def mix_pcm_track.if_30(cond: Bool, +out_sr: U32, +fps_num: U32, +fps_den: U32, +out: List<&2, P.I64>, +start_frame: P.I64, +total_frames: P.I64, +pan_q16: P.I64, +playback_rate_q16: P.I64, +trim_frames: P.I64, +pcm: List<&2, P.I32>, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      mix_pcm_track.if_31(((U32.is_eq(out_sr, {0 : U32}) || U32.is_eq(fps_num, {0 : U32})) || U32.is_eq(fps_den, {0 : U32})), out, start_frame, total_frames, out_sr, fps_num, fps_den, pan_q16, playback_rate_q16, trim_frames, pcm, loop_audio, volume_curve, default_volume_q16)

def mix_pcm_track(+pcm: List<&2, P.I32>, +out: List<&2, P.I64>, +start_frame: P.I64, +trim_frames: P.I64, +total_frames: P.I64, +playback_rate_q16: P.I64, +loop_audio: Bool, +volume_curve: List<&2, P.I64>, +default_volume_q16: P.I64, +pan_q16: P.I64, +out_sr: U32, +fps_num: U32, +fps_den: U32) -> P.U64:
  mix_pcm_track.if_30(((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I32, pcm)), {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out)), {P.U64{0, 2} : P.U64})) || P.I64.is_le(playback_rate_q16, {P.I64{0, 0} : P.I64})), out_sr, fps_num, fps_den, out, start_frame, total_frames, pan_q16, playback_rate_q16, trim_frames, pcm, loop_audio, volume_curve, default_volume_q16)

def soft_clip_q824.if_43(cond: Bool, +knee: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(knee)
    case False{}:
      knee

def soft_clip_q824.if_44(cond: Bool, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(y)
    case False{}:
      y

def soft_clip_q824.if_42(cond: Bool, +x: P.I64, +knee: P.I64, +span: P.I64, +d: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      soft_clip_q824.if_43(P.I64.is_lt(x, {P.I64{0, 0} : P.I64}), knee)
    case False{}:
      +y = P.I64.add(knee, P.I64.div(P.I64.mul(span, d), den))
      soft_clip_q824.if_44(P.I64.is_lt(x, {P.I64{0, 0} : P.I64}), y)

def soft_clip_q824.if_41(cond: Bool, +x: P.I64, +ax: P.I64, +knee: P.I64, +span: P.I64) -> P.I64:
  match cond:
    case True{}:
      x
    case False{}:
      +d = P.I64.sub(ax, knee)
      +den = P.I64.add(d, span)
      soft_clip_q824.if_42(P.I64.is_le(den, {P.I64{0, 0} : P.I64}), x, knee, span, d, den)

def soft_clip_q824.if_47(cond: Bool, +knee: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(knee)
    case False{}:
      knee

def soft_clip_q824.if_48(cond: Bool, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(y)
    case False{}:
      y

def soft_clip_q824.if_46(cond: Bool, +x: P.I64, +knee: P.I64, +span: P.I64, +d: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      soft_clip_q824.if_47(P.I64.is_lt(x, {P.I64{0, 0} : P.I64}), knee)
    case False{}:
      +y = P.I64.add(knee, P.I64.div(P.I64.mul(span, d), den))
      soft_clip_q824.if_48(P.I64.is_lt(x, {P.I64{0, 0} : P.I64}), y)

def soft_clip_q824.if_45(cond: Bool, +x: P.I64, +ax: P.I64, +knee: P.I64, +span: P.I64) -> P.I64:
  match cond:
    case True{}:
      x
    case False{}:
      +d = P.I64.sub(ax, knee)
      +den = P.I64.add(d, span)
      soft_clip_q824.if_46(P.I64.is_le(den, {P.I64{0, 0} : P.I64}), x, knee, span, d, den)

def soft_clip_q824.if_40(cond: Bool, +ax: P.I64, +knee: P.I64, +x: P.I64, +span: P.I64) -> P.I64:
  match cond:
    case True{}:
      +ax = P.I64.neg(ax)
      soft_clip_q824.if_41(P.I64.is_le(ax, knee), x, ax, knee, span)
    case False{}:
      soft_clip_q824.if_45(P.I64.is_le(ax, knee), x, ax, knee, span)

def soft_clip_q824(+x: P.I64) -> P.I64:
  +limit = Q824_FULL_SCALE()
  +knee = P.I64.div(limit, {P.I64{0, 2} : P.I64})
  +span = P.I64.sub(limit, knee)
  +ax = x
  soft_clip_q824.if_40(P.I64.is_lt(ax, {P.I64{0, 0} : P.I64}), ax, knee, x, span)

def limiter_gain_q16.if_49(cond: Bool, +threshold: P.I64, +env: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(threshold, {P.I64{0, 65536} : P.I64}), env)
    case False{}:
      {P.I64{0, 65536} : P.I64}

def limiter_gain_q16(+env: P.I64, +threshold: P.I64) -> P.I64:
  limiter_gain_q16.if_49((P.I64.is_gt(env, threshold) && P.I64.is_gt(env, {P.I64{0, 0} : P.I64})), threshold, env)

def limit_one_sample(+s: P.I64, +gain: P.I64, +makeup: P.I64) -> P.I64:
  +g = P.I64.div(P.I64.mul(s, gain), {P.I64{0, 65536} : P.I64})
  +m = P.I64.div(P.I64.mul(g, makeup), {P.I64{0, 65536} : P.I64})
  soft_clip_q824(m)

def update_env.if_51(cond: Bool, +env: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      env

def update_env.if_52(cond: Bool, +env: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      env

def update_env.if_50(cond: Bool, +env: P.I64, +peak: P.I64) -> P.I64:
  match cond:
    case True{}:
      +env = P.I64.add(env, P.I64.div(P.I64.mul(P.I64.sub(peak, env), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64}))
      update_env.if_51(P.I64.is_lt(env, {P.I64{0, 0} : P.I64}), env)
    case False{}:
      +env = P.I64.add(env, P.I64.div(P.I64.mul(P.I64.sub(peak, env), {P.I64{0, 2048} : P.I64}), {P.I64{0, 65536} : P.I64}))
      update_env.if_52(P.I64.is_lt(env, {P.I64{0, 0} : P.I64}), env)

def update_env(+env_in: P.I64, +peak: P.I64) -> P.I64:
  +env = env_in
  update_env.if_50(P.I64.is_gt(peak, env), env, peak)

def apply_limiter_q824.if_56(cond: Bool, +al: P.I64, +env: P.I64, +threshold: P.I64, +bus: List<&2, P.I64>, +i: P.U64, +l: P.I64, +makeup: P.I64) -> Unit:
  match cond:
    case True{}:
      +al = P.I64.neg(al)
      +env = update_env(env, al)
      +gain = limiter_gain_q16(env, threshold)
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(i)), limit_one_sample(l, gain, makeup))
      Unit{}
    case False{}:
      +env = update_env(env, al)
      +gain = limiter_gain_q16(env, threshold)
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(i)), limit_one_sample(l, gain, makeup))
      Unit{}

def apply_limiter_q824.if_55(cond: Bool, +bus: List<&2, P.I64>, +i: P.U64, +cap: P.I64, +env: P.I64, +threshold: P.I64, +makeup: P.I64) -> Unit:
  match cond:
    case True{}:
      +l = C_remotion_animate_fixed.clamp_i64(P.List.get_i64(bus, P.U64.to_u32(i)), P.I64.neg(cap), cap)
      +al = l
      apply_limiter_q824.if_56(P.I64.is_lt(al, {P.I64{0, 0} : P.I64}), al, env, threshold, bus, i, l, makeup)
    case False{}:
      Unit{}

def apply_limiter_q824.while_exit_54(+i: P.U64, +bus: List<&2, P.I64>, +cap: P.I64, +env: P.I64, +threshold: P.I64, +makeup: P.I64) -> Unit:
  apply_limiter_q824.if_55(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, bus))), bus, i, cap, env, threshold, makeup)

def apply_limiter_q824.if_59(cond: Bool, +al: P.I64, +ar: P.I64) -> P.I64:
  match cond:
    case True{}:
      al
    case False{}:
      ar

def apply_limiter_q824.if_60(cond: Bool, +al: P.I64, +ar: P.I64) -> P.I64:
  match cond:
    case True{}:
      al
    case False{}:
      ar

@unsafe def apply_limiter_q824.if_58(cond: Bool, +ar: P.I64, +al: P.I64, +env: P.I64, +threshold: P.I64, +bus: List<&2, P.I64>, +i: P.U64, +l: P.I64, +makeup: P.I64, +r: P.I64, +_fuel_53: Nat, +cap: P.I64) -> Unit:
  match cond:
    case True{}:
      +ar = P.I64.neg(ar)
      +peak = apply_limiter_q824.if_59(P.I64.is_gt(al, ar), al, ar)
      +env = update_env(env, peak)
      +gain = limiter_gain_q16(env, threshold)
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(i)), limit_one_sample(l, gain, makeup))
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), limit_one_sample(r, gain, makeup))
      +i = P.U64.add(i, {P.U64{0, 2} : P.U64})
      apply_limiter_q824.while_53(_fuel_53, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, bus))), i, bus, cap, env, threshold, makeup)
    case False{}:
      +peak = apply_limiter_q824.if_60(P.I64.is_gt(al, ar), al, ar)
      +env = update_env(env, peak)
      +gain = limiter_gain_q16(env, threshold)
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(i)), limit_one_sample(l, gain, makeup))
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), limit_one_sample(r, gain, makeup))
      +i = P.U64.add(i, {P.U64{0, 2} : P.U64})
      apply_limiter_q824.while_53(_fuel_53, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, bus))), i, bus, cap, env, threshold, makeup)

def apply_limiter_q824.if_62(cond: Bool, +al: P.I64, +ar: P.I64) -> P.I64:
  match cond:
    case True{}:
      al
    case False{}:
      ar

def apply_limiter_q824.if_63(cond: Bool, +al: P.I64, +ar: P.I64) -> P.I64:
  match cond:
    case True{}:
      al
    case False{}:
      ar

@unsafe def apply_limiter_q824.if_61(cond: Bool, +ar: P.I64, +al: P.I64, +env: P.I64, +threshold: P.I64, +bus: List<&2, P.I64>, +i: P.U64, +l: P.I64, +makeup: P.I64, +r: P.I64, +_fuel_53: Nat, +cap: P.I64) -> Unit:
  match cond:
    case True{}:
      +ar = P.I64.neg(ar)
      +peak = apply_limiter_q824.if_62(P.I64.is_gt(al, ar), al, ar)
      +env = update_env(env, peak)
      +gain = limiter_gain_q16(env, threshold)
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(i)), limit_one_sample(l, gain, makeup))
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), limit_one_sample(r, gain, makeup))
      +i = P.U64.add(i, {P.U64{0, 2} : P.U64})
      apply_limiter_q824.while_53(_fuel_53, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, bus))), i, bus, cap, env, threshold, makeup)
    case False{}:
      +peak = apply_limiter_q824.if_63(P.I64.is_gt(al, ar), al, ar)
      +env = update_env(env, peak)
      +gain = limiter_gain_q16(env, threshold)
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(i)), limit_one_sample(l, gain, makeup))
      +bus = P.List.set_at(P.I64, bus, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), limit_one_sample(r, gain, makeup))
      +i = P.U64.add(i, {P.U64{0, 2} : P.U64})
      apply_limiter_q824.while_53(_fuel_53, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, bus))), i, bus, cap, env, threshold, makeup)

def apply_limiter_q824.if_57(cond: Bool, +al: P.I64, +r: P.I64, +env: P.I64, +threshold: P.I64, +bus: List<&2, P.I64>, +i: P.U64, +l: P.I64, +makeup: P.I64, +_fuel_53: Nat, +cap: P.I64) -> Unit:
  match cond:
    case True{}:
      +al = P.I64.neg(al)
      +ar = r
      apply_limiter_q824.if_58(P.I64.is_lt(ar, {P.I64{0, 0} : P.I64}), ar, al, env, threshold, bus, i, l, makeup, r, _fuel_53, cap)
    case False{}:
      +ar = r
      apply_limiter_q824.if_61(P.I64.is_lt(ar, {P.I64{0, 0} : P.I64}), ar, al, env, threshold, bus, i, l, makeup, r, _fuel_53, cap)

@unsafe def apply_limiter_q824.while_53(_fuel_53: Nat, _cond: Bool, +i: P.U64, +bus: List<&2, P.I64>, +cap: P.I64, +env: P.I64, +threshold: P.I64, +makeup: P.I64) -> Unit:
  match _fuel_53 _cond:
    case 0n _:
      apply_limiter_q824.while_exit_54(i, bus, cap, env, threshold, makeup)
    case 1n+_ False{}:
      apply_limiter_q824.while_exit_54(i, bus, cap, env, threshold, makeup)
    case 1n+_fuel_53 True{}:
      +l = C_remotion_animate_fixed.clamp_i64(P.List.get_i64(bus, P.U64.to_u32(i)), P.I64.neg(cap), cap)
      +r = C_remotion_animate_fixed.clamp_i64(P.List.get_i64(bus, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), P.I64.neg(cap), cap)
      +al = l
      apply_limiter_q824.if_57(P.I64.is_lt(al, {P.I64{0, 0} : P.I64}), al, r, env, threshold, bus, i, l, makeup, _fuel_53, cap)

def apply_limiter_q824(+bus: List<&2, P.I64>, +threshold_q824: P.I64, +makeup_q16: P.I64) -> Unit:
  +threshold = C_remotion_animate_fixed.clamp_i64(threshold_q824, {P.I64{0, 1} : P.I64}, Q824_FULL_SCALE())
  +makeup = C_remotion_animate_fixed.clamp_i64(makeup_q16, {P.I64{0, 0} : P.I64}, {P.I64{0, 524288} : P.I64})
  +cap = P.I64.mul(Q824_FULL_SCALE(), {P.I64{0, 64} : P.I64})
  +env = {P.I64{0, 0} : P.I64}
  +i = {P.U64{0, 0} : P.U64}
  apply_limiter_q824.while_53(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, bus))), i, bus, cap, env, threshold, makeup)

def resample_linear_i16.while_exit_66(+o: P.U64, +out_len: P.U64, +in_len: P.U64, +out: List<&2, P.I32>, +input: List<&2, P.I32>) -> P.U64:
  out_len

def resample_linear_i16.if_68(cond: Bool, +input: List<&2, P.I32>, +idx: P.U64, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))))
    case False{}:
      a

@unsafe def resample_linear_i16.if_67(cond: Bool, +out: List<&2, P.I32>, +o: P.U64, +out_len: P.U64, +_fuel_65: Nat, +in_len: P.U64, +input: List<&2, P.I32>, +idx: P.U64, +frac: P.I64) -> P.U64:
  match cond:
    case True{}:
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(o)), P.I32.from_u32(0))
      +o = P.U64.add(o, {P.U64{0, 1} : P.U64})
      resample_linear_i16.while_65(_fuel_65, P.U64.is_lt(o, out_len), o, out_len, in_len, out, input)
    case False{}:
      +a = P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(idx)))
      +b = resample_linear_i16.if_68(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), in_len), input, idx, a)
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(o)), clamp_i16_val(P.I64.add(a, P.I64.div(P.I64.mul(P.I64.sub(b, a), frac), {P.I64{0, 65536} : P.I64}))))
      +o = P.U64.add(o, {P.U64{0, 1} : P.U64})
      resample_linear_i16.while_65(_fuel_65, P.U64.is_lt(o, out_len), o, out_len, in_len, out, input)

@unsafe def resample_linear_i16.while_65(_fuel_65: Nat, _cond: Bool, +o: P.U64, +out_len: P.U64, +in_len: P.U64, +out: List<&2, P.I32>, +input: List<&2, P.I32>) -> P.U64:
  match _fuel_65 _cond:
    case 0n _:
      resample_linear_i16.while_exit_66(o, out_len, in_len, out, input)
    case 1n+_ False{}:
      resample_linear_i16.while_exit_66(o, out_len, in_len, out, input)
    case 1n+_fuel_65 True{}:
      +pos = P.I64.div(P.I64.mul(P.I64.mul(P.I64.from_u64(o), P.I64.from_u64(in_len)), {P.I64{0, 65536} : P.I64}), P.I64.from_u64(out_len))
      +idx = P.I64.to_u64(P.I64.sar(pos, {16 : U32}))
      +frac = P.I64.and(pos, {P.I64{0, 65535} : P.I64})
      resample_linear_i16.if_67(P.U64.is_ge(idx, in_len), out, o, out_len, _fuel_65, in_len, input, idx, frac)

def resample_linear_i16.if_64(cond: Bool, +out_len: P.U64, +in_len: P.U64, +out: List<&2, P.I32>, +input: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +o = {P.U64{0, 0} : P.U64}
      resample_linear_i16.while_65(U32.to_nat(65536), P.U64.is_lt(o, out_len), o, out_len, in_len, out, input)

def resample_linear_i16(+input: List<&2, P.I32>, +out: List<&2, P.I32>, +in_len: P.U64, +out_len: P.U64) -> P.U64:
  resample_linear_i16.if_64((((P.U64.is_eq(in_len, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(out_len, {P.U64{0, 0} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, input)), in_len)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, out)), out_len)), out_len, in_len, out, input)

def resample_linear_stereo_i16.while_exit_71(+o: P.U64, +out_frames: P.U64, +in_frames: P.U64, +out: List<&2, P.I32>, +input: List<&2, P.I32>) -> P.U64:
  out_frames

def resample_linear_stereo_i16.if_73(cond: Bool, +idx: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(idx, {P.U64{0, 1} : P.U64})
    case False{}:
      idx

@unsafe def resample_linear_stereo_i16.if_72(cond: Bool, +out: List<&2, P.I32>, +o: P.U64, +out_frames: P.U64, +_fuel_70: Nat, +in_frames: P.U64, +input: List<&2, P.I32>, +idx: P.U64, +frac: P.I64) -> P.U64:
  match cond:
    case True{}:
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(P.U64.mul(o, {P.U64{0, 2} : P.U64}))), P.I32.from_u32(0))
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(o, {P.U64{0, 2} : P.U64}), {P.U64{0, 1} : P.U64}))), P.I32.from_u32(0))
      +o = P.U64.add(o, {P.U64{0, 1} : P.U64})
      resample_linear_stereo_i16.while_70(_fuel_70, P.U64.is_lt(o, out_frames), o, out_frames, in_frames, out, input)
    case False{}:
      +j = resample_linear_stereo_i16.if_73(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), in_frames), idx)
      +l0 = P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(P.U64.mul(idx, {P.U64{0, 2} : P.U64}))))
      +l1 = P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(P.U64.mul(j, {P.U64{0, 2} : P.U64}))))
      +r0 = P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(P.U64.add(P.U64.mul(idx, {P.U64{0, 2} : P.U64}), {P.U64{0, 1} : P.U64}))))
      +r1 = P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(P.U64.add(P.U64.mul(j, {P.U64{0, 2} : P.U64}), {P.U64{0, 1} : P.U64}))))
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(P.U64.mul(o, {P.U64{0, 2} : P.U64}))), clamp_i16_val(P.I64.add(l0, P.I64.div(P.I64.mul(P.I64.sub(l1, l0), frac), {P.I64{0, 65536} : P.I64}))))
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(o, {P.U64{0, 2} : P.U64}), {P.U64{0, 1} : P.U64}))), clamp_i16_val(P.I64.add(r0, P.I64.div(P.I64.mul(P.I64.sub(r1, r0), frac), {P.I64{0, 65536} : P.I64}))))
      +o = P.U64.add(o, {P.U64{0, 1} : P.U64})
      resample_linear_stereo_i16.while_70(_fuel_70, P.U64.is_lt(o, out_frames), o, out_frames, in_frames, out, input)

@unsafe def resample_linear_stereo_i16.while_70(_fuel_70: Nat, _cond: Bool, +o: P.U64, +out_frames: P.U64, +in_frames: P.U64, +out: List<&2, P.I32>, +input: List<&2, P.I32>) -> P.U64:
  match _fuel_70 _cond:
    case 0n _:
      resample_linear_stereo_i16.while_exit_71(o, out_frames, in_frames, out, input)
    case 1n+_ False{}:
      resample_linear_stereo_i16.while_exit_71(o, out_frames, in_frames, out, input)
    case 1n+_fuel_70 True{}:
      +pos = P.I64.div(P.I64.mul(P.I64.mul(P.I64.from_u64(o), P.I64.from_u64(in_frames)), {P.I64{0, 65536} : P.I64}), P.I64.from_u64(out_frames))
      +idx = P.I64.to_u64(P.I64.sar(pos, {16 : U32}))
      +frac = P.I64.and(pos, {P.I64{0, 65535} : P.I64})
      resample_linear_stereo_i16.if_72(P.U64.is_ge(idx, in_frames), out, o, out_frames, _fuel_70, in_frames, input, idx, frac)

def resample_linear_stereo_i16.if_69(cond: Bool, +out_frames: P.U64, +in_frames: P.U64, +out: List<&2, P.I32>, +input: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +o = {P.U64{0, 0} : P.U64}
      resample_linear_stereo_i16.while_70(U32.to_nat(65536), P.U64.is_lt(o, out_frames), o, out_frames, in_frames, out, input)

def resample_linear_stereo_i16(+input: List<&2, P.I32>, +out: List<&2, P.I32>, +in_frames: P.U64, +out_frames: P.U64) -> P.U64:
  resample_linear_stereo_i16.if_69((((P.U64.is_eq(in_frames, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(out_frames, {P.U64{0, 0} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, input)), P.U64.mul(in_frames, {P.U64{0, 2} : P.U64}))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, out)), P.U64.mul(out_frames, {P.U64{0, 2} : P.U64}))), out_frames, in_frames, out, input)

def resample_sinc8_i16.while_exit_76(+o: P.U64, +out_len: P.U64, +in_len: P.U64, +input: List<&2, P.I32>, +out: List<&2, P.I32>) -> P.U64:
  out_len

@unsafe def resample_sinc8_i16.while_exit_78(+k: P.U64, +idx: P.I64, +in_len: P.U64, +base: P.U64, +acc: P.I64, +input: List<&2, P.I32>, +out: List<&2, P.I32>, +o: P.U64, +out_len: P.U64, +_fuel_75: Nat) -> P.U64:
  +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(o)), clamp_i16_val(P.I64.div(acc, {P.I64{0, 32768} : P.I64})))
  +o = P.U64.add(o, {P.U64{0, 1} : P.U64})
  resample_sinc8_i16.while_75(_fuel_75, P.U64.is_lt(o, out_len), o, out_len, in_len, input, out)

@unsafe def resample_sinc8_i16.if_79(cond: Bool, +acc: P.I64, +input: List<&2, P.I32>, +sidx: P.I64, +base: P.U64, +k: P.U64, +_fuel_77: Nat, +idx: P.I64, +in_len: P.U64, +out: List<&2, P.I32>, +o: P.U64, +out_len: P.U64, +_fuel_75: Nat) -> P.U64:
  match cond:
    case True{}:
      +acc = P.I64.add(acc, P.I64.mul(P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(P.I64.to_u64(sidx)))), P.I64.from_i32(P.List.get_i32(SINC8_Q15(), P.U64.to_u32(P.U64.add(base, k))))))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      resample_sinc8_i16.while_77(_fuel_77, P.U64.is_lt(k, {P.U64{0, 8} : P.U64}), k, idx, in_len, base, acc, input, out, o, out_len, _fuel_75)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      resample_sinc8_i16.while_77(_fuel_77, P.U64.is_lt(k, {P.U64{0, 8} : P.U64}), k, idx, in_len, base, acc, input, out, o, out_len, _fuel_75)

@unsafe def resample_sinc8_i16.while_77(_fuel_77: Nat, _cond: Bool, +k: P.U64, +idx: P.I64, +in_len: P.U64, +base: P.U64, +acc: P.I64, +input: List<&2, P.I32>, +out: List<&2, P.I32>, +o: P.U64, +out_len: P.U64, +_fuel_75: Nat) -> P.U64:
  match _fuel_77 _cond:
    case 0n _:
      resample_sinc8_i16.while_exit_78(k, idx, in_len, base, acc, input, out, o, out_len, _fuel_75)
    case 1n+_ False{}:
      resample_sinc8_i16.while_exit_78(k, idx, in_len, base, acc, input, out, o, out_len, _fuel_75)
    case 1n+_fuel_77 True{}:
      +sidx = P.I64.add(P.I64.sub(idx, {P.I64{0, 3} : P.I64}), P.I64.from_u64(k))
      resample_sinc8_i16.if_79(((P.I64.is_ge(sidx, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(sidx, P.I64.from_u64(in_len))) && P.U64.is_lt(P.U64.add(base, k), P.U64.from_u32(P.List.len_u32(P.I32, SINC8_Q15())))), acc, input, sidx, base, k, _fuel_77, idx, in_len, out, o, out_len, _fuel_75)

@unsafe def resample_sinc8_i16.while_75(_fuel_75: Nat, _cond: Bool, +o: P.U64, +out_len: P.U64, +in_len: P.U64, +input: List<&2, P.I32>, +out: List<&2, P.I32>) -> P.U64:
  match _fuel_75 _cond:
    case 0n _:
      resample_sinc8_i16.while_exit_76(o, out_len, in_len, input, out)
    case 1n+_ False{}:
      resample_sinc8_i16.while_exit_76(o, out_len, in_len, input, out)
    case 1n+_fuel_75 True{}:
      +pos = P.I64.div(P.I64.mul(P.I64.mul(P.I64.from_u64(o), P.I64.from_u64(in_len)), {P.I64{0, 65536} : P.I64}), P.I64.from_u64(out_len))
      +idx = P.I64.sar(pos, {16 : U32})
      +frac = P.I64.and(pos, {P.I64{0, 65535} : P.I64})
      +base = P.U64.mul(P.I64.to_u64(P.I64.sar(frac, {12 : U32})), {P.U64{0, 8} : P.U64})
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      resample_sinc8_i16.while_77(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 8} : P.U64}), k, idx, in_len, base, acc, input, out, o, out_len, _fuel_75)

def resample_sinc8_i16.if_74(cond: Bool, +out_len: P.U64, +in_len: P.U64, +input: List<&2, P.I32>, +out: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +o = {P.U64{0, 0} : P.U64}
      resample_sinc8_i16.while_75(U32.to_nat(65536), P.U64.is_lt(o, out_len), o, out_len, in_len, input, out)

def resample_sinc8_i16(+input: List<&2, P.I32>, +out: List<&2, P.I32>, +in_len: P.U64, +out_len: P.U64) -> P.U64:
  resample_sinc8_i16.if_74((((P.U64.is_eq(in_len, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(out_len, {P.U64{0, 0} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, input)), in_len)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, out)), out_len)), out_len, in_len, input, out)

def wsola_score.if_84(cond: Bool, +dot: P.I64, +denom: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(dot, {P.I64{0, 65536} : P.I64}), denom)

def wsola_score.if_83(cond: Bool, +ec: P.I64, +dot: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +denom = P.I64.from_u64(M_fft4.isqrt_u64(P.I64.to_u64(ec)))
      wsola_score.if_84(P.I64.is_le(denom, {P.I64{0, 0} : P.I64}), dot, denom)

def wsola_score.while_exit_82(+k: P.U64, +h: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +cand: P.U64, +dot: P.I64, +ec: P.I64) -> P.I64:
  wsola_score.if_83(P.I64.is_le(ec, {P.I64{0, 0} : P.I64}), ec, dot)

def wsola_score.while_81(_fuel_81: Nat, _cond: Bool, +k: P.U64, +h: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +cand: P.U64, +dot: P.I64, +ec: P.I64) -> P.I64:
  match _fuel_81 _cond:
    case 0n _:
      wsola_score.while_exit_82(k, h, input, tstart, cand, dot, ec)
    case 1n+_ False{}:
      wsola_score.while_exit_82(k, h, input, tstart, cand, dot, ec)
    case 1n+_fuel_81 True{}:
      +a = P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(P.U64.add(tstart, k))))
      +b = P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(P.U64.add(cand, k))))
      +dot = P.I64.add(dot, P.I64.mul(a, b))
      +ec = P.I64.add(ec, P.I64.mul(b, b))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      wsola_score.while_81(_fuel_81, P.U64.is_lt(k, h), k, h, input, tstart, cand, dot, ec)

def wsola_score.if_80(cond: Bool, +h: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +cand: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +dot = {P.I64{0, 0} : P.I64}
      +ec = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      wsola_score.while_81(U32.to_nat(65536), P.U64.is_lt(k, h), k, h, input, tstart, cand, dot, ec)

def wsola_score(+input: List<&2, P.I32>, +tstart: P.U64, +cand: P.U64, +h: P.U64, +in_len: P.U64) -> P.I64:
  wsola_score.if_80(((P.U64.is_eq(h, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(P.U64.add(tstart, h), in_len)) || P.U64.is_gt(P.U64.add(cand, h), in_len)), h, input, tstart, cand)

def wsola_choose_pos.if_85(cond: Bool, +base: P.U64, +search: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(base, search)
    case False{}:
      {P.U64{0, 0} : P.U64}

def wsola_choose_pos.if_88(cond: Bool, +base: P.U64, +max_pos: P.U64) -> P.U64:
  match cond:
    case True{}:
      base
    case False{}:
      max_pos

def wsola_choose_pos.while_exit_90(+cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64) -> P.U64:
  best

def wsola_choose_pos.if_91(cond: Bool, +cand: P.U64, +base: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(cand, base)
    case False{}:
      P.U64.sub(base, cand)

@unsafe def wsola_choose_pos.if_93(cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64, +_fuel_89: Nat) -> P.U64:
  match cond:
    case True{}:
      wsola_choose_pos.while_exit_90(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +cand = P.U64.add(cand, {P.U64{0, 1} : P.U64})
      wsola_choose_pos.while_89(_fuel_89, P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

@unsafe def wsola_choose_pos.if_94(cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64, +_fuel_89: Nat) -> P.U64:
  match cond:
    case True{}:
      wsola_choose_pos.while_exit_90(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +cand = P.U64.add(cand, {P.U64{0, 1} : P.U64})
      wsola_choose_pos.while_89(_fuel_89, P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

def wsola_choose_pos.if_92(cond: Bool, +best_score: P.I64, +sc: P.I64, +best: P.U64, +cand: P.U64, +best_dist: P.U64, +dist: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +_fuel_89: Nat) -> P.U64:
  match cond:
    case True{}:
      +best_score = sc
      +best = cand
      +best_dist = dist
      wsola_choose_pos.if_93(P.U64.is_ge(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best, _fuel_89)
    case False{}:
      wsola_choose_pos.if_94(P.U64.is_ge(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best, _fuel_89)

@unsafe def wsola_choose_pos.while_89(_fuel_89: Nat, _cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64) -> P.U64:
  match _fuel_89 _cond:
    case 0n _:
      wsola_choose_pos.while_exit_90(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case 1n+_ False{}:
      wsola_choose_pos.while_exit_90(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case 1n+_fuel_89 True{}:
      +sc = wsola_score(input, tstart, cand, h, in_len)
      +dist = wsola_choose_pos.if_91(P.U64.is_gt(cand, base), cand, base)
      wsola_choose_pos.if_92((P.I64.is_gt(sc, best_score) || (P.I64.is_eq(sc, best_score) && P.U64.is_lt(dist, best_dist))), best_score, sc, best, cand, best_dist, dist, hi, input, tstart, h, in_len, base, _fuel_89)

def wsola_choose_pos.if_95(cond: Bool, +base: P.U64, +max_pos: P.U64) -> P.U64:
  match cond:
    case True{}:
      base
    case False{}:
      max_pos

def wsola_choose_pos.while_exit_97(+cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64) -> P.U64:
  best

def wsola_choose_pos.if_98(cond: Bool, +cand: P.U64, +base: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(cand, base)
    case False{}:
      P.U64.sub(base, cand)

@unsafe def wsola_choose_pos.if_100(cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64, +_fuel_96: Nat) -> P.U64:
  match cond:
    case True{}:
      wsola_choose_pos.while_exit_97(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +cand = P.U64.add(cand, {P.U64{0, 1} : P.U64})
      wsola_choose_pos.while_96(_fuel_96, P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

@unsafe def wsola_choose_pos.if_101(cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64, +_fuel_96: Nat) -> P.U64:
  match cond:
    case True{}:
      wsola_choose_pos.while_exit_97(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +cand = P.U64.add(cand, {P.U64{0, 1} : P.U64})
      wsola_choose_pos.while_96(_fuel_96, P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

def wsola_choose_pos.if_99(cond: Bool, +best_score: P.I64, +sc: P.I64, +best: P.U64, +cand: P.U64, +best_dist: P.U64, +dist: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +_fuel_96: Nat) -> P.U64:
  match cond:
    case True{}:
      +best_score = sc
      +best = cand
      +best_dist = dist
      wsola_choose_pos.if_100(P.U64.is_ge(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best, _fuel_96)
    case False{}:
      wsola_choose_pos.if_101(P.U64.is_ge(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best, _fuel_96)

@unsafe def wsola_choose_pos.while_96(_fuel_96: Nat, _cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64) -> P.U64:
  match _fuel_96 _cond:
    case 0n _:
      wsola_choose_pos.while_exit_97(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case 1n+_ False{}:
      wsola_choose_pos.while_exit_97(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case 1n+_fuel_96 True{}:
      +sc = wsola_score(input, tstart, cand, h, in_len)
      +dist = wsola_choose_pos.if_98(P.U64.is_gt(cand, base), cand, base)
      wsola_choose_pos.if_99((P.I64.is_gt(sc, best_score) || (P.I64.is_eq(sc, best_score) && P.U64.is_lt(dist, best_dist))), best_score, sc, best, cand, best_dist, dist, hi, input, tstart, h, in_len, base, _fuel_96)

def wsola_choose_pos.if_87(cond: Bool, +lo: P.U64, +hi: P.U64, +base: P.U64, +max_pos: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64) -> P.U64:
  match cond:
    case True{}:
      +lo = hi
      +best = wsola_choose_pos.if_88(P.U64.is_le(base, max_pos), base, max_pos)
      +best_score = {P.I64{2147483648, 1} : P.I64}
      +best_dist = {P.U64{4294967295, 4294967295} : P.U64}
      +cand = lo
      wsola_choose_pos.while_89(U32.to_nat(65536), P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +best = wsola_choose_pos.if_95(P.U64.is_le(base, max_pos), base, max_pos)
      +best_score = {P.I64{2147483648, 1} : P.I64}
      +best_dist = {P.U64{4294967295, 4294967295} : P.U64}
      +cand = lo
      wsola_choose_pos.while_96(U32.to_nat(65536), P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

def wsola_choose_pos.if_103(cond: Bool, +base: P.U64, +max_pos: P.U64) -> P.U64:
  match cond:
    case True{}:
      base
    case False{}:
      max_pos

def wsola_choose_pos.while_exit_105(+cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64) -> P.U64:
  best

def wsola_choose_pos.if_106(cond: Bool, +cand: P.U64, +base: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(cand, base)
    case False{}:
      P.U64.sub(base, cand)

@unsafe def wsola_choose_pos.if_108(cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64, +_fuel_104: Nat) -> P.U64:
  match cond:
    case True{}:
      wsola_choose_pos.while_exit_105(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +cand = P.U64.add(cand, {P.U64{0, 1} : P.U64})
      wsola_choose_pos.while_104(_fuel_104, P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

@unsafe def wsola_choose_pos.if_109(cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64, +_fuel_104: Nat) -> P.U64:
  match cond:
    case True{}:
      wsola_choose_pos.while_exit_105(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +cand = P.U64.add(cand, {P.U64{0, 1} : P.U64})
      wsola_choose_pos.while_104(_fuel_104, P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

def wsola_choose_pos.if_107(cond: Bool, +best_score: P.I64, +sc: P.I64, +best: P.U64, +cand: P.U64, +best_dist: P.U64, +dist: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +_fuel_104: Nat) -> P.U64:
  match cond:
    case True{}:
      +best_score = sc
      +best = cand
      +best_dist = dist
      wsola_choose_pos.if_108(P.U64.is_ge(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best, _fuel_104)
    case False{}:
      wsola_choose_pos.if_109(P.U64.is_ge(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best, _fuel_104)

@unsafe def wsola_choose_pos.while_104(_fuel_104: Nat, _cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64) -> P.U64:
  match _fuel_104 _cond:
    case 0n _:
      wsola_choose_pos.while_exit_105(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case 1n+_ False{}:
      wsola_choose_pos.while_exit_105(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case 1n+_fuel_104 True{}:
      +sc = wsola_score(input, tstart, cand, h, in_len)
      +dist = wsola_choose_pos.if_106(P.U64.is_gt(cand, base), cand, base)
      wsola_choose_pos.if_107((P.I64.is_gt(sc, best_score) || (P.I64.is_eq(sc, best_score) && P.U64.is_lt(dist, best_dist))), best_score, sc, best, cand, best_dist, dist, hi, input, tstart, h, in_len, base, _fuel_104)

def wsola_choose_pos.if_110(cond: Bool, +base: P.U64, +max_pos: P.U64) -> P.U64:
  match cond:
    case True{}:
      base
    case False{}:
      max_pos

def wsola_choose_pos.while_exit_112(+cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64) -> P.U64:
  best

def wsola_choose_pos.if_113(cond: Bool, +cand: P.U64, +base: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(cand, base)
    case False{}:
      P.U64.sub(base, cand)

@unsafe def wsola_choose_pos.if_115(cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64, +_fuel_111: Nat) -> P.U64:
  match cond:
    case True{}:
      wsola_choose_pos.while_exit_112(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +cand = P.U64.add(cand, {P.U64{0, 1} : P.U64})
      wsola_choose_pos.while_111(_fuel_111, P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

@unsafe def wsola_choose_pos.if_116(cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64, +_fuel_111: Nat) -> P.U64:
  match cond:
    case True{}:
      wsola_choose_pos.while_exit_112(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +cand = P.U64.add(cand, {P.U64{0, 1} : P.U64})
      wsola_choose_pos.while_111(_fuel_111, P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

def wsola_choose_pos.if_114(cond: Bool, +best_score: P.I64, +sc: P.I64, +best: P.U64, +cand: P.U64, +best_dist: P.U64, +dist: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +_fuel_111: Nat) -> P.U64:
  match cond:
    case True{}:
      +best_score = sc
      +best = cand
      +best_dist = dist
      wsola_choose_pos.if_115(P.U64.is_ge(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best, _fuel_111)
    case False{}:
      wsola_choose_pos.if_116(P.U64.is_ge(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best, _fuel_111)

@unsafe def wsola_choose_pos.while_111(_fuel_111: Nat, _cond: Bool, +cand: P.U64, +hi: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64, +base: P.U64, +best_score: P.I64, +best_dist: P.U64, +best: P.U64) -> P.U64:
  match _fuel_111 _cond:
    case 0n _:
      wsola_choose_pos.while_exit_112(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case 1n+_ False{}:
      wsola_choose_pos.while_exit_112(cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case 1n+_fuel_111 True{}:
      +sc = wsola_score(input, tstart, cand, h, in_len)
      +dist = wsola_choose_pos.if_113(P.U64.is_gt(cand, base), cand, base)
      wsola_choose_pos.if_114((P.I64.is_gt(sc, best_score) || (P.I64.is_eq(sc, best_score) && P.U64.is_lt(dist, best_dist))), best_score, sc, best, cand, best_dist, dist, hi, input, tstart, h, in_len, base, _fuel_111)

def wsola_choose_pos.if_102(cond: Bool, +lo: P.U64, +hi: P.U64, +base: P.U64, +max_pos: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64) -> P.U64:
  match cond:
    case True{}:
      +lo = hi
      +best = wsola_choose_pos.if_103(P.U64.is_le(base, max_pos), base, max_pos)
      +best_score = {P.I64{2147483648, 1} : P.I64}
      +best_dist = {P.U64{4294967295, 4294967295} : P.U64}
      +cand = lo
      wsola_choose_pos.while_104(U32.to_nat(65536), P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)
    case False{}:
      +best = wsola_choose_pos.if_110(P.U64.is_le(base, max_pos), base, max_pos)
      +best_score = {P.I64{2147483648, 1} : P.I64}
      +best_dist = {P.U64{4294967295, 4294967295} : P.U64}
      +cand = lo
      wsola_choose_pos.while_111(U32.to_nat(65536), P.U64.is_le(cand, hi), cand, hi, input, tstart, h, in_len, base, best_score, best_dist, best)

def wsola_choose_pos.if_86(cond: Bool, +hi: P.U64, +max_pos: P.U64, +lo: P.U64, +base: P.U64, +input: List<&2, P.I32>, +tstart: P.U64, +h: P.U64, +in_len: P.U64) -> P.U64:
  match cond:
    case True{}:
      +hi = max_pos
      wsola_choose_pos.if_87(P.U64.is_gt(lo, hi), lo, hi, base, max_pos, input, tstart, h, in_len)
    case False{}:
      wsola_choose_pos.if_102(P.U64.is_gt(lo, hi), lo, hi, base, max_pos, input, tstart, h, in_len)

def wsola_choose_pos(+input: List<&2, P.I32>, +tstart: P.U64, +base: P.U64, +search: P.U64, +h: P.U64, +in_len: P.U64, +max_pos: P.U64) -> P.U64:
  +lo = wsola_choose_pos.if_85(P.U64.is_gt(base, search), base, search)
  +hi = P.U64.add(base, search)
  wsola_choose_pos.if_86(P.U64.is_gt(hi, max_pos), hi, max_pos, lo, base, input, tstart, h, in_len)

def add_windowed_segment.while_exit_118(+k: P.U64, +w: P.U64, +o: P.U64, +out_len: P.U64, +pos: P.U64, +input: List<&2, P.I32>, +out: List<&2, P.I32>) -> Unit:
  Unit{}

@unsafe def add_windowed_segment.if_120(cond: Bool, +w: P.U64, +k: P.U64, +input: List<&2, P.I32>, +si: P.U64, +out: List<&2, P.I32>, +oi: P.U64, +_fuel_117: Nat, +o: P.U64, +out_len: P.U64, +pos: P.U64) -> Unit:
  match cond:
    case True{}:
      +win = M_fft4.hann_periodic_q16(w, k)
      +add = P.I64.div(P.I64.mul(P.I64.from_i32(P.List.get_i32(input, P.U64.to_u32(si))), win), {P.I64{0, 65536} : P.I64})
      +sum = P.I64.add(P.I64.from_i32(P.List.get_i32(out, P.U64.to_u32(oi))), add)
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(oi)), clamp_i16_val(sum))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      add_windowed_segment.while_117(_fuel_117, P.U64.is_lt(k, w), k, w, o, out_len, pos, input, out)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      add_windowed_segment.while_117(_fuel_117, P.U64.is_lt(k, w), k, w, o, out_len, pos, input, out)

def add_windowed_segment.if_119(cond: Bool, +k: P.U64, +w: P.U64, +o: P.U64, +out_len: P.U64, +pos: P.U64, +input: List<&2, P.I32>, +out: List<&2, P.I32>, +oi: P.U64, +_fuel_117: Nat) -> Unit:
  match cond:
    case True{}:
      add_windowed_segment.while_exit_118(k, w, o, out_len, pos, input, out)
    case False{}:
      +si = P.U64.add(pos, k)
      add_windowed_segment.if_120(P.U64.is_lt(si, P.U64.from_u32(P.List.len_u32(P.I32, input))), w, k, input, si, out, oi, _fuel_117, o, out_len, pos)

@unsafe def add_windowed_segment.while_117(_fuel_117: Nat, _cond: Bool, +k: P.U64, +w: P.U64, +o: P.U64, +out_len: P.U64, +pos: P.U64, +input: List<&2, P.I32>, +out: List<&2, P.I32>) -> Unit:
  match _fuel_117 _cond:
    case 0n _:
      add_windowed_segment.while_exit_118(k, w, o, out_len, pos, input, out)
    case 1n+_ False{}:
      add_windowed_segment.while_exit_118(k, w, o, out_len, pos, input, out)
    case 1n+_fuel_117 True{}:
      +oi = P.U64.add(o, k)
      add_windowed_segment.if_119(P.U64.is_ge(oi, out_len), k, w, o, out_len, pos, input, out, oi, _fuel_117)

def add_windowed_segment(+input: List<&2, P.I32>, +pos: P.U64, +out: List<&2, P.I32>, +o: P.U64, +w: P.U64, +out_len: P.U64) -> Unit:
  +k = {P.U64{0, 0} : P.U64}
  add_windowed_segment.while_117(U32.to_nat(65536), P.U64.is_lt(k, w), k, w, o, out_len, pos, input, out)

def wsola_window.if_124(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      w

def wsola_window.if_125(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      w

def wsola_window.if_123(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      +w = P.U64.sub(w, {P.U64{0, 1} : P.U64})
      wsola_window.if_124(P.U64.is_lt(w, {P.U64{0, 16} : P.U64}), w)
    case False{}:
      wsola_window.if_125(P.U64.is_lt(w, {P.U64{0, 16} : P.U64}), w)

def wsola_window.if_127(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      w

def wsola_window.if_128(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      w

def wsola_window.if_126(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      +w = P.U64.sub(w, {P.U64{0, 1} : P.U64})
      wsola_window.if_127(P.U64.is_lt(w, {P.U64{0, 16} : P.U64}), w)
    case False{}:
      wsola_window.if_128(P.U64.is_lt(w, {P.U64{0, 16} : P.U64}), w)

def wsola_window.if_122(cond: Bool, +w: P.U64, +in_len: P.U64) -> P.U64:
  match cond:
    case True{}:
      +w = in_len
      wsola_window.if_123(P.U64.is_ne(P.U64.and(w, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), w)
    case False{}:
      wsola_window.if_126(P.U64.is_ne(P.U64.and(w, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), w)

def wsola_window.if_131(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      w

def wsola_window.if_132(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      w

def wsola_window.if_130(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      +w = P.U64.sub(w, {P.U64{0, 1} : P.U64})
      wsola_window.if_131(P.U64.is_lt(w, {P.U64{0, 16} : P.U64}), w)
    case False{}:
      wsola_window.if_132(P.U64.is_lt(w, {P.U64{0, 16} : P.U64}), w)

def wsola_window.if_134(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      w

def wsola_window.if_135(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      w

def wsola_window.if_133(cond: Bool, +w: P.U64) -> P.U64:
  match cond:
    case True{}:
      +w = P.U64.sub(w, {P.U64{0, 1} : P.U64})
      wsola_window.if_134(P.U64.is_lt(w, {P.U64{0, 16} : P.U64}), w)
    case False{}:
      wsola_window.if_135(P.U64.is_lt(w, {P.U64{0, 16} : P.U64}), w)

def wsola_window.if_129(cond: Bool, +w: P.U64, +in_len: P.U64) -> P.U64:
  match cond:
    case True{}:
      +w = in_len
      wsola_window.if_130(P.U64.is_ne(P.U64.and(w, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), w)
    case False{}:
      wsola_window.if_133(P.U64.is_ne(P.U64.and(w, {P.U64{0, 1} : P.U64}), {P.U64{0, 0} : P.U64}), w)

def wsola_window.if_121(cond: Bool, +w: P.U64, +in_len: P.U64) -> P.U64:
  match cond:
    case True{}:
      +w = {P.U64{0, 2048} : P.U64}
      wsola_window.if_122(P.U64.is_gt(w, in_len), w, in_len)
    case False{}:
      wsola_window.if_129(P.U64.is_gt(w, in_len), w, in_len)

def wsola_window(+window: P.U64, +in_len: P.U64) -> P.U64:
  +w = window
  wsola_window.if_121(P.U64.is_gt(w, {P.U64{0, 2048} : P.U64}), w, in_len)

def wsola_base_pos.if_138(cond: Bool, +max_pos: P.U64, +bi: P.I64) -> P.U64:
  match cond:
    case True{}:
      max_pos
    case False{}:
      P.I64.to_u64(bi)

def wsola_base_pos.if_137(cond: Bool, +bi: P.I64, +max_pos: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      wsola_base_pos.if_138(P.I64.is_gt(bi, P.I64.from_u64(max_pos)), max_pos, bi)

def wsola_base_pos.if_136(cond: Bool, +step: P.U64, +h: P.U64, +stretch_q16: P.I64, +max_pos: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +bi = P.I64.div(P.I64.mul(P.I64.mul(P.I64.from_u64(step), P.I64.from_u64(h)), {P.I64{0, 65536} : P.I64}), stretch_q16)
      wsola_base_pos.if_137(P.I64.is_lt(bi, {P.I64{0, 0} : P.I64}), bi, max_pos)

def wsola_base_pos(+step: P.U64, +h: P.U64, +stretch_q16: P.I64, +max_pos: P.U64) -> P.U64:
  wsola_base_pos.if_136(P.I64.is_le(stretch_q16, {P.I64{0, 0} : P.I64}), step, h, stretch_q16, max_pos)

def wsola_stretch.if_141(cond: Bool, +want: P.I64, +out: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      P.I64.to_u64(want)
    case False{}:
      P.U64.from_u32(P.List.len_u32(P.I32, out))

def wsola_stretch.while_exit_146(+o: P.U64, +out_len: P.U64, +step: P.U64, +h: P.U64, +stretch_q16: P.I64, +max_pos: P.U64, +input_i16: List<&2, P.I32>, +prev_pos: P.U64, +search: P.U64, +in_len: P.U64, +out: List<&2, P.I32>, +w: P.U64) -> P.U64:
  out_len

def wsola_stretch.if_147(cond: Bool, +step: P.U64, +h: P.U64, +stretch_q16: P.I64, +max_pos: P.U64, +input_i16: List<&2, P.I32>, +prev_pos: P.U64, +search: P.U64, +in_len: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +base = wsola_base_pos(step, h, stretch_q16, max_pos)
      wsola_choose_pos(input_i16, P.U64.add(prev_pos, h), base, search, h, in_len, max_pos)

def wsola_stretch.while_145(_fuel_145: Nat, _cond: Bool, +o: P.U64, +out_len: P.U64, +step: P.U64, +h: P.U64, +stretch_q16: P.I64, +max_pos: P.U64, +input_i16: List<&2, P.I32>, +prev_pos: P.U64, +search: P.U64, +in_len: P.U64, +out: List<&2, P.I32>, +w: P.U64) -> P.U64:
  match _fuel_145 _cond:
    case 0n _:
      wsola_stretch.while_exit_146(o, out_len, step, h, stretch_q16, max_pos, input_i16, prev_pos, search, in_len, out, w)
    case 1n+_ False{}:
      wsola_stretch.while_exit_146(o, out_len, step, h, stretch_q16, max_pos, input_i16, prev_pos, search, in_len, out, w)
    case 1n+_fuel_145 True{}:
      +pos = wsola_stretch.if_147(P.U64.is_eq(step, {P.U64{0, 0} : P.U64}), step, h, stretch_q16, max_pos, input_i16, prev_pos, search, in_len)
      _ = add_windowed_segment(input_i16, pos, out, o, w, out_len)
      +prev_pos = pos
      +step = P.U64.add(step, {P.U64{0, 1} : P.U64})
      +o = P.U64.add(o, h)
      wsola_stretch.while_145(_fuel_145, P.U64.is_lt(o, out_len), o, out_len, step, h, stretch_q16, max_pos, input_i16, prev_pos, search, in_len, out, w)

def wsola_stretch.while_exit_144(+z: P.U64, +out_len: P.U64, +out: List<&2, P.I32>, +in_len: P.U64, +w: P.U64, +h: P.U64, +stretch_q16: P.I64, +input_i16: List<&2, P.I32>, +search: P.U64) -> P.U64:
  +max_pos = P.U64.sub(in_len, w)
  +prev_pos = {P.U64{0, 0} : P.U64}
  +step = {P.U64{0, 0} : P.U64}
  +o = {P.U64{0, 0} : P.U64}
  wsola_stretch.while_145(U32.to_nat(65536), P.U64.is_lt(o, out_len), o, out_len, step, h, stretch_q16, max_pos, input_i16, prev_pos, search, in_len, out, w)

def wsola_stretch.while_143(_fuel_143: Nat, _cond: Bool, +z: P.U64, +out_len: P.U64, +out: List<&2, P.I32>, +in_len: P.U64, +w: P.U64, +h: P.U64, +stretch_q16: P.I64, +input_i16: List<&2, P.I32>, +search: P.U64) -> P.U64:
  match _fuel_143 _cond:
    case 0n _:
      wsola_stretch.while_exit_144(z, out_len, out, in_len, w, h, stretch_q16, input_i16, search)
    case 1n+_ False{}:
      wsola_stretch.while_exit_144(z, out_len, out, in_len, w, h, stretch_q16, input_i16, search)
    case 1n+_fuel_143 True{}:
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(z)), P.I32.from_u32(0))
      +z = P.U64.add(z, {P.U64{0, 1} : P.U64})
      wsola_stretch.while_143(_fuel_143, P.U64.is_lt(z, out_len), z, out_len, out, in_len, w, h, stretch_q16, input_i16, search)

def wsola_stretch.if_142(cond: Bool, +out_len: P.U64, +out: List<&2, P.I32>, +in_len: P.U64, +w: P.U64, +h: P.U64, +stretch_q16: P.I64, +input_i16: List<&2, P.I32>, +search: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +z = {P.U64{0, 0} : P.U64}
      wsola_stretch.while_143(U32.to_nat(65536), P.U64.is_lt(z, out_len), z, out_len, out, in_len, w, h, stretch_q16, input_i16, search)

def wsola_stretch.if_140(cond: Bool, +w: P.U64, +in_len: P.U64, +stretch_q16: P.I64, +out: List<&2, P.I32>, +input_i16: List<&2, P.I32>, +search: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +h = P.U64.div(w, {P.U64{0, 2} : P.U64})
      +want = P.I64.div(P.I64.mul(P.I64.from_u64(in_len), stretch_q16), {P.I64{0, 65536} : P.I64})
      +out_len = wsola_stretch.if_141(P.I64.is_lt(want, P.I64.from_u64(P.U64.from_u32(P.List.len_u32(P.I32, out)))), want, out)
      wsola_stretch.if_142(P.U64.is_eq(out_len, {P.U64{0, 0} : P.U64}), out_len, out, in_len, w, h, stretch_q16, input_i16, search)

def wsola_stretch.if_139(cond: Bool, +window: P.U64, +in_len: P.U64, +stretch_q16: P.I64, +out: List<&2, P.I32>, +input_i16: List<&2, P.I32>, +search: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +w = wsola_window(window, in_len)
      wsola_stretch.if_140(P.U64.is_eq(w, {P.U64{0, 0} : P.U64}), w, in_len, stretch_q16, out, input_i16, search)

def wsola_stretch(+input_i16: List<&2, P.I32>, +out: List<&2, P.I32>, +stretch_q16: P.I64, +window: P.U64, +search: P.U64) -> P.U64:
  +in_len = P.U64.from_u32(P.List.len_u32(P.I32, input_i16))
  wsola_stretch.if_139(((P.U64.is_lt(in_len, {P.U64{0, 32} : P.U64}) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I32, out)), {P.U64{0, 0} : P.U64})) || P.I64.is_le(stretch_q16, {P.I64{0, 0} : P.I64})), window, in_len, stretch_q16, out, input_i16, search)
