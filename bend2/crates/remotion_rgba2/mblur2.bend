import Base
import ../../rt/prim.bend as P
import ./premul2.bend as M_premul2
import ./util2.bend as M_util2

def srgb_to_linear_q16.if_4(cond: Bool, +r: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 65536} : P.U64}
    case False{}:
      r

def srgb_to_linear_q16.while_exit_3(+it: U32, +y: P.U64, +base2: P.U64) -> P.U64:
  +r = P.U64.div(P.U64.add(P.U64.mul(base2, y), {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})
  srgb_to_linear_q16.if_4(P.U64.is_gt(r, {P.U64{0, 65536} : P.U64}), r)

@unsafe def srgb_to_linear_q16.if_5(cond: Bool, +it: U32, +_fuel_2: Nat, +y: P.U64, +base2: P.U64, +y4: P.U64) -> P.U64:
  match cond:
    case True{}:
      +it = {14 : U32}
      srgb_to_linear_q16.while_2(_fuel_2, U32.is_lt(it, {14 : U32}), it, y, base2)
    case False{}:
      +q = P.U64.div(P.U64.mul(base2, {P.U64{0, 65536} : P.U64}), y4)
      +y = P.U64.div(P.U64.add(P.U64.add(P.U64.mul({P.U64{0, 4} : P.U64}, y), q), {P.U64{0, 2} : P.U64}), {P.U64{0, 5} : P.U64})
      +it = (it + {1 : U32} : U32)
      srgb_to_linear_q16.while_2(_fuel_2, U32.is_lt(it, {14 : U32}), it, y, base2)

@unsafe def srgb_to_linear_q16.while_2(_fuel_2: Nat, _cond: Bool, +it: U32, +y: P.U64, +base2: P.U64) -> P.U64:
  match _fuel_2 _cond:
    case 0n _:
      srgb_to_linear_q16.while_exit_3(it, y, base2)
    case 1n+_ False{}:
      srgb_to_linear_q16.while_exit_3(it, y, base2)
    case 1n+_fuel_2 True{}:
      +y2 = P.U64.div(P.U64.add(P.U64.mul(y, y), {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})
      +y4 = P.U64.div(P.U64.add(P.U64.mul(y2, y2), {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})
      srgb_to_linear_q16.if_5(P.U64.is_eq(y4, {P.U64{0, 0} : P.U64}), it, _fuel_2, y, base2, y4)

def srgb_to_linear_q16.if_1(cond: Bool, +ci: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.div(P.U64.add(P.U64.mul(ci, {P.U64{0, 6553600} : P.U64}), {P.U64{0, 164730} : P.U64}), {P.U64{0, 329460} : P.U64})
    case False{}:
      +xq = P.U64.div(P.U64.add(P.U64.mul(ci, {P.U64{0, 65536} : P.U64}), {P.U64{0, 127} : P.U64}), {P.U64{0, 255} : P.U64})
      +base = P.U64.div(P.U64.add(P.U64.mul(P.U64.add(xq, {P.U64{0, 3604} : P.U64}), {P.U64{0, 65536} : P.U64}), {P.U64{0, 34570} : P.U64}), {P.U64{0, 69140} : P.U64})
      +base2 = P.U64.div(P.U64.add(P.U64.mul(base, base), {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})
      +y = {P.U64{0, 65536} : P.U64}
      +it = {0 : U32}
      srgb_to_linear_q16.while_2(U32.to_nat(65536), U32.is_lt(it, {14 : U32}), it, y, base2)

def srgb_to_linear_q16(+c: U32) -> P.U64:
  +ci = P.U64.from_u32(c)
  srgb_to_linear_q16.if_1(P.U64.is_le(ci, {P.U64{0, 10} : P.U64}), ci)

def srgb_lut_build.while_exit_8(+i: P.U64, +lut: List<&2, U32>) -> Bool:
  {True{} : Bool}

def srgb_lut_build.while_7(_fuel_7: Nat, _cond: Bool, +i: P.U64, +lut: List<&2, U32>) -> Bool:
  match _fuel_7 _cond:
    case 0n _:
      srgb_lut_build.while_exit_8(i, lut)
    case 1n+_ False{}:
      srgb_lut_build.while_exit_8(i, lut)
    case 1n+_fuel_7 True{}:
      +lut = P.List.set_at(U32, lut, U32.to_nat(P.U64.to_u32(i)), P.U64.to_u32(srgb_to_linear_q16(P.U64.to_u32(i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      srgb_lut_build.while_7(_fuel_7, P.U64.is_lt(i, {P.U64{0, 256} : P.U64}), i, lut)

def srgb_lut_build.if_6(cond: Bool, +lut: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      srgb_lut_build.while_7(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 256} : P.U64}), i, lut)

def srgb_lut_build(+lut: List<&2, U32>) -> Bool:
  srgb_lut_build.if_6(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, lut)), {P.U64{0, 256} : P.U64}), lut)

def linear_q16_to_srgb.if_13(cond: Bool, +lo: P.U64, +hi: P.U64) -> U32:
  match cond:
    case True{}:
      P.U64.to_u32(lo)
    case False{}:
      P.U64.to_u32(hi)

def linear_q16_to_srgb.while_exit_12(+lo: P.U64, +hi: P.U64, +x_q16: P.U64) -> U32:
  +vlo = srgb_to_linear_q16(P.U64.to_u32(lo))
  +vhi = srgb_to_linear_q16(P.U64.to_u32(hi))
  linear_q16_to_srgb.if_13(P.U64.is_le(P.U64.sub(x_q16, vlo), P.U64.sub(vhi, x_q16)), lo, hi)

@unsafe def linear_q16_to_srgb.if_14(cond: Bool, +lo: P.U64, +mid: P.U64, +hi: P.U64, +_fuel_11: Nat, +x_q16: P.U64) -> U32:
  match cond:
    case True{}:
      +lo = mid
      linear_q16_to_srgb.while_11(_fuel_11, P.U64.is_lt(P.U64.add(lo, {P.U64{0, 1} : P.U64}), hi), lo, hi, x_q16)
    case False{}:
      +hi = mid
      linear_q16_to_srgb.while_11(_fuel_11, P.U64.is_lt(P.U64.add(lo, {P.U64{0, 1} : P.U64}), hi), lo, hi, x_q16)

@unsafe def linear_q16_to_srgb.while_11(_fuel_11: Nat, _cond: Bool, +lo: P.U64, +hi: P.U64, +x_q16: P.U64) -> U32:
  match _fuel_11 _cond:
    case 0n _:
      linear_q16_to_srgb.while_exit_12(lo, hi, x_q16)
    case 1n+_ False{}:
      linear_q16_to_srgb.while_exit_12(lo, hi, x_q16)
    case 1n+_fuel_11 True{}:
      +mid = P.U64.div(P.U64.add(lo, hi), {P.U64{0, 2} : P.U64})
      linear_q16_to_srgb.if_14(P.U64.is_le(srgb_to_linear_q16(P.U64.to_u32(mid)), x_q16), lo, mid, hi, _fuel_11, x_q16)

def linear_q16_to_srgb.if_10(cond: Bool, +x_q16: P.U64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      +lo = {P.U64{0, 0} : P.U64}
      +hi = {P.U64{0, 255} : P.U64}
      linear_q16_to_srgb.while_11(U32.to_nat(65536), P.U64.is_lt(P.U64.add(lo, {P.U64{0, 1} : P.U64}), hi), lo, hi, x_q16)

def linear_q16_to_srgb.if_9(cond: Bool, +x_q16: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      linear_q16_to_srgb.if_10(P.U64.is_ge(x_q16, {P.U64{0, 65536} : P.U64}), x_q16)

def linear_q16_to_srgb(+x_q16: P.U64) -> U32:
  linear_q16_to_srgb.if_9(P.U64.is_eq(x_q16, {P.U64{0, 0} : P.U64}), x_q16)

def mblur_sample_accum.while_exit_17(+p: P.U64, +npx: P.U64, +src_rgba: List<&2, U32>, +w: P.U64, +acc: List<&2, P.U64>) -> Bool:
  {True{} : Bool}

@unsafe def mblur_sample_accum.while_exit_20(+ch: P.U64, +st: List<&2, U32>, +aq: P.U64, +acc: List<&2, P.U64>, +idx: P.U64, +w: P.U64, +p: P.U64, +npx: P.U64, +_fuel_16: Nat, +src_rgba: List<&2, U32>) -> Bool:
  +acc = P.List.set_at(P.U64, acc, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), P.U64.add(P.List.get_u64(acc, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), P.U64.mul(aq, w)))
  +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
  mblur_sample_accum.while_16(_fuel_16, P.U64.is_lt(p, npx), p, npx, src_rgba, w, acc)

def mblur_sample_accum.while_19(_fuel_19: Nat, _cond: Bool, +ch: P.U64, +st: List<&2, U32>, +aq: P.U64, +acc: List<&2, P.U64>, +idx: P.U64, +w: P.U64, +p: P.U64, +npx: P.U64, +_fuel_16: Nat, +src_rgba: List<&2, U32>) -> Bool:
  match _fuel_19 _cond:
    case 0n _:
      mblur_sample_accum.while_exit_20(ch, st, aq, acc, idx, w, p, npx, _fuel_16, src_rgba)
    case 1n+_ False{}:
      mblur_sample_accum.while_exit_20(ch, st, aq, acc, idx, w, p, npx, _fuel_16, src_rgba)
    case 1n+_fuel_19 True{}:
      +lin = srgb_to_linear_q16(P.List.get_u32(st, P.U64.to_u32(ch)))
      +prem = P.U64.div(P.U64.mul(lin, aq), {P.U64{0, 65536} : P.U64})
      +acc = P.List.set_at(P.U64, acc, U32.to_nat(P.U64.to_u32(P.U64.add(idx, ch))), P.U64.add(P.List.get_u64(acc, P.U64.to_u32(P.U64.add(idx, ch))), P.U64.mul(prem, w)))
      +ch = P.U64.add(ch, {P.U64{0, 1} : P.U64})
      mblur_sample_accum.while_19(_fuel_19, P.U64.is_lt(ch, {P.U64{0, 3} : P.U64}), ch, st, aq, acc, idx, w, p, npx, _fuel_16, src_rgba)

@unsafe def mblur_sample_accum.if_18(cond: Bool, +a: P.U64, +st: List<&2, U32>, +acc: List<&2, P.U64>, +idx: P.U64, +w: P.U64, +p: P.U64, +npx: P.U64, +_fuel_16: Nat, +src_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +aq = P.U64.div(P.U64.add(P.U64.mul(a, {P.U64{0, 65536} : P.U64}), {P.U64{0, 127} : P.U64}), {P.U64{0, 255} : P.U64})
      +ch = {P.U64{0, 0} : P.U64}
      mblur_sample_accum.while_19(U32.to_nat(65536), P.U64.is_lt(ch, {P.U64{0, 3} : P.U64}), ch, st, aq, acc, idx, w, p, npx, _fuel_16, src_rgba)
    case False{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      mblur_sample_accum.while_16(_fuel_16, P.U64.is_lt(p, npx), p, npx, src_rgba, w, acc)

@unsafe def mblur_sample_accum.while_16(_fuel_16: Nat, _cond: Bool, +p: P.U64, +npx: P.U64, +src_rgba: List<&2, U32>, +w: P.U64, +acc: List<&2, P.U64>) -> Bool:
  match _fuel_16 _cond:
    case 0n _:
      mblur_sample_accum.while_exit_17(p, npx, src_rgba, w, acc)
    case 1n+_ False{}:
      mblur_sample_accum.while_exit_17(p, npx, src_rgba, w, acc)
    case 1n+_fuel_16 True{}:
      +idx = P.U64.mul(p, {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src_rgba, P.U64.to_u32(idx)), P.List.get_u32(src_rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src_rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src_rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +st = M_premul2.px_to_straight(sp)
      +a = P.U64.from_u32(P.List.get_u32(st, {3 : U32}))
      mblur_sample_accum.if_18((P.U64.is_gt(a, {P.U64{0, 0} : P.U64}) && P.U64.is_gt(w, {P.U64{0, 0} : P.U64})), a, st, acc, idx, w, p, npx, _fuel_16, src_rgba)

def mblur_sample_accum.if_15(cond: Bool, +src_rgba: List<&2, U32>, +shutter_weight_q16: P.I64, +acc: List<&2, P.U64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +npx = P.U64.div(P.U64.from_u32(P.List.len_u32(U32, src_rgba)), {P.U64{0, 4} : P.U64})
      +w = P.I64.to_u64(M_util2.clamp_q16(shutter_weight_q16))
      +p = {P.U64{0, 0} : P.U64}
      mblur_sample_accum.while_16(U32.to_nat(65536), P.U64.is_lt(p, npx), p, npx, src_rgba, w, acc)

def mblur_sample_accum(+acc: List<&2, P.U64>, +src_rgba: List<&2, U32>, +shutter_weight_q16: P.I64) -> Bool:
  mblur_sample_accum.if_15(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, acc)), P.U64.from_u32(P.List.len_u32(U32, src_rgba))), src_rgba, shutter_weight_q16, acc)

def zero_px.if_21(cond: Bool, +out_rgba: List<&2, U32>, +idx: P.U64) -> Unit:
  match cond:
    case True{}:
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(idx)), {0 : U32})
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), {0 : U32})
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), {0 : U32})
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), {0 : U32})
      Unit{}
    case False{}:
      Unit{}

