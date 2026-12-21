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

def edge_cross.if_6(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def edge_cross.if_5(cond: Bool, +count: U32, +y1: P.I64, +y0: P.I64, +x0: P.I64, +sy: P.I64, +x1: P.I64, +cross_x: List<&2, P.I64>, +idx: P.U64, +cross_dir: List<&2, U32>, +up: Bool) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +dy = P.I64.sub(y1, y0)
      +x = P.I64.add(x0, P.I64.div(P.I64.mul(P.I64.sub(sy, y0), P.I64.sub(x1, x0)), dy))
      +cross_x = P.List.set_at(P.I64, cross_x, U32.to_nat(P.U64.to_u32(idx)), x)
      +cross_dir = P.List.set_at(U32, cross_dir, U32.to_nat(P.U64.to_u32(idx)), edge_cross.if_6(up))
      (count + {1 : U32} : U32)

def edge_cross.if_4(cond: Bool, +count: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +y1: P.I64, +y0: P.I64, +x0: P.I64, +sy: P.I64, +x1: P.I64, +up: Bool) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +idx = P.U64.from_u32(count)
      edge_cross.if_5((P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I64, cross_x))) || P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(U32, cross_dir)))), count, y1, y0, x0, sy, x1, cross_x, idx, cross_dir, up)

def edge_cross.if_3(cond: Bool, +count: U32, +y0: P.I64, +sy: P.I64, +y1: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +x0: P.I64, +x1: P.I64) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +up = (P.I64.is_le(y0, sy) && P.I64.is_lt(sy, y1))
      +down = (P.I64.is_le(y1, sy) && P.I64.is_lt(sy, y0))
      edge_cross.if_4((Bool.not(up) && Bool.not(down)), count, cross_x, cross_dir, y1, y0, x0, sy, x1, up)

def edge_cross(+x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +count: U32) -> U32:
  edge_cross.if_3(P.I64.is_eq(y0, y1), count, y0, sy, y1, cross_x, cross_dir, x0, x1)

def gather_crossings.while_exit_8(+c: U32, +contour_count: U32, +poly_starts: List<&2, U32>, +count: U32, +poly_count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>) -> U32:
  count

def gather_crossings.if_10(cond: Bool, +poly_starts: List<&2, U32>, +c: U32, +poly_count: U32) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(poly_starts, P.U64.to_u32(P.U64.from_u32((c + {1 : U32} : U32))))
    case False{}:
      poly_count

@unsafe def gather_crossings.while_exit_14(+j: P.U64, +end: P.U64, +start: P.U64, +count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +c: U32, +contour_count: U32, +_fuel_7: Nat, +poly_starts: List<&2, U32>, +poly_count: U32) -> U32:
  +c = (c + {1 : U32} : U32)
  gather_crossings.while_7(_fuel_7, U32.is_lt(c, contour_count), c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)

