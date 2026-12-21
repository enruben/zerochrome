import Base
import ../../rt/prim.bend as P
import ./bitreader.bend as M_bitreader
import ./jmeta.bend as M_jmeta
import ./zigzag.bend as M_zigzag

type JScanNext is Data:
  JScanNext{pos: P.U64, code: P.I32, ok: Bool}

def JScanNext.get_pos(s: JScanNext) -> P.U64:
  match s:
    case JScanNext{pos, _, _}:
      pos

def JScanNext.get_code(s: JScanNext) -> P.I32:
  match s:
    case JScanNext{_, code, _}:
      code

def JScanNext.get_ok(s: JScanNext) -> Bool:
  match s:
    case JScanNext{_, _, ok}:
      ok

type AcAdv is Data:
  AcAdv{k: P.U64, r: P.I32, ok: Bool}

def AcAdv.get_k(s: AcAdv) -> P.U64:
  match s:
    case AcAdv{k, _, _}:
      k

def AcAdv.get_r(s: AcAdv) -> P.I32:
  match s:
    case AcAdv{_, r, _}:
      r

def AcAdv.get_ok(s: AcAdv) -> Bool:
  match s:
    case AcAdv{_, _, ok}:
      ok

type AcRef is Data:
  AcRef{eobrun: P.I32, k: P.U64, ok: Bool}

def AcRef.get_eobrun(s: AcRef) -> P.I32:
  match s:
    case AcRef{eobrun, _, _}:
      eobrun

def AcRef.get_k(s: AcRef) -> P.U64:
  match s:
    case AcRef{_, k, _}:
      k

def AcRef.get_ok(s: AcRef) -> Bool:
  match s:
    case AcRef{_, _, ok}:
      ok

type AcSym is Data:
  AcSym{r: P.I32, newval: P.I32, has_new: Bool, eobrun: P.I32, is_eob: Bool, ok: Bool}

def AcSym.get_r(s: AcSym) -> P.I32:
  match s:
    case AcSym{r, _, _, _, _, _}:
      r

def AcSym.get_newval(s: AcSym) -> P.I32:
  match s:
    case AcSym{_, newval, _, _, _, _}:
      newval

def AcSym.get_has_new(s: AcSym) -> Bool:
  match s:
    case AcSym{_, _, has_new, _, _, _}:
      has_new

def AcSym.get_eobrun(s: AcSym) -> P.I32:
  match s:
    case AcSym{_, _, _, eobrun, _, _}:
      eobrun

def AcSym.get_is_eob(s: AcSym) -> Bool:
  match s:
    case AcSym{_, _, _, _, is_eob, _}:
      is_eob

def AcSym.get_ok(s: AcSym) -> Bool:
  match s:
    case AcSym{_, _, _, _, _, ok}:
      ok

type ScanGeom is Data:
  ScanGeom{mcus_x: P.U64, units: P.U64, ok: Bool}

def ScanGeom.get_mcus_x(s: ScanGeom) -> P.U64:
  match s:
    case ScanGeom{mcus_x, _, _}:
      mcus_x

def ScanGeom.get_units(s: ScanGeom) -> P.U64:
  match s:
    case ScanGeom{_, units, _}:
      units

def ScanGeom.get_ok(s: ScanGeom) -> Bool:
  match s:
    case ScanGeom{_, _, ok}:
      ok

def scan_fail(+pos: P.U64) -> JScanNext:
  {JScanNext{pos, P.I32.neg(P.I32.from_u32(1)), {False{} : Bool}} : JScanNext}

def block_base_ok(+bi: P.U64, +coeffs_len: P.U64) -> Bool:
  (P.U64.is_ge(coeffs_len, {P.U64{0, 64} : P.U64}) && P.U64.is_lt(bi, P.U64.div(coeffs_len, {P.U64{0, 64} : P.U64})))

def table_slot_ok(+slot: P.U64, +huff: List<&2, P.I32>, +base: P.U64) -> Bool:
  ((P.U64.is_lt(slot, {P.U64{0, 4} : P.U64}) && P.U64.is_le(P.U64.add(base, M_jmeta.H_STRIDE()), P.U64.from_u32(P.List.len_u32(P.I32, huff)))) && P.U64.is_ge(base, {P.U64{0, 0} : P.U64}))

def clamp_i32_shift.if_3(cond: Bool, +x: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(2147483648))
    case False{}:
      P.I64.to_i32(x)

def clamp_i32_shift.if_2(cond: Bool, +x: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(2147483647)
    case False{}:
      clamp_i32_shift.if_3(P.I64.is_lt(x, {P.I64{4294967295, 2147483648} : P.I64}), x)

def clamp_i32_shift.if_1(cond: Bool, +v: P.I32, +sh: U32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      +x = P.I64.shl(P.I64.from_i32(v), P.U64.to_u32(P.U64.from_u32(sh)))
      clamp_i32_shift.if_2(P.I64.is_gt(x, {P.I64{0, 2147483647} : P.I64}), x)

def clamp_i32_shift(+v: P.I32, +sh: U32) -> P.I32:
  clamp_i32_shift.if_1(U32.is_ge(sh, {31 : U32}), v, sh)

def baseline_ac_loop.while_exit_5(+k: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_ac: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64) -> Bool:
  Bool.not(M_bitreader.JBitReader.get_err(jb))

@unsafe def baseline_ac_loop.if_8(cond: Bool, +k: P.U64, +guard: P.U64, +_fuel_4: Nat, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_ac: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64) -> Bool:
  match cond:
    case True{}:
      +k = P.U64.add(k, {P.U64{0, 16} : P.U64})
      baseline_ac_loop.while_4(_fuel_4, (P.U64.is_lt(k, {P.U64{0, 64} : P.U64}) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, guard, jb, src, huff, hb_ac, coeffs, base_c)
    case False{}:
      {True{} : Bool}

@unsafe def baseline_ac_loop.if_10(cond: Bool, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +v: P.I32, +guard: P.U64, +_fuel_4: Nat, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_ac: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(P.U64.add(base_c, M_zigzag.zigzag_at(k)))), v)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      baseline_ac_loop.while_4(_fuel_4, (P.U64.is_lt(k, {P.U64{0, 64} : P.U64}) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, guard, jb, src, huff, hb_ac, coeffs, base_c)

def baseline_ac_loop.if_9(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +s2: U32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +guard: P.U64, +_fuel_4: Nat, +huff: List<&2, P.I32>, +hb_ac: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +v = M_bitreader.jpeg_extend(P.I32.from_u32(M_bitreader.jb_get_bits(jb, src, s2)), s2)
      baseline_ac_loop.if_10(M_bitreader.JBitReader.get_err(jb), coeffs, base_c, k, v, guard, _fuel_4, jb, src, huff, hb_ac)

def baseline_ac_loop.if_7(cond: Bool, +r: P.U64, +k: P.U64, +guard: P.U64, +_fuel_4: Nat, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_ac: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +s2: U32) -> Bool:
  match cond:
    case True{}:
      baseline_ac_loop.if_8(P.U64.is_eq(r, {P.U64{0, 15} : P.U64}), k, guard, _fuel_4, jb, src, huff, hb_ac, coeffs, base_c)
    case False{}:
      +k = P.U64.add(k, r)
      baseline_ac_loop.if_9(P.U64.is_ge(k, {P.U64{0, 64} : P.U64}), jb, src, s2, coeffs, base_c, k, guard, _fuel_4, huff, hb_ac)

def baseline_ac_loop.if_6(cond: Bool, +rs: P.I32, +k: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +guard: P.U64, +_fuel_4: Nat, +huff: List<&2, P.I32>, +hb_ac: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +r = P.I64.to_u64(P.I64.from_i32(P.I32.sar(rs, {4 : U32})))
      +s2 = P.I32.to_u32(P.I32.and(rs, P.I32.from_u32(15)))
      baseline_ac_loop.if_7(U32.is_eq(s2, {0 : U32}), r, k, guard, _fuel_4, jb, src, huff, hb_ac, coeffs, base_c, s2)

@unsafe def baseline_ac_loop.while_4(_fuel_4: Nat, _cond: Bool, +k: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_ac: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64) -> Bool:
  match _fuel_4 _cond:
    case 0n _:
      baseline_ac_loop.while_exit_5(k, guard, jb, src, huff, hb_ac, coeffs, base_c)
    case 1n+_ False{}:
      baseline_ac_loop.while_exit_5(k, guard, jb, src, huff, hb_ac, coeffs, base_c)
    case 1n+_fuel_4 True{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      +rs = M_bitreader.huff_decode_br(jb, src, huff, hb_ac)
      baseline_ac_loop.if_6(P.I32.is_lt(rs, P.I32.from_u32(0)), rs, k, jb, src, coeffs, base_c, guard, _fuel_4, huff, hb_ac)

def baseline_ac_loop(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_ac: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64) -> Bool:
  +k = {P.U64{0, 1} : P.U64}
  +guard = {P.U64{0, 0} : P.U64}
  baseline_ac_loop.while_4(U32.to_nat(65536), (P.U64.is_lt(k, {P.U64{0, 64} : P.U64}) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, guard, jb, src, huff, hb_ac, coeffs, base_c)

def decode_baseline_block.if_16(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +diff: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_ac: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +pred = P.I32.add(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), diff)
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), pred)
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(base_c)), pred)
      baseline_ac_loop(jb, src, huff, hb_ac, coeffs, base_c)

def decode_baseline_block.if_17(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +diff: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_ac: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +pred = P.I32.add(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), diff)
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), pred)
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(base_c)), pred)
      baseline_ac_loop(jb, src, huff, hb_ac, coeffs, base_c)

