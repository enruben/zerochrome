import Base
import ../../rt/prim.bend as P
import ./premul2.bend as M_premul2
import ./util2.bend as M_util2
import ../remotion_animate/trig.bend as C_remotion_animate_trig

def exp_neg_q16.while_exit_4(+k: P.U64, +term: P.U64, +r: P.U64, +sum: P.U64, +m: P.U64) -> P.U64:
  P.U64.shr(sum, P.U64.to_u32(m))

@unsafe def exp_neg_q16.if_7(cond: Bool, +sum: P.U64, +term: P.U64, +k: P.U64, +_fuel_3: Nat, +r: P.U64, +m: P.U64) -> P.U64:
  match cond:
    case True{}:
      +sum = P.U64.sub(sum, term)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      exp_neg_q16.while_3(_fuel_3, P.U64.is_le(k, {P.U64{0, 12} : P.U64}), k, term, r, sum, m)
    case False{}:
      +sum = {P.U64{0, 0} : P.U64}
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      exp_neg_q16.while_3(_fuel_3, P.U64.is_le(k, {P.U64{0, 12} : P.U64}), k, term, r, sum, m)

@unsafe def exp_neg_q16.if_6(cond: Bool, +sum: P.U64, +term: P.U64, +k: P.U64, +_fuel_3: Nat, +r: P.U64, +m: P.U64) -> P.U64:
  match cond:
    case True{}:
      exp_neg_q16.if_7(P.U64.is_gt(sum, term), sum, term, k, _fuel_3, r, m)
    case False{}:
      +sum = P.U64.add(sum, term)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      exp_neg_q16.while_3(_fuel_3, P.U64.is_le(k, {P.U64{0, 12} : P.U64}), k, term, r, sum, m)

@unsafe def exp_neg_q16.if_5(cond: Bool, +k: P.U64, +_fuel_3: Nat, +term: P.U64, +r: P.U64, +sum: P.U64, +m: P.U64) -> P.U64:
  match cond:
    case True{}:
      +k = {P.U64{0, 13} : P.U64}
      exp_neg_q16.while_3(_fuel_3, P.U64.is_le(k, {P.U64{0, 12} : P.U64}), k, term, r, sum, m)
    case False{}:
      exp_neg_q16.if_6(P.U64.is_eq(P.U64.mod(k, {P.U64{0, 2} : P.U64}), {P.U64{0, 1} : P.U64}), sum, term, k, _fuel_3, r, m)

@unsafe def exp_neg_q16.while_3(_fuel_3: Nat, _cond: Bool, +k: P.U64, +term: P.U64, +r: P.U64, +sum: P.U64, +m: P.U64) -> P.U64:
  match _fuel_3 _cond:
    case 0n _:
      exp_neg_q16.while_exit_4(k, term, r, sum, m)
    case 1n+_ False{}:
      exp_neg_q16.while_exit_4(k, term, r, sum, m)
    case 1n+_fuel_3 True{}:
      +term = P.U64.div(P.U64.div(P.U64.mul(term, r), {P.U64{0, 65536} : P.U64}), k)
      exp_neg_q16.if_5(P.U64.is_eq(term, {P.U64{0, 0} : P.U64}), k, _fuel_3, term, r, sum, m)

def exp_neg_q16.if_2(cond: Bool, +t_q16: P.U64, +m: P.U64, +ln2_q16: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +r = P.U64.sub(t_q16, P.U64.mul(m, ln2_q16))
      +term = {P.U64{0, 65536} : P.U64}
      +sum = {P.U64{0, 65536} : P.U64}
      +k = {P.U64{0, 1} : P.U64}
      exp_neg_q16.while_3(U32.to_nat(65536), P.U64.is_le(k, {P.U64{0, 12} : P.U64}), k, term, r, sum, m)

def exp_neg_q16.if_1(cond: Bool, +t_q16: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 65536} : P.U64}
    case False{}:
      +ln2_q16 = {P.U64{0, 45426} : P.U64}
      +m = P.U64.div(t_q16, ln2_q16)
      exp_neg_q16.if_2(P.U64.is_gt(m, {P.U64{0, 20} : P.U64}), t_q16, m, ln2_q16)

def exp_neg_q16(+t_q16: P.U64) -> P.U64:
  exp_neg_q16.if_1(P.U64.is_eq(t_q16, {P.U64{0, 0} : P.U64}), t_q16)

def gauss_raw_weight.if_8(cond: Bool, +i: P.U64, +r: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 65536} : P.U64}
    case False{}:
      +ii = P.U64.mul(i, i)
      +rr = P.U64.mul(r, r)
      +t = P.U64.div(P.U64.mul(ii, {P.U64{0, 131072} : P.U64}), rr)
      exp_neg_q16(t)

def gauss_raw_weight(+i: P.U64, +r: P.U64) -> P.U64:
  gauss_raw_weight.if_8(P.U64.is_eq(r, {P.U64{0, 0} : P.U64}), i, r)

