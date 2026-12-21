import Base
import ../../rt/prim.bend as P
import ./sfnt.bend as M_sfnt

type GlyfCtx is Data:
  GlyfCtx{loca_off: U32, loca_len: U32, loc_fmt: U32, glyf_off: U32, num_glyphs: U32}

def GlyfCtx.get_loca_off(s: GlyfCtx) -> U32:
  match s:
    case GlyfCtx{loca_off, _, _, _, _}:
      loca_off

def GlyfCtx.get_loca_len(s: GlyfCtx) -> U32:
  match s:
    case GlyfCtx{_, loca_len, _, _, _}:
      loca_len

def GlyfCtx.get_loc_fmt(s: GlyfCtx) -> U32:
  match s:
    case GlyfCtx{_, _, loc_fmt, _, _}:
      loc_fmt

def GlyfCtx.get_glyf_off(s: GlyfCtx) -> U32:
  match s:
    case GlyfCtx{_, _, _, glyf_off, _}:
      glyf_off

def GlyfCtx.get_num_glyphs(s: GlyfCtx) -> U32:
  match s:
    case GlyfCtx{_, _, _, _, num_glyphs}:
      num_glyphs

type DecodeState is Data:
  DecodeState{n_pts: U32, n_contours: U32, ok: Bool}

def DecodeState.get_n_pts(s: DecodeState) -> U32:
  match s:
    case DecodeState{n_pts, _, _}:
      n_pts

def DecodeState.get_n_contours(s: DecodeState) -> U32:
  match s:
    case DecodeState{_, n_contours, _}:
      n_contours

def DecodeState.get_ok(s: DecodeState) -> Bool:
  match s:
    case DecodeState{_, _, ok}:
      ok

type FlattenResult is Data:
  FlattenResult{n_poly: U32, n_contours: U32, ok: Bool}

def FlattenResult.get_n_poly(s: FlattenResult) -> U32:
  match s:
    case FlattenResult{n_poly, _, _}:
      n_poly

def FlattenResult.get_n_contours(s: FlattenResult) -> U32:
  match s:
    case FlattenResult{_, n_contours, _}:
      n_contours

def FlattenResult.get_ok(s: FlattenResult) -> Bool:
  match s:
    case FlattenResult{_, _, ok}:
      ok

type CompSpec is Data:
  CompSpec{flags: U32, gid: U32, arg1: P.I64, arg2: P.I64, sxx: P.I64, sxy: P.I64, syx: P.I64, syy: P.I64}

def CompSpec.get_flags(s: CompSpec) -> U32:
  match s:
    case CompSpec{flags, _, _, _, _, _, _, _}:
      flags

def CompSpec.get_gid(s: CompSpec) -> U32:
  match s:
    case CompSpec{_, gid, _, _, _, _, _, _}:
      gid

def CompSpec.get_arg1(s: CompSpec) -> P.I64:
  match s:
    case CompSpec{_, _, arg1, _, _, _, _, _}:
      arg1

def CompSpec.get_arg2(s: CompSpec) -> P.I64:
  match s:
    case CompSpec{_, _, _, arg2, _, _, _, _}:
      arg2

def CompSpec.get_sxx(s: CompSpec) -> P.I64:
  match s:
    case CompSpec{_, _, _, _, sxx, _, _, _}:
      sxx

def CompSpec.get_sxy(s: CompSpec) -> P.I64:
  match s:
    case CompSpec{_, _, _, _, _, sxy, _, _}:
      sxy

def CompSpec.get_syx(s: CompSpec) -> P.I64:
  match s:
    case CompSpec{_, _, _, _, _, _, syx, _}:
      syx

def CompSpec.get_syy(s: CompSpec) -> P.I64:
  match s:
    case CompSpec{_, _, _, _, _, _, _, syy}:
      syy

def FLATTEN_CURVE_SEGMENTS() -> P.I64:
  {P.I64{0, 8} : P.I64}

def bad_state(+st: DecodeState) -> DecodeState:
  {DecodeState{DecodeState.get_n_pts(st), DecodeState.get_n_contours(st), {False{} : Bool}} : DecodeState}

def pt_index_ok.if_1(cond: Bool, +i: P.U64, +pts: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      P.U64.is_lt(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, pts)))

def pt_index_ok(+pts: List<&2, P.I64>, +p: U32) -> Bool:
  +i = P.U64.from_u32(p)
  pt_index_ok.if_1(P.U64.is_gt(i, {P.U64{0, 1073741823} : P.U64}), i, pts)

def decode_flags.while_exit_3(+count: U32, +n_pts: U32, +guard: U32, +pos: P.U64, +bytes: List<&2, U32>, +base: U32, +pts: List<&2, P.I64>) -> P.Tup3<P.U64, U32, Bool>:
  P.Tup3{pos, count, U32.is_eq(count, n_pts)}

@unsafe def decode_flags.while_exit_9(+r: U32, +rep: U32, +count: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>, +pos: P.U64, +flag: U32, +guard: U32, +_fuel_2: Nat, +bytes: List<&2, U32>) -> P.Tup3<P.U64, U32, Bool>:
  +guard = (guard + {1 : U32} : U32)
  decode_flags.while_2(_fuel_2, (U32.is_lt(count, n_pts) && U32.is_lt(guard, {65536 : U32})), count, n_pts, guard, pos, bytes, base, pts)

@unsafe def decode_flags.if_10(cond: Bool, +pos: P.U64, +count: U32, +pts: List<&2, P.I64>, +idx2: P.U64, +flag: U32, +r: U32, +rep: U32, +n_pts: U32, +_fuel_8: Nat, +base: U32, +guard: U32, +_fuel_2: Nat, +bytes: List<&2, U32>) -> P.Tup3<P.U64, U32, Bool>:
  match cond:
    case True{}:
      P.Tup3{pos, count, {False{} : Bool}}
    case False{}:
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(idx2)), P.I64.from_u32(flag))
      +count = (count + {1 : U32} : U32)
      +r = (r + {1 : U32} : U32)
      decode_flags.while_8(_fuel_8, (U32.is_lt(r, rep) && U32.is_lt(count, n_pts)), r, rep, count, n_pts, base, pts, pos, flag, guard, _fuel_2, bytes)

@unsafe def decode_flags.while_8(_fuel_8: Nat, _cond: Bool, +r: U32, +rep: U32, +count: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>, +pos: P.U64, +flag: U32, +guard: U32, +_fuel_2: Nat, +bytes: List<&2, U32>) -> P.Tup3<P.U64, U32, Bool>:
  match _fuel_8 _cond:
    case 0n _:
      decode_flags.while_exit_9(r, rep, count, n_pts, base, pts, pos, flag, guard, _fuel_2, bytes)
    case 1n+_ False{}:
      decode_flags.while_exit_9(r, rep, count, n_pts, base, pts, pos, flag, guard, _fuel_2, bytes)
    case 1n+_fuel_8 True{}:
      +idx2 = P.U64.add(P.U64.mul(P.U64.from_u32((base + count : U32)), {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64})
      decode_flags.if_10(P.U64.is_ge(idx2, P.U64.from_u32(P.List.len_u32(P.I64, pts))), pos, count, pts, idx2, flag, r, rep, n_pts, _fuel_8, base, guard, _fuel_2, bytes)

def decode_flags.if_7(cond: Bool, +pos: P.U64, +count: U32, +bytes: List<&2, U32>, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>, +flag: U32, +guard: U32, +_fuel_2: Nat) -> P.Tup3<P.U64, U32, Bool>:
  match cond:
    case True{}:
      P.Tup3{pos, count, {False{} : Bool}}
    case False{}:
      +rep = P.List.get_u32(bytes, P.U64.to_u32(pos))
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      +r = {0 : U32}
      decode_flags.while_8(U32.to_nat(65536), (U32.is_lt(r, rep) && U32.is_lt(count, n_pts)), r, rep, count, n_pts, base, pts, pos, flag, guard, _fuel_2, bytes)

@unsafe def decode_flags.if_6(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +count: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>, +flag: U32, +guard: U32, +_fuel_2: Nat) -> P.Tup3<P.U64, U32, Bool>:
  match cond:
    case True{}:
      decode_flags.if_7(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, count, bytes, n_pts, base, pts, flag, guard, _fuel_2)
    case False{}:
      +guard = (guard + {1 : U32} : U32)
      decode_flags.while_2(_fuel_2, (U32.is_lt(count, n_pts) && U32.is_lt(guard, {65536 : U32})), count, n_pts, guard, pos, bytes, base, pts)

def decode_flags.if_5(cond: Bool, +pos: P.U64, +count: U32, +pts: List<&2, P.I64>, +idx: P.U64, +flag: U32, +bytes: List<&2, U32>, +n_pts: U32, +base: U32, +guard: U32, +_fuel_2: Nat) -> P.Tup3<P.U64, U32, Bool>:
  match cond:
    case True{}:
      P.Tup3{pos, count, {False{} : Bool}}
    case False{}:
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(idx)), P.I64.from_u32(flag))
      +count = (count + {1 : U32} : U32)
      decode_flags.if_6(U32.is_ne(U32.and(flag, {8 : U32}), {0 : U32}), pos, bytes, count, n_pts, base, pts, flag, guard, _fuel_2)

def decode_flags.if_4(cond: Bool, +pos: P.U64, +count: U32, +bytes: List<&2, U32>, +base: U32, +pts: List<&2, P.I64>, +n_pts: U32, +guard: U32, +_fuel_2: Nat) -> P.Tup3<P.U64, U32, Bool>:
  match cond:
    case True{}:
      P.Tup3{pos, count, {False{} : Bool}}
    case False{}:
      +flag = P.List.get_u32(bytes, P.U64.to_u32(pos))
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(P.U64.mul(P.U64.from_u32((base + count : U32)), {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64})
      decode_flags.if_5(P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I64, pts))), pos, count, pts, idx, flag, bytes, n_pts, base, guard, _fuel_2)

@unsafe def decode_flags.while_2(_fuel_2: Nat, _cond: Bool, +count: U32, +n_pts: U32, +guard: U32, +pos: P.U64, +bytes: List<&2, U32>, +base: U32, +pts: List<&2, P.I64>) -> P.Tup3<P.U64, U32, Bool>:
  match _fuel_2 _cond:
    case 0n _:
      decode_flags.while_exit_3(count, n_pts, guard, pos, bytes, base, pts)
    case 1n+_ False{}:
      decode_flags.while_exit_3(count, n_pts, guard, pos, bytes, base, pts)
    case 1n+_fuel_2 True{}:
      decode_flags.if_4(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, count, bytes, base, pts, n_pts, guard, _fuel_2)

def decode_flags(+bytes: List<&2, U32>, +pos: P.U64, +base: U32, +n_pts: U32, +pts: List<&2, P.I64>) -> P.Tup3<P.U64, U32, Bool>:
  +count = {0 : U32}
  +guard = {0 : U32}
  decode_flags.while_2(U32.to_nat(65536), (U32.is_lt(count, n_pts) && U32.is_lt(guard, {65536 : U32})), count, n_pts, guard, pos, bytes, base, pts)