def decode_baseline_block.if_15(cond: Bool, +diff: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +s: P.I32, +meta: List<&2, P.I32>, +c: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +huff: List<&2, P.I32>, +hb_ac: P.U64) -> Bool:
  match cond:
    case True{}:
      +diff = M_bitreader.jpeg_extend(P.I32.from_u32(M_bitreader.jb_get_bits(jb, src, P.I32.to_u32(s))), P.I32.to_u32(s))
      decode_baseline_block.if_16(M_bitreader.JBitReader.get_err(jb), meta, c, diff, coeffs, base_c, jb, src, huff, hb_ac)
    case False{}:
      decode_baseline_block.if_17(M_bitreader.JBitReader.get_err(jb), meta, c, diff, coeffs, base_c, jb, src, huff, hb_ac)

def decode_baseline_block.if_14(cond: Bool, +s: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +c: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +huff: List<&2, P.I32>, +hb_ac: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +diff = P.I32.from_u32(0)
      decode_baseline_block.if_15(P.I32.is_gt(s, P.I32.from_u32(0)), diff, jb, src, s, meta, c, coeffs, base_c, huff, hb_ac)

def decode_baseline_block.if_13(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb_dc: P.U64, +meta: List<&2, P.I32>, +c: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +hb_ac: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +s = M_bitreader.huff_decode_br(jb, src, huff, hb_dc)
      decode_baseline_block.if_14((P.I32.is_lt(s, P.I32.from_u32(0)) || P.I32.is_gt(s, P.I32.from_u32(15))), s, jb, src, meta, c, coeffs, base_c, huff, hb_ac)

def decode_baseline_block.if_12(cond: Bool, +huff: List<&2, P.I32>, +hb_dc: P.U64, +hb_ac: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +c: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      decode_baseline_block.if_13((P.I32.is_eq(P.List.get_i32(huff, P.U64.to_u32(hb_dc)), P.I32.from_u32(0)) || P.I32.is_eq(P.List.get_i32(huff, P.U64.to_u32(hb_ac)), P.I32.from_u32(0))), jb, src, huff, hb_dc, meta, c, coeffs, base_c, hb_ac)

def decode_baseline_block.if_11(cond: Bool, +bi: P.U64, +meta: List<&2, P.I32>, +c: P.U64, +huff: List<&2, P.I32>, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +base_c = P.U64.mul(bi, {P.U64{0, 64} : P.U64})
      +dc_slot = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_DC())))))
      +ac_slot = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_AC())))))
      +hb_dc = P.U64.mul(dc_slot, M_jmeta.H_STRIDE())
      +hb_ac = P.U64.mul(P.U64.add({P.U64{0, 4} : P.U64}, ac_slot), M_jmeta.H_STRIDE())
      decode_baseline_block.if_12((Bool.not(table_slot_ok(dc_slot, huff, hb_dc)) || Bool.not(table_slot_ok(ac_slot, huff, hb_ac))), huff, hb_dc, hb_ac, jb, src, meta, c, coeffs, base_c)

def decode_baseline_block(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  decode_baseline_block.if_11(Bool.not(block_base_ok(bi, P.U64.from_u32(P.List.len_u32(P.I32, coeffs)))), bi, meta, c, huff, jb, src, coeffs)

def decode_dc_first_block.if_24(cond: Bool, +coeffs: List<&2, P.I32>, +bi: P.U64, +x: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(P.U64.mul(bi, {P.U64{0, 64} : P.U64}))), P.I64.to_i32(x))
      {True{} : Bool}

def decode_dc_first_block.if_23(cond: Bool, +pred: P.I32, +al: U32, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +x = P.I64.shl(P.I64.from_i32(pred), P.U64.to_u32(P.U64.from_u32(al)))
      decode_dc_first_block.if_24((P.I64.is_gt(x, {P.I64{0, 2147483647} : P.I64}) || P.I64.is_lt(x, {P.I64{4294967295, 2147483648} : P.I64})), coeffs, bi, x)

def decode_dc_first_block.if_22(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +diff: P.I32, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +pred = P.I32.add(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), diff)
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), pred)
      +al = P.I32.to_u32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_AL())))
      decode_dc_first_block.if_23(U32.is_gt(al, {13 : U32}), pred, al, coeffs, bi)

def decode_dc_first_block.if_27(cond: Bool, +coeffs: List<&2, P.I32>, +bi: P.U64, +x: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(P.U64.mul(bi, {P.U64{0, 64} : P.U64}))), P.I64.to_i32(x))
      {True{} : Bool}

def decode_dc_first_block.if_26(cond: Bool, +pred: P.I32, +al: U32, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +x = P.I64.shl(P.I64.from_i32(pred), P.U64.to_u32(P.U64.from_u32(al)))
      decode_dc_first_block.if_27((P.I64.is_gt(x, {P.I64{0, 2147483647} : P.I64}) || P.I64.is_lt(x, {P.I64{4294967295, 2147483648} : P.I64})), coeffs, bi, x)

def decode_dc_first_block.if_25(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +diff: P.I32, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +pred = P.I32.add(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), diff)
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), pred)
      +al = P.I32.to_u32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_AL())))
      decode_dc_first_block.if_26(U32.is_gt(al, {13 : U32}), pred, al, coeffs, bi)

def decode_dc_first_block.if_21(cond: Bool, +diff: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +s: P.I32, +meta: List<&2, P.I32>, +c: P.U64, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      +diff = M_bitreader.jpeg_extend(P.I32.from_u32(M_bitreader.jb_get_bits(jb, src, P.I32.to_u32(s))), P.I32.to_u32(s))
      decode_dc_first_block.if_22(M_bitreader.JBitReader.get_err(jb), meta, c, diff, coeffs, bi)
    case False{}:
      decode_dc_first_block.if_25(M_bitreader.JBitReader.get_err(jb), meta, c, diff, coeffs, bi)

def decode_dc_first_block.if_20(cond: Bool, +s: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +c: P.U64, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +diff = P.I32.from_u32(0)
      decode_dc_first_block.if_21(P.I32.is_gt(s, P.I32.from_u32(0)), diff, jb, src, s, meta, c, coeffs, bi)

def decode_dc_first_block.if_19(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +meta: List<&2, P.I32>, +c: P.U64, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +s = M_bitreader.huff_decode_br(jb, src, huff, hb)
      decode_dc_first_block.if_20((P.I32.is_lt(s, P.I32.from_u32(0)) || P.I32.is_gt(s, P.I32.from_u32(15))), s, jb, src, meta, c, coeffs, bi)

def decode_dc_first_block.if_18(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +huff: List<&2, P.I32>, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +dc_slot = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_DC())))))
      +hb = P.U64.mul(dc_slot, M_jmeta.H_STRIDE())
      decode_dc_first_block.if_19((Bool.not(table_slot_ok(dc_slot, huff, hb)) || P.I32.is_eq(P.List.get_i32(huff, P.U64.to_u32(hb)), P.I32.from_u32(0))), jb, src, huff, hb, meta, c, coeffs, bi)

