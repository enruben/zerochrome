import Base
import ../../rt/prim.bend as P
import ../remotion_render/audio.bend as C_remotion_render_audio

type WavHeader is Data:
  WavHeader{sample_rate: U32, channels: U32, data_offset: P.U64, total_sample_frames: U32}

def WavHeader.get_sample_rate(s: WavHeader) -> U32:
  match s:
    case WavHeader{sample_rate, _, _, _}:
      sample_rate

def WavHeader.get_channels(s: WavHeader) -> U32:
  match s:
    case WavHeader{_, channels, _, _}:
      channels

def WavHeader.get_data_offset(s: WavHeader) -> P.U64:
  match s:
    case WavHeader{_, _, data_offset, _}:
      data_offset

def WavHeader.get_total_sample_frames(s: WavHeader) -> U32:
  match s:
    case WavHeader{_, _, _, total_sample_frames}:
      total_sample_frames

type WavScan is Data:
  WavScan{found_fmt: Bool, found_data: Bool, sample_rate: U32, channels: U32, data_offset: P.U64, data_size: P.U64}

def WavScan.get_found_fmt(s: WavScan) -> Bool:
  match s:
    case WavScan{found_fmt, _, _, _, _, _}:
      found_fmt

def WavScan.get_found_data(s: WavScan) -> Bool:
  match s:
    case WavScan{_, found_data, _, _, _, _}:
      found_data

def WavScan.get_sample_rate(s: WavScan) -> U32:
  match s:
    case WavScan{_, _, sample_rate, _, _, _}:
      sample_rate

def WavScan.get_channels(s: WavScan) -> U32:
  match s:
    case WavScan{_, _, _, channels, _, _}:
      channels

def WavScan.get_data_offset(s: WavScan) -> P.U64:
  match s:
    case WavScan{_, _, _, _, data_offset, _}:
      data_offset

def WavScan.get_data_size(s: WavScan) -> P.U64:
  match s:
    case WavScan{_, _, _, _, _, data_size}:
      data_size

type MixParams is Data:
  MixParams{out_base: P.U64, out_sr: P.U64, count: P.U64, l_scale: P.I64, r_scale: P.I64}

def MixParams.get_out_base(s: MixParams) -> P.U64:
  match s:
    case MixParams{out_base, _, _, _, _}:
      out_base

def MixParams.get_out_sr(s: MixParams) -> P.U64:
  match s:
    case MixParams{_, out_sr, _, _, _}:
      out_sr

def MixParams.get_count(s: MixParams) -> P.U64:
  match s:
    case MixParams{_, _, count, _, _}:
      count

def MixParams.get_l_scale(s: MixParams) -> P.I64:
  match s:
    case MixParams{_, _, _, l_scale, _}:
      l_scale

def MixParams.get_r_scale(s: MixParams) -> P.I64:
  match s:
    case MixParams{_, _, _, _, r_scale}:
      r_scale

def read_u16_le.if_1(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({8 : U32})))

def read_u16_le(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_u16_le.if_1(P.U64.is_ge(P.U64.add(off, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def read_u32_le.if_2(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(U32.or(U32.or(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({8 : U32}))), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), U32.to_nat({16 : U32}))), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))), U32.to_nat({24 : U32})))

def read_u32_le(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_u32_le.if_2(P.U64.is_ge(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def read_i16_le(+bytes: List<&2, U32>, +off: P.U64) -> P.I32:
  P.I32.from_u32(read_u16_le(bytes, off))

def tag_eq(+bytes: List<&2, U32>, +off: P.U64, +a: U32, +b: U32, +c: U32, +d: U32) -> Bool:
  ((((P.U64.is_lt(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))) && U32.is_eq(P.List.get_u32(bytes, P.U64.to_u32(off)), a)) && U32.is_eq(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), b)) && U32.is_eq(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), c)) && U32.is_eq(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))), d))