def zero_px(+out_rgba: List<&2, U32>, +idx: P.U64) -> Unit:
  zero_px.if_21(P.U64.is_lt(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba))), out_rgba, idx)

def resolve_one.while_exit_26(+ch: P.U64, +acc: List<&2, P.U64>, +idx: P.U64, +total_weight_q16: P.U64, +avg_a: P.U64, +oa: U32, +out_rgba: List<&2, U32>) -> Unit:
  +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), oa)
  Unit{}

def resolve_one.if_27(cond: Bool, +lim: P.I64, +oc: P.I64) -> P.I64:
  match cond:
    case True{}:
      lim
    case False{}:
      oc

def resolve_one.while_25(_fuel_25: Nat, _cond: Bool, +ch: P.U64, +acc: List<&2, P.U64>, +idx: P.U64, +total_weight_q16: P.U64, +avg_a: P.U64, +oa: U32, +out_rgba: List<&2, U32>) -> Unit:
  match _fuel_25 _cond:
    case 0n _:
      resolve_one.while_exit_26(ch, acc, idx, total_weight_q16, avg_a, oa, out_rgba)
    case 1n+_ False{}:
      resolve_one.while_exit_26(ch, acc, idx, total_weight_q16, avg_a, oa, out_rgba)
    case 1n+_fuel_25 True{}:
      +avg_lp = P.U64.div(P.List.get_u64(acc, P.U64.to_u32(P.U64.add(idx, ch))), total_weight_q16)
      +straight_lin = P.U64.div(P.U64.mul(avg_lp, {P.U64{0, 65536} : P.U64}), avg_a)
      +s = P.I64.from_u32(linear_q16_to_srgb(straight_lin))
      +oc = P.I64.div(P.I64.add(P.I64.mul(s, P.I64.from_u32(oa)), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
      +lim = P.I64.from_u32(oa)
      +cv = resolve_one.if_27(P.I64.is_gt(oc, lim), lim, oc)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(idx, ch))), M_util2.clamp_u8_i64(cv))
      +ch = P.U64.add(ch, {P.U64{0, 1} : P.U64})
      resolve_one.while_25(_fuel_25, P.U64.is_lt(ch, {P.U64{0, 3} : P.U64}), ch, acc, idx, total_weight_q16, avg_a, oa, out_rgba)

