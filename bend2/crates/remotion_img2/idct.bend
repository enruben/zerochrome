import Base
import ../../rt/prim.bend as P
import ./jmeta.bend as M_jmeta

def IDCT_M() -> List<&2, P.I64>:
  {Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{0, 32138} : P.I64}, Con{{P.I64{0, 30274} : P.I64}, Con{{P.I64{0, 27246} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{0, 18205} : P.I64}, Con{{P.I64{0, 12540} : P.I64}, Con{{P.I64{0, 6393} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{0, 27246} : P.I64}, Con{{P.I64{0, 12540} : P.I64}, Con{{P.I64{4294967295, 4294960903} : P.I64}, Con{{P.I64{4294967295, 4294944126} : P.I64}, Con{{P.I64{4294967295, 4294935158} : P.I64}, Con{{P.I64{4294967295, 4294937022} : P.I64}, Con{{P.I64{4294967295, 4294949091} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{0, 18205} : P.I64}, Con{{P.I64{4294967295, 4294954756} : P.I64}, Con{{P.I64{4294967295, 4294935158} : P.I64}, Con{{P.I64{4294967295, 4294944126} : P.I64}, Con{{P.I64{0, 6393} : P.I64}, Con{{P.I64{0, 30274} : P.I64}, Con{{P.I64{0, 27246} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{0, 6393} : P.I64}, Con{{P.I64{4294967295, 4294937022} : P.I64}, Con{{P.I64{4294967295, 4294949091} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{0, 27246} : P.I64}, Con{{P.I64{4294967295, 4294954756} : P.I64}, Con{{P.I64{4294967295, 4294935158} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{4294967295, 4294960903} : P.I64}, Con{{P.I64{4294967295, 4294937022} : P.I64}, Con{{P.I64{0, 18205} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{4294967295, 4294940050} : P.I64}, Con{{P.I64{4294967295, 4294954756} : P.I64}, Con{{P.I64{0, 32138} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{4294967295, 4294949091} : P.I64}, Con{{P.I64{4294967295, 4294954756} : P.I64}, Con{{P.I64{0, 32138} : P.I64}, Con{{P.I64{4294967295, 4294944126} : P.I64}, Con{{P.I64{4294967295, 4294960903} : P.I64}, Con{{P.I64{0, 30274} : P.I64}, Con{{P.I64{4294967295, 4294940050} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{4294967295, 4294940050} : P.I64}, Con{{P.I64{0, 12540} : P.I64}, Con{{P.I64{0, 6393} : P.I64}, Con{{P.I64{4294967295, 4294944126} : P.I64}, Con{{P.I64{0, 32138} : P.I64}, Con{{P.I64{4294967295, 4294937022} : P.I64}, Con{{P.I64{0, 18205} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{4294967295, 4294935158} : P.I64}, Con{{P.I64{0, 30274} : P.I64}, Con{{P.I64{4294967295, 4294940050} : P.I64}, Con{{P.I64{0, 23170} : P.I64}, Con{{P.I64{4294967295, 4294949091} : P.I64}, Con{{P.I64{0, 12540} : P.I64}, Con{{P.I64{4294967295, 4294960903} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, P.I64>}

def idct_row_pass.while_exit_3(+v: P.U64, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +b: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def idct_row_pass.while_exit_5(+x: P.U64, +v: P.U64, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +b: List<&2, P.I64>, +_fuel_2: Nat) -> Bool:
  +v = P.U64.add(v, {P.U64{0, 1} : P.U64})
  idct_row_pass.while_2(_fuel_2, P.U64.is_lt(v, {P.U64{0, 8} : P.U64}), v, coeffs, coff, qt, qoff, b)

@unsafe def idct_row_pass.while_exit_7(+u: P.U64, +v: P.U64, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +acc: P.I64, +x: P.U64, +b: List<&2, P.I64>, +_fuel_4: Nat, +_fuel_2: Nat) -> Bool:
  +b = P.List.set_at(P.I64, b, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(v, {P.U64{0, 8} : P.U64}), x))), acc)
  +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
  idct_row_pass.while_4(_fuel_4, P.U64.is_lt(x, {P.U64{0, 8} : P.U64}), x, v, coeffs, coff, qt, qoff, b, _fuel_2)

@unsafe def idct_row_pass.if_9(cond: Bool, +cq: P.I64, +acc: P.I64, +x: P.U64, +u: P.U64, +_fuel_6: Nat, +v: P.U64, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +b: List<&2, P.I64>, +_fuel_4: Nat, +_fuel_2: Nat) -> Bool:
  match cond:
    case True{}:
      +cq = {P.I64{4294967295, 4286578688} : P.I64}
      +acc = P.I64.add(acc, P.I64.mul(P.List.get_i64(IDCT_M(), P.U64.to_u32(P.U64.add(P.U64.mul(x, {P.U64{0, 8} : P.U64}), u))), cq))
      +u = P.U64.add(u, {P.U64{0, 1} : P.U64})
      idct_row_pass.while_6(_fuel_6, P.U64.is_lt(u, {P.U64{0, 8} : P.U64}), u, v, coeffs, coff, qt, qoff, acc, x, b, _fuel_4, _fuel_2)
    case False{}:
      +acc = P.I64.add(acc, P.I64.mul(P.List.get_i64(IDCT_M(), P.U64.to_u32(P.U64.add(P.U64.mul(x, {P.U64{0, 8} : P.U64}), u))), cq))
      +u = P.U64.add(u, {P.U64{0, 1} : P.U64})
      idct_row_pass.while_6(_fuel_6, P.U64.is_lt(u, {P.U64{0, 8} : P.U64}), u, v, coeffs, coff, qt, qoff, acc, x, b, _fuel_4, _fuel_2)

@unsafe def idct_row_pass.if_8(cond: Bool, +cq: P.I64, +acc: P.I64, +x: P.U64, +u: P.U64, +_fuel_6: Nat, +v: P.U64, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +b: List<&2, P.I64>, +_fuel_4: Nat, +_fuel_2: Nat) -> Bool:
  match cond:
    case True{}:
      +cq = {P.I64{0, 8388607} : P.I64}
      +acc = P.I64.add(acc, P.I64.mul(P.List.get_i64(IDCT_M(), P.U64.to_u32(P.U64.add(P.U64.mul(x, {P.U64{0, 8} : P.U64}), u))), cq))
      +u = P.U64.add(u, {P.U64{0, 1} : P.U64})
      idct_row_pass.while_6(_fuel_6, P.U64.is_lt(u, {P.U64{0, 8} : P.U64}), u, v, coeffs, coff, qt, qoff, acc, x, b, _fuel_4, _fuel_2)
    case False{}:
      idct_row_pass.if_9(P.I64.is_lt(cq, {P.I64{4294967295, 4286578688} : P.I64}), cq, acc, x, u, _fuel_6, v, coeffs, coff, qt, qoff, b, _fuel_4, _fuel_2)

@unsafe def idct_row_pass.while_6(_fuel_6: Nat, _cond: Bool, +u: P.U64, +v: P.U64, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +acc: P.I64, +x: P.U64, +b: List<&2, P.I64>, +_fuel_4: Nat, +_fuel_2: Nat) -> Bool:
  match _fuel_6 _cond:
    case 0n _:
      idct_row_pass.while_exit_7(u, v, coeffs, coff, qt, qoff, acc, x, b, _fuel_4, _fuel_2)
    case 1n+_ False{}:
      idct_row_pass.while_exit_7(u, v, coeffs, coff, qt, qoff, acc, x, b, _fuel_4, _fuel_2)
    case 1n+_fuel_6 True{}:
      +idx = P.U64.add(P.U64.mul(v, {P.U64{0, 8} : P.U64}), u)
      +cq = P.I64.mul(P.I64.from_i32(P.List.get_i32(coeffs, P.U64.to_u32(P.U64.add(coff, idx)))), P.I64.from_i32(P.List.get_i32(qt, P.U64.to_u32(P.U64.add(qoff, idx)))))
      idct_row_pass.if_8(P.I64.is_gt(cq, {P.I64{0, 8388607} : P.I64}), cq, acc, x, u, _fuel_6, v, coeffs, coff, qt, qoff, b, _fuel_4, _fuel_2)

@unsafe def idct_row_pass.while_4(_fuel_4: Nat, _cond: Bool, +x: P.U64, +v: P.U64, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +b: List<&2, P.I64>, +_fuel_2: Nat) -> Bool:
  match _fuel_4 _cond:
    case 0n _:
      idct_row_pass.while_exit_5(x, v, coeffs, coff, qt, qoff, b, _fuel_2)
    case 1n+_ False{}:
      idct_row_pass.while_exit_5(x, v, coeffs, coff, qt, qoff, b, _fuel_2)
    case 1n+_fuel_4 True{}:
      +acc = {P.I64{0, 0} : P.I64}
      +u = {P.U64{0, 0} : P.U64}
      idct_row_pass.while_6(U32.to_nat(65536), P.U64.is_lt(u, {P.U64{0, 8} : P.U64}), u, v, coeffs, coff, qt, qoff, acc, x, b, _fuel_4, _fuel_2)

@unsafe def idct_row_pass.while_2(_fuel_2: Nat, _cond: Bool, +v: P.U64, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +b: List<&2, P.I64>) -> Bool:
  match _fuel_2 _cond:
    case 0n _:
      idct_row_pass.while_exit_3(v, coeffs, coff, qt, qoff, b)
    case 1n+_ False{}:
      idct_row_pass.while_exit_3(v, coeffs, coff, qt, qoff, b)
    case 1n+_fuel_2 True{}:
      +x = {P.U64{0, 0} : P.U64}
      idct_row_pass.while_4(U32.to_nat(65536), P.U64.is_lt(x, {P.U64{0, 8} : P.U64}), x, v, coeffs, coff, qt, qoff, b, _fuel_2)

def idct_row_pass.if_1(cond: Bool, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +b: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +v = {P.U64{0, 0} : P.U64}
      idct_row_pass.while_2(U32.to_nat(65536), P.U64.is_lt(v, {P.U64{0, 8} : P.U64}), v, coeffs, coff, qt, qoff, b)

def idct_row_pass(+coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +b: List<&2, P.I64>) -> Bool:
  idct_row_pass.if_1(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, b)), {P.U64{0, 64} : P.U64}) || P.U64.is_gt(P.U64.add(coff, {P.U64{0, 64} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, coeffs)))) || P.U64.is_gt(P.U64.add(qoff, {P.U64{0, 64} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, qt)))), coeffs, coff, qt, qoff, b)

def idct_write_row.while_exit_12(+x: P.U64, +x0: P.U64, +pw: P.U64, +yloc: P.U64, +b: List<&2, P.I64>, +poff: P.U64, +yy: P.U64, +planes: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def idct_write_row.if_17(cond: Bool, +planes: List<&2, U32>, +off: P.U64, +val: P.I64, +x: P.U64, +_fuel_11: Nat, +x0: P.U64, +pw: P.U64, +yloc: P.U64, +b: List<&2, P.I64>, +poff: P.U64, +yy: P.U64) -> Bool:
  match cond:
    case True{}:
      +planes = P.List.set_at(U32, planes, U32.to_nat(P.U64.to_u32(off)), P.I64.to_u32(val))
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      idct_write_row.while_11(_fuel_11, P.U64.is_lt(x, {P.U64{0, 8} : P.U64}), x, x0, pw, yloc, b, poff, yy, planes)
    case False{}:
      {False{} : Bool}

@unsafe def idct_write_row.if_19(cond: Bool, +planes: List<&2, U32>, +off: P.U64, +val: P.I64, +x: P.U64, +_fuel_11: Nat, +x0: P.U64, +pw: P.U64, +yloc: P.U64, +b: List<&2, P.I64>, +poff: P.U64, +yy: P.U64) -> Bool:
  match cond:
    case True{}:
      +planes = P.List.set_at(U32, planes, U32.to_nat(P.U64.to_u32(off)), P.I64.to_u32(val))
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      idct_write_row.while_11(_fuel_11, P.U64.is_lt(x, {P.U64{0, 8} : P.U64}), x, x0, pw, yloc, b, poff, yy, planes)
    case False{}:
      {False{} : Bool}

@unsafe def idct_write_row.if_20(cond: Bool, +planes: List<&2, U32>, +off: P.U64, +val: P.I64, +x: P.U64, +_fuel_11: Nat, +x0: P.U64, +pw: P.U64, +yloc: P.U64, +b: List<&2, P.I64>, +poff: P.U64, +yy: P.U64) -> Bool:
  match cond:
    case True{}:
      +planes = P.List.set_at(U32, planes, U32.to_nat(P.U64.to_u32(off)), P.I64.to_u32(val))
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      idct_write_row.while_11(_fuel_11, P.U64.is_lt(x, {P.U64{0, 8} : P.U64}), x, x0, pw, yloc, b, poff, yy, planes)
    case False{}:
      {False{} : Bool}

def idct_write_row.if_18(cond: Bool, +val: P.I64, +poff: P.U64, +yy: P.U64, +pw: P.U64, +xx: P.U64, +planes: List<&2, U32>, +x: P.U64, +_fuel_11: Nat, +x0: P.U64, +yloc: P.U64, +b: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +val = {P.I64{0, 255} : P.I64}
      +off = P.U64.add(P.U64.add(poff, P.U64.mul(yy, pw)), xx)
      idct_write_row.if_19(P.U64.is_lt(off, P.U64.from_u32(P.List.len_u32(U32, planes))), planes, off, val, x, _fuel_11, x0, pw, yloc, b, poff, yy)
    case False{}:
      +off = P.U64.add(P.U64.add(poff, P.U64.mul(yy, pw)), xx)
      idct_write_row.if_20(P.U64.is_lt(off, P.U64.from_u32(P.List.len_u32(U32, planes))), planes, off, val, x, _fuel_11, x0, pw, yloc, b, poff, yy)

def idct_write_row.if_16(cond: Bool, +val: P.I64, +poff: P.U64, +yy: P.U64, +pw: P.U64, +xx: P.U64, +planes: List<&2, U32>, +x: P.U64, +_fuel_11: Nat, +x0: P.U64, +yloc: P.U64, +b: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +val = {P.I64{0, 0} : P.I64}
      +off = P.U64.add(P.U64.add(poff, P.U64.mul(yy, pw)), xx)
      idct_write_row.if_17(P.U64.is_lt(off, P.U64.from_u32(P.List.len_u32(U32, planes))), planes, off, val, x, _fuel_11, x0, pw, yloc, b, poff, yy)
    case False{}:
      idct_write_row.if_18(P.I64.is_gt(val, {P.I64{0, 255} : P.I64}), val, poff, yy, pw, xx, planes, x, _fuel_11, x0, yloc, b)

def idct_write_row.while_exit_15(+v: P.U64, +acc: P.I64, +yloc: P.U64, +b: List<&2, P.I64>, +x: P.U64, +poff: P.U64, +yy: P.U64, +pw: P.U64, +xx: P.U64, +planes: List<&2, U32>, +_fuel_11: Nat, +x0: P.U64) -> Bool:
  +shifted = P.I64.sar(P.I64.add(acc, {P.I64{0, 2147483648} : P.I64}), {32 : U32})
  +val = P.I64.add(shifted, {P.I64{0, 128} : P.I64})
  idct_write_row.if_16(P.I64.is_lt(val, {P.I64{0, 0} : P.I64}), val, poff, yy, pw, xx, planes, x, _fuel_11, x0, yloc, b)

def idct_write_row.while_14(_fuel_14: Nat, _cond: Bool, +v: P.U64, +acc: P.I64, +yloc: P.U64, +b: List<&2, P.I64>, +x: P.U64, +poff: P.U64, +yy: P.U64, +pw: P.U64, +xx: P.U64, +planes: List<&2, U32>, +_fuel_11: Nat, +x0: P.U64) -> Bool:
  match _fuel_14 _cond:
    case 0n _:
      idct_write_row.while_exit_15(v, acc, yloc, b, x, poff, yy, pw, xx, planes, _fuel_11, x0)
    case 1n+_ False{}:
      idct_write_row.while_exit_15(v, acc, yloc, b, x, poff, yy, pw, xx, planes, _fuel_11, x0)
    case 1n+_fuel_14 True{}:
      +acc = P.I64.add(acc, P.I64.mul(P.List.get_i64(IDCT_M(), P.U64.to_u32(P.U64.add(P.U64.mul(yloc, {P.U64{0, 8} : P.U64}), v))), P.List.get_i64(b, P.U64.to_u32(P.U64.add(P.U64.mul(v, {P.U64{0, 8} : P.U64}), x)))))
      +v = P.U64.add(v, {P.U64{0, 1} : P.U64})
      idct_write_row.while_14(_fuel_14, P.U64.is_lt(v, {P.U64{0, 8} : P.U64}), v, acc, yloc, b, x, poff, yy, pw, xx, planes, _fuel_11, x0)

@unsafe def idct_write_row.if_13(cond: Bool, +yloc: P.U64, +b: List<&2, P.I64>, +x: P.U64, +poff: P.U64, +yy: P.U64, +pw: P.U64, +xx: P.U64, +planes: List<&2, U32>, +_fuel_11: Nat, +x0: P.U64) -> Bool:
  match cond:
    case True{}:
      +acc = {P.I64{0, 0} : P.I64}
      +v = {P.U64{0, 0} : P.U64}
      idct_write_row.while_14(U32.to_nat(65536), P.U64.is_lt(v, {P.U64{0, 8} : P.U64}), v, acc, yloc, b, x, poff, yy, pw, xx, planes, _fuel_11, x0)
    case False{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      idct_write_row.while_11(_fuel_11, P.U64.is_lt(x, {P.U64{0, 8} : P.U64}), x, x0, pw, yloc, b, poff, yy, planes)

@unsafe def idct_write_row.while_11(_fuel_11: Nat, _cond: Bool, +x: P.U64, +x0: P.U64, +pw: P.U64, +yloc: P.U64, +b: List<&2, P.I64>, +poff: P.U64, +yy: P.U64, +planes: List<&2, U32>) -> Bool:
  match _fuel_11 _cond:
    case 0n _:
      idct_write_row.while_exit_12(x, x0, pw, yloc, b, poff, yy, planes)
    case 1n+_ False{}:
      idct_write_row.while_exit_12(x, x0, pw, yloc, b, poff, yy, planes)
    case 1n+_fuel_11 True{}:
      +xx = P.U64.add(x0, x)
      idct_write_row.if_13(P.U64.is_lt(xx, pw), yloc, b, x, poff, yy, pw, xx, planes, _fuel_11, x0)

def idct_write_row.if_10(cond: Bool, +x0: P.U64, +pw: P.U64, +yloc: P.U64, +b: List<&2, P.I64>, +poff: P.U64, +yy: P.U64, +planes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +x = {P.U64{0, 0} : P.U64}
      idct_write_row.while_11(U32.to_nat(65536), P.U64.is_lt(x, {P.U64{0, 8} : P.U64}), x, x0, pw, yloc, b, poff, yy, planes)

def idct_write_row(+b: List<&2, P.I64>, +planes: List<&2, U32>, +pw: P.U64, +ph: P.U64, +poff: P.U64, +x0: P.U64, +y0: P.U64, +yloc: P.U64) -> Bool:
  +yy = P.U64.add(y0, yloc)
  idct_write_row.if_10((P.U64.is_ge(yloc, {P.U64{0, 8} : P.U64}) || P.U64.is_ge(yy, ph)), x0, pw, yloc, b, poff, yy, planes)

def idct_block_dequant.while_exit_24(+y: P.U64, +b: List<&2, P.I64>, +planes: List<&2, U32>, +pw: P.U64, +ph: P.U64, +poff: P.U64, +x0: P.U64, +y0: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def idct_block_dequant.if_25(cond: Bool, +y: P.U64, +_fuel_23: Nat, +b: List<&2, P.I64>, +planes: List<&2, U32>, +pw: P.U64, +ph: P.U64, +poff: P.U64, +x0: P.U64, +y0: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      idct_block_dequant.while_23(_fuel_23, P.U64.is_lt(y, {P.U64{0, 8} : P.U64}), y, b, planes, pw, ph, poff, x0, y0)

@unsafe def idct_block_dequant.while_23(_fuel_23: Nat, _cond: Bool, +y: P.U64, +b: List<&2, P.I64>, +planes: List<&2, U32>, +pw: P.U64, +ph: P.U64, +poff: P.U64, +x0: P.U64, +y0: P.U64) -> Bool:
  match _fuel_23 _cond:
    case 0n _:
      idct_block_dequant.while_exit_24(y, b, planes, pw, ph, poff, x0, y0)
    case 1n+_ False{}:
      idct_block_dequant.while_exit_24(y, b, planes, pw, ph, poff, x0, y0)
    case 1n+_fuel_23 True{}:
      idct_block_dequant.if_25(Bool.not(idct_write_row({Nil{} : List<&2, P.I64>}, planes, pw, ph, poff, x0, y0, y)), y, _fuel_23, b, planes, pw, ph, poff, x0, y0)

def idct_block_dequant.if_22(cond: Bool, +b: List<&2, P.I64>, +planes: List<&2, U32>, +pw: P.U64, +ph: P.U64, +poff: P.U64, +x0: P.U64, +y0: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +y = {P.U64{0, 0} : P.U64}
      idct_block_dequant.while_23(U32.to_nat(65536), P.U64.is_lt(y, {P.U64{0, 8} : P.U64}), y, b, planes, pw, ph, poff, x0, y0)

def idct_block_dequant.if_21(cond: Bool, +coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +planes: List<&2, U32>, +pw: P.U64, +ph: P.U64, +poff: P.U64, +x0: P.U64, +y0: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +b = P.List.repeat(P.I64, {64 : U32}, {P.I64{0, 0} : P.I64})
      idct_block_dequant.if_22(Bool.not(idct_row_pass(coeffs, coff, qt, qoff, {Nil{} : List<&2, P.I64>})), b, planes, pw, ph, poff, x0, y0)

def idct_block_dequant(+coeffs: List<&2, P.I32>, +coff: P.U64, +qt: List<&2, P.I32>, +qoff: P.U64, +planes: List<&2, U32>, +pw: P.U64, +ph: P.U64, +poff: P.U64, +x0: P.U64, +y0: P.U64) -> Bool:
  idct_block_dequant.if_21((P.U64.is_gt(P.U64.add(coff, {P.U64{0, 64} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, coeffs))) || P.U64.is_gt(P.U64.add(qoff, {P.U64{0, 64} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, qt)))), coeffs, coff, qt, qoff, planes, pw, ph, poff, x0, y0)

def idct_component.while_exit_29(+by: P.U64, +gby: P.U64, +gbx: P.U64, +pw: P.U64, +ph: P.U64, +boff: P.U64, +coeffs: List<&2, P.I32>, +qt: List<&2, P.I32>, +tq: P.U64, +planes: List<&2, U32>, +poff: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def idct_component.while_exit_31(+bx: P.U64, +gbx: P.U64, +pw: P.U64, +by: P.U64, +ph: P.U64, +boff: P.U64, +coeffs: List<&2, P.I32>, +qt: List<&2, P.I32>, +tq: P.U64, +planes: List<&2, U32>, +poff: P.U64, +gby: P.U64, +_fuel_28: Nat) -> Bool:
  +by = P.U64.add(by, {P.U64{0, 1} : P.U64})
  idct_component.while_28(_fuel_28, P.U64.is_lt(by, gby), by, gby, gbx, pw, ph, boff, coeffs, qt, tq, planes, poff)

@unsafe def idct_component.if_33(cond: Bool, +bx: P.U64, +gbx: P.U64, +_fuel_30: Nat, +pw: P.U64, +by: P.U64, +ph: P.U64, +boff: P.U64, +coeffs: List<&2, P.I32>, +qt: List<&2, P.I32>, +tq: P.U64, +planes: List<&2, U32>, +poff: P.U64, +gby: P.U64, +_fuel_28: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +bx = P.U64.add(bx, {P.U64{0, 1} : P.U64})
      idct_component.while_30(_fuel_30, P.U64.is_lt(bx, gbx), bx, gbx, pw, by, ph, boff, coeffs, qt, tq, planes, poff, gby, _fuel_28)

@unsafe def idct_component.if_32(cond: Bool, +boff: P.U64, +by: P.U64, +gbx: P.U64, +bx: P.U64, +coeffs: List<&2, P.I32>, +qt: List<&2, P.I32>, +tq: P.U64, +planes: List<&2, U32>, +pw: P.U64, +ph: P.U64, +poff: P.U64, +_fuel_30: Nat, +gby: P.U64, +_fuel_28: Nat) -> Bool:
  match cond:
    case True{}:
      +bi = P.U64.add(P.U64.add(boff, P.U64.mul(by, gbx)), bx)
      idct_component.if_33(Bool.not(idct_block_dequant(coeffs, P.U64.mul(bi, {P.U64{0, 64} : P.U64}), qt, P.U64.mul(tq, {P.U64{0, 64} : P.U64}), planes, pw, ph, poff, P.U64.mul(bx, {P.U64{0, 8} : P.U64}), P.U64.mul(by, {P.U64{0, 8} : P.U64}))), bx, gbx, _fuel_30, pw, by, ph, boff, coeffs, qt, tq, planes, poff, gby, _fuel_28)
    case False{}:
      +bx = P.U64.add(bx, {P.U64{0, 1} : P.U64})
      idct_component.while_30(_fuel_30, P.U64.is_lt(bx, gbx), bx, gbx, pw, by, ph, boff, coeffs, qt, tq, planes, poff, gby, _fuel_28)

@unsafe def idct_component.while_30(_fuel_30: Nat, _cond: Bool, +bx: P.U64, +gbx: P.U64, +pw: P.U64, +by: P.U64, +ph: P.U64, +boff: P.U64, +coeffs: List<&2, P.I32>, +qt: List<&2, P.I32>, +tq: P.U64, +planes: List<&2, U32>, +poff: P.U64, +gby: P.U64, +_fuel_28: Nat) -> Bool:
  match _fuel_30 _cond:
    case 0n _:
      idct_component.while_exit_31(bx, gbx, pw, by, ph, boff, coeffs, qt, tq, planes, poff, gby, _fuel_28)
    case 1n+_ False{}:
      idct_component.while_exit_31(bx, gbx, pw, by, ph, boff, coeffs, qt, tq, planes, poff, gby, _fuel_28)
    case 1n+_fuel_30 True{}:
      idct_component.if_32((P.U64.is_lt(P.U64.mul(bx, {P.U64{0, 8} : P.U64}), pw) && P.U64.is_lt(P.U64.mul(by, {P.U64{0, 8} : P.U64}), ph)), boff, by, gbx, bx, coeffs, qt, tq, planes, pw, ph, poff, _fuel_30, gby, _fuel_28)

@unsafe def idct_component.while_28(_fuel_28: Nat, _cond: Bool, +by: P.U64, +gby: P.U64, +gbx: P.U64, +pw: P.U64, +ph: P.U64, +boff: P.U64, +coeffs: List<&2, P.I32>, +qt: List<&2, P.I32>, +tq: P.U64, +planes: List<&2, U32>, +poff: P.U64) -> Bool:
  match _fuel_28 _cond:
    case 0n _:
      idct_component.while_exit_29(by, gby, gbx, pw, ph, boff, coeffs, qt, tq, planes, poff)
    case 1n+_ False{}:
      idct_component.while_exit_29(by, gby, gbx, pw, ph, boff, coeffs, qt, tq, planes, poff)
    case 1n+_fuel_28 True{}:
      +bx = {P.U64{0, 0} : P.U64}
      idct_component.while_30(U32.to_nat(65536), P.U64.is_lt(bx, gbx), bx, gbx, pw, by, ph, boff, coeffs, qt, tq, planes, poff, gby, _fuel_28)

def idct_component.if_27(cond: Bool, +gby: P.U64, +gbx: P.U64, +pw: P.U64, +ph: P.U64, +boff: P.U64, +coeffs: List<&2, P.I32>, +qt: List<&2, P.I32>, +tq: P.U64, +planes: List<&2, U32>, +poff: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +by = {P.U64{0, 0} : P.U64}
      idct_component.while_28(U32.to_nat(65536), P.U64.is_lt(by, gby), by, gby, gbx, pw, ph, boff, coeffs, qt, tq, planes, poff)

def idct_component.if_26(cond: Bool, +meta: List<&2, P.I32>, +base: P.U64, +planes: List<&2, U32>, +coeffs: List<&2, P.I32>, +qt: List<&2, P.I32>, +tq: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +pw = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_CW())))))
      +ph = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_CH())))))
      +gbx = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_GBX())))))
      +gby = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_GBY())))))
      +poff = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_POFF())))))
      +boff = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_BOFF())))))
      idct_component.if_27(P.U64.is_gt(P.U64.add(P.U64.mul(pw, ph), poff), P.U64.from_u32(P.List.len_u32(U32, planes))), gby, gbx, pw, ph, boff, coeffs, qt, tq, planes, poff)

def idct_component(+meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +c: P.U64) -> Bool:
  +base = P.U64.mul(c, M_jmeta.M_STRIDE())
  +tq = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_TQ())))))
  idct_component.if_26(P.U64.is_ge(tq, {P.U64{0, 4} : P.U64}), meta, base, planes, coeffs, qt, tq)

def idct_all_planes.while_exit_37(+c: P.U64, +nf: P.U64, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def idct_all_planes.if_38(cond: Bool, +c: P.U64, +nf: P.U64, +_fuel_36: Nat, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +c = P.U64.add(c, {P.U64{0, 1} : P.U64})
      idct_all_planes.while_36(_fuel_36, P.U64.is_lt(c, nf), c, nf, meta, qt, coeffs, planes)

@unsafe def idct_all_planes.while_36(_fuel_36: Nat, _cond: Bool, +c: P.U64, +nf: P.U64, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>) -> Bool:
  match _fuel_36 _cond:
    case 0n _:
      idct_all_planes.while_exit_37(c, nf, meta, qt, coeffs, planes)
    case 1n+_ False{}:
      idct_all_planes.while_exit_37(c, nf, meta, qt, coeffs, planes)
    case 1n+_fuel_36 True{}:
      idct_all_planes.if_38(Bool.not(idct_component(meta, qt, coeffs, planes, c)), c, nf, _fuel_36, meta, qt, coeffs, planes)

def idct_all_planes.if_35(cond: Bool, +nf: P.U64, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +c = {P.U64{0, 0} : P.U64}
      idct_all_planes.while_36(U32.to_nat(65536), P.U64.is_lt(c, nf), c, nf, meta, qt, coeffs, planes)

def idct_all_planes.if_34(cond: Bool, +coeffs: List<&2, P.I32>, +meta: List<&2, P.I32>, +nf: P.U64, +qt: List<&2, P.I32>, +planes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      idct_all_planes.if_35((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, coeffs)), {P.U64{0, 64} : P.U64}) || P.U64.is_gt(P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_BLOCKS())))), P.U64.div(P.U64.from_u32(P.List.len_u32(P.I32, coeffs)), {P.U64{0, 64} : P.U64}))), nf, meta, qt, coeffs, planes)

def idct_all_planes(+meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>) -> Bool:
  +nf = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NCOMP()))))
  +total = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_PLANE()))))
  idct_all_planes.if_34(((((P.U64.is_lt(nf, {P.U64{0, 1} : P.U64}) || P.U64.is_gt(nf, {P.U64{0, 4} : P.U64})) || P.U64.is_gt(total, P.U64.from_u32(P.List.len_u32(U32, planes)))) || P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_W())), P.I32.from_u32(0))) || P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_H())), P.I32.from_u32(0))), coeffs, meta, nf, qt, planes)
