import Base
import ../../rt/prim.bend as P

def STDIN_FD() -> U32:
  {0 : U32}

def STDOUT_FD() -> U32:
  {1 : U32}

def STDERR_FD() -> U32:
  {2 : U32}

def EINTR_CODE() -> P.I32:
  P.I32.from_u32(4)

def write_all.while_exit_2(+rest: List<&2, U32>, +fd: U32) -> Bool:
  {True{} : Bool}

@unsafe def write_all.if_4(cond: Bool) -> Bool:
  match cond:
    case True{}:
      write_all.while_1(_fuel_1, P.U64.is_gt(P.U64{0, 0}, {P.U64{0, 0} : P.U64}), rest, fd)
    case False{}:
      {False{} : Bool}

@unsafe def write_all.match_3(+scrut: U32, +rest: List<&2, U32>, +_fuel_1: Nat, +fd: U32) -> Bool:
  match scrut:
    case Done{+count}:
      write_all.while_1(_fuel_1, P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, rest)), {P.U64{0, 0} : P.U64}), rest, fd)
    case Fail{+err}:
      write_all.if_4(U32.is_eq(U32.get_code(err), EINTR_CODE()))

@unsafe def write_all.while_1(_fuel_1: Nat, _cond: Bool, +rest: List<&2, U32>, +fd: U32) -> Bool:
  match _fuel_1 _cond:
    case 0n _:
      write_all.while_exit_2(rest, fd)
    case 1n+_ False{}:
      write_all.while_exit_2(rest, fd)
    case 1n+_fuel_1 True{}:
      write_all.match_3(std.io(fd, rest), rest, _fuel_1, fd)

def write_all(+fd: U32, +data: List<&2, U32>) -> Bool:
  +rest = data
  write_all.while_1(U32.to_nat(65536), P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, rest)), {P.U64{0, 0} : P.U64}), rest, fd)

def read_stdin.while_exit_6(rest: P.Buf, +total: P.U64) -> P.U64:
  total

@unsafe def read_stdin.if_8(cond: Bool, +total: P.U64) -> P.U64:
  match cond:
    case True{}:
      read_stdin.while_5(_fuel_5, P.U64.is_gt(P.U64{0, 0}, {P.U64{0, 0} : P.U64}), rest, total)
    case False{}:
      total

@unsafe def read_stdin.match_7(+scrut: U32, rest: P.Buf, +_fuel_5: Nat, +total: P.U64) -> P.U64:
  match scrut:
    case Done{+count}:
      read_stdin.while_5(_fuel_5, P.U64.is_gt(P.U64{0, 0}, {P.U64{0, 0} : P.U64}), rest, total)
    case Fail{+err}:
      read_stdin.if_8(U32.is_eq(U32.get_code(err), EINTR_CODE()), total)

@unsafe def read_stdin.while_5(_fuel_5: Nat, _cond: Bool, rest: P.Buf, +total: P.U64) -> P.U64:
  match _fuel_5 _cond:
    case 0n _:
      read_stdin.while_exit_6(rest, total)
    case 1n+_ False{}:
      read_stdin.while_exit_6(rest, total)
    case 1n+_fuel_5 True{}:
      read_stdin.match_7(std.io(STDIN_FD(), rest), rest, _fuel_5, total)

def read_stdin(buf: P.Buf) -> P.U64:
  +total = {P.U64{0, 0} : P.U64}
  rest = buf
  read_stdin.while_5(U32.to_nat(65536), P.U64.is_gt(P.U64{0, 0}, {P.U64{0, 0} : P.U64}), rest, total)

def push_u32_ascii.while_exit_11(+i: P.U64, +cursor: P.U64, buf: P.Buf, +digits: List<&2, U32>) -> P.U64:
  cursor