def gauss_kernel_build.if_17(cond: Bool, +kernel_buf: List<&2, U32>, +r: P.U64, +nc: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +kernel_buf = P.List.set_at(U32, kernel_buf, U32.to_nat(P.U64.to_u32(r)), P.I64.to_u32(nc))
      {True{} : Bool}

def gauss_kernel_build.while_exit_16(+i: P.U64, +r: P.U64, +total: P.U64, +kernel_buf: List<&2, U32>, +sum_entries: P.U64) -> Bool:
  +diff = P.I64.sub({P.I64{0, 65536} : P.I64}, P.I64.from_u64(sum_entries))
  +nc = P.I64.add(P.I64.from_u32(P.List.get_u32(kernel_buf, P.U64.to_u32(r))), diff)
  gauss_kernel_build.if_17((P.I64.is_le(nc, {P.I64{0, 0} : P.I64}) || P.I64.is_gt(nc, {P.I64{0, 4294967295} : P.I64})), kernel_buf, r, nc)

@unsafe def gauss_kernel_build.if_18(cond: Bool, +sum_entries: P.U64, +v: P.U64, +i: P.U64, +r: P.U64, +_fuel_15: Nat, +total: P.U64, +kernel_buf: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +sum_entries = P.U64.add(sum_entries, v)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gauss_kernel_build.while_15(_fuel_15, P.U64.is_le(i, r), i, r, total, kernel_buf, sum_entries)
    case False{}:
      +sum_entries = P.U64.add(sum_entries, P.U64.mul({P.U64{0, 2} : P.U64}, v))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gauss_kernel_build.while_15(_fuel_15, P.U64.is_le(i, r), i, r, total, kernel_buf, sum_entries)

@unsafe def gauss_kernel_build.while_15(_fuel_15: Nat, _cond: Bool, +i: P.U64, +r: P.U64, +total: P.U64, +kernel_buf: List<&2, U32>, +sum_entries: P.U64) -> Bool:
  match _fuel_15 _cond:
    case 0n _:
      gauss_kernel_build.while_exit_16(i, r, total, kernel_buf, sum_entries)
    case 1n+_ False{}:
      gauss_kernel_build.while_exit_16(i, r, total, kernel_buf, sum_entries)
    case 1n+_fuel_15 True{}:
      +w = gauss_raw_weight(i, r)
      +v = P.U64.div(P.U64.add(P.U64.mul(w, {P.U64{0, 65536} : P.U64}), P.U64.div(total, {P.U64{0, 2} : P.U64})), total)
      +kernel_buf = P.List.set_at(U32, kernel_buf, U32.to_nat(P.U64.to_u32(P.U64.add(r, i))), P.U64.to_u32(v))
      +kernel_buf = P.List.set_at(U32, kernel_buf, U32.to_nat(P.U64.to_u32(P.U64.sub(r, i))), P.U64.to_u32(v))
      gauss_kernel_build.if_18(P.U64.is_eq(i, {P.U64{0, 0} : P.U64}), sum_entries, v, i, r, _fuel_15, total, kernel_buf)

def gauss_kernel_build.if_14(cond: Bool, +i: P.U64, +r: P.U64, +total: P.U64, +kernel_buf: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +sum_entries = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      gauss_kernel_build.while_15(U32.to_nat(65536), P.U64.is_le(i, r), i, r, total, kernel_buf, sum_entries)

def gauss_kernel_build.while_exit_13(+i: P.U64, +r: P.U64, +total: P.U64, +kernel_buf: List<&2, U32>) -> Bool:
  gauss_kernel_build.if_14(P.U64.is_eq(total, {P.U64{0, 0} : P.U64}), i, r, total, kernel_buf)

def gauss_kernel_build.while_12(_fuel_12: Nat, _cond: Bool, +i: P.U64, +r: P.U64, +total: P.U64, +kernel_buf: List<&2, U32>) -> Bool:
  match _fuel_12 _cond:
    case 0n _:
      gauss_kernel_build.while_exit_13(i, r, total, kernel_buf)
    case 1n+_ False{}:
      gauss_kernel_build.while_exit_13(i, r, total, kernel_buf)
    case 1n+_fuel_12 True{}:
      +total = P.U64.add(total, P.U64.mul({P.U64{0, 2} : P.U64}, gauss_raw_weight(i, r)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gauss_kernel_build.while_12(_fuel_12, P.U64.is_le(i, r), i, r, total, kernel_buf)

def gauss_kernel_build.if_11(cond: Bool, +kernel_buf: List<&2, U32>, +r: P.U64) -> Bool:
  match cond:
    case True{}:
      +kernel_buf = P.List.set_at(U32, kernel_buf, U32.to_nat({0 : U32}), {65536 : U32})
      {True{} : Bool}
    case False{}:
      +total = {P.U64{0, 65536} : P.U64}
      +i = {P.U64{0, 1} : P.U64}
      gauss_kernel_build.while_12(U32.to_nat(65536), P.U64.is_le(i, r), i, r, total, kernel_buf)

def gauss_kernel_build.if_10(cond: Bool, +r: P.U64, +kernel_buf: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      gauss_kernel_build.if_11(P.U64.is_eq(r, {P.U64{0, 0} : P.U64}), kernel_buf, r)

def gauss_kernel_build.if_9(cond: Bool, +r: P.U64, +kernel_buf: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +need = P.U64.add(P.U64.mul({P.U64{0, 2} : P.U64}, r), {P.U64{0, 1} : P.U64})
      gauss_kernel_build.if_10(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, kernel_buf)), need), r, kernel_buf)

def gauss_kernel_build(+radius: U32, +kernel_buf: List<&2, U32>) -> Bool:
  +r = P.U64.from_u32(radius)
  gauss_kernel_build.if_9(P.U64.is_gt(r, {P.U64{0, 1000000} : P.U64}), r, kernel_buf)

def gauss_h_pass.while_exit_20(+y: P.I64, +h: U32, +w64: P.I64, +r64: P.I64, +kernel: List<&2, U32>, +w: U32, +src: List<&2, U32>, +dst: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def gauss_h_pass.while_exit_22(+x: P.I64, +w64: P.I64, +r64: P.I64, +kernel: List<&2, U32>, +y: P.I64, +w: U32, +src: List<&2, U32>, +dst: List<&2, U32>, +h: U32, +_fuel_19: Nat) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  gauss_h_pass.while_19(_fuel_19, P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w64, r64, kernel, w, src, dst)

@unsafe def gauss_h_pass.if_25(cond: Bool, +dst: List<&2, U32>, +di: P.U64, +sr: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +x: P.I64, +w64: P.I64, +_fuel_21: Nat, +r64: P.I64, +kernel: List<&2, U32>, +y: P.I64, +w: U32, +src: List<&2, U32>, +h: U32, +_fuel_19: Nat) -> Unit:
  match cond:
    case True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(di)), P.U64.to_u32(P.U64.div(P.U64.add(sr, {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 1} : P.U64}))), P.U64.to_u32(P.U64.div(P.U64.add(sg, {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 2} : P.U64}))), P.U64.to_u32(P.U64.div(P.U64.add(sb, {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 3} : P.U64}))), P.U64.to_u32(P.U64.div(P.U64.add(sa, {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      gauss_h_pass.while_21(_fuel_21, P.I64.is_lt(x, w64), x, w64, r64, kernel, y, w, src, dst, h, _fuel_19)
    case False{}:
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      gauss_h_pass.while_21(_fuel_21, P.I64.is_lt(x, w64), x, w64, r64, kernel, y, w, src, dst, h, _fuel_19)

def gauss_h_pass.while_exit_24(+k: P.I64, +r64: P.I64, +x: P.I64, +w64: P.I64, +kernel: List<&2, U32>, +y: P.I64, +w: U32, +src: List<&2, U32>, +sr: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +dst: List<&2, U32>, +_fuel_21: Nat, +h: U32, +_fuel_19: Nat) -> Unit:
  +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(w)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
  gauss_h_pass.if_25(P.U64.is_lt(P.U64.add(di, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, dst))), dst, di, sr, sg, sb, sa, x, w64, _fuel_21, r64, kernel, y, w, src, h, _fuel_19)

@unsafe def gauss_h_pass.if_27(cond: Bool, +sr: P.U64, +src: List<&2, U32>, +si: P.U64, +wt: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +k: P.I64, +r64: P.I64, +_fuel_23: Nat, +x: P.I64, +w64: P.I64, +kernel: List<&2, U32>, +y: P.I64, +w: U32, +dst: List<&2, U32>, +_fuel_21: Nat, +h: U32, +_fuel_19: Nat) -> Unit:
  match cond:
    case True{}:
      +sr = P.U64.add(sr, P.U64.mul(P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(si))), wt))
      +sg = P.U64.add(sg, P.U64.mul(P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64})))), wt))
      +sb = P.U64.add(sb, P.U64.mul(P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64})))), wt))
      +sa = P.U64.add(sa, P.U64.mul(P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))), wt))
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      gauss_h_pass.while_23(_fuel_23, P.I64.is_le(k, r64), k, r64, x, w64, kernel, y, w, src, sr, sg, sb, sa, dst, _fuel_21, h, _fuel_19)
    case False{}:
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      gauss_h_pass.while_23(_fuel_23, P.I64.is_le(k, r64), k, r64, x, w64, kernel, y, w, src, sr, sg, sb, sa, dst, _fuel_21, h, _fuel_19)