def next_delta.if_13(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      v
    case False{}:
      P.I64.neg(v)

def next_delta.if_12(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +flag: P.I64, +same_bit: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, pos, {False{} : Bool}}
    case False{}:
      +v = P.I64.from_u32(P.List.get_u32(bytes, P.U64.to_u32(pos)))
      +signed = next_delta.if_13(P.I64.is_ne(P.I64.and(flag, same_bit), {P.I64{0, 0} : P.I64}), v)
      P.Tup3{signed, P.U64.add(pos, {P.U64{0, 1} : P.U64}), {True{} : Bool}}

def next_delta.if_15(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, pos, {False{} : Bool}}
    case False{}:
      P.Tup3{M_sfnt.read_be_i16(bytes, pos), P.U64.add(pos, {P.U64{0, 2} : P.U64}), {True{} : Bool}}

def next_delta.if_14(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, pos, {True{} : Bool}}
    case False{}:
      next_delta.if_15((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 2} : P.U64})), pos, bytes)

def next_delta.if_11(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +flag: P.I64, +same_bit: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      next_delta.if_12(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), pos, bytes, flag, same_bit)
    case False{}:
      next_delta.if_14(P.I64.is_ne(P.I64.and(flag, same_bit), {P.I64{0, 0} : P.I64}), pos, bytes)

def next_delta(+bytes: List<&2, U32>, +pos: P.U64, +flag: P.I64, +short_bit: P.I64, +same_bit: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  next_delta.if_11(P.I64.is_ne(P.I64.and(flag, short_bit), {P.I64{0, 0} : P.I64}), pos, bytes, flag, same_bit)

def decode_coords_x.while_exit_17(+i: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>, +pos: P.U64, +bytes: List<&2, U32>, +cur: P.I64) -> P.Tup2<P.U64, Bool>:
  P.Tup2{pos, {True{} : Bool}}

@unsafe def decode_coords_x.if_20(cond: Bool, +np: P.U64, +pos: P.U64, +cur: P.I64, +dx: P.I64, +pts: List<&2, P.I64>, +p: P.U64, +i: U32, +n_pts: U32, +_fuel_16: Nat, +base: U32, +bytes: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{np, {False{} : Bool}}
    case False{}:
      +pos = np
      +cur = P.I64.add(cur, dx)
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(P.U64.mul(p, {P.U64{0, 4} : P.U64}))), P.I64.mul(cur, {P.I64{0, 65536} : P.I64}))
      +i = (i + {1 : U32} : U32)
      decode_coords_x.while_16(_fuel_16, U32.is_lt(i, n_pts), i, n_pts, base, pts, pos, bytes, cur)