def decode_dc_first_block(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  decode_dc_first_block.if_18(Bool.not(block_base_ok(bi, P.U64.from_u32(P.List.len_u32(P.I32, coeffs)))), meta, c, huff, jb, src, coeffs, bi)

def decode_dc_refine_block.if_31(cond: Bool, +al: U32, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      +p1 = P.I32.shl(P.I32.from_u32(1), P.U64.to_u32(P.U64.from_u32(al)))
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(P.U64.mul(bi, {P.U64{0, 64} : P.U64}))), P.I32.or(P.List.get_i32(coeffs, P.U64.to_u32(P.U64.mul(bi, {P.U64{0, 64} : P.U64}))), p1))
      {True{} : Bool}
    case False{}:
      {True{} : Bool}

def decode_dc_refine_block.if_30(cond: Bool, +bit: U32, +al: U32, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      decode_dc_refine_block.if_31(U32.is_ne(bit, {0 : U32}), al, coeffs, bi)

def decode_dc_refine_block.if_29(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +al: U32, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +bit = M_bitreader.jb_get_bits(jb, src, {1 : U32})
      decode_dc_refine_block.if_30(M_bitreader.JBitReader.get_err(jb), bit, al, coeffs, bi)

def decode_dc_refine_block.if_28(cond: Bool, +meta: List<&2, P.I32>, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +al = P.I32.to_u32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_AL())))
      decode_dc_refine_block.if_29(U32.is_gt(al, {13 : U32}), jb, src, al, coeffs, bi)

def decode_dc_refine_block(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  decode_dc_refine_block.if_28(Bool.not(block_base_ok(bi, P.U64.from_u32(P.List.len_u32(P.I32, coeffs)))), meta, jb, src, coeffs, bi)

def ac_first_loop.while_exit_33(+k: P.U64, +se: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +al: U32, +meta: List<&2, P.I32>) -> Bool:
  Bool.not(M_bitreader.JBitReader.get_err(jb))

@unsafe def ac_first_loop.if_37(cond: Bool, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +v: P.I32, +al: U32, +se: P.U64, +guard: P.U64, +_fuel_32: Nat, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(P.U64.add(base_c, M_zigzag.zigzag_at(k)))), clamp_i32_shift(v, al))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      ac_first_loop.while_32(_fuel_32, (P.U64.is_le(k, se) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, se, guard, jb, src, huff, hb, coeffs, base_c, al, meta)

def ac_first_loop.if_36(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +s: U32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +al: U32, +se: P.U64, +guard: P.U64, +_fuel_32: Nat, +huff: List<&2, P.I32>, +hb: P.U64, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +v = M_bitreader.jpeg_extend(P.I32.from_u32(M_bitreader.jb_get_bits(jb, src, s)), s)
      ac_first_loop.if_37(M_bitreader.JBitReader.get_err(jb), coeffs, base_c, k, v, al, se, guard, _fuel_32, jb, src, huff, hb, meta)

def ac_first_loop.if_40(cond: Bool, +meta: List<&2, P.I32>, +eob: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_EOBRUN())), P.I32.sub(eob, P.I32.from_u32(1)))
      {True{} : Bool}

def ac_first_loop.if_41(cond: Bool, +meta: List<&2, P.I32>, +eob: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_EOBRUN())), P.I32.sub(eob, P.I32.from_u32(1)))
      {True{} : Bool}

def ac_first_loop.if_39(cond: Bool, +eob: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +r: P.I32, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      +eob = P.I32.add(eob, P.I32.from_u32(M_bitreader.jb_get_bits(jb, src, P.I32.to_u32(r))))
      ac_first_loop.if_40(M_bitreader.JBitReader.get_err(jb), meta, eob)
    case False{}:
      ac_first_loop.if_41(M_bitreader.JBitReader.get_err(jb), meta, eob)

@unsafe def ac_first_loop.if_38(cond: Bool, +k: P.U64, +se: P.U64, +guard: P.U64, +_fuel_32: Nat, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +al: U32, +meta: List<&2, P.I32>, +r: P.I32) -> Bool:
  match cond:
    case True{}:
      +k = P.U64.add(k, {P.U64{0, 16} : P.U64})
      ac_first_loop.while_32(_fuel_32, (P.U64.is_le(k, se) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, se, guard, jb, src, huff, hb, coeffs, base_c, al, meta)
    case False{}:
      +eob = P.I32.shl(P.I32.from_u32(1), P.U64.to_u32(P.I64.to_u64(P.I64.from_i32(r))))
      ac_first_loop.if_39(P.I32.is_gt(r, P.I32.from_u32(0)), eob, jb, src, r, meta)

def ac_first_loop.if_35(cond: Bool, +k: P.U64, +r: P.I32, +se: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +s: U32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +al: U32, +guard: P.U64, +_fuel_32: Nat, +huff: List<&2, P.I32>, +hb: P.U64, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      +k = P.U64.add(k, P.I64.to_u64(P.I64.from_i32(r)))
      ac_first_loop.if_36((P.U64.is_gt(k, se) || P.U64.is_ge(k, {P.U64{0, 64} : P.U64})), jb, src, s, coeffs, base_c, k, al, se, guard, _fuel_32, huff, hb, meta)
    case False{}:
      ac_first_loop.if_38(P.I32.is_eq(r, P.I32.from_u32(15)), k, se, guard, _fuel_32, jb, src, huff, hb, coeffs, base_c, al, meta, r)

def ac_first_loop.if_34(cond: Bool, +rs: P.I32, +k: P.U64, +se: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +al: U32, +meta: List<&2, P.I32>, +guard: P.U64, +_fuel_32: Nat, +huff: List<&2, P.I32>, +hb: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +r = P.I32.sar(rs, {4 : U32})
      +s = P.I32.to_u32(P.I32.and(rs, P.I32.from_u32(15)))
      ac_first_loop.if_35(U32.is_ne(s, {0 : U32}), k, r, se, jb, src, s, coeffs, base_c, al, guard, _fuel_32, huff, hb, meta)

@unsafe def ac_first_loop.while_32(_fuel_32: Nat, _cond: Bool, +k: P.U64, +se: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +al: U32, +meta: List<&2, P.I32>) -> Bool:
  match _fuel_32 _cond:
    case 0n _:
      ac_first_loop.while_exit_33(k, se, guard, jb, src, huff, hb, coeffs, base_c, al, meta)
    case 1n+_ False{}:
      ac_first_loop.while_exit_33(k, se, guard, jb, src, huff, hb, coeffs, base_c, al, meta)
    case 1n+_fuel_32 True{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      +rs = M_bitreader.huff_decode_br(jb, src, huff, hb)
      ac_first_loop.if_34(P.I32.is_lt(rs, P.I32.from_u32(0)), rs, k, se, jb, src, coeffs, base_c, al, meta, guard, _fuel_32, huff, hb)

def ac_first_loop(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +ss: P.U64, +se: P.U64, +al: U32) -> Bool:
  +k = ss
  +guard = {P.U64{0, 0} : P.U64}
  ac_first_loop.while_32(U32.to_nat(65536), (P.U64.is_le(k, se) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, se, guard, jb, src, huff, hb, coeffs, base_c, al, meta)

def decode_ac_first_block.if_45(cond: Bool, +meta: List<&2, P.I32>, +eobrun: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +bi: P.U64, +ss: P.U64, +se: P.U64, +al: U32) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_EOBRUN())), P.I32.sub(eobrun, P.I32.from_u32(1)))
      {True{} : Bool}
    case False{}:
      ac_first_loop(jb, src, meta, huff, hb, coeffs, P.U64.mul(bi, {P.U64{0, 64} : P.U64}), ss, se, al)

def decode_ac_first_block.if_44(cond: Bool, +meta: List<&2, P.I32>, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +bi: P.U64, +ss: P.U64, +se: P.U64, +al: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +eobrun = P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_EOBRUN()))
      decode_ac_first_block.if_45(P.I32.is_gt(eobrun, P.I32.from_u32(0)), meta, eobrun, jb, src, huff, hb, coeffs, bi, ss, se, al)

def decode_ac_first_block.if_43(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +huff: List<&2, P.I32>, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +bi: P.U64, +ss: P.U64, +se: P.U64, +al: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ac_slot = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_AC())))))
      +hb = P.U64.mul(P.U64.add({P.U64{0, 4} : P.U64}, ac_slot), M_jmeta.H_STRIDE())
      decode_ac_first_block.if_44((Bool.not(table_slot_ok(ac_slot, huff, hb)) || P.I32.is_eq(P.List.get_i32(huff, P.U64.to_u32(hb)), P.I32.from_u32(0))), meta, jb, src, huff, hb, coeffs, bi, ss, se, al)

