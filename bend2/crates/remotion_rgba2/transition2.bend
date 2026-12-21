import Base
import ../../rt/prim.bend as P
import ./premul2.bend as M_premul2
import ./util2.bend as M_util2

def TRANS_NONE() -> U32:
  {0 : U32}

def TRANS_FADE() -> U32:
  {1 : U32}

def TRANS_SLIDE_LEFT() -> U32:
  {2 : U32}

def TRANS_SLIDE_RIGHT() -> U32:
  {3 : U32}

def TRANS_SLIDE_UP() -> U32:
  {4 : U32}

def TRANS_SLIDE_DOWN() -> U32:
  {5 : U32}

def TRANS_WIPE_LEFT() -> U32:
  {6 : U32}

def TRANS_WIPE_RIGHT() -> U32:
  {7 : U32}

def TRANS_WIPE_UP() -> U32:
  {8 : U32}

def TRANS_WIPE_DOWN() -> U32:
  {9 : U32}

def TRANS_FLIP() -> U32:
  {10 : U32}

def copy_px.if_1(cond: Bool, +out: List<&2, U32>, +d: P.U64, +src: List<&2, U32>, +s: P.U64) -> Unit:
  match cond:
    case True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(d)), P.List.get_u32(src, P.U64.to_u32(s)))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(d, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(s, {P.U64{0, 1} : P.U64}))))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(d, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(s, {P.U64{0, 2} : P.U64}))))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(d, {P.U64{0, 3} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(s, {P.U64{0, 3} : P.U64}))))
      Unit{}
    case False{}:
      Unit{}

def copy_px(+out: List<&2, U32>, +d: P.U64, +src: List<&2, U32>, +s: P.U64) -> Unit:
  copy_px.if_1((P.U64.is_lt(P.U64.add(d, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out))) && P.U64.is_lt(P.U64.add(s, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src)))), out, d, src, s)

def trans_fade.while_exit_3(+i: P.U64, +npx: P.U64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +p: P.I64) -> Unit:
  Unit{}

@unsafe def trans_fade.if_4(cond: Bool, +a: List<&2, U32>, +idx: P.U64, +b: List<&2, U32>, +p: P.I64, +out: List<&2, U32>, +i: P.U64, +npx: P.U64, +_fuel_2: Nat) -> Unit:
  match cond:
    case True{}:
      +pa = {M_premul2.Px{P.List.get_u32(a, P.U64.to_u32(idx)), P.List.get_u32(a, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(a, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(a, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +pb = {M_premul2.Px{P.List.get_u32(b, P.U64.to_u32(idx)), P.List.get_u32(b, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(b, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(b, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +o = M_premul2.px_lerp(pa, pb, p)
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(o))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(o))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      trans_fade.while_2(_fuel_2, P.U64.is_lt(i, npx), i, npx, out, a, b, p)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      trans_fade.while_2(_fuel_2, P.U64.is_lt(i, npx), i, npx, out, a, b, p)

@unsafe def trans_fade.while_2(_fuel_2: Nat, _cond: Bool, +i: P.U64, +npx: P.U64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +p: P.I64) -> Unit:
  match _fuel_2 _cond:
    case 0n _:
      trans_fade.while_exit_3(i, npx, out, a, b, p)
    case 1n+_ False{}:
      trans_fade.while_exit_3(i, npx, out, a, b, p)
    case 1n+_fuel_2 True{}:
      +idx = P.U64.mul(i, {P.U64{0, 4} : P.U64})
      trans_fade.if_4(((P.U64.is_lt(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out))) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, a)))) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, b)))), a, idx, b, p, out, i, npx, _fuel_2)

def trans_fade(+out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64) -> Unit:
  +npx = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  +i = {P.U64{0, 0} : P.U64}
  trans_fade.while_2(U32.to_nat(65536), P.U64.is_lt(i, npx), i, npx, out, a, b, p)

