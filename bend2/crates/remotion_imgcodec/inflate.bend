import Base
import ../../rt/prim.bend as P
import ./crc32.bend as M_crc32

type InflateResult is Data:
  InflateResult{written: P.U64, ok: Bool, consumed: P.U64}

def InflateResult.get_written(s: InflateResult) -> P.U64:
  match s:
    case InflateResult{written, _, _}:
      written

def InflateResult.get_ok(s: InflateResult) -> Bool:
  match s:
    case InflateResult{_, ok, _}:
      ok

def InflateResult.get_consumed(s: InflateResult) -> P.U64:
  match s:
    case InflateResult{_, _, consumed}:
      consumed

type BitReader is Data:
  BitReader{pos: P.U64, bitbuf: P.U64, bitcnt: U32, err: Bool}

def BitReader.get_pos(s: BitReader) -> P.U64:
  match s:
    case BitReader{pos, _, _, _}:
      pos

def BitReader.get_bitbuf(s: BitReader) -> P.U64:
  match s:
    case BitReader{_, bitbuf, _, _}:
      bitbuf

def BitReader.get_bitcnt(s: BitReader) -> U32:
  match s:
    case BitReader{_, _, bitcnt, _}:
      bitcnt

def BitReader.get_err(s: BitReader) -> Bool:
  match s:
    case BitReader{_, _, _, err}:
      err

type InflateOut is Data:
  InflateOut{wpos: P.U64, ok: Bool}

def InflateOut.get_wpos(s: InflateOut) -> P.U64:
  match s:
    case InflateOut{wpos, _}:
      wpos

def InflateOut.get_ok(s: InflateOut) -> Bool:
  match s:
    case InflateOut{_, ok}:
      ok

def BLK_STORED() -> U32:
  {0 : U32}

def BLK_FIXED() -> U32:
  {1 : U32}

def BLK_DYNAMIC() -> U32:
  {2 : U32}

