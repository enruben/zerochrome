import Base
import ../../rt/prim.bend as P
import ./sfnt.bend as M_sfnt

type CmapSub is Data:
  CmapSub{offset: U32, format: U32, platform: U32, encoding: U32, found: Bool}

def CmapSub.get_offset(s: CmapSub) -> U32:
  match s:
    case CmapSub{offset, _, _, _, _}:
      offset

def CmapSub.get_format(s: CmapSub) -> U32:
  match s:
    case CmapSub{_, format, _, _, _}:
      format

def CmapSub.get_platform(s: CmapSub) -> U32:
  match s:
    case CmapSub{_, _, platform, _, _}:
      platform

def CmapSub.get_encoding(s: CmapSub) -> U32:
  match s:
    case CmapSub{_, _, _, encoding, _}:
      encoding

def CmapSub.get_found(s: CmapSub) -> Bool:
  match s:
    case CmapSub{_, _, _, _, found}:
      found

def cmap_score.if_3(cond: Bool) -> U32:
  match cond:
    case True{}:
      {90 : U32}
    case False{}:
      {70 : U32}

def cmap_score.if_2(cond: Bool, +platform: U32) -> U32:
  match cond:
    case True{}:
      {100 : U32}
    case False{}:
      cmap_score.if_3(U32.is_eq(platform, {0 : U32}))

def cmap_score.if_7(cond: Bool) -> U32:
  match cond:
    case True{}:
      {55 : U32}
    case False{}:
      {50 : U32}

def cmap_score.if_6(cond: Bool, +platform: U32) -> U32:
  match cond:
    case True{}:
      {60 : U32}
    case False{}:
      cmap_score.if_7(U32.is_eq(platform, {3 : U32}))

def cmap_score.if_5(cond: Bool, +platform: U32) -> U32:
  match cond:
    case True{}:
      {80 : U32}
    case False{}:
      cmap_score.if_6(U32.is_eq(platform, {0 : U32}), platform)

def cmap_score.if_4(cond: Bool, +platform: U32, +encoding: U32) -> U32:
  match cond:
    case True{}:
      cmap_score.if_5((U32.is_eq(platform, {3 : U32}) && U32.is_eq(encoding, {1 : U32})), platform)
    case False{}:
      {0 : U32}

def cmap_score.if_1(cond: Bool, +platform: U32, +encoding: U32, +format: U32) -> U32:
  match cond:
    case True{}:
      cmap_score.if_2((U32.is_eq(platform, {3 : U32}) && U32.is_eq(encoding, {10 : U32})), platform)
    case False{}:
      cmap_score.if_4(U32.is_eq(format, {4 : U32}), platform, encoding)

def cmap_score(+platform: U32, +encoding: U32, +format: U32) -> U32:
  cmap_score.if_1(U32.is_eq(format, {12 : U32}), platform, encoding, format)

def select_cmap_subtable.while_exit_10(+i: U32, +n: U32, +base: P.U64, +bytes: List<&2, U32>, +cmap_off: U32, +best_score: U32, +best: CmapSub) -> CmapSub:
  best

@unsafe def select_cmap_subtable.if_13(cond: Bool, +best_score: U32, +score: U32, +best: CmapSub, +off: P.U64, +format: U32, +platform: U32, +encoding: U32, +i: U32, +n: U32, +_fuel_9: Nat, +base: P.U64, +bytes: List<&2, U32>, +cmap_off: U32) -> CmapSub:
  match cond:
    case True{}:
      +best_score = score
      +best = {CmapSub{P.U64.to_u32(off), format, platform, encoding, {True{} : Bool}} : CmapSub}
      +i = (i + {1 : U32} : U32)
      select_cmap_subtable.while_9(_fuel_9, (U32.is_lt(i, n) && U32.is_lt(i, {512 : U32})), i, n, base, bytes, cmap_off, best_score, best)
    case False{}:
      +i = (i + {1 : U32} : U32)
      select_cmap_subtable.while_9(_fuel_9, (U32.is_lt(i, n) && U32.is_lt(i, {512 : U32})), i, n, base, bytes, cmap_off, best_score, best)