@unsafe def gauss_h_pass.if_26(cond: Bool, +kernel: List<&2, U32>, +k: P.I64, +r64: P.I64, +y: P.I64, +w: U32, +sx: P.I64, +src: List<&2, U32>, +sr: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +_fuel_23: Nat, +x: P.I64, +w64: P.I64, +dst: List<&2, U32>, +_fuel_21: Nat, +h: U32, +_fuel_19: Nat) -> Unit:
  match cond:
    case True{}:
      +wt = P.U64.from_u32(P.List.get_u32(kernel, P.U64.to_u32(P.I64.to_u64(P.I64.add(k, r64)))))
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(w)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      gauss_h_pass.if_27(P.U64.is_lt(P.U64.add(si, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), sr, src, si, wt, sg, sb, sa, k, r64, _fuel_23, x, w64, kernel, y, w, dst, _fuel_21, h, _fuel_19)
    case False{}:
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      gauss_h_pass.while_23(_fuel_23, P.I64.is_le(k, r64), k, r64, x, w64, kernel, y, w, src, sr, sg, sb, sa, dst, _fuel_21, h, _fuel_19)

@unsafe def gauss_h_pass.while_23(_fuel_23: Nat, _cond: Bool, +k: P.I64, +r64: P.I64, +x: P.I64, +w64: P.I64, +kernel: List<&2, U32>, +y: P.I64, +w: U32, +src: List<&2, U32>, +sr: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +dst: List<&2, U32>, +_fuel_21: Nat, +h: U32, +_fuel_19: Nat) -> Unit:
  match _fuel_23 _cond:
    case 0n _:
      gauss_h_pass.while_exit_24(k, r64, x, w64, kernel, y, w, src, sr, sg, sb, sa, dst, _fuel_21, h, _fuel_19)
    case 1n+_ False{}:
      gauss_h_pass.while_exit_24(k, r64, x, w64, kernel, y, w, src, sr, sg, sb, sa, dst, _fuel_21, h, _fuel_19)
    case 1n+_fuel_23 True{}:
      +sx = P.I64.add(x, k)
      gauss_h_pass.if_26((P.I64.is_ge(sx, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(sx, w64)), kernel, k, r64, y, w, sx, src, sr, sg, sb, sa, _fuel_23, x, w64, dst, _fuel_21, h, _fuel_19)

@unsafe def gauss_h_pass.while_21(_fuel_21: Nat, _cond: Bool, +x: P.I64, +w64: P.I64, +r64: P.I64, +kernel: List<&2, U32>, +y: P.I64, +w: U32, +src: List<&2, U32>, +dst: List<&2, U32>, +h: U32, +_fuel_19: Nat) -> Unit:
  match _fuel_21 _cond:
    case 0n _:
      gauss_h_pass.while_exit_22(x, w64, r64, kernel, y, w, src, dst, h, _fuel_19)
    case 1n+_ False{}:
      gauss_h_pass.while_exit_22(x, w64, r64, kernel, y, w, src, dst, h, _fuel_19)
    case 1n+_fuel_21 True{}:
      +sr = {P.U64{0, 0} : P.U64}
      +sg = {P.U64{0, 0} : P.U64}
      +sb = {P.U64{0, 0} : P.U64}
      +sa = {P.U64{0, 0} : P.U64}
      +k = P.I64.neg(r64)
      gauss_h_pass.while_23(U32.to_nat(65536), P.I64.is_le(k, r64), k, r64, x, w64, kernel, y, w, src, sr, sg, sb, sa, dst, _fuel_21, h, _fuel_19)

@unsafe def gauss_h_pass.while_19(_fuel_19: Nat, _cond: Bool, +y: P.I64, +h: U32, +w64: P.I64, +r64: P.I64, +kernel: List<&2, U32>, +w: U32, +src: List<&2, U32>, +dst: List<&2, U32>) -> Unit:
  match _fuel_19 _cond:
    case 0n _:
      gauss_h_pass.while_exit_20(y, h, w64, r64, kernel, w, src, dst)
    case 1n+_ False{}:
      gauss_h_pass.while_exit_20(y, h, w64, r64, kernel, w, src, dst)
    case 1n+_fuel_19 True{}:
      +x = {P.I64{0, 0} : P.I64}
      gauss_h_pass.while_21(U32.to_nat(65536), P.I64.is_lt(x, w64), x, w64, r64, kernel, y, w, src, dst, h, _fuel_19)

def gauss_h_pass(+src: List<&2, U32>, +dst: List<&2, U32>, +w: U32, +h: U32, +radius: U32, +kernel: List<&2, U32>) -> Unit:
  +r64 = P.I64.from_u32(radius)
  +w64 = P.I64.from_u32(w)
  +y = {P.I64{0, 0} : P.I64}
  gauss_h_pass.while_19(U32.to_nat(65536), P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w64, r64, kernel, w, src, dst)

def gauss_v_pass.while_exit_29(+y: P.I64, +h64: P.I64, +w: U32, +r64: P.I64, +kernel: List<&2, U32>, +src: List<&2, U32>, +dst: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def gauss_v_pass.while_exit_31(+x: P.I64, +w: U32, +r64: P.I64, +y: P.I64, +h64: P.I64, +kernel: List<&2, U32>, +src: List<&2, U32>, +dst: List<&2, U32>, +_fuel_28: Nat) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  gauss_v_pass.while_28(_fuel_28, P.I64.is_lt(y, h64), y, h64, w, r64, kernel, src, dst)

@unsafe def gauss_v_pass.if_34(cond: Bool, +dst: List<&2, U32>, +di: P.U64, +sr: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +x: P.I64, +w: U32, +_fuel_30: Nat, +r64: P.I64, +y: P.I64, +h64: P.I64, +kernel: List<&2, U32>, +src: List<&2, U32>, +_fuel_28: Nat) -> Unit:
  match cond:
    case True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(di)), P.U64.to_u32(P.U64.div(P.U64.add(sr, {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 1} : P.U64}))), P.U64.to_u32(P.U64.div(P.U64.add(sg, {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 2} : P.U64}))), P.U64.to_u32(P.U64.div(P.U64.add(sb, {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 3} : P.U64}))), P.U64.to_u32(P.U64.div(P.U64.add(sa, {P.U64{0, 32768} : P.U64}), {P.U64{0, 65536} : P.U64})))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      gauss_v_pass.while_30(_fuel_30, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, r64, y, h64, kernel, src, dst, _fuel_28)
    case False{}:
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      gauss_v_pass.while_30(_fuel_30, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, r64, y, h64, kernel, src, dst, _fuel_28)

def gauss_v_pass.while_exit_33(+k: P.I64, +r64: P.I64, +y: P.I64, +h64: P.I64, +kernel: List<&2, U32>, +w: U32, +x: P.I64, +src: List<&2, U32>, +sr: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +dst: List<&2, U32>, +_fuel_30: Nat, +_fuel_28: Nat) -> Unit:
  +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(w)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
  gauss_v_pass.if_34(P.U64.is_lt(P.U64.add(di, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, dst))), dst, di, sr, sg, sb, sa, x, w, _fuel_30, r64, y, h64, kernel, src, _fuel_28)

@unsafe def gauss_v_pass.if_36(cond: Bool, +sr: P.U64, +src: List<&2, U32>, +si: P.U64, +wt: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +k: P.I64, +r64: P.I64, +_fuel_32: Nat, +y: P.I64, +h64: P.I64, +kernel: List<&2, U32>, +w: U32, +x: P.I64, +dst: List<&2, U32>, +_fuel_30: Nat, +_fuel_28: Nat) -> Unit:
  match cond:
    case True{}:
      +sr = P.U64.add(sr, P.U64.mul(P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(si))), wt))
      +sg = P.U64.add(sg, P.U64.mul(P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64})))), wt))
      +sb = P.U64.add(sb, P.U64.mul(P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64})))), wt))
      +sa = P.U64.add(sa, P.U64.mul(P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))), wt))
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      gauss_v_pass.while_32(_fuel_32, P.I64.is_le(k, r64), k, r64, y, h64, kernel, w, x, src, sr, sg, sb, sa, dst, _fuel_30, _fuel_28)
    case False{}:
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      gauss_v_pass.while_32(_fuel_32, P.I64.is_le(k, r64), k, r64, y, h64, kernel, w, x, src, sr, sg, sb, sa, dst, _fuel_30, _fuel_28)

