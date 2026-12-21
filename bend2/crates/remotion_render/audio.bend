import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_core/random.bend as C_remotion_core_random

type AudioWaveform is Data:
  AudioWaveform.Sine{}
  AudioWaveform.Triangle{}
  AudioWaveform.Saw{}
  AudioWaveform.Noise{}

type AudioClip is Data:
  AudioClip{start_frame: U32, duration_frames: U32, freq_start_hz: U32, freq_end_hz: U32, amp: P.I32, fade_in_frames: U32, fade_out_frames: U32, waveform: AudioWaveform, pan_q16: P.I64}

def AudioClip.get_start_frame(s: AudioClip) -> U32:
  match s:
    case AudioClip{start_frame, _, _, _, _, _, _, _, _}:
      start_frame

def AudioClip.get_duration_frames(s: AudioClip) -> U32:
  match s:
    case AudioClip{_, duration_frames, _, _, _, _, _, _, _}:
      duration_frames

def AudioClip.get_freq_start_hz(s: AudioClip) -> U32:
  match s:
    case AudioClip{_, _, freq_start_hz, _, _, _, _, _, _}:
      freq_start_hz

def AudioClip.get_freq_end_hz(s: AudioClip) -> U32:
  match s:
    case AudioClip{_, _, _, freq_end_hz, _, _, _, _, _}:
      freq_end_hz

def AudioClip.get_amp(s: AudioClip) -> P.I32:
  match s:
    case AudioClip{_, _, _, _, amp, _, _, _, _}:
      amp

def AudioClip.get_fade_in_frames(s: AudioClip) -> U32:
  match s:
    case AudioClip{_, _, _, _, _, fade_in_frames, _, _, _}:
      fade_in_frames

def AudioClip.get_fade_out_frames(s: AudioClip) -> U32:
  match s:
    case AudioClip{_, _, _, _, _, _, fade_out_frames, _, _}:
      fade_out_frames

def AudioClip.get_waveform(s: AudioClip) -> AudioWaveform:
  match s:
    case AudioClip{_, _, _, _, _, _, _, waveform, _}:
      waveform

def AudioClip.get_pan_q16(s: AudioClip) -> P.I64:
  match s:
    case AudioClip{_, _, _, _, _, _, _, _, pan_q16}:
      pan_q16

def clamp_i16.if_2(cond: Bool, +val: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(32768))
    case False{}:
      P.I64.to_i32(val)

def clamp_i16.if_1(cond: Bool, +val: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(32767)
    case False{}:
      clamp_i16.if_2(P.I64.is_lt(val, {P.I64{4294967295, 4294934528} : P.I64}), val)

def clamp_i16(+val: P.I64) -> P.I32:
  clamp_i16.if_1(P.I64.is_gt(val, {P.I64{0, 32767} : P.I64}), val)

def synth_sample.if_4(cond: Bool, +amp: P.I32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 32767} : P.I64}
    case False{}:
      P.I64.from_i32(amp)

def synth_sample.if_6(cond: Bool, +sr_i: P.I64, +p4: P.I64, +clamped_amp: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(P.I64.sub(P.I64.mul({P.I64{0, 2} : P.I64}, sr_i), p4), clamped_amp), sr_i)
    case False{}:
      P.I64.div(P.I64.mul(P.I64.sub(p4, P.I64.mul({P.I64{0, 4} : P.I64}, sr_i)), clamped_amp), sr_i)

def synth_sample.if_5(cond: Bool, +p4: P.I64, +clamped_amp: P.I64, +sr_i: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(p4, clamped_amp), sr_i)
    case False{}:
      synth_sample.if_6(P.I64.is_lt(p4, P.I64.mul({P.I64{0, 3} : P.I64}, sr_i)), sr_i, p4, clamped_amp)