def push_u32_ascii.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +cursor: P.U64, buf: P.Buf, +digits: List<&2, U32>) -> P.U64:
  match _fuel_10 _cond:
    case 0n _:
      push_u32_ascii.while_exit_11(i, cursor, buf, digits)
    case 1n+_ False{}:
      push_u32_ascii.while_exit_11(i, cursor, buf, digits)
    case 1n+_fuel_10 True{}:
      +i = P.U64.sub(i, {P.U64{0, 1} : P.U64})
      +cursor = P.U64.add(cursor, {P.U64{0, 1} : P.U64})
      push_u32_ascii.while_10(_fuel_10, (P.U64.is_gt(i, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(cursor, P.U64{0, 0})), i, cursor, buf, digits)

def push_u32_ascii.while_exit_15(+i: P.U64, +cursor: P.U64, buf: P.Buf, +digits: List<&2, U32>) -> P.U64:
  cursor

def push_u32_ascii.while_14(_fuel_14: Nat, _cond: Bool, +i: P.U64, +cursor: P.U64, buf: P.Buf, +digits: List<&2, U32>) -> P.U64:
  match _fuel_14 _cond:
    case 0n _:
      push_u32_ascii.while_exit_15(i, cursor, buf, digits)
    case 1n+_ False{}:
      push_u32_ascii.while_exit_15(i, cursor, buf, digits)
    case 1n+_fuel_14 True{}:
      +i = P.U64.sub(i, {P.U64{0, 1} : P.U64})
      +cursor = P.U64.add(cursor, {P.U64{0, 1} : P.U64})
      push_u32_ascii.while_14(_fuel_14, (P.U64.is_gt(i, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(cursor, P.U64{0, 0})), i, cursor, buf, digits)

def push_u32_ascii.while_exit_13(+val: U32, +count: P.U64, +digits: List<&2, U32>, +pos: P.U64, buf: P.Buf) -> P.U64:
  +cursor = pos
  +i = count
  push_u32_ascii.while_14(U32.to_nat(65536), (P.U64.is_gt(i, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(cursor, P.U64{0, 0})), i, cursor, buf, digits)

def push_u32_ascii.while_12(_fuel_12: Nat, _cond: Bool, +val: U32, +count: P.U64, +digits: List<&2, U32>, +pos: P.U64, buf: P.Buf) -> P.U64:
  match _fuel_12 _cond:
    case 0n _:
      push_u32_ascii.while_exit_13(val, count, digits, pos, buf)
    case 1n+_ False{}:
      push_u32_ascii.while_exit_13(val, count, digits, pos, buf)
    case 1n+_fuel_12 True{}:
      +val = (val / {10 : U32} : U32)
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      push_u32_ascii.while_12(_fuel_12, (U32.is_gt(val, {0 : U32}) && P.U64.is_lt(count, {P.U64{0, 10} : P.U64})), val, count, digits, pos, buf)

def push_u32_ascii.if_9(cond: Bool, +digits: List<&2, U32>, +count: P.U64, +pos: P.U64, buf: P.Buf, +val: U32) -> P.U64:
  match cond:
    case True{}:
      +count = {P.U64{0, 1} : P.U64}
      +cursor = pos
      +i = count
      push_u32_ascii.while_10(U32.to_nat(65536), (P.U64.is_gt(i, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(cursor, P.U64{0, 0})), i, cursor, buf, digits)
    case False{}:
      push_u32_ascii.while_12(U32.to_nat(65536), (U32.is_gt(val, {0 : U32}) && P.U64.is_lt(count, {P.U64{0, 10} : P.U64})), val, count, digits, pos, buf)

def push_u32_ascii(buf: P.Buf, +pos: P.U64, +val: U32) -> P.U64:
  +digits = P.List.repeat(U32, {10 : U32}, {0 : U32})
  +count = {P.U64{0, 0} : P.U64}
  push_u32_ascii.if_9(U32.is_eq(val, {0 : U32}), digits, count, pos, buf, val)

def write_ppm_frame.if_17(cond: Bool, +pixels: List<&2, U32>, +expected: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      write_all(STDOUT_FD(), P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, pixels, P.U64.to_u32(expected))))

def write_ppm_frame.if_16(cond: Bool, +width: U32, +height: U32, +pixels: List<&2, U32>, +expected: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +hdr = P.List.repeat(U32, {32 : U32}, {0 : U32})
      +pos = push_u32_ascii(0, {P.U64{0, 3} : P.U64}, width)
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      +pos = push_u32_ascii(0, pos, height)
      +pos = P.U64.add(pos, {P.U64{0, 5} : P.U64})
      +hdr_slice = 0
      write_ppm_frame.if_17(Bool.not(write_all(STDOUT_FD(), P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, hdr_slice, P.U64.to_u32(pos))))), pixels, expected)

def write_ppm_frame(+width: U32, +height: U32, +pixels: List<&2, U32>) -> Bool:
  +expected = P.U64.mul(P.U64.mul(P.U64.from_u32(width), P.U64.from_u32(height)), {P.U64{0, 3} : P.U64})
  write_ppm_frame.if_16(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), expected), width, height, pixels, expected)