def CL_ORDER() -> List<&2, U32>:
  {Con{{16 : U32}, Con{{17 : U32}, Con{{18 : U32}, Con{{0 : U32}, Con{{8 : U32}, Con{{7 : U32}, Con{{9 : U32}, Con{{6 : U32}, Con{{10 : U32}, Con{{5 : U32}, Con{{11 : U32}, Con{{4 : U32}, Con{{12 : U32}, Con{{3 : U32}, Con{{13 : U32}, Con{{2 : U32}, Con{{14 : U32}, Con{{1 : U32}, Con{{15 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def LEN_BASE() -> List<&2, U32>:
  {Con{{3 : U32}, Con{{4 : U32}, Con{{5 : U32}, Con{{6 : U32}, Con{{7 : U32}, Con{{8 : U32}, Con{{9 : U32}, Con{{10 : U32}, Con{{11 : U32}, Con{{13 : U32}, Con{{15 : U32}, Con{{17 : U32}, Con{{19 : U32}, Con{{23 : U32}, Con{{27 : U32}, Con{{31 : U32}, Con{{35 : U32}, Con{{43 : U32}, Con{{51 : U32}, Con{{59 : U32}, Con{{67 : U32}, Con{{83 : U32}, Con{{99 : U32}, Con{{115 : U32}, Con{{131 : U32}, Con{{163 : U32}, Con{{195 : U32}, Con{{227 : U32}, Con{{258 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def LEN_EXTRA() -> List<&2, U32>:
  {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{1 : U32}, Con{{1 : U32}, Con{{1 : U32}, Con{{2 : U32}, Con{{2 : U32}, Con{{2 : U32}, Con{{2 : U32}, Con{{3 : U32}, Con{{3 : U32}, Con{{3 : U32}, Con{{3 : U32}, Con{{4 : U32}, Con{{4 : U32}, Con{{4 : U32}, Con{{4 : U32}, Con{{5 : U32}, Con{{5 : U32}, Con{{5 : U32}, Con{{5 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def DIST_BASE() -> List<&2, U32>:
  {Con{{1 : U32}, Con{{2 : U32}, Con{{3 : U32}, Con{{4 : U32}, Con{{5 : U32}, Con{{7 : U32}, Con{{9 : U32}, Con{{13 : U32}, Con{{17 : U32}, Con{{25 : U32}, Con{{33 : U32}, Con{{49 : U32}, Con{{65 : U32}, Con{{97 : U32}, Con{{129 : U32}, Con{{193 : U32}, Con{{257 : U32}, Con{{385 : U32}, Con{{513 : U32}, Con{{769 : U32}, Con{{1025 : U32}, Con{{1537 : U32}, Con{{2049 : U32}, Con{{3073 : U32}, Con{{4097 : U32}, Con{{6145 : U32}, Con{{8193 : U32}, Con{{12289 : U32}, Con{{16385 : U32}, Con{{24577 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def DIST_EXTRA() -> List<&2, U32>:
  {Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{1 : U32}, Con{{2 : U32}, Con{{2 : U32}, Con{{3 : U32}, Con{{3 : U32}, Con{{4 : U32}, Con{{4 : U32}, Con{{5 : U32}, Con{{5 : U32}, Con{{6 : U32}, Con{{6 : U32}, Con{{7 : U32}, Con{{7 : U32}, Con{{8 : U32}, Con{{8 : U32}, Con{{9 : U32}, Con{{9 : U32}, Con{{10 : U32}, Con{{10 : U32}, Con{{11 : U32}, Con{{11 : U32}, Con{{12 : U32}, Con{{12 : U32}, Con{{13 : U32}, Con{{13 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def br_fill.if_1(cond: Bool, +dlen: P.U64, +data: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      dlen
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, data))

def br_fill.while_exit_3(+br: BitReader, +limit: P.U64, +data: List<&2, U32>) -> Unit:
  Unit{}

def br_fill.while_2(_fuel_2: Nat, _cond: Bool, +br: BitReader, +limit: P.U64, +data: List<&2, U32>) -> Unit:
  match _fuel_2 _cond:
    case 0n _:
      br_fill.while_exit_3(br, limit, data)
    case 1n+_ False{}:
      br_fill.while_exit_3(br, limit, data)
    case 1n+_fuel_2 True{}:
      +byte = P.U64.from_u32(P.List.get_u32(data, P.U64.to_u32(BitReader.get_pos(br))))
      br_fill.while_2(_fuel_2, ((U32.is_le(BitReader.get_bitcnt(br), {56 : U32}) && P.U64.is_lt(BitReader.get_pos(br), limit)) && Bool.not(BitReader.get_err(br))), br, limit, data)

def br_fill(+br: BitReader, +data: List<&2, U32>, +dlen: P.U64) -> Unit:
  +limit = br_fill.if_1(P.U64.is_lt(dlen, P.U64.from_u32(P.List.len_u32(U32, data))), dlen, data)
  br_fill.while_2(U32.to_nat(65536), ((U32.is_le(BitReader.get_bitcnt(br), {56 : U32}) && P.U64.is_lt(BitReader.get_pos(br), limit)) && Bool.not(BitReader.get_err(br))), br, limit, data)

def br_align(+br: BitReader) -> Unit:
  +drop = (BitReader.get_bitcnt(br) % {8 : U32} : U32)
  Unit{}

def read_bits.if_7(cond: Bool, +br: BitReader, +n: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +mask = P.U64.sub(P.U64.shl({P.U64{0, 1} : P.U64}, P.U64.to_u32(P.U64.from_u32(n))), {P.U64{0, 1} : P.U64})
      +val = P.U64.to_u32(P.U64.and(BitReader.get_bitbuf(br), mask))
      val

def read_bits.if_6(cond: Bool, +br: BitReader, +data: List<&2, U32>, +dlen: P.U64, +n: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      _ = br_fill(br, data, dlen)
      read_bits.if_7(U32.is_lt(BitReader.get_bitcnt(br), n), br, n)

def read_bits.if_5(cond: Bool, +br: BitReader, +n: U32, +data: List<&2, U32>, +dlen: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      read_bits.if_6(U32.is_eq(n, {0 : U32}), br, data, dlen, n)

def read_bits.if_4(cond: Bool, +n: U32, +br: BitReader, +data: List<&2, U32>, +dlen: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      read_bits.if_5(U32.is_gt(n, {32 : U32}), br, n, data, dlen)

def read_bits(+br: BitReader, +n: U32, +data: List<&2, U32>, +dlen: P.U64) -> U32:
  read_bits.if_4(BitReader.get_err(br), n, br, data, dlen)

def huff_build.while_exit_17(+k: P.U64, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def huff_build.if_19(cond: Bool, +symbols: List<&2, U32>, +p: P.U64, +k: P.U64, +offs: List<&2, U32>, +l: P.U64, +n: P.U64, +_fuel_16: Nat, +lengths: List<&2, U32>, +start: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +symbols = P.List.set_at(U32, symbols, U32.to_nat(P.U64.to_u32(p)), P.U64.to_u32(k))
      +offs = P.List.set_at(U32, offs, U32.to_nat(P.U64.to_u32(l)), (P.List.get_u32(offs, P.U64.to_u32(l)) + {1 : U32} : U32))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      huff_build.while_16(_fuel_16, P.U64.is_lt(k, n), k, n, lengths, start, offs, symbols)

@unsafe def huff_build.if_18(cond: Bool, +offs: List<&2, U32>, +l: P.U64, +symbols: List<&2, U32>, +k: P.U64, +n: P.U64, +_fuel_16: Nat, +lengths: List<&2, U32>, +start: P.U64) -> Bool:
  match cond:
    case True{}:
      +p = P.U64.from_u32(P.List.get_u32(offs, P.U64.to_u32(l)))
      huff_build.if_19(P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, symbols))), symbols, p, k, offs, l, n, _fuel_16, lengths, start)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      huff_build.while_16(_fuel_16, P.U64.is_lt(k, n), k, n, lengths, start, offs, symbols)

@unsafe def huff_build.while_16(_fuel_16: Nat, _cond: Bool, +k: P.U64, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  match _fuel_16 _cond:
    case 0n _:
      huff_build.while_exit_17(k, n, lengths, start, offs, symbols)
    case 1n+_ False{}:
      huff_build.while_exit_17(k, n, lengths, start, offs, symbols)
    case 1n+_fuel_16 True{}:
      +l = P.U64.from_u32(P.List.get_u32(lengths, P.U64.to_u32(P.U64.add(start, k))))
      huff_build.if_18(P.U64.is_ne(l, {P.U64{0, 0} : P.U64}), offs, l, symbols, k, n, _fuel_16, lengths, start)

def huff_build.if_15(cond: Bool, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = {P.U64{0, 0} : P.U64}
      huff_build.while_16(U32.to_nat(65536), P.U64.is_lt(k, n), k, n, lengths, start, offs, symbols)

def huff_build.while_exit_14(+len: P.U64, +offs: List<&2, U32>, +acc: U32, +counts: List<&2, U32>, +symbols: List<&2, U32>, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64) -> Bool:
  huff_build.if_15(P.U64.is_gt(P.U64.from_u32(acc), P.U64.from_u32(P.List.len_u32(U32, symbols))), n, lengths, start, offs, symbols)

def huff_build.while_13(_fuel_13: Nat, _cond: Bool, +len: P.U64, +offs: List<&2, U32>, +acc: U32, +counts: List<&2, U32>, +symbols: List<&2, U32>, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64) -> Bool:
  match _fuel_13 _cond:
    case 0n _:
      huff_build.while_exit_14(len, offs, acc, counts, symbols, n, lengths, start)
    case 1n+_ False{}:
      huff_build.while_exit_14(len, offs, acc, counts, symbols, n, lengths, start)
    case 1n+_fuel_13 True{}:
      +offs = P.List.set_at(U32, offs, U32.to_nat(P.U64.to_u32(len)), acc)
      +acc = (acc + P.List.get_u32(counts, P.U64.to_u32(len)) : U32)
      +len = P.U64.add(len, {P.U64{0, 1} : P.U64})
      huff_build.while_13(_fuel_13, P.U64.is_lt(len, {P.U64{0, 16} : P.U64}), len, offs, acc, counts, symbols, n, lengths, start)

def huff_build.while_exit_12(+j: P.U64, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64, +counts: List<&2, U32>, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  +acc = {0 : U32}
  +len = {P.U64{0, 1} : P.U64}
  +offs = P.List.set_at(U32, offs, U32.to_nat({0 : U32}), {0 : U32})
  huff_build.while_13(U32.to_nat(65536), P.U64.is_lt(len, {P.U64{0, 16} : P.U64}), len, offs, acc, counts, symbols, n, lengths, start)

@unsafe def huff_build.if_20(cond: Bool, +counts: List<&2, U32>, +l: P.U64, +j: P.U64, +n: P.U64, +_fuel_11: Nat, +lengths: List<&2, U32>, +start: P.U64, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +counts = P.List.set_at(U32, counts, U32.to_nat(P.U64.to_u32(l)), (P.List.get_u32(counts, P.U64.to_u32(l)) + {1 : U32} : U32))
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      huff_build.while_11(_fuel_11, P.U64.is_lt(j, n), j, n, lengths, start, counts, offs, symbols)

@unsafe def huff_build.while_11(_fuel_11: Nat, _cond: Bool, +j: P.U64, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64, +counts: List<&2, U32>, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  match _fuel_11 _cond:
    case 0n _:
      huff_build.while_exit_12(j, n, lengths, start, counts, offs, symbols)
    case 1n+_ False{}:
      huff_build.while_exit_12(j, n, lengths, start, counts, offs, symbols)
    case 1n+_fuel_11 True{}:
      +l = P.U64.from_u32(P.List.get_u32(lengths, P.U64.to_u32(P.U64.add(start, j))))
      huff_build.if_20(P.U64.is_gt(l, {P.U64{0, 15} : P.U64}), counts, l, j, n, _fuel_11, lengths, start, offs, symbols)

def huff_build.while_exit_10(+i: P.U64, +counts: List<&2, U32>, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  +j = {P.U64{0, 0} : P.U64}
  huff_build.while_11(U32.to_nat(65536), P.U64.is_lt(j, n), j, n, lengths, start, counts, offs, symbols)

def huff_build.while_9(_fuel_9: Nat, _cond: Bool, +i: P.U64, +counts: List<&2, U32>, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  match _fuel_9 _cond:
    case 0n _:
      huff_build.while_exit_10(i, counts, n, lengths, start, offs, symbols)
    case 1n+_ False{}:
      huff_build.while_exit_10(i, counts, n, lengths, start, offs, symbols)
    case 1n+_fuel_9 True{}:
      +counts = P.List.set_at(U32, counts, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      huff_build.while_9(_fuel_9, P.U64.is_lt(i, {P.U64{0, 16} : P.U64}), i, counts, n, lengths, start, offs, symbols)

def huff_build.if_8(cond: Bool, +counts: List<&2, U32>, +n: P.U64, +lengths: List<&2, U32>, +start: P.U64, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      huff_build.while_9(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 16} : P.U64}), i, counts, n, lengths, start, offs, symbols)

def huff_build(+lengths: List<&2, U32>, +start: P.U64, +n: P.U64, +counts: List<&2, U32>, +offs: List<&2, U32>, +symbols: List<&2, U32>) -> Bool:
  huff_build.if_8(((((P.U64.is_gt(n, {P.U64{0, 320} : P.U64}) || P.U64.is_gt(P.U64.add(start, n), P.U64.from_u32(P.List.len_u32(U32, lengths)))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, counts)), {P.U64{0, 16} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, offs)), {P.U64{0, 16} : P.U64})) || P.U64.is_gt(n, P.U64.from_u32(P.List.len_u32(U32, symbols)))), counts, n, lengths, start, offs, symbols)

def huff_decode.while_exit_22(+len: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +code: U32, +counts: List<&2, U32>, +first: U32, +index: U32, +symbols: List<&2, U32>) -> P.I32:
  P.I32.neg(P.I32.from_u32(1))

def huff_decode.if_25(cond: Bool, +symbols: List<&2, U32>, +pos: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(P.List.get_u32(symbols, P.U64.to_u32(pos)))
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

@unsafe def huff_decode.if_24(cond: Bool, +index: U32, +code: U32, +first: U32, +symbols: List<&2, U32>, +count: U32, +len: P.U64, +_fuel_21: Nat, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +counts: List<&2, U32>) -> P.I32:
  match cond:
    case True{}:
      +pos = P.U64.from_u32((index + (code - first : U32) : U32))
      huff_decode.if_25(P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, symbols))), symbols, pos)
    case False{}:
      +index = (index + count : U32)
      +first = U32.shln((first + count : U32), U32.to_nat({1 : U32}))
      +code = U32.shln(code, U32.to_nat({1 : U32}))
      +len = P.U64.add(len, {P.U64{0, 1} : P.U64})
      huff_decode.while_21(_fuel_21, P.U64.is_le(len, {P.U64{0, 15} : P.U64}), len, br, src, dlen, code, counts, first, index, symbols)

def huff_decode.if_23(cond: Bool, +code: U32, +bit: U32, +counts: List<&2, U32>, +len: P.U64, +first: U32, +index: U32, +symbols: List<&2, U32>, +_fuel_21: Nat, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +code = U32.or(code, bit)
      +count = P.List.get_u32(counts, P.U64.to_u32(len))
      huff_decode.if_24(U32.is_lt(code, (first + count : U32)), index, code, first, symbols, count, len, _fuel_21, br, src, dlen, counts)

@unsafe def huff_decode.while_21(_fuel_21: Nat, _cond: Bool, +len: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +code: U32, +counts: List<&2, U32>, +first: U32, +index: U32, +symbols: List<&2, U32>) -> P.I32:
  match _fuel_21 _cond:
    case 0n _:
      huff_decode.while_exit_22(len, br, src, dlen, code, counts, first, index, symbols)
    case 1n+_ False{}:
      huff_decode.while_exit_22(len, br, src, dlen, code, counts, first, index, symbols)
    case 1n+_fuel_21 True{}:
      +bit = read_bits(br, {1 : U32}, src, dlen)
      huff_decode.if_23(BitReader.get_err(br), code, bit, counts, len, first, index, symbols, _fuel_21, br, src, dlen)

def huff_decode(+br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +counts: List<&2, U32>, +symbols: List<&2, U32>) -> P.I32:
  +code = {0 : U32}
  +first = {0 : U32}
  +index = {0 : U32}
  +len = {P.U64{0, 1} : P.U64}
  huff_decode.while_21(U32.to_nat(65536), P.U64.is_le(len, {P.U64{0, 15} : P.U64}), len, br, src, dlen, code, counts, first, index, symbols)

def fill_len_zeros.while_exit_27(+k: P.U64, +rep: P.U64, +idx: P.U64, +lengths: List<&2, U32>) -> Unit:
  Unit{}

def fill_len_zeros.while_26(_fuel_26: Nat, _cond: Bool, +k: P.U64, +rep: P.U64, +idx: P.U64, +lengths: List<&2, U32>) -> Unit:
  match _fuel_26 _cond:
    case 0n _:
      fill_len_zeros.while_exit_27(k, rep, idx, lengths)
    case 1n+_ False{}:
      fill_len_zeros.while_exit_27(k, rep, idx, lengths)
    case 1n+_fuel_26 True{}:
      +lengths = P.List.set_at(U32, lengths, U32.to_nat(P.U64.to_u32(P.U64.add(idx, k))), {0 : U32})
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      fill_len_zeros.while_26(_fuel_26, (P.U64.is_lt(k, rep) && P.U64.is_lt(P.U64.add(idx, k), P.U64.from_u32(P.List.len_u32(U32, lengths)))), k, rep, idx, lengths)

def fill_len_zeros(+lengths: List<&2, U32>, +idx: P.U64, +rep: P.U64) -> Unit:
  +k = {P.U64{0, 0} : P.U64}
  fill_len_zeros.while_26(U32.to_nat(65536), (P.U64.is_lt(k, rep) && P.U64.is_lt(P.U64.add(idx, k), P.U64.from_u32(P.List.len_u32(U32, lengths)))), k, rep, idx, lengths)

def fill_len_repeat.while_exit_29(+k: P.U64, +rep: P.U64, +idx: P.U64, +lengths: List<&2, U32>, +val: U32) -> Unit:
  Unit{}

def fill_len_repeat.while_28(_fuel_28: Nat, _cond: Bool, +k: P.U64, +rep: P.U64, +idx: P.U64, +lengths: List<&2, U32>, +val: U32) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      fill_len_repeat.while_exit_29(k, rep, idx, lengths, val)
    case 1n+_ False{}:
      fill_len_repeat.while_exit_29(k, rep, idx, lengths, val)
    case 1n+_fuel_28 True{}:
      +lengths = P.List.set_at(U32, lengths, U32.to_nat(P.U64.to_u32(P.U64.add(idx, k))), val)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      fill_len_repeat.while_28(_fuel_28, (P.U64.is_lt(k, rep) && P.U64.is_lt(P.U64.add(idx, k), P.U64.from_u32(P.List.len_u32(U32, lengths)))), k, rep, idx, lengths, val)

def fill_len_repeat(+lengths: List<&2, U32>, +idx: P.U64, +rep: P.U64, +val: U32) -> Unit:
  +k = {P.U64{0, 0} : P.U64}
  fill_len_repeat.while_28(U32.to_nat(65536), (P.U64.is_lt(k, rep) && P.U64.is_lt(P.U64.add(idx, k), P.U64.from_u32(P.List.len_u32(U32, lengths)))), k, rep, idx, lengths, val)

def decode_dynamic_lengths.while_exit_31(+idx: P.U64, +total: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>, +lengths: List<&2, U32>) -> Bool:
  (Bool.not(BitReader.get_err(br)) && P.U64.is_eq(idx, total))

@unsafe def decode_dynamic_lengths.if_36(cond: Bool, +lengths: List<&2, U32>, +idx: P.U64, +rep: P.U64, +total: P.U64, +br: BitReader, +_fuel_30: Nat, +src: List<&2, U32>, +dlen: P.U64, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +prev = P.List.get_u32(lengths, P.U64.to_u32(P.U64.sub(idx, {P.U64{0, 1} : P.U64})))
      _ = fill_len_repeat(lengths, idx, rep, prev)
      +idx = P.U64.add(idx, rep)
      decode_dynamic_lengths.while_30(_fuel_30, (P.U64.is_lt(idx, total) && Bool.not(BitReader.get_err(br))), idx, total, br, src, dlen, cl_counts, cl_syms, lengths)

def decode_dynamic_lengths.if_35(cond: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +total: P.U64, +idx: P.U64, +lengths: List<&2, U32>, +_fuel_30: Nat, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +rep = P.U64.add(P.U64.from_u32(read_bits(br, {2 : U32}, src, dlen)), {P.U64{0, 3} : P.U64})
      decode_dynamic_lengths.if_36(P.U64.is_gt(rep, P.U64.sub(total, idx)), lengths, idx, rep, total, br, _fuel_30, src, dlen, cl_counts, cl_syms)

@unsafe def decode_dynamic_lengths.if_38(cond: Bool, +lengths: List<&2, U32>, +idx: P.U64, +rep: P.U64, +total: P.U64, +br: BitReader, +_fuel_30: Nat, +src: List<&2, U32>, +dlen: P.U64, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = fill_len_zeros(lengths, idx, rep)
      +idx = P.U64.add(idx, rep)
      decode_dynamic_lengths.while_30(_fuel_30, (P.U64.is_lt(idx, total) && Bool.not(BitReader.get_err(br))), idx, total, br, src, dlen, cl_counts, cl_syms, lengths)

@unsafe def decode_dynamic_lengths.if_40(cond: Bool, +lengths: List<&2, U32>, +idx: P.U64, +rep: P.U64, +total: P.U64, +br: BitReader, +_fuel_30: Nat, +src: List<&2, U32>, +dlen: P.U64, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = fill_len_zeros(lengths, idx, rep)
      +idx = P.U64.add(idx, rep)
      decode_dynamic_lengths.while_30(_fuel_30, (P.U64.is_lt(idx, total) && Bool.not(BitReader.get_err(br))), idx, total, br, src, dlen, cl_counts, cl_syms, lengths)

def decode_dynamic_lengths.if_39(cond: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +total: P.U64, +idx: P.U64, +lengths: List<&2, U32>, +_fuel_30: Nat, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +rep = P.U64.add(P.U64.from_u32(read_bits(br, {7 : U32}, src, dlen)), {P.U64{0, 11} : P.U64})
      decode_dynamic_lengths.if_40(P.U64.is_gt(rep, P.U64.sub(total, idx)), lengths, idx, rep, total, br, _fuel_30, src, dlen, cl_counts, cl_syms)
    case False{}:
      {False{} : Bool}

def decode_dynamic_lengths.if_37(cond: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +total: P.U64, +idx: P.U64, +lengths: List<&2, U32>, +_fuel_30: Nat, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>, +sym: P.I32) -> Bool:
  match cond:
    case True{}:
      +rep = P.U64.add(P.U64.from_u32(read_bits(br, {3 : U32}, src, dlen)), {P.U64{0, 3} : P.U64})
      decode_dynamic_lengths.if_38(P.U64.is_gt(rep, P.U64.sub(total, idx)), lengths, idx, rep, total, br, _fuel_30, src, dlen, cl_counts, cl_syms)
    case False{}:
      decode_dynamic_lengths.if_39(P.I32.is_eq(sym, P.I32.from_u32(18)), br, src, dlen, total, idx, lengths, _fuel_30, cl_counts, cl_syms)

def decode_dynamic_lengths.if_34(cond: Bool, +idx: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +total: P.U64, +lengths: List<&2, U32>, +_fuel_30: Nat, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>, +sym: P.I32) -> Bool:
  match cond:
    case True{}:
      decode_dynamic_lengths.if_35(P.U64.is_eq(idx, {P.U64{0, 0} : P.U64}), br, src, dlen, total, idx, lengths, _fuel_30, cl_counts, cl_syms)
    case False{}:
      decode_dynamic_lengths.if_37(P.I32.is_eq(sym, P.I32.from_u32(17)), br, src, dlen, total, idx, lengths, _fuel_30, cl_counts, cl_syms, sym)

@unsafe def decode_dynamic_lengths.if_33(cond: Bool, +lengths: List<&2, U32>, +idx: P.U64, +sym: P.I32, +total: P.U64, +br: BitReader, +_fuel_30: Nat, +src: List<&2, U32>, +dlen: P.U64, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +lengths = P.List.set_at(U32, lengths, U32.to_nat(P.U64.to_u32(idx)), P.I32.to_u32(sym))
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      decode_dynamic_lengths.while_30(_fuel_30, (P.U64.is_lt(idx, total) && Bool.not(BitReader.get_err(br))), idx, total, br, src, dlen, cl_counts, cl_syms, lengths)
    case False{}:
      decode_dynamic_lengths.if_34(P.I32.is_eq(sym, P.I32.from_u32(16)), idx, br, src, dlen, total, lengths, _fuel_30, cl_counts, cl_syms, sym)

def decode_dynamic_lengths.if_32(cond: Bool, +sym: P.I32, +lengths: List<&2, U32>, +idx: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +total: P.U64, +_fuel_30: Nat, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      decode_dynamic_lengths.if_33(P.I32.is_lt(sym, P.I32.from_u32(16)), lengths, idx, sym, total, br, _fuel_30, src, dlen, cl_counts, cl_syms)

@unsafe def decode_dynamic_lengths.while_30(_fuel_30: Nat, _cond: Bool, +idx: P.U64, +total: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>, +lengths: List<&2, U32>) -> Bool:
  match _fuel_30 _cond:
    case 0n _:
      decode_dynamic_lengths.while_exit_31(idx, total, br, src, dlen, cl_counts, cl_syms, lengths)
    case 1n+_ False{}:
      decode_dynamic_lengths.while_exit_31(idx, total, br, src, dlen, cl_counts, cl_syms, lengths)
    case 1n+_fuel_30 True{}:
      +sym = huff_decode(br, src, dlen, cl_counts, cl_syms)
      decode_dynamic_lengths.if_32(P.I32.is_lt(sym, P.I32.from_u32(0)), sym, lengths, idx, br, src, dlen, total, _fuel_30, cl_counts, cl_syms)

def decode_dynamic_lengths(+br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +lengths: List<&2, U32>, +total: P.U64, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>) -> Bool:
  +idx = {P.U64{0, 0} : P.U64}
  decode_dynamic_lengths.while_30(U32.to_nat(65536), (P.U64.is_lt(idx, total) && Bool.not(BitReader.get_err(br))), idx, total, br, src, dlen, cl_counts, cl_syms, lengths)

def read_dynamic_header.if_47(cond: Bool, +lengths: List<&2, U32>, +hlit: P.U64, +hdist: P.U64, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      huff_build(lengths, hlit, hdist, dc, doff, ds)

def read_dynamic_header.if_46(cond: Bool, +lengths: List<&2, U32>, +hlit: P.U64, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +hdist: P.U64, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      read_dynamic_header.if_47(Bool.not(huff_build(lengths, {P.U64{0, 0} : P.U64}, hlit, lc, lo, ls)), lengths, hlit, hdist, dc, doff, ds)

def read_dynamic_header.if_45(cond: Bool, +hlit: P.U64, +hdist: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +lengths: List<&2, U32>, +cl_counts: List<&2, U32>, +cl_syms: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +total = P.U64.add(hlit, hdist)
      read_dynamic_header.if_46(Bool.not(decode_dynamic_lengths(br, src, dlen, lengths, total, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>})), lengths, hlit, lc, lo, ls, hdist, dc, doff, ds)

def read_dynamic_header.if_44(cond: Bool, +cl_lengths: List<&2, U32>, +cl_counts: List<&2, U32>, +cl_offs: List<&2, U32>, +cl_syms: List<&2, U32>, +hlit: P.U64, +hdist: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      read_dynamic_header.if_45(Bool.not(huff_build({Nil{} : List<&2, U32>}, {P.U64{0, 0} : P.U64}, {P.U64{0, 19} : P.U64}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>})), hlit, hdist, br, src, dlen, lengths, cl_counts, cl_syms, lc, lo, ls, dc, doff, ds)

def read_dynamic_header.while_exit_43(+i: P.U64, +hclen: P.U64, +cl_lengths: List<&2, U32>, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +cl_counts: List<&2, U32>, +cl_offs: List<&2, U32>, +cl_syms: List<&2, U32>, +hlit: P.U64, +hdist: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  read_dynamic_header.if_44(BitReader.get_err(br), cl_lengths, cl_counts, cl_offs, cl_syms, hlit, hdist, br, src, dlen, lengths, lc, lo, ls, dc, doff, ds)

def read_dynamic_header.while_42(_fuel_42: Nat, _cond: Bool, +i: P.U64, +hclen: P.U64, +cl_lengths: List<&2, U32>, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +cl_counts: List<&2, U32>, +cl_offs: List<&2, U32>, +cl_syms: List<&2, U32>, +hlit: P.U64, +hdist: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match _fuel_42 _cond:
    case 0n _:
      read_dynamic_header.while_exit_43(i, hclen, cl_lengths, br, src, dlen, cl_counts, cl_offs, cl_syms, hlit, hdist, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_ False{}:
      read_dynamic_header.while_exit_43(i, hclen, cl_lengths, br, src, dlen, cl_counts, cl_offs, cl_syms, hlit, hdist, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_fuel_42 True{}:
      +cl_lengths = P.List.set_at(U32, cl_lengths, U32.to_nat(P.U64.to_u32(P.U64.from_u32(P.List.get_u32(CL_ORDER(), P.U64.to_u32(i))))), read_bits(br, {3 : U32}, src, dlen))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      read_dynamic_header.while_42(_fuel_42, (P.U64.is_lt(i, hclen) && P.U64.is_lt(i, {P.U64{0, 19} : P.U64})), i, hclen, cl_lengths, br, src, dlen, cl_counts, cl_offs, cl_syms, hlit, hdist, lengths, lc, lo, ls, dc, doff, ds)

def read_dynamic_header.if_41(cond: Bool, +hclen: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +hlit: P.U64, +hdist: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cl_lengths = P.List.repeat(U32, {19 : U32}, {0 : U32})
      +cl_counts = P.List.repeat(U32, {16 : U32}, {0 : U32})
      +cl_offs = P.List.repeat(U32, {16 : U32}, {0 : U32})
      +cl_syms = P.List.repeat(U32, {20 : U32}, {0 : U32})
      +i = {P.U64{0, 0} : P.U64}
      read_dynamic_header.while_42(U32.to_nat(65536), (P.U64.is_lt(i, hclen) && P.U64.is_lt(i, {P.U64{0, 19} : P.U64})), i, hclen, cl_lengths, br, src, dlen, cl_counts, cl_offs, cl_syms, hlit, hdist, lengths, lc, lo, ls, dc, doff, ds)

def read_dynamic_header(+br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  +hlit = P.U64.add(P.U64.from_u32(read_bits(br, {5 : U32}, src, dlen)), {P.U64{0, 257} : P.U64})
  +hdist = P.U64.add(P.U64.from_u32(read_bits(br, {5 : U32}, src, dlen)), {P.U64{0, 1} : P.U64})
  +hclen = P.U64.add(P.U64.from_u32(read_bits(br, {4 : U32}, src, dlen)), {P.U64{0, 4} : P.U64})
  read_dynamic_header.if_41((((BitReader.get_err(br) || P.U64.is_gt(hlit, {P.U64{0, 286} : P.U64})) || P.U64.is_gt(hdist, {P.U64{0, 32} : P.U64})) || P.U64.is_gt(P.U64.add(hlit, hdist), {P.U64{0, 320} : P.U64})), hclen, br, src, dlen, hlit, hdist, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables.while_exit_59(+k: P.U64, +lengths: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  huff_build(lengths, {P.U64{0, 0} : P.U64}, {P.U64{0, 32} : P.U64}, dc, doff, ds)

def build_fixed_tables.while_58(_fuel_58: Nat, _cond: Bool, +k: P.U64, +lengths: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match _fuel_58 _cond:
    case 0n _:
      build_fixed_tables.while_exit_59(k, lengths, dc, doff, ds)
    case 1n+_ False{}:
      build_fixed_tables.while_exit_59(k, lengths, dc, doff, ds)
    case 1n+_fuel_58 True{}:
      +lengths = P.List.set_at(U32, lengths, U32.to_nat(P.U64.to_u32(k)), {5 : U32})
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      build_fixed_tables.while_58(_fuel_58, P.U64.is_lt(k, {P.U64{0, 32} : P.U64}), k, lengths, dc, doff, ds)

def build_fixed_tables.if_57(cond: Bool, +lengths: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = {P.U64{0, 0} : P.U64}
      build_fixed_tables.while_58(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 32} : P.U64}), k, lengths, dc, doff, ds)

def build_fixed_tables.while_exit_56(+i: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  build_fixed_tables.if_57(Bool.not(huff_build(lengths, {P.U64{0, 0} : P.U64}, {P.U64{0, 288} : P.U64}, lc, lo, ls)), lengths, dc, doff, ds)

def build_fixed_tables.while_55(_fuel_55: Nat, _cond: Bool, +i: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match _fuel_55 _cond:
    case 0n _:
      build_fixed_tables.while_exit_56(i, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_ False{}:
      build_fixed_tables.while_exit_56(i, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_fuel_55 True{}:
      +lengths = P.List.set_at(U32, lengths, U32.to_nat(P.U64.to_u32(i)), {8 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      build_fixed_tables.while_55(_fuel_55, P.U64.is_lt(i, {P.U64{0, 288} : P.U64}), i, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables.while_exit_54(+i: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  build_fixed_tables.while_55(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 288} : P.U64}), i, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables.while_53(_fuel_53: Nat, _cond: Bool, +i: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match _fuel_53 _cond:
    case 0n _:
      build_fixed_tables.while_exit_54(i, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_ False{}:
      build_fixed_tables.while_exit_54(i, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_fuel_53 True{}:
      +lengths = P.List.set_at(U32, lengths, U32.to_nat(P.U64.to_u32(i)), {7 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      build_fixed_tables.while_53(_fuel_53, P.U64.is_lt(i, {P.U64{0, 280} : P.U64}), i, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables.while_exit_52(+i: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  build_fixed_tables.while_53(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 280} : P.U64}), i, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables.while_51(_fuel_51: Nat, _cond: Bool, +i: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match _fuel_51 _cond:
    case 0n _:
      build_fixed_tables.while_exit_52(i, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_ False{}:
      build_fixed_tables.while_exit_52(i, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_fuel_51 True{}:
      +lengths = P.List.set_at(U32, lengths, U32.to_nat(P.U64.to_u32(i)), {9 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      build_fixed_tables.while_51(_fuel_51, P.U64.is_lt(i, {P.U64{0, 256} : P.U64}), i, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables.while_exit_50(+i: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  build_fixed_tables.while_51(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 256} : P.U64}), i, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables.while_49(_fuel_49: Nat, _cond: Bool, +i: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match _fuel_49 _cond:
    case 0n _:
      build_fixed_tables.while_exit_50(i, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_ False{}:
      build_fixed_tables.while_exit_50(i, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_fuel_49 True{}:
      +lengths = P.List.set_at(U32, lengths, U32.to_nat(P.U64.to_u32(i)), {8 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      build_fixed_tables.while_49(_fuel_49, P.U64.is_lt(i, {P.U64{0, 144} : P.U64}), i, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables.if_48(cond: Bool, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      build_fixed_tables.while_49(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 144} : P.U64}), i, lengths, lc, lo, ls, dc, doff, ds)

def build_fixed_tables(+lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  build_fixed_tables.if_48(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, lengths)), {P.U64{0, 288} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, ls)), {P.U64{0, 288} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, ds)), {P.U64{0, 32} : P.U64})), lengths, lc, lo, ls, dc, doff, ds)

def inflate_stored.while_exit_63(+i: P.U64, +n: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut) -> Bool:
  Bool.not(BitReader.get_err(br))

@unsafe def inflate_stored.if_64(cond: Bool, +out: List<&2, U32>, +st: InflateOut, +b: U32, +i: P.U64, +n: P.U64, +br: BitReader, +_fuel_62: Nat, +src: List<&2, U32>, +dlen: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(InflateOut.get_wpos(st))), b)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      inflate_stored.while_62(_fuel_62, (P.U64.is_lt(i, n) && Bool.not(BitReader.get_err(br))), i, n, br, src, dlen, out, st)

@unsafe def inflate_stored.while_62(_fuel_62: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut) -> Bool:
  match _fuel_62 _cond:
    case 0n _:
      inflate_stored.while_exit_63(i, n, br, src, dlen, out, st)
    case 1n+_ False{}:
      inflate_stored.while_exit_63(i, n, br, src, dlen, out, st)
    case 1n+_fuel_62 True{}:
      +b = read_bits(br, {8 : U32}, src, dlen)
      inflate_stored.if_64(BitReader.get_err(br), out, st, b, i, n, br, _fuel_62, src, dlen)

def inflate_stored.if_61(cond: Bool, +n: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      inflate_stored.while_62(U32.to_nat(65536), (P.U64.is_lt(i, n) && Bool.not(BitReader.get_err(br))), i, n, br, src, dlen, out, st)

def inflate_stored.if_60(cond: Bool, +len: U32, +out: List<&2, U32>, +st: InflateOut, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +n = P.U64.from_u32(len)
      inflate_stored.if_61(P.U64.is_gt(n, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, out)), InflateOut.get_wpos(st))), n, br, src, dlen, out, st)

def inflate_stored(+br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut) -> Bool:
  _ = br_align(br)
  +len = read_bits(br, {16 : U32}, src, dlen)
  +nlen = read_bits(br, {16 : U32}, src, dlen)
  inflate_stored.if_60((BitReader.get_err(br) || U32.is_ne(U32.xor(len, {65535 : U32}), nlen)), len, out, st, br, src, dlen)

def inflate_match.while_exit_71(+k: P.U64, +length: P.U64, +st: InflateOut, +dist: P.U64, +out: List<&2, U32>) -> Bool:
  {True{} : Bool}

def inflate_match.while_70(_fuel_70: Nat, _cond: Bool, +k: P.U64, +length: P.U64, +st: InflateOut, +dist: P.U64, +out: List<&2, U32>) -> Bool:
  match _fuel_70 _cond:
    case 0n _:
      inflate_match.while_exit_71(k, length, st, dist, out)
    case 1n+_ False{}:
      inflate_match.while_exit_71(k, length, st, dist, out)
    case 1n+_fuel_70 True{}:
      +si = P.U64.sub(InflateOut.get_wpos(st), dist)
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(InflateOut.get_wpos(st))), P.List.get_u32(out, P.U64.to_u32(si)))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      inflate_match.while_70(_fuel_70, P.U64.is_lt(k, length), k, length, st, dist, out)

def inflate_match.if_69(cond: Bool, +length: P.U64, +st: InflateOut, +dist: P.U64, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = {P.U64{0, 0} : P.U64}
      inflate_match.while_70(U32.to_nat(65536), P.U64.is_lt(k, length), k, length, st, dist, out)

def inflate_match.if_68(cond: Bool, +di: P.U64, +extra_dv: U32, +st: InflateOut, +length: P.U64, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +dist = P.U64.from_u32((P.List.get_u32(DIST_BASE(), P.U64.to_u32(di)) + extra_dv : U32))
      inflate_match.if_69(((P.U64.is_eq(dist, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(dist, InflateOut.get_wpos(st))) || P.U64.is_gt(length, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, out)), InflateOut.get_wpos(st)))), length, st, dist, out)

def inflate_match.if_67(cond: Bool, +dsym: P.I32, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +st: InflateOut, +length: P.U64, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +di = P.I64.to_u64(P.I64.from_i32(dsym))
      +extra_d = P.List.get_u32(DIST_EXTRA(), P.U64.to_u32(di))
      +extra_dv = read_bits(br, extra_d, src, dlen)
      inflate_match.if_68(BitReader.get_err(br), di, extra_dv, st, length, out)

def inflate_match.if_66(cond: Bool, +idx: P.U64, +extra_val: U32, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +dc: List<&2, U32>, +ds: List<&2, U32>, +st: InflateOut, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +length = P.U64.from_u32((P.List.get_u32(LEN_BASE(), P.U64.to_u32(idx)) + extra_val : U32))
      +dsym = huff_decode(br, src, dlen, dc, ds)
      inflate_match.if_67((P.I32.is_lt(dsym, P.I32.from_u32(0)) || P.I32.is_ge(dsym, P.I32.from_u32(30))), dsym, br, src, dlen, st, length, out)

def inflate_match.if_65(cond: Bool, +idx: P.U64, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +dc: List<&2, U32>, +ds: List<&2, U32>, +st: InflateOut, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +extra_l = P.List.get_u32(LEN_EXTRA(), P.U64.to_u32(idx))
      +extra_val = read_bits(br, extra_l, src, dlen)
      inflate_match.if_66(BitReader.get_err(br), idx, extra_val, br, src, dlen, dc, ds, st, out)

def inflate_match(+br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +sym: P.I32, +dc: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  +idx = P.I64.to_u64(P.I64.from_i32(P.I32.sub(sym, P.I32.from_u32(257))))
  inflate_match.if_65(P.U64.is_ge(idx, {P.U64{0, 29} : P.U64}), idx, br, src, dlen, dc, ds, st, out)

def inflate_symbols.while_exit_73(+br: BitReader, +end_block: Bool, +st: InflateOut, +guard: P.U64, +src: List<&2, U32>, +dlen: P.U64, +lc: List<&2, U32>, +ls: List<&2, U32>, +out: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  (((Bool.not(BitReader.get_err(br)) && end_block) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000000} : P.U64}))

@unsafe def inflate_symbols.if_76(cond: Bool, +out: List<&2, U32>, +st: InflateOut, +sym: P.I32, +guard: P.U64, +br: BitReader, +end_block: Bool, +_fuel_72: Nat, +src: List<&2, U32>, +dlen: P.U64, +lc: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(InflateOut.get_wpos(st))), P.I32.to_u32(sym))
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      inflate_symbols.while_72(_fuel_72, (((Bool.not(BitReader.get_err(br)) && Bool.not(end_block)) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000000} : P.U64})), br, end_block, st, guard, src, dlen, lc, ls, out, dc, ds)

@unsafe def inflate_symbols.if_79(cond: Bool, +guard: P.U64, +br: BitReader, +end_block: Bool, +st: InflateOut, +_fuel_72: Nat, +src: List<&2, U32>, +dlen: P.U64, +lc: List<&2, U32>, +ls: List<&2, U32>, +out: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      inflate_symbols.while_72(_fuel_72, (((Bool.not(BitReader.get_err(br)) && Bool.not(end_block)) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000000} : P.U64})), br, end_block, st, guard, src, dlen, lc, ls, out, dc, ds)

def inflate_symbols.if_78(cond: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +sym: P.I32, +dc: List<&2, U32>, +ds: List<&2, U32>, +guard: P.U64, +end_block: Bool, +_fuel_72: Nat, +lc: List<&2, U32>, +ls: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      inflate_symbols.if_79(Bool.not(inflate_match(br, src, dlen, out, st, sym, dc, ds)), guard, br, end_block, st, _fuel_72, src, dlen, lc, ls, out, dc, ds)
    case False{}:
      {False{} : Bool}

@unsafe def inflate_symbols.if_77(cond: Bool, +end_block: Bool, +guard: P.U64, +br: BitReader, +st: InflateOut, +_fuel_72: Nat, +src: List<&2, U32>, +dlen: P.U64, +lc: List<&2, U32>, +ls: List<&2, U32>, +out: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>, +sym: P.I32) -> Bool:
  match cond:
    case True{}:
      +end_block = {True{} : Bool}
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      inflate_symbols.while_72(_fuel_72, (((Bool.not(BitReader.get_err(br)) && Bool.not(end_block)) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000000} : P.U64})), br, end_block, st, guard, src, dlen, lc, ls, out, dc, ds)
    case False{}:
      inflate_symbols.if_78(P.I32.is_le(sym, P.I32.from_u32(285)), br, src, dlen, out, st, sym, dc, ds, guard, end_block, _fuel_72, lc, ls)

def inflate_symbols.if_75(cond: Bool, +st: InflateOut, +out: List<&2, U32>, +sym: P.I32, +guard: P.U64, +br: BitReader, +end_block: Bool, +_fuel_72: Nat, +src: List<&2, U32>, +dlen: P.U64, +lc: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      inflate_symbols.if_76(P.U64.is_ge(InflateOut.get_wpos(st), P.U64.from_u32(P.List.len_u32(U32, out))), out, st, sym, guard, br, end_block, _fuel_72, src, dlen, lc, ls, dc, ds)
    case False{}:
      inflate_symbols.if_77(P.I32.is_eq(sym, P.I32.from_u32(256)), end_block, guard, br, st, _fuel_72, src, dlen, lc, ls, out, dc, ds, sym)

def inflate_symbols.if_74(cond: Bool, +sym: P.I32, +st: InflateOut, +out: List<&2, U32>, +end_block: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +dc: List<&2, U32>, +ds: List<&2, U32>, +guard: P.U64, +_fuel_72: Nat, +lc: List<&2, U32>, +ls: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      inflate_symbols.if_75(P.I32.is_lt(sym, P.I32.from_u32(256)), st, out, sym, guard, br, end_block, _fuel_72, src, dlen, lc, ls, dc, ds)

@unsafe def inflate_symbols.while_72(_fuel_72: Nat, _cond: Bool, +br: BitReader, +end_block: Bool, +st: InflateOut, +guard: P.U64, +src: List<&2, U32>, +dlen: P.U64, +lc: List<&2, U32>, +ls: List<&2, U32>, +out: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  match _fuel_72 _cond:
    case 0n _:
      inflate_symbols.while_exit_73(br, end_block, st, guard, src, dlen, lc, ls, out, dc, ds)
    case 1n+_ False{}:
      inflate_symbols.while_exit_73(br, end_block, st, guard, src, dlen, lc, ls, out, dc, ds)
    case 1n+_fuel_72 True{}:
      +sym = huff_decode(br, src, dlen, lc, ls)
      inflate_symbols.if_74(P.I32.is_lt(sym, P.I32.from_u32(0)), sym, st, out, end_block, br, src, dlen, dc, ds, guard, _fuel_72, lc, ls)

def inflate_symbols(+br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +lc: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>) -> Bool:
  +end_block = {False{} : Bool}
  +guard = {P.U64{0, 0} : P.U64}
  inflate_symbols.while_72(U32.to_nat(65536), (((Bool.not(BitReader.get_err(br)) && Bool.not(end_block)) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000000} : P.U64})), br, end_block, st, guard, src, dlen, lc, ls, out, dc, ds)

def inflate_one_block.if_84(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      P.I32.from_u32(1)

def inflate_one_block.if_83(cond: Bool, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_84(U32.is_eq(bfinal, {1 : U32}))

def inflate_one_block.if_82(cond: Bool, +br: BitReader, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_83(BitReader.get_err(br), bfinal)

def inflate_one_block.if_89(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      P.I32.from_u32(1)

def inflate_one_block.if_88(cond: Bool, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_89(U32.is_eq(bfinal, {1 : U32}))

def inflate_one_block.if_87(cond: Bool, +br: BitReader, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_88(BitReader.get_err(br), bfinal)

def inflate_one_block.if_86(cond: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +lc: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_87(Bool.not(inflate_symbols(br, src, dlen, out, st, lc, ls, dc, ds)), br, bfinal)

def inflate_one_block.if_94(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      P.I32.from_u32(1)

def inflate_one_block.if_93(cond: Bool, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_94(U32.is_eq(bfinal, {1 : U32}))

def inflate_one_block.if_92(cond: Bool, +br: BitReader, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_93(BitReader.get_err(br), bfinal)

def inflate_one_block.if_91(cond: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +lc: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +ds: List<&2, U32>, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_92(Bool.not(inflate_symbols(br, src, dlen, out, st, lc, ls, dc, ds)), br, bfinal)

def inflate_one_block.if_90(cond: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>, +out: List<&2, U32>, +st: InflateOut, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      inflate_one_block.if_91(Bool.not(read_dynamic_header(br, src, dlen, lengths, lc, lo, ls, dc, doff, ds)), br, src, dlen, out, st, lc, ls, dc, ds, bfinal)
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

def inflate_one_block.if_85(cond: Bool, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +bfinal: U32, +btype: U32) -> P.I32:
  match cond:
    case True{}:
      inflate_one_block.if_86(Bool.not(build_fixed_tables(lengths, lc, lo, ls, dc, doff, ds)), br, src, dlen, out, st, lc, ls, dc, ds, bfinal)
    case False{}:
      inflate_one_block.if_90(U32.is_eq(btype, BLK_DYNAMIC()), br, src, dlen, lengths, lc, lo, ls, dc, doff, ds, out, st, bfinal)

def inflate_one_block.if_81(cond: Bool, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +bfinal: U32, +btype: U32, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> P.I32:
  match cond:
    case True{}:
      inflate_one_block.if_82(Bool.not(inflate_stored(br, src, dlen, out, st)), br, bfinal)
    case False{}:
      inflate_one_block.if_85(U32.is_eq(btype, BLK_FIXED()), lengths, lc, lo, ls, dc, doff, ds, br, src, dlen, out, st, bfinal, btype)

def inflate_one_block.if_80(cond: Bool, +btype: U32, +br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>, +bfinal: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      inflate_one_block.if_81(U32.is_eq(btype, BLK_STORED()), br, src, dlen, out, st, bfinal, btype, lengths, lc, lo, ls, dc, doff, ds)

def inflate_one_block(+br: BitReader, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +st: InflateOut, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> P.I32:
  +bfinal = read_bits(br, {1 : U32}, src, dlen)
  +btype = read_bits(br, {2 : U32}, src, dlen)
  inflate_one_block.if_80(BitReader.get_err(br), btype, br, src, dlen, out, st, lengths, lc, lo, ls, dc, doff, ds, bfinal)

def inflate_blocks_prefix.if_97(cond: Bool, +br: BitReader) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.sub(BitReader.get_pos(br), P.U64.div(P.U64.from_u32(BitReader.get_bitcnt(br)), {P.U64{0, 8} : P.U64}))

def inflate_blocks_prefix.while_exit_96(+running: Bool, +br: BitReader, +st: InflateOut, +guard: P.U64, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> InflateResult:
  +ok = ((InflateOut.get_ok(st) && Bool.not(BitReader.get_err(br))) && P.U64.is_lt(guard, {P.U64{0, 1000000} : P.U64}))
  +consumed = inflate_blocks_prefix.if_97(BitReader.get_err(br), br)
  {InflateResult{InflateOut.get_wpos(st), ok, consumed} : InflateResult}

@unsafe def inflate_blocks_prefix.if_99(cond: Bool, +running: Bool, +guard: P.U64, +br: BitReader, +st: InflateOut, +_fuel_95: Nat, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> InflateResult:
  match cond:
    case True{}:
      +running = {False{} : Bool}
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      inflate_blocks_prefix.while_95(_fuel_95, (((running && Bool.not(BitReader.get_err(br))) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000} : P.U64})), running, br, st, guard, src, dlen, out, lengths, lc, lo, ls, dc, doff, ds)
    case False{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      inflate_blocks_prefix.while_95(_fuel_95, (((running && Bool.not(BitReader.get_err(br))) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000} : P.U64})), running, br, st, guard, src, dlen, out, lengths, lc, lo, ls, dc, doff, ds)

@unsafe def inflate_blocks_prefix.if_98(cond: Bool, +st: InflateOut, +running: Bool, +guard: P.U64, +br: BitReader, +_fuel_95: Nat, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>, +r: P.I32) -> InflateResult:
  match cond:
    case True{}:
      +running = {False{} : Bool}
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      inflate_blocks_prefix.while_95(_fuel_95, (((running && Bool.not(BitReader.get_err(br))) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000} : P.U64})), running, br, st, guard, src, dlen, out, lengths, lc, lo, ls, dc, doff, ds)
    case False{}:
      inflate_blocks_prefix.if_99(P.I32.is_eq(r, P.I32.from_u32(0)), running, guard, br, st, _fuel_95, src, dlen, out, lengths, lc, lo, ls, dc, doff, ds)

@unsafe def inflate_blocks_prefix.while_95(_fuel_95: Nat, _cond: Bool, +running: Bool, +br: BitReader, +st: InflateOut, +guard: P.U64, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>, +lengths: List<&2, U32>, +lc: List<&2, U32>, +lo: List<&2, U32>, +ls: List<&2, U32>, +dc: List<&2, U32>, +doff: List<&2, U32>, +ds: List<&2, U32>) -> InflateResult:
  match _fuel_95 _cond:
    case 0n _:
      inflate_blocks_prefix.while_exit_96(running, br, st, guard, src, dlen, out, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_ False{}:
      inflate_blocks_prefix.while_exit_96(running, br, st, guard, src, dlen, out, lengths, lc, lo, ls, dc, doff, ds)
    case 1n+_fuel_95 True{}:
      +r = inflate_one_block({BitReader{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {0 : U32}, {False{} : Bool}} : BitReader}, src, dlen, out, {InflateOut{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : InflateOut}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, U32>})
      inflate_blocks_prefix.if_98(P.I32.is_lt(r, P.I32.from_u32(0)), st, running, guard, br, _fuel_95, src, dlen, out, lengths, lc, lo, ls, dc, doff, ds, r)

def inflate_blocks_prefix(+src: List<&2, U32>, +start: P.U64, +dlen: P.U64, +out: List<&2, U32>) -> InflateResult:
  +br = {BitReader{start, {P.U64{0, 0} : P.U64}, {0 : U32}, {False{} : Bool}} : BitReader}
  +st = {InflateOut{{P.U64{0, 0} : P.U64}, {True{} : Bool}} : InflateOut}
  +lengths = P.List.repeat(U32, {320 : U32}, {0 : U32})
  +lc = P.List.repeat(U32, {16 : U32}, {0 : U32})
  +lo = P.List.repeat(U32, {16 : U32}, {0 : U32})
  +ls = P.List.repeat(U32, {320 : U32}, {0 : U32})
  +dc = P.List.repeat(U32, {16 : U32}, {0 : U32})
  +doff = P.List.repeat(U32, {16 : U32}, {0 : U32})
  +ds = P.List.repeat(U32, {32 : U32}, {0 : U32})
  +running = {True{} : Bool}
  +guard = {P.U64{0, 0} : P.U64}
  inflate_blocks_prefix.while_95(U32.to_nat(65536), (((running && Bool.not(BitReader.get_err(br))) && InflateOut.get_ok(st)) && P.U64.is_lt(guard, {P.U64{0, 1000000} : P.U64})), running, br, st, guard, src, dlen, out, lengths, lc, lo, ls, dc, doff, ds)

def read_u32_be.if_100(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(U32.or(U32.or(U32.shln(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.to_nat({24 : U32})), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({16 : U32}))), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), U32.to_nat({8 : U32}))), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))))

def read_u32_be(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_u32_be.if_100(P.U64.is_ge(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def inflate_raw_prefix.if_101(cond: Bool, +src_len: P.U64, +src: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      src_len
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, src))

def inflate_raw_prefix.if_102(cond: Bool, +src: List<&2, U32>, +start: P.U64, +dlen: P.U64, +out: List<&2, U32>) -> InflateResult:
  match cond:
    case True{}:
      {InflateResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}, {P.U64{0, 0} : P.U64}} : InflateResult}
    case False{}:
      inflate_blocks_prefix(src, start, dlen, out)

def inflate_raw_prefix(+src: List<&2, U32>, +start: P.U64, +src_len: P.U64, +out: List<&2, U32>) -> InflateResult:
  +dlen = inflate_raw_prefix.if_101(P.U64.is_lt(src_len, P.U64.from_u32(P.List.len_u32(U32, src))), src_len, src)
  inflate_raw_prefix.if_102(P.U64.is_gt(start, dlen), src, start, dlen, out)

def inflate_raw(+src: List<&2, U32>, +out: List<&2, U32>) -> InflateResult:
  inflate_raw_prefix(src, {P.U64{0, 0} : P.U64}, P.U64.from_u32(P.List.len_u32(U32, src)), out)

def inflate_zlib_prefix.if_103(cond: Bool, +src_len: P.U64, +src: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      src_len
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, src))

def inflate_zlib_prefix.if_109(cond: Bool, +res: InflateResult) -> InflateResult:
  match cond:
    case True{}:
      {InflateResult{InflateResult.get_written(res), {False{} : Bool}, {P.U64{0, 0} : P.U64}} : InflateResult}
    case False{}:
      {InflateResult{InflateResult.get_written(res), {True{} : Bool}, P.U64.add(InflateResult.get_consumed(res), {P.U64{0, 4} : P.U64})} : InflateResult}

def inflate_zlib_prefix.if_108(cond: Bool, +res: InflateResult, +src: List<&2, U32>, +out: List<&2, U32>) -> InflateResult:
  match cond:
    case True{}:
      {InflateResult{InflateResult.get_written(res), {False{} : Bool}, {P.U64{0, 0} : P.U64}} : InflateResult}
    case False{}:
      +stored = read_u32_be(src, InflateResult.get_consumed(res))
      +calc = M_crc32.adler32_prefix(out, InflateResult.get_written(res))
      inflate_zlib_prefix.if_109(U32.is_ne(stored, calc), res)

def inflate_zlib_prefix.if_107(cond: Bool, +res: InflateResult, +dlen: P.U64, +src: List<&2, U32>, +out: List<&2, U32>) -> InflateResult:
  match cond:
    case True{}:
      {InflateResult{InflateResult.get_written(res), {False{} : Bool}, {P.U64{0, 0} : P.U64}} : InflateResult}
    case False{}:
      inflate_zlib_prefix.if_108(P.U64.is_gt(P.U64.add(InflateResult.get_consumed(res), {P.U64{0, 4} : P.U64}), dlen), res, src, out)

def inflate_zlib_prefix.if_106(cond: Bool, +fail: InflateResult, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>) -> InflateResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +res = inflate_raw_prefix(src, {P.U64{0, 2} : P.U64}, dlen, out)
      inflate_zlib_prefix.if_107(Bool.not(InflateResult.get_ok(res)), res, dlen, src, out)

def inflate_zlib_prefix.if_105(cond: Bool, +fail: InflateResult, +cmf: U32, +flg: U32, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>) -> InflateResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +hdr = U32.or(U32.shln(cmf, U32.to_nat({8 : U32})), flg)
      inflate_zlib_prefix.if_106((U32.is_ne((hdr % {31 : U32} : U32), {0 : U32}) || U32.is_ne(U32.and(flg, {32 : U32}), {0 : U32})), fail, src, dlen, out)

def inflate_zlib_prefix.if_104(cond: Bool, +fail: InflateResult, +src: List<&2, U32>, +dlen: P.U64, +out: List<&2, U32>) -> InflateResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +cmf = P.List.get_u32(src, {0 : U32})
      +flg = P.List.get_u32(src, {1 : U32})
      inflate_zlib_prefix.if_105(U32.is_ne(U32.and(cmf, {15 : U32}), {8 : U32}), fail, cmf, flg, src, dlen, out)

def inflate_zlib_prefix(+src: List<&2, U32>, +src_len: P.U64, +out: List<&2, U32>) -> InflateResult:
  +dlen = inflate_zlib_prefix.if_103(P.U64.is_lt(src_len, P.U64.from_u32(P.List.len_u32(U32, src))), src_len, src)
  +fail = {InflateResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}, {P.U64{0, 0} : P.U64}} : InflateResult}
  inflate_zlib_prefix.if_104(P.U64.is_lt(dlen, {P.U64{0, 6} : P.U64}), fail, src, dlen, out)

def inflate_zlib(+src: List<&2, U32>, +out: List<&2, U32>) -> InflateResult:
  inflate_zlib_prefix(src, P.U64.from_u32(P.List.len_u32(U32, src)), out)
