import Base
import ../../rt/prim.bend as P
import ./premul2.bend as M_premul2
import ./util2.bend as M_util2

type ClipStack is Data:
  ClipStack{clips: List<&2, P.I32>, depth: U32, w: P.I32, h: P.I32}

def ClipStack.get_clips(s: ClipStack) -> List<&2, P.I32>:
  match s:
    case ClipStack{clips, _, _, _}:
      clips

def ClipStack.get_depth(s: ClipStack) -> U32:
  match s:
    case ClipStack{_, depth, _, _}:
      depth

def ClipStack.get_w(s: ClipStack) -> P.I32:
  match s:
    case ClipStack{_, _, w, _}:
      w

def ClipStack.get_h(s: ClipStack) -> P.I32:
  match s:
    case ClipStack{_, _, _, h}:
      h

def clamp_rect_bounds.if_1(cond: Bool, +bx0: P.I64, +by0: P.I64, +bx1: P.I64, +by1: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup4{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      P.Tup4{bx0, by0, bx1, by1}

def clamp_rect_bounds(+rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +w: U32, +h: U32) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  +bx0 = M_util2.max_i64(M_util2.max_i64(P.I64.from_i32(rx), P.I64.from_i32(cx0)), {P.I64{0, 0} : P.I64})
  +by0 = M_util2.max_i64(M_util2.max_i64(P.I64.from_i32(ry), P.I64.from_i32(cy0)), {P.I64{0, 0} : P.I64})
  +bx1 = M_util2.min_i64(M_util2.min_i64(P.I64.add(P.I64.from_i32(rx), P.I64.from_i32(rw)), P.I64.from_i32(cx1)), P.I64.from_u32(w))
  +by1 = M_util2.min_i64(M_util2.min_i64(P.I64.add(P.I64.from_i32(ry), P.I64.from_i32(rh)), P.I64.from_i32(cy1)), P.I64.from_u32(h))
  clamp_rect_bounds.if_1((P.I64.is_le(bx1, bx0) || P.I64.is_le(by1, by0)), bx0, by0, bx1, by1)

def rgba_clear.while_exit_5(+i: P.U64, +npx: P.U64, +pixels: List<&2, U32>, +c: M_premul2.Px) -> Unit:
  Unit{}

def rgba_clear.while_4(_fuel_4: Nat, _cond: Bool, +i: P.U64, +npx: P.U64, +pixels: List<&2, U32>, +c: M_premul2.Px) -> Unit:
  match _fuel_4 _cond:
    case 0n _:
      rgba_clear.while_exit_5(i, npx, pixels, c)
    case 1n+_ False{}:
      rgba_clear.while_exit_5(i, npx, pixels, c)
    case 1n+_fuel_4 True{}:
      +idx = P.U64.mul(i, {P.U64{0, 4} : P.U64})
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(c))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(c))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(c))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(c))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      rgba_clear.while_4(_fuel_4, P.U64.is_lt(i, npx), i, npx, pixels, c)

def rgba_clear.if_3(cond: Bool, +color: M_premul2.Px, +npx: P.U64, +pixels: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +c = M_premul2.px_clamp_premul(color)
      +i = {P.U64{0, 0} : P.U64}
      rgba_clear.while_4(U32.to_nat(65536), P.U64.is_lt(i, npx), i, npx, pixels, c)

def rgba_clear.if_2(cond: Bool, +total: P.U64, +pixels: List<&2, U32>, +color: M_premul2.Px) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +npx = total
      rgba_clear.if_3(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), P.U64.mul(npx, {P.U64{0, 4} : P.U64})), color, npx, pixels)

def rgba_clear(+pixels: List<&2, U32>, +w: U32, +h: U32, +color: M_premul2.Px) -> Unit:
  +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  rgba_clear.if_2(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, pixels, color)

def rgba_fill_rect.while_exit_10(+y: P.I64, +by1: P.I64, +bx0: P.I64, +bx1: P.I64, +w: U32, +pixels: List<&2, U32>, +c: M_premul2.Px) -> Unit:
  Unit{}

@unsafe def rgba_fill_rect.while_exit_12(+x: P.I64, +bx1: P.I64, +y: P.I64, +w: U32, +pixels: List<&2, U32>, +c: M_premul2.Px, +by1: P.I64, +_fuel_9: Nat, +bx0: P.I64) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  rgba_fill_rect.while_9(_fuel_9, P.I64.is_lt(y, by1), y, by1, bx0, bx1, w, pixels, c)

def rgba_fill_rect.while_11(_fuel_11: Nat, _cond: Bool, +x: P.I64, +bx1: P.I64, +y: P.I64, +w: U32, +pixels: List<&2, U32>, +c: M_premul2.Px, +by1: P.I64, +_fuel_9: Nat, +bx0: P.I64) -> Unit:
  match _fuel_11 _cond:
    case 0n _:
      rgba_fill_rect.while_exit_12(x, bx1, y, w, pixels, c, by1, _fuel_9, bx0)
    case 1n+_ False{}:
      rgba_fill_rect.while_exit_12(x, bx1, y, w, pixels, c, by1, _fuel_9, bx0)
    case 1n+_fuel_11 True{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(w)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(c))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(c))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(c))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(c))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_fill_rect.while_11(_fuel_11, P.I64.is_lt(x, bx1), x, bx1, y, w, pixels, c, by1, _fuel_9, bx0)

@unsafe def rgba_fill_rect.while_9(_fuel_9: Nat, _cond: Bool, +y: P.I64, +by1: P.I64, +bx0: P.I64, +bx1: P.I64, +w: U32, +pixels: List<&2, U32>, +c: M_premul2.Px) -> Unit:
  match _fuel_9 _cond:
    case 0n _:
      rgba_fill_rect.while_exit_10(y, by1, bx0, bx1, w, pixels, c)
    case 1n+_ False{}:
      rgba_fill_rect.while_exit_10(y, by1, bx0, bx1, w, pixels, c)
    case 1n+_fuel_9 True{}:
      +x = bx0
      rgba_fill_rect.while_11(U32.to_nat(65536), P.I64.is_lt(x, bx1), x, bx1, y, w, pixels, c, by1, _fuel_9, bx0)

def rgba_fill_rect.unpack_8(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +color: M_premul2.Px, +w: U32, +pixels: List<&2, U32>) -> Unit:
  match tup:
    case P.Tup4{+bx0, +by0, +bx1, +by1}:
      +c = M_premul2.px_clamp_premul(color)
      +y = by0
      rgba_fill_rect.while_9(U32.to_nat(65536), P.I64.is_lt(y, by1), y, by1, bx0, bx1, w, pixels, c)

def rgba_fill_rect.if_7(cond: Bool, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +clip_x0: P.I32, +clip_y0: P.I32, +clip_x1: P.I32, +clip_y1: P.I32, +w: U32, +h: U32, +color: M_premul2.Px, +pixels: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      rgba_fill_rect.unpack_8(clamp_rect_bounds(x0, y0, P.I32.sub(x1, x0), P.I32.sub(y1, y0), clip_x0, clip_y0, clip_x1, clip_y1, w, h), color, w, pixels)

def rgba_fill_rect.if_6(cond: Bool, +total: P.U64, +pixels: List<&2, U32>, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +clip_x0: P.I32, +clip_y0: P.I32, +clip_x1: P.I32, +clip_y1: P.I32, +w: U32, +h: U32, +color: M_premul2.Px) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +npx = total
      rgba_fill_rect.if_7(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), P.U64.mul(npx, {P.U64{0, 4} : P.U64})), x0, y0, x1, y1, clip_x0, clip_y0, clip_x1, clip_y1, w, h, color, pixels)