def trans_slide_left.while_exit_6(+y: P.I64, +h: U32, +w: U32, +w_us: P.U64, +split: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +shift: P.I64, +b: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def trans_slide_left.while_exit_8(+x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +split: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +shift: P.I64, +b: List<&2, U32>, +h: U32, +_fuel_5: Nat) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  trans_slide_left.while_5(_fuel_5, P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, w_us, split, out, a, shift, b)

@unsafe def trans_slide_left.if_9(cond: Bool, +out: List<&2, U32>, +d: P.U64, +a: List<&2, U32>, +y: P.I64, +w_us: P.U64, +x: P.I64, +shift: P.I64, +w: U32, +_fuel_7: Nat, +split: P.I64, +b: List<&2, U32>, +h: U32, +_fuel_5: Nat) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(out, d, a, P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(P.I64.add(x, shift))), {P.U64{0, 4} : P.U64}))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_slide_left.while_7(_fuel_7, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, split, out, a, shift, b, h, _fuel_5)
    case False{}:
      _ = copy_px(out, d, b, P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(P.I64.sub(x, split))), {P.U64{0, 4} : P.U64}))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_slide_left.while_7(_fuel_7, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, split, out, a, shift, b, h, _fuel_5)

@unsafe def trans_slide_left.while_7(_fuel_7: Nat, _cond: Bool, +x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +split: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +shift: P.I64, +b: List<&2, U32>, +h: U32, +_fuel_5: Nat) -> Unit:
  match _fuel_7 _cond:
    case 0n _:
      trans_slide_left.while_exit_8(x, w, y, w_us, split, out, a, shift, b, h, _fuel_5)
    case 1n+_ False{}:
      trans_slide_left.while_exit_8(x, w, y, w_us, split, out, a, shift, b, h, _fuel_5)
    case 1n+_fuel_7 True{}:
      +d = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      trans_slide_left.if_9(P.I64.is_lt(x, split), out, d, a, y, w_us, x, shift, w, _fuel_7, split, b, h, _fuel_5)

@unsafe def trans_slide_left.while_5(_fuel_5: Nat, _cond: Bool, +y: P.I64, +h: U32, +w: U32, +w_us: P.U64, +split: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +shift: P.I64, +b: List<&2, U32>) -> Unit:
  match _fuel_5 _cond:
    case 0n _:
      trans_slide_left.while_exit_6(y, h, w, w_us, split, out, a, shift, b)
    case 1n+_ False{}:
      trans_slide_left.while_exit_6(y, h, w, w_us, split, out, a, shift, b)
    case 1n+_fuel_5 True{}:
      +x = {P.I64{0, 0} : P.I64}
      trans_slide_left.while_7(U32.to_nat(65536), P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, split, out, a, shift, b, h, _fuel_5)

def trans_slide_left(+out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64) -> Unit:
  +shift = P.I64.div(P.I64.mul(P.I64.from_u32(w), p), {P.I64{0, 65536} : P.I64})
  +split = P.I64.sub(P.I64.from_u32(w), shift)
  +w_us = P.U64.from_u32(w)
  +y = {P.I64{0, 0} : P.I64}
  trans_slide_left.while_5(U32.to_nat(65536), P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, w_us, split, out, a, shift, b)