def write_u16_le.if_18(cond: Bool, buf: P.Buf, +pos: P.U64, +v: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      Unit{}

def write_u16_le(buf: P.Buf, +pos: P.U64, +v: U32) -> Unit:
  write_u16_le.if_18(P.U64.is_lt(P.U64.add(pos, {P.U64{0, 1} : P.U64}), P.U64{0, 0}), buf, pos, v)

def write_u32_le.if_19(cond: Bool, buf: P.Buf, +pos: P.U64, +v: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      Unit{}

def write_u32_le(buf: P.Buf, +pos: P.U64, +v: U32) -> Unit:
  write_u32_le.if_19(P.U64.is_lt(P.U64.add(pos, {P.U64{0, 3} : P.U64}), P.U64{0, 0}), buf, pos, v)

def write_wav_header_u64.if_20(cond: Bool, +data_bytes64: P.U64) -> U32:
  match cond:
    case True{}:
      {4294967295 : U32}
    case False{}:
      P.U64.to_u32(data_bytes64)

def write_wav_header_u64.if_21(cond: Bool, +data_bytes: U32) -> U32:
  match cond:
    case True{}:
      {4294967295 : U32}
    case False{}:
      ({36 : U32} + data_bytes : U32)

def write_wav_header_u64.if_22(cond: Bool, +byte_rate: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.U64.to_u32(byte_rate)

def write_wav_header_u64(+sample_rate: U32, +channels: U32, +total_sample_frames: P.U64) -> Bool:
  +block_align = (channels * {2 : U32} : U32)
  +byte_rate = P.U64.mul(P.U64.from_u32(sample_rate), P.U64.from_u32(block_align))
  +data_bytes64 = P.U64.mul(total_sample_frames, P.U64.from_u32(block_align))
  +data_bytes = write_wav_header_u64.if_20(P.U64.is_gt(data_bytes64, {P.U64{0, 4294967295} : P.U64}), data_bytes64)
  +riff_size = write_wav_header_u64.if_21(U32.is_eq(data_bytes, {4294967295 : U32}), data_bytes)
  +byte_rate_u32 = write_wav_header_u64.if_22(P.U64.is_gt(byte_rate, {P.U64{0, 4294967295} : P.U64}), byte_rate)
  +hdr = P.List.repeat(U32, {44 : U32}, {0 : U32})
  _ = write_u32_le(0, {P.U64{0, 4} : P.U64}, riff_size)
  _ = write_u32_le(0, {P.U64{0, 16} : P.U64}, {16 : U32})
  _ = write_u16_le(0, {P.U64{0, 20} : P.U64}, {1 : U32})
  _ = write_u16_le(0, {P.U64{0, 22} : P.U64}, channels)
  _ = write_u32_le(0, {P.U64{0, 24} : P.U64}, sample_rate)
  _ = write_u32_le(0, {P.U64{0, 28} : P.U64}, byte_rate_u32)
  _ = write_u16_le(0, {P.U64{0, 32} : P.U64}, block_align)
  _ = write_u16_le(0, {P.U64{0, 34} : P.U64}, {16 : U32})
  _ = write_u32_le(0, {P.U64{0, 40} : P.U64}, data_bytes)
  +hdr_slice = 0
  write_all(STDOUT_FD(), hdr_slice)

def write_wav_header(+sample_rate: U32, +channels: U32, +total_sample_frames: U32) -> Bool:
  write_wav_header_u64(sample_rate, channels, P.U64.from_u32(total_sample_frames))

def put_bytes.while_exit_24(+i: P.U64, +s: List<&2, U32>, +p: P.U64, buf: P.Buf) -> P.U64:
  p

@unsafe def put_bytes.if_25(cond: Bool, buf: P.Buf, +p: P.U64, +s: List<&2, U32>, +i: P.U64, +_fuel_23: Nat) -> P.U64:
  match cond:
    case True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      put_bytes.while_23(_fuel_23, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, s))), i, s, p, buf)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      put_bytes.while_23(_fuel_23, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, s))), i, s, p, buf)

@unsafe def put_bytes.while_23(_fuel_23: Nat, _cond: Bool, +i: P.U64, +s: List<&2, U32>, +p: P.U64, buf: P.Buf) -> P.U64:
  match _fuel_23 _cond:
    case 0n _:
      put_bytes.while_exit_24(i, s, p, buf)
    case 1n+_ False{}:
      put_bytes.while_exit_24(i, s, p, buf)
    case 1n+_fuel_23 True{}:
      put_bytes.if_25(P.U64.is_lt(p, P.U64{0, 0}), buf, p, s, i, _fuel_23)