def synth_sample.if_3(cond: Bool, +amp: P.I32, +sample_rate: U32, +sample_idx: U32, +freq_hz: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      +clamped_amp = synth_sample.if_4(P.I32.is_gt(amp, P.I32.from_u32(32767)), amp)
      +sr = P.U64.from_u32(sample_rate)
      +phase = P.U64.mod(P.U64.mul(P.U64.from_u32(sample_idx), P.U64.from_u32(freq_hz)), sr)
      +sr_i = P.I64.from_u32(sample_rate)
      +p4 = P.I64.mul(P.I64.from_u64(phase), {P.I64{0, 4} : P.I64})
      +val = synth_sample.if_5(P.I64.is_lt(p4, sr_i), p4, clamped_amp, sr_i)
      clamp_i16(val)

def synth_sample(+sample_idx: U32, +sample_rate: U32, +freq_hz: U32, +amp: P.I32) -> P.I32:
  synth_sample.if_3(((U32.is_eq(sample_rate, {0 : U32}) || U32.is_eq(freq_hz, {0 : U32})) || P.I32.is_le(amp, P.I32.from_u32(0))), amp, sample_rate, sample_idx, freq_hz)

def mix_clamp_i16.if_8(cond: Bool, +sum: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(32768))
    case False{}:
      sum

def mix_clamp_i16.if_7(cond: Bool, +sum: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(32767)
    case False{}:
      mix_clamp_i16.if_8(P.I32.is_lt(sum, P.I32.neg(P.I32.from_u32(32768))), sum)

def mix_clamp_i16(+a: P.I32, +b: P.I32) -> P.I32:
  +sum = P.I32.add(a, b)
  mix_clamp_i16.if_7(P.I32.is_gt(sum, P.I32.from_u32(32767)), sum)

def eval_waveform.if_11(cond: Bool, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub({P.I64{0, 131072} : P.I64}, P.I64.mul(p, {P.I64{0, 4} : P.I64}))
    case False{}:
      P.I64.sub(P.I64.mul(p, {P.I64{0, 4} : P.I64}), {P.I64{0, 262144} : P.I64})

def eval_waveform.if_10(cond: Bool, +p: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul(p, {P.I64{0, 4} : P.I64})
    case False{}:
      eval_waveform.if_11(P.I64.is_lt(p, {P.I64{0, 49152} : P.I64}), p)

def eval_waveform.match_9(+scrut: AudioWaveform, +p: P.I64, +noise_seed: U32) -> P.I64:
  match scrut:
    case AudioWaveform.Sine{}:
      C_remotion_animate_trig.sin_q16(p)
    case AudioWaveform.Triangle{}:
      eval_waveform.if_10(P.I64.is_lt(p, {P.I64{0, 16384} : P.I64}), p)
    case AudioWaveform.Saw{}:
      P.I64.sub(P.I64.mul(p, {P.I64{0, 2} : P.I64}), C_remotion_animate_fixed.SCALE())
    case AudioWaveform.Noise{}:
      +r = P.I64.from_u32(U32.and(C_remotion_core_random.random_u32(noise_seed), {131071 : U32}))
      P.I64.sub(r, C_remotion_animate_fixed.SCALE())

def eval_waveform(+waveform: AudioWaveform, +phase_q16: P.I64, +noise_seed: U32) -> P.I64:
  +p = P.I64.mod(P.I64.add(P.I64.mod(phase_q16, C_remotion_animate_trig.TURN_Q16()), C_remotion_animate_trig.TURN_Q16()), C_remotion_animate_trig.TURN_Q16())
  eval_waveform.match_9(waveform, p, noise_seed)

def clip_envelope_q16.if_14(cond: Bool, +total_s: P.I64, +local_s: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.sub(total_s, {P.I64{0, 1} : P.I64}), local_s)
    case False{}:
      {P.I64{0, 0} : P.I64}

def clip_envelope_q16.if_16(cond: Bool, +env: P.I64, +fo: P.I64) -> P.I64:
  match cond:
    case True{}:
      +env = fo
      env
    case False{}:
      env

def clip_envelope_q16.if_15(cond: Bool, +rem: P.I64, +fo_s: P.I64, +env: P.I64) -> P.I64:
  match cond:
    case True{}:
      +fo = P.I64.div(P.I64.mul(rem, C_remotion_animate_fixed.SCALE()), fo_s)
      clip_envelope_q16.if_16(P.I64.is_lt(fo, env), env, fo)
    case False{}:
      env

def clip_envelope_q16.if_17(cond: Bool, +total_s: P.I64, +local_s: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.sub(total_s, {P.I64{0, 1} : P.I64}), local_s)
    case False{}:
      {P.I64{0, 0} : P.I64}

def clip_envelope_q16.if_19(cond: Bool, +env: P.I64, +fo: P.I64) -> P.I64:
  match cond:
    case True{}:
      +env = fo
      env
    case False{}:
      env

def clip_envelope_q16.if_18(cond: Bool, +rem: P.I64, +fo_s: P.I64, +env: P.I64) -> P.I64:
  match cond:
    case True{}:
      +fo = P.I64.div(P.I64.mul(rem, C_remotion_animate_fixed.SCALE()), fo_s)
      clip_envelope_q16.if_19(P.I64.is_lt(fo, env), env, fo)
    case False{}:
      env

def clip_envelope_q16.if_13(cond: Bool, +env: P.I64, +fi: P.I64, +clip: AudioClip, +spf: P.I64, +total_s: P.I64, +local_s: P.I64) -> P.I64:
  match cond:
    case True{}:
      +env = fi
      +fo_s = P.I64.mul(P.I64.from_u32(AudioClip.get_fade_out_frames(clip)), spf)
      +rem = clip_envelope_q16.if_14(P.I64.is_gt(total_s, P.I64.add(local_s, {P.I64{0, 1} : P.I64})), total_s, local_s)
      clip_envelope_q16.if_15((P.I64.is_gt(fo_s, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(rem, fo_s)), rem, fo_s, env)
    case False{}:
      +fo_s = P.I64.mul(P.I64.from_u32(AudioClip.get_fade_out_frames(clip)), spf)
      +rem = clip_envelope_q16.if_17(P.I64.is_gt(total_s, P.I64.add(local_s, {P.I64{0, 1} : P.I64})), total_s, local_s)
      clip_envelope_q16.if_18((P.I64.is_gt(fo_s, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(rem, fo_s)), rem, fo_s, env)

def clip_envelope_q16.if_20(cond: Bool, +total_s: P.I64, +local_s: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.sub(total_s, {P.I64{0, 1} : P.I64}), local_s)
    case False{}:
      {P.I64{0, 0} : P.I64}

def clip_envelope_q16.if_22(cond: Bool, +env: P.I64, +fo: P.I64) -> P.I64:
  match cond:
    case True{}:
      +env = fo
      env
    case False{}:
      env

def clip_envelope_q16.if_21(cond: Bool, +rem: P.I64, +fo_s: P.I64, +env: P.I64) -> P.I64:
  match cond:
    case True{}:
      +fo = P.I64.div(P.I64.mul(rem, C_remotion_animate_fixed.SCALE()), fo_s)
      clip_envelope_q16.if_22(P.I64.is_lt(fo, env), env, fo)
    case False{}:
      env

def clip_envelope_q16.if_12(cond: Bool, +local_s: P.I64, +fi_s: P.I64, +env: P.I64, +clip: AudioClip, +spf: P.I64, +total_s: P.I64) -> P.I64:
  match cond:
    case True{}:
      +fi = P.I64.div(P.I64.mul(local_s, C_remotion_animate_fixed.SCALE()), fi_s)
      clip_envelope_q16.if_13(P.I64.is_lt(fi, env), env, fi, clip, spf, total_s, local_s)
    case False{}:
      +fo_s = P.I64.mul(P.I64.from_u32(AudioClip.get_fade_out_frames(clip)), spf)
      +rem = clip_envelope_q16.if_20(P.I64.is_gt(total_s, P.I64.add(local_s, {P.I64{0, 1} : P.I64})), total_s, local_s)
      clip_envelope_q16.if_21((P.I64.is_gt(fo_s, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(rem, fo_s)), rem, fo_s, env)

def clip_envelope_q16(+clip: AudioClip, +local_s: P.I64, +total_s: P.I64, +spf: P.I64) -> P.I64:
  +env = C_remotion_animate_fixed.SCALE()
  +fi_s = P.I64.mul(P.I64.from_u32(AudioClip.get_fade_in_frames(clip)), spf)
  clip_envelope_q16.if_12((P.I64.is_gt(fi_s, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(local_s, fi_s)), local_s, fi_s, env, clip, spf, total_s)

def clip_phase_q16.if_24(cond: Bool, +local_s: P.I64, +denom: P.I64, +f0: P.I64, +df: P.I64) -> P.I64:
  match cond:
    case True{}:
      +n2 = P.I64.mul(local_s, local_s)
      +q = P.I64.div(n2, denom)
      +r = P.I64.mod(n2, denom)
      P.I64.add(P.I64.add(P.I64.mul(f0, local_s), P.I64.mul(df, q)), P.I64.div(P.I64.mul(df, r), denom))
    case False{}:
      P.I64.mul(f0, local_s)

def clip_phase_q16.if_23(cond: Bool, +clip: AudioClip, +total_s: P.I64, +local_s: P.I64, +sr: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +f0 = P.I64.from_u32(AudioClip.get_freq_start_hz(clip))
      +df = P.I64.sub(P.I64.from_u32(AudioClip.get_freq_end_hz(clip)), f0)
      +denom = P.I64.mul(total_s, {P.I64{0, 2} : P.I64})
      +cyc_num = clip_phase_q16.if_24((P.I64.is_gt(denom, {P.I64{0, 0} : P.I64}) && P.I64.is_ne(df, {P.I64{0, 0} : P.I64})), local_s, denom, f0, df)
      +rem_sr = P.I64.mod(P.I64.add(P.I64.mod(cyc_num, sr), sr), sr)
      P.I64.div(P.I64.mul(rem_sr, C_remotion_animate_trig.TURN_Q16()), sr)

def clip_phase_q16(+clip: AudioClip, +local_s: P.I64, +total_s: P.I64, +sr: P.I64) -> P.I64:
  clip_phase_q16.if_23(P.I64.is_le(sr, {P.I64{0, 0} : P.I64}), clip, total_s, local_s, sr)

def mix_clip_frame.if_26(cond: Bool, +clip: AudioClip) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 32767} : P.I64}
    case False{}:
      P.I64.from_i32(AudioClip.get_amp(clip))

def mix_clip_frame.while_exit_28(+s: P.U64, +count: P.U64, +out_stereo: List<&2, P.I32>, +base_s: P.I64, +clip: AudioClip, +total_s: P.I64, +sr_i: P.I64, +spf_i: P.I64, +seed_base: U32, +clamped_amp: P.I64, +left_gain: P.I64, +pan: P.I64) -> Unit:
  Unit{}

@unsafe def mix_clip_frame.if_29(cond: Bool, +base_s: P.I64, +s: P.U64, +clip: AudioClip, +total_s: P.I64, +sr_i: P.I64, +spf_i: P.I64, +seed_base: U32, +clamped_amp: P.I64, +left_gain: P.I64, +pan: P.I64, +out_stereo: List<&2, P.I32>, +idx: P.U64, +count: P.U64, +_fuel_27: Nat) -> Unit:
  match cond:
    case True{}:
      +local_s = P.I64.add(base_s, P.I64.from_u64(s))
      +phase = clip_phase_q16(clip, local_s, total_s, sr_i)
      +env = clip_envelope_q16(clip, local_s, total_s, spf_i)
      +wave = eval_waveform(AudioClip.get_waveform(clip), phase, (seed_base + P.I64.to_u32(local_s) : U32))
      +mono = P.I64.div(P.I64.mul(P.I64.div(P.I64.mul(wave, clamped_amp), C_remotion_animate_fixed.SCALE()), env), C_remotion_animate_fixed.SCALE())
      +l = clamp_i16(P.I64.div(P.I64.mul(mono, left_gain), C_remotion_animate_fixed.SCALE()))
      +r = clamp_i16(P.I64.div(P.I64.mul(mono, pan), C_remotion_animate_fixed.SCALE()))
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(idx)), mix_clamp_i16(P.List.get_i32(out_stereo, P.U64.to_u32(idx)), l))
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), mix_clamp_i16(P.List.get_i32(out_stereo, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), r))
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      mix_clip_frame.while_27(_fuel_27, P.U64.is_lt(s, count), s, count, out_stereo, base_s, clip, total_s, sr_i, spf_i, seed_base, clamped_amp, left_gain, pan)
    case False{}:
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      mix_clip_frame.while_27(_fuel_27, P.U64.is_lt(s, count), s, count, out_stereo, base_s, clip, total_s, sr_i, spf_i, seed_base, clamped_amp, left_gain, pan)

@unsafe def mix_clip_frame.while_27(_fuel_27: Nat, _cond: Bool, +s: P.U64, +count: P.U64, +out_stereo: List<&2, P.I32>, +base_s: P.I64, +clip: AudioClip, +total_s: P.I64, +sr_i: P.I64, +spf_i: P.I64, +seed_base: U32, +clamped_amp: P.I64, +left_gain: P.I64, +pan: P.I64) -> Unit:
  match _fuel_27 _cond:
    case 0n _:
      mix_clip_frame.while_exit_28(s, count, out_stereo, base_s, clip, total_s, sr_i, spf_i, seed_base, clamped_amp, left_gain, pan)
    case 1n+_ False{}:
      mix_clip_frame.while_exit_28(s, count, out_stereo, base_s, clip, total_s, sr_i, spf_i, seed_base, clamped_amp, left_gain, pan)
    case 1n+_fuel_27 True{}:
      +idx = P.U64.mul(s, {P.U64{0, 2} : P.U64})
      mix_clip_frame.if_29(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, out_stereo))), base_s, s, clip, total_s, sr_i, spf_i, seed_base, clamped_amp, left_gain, pan, out_stereo, idx, count, _fuel_27)