@unsafe def gauss_v_pass.if_35(cond: Bool, +kernel: List<&2, U32>, +k: P.I64, +r64: P.I64, +sy: P.I64, +w: U32, +x: P.I64, +src: List<&2, U32>, +sr: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +_fuel_32: Nat, +y: P.I64, +h64: P.I64, +dst: List<&2, U32>, +_fuel_30: Nat, +_fuel_28: Nat) -> Unit:
  match cond:
    case True{}:
      +wt = P.U64.from_u32(P.List.get_u32(kernel, P.U64.to_u32(P.I64.to_u64(P.I64.add(k, r64)))))
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(w)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      gauss_v_pass.if_36(P.U64.is_lt(P.U64.add(si, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), sr, src, si, wt, sg, sb, sa, k, r64, _fuel_32, y, h64, kernel, w, x, dst, _fuel_30, _fuel_28)
    case False{}:
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      gauss_v_pass.while_32(_fuel_32, P.I64.is_le(k, r64), k, r64, y, h64, kernel, w, x, src, sr, sg, sb, sa, dst, _fuel_30, _fuel_28)

@unsafe def gauss_v_pass.while_32(_fuel_32: Nat, _cond: Bool, +k: P.I64, +r64: P.I64, +y: P.I64, +h64: P.I64, +kernel: List<&2, U32>, +w: U32, +x: P.I64, +src: List<&2, U32>, +sr: P.U64, +sg: P.U64, +sb: P.U64, +sa: P.U64, +dst: List<&2, U32>, +_fuel_30: Nat, +_fuel_28: Nat) -> Unit:
  match _fuel_32 _cond:
    case 0n _:
      gauss_v_pass.while_exit_33(k, r64, y, h64, kernel, w, x, src, sr, sg, sb, sa, dst, _fuel_30, _fuel_28)
    case 1n+_ False{}:
      gauss_v_pass.while_exit_33(k, r64, y, h64, kernel, w, x, src, sr, sg, sb, sa, dst, _fuel_30, _fuel_28)
    case 1n+_fuel_32 True{}:
      +sy = P.I64.add(y, k)
      gauss_v_pass.if_35((P.I64.is_ge(sy, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(sy, h64)), kernel, k, r64, sy, w, x, src, sr, sg, sb, sa, _fuel_32, y, h64, dst, _fuel_30, _fuel_28)

@unsafe def gauss_v_pass.while_30(_fuel_30: Nat, _cond: Bool, +x: P.I64, +w: U32, +r64: P.I64, +y: P.I64, +h64: P.I64, +kernel: List<&2, U32>, +src: List<&2, U32>, +dst: List<&2, U32>, +_fuel_28: Nat) -> Unit:
  match _fuel_30 _cond:
    case 0n _:
      gauss_v_pass.while_exit_31(x, w, r64, y, h64, kernel, src, dst, _fuel_28)
    case 1n+_ False{}:
      gauss_v_pass.while_exit_31(x, w, r64, y, h64, kernel, src, dst, _fuel_28)
    case 1n+_fuel_30 True{}:
      +sr = {P.U64{0, 0} : P.U64}
      +sg = {P.U64{0, 0} : P.U64}
      +sb = {P.U64{0, 0} : P.U64}
      +sa = {P.U64{0, 0} : P.U64}
      +k = P.I64.neg(r64)
      gauss_v_pass.while_32(U32.to_nat(65536), P.I64.is_le(k, r64), k, r64, y, h64, kernel, w, x, src, sr, sg, sb, sa, dst, _fuel_30, _fuel_28)

@unsafe def gauss_v_pass.while_28(_fuel_28: Nat, _cond: Bool, +y: P.I64, +h64: P.I64, +w: U32, +r64: P.I64, +kernel: List<&2, U32>, +src: List<&2, U32>, +dst: List<&2, U32>) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      gauss_v_pass.while_exit_29(y, h64, w, r64, kernel, src, dst)
    case 1n+_ False{}:
      gauss_v_pass.while_exit_29(y, h64, w, r64, kernel, src, dst)
    case 1n+_fuel_28 True{}:
      +x = {P.I64{0, 0} : P.I64}
      gauss_v_pass.while_30(U32.to_nat(65536), P.I64.is_lt(x, P.I64.from_u32(w)), x, w, r64, y, h64, kernel, src, dst, _fuel_28)

def gauss_v_pass(+src: List<&2, U32>, +dst: List<&2, U32>, +w: U32, +h: U32, +radius: U32, +kernel: List<&2, U32>) -> Unit:
  +r64 = P.I64.from_u32(radius)
  +h64 = P.I64.from_u32(h)
  +y = {P.I64{0, 0} : P.I64}
  gauss_v_pass.while_28(U32.to_nat(65536), P.I64.is_lt(y, h64), y, h64, w, r64, kernel, src, dst)

def gauss_blur_rgba32.if_40(cond: Bool, +pixels: List<&2, U32>, +scratch: List<&2, U32>, +w: U32, +h: U32, +radius: U32, +kernel_buf: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = gauss_h_pass(pixels, scratch, w, h, radius, kernel_buf)
      _ = gauss_v_pass(scratch, pixels, w, h, radius, kernel_buf)
      {True{} : Bool}

def gauss_blur_rgba32.if_39(cond: Bool, +radius: U32, +kernel_buf: List<&2, U32>, +pixels: List<&2, U32>, +scratch: List<&2, U32>, +w: U32, +h: U32) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      gauss_blur_rgba32.if_40(Bool.not(gauss_kernel_build(radius, kernel_buf)), pixels, scratch, w, h, radius, kernel_buf)

def gauss_blur_rgba32.if_38(cond: Bool, +w: U32, +h: U32, +radius: U32, +kernel_buf: List<&2, U32>, +pixels: List<&2, U32>, +scratch: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      gauss_blur_rgba32.if_39(((U32.is_eq(w, {0 : U32}) || U32.is_eq(h, {0 : U32})) || U32.is_eq(radius, {0 : U32})), radius, kernel_buf, pixels, scratch, w, h)

def gauss_blur_rgba32.if_37(cond: Bool, +total: P.U64, +pixels: List<&2, U32>, +scratch: List<&2, U32>, +w: U32, +h: U32, +radius: U32, +kernel_buf: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +bytes = P.U64.mul(total, {P.U64{0, 4} : P.U64})
      gauss_blur_rgba32.if_38((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), bytes) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, scratch)), bytes)), w, h, radius, kernel_buf, pixels, scratch)

def gauss_blur_rgba32(+pixels: List<&2, U32>, +w: U32, +h: U32, +radius: U32, +kernel_buf: List<&2, U32>, +scratch: List<&2, U32>) -> Bool:
  +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  gauss_blur_rgba32.if_37(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, pixels, scratch, w, h, radius, kernel_buf)