def decode_ac_first_block.if_42(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +huff: List<&2, P.I32>, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +al = P.I32.to_u32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_AL())))
      +ss = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SS()))))
      +se = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SE()))))
      decode_ac_first_block.if_43((((U32.is_gt(al, {13 : U32}) || P.U64.is_ge(ss, {P.U64{0, 64} : P.U64})) || P.U64.is_ge(se, {P.U64{0, 64} : P.U64})) || P.U64.is_gt(ss, se)), meta, c, huff, jb, src, coeffs, bi, ss, se, al)

def decode_ac_first_block(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  decode_ac_first_block.if_42(Bool.not(block_base_ok(bi, P.U64.from_u32(P.List.len_u32(P.I32, coeffs)))), meta, c, huff, jb, src, coeffs, bi)

def ac_refine_corr.if_48(cond: Bool, +coef: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(coef)
    case False{}:
      coef

def ac_refine_corr.if_50(cond: Bool, +coeffs: List<&2, P.I32>, +idx: P.U64, +coef: P.I32, +p1: P.I32, +m1: P.I32) -> Bool:
  match cond:
    case True{}:
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(idx)), P.I32.add(coef, p1))
      {True{} : Bool}
    case False{}:
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(idx)), P.I32.add(coef, m1))
      {True{} : Bool}

def ac_refine_corr.if_49(cond: Bool, +coef: P.I32, +coeffs: List<&2, P.I32>, +idx: P.U64, +p1: P.I32, +m1: P.I32) -> Bool:
  match cond:
    case True{}:
      ac_refine_corr.if_50(P.I32.is_ge(coef, P.I32.from_u32(0)), coeffs, idx, coef, p1, m1)
    case False{}:
      {True{} : Bool}

def ac_refine_corr.if_47(cond: Bool, +base_c: P.U64, +k: P.U64, +coeffs: List<&2, P.I32>, +p1: P.I32, +m1: P.I32) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +idx = P.U64.add(base_c, M_zigzag.zigzag_at(k))
      +coef = P.List.get_i32(coeffs, P.U64.to_u32(idx))
      +absv = ac_refine_corr.if_48(P.I32.is_lt(coef, P.I32.from_u32(0)), coef)
      ac_refine_corr.if_49(P.I32.is_eq(P.I32.and(absv, p1), P.I32.from_u32(0)), coef, coeffs, idx, p1, m1)