def rgba_fill_rect(+pixels: List<&2, U32>, +w: U32, +h: U32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +clip_x0: P.I32, +clip_y0: P.I32, +clip_x1: P.I32, +clip_y1: P.I32, +color: M_premul2.Px) -> Unit:
  +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  rgba_fill_rect.if_6(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, pixels, x0, y0, x1, y1, clip_x0, clip_y0, clip_x1, clip_y1, w, h, color)

def rgba_blend_rect.while_exit_18(+y: P.I64, +by1: P.I64, +bx0: P.I64, +bx1: P.I64, +w: U32, +pixels: List<&2, U32>, +src: M_premul2.Px, +blend: U32) -> Unit:
  Unit{}

@unsafe def rgba_blend_rect.while_exit_20(+x: P.I64, +bx1: P.I64, +y: P.I64, +w: U32, +pixels: List<&2, U32>, +src: M_premul2.Px, +blend: U32, +by1: P.I64, +_fuel_17: Nat, +bx0: P.I64) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  rgba_blend_rect.while_17(_fuel_17, P.I64.is_lt(y, by1), y, by1, bx0, bx1, w, pixels, src, blend)

def rgba_blend_rect.while_19(_fuel_19: Nat, _cond: Bool, +x: P.I64, +bx1: P.I64, +y: P.I64, +w: U32, +pixels: List<&2, U32>, +src: M_premul2.Px, +blend: U32, +by1: P.I64, +_fuel_17: Nat, +bx0: P.I64) -> Unit:
  match _fuel_19 _cond:
    case 0n _:
      rgba_blend_rect.while_exit_20(x, bx1, y, w, pixels, src, blend, by1, _fuel_17, bx0)
    case 1n+_ False{}:
      rgba_blend_rect.while_exit_20(x, bx1, y, w, pixels, src, blend, by1, _fuel_17, bx0)
    case 1n+_fuel_19 True{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(w)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      +dst = {M_premul2.Px{P.List.get_u32(pixels, P.U64.to_u32(idx)), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +out = M_premul2.source_over(dst, src, blend)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(out))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(out))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(out))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(out))
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blend_rect.while_19(_fuel_19, P.I64.is_lt(x, bx1), x, bx1, y, w, pixels, src, blend, by1, _fuel_17, bx0)

@unsafe def rgba_blend_rect.while_17(_fuel_17: Nat, _cond: Bool, +y: P.I64, +by1: P.I64, +bx0: P.I64, +bx1: P.I64, +w: U32, +pixels: List<&2, U32>, +src: M_premul2.Px, +blend: U32) -> Unit:
  match _fuel_17 _cond:
    case 0n _:
      rgba_blend_rect.while_exit_18(y, by1, bx0, bx1, w, pixels, src, blend)
    case 1n+_ False{}:
      rgba_blend_rect.while_exit_18(y, by1, bx0, bx1, w, pixels, src, blend)
    case 1n+_fuel_17 True{}:
      +x = bx0
      rgba_blend_rect.while_19(U32.to_nat(65536), P.I64.is_lt(x, bx1), x, bx1, y, w, pixels, src, blend, by1, _fuel_17, bx0)

def rgba_blend_rect.if_16(cond: Bool, +by0: P.I64, +by1: P.I64, +bx0: P.I64, +bx1: P.I64, +w: U32, +pixels: List<&2, U32>, +src: M_premul2.Px, +blend: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +y = by0
      rgba_blend_rect.while_17(U32.to_nat(65536), P.I64.is_lt(y, by1), y, by1, bx0, bx1, w, pixels, src, blend)

def rgba_blend_rect.unpack_15(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +color: M_premul2.Px, +opacity_q16: P.I64, +w: U32, +pixels: List<&2, U32>, +blend: U32) -> Unit:
  match tup:
    case P.Tup4{+bx0, +by0, +bx1, +by1}:
      +src = M_premul2.px_scale_alpha(M_premul2.px_clamp_premul(color), opacity_q16)
      rgba_blend_rect.if_16(U32.is_eq(M_premul2.Px.get_a(src), {0 : U32}), by0, by1, bx0, bx1, w, pixels, src, blend)

def rgba_blend_rect.if_14(cond: Bool, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +clip_x0: P.I32, +clip_y0: P.I32, +clip_x1: P.I32, +clip_y1: P.I32, +w: U32, +h: U32, +color: M_premul2.Px, +opacity_q16: P.I64, +pixels: List<&2, U32>, +blend: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      rgba_blend_rect.unpack_15(clamp_rect_bounds(x0, y0, P.I32.sub(x1, x0), P.I32.sub(y1, y0), clip_x0, clip_y0, clip_x1, clip_y1, w, h), color, opacity_q16, w, pixels, blend)

def rgba_blend_rect.if_13(cond: Bool, +total: P.U64, +pixels: List<&2, U32>, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +clip_x0: P.I32, +clip_y0: P.I32, +clip_x1: P.I32, +clip_y1: P.I32, +w: U32, +h: U32, +color: M_premul2.Px, +opacity_q16: P.I64, +blend: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +npx = total
      rgba_blend_rect.if_14(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), P.U64.mul(npx, {P.U64{0, 4} : P.U64})), x0, y0, x1, y1, clip_x0, clip_y0, clip_x1, clip_y1, w, h, color, opacity_q16, pixels, blend)

def rgba_blend_rect(+pixels: List<&2, U32>, +w: U32, +h: U32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +clip_x0: P.I32, +clip_y0: P.I32, +clip_x1: P.I32, +clip_y1: P.I32, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64) -> Unit:
  +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  rgba_blend_rect.if_13(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total, pixels, x0, y0, x1, y1, clip_x0, clip_y0, clip_x1, clip_y1, w, h, color, opacity_q16, blend)

def circle_aa_px.if_23(cond: Bool, +pixels: List<&2, U32>, +idx: P.U64, +src: M_premul2.Px, +blend: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +dst = {M_premul2.Px{P.List.get_u32(pixels, P.U64.to_u32(idx)), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +out = M_premul2.source_over(dst, src, blend)
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(out))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(out))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(out))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(out))
      Unit{}

def circle_aa_px.if_22(cond: Bool, +opacity_q16: P.I64, +cov: P.I64, +color: M_premul2.Px, +pixels: List<&2, U32>, +idx: P.U64, +blend: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +eff = P.I64.div(P.I64.mul(M_util2.clamp_q16(opacity_q16), cov), {P.I64{0, 65536} : P.I64})
      +src = M_premul2.px_scale_alpha(M_premul2.px_clamp_premul(color), eff)
      circle_aa_px.if_23(U32.is_eq(M_premul2.Px.get_a(src), {0 : U32}), pixels, idx, src, blend)

def circle_aa_px.if_21(cond: Bool, +d2: P.I64, +radius_q16: P.I64, +opacity_q16: P.I64, +color: M_premul2.Px, +pixels: List<&2, U32>, +idx: P.U64, +blend: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +dist_q16 = P.I64.from_u64(M_util2.isqrt_u64(P.I64.to_u64(d2)))
      +cov = M_util2.clamp_q16(P.I64.add(P.I64.sub(radius_q16, dist_q16), {P.I64{0, 32768} : P.I64}))
      circle_aa_px.if_22(P.I64.is_le(cov, {P.I64{0, 0} : P.I64}), opacity_q16, cov, color, pixels, idx, blend)

def circle_aa_px(+pixels: List<&2, U32>, +idx: P.U64, +dx: P.I64, +dy: P.I64, +radius_q16: P.I64, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64) -> Unit:
  +d2 = P.I64.add(P.I64.mul(dx, dx), P.I64.mul(dy, dy))
  circle_aa_px.if_21((P.I64.is_lt(d2, {P.I64{0, 0} : P.I64}) || P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, pixels)))), d2, radius_q16, opacity_q16, color, pixels, idx, blend)