def parse_fmt_chunk.if_4(cond: Bool, +scan: WavScan, +sample_rate: U32, +channels: U32) -> Maybe<&2, WavScan>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, WavScan>}
    case False{}:
      {Some{{WavScan{{True{} : Bool}, WavScan.get_found_data(scan), sample_rate, channels, WavScan.get_data_offset(scan), WavScan.get_data_size(scan)} : WavScan}} : Maybe<&2, WavScan>}

def parse_fmt_chunk.if_3(cond: Bool, +bytes: List<&2, U32>, +payload: P.U64, +scan: WavScan) -> Maybe<&2, WavScan>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, WavScan>}
    case False{}:
      +audio_fmt = read_u16_le(bytes, payload)
      +channels = read_u16_le(bytes, P.U64.add(payload, {P.U64{0, 2} : P.U64}))
      +sample_rate = read_u32_le(bytes, P.U64.add(payload, {P.U64{0, 4} : P.U64}))
      +bits = read_u16_le(bytes, P.U64.add(payload, {P.U64{0, 14} : P.U64}))
      parse_fmt_chunk.if_4((((U32.is_ne(audio_fmt, {1 : U32}) || (U32.is_ne(channels, {1 : U32}) && U32.is_ne(channels, {2 : U32}))) || U32.is_eq(sample_rate, {0 : U32})) || U32.is_ne(bits, {16 : U32})), scan, sample_rate, channels)

def parse_fmt_chunk(+bytes: List<&2, U32>, +payload: P.U64, +chunk_size: P.U64, +scan: WavScan) -> Maybe<&2, WavScan>:
  parse_fmt_chunk.if_3((P.U64.is_lt(chunk_size, {P.U64{0, 16} : P.U64}) || P.U64.is_gt(P.U64.add(payload, {P.U64{0, 16} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes)))), bytes, payload, scan)

def advance_chunk.if_7(cond: Bool, +payload: P.U64, +csize: P.U64, +pad: P.U64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.U64>}
    case False{}:
      {Some{P.U64.add(P.U64.add(payload, csize), pad)} : Maybe<&2, P.U64>}

def advance_chunk.if_6(cond: Bool, +csize: P.U64, +rem: P.U64, +payload: P.U64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.U64>}
    case False{}:
      +pad = P.U64.and(csize, {P.U64{0, 1} : P.U64})
      advance_chunk.if_7(P.U64.is_gt(pad, P.U64.sub(rem, csize)), payload, csize, pad)

def advance_chunk.if_5(cond: Bool, +len: P.U64, +payload: P.U64, +csize: P.U64) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.U64>}
    case False{}:
      +rem = P.U64.sub(len, payload)
      advance_chunk.if_6(P.U64.is_gt(csize, rem), csize, rem, payload)

def advance_chunk(+len: P.U64, +payload: P.U64, +csize: P.U64) -> Maybe<&2, P.U64>:
  advance_chunk.if_5(P.U64.is_gt(payload, len), len, payload, csize)

def parse_wav_header.if_12(cond: Bool, +scan: WavScan, +frame_bytes: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.U64.to_u32(P.U64.div(WavScan.get_data_size(scan), frame_bytes))

def parse_wav_header.if_11(cond: Bool, +scan: WavScan) -> Maybe<&2, WavHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, WavHeader>}
    case False{}:
      +frame_bytes = P.U64.mul(P.U64.from_u32(WavScan.get_channels(scan)), {P.U64{0, 2} : P.U64})
      +total = parse_wav_header.if_12(P.U64.is_eq(frame_bytes, {P.U64{0, 0} : P.U64}), scan, frame_bytes)
      {Some{{WavHeader{WavScan.get_sample_rate(scan), WavScan.get_channels(scan), WavScan.get_data_offset(scan), total} : WavHeader}} : Maybe<&2, WavHeader>}