def gather_crossings.if_15(cond: Bool, +j: P.U64, +start: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(j, {P.U64{0, 1} : P.U64})
    case False{}:
      start

def gather_crossings.while_13(_fuel_13: Nat, _cond: Bool, +j: P.U64, +end: P.U64, +start: P.U64, +count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +c: U32, +contour_count: U32, +_fuel_7: Nat, +poly_starts: List<&2, U32>, +poly_count: U32) -> U32:
  match _fuel_13 _cond:
    case 0n _:
      gather_crossings.while_exit_14(j, end, start, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_7, poly_starts, poly_count)
    case 1n+_ False{}:
      gather_crossings.while_exit_14(j, end, start, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_7, poly_starts, poly_count)
    case 1n+_fuel_13 True{}:
      +k = gather_crossings.if_15(P.U64.is_lt(P.U64.add(j, {P.U64{0, 1} : P.U64}), end), j, start)
      +count = edge_cross(P.List.get_i64(poly_x, P.U64.to_u32(j)), P.List.get_i64(poly_y, P.U64.to_u32(j)), P.List.get_i64(poly_x, P.U64.to_u32(k)), P.List.get_i64(poly_y, P.U64.to_u32(k)), sy, cross_x, cross_dir, count)
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      gather_crossings.while_13(_fuel_13, P.U64.is_lt(j, end), j, end, start, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_7, poly_starts, poly_count)

@unsafe def gather_crossings.if_12(cond: Bool, +start: P.U64, +end: P.U64, +count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +c: U32, +contour_count: U32, +_fuel_7: Nat, +poly_starts: List<&2, U32>, +poly_count: U32) -> U32:
  match cond:
    case True{}:
      +j = start
      gather_crossings.while_13(U32.to_nat(65536), P.U64.is_lt(j, end), j, end, start, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_7, poly_starts, poly_count)
    case False{}:
      +c = (c + {1 : U32} : U32)
      gather_crossings.while_7(_fuel_7, U32.is_lt(c, contour_count), c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)

@unsafe def gather_crossings.if_11(cond: Bool, +ps: U32, +pe: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +count: U32, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +c: U32, +contour_count: U32, +_fuel_7: Nat, +poly_starts: List<&2, U32>, +poly_count: U32) -> U32:
  match cond:
    case True{}:
      +start = P.U64.from_u32(ps)
      +end = P.U64.from_u32(pe)
      gather_crossings.if_12((P.U64.is_le(end, P.U64.from_u32(P.List.len_u32(P.I64, poly_x))) && P.U64.is_le(end, P.U64.from_u32(P.List.len_u32(P.I64, poly_y)))), start, end, count, poly_x, poly_y, sy, cross_x, cross_dir, c, contour_count, _fuel_7, poly_starts, poly_count)
    case False{}:
      +c = (c + {1 : U32} : U32)
      gather_crossings.while_7(_fuel_7, U32.is_lt(c, contour_count), c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)

def gather_crossings.if_9(cond: Bool, +count: U32, +poly_starts: List<&2, U32>, +c: U32, +contour_count: U32, +poly_count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +_fuel_7: Nat) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +ps = P.List.get_u32(poly_starts, P.U64.to_u32(P.U64.from_u32(c)))
      +pe = gather_crossings.if_10((U32.is_lt((c + {1 : U32} : U32), contour_count) && P.U64.is_lt(P.U64.from_u32((c + {1 : U32} : U32)), P.U64.from_u32(P.List.len_u32(U32, poly_starts)))), poly_starts, c, poly_count)
      gather_crossings.if_11((U32.is_lt(ps, pe) && U32.is_le(pe, poly_count)), ps, pe, poly_x, poly_y, count, sy, cross_x, cross_dir, c, contour_count, _fuel_7, poly_starts, poly_count)

@unsafe def gather_crossings.while_7(_fuel_7: Nat, _cond: Bool, +c: U32, +contour_count: U32, +poly_starts: List<&2, U32>, +count: U32, +poly_count: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>) -> U32:
  match _fuel_7 _cond:
    case 0n _:
      gather_crossings.while_exit_8(c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)
    case 1n+_ False{}:
      gather_crossings.while_exit_8(c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)
    case 1n+_fuel_7 True{}:
      gather_crossings.if_9(P.U64.is_ge(P.U64.from_u32(c), P.U64.from_u32(P.List.len_u32(U32, poly_starts))), count, poly_starts, c, contour_count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir, _fuel_7)

def gather_crossings(+poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, +sy: P.I64, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>) -> U32:
  +count = {0 : U32}
  +c = {0 : U32}
  gather_crossings.while_7(U32.to_nat(65536), U32.is_lt(c, contour_count), c, contour_count, poly_starts, count, poly_count, poly_x, poly_y, sy, cross_x, cross_dir)

def sort_crossings.while_exit_18(+i: P.U64, +n: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def sort_crossings.while_exit_20(+j: P.U64, +cross_x: List<&2, P.I64>, +key_x: P.I64, +cross_dir: List<&2, U32>, +key_d: U32, +i: P.U64, +n: U32, +_fuel_17: Nat) -> Unit:
  +cross_x = P.List.set_at(P.I64, cross_x, U32.to_nat(P.U64.to_u32(j)), key_x)
  +cross_dir = P.List.set_at(U32, cross_dir, U32.to_nat(P.U64.to_u32(j)), key_d)
  +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
  sort_crossings.while_17(_fuel_17, P.U64.is_lt(i, P.U64.from_u32(n)), i, n, cross_x, cross_dir)

def sort_crossings.while_19(_fuel_19: Nat, _cond: Bool, +j: P.U64, +cross_x: List<&2, P.I64>, +key_x: P.I64, +cross_dir: List<&2, U32>, +key_d: U32, +i: P.U64, +n: U32, +_fuel_17: Nat) -> Unit:
  match _fuel_19 _cond:
    case 0n _:
      sort_crossings.while_exit_20(j, cross_x, key_x, cross_dir, key_d, i, n, _fuel_17)
    case 1n+_ False{}:
      sort_crossings.while_exit_20(j, cross_x, key_x, cross_dir, key_d, i, n, _fuel_17)
    case 1n+_fuel_19 True{}:
      +cross_x = P.List.set_at(P.I64, cross_x, U32.to_nat(P.U64.to_u32(j)), P.List.get_i64(cross_x, P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))))
      +cross_dir = P.List.set_at(U32, cross_dir, U32.to_nat(P.U64.to_u32(j)), P.List.get_u32(cross_dir, P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))))
      +j = P.U64.sub(j, {P.U64{0, 1} : P.U64})
      sort_crossings.while_19(_fuel_19, (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && P.I64.is_gt(P.List.get_i64(cross_x, P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), key_x)), j, cross_x, key_x, cross_dir, key_d, i, n, _fuel_17)

