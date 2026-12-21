import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_core/random.bend as C_remotion_core_random
import ../remotion_render/audio.bend as C_remotion_render_audio

def soft_clip_i16.if_2(cond: Bool, +lim: P.I64) -> P.I32:
  match cond:
    case True{}:
      +ex = P.I64.sub(P.I64.neg(lim), {P.I64{0, 24576} : P.I64})
      P.I64.to_i32(P.I64.neg(P.I64.add({P.I64{0, 24576} : P.I64}, P.I64.div(P.I64.mul(ex, {P.I64{0, 8191} : P.I64}), P.I64.add({P.I64{0, 24576} : P.I64}, ex)))))
    case False{}:
      P.I64.to_i32(lim)

def soft_clip_i16.if_1(cond: Bool, +lim: P.I64) -> P.I32:
  match cond:
    case True{}:
      +ex = P.I64.sub(lim, {P.I64{0, 24576} : P.I64})
      P.I64.to_i32(P.I64.add({P.I64{0, 24576} : P.I64}, P.I64.div(P.I64.mul(ex, {P.I64{0, 8191} : P.I64}), P.I64.add({P.I64{0, 24576} : P.I64}, ex))))
    case False{}:
      soft_clip_i16.if_2(P.I64.is_lt(lim, {P.I64{4294967295, 4294942720} : P.I64}), lim)

def soft_clip_i16(+x: P.I64) -> P.I32:
  +lim = C_remotion_animate_fixed.clamp_i64(x, {P.I64{4294967295, 4294918144} : P.I64}, {P.I64{0, 49152} : P.I64})
  soft_clip_i16.if_1(P.I64.is_gt(lim, {P.I64{0, 24576} : P.I64}), lim)

def osc_tri_q16.if_4(cond: Bool, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub({P.I64{0, 131072} : P.I64}, P.I64.mul(p, {P.I64{0, 4} : P.I64}))
    case False{}:
      P.I64.sub(P.I64.mul(p, {P.I64{0, 4} : P.I64}), {P.I64{0, 262144} : P.I64})

def osc_tri_q16.if_3(cond: Bool, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul(p, {P.I64{0, 4} : P.I64})
    case False{}:
      osc_tri_q16.if_4(P.I64.is_lt(p, {P.I64{0, 49152} : P.I64}), p)

def osc_tri_q16(+phase: P.I64) -> P.I64:
  +p = P.I64.mod(P.I64.add(P.I64.mod(phase, C_remotion_animate_trig.TURN_Q16()), C_remotion_animate_trig.TURN_Q16()), C_remotion_animate_trig.TURN_Q16())
  osc_tri_q16.if_3(P.I64.is_lt(p, {P.I64{0, 16384} : P.I64}), p)

def chord_freqs.if_8(cond: Bool) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup4{{P.I64{0, 165} : P.I64}, {P.I64{0, 220} : P.I64}, {P.I64{0, 277} : P.I64}, {P.I64{0, 330} : P.I64}}
    case False{}:
      P.Tup4{{P.I64{0, 165} : P.I64}, {P.I64{0, 208} : P.I64}, {P.I64{0, 247} : P.I64}, {P.I64{0, 330} : P.I64}}

def chord_freqs.if_7(cond: Bool, +bar: U32) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup4{{P.I64{0, 147} : P.I64}, {P.I64{0, 220} : P.I64}, {P.I64{0, 277} : P.I64}, {P.I64{0, 370} : P.I64}}
    case False{}:
      chord_freqs.if_8(U32.is_eq(bar, {2 : U32}))

def chord_freqs.if_6(cond: Bool, +bar: U32) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup4{{P.I64{0, 185} : P.I64}, {P.I64{0, 220} : P.I64}, {P.I64{0, 277} : P.I64}, {P.I64{0, 330} : P.I64}}
    case False{}:
      chord_freqs.if_7(U32.is_eq(bar, {1 : U32}), bar)

def chord_freqs.if_5(cond: Bool, +frame: U32) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup4{{P.I64{0, 220} : P.I64}, {P.I64{0, 277} : P.I64}, {P.I64{0, 330} : P.I64}, {P.I64{0, 415} : P.I64}}
    case False{}:
      +bar = ((frame / {60 : U32} : U32) % {4 : U32} : U32)
      chord_freqs.if_6(U32.is_eq(bar, {0 : U32}), bar)

def chord_freqs(+frame: U32) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  chord_freqs.if_5(U32.is_ge(frame, {495 : U32}), frame)

def eval_pad_stereo.if_13(cond: Bool, +frame: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u32(({540 : U32} - frame : U32))
    case False{}:
      {P.I64{0, 0} : P.I64}

def eval_pad_stereo.if_12(cond: Bool, +frame: U32) -> P.I64:
  match cond:
    case True{}:
      +rem = eval_pad_stereo.if_13(U32.is_lt(frame, {540 : U32}), frame)
      P.I64.mul(rem, {P.I64{0, 280} : P.I64})
    case False{}:
      {P.I64{0, 4800} : P.I64}

def eval_pad_stereo.if_11(cond: Bool, +frame: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 2600} : P.I64}
    case False{}:
      eval_pad_stereo.if_12(U32.is_ge(frame, {522 : U32}), frame)

def eval_pad_stereo.if_10(cond: Bool, +frame: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.add({P.I64{0, 1800} : P.I64}, P.I64.mul(P.I64.from_u32(frame), {P.I64{0, 32} : P.I64}))
    case False{}:
      eval_pad_stereo.if_11((U32.is_ge(frame, {452 : U32}) && U32.is_lt(frame, {495 : U32})), frame)

def eval_pad_stereo.unpack_9(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +sample_idx: P.I64, +sr: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup4{+f0, +f1, +f2, +f3}:
      +p0 = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, f0), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +p1 = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, f1), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +p2 = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, f2), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +p3 = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, f3), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +det = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, {P.I64{0, 3} : P.I64}), P.I64.mul(sr, {P.I64{0, 2} : P.I64})), C_remotion_animate_trig.TURN_Q16()), P.I64.mul(sr, {P.I64{0, 2} : P.I64}))
      +l = P.I64.div(P.I64.add(P.I64.add(P.I64.add(C_remotion_animate_trig.sin_q16(p0), osc_tri_q16(P.I64.add(p1, det))), C_remotion_animate_trig.sin_q16(P.I64.sub(p2, det))), C_remotion_animate_trig.sin_q16(p3)), {P.I64{0, 4} : P.I64})
      +r = P.I64.div(P.I64.add(P.I64.add(P.I64.add(C_remotion_animate_trig.sin_q16(P.I64.sub(p0, det)), osc_tri_q16(p1)), C_remotion_animate_trig.sin_q16(P.I64.add(p2, det))), C_remotion_animate_trig.sin_q16(P.I64.add(p3, det))), {P.I64{0, 4} : P.I64})
      +gain = eval_pad_stereo.if_10(U32.is_lt(frame, {90 : U32}), frame)
      P.Tup2{P.I64.div(P.I64.mul(l, gain), C_remotion_animate_fixed.SCALE()), P.I64.div(P.I64.mul(r, gain), C_remotion_animate_fixed.SCALE())}

