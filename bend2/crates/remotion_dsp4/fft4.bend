import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/trig.bend as C_remotion_animate_trig

def Q16_ONE() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def FFT_MIN_N() -> P.U64:
  {P.U64{0, 64} : P.U64}

def FFT_MAX_N() -> P.U64:
  {P.U64{0, 4096} : P.U64}

def isqrt_u64.while_exit_4(+bit: P.U64, +res: P.U64, +rem: P.U64) -> P.U64:
  res

@unsafe def isqrt_u64.if_5(cond: Bool, +rem: P.U64, +trial: P.U64, +res: P.U64, +bit: P.U64, +_fuel_3: Nat) -> P.U64:
  match cond:
    case True{}:
      +rem = P.U64.sub(rem, trial)
      +res = P.U64.add(P.U64.shr(res, {1 : U32}), bit)
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_3(_fuel_3, P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, res, rem)
    case False{}:
      +res = P.U64.shr(res, {1 : U32})
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_3(_fuel_3, P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, res, rem)

@unsafe def isqrt_u64.while_3(_fuel_3: Nat, _cond: Bool, +bit: P.U64, +res: P.U64, +rem: P.U64) -> P.U64:
  match _fuel_3 _cond:
    case 0n _:
      isqrt_u64.while_exit_4(bit, res, rem)
    case 1n+_ False{}:
      isqrt_u64.while_exit_4(bit, res, rem)
    case 1n+_fuel_3 True{}:
      +trial = P.U64.add(res, bit)
      isqrt_u64.if_5(P.U64.is_ge(rem, trial), rem, trial, res, bit, _fuel_3)