def resolve_one.if_24(cond: Bool, +out_rgba: List<&2, U32>, +idx: P.U64, +avg_a: P.U64, +acc: List<&2, P.U64>, +total_weight_q16: P.U64) -> Unit:
  match cond:
    case True{}:
      _ = zero_px(out_rgba, idx)
      Unit{}
    case False{}:
      +oa = M_util2.clamp_u8_i64(P.I64.from_u64(P.U64.div(P.U64.add(P.U64.mul(avg_a, {P.U64{0, 255} : P.U64}), {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +ch = {P.U64{0, 0} : P.U64}
      resolve_one.while_25(U32.to_nat(65536), P.U64.is_lt(ch, {P.U64{0, 3} : P.U64}), ch, acc, idx, total_weight_q16, avg_a, oa, out_rgba)

def resolve_one.if_23(cond: Bool, +out_rgba: List<&2, U32>, +idx: P.U64, +aacc: P.U64, +total_weight_q16: P.U64, +acc: List<&2, P.U64>) -> Unit:
  match cond:
    case True{}:
      _ = zero_px(out_rgba, idx)
      Unit{}
    case False{}:
      +avg_a = P.U64.div(aacc, total_weight_q16)
      resolve_one.if_24(P.U64.is_eq(avg_a, {P.U64{0, 0} : P.U64}), out_rgba, idx, avg_a, acc, total_weight_q16)

def resolve_one.if_22(cond: Bool, +acc: List<&2, P.U64>, +idx: P.U64, +total_weight_q16: P.U64, +out_rgba: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +aacc = P.List.get_u64(acc, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))
      resolve_one.if_23((P.U64.is_eq(aacc, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(total_weight_q16, {P.U64{0, 0} : P.U64})), out_rgba, idx, aacc, total_weight_q16, acc)

def resolve_one(+acc: List<&2, P.U64>, +idx: P.U64, +total_weight_q16: P.U64, +out_rgba: List<&2, U32>) -> Unit:
  resolve_one.if_22((P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(P.U64, acc))) || P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba)))), acc, idx, total_weight_q16, out_rgba)

def mblur_resolve.while_exit_30(+p: P.U64, +npx: P.U64, +acc: List<&2, P.U64>, +total_weight_q16: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  {True{} : Bool}

def mblur_resolve.while_29(_fuel_29: Nat, _cond: Bool, +p: P.U64, +npx: P.U64, +acc: List<&2, P.U64>, +total_weight_q16: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  match _fuel_29 _cond:
    case 0n _:
      mblur_resolve.while_exit_30(p, npx, acc, total_weight_q16, out_rgba)
    case 1n+_ False{}:
      mblur_resolve.while_exit_30(p, npx, acc, total_weight_q16, out_rgba)
    case 1n+_fuel_29 True{}:
      _ = resolve_one(acc, P.U64.mul(p, {P.U64{0, 4} : P.U64}), total_weight_q16, out_rgba)
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      mblur_resolve.while_29(_fuel_29, P.U64.is_lt(p, npx), p, npx, acc, total_weight_q16, out_rgba)

def mblur_resolve.if_28(cond: Bool, +out_rgba: List<&2, U32>, +acc: List<&2, P.U64>, +total_weight_q16: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +npx = P.U64.div(P.U64.from_u32(P.List.len_u32(U32, out_rgba)), {P.U64{0, 4} : P.U64})
      +p = {P.U64{0, 0} : P.U64}
      mblur_resolve.while_29(U32.to_nat(65536), P.U64.is_lt(p, npx), p, npx, acc, total_weight_q16, out_rgba)

def mblur_resolve(+acc: List<&2, P.U64>, +total_weight_q16: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  mblur_resolve.if_28(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, acc)), P.U64.from_u32(P.List.len_u32(U32, out_rgba))), out_rgba, acc, total_weight_q16)

def trail_composite_layer.while_exit_32(+p: P.U64, +npx: P.U64, +base: P.U64, +out: List<&2, U32>, +layers: List<&2, U32>, +opacity_q16: P.I64) -> Unit:
  Unit{}

@unsafe def trail_composite_layer.if_33(cond: Bool, +layers: List<&2, U32>, +si: P.U64, +out: List<&2, U32>, +idx: P.U64, +opacity_q16: P.I64, +p: P.U64, +npx: P.U64, +_fuel_31: Nat, +base: P.U64) -> Unit:
  match cond:
    case True{}:
      +sp = {M_premul2.Px{P.List.get_u32(layers, P.U64.to_u32(si)), P.List.get_u32(layers, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(layers, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(layers, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +dp = {M_premul2.Px{P.List.get_u32(out, P.U64.to_u32(idx)), P.List.get_u32(out, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(out, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(out, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +scaled = M_premul2.px_scale_alpha(sp, opacity_q16)
      +o = M_premul2.source_over(dp, scaled, {0 : U32})
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(o))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      trail_composite_layer.while_31(_fuel_31, P.U64.is_lt(p, npx), p, npx, base, out, layers, opacity_q16)
    case False{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      trail_composite_layer.while_31(_fuel_31, P.U64.is_lt(p, npx), p, npx, base, out, layers, opacity_q16)

@unsafe def trail_composite_layer.while_31(_fuel_31: Nat, _cond: Bool, +p: P.U64, +npx: P.U64, +base: P.U64, +out: List<&2, U32>, +layers: List<&2, U32>, +opacity_q16: P.I64) -> Unit:
  match _fuel_31 _cond:
    case 0n _:
      trail_composite_layer.while_exit_32(p, npx, base, out, layers, opacity_q16)
    case 1n+_ False{}:
      trail_composite_layer.while_exit_32(p, npx, base, out, layers, opacity_q16)
    case 1n+_fuel_31 True{}:
      +idx = P.U64.mul(p, {P.U64{0, 4} : P.U64})
      +si = P.U64.add(base, idx)
      trail_composite_layer.if_33((P.U64.is_lt(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out))) && P.U64.is_lt(P.U64.add(si, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, layers)))), layers, si, out, idx, opacity_q16, p, npx, _fuel_31, base)

def trail_composite_layer(+out: List<&2, U32>, +layers: List<&2, U32>, +base: P.U64, +npx: P.U64, +opacity_q16: P.I64) -> Unit:
  +p = {P.U64{0, 0} : P.U64}
  trail_composite_layer.while_31(U32.to_nat(65536), P.U64.is_lt(p, npx), p, npx, base, out, layers, opacity_q16)

def trail_compose.while_exit_41(+li: P.I64, +opacities_q16: List<&2, P.I64>, +out: List<&2, U32>, +layers: List<&2, U32>, +bytes: P.U64, +npx: P.U64) -> Bool:
  {True{} : Bool}

def trail_compose.while_40(_fuel_40: Nat, _cond: Bool, +li: P.I64, +opacities_q16: List<&2, P.I64>, +out: List<&2, U32>, +layers: List<&2, U32>, +bytes: P.U64, +npx: P.U64) -> Bool:
  match _fuel_40 _cond:
    case 0n _:
      trail_compose.while_exit_41(li, opacities_q16, out, layers, bytes, npx)
    case 1n+_ False{}:
      trail_compose.while_exit_41(li, opacities_q16, out, layers, bytes, npx)
    case 1n+_fuel_40 True{}:
      +op = M_util2.clamp_q16(P.List.get_i64(opacities_q16, P.U64.to_u32(P.I64.to_u64(li))))
      _ = trail_composite_layer(out, layers, P.U64.mul(P.I64.to_u64(li), bytes), npx, op)
      +li = P.I64.sub(li, {P.I64{0, 1} : P.I64})
      trail_compose.while_40(_fuel_40, P.I64.is_ge(li, {P.I64{0, 0} : P.I64}), li, opacities_q16, out, layers, bytes, npx)

def trail_compose.while_exit_39(+i: P.U64, +bytes: P.U64, +out: List<&2, U32>, +total: P.U64, +k: U32, +opacities_q16: List<&2, P.I64>, +layers: List<&2, U32>) -> Bool:
  +npx = total
  +li = P.I64.sub(P.I64.from_u32(k), {P.I64{0, 1} : P.I64})
  trail_compose.while_40(U32.to_nat(65536), P.I64.is_ge(li, {P.I64{0, 0} : P.I64}), li, opacities_q16, out, layers, bytes, npx)

def trail_compose.while_38(_fuel_38: Nat, _cond: Bool, +i: P.U64, +bytes: P.U64, +out: List<&2, U32>, +total: P.U64, +k: U32, +opacities_q16: List<&2, P.I64>, +layers: List<&2, U32>) -> Bool:
  match _fuel_38 _cond:
    case 0n _:
      trail_compose.while_exit_39(i, bytes, out, total, k, opacities_q16, layers)
    case 1n+_ False{}:
      trail_compose.while_exit_39(i, bytes, out, total, k, opacities_q16, layers)
    case 1n+_fuel_38 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      trail_compose.while_38(_fuel_38, P.U64.is_lt(i, bytes), i, bytes, out, total, k, opacities_q16, layers)

def trail_compose.if_37(cond: Bool, +bytes: P.U64, +out: List<&2, U32>, +total: P.U64, +k: U32, +opacities_q16: List<&2, P.I64>, +layers: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      trail_compose.while_38(U32.to_nat(65536), P.U64.is_lt(i, bytes), i, bytes, out, total, k, opacities_q16, layers)

def trail_compose.if_36(cond: Bool, +out: List<&2, U32>, +bytes: P.U64, +layers: List<&2, U32>, +need: P.U64, +total: P.U64, +k: U32, +opacities_q16: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      trail_compose.if_37((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out)), bytes) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, layers)), need)), bytes, out, total, k, opacities_q16, layers)

def trail_compose.if_35(cond: Bool, +total: P.U64, +k: U32, +out: List<&2, U32>, +layers: List<&2, U32>, +opacities_q16: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +bytes = P.U64.mul(total, {P.U64{0, 4} : P.U64})
      +need = P.U64.mul(bytes, P.U64.from_u32(k))
      trail_compose.if_36(P.U64.is_gt(need, {P.U64{1073741823, 4294967295} : P.U64}), out, bytes, layers, need, total, k, opacities_q16)

def trail_compose.if_34(cond: Bool, +w: U32, +h: U32, +k: U32, +out: List<&2, U32>, +layers: List<&2, U32>, +opacities_q16: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
      trail_compose.if_35(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, k, out, layers, opacities_q16)

def trail_compose(+out: List<&2, U32>, +layers: List<&2, U32>, +k: U32, +w: U32, +h: U32, +opacities_q16: List<&2, P.I64>) -> Bool:
  trail_compose.if_34((U32.is_eq(k, {0 : U32}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, opacities_q16)), P.U64.from_u32(k))), w, h, k, out, layers, opacities_q16)