@unsafe def sort_crossings.while_17(_fuel_17: Nat, _cond: Bool, +i: P.U64, +n: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>) -> Unit:
  match _fuel_17 _cond:
    case 0n _:
      sort_crossings.while_exit_18(i, n, cross_x, cross_dir)
    case 1n+_ False{}:
      sort_crossings.while_exit_18(i, n, cross_x, cross_dir)
    case 1n+_fuel_17 True{}:
      +key_x = P.List.get_i64(cross_x, P.U64.to_u32(i))
      +key_d = P.List.get_u32(cross_dir, P.U64.to_u32(i))
      +j = i
      sort_crossings.while_19(U32.to_nat(65536), (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && P.I64.is_gt(P.List.get_i64(cross_x, P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), key_x)), j, cross_x, key_x, cross_dir, key_d, i, n, _fuel_17)

def sort_crossings.if_16(cond: Bool, +n: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +i = {P.U64{0, 1} : P.U64}
      sort_crossings.while_17(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(n)), i, n, cross_x, cross_dir)

def sort_crossings(+cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +n: U32) -> Unit:
  sort_crossings.if_16(((U32.is_le(n, {1 : U32}) || P.U64.is_gt(P.U64.from_u32(n), P.U64.from_u32(P.List.len_u32(P.I64, cross_x)))) || P.U64.is_gt(P.U64.from_u32(n), P.U64.from_u32(P.List.len_u32(U32, cross_dir)))), n, cross_x, cross_dir)

def add_span.while_exit_27(+p: P.U64, +last: P.U64, +acc: List<&2, P.I64>, +xb: P.I64) -> Unit:
  +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(last)), P.I64.add(P.List.get_i64(acc, P.U64.to_u32(last)), P.I64.sub(xb, P.I64.shl(P.I64.from_u64(last), {16 : U32}))))
  Unit{}

def add_span.while_26(_fuel_26: Nat, _cond: Bool, +p: P.U64, +last: P.U64, +acc: List<&2, P.I64>, +xb: P.I64) -> Unit:
  match _fuel_26 _cond:
    case 0n _:
      add_span.while_exit_27(p, last, acc, xb)
    case 1n+_ False{}:
      add_span.while_exit_27(p, last, acc, xb)
    case 1n+_fuel_26 True{}:
      +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(p)), P.I64.add(P.List.get_i64(acc, P.U64.to_u32(p)), {P.I64{0, 65536} : P.I64}))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      add_span.while_26(_fuel_26, P.U64.is_lt(p, last), p, last, acc, xb)