def isqrt_u64.while_exit_2(+bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  isqrt_u64.while_3(U32.to_nat(65536), P.U64.is_ne(bit, {P.U64{0, 0} : P.U64}), bit, res, rem)

def isqrt_u64.while_1(_fuel_1: Nat, _cond: Bool, +bit: P.U64, +rem: P.U64, +res: P.U64) -> P.U64:
  match _fuel_1 _cond:
    case 0n _:
      isqrt_u64.while_exit_2(bit, rem, res)
    case 1n+_ False{}:
      isqrt_u64.while_exit_2(bit, rem, res)
    case 1n+_fuel_1 True{}:
      +bit = P.U64.shr(bit, {2 : U32})
      isqrt_u64.while_1(_fuel_1, P.U64.is_gt(bit, rem), bit, rem, res)

def isqrt_u64(+n: P.U64) -> P.U64:
  +bit = P.U64.shl({P.U64{0, 1} : P.U64}, P.U64.to_u32(P.U64.from_u32({62 : U32})))
  +rem = n
  +res = {P.U64{0, 0} : P.U64}
  isqrt_u64.while_1(U32.to_nat(65536), P.U64.is_gt(bit, rem), bit, rem, res)

def hann_q16.if_6(cond: Bool, +i: P.U64, +n: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +angle = P.I64.div(P.I64.mul(P.I64.from_u64(i), C_remotion_animate_trig.TURN_Q16()), P.I64.from_u64(P.U64.sub(n, {P.U64{0, 1} : P.U64})))
      +c = C_remotion_animate_trig.cos_q16(angle)
      +half = P.I64.div(P.I64.sub(Q16_ONE(), c), {P.I64{0, 2} : P.I64})
      C_remotion_animate_fixed.clamp_i64(half, {P.I64{0, 0} : P.I64}, Q16_ONE())

def hann_q16(+n: P.U64, +i: P.U64) -> P.I64:
  hann_q16.if_6((P.U64.is_le(n, {P.U64{0, 1} : P.U64}) || P.U64.is_ge(i, n)), i, n)

def hann_periodic_q16.if_7(cond: Bool, +i: P.U64, +n: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +angle = P.I64.div(P.I64.mul(P.I64.from_u64(i), C_remotion_animate_trig.TURN_Q16()), P.I64.from_u64(n))
      +c = C_remotion_animate_trig.cos_q16(angle)
      C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.sub(Q16_ONE(), c), {P.I64{0, 2} : P.I64}), {P.I64{0, 0} : P.I64}, Q16_ONE())

def hann_periodic_q16(+n: P.U64, +i: P.U64) -> P.I64:
  hann_periodic_q16.if_7((P.U64.is_eq(n, {P.U64{0, 0} : P.U64}) || P.U64.is_ge(i, n)), i, n)

def fft_size_ok.if_8(cond: Bool, +n: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      P.U64.is_eq(P.U64.and(n, P.U64.sub(n, {P.U64{0, 1} : P.U64})), {P.U64{0, 0} : P.U64})

def fft_size_ok(+n: P.U64) -> Bool:
  fft_size_ok.if_8((P.U64.is_lt(n, FFT_MIN_N()) || P.U64.is_gt(n, FFT_MAX_N())), n)

def load_hann_q16.while_exit_11(+i: P.U64, +n: P.U64, +use_hann: Bool, +pcm: List<&2, P.I32>, +re: List<&2, P.I64>, +ni: P.I64, +im: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

def load_hann_q16.if_12(cond: Bool, +n: P.U64, +i: P.U64) -> P.I64:
  match cond:
    case True{}:
      hann_q16(n, i)
    case False{}:
      Q16_ONE()

def load_hann_q16.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +use_hann: Bool, +pcm: List<&2, P.I32>, +re: List<&2, P.I64>, +ni: P.I64, +im: List<&2, P.I64>) -> Bool:
  match _fuel_10 _cond:
    case 0n _:
      load_hann_q16.while_exit_11(i, n, use_hann, pcm, re, ni, im)
    case 1n+_ False{}:
      load_hann_q16.while_exit_11(i, n, use_hann, pcm, re, ni, im)
    case 1n+_fuel_10 True{}:
      +w = load_hann_q16.if_12(use_hann, n, i)
      +base = P.I64.mul(P.I64.from_i32(P.List.get_i32(pcm, P.U64.to_u32(i))), Q16_ONE())
      +scaled = P.I64.div(P.I64.mul(base, w), Q16_ONE())
      +re = P.List.set_at(P.I64, re, U32.to_nat(P.U64.to_u32(i)), P.I64.div(scaled, ni))
      +im = P.List.set_at(P.I64, im, U32.to_nat(P.U64.to_u32(i)), {P.I64{0, 0} : P.I64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      load_hann_q16.while_10(_fuel_10, P.U64.is_lt(i, n), i, n, use_hann, pcm, re, ni, im)

def load_hann_q16.if_9(cond: Bool, +n: P.U64, +use_hann: Bool, +pcm: List<&2, P.I32>, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ni = P.I64.from_u64(n)
      +i = {P.U64{0, 0} : P.U64}
      load_hann_q16.while_10(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, use_hann, pcm, re, ni, im)

def load_hann_q16(+pcm: List<&2, P.I32>, +re: List<&2, P.I64>, +im: List<&2, P.I64>, +use_hann: Bool) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, re))
  load_hann_q16.if_9(((P.U64.is_ne(P.U64.from_u32(P.List.len_u32(P.I64, im)), n) || Bool.not(fft_size_ok(n))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, pcm)), n)), n, use_hann, pcm, re, im)

def bit_reverse.while_exit_14(+i: U32, +bits: U32, +r: P.U64, +v: P.U64) -> P.U64:
  r

def bit_reverse.while_13(_fuel_13: Nat, _cond: Bool, +i: U32, +bits: U32, +r: P.U64, +v: P.U64) -> P.U64:
  match _fuel_13 _cond:
    case 0n _:
      bit_reverse.while_exit_14(i, bits, r, v)
    case 1n+_ False{}:
      bit_reverse.while_exit_14(i, bits, r, v)
    case 1n+_fuel_13 True{}:
      +r = P.U64.or(P.U64.shl(r, {1 : U32}), P.U64.and(v, {P.U64{0, 1} : P.U64}))
      +v = P.U64.shr(v, {1 : U32})
      +i = (i + {1 : U32} : U32)
      bit_reverse.while_13(_fuel_13, U32.is_lt(i, bits), i, bits, r, v)

def bit_reverse(+x: P.U64, +bits: U32) -> P.U64:
  +v = x
  +r = {P.U64{0, 0} : P.U64}
  +i = {0 : U32}
  bit_reverse.while_13(U32.to_nat(65536), U32.is_lt(i, bits), i, bits, r, v)

def bit_reverse_permute.while_exit_18(+i: P.U64, +n: P.U64, +bits: U32, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Unit:
  Unit{}

@unsafe def bit_reverse_permute.if_19(cond: Bool, +re: List<&2, P.I64>, +i: P.U64, +j: P.U64, +im: List<&2, P.I64>, +n: P.U64, +_fuel_17: Nat, +bits: U32) -> Unit:
  match cond:
    case True{}:
      +tr = P.List.get_i64(re, P.U64.to_u32(i))
      +re = P.List.set_at(P.I64, re, U32.to_nat(P.U64.to_u32(i)), P.List.get_i64(re, P.U64.to_u32(j)))
      +re = P.List.set_at(P.I64, re, U32.to_nat(P.U64.to_u32(j)), tr)
      +ti = P.List.get_i64(im, P.U64.to_u32(i))
      +im = P.List.set_at(P.I64, im, U32.to_nat(P.U64.to_u32(i)), P.List.get_i64(im, P.U64.to_u32(j)))
      +im = P.List.set_at(P.I64, im, U32.to_nat(P.U64.to_u32(j)), ti)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bit_reverse_permute.while_17(_fuel_17, P.U64.is_lt(i, n), i, n, bits, re, im)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bit_reverse_permute.while_17(_fuel_17, P.U64.is_lt(i, n), i, n, bits, re, im)

@unsafe def bit_reverse_permute.while_17(_fuel_17: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +bits: U32, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Unit:
  match _fuel_17 _cond:
    case 0n _:
      bit_reverse_permute.while_exit_18(i, n, bits, re, im)
    case 1n+_ False{}:
      bit_reverse_permute.while_exit_18(i, n, bits, re, im)
    case 1n+_fuel_17 True{}:
      +j = bit_reverse(i, bits)
      bit_reverse_permute.if_19(P.U64.is_lt(i, j), re, i, j, im, n, _fuel_17, bits)

def bit_reverse_permute.while_exit_16(+t: P.U64, +bits: U32, +n: P.U64, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Unit:
  +i = {P.U64{0, 1} : P.U64}
  bit_reverse_permute.while_17(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, bits, re, im)

def bit_reverse_permute.while_15(_fuel_15: Nat, _cond: Bool, +t: P.U64, +bits: U32, +n: P.U64, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Unit:
  match _fuel_15 _cond:
    case 0n _:
      bit_reverse_permute.while_exit_16(t, bits, n, re, im)
    case 1n+_ False{}:
      bit_reverse_permute.while_exit_16(t, bits, n, re, im)
    case 1n+_fuel_15 True{}:
      +bits = (bits + {1 : U32} : U32)
      +t = P.U64.shr(t, {1 : U32})
      bit_reverse_permute.while_15(_fuel_15, P.U64.is_gt(t, {P.U64{0, 1} : P.U64}), t, bits, n, re, im)

def bit_reverse_permute(+re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Unit:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, re))
  +bits = {0 : U32}
  +t = n
  bit_reverse_permute.while_15(U32.to_nat(65536), P.U64.is_gt(t, {P.U64{0, 1} : P.U64}), t, bits, n, re, im)

def mul_q16(+a: P.I64, +b: P.I64) -> P.I64:
  P.I64.div(P.I64.mul(a, b), Q16_ONE())

def fft_stage.while_exit_21(+start: P.U64, +n: P.U64, +half: P.U64, +li: P.I64, +re: List<&2, P.I64>, +im: List<&2, P.I64>, +len: P.U64) -> Unit:
  Unit{}

@unsafe def fft_stage.while_exit_23(+j: P.U64, +half: P.U64, +start: P.U64, +li: P.I64, +re: List<&2, P.I64>, +im: List<&2, P.I64>, +len: P.U64, +n: P.U64, +_fuel_20: Nat) -> Unit:
  +start = P.U64.add(start, len)
  fft_stage.while_20(_fuel_20, P.U64.is_lt(start, n), start, n, half, li, re, im, len)

def fft_stage.while_22(_fuel_22: Nat, _cond: Bool, +j: P.U64, +half: P.U64, +start: P.U64, +li: P.I64, +re: List<&2, P.I64>, +im: List<&2, P.I64>, +len: P.U64, +n: P.U64, +_fuel_20: Nat) -> Unit:
  match _fuel_22 _cond:
    case 0n _:
      fft_stage.while_exit_23(j, half, start, li, re, im, len, n, _fuel_20)
    case 1n+_ False{}:
      fft_stage.while_exit_23(j, half, start, li, re, im, len, n, _fuel_20)
    case 1n+_fuel_22 True{}:
      +k = P.U64.add(start, j)
      +k2 = P.U64.add(k, half)
      +ang = P.I64.sub(C_remotion_animate_trig.TURN_Q16(), P.I64.div(P.I64.mul(P.I64.from_u64(j), C_remotion_animate_trig.TURN_Q16()), li))
      +wr = C_remotion_animate_trig.cos_q16(ang)
      +wi = C_remotion_animate_trig.sin_q16(ang)
      +br = P.List.get_i64(re, P.U64.to_u32(k2))
      +bi = P.List.get_i64(im, P.U64.to_u32(k2))
      +tr = P.I64.sub(mul_q16(br, wr), mul_q16(bi, wi))
      +ti = P.I64.add(mul_q16(br, wi), mul_q16(bi, wr))
      +ar = P.List.get_i64(re, P.U64.to_u32(k))
      +ai = P.List.get_i64(im, P.U64.to_u32(k))
      +re = P.List.set_at(P.I64, re, U32.to_nat(P.U64.to_u32(k)), P.I64.add(ar, tr))
      +im = P.List.set_at(P.I64, im, U32.to_nat(P.U64.to_u32(k)), P.I64.add(ai, ti))
      +re = P.List.set_at(P.I64, re, U32.to_nat(P.U64.to_u32(k2)), P.I64.sub(ar, tr))
      +im = P.List.set_at(P.I64, im, U32.to_nat(P.U64.to_u32(k2)), P.I64.sub(ai, ti))
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      fft_stage.while_22(_fuel_22, P.U64.is_lt(j, half), j, half, start, li, re, im, len, n, _fuel_20)

@unsafe def fft_stage.while_20(_fuel_20: Nat, _cond: Bool, +start: P.U64, +n: P.U64, +half: P.U64, +li: P.I64, +re: List<&2, P.I64>, +im: List<&2, P.I64>, +len: P.U64) -> Unit:
  match _fuel_20 _cond:
    case 0n _:
      fft_stage.while_exit_21(start, n, half, li, re, im, len)
    case 1n+_ False{}:
      fft_stage.while_exit_21(start, n, half, li, re, im, len)
    case 1n+_fuel_20 True{}:
      +j = {P.U64{0, 0} : P.U64}
      fft_stage.while_22(U32.to_nat(65536), P.U64.is_lt(j, half), j, half, start, li, re, im, len, n, _fuel_20)

def fft_stage(+re: List<&2, P.I64>, +im: List<&2, P.I64>, +len: P.U64) -> Unit:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, re))
  +half = P.U64.shr(len, {1 : U32})
  +li = P.I64.from_u64(len)
  +start = {P.U64{0, 0} : P.U64}
  fft_stage.while_20(U32.to_nat(65536), P.U64.is_lt(start, n), start, n, half, li, re, im, len)

def fft_radix2_q16.while_exit_26(+len: P.U64, +n: P.U64, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

def fft_radix2_q16.while_25(_fuel_25: Nat, _cond: Bool, +len: P.U64, +n: P.U64, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Bool:
  match _fuel_25 _cond:
    case 0n _:
      fft_radix2_q16.while_exit_26(len, n, re, im)
    case 1n+_ False{}:
      fft_radix2_q16.while_exit_26(len, n, re, im)
    case 1n+_fuel_25 True{}:
      _ = fft_stage(re, im, len)
      +len = P.U64.shl(len, {1 : U32})
      fft_radix2_q16.while_25(_fuel_25, P.U64.is_le(len, n), len, n, re, im)

def fft_radix2_q16.if_24(cond: Bool, +re: List<&2, P.I64>, +im: List<&2, P.I64>, +n: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = bit_reverse_permute(re, im)
      +len = {P.U64{0, 2} : P.U64}
      fft_radix2_q16.while_25(U32.to_nat(65536), P.U64.is_le(len, n), len, n, re, im)

def fft_radix2_q16(+re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, re))
  fft_radix2_q16.if_24((P.U64.is_ne(P.U64.from_u32(P.List.len_u32(P.I64, im)), n) || Bool.not(fft_size_ok(n))), re, im, n)

def mag_q16.if_28(cond: Bool, +m: P.I64, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      +m = P.I64.neg(m)
      +ru = P.I64.to_u64(r)
      +mu = P.I64.to_u64(m)
      +sum = P.U64.add(P.U64.mul(ru, ru), P.U64.mul(mu, mu))
      P.I64.from_u64(isqrt_u64(sum))
    case False{}:
      +ru = P.I64.to_u64(r)
      +mu = P.I64.to_u64(m)
      +sum = P.U64.add(P.U64.mul(ru, ru), P.U64.mul(mu, mu))
      P.I64.from_u64(isqrt_u64(sum))

def mag_q16.if_29(cond: Bool, +m: P.I64, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      +m = P.I64.neg(m)
      +ru = P.I64.to_u64(r)
      +mu = P.I64.to_u64(m)
      +sum = P.U64.add(P.U64.mul(ru, ru), P.U64.mul(mu, mu))
      P.I64.from_u64(isqrt_u64(sum))
    case False{}:
      +ru = P.I64.to_u64(r)
      +mu = P.I64.to_u64(m)
      +sum = P.U64.add(P.U64.mul(ru, ru), P.U64.mul(mu, mu))
      P.I64.from_u64(isqrt_u64(sum))

def mag_q16.if_27(cond: Bool, +r: P.I64, +im_v: P.I64) -> P.I64:
  match cond:
    case True{}:
      +r = P.I64.neg(r)
      +m = im_v
      mag_q16.if_28(P.I64.is_lt(m, {P.I64{0, 0} : P.I64}), m, r)
    case False{}:
      +m = im_v
      mag_q16.if_29(P.I64.is_lt(m, {P.I64{0, 0} : P.I64}), m, r)

def mag_q16(+re_v: P.I64, +im_v: P.I64) -> P.I64:
  +r = re_v
  mag_q16.if_27(P.I64.is_lt(r, {P.I64{0, 0} : P.I64}), r, im_v)

def fft_magnitudes_q16.while_exit_32(+k: P.U64, +bins: P.U64, +out_mags: List<&2, P.I64>, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

def fft_magnitudes_q16.while_31(_fuel_31: Nat, _cond: Bool, +k: P.U64, +bins: P.U64, +out_mags: List<&2, P.I64>, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Bool:
  match _fuel_31 _cond:
    case 0n _:
      fft_magnitudes_q16.while_exit_32(k, bins, out_mags, re, im)
    case 1n+_ False{}:
      fft_magnitudes_q16.while_exit_32(k, bins, out_mags, re, im)
    case 1n+_fuel_31 True{}:
      +out_mags = P.List.set_at(P.I64, out_mags, U32.to_nat(P.U64.to_u32(k)), mag_q16(P.List.get_i64(re, P.U64.to_u32(k)), P.List.get_i64(im, P.U64.to_u32(k))))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      fft_magnitudes_q16.while_31(_fuel_31, P.U64.is_lt(k, bins), k, bins, out_mags, re, im)

def fft_magnitudes_q16.if_30(cond: Bool, +bins: P.U64, +out_mags: List<&2, P.I64>, +re: List<&2, P.I64>, +im: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = {P.U64{0, 0} : P.U64}
      fft_magnitudes_q16.while_31(U32.to_nat(65536), P.U64.is_lt(k, bins), k, bins, out_mags, re, im)

def fft_magnitudes_q16(+re: List<&2, P.I64>, +im: List<&2, P.I64>, +out_mags: List<&2, P.I64>, +bins: P.U64) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, re))
  fft_magnitudes_q16.if_30((((P.U64.is_ne(P.U64.from_u32(P.List.len_u32(P.I64, im)), n) || P.U64.is_eq(bins, {P.U64{0, 0} : P.U64})) || P.U64.is_gt(bins, P.U64.div(n, {P.U64{0, 2} : P.U64}))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out_mags)), bins)), bins, out_mags, re, im)

def bar_value.if_34(cond: Bool, +pos_num: P.I64, +bins: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(pos_num, P.I64.from_u64(P.U64.sub(bins, {P.U64{0, 1} : P.U64})))
    case False{}:
      {P.I64{0, 0} : P.I64}

def bar_value.if_35(cond: Bool, +idx: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(idx, {P.U64{0, 1} : P.U64})
    case False{}:
      idx

def bar_value.if_33(cond: Bool, +i: P.U64, +m: P.U64, +bins: P.U64, +mags: List<&2, P.I64>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +pos_num = P.I64.mul(P.I64.mul(P.I64.from_u64(i), P.I64.from_u64(P.U64.sub(m, {P.U64{0, 1} : P.U64}))), Q16_ONE())
      +pos = bar_value.if_34(P.U64.is_gt(bins, {P.U64{0, 1} : P.U64}), pos_num, bins)
      +idx = P.I64.to_u64(P.I64.sar(pos, {16 : U32}))
      +frac = P.I64.and(pos, {P.I64{0, 65535} : P.I64})
      +a = C_remotion_animate_fixed.clamp_i64(P.I64.div(P.List.get_i64(mags, P.U64.to_u32(idx)), {P.I64{0, 16384} : P.I64}), {P.I64{0, 0} : P.I64}, Q16_ONE())
      +idx2 = bar_value.if_35(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), m), idx)
      +b = C_remotion_animate_fixed.clamp_i64(P.I64.div(P.List.get_i64(mags, P.U64.to_u32(idx2)), {P.I64{0, 16384} : P.I64}), {P.I64{0, 0} : P.I64}, Q16_ONE())
      C_remotion_animate_fixed.clamp_i64(P.I64.add(a, P.I64.div(P.I64.mul(P.I64.sub(b, a), frac), Q16_ONE())), {P.I64{0, 0} : P.I64}, Q16_ONE())

def bar_value(+mags: List<&2, P.I64>, +bins: P.U64, +i: P.U64) -> P.I64:
  +m = P.U64.from_u32(P.List.len_u32(P.I64, mags))
  bar_value.if_33(((P.U64.is_eq(m, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(bins, {P.U64{0, 0} : P.U64})) || P.U64.is_ge(i, bins)), i, m, bins, mags)

def visualize_audio.while_exit_38(+i: P.U64, +bins: P.U64, +fft_out_mags: List<&2, P.I64>, +prev: List<&2, P.I64>, +s: P.I64, +inv: P.I64, +out: List<&2, P.I64>) -> Unit:
  Unit{}

def visualize_audio.while_37(_fuel_37: Nat, _cond: Bool, +i: P.U64, +bins: P.U64, +fft_out_mags: List<&2, P.I64>, +prev: List<&2, P.I64>, +s: P.I64, +inv: P.I64, +out: List<&2, P.I64>) -> Unit:
  match _fuel_37 _cond:
    case 0n _:
      visualize_audio.while_exit_38(i, bins, fft_out_mags, prev, s, inv, out)
    case 1n+_ False{}:
      visualize_audio.while_exit_38(i, bins, fft_out_mags, prev, s, inv, out)
    case 1n+_fuel_37 True{}:
      +cur = bar_value(fft_out_mags, bins, i)
      +p = C_remotion_animate_fixed.clamp_i64(P.List.get_i64(prev, P.U64.to_u32(i)), {P.I64{0, 0} : P.I64}, Q16_ONE())
      +next = P.I64.div(P.I64.add(P.I64.mul(p, s), P.I64.mul(cur, inv)), Q16_ONE())
      +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(i)), next)
      +prev = P.List.set_at(P.I64, prev, U32.to_nat(P.U64.to_u32(i)), next)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      visualize_audio.while_37(_fuel_37, P.U64.is_lt(i, bins), i, bins, fft_out_mags, prev, s, inv, out)

def visualize_audio.if_36(cond: Bool, +smoothing_q16: P.I64, +bins: P.U64, +fft_out_mags: List<&2, P.I64>, +prev: List<&2, P.I64>, +out: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +s = C_remotion_animate_fixed.clamp_i64(smoothing_q16, {P.I64{0, 0} : P.I64}, Q16_ONE())
      +inv = P.I64.sub(Q16_ONE(), s)
      +i = {P.U64{0, 0} : P.U64}
      visualize_audio.while_37(U32.to_nat(65536), P.U64.is_lt(i, bins), i, bins, fft_out_mags, prev, s, inv, out)

def visualize_audio(+fft_out_mags: List<&2, P.I64>, +bins: P.U64, +out: List<&2, P.I64>, +smoothing_q16: P.I64, +prev: List<&2, P.I64>) -> Unit:
  visualize_audio.if_36((((P.U64.is_eq(bins, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, out)), bins)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, prev)), bins)) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I64, fft_out_mags)), {P.U64{0, 0} : P.U64})), smoothing_q16, bins, fft_out_mags, prev, out)

