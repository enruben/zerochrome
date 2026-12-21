import Base
import ../../rt/prim.bend as P

def AA_SUBSCANLINES() -> P.I64:
  {P.I64{0, 16} : P.I64}

def AA_ROW_FULL() -> P.I64:
  {P.I64{0, 1048576} : P.I64}

def clamp_coord.if_2(cond: Bool, +hi: P.I64, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      hi
    case False{}:
      v

def clamp_coord.if_1(cond: Bool, +lo: P.I64, +v: P.I64, +hi: P.I64) -> P.I64:
  match cond:
    case True{}:
      lo
    case False{}:
      clamp_coord.if_2(P.I64.is_gt(v, hi), hi, v)

def clamp_coord(+v: P.I64, +lo: P.I64, +hi: P.I64) -> P.I64:
  clamp_coord.if_1(P.I64.is_lt(v, lo), lo, v, hi)

def edge_cross.if_5(cond: Bool, +count: U32, +y1: P.I64, +y0: P.I64, +x0: P.I64, +sy: P.I64, +x1: P.I64, cross_x: P.Buf, +idx: P.U64, cross_dir: P.Buf, +up: Bool) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +dy = P.I64.sub(y1, y0)
      +x = P.I64.add(x0, P.I64.div(P.I64.mul(P.I64.sub(sy, y0), P.I64.sub(x1, x0)), dy))
      (count + {1 : U32} : U32)

def edge_cross.if_4(cond: Bool, +count: U32, cross_x: P.Buf, cross_dir: P.Buf, +y1: P.I64, +y0: P.I64, +x0: P.I64, +sy: P.I64, +x1: P.I64, +up: Bool) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +idx = P.U64.from_u32(count)
      edge_cross.if_5((P.U64.is_ge(idx, P.U64{0, 0}) || P.U64.is_ge(idx, P.U64{0, 0})), count, y1, y0, x0, sy, x1, cross_x, idx, cross_dir, up)

def edge_cross.if_3(cond: Bool, +count: U32, +y0: P.I64, +sy: P.I64, +y1: P.I64, cross_x: P.Buf, cross_dir: P.Buf, +x0: P.I64, +x1: P.I64) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +up = (P.I64.is_le(y0, sy) && P.I64.is_lt(sy, y1))
      +down = (P.I64.is_le(y1, sy) && P.I64.is_lt(sy, y0))
      edge_cross.if_4((Bool.not(up) && Bool.not(down)), count, cross_x, cross_dir, y1, y0, x0, sy, x1, up)

def edge_cross(+x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf, +count: U32) -> U32:
  edge_cross.if_3(P.I64.is_eq(y0, y1), count, y0, sy, y1, cross_x, cross_dir, x0, x1)

def gather_crossings.while_exit_7(+c: U32, +contour_count: U32, +poly_starts: List<&2, U32>, +count: U32, +poly_count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf) -> U32:
  count

def gather_crossings.if_9(cond: Bool, +poly_starts: List<&2, U32>, +c: U32, +poly_count: U32) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(poly_starts, P.U64.to_u32(P.U64.from_u32((c + {1 : U32} : U32))))
    case False{}:
      poly_count

@unsafe def gather_crossings.while_exit_13(+j: P.U64, +end: P.U64, +start: P.U64, +count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf, +c: U32, +contour_count: U32, +_fuel_6: Nat, +poly_starts: List<&2, U32>, +poly_count: U32) -> U32:
  +c = (c + {1 : U32} : U32)
  gather_crossings.while_6(_fuel_6, U32.is_lt(c, contour_count), c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)

def gather_crossings.if_14(cond: Bool, +j: P.U64, +start: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(j, {P.U64{0, 1} : P.U64})
    case False{}:
      start

def gather_crossings.while_12(_fuel_12: Nat, _cond: Bool, +j: P.U64, +end: P.U64, +start: P.U64, +count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf, +c: U32, +contour_count: U32, +_fuel_6: Nat, +poly_starts: List<&2, U32>, +poly_count: U32) -> U32:
  match _fuel_12 _cond:
    case 0n _:
      gather_crossings.while_exit_13(j, end, start, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_6, poly_starts, poly_count)
    case 1n+_ False{}:
      gather_crossings.while_exit_13(j, end, start, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_6, poly_starts, poly_count)
    case 1n+_fuel_12 True{}:
      +k = gather_crossings.if_14(P.U64.is_lt(P.U64.add(j, {P.U64{0, 1} : P.U64}), end), j, start)
      +count = edge_cross(P.List.get_i64(poly_x, P.U64.to_u32(j)), P.List.get_i64(poly_y, P.U64.to_u32(j)), P.List.get_i64(poly_x, P.U64.to_u32(k)), P.List.get_i64(poly_y, P.U64.to_u32(k)), sy, cross_x, cross_dir, count)
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      gather_crossings.while_12(_fuel_12, P.U64.is_lt(j, end), j, end, start, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_6, poly_starts, poly_count)

@unsafe def gather_crossings.if_11(cond: Bool, +start: P.U64, +end: P.U64, +count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf, +c: U32, +contour_count: U32, +_fuel_6: Nat, +poly_starts: List<&2, U32>, +poly_count: U32) -> U32:
  match cond:
    case True{}:
      +j = start
      gather_crossings.while_12(U32.to_nat(65536), P.U64.is_lt(j, end), j, end, start, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_6, poly_starts, poly_count)
    case False{}:
      +c = (c + {1 : U32} : U32)
      gather_crossings.while_6(_fuel_6, U32.is_lt(c, contour_count), c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)

@unsafe def gather_crossings.if_10(cond: Bool, +ps: U32, +pe: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +count: U32, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf, +c: U32, +contour_count: U32, +_fuel_6: Nat, +poly_starts: List<&2, U32>, +poly_count: U32) -> U32:
  match cond:
    case True{}:
      +start = P.U64.from_u32(ps)
      +end = P.U64.from_u32(pe)
      gather_crossings.if_11((P.U64.is_le(end, P.U64.from_u32(P.List.len_u32(P.I64, poly_x))) && P.U64.is_le(end, P.U64.from_u32(P.List.len_u32(P.I64, poly_y)))), start, end, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_6, poly_starts, poly_count)
    case False{}:
      +c = (c + {1 : U32} : U32)
      gather_crossings.while_6(_fuel_6, U32.is_lt(c, contour_count), c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)

def gather_crossings.if_8(cond: Bool, +count: U32, +poly_starts: List<&2, U32>, +c: U32, +contour_count: U32, +poly_count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf, +_fuel_6: Nat) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +ps = P.List.get_u32(poly_starts, P.U64.to_u32(P.U64.from_u32(c)))
      +pe = gather_crossings.if_9((U32.is_lt((c + {1 : U32} : U32), contour_count) && P.U64.is_lt(P.U64.from_u32((c + {1 : U32} : U32)), P.U64.from_u32(P.List.len_u32(U32, poly_starts)))), poly_starts, c, poly_count)
      gather_crossings.if_10((U32.is_lt(ps, pe) && U32.is_le(pe, poly_count)), ps, pe, poly_x, poly_y, count, sy, cross_x, cross_dir, c, contour_count, _fuel_6, poly_starts, poly_count)

@unsafe def gather_crossings.while_6(_fuel_6: Nat, _cond: Bool, +c: U32, +contour_count: U32, +poly_starts: List<&2, U32>, +count: U32, +poly_count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf) -> U32:
  match _fuel_6 _cond:
    case 0n _:
      gather_crossings.while_exit_7(c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)
    case 1n+_ False{}:
      gather_crossings.while_exit_7(c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)
    case 1n+_fuel_6 True{}:
      gather_crossings.if_8(P.U64.is_ge(P.U64.from_u32(c), P.U64.from_u32(P.List.len_u32(U32, poly_starts))), count, poly_starts, c, contour_count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir, _fuel_6)

def gather_crossings(+poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, +sy: P.I64, cross_x: P.Buf, cross_dir: P.Buf) -> U32:
  +count = {0 : U32}
  +c = {0 : U32}
  gather_crossings.while_6(U32.to_nat(65536), U32.is_lt(c, contour_count), c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)

def sort_crossings.while_exit_17(+i: P.U64, +n: U32, cross_x: P.Buf, cross_dir: P.Buf) -> Unit:
  Unit{}

@unsafe def sort_crossings.while_exit_19(+j: P.U64, cross_x: P.Buf, +key_x: U32, cross_dir: P.Buf, +key_d: U32, +i: P.U64, +n: U32, +_fuel_16: Nat) -> Unit:
  +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
  sort_crossings.while_16(_fuel_16, P.U64.is_lt(i, P.U64.from_u32(n)), i, n, cross_x, cross_dir)

def sort_crossings.while_18(_fuel_18: Nat, _cond: Bool, +j: P.U64, cross_x: P.Buf, +key_x: U32, cross_dir: P.Buf, +key_d: U32, +i: P.U64, +n: U32, +_fuel_16: Nat) -> Unit:
  match _fuel_18 _cond:
    case 0n _:
      sort_crossings.while_exit_19(j, cross_x, key_x, cross_dir, key_d, i, n, _fuel_16)
    case 1n+_ False{}:
      sort_crossings.while_exit_19(j, cross_x, key_x, cross_dir, key_d, i, n, _fuel_16)
    case 1n+_fuel_18 True{}:
      +j = P.U64.sub(j, {P.U64{0, 1} : P.U64})
      sort_crossings.while_18(_fuel_18, (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && U32.is_gt(0, key_x)), j, cross_x, key_x, cross_dir, key_d, i, n, _fuel_16)

@unsafe def sort_crossings.while_16(_fuel_16: Nat, _cond: Bool, +i: P.U64, +n: U32, cross_x: P.Buf, cross_dir: P.Buf) -> Unit:
  match _fuel_16 _cond:
    case 0n _:
      sort_crossings.while_exit_17(i, n, cross_x, cross_dir)
    case 1n+_ False{}:
      sort_crossings.while_exit_17(i, n, cross_x, cross_dir)
    case 1n+_fuel_16 True{}:
      +key_x = 0
      +key_d = 0
      +j = i
      sort_crossings.while_18(U32.to_nat(65536), (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && U32.is_gt(0, key_x)), j, cross_x, key_x, cross_dir, key_d, i, n, _fuel_16)

def sort_crossings.if_15(cond: Bool, +n: U32, cross_x: P.Buf, cross_dir: P.Buf) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +i = {P.U64{0, 1} : P.U64}
      sort_crossings.while_16(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(n)), i, n, cross_x, cross_dir)

def sort_crossings(cross_x: P.Buf, cross_dir: P.Buf, +n: U32) -> Unit:
  sort_crossings.if_15(((U32.is_le(n, {1 : U32}) || P.U64.is_gt(P.U64.from_u32(n), P.U64{0, 0})) || P.U64.is_gt(P.U64.from_u32(n), P.U64{0, 0})), n, cross_x, cross_dir)

def add_span.while_exit_26(+p: P.U64, +last: P.U64, acc: P.Buf, +xb: P.I64) -> Unit:
  Unit{}

def add_span.while_25(_fuel_25: Nat, _cond: Bool, +p: P.U64, +last: P.U64, acc: P.Buf, +xb: P.I64) -> Unit:
  match _fuel_25 _cond:
    case 0n _:
      add_span.while_exit_26(p, last, acc, xb)
    case 1n+_ False{}:
      add_span.while_exit_26(p, last, acc, xb)
    case 1n+_fuel_25 True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      add_span.while_25(_fuel_25, P.U64.is_lt(p, last), p, last, acc, xb)

def add_span.if_24(cond: Bool, acc: P.Buf, +first: P.U64, +xb: P.I64, +xa: P.I64, +last: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +p = P.U64.add(first, {P.U64{0, 1} : P.U64})
      add_span.while_25(U32.to_nat(65536), P.U64.is_lt(p, last), p, last, acc, xb)

def add_span.if_23(cond: Bool, +first: P.U64, +last: P.U64, acc: P.Buf, +xb: P.I64, +xa: P.I64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      add_span.if_24(P.U64.is_eq(first, last), acc, first, xb, xa, last)

def add_span.while_exit_30(+p: P.U64, +last: P.U64, acc: P.Buf, +xb: P.I64) -> Unit:
  Unit{}

def add_span.while_29(_fuel_29: Nat, _cond: Bool, +p: P.U64, +last: P.U64, acc: P.Buf, +xb: P.I64) -> Unit:
  match _fuel_29 _cond:
    case 0n _:
      add_span.while_exit_30(p, last, acc, xb)
    case 1n+_ False{}:
      add_span.while_exit_30(p, last, acc, xb)
    case 1n+_fuel_29 True{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      add_span.while_29(_fuel_29, P.U64.is_lt(p, last), p, last, acc, xb)

def add_span.if_28(cond: Bool, acc: P.Buf, +first: P.U64, +xb: P.I64, +xa: P.I64, +last: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +p = P.U64.add(first, {P.U64{0, 1} : P.U64})
      add_span.while_29(U32.to_nat(65536), P.U64.is_lt(p, last), p, last, acc, xb)

def add_span.if_27(cond: Bool, +first: P.U64, +last: P.U64, acc: P.Buf, +xb: P.I64, +xa: P.I64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      add_span.if_28(P.U64.is_eq(first, last), acc, first, xb, xa, last)

def add_span.if_22(cond: Bool, +last: P.U64, +width: P.U64, +first: P.U64, acc: P.Buf, +xb: P.I64, +xa: P.I64) -> Unit:
  match cond:
    case True{}:
      +last = P.U64.sub(width, {P.U64{0, 1} : P.U64})
      add_span.if_23(P.U64.is_ge(first, width), first, last, acc, xb, xa)
    case False{}:
      add_span.if_27(P.U64.is_ge(first, width), first, last, acc, xb, xa)

def add_span.if_21(cond: Bool, +xa: P.I64, +xb: P.I64, +width: P.U64, acc: P.Buf) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +first = P.I64.to_u64(P.I64.sar(xa, {16 : U32}))
      +last = P.I64.to_u64(P.I64.sar(P.I64.sub(xb, {P.I64{0, 1} : P.I64}), {16 : U32}))
      add_span.if_22(P.U64.is_ge(last, width), last, width, first, acc, xb, xa)

def add_span.if_20(cond: Bool, +width: P.U64, +xa_in: P.I64, +xb_in: P.I64, acc: P.Buf) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +max_x = P.I64.shl(P.I64.from_u64(width), {16 : U32})
      +xa = clamp_coord(xa_in, {P.I64{0, 0} : P.I64}, max_x)
      +xb = clamp_coord(xb_in, {P.I64{0, 0} : P.I64}, max_x)
      add_span.if_21(P.I64.is_le(xb, xa), xa, xb, width, acc)

def add_span(acc: P.Buf, +width: P.U64, +xa_in: P.I64, +xb_in: P.I64) -> Unit:
  add_span.if_20((P.U64.is_eq(width, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64{0, 0}, width)), width, xa_in, xb_in, acc)

def sweep_crossings.while_exit_33(+k: P.U64, +n: U32, cross_dir: P.Buf, +winding: P.I32, cross_x: P.Buf, acc: P.Buf, +width: P.U64) -> Unit:
  Unit{}

@unsafe def sweep_crossings.if_36(cond: Bool, acc: P.Buf, +width: P.U64, +xa: U32, +xb: U32, +k: P.U64, +n: U32, +_fuel_32: Nat, cross_dir: P.Buf, +winding: P.I32, cross_x: P.Buf) -> Unit:
  match cond:
    case True{}:
      _ = add_span(acc, width, xa, xb)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_32(_fuel_32, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_32(_fuel_32, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

@unsafe def sweep_crossings.if_35(cond: Bool, cross_x: P.Buf, +k: P.U64, acc: P.Buf, +width: P.U64, +n: U32, +_fuel_32: Nat, cross_dir: P.Buf, +winding: P.I32) -> Unit:
  match cond:
    case True{}:
      +xa = 0
      +xb = 0
      sweep_crossings.if_36(U32.is_gt(xb, xa), acc, width, xa, xb, k, n, _fuel_32, cross_dir, winding, cross_x)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_32(_fuel_32, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

@unsafe def sweep_crossings.if_38(cond: Bool, acc: P.Buf, +width: P.U64, +xa: U32, +xb: U32, +k: P.U64, +n: U32, +_fuel_32: Nat, cross_dir: P.Buf, +winding: P.I32, cross_x: P.Buf) -> Unit:
  match cond:
    case True{}:
      _ = add_span(acc, width, xa, xb)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_32(_fuel_32, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_32(_fuel_32, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

@unsafe def sweep_crossings.if_37(cond: Bool, cross_x: P.Buf, +k: P.U64, acc: P.Buf, +width: P.U64, +n: U32, +_fuel_32: Nat, cross_dir: P.Buf, +winding: P.I32) -> Unit:
  match cond:
    case True{}:
      +xa = 0
      +xb = 0
      sweep_crossings.if_38(U32.is_gt(xb, xa), acc, width, xa, xb, k, n, _fuel_32, cross_dir, winding, cross_x)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_32(_fuel_32, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

def sweep_crossings.if_34(cond: Bool, +winding: P.I32, +k: P.U64, +n: U32, cross_x: P.Buf, acc: P.Buf, +width: P.U64, +_fuel_32: Nat, cross_dir: P.Buf) -> Unit:
  match cond:
    case True{}:
      +winding = P.I32.add(winding, P.I32.from_u32(1))
      sweep_crossings.if_35((P.U64.is_lt(P.U64.add(k, {P.U64{0, 1} : P.U64}), P.U64.from_u32(n)) && P.I32.is_ne(winding, P.I32.from_u32(0))), cross_x, k, acc, width, n, _fuel_32, cross_dir, winding)
    case False{}:
      +winding = P.I32.sub(winding, P.I32.from_u32(1))
      sweep_crossings.if_37((P.U64.is_lt(P.U64.add(k, {P.U64{0, 1} : P.U64}), P.U64.from_u32(n)) && P.I32.is_ne(winding, P.I32.from_u32(0))), cross_x, k, acc, width, n, _fuel_32, cross_dir, winding)

@unsafe def sweep_crossings.while_32(_fuel_32: Nat, _cond: Bool, +k: P.U64, +n: U32, cross_dir: P.Buf, +winding: P.I32, cross_x: P.Buf, acc: P.Buf, +width: P.U64) -> Unit:
  match _fuel_32 _cond:
    case 0n _:
      sweep_crossings.while_exit_33(k, n, cross_dir, winding, cross_x, acc, width)
    case 1n+_ False{}:
      sweep_crossings.while_exit_33(k, n, cross_dir, winding, cross_x, acc, width)
    case 1n+_fuel_32 True{}:
      sweep_crossings.if_34(U32.is_eq(0, {1 : U32}), winding, k, n, cross_x, acc, width, _fuel_32, cross_dir)

def sweep_crossings.if_31(cond: Bool, cross_x: P.Buf, cross_dir: P.Buf, +n: U32, acc: P.Buf, +width: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      _ = sort_crossings(cross_x, cross_dir, n)
      +winding = P.I32.from_u32(0)
      +k = {P.U64{0, 0} : P.U64}
      sweep_crossings.while_32(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

def sweep_crossings(cross_x: P.Buf, cross_dir: P.Buf, +n: U32, acc: P.Buf, +width: P.U64) -> Unit:
  sweep_crossings.if_31(((U32.is_eq(n, {0 : U32}) || P.U64.is_gt(P.U64.from_u32(n), P.U64{0, 0})) || P.U64.is_gt(P.U64.from_u32(n), P.U64{0, 0})), cross_x, cross_dir, n, acc, width)

def zero_row.while_exit_40(+x: P.U64, +width: P.U64, acc: P.Buf) -> Unit:
  Unit{}

def zero_row.while_39(_fuel_39: Nat, _cond: Bool, +x: P.U64, +width: P.U64, acc: P.Buf) -> Unit:
  match _fuel_39 _cond:
    case 0n _:
      zero_row.while_exit_40(x, width, acc)
    case 1n+_ False{}:
      zero_row.while_exit_40(x, width, acc)
    case 1n+_fuel_39 True{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      zero_row.while_39(_fuel_39, (P.U64.is_lt(x, width) && P.U64.is_lt(x, P.U64{0, 0})), x, width, acc)

def zero_row(acc: P.Buf, +width: P.U64) -> Unit:
  +x = {P.U64{0, 0} : P.U64}
  zero_row.while_39(U32.to_nat(65536), (P.U64.is_lt(x, width) && P.U64.is_lt(x, P.U64{0, 0})), x, width, acc)

def resolve_row.while_exit_43(+x: P.U64, +w: P.U64, +acc: List<&2, P.I64>, +row_base: P.U64, out: P.Buf) -> Unit:
  Unit{}

def resolve_row.if_44(cond: Bool, +c: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(c, {P.I64{0, 255} : P.I64}), AA_ROW_FULL())

def resolve_row.while_42(_fuel_42: Nat, _cond: Bool, +x: P.U64, +w: P.U64, +acc: List<&2, P.I64>, +row_base: P.U64, out: P.Buf) -> Unit:
  match _fuel_42 _cond:
    case 0n _:
      resolve_row.while_exit_43(x, w, acc, row_base, out)
    case 1n+_ False{}:
      resolve_row.while_exit_43(x, w, acc, row_base, out)
    case 1n+_fuel_42 True{}:
      +c = P.List.get_i64(acc, P.U64.to_u32(x))
      +a = resolve_row.if_44(P.I64.is_le(c, {P.I64{0, 0} : P.I64}), c)
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      resolve_row.while_42(_fuel_42, ((P.U64.is_lt(x, w) && P.U64.is_lt(x, P.U64.from_u32(P.List.len_u32(P.I64, acc)))) && P.U64.is_lt(P.U64.add(row_base, x), P.U64{0, 0})), x, w, acc, row_base, out)

def resolve_row.if_41(cond: Bool, +y: U32, +w: P.U64, +acc: List<&2, P.I64>, out: P.Buf) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +row_base = P.U64.mul(P.U64.from_u32(y), w)
      +x = {P.U64{0, 0} : P.U64}
      resolve_row.while_42(U32.to_nat(65536), ((P.U64.is_lt(x, w) && P.U64.is_lt(x, P.U64.from_u32(P.List.len_u32(P.I64, acc)))) && P.U64.is_lt(P.U64.add(row_base, x), P.U64{0, 0})), x, w, acc, row_base, out)

def resolve_row(out: P.Buf, +acc: List<&2, P.I64>, +y: U32, +w: P.U64) -> Unit:
  resolve_row.if_41((P.U64.is_eq(w, {P.U64{0, 0} : P.U64}) || U32.is_gt(y, {1048575 : U32})), y, w, acc, out)

def aa_fill_alpha.while_exit_49(+y: U32, +height: U32, row_acc: P.Buf, +w: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, cross_x: P.Buf, cross_dir: P.Buf, out: P.Buf) -> Bool:
  {True{} : Bool}

@unsafe def aa_fill_alpha.while_exit_51(+s: U32, +y: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, cross_x: P.Buf, cross_dir: P.Buf, row_acc: P.Buf, +w: P.U64, out: P.Buf, +height: U32, +_fuel_48: Nat) -> Bool:
  _ = resolve_row(out, row_acc, y, w)
  +y = (y + {1 : U32} : U32)
  aa_fill_alpha.while_48(_fuel_48, U32.is_lt(y, height), y, height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)

def aa_fill_alpha.while_50(_fuel_50: Nat, _cond: Bool, +s: U32, +y: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, cross_x: P.Buf, cross_dir: P.Buf, row_acc: P.Buf, +w: P.U64, out: P.Buf, +height: U32, +_fuel_48: Nat) -> Bool:
  match _fuel_50 _cond:
    case 0n _:
      aa_fill_alpha.while_exit_51(s, y, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, row_acc, w, out, height, _fuel_48)
    case 1n+_ False{}:
      aa_fill_alpha.while_exit_51(s, y, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, row_acc, w, out, height, _fuel_48)
    case 1n+_fuel_50 True{}:
      +sy = P.I64.add(P.I64.add(P.I64.shl(P.I64.from_u32(y), {16 : U32}), P.I64.mul(P.I64.from_u32(s), {P.I64{0, 4096} : P.I64})), {P.I64{0, 2048} : P.I64})
      +n = gather_crossings(poly_x, poly_y, poly_starts, contour_count, poly_count, sy, cross_x, cross_dir)
      _ = sweep_crossings(cross_x, cross_dir, n, row_acc, w)
      +s = (s + {1 : U32} : U32)
      aa_fill_alpha.while_50(_fuel_50, U32.is_lt(s, P.I64.to_u32(AA_SUBSCANLINES())), s, y, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, row_acc, w, out, height, _fuel_48)

@unsafe def aa_fill_alpha.while_48(_fuel_48: Nat, _cond: Bool, +y: U32, +height: U32, row_acc: P.Buf, +w: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, cross_x: P.Buf, cross_dir: P.Buf, out: P.Buf) -> Bool:
  match _fuel_48 _cond:
    case 0n _:
      aa_fill_alpha.while_exit_49(y, height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)
    case 1n+_ False{}:
      aa_fill_alpha.while_exit_49(y, height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)
    case 1n+_fuel_48 True{}:
      _ = zero_row(row_acc, w)
      +s = {0 : U32}
      aa_fill_alpha.while_50(U32.to_nat(65536), U32.is_lt(s, P.I64.to_u32(AA_SUBSCANLINES())), s, y, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, row_acc, w, out, height, _fuel_48)

def aa_fill_alpha.if_47(cond: Bool, +height: U32, row_acc: P.Buf, +w: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, cross_x: P.Buf, cross_dir: P.Buf, out: P.Buf) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +y = {0 : U32}
      aa_fill_alpha.while_48(U32.to_nat(65536), U32.is_lt(y, height), y, height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)

def aa_fill_alpha.if_46(cond: Bool, out: P.Buf, +w: P.U64, +h: P.U64, row_acc: P.Buf, cross_x: P.Buf, cross_dir: P.Buf, +height: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      aa_fill_alpha.if_47((((P.U64.is_lt(P.U64{0, 0}, P.U64.mul(w, h)) || P.U64.is_lt(P.U64{0, 0}, w)) || P.U64.is_eq(P.U64{0, 0}, {P.U64{0, 0} : P.U64})) || P.U64.is_eq(P.U64{0, 0}, {P.U64{0, 0} : P.U64})), height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)

def aa_fill_alpha.if_45(cond: Bool, +width: U32, +height: U32, out: P.Buf, row_acc: P.Buf, cross_x: P.Buf, cross_dir: P.Buf, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +w = P.U64.from_u32(width)
      +h = P.U64.from_u32(height)
      aa_fill_alpha.if_46((P.U64.is_gt(w, {P.U64{0, 1048576} : P.U64}) || P.U64.is_gt(h, {P.U64{0, 1048576} : P.U64})), out, w, h, row_acc, cross_x, cross_dir, height, poly_x, poly_y, poly_starts, contour_count, poly_count)

def aa_fill_alpha(out: P.Buf, +width: U32, +height: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +poly_count: U32, +contour_count: U32, cross_x: P.Buf, cross_dir: P.Buf, row_acc: P.Buf) -> Bool:
  aa_fill_alpha.if_45((U32.is_eq(width, {0 : U32}) || U32.is_eq(height, {0 : U32})), width, height, out, row_acc, cross_x, cross_dir, poly_x, poly_y, poly_starts, contour_count, poly_count)

def alpha_to_rgba.while_exit_54(+i: P.U64, +alpha: List<&2, U32>, out_rgba: P.Buf, +r: U32, +g: U32, +b: U32) -> Bool:
  {True{} : Bool}

def alpha_to_rgba.while_53(_fuel_53: Nat, _cond: Bool, +i: P.U64, +alpha: List<&2, U32>, out_rgba: P.Buf, +r: U32, +g: U32, +b: U32) -> Bool:
  match _fuel_53 _cond:
    case 0n _:
      alpha_to_rgba.while_exit_54(i, alpha, out_rgba, r, g, b)
    case 1n+_ False{}:
      alpha_to_rgba.while_exit_54(i, alpha, out_rgba, r, g, b)
    case 1n+_fuel_53 True{}:
      +a = P.List.get_u32(alpha, P.U64.to_u32(i))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      alpha_to_rgba.while_53(_fuel_53, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, alpha))), i, alpha, out_rgba, r, g, b)

def alpha_to_rgba.if_52(cond: Bool, +alpha: List<&2, U32>, out_rgba: P.Buf, +r: U32, +g: U32, +b: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      alpha_to_rgba.while_53(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, alpha))), i, alpha, out_rgba, r, g, b)

def alpha_to_rgba(out_rgba: P.Buf, +alpha: List<&2, U32>, +r: U32, +g: U32, +b: U32) -> Bool:
  alpha_to_rgba.if_52((P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, alpha)), {P.U64{0, 1073741823} : P.U64}) || P.U64.is_lt(P.U64{0, 0}, P.U64.mul(P.U64.from_u32(P.List.len_u32(U32, alpha)), {P.U64{0, 4} : P.U64}))), alpha, out_rgba, r, g, b)