def decode_coords_x.unpack_19(tup: P.Tup3<P.I64, P.U64, Bool>, +pos: P.U64, +cur: P.I64, +pts: List<&2, P.I64>, +p: P.U64, +i: U32, +n_pts: U32, +_fuel_16: Nat, +base: U32, +bytes: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup3{+dx, +np, +ok}:
      decode_coords_x.if_20(Bool.not(ok), np, pos, cur, dx, pts, p, i, n_pts, _fuel_16, base, bytes)

def decode_coords_x.if_18(cond: Bool, +pos: P.U64, +pts: List<&2, P.I64>, +p: P.U64, +bytes: List<&2, U32>, +cur: P.I64, +i: U32, +n_pts: U32, +_fuel_16: Nat, +base: U32) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +flag = P.List.get_i64(pts, P.U64.to_u32(P.U64.add(P.U64.mul(p, {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64})))
      decode_coords_x.unpack_19(next_delta(bytes, pos, flag, {P.I64{0, 2} : P.I64}, {P.I64{0, 16} : P.I64}), pos, cur, pts, p, i, n_pts, _fuel_16, base, bytes)

@unsafe def decode_coords_x.while_16(_fuel_16: Nat, _cond: Bool, +i: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>, +pos: P.U64, +bytes: List<&2, U32>, +cur: P.I64) -> P.Tup2<P.U64, Bool>:
  match _fuel_16 _cond:
    case 0n _:
      decode_coords_x.while_exit_17(i, n_pts, base, pts, pos, bytes, cur)
    case 1n+_ False{}:
      decode_coords_x.while_exit_17(i, n_pts, base, pts, pos, bytes, cur)
    case 1n+_fuel_16 True{}:
      +p = P.U64.from_u32((base + i : U32))
      decode_coords_x.if_18(P.U64.is_ge(P.U64.add(P.U64.mul(p, {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, pts))), pos, pts, p, bytes, cur, i, n_pts, _fuel_16, base)

def decode_coords_x(+bytes: List<&2, U32>, +pos: P.U64, +base: U32, +n_pts: U32, +pts: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  +cur = {P.I64{0, 0} : P.I64}
  +i = {0 : U32}
  decode_coords_x.while_16(U32.to_nat(65536), U32.is_lt(i, n_pts), i, n_pts, base, pts, pos, bytes, cur)

def decode_coords_y.while_exit_22(+i: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>, +pos: P.U64, +bytes: List<&2, U32>, +cur: P.I64) -> P.Tup2<P.U64, Bool>:
  P.Tup2{pos, {True{} : Bool}}

@unsafe def decode_coords_y.if_25(cond: Bool, +np: P.U64, +pos: P.U64, +cur: P.I64, +dy: P.I64, +pts: List<&2, P.I64>, +p: P.U64, +i: U32, +n_pts: U32, +_fuel_21: Nat, +base: U32, +bytes: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{np, {False{} : Bool}}
    case False{}:
      +pos = np
      +cur = P.I64.add(cur, dy)
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(p, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}))), P.I64.mul(cur, {P.I64{0, 65536} : P.I64}))
      +i = (i + {1 : U32} : U32)
      decode_coords_y.while_21(_fuel_21, U32.is_lt(i, n_pts), i, n_pts, base, pts, pos, bytes, cur)

def decode_coords_y.unpack_24(tup: P.Tup3<P.I64, P.U64, Bool>, +pos: P.U64, +cur: P.I64, +pts: List<&2, P.I64>, +p: P.U64, +i: U32, +n_pts: U32, +_fuel_21: Nat, +base: U32, +bytes: List<&2, U32>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup3{+dy, +np, +ok}:
      decode_coords_y.if_25(Bool.not(ok), np, pos, cur, dy, pts, p, i, n_pts, _fuel_21, base, bytes)

def decode_coords_y.if_23(cond: Bool, +pos: P.U64, +pts: List<&2, P.I64>, +p: P.U64, +bytes: List<&2, U32>, +cur: P.I64, +i: U32, +n_pts: U32, +_fuel_21: Nat, +base: U32) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos, {False{} : Bool}}
    case False{}:
      +flag = P.List.get_i64(pts, P.U64.to_u32(P.U64.add(P.U64.mul(p, {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64})))
      decode_coords_y.unpack_24(next_delta(bytes, pos, flag, {P.I64{0, 4} : P.I64}, {P.I64{0, 32} : P.I64}), pos, cur, pts, p, i, n_pts, _fuel_21, base, bytes)

@unsafe def decode_coords_y.while_21(_fuel_21: Nat, _cond: Bool, +i: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>, +pos: P.U64, +bytes: List<&2, U32>, +cur: P.I64) -> P.Tup2<P.U64, Bool>:
  match _fuel_21 _cond:
    case 0n _:
      decode_coords_y.while_exit_22(i, n_pts, base, pts, pos, bytes, cur)
    case 1n+_ False{}:
      decode_coords_y.while_exit_22(i, n_pts, base, pts, pos, bytes, cur)
    case 1n+_fuel_21 True{}:
      +p = P.U64.from_u32((base + i : U32))
      decode_coords_y.if_23(P.U64.is_ge(P.U64.add(P.U64.mul(p, {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, pts))), pos, pts, p, bytes, cur, i, n_pts, _fuel_21, base)

def decode_coords_y(+bytes: List<&2, U32>, +pos: P.U64, +base: U32, +n_pts: U32, +pts: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  +cur = {P.I64{0, 0} : P.I64}
  +i = {0 : U32}
  decode_coords_y.while_21(U32.to_nat(65536), U32.is_lt(i, n_pts), i, n_pts, base, pts, pos, bytes, cur)

def finalize_flags.while_exit_27(+i: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

def finalize_flags.if_29(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      {P.I64{0, 0} : P.I64}

@unsafe def finalize_flags.if_28(cond: Bool, +pts: List<&2, P.I64>, +idx: P.U64, +i: U32, +n_pts: U32, +_fuel_26: Nat, +base: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +raw = P.List.get_i64(pts, P.U64.to_u32(idx))
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(idx)), finalize_flags.if_29(P.I64.is_ne(P.I64.and(raw, {P.I64{0, 1} : P.I64}), {P.I64{0, 0} : P.I64})))
      +i = (i + {1 : U32} : U32)
      finalize_flags.while_26(_fuel_26, U32.is_lt(i, n_pts), i, n_pts, base, pts)

@unsafe def finalize_flags.while_26(_fuel_26: Nat, _cond: Bool, +i: U32, +n_pts: U32, +base: U32, +pts: List<&2, P.I64>) -> Bool:
  match _fuel_26 _cond:
    case 0n _:
      finalize_flags.while_exit_27(i, n_pts, base, pts)
    case 1n+_ False{}:
      finalize_flags.while_exit_27(i, n_pts, base, pts)
    case 1n+_fuel_26 True{}:
      +idx = P.U64.add(P.U64.mul(P.U64.from_u32((base + i : U32)), {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64})
      finalize_flags.if_28(P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I64, pts))), pts, idx, i, n_pts, _fuel_26, base)

def finalize_flags(+pts: List<&2, P.I64>, +base: U32, +n_pts: U32) -> Bool:
  +i = {0 : U32}
  finalize_flags.while_26(U32.to_nat(65536), U32.is_lt(i, n_pts), i, n_pts, base, pts)

def decode_simple_points.if_35(cond: Bool, +pos3: P.U64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos3, {False{} : Bool}}
    case False{}:
      P.Tup2{pos3, {True{} : Bool}}

def decode_simple_points.unpack_34(tup: P.Tup2<P.U64, Bool>, +pts: List<&2, P.I64>, +base: U32, +n_new: U32) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+pos3, +ok3}:
      decode_simple_points.if_35((Bool.not(ok3) || Bool.not(finalize_flags(pts, base, n_new))), pos3)

def decode_simple_points.if_33(cond: Bool, +pos2: P.U64, +bytes: List<&2, U32>, +base: U32, +n_new: U32, +pts: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos2, {False{} : Bool}}
    case False{}:
      decode_simple_points.unpack_34(decode_coords_y(bytes, pos2, base, n_new, pts), pts, base, n_new)

def decode_simple_points.unpack_32(tup: P.Tup2<P.U64, Bool>, +bytes: List<&2, U32>, +base: U32, +n_new: U32, +pts: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+pos2, +ok2}:
      decode_simple_points.if_33(Bool.not(ok2), pos2, bytes, base, n_new, pts)

def decode_simple_points.if_31(cond: Bool, +pos1: P.U64, +bytes: List<&2, U32>, +base: U32, +n_new: U32, +pts: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{pos1, {False{} : Bool}}
    case False{}:
      decode_simple_points.unpack_32(decode_coords_x(bytes, pos1, base, n_new, pts), bytes, base, n_new, pts)

def decode_simple_points.unpack_30(tup: P.Tup3<P.U64, U32, Bool>, +n_new: U32, +bytes: List<&2, U32>, +base: U32, +pts: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup3{+pos1, +filled, +ok1}:
      decode_simple_points.if_31((Bool.not(ok1) || U32.is_ne(filled, n_new)), pos1, bytes, base, n_new, pts)

def decode_simple_points(+bytes: List<&2, U32>, +flags_pos: P.U64, +base: U32, +n_new: U32, +pts: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  decode_simple_points.unpack_30(decode_flags(bytes, flags_pos, base, n_new, pts), n_new, bytes, base, pts)

def decode_simple_starts.while_exit_37(+c: U32, +nc: U32, +c0: U32, +starts: List<&2, U32>, +base: U32, +prev: U32, +bytes: List<&2, U32>, +end_off: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def decode_simple_starts.if_38(cond: Bool, +starts: List<&2, U32>, +out_idx: U32, +base: U32, +prev: U32, +bytes: List<&2, U32>, +end_off: P.U64, +c: U32, +nc: U32, +_fuel_36: Nat, +c0: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +starts = P.List.set_at(U32, starts, U32.to_nat(P.U64.to_u32(P.U64.from_u32(out_idx))), (base + prev : U32))
      +prev = (M_sfnt.read_be_u16(bytes, P.U64.add(end_off, P.U64.mul(P.U64.from_u32(c), {P.U64{0, 2} : P.U64}))) + {1 : U32} : U32)
      +c = (c + {1 : U32} : U32)
      decode_simple_starts.while_36(_fuel_36, U32.is_lt(c, nc), c, nc, c0, starts, base, prev, bytes, end_off)

@unsafe def decode_simple_starts.while_36(_fuel_36: Nat, _cond: Bool, +c: U32, +nc: U32, +c0: U32, +starts: List<&2, U32>, +base: U32, +prev: U32, +bytes: List<&2, U32>, +end_off: P.U64) -> Bool:
  match _fuel_36 _cond:
    case 0n _:
      decode_simple_starts.while_exit_37(c, nc, c0, starts, base, prev, bytes, end_off)
    case 1n+_ False{}:
      decode_simple_starts.while_exit_37(c, nc, c0, starts, base, prev, bytes, end_off)
    case 1n+_fuel_36 True{}:
      +out_idx = (c0 + c : U32)
      decode_simple_starts.if_38(P.U64.is_ge(P.U64.from_u32(out_idx), P.U64.from_u32(P.List.len_u32(U32, starts))), starts, out_idx, base, prev, bytes, end_off, c, nc, _fuel_36, c0)

def decode_simple_starts(+bytes: List<&2, U32>, +end_off: P.U64, +nc: U32, +base: U32, +c0: U32, +starts: List<&2, U32>) -> Bool:
  +c = {0 : U32}
  +prev = {0 : U32}
  decode_simple_starts.while_36(U32.to_nat(65536), U32.is_lt(c, nc), c, nc, c0, starts, base, prev, bytes, end_off)

def decode_simple.if_45(cond: Bool, +st: DecodeState, +base: U32, +n_new: U32, +nc: U32) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      {DecodeState{(base + n_new : U32), (DecodeState.get_n_contours(st) + nc : U32), {True{} : Bool}} : DecodeState}

def decode_simple.if_44(cond: Bool, +st: DecodeState, +bytes: List<&2, U32>, +end_off: P.U64, +nc: U32, +base: U32, +starts: List<&2, U32>, +n_new: U32) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      decode_simple.if_45(Bool.not(decode_simple_starts(bytes, end_off, nc, base, DecodeState.get_n_contours(st), starts)), st, base, n_new, nc)

def decode_simple.unpack_43(tup: P.Tup2<P.U64, Bool>, +st: DecodeState, +bytes: List<&2, U32>, +end_off: P.U64, +nc: U32, +base: U32, +starts: List<&2, U32>, +n_new: U32) -> DecodeState:
  match tup:
    case P.Tup2{+_, +okp}:
      decode_simple.if_44(Bool.not(okp), st, bytes, end_off, nc, base, starts, n_new)

def decode_simple.if_42(cond: Bool, +st: DecodeState, +bytes: List<&2, U32>, +flags_pos: P.U64, +base: U32, +n_new: U32, +pts: List<&2, P.I64>, +end_off: P.U64, +nc: U32, +starts: List<&2, U32>) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      decode_simple.unpack_43(decode_simple_points(bytes, flags_pos, base, n_new, pts), st, bytes, end_off, nc, base, starts, n_new)

def decode_simple.if_41(cond: Bool, +st: DecodeState, +bytes: List<&2, U32>, +end_off: P.U64, +nc: U32, +base: U32, +n_new: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      +instr_len = M_sfnt.read_be_u16(bytes, P.U64.add(end_off, P.U64.mul(P.U64.from_u32(nc), {P.U64{0, 2} : P.U64})))
      +flags_pos = P.U64.add(P.U64.add(P.U64.add(end_off, P.U64.mul(P.U64.from_u32(nc), {P.U64{0, 2} : P.U64})), {P.U64{0, 2} : P.U64}), P.U64.from_u32(instr_len))
      decode_simple.if_42(P.U64.is_gt(flags_pos, P.U64.from_u32(P.List.len_u32(U32, bytes))), st, bytes, flags_pos, base, n_new, pts, end_off, nc, starts)

def decode_simple.if_40(cond: Bool, +st: DecodeState, +bytes: List<&2, U32>, +end_off: P.U64, +nc: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      +last_end = M_sfnt.read_be_u16(bytes, P.U64.add(end_off, P.U64.mul(P.U64.from_u32((nc - {1 : U32} : U32)), {P.U64{0, 2} : P.U64})))
      +n_new = (last_end + {1 : U32} : U32)
      +base = DecodeState.get_n_pts(st)
      decode_simple.if_41((P.U64.is_gt(P.U64.from_u32((base + n_new : U32)), P.U64.div(P.U64.from_u32(P.List.len_u32(P.I64, pts)), {P.U64{0, 4} : P.U64})) || P.U64.is_gt(P.U64.from_u32((DecodeState.get_n_contours(st) + nc : U32)), P.U64.from_u32(P.List.len_u32(U32, starts)))), st, bytes, end_off, nc, base, n_new, pts, starts)

def decode_simple.if_39(cond: Bool, +st: DecodeState, +s: P.U64, +nc: U32, +bytes: List<&2, U32>, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      +end_off = P.U64.add(s, {P.U64{0, 10} : P.U64})
      decode_simple.if_40(P.U64.is_gt(P.U64.add(P.U64.add(end_off, P.U64.mul(P.U64.from_u32(nc), {P.U64{0, 2} : P.U64})), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), st, bytes, end_off, nc, pts, starts)

def decode_simple(+bytes: List<&2, U32>, +start: U32, +nc: U32, +st: DecodeState, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  +s = P.U64.from_u32(start)
  decode_simple.if_39((((P.U64.is_ge(s, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), s), {P.U64{0, 12} : P.U64})) || U32.is_eq(nc, {0 : U32})) || U32.is_gt(nc, {4096 : U32})), st, s, nc, bytes, pts, starts)

def read_comp_args.if_48(cond: Bool, +bytes: List<&2, U32>, +pos: P.U64) -> P.I64:
  match cond:
    case True{}:
      M_sfnt.read_be_i16(bytes, pos)
    case False{}:
      P.I64.from_u32(M_sfnt.read_be_u16(bytes, pos))

def read_comp_args.if_49(cond: Bool, +bytes: List<&2, U32>, +pos: P.U64) -> P.I64:
  match cond:
    case True{}:
      M_sfnt.read_be_i16(bytes, P.U64.add(pos, {P.U64{0, 2} : P.U64}))
    case False{}:
      P.I64.from_u32(M_sfnt.read_be_u16(bytes, P.U64.add(pos, {P.U64{0, 2} : P.U64})))

def read_comp_args.if_47(cond: Bool, +pos: P.U64, +xy: Bool, +bytes: List<&2, U32>) -> P.Tup4<P.I64, P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup4{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, pos, {False{} : Bool}}
    case False{}:
      +a1 = read_comp_args.if_48(xy, bytes, pos)
      +a2 = read_comp_args.if_49(xy, bytes, pos)
      P.Tup4{a1, a2, P.U64.add(pos, {P.U64{0, 4} : P.U64}), {True{} : Bool}}

def read_comp_args.if_51(cond: Bool, +bytes: List<&2, U32>, +pos: P.U64) -> P.I64:
  match cond:
    case True{}:
      M_sfnt.read_be_i8(bytes, pos)
    case False{}:
      P.I64.from_u32(P.List.get_u32(bytes, P.U64.to_u32(pos)))

def read_comp_args.if_52(cond: Bool, +bytes: List<&2, U32>, +pos: P.U64) -> P.I64:
  match cond:
    case True{}:
      M_sfnt.read_be_i8(bytes, P.U64.add(pos, {P.U64{0, 1} : P.U64}))
    case False{}:
      P.I64.from_u32(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(pos, {P.U64{0, 1} : P.U64}))))

def read_comp_args.if_50(cond: Bool, +pos: P.U64, +xy: Bool, +bytes: List<&2, U32>) -> P.Tup4<P.I64, P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup4{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, pos, {False{} : Bool}}
    case False{}:
      +a1 = read_comp_args.if_51(xy, bytes, pos)
      +a2 = read_comp_args.if_52(xy, bytes, pos)
      P.Tup4{a1, a2, P.U64.add(pos, {P.U64{0, 2} : P.U64}), {True{} : Bool}}

def read_comp_args.if_46(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +xy: Bool) -> P.Tup4<P.I64, P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      read_comp_args.if_47((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 4} : P.U64})), pos, xy, bytes)
    case False{}:
      read_comp_args.if_50((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 2} : P.U64})), pos, xy, bytes)

def read_comp_args(+bytes: List<&2, U32>, +pos: P.U64, +flags: U32) -> P.Tup4<P.I64, P.I64, P.U64, Bool>:
  +words = U32.is_ne(U32.and(flags, {1 : U32}), {0 : U32})
  +xy = U32.is_ne(U32.and(flags, {2 : U32}), {0 : U32})
  read_comp_args.if_46(words, pos, bytes, xy)

def read_comp_matrix.if_54(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>) -> P.I64 & (P.I64 & (P.I64 & (P.I64 & (P.U64 & Bool)))):
  match cond:
    case True{}:
      ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, (pos, {False{} : Bool})))))
    case False{}:
      +s = P.I64.mul(M_sfnt.read_be_i16(bytes, pos), {P.I64{0, 4} : P.I64})
      (s, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, (s, (P.U64.add(pos, {P.U64{0, 2} : P.U64}), {True{} : Bool})))))

def read_comp_matrix.if_56(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>) -> P.I64 & (P.I64 & (P.I64 & (P.I64 & (P.U64 & Bool)))):
  match cond:
    case True{}:
      ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, (pos, {False{} : Bool})))))
    case False{}:
      +sx = P.I64.mul(M_sfnt.read_be_i16(bytes, pos), {P.I64{0, 4} : P.I64})
      +sy = P.I64.mul(M_sfnt.read_be_i16(bytes, P.U64.add(pos, {P.U64{0, 2} : P.U64})), {P.I64{0, 4} : P.I64})
      (sx, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, (sy, (P.U64.add(pos, {P.U64{0, 4} : P.U64}), {True{} : Bool})))))