def trans_slide_right.while_exit_11(+y: P.I64, +h: U32, +w: U32, +w_us: P.U64, +shift: P.I64, +out: List<&2, U32>, +b: List<&2, U32>, +a: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def trans_slide_right.while_exit_13(+x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +shift: P.I64, +out: List<&2, U32>, +b: List<&2, U32>, +a: List<&2, U32>, +h: U32, +_fuel_10: Nat) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  trans_slide_right.while_10(_fuel_10, P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, w_us, shift, out, b, a)

@unsafe def trans_slide_right.if_14(cond: Bool, +out: List<&2, U32>, +d: P.U64, +b: List<&2, U32>, +y: P.I64, +w_us: P.U64, +w: U32, +shift: P.I64, +x: P.I64, +_fuel_12: Nat, +a: List<&2, U32>, +h: U32, +_fuel_10: Nat) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(out, d, b, P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(P.I64.add(P.I64.sub(P.I64.from_u32(w), shift), x))), {P.U64{0, 4} : P.U64}))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_slide_right.while_12(_fuel_12, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, shift, out, b, a, h, _fuel_10)
    case False{}:
      _ = copy_px(out, d, a, P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(P.I64.sub(x, shift))), {P.U64{0, 4} : P.U64}))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_slide_right.while_12(_fuel_12, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, shift, out, b, a, h, _fuel_10)

@unsafe def trans_slide_right.while_12(_fuel_12: Nat, _cond: Bool, +x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +shift: P.I64, +out: List<&2, U32>, +b: List<&2, U32>, +a: List<&2, U32>, +h: U32, +_fuel_10: Nat) -> Unit:
  match _fuel_12 _cond:
    case 0n _:
      trans_slide_right.while_exit_13(x, w, y, w_us, shift, out, b, a, h, _fuel_10)
    case 1n+_ False{}:
      trans_slide_right.while_exit_13(x, w, y, w_us, shift, out, b, a, h, _fuel_10)
    case 1n+_fuel_12 True{}:
      +d = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      trans_slide_right.if_14(P.I64.is_lt(x, shift), out, d, b, y, w_us, w, shift, x, _fuel_12, a, h, _fuel_10)

@unsafe def trans_slide_right.while_10(_fuel_10: Nat, _cond: Bool, +y: P.I64, +h: U32, +w: U32, +w_us: P.U64, +shift: P.I64, +out: List<&2, U32>, +b: List<&2, U32>, +a: List<&2, U32>) -> Unit:
  match _fuel_10 _cond:
    case 0n _:
      trans_slide_right.while_exit_11(y, h, w, w_us, shift, out, b, a)
    case 1n+_ False{}:
      trans_slide_right.while_exit_11(y, h, w, w_us, shift, out, b, a)
    case 1n+_fuel_10 True{}:
      +x = {P.I64{0, 0} : P.I64}
      trans_slide_right.while_12(U32.to_nat(65536), P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, shift, out, b, a, h, _fuel_10)

def trans_slide_right(+out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64) -> Unit:
  +shift = P.I64.div(P.I64.mul(P.I64.from_u32(w), p), {P.I64{0, 65536} : P.I64})
  +w_us = P.U64.from_u32(w)
  +y = {P.I64{0, 0} : P.I64}
  trans_slide_right.while_10(U32.to_nat(65536), P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, w_us, shift, out, b, a)

def trans_slide_vertical.while_exit_16(+y: P.I64, +h: U32, +from_bottom: Bool, +split: P.I64, +shift: P.I64, +w: U32, +w_us: P.U64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>) -> Unit:
  Unit{}