def put_bytes(buf: P.Buf, +pos: P.U64, +s: List<&2, U32>) -> P.U64:
  +p = pos
  +i = {P.U64{0, 0} : P.U64}
  put_bytes.while_23(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, s))), i, s, p, buf)

def put_u64_dec.while_exit_28(+n: P.U64, +p: P.U64, buf: P.Buf, +ts: List<&2, U32>) -> P.U64:
  p

def put_u64_dec.while_27(_fuel_27: Nat, _cond: Bool, +n: P.U64, +p: P.U64, buf: P.Buf, +ts: List<&2, U32>) -> P.U64:
  match _fuel_27 _cond:
    case 0n _:
      put_u64_dec.while_exit_28(n, p, buf, ts)
    case 1n+_ False{}:
      put_u64_dec.while_exit_28(n, p, buf, ts)
    case 1n+_fuel_27 True{}:
      +n = P.U64.sub(n, {P.U64{0, 1} : P.U64})
      +p = put_bytes(buf, p, P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, ts, P.U64.to_u32(n))), {1 : U32})))
      put_u64_dec.while_27(_fuel_27, P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, buf, ts)

def put_u64_dec.while_exit_32(+n: P.U64, +p: P.U64, buf: P.Buf, +ts: List<&2, U32>) -> P.U64:
  p

def put_u64_dec.while_31(_fuel_31: Nat, _cond: Bool, +n: P.U64, +p: P.U64, buf: P.Buf, +ts: List<&2, U32>) -> P.U64:
  match _fuel_31 _cond:
    case 0n _:
      put_u64_dec.while_exit_32(n, p, buf, ts)
    case 1n+_ False{}:
      put_u64_dec.while_exit_32(n, p, buf, ts)
    case 1n+_fuel_31 True{}:
      +n = P.U64.sub(n, {P.U64{0, 1} : P.U64})
      +p = put_bytes(buf, p, P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, ts, P.U64.to_u32(n))), {1 : U32})))
      put_u64_dec.while_31(_fuel_31, P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, buf, ts)

def put_u64_dec.while_exit_30(+val: P.U64, +n: P.U64, +tmp: List<&2, U32>, +pos: P.U64, buf: P.Buf) -> P.U64:
  +ts = 0
  +p = pos
  put_u64_dec.while_31(U32.to_nat(65536), P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, buf, ts)

def put_u64_dec.while_29(_fuel_29: Nat, _cond: Bool, +val: P.U64, +n: P.U64, +tmp: List<&2, U32>, +pos: P.U64, buf: P.Buf) -> P.U64:
  match _fuel_29 _cond:
    case 0n _:
      put_u64_dec.while_exit_30(val, n, tmp, pos, buf)
    case 1n+_ False{}:
      put_u64_dec.while_exit_30(val, n, tmp, pos, buf)
    case 1n+_fuel_29 True{}:
      +val = P.U64.div(val, {P.U64{0, 10} : P.U64})
      +n = P.U64.add(n, {P.U64{0, 1} : P.U64})
      put_u64_dec.while_29(_fuel_29, (P.U64.is_gt(val, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(n, {P.U64{0, 20} : P.U64})), val, n, tmp, pos, buf)

def put_u64_dec.if_26(cond: Bool, +tmp: List<&2, U32>, +n: P.U64, +pos: P.U64, buf: P.Buf, +val: P.U64) -> P.U64:
  match cond:
    case True{}:
      +n = {P.U64{0, 1} : P.U64}
      +ts = 0
      +p = pos
      put_u64_dec.while_27(U32.to_nat(65536), P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, buf, ts)
    case False{}:
      put_u64_dec.while_29(U32.to_nat(65536), (P.U64.is_gt(val, {P.U64{0, 0} : P.U64}) && P.U64.is_lt(n, {P.U64{0, 20} : P.U64})), val, n, tmp, pos, buf)

def put_u64_dec(buf: P.Buf, +pos: P.U64, +val: P.U64) -> P.U64:
  +tmp = P.List.repeat(U32, {20 : U32}, {0 : U32})
  +n = {P.U64{0, 0} : P.U64}
  put_u64_dec.if_26(P.U64.is_eq(val, {P.U64{0, 0} : P.U64}), tmp, n, pos, buf, val)

def write_json_diag(+code: List<&2, U32>, +line: U32, +col: U32, +err_num: U32, +msg: List<&2, U32>) -> Unit:
  +buf = P.List.repeat(U32, {768 : U32}, {0 : U32})
  +p = {P.U64{0, 0} : P.U64}
  +p = put_bytes(0, p, 0)
  +p = put_bytes(0, p, code)
  +p = put_bytes(0, p, 0)
  +p = put_u64_dec(0, p, P.U64.from_u32(line))
  +p = put_bytes(0, p, 0)
  +p = put_u64_dec(0, p, P.U64.from_u32(col))
  +p = put_bytes(0, p, 0)
  +p = put_u64_dec(0, p, P.U64.from_u32(err_num))
  +p = put_bytes(0, p, 0)
  +p = put_bytes(0, p, msg)
  +p = put_bytes(0, p, 0)
  +s = 0
  +_ = write_all(STDERR_FD(), P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, s, P.U64.to_u32(p))))
  Unit{}