def parse_wav_header.while_exit_10(+pos: P.U64, +bytes: List<&2, U32>, +scan: WavScan) -> Maybe<&2, WavHeader>:
  parse_wav_header.if_11((Bool.not(WavScan.get_found_fmt(scan)) || Bool.not(WavScan.get_found_data(scan))), scan)

@unsafe def parse_wav_header.match_15(+scrut: Maybe<&2, P.U64>, +pos: P.U64, +bytes: List<&2, U32>, +scan: WavScan, +_fuel_9: Nat) -> Maybe<&2, WavHeader>:
  match scrut:
    case Some{+next}:
      +pos = next
      parse_wav_header.while_9(_fuel_9, (P.U64.is_le(P.U64.add(pos, {P.U64{0, 8} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))) && Bool.not((WavScan.get_found_fmt(scan) && WavScan.get_found_data(scan)))), pos, bytes, scan)
    case None{}:
      parse_wav_header.while_exit_10(pos, bytes, scan)

def parse_wav_header.match_14(+scrut: Maybe<&2, WavScan>, +scan: WavScan, +pos: P.U64, +bytes: List<&2, U32>, +payload: P.U64, +csize: P.U64, +_fuel_9: Nat) -> Maybe<&2, WavHeader>:
  match scrut:
    case Some{+s}:
      +scan = s
      parse_wav_header.match_15(advance_chunk(P.U64.from_u32(P.List.len_u32(U32, bytes)), payload, csize), pos, bytes, scan, _fuel_9)
    case None{}:
      {None{} : Maybe<&2, WavHeader>}

@unsafe def parse_wav_header.match_17(+scrut: Maybe<&2, P.U64>, +pos: P.U64, +bytes: List<&2, U32>, +scan: WavScan, +_fuel_9: Nat) -> Maybe<&2, WavHeader>:
  match scrut:
    case Some{+next}:
      +pos = next
      parse_wav_header.while_9(_fuel_9, (P.U64.is_le(P.U64.add(pos, {P.U64{0, 8} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))) && Bool.not((WavScan.get_found_fmt(scan) && WavScan.get_found_data(scan)))), pos, bytes, scan)
    case None{}:
      parse_wav_header.while_exit_10(pos, bytes, scan)

@unsafe def parse_wav_header.match_18(+scrut: Maybe<&2, P.U64>, +pos: P.U64, +bytes: List<&2, U32>, +scan: WavScan, +_fuel_9: Nat) -> Maybe<&2, WavHeader>:
  match scrut:
    case Some{+next}:
      +pos = next
      parse_wav_header.while_9(_fuel_9, (P.U64.is_le(P.U64.add(pos, {P.U64{0, 8} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))) && Bool.not((WavScan.get_found_fmt(scan) && WavScan.get_found_data(scan)))), pos, bytes, scan)
    case None{}:
      parse_wav_header.while_exit_10(pos, bytes, scan)

def parse_wav_header.if_16(cond: Bool, +bytes: List<&2, U32>, +payload: P.U64, +scan: WavScan, +csize: P.U64, +pos: P.U64, +_fuel_9: Nat) -> Maybe<&2, WavHeader>:
  match cond:
    case True{}:
      +avail = P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), payload)
      parse_wav_header.match_17(advance_chunk(P.U64.from_u32(P.List.len_u32(U32, bytes)), payload, csize), pos, bytes, scan, _fuel_9)
    case False{}:
      parse_wav_header.match_18(advance_chunk(P.U64.from_u32(P.List.len_u32(U32, bytes)), payload, csize), pos, bytes, scan, _fuel_9)

def parse_wav_header.if_13(cond: Bool, +scan: WavScan, +bytes: List<&2, U32>, +payload: P.U64, +csize: P.U64, +pos: P.U64, +_fuel_9: Nat) -> Maybe<&2, WavHeader>:
  match cond:
    case True{}:
      parse_wav_header.match_14(parse_fmt_chunk(bytes, payload, csize, scan), scan, pos, bytes, payload, csize, _fuel_9)
    case False{}:
      parse_wav_header.if_16(tag_eq(bytes, pos, {100 : U32}, {97 : U32}, {116 : U32}, {97 : U32}), bytes, payload, scan, csize, pos, _fuel_9)