def smoothen_3pass_q16.while_exit_43(+pass: P.U64, +scratch: List<&2, P.I64>, +out: List<&2, P.I64>, +n: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def smoothen_3pass_q16.while_exit_47(+k: P.U64, +n: P.U64, +out: List<&2, P.I64>, +scratch: List<&2, P.I64>, +pass: P.U64, +_fuel_42: Nat) -> Bool:
  +pass = P.U64.add(pass, {P.U64{0, 1} : P.U64})
  smoothen_3pass_q16.while_42(_fuel_42, P.U64.is_lt(pass, {P.U64{0, 3} : P.U64}), pass, scratch, out, n)

def smoothen_3pass_q16.while_46(_fuel_46: Nat, _cond: Bool, +k: P.U64, +n: P.U64, +out: List<&2, P.I64>, +scratch: List<&2, P.I64>, +pass: P.U64, +_fuel_42: Nat) -> Bool:
  match _fuel_46 _cond:
    case 0n _:
      smoothen_3pass_q16.while_exit_47(k, n, out, scratch, pass, _fuel_42)
    case 1n+_ False{}:
      smoothen_3pass_q16.while_exit_47(k, n, out, scratch, pass, _fuel_42)
    case 1n+_fuel_46 True{}:
      +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(k)), P.List.get_i64(scratch, P.U64.to_u32(k)))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      smoothen_3pass_q16.while_46(_fuel_46, P.U64.is_lt(k, n), k, n, out, scratch, pass, _fuel_42)