def read_comp_matrix.if_58(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>) -> P.I64 & (P.I64 & (P.I64 & (P.I64 & (P.U64 & Bool)))):
  match cond:
    case True{}:
      ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, (pos, {False{} : Bool})))))
    case False{}:
      +xx = P.I64.mul(M_sfnt.read_be_i16(bytes, pos), {P.I64{0, 4} : P.I64})
      +xy = P.I64.mul(M_sfnt.read_be_i16(bytes, P.U64.add(pos, {P.U64{0, 2} : P.U64})), {P.I64{0, 4} : P.I64})
      +yx = P.I64.mul(M_sfnt.read_be_i16(bytes, P.U64.add(pos, {P.U64{0, 4} : P.U64})), {P.I64{0, 4} : P.I64})
      +yy = P.I64.mul(M_sfnt.read_be_i16(bytes, P.U64.add(pos, {P.U64{0, 6} : P.U64})), {P.I64{0, 4} : P.I64})
      (xx, (xy, (yx, (yy, (P.U64.add(pos, {P.U64{0, 8} : P.U64}), {True{} : Bool})))))

def read_comp_matrix.if_57(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>) -> P.I64 & (P.I64 & (P.I64 & (P.I64 & (P.U64 & Bool)))):
  match cond:
    case True{}:
      read_comp_matrix.if_58((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 8} : P.U64})), pos, bytes)
    case False{}:
      ({P.I64{0, 65536} : P.I64}, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 0} : P.I64}, ({P.I64{0, 65536} : P.I64}, (pos, {True{} : Bool})))))

def read_comp_matrix.if_55(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +flags: U32) -> P.I64 & (P.I64 & (P.I64 & (P.I64 & (P.U64 & Bool)))):
  match cond:
    case True{}:
      read_comp_matrix.if_56((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 4} : P.U64})), pos, bytes)
    case False{}:
      read_comp_matrix.if_57(U32.is_ne(U32.and(flags, {128 : U32}), {0 : U32}), pos, bytes)

def read_comp_matrix.if_53(cond: Bool, +pos: P.U64, +bytes: List<&2, U32>, +flags: U32) -> P.I64 & (P.I64 & (P.I64 & (P.I64 & (P.U64 & Bool)))):
  match cond:
    case True{}:
      read_comp_matrix.if_54((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 2} : P.U64})), pos, bytes)
    case False{}:
      read_comp_matrix.if_55(U32.is_ne(U32.and(flags, {64 : U32}), {0 : U32}), pos, bytes, flags)

def read_comp_matrix(+bytes: List<&2, U32>, +pos: P.U64, +flags: U32) -> P.I64 & (P.I64 & (P.I64 & (P.I64 & (P.U64 & Bool)))):
  read_comp_matrix.if_53(U32.is_ne(U32.and(flags, {8 : U32}), {0 : U32}), pos, bytes, flags)

def read_comp_spec.unpack_62(tup: P.I64 & (P.I64 & (P.I64 & (P.I64 & (P.U64 & Bool)))), +flags: U32, +gid: U32, +arg1: P.I64, +arg2: P.I64) -> P.Tup3<CompSpec, P.U64, Bool>:
  match tup:
    case (sxx, (sxy, (syx, (syy, (pos_m, ok_m))))):
      +spec = {CompSpec{flags, gid, arg1, arg2, sxx, sxy, syx, syy} : CompSpec}
      P.Tup3{spec, pos_m, ok_m}

def read_comp_spec.if_61(cond: Bool, +flags: U32, +gid: U32, +pos_a: P.U64, +bytes: List<&2, U32>, +arg1: P.I64, +arg2: P.I64) -> P.Tup3<CompSpec, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{CompSpec{flags, gid, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 65536} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 65536} : P.I64}} : CompSpec}, pos_a, {False{} : Bool}}
    case False{}:
      read_comp_spec.unpack_62(read_comp_matrix(bytes, pos_a, flags), flags, gid, arg1, arg2)

def read_comp_spec.unpack_60(tup: P.Tup4<P.I64, P.I64, P.U64, Bool>, +flags: U32, +gid: U32, +bytes: List<&2, U32>) -> P.Tup3<CompSpec, P.U64, Bool>:
  match tup:
    case P.Tup4{+arg1, +arg2, +pos_a, +ok_a}:
      read_comp_spec.if_61(Bool.not(ok_a), flags, gid, pos_a, bytes, arg1, arg2)

def read_comp_spec.if_59(cond: Bool, +flags: U32, +pos: P.U64, +bytes: List<&2, U32>) -> P.Tup3<CompSpec, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{CompSpec{flags, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 65536} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 65536} : P.I64}} : CompSpec}, pos, {False{} : Bool}}
    case False{}:
      +gid = M_sfnt.read_be_u16(bytes, P.U64.add(pos, {P.U64{0, 2} : P.U64}))
      read_comp_spec.unpack_60(read_comp_args(bytes, P.U64.add(pos, {P.U64{0, 4} : P.U64}), flags), flags, gid, bytes)

def read_comp_spec(+bytes: List<&2, U32>, +pos: P.U64, +flags: U32) -> P.Tup3<CompSpec, P.U64, Bool>:
  read_comp_spec.if_59((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 4} : P.U64})), flags, pos, bytes)

def transform_points_range.while_exit_64(+p: U32, +end: U32, +pts: List<&2, P.I64>, +sxx: P.I64, +sxy: P.I64, +syy: P.I64, +syx: P.I64) -> Bool:
  {True{} : Bool}

@unsafe def transform_points_range.if_65(cond: Bool, +pts: List<&2, P.I64>, +i: P.U64, +sxx: P.I64, +sxy: P.I64, +syy: P.I64, +syx: P.I64, +p: U32, +end: U32, +_fuel_63: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +x = P.List.get_i64(pts, P.U64.to_u32(P.U64.mul(i, {P.U64{0, 4} : P.U64})))
      +y = P.List.get_i64(pts, P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64})))
      +nx = P.I64.sar(P.I64.add(P.I64.mul(x, sxx), P.I64.mul(y, sxy)), {16 : U32})
      +ny = P.I64.sar(P.I64.add(P.I64.mul(y, syy), P.I64.mul(x, syx)), {16 : U32})
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(P.U64.mul(i, {P.U64{0, 4} : P.U64}))), nx)
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}))), ny)
      +p = (p + {1 : U32} : U32)
      transform_points_range.while_63(_fuel_63, U32.is_lt(p, end), p, end, pts, sxx, sxy, syy, syx)

@unsafe def transform_points_range.while_63(_fuel_63: Nat, _cond: Bool, +p: U32, +end: U32, +pts: List<&2, P.I64>, +sxx: P.I64, +sxy: P.I64, +syy: P.I64, +syx: P.I64) -> Bool:
  match _fuel_63 _cond:
    case 0n _:
      transform_points_range.while_exit_64(p, end, pts, sxx, sxy, syy, syx)
    case 1n+_ False{}:
      transform_points_range.while_exit_64(p, end, pts, sxx, sxy, syy, syx)
    case 1n+_fuel_63 True{}:
      +i = P.U64.from_u32(p)
      transform_points_range.if_65(P.U64.is_ge(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, pts))), pts, i, sxx, sxy, syy, syx, p, end, _fuel_63)

def transform_points_range(+pts: List<&2, P.I64>, +base: U32, +end: U32, +sxx: P.I64, +sxy: P.I64, +syx: P.I64, +syy: P.I64) -> Bool:
  +p = base
  transform_points_range.while_63(U32.to_nat(65536), U32.is_lt(p, end), p, end, pts, sxx, sxy, syy, syx)

def translate_points_range.while_exit_67(+p: U32, +end: U32, +pts: List<&2, P.I64>, +dx: P.I64, +dy: P.I64) -> Bool:
  {True{} : Bool}

@unsafe def translate_points_range.if_68(cond: Bool, +pts: List<&2, P.I64>, +i: P.U64, +dx: P.I64, +dy: P.I64, +p: U32, +end: U32, +_fuel_66: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(P.U64.mul(i, {P.U64{0, 4} : P.U64}))), P.I64.add(P.List.get_i64(pts, P.U64.to_u32(P.U64.mul(i, {P.U64{0, 4} : P.U64}))), dx))
      +pts = P.List.set_at(P.I64, pts, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}))), P.I64.add(P.List.get_i64(pts, P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}))), dy))
      +p = (p + {1 : U32} : U32)
      translate_points_range.while_66(_fuel_66, U32.is_lt(p, end), p, end, pts, dx, dy)

@unsafe def translate_points_range.while_66(_fuel_66: Nat, _cond: Bool, +p: U32, +end: U32, +pts: List<&2, P.I64>, +dx: P.I64, +dy: P.I64) -> Bool:
  match _fuel_66 _cond:
    case 0n _:
      translate_points_range.while_exit_67(p, end, pts, dx, dy)
    case 1n+_ False{}:
      translate_points_range.while_exit_67(p, end, pts, dx, dy)
    case 1n+_fuel_66 True{}:
      +i = P.U64.from_u32(p)
      translate_points_range.if_68(P.U64.is_ge(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, pts))), pts, i, dx, dy, p, end, _fuel_66)

def translate_points_range(+pts: List<&2, P.I64>, +base: U32, +end: U32, +dx: P.I64, +dy: P.I64) -> Bool:
  +p = base
  translate_points_range.while_66(U32.to_nat(65536), U32.is_lt(p, end), p, end, pts, dx, dy)