@unsafe def parse_wav_header.while_9(_fuel_9: Nat, _cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +scan: WavScan) -> Maybe<&2, WavHeader>:
  match _fuel_9 _cond:
    case 0n _:
      parse_wav_header.while_exit_10(pos, bytes, scan)
    case 1n+_ False{}:
      parse_wav_header.while_exit_10(pos, bytes, scan)
    case 1n+_fuel_9 True{}:
      +csize = P.U64.from_u32(read_u32_le(bytes, P.U64.add(pos, {P.U64{0, 4} : P.U64})))
      +payload = P.U64.add(pos, {P.U64{0, 8} : P.U64})
      parse_wav_header.if_13(tag_eq(bytes, pos, {102 : U32}, {109 : U32}, {116 : U32}, {32 : U32}), scan, bytes, payload, csize, pos, _fuel_9)

def parse_wav_header.if_8(cond: Bool, +bytes: List<&2, U32>) -> Maybe<&2, WavHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, WavHeader>}
    case False{}:
      +scan = {WavScan{{False{} : Bool}, {False{} : Bool}, {0 : U32}, {0 : U32}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : WavScan}
      +pos = {P.U64{0, 12} : P.U64}
      parse_wav_header.while_9(U32.to_nat(65536), (P.U64.is_le(P.U64.add(pos, {P.U64{0, 8} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))) && Bool.not((WavScan.get_found_fmt(scan) && WavScan.get_found_data(scan)))), pos, bytes, scan)

def parse_wav_header(+bytes: List<&2, U32>) -> Maybe<&2, WavHeader>:
  parse_wav_header.if_8(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 12} : P.U64}) || Bool.not(tag_eq(bytes, {P.U64{0, 0} : P.U64}, {82 : U32}, {73 : U32}, {70 : U32}, {70 : U32}))) || Bool.not(tag_eq(bytes, {P.U64{0, 8} : P.U64}, {87 : U32}, {65 : U32}, {86 : U32}, {69 : U32}))), bytes)

def clamp_i16.if_20(cond: Bool, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(32768))
    case False{}:
      P.I64.to_i32(v)