def smoothen_3pass_q16.while_exit_45(+j: P.U64, +last: P.U64, +scratch: List<&2, P.I64>, +out: List<&2, P.I64>, +n: P.U64, +pass: P.U64, +_fuel_42: Nat) -> Bool:
  +k = {P.U64{0, 0} : P.U64}
  smoothen_3pass_q16.while_46(U32.to_nat(65536), P.U64.is_lt(k, n), k, n, out, scratch, pass, _fuel_42)

def smoothen_3pass_q16.while_44(_fuel_44: Nat, _cond: Bool, +j: P.U64, +last: P.U64, +scratch: List<&2, P.I64>, +out: List<&2, P.I64>, +n: P.U64, +pass: P.U64, +_fuel_42: Nat) -> Bool:
  match _fuel_44 _cond:
    case 0n _:
      smoothen_3pass_q16.while_exit_45(j, last, scratch, out, n, pass, _fuel_42)
    case 1n+_ False{}:
      smoothen_3pass_q16.while_exit_45(j, last, scratch, out, n, pass, _fuel_42)
    case 1n+_fuel_44 True{}:
      +scratch = P.List.set_at(P.I64, scratch, U32.to_nat(P.U64.to_u32(j)), P.I64.div(P.I64.add(P.I64.add(P.List.get_i64(out, P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), P.List.get_i64(out, P.U64.to_u32(j))), P.List.get_i64(out, P.U64.to_u32(P.U64.add(j, {P.U64{0, 1} : P.U64})))), {P.I64{0, 3} : P.I64}))
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      smoothen_3pass_q16.while_44(_fuel_44, P.U64.is_lt(j, last), j, last, scratch, out, n, pass, _fuel_42)