def trans_slide_vertical.if_18(cond: Bool, +y: P.I64, +shift: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(y, shift)
    case False{}:
      {P.I64{4294967295, 4294967295} : P.I64}

def trans_slide_vertical.if_19(cond: Bool, +y: P.I64, +shift: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      P.I64.sub(y, shift)

def trans_slide_vertical.if_17(cond: Bool, +y: P.I64, +split: P.I64, +shift: P.I64) -> P.I64:
  match cond:
    case True{}:
      trans_slide_vertical.if_18(P.I64.is_lt(y, split), y, shift)
    case False{}:
      trans_slide_vertical.if_19(P.I64.is_lt(y, shift), y, shift)

@unsafe def trans_slide_vertical.while_exit_21(+x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +src_y_a: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +from_bottom: Bool, +split: P.I64, +b: List<&2, U32>, +h: U32, +_fuel_15: Nat, +shift: P.I64) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  trans_slide_vertical.while_15(_fuel_15, P.I64.is_lt(y, P.I64.from_u32(h)), y, h, from_bottom, split, shift, w, w_us, out, a, b)

def trans_slide_vertical.if_23(cond: Bool, +y: P.I64, +split: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(y, split)
    case False{}:
      P.I64.add(split, y)

@unsafe def trans_slide_vertical.if_22(cond: Bool, +out: List<&2, U32>, +d: P.U64, +a: List<&2, U32>, +src_y_a: P.I64, +w_us: P.U64, +x: P.I64, +w: U32, +_fuel_20: Nat, +y: P.I64, +from_bottom: Bool, +split: P.I64, +b: List<&2, U32>, +h: U32, +_fuel_15: Nat, +shift: P.I64) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(out, d, a, P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(src_y_a), w_us), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64}))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_slide_vertical.while_20(_fuel_20, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, src_y_a, out, a, from_bottom, split, b, h, _fuel_15, shift)
    case False{}:
      +sy = trans_slide_vertical.if_23(from_bottom, y, split)
      _ = copy_px(out, d, b, P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), w_us), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64}))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_slide_vertical.while_20(_fuel_20, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, src_y_a, out, a, from_bottom, split, b, h, _fuel_15, shift)

@unsafe def trans_slide_vertical.while_20(_fuel_20: Nat, _cond: Bool, +x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +src_y_a: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +from_bottom: Bool, +split: P.I64, +b: List<&2, U32>, +h: U32, +_fuel_15: Nat, +shift: P.I64) -> Unit:
  match _fuel_20 _cond:
    case 0n _:
      trans_slide_vertical.while_exit_21(x, w, y, w_us, src_y_a, out, a, from_bottom, split, b, h, _fuel_15, shift)
    case 1n+_ False{}:
      trans_slide_vertical.while_exit_21(x, w, y, w_us, src_y_a, out, a, from_bottom, split, b, h, _fuel_15, shift)
    case 1n+_fuel_20 True{}:
      +d = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      trans_slide_vertical.if_22(P.I64.is_ge(src_y_a, {P.I64{0, 0} : P.I64}), out, d, a, src_y_a, w_us, x, w, _fuel_20, y, from_bottom, split, b, h, _fuel_15, shift)

@unsafe def trans_slide_vertical.while_15(_fuel_15: Nat, _cond: Bool, +y: P.I64, +h: U32, +from_bottom: Bool, +split: P.I64, +shift: P.I64, +w: U32, +w_us: P.U64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>) -> Unit:
  match _fuel_15 _cond:
    case 0n _:
      trans_slide_vertical.while_exit_16(y, h, from_bottom, split, shift, w, w_us, out, a, b)
    case 1n+_ False{}:
      trans_slide_vertical.while_exit_16(y, h, from_bottom, split, shift, w, w_us, out, a, b)
    case 1n+_fuel_15 True{}:
      +src_y_a = trans_slide_vertical.if_17(from_bottom, y, split, shift)
      +x = {P.I64{0, 0} : P.I64}
      trans_slide_vertical.while_20(U32.to_nat(65536), P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, src_y_a, out, a, from_bottom, split, b, h, _fuel_15, shift)

def trans_slide_vertical(+out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +from_bottom: Bool) -> Unit:
  +shift = P.I64.div(P.I64.mul(P.I64.from_u32(h), p), {P.I64{0, 65536} : P.I64})
  +split = P.I64.sub(P.I64.from_u32(h), shift)
  +w_us = P.U64.from_u32(w)
  +y = {P.I64{0, 0} : P.I64}
  trans_slide_vertical.while_15(U32.to_nat(65536), P.I64.is_lt(y, P.I64.from_u32(h)), y, h, from_bottom, split, shift, w, w_us, out, a, b)

def trans_wipe_horizontal.if_24(cond: Bool, +w: U32, +shift: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.from_u32(w), shift)
    case False{}:
      shift