def clamp_i16.if_19(cond: Bool, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(32767)
    case False{}:
      clamp_i16.if_20(P.I64.is_lt(v, {P.I64{4294967295, 4294934528} : P.I64}), v)

def clamp_i16(+v: P.I64) -> P.I32:
  clamp_i16.if_19(P.I64.is_gt(v, {P.I64{0, 32767} : P.I64}), v)

def read_wav_stereo_sample.if_22(cond: Bool, +hdr: WavHeader, +idx: P.U64, +wav: List<&2, U32>) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +off = P.U64.add(WavHeader.get_data_offset(hdr), P.U64.mul(idx, {P.U64{0, 2} : P.U64}))
      +v = P.I64.from_i32(read_i16_le(wav, off))
      P.Tup2{v, v}
    case False{}:
      +off = P.U64.add(WavHeader.get_data_offset(hdr), P.U64.mul(idx, {P.U64{0, 4} : P.U64}))
      +l = P.I64.from_i32(read_i16_le(wav, off))
      +r = P.I64.from_i32(read_i16_le(wav, P.U64.add(off, {P.U64{0, 2} : P.U64})))
      P.Tup2{l, r}

def read_wav_stereo_sample.if_21(cond: Bool, +hdr: WavHeader, +idx: P.U64, +wav: List<&2, U32>) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      read_wav_stereo_sample.if_22(U32.is_eq(WavHeader.get_channels(hdr), {1 : U32}), hdr, idx, wav)

def read_wav_stereo_sample(+wav: List<&2, U32>, +hdr: WavHeader, +idx: P.U64) -> P.Tup2<P.I64, P.I64>:
  read_wav_stereo_sample.if_21(P.U64.is_ge(idx, P.U64.from_u32(WavHeader.get_total_sample_frames(hdr))), hdr, idx, wav)

def sample_wav_interp.unpack_27(tup: P.Tup2<P.I64, P.I64>, +l0: P.I64, +frac: P.I64, +r0: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+l1, +r1}:
      P.Tup2{P.I64.add(l0, P.I64.div(P.I64.mul(P.I64.sub(l1, l0), frac), {P.I64{0, 65536} : P.I64})), P.I64.add(r0, P.I64.div(P.I64.mul(P.I64.sub(r1, r0), frac), {P.I64{0, 65536} : P.I64}))}

def sample_wav_interp.if_26(cond: Bool, +l0: P.I64, +r0: P.I64, +rem: P.U64, +out_sr: P.U64, +wav: List<&2, U32>, +hdr: WavHeader, +src_idx: P.U64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{l0, r0}
    case False{}:
      +frac = P.I64.from_u64(P.U64.div(P.U64.mul(rem, {P.U64{0, 65536} : P.U64}), out_sr))
      sample_wav_interp.unpack_27(read_wav_stereo_sample(wav, hdr, P.U64.add(src_idx, {P.U64{0, 1} : P.U64})), l0, frac, r0)

def sample_wav_interp.unpack_25(tup: P.Tup2<P.I64, P.I64>, +num: P.U64, +out_sr: P.U64, +src_idx: P.U64, +total: P.U64, +wav: List<&2, U32>, +hdr: WavHeader) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+l0, +r0}:
      +rem = P.U64.mod(num, out_sr)
      sample_wav_interp.if_26((P.U64.is_eq(rem, {P.U64{0, 0} : P.U64}) || P.U64.is_ge(P.U64.add(src_idx, {P.U64{0, 1} : P.U64}), total)), l0, r0, rem, out_sr, wav, hdr, src_idx)

def sample_wav_interp.if_24(cond: Bool, +wav: List<&2, U32>, +hdr: WavHeader, +src_idx: P.U64, +num: P.U64, +out_sr: P.U64, +total: P.U64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      sample_wav_interp.unpack_25(read_wav_stereo_sample(wav, hdr, src_idx), num, out_sr, src_idx, total, wav, hdr)

def sample_wav_interp.if_23(cond: Bool, +out_s: P.U64, +hdr: WavHeader, +out_sr: P.U64, +wav: List<&2, U32>) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +num = P.U64.mul(out_s, P.U64.from_u32(WavHeader.get_sample_rate(hdr)))
      +src_idx = P.U64.div(num, out_sr)
      +total = P.U64.from_u32(WavHeader.get_total_sample_frames(hdr))
      sample_wav_interp.if_24(P.U64.is_ge(src_idx, total), wav, hdr, src_idx, num, out_sr, total)

def sample_wav_interp(+wav: List<&2, U32>, +hdr: WavHeader, +out_s: P.U64, +out_sr: P.U64) -> P.Tup2<P.I64, P.I64>:
  sample_wav_interp.if_23((P.U64.is_eq(out_sr, {P.U64{0, 0} : P.U64}) || U32.is_eq(WavHeader.get_total_sample_frames(hdr), {0 : U32})), out_s, hdr, out_sr, wav)

def mix_wav_samples.while_exit_29(+s: P.U64, +p: MixParams, +out_stereo: List<&2, P.I32>, +wav: List<&2, U32>, +hdr: WavHeader) -> Unit:
  Unit{}

@unsafe def mix_wav_samples.unpack_31(tup: P.Tup2<P.I64, P.I64>, +p: MixParams, +out_stereo: List<&2, P.I32>, +idx: P.U64, +s: P.U64, +_fuel_28: Nat, +wav: List<&2, U32>, +hdr: WavHeader) -> Unit:
  match tup:
    case P.Tup2{+sl, +sr}:
      +l = clamp_i16(P.I64.div(P.I64.mul(sl, MixParams.get_l_scale(p)), {P.I64{0, 5000} : P.I64}))
      +r = clamp_i16(P.I64.div(P.I64.mul(sr, MixParams.get_r_scale(p)), {P.I64{0, 5000} : P.I64}))
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(idx)), C_remotion_render_audio.mix_clamp_i16(P.List.get_i32(out_stereo, P.U64.to_u32(idx)), l))
      +out_stereo = P.List.set_at(P.I32, out_stereo, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), C_remotion_render_audio.mix_clamp_i16(P.List.get_i32(out_stereo, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), r))
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      mix_wav_samples.while_28(_fuel_28, P.U64.is_lt(s, MixParams.get_count(p)), s, p, out_stereo, wav, hdr)