@unsafe def decode_composite.while_exit_71(+guard: U32, +pos: P.U64, +bytes: List<&2, U32>, +st: DecodeState, +ctx: GlyfCtx, +depth: U32, +glyph_base: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  st

@unsafe def decode_composite.if_76(cond: Bool, +st: DecodeState, +guard: U32, +_fuel_70: Nat, +pos: P.U64, +bytes: List<&2, U32>, +ctx: GlyfCtx, +depth: U32, +glyph_base: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  match cond:
    case True{}:
      st
    case False{}:
      +guard = (guard + {1 : U32} : U32)
      decode_composite.while_70(_fuel_70, U32.is_lt(guard, {64 : U32}), guard, pos, bytes, st, ctx, depth, glyph_base, pts, starts)

@unsafe def decode_composite.if_75(cond: Bool, +st: DecodeState, +flags: U32, +guard: U32, +_fuel_70: Nat, +pos: P.U64, +bytes: List<&2, U32>, +ctx: GlyfCtx, +depth: U32, +glyph_base: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  match cond:
    case True{}:
      st
    case False{}:
      decode_composite.if_76(U32.is_eq(U32.and(flags, {32 : U32}), {0 : U32}), st, guard, _fuel_70, pos, bytes, ctx, depth, glyph_base, pts, starts)

@unsafe def decode_composite.if_74(cond: Bool, +st: DecodeState, +pos: P.U64, +pos2: P.U64, +bytes: List<&2, U32>, +ctx: GlyfCtx, +spec: CompSpec, +depth: U32, +glyph_base: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +flags: U32, +guard: U32, +_fuel_70: Nat) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      +pos = pos2
      +st = apply_component(bytes, ctx, spec, depth, st, glyph_base, pts, starts)
      decode_composite.if_75(Bool.not(DecodeState.get_ok(st)), st, flags, guard, _fuel_70, pos, bytes, ctx, depth, glyph_base, pts, starts)

@unsafe def decode_composite.unpack_73(tup: P.Tup3<CompSpec, P.U64, Bool>, +st: DecodeState, +pos: P.U64, +bytes: List<&2, U32>, +ctx: GlyfCtx, +depth: U32, +glyph_base: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +flags: U32, +guard: U32, +_fuel_70: Nat) -> DecodeState:
  match tup:
    case P.Tup3{+spec, +pos2, +ok_s}:
      decode_composite.if_74(Bool.not(ok_s), st, pos, pos2, bytes, ctx, spec, depth, glyph_base, pts, starts, flags, guard, _fuel_70)

@unsafe def decode_composite.if_72(cond: Bool, +st: DecodeState, +bytes: List<&2, U32>, +pos: P.U64, +ctx: GlyfCtx, +depth: U32, +glyph_base: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +guard: U32, +_fuel_70: Nat) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      +flags = M_sfnt.read_be_u16(bytes, pos)
      decode_composite.unpack_73(read_comp_spec(bytes, pos, flags), st, pos, bytes, ctx, depth, glyph_base, pts, starts, flags, guard, _fuel_70)

@unsafe def decode_composite.while_70(_fuel_70: Nat, _cond: Bool, +guard: U32, +pos: P.U64, +bytes: List<&2, U32>, +st: DecodeState, +ctx: GlyfCtx, +depth: U32, +glyph_base: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  match _fuel_70 _cond:
    case 0n _:
      decode_composite.while_exit_71(guard, pos, bytes, st, ctx, depth, glyph_base, pts, starts)
    case 1n+_ False{}:
      decode_composite.while_exit_71(guard, pos, bytes, st, ctx, depth, glyph_base, pts, starts)
    case 1n+_fuel_70 True{}:
      decode_composite.if_72((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 4} : P.U64})), st, bytes, pos, ctx, depth, glyph_base, pts, starts, guard, _fuel_70)

@unsafe def decode_composite.if_69(cond: Bool, +st0: DecodeState, +start: U32, +bytes: List<&2, U32>, +ctx: GlyfCtx, +depth: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st0)
    case False{}:
      +glyph_base = DecodeState.get_n_pts(st0)
      +st = st0
      +pos = P.U64.add(P.U64.from_u32(start), {P.U64{0, 10} : P.U64})
      +guard = {0 : U32}
      decode_composite.while_70(U32.to_nat(65536), U32.is_lt(guard, {64 : U32}), guard, pos, bytes, st, ctx, depth, glyph_base, pts, starts)

@unsafe def decode_composite(+bytes: List<&2, U32>, +ctx: GlyfCtx, +start: U32, +depth: U32, +st0: DecodeState, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  decode_composite.if_69(U32.is_gt(depth, {8 : U32}), st0, start, bytes, ctx, depth, pts, starts)

@unsafe def decode_glyph.if_83(cond: Bool, +bytes: List<&2, U32>, +start: U32, +nc: P.I64, +st: DecodeState, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +ctx: GlyfCtx, +depth: U32) -> DecodeState:
  match cond:
    case True{}:
      decode_simple(bytes, start, P.I64.to_u32(nc), st, pts, starts)
    case False{}:
      decode_composite(bytes, ctx, start, depth, st, pts, starts)

@unsafe def decode_glyph.if_82(cond: Bool, +st: DecodeState, +nc: P.I64, +bytes: List<&2, U32>, +start: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +ctx: GlyfCtx, +depth: U32) -> DecodeState:
  match cond:
    case True{}:
      st
    case False{}:
      decode_glyph.if_83(P.I64.is_gt(nc, {P.I64{0, 0} : P.I64}), bytes, start, nc, st, pts, starts, ctx, depth)

@unsafe def decode_glyph.if_81(cond: Bool, +st: DecodeState, +bytes: List<&2, U32>, +s: P.U64, +start: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +ctx: GlyfCtx, +depth: U32) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      +nc = M_sfnt.read_be_i16(bytes, s)
      decode_glyph.if_82(P.I64.is_eq(nc, {P.I64{0, 0} : P.I64}), st, nc, bytes, start, pts, starts, ctx, depth)

@unsafe def decode_glyph.if_80(cond: Bool, +st: DecodeState, +start: U32, +bytes: List<&2, U32>, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +ctx: GlyfCtx, +depth: U32) -> DecodeState:
  match cond:
    case True{}:
      st
    case False{}:
      +s = P.U64.from_u32(start)
      decode_glyph.if_81((P.U64.is_ge(s, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), s), {P.U64{0, 10} : P.U64})), st, bytes, s, start, pts, starts, ctx, depth)

@unsafe def decode_glyph.if_79(cond: Bool, +st: DecodeState, +len: U32, +start: U32, +bytes: List<&2, U32>, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +ctx: GlyfCtx, +depth: U32) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      decode_glyph.if_80(U32.is_eq(len, {0 : U32}), st, start, bytes, pts, starts, ctx, depth)

@unsafe def decode_glyph.unpack_78(tup: P.Tup3<U32, U32, Bool>, +st: DecodeState, +bytes: List<&2, U32>, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +ctx: GlyfCtx, +depth: U32) -> DecodeState:
  match tup:
    case P.Tup3{+start, +len, +okr}:
      decode_glyph.if_79(Bool.not(okr), st, len, start, bytes, pts, starts, ctx, depth)

@unsafe def decode_glyph.if_77(cond: Bool, +st: DecodeState, +bytes: List<&2, U32>, +ctx: GlyfCtx, +gid: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>, +depth: U32) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st)
    case False{}:
      decode_glyph.unpack_78(M_sfnt.glyph_range(bytes, GlyfCtx.get_loca_off(ctx), GlyfCtx.get_loca_len(ctx), GlyfCtx.get_loc_fmt(ctx), GlyfCtx.get_glyf_off(ctx), GlyfCtx.get_num_glyphs(ctx), gid), st, bytes, pts, starts, ctx, depth)

@unsafe def decode_glyph(+bytes: List<&2, U32>, +ctx: GlyfCtx, +gid: U32, +depth: U32, +st: DecodeState, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  decode_glyph.if_77(((Bool.not(DecodeState.get_ok(st)) || U32.is_gt(depth, {8 : U32})) || U32.is_ge(gid, GlyfCtx.get_num_glyphs(ctx))), st, bytes, ctx, gid, pts, starts, depth)

@unsafe def apply_component.if_87(cond: Bool, +st2: DecodeState) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st2)
    case False{}:
      st2

@unsafe def apply_component.if_91(cond: Bool, +st2: DecodeState) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st2)
    case False{}:
      st2

@unsafe def apply_component.if_92(cond: Bool, +st2: DecodeState) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st2)
    case False{}:
      st2

@unsafe def apply_component.if_90(cond: Bool, +dx: P.I64, +pts: List<&2, P.I64>, +ai: U32, +ci: U32, +dy: P.I64, +base_pts: U32, +end_pts: U32, +st2: DecodeState) -> DecodeState:
  match cond:
    case True{}:
      +dx = P.I64.sub(P.List.get_i64(pts, P.U64.to_u32(P.U64.mul(P.U64.from_u32(ai), {P.U64{0, 4} : P.U64}))), P.List.get_i64(pts, P.U64.to_u32(P.U64.mul(P.U64.from_u32(ci), {P.U64{0, 4} : P.U64}))))
      +dy = P.I64.sub(P.List.get_i64(pts, P.U64.to_u32(P.U64.add(P.U64.mul(P.U64.from_u32(ai), {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}))), P.List.get_i64(pts, P.U64.to_u32(P.U64.add(P.U64.mul(P.U64.from_u32(ci), {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64}))))
      apply_component.if_91(Bool.not(translate_points_range(pts, base_pts, end_pts, dx, dy)), st2)
    case False{}:
      apply_component.if_92(Bool.not(translate_points_range(pts, base_pts, end_pts, dx, dy)), st2)

@unsafe def apply_component.if_93(cond: Bool, +st2: DecodeState) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st2)
    case False{}:
      st2

@unsafe def apply_component.if_89(cond: Bool, +glyph_base: U32, +spec: CompSpec, +base_pts: U32, +pts: List<&2, P.I64>, +dx: P.I64, +dy: P.I64, +end_pts: U32, +st2: DecodeState) -> DecodeState:
  match cond:
    case True{}:
      +ai = (glyph_base + P.I64.to_u32(CompSpec.get_arg1(spec)) : U32)
      +ci = (base_pts + P.I64.to_u32(CompSpec.get_arg2(spec)) : U32)
      apply_component.if_90((pt_index_ok(pts, ai) && pt_index_ok(pts, ci)), dx, pts, ai, ci, dy, base_pts, end_pts, st2)
    case False{}:
      apply_component.if_93(Bool.not(translate_points_range(pts, base_pts, end_pts, dx, dy)), st2)

@unsafe def apply_component.if_94(cond: Bool, +st2: DecodeState) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st2)
    case False{}:
      st2

@unsafe def apply_component.if_88(cond: Bool, +base_pts: U32, +glyph_base: U32, +spec: CompSpec, +end_pts: U32, +pts: List<&2, P.I64>, +dx: P.I64, +dy: P.I64, +st2: DecodeState) -> DecodeState:
  match cond:
    case True{}:
      +acc_n = (base_pts - glyph_base : U32)
      apply_component.if_89((U32.is_lt(P.I64.to_u32(CompSpec.get_arg1(spec)), acc_n) && U32.is_lt(P.I64.to_u32(CompSpec.get_arg2(spec)), (end_pts - base_pts : U32))), glyph_base, spec, base_pts, pts, dx, dy, end_pts, st2)
    case False{}:
      apply_component.if_94(Bool.not(translate_points_range(pts, base_pts, end_pts, dx, dy)), st2)

@unsafe def apply_component.if_86(cond: Bool, +dx: P.I64, +spec: CompSpec, +dy: P.I64, +pts: List<&2, P.I64>, +base_pts: U32, +end_pts: U32, +st2: DecodeState, +glyph_base: U32) -> DecodeState:
  match cond:
    case True{}:
      +dx = P.I64.mul(CompSpec.get_arg1(spec), {P.I64{0, 65536} : P.I64})
      +dy = P.I64.mul(CompSpec.get_arg2(spec), {P.I64{0, 65536} : P.I64})
      apply_component.if_87(Bool.not(translate_points_range(pts, base_pts, end_pts, dx, dy)), st2)
    case False{}:
      apply_component.if_88((P.I64.is_ge(CompSpec.get_arg1(spec), {P.I64{0, 0} : P.I64}) && P.I64.is_ge(CompSpec.get_arg2(spec), {P.I64{0, 0} : P.I64})), base_pts, glyph_base, spec, end_pts, pts, dx, dy, st2)

@unsafe def apply_component.if_85(cond: Bool, +st2: DecodeState, +spec: CompSpec, +base_pts: U32, +glyph_base: U32, +end_pts: U32, +pts: List<&2, P.I64>) -> DecodeState:
  match cond:
    case True{}:
      bad_state(st2)
    case False{}:
      +dx = {P.I64{0, 0} : P.I64}
      +dy = {P.I64{0, 0} : P.I64}
      apply_component.if_86(U32.is_ne(U32.and(CompSpec.get_flags(spec), {2 : U32}), {0 : U32}), dx, spec, dy, pts, base_pts, end_pts, st2, glyph_base)