def shadow_stamp.while_exit_44(+y: P.I64, +h: U32, +w: U32, +src: List<&2, U32>, +op: P.I64, +dx: P.I32, +dy: P.I32, +red: U32, +green: U32, +blue: U32, +out: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def shadow_stamp.while_exit_46(+x: P.I64, +w: U32, +y: P.I64, +src: List<&2, U32>, +op: P.I64, +dx: P.I32, +dy: P.I32, +h: U32, +red: U32, +green: U32, +blue: U32, +out: List<&2, U32>, +_fuel_43: Nat) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  shadow_stamp.while_43(_fuel_43, P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, src, op, dx, dy, red, green, blue, out)

@unsafe def shadow_stamp.if_49(cond: Bool, +red: U32, +green: U32, +blue: U32, +eff: P.I64, +ty: P.I64, +w: U32, +tx: P.I64, +out: List<&2, U32>, +x: P.I64, +_fuel_45: Nat, +y: P.I64, +src: List<&2, U32>, +op: P.I64, +dx: P.I32, +dy: P.I32, +h: U32, +_fuel_43: Nat) -> Unit:
  match cond:
    case True{}:
      +sp = M_premul2.px_from_straight(red, green, blue, M_util2.clamp_u8_i64(eff))
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(ty), P.U64.from_u32(w)), P.I64.to_u64(tx)), {P.U64{0, 4} : P.U64})
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(di)), M_premul2.Px.get_r(sp))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(sp))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(sp))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(di, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(sp))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      shadow_stamp.while_45(_fuel_45, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, src, op, dx, dy, h, red, green, blue, out, _fuel_43)
    case False{}:
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      shadow_stamp.while_45(_fuel_45, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, src, op, dx, dy, h, red, green, blue, out, _fuel_43)

@unsafe def shadow_stamp.if_48(cond: Bool, +x: P.I64, +dx: P.I32, +y: P.I64, +dy: P.I32, +w: U32, +h: U32, +red: U32, +green: U32, +blue: U32, +eff: P.I64, +out: List<&2, U32>, +_fuel_45: Nat, +src: List<&2, U32>, +op: P.I64, +_fuel_43: Nat) -> Unit:
  match cond:
    case True{}:
      +tx = P.I64.add(x, P.I64.from_i32(dx))
      +ty = P.I64.add(y, P.I64.from_i32(dy))
      shadow_stamp.if_49((((P.I64.is_ge(tx, {P.I64{0, 0} : P.I64}) && P.I64.is_lt(tx, P.I64.from_u32(w))) && P.I64.is_ge(ty, {P.I64{0, 0} : P.I64})) && P.I64.is_lt(ty, P.I64.from_u32(h))), red, green, blue, eff, ty, w, tx, out, x, _fuel_45, y, src, op, dx, dy, h, _fuel_43)
    case False{}:
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      shadow_stamp.while_45(_fuel_45, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, src, op, dx, dy, h, red, green, blue, out, _fuel_43)

@unsafe def shadow_stamp.if_47(cond: Bool, +a: P.I64, +op: P.I64, +x: P.I64, +dx: P.I32, +y: P.I64, +dy: P.I32, +w: U32, +h: U32, +red: U32, +green: U32, +blue: U32, +out: List<&2, U32>, +_fuel_45: Nat, +src: List<&2, U32>, +_fuel_43: Nat) -> Unit:
  match cond:
    case True{}:
      +eff = P.I64.div(P.I64.add(P.I64.mul(a, op), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
      shadow_stamp.if_48(P.I64.is_gt(eff, {P.I64{0, 0} : P.I64}), x, dx, y, dy, w, h, red, green, blue, eff, out, _fuel_45, src, op, _fuel_43)
    case False{}:
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      shadow_stamp.while_45(_fuel_45, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, src, op, dx, dy, h, red, green, blue, out, _fuel_43)

@unsafe def shadow_stamp.while_45(_fuel_45: Nat, _cond: Bool, +x: P.I64, +w: U32, +y: P.I64, +src: List<&2, U32>, +op: P.I64, +dx: P.I32, +dy: P.I32, +h: U32, +red: U32, +green: U32, +blue: U32, +out: List<&2, U32>, +_fuel_43: Nat) -> Unit:
  match _fuel_45 _cond:
    case 0n _:
      shadow_stamp.while_exit_46(x, w, y, src, op, dx, dy, h, red, green, blue, out, _fuel_43)
    case 1n+_ False{}:
      shadow_stamp.while_exit_46(x, w, y, src, op, dx, dy, h, red, green, blue, out, _fuel_43)
    case 1n+_fuel_45 True{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(w)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      +a = P.I64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64}))))
      shadow_stamp.if_47(P.I64.is_gt(a, {P.I64{0, 0} : P.I64}), a, op, x, dx, y, dy, w, h, red, green, blue, out, _fuel_45, src, _fuel_43)

@unsafe def shadow_stamp.while_43(_fuel_43: Nat, _cond: Bool, +y: P.I64, +h: U32, +w: U32, +src: List<&2, U32>, +op: P.I64, +dx: P.I32, +dy: P.I32, +red: U32, +green: U32, +blue: U32, +out: List<&2, U32>) -> Unit:
  match _fuel_43 _cond:
    case 0n _:
      shadow_stamp.while_exit_44(y, h, w, src, op, dx, dy, red, green, blue, out)
    case 1n+_ False{}:
      shadow_stamp.while_exit_44(y, h, w, src, op, dx, dy, red, green, blue, out)
    case 1n+_fuel_43 True{}:
      +x = {P.I64{0, 0} : P.I64}
      shadow_stamp.while_45(U32.to_nat(65536), P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, src, op, dx, dy, h, red, green, blue, out, _fuel_43)

def shadow_stamp.if_42(cond: Bool, +opacity_q16: P.I64, +h: U32, +w: U32, +src: List<&2, U32>, +dx: P.I32, +dy: P.I32, +red: U32, +green: U32, +blue: U32, +out: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +op = M_util2.clamp_q16(opacity_q16)
      +y = {P.I64{0, 0} : P.I64}
      shadow_stamp.while_43(U32.to_nat(65536), P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, src, op, dx, dy, red, green, blue, out)

def shadow_stamp.if_41(cond: Bool, +total: P.U64, +out: List<&2, U32>, +src: List<&2, U32>, +opacity_q16: P.I64, +h: U32, +w: U32, +dx: P.I32, +dy: P.I32, +red: U32, +green: U32, +blue: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +bytes = P.U64.mul(total, {P.U64{0, 4} : P.U64})
      shadow_stamp.if_42((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out)), bytes) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), bytes)), opacity_q16, h, w, src, dx, dy, red, green, blue, out)

def shadow_stamp(+out: List<&2, U32>, +src: List<&2, U32>, +w: U32, +h: U32, +dx: P.I32, +dy: P.I32, +red: U32, +green: U32, +blue: U32, +opacity_q16: P.I64) -> Unit:
  +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  shadow_stamp.if_41(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, out, src, opacity_q16, h, w, dx, dy, red, green, blue)

def composite_src_over_rgba.while_exit_52(+i: P.U64, +npx: P.U64, +src: List<&2, U32>, +out: List<&2, U32>) -> Unit:
  Unit{}