def ac_refine_corr.if_46(cond: Bool, +bit: U32, +base_c: P.U64, +k: P.U64, +coeffs: List<&2, P.I32>, +p1: P.I32, +m1: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      ac_refine_corr.if_47(U32.is_eq(bit, {0 : U32}), base_c, k, coeffs, p1, m1)

def ac_refine_corr(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +p1: P.I32, +m1: P.I32) -> Bool:
  +bit = M_bitreader.jb_get_bits(jb, src, {1 : U32})
  ac_refine_corr.if_46(M_bitreader.JBitReader.get_err(jb), bit, base_c, k, coeffs, p1, m1)

def ac_refine_advance.while_exit_52(+k: P.U64, +se: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32, +r: P.I32) -> AcAdv:
  {AcAdv{k, r, {True{} : Bool}} : AcAdv}

@unsafe def ac_refine_advance.if_54(cond: Bool, +k: P.U64, +r: P.I32, +se: P.U64, +_fuel_51: Nat, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32) -> AcAdv:
  match cond:
    case True{}:
      {AcAdv{k, r, {False{} : Bool}} : AcAdv}
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      ac_refine_advance.while_51(_fuel_51, P.U64.is_le(k, se), k, se, coeffs, base_c, jb, src, p1, m1, r)

@unsafe def ac_refine_advance.if_55(cond: Bool, +k: P.U64, +r: P.I32, +se: P.U64, +_fuel_51: Nat, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32) -> AcAdv:
  match cond:
    case True{}:
      {AcAdv{k, r, {True{} : Bool}} : AcAdv}
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      ac_refine_advance.while_51(_fuel_51, P.U64.is_le(k, se), k, se, coeffs, base_c, jb, src, p1, m1, r)

def ac_refine_advance.if_53(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +p1: P.I32, +m1: P.I32, +r: P.I32, +se: P.U64, +_fuel_51: Nat) -> AcAdv:
  match cond:
    case True{}:
      ac_refine_advance.if_54(Bool.not(ac_refine_corr(jb, src, coeffs, base_c, k, p1, m1)), k, r, se, _fuel_51, coeffs, base_c, jb, src, p1, m1)
    case False{}:
      +r = P.I32.sub(r, P.I32.from_u32(1))
      ac_refine_advance.if_55(P.I32.is_lt(r, P.I32.from_u32(0)), k, r, se, _fuel_51, coeffs, base_c, jb, src, p1, m1)

@unsafe def ac_refine_advance.while_51(_fuel_51: Nat, _cond: Bool, +k: P.U64, +se: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32, +r: P.I32) -> AcAdv:
  match _fuel_51 _cond:
    case 0n _:
      ac_refine_advance.while_exit_52(k, se, coeffs, base_c, jb, src, p1, m1, r)
    case 1n+_ False{}:
      ac_refine_advance.while_exit_52(k, se, coeffs, base_c, jb, src, p1, m1, r)
    case 1n+_fuel_51 True{}:
      +coef = P.List.get_i32(coeffs, P.U64.to_u32(P.U64.add(base_c, M_zigzag.zigzag_at(k))))
      ac_refine_advance.if_53(P.I32.is_ne(coef, P.I32.from_u32(0)), jb, src, coeffs, base_c, k, p1, m1, r, se, _fuel_51)

def ac_refine_advance(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +se: P.U64, +k_in: P.U64, +r_in: P.I32, +p1: P.I32, +m1: P.I32) -> AcAdv:
  +k = k_in
  +r = r_in
  ac_refine_advance.while_51(U32.to_nat(65536), P.U64.is_le(k, se), k, se, coeffs, base_c, jb, src, p1, m1, r)

def ac_refine_read_sym.if_60(cond: Bool, +p1: P.I32, +m1: P.I32) -> P.I32:
  match cond:
    case True{}:
      p1
    case False{}:
      m1

def ac_refine_read_sym.if_59(cond: Bool, +fail: AcSym, +bit: U32, +p1: P.I32, +m1: P.I32, +r: P.I32) -> AcSym:
  match cond:
    case True{}:
      fail
    case False{}:
      +nv = ac_refine_read_sym.if_60(U32.is_ne(bit, {0 : U32}), p1, m1)
      {AcSym{r, nv, {True{} : Bool}, P.I32.from_u32(0), {False{} : Bool}, {True{} : Bool}} : AcSym}

def ac_refine_read_sym.if_58(cond: Bool, +fail: AcSym, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32, +r: P.I32) -> AcSym:
  match cond:
    case True{}:
      fail
    case False{}:
      +bit = M_bitreader.jb_get_bits(jb, src, {1 : U32})
      ac_refine_read_sym.if_59(M_bitreader.JBitReader.get_err(jb), fail, bit, p1, m1, r)

def ac_refine_read_sym.if_63(cond: Bool, +fail: AcSym, +r: P.I32, +eob: P.I32) -> AcSym:
  match cond:
    case True{}:
      fail
    case False{}:
      {AcSym{r, P.I32.from_u32(0), {False{} : Bool}, eob, {True{} : Bool}, {True{} : Bool}} : AcSym}

def ac_refine_read_sym.if_64(cond: Bool, +fail: AcSym, +r: P.I32, +eob: P.I32) -> AcSym:
  match cond:
    case True{}:
      fail
    case False{}:
      {AcSym{r, P.I32.from_u32(0), {False{} : Bool}, eob, {True{} : Bool}, {True{} : Bool}} : AcSym}

def ac_refine_read_sym.if_62(cond: Bool, +eob: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +r: P.I32, +fail: AcSym) -> AcSym:
  match cond:
    case True{}:
      +eob = P.I32.add(eob, P.I32.from_u32(M_bitreader.jb_get_bits(jb, src, P.I32.to_u32(r))))
      ac_refine_read_sym.if_63(M_bitreader.JBitReader.get_err(jb), fail, r, eob)
    case False{}:
      ac_refine_read_sym.if_64(M_bitreader.JBitReader.get_err(jb), fail, r, eob)

def ac_refine_read_sym.if_61(cond: Bool, +r: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +fail: AcSym) -> AcSym:
  match cond:
    case True{}:
      +eob = P.I32.shl(P.I32.from_u32(1), P.U64.to_u32(P.I64.to_u64(P.I64.from_i32(r))))
      ac_refine_read_sym.if_62(P.I32.is_gt(r, P.I32.from_u32(0)), eob, jb, src, r, fail)
    case False{}:
      {AcSym{r, P.I32.from_u32(0), {False{} : Bool}, P.I32.from_u32(0), {False{} : Bool}, {True{} : Bool}} : AcSym}

def ac_refine_read_sym.if_57(cond: Bool, +s: P.I32, +fail: AcSym, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32, +r: P.I32) -> AcSym:
  match cond:
    case True{}:
      ac_refine_read_sym.if_58(P.I32.is_ne(s, P.I32.from_u32(1)), fail, jb, src, p1, m1, r)
    case False{}:
      ac_refine_read_sym.if_61(P.I32.is_ne(r, P.I32.from_u32(15)), r, jb, src, fail)

def ac_refine_read_sym.if_56(cond: Bool, +fail: AcSym, +rs: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32) -> AcSym:
  match cond:
    case True{}:
      fail
    case False{}:
      +r = P.I32.sar(rs, {4 : U32})
      +s = P.I32.and(rs, P.I32.from_u32(15))
      ac_refine_read_sym.if_57(P.I32.is_ne(s, P.I32.from_u32(0)), s, fail, jb, src, p1, m1, r)

def ac_refine_read_sym(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32) -> AcSym:
  +fail = {AcSym{P.I32.from_u32(0), P.I32.from_u32(0), {False{} : Bool}, P.I32.from_u32(0), {False{} : Bool}, {False{} : Bool}} : AcSym}
  +rs = M_bitreader.huff_decode_br(jb, src, huff, hb)
  ac_refine_read_sym.if_56(P.I32.is_lt(rs, P.I32.from_u32(0)), fail, rs, jb, src, p1, m1)

def ac_refine_run_new.while_exit_66(+k: P.U64, +se: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32, +eobrun: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64) -> AcRef:
  {AcRef{eobrun, k, Bool.not(M_bitreader.JBitReader.get_err(jb))} : AcRef}

def ac_refine_run_new.if_71(cond: Bool, +k: P.U64, +se: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32, +eobrun: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64) -> AcRef:
  match cond:
    case True{}:
      {AcRef{P.I32.from_u32(0), k, {False{} : Bool}} : AcRef}
    case False{}:
      ac_refine_run_new.while_exit_66(k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c)

@unsafe def ac_refine_run_new.if_72(cond: Bool, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +sy: AcSym, +se: P.U64, +guard: P.U64, +_fuel_65: Nat, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32, +eobrun: P.I32) -> AcRef:
  match cond:
    case True{}:
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(P.U64.add(base_c, M_zigzag.zigzag_at(k)))), AcSym.get_newval(sy))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      ac_refine_run_new.while_65(_fuel_65, (P.U64.is_le(k, se) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      ac_refine_run_new.while_65(_fuel_65, (P.U64.is_le(k, se) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c)

def ac_refine_run_new.if_70(cond: Bool, +sy: AcSym, +k: P.U64, +se: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32, +eobrun: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +_fuel_65: Nat) -> AcRef:
  match cond:
    case True{}:
      ac_refine_run_new.if_71(AcSym.get_has_new(sy), k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c)
    case False{}:
      ac_refine_run_new.if_72(AcSym.get_has_new(sy), coeffs, base_c, k, sy, se, guard, _fuel_65, jb, src, huff, hb, p1, m1, eobrun)

def ac_refine_run_new.if_69(cond: Bool, +k: P.U64, +adv: AcAdv, +se: P.U64, +sy: AcSym, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32, +eobrun: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +_fuel_65: Nat) -> AcRef:
  match cond:
    case True{}:
      {AcRef{P.I32.from_u32(0), k, {False{} : Bool}} : AcRef}
    case False{}:
      +k = AcAdv.get_k(adv)
      ac_refine_run_new.if_70(P.U64.is_gt(k, se), sy, k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c, _fuel_65)

def ac_refine_run_new.if_68(cond: Bool, +eobrun: P.I32, +sy: AcSym, +k: P.U64, +se: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +_fuel_65: Nat) -> AcRef:
  match cond:
    case True{}:
      +eobrun = AcSym.get_eobrun(sy)
      ac_refine_run_new.while_exit_66(k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c)
    case False{}:
      +adv = ac_refine_advance(jb, src, coeffs, base_c, se, k, AcSym.get_r(sy), p1, m1)
      ac_refine_run_new.if_69(Bool.not(AcAdv.get_ok(adv)), k, adv, se, sy, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c, _fuel_65)

def ac_refine_run_new.if_67(cond: Bool, +k: P.U64, +sy: AcSym, +eobrun: P.I32, +se: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64, +_fuel_65: Nat) -> AcRef:
  match cond:
    case True{}:
      {AcRef{P.I32.from_u32(0), k, {False{} : Bool}} : AcRef}
    case False{}:
      ac_refine_run_new.if_68(AcSym.get_is_eob(sy), eobrun, sy, k, se, guard, jb, src, huff, hb, p1, m1, coeffs, base_c, _fuel_65)

@unsafe def ac_refine_run_new.while_65(_fuel_65: Nat, _cond: Bool, +k: P.U64, +se: P.U64, +guard: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +p1: P.I32, +m1: P.I32, +eobrun: P.I32, +coeffs: List<&2, P.I32>, +base_c: P.U64) -> AcRef:
  match _fuel_65 _cond:
    case 0n _:
      ac_refine_run_new.while_exit_66(k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c)
    case 1n+_ False{}:
      ac_refine_run_new.while_exit_66(k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c)
    case 1n+_fuel_65 True{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      +sy = ac_refine_read_sym(jb, src, huff, hb, p1, m1)
      ac_refine_run_new.if_67(Bool.not(AcSym.get_ok(sy)), k, sy, eobrun, se, guard, jb, src, huff, hb, p1, m1, coeffs, base_c, _fuel_65)

def ac_refine_run_new(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +ss: P.U64, +se: P.U64, +p1: P.I32, +m1: P.I32) -> AcRef:
  +k = ss
  +eobrun = P.I32.from_u32(0)
  +guard = {P.U64{0, 0} : P.U64}
  ac_refine_run_new.while_65(U32.to_nat(65536), (P.U64.is_le(k, se) && P.U64.is_lt(guard, {P.U64{0, 96} : P.U64})), k, se, guard, jb, src, huff, hb, p1, m1, eobrun, coeffs, base_c)

def ac_refine_skip_eob.while_exit_74(+k: P.U64, +se: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32) -> Bool:
  Bool.not(M_bitreader.JBitReader.get_err(jb))

@unsafe def ac_refine_skip_eob.if_76(cond: Bool, +k: P.U64, +se: P.U64, +_fuel_73: Nat, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      ac_refine_skip_eob.while_73(_fuel_73, P.U64.is_le(k, se), k, se, coeffs, base_c, jb, src, p1, m1)

@unsafe def ac_refine_skip_eob.if_75(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +p1: P.I32, +m1: P.I32, +se: P.U64, +_fuel_73: Nat) -> Bool:
  match cond:
    case True{}:
      ac_refine_skip_eob.if_76(Bool.not(ac_refine_corr(jb, src, coeffs, base_c, k, p1, m1)), k, se, _fuel_73, coeffs, base_c, jb, src, p1, m1)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      ac_refine_skip_eob.while_73(_fuel_73, P.U64.is_le(k, se), k, se, coeffs, base_c, jb, src, p1, m1)

@unsafe def ac_refine_skip_eob.while_73(_fuel_73: Nat, _cond: Bool, +k: P.U64, +se: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +p1: P.I32, +m1: P.I32) -> Bool:
  match _fuel_73 _cond:
    case 0n _:
      ac_refine_skip_eob.while_exit_74(k, se, coeffs, base_c, jb, src, p1, m1)
    case 1n+_ False{}:
      ac_refine_skip_eob.while_exit_74(k, se, coeffs, base_c, jb, src, p1, m1)
    case 1n+_fuel_73 True{}:
      +coef = P.List.get_i32(coeffs, P.U64.to_u32(P.U64.add(base_c, M_zigzag.zigzag_at(k))))
      ac_refine_skip_eob.if_75(P.I32.is_ne(coef, P.I32.from_u32(0)), jb, src, coeffs, base_c, k, p1, m1, se, _fuel_73)

def ac_refine_skip_eob(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k_in: P.U64, +se: P.U64, +p1: P.I32, +m1: P.I32) -> Bool:
  +k = k_in
  ac_refine_skip_eob.while_73(U32.to_nat(65536), P.U64.is_le(k, se), k, se, coeffs, base_c, jb, src, p1, m1)

def decode_ac_refine_block.if_84(cond: Bool, +meta: List<&2, P.I32>, +eob: P.I32, +jb: M_bitreader.JBitReader) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_EOBRUN())), P.I32.sub(eob, P.I32.from_u32(1)))
      Bool.not(M_bitreader.JBitReader.get_err(jb))

def decode_ac_refine_block.if_83(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +se: P.U64, +p1: P.I32, +m1: P.I32, +meta: List<&2, P.I32>, +eob: P.I32) -> Bool:
  match cond:
    case True{}:
      decode_ac_refine_block.if_84(Bool.not(ac_refine_skip_eob(jb, src, coeffs, base_c, k, se, p1, m1)), meta, eob, jb)
    case False{}:
      Bool.not(M_bitreader.JBitReader.get_err(jb))

def decode_ac_refine_block.if_82(cond: Bool, +k: P.U64, +r: AcRef, +eob: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +se: P.U64, +p1: P.I32, +m1: P.I32, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = AcRef.get_k(r)
      +eob = AcRef.get_eobrun(r)
      decode_ac_refine_block.if_83(P.I32.is_gt(eob, P.I32.from_u32(0)), jb, src, coeffs, base_c, k, se, p1, m1, meta, eob)

def decode_ac_refine_block.if_86(cond: Bool, +meta: List<&2, P.I32>, +eob: P.I32, +jb: M_bitreader.JBitReader) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_EOBRUN())), P.I32.sub(eob, P.I32.from_u32(1)))
      Bool.not(M_bitreader.JBitReader.get_err(jb))