def trans_wipe_horizontal.while_exit_26(+y: P.I64, +h: U32, +w: U32, +w_us: P.U64, +from_right: Bool, +threshold: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def trans_wipe_horizontal.while_exit_28(+x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +from_right: Bool, +threshold: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +h: U32, +_fuel_25: Nat) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  trans_wipe_horizontal.while_25(_fuel_25, P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, w_us, from_right, threshold, out, a, b)

def trans_wipe_horizontal.if_29(cond: Bool, +x: P.I64, +threshold: P.I64) -> Bool:
  match cond:
    case True{}:
      P.I64.is_lt(x, threshold)
    case False{}:
      P.I64.is_ge(x, threshold)

@unsafe def trans_wipe_horizontal.if_30(cond: Bool, +out: List<&2, U32>, +idx: P.U64, +a: List<&2, U32>, +x: P.I64, +w: U32, +_fuel_27: Nat, +y: P.I64, +w_us: P.U64, +from_right: Bool, +threshold: P.I64, +b: List<&2, U32>, +h: U32, +_fuel_25: Nat) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(out, idx, a, idx)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_wipe_horizontal.while_27(_fuel_27, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, from_right, threshold, out, a, b, h, _fuel_25)
    case False{}:
      _ = copy_px(out, idx, b, idx)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_wipe_horizontal.while_27(_fuel_27, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, from_right, threshold, out, a, b, h, _fuel_25)

@unsafe def trans_wipe_horizontal.while_27(_fuel_27: Nat, _cond: Bool, +x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +from_right: Bool, +threshold: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +h: U32, +_fuel_25: Nat) -> Unit:
  match _fuel_27 _cond:
    case 0n _:
      trans_wipe_horizontal.while_exit_28(x, w, y, w_us, from_right, threshold, out, a, b, h, _fuel_25)
    case 1n+_ False{}:
      trans_wipe_horizontal.while_exit_28(x, w, y, w_us, from_right, threshold, out, a, b, h, _fuel_25)
    case 1n+_fuel_27 True{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      +show_a = trans_wipe_horizontal.if_29(from_right, x, threshold)
      trans_wipe_horizontal.if_30(show_a, out, idx, a, x, w, _fuel_27, y, w_us, from_right, threshold, b, h, _fuel_25)

@unsafe def trans_wipe_horizontal.while_25(_fuel_25: Nat, _cond: Bool, +y: P.I64, +h: U32, +w: U32, +w_us: P.U64, +from_right: Bool, +threshold: P.I64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>) -> Unit:
  match _fuel_25 _cond:
    case 0n _:
      trans_wipe_horizontal.while_exit_26(y, h, w, w_us, from_right, threshold, out, a, b)
    case 1n+_ False{}:
      trans_wipe_horizontal.while_exit_26(y, h, w, w_us, from_right, threshold, out, a, b)
    case 1n+_fuel_25 True{}:
      +x = {P.I64{0, 0} : P.I64}
      trans_wipe_horizontal.while_27(U32.to_nat(65536), P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, from_right, threshold, out, a, b, h, _fuel_25)

def trans_wipe_horizontal(+out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +from_right: Bool) -> Unit:
  +shift = P.I64.div(P.I64.mul(P.I64.from_u32(w), p), {P.I64{0, 65536} : P.I64})
  +threshold = trans_wipe_horizontal.if_24(from_right, w, shift)
  +w_us = P.U64.from_u32(w)
  +y = {P.I64{0, 0} : P.I64}
  trans_wipe_horizontal.while_25(U32.to_nat(65536), P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, w_us, from_right, threshold, out, a, b)

def trans_wipe_vertical.if_31(cond: Bool, +h: U32, +shift: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(P.I64.from_u32(h), shift)
    case False{}:
      shift

def trans_wipe_vertical.while_exit_33(+y: P.I64, +h: U32, +from_bottom: Bool, +threshold: P.I64, +w: U32, +w_us: P.U64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>) -> Unit:
  Unit{}

def trans_wipe_vertical.if_34(cond: Bool, +y: P.I64, +threshold: P.I64) -> Bool:
  match cond:
    case True{}:
      P.I64.is_lt(y, threshold)
    case False{}:
      P.I64.is_ge(y, threshold)

@unsafe def trans_wipe_vertical.while_exit_36(+x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +show_a: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +h: U32, +_fuel_32: Nat, +from_bottom: Bool, +threshold: P.I64) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  trans_wipe_vertical.while_32(_fuel_32, P.I64.is_lt(y, P.I64.from_u32(h)), y, h, from_bottom, threshold, w, w_us, out, a, b)

@unsafe def trans_wipe_vertical.if_37(cond: Bool, +out: List<&2, U32>, +idx: P.U64, +a: List<&2, U32>, +x: P.I64, +w: U32, +_fuel_35: Nat, +y: P.I64, +w_us: P.U64, +show_a: Bool, +b: List<&2, U32>, +h: U32, +_fuel_32: Nat, +from_bottom: Bool, +threshold: P.I64) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(out, idx, a, idx)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_wipe_vertical.while_35(_fuel_35, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, show_a, out, a, b, h, _fuel_32, from_bottom, threshold)
    case False{}:
      _ = copy_px(out, idx, b, idx)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_wipe_vertical.while_35(_fuel_35, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, show_a, out, a, b, h, _fuel_32, from_bottom, threshold)

@unsafe def trans_wipe_vertical.while_35(_fuel_35: Nat, _cond: Bool, +x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +show_a: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +h: U32, +_fuel_32: Nat, +from_bottom: Bool, +threshold: P.I64) -> Unit:
  match _fuel_35 _cond:
    case 0n _:
      trans_wipe_vertical.while_exit_36(x, w, y, w_us, show_a, out, a, b, h, _fuel_32, from_bottom, threshold)
    case 1n+_ False{}:
      trans_wipe_vertical.while_exit_36(x, w, y, w_us, show_a, out, a, b, h, _fuel_32, from_bottom, threshold)
    case 1n+_fuel_35 True{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      trans_wipe_vertical.if_37(show_a, out, idx, a, x, w, _fuel_35, y, w_us, show_a, b, h, _fuel_32, from_bottom, threshold)

@unsafe def trans_wipe_vertical.while_32(_fuel_32: Nat, _cond: Bool, +y: P.I64, +h: U32, +from_bottom: Bool, +threshold: P.I64, +w: U32, +w_us: P.U64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>) -> Unit:
  match _fuel_32 _cond:
    case 0n _:
      trans_wipe_vertical.while_exit_33(y, h, from_bottom, threshold, w, w_us, out, a, b)
    case 1n+_ False{}:
      trans_wipe_vertical.while_exit_33(y, h, from_bottom, threshold, w, w_us, out, a, b)
    case 1n+_fuel_32 True{}:
      +show_a = trans_wipe_vertical.if_34(from_bottom, y, threshold)
      +x = {P.I64{0, 0} : P.I64}
      trans_wipe_vertical.while_35(U32.to_nat(65536), P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, show_a, out, a, b, h, _fuel_32, from_bottom, threshold)

def trans_wipe_vertical(+out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +from_bottom: Bool) -> Unit:
  +shift = P.I64.div(P.I64.mul(P.I64.from_u32(h), p), {P.I64{0, 65536} : P.I64})
  +threshold = trans_wipe_vertical.if_31(from_bottom, h, shift)
  +w_us = P.U64.from_u32(w)
  +y = {P.I64{0, 0} : P.I64}
  trans_wipe_vertical.while_32(U32.to_nat(65536), P.I64.is_lt(y, P.I64.from_u32(h)), y, h, from_bottom, threshold, w, w_us, out, a, b)

def trans_flip.while_exit_39(+y: P.I64, +h: U32, +w: U32, +w_us: P.U64, +p: P.I64, +out: List<&2, U32>, +b: List<&2, U32>, +a: List<&2, U32>) -> Unit:
  Unit{}

@unsafe def trans_flip.while_exit_41(+x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +p: P.I64, +out: List<&2, U32>, +b: List<&2, U32>, +a: List<&2, U32>, +h: U32, +_fuel_38: Nat) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  trans_flip.while_38(_fuel_38, P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, w_us, p, out, b, a)

@unsafe def trans_flip.if_42(cond: Bool, +out: List<&2, U32>, +d: P.U64, +b: List<&2, U32>, +y: P.I64, +w_us: P.U64, +w: U32, +x: P.I64, +_fuel_40: Nat, +p: P.I64, +a: List<&2, U32>, +h: U32, +_fuel_38: Nat) -> Unit:
  match cond:
    case True{}:
      _ = copy_px(out, d, b, P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(P.I64.sub(P.I64.sub(P.I64.from_u32(w), {P.I64{0, 1} : P.I64}), x))), {P.U64{0, 4} : P.U64}))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_flip.while_40(_fuel_40, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, p, out, b, a, h, _fuel_38)
    case False{}:
      _ = copy_px(out, d, a, d)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      trans_flip.while_40(_fuel_40, P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, p, out, b, a, h, _fuel_38)

@unsafe def trans_flip.while_40(_fuel_40: Nat, _cond: Bool, +x: P.I64, +w: U32, +y: P.I64, +w_us: P.U64, +p: P.I64, +out: List<&2, U32>, +b: List<&2, U32>, +a: List<&2, U32>, +h: U32, +_fuel_38: Nat) -> Unit:
  match _fuel_40 _cond:
    case 0n _:
      trans_flip.while_exit_41(x, w, y, w_us, p, out, b, a, h, _fuel_38)
    case 1n+_ False{}:
      trans_flip.while_exit_41(x, w, y, w_us, p, out, b, a, h, _fuel_38)
    case 1n+_fuel_40 True{}:
      +d = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), w_us), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      trans_flip.if_42(P.I64.is_ge(p, {P.I64{0, 32768} : P.I64}), out, d, b, y, w_us, w, x, _fuel_40, p, a, h, _fuel_38)