@unsafe def apply_component.if_84(cond: Bool, +st2: DecodeState, +pts: List<&2, P.I64>, +base_pts: U32, +spec: CompSpec, +glyph_base: U32) -> DecodeState:
  match cond:
    case True{}:
      st2
    case False{}:
      +end_pts = DecodeState.get_n_pts(st2)
      apply_component.if_85(Bool.not(transform_points_range(pts, base_pts, end_pts, CompSpec.get_sxx(spec), CompSpec.get_sxy(spec), CompSpec.get_syx(spec), CompSpec.get_syy(spec))), st2, spec, base_pts, glyph_base, end_pts, pts)

@unsafe def apply_component(+bytes: List<&2, U32>, +ctx: GlyfCtx, +spec: CompSpec, +depth: U32, +st: DecodeState, +glyph_base: U32, +pts: List<&2, P.I64>, +starts: List<&2, U32>) -> DecodeState:
  +base_pts = DecodeState.get_n_pts(st)
  +st2 = decode_glyph(bytes, ctx, CompSpec.get_gid(spec), (depth + {1 : U32} : U32), st, pts, starts)
  apply_component.if_84(Bool.not(DecodeState.get_ok(st2)), st2, pts, base_pts, spec, glyph_base)

def transform_points.while_exit_98(+i: P.U64, +n_pts: U32, +pts: List<&2, P.I64>, +out_x: List<&2, P.I64>, +pen_x_q16: P.I64, +scale_q16: P.I64, +out_y: List<&2, P.I64>, +baseline_y_q16: P.I64) -> Bool:
  {True{} : Bool}

def transform_points.while_97(_fuel_97: Nat, _cond: Bool, +i: P.U64, +n_pts: U32, +pts: List<&2, P.I64>, +out_x: List<&2, P.I64>, +pen_x_q16: P.I64, +scale_q16: P.I64, +out_y: List<&2, P.I64>, +baseline_y_q16: P.I64) -> Bool:
  match _fuel_97 _cond:
    case 0n _:
      transform_points.while_exit_98(i, n_pts, pts, out_x, pen_x_q16, scale_q16, out_y, baseline_y_q16)
    case 1n+_ False{}:
      transform_points.while_exit_98(i, n_pts, pts, out_x, pen_x_q16, scale_q16, out_y, baseline_y_q16)
    case 1n+_fuel_97 True{}:
      +fx = P.List.get_i64(pts, P.U64.to_u32(P.U64.mul(i, {P.U64{0, 4} : P.U64})))
      +fy = P.List.get_i64(pts, P.U64.to_u32(P.U64.add(P.U64.mul(i, {P.U64{0, 4} : P.U64}), {P.U64{0, 1} : P.U64})))
      +out_x = P.List.set_at(P.I64, out_x, U32.to_nat(P.U64.to_u32(i)), P.I64.add(pen_x_q16, P.I64.sar(P.I64.mul(fx, scale_q16), {16 : U32})))
      +out_y = P.List.set_at(P.I64, out_y, U32.to_nat(P.U64.to_u32(i)), P.I64.sub(baseline_y_q16, P.I64.sar(P.I64.mul(fy, scale_q16), {16 : U32})))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_points.while_97(_fuel_97, P.U64.is_lt(i, P.U64.from_u32(n_pts)), i, n_pts, pts, out_x, pen_x_q16, scale_q16, out_y, baseline_y_q16)

def transform_points.if_96(cond: Bool, +n_pts: U32, +pts: List<&2, P.I64>, +out_x: List<&2, P.I64>, +pen_x_q16: P.I64, +scale_q16: P.I64, +out_y: List<&2, P.I64>, +baseline_y_q16: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      transform_points.while_97(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(n_pts)), i, n_pts, pts, out_x, pen_x_q16, scale_q16, out_y, baseline_y_q16)

def transform_points.if_95(cond: Bool, +n_pts: U32, +pts: List<&2, P.I64>, +out_x: List<&2, P.I64>, +pen_x_q16: P.I64, +scale_q16: P.I64, +out_y: List<&2, P.I64>, +baseline_y_q16: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      transform_points.if_96(P.U64.is_gt(P.U64.mul(P.U64.from_u32(n_pts), {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, pts))), n_pts, pts, out_x, pen_x_q16, scale_q16, out_y, baseline_y_q16)

def transform_points(+pts: List<&2, P.I64>, +n_pts: U32, +scale_q16: P.I64, +pen_x_q16: P.I64, +baseline_y_q16: P.I64, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>) -> Bool:
  transform_points.if_95((P.U64.is_gt(P.U64.from_u32(n_pts), P.U64.from_u32(P.List.len_u32(P.I64, out_x))) || P.U64.is_gt(P.U64.from_u32(n_pts), P.U64.from_u32(P.List.len_u32(P.I64, out_y)))), n_pts, pts, out_x, pen_x_q16, scale_q16, out_y, baseline_y_q16)

def on_curve.if_100(cond: Bool, +pts: List<&2, P.I64>, +p: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      P.I64.is_ne(P.List.get_i64(pts, P.U64.to_u32(p)), {P.I64{0, 0} : P.I64})

def on_curve.if_99(cond: Bool, +idx: P.U64, +pts: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +p = P.U64.add(P.U64.mul(idx, {P.U64{0, 4} : P.U64}), {P.U64{0, 2} : P.U64})
      on_curve.if_100(P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(P.I64, pts))), pts, p)

def on_curve(+pts: List<&2, P.I64>, +idx: P.U64) -> Bool:
  on_curve.if_99(P.U64.is_gt(idx, {P.U64{0, 1073741823} : P.U64}), idx, pts)

def emit_point.if_103(cond: Bool, +poly_x: List<&2, P.I64>, +idx: P.U64, +x: P.I64, +poly_y: List<&2, P.I64>, +y: P.I64, +meta: List<&2, U32>, +n: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +poly_x = P.List.set_at(P.I64, poly_x, U32.to_nat(P.U64.to_u32(idx)), x)
      +poly_y = P.List.set_at(P.I64, poly_y, U32.to_nat(P.U64.to_u32(idx)), y)
      +meta = P.List.set_at(U32, meta, U32.to_nat({0 : U32}), (n + {1 : U32} : U32))
      {True{} : Bool}

def emit_point.if_102(cond: Bool, +n: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +x: P.I64, +y: P.I64, +meta: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +idx = P.U64.from_u32(n)
      emit_point.if_103((P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I64, poly_x))) || P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I64, poly_y)))), poly_x, idx, x, poly_y, y, meta, n)

def emit_point.if_101(cond: Bool, +meta: List<&2, U32>, +max_poly: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +x: P.I64, +y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +n = P.List.get_u32(meta, {0 : U32})
      emit_point.if_102(U32.is_ge(n, max_poly), n, poly_x, poly_y, x, y, meta)

def emit_point(+poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +x: P.I64, +y: P.I64) -> Bool:
  emit_point.if_101(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, meta)), {P.U64{0, 2} : P.U64}), meta, max_poly, poly_x, poly_y, x, y)

def emit_quad.while_exit_105(+k: P.I64, +x0: P.I64, +cx: P.I64, +x2: P.I64, +y0: P.I64, +cy: P.I64, +y2: P.I64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  {True{} : Bool}

@unsafe def emit_quad.if_106(cond: Bool, +k: P.I64, +_fuel_104: Nat, +x0: P.I64, +cx: P.I64, +x2: P.I64, +y0: P.I64, +cy: P.I64, +y2: P.I64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = P.I64.add(k, {P.I64{0, 1} : P.I64})
      emit_quad.while_104(_fuel_104, P.I64.is_le(k, FLATTEN_CURVE_SEGMENTS()), k, x0, cx, x2, y0, cy, y2, poly_x, poly_y, meta, max_poly)

@unsafe def emit_quad.while_104(_fuel_104: Nat, _cond: Bool, +k: P.I64, +x0: P.I64, +cx: P.I64, +x2: P.I64, +y0: P.I64, +cy: P.I64, +y2: P.I64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match _fuel_104 _cond:
    case 0n _:
      emit_quad.while_exit_105(k, x0, cx, x2, y0, cy, y2, poly_x, poly_y, meta, max_poly)
    case 1n+_ False{}:
      emit_quad.while_exit_105(k, x0, cx, x2, y0, cy, y2, poly_x, poly_y, meta, max_poly)
    case 1n+_fuel_104 True{}:
      +a = P.I64.sub(FLATTEN_CURVE_SEGMENTS(), k)
      +b = k
      +w0 = P.I64.mul(a, a)
      +w1 = P.I64.mul(P.I64.mul({P.I64{0, 2} : P.I64}, a), b)
      +w2 = P.I64.mul(b, b)
      +x = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(w0, x0), P.I64.mul(w1, cx)), P.I64.mul(w2, x2)), {P.I64{0, 64} : P.I64})
      +y = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(w0, y0), P.I64.mul(w1, cy)), P.I64.mul(w2, y2)), {P.I64{0, 64} : P.I64})
      emit_quad.if_106(Bool.not(emit_point(poly_x, poly_y, meta, max_poly, x, y)), k, _fuel_104, x0, cx, x2, y0, cy, y2, poly_x, poly_y, meta, max_poly)

def emit_quad(+poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +x0: P.I64, +y0: P.I64, +cx: P.I64, +cy: P.I64, +x2: P.I64, +y2: P.I64) -> Bool:
  +k = {P.I64{0, 1} : P.I64}
  emit_quad.while_104(U32.to_nat(65536), P.I64.is_le(k, FLATTEN_CURVE_SEGMENTS()), k, x0, cx, x2, y0, cy, y2, poly_x, poly_y, meta, max_poly)

def contour_step.if_109(cond: Bool, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +px: P.I64, +py: P.I64) -> Bool & (P.I64 & (P.I64 & (P.I64 & (P.I64 & Bool)))):
  match cond:
    case True{}:
      ({False{} : Bool}, (cur_x, (cur_y, (ctrl_x, (ctrl_y, {False{} : Bool})))))
    case False{}:
      ({True{} : Bool}, (px, (py, (ctrl_x, (ctrl_y, {False{} : Bool})))))

def contour_step.if_110(cond: Bool, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +px: P.I64, +py: P.I64) -> Bool & (P.I64 & (P.I64 & (P.I64 & (P.I64 & Bool)))):
  match cond:
    case True{}:
      ({False{} : Bool}, (cur_x, (cur_y, (ctrl_x, (ctrl_y, {False{} : Bool})))))
    case False{}:
      ({True{} : Bool}, (px, (py, (ctrl_x, (ctrl_y, {False{} : Bool})))))

def contour_step.if_108(cond: Bool, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +px: P.I64, +py: P.I64) -> Bool & (P.I64 & (P.I64 & (P.I64 & (P.I64 & Bool)))):
  match cond:
    case True{}:
      contour_step.if_109(Bool.not(emit_quad(poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, px, py)), cur_x, cur_y, ctrl_x, ctrl_y, px, py)
    case False{}:
      contour_step.if_110(Bool.not(emit_point(poly_x, poly_y, meta, max_poly, px, py)), cur_x, cur_y, ctrl_x, ctrl_y, px, py)