@unsafe def select_cmap_subtable.if_12(cond: Bool, +off: P.U64, +bytes: List<&2, U32>, +platform: U32, +encoding: U32, +best_score: U32, +best: CmapSub, +i: U32, +n: U32, +_fuel_9: Nat, +base: P.U64, +cmap_off: U32) -> CmapSub:
  match cond:
    case True{}:
      +o = off
      +format = M_sfnt.read_be_u16(bytes, o)
      +score = cmap_score(platform, encoding, format)
      select_cmap_subtable.if_13(U32.is_gt(score, best_score), best_score, score, best, off, format, platform, encoding, i, n, _fuel_9, base, bytes, cmap_off)
    case False{}:
      +i = (i + {1 : U32} : U32)
      select_cmap_subtable.while_9(_fuel_9, (U32.is_lt(i, n) && U32.is_lt(i, {512 : U32})), i, n, base, bytes, cmap_off, best_score, best)

def select_cmap_subtable.if_11(cond: Bool, +i: U32, +n: U32, +base: P.U64, +bytes: List<&2, U32>, +cmap_off: U32, +best_score: U32, +best: CmapSub, +rec: P.U64, +_fuel_9: Nat) -> CmapSub:
  match cond:
    case True{}:
      select_cmap_subtable.while_exit_10(i, n, base, bytes, cmap_off, best_score, best)
    case False{}:
      +platform = M_sfnt.read_be_u16(bytes, rec)
      +encoding = M_sfnt.read_be_u16(bytes, P.U64.add(rec, {P.U64{0, 2} : P.U64}))
      +rel = M_sfnt.read_be_u32(bytes, P.U64.add(rec, {P.U64{0, 4} : P.U64}))
      +off = P.U64.add(P.U64.from_u32(cmap_off), P.U64.from_u32(rel))
      select_cmap_subtable.if_12(P.U64.is_le(off, P.U64.from_u32(P.List.len_u32(U32, bytes))), off, bytes, platform, encoding, best_score, best, i, n, _fuel_9, base, cmap_off)

@unsafe def select_cmap_subtable.while_9(_fuel_9: Nat, _cond: Bool, +i: U32, +n: U32, +base: P.U64, +bytes: List<&2, U32>, +cmap_off: U32, +best_score: U32, +best: CmapSub) -> CmapSub:
  match _fuel_9 _cond:
    case 0n _:
      select_cmap_subtable.while_exit_10(i, n, base, bytes, cmap_off, best_score, best)
    case 1n+_ False{}:
      select_cmap_subtable.while_exit_10(i, n, base, bytes, cmap_off, best_score, best)
    case 1n+_fuel_9 True{}:
      +rec = P.U64.add(P.U64.add(base, {P.U64{0, 4} : P.U64}), P.U64.mul(P.U64.from_u32(i), {P.U64{0, 8} : P.U64}))
      select_cmap_subtable.if_11((P.U64.is_ge(rec, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), rec), {P.U64{0, 8} : P.U64})), i, n, base, bytes, cmap_off, best_score, best, rec, _fuel_9)

def select_cmap_subtable.if_8(cond: Bool, +best: CmapSub, +bytes: List<&2, U32>, +base: P.U64, +cmap_off: U32) -> CmapSub:
  match cond:
    case True{}:
      best
    case False{}:
      +n = M_sfnt.read_be_u16(bytes, P.U64.add(base, {P.U64{0, 2} : P.U64}))
      +best_score = {0 : U32}
      +i = {0 : U32}
      select_cmap_subtable.while_9(U32.to_nat(65536), (U32.is_lt(i, n) && U32.is_lt(i, {512 : U32})), i, n, base, bytes, cmap_off, best_score, best)

def select_cmap_subtable(+bytes: List<&2, U32>, +cmap_off: U32) -> CmapSub:
  +base = P.U64.from_u32(cmap_off)
  +best = {CmapSub{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {False{} : Bool}} : CmapSub}
  select_cmap_subtable.if_8((P.U64.is_ge(base, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), base), {P.U64{0, 4} : P.U64})), best, bytes, base, cmap_off)

