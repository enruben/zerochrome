import Base
import ../../rt/prim.bend as P

type AtlasState is Data:
  AtlasState{atlas_w: P.I64, atlas_h: P.I64, shelf_x: P.I64, shelf_y: P.I64, shelf_h: P.I64, pad: P.I64, ok: Bool}

def AtlasState.get_atlas_w(s: AtlasState) -> P.I64:
  match s:
    case AtlasState{atlas_w, _, _, _, _, _, _}:
      atlas_w

def AtlasState.get_atlas_h(s: AtlasState) -> P.I64:
  match s:
    case AtlasState{_, atlas_h, _, _, _, _, _}:
      atlas_h

def AtlasState.get_shelf_x(s: AtlasState) -> P.I64:
  match s:
    case AtlasState{_, _, shelf_x, _, _, _, _}:
      shelf_x

def AtlasState.get_shelf_y(s: AtlasState) -> P.I64:
  match s:
    case AtlasState{_, _, _, shelf_y, _, _, _}:
      shelf_y

def AtlasState.get_shelf_h(s: AtlasState) -> P.I64:
  match s:
    case AtlasState{_, _, _, _, shelf_h, _, _}:
      shelf_h

def AtlasState.get_pad(s: AtlasState) -> P.I64:
  match s:
    case AtlasState{_, _, _, _, _, pad, _}:
      pad

def AtlasState.get_ok(s: AtlasState) -> Bool:
  match s:
    case AtlasState{_, _, _, _, _, _, ok}:
      ok

type AtlasPlacement is Data:
  AtlasPlacement{x: P.I64, y: P.I64, state: AtlasState, ok: Bool}

def AtlasPlacement.get_x(s: AtlasPlacement) -> P.I64:
  match s:
    case AtlasPlacement{x, _, _, _}:
      x

def AtlasPlacement.get_y(s: AtlasPlacement) -> P.I64:
  match s:
    case AtlasPlacement{_, y, _, _}:
      y

def AtlasPlacement.get_state(s: AtlasPlacement) -> AtlasState:
  match s:
    case AtlasPlacement{_, _, state, _}:
      state

def AtlasPlacement.get_ok(s: AtlasPlacement) -> Bool:
  match s:
    case AtlasPlacement{_, _, _, ok}:
      ok