def composite_src_over_rgba.while_51(_fuel_51: Nat, _cond: Bool, +i: P.U64, +npx: P.U64, +src: List<&2, U32>, +out: List<&2, U32>) -> Unit:
  match _fuel_51 _cond:
    case 0n _:
      composite_src_over_rgba.while_exit_52(i, npx, src, out)
    case 1n+_ False{}:
      composite_src_over_rgba.while_exit_52(i, npx, src, out)
    case 1n+_fuel_51 True{}:
      +idx = P.U64.mul(i, {P.U64{0, 4} : P.U64})
      +sp = M_premul2.px_clamp_premul({M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(idx)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px})
      +dp = {M_premul2.Px{P.List.get_u32(out, P.U64.to_u32(idx)), P.List.get_u32(out, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(out, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(out, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +o = M_premul2.source_over(dp, sp, {0 : U32})
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(o))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      composite_src_over_rgba.while_51(_fuel_51, P.U64.is_lt(i, npx), i, npx, src, out)

def composite_src_over_rgba.if_50(cond: Bool, +npx: P.U64, +src: List<&2, U32>, +out: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      composite_src_over_rgba.while_51(U32.to_nat(65536), P.U64.is_lt(i, npx), i, npx, src, out)

def composite_src_over_rgba(+out: List<&2, U32>, +src: List<&2, U32>, +npx: P.U64) -> Unit:
  +bytes = P.U64.mul(npx, {P.U64{0, 4} : P.U64})
  composite_src_over_rgba.if_50((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out)), bytes) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), bytes)), npx, src, out)

def drop_shadow_rgba32.if_58(cond: Bool, +out: List<&2, U32>, +src_rgba: List<&2, U32>, +total: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = composite_src_over_rgba(out, src_rgba, total)
      {True{} : Bool}

def drop_shadow_rgba32.if_57(cond: Bool, +out: List<&2, U32>, +w: U32, +h: U32, +radius: U32, +kernel_buf: List<&2, U32>, +scratch: List<&2, U32>, +src_rgba: List<&2, U32>, +total: P.U64) -> Bool:
  match cond:
    case True{}:
      drop_shadow_rgba32.if_58(Bool.not(gauss_blur_rgba32(out, w, h, radius, kernel_buf, scratch)), out, src_rgba, total)
    case False{}:
      _ = composite_src_over_rgba(out, src_rgba, total)
      {True{} : Bool}

def drop_shadow_rgba32.while_exit_56(+i: P.U64, +bytes: P.U64, +out: List<&2, U32>, +src_rgba: List<&2, U32>, +w: U32, +h: U32, +dx: P.I32, +dy: P.I32, +color_r: U32, +color_g: U32, +color_b: U32, +opacity_q16: P.I64, +radius: U32, +kernel_buf: List<&2, U32>, +scratch: List<&2, U32>, +total: P.U64) -> Bool:
  _ = shadow_stamp(out, src_rgba, w, h, dx, dy, color_r, color_g, color_b, opacity_q16)
  drop_shadow_rgba32.if_57(U32.is_gt(radius, {0 : U32}), out, w, h, radius, kernel_buf, scratch, src_rgba, total)

def drop_shadow_rgba32.while_55(_fuel_55: Nat, _cond: Bool, +i: P.U64, +bytes: P.U64, +out: List<&2, U32>, +src_rgba: List<&2, U32>, +w: U32, +h: U32, +dx: P.I32, +dy: P.I32, +color_r: U32, +color_g: U32, +color_b: U32, +opacity_q16: P.I64, +radius: U32, +kernel_buf: List<&2, U32>, +scratch: List<&2, U32>, +total: P.U64) -> Bool:
  match _fuel_55 _cond:
    case 0n _:
      drop_shadow_rgba32.while_exit_56(i, bytes, out, src_rgba, w, h, dx, dy, color_r, color_g, color_b, opacity_q16, radius, kernel_buf, scratch, total)
    case 1n+_ False{}:
      drop_shadow_rgba32.while_exit_56(i, bytes, out, src_rgba, w, h, dx, dy, color_r, color_g, color_b, opacity_q16, radius, kernel_buf, scratch, total)
    case 1n+_fuel_55 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      drop_shadow_rgba32.while_55(_fuel_55, P.U64.is_lt(i, bytes), i, bytes, out, src_rgba, w, h, dx, dy, color_r, color_g, color_b, opacity_q16, radius, kernel_buf, scratch, total)

def drop_shadow_rgba32.if_54(cond: Bool, +bytes: P.U64, +out: List<&2, U32>, +src_rgba: List<&2, U32>, +w: U32, +h: U32, +dx: P.I32, +dy: P.I32, +color_r: U32, +color_g: U32, +color_b: U32, +opacity_q16: P.I64, +radius: U32, +kernel_buf: List<&2, U32>, +scratch: List<&2, U32>, +total: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      drop_shadow_rgba32.while_55(U32.to_nat(65536), P.U64.is_lt(i, bytes), i, bytes, out, src_rgba, w, h, dx, dy, color_r, color_g, color_b, opacity_q16, radius, kernel_buf, scratch, total)

def drop_shadow_rgba32.if_53(cond: Bool, +total: P.U64, +out: List<&2, U32>, +src_rgba: List<&2, U32>, +scratch: List<&2, U32>, +w: U32, +h: U32, +dx: P.I32, +dy: P.I32, +color_r: U32, +color_g: U32, +color_b: U32, +opacity_q16: P.I64, +radius: U32, +kernel_buf: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +bytes = P.U64.mul(total, {P.U64{0, 4} : P.U64})
      drop_shadow_rgba32.if_54(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out)), bytes) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src_rgba)), bytes)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, scratch)), bytes)), bytes, out, src_rgba, w, h, dx, dy, color_r, color_g, color_b, opacity_q16, radius, kernel_buf, scratch, total)

def drop_shadow_rgba32(+out: List<&2, U32>, +src_rgba: List<&2, U32>, +w: U32, +h: U32, +dx: P.I32, +dy: P.I32, +radius: U32, +color_r: U32, +color_g: U32, +color_b: U32, +opacity_q16: P.I64, +kernel_buf: List<&2, U32>, +scratch: List<&2, U32>) -> Bool:
  +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  drop_shadow_rgba32.if_53(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, out, src_rgba, scratch, w, h, dx, dy, color_r, color_g, color_b, opacity_q16, radius, kernel_buf)