def decode_ac_refine_block.if_85(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +base_c: P.U64, +k: P.U64, +se: P.U64, +p1: P.I32, +m1: P.I32, +meta: List<&2, P.I32>, +eob: P.I32) -> Bool:
  match cond:
    case True{}:
      decode_ac_refine_block.if_86(Bool.not(ac_refine_skip_eob(jb, src, coeffs, base_c, k, se, p1, m1)), meta, eob, jb)
    case False{}:
      Bool.not(M_bitreader.JBitReader.get_err(jb))

def decode_ac_refine_block.if_81(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +base_c: P.U64, +ss: P.U64, +se: P.U64, +p1: P.I32, +m1: P.I32, +k: P.U64, +eob: P.I32, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      +r = ac_refine_run_new(jb, src, huff, hb, coeffs, base_c, ss, se, p1, m1)
      decode_ac_refine_block.if_82((Bool.not(AcRef.get_ok(r)) || M_bitreader.JBitReader.get_err(jb)), k, r, eob, jb, src, coeffs, base_c, se, p1, m1, meta)
    case False{}:
      decode_ac_refine_block.if_85(P.I32.is_gt(eob, P.I32.from_u32(0)), jb, src, coeffs, base_c, k, se, p1, m1, meta, eob)

def decode_ac_refine_block.if_80(cond: Bool, +bi: P.U64, +meta: List<&2, P.I32>, +ss: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +hb: P.U64, +coeffs: List<&2, P.I32>, +se: P.U64, +p1: P.I32, +m1: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +base_c = P.U64.mul(bi, {P.U64{0, 64} : P.U64})
      +eobrun = P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_EOBRUN()))
      +k = ss
      +eob = eobrun
      decode_ac_refine_block.if_81(P.I32.is_eq(eob, P.I32.from_u32(0)), jb, src, huff, hb, coeffs, base_c, ss, se, p1, m1, k, eob, meta)

def decode_ac_refine_block.if_79(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +huff: List<&2, P.I32>, +bi: P.U64, +ss: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +se: P.U64, +p1: P.I32, +m1: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ac_slot = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_AC())))))
      +hb = P.U64.mul(P.U64.add({P.U64{0, 4} : P.U64}, ac_slot), M_jmeta.H_STRIDE())
      decode_ac_refine_block.if_80((Bool.not(table_slot_ok(ac_slot, huff, hb)) || P.I32.is_eq(P.List.get_i32(huff, P.U64.to_u32(hb)), P.I32.from_u32(0))), bi, meta, ss, jb, src, huff, hb, coeffs, se, p1, m1)

def decode_ac_refine_block.if_78(cond: Bool, +al: U32, +meta: List<&2, P.I32>, +c: P.U64, +huff: List<&2, P.I32>, +bi: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +p1 = P.I32.shl(P.I32.from_u32(1), P.U64.to_u32(P.U64.from_u32(al)))
      +m1 = P.I32.neg(p1)
      +ss = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SS()))))
      +se = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SE()))))
      decode_ac_refine_block.if_79(((P.U64.is_ge(ss, {P.U64{0, 64} : P.U64}) || P.U64.is_ge(se, {P.U64{0, 64} : P.U64})) || P.U64.is_gt(ss, se)), meta, c, huff, bi, ss, jb, src, coeffs, se, p1, m1)

def decode_ac_refine_block.if_77(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +huff: List<&2, P.I32>, +bi: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +coeffs: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +al = P.I32.to_u32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_AL())))
      decode_ac_refine_block.if_78(U32.is_gt(al, {13 : U32}), al, meta, c, huff, bi, jb, src, coeffs)

def decode_ac_refine_block(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  decode_ac_refine_block.if_77(Bool.not(block_base_ok(bi, P.U64.from_u32(P.List.len_u32(P.I32, coeffs)))), meta, c, huff, bi, jb, src, coeffs)

def decode_block_dispatch.if_89(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      decode_dc_first_block(jb, src, meta, huff, coeffs, c, bi)
    case False{}:
      decode_dc_refine_block(jb, src, meta, coeffs, bi)

def decode_block_dispatch.if_90(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      decode_ac_first_block(jb, src, meta, huff, coeffs, c, bi)
    case False{}:
      decode_ac_refine_block(jb, src, meta, huff, coeffs, c, bi)

def decode_block_dispatch.if_88(cond: Bool, +ah: P.I32, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      decode_block_dispatch.if_89(P.I32.is_eq(ah, P.I32.from_u32(0)), jb, src, meta, huff, coeffs, c, bi)
    case False{}:
      decode_block_dispatch.if_90(P.I32.is_eq(ah, P.I32.from_u32(0)), jb, src, meta, huff, coeffs, c, bi)

def decode_block_dispatch.if_87(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  match cond:
    case True{}:
      decode_baseline_block(jb, src, meta, huff, coeffs, c, bi)
    case False{}:
      +ss = P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SS()))
      +ah = P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_AH()))
      decode_block_dispatch.if_88(P.I32.is_eq(ss, P.I32.from_u32(0)), ah, jb, src, meta, huff, coeffs, c, bi)

def decode_block_dispatch(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +bi: P.U64) -> Bool:
  decode_block_dispatch.if_87(P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_PROG())), P.I32.from_u32(0)), jb, src, meta, huff, coeffs, c, bi)

def scan_reset_predictions.while_exit_92(+i: P.U64, +ns: P.U64, +meta: List<&2, P.I32>) -> Unit:
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_EOBRUN())), P.I32.from_u32(0))
  Unit{}

@unsafe def scan_reset_predictions.if_93(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +i: P.U64, +ns: P.U64, +_fuel_91: Nat) -> Unit:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_PRED()))), P.I32.from_u32(0))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      scan_reset_predictions.while_91(_fuel_91, (P.U64.is_lt(i, ns) && P.U64.is_lt(i, {P.U64{0, 4} : P.U64})), i, ns, meta)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      scan_reset_predictions.while_91(_fuel_91, (P.U64.is_lt(i, ns) && P.U64.is_lt(i, {P.U64{0, 4} : P.U64})), i, ns, meta)

@unsafe def scan_reset_predictions.while_91(_fuel_91: Nat, _cond: Bool, +i: P.U64, +ns: P.U64, +meta: List<&2, P.I32>) -> Unit:
  match _fuel_91 _cond:
    case 0n _:
      scan_reset_predictions.while_exit_92(i, ns, meta)
    case 1n+_ False{}:
      scan_reset_predictions.while_exit_92(i, ns, meta)
    case 1n+_fuel_91 True{}:
      +c = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(M_jmeta.G_SCAN0(), i)))))
      scan_reset_predictions.if_93(P.U64.is_lt(c, {P.U64{0, 4} : P.U64}), meta, c, i, ns, _fuel_91)