def lookup_format4.while_exit_19(+i: P.U64, +seg: P.U64, +bytes: List<&2, U32>, +end_off: P.U64, +cp: U32, +start_off: P.U64, +delta_off: P.U64, +range_off: P.U64) -> U32:
  {0 : U32}

def lookup_format4.if_23(cond: Bool, +raw: U32, +delta: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.and((raw + delta : U32), {65535 : U32})

def lookup_format4.if_22(cond: Bool, +cp: U32, +delta: U32, +range_off: P.U64, +i: P.U64, +ro: P.U64, +start: U32, +bytes: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      U32.and((cp + delta : U32), {65535 : U32})
    case False{}:
      +addr = P.U64.add(P.U64.add(P.U64.add(range_off, P.U64.mul(i, {P.U64{0, 2} : P.U64})), ro), P.U64.mul(P.U64.from_u32((cp - start : U32)), {P.U64{0, 2} : P.U64}))
      +raw = M_sfnt.read_be_u16(bytes, addr)
      lookup_format4.if_23(U32.is_eq(raw, {0 : U32}), raw, delta)

def lookup_format4.if_21(cond: Bool, +bytes: List<&2, U32>, +delta_off: P.U64, +i: P.U64, +range_off: P.U64, +cp: U32, +start: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +delta = M_sfnt.read_be_u16(bytes, P.U64.add(delta_off, P.U64.mul(i, {P.U64{0, 2} : P.U64})))
      +ro = P.U64.from_u32(M_sfnt.read_be_u16(bytes, P.U64.add(range_off, P.U64.mul(i, {P.U64{0, 2} : P.U64}))))
      lookup_format4.if_22(P.U64.is_eq(ro, {P.U64{0, 0} : P.U64}), cp, delta, range_off, i, ro, start, bytes)

@unsafe def lookup_format4.if_20(cond: Bool, +bytes: List<&2, U32>, +start_off: P.U64, +i: P.U64, +cp: U32, +delta_off: P.U64, +range_off: P.U64, +seg: P.U64, +_fuel_18: Nat, +end_off: P.U64) -> U32:
  match cond:
    case True{}:
      +start = M_sfnt.read_be_u16(bytes, P.U64.add(start_off, P.U64.mul(i, {P.U64{0, 2} : P.U64})))
      lookup_format4.if_21(U32.is_lt(cp, start), bytes, delta_off, i, range_off, cp, start)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      lookup_format4.while_18(_fuel_18, P.U64.is_lt(i, seg), i, seg, bytes, end_off, cp, start_off, delta_off, range_off)

@unsafe def lookup_format4.while_18(_fuel_18: Nat, _cond: Bool, +i: P.U64, +seg: P.U64, +bytes: List<&2, U32>, +end_off: P.U64, +cp: U32, +start_off: P.U64, +delta_off: P.U64, +range_off: P.U64) -> U32:
  match _fuel_18 _cond:
    case 0n _:
      lookup_format4.while_exit_19(i, seg, bytes, end_off, cp, start_off, delta_off, range_off)
    case 1n+_ False{}:
      lookup_format4.while_exit_19(i, seg, bytes, end_off, cp, start_off, delta_off, range_off)
    case 1n+_fuel_18 True{}:
      +end = M_sfnt.read_be_u16(bytes, P.U64.add(end_off, P.U64.mul(i, {P.U64{0, 2} : P.U64})))
      lookup_format4.if_20(U32.is_le(cp, end), bytes, start_off, i, cp, delta_off, range_off, seg, _fuel_18, end_off)

def lookup_format4.if_17(cond: Bool, +seg: P.U64, +bytes: List<&2, U32>, +end_off: P.U64, +cp: U32, +start_off: P.U64, +delta_off: P.U64, +range_off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      lookup_format4.while_18(U32.to_nat(65536), P.U64.is_lt(i, seg), i, seg, bytes, end_off, cp, start_off, delta_off, range_off)

def lookup_format4.if_16(cond: Bool, +sub: P.U64, +seg: P.U64, +bytes: List<&2, U32>, +cp: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +end_off = P.U64.add(sub, {P.U64{0, 14} : P.U64})
      +start_off = P.U64.add(P.U64.add(end_off, P.U64.mul(seg, {P.U64{0, 2} : P.U64})), {P.U64{0, 2} : P.U64})
      +delta_off = P.U64.add(start_off, P.U64.mul(seg, {P.U64{0, 2} : P.U64}))
      +range_off = P.U64.add(delta_off, P.U64.mul(seg, {P.U64{0, 2} : P.U64}))
      lookup_format4.if_17(P.U64.is_gt(P.U64.add(range_off, P.U64.mul(seg, {P.U64{0, 2} : P.U64})), P.U64.from_u32(P.List.len_u32(U32, bytes))), seg, bytes, end_off, cp, start_off, delta_off, range_off)

def lookup_format4.if_15(cond: Bool, +seg_x2: U32, +sub: P.U64, +bytes: List<&2, U32>, +cp: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +seg = P.U64.from_u32((seg_x2 / {2 : U32} : U32))
      lookup_format4.if_16(P.U64.is_gt(seg, {P.U64{0, 32768} : P.U64}), sub, seg, bytes, cp)

def lookup_format4.if_14(cond: Bool, +bytes: List<&2, U32>, +sub: P.U64, +cp: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +seg_x2 = M_sfnt.read_be_u16(bytes, P.U64.add(sub, {P.U64{0, 6} : P.U64}))
      lookup_format4.if_15((U32.is_lt(seg_x2, {2 : U32}) || U32.is_ne(U32.and(seg_x2, {1 : U32}), {0 : U32})), seg_x2, sub, bytes, cp)

def lookup_format4(+bytes: List<&2, U32>, +sub: P.U64, +cp: U32) -> U32:
  lookup_format4.if_14(U32.is_gt(cp, {65535 : U32}), bytes, sub, cp)

def lookup_format12.while_exit_27(+lo: U32, +hi: U32, +guard: U32, +groups: P.U64, +bytes: List<&2, U32>, +cp: U32) -> U32:
  {0 : U32}

def lookup_format12.if_31(cond: Bool, +start_gid: U32, +delta: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      (start_gid + delta : U32)

@unsafe def lookup_format12.if_30(cond: Bool, +lo: U32, +mid: U32, +guard: U32, +hi: U32, +_fuel_26: Nat, +groups: P.U64, +bytes: List<&2, U32>, +cp: U32, +p: P.U64, +start_cp: U32) -> U32:
  match cond:
    case True{}:
      +lo = (mid + {1 : U32} : U32)
      +guard = (guard + {1 : U32} : U32)
      lookup_format12.while_26(_fuel_26, (U32.is_lt(lo, hi) && U32.is_lt(guard, {64 : U32})), lo, hi, guard, groups, bytes, cp)
    case False{}:
      +start_gid = M_sfnt.read_be_u32(bytes, P.U64.add(p, {P.U64{0, 8} : P.U64}))
      +delta = (cp - start_cp : U32)
      lookup_format12.if_31(U32.is_gt(start_gid, ({4294967295 : U32} - delta : U32)), start_gid, delta)

@unsafe def lookup_format12.if_29(cond: Bool, +hi: U32, +mid: U32, +guard: U32, +lo: U32, +_fuel_26: Nat, +groups: P.U64, +bytes: List<&2, U32>, +cp: U32, +end_cp: U32, +p: P.U64, +start_cp: U32) -> U32:
  match cond:
    case True{}:
      +hi = mid
      +guard = (guard + {1 : U32} : U32)
      lookup_format12.while_26(_fuel_26, (U32.is_lt(lo, hi) && U32.is_lt(guard, {64 : U32})), lo, hi, guard, groups, bytes, cp)
    case False{}:
      lookup_format12.if_30(U32.is_gt(cp, end_cp), lo, mid, guard, hi, _fuel_26, groups, bytes, cp, p, start_cp)

def lookup_format12.if_28(cond: Bool, +bytes: List<&2, U32>, +p: P.U64, +cp: U32, +hi: U32, +mid: U32, +lo: U32, +guard: U32, +_fuel_26: Nat, +groups: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +start_cp = M_sfnt.read_be_u32(bytes, p)
      +end_cp = M_sfnt.read_be_u32(bytes, P.U64.add(p, {P.U64{0, 4} : P.U64}))
      lookup_format12.if_29(U32.is_lt(cp, start_cp), hi, mid, guard, lo, _fuel_26, groups, bytes, cp, end_cp, p, start_cp)

@unsafe def lookup_format12.while_26(_fuel_26: Nat, _cond: Bool, +lo: U32, +hi: U32, +guard: U32, +groups: P.U64, +bytes: List<&2, U32>, +cp: U32) -> U32:
  match _fuel_26 _cond:
    case 0n _:
      lookup_format12.while_exit_27(lo, hi, guard, groups, bytes, cp)
    case 1n+_ False{}:
      lookup_format12.while_exit_27(lo, hi, guard, groups, bytes, cp)
    case 1n+_fuel_26 True{}:
      +mid = (lo + ((hi - lo : U32) / {2 : U32} : U32) : U32)
      +p = P.U64.add(groups, P.U64.mul(P.U64.from_u32(mid), {P.U64{0, 12} : P.U64}))
      lookup_format12.if_28((P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), p), {P.U64{0, 12} : P.U64})), bytes, p, cp, hi, mid, lo, guard, _fuel_26, groups)

def lookup_format12.if_25(cond: Bool, +sub: P.U64, +n: U32, +bytes: List<&2, U32>, +cp: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +groups = P.U64.add(sub, {P.U64{0, 16} : P.U64})
      +lo = {0 : U32}
      +hi = n
      +guard = {0 : U32}
      lookup_format12.while_26(U32.to_nat(65536), (U32.is_lt(lo, hi) && U32.is_lt(guard, {64 : U32})), lo, hi, guard, groups, bytes, cp)

def lookup_format12.if_24(cond: Bool, +bytes: List<&2, U32>, +sub: P.U64, +cp: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +n = M_sfnt.read_be_u32(bytes, P.U64.add(sub, {P.U64{0, 12} : P.U64}))
      lookup_format12.if_25((U32.is_eq(n, {0 : U32}) || U32.is_gt(n, {1048576 : U32})), sub, n, bytes, cp)

def lookup_format12(+bytes: List<&2, U32>, +sub: P.U64, +cp: U32) -> U32:
  lookup_format12.if_24((P.U64.is_ge(sub, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), sub), {P.U64{0, 16} : P.U64})), bytes, sub, cp)

def unicode_to_gid.if_34(cond: Bool, +bytes: List<&2, U32>, +sub: P.U64, +codepoint: U32) -> U32:
  match cond:
    case True{}:
      lookup_format4(bytes, sub, codepoint)
    case False{}:
      {0 : U32}

def unicode_to_gid.if_33(cond: Bool, +bytes: List<&2, U32>, +sub: P.U64, +codepoint: U32, +format: U32) -> U32:
  match cond:
    case True{}:
      lookup_format12(bytes, sub, codepoint)
    case False{}:
      unicode_to_gid.if_34(U32.is_eq(format, {4 : U32}), bytes, sub, codepoint)

def unicode_to_gid.if_32(cond: Bool, +bytes: List<&2, U32>, +sub: P.U64, +codepoint: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +format = M_sfnt.read_be_u16(bytes, sub)
      unicode_to_gid.if_33(U32.is_eq(format, {12 : U32}), bytes, sub, codepoint, format)

def unicode_to_gid(+bytes: List<&2, U32>, +sub_offset: U32, +codepoint: U32) -> U32:
  +sub = P.U64.from_u32(sub_offset)
  unicode_to_gid.if_32((P.U64.is_ge(sub, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), sub), {P.U64{0, 4} : P.U64})), bytes, sub, codepoint)