def matrix_row_eval.if_59(cond: Bool, +m: List<&2, P.I64>, +base: P.U64, +rq: P.I64, +gq: P.I64, +bq: P.I64, +aq: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +v = P.I64.add(P.I64.add(P.I64.add(P.I64.add(P.I64.div(P.I64.mul(P.List.get_i64(m, P.U64.to_u32(base)), rq), {P.I64{0, 65536} : P.I64}), P.I64.div(P.I64.mul(P.List.get_i64(m, P.U64.to_u32(P.U64.add(base, {P.U64{0, 1} : P.U64}))), gq), {P.I64{0, 65536} : P.I64})), P.I64.div(P.I64.mul(P.List.get_i64(m, P.U64.to_u32(P.U64.add(base, {P.U64{0, 2} : P.U64}))), bq), {P.I64{0, 65536} : P.I64})), P.I64.div(P.I64.mul(P.List.get_i64(m, P.U64.to_u32(P.U64.add(base, {P.U64{0, 3} : P.U64}))), aq), {P.I64{0, 65536} : P.I64})), P.List.get_i64(m, P.U64.to_u32(P.U64.add(base, {P.U64{0, 4} : P.U64}))))
      M_util2.clamp_q16(v)

def matrix_row_eval(+m: List<&2, P.I64>, +row: P.U64, +rq: P.I64, +gq: P.I64, +bq: P.I64, +aq: P.I64) -> P.I64:
  +base = P.U64.mul(row, {P.U64{0, 5} : P.U64})
  matrix_row_eval.if_59(P.U64.is_ge(P.U64.add(base, {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, m))), m, base, rq, gq, bq, aq)

def matrix_apply_px.if_61(cond: Bool, +oa: P.I64, +pr: P.I64) -> P.I64:
  match cond:
    case True{}:
      oa
    case False{}:
      pr

def matrix_apply_px.if_62(cond: Bool, +oa: P.I64, +pg: P.I64) -> P.I64:
  match cond:
    case True{}:
      oa
    case False{}:
      pg

def matrix_apply_px.if_63(cond: Bool, +oa: P.I64, +pb: P.I64) -> P.I64:
  match cond:
    case True{}:
      oa
    case False{}:
      pb

def matrix_apply_px.if_60(cond: Bool, +pixels: List<&2, U32>, +idx: P.U64, +m: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +p = {M_premul2.Px{P.List.get_u32(pixels, P.U64.to_u32(idx)), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +st = M_premul2.px_to_straight(p)
      +rq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(P.List.get_u32(st, {0 : U32})), {P.I64{0, 65536} : P.I64}), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
      +gq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(P.List.get_u32(st, {1 : U32})), {P.I64{0, 65536} : P.I64}), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
      +bq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(P.List.get_u32(st, {2 : U32})), {P.I64{0, 65536} : P.I64}), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
      +aq = P.I64.div(P.I64.add(P.I64.mul(P.I64.from_u32(P.List.get_u32(st, {3 : U32})), {P.I64{0, 65536} : P.I64}), {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64})
      +orq = matrix_row_eval(m, {P.U64{0, 0} : P.U64}, rq, gq, bq, aq)
      +ogq = matrix_row_eval(m, {P.U64{0, 1} : P.U64}, rq, gq, bq, aq)
      +obq = matrix_row_eval(m, {P.U64{0, 2} : P.U64}, rq, gq, bq, aq)
      +oaq = matrix_row_eval(m, {P.U64{0, 3} : P.U64}, rq, gq, bq, aq)
      +oa = P.I64.from_u32(M_util2.clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(oaq, {P.I64{0, 255} : P.I64}), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})))
      +pr = P.I64.div(P.I64.add(P.I64.mul(P.I64.div(P.I64.mul(orq, oaq), {P.I64{0, 65536} : P.I64}), {P.I64{0, 255} : P.I64}), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
      +pg = P.I64.div(P.I64.add(P.I64.mul(P.I64.div(P.I64.mul(ogq, oaq), {P.I64{0, 65536} : P.I64}), {P.I64{0, 255} : P.I64}), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
      +pb = P.I64.div(P.I64.add(P.I64.mul(P.I64.div(P.I64.mul(obq, oaq), {P.I64{0, 65536} : P.I64}), {P.I64{0, 255} : P.I64}), {P.I64{0, 32768} : P.I64}), {P.I64{0, 65536} : P.I64})
      +cr = matrix_apply_px.if_61(P.I64.is_gt(pr, oa), oa, pr)
      +cg = matrix_apply_px.if_62(P.I64.is_gt(pg, oa), oa, pg)
      +cb = matrix_apply_px.if_63(P.I64.is_gt(pb, oa), oa, pb)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), M_util2.clamp_u8_i64(cr))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_util2.clamp_u8_i64(cg))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_util2.clamp_u8_i64(cb))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), P.I64.to_u32(oa))
      Unit{}

def matrix_apply_px(+pixels: List<&2, U32>, +idx: P.U64, +m: List<&2, P.I64>) -> Unit:
  matrix_apply_px.if_60(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, pixels))), pixels, idx, m)

def color_matrix_3x4.while_exit_68(+i: P.U64, +npx: P.U64, +pixels: List<&2, U32>, +m: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

def color_matrix_3x4.while_67(_fuel_67: Nat, _cond: Bool, +i: P.U64, +npx: P.U64, +pixels: List<&2, U32>, +m: List<&2, P.I64>) -> Bool:
  match _fuel_67 _cond:
    case 0n _:
      color_matrix_3x4.while_exit_68(i, npx, pixels, m)
    case 1n+_ False{}:
      color_matrix_3x4.while_exit_68(i, npx, pixels, m)
    case 1n+_fuel_67 True{}:
      _ = matrix_apply_px(pixels, P.U64.mul(i, {P.U64{0, 4} : P.U64}), m)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      color_matrix_3x4.while_67(_fuel_67, P.U64.is_lt(i, npx), i, npx, pixels, m)

def color_matrix_3x4.if_66(cond: Bool, +npx: P.U64, +pixels: List<&2, U32>, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      color_matrix_3x4.while_67(U32.to_nat(65536), P.U64.is_lt(i, npx), i, npx, pixels, m)

def color_matrix_3x4.if_65(cond: Bool, +total: P.U64, +pixels: List<&2, U32>, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +npx = total
      color_matrix_3x4.if_66(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), P.U64.mul(npx, {P.U64{0, 4} : P.U64})), npx, pixels, m)

def color_matrix_3x4.if_64(cond: Bool, +w: U32, +h: U32, +pixels: List<&2, U32>, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
      color_matrix_3x4.if_65(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, pixels, m)

def color_matrix_3x4(+pixels: List<&2, U32>, +w: U32, +h: U32, +m: List<&2, P.I64>) -> Bool:
  color_matrix_3x4.if_64(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, m)), {P.U64{0, 20} : P.U64}), w, h, pixels, m)

def set_identity.while_exit_71(+i: P.U64, +m: List<&2, P.I64>) -> Bool:
  +m = P.List.set_at(P.I64, m, U32.to_nat({0 : U32}), {P.I64{0, 65536} : P.I64})
  +m = P.List.set_at(P.I64, m, U32.to_nat({6 : U32}), {P.I64{0, 65536} : P.I64})
  +m = P.List.set_at(P.I64, m, U32.to_nat({12 : U32}), {P.I64{0, 65536} : P.I64})
  +m = P.List.set_at(P.I64, m, U32.to_nat({18 : U32}), {P.I64{0, 65536} : P.I64})
  {True{} : Bool}

def set_identity.while_70(_fuel_70: Nat, _cond: Bool, +i: P.U64, +m: List<&2, P.I64>) -> Bool:
  match _fuel_70 _cond:
    case 0n _:
      set_identity.while_exit_71(i, m)
    case 1n+_ False{}:
      set_identity.while_exit_71(i, m)
    case 1n+_fuel_70 True{}:
      +m = P.List.set_at(P.I64, m, U32.to_nat(P.U64.to_u32(i)), {P.I64{0, 0} : P.I64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      set_identity.while_70(_fuel_70, P.U64.is_lt(i, {P.U64{0, 20} : P.U64}), i, m)

def set_identity.if_69(cond: Bool, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      set_identity.while_70(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 20} : P.U64}), i, m)

def set_identity(+m: List<&2, P.I64>) -> Bool:
  set_identity.if_69(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, m)), {P.U64{0, 20} : P.U64}), m)

def filter_identity_matrix(+m: List<&2, P.I64>) -> Bool:
  set_identity(m)