@unsafe def trans_flip.while_38(_fuel_38: Nat, _cond: Bool, +y: P.I64, +h: U32, +w: U32, +w_us: P.U64, +p: P.I64, +out: List<&2, U32>, +b: List<&2, U32>, +a: List<&2, U32>) -> Unit:
  match _fuel_38 _cond:
    case 0n _:
      trans_flip.while_exit_39(y, h, w, w_us, p, out, b, a)
    case 1n+_ False{}:
      trans_flip.while_exit_39(y, h, w, w_us, p, out, b, a)
    case 1n+_fuel_38 True{}:
      +x = {P.I64{0, 0} : P.I64}
      trans_flip.while_40(U32.to_nat(65536), P.I64.is_lt(x, P.I64.from_u32(w)), x, w, y, w_us, p, out, b, a, h, _fuel_38)

def trans_flip(+out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64) -> Unit:
  +w_us = P.U64.from_u32(w)
  +y = {P.I64{0, 0} : P.I64}
  trans_flip.while_38(U32.to_nat(65536), P.I64.is_lt(y, P.I64.from_u32(h)), y, h, w, w_us, p, out, b, a)

def trans_copy_a.if_43(cond: Bool, +nbytes: P.U64) -> P.U64:
  match cond:
    case True{}:
      nbytes
    case False{}:
      {P.U64{0, 0} : P.U64}