@unsafe def mix_wav_samples.if_30(cond: Bool, +wav: List<&2, U32>, +hdr: WavHeader, +p: MixParams, +s: P.U64, +out_stereo: List<&2, P.I32>, +idx: P.U64, +_fuel_28: Nat) -> Unit:
  match cond:
    case True{}:
      mix_wav_samples.unpack_31(sample_wav_interp(wav, hdr, P.U64.add(MixParams.get_out_base(p), s), MixParams.get_out_sr(p)), p, out_stereo, idx, s, _fuel_28, wav, hdr)
    case False{}:
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      mix_wav_samples.while_28(_fuel_28, P.U64.is_lt(s, MixParams.get_count(p)), s, p, out_stereo, wav, hdr)

@unsafe def mix_wav_samples.while_28(_fuel_28: Nat, _cond: Bool, +s: P.U64, +p: MixParams, +out_stereo: List<&2, P.I32>, +wav: List<&2, U32>, +hdr: WavHeader) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      mix_wav_samples.while_exit_29(s, p, out_stereo, wav, hdr)
    case 1n+_ False{}:
      mix_wav_samples.while_exit_29(s, p, out_stereo, wav, hdr)
    case 1n+_fuel_28 True{}:
      +idx = P.U64.mul(s, {P.U64{0, 2} : P.U64})
      mix_wav_samples.if_30(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, out_stereo))), wav, hdr, p, s, out_stereo, idx, _fuel_28)

def mix_wav_samples(+wav: List<&2, U32>, +hdr: WavHeader, +p: MixParams, +out_stereo: List<&2, P.I32>) -> Unit:
  +s = {P.U64{0, 0} : P.U64}
  mix_wav_samples.while_28(U32.to_nat(65536), P.U64.is_lt(s, MixParams.get_count(p)), s, p, out_stereo, wav, hdr)

def mix_wav_frame.if_36(cond: Bool, +spf: P.U64, +max_frames: P.U64) -> P.U64:
  match cond:
    case True{}:
      spf
    case False{}:
      max_frames

def mix_wav_frame.if_37(cond: Bool, +volume_pct: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 200} : P.I64}
    case False{}:
      P.I64.from_u32(volume_pct)

def mix_wav_frame.if_38(cond: Bool, +pan_pct: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 100} : P.I64}
    case False{}:
      P.I64.from_u32(pan_pct)

def mix_wav_frame.if_39(cond: Bool, +pan: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 50} : P.I64}
    case False{}:
      P.I64.sub({P.I64{0, 100} : P.I64}, pan)

def mix_wav_frame.if_40(cond: Bool, +pan: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 50} : P.I64}
    case False{}:
      pan