def filter_brightness_matrix.if_73(cond: Bool, +factor_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      factor_q16

def filter_brightness_matrix.if_72(cond: Bool, +factor_q16: P.I64, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +f = filter_brightness_matrix.if_73(P.I64.is_lt(factor_q16, {P.I64{0, 0} : P.I64}), factor_q16)
      +m = P.List.set_at(P.I64, m, U32.to_nat({0 : U32}), f)
      +m = P.List.set_at(P.I64, m, U32.to_nat({6 : U32}), f)
      +m = P.List.set_at(P.I64, m, U32.to_nat({12 : U32}), f)
      {True{} : Bool}

def filter_brightness_matrix(+m: List<&2, P.I64>, +factor_q16: P.I64) -> Bool:
  filter_brightness_matrix.if_72(Bool.not(set_identity(m)), factor_q16, m)

def filter_contrast_matrix.if_74(cond: Bool, +factor_q16: P.I64, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +f = factor_q16
      +off = P.I64.div(P.I64.sub({P.I64{0, 65536} : P.I64}, f), {P.I64{0, 2} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({0 : U32}), f)
      +m = P.List.set_at(P.I64, m, U32.to_nat({6 : U32}), f)
      +m = P.List.set_at(P.I64, m, U32.to_nat({12 : U32}), f)
      +m = P.List.set_at(P.I64, m, U32.to_nat({4 : U32}), off)
      +m = P.List.set_at(P.I64, m, U32.to_nat({9 : U32}), off)
      +m = P.List.set_at(P.I64, m, U32.to_nat({14 : U32}), off)
      {True{} : Bool}

def filter_contrast_matrix(+m: List<&2, P.I64>, +factor_q16: P.I64) -> Bool:
  filter_contrast_matrix.if_74(Bool.not(set_identity(m)), factor_q16, m)

def filter_saturate_matrix.if_75(cond: Bool, +s_q16: P.I64, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +s = s_q16
      +a = {P.I64{0, 13959} : P.I64}
      +b = {P.I64{0, 46858} : P.I64}
      +c = {P.I64{0, 4719} : P.I64}
      +m = P.List.set_at(P.I64, m, U32.to_nat({0 : U32}), P.I64.add(a, P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 65536} : P.I64}, a), s), {P.I64{0, 65536} : P.I64})))
      +m = P.List.set_at(P.I64, m, U32.to_nat({1 : U32}), P.I64.sub(b, P.I64.div(P.I64.mul(b, s), {P.I64{0, 65536} : P.I64})))
      +m = P.List.set_at(P.I64, m, U32.to_nat({2 : U32}), P.I64.sub(c, P.I64.div(P.I64.mul(c, s), {P.I64{0, 65536} : P.I64})))
      +m = P.List.set_at(P.I64, m, U32.to_nat({5 : U32}), P.I64.sub(a, P.I64.div(P.I64.mul(a, s), {P.I64{0, 65536} : P.I64})))
      +m = P.List.set_at(P.I64, m, U32.to_nat({6 : U32}), P.I64.add(b, P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 65536} : P.I64}, b), s), {P.I64{0, 65536} : P.I64})))
      +m = P.List.set_at(P.I64, m, U32.to_nat({7 : U32}), P.I64.sub(c, P.I64.div(P.I64.mul(c, s), {P.I64{0, 65536} : P.I64})))
      +m = P.List.set_at(P.I64, m, U32.to_nat({10 : U32}), P.I64.sub(a, P.I64.div(P.I64.mul(a, s), {P.I64{0, 65536} : P.I64})))
      +m = P.List.set_at(P.I64, m, U32.to_nat({11 : U32}), P.I64.sub(b, P.I64.div(P.I64.mul(b, s), {P.I64{0, 65536} : P.I64})))
      +m = P.List.set_at(P.I64, m, U32.to_nat({12 : U32}), P.I64.add(c, P.I64.div(P.I64.mul(P.I64.sub({P.I64{0, 65536} : P.I64}, c), s), {P.I64{0, 65536} : P.I64})))
      {True{} : Bool}

def filter_saturate_matrix(+m: List<&2, P.I64>, +s_q16: P.I64) -> Bool:
  filter_saturate_matrix.if_75(Bool.not(set_identity(m)), s_q16, m)

def filter_sepia_matrix.if_76(cond: Bool, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +m = P.List.set_at(P.I64, m, U32.to_nat({0 : U32}), {P.I64{0, 25756} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({1 : U32}), {P.I64{0, 50397} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({2 : U32}), {P.I64{0, 12386} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({5 : U32}), {P.I64{0, 22872} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({6 : U32}), {P.I64{0, 44958} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({7 : U32}), {P.I64{0, 11010} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({10 : U32}), {P.I64{0, 17826} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({11 : U32}), {P.I64{0, 34996} : P.I64})
      +m = P.List.set_at(P.I64, m, U32.to_nat({12 : U32}), {P.I64{0, 8585} : P.I64})
      {True{} : Bool}

def filter_sepia_matrix(+m: List<&2, P.I64>) -> Bool:
  filter_sepia_matrix.if_76(Bool.not(set_identity(m)), m)

def hue_entry(+base: P.I64, +ccoef: P.I64, +scoef: P.I64, +cs: P.I64, +sn: P.I64) -> P.I64:
  P.I64.add(P.I64.add(base, P.I64.div(P.I64.mul(ccoef, cs), {P.I64{0, 65536} : P.I64})), P.I64.div(P.I64.mul(scoef, sn), {P.I64{0, 65536} : P.I64}))

def filter_hue_rotate_matrix.if_77(cond: Bool, +angle_turns_q16: P.I64, +m: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cs = C_remotion_animate_trig.cos_q16(angle_turns_q16)
      +sn = C_remotion_animate_trig.sin_q16(angle_turns_q16)
      +a = {P.I64{0, 13959} : P.I64}
      +b = {P.I64{0, 46858} : P.I64}
      +c = {P.I64{0, 4719} : P.I64}
      +inv_a = {P.I64{0, 51577} : P.I64}
      +inv_c = {P.I64{0, 60817} : P.I64}
      +m = P.List.set_at(P.I64, m, U32.to_nat({0 : U32}), hue_entry(a, inv_a, P.I64.neg(a), cs, sn))
      +m = P.List.set_at(P.I64, m, U32.to_nat({1 : U32}), hue_entry(b, P.I64.neg(b), P.I64.neg(b), cs, sn))
      +m = P.List.set_at(P.I64, m, U32.to_nat({2 : U32}), hue_entry(c, P.I64.neg(c), inv_c, cs, sn))
      +m = P.List.set_at(P.I64, m, U32.to_nat({5 : U32}), hue_entry(a, P.I64.neg(a), {P.I64{0, 9372} : P.I64}, cs, sn))
      +m = P.List.set_at(P.I64, m, U32.to_nat({6 : U32}), hue_entry(b, {P.I64{0, 18678} : P.I64}, {P.I64{0, 9175} : P.I64}, cs, sn))
      +m = P.List.set_at(P.I64, m, U32.to_nat({7 : U32}), hue_entry(c, P.I64.neg(c), {P.I64{4294967295, 4294948749} : P.I64}, cs, sn))
      +m = P.List.set_at(P.I64, m, U32.to_nat({10 : U32}), hue_entry(a, P.I64.neg(a), P.I64.neg(inv_a), cs, sn))
      +m = P.List.set_at(P.I64, m, U32.to_nat({11 : U32}), hue_entry(b, P.I64.neg(b), b, cs, sn))
      +m = P.List.set_at(P.I64, m, U32.to_nat({12 : U32}), hue_entry(c, inv_c, c, cs, sn))
      {True{} : Bool}

def filter_hue_rotate_matrix(+m: List<&2, P.I64>, +angle_turns_q16: P.I64) -> Bool:
  filter_hue_rotate_matrix.if_77(Bool.not(set_identity(m)), angle_turns_q16, m)