@unsafe def smoothen_3pass_q16.while_42(_fuel_42: Nat, _cond: Bool, +pass: P.U64, +scratch: List<&2, P.I64>, +out: List<&2, P.I64>, +n: P.U64) -> Bool:
  match _fuel_42 _cond:
    case 0n _:
      smoothen_3pass_q16.while_exit_43(pass, scratch, out, n)
    case 1n+_ False{}:
      smoothen_3pass_q16.while_exit_43(pass, scratch, out, n)
    case 1n+_fuel_42 True{}:
      +scratch = P.List.set_at(P.I64, scratch, U32.to_nat({0 : U32}), P.List.get_i64(out, {0 : U32}))
      +last = P.U64.sub(n, {P.U64{0, 1} : P.U64})
      +scratch = P.List.set_at(P.I64, scratch, U32.to_nat(P.U64.to_u32(last)), P.List.get_i64(out, P.U64.to_u32(last)))
      +j = {P.U64{0, 1} : P.U64}
      smoothen_3pass_q16.while_44(U32.to_nat(65536), P.U64.is_lt(j, last), j, last, scratch, out, n, pass, _fuel_42)

def smoothen_3pass_q16.while_exit_41(+i: P.U64, +n: P.U64, +out: List<&2, P.I64>, +input: List<&2, P.I64>, +scratch: List<&2, P.I64>) -> Bool:
  +pass = {P.U64{0, 0} : P.U64}
  smoothen_3pass_q16.while_42(U32.to_nat(65536), P.U64.is_lt(pass, {P.U64{0, 3} : P.U64}), pass, scratch, out, n)