def rgba_draw_circle_aa.while_exit_27(+y: P.I64, +ye: P.I64, +xs: P.I64, +xe: P.I64, +cx_q16: P.I64, +cy_q16: P.I64, +w: U32, +pixels: List<&2, U32>, +radius_q16: P.I64, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64) -> Unit:
  Unit{}

@unsafe def rgba_draw_circle_aa.while_exit_29(+x: P.I64, +xe: P.I64, +cx_q16: P.I64, +y: P.I64, +cy_q16: P.I64, +w: U32, +pixels: List<&2, U32>, +radius_q16: P.I64, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64, +ye: P.I64, +_fuel_26: Nat, +xs: P.I64) -> Unit:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  rgba_draw_circle_aa.while_26(_fuel_26, P.I64.is_lt(y, ye), y, ye, xs, xe, cx_q16, cy_q16, w, pixels, radius_q16, color, blend, opacity_q16)

def rgba_draw_circle_aa.while_28(_fuel_28: Nat, _cond: Bool, +x: P.I64, +xe: P.I64, +cx_q16: P.I64, +y: P.I64, +cy_q16: P.I64, +w: U32, +pixels: List<&2, U32>, +radius_q16: P.I64, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64, +ye: P.I64, +_fuel_26: Nat, +xs: P.I64) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      rgba_draw_circle_aa.while_exit_29(x, xe, cx_q16, y, cy_q16, w, pixels, radius_q16, color, blend, opacity_q16, ye, _fuel_26, xs)
    case 1n+_ False{}:
      rgba_draw_circle_aa.while_exit_29(x, xe, cx_q16, y, cy_q16, w, pixels, radius_q16, color, blend, opacity_q16, ye, _fuel_26, xs)
    case 1n+_fuel_28 True{}:
      +dx = P.I64.sub(P.I64.add(P.I64.mul(x, {P.I64{0, 65536} : P.I64}), {P.I64{0, 32768} : P.I64}), cx_q16)
      +dy = P.I64.sub(P.I64.add(P.I64.mul(y, {P.I64{0, 65536} : P.I64}), {P.I64{0, 32768} : P.I64}), cy_q16)
      +idx = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(w)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = circle_aa_px(pixels, idx, dx, dy, radius_q16, color, blend, opacity_q16)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_draw_circle_aa.while_28(_fuel_28, P.I64.is_lt(x, xe), x, xe, cx_q16, y, cy_q16, w, pixels, radius_q16, color, blend, opacity_q16, ye, _fuel_26, xs)

@unsafe def rgba_draw_circle_aa.while_26(_fuel_26: Nat, _cond: Bool, +y: P.I64, +ye: P.I64, +xs: P.I64, +xe: P.I64, +cx_q16: P.I64, +cy_q16: P.I64, +w: U32, +pixels: List<&2, U32>, +radius_q16: P.I64, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64) -> Unit:
  match _fuel_26 _cond:
    case 0n _:
      rgba_draw_circle_aa.while_exit_27(y, ye, xs, xe, cx_q16, cy_q16, w, pixels, radius_q16, color, blend, opacity_q16)
    case 1n+_ False{}:
      rgba_draw_circle_aa.while_exit_27(y, ye, xs, xe, cx_q16, cy_q16, w, pixels, radius_q16, color, blend, opacity_q16)
    case 1n+_fuel_26 True{}:
      +x = xs
      rgba_draw_circle_aa.while_28(U32.to_nat(65536), P.I64.is_lt(x, xe), x, xe, cx_q16, y, cy_q16, w, pixels, radius_q16, color, blend, opacity_q16, ye, _fuel_26, xs)

def rgba_draw_circle_aa.if_25(cond: Bool, +cx_q16: P.I64, +radius_q16: P.I64, +clip_x0: P.I32, +cy_q16: P.I64, +clip_y0: P.I32, +clip_x1: P.I32, +w: U32, +clip_y1: P.I32, +h: U32, +pixels: List<&2, U32>, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +pad = ({2 : U32} * {65536 : U32} : U32)
      +xs = M_util2.max_i64(M_util2.max_i64(P.I64.div(P.I64.sub(P.I64.sub(cx_q16, radius_q16), P.I64.from_u32(pad)), {P.I64{0, 65536} : P.I64}), P.I64.from_i32(clip_x0)), {P.I64{0, 0} : P.I64})
      +ys = M_util2.max_i64(M_util2.max_i64(P.I64.div(P.I64.sub(P.I64.sub(cy_q16, radius_q16), P.I64.from_u32(pad)), {P.I64{0, 65536} : P.I64}), P.I64.from_i32(clip_y0)), {P.I64{0, 0} : P.I64})
      +xe = M_util2.min_i64(M_util2.min_i64(P.I64.add(P.I64.div(P.I64.add(P.I64.add(cx_q16, radius_q16), P.I64.from_u32(pad)), {P.I64{0, 65536} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.from_i32(clip_x1)), P.I64.from_u32(w))
      +ye = M_util2.min_i64(M_util2.min_i64(P.I64.add(P.I64.div(P.I64.add(P.I64.add(cy_q16, radius_q16), P.I64.from_u32(pad)), {P.I64{0, 65536} : P.I64}), {P.I64{0, 1} : P.I64}), P.I64.from_i32(clip_y1)), P.I64.from_u32(h))
      +y = ys
      rgba_draw_circle_aa.while_26(U32.to_nat(65536), P.I64.is_lt(y, ye), y, ye, xs, xe, cx_q16, cy_q16, w, pixels, radius_q16, color, blend, opacity_q16)

def rgba_draw_circle_aa.if_24(cond: Bool, +w: U32, +h: U32, +pixels: List<&2, U32>, +cx_q16: P.I64, +radius_q16: P.I64, +clip_x0: P.I32, +cy_q16: P.I64, +clip_y0: P.I32, +clip_x1: P.I32, +clip_y1: P.I32, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
      rgba_draw_circle_aa.if_25((P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), P.U64.mul(total, {P.U64{0, 4} : P.U64}))), cx_q16, radius_q16, clip_x0, cy_q16, clip_y0, clip_x1, w, clip_y1, h, pixels, color, blend, opacity_q16)

def rgba_draw_circle_aa(+pixels: List<&2, U32>, +w: U32, +h: U32, +cx_q16: P.I64, +cy_q16: P.I64, +radius_q16: P.I64, +clip_x0: P.I32, +clip_y0: P.I32, +clip_x1: P.I32, +clip_y1: P.I32, +color: M_premul2.Px, +blend: U32, +opacity_q16: P.I64) -> Unit:
  rgba_draw_circle_aa.if_24(P.I64.is_le(radius_q16, {P.I64{0, 0} : P.I64}), w, h, pixels, cx_q16, radius_q16, clip_x0, cy_q16, clip_y0, clip_x1, clip_y1, color, blend, opacity_q16)

def rgba_premultiply_in_place.if_30(cond: Bool, +pixels: List<&2, U32>, +npixels: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.div(P.U64.from_u32(P.List.len_u32(U32, pixels)), {P.U64{0, 4} : P.U64})
    case False{}:
      npixels

def rgba_premultiply_in_place.while_exit_32(+i: P.U64, +n: P.U64, +pixels: List<&2, U32>) -> Unit:
  Unit{}

def rgba_premultiply_in_place.while_31(_fuel_31: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +pixels: List<&2, U32>) -> Unit:
  match _fuel_31 _cond:
    case 0n _:
      rgba_premultiply_in_place.while_exit_32(i, n, pixels)
    case 1n+_ False{}:
      rgba_premultiply_in_place.while_exit_32(i, n, pixels)
    case 1n+_fuel_31 True{}:
      +idx = P.U64.mul(i, {P.U64{0, 4} : P.U64})
      +p = M_premul2.px_from_straight(P.List.get_u32(pixels, P.U64.to_u32(idx)), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(p))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(p))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(p))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(p))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      rgba_premultiply_in_place.while_31(_fuel_31, P.U64.is_lt(i, n), i, n, pixels)

def rgba_premultiply_in_place(+pixels: List<&2, U32>, +npixels: P.U64) -> Unit:
  +n = rgba_premultiply_in_place.if_30(P.U64.is_lt(P.U64.div(P.U64.from_u32(P.List.len_u32(U32, pixels)), {P.U64{0, 4} : P.U64}), npixels), pixels, npixels)
  +i = {P.U64{0, 0} : P.U64}
  rgba_premultiply_in_place.while_31(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, pixels)

def blit_blend_px.if_34(cond: Bool, +dst: List<&2, U32>, +idx: P.U64, +src: M_premul2.Px, +blend: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +dp = {M_premul2.Px{P.List.get_u32(dst, P.U64.to_u32(idx)), P.List.get_u32(dst, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_u32(dst, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_u32(dst, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +out = M_premul2.source_over(dp, src, blend)
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(idx)), M_premul2.Px.get_r(out))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(out))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(out))
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(out))
      Unit{}

def blit_blend_px.if_33(cond: Bool, +sp: M_premul2.Px, +tint_q16: P.I64, +dst: List<&2, U32>, +idx: P.U64, +blend: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +src = M_premul2.px_scale_alpha(M_premul2.px_clamp_premul(sp), tint_q16)
      blit_blend_px.if_34(U32.is_eq(M_premul2.Px.get_a(src), {0 : U32}), dst, idx, src, blend)

def blit_blend_px(+dst: List<&2, U32>, +idx: P.U64, +sp: M_premul2.Px, +tint_q16: P.I64, +blend: U32) -> Unit:
  blit_blend_px.if_33(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, dst))), sp, tint_q16, dst, idx, blend)