def atlas_new.if_1(cond: Bool, +pad: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      pad

def atlas_new(+atlas_w: P.I64, +atlas_h: P.I64, +pad: P.I64) -> AtlasState:
  +p = atlas_new.if_1(P.I64.is_lt(pad, {P.I64{0, 0} : P.I64}), pad)
  +ok = (P.I64.is_gt(atlas_w, {P.I64{0, 0} : P.I64}) && P.I64.is_gt(atlas_h, {P.I64{0, 0} : P.I64}))
  {AtlasState{atlas_w, atlas_h, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, p, ok} : AtlasState}

def atlas_place.if_5(cond: Bool, +s: AtlasState, +h: P.I64, +px: P.I64, +py: P.I64) -> AtlasPlacement:
  match cond:
    case True{}:
      {AtlasPlacement{px, py, s, {True{} : Bool}} : AtlasPlacement}
    case False{}:
      {AtlasPlacement{px, py, s, {True{} : Bool}} : AtlasPlacement}

def atlas_place.if_4(cond: Bool, +s: AtlasState, +w: P.I64, +h: P.I64) -> AtlasPlacement:
  match cond:
    case True{}:
      {AtlasPlacement{{P.I64{4294967295, 4294967295} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}, s, {False{} : Bool}} : AtlasPlacement}
    case False{}:
      +px = AtlasState.get_shelf_x(s)
      +py = AtlasState.get_shelf_y(s)
      atlas_place.if_5(P.I64.is_gt(h, AtlasState.get_shelf_h(s)), s, h, px, py)

def atlas_place.if_7(cond: Bool, +s: AtlasState, +h: P.I64, +px: P.I64, +py: P.I64) -> AtlasPlacement:
  match cond:
    case True{}:
      {AtlasPlacement{px, py, s, {True{} : Bool}} : AtlasPlacement}
    case False{}:
      {AtlasPlacement{px, py, s, {True{} : Bool}} : AtlasPlacement}

def atlas_place.if_6(cond: Bool, +s: AtlasState, +w: P.I64, +h: P.I64) -> AtlasPlacement:
  match cond:
    case True{}:
      {AtlasPlacement{{P.I64{4294967295, 4294967295} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}, s, {False{} : Bool}} : AtlasPlacement}
    case False{}:
      +px = AtlasState.get_shelf_x(s)
      +py = AtlasState.get_shelf_y(s)
      atlas_place.if_7(P.I64.is_gt(h, AtlasState.get_shelf_h(s)), s, h, px, py)

def atlas_place.if_3(cond: Bool, +s: AtlasState, +h: P.I64, +w: P.I64) -> AtlasPlacement:
  match cond:
    case True{}:
      atlas_place.if_4(P.I64.is_gt(P.I64.add(AtlasState.get_shelf_y(s), h), AtlasState.get_atlas_h(s)), s, w, h)
    case False{}:
      atlas_place.if_6(P.I64.is_gt(P.I64.add(AtlasState.get_shelf_y(s), h), AtlasState.get_atlas_h(s)), s, w, h)

def atlas_place.if_2(cond: Bool, +st: AtlasState, +w: P.I64, +h: P.I64) -> AtlasPlacement:
  match cond:
    case True{}:
      {AtlasPlacement{{P.I64{4294967295, 4294967295} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}, st, {False{} : Bool}} : AtlasPlacement}
    case False{}:
      +s = st
      atlas_place.if_3((P.I64.is_gt(AtlasState.get_shelf_x(s), {P.I64{0, 0} : P.I64}) && P.I64.is_gt(P.I64.add(AtlasState.get_shelf_x(s), w), AtlasState.get_atlas_w(s))), s, h, w)

def atlas_place(+st: AtlasState, +w: P.I64, +h: P.I64) -> AtlasPlacement:
  atlas_place.if_2(((((Bool.not(AtlasState.get_ok(st)) || P.I64.is_le(w, {P.I64{0, 0} : P.I64})) || P.I64.is_le(h, {P.I64{0, 0} : P.I64})) || P.I64.is_gt(w, AtlasState.get_atlas_w(st))) || P.I64.is_gt(h, AtlasState.get_atlas_h(st))), st, w, h)

def atlas_pack_rects.while_exit_11(+i: U32, +count: U32, +st: AtlasState, +rects_w: List<&2, P.I64>, +rects_h: List<&2, P.I64>, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def atlas_pack_rects.if_12(cond: Bool, +out_x: List<&2, P.I64>, +i: U32, +pl: AtlasPlacement, +out_y: List<&2, P.I64>, +st: AtlasState, +count: U32, +_fuel_10: Nat, +rects_w: List<&2, P.I64>, +rects_h: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out_x = P.List.set_at(P.I64, out_x, U32.to_nat(P.U64.to_u32(P.U64.from_u32(i))), AtlasPlacement.get_x(pl))
      +out_y = P.List.set_at(P.I64, out_y, U32.to_nat(P.U64.to_u32(P.U64.from_u32(i))), AtlasPlacement.get_y(pl))
      +st = AtlasPlacement.get_state(pl)
      +i = (i + {1 : U32} : U32)
      atlas_pack_rects.while_10(_fuel_10, U32.is_lt(i, count), i, count, st, rects_w, rects_h, out_x, out_y)

@unsafe def atlas_pack_rects.while_10(_fuel_10: Nat, _cond: Bool, +i: U32, +count: U32, +st: AtlasState, +rects_w: List<&2, P.I64>, +rects_h: List<&2, P.I64>, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>) -> Bool:
  match _fuel_10 _cond:
    case 0n _:
      atlas_pack_rects.while_exit_11(i, count, st, rects_w, rects_h, out_x, out_y)
    case 1n+_ False{}:
      atlas_pack_rects.while_exit_11(i, count, st, rects_w, rects_h, out_x, out_y)
    case 1n+_fuel_10 True{}:
      +pl = atlas_place(st, P.List.get_i64(rects_w, P.U64.to_u32(P.U64.from_u32(i))), P.List.get_i64(rects_h, P.U64.to_u32(P.U64.from_u32(i))))
      atlas_pack_rects.if_12(Bool.not(AtlasPlacement.get_ok(pl)), out_x, i, pl, out_y, st, count, _fuel_10, rects_w, rects_h)

def atlas_pack_rects.if_9(cond: Bool, +atlas_w: P.I64, +atlas_h: P.I64, +pad: P.I64, +count: U32, +rects_w: List<&2, P.I64>, +rects_h: List<&2, P.I64>, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +st = atlas_new(atlas_w, atlas_h, pad)
      +i = {0 : U32}
      atlas_pack_rects.while_10(U32.to_nat(65536), U32.is_lt(i, count), i, count, st, rects_w, rects_h, out_x, out_y)

def atlas_pack_rects.if_8(cond: Bool, +count: U32, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>, +atlas_w: P.I64, +atlas_h: P.I64, +pad: P.I64, +rects_w: List<&2, P.I64>, +rects_h: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      atlas_pack_rects.if_9((P.U64.is_gt(P.U64.from_u32(count), P.U64.from_u32(P.List.len_u32(P.I64, out_x))) || P.U64.is_gt(P.U64.from_u32(count), P.U64.from_u32(P.List.len_u32(P.I64, out_y)))), atlas_w, atlas_h, pad, count, rects_w, rects_h, out_x, out_y)

def atlas_pack_rects(+rects_w: List<&2, P.I64>, +rects_h: List<&2, P.I64>, +count: U32, +atlas_w: P.I64, +atlas_h: P.I64, +pad: P.I64, +out_x: List<&2, P.I64>, +out_y: List<&2, P.I64>) -> Bool:
  atlas_pack_rects.if_8((P.U64.is_gt(P.U64.from_u32(count), P.U64.from_u32(P.List.len_u32(P.I64, rects_w))) || P.U64.is_gt(P.U64.from_u32(count), P.U64.from_u32(P.List.len_u32(P.I64, rects_h)))), count, out_x, out_y, atlas_w, atlas_h, pad, rects_w, rects_h)

def atlas_cache_key(+font_id: U32, +gid: U32, +size_bucket: U32) -> P.U64:
  +f = P.U64.and(P.U64.from_u32(font_id), {P.U64{0, 65535} : P.U64})
  +g = P.U64.and(P.U64.from_u32(gid), {P.U64{0, 65535} : P.U64})
  +s = P.U64.and(P.U64.from_u32(size_bucket), {P.U64{0, 65535} : P.U64})
  P.U64.or(P.U64.or(P.U64.shl(f, {48 : U32}), P.U64.shl(g, {16 : U32})), s)

def atlas_cache_find.if_13(cond: Bool, +keys: List<&2, P.U64>, +count: U32) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(P.U64, keys))
    case False{}:
      P.U64.from_u32(count)

def atlas_cache_find.while_exit_15(+i: P.U64, +n: P.U64, +keys: List<&2, P.U64>, +key: P.U64) -> P.I64:
  {P.I64{4294967295, 4294967295} : P.I64}

@unsafe def atlas_cache_find.if_16(cond: Bool, +i: P.U64, +n: P.U64, +_fuel_14: Nat, +keys: List<&2, P.U64>, +key: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u64(i)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      atlas_cache_find.while_14(_fuel_14, P.U64.is_lt(i, n), i, n, keys, key)

@unsafe def atlas_cache_find.while_14(_fuel_14: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +keys: List<&2, P.U64>, +key: P.U64) -> P.I64:
  match _fuel_14 _cond:
    case 0n _:
      atlas_cache_find.while_exit_15(i, n, keys, key)
    case 1n+_ False{}:
      atlas_cache_find.while_exit_15(i, n, keys, key)
    case 1n+_fuel_14 True{}:
      atlas_cache_find.if_16(P.U64.is_eq(P.List.get_u64(keys, P.U64.to_u32(i)), key), i, n, _fuel_14, keys, key)

def atlas_cache_find(+keys: List<&2, P.U64>, +count: U32, +key: P.U64) -> P.I64:
  +n = atlas_cache_find.if_13(P.U64.is_gt(P.U64.from_u32(count), P.U64.from_u32(P.List.len_u32(P.U64, keys))), keys, count)
  +i = {P.U64{0, 0} : P.U64}
  atlas_cache_find.while_14(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, keys, key)

def atlas_cache_insert.if_17(cond: Bool, +count: U32, +keys: List<&2, P.U64>, +idx: P.U64, +key: P.U64, +xs: List<&2, P.I64>, +x: P.I64, +ys: List<&2, P.I64>, +y: P.I64) -> U32:
  match cond:
    case True{}:
      count
    case False{}:
      +keys = P.List.set_at(P.U64, keys, U32.to_nat(P.U64.to_u32(idx)), key)
      +xs = P.List.set_at(P.I64, xs, U32.to_nat(P.U64.to_u32(idx)), x)
      +ys = P.List.set_at(P.I64, ys, U32.to_nat(P.U64.to_u32(idx)), y)
      (count + {1 : U32} : U32)

def atlas_cache_insert(+keys: List<&2, P.U64>, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +count: U32, +key: P.U64, +x: P.I64, +y: P.I64) -> U32:
  +idx = P.U64.from_u32(count)
  atlas_cache_insert.if_17(((P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.U64, keys))) || P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I64, xs)))) || P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I64, ys)))), count, keys, idx, key, xs, x, ys, y)