def smoothen_3pass_q16.while_40(_fuel_40: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +out: List<&2, P.I64>, +input: List<&2, P.I64>, +scratch: List<&2, P.I64>) -> Bool:
  match _fuel_40 _cond:
    case 0n _:
      smoothen_3pass_q16.while_exit_41(i, n, out, input, scratch)
    case 1n+_ False{}:
      smoothen_3pass_q16.while_exit_41(i, n, out, input, scratch)
    case 1n+_fuel_40 True{}:
      +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(i)), P.List.get_i64(input, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      smoothen_3pass_q16.while_40(_fuel_40, P.U64.is_lt(i, n), i, n, out, input, scratch)

def smoothen_3pass_q16.if_39(cond: Bool, +n: P.U64, +out: List<&2, P.I64>, +input: List<&2, P.I64>, +scratch: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      smoothen_3pass_q16.while_40(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, out, input, scratch)

def smoothen_3pass_q16(+input: List<&2, P.I64>, +out: List<&2, P.I64>, +scratch: List<&2, P.I64>) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(P.I64, input))
  smoothen_3pass_q16.if_39(((P.U64.is_ne(P.U64.from_u32(P.List.len_u32(P.I64, out)), n) || P.U64.is_ne(P.U64.from_u32(P.List.len_u32(P.I64, scratch)), n)) || P.U64.is_eq(n, {P.U64{0, 0} : P.U64})), n, out, input, scratch)

def waveform_peaks.while_exit_51(+b: P.U64, +nb: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +out: List<&2, P.I32>) -> P.U64:
  nb

@unsafe def waveform_peaks.if_54(cond: Bool, +peak: P.I64, +out: List<&2, P.I32>, +b: P.U64, +nb: P.U64, +_fuel_50: Nat, +block: P.U64, +samples: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      +peak = {P.I64{0, 32767} : P.I64}
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(b)), P.I64.to_i32(peak))
      +b = P.U64.add(b, {P.U64{0, 1} : P.U64})
      waveform_peaks.while_50(_fuel_50, P.U64.is_lt(b, nb), b, nb, block, samples, out)
    case False{}:
      +out = P.List.set_at(P.I32, out, U32.to_nat(P.U64.to_u32(b)), P.I64.to_i32(peak))
      +b = P.U64.add(b, {P.U64{0, 1} : P.U64})
      waveform_peaks.while_50(_fuel_50, P.U64.is_lt(b, nb), b, nb, block, samples, out)