def eval_pad_stereo(+sample_idx: P.I64, +sr: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  eval_pad_stereo.unpack_9(chord_freqs(frame), sample_idx, sr, frame)

def eval_drums_sample.if_15(cond: Bool, +bpm: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 124} : P.I64}
    case False{}:
      bpm

def eval_drums_sample.if_19(cond: Bool, +in_sub: P.I64, +sample_idx: P.I64, +hat: P.I64, +n: P.I64, +env: P.I64, +kick: P.I64, +clap: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +env = P.I64.sub({P.I64{0, 1200} : P.I64}, in_sub)
      +n = P.I64.sub(P.I64.from_u32(U32.and(C_remotion_core_random.random_u32((P.I64.to_u32(sample_idx) * {2654435761 : U32} : U32)), {65535 : U32})), {P.I64{0, 32768} : P.I64})
      +hat = P.I64.div(P.I64.mul(P.I64.mul(n, env), {P.I64{0, 2200} : P.I64}), P.I64.mul({P.I64{0, 1200} : P.I64}, {P.I64{0, 32768} : P.I64}))
      P.Tup2{P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 11} : P.I64}), {P.I64{0, 10} : P.I64})), P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 9} : P.I64}), {P.I64{0, 10} : P.I64}))}
    case False{}:
      P.Tup2{P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 11} : P.I64}), {P.I64{0, 10} : P.I64})), P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 9} : P.I64}), {P.I64{0, 10} : P.I64}))}

def eval_drums_sample.if_20(cond: Bool, +in_sub: P.I64, +sample_idx: P.I64, +hat: P.I64, +env: P.I64, +kick: P.I64, +clap: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +env = P.I64.sub({P.I64{0, 1200} : P.I64}, in_sub)
      +n = P.I64.sub(P.I64.from_u32(U32.and(C_remotion_core_random.random_u32((P.I64.to_u32(sample_idx) * {2654435761 : U32} : U32)), {65535 : U32})), {P.I64{0, 32768} : P.I64})
      +hat = P.I64.div(P.I64.mul(P.I64.mul(n, env), {P.I64{0, 2200} : P.I64}), P.I64.mul({P.I64{0, 1200} : P.I64}, {P.I64{0, 32768} : P.I64}))
      P.Tup2{P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 11} : P.I64}), {P.I64{0, 10} : P.I64})), P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 9} : P.I64}), {P.I64{0, 10} : P.I64}))}
    case False{}:
      P.Tup2{P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 11} : P.I64}), {P.I64{0, 10} : P.I64})), P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 9} : P.I64}), {P.I64{0, 10} : P.I64}))}

