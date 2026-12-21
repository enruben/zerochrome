import Base
import ../../rt/prim.bend as P

type JBitReader is Data:
  JBitReader{pos: P.U64, bits: U32, nbits: U32, err: Bool}

def JBitReader.get_pos(s: JBitReader) -> P.U64:
  match s:
    case JBitReader{pos, _, _, _}:
      pos

def JBitReader.get_bits(s: JBitReader) -> U32:
  match s:
    case JBitReader{_, bits, _, _}:
      bits

def JBitReader.get_nbits(s: JBitReader) -> U32:
  match s:
    case JBitReader{_, _, nbits, _}:
      nbits

def JBitReader.get_err(s: JBitReader) -> Bool:
  match s:
    case JBitReader{_, _, _, err}:
      err

type JMarker is Data:
  JMarker{code: P.I32, pos: P.U64, ok: Bool}

def JMarker.get_code(s: JMarker) -> P.I32:
  match s:
    case JMarker{code, _, _}:
      code

def JMarker.get_pos(s: JMarker) -> P.U64:
  match s:
    case JMarker{_, pos, _}:
      pos

def JMarker.get_ok(s: JMarker) -> Bool:
  match s:
    case JMarker{_, _, ok}:
      ok

def jb_new(+pos: P.U64) -> JBitReader:
  {JBitReader{pos, {0 : U32}, {0 : U32}, {False{} : Bool}} : JBitReader}

def jb_align(+jb: JBitReader) -> Unit:
  Unit{}

def jb_fill_byte.if_5(cond: Bool, +b: U32, +jb: JBitReader) -> Unit:
  match cond:
    case True{}:
      +b = {255 : U32}
      Unit{}
    case False{}:
      Unit{}