def waveform_peaks.while_exit_53(+j: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +base: P.U64, +peak: P.I64, +out: List<&2, P.I32>, +b: P.U64, +nb: P.U64, +_fuel_50: Nat) -> P.U64:
  waveform_peaks.if_54(P.I64.is_gt(peak, {P.I64{0, 32767} : P.I64}), peak, out, b, nb, _fuel_50, block, samples)

@unsafe def waveform_peaks.if_56(cond: Bool, +peak: P.I64, +v: P.I64, +j: P.U64, +block: P.U64, +_fuel_52: Nat, +samples: List<&2, P.I32>, +base: P.U64, +out: List<&2, P.I32>, +b: P.U64, +nb: P.U64, +_fuel_50: Nat) -> P.U64:
  match cond:
    case True{}:
      +peak = v
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      waveform_peaks.while_52(_fuel_52, P.U64.is_lt(j, block), j, block, samples, base, peak, out, b, nb, _fuel_50)
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      waveform_peaks.while_52(_fuel_52, P.U64.is_lt(j, block), j, block, samples, base, peak, out, b, nb, _fuel_50)

@unsafe def waveform_peaks.if_57(cond: Bool, +peak: P.I64, +v: P.I64, +j: P.U64, +block: P.U64, +_fuel_52: Nat, +samples: List<&2, P.I32>, +base: P.U64, +out: List<&2, P.I32>, +b: P.U64, +nb: P.U64, +_fuel_50: Nat) -> P.U64:
  match cond:
    case True{}:
      +peak = v
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      waveform_peaks.while_52(_fuel_52, P.U64.is_lt(j, block), j, block, samples, base, peak, out, b, nb, _fuel_50)
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      waveform_peaks.while_52(_fuel_52, P.U64.is_lt(j, block), j, block, samples, base, peak, out, b, nb, _fuel_50)

def waveform_peaks.if_55(cond: Bool, +v: P.I64, +peak: P.I64, +j: P.U64, +block: P.U64, +_fuel_52: Nat, +samples: List<&2, P.I32>, +base: P.U64, +out: List<&2, P.I32>, +b: P.U64, +nb: P.U64, +_fuel_50: Nat) -> P.U64:
  match cond:
    case True{}:
      +v = P.I64.neg(v)
      waveform_peaks.if_56(P.I64.is_gt(v, peak), peak, v, j, block, _fuel_52, samples, base, out, b, nb, _fuel_50)
    case False{}:
      waveform_peaks.if_57(P.I64.is_gt(v, peak), peak, v, j, block, _fuel_52, samples, base, out, b, nb, _fuel_50)

@unsafe def waveform_peaks.while_52(_fuel_52: Nat, _cond: Bool, +j: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +base: P.U64, +peak: P.I64, +out: List<&2, P.I32>, +b: P.U64, +nb: P.U64, +_fuel_50: Nat) -> P.U64:
  match _fuel_52 _cond:
    case 0n _:
      waveform_peaks.while_exit_53(j, block, samples, base, peak, out, b, nb, _fuel_50)
    case 1n+_ False{}:
      waveform_peaks.while_exit_53(j, block, samples, base, peak, out, b, nb, _fuel_50)
    case 1n+_fuel_52 True{}:
      +v = P.I64.from_i32(P.List.get_i32(samples, P.U64.to_u32(P.U64.add(base, j))))
      waveform_peaks.if_55(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v, peak, j, block, _fuel_52, samples, base, out, b, nb, _fuel_50)

@unsafe def waveform_peaks.while_50(_fuel_50: Nat, _cond: Bool, +b: P.U64, +nb: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +out: List<&2, P.I32>) -> P.U64:
  match _fuel_50 _cond:
    case 0n _:
      waveform_peaks.while_exit_51(b, nb, block, samples, out)
    case 1n+_ False{}:
      waveform_peaks.while_exit_51(b, nb, block, samples, out)
    case 1n+_fuel_50 True{}:
      +base = P.U64.mul(b, block)
      +peak = {P.I64{0, 0} : P.I64}
      +j = {P.U64{0, 0} : P.U64}
      waveform_peaks.while_52(U32.to_nat(65536), P.U64.is_lt(j, block), j, block, samples, base, peak, out, b, nb, _fuel_50)