def eval_drums_sample.if_18(cond: Bool, +in_beat: P.I64, +sample_idx: P.I64, +clap: P.I64, +env: P.I64, +spb: P.I64, +kick: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +env = P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 3800} : P.I64}, in_beat), P.I64.sub({P.I64{0, 3800} : P.I64}, in_beat)), {P.I64{0, 3800} : P.I64})
      +n = P.I64.sub(P.I64.from_u32(U32.and(C_remotion_core_random.random_u32((P.I64.to_u32(sample_idx) * {1103515245 : U32} : U32)), {65535 : U32})), {P.I64{0, 32768} : P.I64})
      +clap = P.I64.div(P.I64.mul(P.I64.mul(n, env), {P.I64{0, 4400} : P.I64}), P.I64.mul({P.I64{0, 3800} : P.I64}, {P.I64{0, 32768} : P.I64}))
      +in_sub = P.I64.mod(sample_idx, P.I64.add(P.I64.div(spb, {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
      +hat = {P.I64{0, 0} : P.I64}
      eval_drums_sample.if_19(P.I64.is_lt(in_sub, {P.I64{0, 1200} : P.I64}), in_sub, sample_idx, hat, n, env, kick, clap)
    case False{}:
      +in_sub = P.I64.mod(sample_idx, P.I64.add(P.I64.div(spb, {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
      +hat = {P.I64{0, 0} : P.I64}
      eval_drums_sample.if_20(P.I64.is_lt(in_sub, {P.I64{0, 1200} : P.I64}), in_sub, sample_idx, hat, env, kick, clap)

def eval_drums_sample.if_22(cond: Bool, +in_sub: P.I64, +sample_idx: P.I64, +hat: P.I64, +n: P.I64, +env: P.I64, +kick: P.I64, +clap: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +env = P.I64.sub({P.I64{0, 1200} : P.I64}, in_sub)
      +n = P.I64.sub(P.I64.from_u32(U32.and(C_remotion_core_random.random_u32((P.I64.to_u32(sample_idx) * {2654435761 : U32} : U32)), {65535 : U32})), {P.I64{0, 32768} : P.I64})
      +hat = P.I64.div(P.I64.mul(P.I64.mul(n, env), {P.I64{0, 2200} : P.I64}), P.I64.mul({P.I64{0, 1200} : P.I64}, {P.I64{0, 32768} : P.I64}))
      P.Tup2{P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 11} : P.I64}), {P.I64{0, 10} : P.I64})), P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 9} : P.I64}), {P.I64{0, 10} : P.I64}))}
    case False{}:
      P.Tup2{P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 11} : P.I64}), {P.I64{0, 10} : P.I64})), P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 9} : P.I64}), {P.I64{0, 10} : P.I64}))}

def eval_drums_sample.if_23(cond: Bool, +in_sub: P.I64, +sample_idx: P.I64, +hat: P.I64, +kick: P.I64, +clap: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +env = P.I64.sub({P.I64{0, 1200} : P.I64}, in_sub)
      +n = P.I64.sub(P.I64.from_u32(U32.and(C_remotion_core_random.random_u32((P.I64.to_u32(sample_idx) * {2654435761 : U32} : U32)), {65535 : U32})), {P.I64{0, 32768} : P.I64})
      +hat = P.I64.div(P.I64.mul(P.I64.mul(n, env), {P.I64{0, 2200} : P.I64}), P.I64.mul({P.I64{0, 1200} : P.I64}, {P.I64{0, 32768} : P.I64}))
      P.Tup2{P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 11} : P.I64}), {P.I64{0, 10} : P.I64})), P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 9} : P.I64}), {P.I64{0, 10} : P.I64}))}
    case False{}:
      P.Tup2{P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 11} : P.I64}), {P.I64{0, 10} : P.I64})), P.I64.add(P.I64.add(kick, clap), P.I64.div(P.I64.mul(hat, {P.I64{0, 9} : P.I64}), {P.I64{0, 10} : P.I64}))}