def contour_step.if_112(cond: Bool, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +mx: P.I64, +my: P.I64, +px: P.I64, +py: P.I64) -> Bool & (P.I64 & (P.I64 & (P.I64 & (P.I64 & Bool)))):
  match cond:
    case True{}:
      ({False{} : Bool}, (cur_x, (cur_y, (ctrl_x, (ctrl_y, {False{} : Bool})))))
    case False{}:
      ({True{} : Bool}, (mx, (my, (px, (py, {True{} : Bool})))))

def contour_step.if_111(cond: Bool, +ctrl_x: P.I64, +px: P.I64, +ctrl_y: P.I64, +py: P.I64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64) -> Bool & (P.I64 & (P.I64 & (P.I64 & (P.I64 & Bool)))):
  match cond:
    case True{}:
      +mx = P.I64.div(P.I64.add(ctrl_x, px), {P.I64{0, 2} : P.I64})
      +my = P.I64.div(P.I64.add(ctrl_y, py), {P.I64{0, 2} : P.I64})
      contour_step.if_112(Bool.not(emit_quad(poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, mx, my)), cur_x, cur_y, ctrl_x, ctrl_y, mx, my, px, py)
    case False{}:
      ({True{} : Bool}, (cur_x, (cur_y, (px, (py, {True{} : Bool})))))

def contour_step.if_107(cond: Bool, +have_ctrl_in: Bool, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +px: P.I64, +py: P.I64) -> Bool & (P.I64 & (P.I64 & (P.I64 & (P.I64 & Bool)))):
  match cond:
    case True{}:
      contour_step.if_108(have_ctrl_in, poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, px, py)
    case False{}:
      contour_step.if_111(have_ctrl_in, ctrl_x, px, ctrl_y, py, poly_x, poly_y, meta, max_poly, cur_x, cur_y)

def contour_step(+px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +idx: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +have_ctrl_in: Bool) -> Bool & (P.I64 & (P.I64 & (P.I64 & (P.I64 & Bool)))):
  +px = P.List.get_i64(px_x, P.U64.to_u32(idx))
  +py = P.List.get_i64(px_y, P.U64.to_u32(idx))
  contour_step.if_107(on_curve(pts, idx), have_ctrl_in, poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, px, py)

def flatten_contour_from_on.while_exit_115(+j: P.U64, +n: P.U64, +s: P.U64, +k: P.U64, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +have_ctrl: Bool) -> Bool:
  {True{} : Bool}