def mix_clip_frame.if_25(cond: Bool, +clip: AudioClip, +spf: P.U64, +local_frame: U32, +sample_rate: U32, +count: P.U64, +out_stereo: List<&2, P.I32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +clamped_amp = mix_clip_frame.if_26(P.I32.is_gt(AudioClip.get_amp(clip), P.I32.from_u32(32767)), clip)
      +spf_i = P.I64.from_u64(spf)
      +total_s = P.I64.mul(P.I64.from_u32(AudioClip.get_duration_frames(clip)), spf_i)
      +base_s = P.I64.mul(P.I64.from_u32(local_frame), spf_i)
      +sr_i = P.I64.from_u32(sample_rate)
      +pan = C_remotion_animate_fixed.clamp_i64(AudioClip.get_pan_q16(clip), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +left_gain = P.I64.sub(C_remotion_animate_fixed.SCALE(), pan)
      +seed_base = U32.xor((AudioClip.get_start_frame(clip) * {2654435761 : U32} : U32), (AudioClip.get_freq_start_hz(clip) * {31 : U32} : U32))
      +s = {P.U64{0, 0} : P.U64}
      mix_clip_frame.while_27(U32.to_nat(65536), P.U64.is_lt(s, count), s, count, out_stereo, base_s, clip, total_s, sr_i, spf_i, seed_base, clamped_amp, left_gain, pan)

def mix_clip_frame(+clip: AudioClip, +local_frame: U32, +count: P.U64, +spf: P.U64, +sample_rate: U32, +out_stereo: List<&2, P.I32>) -> Unit:
  mix_clip_frame.if_25(((P.I32.is_le(AudioClip.get_amp(clip), P.I32.from_u32(0)) || U32.is_eq(AudioClip.get_duration_frames(clip), {0 : U32})) || U32.is_eq(sample_rate, {0 : U32})), clip, spf, local_frame, sample_rate, count, out_stereo)

def render_audio_frame.if_30(cond: Bool, +sample_rate: U32, +fps: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.from_u32((sample_rate / fps : U32))

def render_audio_frame.if_31(cond: Bool, +samples_per_frame: P.U64, +max_frames: P.U64) -> P.U64:
  match cond:
    case True{}:
      samples_per_frame
    case False{}:
      max_frames

def render_audio_frame.while_exit_36(+ci: P.U64, +clips: List<&2, AudioClip>, +frame: U32, +count: P.U64, +samples_per_frame: P.U64, +sample_rate: U32, +out_stereo: List<&2, P.I32>, +total_i16: P.U64) -> P.U64:
  total_i16

@unsafe def render_audio_frame.if_37(cond: Bool, +frame: U32, +clip: AudioClip, +count: P.U64, +samples_per_frame: P.U64, +sample_rate: U32, +out_stereo: List<&2, P.I32>, +ci: P.U64, +clips: List<&2, AudioClip>, +_fuel_35: Nat, +total_i16: P.U64) -> P.U64:
  match cond:
    case True{}:
      +local_frame = (frame - AudioClip.get_start_frame(clip) : U32)
      _ = mix_clip_frame(clip, local_frame, count, samples_per_frame, sample_rate, out_stereo)
      +ci = P.U64.add(ci, {P.U64{0, 1} : P.U64})
      render_audio_frame.while_35(_fuel_35, P.U64.is_lt(ci, P.U64.from_u32(P.List.len_u32(AudioClip, clips))), ci, clips, frame, count, samples_per_frame, sample_rate, out_stereo, total_i16)
    case False{}:
      +ci = P.U64.add(ci, {P.U64{0, 1} : P.U64})
      render_audio_frame.while_35(_fuel_35, P.U64.is_lt(ci, P.U64.from_u32(P.List.len_u32(AudioClip, clips))), ci, clips, frame, count, samples_per_frame, sample_rate, out_stereo, total_i16)

@unsafe def render_audio_frame.while_35(_fuel_35: Nat, _cond: Bool, +ci: P.U64, +clips: List<&2, AudioClip>, +frame: U32, +count: P.U64, +samples_per_frame: P.U64, +sample_rate: U32, +out_stereo: List<&2, P.I32>, +total_i16: P.U64) -> P.U64:
  match _fuel_35 _cond:
    case 0n _:
      render_audio_frame.while_exit_36(ci, clips, frame, count, samples_per_frame, sample_rate, out_stereo, total_i16)
    case 1n+_ False{}:
      render_audio_frame.while_exit_36(ci, clips, frame, count, samples_per_frame, sample_rate, out_stereo, total_i16)
    case 1n+_fuel_35 True{}:
      +clip = P.List.get_or(AudioClip, clips, U32.to_nat(P.U64.to_u32(ci)), {AudioClip{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {AudioWaveform.Sine{} : AudioWaveform}, {P.I64{0, 0} : P.I64}} : AudioClip})
      render_audio_frame.if_37((U32.is_ge(frame, AudioClip.get_start_frame(clip)) && U32.is_lt((frame - AudioClip.get_start_frame(clip) : U32), AudioClip.get_duration_frames(clip))), frame, clip, count, samples_per_frame, sample_rate, out_stereo, ci, clips, _fuel_35, total_i16)

def render_audio_frame.if_34(cond: Bool, +total_i16: P.U64, +clips: List<&2, AudioClip>, +frame: U32, +count: P.U64, +samples_per_frame: P.U64, +sample_rate: U32, +out_stereo: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      total_i16
    case False{}:
      +ci = {P.U64{0, 0} : P.U64}
      render_audio_frame.while_35(U32.to_nat(65536), P.U64.is_lt(ci, P.U64.from_u32(P.List.len_u32(AudioClip, clips))), ci, clips, frame, count, samples_per_frame, sample_rate, out_stereo, total_i16)

def render_audio_frame.while_exit_33(+z: P.U64, +total_i16: P.U64, +out_stereo: List<&2, P.I32>, +count: P.U64, +sample_rate: U32, +clips: List<&2, AudioClip>, +frame: U32, +samples_per_frame: P.U64) -> P.U64:
  render_audio_frame.if_34((P.U64.is_eq(count, {P.U64{0, 0} : P.U64}) || U32.is_eq(sample_rate, {0 : U32})), total_i16, clips, frame, count, samples_per_frame, sample_rate, out_stereo)

def render_audio_frame.while_32(_fuel_32: Nat, _cond: Bool, +z: P.U64, +total_i16: P.U64, +out_stereo: List<&2, P.I32>, +count: P.U64, +sample_rate: U32, +clips: List<&2, AudioClip>, +frame: U32, +samples_per_frame: P.U64) -> P.U64:
  match _fuel_32 _cond:
    case 0n _:
      render_audio_frame.while_exit_33(z, total_i16, out_stereo, count, sample_rate, clips, frame, samples_per_frame)
    case 1n+_ False{}:
      render_audio_frame.while_exit_33(z, total_i16, out_stereo, count, sample_rate, clips, frame, samples_per_frame)
    case 1n+_fuel_32 True{}:
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(z)), P.I32.from_u32(0))
      +z = P.U64.add(z, {P.U64{0, 1} : P.U64})
      render_audio_frame.while_32(_fuel_32, (P.U64.is_lt(z, total_i16) && P.U64.is_lt(z, P.U64.from_u32(P.List.len_u32(P.I32, out_stereo)))), z, total_i16, out_stereo, count, sample_rate, clips, frame, samples_per_frame)

def render_audio_frame(+frame: U32, +fps: U32, +sample_rate: U32, +clips: List<&2, AudioClip>, +out_stereo: List<&2, P.I32>) -> P.U64:
  +samples_per_frame = render_audio_frame.if_30(U32.is_eq(fps, {0 : U32}), sample_rate, fps)
  +max_frames = P.U64.div(P.U64.from_u32(P.List.len_u32(P.I32, out_stereo)), {P.U64{0, 2} : P.U64})
  +count = render_audio_frame.if_31(P.U64.is_lt(samples_per_frame, max_frames), samples_per_frame, max_frames)
  +total_i16 = P.U64.mul(count, {P.U64{0, 2} : P.U64})
  +z = {P.U64{0, 0} : P.U64}
  render_audio_frame.while_32(U32.to_nat(65536), (P.U64.is_lt(z, total_i16) && P.U64.is_lt(z, P.U64.from_u32(P.List.len_u32(P.I32, out_stereo)))), z, total_i16, out_stereo, count, sample_rate, clips, frame, samples_per_frame)