def add_span.if_25(cond: Bool, +acc: List<&2, P.I64>, +first: P.U64, +xb: P.I64, +xa: P.I64, +last: P.U64) -> Unit:
  match cond:
    case True{}:
      +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(first)), P.I64.add(P.List.get_i64(acc, P.U64.to_u32(first)), P.I64.sub(xb, xa)))
      Unit{}
    case False{}:
      +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(first)), P.I64.add(P.List.get_i64(acc, P.U64.to_u32(first)), P.I64.sub(P.I64.shl(P.I64.add(P.I64.from_u64(first), {P.I64{0, 1} : P.I64}), {16 : U32}), xa)))
      +p = P.U64.add(first, {P.U64{0, 1} : P.U64})
      add_span.while_26(U32.to_nat(65536), P.U64.is_lt(p, last), p, last, acc, xb)

def add_span.if_24(cond: Bool, +first: P.U64, +last: P.U64, +acc: List<&2, P.I64>, +xb: P.I64, +xa: P.I64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      add_span.if_25(P.U64.is_eq(first, last), acc, first, xb, xa, last)

def add_span.while_exit_31(+p: P.U64, +last: P.U64, +acc: List<&2, P.I64>, +xb: P.I64) -> Unit:
  +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(last)), P.I64.add(P.List.get_i64(acc, P.U64.to_u32(last)), P.I64.sub(xb, P.I64.shl(P.I64.from_u64(last), {16 : U32}))))
  Unit{}

def add_span.while_30(_fuel_30: Nat, _cond: Bool, +p: P.U64, +last: P.U64, +acc: List<&2, P.I64>, +xb: P.I64) -> Unit:
  match _fuel_30 _cond:
    case 0n _:
      add_span.while_exit_31(p, last, acc, xb)
    case 1n+_ False{}:
      add_span.while_exit_31(p, last, acc, xb)
    case 1n+_fuel_30 True{}:
      +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(p)), P.I64.add(P.List.get_i64(acc, P.U64.to_u32(p)), {P.I64{0, 65536} : P.I64}))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      add_span.while_30(_fuel_30, P.U64.is_lt(p, last), p, last, acc, xb)

def add_span.if_29(cond: Bool, +acc: List<&2, P.I64>, +first: P.U64, +xb: P.I64, +xa: P.I64, +last: P.U64) -> Unit:
  match cond:
    case True{}:
      +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(first)), P.I64.add(P.List.get_i64(acc, P.U64.to_u32(first)), P.I64.sub(xb, xa)))
      Unit{}
    case False{}:
      +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(first)), P.I64.add(P.List.get_i64(acc, P.U64.to_u32(first)), P.I64.sub(P.I64.shl(P.I64.add(P.I64.from_u64(first), {P.I64{0, 1} : P.I64}), {16 : U32}), xa)))
      +p = P.U64.add(first, {P.U64{0, 1} : P.U64})
      add_span.while_30(U32.to_nat(65536), P.U64.is_lt(p, last), p, last, acc, xb)