def trans_copy_a.while_exit_45(+i: P.U64, +n: P.U64, +out: List<&2, U32>, +a: List<&2, U32>) -> Unit:
  Unit{}

def trans_copy_a.while_44(_fuel_44: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +out: List<&2, U32>, +a: List<&2, U32>) -> Unit:
  match _fuel_44 _cond:
    case 0n _:
      trans_copy_a.while_exit_45(i, n, out, a)
    case 1n+_ False{}:
      trans_copy_a.while_exit_45(i, n, out, a)
    case 1n+_fuel_44 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(a, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      trans_copy_a.while_44(_fuel_44, P.U64.is_lt(i, n), i, n, out, a)

def trans_copy_a(+out: List<&2, U32>, +a: List<&2, U32>, +nbytes: P.U64) -> Unit:
  +n = trans_copy_a.if_43((P.U64.is_le(nbytes, P.U64.from_u32(P.List.len_u32(U32, out))) && P.U64.is_le(nbytes, P.U64.from_u32(P.List.len_u32(U32, a)))), nbytes)
  +i = {P.U64{0, 0} : P.U64}
  trans_copy_a.while_44(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, out, a)

def transition_blend_rgba32.if_57(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_flip(out, a, b, w, h, p)
      {True{} : Bool}
    case False{}:
      _ = trans_copy_a(out, a, bytes)
      {True{} : Bool}

def transition_blend_rgba32.if_56(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_wipe_vertical(out, a, b, w, h, p, {False{} : Bool})
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_57(U32.is_eq(kind, TRANS_FLIP()), out, a, b, w, h, p, bytes)

def transition_blend_rgba32.if_55(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_wipe_vertical(out, a, b, w, h, p, {True{} : Bool})
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_56(U32.is_eq(kind, TRANS_WIPE_DOWN()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_54(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_wipe_horizontal(out, a, b, w, h, p, {False{} : Bool})
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_55(U32.is_eq(kind, TRANS_WIPE_UP()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_53(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_wipe_horizontal(out, a, b, w, h, p, {True{} : Bool})
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_54(U32.is_eq(kind, TRANS_WIPE_RIGHT()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_52(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_slide_vertical(out, a, b, w, h, p, {False{} : Bool})
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_53(U32.is_eq(kind, TRANS_WIPE_LEFT()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_51(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_slide_vertical(out, a, b, w, h, p, {True{} : Bool})
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_52(U32.is_eq(kind, TRANS_SLIDE_DOWN()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_50(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_slide_right(out, a, b, w, h, p)
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_51(U32.is_eq(kind, TRANS_SLIDE_UP()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_49(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_slide_left(out, a, b, w, h, p)
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_50(U32.is_eq(kind, TRANS_SLIDE_RIGHT()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_48(cond: Bool, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +p: P.I64, +kind: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = trans_fade(out, a, b, w, h, p)
      {True{} : Bool}
    case False{}:
      transition_blend_rgba32.if_49(U32.is_eq(kind, TRANS_SLIDE_LEFT()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_47(cond: Bool, +progress_q16: P.I64, +kind: U32, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +p = M_util2.clamp_q16(progress_q16)
      transition_blend_rgba32.if_48(U32.is_eq(kind, TRANS_FADE()), out, a, b, w, h, p, kind, bytes)

def transition_blend_rgba32.if_46(cond: Bool, +total: P.U64, +out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +progress_q16: P.I64, +kind: U32, +w: U32, +h: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +bytes = P.U64.mul(total, {P.U64{0, 4} : P.U64})
      transition_blend_rgba32.if_47(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out)), bytes) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, a)), bytes)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, b)), bytes)), progress_q16, kind, out, a, b, w, h, bytes)

def transition_blend_rgba32(+out: List<&2, U32>, +a: List<&2, U32>, +b: List<&2, U32>, +w: U32, +h: U32, +progress_q16: P.I64, +kind: U32) -> Bool:
  +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  transition_blend_rgba32.if_46(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, out, a, b, progress_q16, kind, w, h)