def eval_drums_sample.if_21(cond: Bool, +in_beat: P.I64, +sample_idx: P.I64, +clap: P.I64, +spb: P.I64, +kick: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +env = P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 3800} : P.I64}, in_beat), P.I64.sub({P.I64{0, 3800} : P.I64}, in_beat)), {P.I64{0, 3800} : P.I64})
      +n = P.I64.sub(P.I64.from_u32(U32.and(C_remotion_core_random.random_u32((P.I64.to_u32(sample_idx) * {1103515245 : U32} : U32)), {65535 : U32})), {P.I64{0, 32768} : P.I64})
      +clap = P.I64.div(P.I64.mul(P.I64.mul(n, env), {P.I64{0, 4400} : P.I64}), P.I64.mul({P.I64{0, 3800} : P.I64}, {P.I64{0, 32768} : P.I64}))
      +in_sub = P.I64.mod(sample_idx, P.I64.add(P.I64.div(spb, {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
      +hat = {P.I64{0, 0} : P.I64}
      eval_drums_sample.if_22(P.I64.is_lt(in_sub, {P.I64{0, 1200} : P.I64}), in_sub, sample_idx, hat, n, env, kick, clap)
    case False{}:
      +in_sub = P.I64.mod(sample_idx, P.I64.add(P.I64.div(spb, {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}))
      +hat = {P.I64{0, 0} : P.I64}
      eval_drums_sample.if_23(P.I64.is_lt(in_sub, {P.I64{0, 1200} : P.I64}), in_sub, sample_idx, hat, kick, clap)

def eval_drums_sample.if_17(cond: Bool, +in_beat: P.I64, +sr: P.I64, +kick: P.I64, +beat_idx: P.I64, +sample_idx: P.I64, +spb: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +env = P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 6600} : P.I64}, in_beat), P.I64.sub({P.I64{0, 6600} : P.I64}, in_beat)), {P.I64{0, 6600} : P.I64})
      +k_phase = P.I64.div(P.I64.mul(P.I64.mul(in_beat, P.I64.add({P.I64{0, 52} : P.I64}, P.I64.div(P.I64.mul(env, {P.I64{0, 105} : P.I64}), {P.I64{0, 6600} : P.I64}))), C_remotion_animate_trig.TURN_Q16()), sr)
      +kick = P.I64.div(P.I64.mul(P.I64.mul(C_remotion_animate_trig.sin_q16(k_phase), env), {P.I64{0, 13500} : P.I64}), P.I64.mul({P.I64{0, 6600} : P.I64}, C_remotion_animate_fixed.SCALE()))
      +clap = {P.I64{0, 0} : P.I64}
      eval_drums_sample.if_18((P.I64.is_eq(P.I64.and(beat_idx, {P.I64{0, 1} : P.I64}), {P.I64{0, 1} : P.I64}) && P.I64.is_lt(in_beat, {P.I64{0, 3800} : P.I64})), in_beat, sample_idx, clap, env, spb, kick)
    case False{}:
      +clap = {P.I64{0, 0} : P.I64}
      eval_drums_sample.if_21((P.I64.is_eq(P.I64.and(beat_idx, {P.I64{0, 1} : P.I64}), {P.I64{0, 1} : P.I64}) && P.I64.is_lt(in_beat, {P.I64{0, 3800} : P.I64})), in_beat, sample_idx, clap, spb, kick)

def eval_drums_sample.if_16(cond: Bool, +sample_idx: P.I64, +spb: P.I64, +sr: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +beat_idx = P.I64.div(sample_idx, spb)
      +in_beat = P.I64.mod(sample_idx, spb)
      +kick = {P.I64{0, 0} : P.I64}
      eval_drums_sample.if_17(P.I64.is_lt(in_beat, {P.I64{0, 6600} : P.I64}), in_beat, sr, kick, beat_idx, sample_idx, spb)

def eval_drums_sample.if_14(cond: Bool, +sr: P.I64, +bpm: P.I64, +sample_idx: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +spb = P.I64.div(P.I64.mul(sr, {P.I64{0, 60} : P.I64}), eval_drums_sample.if_15(P.I64.is_lt(bpm, {P.I64{0, 60} : P.I64}), bpm))
      eval_drums_sample.if_16(P.I64.is_le(spb, {P.I64{0, 0} : P.I64}), sample_idx, spb, sr)

def eval_drums_sample(+sample_idx: P.I64, +sr: P.I64, +bpm: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  eval_drums_sample.if_14((U32.is_lt(frame, {90 : U32}) || U32.is_ge(frame, {452 : U32})), sr, bpm, sample_idx)

def eval_storm_fx.if_25(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 4200} : P.I64}
    case False{}:
      {P.I64{0, 2200} : P.I64}

def eval_storm_fx.if_26(cond: Bool, +frame: U32, +sample_idx: P.I64, +sr: P.I64, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +rem = P.I64.from_u32(({492 : U32} - frame : U32))
      +th_p = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, {P.I64{0, 46} : P.I64}), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +th_p2 = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, {P.I64{0, 63} : P.I64}), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +th = P.I64.div(P.I64.mul(P.I64.mul(P.I64.add(C_remotion_animate_trig.sin_q16(th_p), C_remotion_animate_trig.sin_q16(th_p2)), rem), {P.I64{0, 280} : P.I64}), C_remotion_animate_fixed.SCALE())
      +out_l = P.I64.add(out_l, th)
      +out_r = P.I64.add(out_r, th)
      P.Tup2{out_l, out_r}
    case False{}:
      P.Tup2{out_l, out_r}

def eval_storm_fx.if_24(cond: Bool, +sample_idx: P.I64, +frame: U32, +sr: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +n_l = P.I64.sub(P.I64.from_u32(U32.and(C_remotion_core_random.random_u32(((P.I64.to_u32(sample_idx) * {1664525 : U32} : U32) + {1 : U32} : U32)), {65535 : U32})), {P.I64{0, 32768} : P.I64})
      +n_r = P.I64.sub(P.I64.from_u32(U32.and(C_remotion_core_random.random_u32(((P.I64.to_u32(sample_idx) * {22695477 : U32} : U32) + {7 : U32} : U32)), {65535 : U32})), {P.I64{0, 32768} : P.I64})
      +rain_gain = eval_storm_fx.if_25(U32.is_ge(frame, {466 : U32}))
      +out_l = P.I64.div(P.I64.mul(n_l, rain_gain), {P.I64{0, 32768} : P.I64})
      +out_r = P.I64.div(P.I64.mul(n_r, rain_gain), {P.I64{0, 32768} : P.I64})
      eval_storm_fx.if_26((U32.is_ge(frame, {466 : U32}) && U32.is_lt(frame, {492 : U32})), frame, sample_idx, sr, out_l, out_r)

def eval_storm_fx(+sample_idx: P.I64, +sr: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  eval_storm_fx.if_24((U32.is_lt(frame, {452 : U32}) || U32.is_ge(frame, {495 : U32})), sample_idx, frame, sr)

def eval_arp_and_fx.if_29(cond: Bool, +bpm: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 124} : P.I64}
    case False{}:
      bpm

def eval_arp_and_fx.if_31(cond: Bool, +in_st: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub({P.I64{0, 5200} : P.I64}, in_st)
    case False{}:
      {P.I64{0, 0} : P.I64}

def eval_arp_and_fx.unpack_33(tup: P.Tup2<P.I64, P.I64>, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sl, +sr_v}:
      P.Tup2{P.I64.add(out_l, sl), P.I64.add(out_r, sr_v)}

def eval_arp_and_fx.unpack_34(tup: P.Tup2<P.I64, P.I64>, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sl, +sr_v}:
      P.Tup2{P.I64.add(out_l, sl), P.I64.add(out_r, sr_v)}

def eval_arp_and_fx.if_32(cond: Bool, +out_l: P.I64, +sig: P.I64, +out_r: P.I64, +sample_idx: P.I64, +sr: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +out_l = P.I64.add(out_l, sig)
      +out_r = P.I64.add(out_r, P.I64.div(P.I64.mul(sig, {P.I64{0, 6} : P.I64}), {P.I64{0, 10} : P.I64}))
      eval_arp_and_fx.unpack_33(eval_storm_fx(sample_idx, sr, frame), out_l, out_r)
    case False{}:
      +out_l = P.I64.add(out_l, P.I64.div(P.I64.mul(sig, {P.I64{0, 6} : P.I64}), {P.I64{0, 10} : P.I64}))
      +out_r = P.I64.add(out_r, sig)
      eval_arp_and_fx.unpack_34(eval_storm_fx(sample_idx, sr, frame), out_l, out_r)

def eval_arp_and_fx.unpack_35(tup: P.Tup2<P.I64, P.I64>, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sl, +sr_v}:
      P.Tup2{P.I64.add(out_l, sl), P.I64.add(out_r, sr_v)}

def eval_arp_and_fx.if_30(cond: Bool, +sample_idx: P.I64, +step_len: P.I64, +f: P.I64, +sr: P.I64, +p: P.I64, +out_l: P.I64, +out_r: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +st = P.I64.mod(P.I64.div(sample_idx, step_len), {P.I64{0, 8} : P.I64})
      +in_st = P.I64.mod(sample_idx, step_len)
      +notes = {Con{{P.I64{0, 440} : P.I64}, Con{{P.I64{0, 554} : P.I64}, Con{{P.I64{0, 659} : P.I64}, Con{{P.I64{0, 880} : P.I64}, Con{{P.I64{0, 740} : P.I64}, Con{{P.I64{0, 659} : P.I64}, Con{{P.I64{0, 554} : P.I64}, Con{{P.I64{0, 494} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}} : List<&2, P.I64>}
      +f = P.List.get_i64(notes, P.U64.to_u32(P.I64.to_u64(st)))
      +decay = eval_arp_and_fx.if_31(P.I64.is_lt(in_st, {P.I64{0, 5200} : P.I64}), in_st)
      +p = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, f), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +sig = P.I64.div(P.I64.mul(P.I64.mul(C_remotion_animate_trig.sin_q16(p), decay), {P.I64{0, 3600} : P.I64}), P.I64.mul({P.I64{0, 5200} : P.I64}, C_remotion_animate_fixed.SCALE()))
      eval_arp_and_fx.if_32(P.I64.is_eq(P.I64.and(st, {P.I64{0, 1} : P.I64}), {P.I64{0, 0} : P.I64}), out_l, sig, out_r, sample_idx, sr, frame)
    case False{}:
      eval_arp_and_fx.unpack_35(eval_storm_fx(sample_idx, sr, frame), out_l, out_r)

def eval_arp_and_fx.unpack_36(tup: P.Tup2<P.I64, P.I64>, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sl, +sr_v}:
      P.Tup2{P.I64.add(out_l, sl), P.I64.add(out_r, sr_v)}

def eval_arp_and_fx.if_28(cond: Bool, +sr: P.I64, +bpm: P.I64, +sample_idx: P.I64, +f: P.I64, +p: P.I64, +out_l: P.I64, +out_r: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +step_len = P.I64.div(P.I64.mul(sr, {P.I64{0, 15} : P.I64}), eval_arp_and_fx.if_29(P.I64.is_lt(bpm, {P.I64{0, 60} : P.I64}), bpm))
      eval_arp_and_fx.if_30(P.I64.is_gt(step_len, {P.I64{0, 0} : P.I64}), sample_idx, step_len, f, sr, p, out_l, out_r, frame)
    case False{}:
      eval_arp_and_fx.unpack_36(eval_storm_fx(sample_idx, sr, frame), out_l, out_r)

def eval_arp_and_fx.if_38(cond: Bool, +bpm: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 124} : P.I64}
    case False{}:
      bpm

def eval_arp_and_fx.if_40(cond: Bool, +in_st: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub({P.I64{0, 5200} : P.I64}, in_st)
    case False{}:
      {P.I64{0, 0} : P.I64}

def eval_arp_and_fx.unpack_42(tup: P.Tup2<P.I64, P.I64>, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sl, +sr_v}:
      P.Tup2{P.I64.add(out_l, sl), P.I64.add(out_r, sr_v)}

def eval_arp_and_fx.unpack_43(tup: P.Tup2<P.I64, P.I64>, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sl, +sr_v}:
      P.Tup2{P.I64.add(out_l, sl), P.I64.add(out_r, sr_v)}

def eval_arp_and_fx.if_41(cond: Bool, +out_l: P.I64, +sig: P.I64, +out_r: P.I64, +sample_idx: P.I64, +sr: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +out_l = P.I64.add(out_l, sig)
      +out_r = P.I64.add(out_r, P.I64.div(P.I64.mul(sig, {P.I64{0, 6} : P.I64}), {P.I64{0, 10} : P.I64}))
      eval_arp_and_fx.unpack_42(eval_storm_fx(sample_idx, sr, frame), out_l, out_r)
    case False{}:
      +out_l = P.I64.add(out_l, P.I64.div(P.I64.mul(sig, {P.I64{0, 6} : P.I64}), {P.I64{0, 10} : P.I64}))
      +out_r = P.I64.add(out_r, sig)
      eval_arp_and_fx.unpack_43(eval_storm_fx(sample_idx, sr, frame), out_l, out_r)

def eval_arp_and_fx.unpack_44(tup: P.Tup2<P.I64, P.I64>, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sl, +sr_v}:
      P.Tup2{P.I64.add(out_l, sl), P.I64.add(out_r, sr_v)}

def eval_arp_and_fx.if_39(cond: Bool, +sample_idx: P.I64, +step_len: P.I64, +sr: P.I64, +out_l: P.I64, +out_r: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +st = P.I64.mod(P.I64.div(sample_idx, step_len), {P.I64{0, 8} : P.I64})
      +in_st = P.I64.mod(sample_idx, step_len)
      +notes = {Con{{P.I64{0, 440} : P.I64}, Con{{P.I64{0, 554} : P.I64}, Con{{P.I64{0, 659} : P.I64}, Con{{P.I64{0, 880} : P.I64}, Con{{P.I64{0, 740} : P.I64}, Con{{P.I64{0, 659} : P.I64}, Con{{P.I64{0, 554} : P.I64}, Con{{P.I64{0, 494} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}} : List<&2, P.I64>}
      +f = P.List.get_i64(notes, P.U64.to_u32(P.I64.to_u64(st)))
      +decay = eval_arp_and_fx.if_40(P.I64.is_lt(in_st, {P.I64{0, 5200} : P.I64}), in_st)
      +p = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, f), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +sig = P.I64.div(P.I64.mul(P.I64.mul(C_remotion_animate_trig.sin_q16(p), decay), {P.I64{0, 3600} : P.I64}), P.I64.mul({P.I64{0, 5200} : P.I64}, C_remotion_animate_fixed.SCALE()))
      eval_arp_and_fx.if_41(P.I64.is_eq(P.I64.and(st, {P.I64{0, 1} : P.I64}), {P.I64{0, 0} : P.I64}), out_l, sig, out_r, sample_idx, sr, frame)
    case False{}:
      eval_arp_and_fx.unpack_44(eval_storm_fx(sample_idx, sr, frame), out_l, out_r)

def eval_arp_and_fx.unpack_45(tup: P.Tup2<P.I64, P.I64>, +out_l: P.I64, +out_r: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+sl, +sr_v}:
      P.Tup2{P.I64.add(out_l, sl), P.I64.add(out_r, sr_v)}

def eval_arp_and_fx.if_37(cond: Bool, +sr: P.I64, +bpm: P.I64, +sample_idx: P.I64, +out_l: P.I64, +out_r: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +step_len = P.I64.div(P.I64.mul(sr, {P.I64{0, 15} : P.I64}), eval_arp_and_fx.if_38(P.I64.is_lt(bpm, {P.I64{0, 60} : P.I64}), bpm))
      eval_arp_and_fx.if_39(P.I64.is_gt(step_len, {P.I64{0, 0} : P.I64}), sample_idx, step_len, sr, out_l, out_r, frame)
    case False{}:
      eval_arp_and_fx.unpack_45(eval_storm_fx(sample_idx, sr, frame), out_l, out_r)

def eval_arp_and_fx.if_27(cond: Bool, +frame: U32, +sample_idx: P.I64, +sr: P.I64, +out_l: P.I64, +out_r: P.I64, +bpm: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +prog = P.I64.div(P.I64.mul(P.I64.from_u32((frame - {74 : U32} : U32)), {P.I64{0, 256} : P.I64}), {P.I64{0, 16} : P.I64})
      +f = P.I64.add({P.I64{0, 140} : P.I64}, P.I64.mul(prog, {P.I64{0, 3} : P.I64}))
      +p = P.I64.div(P.I64.mul(P.I64.mod(P.I64.mul(sample_idx, f), sr), C_remotion_animate_trig.TURN_Q16()), sr)
      +rise = P.I64.div(P.I64.mul(P.I64.mul(C_remotion_animate_trig.sin_q16(p), prog), {P.I64{0, 24} : P.I64}), C_remotion_animate_fixed.SCALE())
      +out_l = P.I64.add(out_l, rise)
      +out_r = P.I64.add(out_r, rise)
      eval_arp_and_fx.if_28(((U32.is_ge(frame, {248 : U32}) && U32.is_lt(frame, {295 : U32})) || (U32.is_ge(frame, {345 : U32}) && U32.is_lt(frame, {452 : U32}))), sr, bpm, sample_idx, f, p, out_l, out_r, frame)
    case False{}:
      eval_arp_and_fx.if_37(((U32.is_ge(frame, {248 : U32}) && U32.is_lt(frame, {295 : U32})) || (U32.is_ge(frame, {345 : U32}) && U32.is_lt(frame, {452 : U32}))), sr, bpm, sample_idx, out_l, out_r, frame)

def eval_arp_and_fx(+sample_idx: P.I64, +sr: P.I64, +bpm: P.I64, +frame: U32) -> P.Tup2<P.I64, P.I64>:
  +out_l = {P.I64{0, 0} : P.I64}
  +out_r = {P.I64{0, 0} : P.I64}
  eval_arp_and_fx.if_27((U32.is_ge(frame, {74 : U32}) && U32.is_lt(frame, {90 : U32})), frame, sample_idx, sr, out_l, out_r, bpm)

def render_cinema_score_frame.if_47(cond: Bool, +spf: P.U64, +max_f: P.U64) -> P.U64:
  match cond:
    case True{}:
      spf
    case False{}:
      max_f

def render_cinema_score_frame.while_exit_49(+s: P.U64, +count: P.U64, +out_stereo: List<&2, P.I32>, +base_s: P.I64, +sr_i: P.I64, +frame: U32, +bpm_i: P.I64, +lp_l: P.I64, +lp_r: P.I64, +vol: P.I64) -> Unit:
  Unit{}

@unsafe def render_cinema_score_frame.if_54(cond: Bool, +lp_l: P.I64, +raw_l: P.I64, +lp_r: P.I64, +raw_r: P.I64, +vol: P.I64, +out_stereo: List<&2, P.I32>, +idx: P.U64, +s: P.U64, +count: P.U64, +_fuel_48: Nat, +base_s: P.I64, +sr_i: P.I64, +frame: U32, +bpm_i: P.I64) -> Unit:
  match cond:
    case True{}:
      +lp_l = raw_l
      +lp_r = raw_r
      +sl = soft_clip_i16(P.I64.div(P.I64.mul(lp_l, vol), {P.I64{0, 100} : P.I64}))
      +sr_out = soft_clip_i16(P.I64.div(P.I64.mul(lp_r, vol), {P.I64{0, 100} : P.I64}))
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(idx)), C_remotion_render_audio.mix_clamp_i16(P.List.get_i32(out_stereo, P.U64.to_u32(idx)), sl))
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), C_remotion_render_audio.mix_clamp_i16(P.List.get_i32(out_stereo, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), sr_out))
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      render_cinema_score_frame.while_48(_fuel_48, P.U64.is_lt(s, count), s, count, out_stereo, base_s, sr_i, frame, bpm_i, lp_l, lp_r, vol)
    case False{}:
      +lp_l = P.I64.add(lp_l, P.I64.sar(P.I64.sub(raw_l, lp_l), {1 : U32}))
      +lp_r = P.I64.add(lp_r, P.I64.sar(P.I64.sub(raw_r, lp_r), {1 : U32}))
      +sl = soft_clip_i16(P.I64.div(P.I64.mul(lp_l, vol), {P.I64{0, 100} : P.I64}))
      +sr_out = soft_clip_i16(P.I64.div(P.I64.mul(lp_r, vol), {P.I64{0, 100} : P.I64}))
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(idx)), C_remotion_render_audio.mix_clamp_i16(P.List.get_i32(out_stereo, P.U64.to_u32(idx)), sl))
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), C_remotion_render_audio.mix_clamp_i16(P.List.get_i32(out_stereo, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), sr_out))
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      render_cinema_score_frame.while_48(_fuel_48, P.U64.is_lt(s, count), s, count, out_stereo, base_s, sr_i, frame, bpm_i, lp_l, lp_r, vol)

def render_cinema_score_frame.unpack_53(tup: P.Tup2<P.I64, P.I64>, +pl: P.I64, +dl: P.I64, +pr: P.I64, +dr: P.I64, +s: P.U64, +lp_l: P.I64, +lp_r: P.I64, +vol: P.I64, +out_stereo: List<&2, P.I32>, +idx: P.U64, +count: P.U64, +_fuel_48: Nat, +base_s: P.I64, +sr_i: P.I64, +frame: U32, +bpm_i: P.I64) -> Unit:
  match tup:
    case P.Tup2{+al, +ar}:
      +raw_l = P.I64.add(P.I64.add(pl, dl), al)
      +raw_r = P.I64.add(P.I64.add(pr, dr), ar)
      render_cinema_score_frame.if_54(P.U64.is_eq(s, {P.U64{0, 0} : P.U64}), lp_l, raw_l, lp_r, raw_r, vol, out_stereo, idx, s, count, _fuel_48, base_s, sr_i, frame, bpm_i)

def render_cinema_score_frame.unpack_52(tup: P.Tup2<P.I64, P.I64>, +si: P.I64, +sr_i: P.I64, +bpm_i: P.I64, +frame: U32, +pl: P.I64, +pr: P.I64, +s: P.U64, +lp_l: P.I64, +lp_r: P.I64, +vol: P.I64, +out_stereo: List<&2, P.I32>, +idx: P.U64, +count: P.U64, +_fuel_48: Nat, +base_s: P.I64) -> Unit:
  match tup:
    case P.Tup2{+dl, +dr}:
      render_cinema_score_frame.unpack_53(eval_arp_and_fx(si, sr_i, bpm_i, frame), pl, dl, pr, dr, s, lp_l, lp_r, vol, out_stereo, idx, count, _fuel_48, base_s, sr_i, frame, bpm_i)

def render_cinema_score_frame.unpack_51(tup: P.Tup2<P.I64, P.I64>, +si: P.I64, +sr_i: P.I64, +bpm_i: P.I64, +frame: U32, +s: P.U64, +lp_l: P.I64, +lp_r: P.I64, +vol: P.I64, +out_stereo: List<&2, P.I32>, +idx: P.U64, +count: P.U64, +_fuel_48: Nat, +base_s: P.I64) -> Unit:
  match tup:
    case P.Tup2{+pl, +pr}:
      render_cinema_score_frame.unpack_52(eval_drums_sample(si, sr_i, bpm_i, frame), si, sr_i, bpm_i, frame, pl, pr, s, lp_l, lp_r, vol, out_stereo, idx, count, _fuel_48, base_s)

@unsafe def render_cinema_score_frame.if_50(cond: Bool, +base_s: P.I64, +s: P.U64, +sr_i: P.I64, +frame: U32, +bpm_i: P.I64, +lp_l: P.I64, +lp_r: P.I64, +vol: P.I64, +out_stereo: List<&2, P.I32>, +idx: P.U64, +count: P.U64, +_fuel_48: Nat) -> Unit:
  match cond:
    case True{}:
      +si = P.I64.add(base_s, P.I64.from_u64(s))
      render_cinema_score_frame.unpack_51(eval_pad_stereo(si, sr_i, frame), si, sr_i, bpm_i, frame, s, lp_l, lp_r, vol, out_stereo, idx, count, _fuel_48, base_s)
    case False{}:
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      render_cinema_score_frame.while_48(_fuel_48, P.U64.is_lt(s, count), s, count, out_stereo, base_s, sr_i, frame, bpm_i, lp_l, lp_r, vol)

@unsafe def render_cinema_score_frame.while_48(_fuel_48: Nat, _cond: Bool, +s: P.U64, +count: P.U64, +out_stereo: List<&2, P.I32>, +base_s: P.I64, +sr_i: P.I64, +frame: U32, +bpm_i: P.I64, +lp_l: P.I64, +lp_r: P.I64, +vol: P.I64) -> Unit:
  match _fuel_48 _cond:
    case 0n _:
      render_cinema_score_frame.while_exit_49(s, count, out_stereo, base_s, sr_i, frame, bpm_i, lp_l, lp_r, vol)
    case 1n+_ False{}:
      render_cinema_score_frame.while_exit_49(s, count, out_stereo, base_s, sr_i, frame, bpm_i, lp_l, lp_r, vol)
    case 1n+_fuel_48 True{}:
      +idx = P.U64.mul(s, {P.U64{0, 2} : P.U64})
      render_cinema_score_frame.if_50(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, out_stereo))), base_s, s, sr_i, frame, bpm_i, lp_l, lp_r, vol, out_stereo, idx, count, _fuel_48)

def render_cinema_score_frame.if_46(cond: Bool, +sample_rate: U32, +fps: U32, +out_stereo: List<&2, P.I32>, +bpm: U32, +vol_pct: U32, +frame: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +spf = P.U64.from_u32((sample_rate / fps : U32))
      +max_f = P.U64.div(P.U64.from_u32(P.List.len_u32(P.I32, out_stereo)), {P.U64{0, 2} : P.U64})
      +count = render_cinema_score_frame.if_47(P.U64.is_lt(spf, max_f), spf, max_f)
      +sr_i = P.I64.from_u32(sample_rate)
      +bpm_i = P.I64.from_u32(bpm)
      +vol = C_remotion_animate_fixed.clamp_i64(P.I64.from_u32(vol_pct), {P.I64{0, 0} : P.I64}, {P.I64{0, 150} : P.I64})
      +base_s = P.I64.mul(P.I64.from_u32(frame), P.I64.from_u64(spf))
      +lp_l = {P.I64{0, 0} : P.I64}
      +lp_r = {P.I64{0, 0} : P.I64}
      +s = {P.U64{0, 0} : P.U64}
      render_cinema_score_frame.while_48(U32.to_nat(65536), P.U64.is_lt(s, count), s, count, out_stereo, base_s, sr_i, frame, bpm_i, lp_l, lp_r, vol)

def render_cinema_score_frame(+frame: U32, +fps: U32, +sample_rate: U32, +bpm: U32, +vol_pct: U32, +out_stereo: List<&2, P.I32>) -> Unit:
  render_cinema_score_frame.if_46(((U32.is_eq(fps, {0 : U32}) || U32.is_eq(sample_rate, {0 : U32})) || U32.is_eq(vol_pct, {0 : U32})), sample_rate, fps, out_stereo, bpm, vol_pct, frame)