def add_span.if_28(cond: Bool, +first: P.U64, +last: P.U64, +acc: List<&2, P.I64>, +xb: P.I64, +xa: P.I64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      add_span.if_29(P.U64.is_eq(first, last), acc, first, xb, xa, last)

def add_span.if_23(cond: Bool, +last: P.U64, +width: P.U64, +first: P.U64, +acc: List<&2, P.I64>, +xb: P.I64, +xa: P.I64) -> Unit:
  match cond:
    case True{}:
      +last = P.U64.sub(width, {P.U64{0, 1} : P.U64})
      add_span.if_24(P.U64.is_ge(first, width), first, last, acc, xb, xa)
    case False{}:
      add_span.if_28(P.U64.is_ge(first, width), first, last, acc, xb, xa)

def add_span.if_22(cond: Bool, +xa: P.I64, +xb: P.I64, +width: P.U64, +acc: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +first = P.I64.to_u64(P.I64.sar(xa, {16 : U32}))
      +last = P.I64.to_u64(P.I64.sar(P.I64.sub(xb, {P.I64{0, 1} : P.I64}), {16 : U32}))
      add_span.if_23(P.U64.is_ge(last, width), last, width, first, acc, xb, xa)

def add_span.if_21(cond: Bool, +width: P.U64, +xa_in: P.I64, +xb_in: P.I64, +acc: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +max_x = P.I64.shl(P.I64.from_u64(width), {16 : U32})
      +xa = clamp_coord(xa_in, {P.I64{0, 0} : P.I64}, max_x)
      +xb = clamp_coord(xb_in, {P.I64{0, 0} : P.I64}, max_x)
      add_span.if_22(P.I64.is_le(xb, xa), xa, xb, width, acc)

def add_span(+acc: List<&2, P.I64>, +width: P.U64, +xa_in: P.I64, +xb_in: P.I64) -> Unit:
  add_span.if_21((P.U64.is_eq(width, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, acc)), width)), width, xa_in, xb_in, acc)

def sweep_crossings.while_exit_34(+k: P.U64, +n: U32, +cross_dir: List<&2, U32>, +winding: P.I32, +cross_x: List<&2, P.I64>, +acc: List<&2, P.I64>, +width: P.U64) -> Unit:
  Unit{}

@unsafe def sweep_crossings.if_37(cond: Bool, +acc: List<&2, P.I64>, +width: P.U64, +xa: P.I64, +xb: P.I64, +k: P.U64, +n: U32, +_fuel_33: Nat, +cross_dir: List<&2, U32>, +winding: P.I32, +cross_x: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      _ = add_span(acc, width, xa, xb)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_33(_fuel_33, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_33(_fuel_33, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

@unsafe def sweep_crossings.if_36(cond: Bool, +cross_x: List<&2, P.I64>, +k: P.U64, +acc: List<&2, P.I64>, +width: P.U64, +n: U32, +_fuel_33: Nat, +cross_dir: List<&2, U32>, +winding: P.I32) -> Unit:
  match cond:
    case True{}:
      +xa = P.List.get_i64(cross_x, P.U64.to_u32(k))
      +xb = P.List.get_i64(cross_x, P.U64.to_u32(P.U64.add(k, {P.U64{0, 1} : P.U64})))
      sweep_crossings.if_37(P.I64.is_gt(xb, xa), acc, width, xa, xb, k, n, _fuel_33, cross_dir, winding, cross_x)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_33(_fuel_33, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

@unsafe def sweep_crossings.if_39(cond: Bool, +acc: List<&2, P.I64>, +width: P.U64, +xa: P.I64, +xb: P.I64, +k: P.U64, +n: U32, +_fuel_33: Nat, +cross_dir: List<&2, U32>, +winding: P.I32, +cross_x: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      _ = add_span(acc, width, xa, xb)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_33(_fuel_33, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_33(_fuel_33, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

@unsafe def sweep_crossings.if_38(cond: Bool, +cross_x: List<&2, P.I64>, +k: P.U64, +acc: List<&2, P.I64>, +width: P.U64, +n: U32, +_fuel_33: Nat, +cross_dir: List<&2, U32>, +winding: P.I32) -> Unit:
  match cond:
    case True{}:
      +xa = P.List.get_i64(cross_x, P.U64.to_u32(k))
      +xb = P.List.get_i64(cross_x, P.U64.to_u32(P.U64.add(k, {P.U64{0, 1} : P.U64})))
      sweep_crossings.if_39(P.I64.is_gt(xb, xa), acc, width, xa, xb, k, n, _fuel_33, cross_dir, winding, cross_x)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      sweep_crossings.while_33(_fuel_33, P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

def sweep_crossings.if_35(cond: Bool, +winding: P.I32, +k: P.U64, +n: U32, +cross_x: List<&2, P.I64>, +acc: List<&2, P.I64>, +width: P.U64, +_fuel_33: Nat, +cross_dir: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      +winding = P.I32.add(winding, P.I32.from_u32(1))
      sweep_crossings.if_36((P.U64.is_lt(P.U64.add(k, {P.U64{0, 1} : P.U64}), P.U64.from_u32(n)) && P.I32.is_ne(winding, P.I32.from_u32(0))), cross_x, k, acc, width, n, _fuel_33, cross_dir, winding)
    case False{}:
      +winding = P.I32.sub(winding, P.I32.from_u32(1))
      sweep_crossings.if_38((P.U64.is_lt(P.U64.add(k, {P.U64{0, 1} : P.U64}), P.U64.from_u32(n)) && P.I32.is_ne(winding, P.I32.from_u32(0))), cross_x, k, acc, width, n, _fuel_33, cross_dir, winding)

@unsafe def sweep_crossings.while_33(_fuel_33: Nat, _cond: Bool, +k: P.U64, +n: U32, +cross_dir: List<&2, U32>, +winding: P.I32, +cross_x: List<&2, P.I64>, +acc: List<&2, P.I64>, +width: P.U64) -> Unit:
  match _fuel_33 _cond:
    case 0n _:
      sweep_crossings.while_exit_34(k, n, cross_dir, winding, cross_x, acc, width)
    case 1n+_ False{}:
      sweep_crossings.while_exit_34(k, n, cross_dir, winding, cross_x, acc, width)
    case 1n+_fuel_33 True{}:
      sweep_crossings.if_35(U32.is_eq(P.List.get_u32(cross_dir, P.U64.to_u32(k)), {1 : U32}), winding, k, n, cross_x, acc, width, _fuel_33, cross_dir)

def sweep_crossings.if_32(cond: Bool, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +n: U32, +acc: List<&2, P.I64>, +width: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      _ = sort_crossings(cross_x, cross_dir, n)
      +winding = P.I32.from_u32(0)
      +k = {P.U64{0, 0} : P.U64}
      sweep_crossings.while_33(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(n)), k, n, cross_dir, winding, cross_x, acc, width)

def sweep_crossings(+cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +n: U32, +acc: List<&2, P.I64>, +width: P.U64) -> Unit:
  sweep_crossings.if_32(((U32.is_eq(n, {0 : U32}) || P.U64.is_gt(P.U64.from_u32(n), P.U64.from_u32(P.List.len_u32(P.I64, cross_x)))) || P.U64.is_gt(P.U64.from_u32(n), P.U64.from_u32(P.List.len_u32(U32, cross_dir)))), cross_x, cross_dir, n, acc, width)

def zero_row.while_exit_41(+x: P.U64, +width: P.U64, +acc: List<&2, P.I64>) -> Unit:
  Unit{}

def zero_row.while_40(_fuel_40: Nat, _cond: Bool, +x: P.U64, +width: P.U64, +acc: List<&2, P.I64>) -> Unit:
  match _fuel_40 _cond:
    case 0n _:
      zero_row.while_exit_41(x, width, acc)
    case 1n+_ False{}:
      zero_row.while_exit_41(x, width, acc)
    case 1n+_fuel_40 True{}:
      +acc = P.List.set_at(P.I64, acc, U32.to_nat(P.U64.to_u32(x)), {P.I64{0, 0} : P.I64})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      zero_row.while_40(_fuel_40, (P.U64.is_lt(x, width) && P.U64.is_lt(x, P.U64.from_u32(P.List.len_u32(P.I64, acc)))), x, width, acc)

def zero_row(+acc: List<&2, P.I64>, +width: P.U64) -> Unit:
  +x = {P.U64{0, 0} : P.U64}
  zero_row.while_40(U32.to_nat(65536), (P.U64.is_lt(x, width) && P.U64.is_lt(x, P.U64.from_u32(P.List.len_u32(P.I64, acc)))), x, width, acc)

def resolve_row.while_exit_44(+x: P.U64, +w: P.U64, +acc: List<&2, P.I64>, +row_base: P.U64, +out: List<&2, U32>) -> Unit:
  Unit{}

def resolve_row.if_45(cond: Bool, +c: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(c, {P.I64{0, 255} : P.I64}), AA_ROW_FULL())

def resolve_row.if_47(cond: Bool, +a: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.I64.to_u32(a)

def resolve_row.if_46(cond: Bool, +a: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      resolve_row.if_47(P.I64.is_le(a, {P.I64{0, 0} : P.I64}), a)

def resolve_row.while_43(_fuel_43: Nat, _cond: Bool, +x: P.U64, +w: P.U64, +acc: List<&2, P.I64>, +row_base: P.U64, +out: List<&2, U32>) -> Unit:
  match _fuel_43 _cond:
    case 0n _:
      resolve_row.while_exit_44(x, w, acc, row_base, out)
    case 1n+_ False{}:
      resolve_row.while_exit_44(x, w, acc, row_base, out)
    case 1n+_fuel_43 True{}:
      +c = P.List.get_i64(acc, P.U64.to_u32(x))
      +a = resolve_row.if_45(P.I64.is_le(c, {P.I64{0, 0} : P.I64}), c)
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(row_base, x))), resolve_row.if_46(P.I64.is_ge(a, {P.I64{0, 255} : P.I64}), a))
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      resolve_row.while_43(_fuel_43, ((P.U64.is_lt(x, w) && P.U64.is_lt(x, P.U64.from_u32(P.List.len_u32(P.I64, acc)))) && P.U64.is_lt(P.U64.add(row_base, x), P.U64.from_u32(P.List.len_u32(U32, out)))), x, w, acc, row_base, out)

def resolve_row.if_42(cond: Bool, +y: U32, +w: P.U64, +acc: List<&2, P.I64>, +out: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +row_base = P.U64.mul(P.U64.from_u32(y), w)
      +x = {P.U64{0, 0} : P.U64}
      resolve_row.while_43(U32.to_nat(65536), ((P.U64.is_lt(x, w) && P.U64.is_lt(x, P.U64.from_u32(P.List.len_u32(P.I64, acc)))) && P.U64.is_lt(P.U64.add(row_base, x), P.U64.from_u32(P.List.len_u32(U32, out)))), x, w, acc, row_base, out)

def resolve_row(+out: List<&2, U32>, +acc: List<&2, P.I64>, +y: U32, +w: P.U64) -> Unit:
  resolve_row.if_42((P.U64.is_eq(w, {P.U64{0, 0} : P.U64}) || U32.is_gt(y, {1048575 : U32})), y, w, acc, out)

def aa_fill_alpha.while_exit_52(+y: U32, +height: U32, +row_acc: List<&2, P.I64>, +w: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +out: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def aa_fill_alpha.while_exit_54(+s: U32, +y: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +row_acc: List<&2, P.I64>, +w: P.U64, +out: List<&2, U32>, +height: U32, +_fuel_51: Nat) -> Bool:
  _ = resolve_row(out, row_acc, y, w)
  +y = (y + {1 : U32} : U32)
  aa_fill_alpha.while_51(_fuel_51, U32.is_lt(y, height), y, height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)

def aa_fill_alpha.while_53(_fuel_53: Nat, _cond: Bool, +s: U32, +y: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +row_acc: List<&2, P.I64>, +w: P.U64, +out: List<&2, U32>, +height: U32, +_fuel_51: Nat) -> Bool:
  match _fuel_53 _cond:
    case 0n _:
      aa_fill_alpha.while_exit_54(s, y, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, row_acc, w, out, height, _fuel_51)
    case 1n+_ False{}:
      aa_fill_alpha.while_exit_54(s, y, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, row_acc, w, out, height, _fuel_51)
    case 1n+_fuel_53 True{}:
      +sy = P.I64.add(P.I64.add(P.I64.shl(P.I64.from_u32(y), {16 : U32}), P.I64.mul(P.I64.from_u32(s), {P.I64{0, 4096} : P.I64})), {P.I64{0, 2048} : P.I64})
      +n = gather_crossings(poly_x, poly_y, poly_starts, contour_count, poly_count, sy, cross_x, cross_dir)
      _ = sweep_crossings(cross_x, cross_dir, n, row_acc, w)
      +s = (s + {1 : U32} : U32)
      aa_fill_alpha.while_53(_fuel_53, U32.is_lt(s, P.I64.to_u32(AA_SUBSCANLINES())), s, y, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, row_acc, w, out, height, _fuel_51)

@unsafe def aa_fill_alpha.while_51(_fuel_51: Nat, _cond: Bool, +y: U32, +height: U32, +row_acc: List<&2, P.I64>, +w: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +out: List<&2, U32>) -> Bool:
  match _fuel_51 _cond:
    case 0n _:
      aa_fill_alpha.while_exit_52(y, height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)
    case 1n+_ False{}:
      aa_fill_alpha.while_exit_52(y, height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)
    case 1n+_fuel_51 True{}:
      _ = zero_row(row_acc, w)
      +s = {0 : U32}
      aa_fill_alpha.while_53(U32.to_nat(65536), U32.is_lt(s, P.I64.to_u32(AA_SUBSCANLINES())), s, y, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, row_acc, w, out, height, _fuel_51)

def aa_fill_alpha.if_50(cond: Bool, +height: U32, +row_acc: List<&2, P.I64>, +w: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +y = {0 : U32}
      aa_fill_alpha.while_51(U32.to_nat(65536), U32.is_lt(y, height), y, height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)

def aa_fill_alpha.if_49(cond: Bool, +out: List<&2, U32>, +w: P.U64, +h: P.U64, +row_acc: List<&2, P.I64>, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +height: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      aa_fill_alpha.if_50((((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out)), P.U64.mul(w, h)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, row_acc)), w)) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(P.I64, cross_x)), {P.U64{0, 0} : P.U64})) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, cross_dir)), {P.U64{0, 0} : P.U64})), height, row_acc, w, poly_x, poly_y, poly_starts, contour_count, poly_count, cross_x, cross_dir, out)

def aa_fill_alpha.if_48(cond: Bool, +width: U32, +height: U32, +out: List<&2, U32>, +row_acc: List<&2, P.I64>, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +contour_count: U32, +poly_count: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +w = P.U64.from_u32(width)
      +h = P.U64.from_u32(height)
      aa_fill_alpha.if_49((P.U64.is_gt(w, {P.U64{0, 1048576} : P.U64}) || P.U64.is_gt(h, {P.U64{0, 1048576} : P.U64})), out, w, h, row_acc, cross_x, cross_dir, height, poly_x, poly_y, poly_starts, contour_count, poly_count)

def aa_fill_alpha(+out: List<&2, U32>, +width: U32, +height: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +poly_count: U32, +contour_count: U32, +cross_x: List<&2, P.I64>, +cross_dir: List<&2, U32>, +row_acc: List<&2, P.I64>) -> Bool:
  aa_fill_alpha.if_48((U32.is_eq(width, {0 : U32}) || U32.is_eq(height, {0 : U32})), width, height, out, row_acc, cross_x, cross_dir, poly_x, poly_y, poly_starts, contour_count, poly_count)

def alpha_to_rgba.while_exit_57(+i: P.U64, +alpha: List<&2, U32>, +out_rgba: List<&2, U32>, +r: U32, +g: U32, +b: U32) -> Bool:
  {True{} : Bool}

def alpha_to_rgba.while_56(_fuel_56: Nat, _cond: Bool, +i: P.U64, +alpha: List<&2, U32>, +out_rgba: List<&2, U32>, +r: U32, +g: U32, +b: U32) -> Bool:
  match _fuel_56 _cond:
    case 0n _:
      alpha_to_rgba.while_exit_57(i, alpha, out_rgba, r, g, b)
    case 1n+_ False{}:
      alpha_to_rgba.while_exit_57(i, alpha, out_rgba, r, g, b)
    case 1n+_fuel_56 True{}:
      +a = P.List.get_u32(alpha, P.U64.to_u32(i))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.mul(i, {P.U64{0, 4} : P.U64}))), r)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}))), g)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64}))), b)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 3} : P.U64}))), a)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      alpha_to_rgba.while_56(_fuel_56, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, alpha))), i, alpha, out_rgba, r, g, b)

def alpha_to_rgba.if_55(cond: Bool, +alpha: List<&2, U32>, +out_rgba: List<&2, U32>, +r: U32, +g: U32, +b: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      alpha_to_rgba.while_56(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, alpha))), i, alpha, out_rgba, r, g, b)

def alpha_to_rgba(+out_rgba: List<&2, U32>, +alpha: List<&2, U32>, +r: U32, +g: U32, +b: U32) -> Bool:
  alpha_to_rgba.if_55((P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, alpha)), {P.U64{0, 1073741823} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out_rgba)), P.U64.mul(P.U64.from_u32(P.List.len_u32(U32, alpha)), {P.U64{0, 4} : P.U64}))), alpha, out_rgba, r, g, b)