def scan_reset_predictions(+meta: List<&2, P.I32>) -> Unit:
  +ns = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NS()))))
  +i = {P.U64{0, 0} : P.U64}
  scan_reset_predictions.while_91(U32.to_nat(65536), (P.U64.is_lt(i, ns) && P.U64.is_lt(i, {P.U64{0, 4} : P.U64})), i, ns, meta)

def scan_restart_if_needed.if_95(cond: Bool, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = scan_reset_predictions(meta)
      {True{} : Bool}

def scan_restart_if_needed.if_94(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      scan_restart_if_needed.if_95(Bool.not(M_bitreader.jb_expect_restart(jb, src)), meta)

def scan_restart_if_needed(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +uidx: P.U64) -> Bool:
  +ri = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_DRI()))))
  scan_restart_if_needed.if_94(((P.U64.is_eq(ri, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(uidx, {P.U64{0, 0} : P.U64})) || P.U64.is_ne(P.U64.mod(uidx, ri), {P.U64{0, 0} : P.U64})), jb, src, meta)

def scan_unit_interleaved.while_exit_97(+si: P.U64, +ns: P.U64, +meta: List<&2, P.I32>, +mx: P.U64, +my: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>) -> Bool:
  {True{} : Bool}

@unsafe def scan_unit_interleaved.while_exit_100(+vv: P.U64, +vs: P.U64, +hs: P.U64, +mx: P.U64, +my: P.U64, +boff: P.U64, +gbx: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +si: P.U64, +ns: P.U64, +_fuel_96: Nat) -> Bool:
  +si = P.U64.add(si, {P.U64{0, 1} : P.U64})
  scan_unit_interleaved.while_96(_fuel_96, (P.U64.is_lt(si, ns) && P.U64.is_lt(si, {P.U64{0, 4} : P.U64})), si, ns, meta, mx, my, jb, src, huff, coeffs)

@unsafe def scan_unit_interleaved.while_exit_102(+hh: P.U64, +hs: P.U64, +mx: P.U64, +my: P.U64, +vs: P.U64, +vv: P.U64, +boff: P.U64, +gbx: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +_fuel_99: Nat, +si: P.U64, +ns: P.U64, +_fuel_96: Nat) -> Bool:
  +vv = P.U64.add(vv, {P.U64{0, 1} : P.U64})
  scan_unit_interleaved.while_99(_fuel_99, P.U64.is_lt(vv, vs), vv, vs, hs, mx, my, boff, gbx, jb, src, meta, huff, coeffs, c, si, ns, _fuel_96)

@unsafe def scan_unit_interleaved.if_103(cond: Bool, +hh: P.U64, +hs: P.U64, +_fuel_101: Nat, +mx: P.U64, +my: P.U64, +vs: P.U64, +vv: P.U64, +boff: P.U64, +gbx: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +_fuel_99: Nat, +si: P.U64, +ns: P.U64, +_fuel_96: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +hh = P.U64.add(hh, {P.U64{0, 1} : P.U64})
      scan_unit_interleaved.while_101(_fuel_101, P.U64.is_lt(hh, hs), hh, hs, mx, my, vs, vv, boff, gbx, jb, src, meta, huff, coeffs, c, _fuel_99, si, ns, _fuel_96)

@unsafe def scan_unit_interleaved.while_101(_fuel_101: Nat, _cond: Bool, +hh: P.U64, +hs: P.U64, +mx: P.U64, +my: P.U64, +vs: P.U64, +vv: P.U64, +boff: P.U64, +gbx: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +_fuel_99: Nat, +si: P.U64, +ns: P.U64, +_fuel_96: Nat) -> Bool:
  match _fuel_101 _cond:
    case 0n _:
      scan_unit_interleaved.while_exit_102(hh, hs, mx, my, vs, vv, boff, gbx, jb, src, meta, huff, coeffs, c, _fuel_99, si, ns, _fuel_96)
    case 1n+_ False{}:
      scan_unit_interleaved.while_exit_102(hh, hs, mx, my, vs, vv, boff, gbx, jb, src, meta, huff, coeffs, c, _fuel_99, si, ns, _fuel_96)
    case 1n+_fuel_101 True{}:
      +bx = P.U64.add(P.U64.mul(mx, hs), hh)
      +by = P.U64.add(P.U64.mul(my, vs), vv)
      +bi = P.U64.add(P.U64.add(boff, P.U64.mul(by, gbx)), bx)
      scan_unit_interleaved.if_103(Bool.not(decode_block_dispatch(jb, src, meta, huff, coeffs, c, bi)), hh, hs, _fuel_101, mx, my, vs, vv, boff, gbx, jb, src, meta, huff, coeffs, c, _fuel_99, si, ns, _fuel_96)

@unsafe def scan_unit_interleaved.while_99(_fuel_99: Nat, _cond: Bool, +vv: P.U64, +vs: P.U64, +hs: P.U64, +mx: P.U64, +my: P.U64, +boff: P.U64, +gbx: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +c: P.U64, +si: P.U64, +ns: P.U64, +_fuel_96: Nat) -> Bool:
  match _fuel_99 _cond:
    case 0n _:
      scan_unit_interleaved.while_exit_100(vv, vs, hs, mx, my, boff, gbx, jb, src, meta, huff, coeffs, c, si, ns, _fuel_96)
    case 1n+_ False{}:
      scan_unit_interleaved.while_exit_100(vv, vs, hs, mx, my, boff, gbx, jb, src, meta, huff, coeffs, c, si, ns, _fuel_96)
    case 1n+_fuel_99 True{}:
      +hh = {P.U64{0, 0} : P.U64}
      scan_unit_interleaved.while_101(U32.to_nat(65536), P.U64.is_lt(hh, hs), hh, hs, mx, my, vs, vv, boff, gbx, jb, src, meta, huff, coeffs, c, _fuel_99, si, ns, _fuel_96)

@unsafe def scan_unit_interleaved.if_98(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +mx: P.U64, +my: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +si: P.U64, +ns: P.U64, +_fuel_96: Nat) -> Bool:
  match cond:
    case True{}:
      +hs = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_H())))))
      +vs = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_V())))))
      +gbx = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_GBX())))))
      +boff = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_BOFF())))))
      +vv = {P.U64{0, 0} : P.U64}
      scan_unit_interleaved.while_99(U32.to_nat(65536), P.U64.is_lt(vv, vs), vv, vs, hs, mx, my, boff, gbx, jb, src, meta, huff, coeffs, c, si, ns, _fuel_96)
    case False{}:
      +si = P.U64.add(si, {P.U64{0, 1} : P.U64})
      scan_unit_interleaved.while_96(_fuel_96, (P.U64.is_lt(si, ns) && P.U64.is_lt(si, {P.U64{0, 4} : P.U64})), si, ns, meta, mx, my, jb, src, huff, coeffs)

@unsafe def scan_unit_interleaved.while_96(_fuel_96: Nat, _cond: Bool, +si: P.U64, +ns: P.U64, +meta: List<&2, P.I32>, +mx: P.U64, +my: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>) -> Bool:
  match _fuel_96 _cond:
    case 0n _:
      scan_unit_interleaved.while_exit_97(si, ns, meta, mx, my, jb, src, huff, coeffs)
    case 1n+_ False{}:
      scan_unit_interleaved.while_exit_97(si, ns, meta, mx, my, jb, src, huff, coeffs)
    case 1n+_fuel_96 True{}:
      +c = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(M_jmeta.G_SCAN0(), si)))))
      scan_unit_interleaved.if_98(P.U64.is_lt(c, {P.U64{0, 4} : P.U64}), meta, c, mx, my, jb, src, huff, coeffs, si, ns, _fuel_96)

def scan_unit_interleaved(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +uidx: P.U64, +mcus_x: P.U64) -> Bool:
  +ns = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NS()))))
  +my = P.U64.div(uidx, mcus_x)
  +mx = P.U64.mod(uidx, mcus_x)
  +si = {P.U64{0, 0} : P.U64}
  scan_unit_interleaved.while_96(U32.to_nat(65536), (P.U64.is_lt(si, ns) && P.U64.is_lt(si, {P.U64{0, 4} : P.U64})), si, ns, meta, mx, my, jb, src, huff, coeffs)