def write_pcm_i16.while_exit_34(+offset: P.U64, +samples: List<&2, P.I32>, +buf: List<&2, U32>) -> Bool:
  {True{} : Bool}

def write_pcm_i16.if_35(cond: Bool, +rem: P.U64) -> P.U64:
  match cond:
    case True{}:
      rem
    case False{}:
      {P.U64{0, 512} : P.U64}

@unsafe def write_pcm_i16.if_38(cond: Bool, +offset: P.U64, +count: P.U64, +samples: List<&2, P.I32>, +_fuel_33: Nat, +buf: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +offset = P.U64.add(offset, count)
      write_pcm_i16.while_33(_fuel_33, P.U64.is_lt(offset, P.U64.from_u32(P.List.len_u32(P.I32, samples))), offset, samples, buf)

def write_pcm_i16.while_exit_37(+i: P.U64, +count: P.U64, +samples: List<&2, P.I32>, +offset: P.U64, +buf: List<&2, U32>, +_fuel_33: Nat) -> Bool:
  +slice = 0
  write_pcm_i16.if_38(Bool.not(write_all(STDOUT_FD(), P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, slice, P.U64.to_u32(P.U64.mul(count, {P.U64{0, 2} : P.U64})))))), offset, count, samples, _fuel_33, buf)

def write_pcm_i16.if_39(cond: Bool, +s: P.I32) -> U32:
  match cond:
    case True{}:
      P.I32.to_u32(P.I32.add(P.I32.from_u32(65536), s))
    case False{}:
      P.I32.to_u32(s)

def write_pcm_i16.while_36(_fuel_36: Nat, _cond: Bool, +i: P.U64, +count: P.U64, +samples: List<&2, P.I32>, +offset: P.U64, +buf: List<&2, U32>, +_fuel_33: Nat) -> Bool:
  match _fuel_36 _cond:
    case 0n _:
      write_pcm_i16.while_exit_37(i, count, samples, offset, buf, _fuel_33)
    case 1n+_ False{}:
      write_pcm_i16.while_exit_37(i, count, samples, offset, buf, _fuel_33)
    case 1n+_fuel_36 True{}:
      +s = P.List.get_i32(samples, P.U64.to_u32(P.U64.add(offset, i)))
      +u = write_pcm_i16.if_39(P.I32.is_lt(s, P.I32.from_u32(0)), s)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      write_pcm_i16.while_36(_fuel_36, P.U64.is_lt(i, count), i, count, samples, offset, buf, _fuel_33)

@unsafe def write_pcm_i16.while_33(_fuel_33: Nat, _cond: Bool, +offset: P.U64, +samples: List<&2, P.I32>, +buf: List<&2, U32>) -> Bool:
  match _fuel_33 _cond:
    case 0n _:
      write_pcm_i16.while_exit_34(offset, samples, buf)
    case 1n+_ False{}:
      write_pcm_i16.while_exit_34(offset, samples, buf)
    case 1n+_fuel_33 True{}:
      +rem = P.U64.sub(P.U64.from_u32(P.List.len_u32(P.I32, samples)), offset)
      +count = write_pcm_i16.if_35(P.U64.is_lt(rem, {P.U64{0, 512} : P.U64}), rem)
      +i = {P.U64{0, 0} : P.U64}
      write_pcm_i16.while_36(U32.to_nat(65536), P.U64.is_lt(i, count), i, count, samples, offset, buf, _fuel_33)

def write_pcm_i16(+samples: List<&2, P.I32>) -> Bool:
  +buf = P.List.repeat(U32, {1024 : U32}, {0 : U32})
  +offset = {P.U64{0, 0} : P.U64}
  write_pcm_i16.while_33(U32.to_nat(65536), P.U64.is_lt(offset, P.U64.from_u32(P.List.len_u32(P.I32, samples))), offset, samples, buf)