@unsafe def flatten_contour_from_on.if_117(cond: Bool, +cur_x: P.I64, +nx: P.I64, +cur_y: P.I64, +ny: P.I64, +ctrl_x: P.I64, +cx: P.I64, +ctrl_y: P.I64, +cy: P.I64, +have_ctrl: Bool, +hc: Bool, +j: P.U64, +n: P.U64, +_fuel_114: Nat, +s: P.U64, +k: P.U64, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cur_x = nx
      +cur_y = ny
      +ctrl_x = cx
      +ctrl_y = cy
      +have_ctrl = hc
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      flatten_contour_from_on.while_114(_fuel_114, P.U64.is_le(j, n), j, n, s, k, px_x, px_y, pts, poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, have_ctrl)

def flatten_contour_from_on.unpack_116(tup: Bool & (P.I64 & (P.I64 & (P.I64 & (P.I64 & Bool)))), +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +have_ctrl: Bool, +j: P.U64, +n: P.U64, +_fuel_114: Nat, +s: P.U64, +k: P.U64, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match tup:
    case (ok, (nx, (ny, (cx, (cy, hc))))):
      flatten_contour_from_on.if_117(Bool.not(ok), cur_x, nx, cur_y, ny, ctrl_x, cx, ctrl_y, cy, have_ctrl, hc, j, n, _fuel_114, s, k, px_x, px_y, pts, poly_x, poly_y, meta, max_poly)

@unsafe def flatten_contour_from_on.while_114(_fuel_114: Nat, _cond: Bool, +j: P.U64, +n: P.U64, +s: P.U64, +k: P.U64, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +have_ctrl: Bool) -> Bool:
  match _fuel_114 _cond:
    case 0n _:
      flatten_contour_from_on.while_exit_115(j, n, s, k, px_x, px_y, pts, poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, have_ctrl)
    case 1n+_ False{}:
      flatten_contour_from_on.while_exit_115(j, n, s, k, px_x, px_y, pts, poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, have_ctrl)
    case 1n+_fuel_114 True{}:
      +idx = P.U64.add(s, P.U64.mod(P.U64.add(k, j), n))
      flatten_contour_from_on.unpack_116(contour_step(px_x, px_y, pts, idx, poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, have_ctrl), cur_x, cur_y, ctrl_x, ctrl_y, have_ctrl, j, n, _fuel_114, s, k, px_x, px_y, pts, poly_x, poly_y, meta, max_poly)

def flatten_contour_from_on.if_113(cond: Bool, +sx: P.I64, +sy: P.I64, +n: P.U64, +s: P.U64, +k: P.U64, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cur_x = sx
      +cur_y = sy
      +have_ctrl = {False{} : Bool}
      +ctrl_x = {P.I64{0, 0} : P.I64}
      +ctrl_y = {P.I64{0, 0} : P.I64}
      +j = {P.U64{0, 1} : P.U64}
      flatten_contour_from_on.while_114(U32.to_nat(65536), P.U64.is_le(j, n), j, n, s, k, px_x, px_y, pts, poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, have_ctrl)

def flatten_contour_from_on(+px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +s: P.U64, +n: P.U64, +k: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  +sx = P.List.get_i64(px_x, P.U64.to_u32(P.U64.add(s, k)))
  +sy = P.List.get_i64(px_y, P.U64.to_u32(P.U64.add(s, k)))
  flatten_contour_from_on.if_113(Bool.not(emit_point(poly_x, poly_y, meta, max_poly, sx, sy)), sx, sy, n, s, k, px_x, px_y, pts, poly_x, poly_y, meta, max_poly)

def flatten_contour_all_off.if_121(cond: Bool, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +ctrl_x: P.I64, +ctrl_y: P.I64, +sx: P.I64, +sy: P.I64) -> Bool:
  match cond:
    case True{}:
      emit_quad(poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, sx, sy)
    case False{}:
      {True{} : Bool}

def flatten_contour_all_off.while_exit_120(+i: P.U64, +n: P.U64, +px_x: List<&2, P.I64>, +s: P.U64, +px_y: List<&2, P.I64>, +have_ctrl: Bool, +ctrl_x: P.I64, +ctrl_y: P.I64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +sx: P.I64, +sy: P.I64) -> Bool:
  flatten_contour_all_off.if_121(have_ctrl, poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, sx, sy)

@unsafe def flatten_contour_all_off.if_123(cond: Bool, +cur_x: P.I64, +mx: P.I64, +cur_y: P.I64, +my: P.I64, +ctrl_x: P.I64, +px: P.I64, +ctrl_y: P.I64, +py: P.I64, +i: P.U64, +n: P.U64, +_fuel_119: Nat, +px_x: List<&2, P.I64>, +s: P.U64, +px_y: List<&2, P.I64>, +have_ctrl: Bool, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +sx: P.I64, +sy: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cur_x = mx
      +cur_y = my
      +ctrl_x = px
      +ctrl_y = py
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      flatten_contour_all_off.while_119(_fuel_119, P.U64.is_lt(i, n), i, n, px_x, s, px_y, have_ctrl, ctrl_x, ctrl_y, poly_x, poly_y, meta, max_poly, cur_x, cur_y, sx, sy)

@unsafe def flatten_contour_all_off.if_122(cond: Bool, +ctrl_x: P.I64, +px: P.I64, +ctrl_y: P.I64, +py: P.I64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +i: P.U64, +n: P.U64, +_fuel_119: Nat, +px_x: List<&2, P.I64>, +s: P.U64, +px_y: List<&2, P.I64>, +have_ctrl: Bool, +sx: P.I64, +sy: P.I64) -> Bool:
  match cond:
    case True{}:
      +mx = P.I64.div(P.I64.add(ctrl_x, px), {P.I64{0, 2} : P.I64})
      +my = P.I64.div(P.I64.add(ctrl_y, py), {P.I64{0, 2} : P.I64})
      flatten_contour_all_off.if_123(Bool.not(emit_quad(poly_x, poly_y, meta, max_poly, cur_x, cur_y, ctrl_x, ctrl_y, mx, my)), cur_x, mx, cur_y, my, ctrl_x, px, ctrl_y, py, i, n, _fuel_119, px_x, s, px_y, have_ctrl, poly_x, poly_y, meta, max_poly, sx, sy)
    case False{}:
      +ctrl_x = px
      +ctrl_y = py
      +have_ctrl = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      flatten_contour_all_off.while_119(_fuel_119, P.U64.is_lt(i, n), i, n, px_x, s, px_y, have_ctrl, ctrl_x, ctrl_y, poly_x, poly_y, meta, max_poly, cur_x, cur_y, sx, sy)

@unsafe def flatten_contour_all_off.while_119(_fuel_119: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +px_x: List<&2, P.I64>, +s: P.U64, +px_y: List<&2, P.I64>, +have_ctrl: Bool, +ctrl_x: P.I64, +ctrl_y: P.I64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +cur_x: P.I64, +cur_y: P.I64, +sx: P.I64, +sy: P.I64) -> Bool:
  match _fuel_119 _cond:
    case 0n _:
      flatten_contour_all_off.while_exit_120(i, n, px_x, s, px_y, have_ctrl, ctrl_x, ctrl_y, poly_x, poly_y, meta, max_poly, cur_x, cur_y, sx, sy)
    case 1n+_ False{}:
      flatten_contour_all_off.while_exit_120(i, n, px_x, s, px_y, have_ctrl, ctrl_x, ctrl_y, poly_x, poly_y, meta, max_poly, cur_x, cur_y, sx, sy)
    case 1n+_fuel_119 True{}:
      +px = P.List.get_i64(px_x, P.U64.to_u32(P.U64.add(s, i)))
      +py = P.List.get_i64(px_y, P.U64.to_u32(P.U64.add(s, i)))
      flatten_contour_all_off.if_122(have_ctrl, ctrl_x, px, ctrl_y, py, poly_x, poly_y, meta, max_poly, cur_x, cur_y, i, n, _fuel_119, px_x, s, px_y, have_ctrl, sx, sy)

def flatten_contour_all_off.if_118(cond: Bool, +sx: P.I64, +sy: P.I64, +n: P.U64, +px_x: List<&2, P.I64>, +s: P.U64, +px_y: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cur_x = sx
      +cur_y = sy
      +have_ctrl = {False{} : Bool}
      +ctrl_x = {P.I64{0, 0} : P.I64}
      +ctrl_y = {P.I64{0, 0} : P.I64}
      +i = {P.U64{0, 0} : P.U64}
      flatten_contour_all_off.while_119(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, px_x, s, px_y, have_ctrl, ctrl_x, ctrl_y, poly_x, poly_y, meta, max_poly, cur_x, cur_y, sx, sy)

def flatten_contour_all_off(+px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +s: P.U64, +n: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  +lx = P.List.get_i64(px_x, P.U64.to_u32(P.U64.sub(P.U64.add(s, n), {P.U64{0, 1} : P.U64})))
  +ly = P.List.get_i64(px_y, P.U64.to_u32(P.U64.sub(P.U64.add(s, n), {P.U64{0, 1} : P.U64})))
  +fx = P.List.get_i64(px_x, P.U64.to_u32(s))
  +fy = P.List.get_i64(px_y, P.U64.to_u32(s))
  +sx = P.I64.div(P.I64.add(lx, fx), {P.I64{0, 2} : P.I64})
  +sy = P.I64.div(P.I64.add(ly, fy), {P.I64{0, 2} : P.I64})
  flatten_contour_all_off.if_118(Bool.not(emit_point(poly_x, poly_y, meta, max_poly, sx, sy)), sx, sy, n, px_x, s, px_y, poly_x, poly_y, meta, max_poly)

def flatten_one_contour.if_127(cond: Bool, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +s: P.U64, +n: P.U64, +k: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match cond:
    case True{}:
      flatten_contour_from_on(px_x, px_y, pts, s, n, k, poly_x, poly_y, meta, max_poly)
    case False{}:
      flatten_contour_all_off(px_x, px_y, s, n, poly_x, poly_y, meta, max_poly)

def flatten_one_contour.while_exit_126(+k: P.U64, +n: P.U64, +pts: List<&2, P.I64>, +s: P.U64, +found: Bool, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  flatten_one_contour.if_127(found, px_x, px_y, pts, s, n, k, poly_x, poly_y, meta, max_poly)

@unsafe def flatten_one_contour.if_128(cond: Bool, +found: Bool, +k: P.U64, +n: P.U64, +pts: List<&2, P.I64>, +s: P.U64, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32, +_fuel_125: Nat) -> Bool:
  match cond:
    case True{}:
      +found = {True{} : Bool}
      flatten_one_contour.while_exit_126(k, n, pts, s, found, px_x, px_y, poly_x, poly_y, meta, max_poly)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      flatten_one_contour.while_125(_fuel_125, P.U64.is_lt(k, n), k, n, pts, s, found, px_x, px_y, poly_x, poly_y, meta, max_poly)

@unsafe def flatten_one_contour.while_125(_fuel_125: Nat, _cond: Bool, +k: P.U64, +n: P.U64, +pts: List<&2, P.I64>, +s: P.U64, +found: Bool, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match _fuel_125 _cond:
    case 0n _:
      flatten_one_contour.while_exit_126(k, n, pts, s, found, px_x, px_y, poly_x, poly_y, meta, max_poly)
    case 1n+_ False{}:
      flatten_one_contour.while_exit_126(k, n, pts, s, found, px_x, px_y, poly_x, poly_y, meta, max_poly)
    case 1n+_fuel_125 True{}:
      flatten_one_contour.if_128(on_curve(pts, P.U64.add(s, k)), found, k, n, pts, s, px_x, px_y, poly_x, poly_y, meta, max_poly, _fuel_125)

def flatten_one_contour.if_124(cond: Bool, +n: P.U64, +pts: List<&2, P.I64>, +s: P.U64, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +k = {P.U64{0, 0} : P.U64}
      +found = {False{} : Bool}
      flatten_one_contour.while_125(U32.to_nat(65536), P.U64.is_lt(k, n), k, n, pts, s, found, px_x, px_y, poly_x, poly_y, meta, max_poly)

def flatten_one_contour(+px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +s: P.U64, +e: P.U64, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +meta: List<&2, U32>, +max_poly: U32) -> Bool:
  +n = P.U64.sub(e, s)
  flatten_one_contour.if_124(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), n, pts, s, px_x, px_y, poly_x, poly_y, meta, max_poly)

def flatten_contours.while_exit_132(+c: U32, +n_contours: U32, +starts: List<&2, U32>, +n_pts: U32, +meta: List<&2, U32>, +poly_starts: List<&2, U32>, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +max_poly: U32) -> FlattenResult:
  {FlattenResult{P.List.get_u32(meta, {0 : U32}), P.List.get_u32(meta, {1 : U32}), {True{} : Bool}} : FlattenResult}

def flatten_contours.if_133(cond: Bool, +starts: List<&2, U32>, +c: U32, +n_pts: U32) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(starts, P.U64.to_u32(P.U64.from_u32((c + {1 : U32} : U32))))
    case False{}:
      n_pts

@unsafe def flatten_contours.if_136(cond: Bool, +meta: List<&2, U32>, +c: U32, +n_contours: U32, +_fuel_131: Nat, +starts: List<&2, U32>, +n_pts: U32, +poly_starts: List<&2, U32>, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +max_poly: U32) -> FlattenResult:
  match cond:
    case True{}:
      {FlattenResult{P.List.get_u32(meta, {0 : U32}), P.List.get_u32(meta, {1 : U32}), {False{} : Bool}} : FlattenResult}
    case False{}:
      +c = (c + {1 : U32} : U32)
      flatten_contours.while_131(_fuel_131, U32.is_lt(c, n_contours), c, n_contours, starts, n_pts, meta, poly_starts, px_x, px_y, pts, poly_x, poly_y, max_poly)

def flatten_contours.if_135(cond: Bool, +meta: List<&2, U32>, +poly_starts: List<&2, U32>, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +s: U32, +e: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +max_poly: U32, +c: U32, +n_contours: U32, +_fuel_131: Nat, +starts: List<&2, U32>, +n_pts: U32) -> FlattenResult:
  match cond:
    case True{}:
      {FlattenResult{P.List.get_u32(meta, {0 : U32}), P.List.get_u32(meta, {1 : U32}), {False{} : Bool}} : FlattenResult}
    case False{}:
      +poly_starts = P.List.set_at(U32, poly_starts, U32.to_nat(P.U64.to_u32(P.U64.from_u32(P.List.get_u32(meta, {1 : U32})))), P.List.get_u32(meta, {0 : U32}))
      +meta = P.List.set_at(U32, meta, U32.to_nat({1 : U32}), (P.List.get_u32(meta, {1 : U32}) + {1 : U32} : U32))
      flatten_contours.if_136(Bool.not(flatten_one_contour(px_x, px_y, pts, P.U64.from_u32(s), P.U64.from_u32(e), poly_x, poly_y, meta, max_poly)), meta, c, n_contours, _fuel_131, starts, n_pts, poly_starts, px_x, px_y, pts, poly_x, poly_y, max_poly)

@unsafe def flatten_contours.if_134(cond: Bool, +meta: List<&2, U32>, +poly_starts: List<&2, U32>, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +s: U32, +e: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +max_poly: U32, +c: U32, +n_contours: U32, +_fuel_131: Nat, +starts: List<&2, U32>, +n_pts: U32) -> FlattenResult:
  match cond:
    case True{}:
      flatten_contours.if_135(P.U64.is_ge(P.U64.from_u32(P.List.get_u32(meta, {1 : U32})), P.U64.from_u32(P.List.len_u32(U32, poly_starts))), meta, poly_starts, px_x, px_y, pts, s, e, poly_x, poly_y, max_poly, c, n_contours, _fuel_131, starts, n_pts)
    case False{}:
      +c = (c + {1 : U32} : U32)
      flatten_contours.while_131(_fuel_131, U32.is_lt(c, n_contours), c, n_contours, starts, n_pts, meta, poly_starts, px_x, px_y, pts, poly_x, poly_y, max_poly)

@unsafe def flatten_contours.while_131(_fuel_131: Nat, _cond: Bool, +c: U32, +n_contours: U32, +starts: List<&2, U32>, +n_pts: U32, +meta: List<&2, U32>, +poly_starts: List<&2, U32>, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +max_poly: U32) -> FlattenResult:
  match _fuel_131 _cond:
    case 0n _:
      flatten_contours.while_exit_132(c, n_contours, starts, n_pts, meta, poly_starts, px_x, px_y, pts, poly_x, poly_y, max_poly)
    case 1n+_ False{}:
      flatten_contours.while_exit_132(c, n_contours, starts, n_pts, meta, poly_starts, px_x, px_y, pts, poly_x, poly_y, max_poly)
    case 1n+_fuel_131 True{}:
      +s = P.List.get_u32(starts, P.U64.to_u32(P.U64.from_u32(c)))
      +e = flatten_contours.if_133(U32.is_lt((c + {1 : U32} : U32), n_contours), starts, c, n_pts)
      flatten_contours.if_134((U32.is_lt(s, e) && U32.is_le(e, n_pts)), meta, poly_starts, px_x, px_y, pts, s, e, poly_x, poly_y, max_poly, c, n_contours, _fuel_131, starts, n_pts)

def flatten_contours.if_130(cond: Bool, +meta: List<&2, U32>, +n_contours: U32, +starts: List<&2, U32>, +n_pts: U32, +poly_starts: List<&2, U32>, +px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +max_poly: U32) -> FlattenResult:
  match cond:
    case True{}:
      {FlattenResult{{0 : U32}, {0 : U32}, {False{} : Bool}} : FlattenResult}
    case False{}:
      +meta = P.List.set_at(U32, meta, U32.to_nat({0 : U32}), {0 : U32})
      +meta = P.List.set_at(U32, meta, U32.to_nat({1 : U32}), {0 : U32})
      +c = {0 : U32}
      flatten_contours.while_131(U32.to_nat(65536), U32.is_lt(c, n_contours), c, n_contours, starts, n_pts, meta, poly_starts, px_x, px_y, pts, poly_x, poly_y, max_poly)

def flatten_contours.if_129(cond: Bool, +n_pts: U32, +px_y: List<&2, P.I64>, +meta: List<&2, U32>, +n_contours: U32, +starts: List<&2, U32>, +poly_starts: List<&2, U32>, +px_x: List<&2, P.I64>, +pts: List<&2, P.I64>, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +max_poly: U32) -> FlattenResult:
  match cond:
    case True{}:
      {FlattenResult{{0 : U32}, {0 : U32}, {False{} : Bool}} : FlattenResult}
    case False{}:
      flatten_contours.if_130(P.U64.is_gt(P.U64.from_u32(n_pts), P.U64.from_u32(P.List.len_u32(P.I64, px_y))), meta, n_contours, starts, n_pts, poly_starts, px_x, px_y, pts, poly_x, poly_y, max_poly)

def flatten_contours(+px_x: List<&2, P.I64>, +px_y: List<&2, P.I64>, +pts: List<&2, P.I64>, +n_pts: U32, +starts: List<&2, U32>, +n_contours: U32, +poly_x: List<&2, P.I64>, +poly_y: List<&2, P.I64>, +poly_starts: List<&2, U32>, +meta: List<&2, U32>, +max_poly: U32) -> FlattenResult:
  flatten_contours.if_129(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, meta)), {P.U64{0, 2} : P.U64}) || P.U64.is_gt(P.U64.from_u32(n_contours), P.U64.from_u32(P.List.len_u32(U32, starts)))) || P.U64.is_gt(P.U64.from_u32(n_pts), P.U64.from_u32(P.List.len_u32(P.I64, px_x)))), n_pts, px_y, meta, n_contours, starts, poly_starts, px_x, pts, poly_x, poly_y, max_poly)