def waveform_peaks.if_49(cond: Bool, +nb: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +out: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +b = {P.U64{0, 0} : P.U64}
      waveform_peaks.while_50(U32.to_nat(65536), P.U64.is_lt(b, nb), b, nb, block, samples, out)

def waveform_peaks.if_48(cond: Bool, +samples: List<&2, P.I32>, +nb: P.U64, +out: List<&2, P.I32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +block = P.U64.div(P.U64.from_u32(P.List.len_u32(P.I32, samples)), nb)
      waveform_peaks.if_49(P.U64.is_eq(block, {P.U64{0, 0} : P.U64}), nb, block, samples, out)

def waveform_peaks(+samples: List<&2, P.I32>, +out: List<&2, P.I32>) -> P.U64:
  +nb = P.U64.from_u32(P.List.len_u32(P.I32, out))
  waveform_peaks.if_48((P.U64.is_eq(nb, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, samples)), nb)), samples, nb, out)

def waveform_avg_abs_q16.while_exit_61(+b: P.U64, +nb: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +out: List<&2, P.I64>) -> P.U64:
  nb

@unsafe def waveform_avg_abs_q16.while_exit_63(+j: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +base: P.U64, +sum: P.I64, +out: List<&2, P.I64>, +b: P.U64, +nb: P.U64, +_fuel_60: Nat) -> P.U64:
  +avg = P.I64.div(sum, P.I64.from_u64(block))
  +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(b)), C_remotion_animate_fixed.clamp_i64(P.I64.mul(avg, {P.I64{0, 2} : P.I64}), {P.I64{0, 0} : P.I64}, Q16_ONE()))
  +b = P.U64.add(b, {P.U64{0, 1} : P.U64})
  waveform_avg_abs_q16.while_60(_fuel_60, P.U64.is_lt(b, nb), b, nb, block, samples, out)

@unsafe def waveform_avg_abs_q16.if_64(cond: Bool, +v: P.I64, +sum: P.I64, +j: P.U64, +block: P.U64, +_fuel_62: Nat, +samples: List<&2, P.I32>, +base: P.U64, +out: List<&2, P.I64>, +b: P.U64, +nb: P.U64, +_fuel_60: Nat) -> P.U64:
  match cond:
    case True{}:
      +v = P.I64.neg(v)
      +sum = P.I64.add(sum, v)
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      waveform_avg_abs_q16.while_62(_fuel_62, P.U64.is_lt(j, block), j, block, samples, base, sum, out, b, nb, _fuel_60)
    case False{}:
      +sum = P.I64.add(sum, v)
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      waveform_avg_abs_q16.while_62(_fuel_62, P.U64.is_lt(j, block), j, block, samples, base, sum, out, b, nb, _fuel_60)

@unsafe def waveform_avg_abs_q16.while_62(_fuel_62: Nat, _cond: Bool, +j: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +base: P.U64, +sum: P.I64, +out: List<&2, P.I64>, +b: P.U64, +nb: P.U64, +_fuel_60: Nat) -> P.U64:
  match _fuel_62 _cond:
    case 0n _:
      waveform_avg_abs_q16.while_exit_63(j, block, samples, base, sum, out, b, nb, _fuel_60)
    case 1n+_ False{}:
      waveform_avg_abs_q16.while_exit_63(j, block, samples, base, sum, out, b, nb, _fuel_60)
    case 1n+_fuel_62 True{}:
      +v = P.I64.from_i32(P.List.get_i32(samples, P.U64.to_u32(P.U64.add(base, j))))
      waveform_avg_abs_q16.if_64(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v, sum, j, block, _fuel_62, samples, base, out, b, nb, _fuel_60)

@unsafe def waveform_avg_abs_q16.while_60(_fuel_60: Nat, _cond: Bool, +b: P.U64, +nb: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +out: List<&2, P.I64>) -> P.U64:
  match _fuel_60 _cond:
    case 0n _:
      waveform_avg_abs_q16.while_exit_61(b, nb, block, samples, out)
    case 1n+_ False{}:
      waveform_avg_abs_q16.while_exit_61(b, nb, block, samples, out)
    case 1n+_fuel_60 True{}:
      +base = P.U64.mul(b, block)
      +sum = {P.I64{0, 0} : P.I64}
      +j = {P.U64{0, 0} : P.U64}
      waveform_avg_abs_q16.while_62(U32.to_nat(65536), P.U64.is_lt(j, block), j, block, samples, base, sum, out, b, nb, _fuel_60)

def waveform_avg_abs_q16.if_59(cond: Bool, +nb: P.U64, +block: P.U64, +samples: List<&2, P.I32>, +out: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +b = {P.U64{0, 0} : P.U64}
      waveform_avg_abs_q16.while_60(U32.to_nat(65536), P.U64.is_lt(b, nb), b, nb, block, samples, out)

def waveform_avg_abs_q16.if_58(cond: Bool, +samples: List<&2, P.I32>, +nb: P.U64, +out: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +block = P.U64.div(P.U64.from_u32(P.List.len_u32(P.I32, samples)), nb)
      waveform_avg_abs_q16.if_59(P.U64.is_eq(block, {P.U64{0, 0} : P.U64}), nb, block, samples, out)

def waveform_avg_abs_q16(+samples: List<&2, P.I32>, +out: List<&2, P.I64>) -> P.U64:
  +nb = P.U64.from_u32(P.List.len_u32(P.I64, out))
  waveform_avg_abs_q16.if_58((P.U64.is_eq(nb, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, samples)), nb)), samples, nb, out)