def scan_unit_single.if_105(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +uidx: P.U64, +bw: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +gbx = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_GBX())))))
      +boff = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_BOFF())))))
      +bx = P.U64.mod(uidx, bw)
      +by = P.U64.div(uidx, bw)
      +bi = P.U64.add(P.U64.add(boff, P.U64.mul(by, gbx)), bx)
      decode_block_dispatch(jb, src, meta, huff, coeffs, c, bi)

def scan_unit_single.if_104(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +uidx: P.U64, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +bw = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_BW())))))
      scan_unit_single.if_105(P.U64.is_eq(bw, {P.U64{0, 0} : P.U64}), meta, c, uidx, bw, jb, src, huff, coeffs)

def scan_unit_single(+jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +uidx: P.U64) -> Bool:
  +c = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SCAN0()))))
  scan_unit_single.if_104(P.U64.is_ge(c, {P.U64{0, 4} : P.U64}), meta, c, uidx, jb, src, huff, coeffs)

def scan_geom.if_108(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +mcus_x: P.U64) -> ScanGeom:
  match cond:
    case True{}:
      {ScanGeom{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : ScanGeom}
    case False{}:
      +units = P.U64.mul(P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_BW()))))), P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_BH()))))))
      {ScanGeom{mcus_x, units, {True{} : Bool}} : ScanGeom}

def scan_geom.if_107(cond: Bool, +mcus_x: P.U64, +mcus_y: P.U64, +meta: List<&2, P.I32>) -> ScanGeom:
  match cond:
    case True{}:
      {ScanGeom{mcus_x, P.U64.mul(mcus_x, mcus_y), {True{} : Bool}} : ScanGeom}
    case False{}:
      +c = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SCAN0()))))
      scan_geom.if_108(P.U64.is_ge(c, {P.U64{0, 4} : P.U64}), meta, c, mcus_x)

def scan_geom.if_106(cond: Bool, +meta: List<&2, P.I32>, +hmax: P.U64, +vmax: P.U64, +ns: P.U64) -> ScanGeom:
  match cond:
    case True{}:
      {ScanGeom{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : ScanGeom}
    case False{}:
      +w = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_W()))))
      +h = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_H()))))
      +mcus_x = P.U64.div(P.U64.sub(P.U64.add(w, P.U64.mul({P.U64{0, 8} : P.U64}, hmax)), {P.U64{0, 1} : P.U64}), P.U64.mul({P.U64{0, 8} : P.U64}, hmax))
      +mcus_y = P.U64.div(P.U64.sub(P.U64.add(h, P.U64.mul({P.U64{0, 8} : P.U64}, vmax)), {P.U64{0, 1} : P.U64}), P.U64.mul({P.U64{0, 8} : P.U64}, vmax))
      scan_geom.if_107(P.U64.is_gt(ns, {P.U64{0, 1} : P.U64}), mcus_x, mcus_y, meta)

def scan_geom(+meta: List<&2, P.I32>) -> ScanGeom:
  +ns = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NS()))))
  +hmax = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_HMAX()))))
  +vmax = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_VMAX()))))
  scan_geom.if_106((((P.U64.is_eq(hmax, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(vmax, {P.U64{0, 0} : P.U64})) || P.U64.is_lt(ns, {P.U64{0, 1} : P.U64})) || P.U64.is_gt(ns, {P.U64{0, 4} : P.U64})), meta, hmax, vmax, ns)

def decode_scan_cur.if_113(cond: Bool, +jb: M_bitreader.JBitReader, +mk: U32) -> JScanNext:
  match cond:
    case True{}:
      scan_fail(M_bitreader.JBitReader.get_pos(jb))
    case False{}:
      {JScanNext{P.U64.from_u32(U32.get_pos(mk)), P.I32.from_u32(U32.get_code(mk)), {True{} : Bool}} : JScanNext}

def decode_scan_cur.if_112(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>) -> JScanNext:
  match cond:
    case True{}:
      scan_fail(M_bitreader.JBitReader.get_pos(jb))
    case False{}:
      _ = crate.bitreader({0 : U32})
      +mk = crate.bitreader(src, M_bitreader.JBitReader.get_pos(jb))
      decode_scan_cur.if_113(U32.not(U32.get_ok(mk)), jb, mk)

def decode_scan_cur.while_exit_111(+uidx: P.U64, +geom: ScanGeom, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +ns: P.U64, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>) -> JScanNext:
  decode_scan_cur.if_112(M_bitreader.JBitReader.get_err(jb), jb, src)

def decode_scan_cur.if_115(cond: Bool, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +uidx: P.U64, +geom: ScanGeom) -> Bool:
  match cond:
    case True{}:
      scan_unit_interleaved({M_bitreader.JBitReader{{P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}} : M_bitreader.JBitReader}, src, meta, huff, coeffs, uidx, ScanGeom.get_mcus_x(geom))
    case False{}:
      scan_unit_single({M_bitreader.JBitReader{{P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}} : M_bitreader.JBitReader}, src, meta, huff, coeffs, uidx)

@unsafe def decode_scan_cur.if_116(cond: Bool, +jb: M_bitreader.JBitReader, +uidx: P.U64, +geom: ScanGeom, +_fuel_110: Nat, +src: List<&2, U32>, +meta: List<&2, P.I32>, +ns: P.U64, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>) -> JScanNext:
  match cond:
    case True{}:
      scan_fail(M_bitreader.JBitReader.get_pos(jb))
    case False{}:
      +uidx = P.U64.add(uidx, {P.U64{0, 1} : P.U64})
      decode_scan_cur.while_110(_fuel_110, (P.U64.is_lt(uidx, ScanGeom.get_units(geom)) && Bool.not(M_bitreader.JBitReader.get_err(jb))), uidx, geom, jb, src, meta, ns, huff, coeffs)

def decode_scan_cur.if_114(cond: Bool, +jb: M_bitreader.JBitReader, +ns: P.U64, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +uidx: P.U64, +geom: ScanGeom, +_fuel_110: Nat) -> JScanNext:
  match cond:
    case True{}:
      scan_fail(M_bitreader.JBitReader.get_pos(jb))
    case False{}:
      +good = decode_scan_cur.if_115(P.U64.is_gt(ns, {P.U64{0, 1} : P.U64}), jb, src, meta, huff, coeffs, uidx, geom)
      decode_scan_cur.if_116(Bool.not(good), jb, uidx, geom, _fuel_110, src, meta, ns, huff, coeffs)

@unsafe def decode_scan_cur.while_110(_fuel_110: Nat, _cond: Bool, +uidx: P.U64, +geom: ScanGeom, +jb: M_bitreader.JBitReader, +src: List<&2, U32>, +meta: List<&2, P.I32>, +ns: P.U64, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>) -> JScanNext:
  match _fuel_110 _cond:
    case 0n _:
      decode_scan_cur.while_exit_111(uidx, geom, jb, src, meta, ns, huff, coeffs)
    case 1n+_ False{}:
      decode_scan_cur.while_exit_111(uidx, geom, jb, src, meta, ns, huff, coeffs)
    case 1n+_fuel_110 True{}:
      decode_scan_cur.if_114(Bool.not(scan_restart_if_needed({M_bitreader.JBitReader{{P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}} : M_bitreader.JBitReader}, src, meta, uidx)), jb, ns, src, meta, huff, coeffs, uidx, geom, _fuel_110)

def decode_scan_cur.if_109(cond: Bool, +start_pos: P.U64, +meta: List<&2, P.I32>, +geom: ScanGeom, +src: List<&2, U32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>) -> JScanNext:
  match cond:
    case True{}:
      scan_fail(start_pos)
    case False{}:
      +ns = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NS()))))
      _ = scan_reset_predictions(meta)
      +jb = M_bitreader.jb_new(start_pos)
      +uidx = {P.U64{0, 0} : P.U64}
      decode_scan_cur.while_110(U32.to_nat(65536), (P.U64.is_lt(uidx, ScanGeom.get_units(geom)) && Bool.not(M_bitreader.JBitReader.get_err(jb))), uidx, geom, jb, src, meta, ns, huff, coeffs)

def decode_scan_cur(+src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +start_pos: P.U64) -> JScanNext:
  +geom = scan_geom(meta)
  decode_scan_cur.if_109(Bool.not(ScanGeom.get_ok(geom)), start_pos, meta, geom, src, huff, coeffs)