def jb_fill_byte.if_4(cond: Bool, +jb: JBitReader, +src: List<&2, U32>, +b: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +b2 = P.List.get_u32(src, P.U64.to_u32(JBitReader.get_pos(jb)))
      jb_fill_byte.if_5(U32.is_eq(b2, {0 : U32}), b, jb)

def jb_fill_byte.if_3(cond: Bool, +jb: JBitReader, +src: List<&2, U32>, +b: U32) -> Unit:
  match cond:
    case True{}:
      jb_fill_byte.if_4(P.U64.is_ge(JBitReader.get_pos(jb), P.U64.from_u32(P.List.len_u32(U32, src))), jb, src, b)
    case False{}:
      Unit{}

def jb_fill_byte.if_2(cond: Bool, +jb: JBitReader, +src: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +b = P.List.get_u32(src, P.U64.to_u32(JBitReader.get_pos(jb)))
      jb_fill_byte.if_3(U32.is_eq(b, {255 : U32}), jb, src, b)

def jb_fill_byte.if_1(cond: Bool, +jb: JBitReader, +src: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      jb_fill_byte.if_2(P.U64.is_ge(JBitReader.get_pos(jb), P.U64.from_u32(P.List.len_u32(U32, src))), jb, src)

def jb_fill_byte(+jb: JBitReader, +src: List<&2, U32>) -> Unit:
  jb_fill_byte.if_1(JBitReader.get_err(jb), jb, src)

def jb_get_bits.if_12(cond: Bool, +jb: JBitReader, +val: U32) -> U32:
  match cond:
    case True{}:
      val
    case False{}:
      +kmask = (U32.shln({1 : U32}, U32.to_nat(P.U64.to_u32(P.U64.from_u32(JBitReader.get_nbits(jb))))) - {1 : U32} : U32)
      val

def jb_get_bits.if_11(cond: Bool, +jb: JBitReader, +n: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +shift = (JBitReader.get_nbits(jb) - n : U32)
      +mask = (U32.shln({1 : U32}, U32.to_nat(P.U64.to_u32(P.U64.from_u32(n)))) - {1 : U32} : U32)
      +val = U32.and(U32.shrn(JBitReader.get_bits(jb), U32.to_nat(P.U64.to_u32(P.U64.from_u32(shift)))), mask)
      jb_get_bits.if_12(U32.is_eq(JBitReader.get_nbits(jb), {0 : U32}), jb, val)

def jb_get_bits.while_exit_10(+jb: JBitReader, +n: U32, +src: List<&2, U32>) -> U32:
  jb_get_bits.if_11((JBitReader.get_err(jb) || U32.is_lt(JBitReader.get_nbits(jb), n)), jb, n)

def jb_get_bits.while_9(_fuel_9: Nat, _cond: Bool, +jb: JBitReader, +n: U32, +src: List<&2, U32>) -> U32:
  match _fuel_9 _cond:
    case 0n _:
      jb_get_bits.while_exit_10(jb, n, src)
    case 1n+_ False{}:
      jb_get_bits.while_exit_10(jb, n, src)
    case 1n+_fuel_9 True{}:
      _ = jb_fill_byte(jb, src)
      jb_get_bits.while_9(_fuel_9, (U32.is_lt(JBitReader.get_nbits(jb), n) && Bool.not(JBitReader.get_err(jb))), jb, n, src)

def jb_get_bits.if_8(cond: Bool, +jb: JBitReader, +n: U32, +src: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      jb_get_bits.while_9(U32.to_nat(65536), (U32.is_lt(JBitReader.get_nbits(jb), n) && Bool.not(JBitReader.get_err(jb))), jb, n, src)

def jb_get_bits.if_7(cond: Bool, +n: U32, +jb: JBitReader, +src: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      jb_get_bits.if_8(U32.is_gt(n, {24 : U32}), jb, n, src)

def jb_get_bits.if_6(cond: Bool, +n: U32, +jb: JBitReader, +src: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      jb_get_bits.if_7(U32.is_eq(n, {0 : U32}), n, jb, src)

def jb_get_bits(+jb: JBitReader, +src: List<&2, U32>, +n: U32) -> U32:
  jb_get_bits.if_6(JBitReader.get_err(jb), n, jb, src)

def jpeg_extend.if_14(cond: Bool, +s: U32, +v: P.I32) -> P.I32:
  match cond:
    case True{}:
      +p = P.I32.shl(P.I32.from_u32(1), P.U64.to_u32(P.U64.from_u32(s)))
      P.I32.add(P.I32.sub(v, p), P.I32.from_u32(1))
    case False{}:
      v

def jpeg_extend.if_13(cond: Bool, +s: U32, +v: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      +half = P.I32.shl(P.I32.from_u32(1), P.U64.to_u32(P.U64.from_u32((s - {1 : U32} : U32))))
      jpeg_extend.if_14(P.I32.is_lt(v, half), s, v)

def jpeg_extend(+v: P.I32, +s: U32) -> P.I32:
  jpeg_extend.if_13((U32.is_eq(s, {0 : U32}) || U32.is_gt(s, {16 : U32})), s, v)

def huff_decode_br.while_exit_17(+len: P.U64, +jb: JBitReader, +src: List<&2, U32>, +code: P.I32, +huff: List<&2, P.I32>, +base: P.U64, +first: P.I32, +index: P.I32) -> P.I32:
  P.I32.neg(P.I32.from_u32(1))

def huff_decode_br.if_20(cond: Bool, +huff: List<&2, P.I32>, +base: P.U64, +off: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      P.List.get_i32(huff, P.U64.to_u32(P.U64.add(P.U64.add(base, {P.U64{0, 17} : P.U64}), P.I64.to_u64(P.I64.from_i32(off)))))

@unsafe def huff_decode_br.if_19(cond: Bool, +index: P.I32, +code: P.I32, +first: P.I32, +huff: List<&2, P.I32>, +base: P.U64, +cnt: P.I32, +len: P.U64, +_fuel_16: Nat, +jb: JBitReader, +src: List<&2, U32>) -> P.I32:
  match cond:
    case True{}:
      +off = P.I32.add(index, P.I32.sub(code, first))
      huff_decode_br.if_20((P.I32.is_lt(off, P.I32.from_u32(0)) || P.I32.is_ge(off, P.I32.from_u32(256))), huff, base, off)
    case False{}:
      +index = P.I32.add(index, cnt)
      +first = P.I32.shl(P.I32.add(first, cnt), {1 : U32})
      +len = P.U64.add(len, {P.U64{0, 1} : P.U64})
      huff_decode_br.while_16(_fuel_16, P.U64.is_le(len, {P.U64{0, 16} : P.U64}), len, jb, src, code, huff, base, first, index)

def huff_decode_br.if_18(cond: Bool, +jb: JBitReader, +src: List<&2, U32>, +code: P.I32, +huff: List<&2, P.I32>, +base: P.U64, +len: P.U64, +first: P.I32, +index: P.I32, +_fuel_16: Nat) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +bit = P.I32.from_u32(jb_get_bits(jb, src, {1 : U32}))
      +code = P.I32.or(P.I32.shl(code, {1 : U32}), bit)
      +cnt = P.List.get_i32(huff, P.U64.to_u32(P.U64.add(base, len)))
      huff_decode_br.if_19((P.I32.is_ge(code, first) && P.I32.is_lt(code, P.I32.add(first, cnt))), index, code, first, huff, base, cnt, len, _fuel_16, jb, src)

@unsafe def huff_decode_br.while_16(_fuel_16: Nat, _cond: Bool, +len: P.U64, +jb: JBitReader, +src: List<&2, U32>, +code: P.I32, +huff: List<&2, P.I32>, +base: P.U64, +first: P.I32, +index: P.I32) -> P.I32:
  match _fuel_16 _cond:
    case 0n _:
      huff_decode_br.while_exit_17(len, jb, src, code, huff, base, first, index)
    case 1n+_ False{}:
      huff_decode_br.while_exit_17(len, jb, src, code, huff, base, first, index)
    case 1n+_fuel_16 True{}:
      huff_decode_br.if_18(JBitReader.get_err(jb), jb, src, code, huff, base, len, first, index, _fuel_16)

def huff_decode_br.if_15(cond: Bool, +jb: JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +base: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +code = P.I32.from_u32(0)
      +first = P.I32.from_u32(0)
      +index = P.I32.from_u32(0)
      +len = {P.U64{0, 1} : P.U64}
      huff_decode_br.while_16(U32.to_nat(65536), P.U64.is_le(len, {P.U64{0, 16} : P.U64}), len, jb, src, code, huff, base, first, index)

def huff_decode_br(+jb: JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +base: P.U64) -> P.I32:
  huff_decode_br.if_15(P.U64.is_gt(P.U64.add(base, {P.U64{0, 273} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, huff))), jb, src, huff, base)

def jb_next_marker.while_exit_22(+p: P.U64, +src: List<&2, U32>, +guard: P.U64) -> JMarker:
  {JMarker{P.I32.neg(P.I32.from_u32(1)), p, {False{} : Bool}} : JMarker}

def jb_next_marker.if_27(cond: Bool, +p: P.U64, +m: P.I32) -> JMarker:
  match cond:
    case True{}:
      {JMarker{P.I32.neg(P.I32.from_u32(1)), p, {False{} : Bool}} : JMarker}
    case False{}:
      {JMarker{m, p, {True{} : Bool}} : JMarker}

def jb_next_marker.if_26(cond: Bool, +p: P.U64, +src: List<&2, U32>) -> JMarker:
  match cond:
    case True{}:
      {JMarker{P.I32.neg(P.I32.from_u32(1)), p, {False{} : Bool}} : JMarker}
    case False{}:
      +m = P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(p)))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      jb_next_marker.if_27(P.I32.is_eq(m, P.I32.from_u32(0)), p, m)

def jb_next_marker.while_exit_25(+p: P.U64, +src: List<&2, U32>) -> JMarker:
  jb_next_marker.if_26(P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, src))), p, src)

def jb_next_marker.while_24(_fuel_24: Nat, _cond: Bool, +p: P.U64, +src: List<&2, U32>) -> JMarker:
  match _fuel_24 _cond:
    case 0n _:
      jb_next_marker.while_exit_25(p, src)
    case 1n+_ False{}:
      jb_next_marker.while_exit_25(p, src)
    case 1n+_fuel_24 True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      jb_next_marker.while_24(_fuel_24, (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, src))) && U32.is_eq(P.List.get_u32(src, P.U64.to_u32(p)), {255 : U32})), p, src)

@unsafe def jb_next_marker.if_23(cond: Bool, +p: P.U64, +src: List<&2, U32>, +guard: P.U64, +_fuel_21: Nat) -> JMarker:
  match cond:
    case True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      jb_next_marker.while_24(U32.to_nat(65536), (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, src))) && U32.is_eq(P.List.get_u32(src, P.U64.to_u32(p)), {255 : U32})), p, src)
    case False{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      jb_next_marker.while_21(_fuel_21, (P.U64.is_lt(P.U64.add(p, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), p, src, guard)

@unsafe def jb_next_marker.while_21(_fuel_21: Nat, _cond: Bool, +p: P.U64, +src: List<&2, U32>, +guard: P.U64) -> JMarker:
  match _fuel_21 _cond:
    case 0n _:
      jb_next_marker.while_exit_22(p, src, guard)
    case 1n+_ False{}:
      jb_next_marker.while_exit_22(p, src, guard)
    case 1n+_fuel_21 True{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      jb_next_marker.if_23(U32.is_eq(P.List.get_u32(src, P.U64.to_u32(p)), {255 : U32}), p, src, guard, _fuel_21)

def jb_next_marker(+src: List<&2, U32>, +pos: P.U64) -> JMarker:
  +p = pos
  +guard = {P.U64{0, 0} : P.U64}
  jb_next_marker.while_21(U32.to_nat(65536), (P.U64.is_lt(P.U64.add(p, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), p, src, guard)

def jb_expect_restart.if_28(cond: Bool, +jb: JBitReader, +mk: JMarker) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def jb_expect_restart(+jb: JBitReader, +src: List<&2, U32>) -> Bool:
  _ = jb_align(jb)
  +mk = jb_next_marker(src, JBitReader.get_pos(jb))
  jb_expect_restart.if_28(((Bool.not(JMarker.get_ok(mk)) || P.I32.is_lt(JMarker.get_code(mk), P.I32.from_u32(208))) || P.I32.is_gt(JMarker.get_code(mk), P.I32.from_u32(215))), jb, mk)