def mix_wav_frame.if_35(cond: Bool, +out_sample_rate: U32, +fps: U32, +out_stereo: List<&2, P.I32>, +volume_pct: U32, +pan_pct: U32, +frame: U32, +start_frame: U32, +trim_frames: U32, +wav_bytes: List<&2, U32>, +hdr: WavHeader) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +spf = P.U64.from_u32((out_sample_rate / fps : U32))
      +max_frames = P.U64.div(P.U64.from_u32(P.List.len_u32(P.I32, out_stereo)), {P.U64{0, 2} : P.U64})
      +count = mix_wav_frame.if_36(P.U64.is_lt(spf, max_frames), spf, max_frames)
      +vol = mix_wav_frame.if_37(U32.is_gt(volume_pct, {200 : U32}), volume_pct)
      +pan = mix_wav_frame.if_38(U32.is_gt(pan_pct, {100 : U32}), pan_pct)
      +l_gain = mix_wav_frame.if_39(P.I64.is_le(pan, {P.I64{0, 50} : P.I64}), pan)
      +r_gain = mix_wav_frame.if_40(P.I64.is_ge(pan, {P.I64{0, 50} : P.I64}), pan)
      +src_frame = P.U64.add(P.U64.from_u32((frame - start_frame : U32)), P.U64.from_u32(trim_frames))
      +p = {MixParams{P.U64.mul(src_frame, spf), P.U64.from_u32(out_sample_rate), count, P.I64.mul(vol, l_gain), P.I64.mul(vol, r_gain)} : MixParams}
      _ = mix_wav_samples(wav_bytes, hdr, p, out_stereo)
      {True{} : Bool}

def mix_wav_frame.if_34(cond: Bool, +volume_pct: U32, +hdr: WavHeader, +out_sample_rate: U32, +fps: U32, +out_stereo: List<&2, P.I32>, +pan_pct: U32, +frame: U32, +start_frame: U32, +trim_frames: U32, +wav_bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      mix_wav_frame.if_35((U32.is_eq(volume_pct, {0 : U32}) || U32.is_eq(WavHeader.get_total_sample_frames(hdr), {0 : U32})), out_sample_rate, fps, out_stereo, volume_pct, pan_pct, frame, start_frame, trim_frames, wav_bytes, hdr)

def mix_wav_frame.if_33(cond: Bool, +frame: U32, +start_frame: U32, +duration_frames: U32, +volume_pct: U32, +hdr: WavHeader, +out_sample_rate: U32, +fps: U32, +out_stereo: List<&2, P.I32>, +pan_pct: U32, +trim_frames: U32, +wav_bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      mix_wav_frame.if_34((U32.is_lt(frame, start_frame) || (U32.is_gt(duration_frames, {0 : U32}) && U32.is_ge((frame - start_frame : U32), duration_frames))), volume_pct, hdr, out_sample_rate, fps, out_stereo, pan_pct, frame, start_frame, trim_frames, wav_bytes)

def mix_wav_frame.match_32(+scrut: Maybe<&2, WavHeader>, +fps: U32, +out_sample_rate: U32, +frame: U32, +start_frame: U32, +duration_frames: U32, +volume_pct: U32, +out_stereo: List<&2, P.I32>, +pan_pct: U32, +trim_frames: U32, +wav_bytes: List<&2, U32>) -> Bool:
  match scrut:
    case Some{+h}:
      +hdr = h
      mix_wav_frame.if_33((U32.is_eq(fps, {0 : U32}) || U32.is_eq(out_sample_rate, {0 : U32})), frame, start_frame, duration_frames, volume_pct, hdr, out_sample_rate, fps, out_stereo, pan_pct, trim_frames, wav_bytes)
    case None{}:
      {False{} : Bool}

def mix_wav_frame(+wav_bytes: List<&2, U32>, +start_frame: U32, +duration_frames: U32, +trim_frames: U32, +volume_pct: U32, +pan_pct: U32, +frame: U32, +fps: U32, +out_sample_rate: U32, +out_stereo: List<&2, P.I32>) -> Bool:
  mix_wav_frame.match_32(parse_wav_header(wav_bytes), fps, out_sample_rate, frame, start_frame, duration_frames, volume_pct, out_stereo, pan_pct, trim_frames, wav_bytes)