def rgba_blit_nearest.while_exit_40(+y: P.I64, +by1: P.I64, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32) -> Bool:
  {True{} : Bool}

@unsafe def rgba_blit_nearest.while_exit_44(+x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  rgba_blit_nearest.while_39(_fuel_39, P.I64.is_lt(y, by1), y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)

@unsafe def rgba_blit_nearest.if_46(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_43: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = P.I64.sub(P.I64.from_u32(sw), {P.I64{0, 1} : P.I64})
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_43(_fuel_43, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_43(_fuel_43, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.if_47(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_43: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = P.I64.sub(P.I64.from_u32(sw), {P.I64{0, 1} : P.I64})
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_43(_fuel_43, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_43(_fuel_43, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

def rgba_blit_nearest.if_45(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_43: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = {P.I64{0, 0} : P.I64}
      rgba_blit_nearest.if_46(P.I64.is_ge(sx, P.I64.from_u32(sw)), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_43, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      rgba_blit_nearest.if_47(P.I64.is_ge(sx, P.I64.from_u32(sw)), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_43, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.while_43(_fuel_43: Nat, _cond: Bool, +x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match _fuel_43 _cond:
    case 0n _:
      rgba_blit_nearest.while_exit_44(x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case 1n+_ False{}:
      rgba_blit_nearest.while_exit_44(x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case 1n+_fuel_43 True{}:
      +sx = P.I64.div(P.I64.mul(P.I64.sub(x, P.I64.from_i32(rx)), P.I64.from_u32(sw)), P.I64.from_i32(rw))
      rgba_blit_nearest.if_45(P.I64.is_lt(sx, {P.I64{0, 0} : P.I64}), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_43, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.while_exit_49(+x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  rgba_blit_nearest.while_39(_fuel_39, P.I64.is_lt(y, by1), y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)

@unsafe def rgba_blit_nearest.if_51(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_48: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = P.I64.sub(P.I64.from_u32(sw), {P.I64{0, 1} : P.I64})
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_48(_fuel_48, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_48(_fuel_48, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.if_52(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_48: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = P.I64.sub(P.I64.from_u32(sw), {P.I64{0, 1} : P.I64})
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_48(_fuel_48, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_48(_fuel_48, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

def rgba_blit_nearest.if_50(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_48: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = {P.I64{0, 0} : P.I64}
      rgba_blit_nearest.if_51(P.I64.is_ge(sx, P.I64.from_u32(sw)), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_48, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      rgba_blit_nearest.if_52(P.I64.is_ge(sx, P.I64.from_u32(sw)), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_48, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.while_48(_fuel_48: Nat, _cond: Bool, +x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match _fuel_48 _cond:
    case 0n _:
      rgba_blit_nearest.while_exit_49(x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case 1n+_ False{}:
      rgba_blit_nearest.while_exit_49(x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case 1n+_fuel_48 True{}:
      +sx = P.I64.div(P.I64.mul(P.I64.sub(x, P.I64.from_i32(rx)), P.I64.from_u32(sw)), P.I64.from_i32(rw))
      rgba_blit_nearest.if_50(P.I64.is_lt(sx, {P.I64{0, 0} : P.I64}), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_48, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)

def rgba_blit_nearest.if_42(cond: Bool, +sy: P.I64, +sh: U32, +bx0: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +rh: P.I32) -> Bool:
  match cond:
    case True{}:
      +sy = P.I64.sub(P.I64.from_u32(sh), {P.I64{0, 1} : P.I64})
      +x = bx0
      rgba_blit_nearest.while_43(U32.to_nat(65536), P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +x = bx0
      rgba_blit_nearest.while_48(U32.to_nat(65536), P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.while_exit_55(+x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  rgba_blit_nearest.while_39(_fuel_39, P.I64.is_lt(y, by1), y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)

@unsafe def rgba_blit_nearest.if_57(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_54: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = P.I64.sub(P.I64.from_u32(sw), {P.I64{0, 1} : P.I64})
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_54(_fuel_54, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_54(_fuel_54, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.if_58(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_54: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = P.I64.sub(P.I64.from_u32(sw), {P.I64{0, 1} : P.I64})
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_54(_fuel_54, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_54(_fuel_54, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

def rgba_blit_nearest.if_56(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_54: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = {P.I64{0, 0} : P.I64}
      rgba_blit_nearest.if_57(P.I64.is_ge(sx, P.I64.from_u32(sw)), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_54, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      rgba_blit_nearest.if_58(P.I64.is_ge(sx, P.I64.from_u32(sw)), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_54, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.while_54(_fuel_54: Nat, _cond: Bool, +x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match _fuel_54 _cond:
    case 0n _:
      rgba_blit_nearest.while_exit_55(x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case 1n+_ False{}:
      rgba_blit_nearest.while_exit_55(x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case 1n+_fuel_54 True{}:
      +sx = P.I64.div(P.I64.mul(P.I64.sub(x, P.I64.from_i32(rx)), P.I64.from_u32(sw)), P.I64.from_i32(rw))
      rgba_blit_nearest.if_56(P.I64.is_lt(sx, {P.I64{0, 0} : P.I64}), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_54, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.while_exit_60(+x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  rgba_blit_nearest.while_39(_fuel_39, P.I64.is_lt(y, by1), y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)

@unsafe def rgba_blit_nearest.if_62(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_59: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = P.I64.sub(P.I64.from_u32(sw), {P.I64{0, 1} : P.I64})
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_59(_fuel_59, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_59(_fuel_59, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.if_63(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_59: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = P.I64.sub(P.I64.from_u32(sw), {P.I64{0, 1} : P.I64})
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_59(_fuel_59, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +si = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(sy), P.U64.from_u32(sw)), P.I64.to_u64(sx)), {P.U64{0, 4} : P.U64})
      +sp = {M_premul2.Px{P.List.get_u32(src, P.U64.to_u32(si)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_nearest.while_59(_fuel_59, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

def rgba_blit_nearest.if_61(cond: Bool, +sx: P.I64, +sw: U32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +x: P.I64, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +bx1: P.I64, +_fuel_59: Nat, +rx: P.I32, +rw: P.I32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match cond:
    case True{}:
      +sx = {P.I64{0, 0} : P.I64}
      rgba_blit_nearest.if_62(P.I64.is_ge(sx, P.I64.from_u32(sw)), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_59, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      rgba_blit_nearest.if_63(P.I64.is_ge(sx, P.I64.from_u32(sw)), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_59, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)

@unsafe def rgba_blit_nearest.while_59(_fuel_59: Nat, _cond: Bool, +x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +sy: P.I64, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match _fuel_59 _cond:
    case 0n _:
      rgba_blit_nearest.while_exit_60(x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case 1n+_ False{}:
      rgba_blit_nearest.while_exit_60(x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case 1n+_fuel_59 True{}:
      +sx = P.I64.div(P.I64.mul(P.I64.sub(x, P.I64.from_i32(rx)), P.I64.from_u32(sw)), P.I64.from_i32(rw))
      rgba_blit_nearest.if_61(P.I64.is_lt(sx, {P.I64{0, 0} : P.I64}), sx, sw, sy, src, y, dw, x, dst, tint_q16, blend, bx1, _fuel_59, rx, rw, by1, _fuel_39, ry, sh, rh, bx0)

def rgba_blit_nearest.if_53(cond: Bool, +sy: P.I64, +sh: U32, +bx0: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +rh: P.I32) -> Bool:
  match cond:
    case True{}:
      +sy = P.I64.sub(P.I64.from_u32(sh), {P.I64{0, 1} : P.I64})
      +x = bx0
      rgba_blit_nearest.while_54(U32.to_nat(65536), P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)
    case False{}:
      +x = bx0
      rgba_blit_nearest.while_59(U32.to_nat(65536), P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, sy, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, sh, rh, bx0)

def rgba_blit_nearest.if_41(cond: Bool, +sy: P.I64, +sh: U32, +bx0: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_39: Nat, +ry: P.I32, +rh: P.I32) -> Bool:
  match cond:
    case True{}:
      +sy = {P.I64{0, 0} : P.I64}
      rgba_blit_nearest.if_42(P.I64.is_ge(sy, P.I64.from_u32(sh)), sy, sh, bx0, bx1, rx, sw, rw, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, rh)
    case False{}:
      rgba_blit_nearest.if_53(P.I64.is_ge(sy, P.I64.from_u32(sh)), sy, sh, bx0, bx1, rx, sw, rw, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, rh)

@unsafe def rgba_blit_nearest.while_39(_fuel_39: Nat, _cond: Bool, +y: P.I64, +by1: P.I64, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32) -> Bool:
  match _fuel_39 _cond:
    case 0n _:
      rgba_blit_nearest.while_exit_40(y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)
    case 1n+_ False{}:
      rgba_blit_nearest.while_exit_40(y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)
    case 1n+_fuel_39 True{}:
      +sy = P.I64.div(P.I64.mul(P.I64.sub(y, P.I64.from_i32(ry)), P.I64.from_u32(sh)), P.I64.from_i32(rh))
      rgba_blit_nearest.if_41(P.I64.is_lt(sy, {P.I64{0, 0} : P.I64}), sy, sh, bx0, bx1, rx, sw, rw, src, y, dw, dst, tint_q16, blend, by1, _fuel_39, ry, rh)

def rgba_blit_nearest.unpack_38(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +ry: P.I32, +sh: U32, +rh: P.I32, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32) -> Bool:
  match tup:
    case P.Tup4{+bx0, +by0, +bx1, +by1}:
      +y = by0
      rgba_blit_nearest.while_39(U32.to_nat(65536), P.I64.is_lt(y, by1), y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)

def rgba_blit_nearest.if_37(cond: Bool, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +dw: U32, +dh: U32, +sh: U32, +sw: U32, +src: List<&2, U32>, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      rgba_blit_nearest.unpack_38(clamp_rect_bounds(rx, ry, rw, rh, cx0, cy0, cx1, cy1, dw, dh), ry, sh, rh, rx, sw, rw, src, dw, dst, tint_q16, blend)

def rgba_blit_nearest.if_36(cond: Bool, +dst: List<&2, U32>, +dtot: P.U64, +src: List<&2, U32>, +stot: P.U64, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +dw: U32, +dh: U32, +sh: U32, +sw: U32, +tint_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      rgba_blit_nearest.if_37((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, dst)), P.U64.mul(dtot, {P.U64{0, 4} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), P.U64.mul(stot, {P.U64{0, 4} : P.U64}))), rx, ry, rw, rh, cx0, cy0, cx1, cy1, dw, dh, sh, sw, src, dst, tint_q16, blend)

def rgba_blit_nearest.if_35(cond: Bool, +dw: U32, +dh: U32, +sw: U32, +sh: U32, +dst: List<&2, U32>, +src: List<&2, U32>, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +tint_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +dtot = P.U64.mul(P.U64.from_u32(dw), P.U64.from_u32(dh))
      +stot = P.U64.mul(P.U64.from_u32(sw), P.U64.from_u32(sh))
      rgba_blit_nearest.if_36((P.U64.is_gt(dtot, {P.U64{1073741823, 4294967295} : P.U64}) || P.U64.is_gt(stot, {P.U64{1073741823, 4294967295} : P.U64})), dst, dtot, src, stot, rx, ry, rw, rh, cx0, cy0, cx1, cy1, dw, dh, sh, sw, tint_q16, blend)

def rgba_blit_nearest(+dst: List<&2, U32>, +dw: U32, +dh: U32, +src: List<&2, U32>, +sw: U32, +sh: U32, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +tint_q16: P.I64, +blend: U32) -> Bool:
  rgba_blit_nearest.if_35((((U32.is_eq(sw, {0 : U32}) || U32.is_eq(sh, {0 : U32})) || P.I32.is_le(rw, P.I32.from_u32(0))) || P.I32.is_le(rh, P.I32.from_u32(0))), dw, dh, sw, sh, dst, src, rx, ry, rw, rh, cx0, cy0, cx1, cy1, tint_q16, blend)

def blit_coord_q16.if_66(cond: Bool, +q: P.I64, +max_q: P.I64) -> P.I64:
  match cond:
    case True{}:
      +q = max_q
      q
    case False{}:
      q

def blit_coord_q16.if_67(cond: Bool, +q: P.I64, +max_q: P.I64) -> P.I64:
  match cond:
    case True{}:
      +q = max_q
      q
    case False{}:
      q

def blit_coord_q16.if_65(cond: Bool, +q: P.I64, +max_q: P.I64) -> P.I64:
  match cond:
    case True{}:
      +q = {P.I64{0, 0} : P.I64}
      blit_coord_q16.if_66(P.I64.is_gt(q, max_q), q, max_q)
    case False{}:
      blit_coord_q16.if_67(P.I64.is_gt(q, max_q), q, max_q)

def blit_coord_q16.if_64(cond: Bool, +local2: P.I64, +src_len: P.I64, +dest_len: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +num = P.I64.mul(P.I64.mul(local2, src_len), {P.I64{0, 65536} : P.I64})
      +den = P.I64.mul({P.I64{0, 2} : P.I64}, dest_len)
      +q = P.I64.sub(P.I64.div(num, den), {P.I64{0, 32768} : P.I64})
      +max_q = P.I64.mul(P.I64.sub(src_len, {P.I64{0, 1} : P.I64}), {P.I64{0, 65536} : P.I64})
      blit_coord_q16.if_65(P.I64.is_lt(q, {P.I64{0, 0} : P.I64}), q, max_q)

def blit_coord_q16(+local2: P.I64, +src_len: P.I64, +dest_len: P.I64) -> P.I64:
  blit_coord_q16.if_64((P.I64.is_le(src_len, {P.I64{0, 0} : P.I64}) || P.I64.is_le(dest_len, {P.I64{0, 0} : P.I64})), local2, src_len, dest_len)

def bilinear_chan.if_68(cond: Bool, +fx: P.I64, +fy: P.I64, +src: List<&2, U32>, +i00: P.U64, +i10: P.U64, +i01: P.U64, +i11: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +ix = P.I64.sub({P.I64{0, 65536} : P.I64}, fx)
      +iy = P.I64.sub({P.I64{0, 65536} : P.I64}, fy)
      +v00 = P.I64.from_u32(P.List.get_u32(src, P.U64.to_u32(i00)))
      +v10 = P.I64.from_u32(P.List.get_u32(src, P.U64.to_u32(i10)))
      +v01 = P.I64.from_u32(P.List.get_u32(src, P.U64.to_u32(i01)))
      +v11 = P.I64.from_u32(P.List.get_u32(src, P.U64.to_u32(i11)))
      +sum = P.I64.add(P.I64.add(P.I64.add(P.I64.mul(P.I64.mul(v00, ix), iy), P.I64.mul(P.I64.mul(v10, fx), iy)), P.I64.mul(P.I64.mul(v01, ix), fy)), P.I64.mul(P.I64.mul(v11, fx), fy))
      P.I64.div(P.I64.add(sum, {P.I64{0, 2147483648} : P.I64}), {P.I64{1, 0} : P.I64})

def bilinear_chan(+src: List<&2, U32>, +sw: U32, +x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64, +fx: P.I64, +fy: P.I64, +ch: P.U64) -> P.I64:
  +w_us = P.U64.from_u32(sw)
  +i00 = P.U64.add(P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y0), w_us), P.I64.to_u64(x0)), {P.U64{0, 4} : P.U64}), ch)
  +i10 = P.U64.add(P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y0), w_us), P.I64.to_u64(x1)), {P.U64{0, 4} : P.U64}), ch)
  +i01 = P.U64.add(P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y1), w_us), P.I64.to_u64(x0)), {P.U64{0, 4} : P.U64}), ch)
  +i11 = P.U64.add(P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y1), w_us), P.I64.to_u64(x1)), {P.U64{0, 4} : P.U64}), ch)
  +lim = P.U64.from_u32(P.List.len_u32(U32, src))
  bilinear_chan.if_68((((P.U64.is_ge(i00, lim) || P.U64.is_ge(i10, lim)) || P.U64.is_ge(i01, lim)) || P.U64.is_ge(i11, lim)), fx, fy, src, i00, i10, i01, i11)

def bilinear_px(+src: List<&2, U32>, +sw: U32, +x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64, +fx: P.I64, +fy: P.I64) -> M_premul2.Px:
  {M_premul2.Px{P.I64.to_u32(bilinear_chan(src, sw, x0, y0, x1, y1, fx, fy, {P.U64{0, 0} : P.U64})), P.I64.to_u32(bilinear_chan(src, sw, x0, y0, x1, y1, fx, fy, {P.U64{0, 1} : P.U64})), P.I64.to_u32(bilinear_chan(src, sw, x0, y0, x1, y1, fx, fy, {P.U64{0, 2} : P.U64})), P.I64.to_u32(bilinear_chan(src, sw, x0, y0, x1, y1, fx, fy, {P.U64{0, 3} : P.U64}))} : M_premul2.Px}

def rgba_blit_bilinear.while_exit_74(+y: P.I64, +by1: P.I64, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32) -> Bool:
  {True{} : Bool}

def rgba_blit_bilinear.if_75(cond: Bool, +y0: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(y0, {P.I64{0, 1} : P.I64})
    case False{}:
      y0

@unsafe def rgba_blit_bilinear.while_exit_77(+x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +y0: P.I64, +y1: P.I64, +fy: P.I64, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_73: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  rgba_blit_bilinear.while_73(_fuel_73, P.I64.is_lt(y, by1), y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)

def rgba_blit_bilinear.if_78(cond: Bool, +x0: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(x0, {P.I64{0, 1} : P.I64})
    case False{}:
      x0

def rgba_blit_bilinear.while_76(_fuel_76: Nat, _cond: Bool, +x: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +y0: P.I64, +y1: P.I64, +fy: P.I64, +y: P.I64, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32, +by1: P.I64, +_fuel_73: Nat, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64) -> Bool:
  match _fuel_76 _cond:
    case 0n _:
      rgba_blit_bilinear.while_exit_77(x, bx1, rx, sw, rw, src, y0, y1, fy, y, dw, dst, tint_q16, blend, by1, _fuel_73, ry, sh, rh, bx0)
    case 1n+_ False{}:
      rgba_blit_bilinear.while_exit_77(x, bx1, rx, sw, rw, src, y0, y1, fy, y, dw, dst, tint_q16, blend, by1, _fuel_73, ry, sh, rh, bx0)
    case 1n+_fuel_76 True{}:
      +sxq = blit_coord_q16(P.I64.add(P.I64.mul({P.I64{0, 2} : P.I64}, P.I64.sub(x, P.I64.from_i32(rx))), {P.I64{0, 1} : P.I64}), P.I64.from_u32(sw), P.I64.from_i32(rw))
      +x0 = P.I64.div(sxq, {P.I64{0, 65536} : P.I64})
      +fx = P.I64.mod(sxq, {P.I64{0, 65536} : P.I64})
      +x1 = rgba_blit_bilinear.if_78(P.I64.is_lt(P.I64.add(x0, {P.I64{0, 1} : P.I64}), P.I64.from_u32(sw)), x0)
      +sp = bilinear_px(src, sw, x0, y0, x1, y1, fx, fy)
      +di = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(y), P.U64.from_u32(dw)), P.I64.to_u64(x)), {P.U64{0, 4} : P.U64})
      _ = blit_blend_px(dst, di, sp, tint_q16, blend)
      +x = P.I64.add(x, {P.I64{0, 1} : P.I64})
      rgba_blit_bilinear.while_76(_fuel_76, P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, src, y0, y1, fy, y, dw, dst, tint_q16, blend, by1, _fuel_73, ry, sh, rh, bx0)

@unsafe def rgba_blit_bilinear.while_73(_fuel_73: Nat, _cond: Bool, +y: P.I64, +by1: P.I64, +ry: P.I32, +sh: U32, +rh: P.I32, +bx0: P.I64, +bx1: P.I64, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32) -> Bool:
  match _fuel_73 _cond:
    case 0n _:
      rgba_blit_bilinear.while_exit_74(y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)
    case 1n+_ False{}:
      rgba_blit_bilinear.while_exit_74(y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)
    case 1n+_fuel_73 True{}:
      +syq = blit_coord_q16(P.I64.add(P.I64.mul({P.I64{0, 2} : P.I64}, P.I64.sub(y, P.I64.from_i32(ry))), {P.I64{0, 1} : P.I64}), P.I64.from_u32(sh), P.I64.from_i32(rh))
      +y0 = P.I64.div(syq, {P.I64{0, 65536} : P.I64})
      +fy = P.I64.mod(syq, {P.I64{0, 65536} : P.I64})
      +y1 = rgba_blit_bilinear.if_75(P.I64.is_lt(P.I64.add(y0, {P.I64{0, 1} : P.I64}), P.I64.from_u32(sh)), y0)
      +x = bx0
      rgba_blit_bilinear.while_76(U32.to_nat(65536), P.I64.is_lt(x, bx1), x, bx1, rx, sw, rw, src, y0, y1, fy, y, dw, dst, tint_q16, blend, by1, _fuel_73, ry, sh, rh, bx0)

def rgba_blit_bilinear.unpack_72(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +ry: P.I32, +sh: U32, +rh: P.I32, +rx: P.I32, +sw: U32, +rw: P.I32, +src: List<&2, U32>, +dw: U32, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32) -> Bool:
  match tup:
    case P.Tup4{+bx0, +by0, +bx1, +by1}:
      +y = by0
      rgba_blit_bilinear.while_73(U32.to_nat(65536), P.I64.is_lt(y, by1), y, by1, ry, sh, rh, bx0, bx1, rx, sw, rw, src, dw, dst, tint_q16, blend)

def rgba_blit_bilinear.if_71(cond: Bool, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +dw: U32, +dh: U32, +sh: U32, +sw: U32, +src: List<&2, U32>, +dst: List<&2, U32>, +tint_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      rgba_blit_bilinear.unpack_72(clamp_rect_bounds(rx, ry, rw, rh, cx0, cy0, cx1, cy1, dw, dh), ry, sh, rh, rx, sw, rw, src, dw, dst, tint_q16, blend)

def rgba_blit_bilinear.if_70(cond: Bool, +dst: List<&2, U32>, +dtot: P.U64, +src: List<&2, U32>, +stot: P.U64, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +dw: U32, +dh: U32, +sh: U32, +sw: U32, +tint_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      rgba_blit_bilinear.if_71((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, dst)), P.U64.mul(dtot, {P.U64{0, 4} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), P.U64.mul(stot, {P.U64{0, 4} : P.U64}))), rx, ry, rw, rh, cx0, cy0, cx1, cy1, dw, dh, sh, sw, src, dst, tint_q16, blend)

def rgba_blit_bilinear.if_69(cond: Bool, +dw: U32, +dh: U32, +sw: U32, +sh: U32, +dst: List<&2, U32>, +src: List<&2, U32>, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +tint_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +dtot = P.U64.mul(P.U64.from_u32(dw), P.U64.from_u32(dh))
      +stot = P.U64.mul(P.U64.from_u32(sw), P.U64.from_u32(sh))
      rgba_blit_bilinear.if_70((P.U64.is_gt(dtot, {P.U64{1073741823, 4294967295} : P.U64}) || P.U64.is_gt(stot, {P.U64{1073741823, 4294967295} : P.U64})), dst, dtot, src, stot, rx, ry, rw, rh, cx0, cy0, cx1, cy1, dw, dh, sh, sw, tint_q16, blend)

def rgba_blit_bilinear(+dst: List<&2, U32>, +dw: U32, +dh: U32, +src: List<&2, U32>, +sw: U32, +sh: U32, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +tint_q16: P.I64, +blend: U32) -> Bool:
  rgba_blit_bilinear.if_69((((U32.is_eq(sw, {0 : U32}) || U32.is_eq(sh, {0 : U32})) || P.I32.is_le(rw, P.I32.from_u32(0))) || P.I32.is_le(rh, P.I32.from_u32(0))), dw, dh, sw, sh, dst, src, rx, ry, rw, rh, cx0, cy0, cx1, cy1, tint_q16, blend)

def rgba_blit_rgba.if_79(cond: Bool, +dst: List<&2, U32>, +dw: U32, +dh: U32, +src: List<&2, U32>, +sw: U32, +sh: U32, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +tint_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      rgba_blit_bilinear(dst, dw, dh, src, sw, sh, rx, ry, rw, rh, cx0, cy0, cx1, cy1, tint_q16, blend)
    case False{}:
      rgba_blit_nearest(dst, dw, dh, src, sw, sh, rx, ry, rw, rh, cx0, cy0, cx1, cy1, tint_q16, blend)

def rgba_blit_rgba(+dst: List<&2, U32>, +dw: U32, +dh: U32, +src: List<&2, U32>, +sw: U32, +sh: U32, +rx: P.I32, +ry: P.I32, +rw: P.I32, +rh: P.I32, +cx0: P.I32, +cy0: P.I32, +cx1: P.I32, +cy1: P.I32, +tint_q16: P.I64, +blend: U32, +bilinear: Bool) -> Bool:
  rgba_blit_rgba.if_79(bilinear, dst, dw, dh, src, sw, sh, rx, ry, rw, rh, cx0, cy0, cx1, cy1, tint_q16, blend)

def push_clip.if_82(cond: Bool, +nx0: P.I64, +nx1: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I64.to_i32(nx0)
    case False{}:
      P.I64.to_i32(nx1)

def push_clip.if_83(cond: Bool, +ny0: P.I64, +ny1: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I64.to_i32(ny0)
    case False{}:
      P.I64.to_i32(ny1)

def push_clip.if_81(cond: Bool, +depth: U32, +clips: List<&2, P.I32>, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +idx: P.U64) -> U32:
  match cond:
    case True{}:
      depth
    case False{}:
      +cidx = P.U64.mul(P.U64.from_u32((depth - {1 : U32} : U32)), {P.U64{0, 4} : P.U64})
      +nx0 = M_util2.max_i64(M_util2.max_i64(P.I64.from_i32(P.List.get_i32(clips, P.U64.to_u32(cidx))), P.I64.from_i32(x0)), {P.I64{0, 0} : P.I64})
      +ny0 = M_util2.max_i64(M_util2.max_i64(P.I64.from_i32(P.List.get_i32(clips, P.U64.to_u32(P.U64.add(cidx, {P.U64{0, 1} : P.U64})))), P.I64.from_i32(y0)), {P.I64{0, 0} : P.I64})
      +nx1 = M_util2.min_i64(P.I64.from_i32(P.List.get_i32(clips, P.U64.to_u32(P.U64.add(cidx, {P.U64{0, 2} : P.U64})))), P.I64.from_i32(x1))
      +ny1 = M_util2.min_i64(P.I64.from_i32(P.List.get_i32(clips, P.U64.to_u32(P.U64.add(cidx, {P.U64{0, 3} : P.U64})))), P.I64.from_i32(y1))
      +clips = P.List.set_at(P.I32, clips, U32.to_nat(P.U64.to_u32(idx)), P.I64.to_i32(nx0))
      +clips = P.List.set_at(P.I32, clips, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.I64.to_i32(ny0))
      +clips = P.List.set_at(P.I32, clips, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), push_clip.if_82(P.I64.is_lt(nx1, nx0), nx0, nx1))
      +clips = P.List.set_at(P.I32, clips, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))), push_clip.if_83(P.I64.is_lt(ny1, ny0), ny0, ny1))
      (depth + {1 : U32} : U32)

def push_clip.if_80(cond: Bool, +depth: U32, +clips: List<&2, P.I32>, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32) -> U32:
  match cond:
    case True{}:
      depth
    case False{}:
      +idx = P.U64.mul(P.U64.from_u32(depth), {P.U64{0, 4} : P.U64})
      push_clip.if_81(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, clips))), depth, clips, x0, y0, x1, y1, idx)

def push_clip(+clips: List<&2, P.I32>, +depth: U32, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32) -> U32:
  push_clip.if_80(U32.is_eq(depth, {0 : U32}), depth, clips, x0, y0, x1, y1)

def pop_clip.if_84(cond: Bool, +depth: U32) -> U32:
  match cond:
    case True{}:
      (depth - {1 : U32} : U32)
    case False{}:
      depth

def pop_clip(+depth: U32) -> U32:
  pop_clip.if_84(U32.is_gt(depth, {1 : U32}), depth)

def current_clip.if_86(cond: Bool, +clips: List<&2, P.I32>, +idx: P.U64) -> P.Tup4<P.I32, P.I32, P.I32, P.I32>:
  match cond:
    case True{}:
      P.Tup4{P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0)}
    case False{}:
      P.Tup4{P.List.get_i32(clips, P.U64.to_u32(idx)), P.List.get_i32(clips, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_i32(clips, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_i32(clips, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))}

def current_clip.if_85(cond: Bool, +depth: U32, +clips: List<&2, P.I32>) -> P.Tup4<P.I32, P.I32, P.I32, P.I32>:
  match cond:
    case True{}:
      P.Tup4{P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0)}
    case False{}:
      +idx = P.U64.mul(P.U64.from_u32((depth - {1 : U32} : U32)), {P.U64{0, 4} : P.U64})
      current_clip.if_86(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, clips))), clips, idx)

def current_clip(+clips: List<&2, P.I32>, +depth: U32) -> P.Tup4<P.I32, P.I32, P.I32, P.I32>:
  current_clip.if_85(U32.is_eq(depth, {0 : U32}), depth, clips)

def ClipStack.new.if_87(cond: Bool, +clips: List<&2, P.I32>, +w: P.I32, +h: P.I32, +depth: U32) -> ClipStack:
  match cond:
    case True{}:
      +clips = P.List.set_at(P.I32, clips, U32.to_nat({0 : U32}), P.I32.from_u32(0))
      +clips = P.List.set_at(P.I32, clips, U32.to_nat({1 : U32}), P.I32.from_u32(0))
      +clips = P.List.set_at(P.I32, clips, U32.to_nat({2 : U32}), w)
      +clips = P.List.set_at(P.I32, clips, U32.to_nat({3 : U32}), h)
      +depth = {1 : U32}
      {ClipStack{clips, depth, w, h} : ClipStack}
    case False{}:
      {ClipStack{clips, depth, w, h} : ClipStack}

def ClipStack.new(+clips: List<&2, P.I32>, +w: P.I32, +h: P.I32) -> ClipStack:
  +depth = {0 : U32}
  ClipStack.new.if_87(P.U64.is_ge(P.U64.from_u32(P.List.len_u32(P.I32, clips)), {P.U64{0, 4} : P.U64}), clips, w, h, depth)

def ClipStack.current.if_89(cond: Bool, +self: ClipStack, +idx: P.U64) -> P.Tup4<P.I32, P.I32, P.I32, P.I32>:
  match cond:
    case True{}:
      P.Tup4{P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0)}
    case False{}:
      P.Tup4{P.List.get_i32(ClipStack.get_clips(self), P.U64.to_u32(idx)), P.List.get_i32(ClipStack.get_clips(self), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), P.List.get_i32(ClipStack.get_clips(self), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), P.List.get_i32(ClipStack.get_clips(self), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64})))}

def ClipStack.current.if_88(cond: Bool, +self: ClipStack) -> P.Tup4<P.I32, P.I32, P.I32, P.I32>:
  match cond:
    case True{}:
      P.Tup4{P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(0)}
    case False{}:
      +idx = P.U64.mul(P.U64.from_u32((ClipStack.get_depth(self) - {1 : U32} : U32)), {P.U64{0, 4} : P.U64})
      ClipStack.current.if_89(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, ClipStack.get_clips(self)))), self, idx)

def ClipStack.current(+self: ClipStack) -> P.Tup4<P.I32, P.I32, P.I32, P.I32>:
  ClipStack.current.if_88(U32.is_eq(ClipStack.get_depth(self), {0 : U32}), self)

def ClipStack.push.if_91(cond: Bool, +self: ClipStack, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32, +idx: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cidx = P.U64.mul(P.U64.from_u32((ClipStack.get_depth(self) - {1 : U32} : U32)), {P.U64{0, 4} : P.U64})
      +nx0 = M_util2.max_i64(M_util2.max_i64(P.I64.from_i32(P.List.get_i32(ClipStack.get_clips(self), P.U64.to_u32(cidx))), P.I64.from_i32(x0)), {P.I64{0, 0} : P.I64})
      +ny0 = M_util2.max_i64(M_util2.max_i64(P.I64.from_i32(P.List.get_i32(ClipStack.get_clips(self), P.U64.to_u32(P.U64.add(cidx, {P.U64{0, 1} : P.U64})))), P.I64.from_i32(y0)), {P.I64{0, 0} : P.I64})
      +nx1 = M_util2.min_i64(P.I64.from_i32(P.List.get_i32(ClipStack.get_clips(self), P.U64.to_u32(P.U64.add(cidx, {P.U64{0, 2} : P.U64})))), P.I64.from_i32(x1))
      +ny1 = M_util2.min_i64(P.I64.from_i32(P.List.get_i32(ClipStack.get_clips(self), P.U64.to_u32(P.U64.add(cidx, {P.U64{0, 3} : P.U64})))), P.I64.from_i32(y1))
      {True{} : Bool}

def ClipStack.push.if_90(cond: Bool, +self: ClipStack, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +idx = P.U64.mul(P.U64.from_u32(ClipStack.get_depth(self)), {P.U64{0, 4} : P.U64})
      ClipStack.push.if_91(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, ClipStack.get_clips(self)))), self, x0, y0, x1, y1, idx)

def ClipStack.push(+self: ClipStack, +x0: P.I32, +y0: P.I32, +x1: P.I32, +y1: P.I32) -> Bool:
  ClipStack.push.if_90(U32.is_eq(ClipStack.get_depth(self), {0 : U32}), self, x0, y0, x1, y1)

def ClipStack.pop.if_92(cond: Bool, +self: ClipStack) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      {False{} : Bool}

def ClipStack.pop(+self: ClipStack) -> Bool:
  ClipStack.pop.if_92(U32.is_gt(ClipStack.get_depth(self), {1 : U32}), self)
