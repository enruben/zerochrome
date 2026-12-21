import Base
import ../../rt/prim.bend as P
import ./math2.bend as M_math2
import ./measure2.bend as M_measure2
import ./types2.bend as M_types2

type Crossing2 is Data:
  Crossing2{x: P.I64, dir: P.I32}

def Crossing2.get_x(s: Crossing2) -> P.I64:
  match s:
    case Crossing2{x, _}:
      x

def Crossing2.get_dir(s: Crossing2) -> P.I32:
  match s:
    case Crossing2{_, dir}:
      dir

type FillResult is Data:
  FillResult{touched: P.U64, ok: Bool}

def FillResult.get_touched(s: FillResult) -> P.U64:
  match s:
    case FillResult{touched, _}:
      touched

def FillResult.get_ok(s: FillResult) -> Bool:
  match s:
    case FillResult{_, ok}:
      ok

type Rgb8 is Data:
  Rgb8{r: U32, g: U32, b: U32, a: U32}

def Rgb8.get_r(s: Rgb8) -> U32:
  match s:
    case Rgb8{r, _, _, _}:
      r

def Rgb8.get_g(s: Rgb8) -> U32:
  match s:
    case Rgb8{_, g, _, _}:
      g

def Rgb8.get_b(s: Rgb8) -> U32:
  match s:
    case Rgb8{_, _, b, _}:
      b

def Rgb8.get_a(s: Rgb8) -> U32:
  match s:
    case Rgb8{_, _, _, a}:
      a

type StrokeStyle is Data:
  StrokeStyle{width_q16: P.I64, r: U32, g: U32, b: U32, a: U32, cap: U32, join: U32, dash_offset_q16: P.I64}

def StrokeStyle.get_width_q16(s: StrokeStyle) -> P.I64:
  match s:
    case StrokeStyle{width_q16, _, _, _, _, _, _, _}:
      width_q16

def StrokeStyle.get_r(s: StrokeStyle) -> U32:
  match s:
    case StrokeStyle{_, r, _, _, _, _, _, _}:
      r

def StrokeStyle.get_g(s: StrokeStyle) -> U32:
  match s:
    case StrokeStyle{_, _, g, _, _, _, _, _}:
      g

def StrokeStyle.get_b(s: StrokeStyle) -> U32:
  match s:
    case StrokeStyle{_, _, _, b, _, _, _, _}:
      b

def StrokeStyle.get_a(s: StrokeStyle) -> U32:
  match s:
    case StrokeStyle{_, _, _, _, a, _, _, _}:
      a

def StrokeStyle.get_cap(s: StrokeStyle) -> U32:
  match s:
    case StrokeStyle{_, _, _, _, _, cap, _, _}:
      cap

def StrokeStyle.get_join(s: StrokeStyle) -> U32:
  match s:
    case StrokeStyle{_, _, _, _, _, _, join, _}:
      join

def StrokeStyle.get_dash_offset_q16(s: StrokeStyle) -> P.I64:
  match s:
    case StrokeStyle{_, _, _, _, _, _, _, dash_offset_q16}:
      dash_offset_q16

type StrokeGeom is Data:
  StrokeGeom{hw: P.I64, cap: U32, join: U32, w: P.U64, h: P.U64}

def StrokeGeom.get_hw(s: StrokeGeom) -> P.I64:
  match s:
    case StrokeGeom{hw, _, _, _, _}:
      hw

def StrokeGeom.get_cap(s: StrokeGeom) -> U32:
  match s:
    case StrokeGeom{_, cap, _, _, _}:
      cap

def StrokeGeom.get_join(s: StrokeGeom) -> U32:
  match s:
    case StrokeGeom{_, _, join, _, _}:
      join

def StrokeGeom.get_w(s: StrokeGeom) -> P.U64:
  match s:
    case StrokeGeom{_, _, _, w, _}:
      w

def StrokeGeom.get_h(s: StrokeGeom) -> P.U64:
  match s:
    case StrokeGeom{_, _, _, _, h}:
      h

type Play is Data:
  Play{x0: P.I64, y0: P.I64, x1: P.I64, y1: P.I64, len: P.I64, ux: P.I64, uy: P.I64}

def Play.get_x0(s: Play) -> P.I64:
  match s:
    case Play{x0, _, _, _, _, _, _}:
      x0

def Play.get_y0(s: Play) -> P.I64:
  match s:
    case Play{_, y0, _, _, _, _, _}:
      y0

def Play.get_x1(s: Play) -> P.I64:
  match s:
    case Play{_, _, x1, _, _, _, _}:
      x1

def Play.get_y1(s: Play) -> P.I64:
  match s:
    case Play{_, _, _, y1, _, _, _}:
      y1

def Play.get_len(s: Play) -> P.I64:
  match s:
    case Play{_, _, _, _, len, _, _}:
      len

def Play.get_ux(s: Play) -> P.I64:
  match s:
    case Play{_, _, _, _, _, ux, _}:
      ux

def Play.get_uy(s: Play) -> P.I64:
  match s:
    case Play{_, _, _, _, _, _, uy}:
      uy

type StrokeStep is Data:
  StrokeStep{ok: Bool, ended_on: Bool}

def StrokeStep.get_ok(s: StrokeStep) -> Bool:
  match s:
    case StrokeStep{ok, _}:
      ok

def StrokeStep.get_ended_on(s: StrokeStep) -> Bool:
  match s:
    case StrokeStep{_, ended_on}:
      ended_on

type DashState is Data:
  DashState{idx: P.U64, rem: P.I64, active: Bool}

def DashState.get_idx(s: DashState) -> P.U64:
  match s:
    case DashState{idx, _, _}:
      idx

def DashState.get_rem(s: DashState) -> P.I64:
  match s:
    case DashState{_, rem, _}:
      rem

def DashState.get_active(s: DashState) -> Bool:
  match s:
    case DashState{_, _, active}:
      active

def RULE_NONZERO() -> U32:
  {0 : U32}

def RULE_EVENODD() -> U32:
  {1 : U32}

def CAP_BUTT() -> U32:
  {0 : U32}

def CAP_ROUND() -> U32:
  {1 : U32}

def CAP_SQUARE() -> U32:
  {2 : U32}

def JOIN_MITER() -> U32:
  {0 : U32}

def JOIN_ROUND() -> U32:
  {1 : U32}

def JOIN_BEVEL() -> U32:
  {2 : U32}

def FILL_SS() -> P.U64:
  {P.U64{0, 16} : P.U64}

def POLY_SS() -> P.U64:
  {P.U64{0, 8} : P.U64}

def blend_channel.if_1(cond: Bool, +v: P.U64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.U64.to_u32(v)

def blend_channel(+dst: U32, +src: U32, +alpha: U32) -> U32:
  +d = P.U64.from_u32(dst)
  +s = P.U64.from_u32(src)
  +a = P.U64.from_u32(alpha)
  +v = P.U64.div(P.U64.add(P.U64.add(P.U64.mul(d, P.U64.sub({P.U64{0, 255} : P.U64}, a)), P.U64.mul(s, a)), {P.U64{0, 127} : P.U64}), {P.U64{0, 255} : P.U64})
  blend_channel.if_1(P.U64.is_gt(v, {P.U64{0, 255} : P.U64}), v)

def composite_alpha.if_3(cond: Bool, +cov_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_math2.SCALE_Q16()
    case False{}:
      cov_q16

def composite_alpha.if_4(cond: Bool, +al: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(al)

def composite_alpha.if_2(cond: Bool, +cov_q16: P.I64, +a: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +c = composite_alpha.if_3(P.I64.is_gt(cov_q16, M_math2.SCALE_Q16()), cov_q16)
      +al = P.I64.div(P.I64.add(P.I64.mul(c, P.I64.from_u32(a)), {P.I64{0, 32768} : P.I64}), M_math2.SCALE_Q16())
      composite_alpha.if_4(P.I64.is_gt(al, {P.I64{0, 255} : P.I64}), al)

def composite_alpha(+cov_q16: P.I64, +a: U32) -> U32:
  composite_alpha.if_2((P.I64.is_le(cov_q16, {P.I64{0, 0} : P.I64}) || U32.is_eq(a, {0 : U32})), cov_q16, a)

def sort_crossings.while_exit_7(+i: P.U64, +n: P.U64, +cross: List<&2, Crossing2>) -> Unit:
  Unit{}

@unsafe def sort_crossings.while_exit_9(+j: P.U64, +cross: List<&2, Crossing2>, +key: Crossing2, +i: P.U64, +n: P.U64, +_fuel_6: Nat) -> Unit:
  +cross = P.List.set_at(Crossing2, cross, U32.to_nat(P.U64.to_u32(j)), key)
  +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
  sort_crossings.while_6(_fuel_6, P.U64.is_lt(i, n), i, n, cross)

def sort_crossings.while_8(_fuel_8: Nat, _cond: Bool, +j: P.U64, +cross: List<&2, Crossing2>, +key: Crossing2, +i: P.U64, +n: P.U64, +_fuel_6: Nat) -> Unit:
  match _fuel_8 _cond:
    case 0n _:
      sort_crossings.while_exit_9(j, cross, key, i, n, _fuel_6)
    case 1n+_ False{}:
      sort_crossings.while_exit_9(j, cross, key, i, n, _fuel_6)
    case 1n+_fuel_8 True{}:
      +cross = P.List.set_at(Crossing2, cross, U32.to_nat(P.U64.to_u32(j)), P.List.get_or(Crossing2, cross, U32.to_nat(P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), {Crossing2{{P.I64{0, 0} : P.I64}, {P.I32{0} : P.I32}} : Crossing2}))
      +j = P.U64.sub(j, {P.U64{0, 1} : P.U64})
      sort_crossings.while_8(_fuel_8, (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && P.I64.is_gt(Crossing2.get_x(P.List.get_or(Crossing2, cross, U32.to_nat(P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), {Crossing2{{P.I64{0, 0} : P.I64}, {P.I32{0} : P.I32}} : Crossing2})), Crossing2.get_x(key))), j, cross, key, i, n, _fuel_6)

@unsafe def sort_crossings.while_6(_fuel_6: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +cross: List<&2, Crossing2>) -> Unit:
  match _fuel_6 _cond:
    case 0n _:
      sort_crossings.while_exit_7(i, n, cross)
    case 1n+_ False{}:
      sort_crossings.while_exit_7(i, n, cross)
    case 1n+_fuel_6 True{}:
      +key = P.List.get_or(Crossing2, cross, U32.to_nat(P.U64.to_u32(i)), {Crossing2{{P.I64{0, 0} : P.I64}, {P.I32{0} : P.I32}} : Crossing2})
      +j = i
      sort_crossings.while_8(U32.to_nat(65536), (P.U64.is_gt(j, {P.U64{0, 0} : P.U64}) && P.I64.is_gt(Crossing2.get_x(P.List.get_or(Crossing2, cross, U32.to_nat(P.U64.to_u32(P.U64.sub(j, {P.U64{0, 1} : P.U64}))), {Crossing2{{P.I64{0, 0} : P.I64}, {P.I32{0} : P.I32}} : Crossing2})), Crossing2.get_x(key))), j, cross, key, i, n, _fuel_6)

def sort_crossings.if_5(cond: Bool, +n: P.U64, +cross: List<&2, Crossing2>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +i = {P.U64{0, 1} : P.U64}
      sort_crossings.while_6(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, cross)

def sort_crossings(+cross: List<&2, Crossing2>, +n: P.U64) -> Unit:
  sort_crossings.if_5((P.U64.is_gt(n, P.U64.from_u32(P.List.len_u32(Crossing2, cross))) || P.U64.is_lt(n, {P.U64{0, 2} : P.U64})), n, cross)

def inside_wind.if_10(cond: Bool, +w: P.I64) -> Bool:
  match cond:
    case True{}:
      P.I64.is_ne(w, {P.I64{0, 0} : P.I64})
    case False{}:
      +a = M_math2.abs_i64(w)
      P.I64.is_eq(P.I64.mod(a, {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64})

def inside_wind(+w: P.I64, +rule: U32) -> Bool:
  inside_wind.if_10(U32.is_eq(rule, RULE_NONZERO()), w)

def add_span.while_exit_16(+p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  Unit{}

def add_span.if_17(cond: Bool, +xa: P.I64, +left: P.I64) -> P.I64:
  match cond:
    case True{}:
      xa
    case False{}:
      left

def add_span.if_18(cond: Bool, +xb: P.I64, +right: P.I64) -> P.I64:
  match cond:
    case True{}:
      xb
    case False{}:
      right

@unsafe def add_span.if_19(cond: Bool, +row_cov: List<&2, P.I64>, +p: P.I64, +hi: P.I64, +lo: P.I64, +last: P.I64, +_fuel_15: Nat, +xa: P.I64, +xb: P.I64) -> Unit:
  match cond:
    case True{}:
      +row_cov = P.List.set_at(P.I64, row_cov, U32.to_nat(P.U64.to_u32(P.I64.to_u64(p))), P.I64.add(P.List.get_i64(row_cov, P.U64.to_u32(P.I64.to_u64(p))), P.I64.sub(hi, lo)))
      +p = P.I64.add(p, {P.I64{0, 1} : P.I64})
      add_span.while_15(_fuel_15, P.I64.is_le(p, last), p, last, xa, xb, row_cov)
    case False{}:
      +p = P.I64.add(p, {P.I64{0, 1} : P.I64})
      add_span.while_15(_fuel_15, P.I64.is_le(p, last), p, last, xa, xb, row_cov)

@unsafe def add_span.while_15(_fuel_15: Nat, _cond: Bool, +p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match _fuel_15 _cond:
    case 0n _:
      add_span.while_exit_16(p, last, xa, xb, row_cov)
    case 1n+_ False{}:
      add_span.while_exit_16(p, last, xa, xb, row_cov)
    case 1n+_fuel_15 True{}:
      +left = P.I64.mul(p, M_math2.SCALE_Q16())
      +right = P.I64.add(left, M_math2.SCALE_Q16())
      +lo = add_span.if_17(P.I64.is_gt(xa, left), xa, left)
      +hi = add_span.if_18(P.I64.is_lt(xb, right), xb, right)
      add_span.if_19(P.I64.is_gt(hi, lo), row_cov, p, hi, lo, last, _fuel_15, xa, xb)

def add_span.if_14(cond: Bool, +p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      add_span.while_15(U32.to_nat(65536), P.I64.is_le(p, last), p, last, xa, xb, row_cov)

def add_span.while_exit_22(+p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  Unit{}

def add_span.if_23(cond: Bool, +xa: P.I64, +left: P.I64) -> P.I64:
  match cond:
    case True{}:
      xa
    case False{}:
      left

def add_span.if_24(cond: Bool, +xb: P.I64, +right: P.I64) -> P.I64:
  match cond:
    case True{}:
      xb
    case False{}:
      right

@unsafe def add_span.if_25(cond: Bool, +row_cov: List<&2, P.I64>, +p: P.I64, +hi: P.I64, +lo: P.I64, +last: P.I64, +_fuel_21: Nat, +xa: P.I64, +xb: P.I64) -> Unit:
  match cond:
    case True{}:
      +row_cov = P.List.set_at(P.I64, row_cov, U32.to_nat(P.U64.to_u32(P.I64.to_u64(p))), P.I64.add(P.List.get_i64(row_cov, P.U64.to_u32(P.I64.to_u64(p))), P.I64.sub(hi, lo)))
      +p = P.I64.add(p, {P.I64{0, 1} : P.I64})
      add_span.while_21(_fuel_21, P.I64.is_le(p, last), p, last, xa, xb, row_cov)
    case False{}:
      +p = P.I64.add(p, {P.I64{0, 1} : P.I64})
      add_span.while_21(_fuel_21, P.I64.is_le(p, last), p, last, xa, xb, row_cov)

@unsafe def add_span.while_21(_fuel_21: Nat, _cond: Bool, +p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match _fuel_21 _cond:
    case 0n _:
      add_span.while_exit_22(p, last, xa, xb, row_cov)
    case 1n+_ False{}:
      add_span.while_exit_22(p, last, xa, xb, row_cov)
    case 1n+_fuel_21 True{}:
      +left = P.I64.mul(p, M_math2.SCALE_Q16())
      +right = P.I64.add(left, M_math2.SCALE_Q16())
      +lo = add_span.if_23(P.I64.is_gt(xa, left), xa, left)
      +hi = add_span.if_24(P.I64.is_lt(xb, right), xb, right)
      add_span.if_25(P.I64.is_gt(hi, lo), row_cov, p, hi, lo, last, _fuel_21, xa, xb)

def add_span.if_20(cond: Bool, +p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      add_span.while_21(U32.to_nat(65536), P.I64.is_le(p, last), p, last, xa, xb, row_cov)

def add_span.if_13(cond: Bool, +last: P.I64, +wi: P.I64, +p: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      +last = P.I64.sub(wi, {P.I64{0, 1} : P.I64})
      add_span.if_14(P.I64.is_lt(last, p), p, last, xa, xb, row_cov)
    case False{}:
      add_span.if_20(P.I64.is_lt(last, p), p, last, xa, xb, row_cov)

def add_span.while_exit_29(+p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  Unit{}

def add_span.if_30(cond: Bool, +xa: P.I64, +left: P.I64) -> P.I64:
  match cond:
    case True{}:
      xa
    case False{}:
      left

def add_span.if_31(cond: Bool, +xb: P.I64, +right: P.I64) -> P.I64:
  match cond:
    case True{}:
      xb
    case False{}:
      right

@unsafe def add_span.if_32(cond: Bool, +row_cov: List<&2, P.I64>, +p: P.I64, +hi: P.I64, +lo: P.I64, +last: P.I64, +_fuel_28: Nat, +xa: P.I64, +xb: P.I64) -> Unit:
  match cond:
    case True{}:
      +row_cov = P.List.set_at(P.I64, row_cov, U32.to_nat(P.U64.to_u32(P.I64.to_u64(p))), P.I64.add(P.List.get_i64(row_cov, P.U64.to_u32(P.I64.to_u64(p))), P.I64.sub(hi, lo)))
      +p = P.I64.add(p, {P.I64{0, 1} : P.I64})
      add_span.while_28(_fuel_28, P.I64.is_le(p, last), p, last, xa, xb, row_cov)
    case False{}:
      +p = P.I64.add(p, {P.I64{0, 1} : P.I64})
      add_span.while_28(_fuel_28, P.I64.is_le(p, last), p, last, xa, xb, row_cov)

@unsafe def add_span.while_28(_fuel_28: Nat, _cond: Bool, +p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match _fuel_28 _cond:
    case 0n _:
      add_span.while_exit_29(p, last, xa, xb, row_cov)
    case 1n+_ False{}:
      add_span.while_exit_29(p, last, xa, xb, row_cov)
    case 1n+_fuel_28 True{}:
      +left = P.I64.mul(p, M_math2.SCALE_Q16())
      +right = P.I64.add(left, M_math2.SCALE_Q16())
      +lo = add_span.if_30(P.I64.is_gt(xa, left), xa, left)
      +hi = add_span.if_31(P.I64.is_lt(xb, right), xb, right)
      add_span.if_32(P.I64.is_gt(hi, lo), row_cov, p, hi, lo, last, _fuel_28, xa, xb)

def add_span.if_27(cond: Bool, +p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      add_span.while_28(U32.to_nat(65536), P.I64.is_le(p, last), p, last, xa, xb, row_cov)

def add_span.while_exit_35(+p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  Unit{}

def add_span.if_36(cond: Bool, +xa: P.I64, +left: P.I64) -> P.I64:
  match cond:
    case True{}:
      xa
    case False{}:
      left

def add_span.if_37(cond: Bool, +xb: P.I64, +right: P.I64) -> P.I64:
  match cond:
    case True{}:
      xb
    case False{}:
      right

@unsafe def add_span.if_38(cond: Bool, +row_cov: List<&2, P.I64>, +p: P.I64, +hi: P.I64, +lo: P.I64, +last: P.I64, +_fuel_34: Nat, +xa: P.I64, +xb: P.I64) -> Unit:
  match cond:
    case True{}:
      +row_cov = P.List.set_at(P.I64, row_cov, U32.to_nat(P.U64.to_u32(P.I64.to_u64(p))), P.I64.add(P.List.get_i64(row_cov, P.U64.to_u32(P.I64.to_u64(p))), P.I64.sub(hi, lo)))
      +p = P.I64.add(p, {P.I64{0, 1} : P.I64})
      add_span.while_34(_fuel_34, P.I64.is_le(p, last), p, last, xa, xb, row_cov)
    case False{}:
      +p = P.I64.add(p, {P.I64{0, 1} : P.I64})
      add_span.while_34(_fuel_34, P.I64.is_le(p, last), p, last, xa, xb, row_cov)

@unsafe def add_span.while_34(_fuel_34: Nat, _cond: Bool, +p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match _fuel_34 _cond:
    case 0n _:
      add_span.while_exit_35(p, last, xa, xb, row_cov)
    case 1n+_ False{}:
      add_span.while_exit_35(p, last, xa, xb, row_cov)
    case 1n+_fuel_34 True{}:
      +left = P.I64.mul(p, M_math2.SCALE_Q16())
      +right = P.I64.add(left, M_math2.SCALE_Q16())
      +lo = add_span.if_36(P.I64.is_gt(xa, left), xa, left)
      +hi = add_span.if_37(P.I64.is_lt(xb, right), xb, right)
      add_span.if_38(P.I64.is_gt(hi, lo), row_cov, p, hi, lo, last, _fuel_34, xa, xb)

def add_span.if_33(cond: Bool, +p: P.I64, +last: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      add_span.while_34(U32.to_nat(65536), P.I64.is_le(p, last), p, last, xa, xb, row_cov)

def add_span.if_26(cond: Bool, +last: P.I64, +wi: P.I64, +p: P.I64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      +last = P.I64.sub(wi, {P.I64{0, 1} : P.I64})
      add_span.if_27(P.I64.is_lt(last, p), p, last, xa, xb, row_cov)
    case False{}:
      add_span.if_33(P.I64.is_lt(last, p), p, last, xa, xb, row_cov)

def add_span.if_12(cond: Bool, +p: P.I64, +xb: P.I64, +wi: P.I64, +xa: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      +p = {P.I64{0, 0} : P.I64}
      +last = M_math2.floor_div_q16(xb)
      add_span.if_13(P.I64.is_ge(last, wi), last, wi, p, xa, xb, row_cov)
    case False{}:
      +last = M_math2.floor_div_q16(xb)
      add_span.if_26(P.I64.is_ge(last, wi), last, wi, p, xa, xb, row_cov)

def add_span.if_11(cond: Bool, +w: P.U64, +xa: P.I64, +xb: P.I64, +row_cov: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +wi = P.I64.from_u64(w)
      +p = M_math2.floor_div_q16(xa)
      add_span.if_12(P.I64.is_lt(p, {P.I64{0, 0} : P.I64}), p, xb, wi, xa, row_cov)

def add_span(+row_cov: List<&2, P.I64>, +w: P.U64, +xa: P.I64, +xb: P.I64) -> Unit:
  add_span.if_11((P.U64.is_eq(w, {P.U64{0, 0} : P.U64}) || P.I64.is_le(xb, xa)), w, xa, xb, row_cov)

def scan_row_spans.while_exit_41(+k: P.U64, +n: P.U64, +wacc: P.I64, +cross: List<&2, Crossing2>, +rule: U32, +row_cov: List<&2, P.I64>, +w: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def scan_row_spans.if_43(cond: Bool, +row_cov: List<&2, P.I64>, +w: P.U64, +cross: List<&2, Crossing2>, +k: P.U64, +n: P.U64, +_fuel_40: Nat, +wacc: P.I64, +rule: U32) -> Bool:
  match cond:
    case True{}:
      _ = add_span(row_cov, w, Crossing2.get_x(P.List.get_or(Crossing2, cross, U32.to_nat(P.U64.to_u32(k)), {Crossing2{{P.I64{0, 0} : P.I64}, {P.I32{0} : P.I32}} : Crossing2})), Crossing2.get_x(P.List.get_or(Crossing2, cross, U32.to_nat(P.U64.to_u32(P.U64.add(k, {P.U64{0, 1} : P.U64}))), {Crossing2{{P.I64{0, 0} : P.I64}, {P.I32{0} : P.I32}} : Crossing2})))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      scan_row_spans.while_40(_fuel_40, P.U64.is_lt(k, n), k, n, wacc, cross, rule, row_cov, w)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      scan_row_spans.while_40(_fuel_40, P.U64.is_lt(k, n), k, n, wacc, cross, rule, row_cov, w)

@unsafe def scan_row_spans.if_42(cond: Bool, +wacc: P.I64, +rule: U32, +row_cov: List<&2, P.I64>, +w: P.U64, +cross: List<&2, Crossing2>, +k: P.U64, +n: P.U64, +_fuel_40: Nat) -> Bool:
  match cond:
    case True{}:
      scan_row_spans.if_43(inside_wind(wacc, rule), row_cov, w, cross, k, n, _fuel_40, wacc, rule)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      scan_row_spans.while_40(_fuel_40, P.U64.is_lt(k, n), k, n, wacc, cross, rule, row_cov, w)

@unsafe def scan_row_spans.while_40(_fuel_40: Nat, _cond: Bool, +k: P.U64, +n: P.U64, +wacc: P.I64, +cross: List<&2, Crossing2>, +rule: U32, +row_cov: List<&2, P.I64>, +w: P.U64) -> Bool:
  match _fuel_40 _cond:
    case 0n _:
      scan_row_spans.while_exit_41(k, n, wacc, cross, rule, row_cov, w)
    case 1n+_ False{}:
      scan_row_spans.while_exit_41(k, n, wacc, cross, rule, row_cov, w)
    case 1n+_fuel_40 True{}:
      +wacc = P.I64.add(wacc, P.I64.from_i32(Crossing2.get_dir(P.List.get_or(Crossing2, cross, U32.to_nat(P.U64.to_u32(k)), {Crossing2{{P.I64{0, 0} : P.I64}, {P.I32{0} : P.I32}} : Crossing2}))))
      scan_row_spans.if_42(P.U64.is_lt(P.U64.add(k, {P.U64{0, 1} : P.U64}), n), wacc, rule, row_cov, w, cross, k, n, _fuel_40)

def scan_row_spans.if_39(cond: Bool, +cross: List<&2, Crossing2>, +n: P.U64, +rule: U32, +row_cov: List<&2, P.I64>, +w: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = sort_crossings(cross, n)
      +wacc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      scan_row_spans.while_40(U32.to_nat(65536), P.U64.is_lt(k, n), k, n, wacc, cross, rule, row_cov, w)

def scan_row_spans(+cross: List<&2, Crossing2>, +n: P.U64, +w: P.U64, +rule: U32, +row_cov: List<&2, P.I64>) -> Bool:
  scan_row_spans.if_39(P.U64.is_gt(n, P.U64.from_u32(P.List.len_u32(Crossing2, cross))), cross, n, rule, row_cov, w)

def edge_cross_xy.if_44(cond: Bool, +sy: P.I64, +y0: P.I64, +y1: P.I64, +x0: P.I64, +x1: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {False{} : Bool}}
    case False{}:
      +ratio = M_math2.qdiv(P.I64.sub(sy, y0), P.I64.sub(y1, y0))
      +x = P.I64.add(x0, M_math2.qmul(P.I64.sub(x1, x0), ratio))
      P.Tup2{x, {True{} : Bool}}

def edge_cross_xy(+x0: P.I64, +y0: P.I64, +x1: P.I64, +y1: P.I64, +sy: P.I64) -> P.Tup2<P.I64, Bool>:
  +hit = ((P.I64.is_le(y0, sy) && P.I64.is_lt(sy, y1)) || (P.I64.is_le(y1, sy) && P.I64.is_lt(sy, y0)))
  edge_cross_xy.if_44((Bool.not(hit) || P.I64.is_eq(y0, y1)), sy, y0, y1, x0, x1)

def collect_crossings.while_exit_46(+k: P.U64, +count: P.U64, +segs: List<&2, M_measure2.Seg2>, +sy: P.I64, +n: P.U64, +cross: List<&2, Crossing2>) -> P.Tup2<P.U64, Bool>:
  P.Tup2{n, {True{} : Bool}}

def collect_crossings.if_50(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

@unsafe def collect_crossings.if_49(cond: Bool, +n: P.U64, +s: M_measure2.Seg2, +cross: List<&2, Crossing2>, +x: P.I64, +k: P.U64, +count: P.U64, +_fuel_45: Nat, +segs: List<&2, M_measure2.Seg2>, +sy: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{n, {False{} : Bool}}
    case False{}:
      +dir = collect_crossings.if_50(P.I64.is_gt(M_measure2.Seg2.get_y1(s), M_measure2.Seg2.get_y0(s)))
      +cross = P.List.set_at(Crossing2, cross, U32.to_nat(P.U64.to_u32(n)), {Crossing2{x, dir} : Crossing2})
      +n = P.U64.add(n, {P.U64{0, 1} : P.U64})
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      collect_crossings.while_45(_fuel_45, P.U64.is_lt(k, count), k, count, segs, sy, n, cross)

@unsafe def collect_crossings.if_48(cond: Bool, +n: P.U64, +cross: List<&2, Crossing2>, +s: M_measure2.Seg2, +x: P.I64, +k: P.U64, +count: P.U64, +_fuel_45: Nat, +segs: List<&2, M_measure2.Seg2>, +sy: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      collect_crossings.if_49(P.U64.is_ge(n, P.U64.from_u32(P.List.len_u32(Crossing2, cross))), n, s, cross, x, k, count, _fuel_45, segs, sy)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      collect_crossings.while_45(_fuel_45, P.U64.is_lt(k, count), k, count, segs, sy, n, cross)

def collect_crossings.unpack_47(tup: P.Tup2<P.I64, Bool>, +n: P.U64, +cross: List<&2, Crossing2>, +s: M_measure2.Seg2, +k: P.U64, +count: P.U64, +_fuel_45: Nat, +segs: List<&2, M_measure2.Seg2>, +sy: P.I64) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+x, +hit}:
      collect_crossings.if_48(hit, n, cross, s, x, k, count, _fuel_45, segs, sy)

@unsafe def collect_crossings.while_45(_fuel_45: Nat, _cond: Bool, +k: P.U64, +count: P.U64, +segs: List<&2, M_measure2.Seg2>, +sy: P.I64, +n: P.U64, +cross: List<&2, Crossing2>) -> P.Tup2<P.U64, Bool>:
  match _fuel_45 _cond:
    case 0n _:
      collect_crossings.while_exit_46(k, count, segs, sy, n, cross)
    case 1n+_ False{}:
      collect_crossings.while_exit_46(k, count, segs, sy, n, cross)
    case 1n+_fuel_45 True{}:
      +s = P.List.get_or(M_measure2.Seg2, segs, U32.to_nat(P.U64.to_u32(k)), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2})
      collect_crossings.unpack_47(edge_cross_xy(M_measure2.Seg2.get_x0(s), M_measure2.Seg2.get_y0(s), M_measure2.Seg2.get_x1(s), M_measure2.Seg2.get_y1(s), sy), n, cross, s, k, count, _fuel_45, segs, sy)

def collect_crossings(+segs: List<&2, M_measure2.Seg2>, +count: P.U64, +sy: P.I64, +cross: List<&2, Crossing2>) -> P.Tup2<P.U64, Bool>:
  +n = {P.U64{0, 0} : P.U64}
  +k = {P.U64{0, 0} : P.U64}
  collect_crossings.while_45(U32.to_nat(65536), P.U64.is_lt(k, count), k, count, segs, sy, n, cross)

def collect_poly_crossings.while_exit_52(+i: P.U64, +pn: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +sy: P.I64, +n: P.U64, +cross: List<&2, Crossing2>) -> P.Tup2<P.U64, Bool>:
  P.Tup2{n, {True{} : Bool}}

def collect_poly_crossings.if_53(cond: Bool, +i: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.add(i, {P.U64{0, 1} : P.U64})

def collect_poly_crossings.if_57(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

@unsafe def collect_poly_crossings.if_56(cond: Bool, +n: P.U64, +ys: List<&2, P.I64>, +j: P.U64, +i: P.U64, +cross: List<&2, Crossing2>, +x: P.I64, +pn: P.U64, +_fuel_51: Nat, +xs: List<&2, P.I64>, +sy: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{n, {False{} : Bool}}
    case False{}:
      +dir = collect_poly_crossings.if_57(P.I64.is_gt(P.List.get_i64(ys, P.U64.to_u32(j)), P.List.get_i64(ys, P.U64.to_u32(i))))
      +cross = P.List.set_at(Crossing2, cross, U32.to_nat(P.U64.to_u32(n)), {Crossing2{x, dir} : Crossing2})
      +n = P.U64.add(n, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      collect_poly_crossings.while_51(_fuel_51, P.U64.is_lt(i, pn), i, pn, xs, ys, sy, n, cross)

@unsafe def collect_poly_crossings.if_55(cond: Bool, +n: P.U64, +cross: List<&2, Crossing2>, +ys: List<&2, P.I64>, +j: P.U64, +i: P.U64, +x: P.I64, +pn: P.U64, +_fuel_51: Nat, +xs: List<&2, P.I64>, +sy: P.I64) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      collect_poly_crossings.if_56(P.U64.is_ge(n, P.U64.from_u32(P.List.len_u32(Crossing2, cross))), n, ys, j, i, cross, x, pn, _fuel_51, xs, sy)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      collect_poly_crossings.while_51(_fuel_51, P.U64.is_lt(i, pn), i, pn, xs, ys, sy, n, cross)

def collect_poly_crossings.unpack_54(tup: P.Tup2<P.I64, Bool>, +n: P.U64, +cross: List<&2, Crossing2>, +ys: List<&2, P.I64>, +j: P.U64, +i: P.U64, +pn: P.U64, +_fuel_51: Nat, +xs: List<&2, P.I64>, +sy: P.I64) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+x, +hit}:
      collect_poly_crossings.if_55(hit, n, cross, ys, j, i, x, pn, _fuel_51, xs, sy)

@unsafe def collect_poly_crossings.while_51(_fuel_51: Nat, _cond: Bool, +i: P.U64, +pn: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +sy: P.I64, +n: P.U64, +cross: List<&2, Crossing2>) -> P.Tup2<P.U64, Bool>:
  match _fuel_51 _cond:
    case 0n _:
      collect_poly_crossings.while_exit_52(i, pn, xs, ys, sy, n, cross)
    case 1n+_ False{}:
      collect_poly_crossings.while_exit_52(i, pn, xs, ys, sy, n, cross)
    case 1n+_fuel_51 True{}:
      +j = collect_poly_crossings.if_53(P.U64.is_ge(P.U64.add(i, {P.U64{0, 1} : P.U64}), pn), i)
      collect_poly_crossings.unpack_54(edge_cross_xy(P.List.get_i64(xs, P.U64.to_u32(i)), P.List.get_i64(ys, P.U64.to_u32(i)), P.List.get_i64(xs, P.U64.to_u32(j)), P.List.get_i64(ys, P.U64.to_u32(j)), sy), n, cross, ys, j, i, pn, _fuel_51, xs, sy)

def collect_poly_crossings(+xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +sy: P.I64, +cross: List<&2, Crossing2>) -> P.Tup2<P.U64, Bool>:
  +n = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  collect_poly_crossings.while_51(U32.to_nat(65536), P.U64.is_lt(i, pn), i, pn, xs, ys, sy, n, cross)

def seg_y_bounds.if_59(cond: Bool, +s0: M_measure2.Seg2) -> P.I64:
  match cond:
    case True{}:
      M_measure2.Seg2.get_y0(s0)
    case False{}:
      M_measure2.Seg2.get_y1(s0)

def seg_y_bounds.if_60(cond: Bool, +s0: M_measure2.Seg2) -> P.I64:
  match cond:
    case True{}:
      M_measure2.Seg2.get_y0(s0)
    case False{}:
      M_measure2.Seg2.get_y1(s0)

def seg_y_bounds.while_exit_62(+k: P.U64, +count: P.U64, +segs: List<&2, M_measure2.Seg2>, +lo: P.I64, +hi: P.I64) -> P.Tup2<P.I64, P.I64>:
  P.Tup2{lo, hi}

def seg_y_bounds.if_63(cond: Bool, +s: M_measure2.Seg2) -> P.I64:
  match cond:
    case True{}:
      M_measure2.Seg2.get_y0(s)
    case False{}:
      M_measure2.Seg2.get_y1(s)

def seg_y_bounds.if_64(cond: Bool, +s: M_measure2.Seg2) -> P.I64:
  match cond:
    case True{}:
      M_measure2.Seg2.get_y0(s)
    case False{}:
      M_measure2.Seg2.get_y1(s)

@unsafe def seg_y_bounds.if_66(cond: Bool, +hi: P.I64, +b: P.I64, +k: P.U64, +count: P.U64, +_fuel_61: Nat, +segs: List<&2, M_measure2.Seg2>, +lo: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +hi = b
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      seg_y_bounds.while_61(_fuel_61, P.U64.is_lt(k, count), k, count, segs, lo, hi)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      seg_y_bounds.while_61(_fuel_61, P.U64.is_lt(k, count), k, count, segs, lo, hi)

@unsafe def seg_y_bounds.if_67(cond: Bool, +hi: P.I64, +b: P.I64, +k: P.U64, +count: P.U64, +_fuel_61: Nat, +segs: List<&2, M_measure2.Seg2>, +lo: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +hi = b
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      seg_y_bounds.while_61(_fuel_61, P.U64.is_lt(k, count), k, count, segs, lo, hi)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      seg_y_bounds.while_61(_fuel_61, P.U64.is_lt(k, count), k, count, segs, lo, hi)

def seg_y_bounds.if_65(cond: Bool, +lo: P.I64, +a: P.I64, +b: P.I64, +hi: P.I64, +k: P.U64, +count: P.U64, +_fuel_61: Nat, +segs: List<&2, M_measure2.Seg2>) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +lo = a
      seg_y_bounds.if_66(P.I64.is_gt(b, hi), hi, b, k, count, _fuel_61, segs, lo)
    case False{}:
      seg_y_bounds.if_67(P.I64.is_gt(b, hi), hi, b, k, count, _fuel_61, segs, lo)

@unsafe def seg_y_bounds.while_61(_fuel_61: Nat, _cond: Bool, +k: P.U64, +count: P.U64, +segs: List<&2, M_measure2.Seg2>, +lo: P.I64, +hi: P.I64) -> P.Tup2<P.I64, P.I64>:
  match _fuel_61 _cond:
    case 0n _:
      seg_y_bounds.while_exit_62(k, count, segs, lo, hi)
    case 1n+_ False{}:
      seg_y_bounds.while_exit_62(k, count, segs, lo, hi)
    case 1n+_fuel_61 True{}:
      +s = P.List.get_or(M_measure2.Seg2, segs, U32.to_nat(P.U64.to_u32(k)), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2})
      +a = seg_y_bounds.if_63(P.I64.is_lt(M_measure2.Seg2.get_y0(s), M_measure2.Seg2.get_y1(s)), s)
      +b = seg_y_bounds.if_64(P.I64.is_gt(M_measure2.Seg2.get_y0(s), M_measure2.Seg2.get_y1(s)), s)
      seg_y_bounds.if_65(P.I64.is_lt(a, lo), lo, a, b, hi, k, count, _fuel_61, segs)

def seg_y_bounds.if_58(cond: Bool, +segs: List<&2, M_measure2.Seg2>, +count: P.U64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +s0 = P.List.get_or(M_measure2.Seg2, segs, U32.to_nat({0 : U32}), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2})
      +lo = seg_y_bounds.if_59(P.I64.is_lt(M_measure2.Seg2.get_y0(s0), M_measure2.Seg2.get_y1(s0)), s0)
      +hi = seg_y_bounds.if_60(P.I64.is_gt(M_measure2.Seg2.get_y0(s0), M_measure2.Seg2.get_y1(s0)), s0)
      +k = {P.U64{0, 1} : P.U64}
      seg_y_bounds.while_61(U32.to_nat(65536), P.U64.is_lt(k, count), k, count, segs, lo, hi)

def seg_y_bounds(+segs: List<&2, M_measure2.Seg2>, +count: P.U64) -> P.Tup2<P.I64, P.I64>:
  seg_y_bounds.if_58(P.U64.is_eq(count, {P.U64{0, 0} : P.U64}), segs, count)

def composite_row.while_exit_69(+x: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +ss: P.U64, +color: Rgb8, +y: P.U64, +pixels: List<&2, U32>, +touched: P.U64) -> P.U64:
  touched

@unsafe def composite_row.if_70(cond: Bool, +y: P.U64, +w: P.U64, +x: P.U64, +pixels: List<&2, U32>, +color: Rgb8, +alpha: U32, +touched: P.U64, +_fuel_68: Nat, +row_cov: List<&2, P.I64>, +ss: P.U64) -> P.U64:
  match cond:
    case True{}:
      +idx = P.U64.mul(P.U64.add(P.U64.mul(y, w), x), {P.U64{0, 3} : P.U64})
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), blend_channel(P.List.get_u32(pixels, P.U64.to_u32(idx)), Rgb8.get_r(color), alpha))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), blend_channel(P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), Rgb8.get_g(color), alpha))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), blend_channel(P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), Rgb8.get_b(color), alpha))
      +touched = P.U64.add(touched, {P.U64{0, 1} : P.U64})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      composite_row.while_68(_fuel_68, P.U64.is_lt(x, w), x, w, row_cov, ss, color, y, pixels, touched)
    case False{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      composite_row.while_68(_fuel_68, P.U64.is_lt(x, w), x, w, row_cov, ss, color, y, pixels, touched)

@unsafe def composite_row.while_68(_fuel_68: Nat, _cond: Bool, +x: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +ss: P.U64, +color: Rgb8, +y: P.U64, +pixels: List<&2, U32>, +touched: P.U64) -> P.U64:
  match _fuel_68 _cond:
    case 0n _:
      composite_row.while_exit_69(x, w, row_cov, ss, color, y, pixels, touched)
    case 1n+_ False{}:
      composite_row.while_exit_69(x, w, row_cov, ss, color, y, pixels, touched)
    case 1n+_fuel_68 True{}:
      +cov = P.I64.div(P.List.get_i64(row_cov, P.U64.to_u32(x)), P.I64.from_u64(ss))
      +alpha = composite_alpha(cov, Rgb8.get_a(color))
      composite_row.if_70(U32.is_gt(alpha, {0 : U32}), y, w, x, pixels, color, alpha, touched, _fuel_68, row_cov, ss)

def composite_row(+pixels: List<&2, U32>, +w: P.U64, +y: P.U64, +row_cov: List<&2, P.I64>, +ss: P.U64, +color: Rgb8) -> P.U64:
  +touched = {P.U64{0, 0} : P.U64}
  +x = {P.U64{0, 0} : P.U64}
  composite_row.while_68(U32.to_nat(65536), P.U64.is_lt(x, w), x, w, row_cov, ss, color, y, pixels, touched)

def fill_one_row.while_exit_74(+sub: P.U64, +ss: P.U64, +y: P.U64, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +cross: List<&2, Crossing2>, +w: P.U64, +rule: U32, +row_cov: List<&2, P.I64>, +pixels: List<&2, U32>, +color: Rgb8) -> P.Tup2<P.U64, Bool>:
  P.Tup2{composite_row(pixels, w, y, row_cov, ss, color), {True{} : Bool}}

@unsafe def fill_one_row.if_77(cond: Bool, +sub: P.U64, +ss: P.U64, +_fuel_73: Nat, +y: P.U64, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +cross: List<&2, Crossing2>, +w: P.U64, +rule: U32, +row_cov: List<&2, P.I64>, +pixels: List<&2, U32>, +color: Rgb8) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.U64{0, 0} : P.U64}, {False{} : Bool}}
    case False{}:
      +sub = P.U64.add(sub, {P.U64{0, 1} : P.U64})
      fill_one_row.while_73(_fuel_73, P.U64.is_lt(sub, ss), sub, ss, y, segs, count, cross, w, rule, row_cov, pixels, color)

def fill_one_row.if_76(cond: Bool, +cross: List<&2, Crossing2>, +n: P.U64, +w: P.U64, +rule: U32, +row_cov: List<&2, P.I64>, +sub: P.U64, +ss: P.U64, +_fuel_73: Nat, +y: P.U64, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +pixels: List<&2, U32>, +color: Rgb8) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.U64{0, 0} : P.U64}, {False{} : Bool}}
    case False{}:
      fill_one_row.if_77(Bool.not(scan_row_spans(cross, n, w, rule, row_cov)), sub, ss, _fuel_73, y, segs, count, cross, w, rule, row_cov, pixels, color)

def fill_one_row.unpack_75(tup: P.Tup2<P.U64, Bool>, +cross: List<&2, Crossing2>, +w: P.U64, +rule: U32, +row_cov: List<&2, P.I64>, +sub: P.U64, +ss: P.U64, +_fuel_73: Nat, +y: P.U64, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +pixels: List<&2, U32>, +color: Rgb8) -> P.Tup2<P.U64, Bool>:
  match tup:
    case P.Tup2{+n, +ok}:
      fill_one_row.if_76(Bool.not(ok), cross, n, w, rule, row_cov, sub, ss, _fuel_73, y, segs, count, pixels, color)

@unsafe def fill_one_row.while_73(_fuel_73: Nat, _cond: Bool, +sub: P.U64, +ss: P.U64, +y: P.U64, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +cross: List<&2, Crossing2>, +w: P.U64, +rule: U32, +row_cov: List<&2, P.I64>, +pixels: List<&2, U32>, +color: Rgb8) -> P.Tup2<P.U64, Bool>:
  match _fuel_73 _cond:
    case 0n _:
      fill_one_row.while_exit_74(sub, ss, y, segs, count, cross, w, rule, row_cov, pixels, color)
    case 1n+_ False{}:
      fill_one_row.while_exit_74(sub, ss, y, segs, count, cross, w, rule, row_cov, pixels, color)
    case 1n+_fuel_73 True{}:
      +num = P.I64.mul(P.I64.from_u64(P.U64.add(P.U64.mul(sub, {P.U64{0, 2} : P.U64}), {P.U64{0, 1} : P.U64})), M_math2.SCALE_Q16())
      +den = P.I64.from_u64(P.U64.mul(ss, {P.U64{0, 2} : P.U64}))
      +sy = P.I64.add(P.I64.mul(P.I64.from_u64(y), M_math2.SCALE_Q16()), P.I64.div(num, den))
      fill_one_row.unpack_75(collect_crossings(segs, count, sy, cross), cross, w, rule, row_cov, sub, ss, _fuel_73, y, segs, count, pixels, color)

def fill_one_row.while_exit_72(+x: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +ss: P.U64, +y: P.U64, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +cross: List<&2, Crossing2>, +rule: U32, +pixels: List<&2, U32>, +color: Rgb8) -> P.Tup2<P.U64, Bool>:
  +sub = {P.U64{0, 0} : P.U64}
  fill_one_row.while_73(U32.to_nat(65536), P.U64.is_lt(sub, ss), sub, ss, y, segs, count, cross, w, rule, row_cov, pixels, color)

def fill_one_row.while_71(_fuel_71: Nat, _cond: Bool, +x: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +ss: P.U64, +y: P.U64, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +cross: List<&2, Crossing2>, +rule: U32, +pixels: List<&2, U32>, +color: Rgb8) -> P.Tup2<P.U64, Bool>:
  match _fuel_71 _cond:
    case 0n _:
      fill_one_row.while_exit_72(x, w, row_cov, ss, y, segs, count, cross, rule, pixels, color)
    case 1n+_ False{}:
      fill_one_row.while_exit_72(x, w, row_cov, ss, y, segs, count, cross, rule, pixels, color)
    case 1n+_fuel_71 True{}:
      +row_cov = P.List.set_at(P.I64, row_cov, U32.to_nat(P.U64.to_u32(x)), {P.I64{0, 0} : P.I64})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      fill_one_row.while_71(_fuel_71, P.U64.is_lt(x, w), x, w, row_cov, ss, y, segs, count, cross, rule, pixels, color)

def fill_one_row(+pixels: List<&2, U32>, +w: P.U64, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +y: P.U64, +ss: P.U64, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  +x = {P.U64{0, 0} : P.U64}
  fill_one_row.while_71(U32.to_nat(65536), P.U64.is_lt(x, w), x, w, row_cov, ss, y, segs, count, cross, rule, pixels, color)

def fill_path_rgb24.while_exit_86(+y: P.I64, +y1: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>, +touched: P.U64) -> FillResult:
  {FillResult{touched, {True{} : Bool}} : FillResult}

@unsafe def fill_path_rgb24.if_88(cond: Bool, +touched: P.U64, +t: P.U64, +y: P.I64, +y1: P.I64, +_fuel_85: Nat, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      +touched = P.U64.add(touched, t)
      +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
      fill_path_rgb24.while_85(_fuel_85, P.I64.is_lt(y, y1), y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)

def fill_path_rgb24.unpack_87(tup: P.Tup2<P.U64, Bool>, +touched: P.U64, +y: P.I64, +y1: P.I64, +_fuel_85: Nat, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match tup:
    case P.Tup2{+t, +ok}:
      fill_path_rgb24.if_88(Bool.not(ok), touched, t, y, y1, _fuel_85, pixels, wu, segs, fr, color, rule, cross, row_cov)

@unsafe def fill_path_rgb24.while_85(_fuel_85: Nat, _cond: Bool, +y: P.I64, +y1: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>, +touched: P.U64) -> FillResult:
  match _fuel_85 _cond:
    case 0n _:
      fill_path_rgb24.while_exit_86(y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case 1n+_ False{}:
      fill_path_rgb24.while_exit_86(y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case 1n+_fuel_85 True{}:
      fill_path_rgb24.unpack_87(fill_one_row(pixels, wu, segs, M_measure2.FlattenResult.get_count(fr), P.I64.to_u64(y), FILL_SS(), color, rule, cross, row_cov), touched, y, y1, _fuel_85, pixels, wu, segs, fr, color, rule, cross, row_cov)

def fill_path_rgb24.while_exit_90(+y: P.I64, +y1: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>, +touched: P.U64) -> FillResult:
  {FillResult{touched, {True{} : Bool}} : FillResult}

@unsafe def fill_path_rgb24.if_92(cond: Bool, +touched: P.U64, +t: P.U64, +y: P.I64, +y1: P.I64, +_fuel_89: Nat, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      +touched = P.U64.add(touched, t)
      +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
      fill_path_rgb24.while_89(_fuel_89, P.I64.is_lt(y, y1), y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)

def fill_path_rgb24.unpack_91(tup: P.Tup2<P.U64, Bool>, +touched: P.U64, +y: P.I64, +y1: P.I64, +_fuel_89: Nat, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match tup:
    case P.Tup2{+t, +ok}:
      fill_path_rgb24.if_92(Bool.not(ok), touched, t, y, y1, _fuel_89, pixels, wu, segs, fr, color, rule, cross, row_cov)

@unsafe def fill_path_rgb24.while_89(_fuel_89: Nat, _cond: Bool, +y: P.I64, +y1: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>, +touched: P.U64) -> FillResult:
  match _fuel_89 _cond:
    case 0n _:
      fill_path_rgb24.while_exit_90(y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case 1n+_ False{}:
      fill_path_rgb24.while_exit_90(y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case 1n+_fuel_89 True{}:
      fill_path_rgb24.unpack_91(fill_one_row(pixels, wu, segs, M_measure2.FlattenResult.get_count(fr), P.I64.to_u64(y), FILL_SS(), color, rule, cross, row_cov), touched, y, y1, _fuel_89, pixels, wu, segs, fr, color, rule, cross, row_cov)

def fill_path_rgb24.if_84(cond: Bool, +y1: P.I64, +hu: P.U64, +y0: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      +y1 = P.I64.from_u64(hu)
      +touched = {P.U64{0, 0} : P.U64}
      +y = y0
      fill_path_rgb24.while_85(U32.to_nat(65536), P.I64.is_lt(y, y1), y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case False{}:
      +touched = {P.U64{0, 0} : P.U64}
      +y = y0
      fill_path_rgb24.while_89(U32.to_nat(65536), P.I64.is_lt(y, y1), y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)

def fill_path_rgb24.while_exit_95(+y: P.I64, +y1: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>, +touched: P.U64) -> FillResult:
  {FillResult{touched, {True{} : Bool}} : FillResult}

@unsafe def fill_path_rgb24.if_97(cond: Bool, +touched: P.U64, +t: P.U64, +y: P.I64, +y1: P.I64, +_fuel_94: Nat, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      +touched = P.U64.add(touched, t)
      +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
      fill_path_rgb24.while_94(_fuel_94, P.I64.is_lt(y, y1), y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)

def fill_path_rgb24.unpack_96(tup: P.Tup2<P.U64, Bool>, +touched: P.U64, +y: P.I64, +y1: P.I64, +_fuel_94: Nat, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match tup:
    case P.Tup2{+t, +ok}:
      fill_path_rgb24.if_97(Bool.not(ok), touched, t, y, y1, _fuel_94, pixels, wu, segs, fr, color, rule, cross, row_cov)

@unsafe def fill_path_rgb24.while_94(_fuel_94: Nat, _cond: Bool, +y: P.I64, +y1: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>, +touched: P.U64) -> FillResult:
  match _fuel_94 _cond:
    case 0n _:
      fill_path_rgb24.while_exit_95(y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case 1n+_ False{}:
      fill_path_rgb24.while_exit_95(y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case 1n+_fuel_94 True{}:
      fill_path_rgb24.unpack_96(fill_one_row(pixels, wu, segs, M_measure2.FlattenResult.get_count(fr), P.I64.to_u64(y), FILL_SS(), color, rule, cross, row_cov), touched, y, y1, _fuel_94, pixels, wu, segs, fr, color, rule, cross, row_cov)

def fill_path_rgb24.while_exit_99(+y: P.I64, +y1: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>, +touched: P.U64) -> FillResult:
  {FillResult{touched, {True{} : Bool}} : FillResult}

@unsafe def fill_path_rgb24.if_101(cond: Bool, +touched: P.U64, +t: P.U64, +y: P.I64, +y1: P.I64, +_fuel_98: Nat, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      +touched = P.U64.add(touched, t)
      +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
      fill_path_rgb24.while_98(_fuel_98, P.I64.is_lt(y, y1), y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)

def fill_path_rgb24.unpack_100(tup: P.Tup2<P.U64, Bool>, +touched: P.U64, +y: P.I64, +y1: P.I64, +_fuel_98: Nat, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match tup:
    case P.Tup2{+t, +ok}:
      fill_path_rgb24.if_101(Bool.not(ok), touched, t, y, y1, _fuel_98, pixels, wu, segs, fr, color, rule, cross, row_cov)

@unsafe def fill_path_rgb24.while_98(_fuel_98: Nat, _cond: Bool, +y: P.I64, +y1: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>, +touched: P.U64) -> FillResult:
  match _fuel_98 _cond:
    case 0n _:
      fill_path_rgb24.while_exit_99(y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case 1n+_ False{}:
      fill_path_rgb24.while_exit_99(y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case 1n+_fuel_98 True{}:
      fill_path_rgb24.unpack_100(fill_one_row(pixels, wu, segs, M_measure2.FlattenResult.get_count(fr), P.I64.to_u64(y), FILL_SS(), color, rule, cross, row_cov), touched, y, y1, _fuel_98, pixels, wu, segs, fr, color, rule, cross, row_cov)

def fill_path_rgb24.if_93(cond: Bool, +y1: P.I64, +hu: P.U64, +y0: P.I64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      +y1 = P.I64.from_u64(hu)
      +touched = {P.U64{0, 0} : P.U64}
      +y = y0
      fill_path_rgb24.while_94(U32.to_nat(65536), P.I64.is_lt(y, y1), y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)
    case False{}:
      +touched = {P.U64{0, 0} : P.U64}
      +y = y0
      fill_path_rgb24.while_98(U32.to_nat(65536), P.I64.is_lt(y, y1), y, y1, pixels, wu, segs, fr, color, rule, cross, row_cov, touched)

def fill_path_rgb24.if_83(cond: Bool, +y0: P.I64, +maxy: P.I64, +hu: P.U64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      +y0 = {P.I64{0, 0} : P.I64}
      +y1 = M_math2.ceil_div_q16(maxy)
      fill_path_rgb24.if_84(P.I64.is_gt(y1, P.I64.from_u64(hu)), y1, hu, y0, pixels, wu, segs, fr, color, rule, cross, row_cov)
    case False{}:
      +y1 = M_math2.ceil_div_q16(maxy)
      fill_path_rgb24.if_93(P.I64.is_gt(y1, P.I64.from_u64(hu)), y1, hu, y0, pixels, wu, segs, fr, color, rule, cross, row_cov)

def fill_path_rgb24.unpack_82(tup: P.Tup2<P.I64, P.I64>, +hu: P.U64, +pixels: List<&2, U32>, +wu: P.U64, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match tup:
    case P.Tup2{+miny, +maxy}:
      +y0 = M_math2.floor_div_q16(miny)
      fill_path_rgb24.if_83(P.I64.is_lt(y0, {P.I64{0, 0} : P.I64}), y0, maxy, hu, pixels, wu, segs, fr, color, rule, cross, row_cov)

def fill_path_rgb24.if_81(cond: Bool, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +hu: P.U64, +pixels: List<&2, U32>, +wu: P.U64, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {True{} : Bool}} : FillResult}
    case False{}:
      fill_path_rgb24.unpack_82(seg_y_bounds(segs, M_measure2.FlattenResult.get_count(fr)), hu, pixels, wu, segs, fr, color, rule, cross, row_cov)

def fill_path_rgb24.if_80(cond: Bool, +fr: M_measure2.FlattenResult, +segs: List<&2, M_measure2.Seg2>, +hu: P.U64, +pixels: List<&2, U32>, +wu: P.U64, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      fill_path_rgb24.if_81(P.U64.is_eq(M_measure2.FlattenResult.get_count(fr), {P.U64{0, 0} : P.U64}), segs, fr, hu, pixels, wu, color, rule, cross, row_cov)

def fill_path_rgb24.if_79(cond: Bool, +cmds: List<&2, M_types2.PCmd>, +segs: List<&2, M_measure2.Seg2>, +tol_q16: P.I64, +hu: P.U64, +pixels: List<&2, U32>, +wu: P.U64, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      +fr = M_measure2.flatten_path(cmds, segs, tol_q16)
      fill_path_rgb24.if_80(Bool.not(M_measure2.FlattenResult.get_ok(fr)), fr, segs, hu, pixels, wu, color, rule, cross, row_cov)

def fill_path_rgb24.if_78(cond: Bool, +pixels: List<&2, U32>, +wu: P.U64, +hu: P.U64, +row_cov: List<&2, P.I64>, +cmds: List<&2, M_types2.PCmd>, +segs: List<&2, M_measure2.Seg2>, +tol_q16: P.I64, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {True{} : Bool}} : FillResult}
    case False{}:
      fill_path_rgb24.if_79((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), P.U64.mul(P.U64.mul(wu, hu), {P.U64{0, 3} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, row_cov)), wu)), cmds, segs, tol_q16, hu, pixels, wu, color, rule, cross, row_cov)

def fill_path_rgb24(+pixels: List<&2, U32>, +w: U32, +h: U32, +cmds: List<&2, M_types2.PCmd>, +segs: List<&2, M_measure2.Seg2>, +tol_q16: P.I64, +color: Rgb8, +rule: U32, +cross: List<&2, Crossing2>, +row_cov: List<&2, P.I64>) -> FillResult:
  +wu = P.U64.from_u32(w)
  +hu = P.U64.from_u32(h)
  fill_path_rgb24.if_78((P.U64.is_eq(wu, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(hu, {P.U64{0, 0} : P.U64})), pixels, wu, hu, row_cov, cmds, segs, tol_q16, color, rule, cross)

def cov_zero.while_exit_103(+i: P.U64, +n: P.U64, +cov: List<&2, P.I64>) -> Unit:
  Unit{}

def cov_zero.while_102(_fuel_102: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +cov: List<&2, P.I64>) -> Unit:
  match _fuel_102 _cond:
    case 0n _:
      cov_zero.while_exit_103(i, n, cov)
    case 1n+_ False{}:
      cov_zero.while_exit_103(i, n, cov)
    case 1n+_fuel_102 True{}:
      +cov = P.List.set_at(P.I64, cov, U32.to_nat(P.U64.to_u32(i)), {P.I64{0, 0} : P.I64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      cov_zero.while_102(_fuel_102, (P.U64.is_lt(i, n) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, cov)))), i, n, cov)

def cov_zero(+cov: List<&2, P.I64>, +n: P.U64) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  cov_zero.while_102(U32.to_nat(65536), (P.U64.is_lt(i, n) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, cov)))), i, n, cov)

def raster_poly_one_row.while_exit_107(+sub: P.U64, +y: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>, +w: P.U64, +row_cov: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def raster_poly_one_row.if_110(cond: Bool, +sub: P.U64, +_fuel_106: Nat, +y: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>, +w: P.U64, +row_cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +sub = P.U64.add(sub, {P.U64{0, 1} : P.U64})
      raster_poly_one_row.while_106(_fuel_106, P.U64.is_lt(sub, POLY_SS()), sub, y, xs, ys, pn, cross, w, row_cov)

def raster_poly_one_row.if_109(cond: Bool, +cross: List<&2, Crossing2>, +n: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +sub: P.U64, +_fuel_106: Nat, +y: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      raster_poly_one_row.if_110(Bool.not(scan_row_spans(cross, n, w, RULE_EVENODD(), row_cov)), sub, _fuel_106, y, xs, ys, pn, cross, w, row_cov)

def raster_poly_one_row.unpack_108(tup: P.Tup2<P.U64, Bool>, +cross: List<&2, Crossing2>, +w: P.U64, +row_cov: List<&2, P.I64>, +sub: P.U64, +_fuel_106: Nat, +y: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64) -> Bool:
  match tup:
    case P.Tup2{+n, +ok}:
      raster_poly_one_row.if_109(Bool.not(ok), cross, n, w, row_cov, sub, _fuel_106, y, xs, ys, pn)

@unsafe def raster_poly_one_row.while_106(_fuel_106: Nat, _cond: Bool, +sub: P.U64, +y: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>, +w: P.U64, +row_cov: List<&2, P.I64>) -> Bool:
  match _fuel_106 _cond:
    case 0n _:
      raster_poly_one_row.while_exit_107(sub, y, xs, ys, pn, cross, w, row_cov)
    case 1n+_ False{}:
      raster_poly_one_row.while_exit_107(sub, y, xs, ys, pn, cross, w, row_cov)
    case 1n+_fuel_106 True{}:
      +num = P.I64.mul(P.I64.from_u64(P.U64.add(P.U64.mul(sub, {P.U64{0, 2} : P.U64}), {P.U64{0, 1} : P.U64})), M_math2.SCALE_Q16())
      +sy = P.I64.add(P.I64.mul(P.I64.from_u64(y), M_math2.SCALE_Q16()), P.I64.div(num, P.I64.from_u64(P.U64.mul(POLY_SS(), {P.U64{0, 2} : P.U64}))))
      raster_poly_one_row.unpack_108(collect_poly_crossings(xs, ys, pn, sy, cross), cross, w, row_cov, sub, _fuel_106, y, xs, ys, pn)

def raster_poly_one_row.while_exit_105(+x: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +y: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  +sub = {P.U64{0, 0} : P.U64}
  raster_poly_one_row.while_106(U32.to_nat(65536), P.U64.is_lt(sub, POLY_SS()), sub, y, xs, ys, pn, cross, w, row_cov)

def raster_poly_one_row.while_104(_fuel_104: Nat, _cond: Bool, +x: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +y: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match _fuel_104 _cond:
    case 0n _:
      raster_poly_one_row.while_exit_105(x, w, row_cov, y, xs, ys, pn, cross)
    case 1n+_ False{}:
      raster_poly_one_row.while_exit_105(x, w, row_cov, y, xs, ys, pn, cross)
    case 1n+_fuel_104 True{}:
      +row_cov = P.List.set_at(P.I64, row_cov, U32.to_nat(P.U64.to_u32(x)), {P.I64{0, 0} : P.I64})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      raster_poly_one_row.while_104(_fuel_104, P.U64.is_lt(x, w), x, w, row_cov, y, xs, ys, pn, cross)

def raster_poly_one_row(+xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +y: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>) -> Bool:
  +x = {P.U64{0, 0} : P.U64}
  raster_poly_one_row.while_104(U32.to_nat(65536), P.U64.is_lt(x, w), x, w, row_cov, y, xs, ys, pn, cross)

def raster_poly_cov.while_exit_118(+y: P.I64, +y1: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def raster_poly_cov.while_exit_121(+px: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +row_base: P.U64, +cov: List<&2, P.I64>, +y: P.I64, +y1: P.I64, +_fuel_117: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  raster_poly_cov.while_117(_fuel_117, P.I64.is_lt(y, y1), y, y1, xs, ys, pn, w, row_cov, cross, cov)

@unsafe def raster_poly_cov.if_122(cond: Bool, +cov: List<&2, P.I64>, +idx: P.U64, +c: P.I64, +px: P.U64, +w: P.U64, +_fuel_120: Nat, +row_cov: List<&2, P.I64>, +row_base: P.U64, +y: P.I64, +y1: P.I64, +_fuel_117: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match cond:
    case True{}:
      +cov = P.List.set_at(P.I64, cov, U32.to_nat(P.U64.to_u32(idx)), c)
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_120(_fuel_120, P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_117, xs, ys, pn, cross)
    case False{}:
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_120(_fuel_120, P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_117, xs, ys, pn, cross)

@unsafe def raster_poly_cov.while_120(_fuel_120: Nat, _cond: Bool, +px: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +row_base: P.U64, +cov: List<&2, P.I64>, +y: P.I64, +y1: P.I64, +_fuel_117: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match _fuel_120 _cond:
    case 0n _:
      raster_poly_cov.while_exit_121(px, w, row_cov, row_base, cov, y, y1, _fuel_117, xs, ys, pn, cross)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_121(px, w, row_cov, row_base, cov, y, y1, _fuel_117, xs, ys, pn, cross)
    case 1n+_fuel_120 True{}:
      +c = P.I64.div(P.List.get_i64(row_cov, P.U64.to_u32(px)), P.I64.from_u64(POLY_SS()))
      +idx = P.U64.add(row_base, px)
      raster_poly_cov.if_122(P.I64.is_gt(c, P.List.get_i64(cov, P.U64.to_u32(idx))), cov, idx, c, px, w, _fuel_120, row_cov, row_base, y, y1, _fuel_117, xs, ys, pn, cross)

def raster_poly_cov.if_119(cond: Bool, +y: P.I64, +w: P.U64, +row_cov: List<&2, P.I64>, +cov: List<&2, P.I64>, +y1: P.I64, +_fuel_117: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +row_base = P.U64.mul(P.I64.to_u64(y), w)
      +px = {P.U64{0, 0} : P.U64}
      raster_poly_cov.while_120(U32.to_nat(65536), P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_117, xs, ys, pn, cross)

@unsafe def raster_poly_cov.while_117(_fuel_117: Nat, _cond: Bool, +y: P.I64, +y1: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match _fuel_117 _cond:
    case 0n _:
      raster_poly_cov.while_exit_118(y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_118(y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case 1n+_fuel_117 True{}:
      raster_poly_cov.if_119(Bool.not(raster_poly_one_row(xs, ys, pn, P.I64.to_u64(y), w, row_cov, cross)), y, w, row_cov, cov, y1, _fuel_117, xs, ys, pn, cross)

def raster_poly_cov.while_exit_124(+y: P.I64, +y1: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def raster_poly_cov.while_exit_127(+px: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +row_base: P.U64, +cov: List<&2, P.I64>, +y: P.I64, +y1: P.I64, +_fuel_123: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  raster_poly_cov.while_123(_fuel_123, P.I64.is_lt(y, y1), y, y1, xs, ys, pn, w, row_cov, cross, cov)

@unsafe def raster_poly_cov.if_128(cond: Bool, +cov: List<&2, P.I64>, +idx: P.U64, +c: P.I64, +px: P.U64, +w: P.U64, +_fuel_126: Nat, +row_cov: List<&2, P.I64>, +row_base: P.U64, +y: P.I64, +y1: P.I64, +_fuel_123: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match cond:
    case True{}:
      +cov = P.List.set_at(P.I64, cov, U32.to_nat(P.U64.to_u32(idx)), c)
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_126(_fuel_126, P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_123, xs, ys, pn, cross)
    case False{}:
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_126(_fuel_126, P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_123, xs, ys, pn, cross)

@unsafe def raster_poly_cov.while_126(_fuel_126: Nat, _cond: Bool, +px: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +row_base: P.U64, +cov: List<&2, P.I64>, +y: P.I64, +y1: P.I64, +_fuel_123: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match _fuel_126 _cond:
    case 0n _:
      raster_poly_cov.while_exit_127(px, w, row_cov, row_base, cov, y, y1, _fuel_123, xs, ys, pn, cross)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_127(px, w, row_cov, row_base, cov, y, y1, _fuel_123, xs, ys, pn, cross)
    case 1n+_fuel_126 True{}:
      +c = P.I64.div(P.List.get_i64(row_cov, P.U64.to_u32(px)), P.I64.from_u64(POLY_SS()))
      +idx = P.U64.add(row_base, px)
      raster_poly_cov.if_128(P.I64.is_gt(c, P.List.get_i64(cov, P.U64.to_u32(idx))), cov, idx, c, px, w, _fuel_126, row_cov, row_base, y, y1, _fuel_123, xs, ys, pn, cross)

def raster_poly_cov.if_125(cond: Bool, +y: P.I64, +w: P.U64, +row_cov: List<&2, P.I64>, +cov: List<&2, P.I64>, +y1: P.I64, +_fuel_123: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +row_base = P.U64.mul(P.I64.to_u64(y), w)
      +px = {P.U64{0, 0} : P.U64}
      raster_poly_cov.while_126(U32.to_nat(65536), P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_123, xs, ys, pn, cross)

@unsafe def raster_poly_cov.while_123(_fuel_123: Nat, _cond: Bool, +y: P.I64, +y1: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match _fuel_123 _cond:
    case 0n _:
      raster_poly_cov.while_exit_124(y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_124(y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case 1n+_fuel_123 True{}:
      raster_poly_cov.if_125(Bool.not(raster_poly_one_row(xs, ys, pn, P.I64.to_u64(y), w, row_cov, cross)), y, w, row_cov, cov, y1, _fuel_123, xs, ys, pn, cross)

def raster_poly_cov.if_116(cond: Bool, +y1: P.I64, +h: P.U64, +y0: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +y1 = P.I64.from_u64(h)
      +y = y0
      raster_poly_cov.while_117(U32.to_nat(65536), P.I64.is_lt(y, y1), y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case False{}:
      +y = y0
      raster_poly_cov.while_123(U32.to_nat(65536), P.I64.is_lt(y, y1), y, y1, xs, ys, pn, w, row_cov, cross, cov)

def raster_poly_cov.while_exit_131(+y: P.I64, +y1: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def raster_poly_cov.while_exit_134(+px: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +row_base: P.U64, +cov: List<&2, P.I64>, +y: P.I64, +y1: P.I64, +_fuel_130: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  raster_poly_cov.while_130(_fuel_130, P.I64.is_lt(y, y1), y, y1, xs, ys, pn, w, row_cov, cross, cov)

@unsafe def raster_poly_cov.if_135(cond: Bool, +cov: List<&2, P.I64>, +idx: P.U64, +c: P.I64, +px: P.U64, +w: P.U64, +_fuel_133: Nat, +row_cov: List<&2, P.I64>, +row_base: P.U64, +y: P.I64, +y1: P.I64, +_fuel_130: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match cond:
    case True{}:
      +cov = P.List.set_at(P.I64, cov, U32.to_nat(P.U64.to_u32(idx)), c)
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_133(_fuel_133, P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_130, xs, ys, pn, cross)
    case False{}:
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_133(_fuel_133, P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_130, xs, ys, pn, cross)

@unsafe def raster_poly_cov.while_133(_fuel_133: Nat, _cond: Bool, +px: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +row_base: P.U64, +cov: List<&2, P.I64>, +y: P.I64, +y1: P.I64, +_fuel_130: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match _fuel_133 _cond:
    case 0n _:
      raster_poly_cov.while_exit_134(px, w, row_cov, row_base, cov, y, y1, _fuel_130, xs, ys, pn, cross)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_134(px, w, row_cov, row_base, cov, y, y1, _fuel_130, xs, ys, pn, cross)
    case 1n+_fuel_133 True{}:
      +c = P.I64.div(P.List.get_i64(row_cov, P.U64.to_u32(px)), P.I64.from_u64(POLY_SS()))
      +idx = P.U64.add(row_base, px)
      raster_poly_cov.if_135(P.I64.is_gt(c, P.List.get_i64(cov, P.U64.to_u32(idx))), cov, idx, c, px, w, _fuel_133, row_cov, row_base, y, y1, _fuel_130, xs, ys, pn, cross)

def raster_poly_cov.if_132(cond: Bool, +y: P.I64, +w: P.U64, +row_cov: List<&2, P.I64>, +cov: List<&2, P.I64>, +y1: P.I64, +_fuel_130: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +row_base = P.U64.mul(P.I64.to_u64(y), w)
      +px = {P.U64{0, 0} : P.U64}
      raster_poly_cov.while_133(U32.to_nat(65536), P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_130, xs, ys, pn, cross)

@unsafe def raster_poly_cov.while_130(_fuel_130: Nat, _cond: Bool, +y: P.I64, +y1: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match _fuel_130 _cond:
    case 0n _:
      raster_poly_cov.while_exit_131(y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_131(y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case 1n+_fuel_130 True{}:
      raster_poly_cov.if_132(Bool.not(raster_poly_one_row(xs, ys, pn, P.I64.to_u64(y), w, row_cov, cross)), y, w, row_cov, cov, y1, _fuel_130, xs, ys, pn, cross)

def raster_poly_cov.while_exit_137(+y: P.I64, +y1: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def raster_poly_cov.while_exit_140(+px: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +row_base: P.U64, +cov: List<&2, P.I64>, +y: P.I64, +y1: P.I64, +_fuel_136: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  +y = P.I64.add(y, {P.I64{0, 1} : P.I64})
  raster_poly_cov.while_136(_fuel_136, P.I64.is_lt(y, y1), y, y1, xs, ys, pn, w, row_cov, cross, cov)

@unsafe def raster_poly_cov.if_141(cond: Bool, +cov: List<&2, P.I64>, +idx: P.U64, +c: P.I64, +px: P.U64, +w: P.U64, +_fuel_139: Nat, +row_cov: List<&2, P.I64>, +row_base: P.U64, +y: P.I64, +y1: P.I64, +_fuel_136: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match cond:
    case True{}:
      +cov = P.List.set_at(P.I64, cov, U32.to_nat(P.U64.to_u32(idx)), c)
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_139(_fuel_139, P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_136, xs, ys, pn, cross)
    case False{}:
      +px = P.U64.add(px, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_139(_fuel_139, P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_136, xs, ys, pn, cross)

@unsafe def raster_poly_cov.while_139(_fuel_139: Nat, _cond: Bool, +px: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +row_base: P.U64, +cov: List<&2, P.I64>, +y: P.I64, +y1: P.I64, +_fuel_136: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match _fuel_139 _cond:
    case 0n _:
      raster_poly_cov.while_exit_140(px, w, row_cov, row_base, cov, y, y1, _fuel_136, xs, ys, pn, cross)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_140(px, w, row_cov, row_base, cov, y, y1, _fuel_136, xs, ys, pn, cross)
    case 1n+_fuel_139 True{}:
      +c = P.I64.div(P.List.get_i64(row_cov, P.U64.to_u32(px)), P.I64.from_u64(POLY_SS()))
      +idx = P.U64.add(row_base, px)
      raster_poly_cov.if_141(P.I64.is_gt(c, P.List.get_i64(cov, P.U64.to_u32(idx))), cov, idx, c, px, w, _fuel_139, row_cov, row_base, y, y1, _fuel_136, xs, ys, pn, cross)

def raster_poly_cov.if_138(cond: Bool, +y: P.I64, +w: P.U64, +row_cov: List<&2, P.I64>, +cov: List<&2, P.I64>, +y1: P.I64, +_fuel_136: Nat, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cross: List<&2, Crossing2>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +row_base = P.U64.mul(P.I64.to_u64(y), w)
      +px = {P.U64{0, 0} : P.U64}
      raster_poly_cov.while_139(U32.to_nat(65536), P.U64.is_lt(px, w), px, w, row_cov, row_base, cov, y, y1, _fuel_136, xs, ys, pn, cross)

@unsafe def raster_poly_cov.while_136(_fuel_136: Nat, _cond: Bool, +y: P.I64, +y1: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match _fuel_136 _cond:
    case 0n _:
      raster_poly_cov.while_exit_137(y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_137(y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case 1n+_fuel_136 True{}:
      raster_poly_cov.if_138(Bool.not(raster_poly_one_row(xs, ys, pn, P.I64.to_u64(y), w, row_cov, cross)), y, w, row_cov, cov, y1, _fuel_136, xs, ys, pn, cross)

def raster_poly_cov.if_129(cond: Bool, +y1: P.I64, +h: P.U64, +y0: P.I64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +y1 = P.I64.from_u64(h)
      +y = y0
      raster_poly_cov.while_130(U32.to_nat(65536), P.I64.is_lt(y, y1), y, y1, xs, ys, pn, w, row_cov, cross, cov)
    case False{}:
      +y = y0
      raster_poly_cov.while_136(U32.to_nat(65536), P.I64.is_lt(y, y1), y, y1, xs, ys, pn, w, row_cov, cross, cov)

def raster_poly_cov.if_115(cond: Bool, +y0: P.I64, +hi: P.I64, +h: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +y0 = {P.I64{0, 0} : P.I64}
      +y1 = M_math2.ceil_div_q16(hi)
      raster_poly_cov.if_116(P.I64.is_gt(y1, P.I64.from_u64(h)), y1, h, y0, xs, ys, pn, w, row_cov, cross, cov)
    case False{}:
      +y1 = M_math2.ceil_div_q16(hi)
      raster_poly_cov.if_129(P.I64.is_gt(y1, P.I64.from_u64(h)), y1, h, y0, xs, ys, pn, w, row_cov, cross, cov)

def raster_poly_cov.if_114(cond: Bool, +lo: P.I64, +hi: P.I64, +h: P.U64, +xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +y0 = M_math2.floor_div_q16(lo)
      raster_poly_cov.if_115(P.I64.is_lt(y0, {P.I64{0, 0} : P.I64}), y0, hi, h, xs, ys, pn, w, row_cov, cross, cov)

def raster_poly_cov.while_exit_113(+k: P.U64, +pn: P.U64, +ys: List<&2, P.I64>, +lo: P.I64, +hi: P.I64, +h: P.U64, +xs: List<&2, P.I64>, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  raster_poly_cov.if_114(P.I64.is_le(hi, lo), lo, hi, h, xs, ys, pn, w, row_cov, cross, cov)

@unsafe def raster_poly_cov.if_143(cond: Bool, +hi: P.I64, +ys: List<&2, P.I64>, +k: P.U64, +pn: P.U64, +_fuel_112: Nat, +lo: P.I64, +h: P.U64, +xs: List<&2, P.I64>, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +hi = P.List.get_i64(ys, P.U64.to_u32(k))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_112(_fuel_112, P.U64.is_lt(k, pn), k, pn, ys, lo, hi, h, xs, w, row_cov, cross, cov)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_112(_fuel_112, P.U64.is_lt(k, pn), k, pn, ys, lo, hi, h, xs, w, row_cov, cross, cov)

@unsafe def raster_poly_cov.if_144(cond: Bool, +hi: P.I64, +ys: List<&2, P.I64>, +k: P.U64, +pn: P.U64, +_fuel_112: Nat, +lo: P.I64, +h: P.U64, +xs: List<&2, P.I64>, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +hi = P.List.get_i64(ys, P.U64.to_u32(k))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_112(_fuel_112, P.U64.is_lt(k, pn), k, pn, ys, lo, hi, h, xs, w, row_cov, cross, cov)
    case False{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      raster_poly_cov.while_112(_fuel_112, P.U64.is_lt(k, pn), k, pn, ys, lo, hi, h, xs, w, row_cov, cross, cov)

def raster_poly_cov.if_142(cond: Bool, +lo: P.I64, +ys: List<&2, P.I64>, +k: P.U64, +hi: P.I64, +pn: P.U64, +_fuel_112: Nat, +h: P.U64, +xs: List<&2, P.I64>, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      +lo = P.List.get_i64(ys, P.U64.to_u32(k))
      raster_poly_cov.if_143(P.I64.is_gt(P.List.get_i64(ys, P.U64.to_u32(k)), hi), hi, ys, k, pn, _fuel_112, lo, h, xs, w, row_cov, cross, cov)
    case False{}:
      raster_poly_cov.if_144(P.I64.is_gt(P.List.get_i64(ys, P.U64.to_u32(k)), hi), hi, ys, k, pn, _fuel_112, lo, h, xs, w, row_cov, cross, cov)

@unsafe def raster_poly_cov.while_112(_fuel_112: Nat, _cond: Bool, +k: P.U64, +pn: P.U64, +ys: List<&2, P.I64>, +lo: P.I64, +hi: P.I64, +h: P.U64, +xs: List<&2, P.I64>, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match _fuel_112 _cond:
    case 0n _:
      raster_poly_cov.while_exit_113(k, pn, ys, lo, hi, h, xs, w, row_cov, cross, cov)
    case 1n+_ False{}:
      raster_poly_cov.while_exit_113(k, pn, ys, lo, hi, h, xs, w, row_cov, cross, cov)
    case 1n+_fuel_112 True{}:
      raster_poly_cov.if_142(P.I64.is_lt(P.List.get_i64(ys, P.U64.to_u32(k)), lo), lo, ys, k, hi, pn, _fuel_112, h, xs, w, row_cov, cross, cov)

def raster_poly_cov.if_111(cond: Bool, +ys: List<&2, P.I64>, +pn: P.U64, +h: P.U64, +xs: List<&2, P.I64>, +w: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +cov: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +lo = P.List.get_i64(ys, {0 : U32})
      +hi = P.List.get_i64(ys, {0 : U32})
      +k = {P.U64{0, 1} : P.U64}
      raster_poly_cov.while_112(U32.to_nat(65536), P.U64.is_lt(k, pn), k, pn, ys, lo, hi, h, xs, w, row_cov, cross, cov)

def raster_poly_cov(+xs: List<&2, P.I64>, +ys: List<&2, P.I64>, +pn: P.U64, +cov: List<&2, P.I64>, +w: P.U64, +h: P.U64, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>) -> Bool:
  raster_poly_cov.if_111(((((P.U64.is_lt(pn, {P.U64{0, 3} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, xs)), pn)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, ys)), pn)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, cov)), P.U64.mul(w, h))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, row_cov)), w)), ys, pn, h, xs, w, row_cov, cross, cov)

def stroke_add_quad(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +ax: P.I64, +ay: P.I64, +bx: P.I64, +by: P.I64, +cx: P.I64, +cy: P.I64, +dx: P.I64, +dy: P.I64) -> Bool:
  +xs = {Con{ax, Con{bx, Con{cx, Con{dx, {Nil{} : List<&2, P.I64>}}}}} : List<&2, P.I64>}
  +ys = {Con{ay, Con{by, Con{cy, Con{dy, {Nil{} : List<&2, P.I64>}}}}} : List<&2, P.I64>}
  raster_poly_cov(P.Tup2.get_0(List<&2, P.I64>, List<&2, P.I64>, P.List.split_at(P.I64, xs, {4 : U32})), P.Tup2.get_0(List<&2, P.I64>, List<&2, P.I64>, P.List.split_at(P.I64, ys, {4 : U32})), {P.U64{0, 4} : P.U64}, cov, StrokeGeom.get_w(g), StrokeGeom.get_h(g), row, cross)

def stroke_add_tri(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +ax: P.I64, +ay: P.I64, +bx: P.I64, +by: P.I64, +cx: P.I64, +cy: P.I64) -> Bool:
  +xs = {Con{ax, Con{bx, Con{cx, {Nil{} : List<&2, P.I64>}}}} : List<&2, P.I64>}
  +ys = {Con{ay, Con{by, Con{cy, {Nil{} : List<&2, P.I64>}}}} : List<&2, P.I64>}
  raster_poly_cov(P.Tup2.get_0(List<&2, P.I64>, List<&2, P.I64>, P.List.split_at(P.I64, xs, {3 : U32})), P.Tup2.get_0(List<&2, P.I64>, List<&2, P.I64>, P.List.split_at(P.I64, ys, {3 : U32})), {P.U64{0, 3} : P.U64}, cov, StrokeGeom.get_w(g), StrokeGeom.get_h(g), row, cross)

def stroke_add_disc.while_exit_146(+i: P.U64, +xs: List<&2, P.I64>, +cx: P.I64, +r: P.I64, +ys: List<&2, P.I64>, +cy: P.I64, +cov: List<&2, P.I64>, +g: StrokeGeom, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>) -> Bool:
  raster_poly_cov(P.Tup2.get_0(List<&2, P.I64>, List<&2, P.I64>, P.List.split_at(P.I64, xs, {32 : U32})), P.Tup2.get_0(List<&2, P.I64>, List<&2, P.I64>, P.List.split_at(P.I64, ys, {32 : U32})), {P.U64{0, 32} : P.U64}, cov, StrokeGeom.get_w(g), StrokeGeom.get_h(g), row, cross)

@unsafe def stroke_add_disc.unpack_147(tup: P.Tup2<P.I64, P.I64>, +xs: List<&2, P.I64>, +i: P.U64, +cx: P.I64, +r: P.I64, +ys: List<&2, P.I64>, +cy: P.I64, +_fuel_145: Nat, +cov: List<&2, P.I64>, +g: StrokeGeom, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>) -> Bool:
  match tup:
    case P.Tup2{+s, +c}:
      +xs = P.List.set_at(P.I64, xs, U32.to_nat(P.U64.to_u32(i)), P.I64.add(cx, M_math2.qmul(r, c)))
      +ys = P.List.set_at(P.I64, ys, U32.to_nat(P.U64.to_u32(i)), P.I64.add(cy, M_math2.qmul(r, s)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      stroke_add_disc.while_145(_fuel_145, P.U64.is_lt(i, {P.U64{0, 32} : P.U64}), i, xs, cx, r, ys, cy, cov, g, row, cross)

@unsafe def stroke_add_disc.while_145(_fuel_145: Nat, _cond: Bool, +i: P.U64, +xs: List<&2, P.I64>, +cx: P.I64, +r: P.I64, +ys: List<&2, P.I64>, +cy: P.I64, +cov: List<&2, P.I64>, +g: StrokeGeom, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>) -> Bool:
  match _fuel_145 _cond:
    case 0n _:
      stroke_add_disc.while_exit_146(i, xs, cx, r, ys, cy, cov, g, row, cross)
    case 1n+_ False{}:
      stroke_add_disc.while_exit_146(i, xs, cx, r, ys, cy, cov, g, row, cross)
    case 1n+_fuel_145 True{}:
      +ang = P.I64.add({P.I64{4294967295, 4294950912} : P.I64}, P.I64.mul(P.I64.from_u64(i), {P.I64{0, 2048} : P.I64}))
      stroke_add_disc.unpack_147(M_math2.sincos_turn(ang), xs, i, cx, r, ys, cy, _fuel_145, cov, g, row, cross)

def stroke_add_disc(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +cx: P.I64, +cy: P.I64, +r: P.I64) -> Bool:
  +xs = P.List.repeat(P.I64, {32 : U32}, {P.I64{0, 0} : P.I64})
  +ys = P.List.repeat(P.I64, {32 : U32}, {P.I64{0, 0} : P.I64})
  +i = {P.U64{0, 0} : P.U64}
  stroke_add_disc.while_145(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 32} : P.U64}), i, xs, cx, r, ys, cy, cov, g, row, cross)

def stroke_join.if_150(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {4294967295 : U32}

def stroke_join.if_151(cond: Bool, +d0y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(d0y)
    case False{}:
      d0y

def stroke_join.if_152(cond: Bool, +d0x: P.I64) -> P.I64:
  match cond:
    case True{}:
      d0x
    case False{}:
      P.I64.neg(d0x)

def stroke_join.if_153(cond: Bool, +d1y: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(d1y)
    case False{}:
      d1y

def stroke_join.if_154(cond: Bool, +d1x: P.I64) -> P.I64:
  match cond:
    case True{}:
      d1x
    case False{}:
      P.I64.neg(d1x)

def stroke_join.if_158(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +vx: P.I64, +vy: P.I64, +o0x: P.I64, +o0y: P.I64, +o1x: P.I64, +o1y: P.I64, +dux: P.I64, +mlen: P.I64, +duy: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_add_tri(cov, row, cross, g, vx, vy, o0x, o0y, o1x, o1y)
    case False{}:
      +mx = P.I64.add(vx, M_math2.qmul(dux, mlen))
      +my = P.I64.add(vy, M_math2.qmul(duy, mlen))
      stroke_add_quad(cov, row, cross, g, vx, vy, o0x, o0y, mx, my, o1x, o1y)

def stroke_join.if_157(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +vx: P.I64, +vy: P.I64, +o0x: P.I64, +o0y: P.I64, +o1x: P.I64, +o1y: P.I64, +dot: P.I64, +dux: P.I64, +duy: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_add_tri(cov, row, cross, g, vx, vy, o0x, o0y, o1x, o1y)
    case False{}:
      +mlen = M_math2.qdiv(StrokeGeom.get_hw(g), dot)
      stroke_join.if_158(P.I64.is_gt(mlen, P.I64.mul({P.I64{0, 4} : P.I64}, StrokeGeom.get_hw(g))), cov, row, cross, g, vx, vy, o0x, o0y, o1x, o1y, dux, mlen, duy)

def stroke_join.if_156(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +vx: P.I64, +vy: P.I64, +o0x: P.I64, +o0y: P.I64, +o1x: P.I64, +o1y: P.I64, +sx: P.I64, +sl: P.I64, +sy: P.I64, +n0x: P.I64, +n0y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_add_tri(cov, row, cross, g, vx, vy, o0x, o0y, o1x, o1y)
    case False{}:
      +dux = M_math2.qdiv(sx, sl)
      +duy = M_math2.qdiv(sy, sl)
      +dot = P.I64.add(M_math2.qmul(dux, n0x), M_math2.qmul(duy, n0y))
      stroke_join.if_157(P.I64.is_lt(dot, {P.I64{0, 6554} : P.I64}), cov, row, cross, g, vx, vy, o0x, o0y, o1x, o1y, dot, dux, duy)

def stroke_join.if_155(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +vx: P.I64, +vy: P.I64, +o0x: P.I64, +o0y: P.I64, +o1x: P.I64, +o1y: P.I64, +n0x: P.I64, +n1x: P.I64, +n0y: P.I64, +n1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_add_tri(cov, row, cross, g, vx, vy, o0x, o0y, o1x, o1y)
    case False{}:
      +sx = P.I64.add(n0x, n1x)
      +sy = P.I64.add(n0y, n1y)
      +sl = M_math2.qsqrt(P.I64.add(M_math2.qmul(sx, sx), M_math2.qmul(sy, sy)))
      stroke_join.if_156(P.I64.is_le(sl, {P.I64{0, 0} : P.I64}), cov, row, cross, g, vx, vy, o0x, o0y, o1x, o1y, sx, sl, sy, n0x, n0y)

def stroke_join.if_149(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +vx: P.I64, +vy: P.I64, +cross_v: P.I64, +d0y: P.I64, +d0x: P.I64, +d1y: P.I64, +d1x: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_add_disc(cov, row, cross, g, vx, vy, StrokeGeom.get_hw(g))
    case False{}:
      +sign = stroke_join.if_150(P.I64.is_gt(cross_v, {P.I64{0, 0} : P.I64}))
      +n0x = stroke_join.if_151(U32.is_gt(sign, {0 : U32}), d0y)
      +n0y = stroke_join.if_152(U32.is_gt(sign, {0 : U32}), d0x)
      +n1x = stroke_join.if_153(U32.is_gt(sign, {0 : U32}), d1y)
      +n1y = stroke_join.if_154(U32.is_gt(sign, {0 : U32}), d1x)
      +o0x = P.I64.add(vx, M_math2.qmul(n0x, StrokeGeom.get_hw(g)))
      +o0y = P.I64.add(vy, M_math2.qmul(n0y, StrokeGeom.get_hw(g)))
      +o1x = P.I64.add(vx, M_math2.qmul(n1x, StrokeGeom.get_hw(g)))
      +o1y = P.I64.add(vy, M_math2.qmul(n1y, StrokeGeom.get_hw(g)))
      stroke_join.if_155(U32.is_eq(StrokeGeom.get_join(g), JOIN_BEVEL()), cov, row, cross, g, vx, vy, o0x, o0y, o1x, o1y, n0x, n1x, n0y, n1y)

def stroke_join.if_148(cond: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +vx: P.I64, +vy: P.I64, +cross_v: P.I64, +d0y: P.I64, +d0x: P.I64, +d1y: P.I64, +d1x: P.I64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      stroke_join.if_149(U32.is_eq(StrokeGeom.get_join(g), JOIN_ROUND()), cov, row, cross, g, vx, vy, cross_v, d0y, d0x, d1y, d1x)

def stroke_join(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +vx: P.I64, +vy: P.I64, +d0x: P.I64, +d0y: P.I64, +d1x: P.I64, +d1y: P.I64) -> Bool:
  +cross_v = P.I64.sub(M_math2.qmul(d0x, d1y), M_math2.qmul(d0y, d1x))
  stroke_join.if_148(P.I64.is_lt(M_math2.abs_i64(cross_v), {P.I64{0, 16} : P.I64}), g, cov, row, cross, vx, vy, cross_v, d0y, d0x, d1y, d1x)

def stroke_piece.if_166(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_165(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_166(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_164(cond: Bool, +end_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_165((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_168(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_167(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_168(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_163(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_164(Bool.not(stroke_add_disc(cov, row, cross, g, p0x, p0y, StrokeGeom.get_hw(g))), end_cap, g, cov, row, cross, p1x, p1y)
    case False{}:
      stroke_piece.if_167((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_162(cond: Bool, +start_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_163((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_172(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_171(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_172(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_170(cond: Bool, +end_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_171((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_174(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_173(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_174(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_169(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_170(Bool.not(stroke_add_disc(cov, row, cross, g, p0x, p0y, StrokeGeom.get_hw(g))), end_cap, g, cov, row, cross, p1x, p1y)
    case False{}:
      stroke_piece.if_173((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_161(cond: Bool, +dy: P.I64, +len: P.I64, +dx: P.I64, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +ax: P.I64, +ay: P.I64, +bx: P.I64, +by: P.I64, +start_cap: Bool, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      +nx = M_math2.qdiv(P.I64.neg(dy), len)
      +ny = M_math2.qdiv(dx, len)
      +ox = M_math2.qmul(nx, StrokeGeom.get_hw(g))
      +oy = M_math2.qmul(ny, StrokeGeom.get_hw(g))
      stroke_piece.if_162(Bool.not(stroke_add_quad(cov, row, cross, g, P.I64.add(ax, ox), P.I64.add(ay, oy), P.I64.add(bx, ox), P.I64.add(by, oy), P.I64.sub(bx, ox), P.I64.sub(by, oy), P.I64.sub(ax, ox), P.I64.sub(ay, oy))), start_cap, g, cov, row, cross, p0x, p0y, end_cap, p1x, p1y)
    case False{}:
      stroke_piece.if_169((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_180(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_179(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_180(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_178(cond: Bool, +end_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_179((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_182(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_181(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_182(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_177(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_178(Bool.not(stroke_add_disc(cov, row, cross, g, p0x, p0y, StrokeGeom.get_hw(g))), end_cap, g, cov, row, cross, p1x, p1y)
    case False{}:
      stroke_piece.if_181((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_176(cond: Bool, +start_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_177((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_186(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_185(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_186(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_184(cond: Bool, +end_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_185((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_188(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_187(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_188(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_183(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_184(Bool.not(stroke_add_disc(cov, row, cross, g, p0x, p0y, StrokeGeom.get_hw(g))), end_cap, g, cov, row, cross, p1x, p1y)
    case False{}:
      stroke_piece.if_187((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_175(cond: Bool, +dy: P.I64, +len: P.I64, +dx: P.I64, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +ax: P.I64, +ay: P.I64, +bx: P.I64, +by: P.I64, +start_cap: Bool, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      +nx = M_math2.qdiv(P.I64.neg(dy), len)
      +ny = M_math2.qdiv(dx, len)
      +ox = M_math2.qmul(nx, StrokeGeom.get_hw(g))
      +oy = M_math2.qmul(ny, StrokeGeom.get_hw(g))
      stroke_piece.if_176(Bool.not(stroke_add_quad(cov, row, cross, g, P.I64.add(ax, ox), P.I64.add(ay, oy), P.I64.add(bx, ox), P.I64.add(by, oy), P.I64.sub(bx, ox), P.I64.sub(by, oy), P.I64.sub(ax, ox), P.I64.sub(ay, oy))), start_cap, g, cov, row, cross, p0x, p0y, end_cap, p1x, p1y)
    case False{}:
      stroke_piece.if_183((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_160(cond: Bool, +bx: P.I64, +play: Play, +g: StrokeGeom, +by: P.I64, +ax: P.I64, +ay: P.I64, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +start_cap: Bool, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      +bx = P.I64.add(bx, M_math2.qmul(Play.get_ux(play), StrokeGeom.get_hw(g)))
      +by = P.I64.add(by, M_math2.qmul(Play.get_uy(play), StrokeGeom.get_hw(g)))
      +dx = P.I64.sub(bx, ax)
      +dy = P.I64.sub(by, ay)
      +len = M_math2.qsqrt(P.I64.add(M_math2.qmul(dx, dx), M_math2.qmul(dy, dy)))
      stroke_piece.if_161(P.I64.is_gt(len, {P.I64{0, 0} : P.I64}), dy, len, dx, g, cov, row, cross, ax, ay, bx, by, start_cap, p0x, p0y, end_cap, p1x, p1y)
    case False{}:
      +dx = P.I64.sub(bx, ax)
      +dy = P.I64.sub(by, ay)
      +len = M_math2.qsqrt(P.I64.add(M_math2.qmul(dx, dx), M_math2.qmul(dy, dy)))
      stroke_piece.if_175(P.I64.is_gt(len, {P.I64{0, 0} : P.I64}), dy, len, dx, g, cov, row, cross, ax, ay, bx, by, start_cap, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_195(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_194(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_195(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_193(cond: Bool, +end_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_194((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_197(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_196(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_197(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_192(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_193(Bool.not(stroke_add_disc(cov, row, cross, g, p0x, p0y, StrokeGeom.get_hw(g))), end_cap, g, cov, row, cross, p1x, p1y)
    case False{}:
      stroke_piece.if_196((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_191(cond: Bool, +start_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_192((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_201(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_200(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_201(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_199(cond: Bool, +end_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_200((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_203(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_202(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_203(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_198(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_199(Bool.not(stroke_add_disc(cov, row, cross, g, p0x, p0y, StrokeGeom.get_hw(g))), end_cap, g, cov, row, cross, p1x, p1y)
    case False{}:
      stroke_piece.if_202((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_190(cond: Bool, +dy: P.I64, +len: P.I64, +dx: P.I64, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +ax: P.I64, +ay: P.I64, +bx: P.I64, +by: P.I64, +start_cap: Bool, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      +nx = M_math2.qdiv(P.I64.neg(dy), len)
      +ny = M_math2.qdiv(dx, len)
      +ox = M_math2.qmul(nx, StrokeGeom.get_hw(g))
      +oy = M_math2.qmul(ny, StrokeGeom.get_hw(g))
      stroke_piece.if_191(Bool.not(stroke_add_quad(cov, row, cross, g, P.I64.add(ax, ox), P.I64.add(ay, oy), P.I64.add(bx, ox), P.I64.add(by, oy), P.I64.sub(bx, ox), P.I64.sub(by, oy), P.I64.sub(ax, ox), P.I64.sub(ay, oy))), start_cap, g, cov, row, cross, p0x, p0y, end_cap, p1x, p1y)
    case False{}:
      stroke_piece.if_198((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_209(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_208(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_209(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_207(cond: Bool, +end_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_208((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_211(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_210(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_211(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_206(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_207(Bool.not(stroke_add_disc(cov, row, cross, g, p0x, p0y, StrokeGeom.get_hw(g))), end_cap, g, cov, row, cross, p1x, p1y)
    case False{}:
      stroke_piece.if_210((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_205(cond: Bool, +start_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_206((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_215(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_214(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_215(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_213(cond: Bool, +end_cap: Bool, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece.if_214((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_217(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def stroke_piece.if_216(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_217(Bool.not(stroke_add_disc(cov, row, cross, g, p1x, p1y, StrokeGeom.get_hw(g))))
    case False{}:
      {True{} : Bool}

def stroke_piece.if_212(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      stroke_piece.if_213(Bool.not(stroke_add_disc(cov, row, cross, g, p0x, p0y, StrokeGeom.get_hw(g))), end_cap, g, cov, row, cross, p1x, p1y)
    case False{}:
      stroke_piece.if_216((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p1x, p1y)

def stroke_piece.if_204(cond: Bool, +dy: P.I64, +len: P.I64, +dx: P.I64, +g: StrokeGeom, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +ax: P.I64, +ay: P.I64, +bx: P.I64, +by: P.I64, +start_cap: Bool, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      +nx = M_math2.qdiv(P.I64.neg(dy), len)
      +ny = M_math2.qdiv(dx, len)
      +ox = M_math2.qmul(nx, StrokeGeom.get_hw(g))
      +oy = M_math2.qmul(ny, StrokeGeom.get_hw(g))
      stroke_piece.if_205(Bool.not(stroke_add_quad(cov, row, cross, g, P.I64.add(ax, ox), P.I64.add(ay, oy), P.I64.add(bx, ox), P.I64.add(by, oy), P.I64.sub(bx, ox), P.I64.sub(by, oy), P.I64.sub(ax, ox), P.I64.sub(ay, oy))), start_cap, g, cov, row, cross, p0x, p0y, end_cap, p1x, p1y)
    case False{}:
      stroke_piece.if_212((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_ROUND())), cov, row, cross, g, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_189(cond: Bool, +bx: P.I64, +play: Play, +g: StrokeGeom, +by: P.I64, +ax: P.I64, +ay: P.I64, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +start_cap: Bool, +p0x: P.I64, +p0y: P.I64, +end_cap: Bool, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      +bx = P.I64.add(bx, M_math2.qmul(Play.get_ux(play), StrokeGeom.get_hw(g)))
      +by = P.I64.add(by, M_math2.qmul(Play.get_uy(play), StrokeGeom.get_hw(g)))
      +dx = P.I64.sub(bx, ax)
      +dy = P.I64.sub(by, ay)
      +len = M_math2.qsqrt(P.I64.add(M_math2.qmul(dx, dx), M_math2.qmul(dy, dy)))
      stroke_piece.if_190(P.I64.is_gt(len, {P.I64{0, 0} : P.I64}), dy, len, dx, g, cov, row, cross, ax, ay, bx, by, start_cap, p0x, p0y, end_cap, p1x, p1y)
    case False{}:
      +dx = P.I64.sub(bx, ax)
      +dy = P.I64.sub(by, ay)
      +len = M_math2.qsqrt(P.I64.add(M_math2.qmul(dx, dx), M_math2.qmul(dy, dy)))
      stroke_piece.if_204(P.I64.is_gt(len, {P.I64{0, 0} : P.I64}), dy, len, dx, g, cov, row, cross, ax, ay, bx, by, start_cap, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece.if_159(cond: Bool, +ax: P.I64, +play: Play, +g: StrokeGeom, +ay: P.I64, +end_cap: Bool, +bx: P.I64, +by: P.I64, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +start_cap: Bool, +p0x: P.I64, +p0y: P.I64, +p1x: P.I64, +p1y: P.I64) -> Bool:
  match cond:
    case True{}:
      +ax = P.I64.sub(ax, M_math2.qmul(Play.get_ux(play), StrokeGeom.get_hw(g)))
      +ay = P.I64.sub(ay, M_math2.qmul(Play.get_uy(play), StrokeGeom.get_hw(g)))
      stroke_piece.if_160((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_SQUARE())), bx, play, g, by, ax, ay, cov, row, cross, start_cap, p0x, p0y, end_cap, p1x, p1y)
    case False{}:
      stroke_piece.if_189((end_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_SQUARE())), bx, play, g, by, ax, ay, cov, row, cross, start_cap, p0x, p0y, end_cap, p1x, p1y)

def stroke_piece(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +play: Play, +p0x: P.I64, +p0y: P.I64, +p1x: P.I64, +p1y: P.I64, +start_cap: Bool, +end_cap: Bool) -> Bool:
  +ax = p0x
  +ay = p0y
  +bx = p1x
  +by = p1y
  stroke_piece.if_159((start_cap && U32.is_eq(StrokeGeom.get_cap(g), CAP_SQUARE())), ax, play, g, ay, end_cap, bx, by, cov, row, cross, start_cap, p0x, p0y, p1x, p1y)

def play_from_seg.if_218(cond: Bool, +s: M_measure2.Seg2, +len: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_math2.qdiv(P.I64.sub(M_measure2.Seg2.get_x1(s), M_measure2.Seg2.get_x0(s)), len)
    case False{}:
      {P.I64{0, 0} : P.I64}

def play_from_seg.if_219(cond: Bool, +s: M_measure2.Seg2, +len: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_math2.qdiv(P.I64.sub(M_measure2.Seg2.get_y1(s), M_measure2.Seg2.get_y0(s)), len)
    case False{}:
      {P.I64{0, 0} : P.I64}

def play_from_seg(+s: M_measure2.Seg2) -> Play:
  +len = M_measure2.seg_len(M_measure2.Seg2.get_x0(s), M_measure2.Seg2.get_y0(s), M_measure2.Seg2.get_x1(s), M_measure2.Seg2.get_y1(s))
  +ux = play_from_seg.if_218(P.I64.is_gt(len, {P.I64{0, 0} : P.I64}), s, len)
  +uy = play_from_seg.if_219(P.I64.is_gt(len, {P.I64{0, 0} : P.I64}), s, len)
  {Play{M_measure2.Seg2.get_x0(s), M_measure2.Seg2.get_y0(s), M_measure2.Seg2.get_x1(s), M_measure2.Seg2.get_y1(s), len, ux, uy} : Play}

def play_point.if_221(cond: Bool, +pl: Play, +pos: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{Play.get_x1(pl), Play.get_y1(pl)}
    case False{}:
      +t = P.I64.div(P.I64.mul(pos, M_math2.SCALE_Q16()), Play.get_len(pl))
      P.Tup2{P.I64.add(Play.get_x0(pl), M_math2.qmul(P.I64.sub(Play.get_x1(pl), Play.get_x0(pl)), t)), P.I64.add(Play.get_y0(pl), M_math2.qmul(P.I64.sub(Play.get_y1(pl), Play.get_y0(pl)), t))}

def play_point.if_220(cond: Bool, +pl: Play, +pos: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{Play.get_x0(pl), Play.get_y0(pl)}
    case False{}:
      play_point.if_221((P.I64.is_ge(pos, Play.get_len(pl)) || P.I64.is_le(Play.get_len(pl), {P.I64{0, 0} : P.I64})), pl, pos)

def play_point(+pl: Play, +pos: P.I64) -> P.Tup2<P.I64, P.I64>:
  play_point.if_220(P.I64.is_le(pos, {P.I64{0, 0} : P.I64}), pl, pos)

def last_nonzero_seg.while_exit_223(+k: P.U64, +start: P.U64, +segs: List<&2, M_measure2.Seg2>, +end: P.U64) -> P.U64:
  end

@unsafe def last_nonzero_seg.if_224(cond: Bool, +k: P.U64, +start: P.U64, +_fuel_222: Nat, +segs: List<&2, M_measure2.Seg2>, +end: P.U64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      last_nonzero_seg.while_222(_fuel_222, P.U64.is_gt(k, start), k, start, segs, end)

@unsafe def last_nonzero_seg.while_222(_fuel_222: Nat, _cond: Bool, +k: P.U64, +start: P.U64, +segs: List<&2, M_measure2.Seg2>, +end: P.U64) -> P.U64:
  match _fuel_222 _cond:
    case 0n _:
      last_nonzero_seg.while_exit_223(k, start, segs, end)
    case 1n+_ False{}:
      last_nonzero_seg.while_exit_223(k, start, segs, end)
    case 1n+_fuel_222 True{}:
      +k = P.U64.sub(k, {P.U64{0, 1} : P.U64})
      +s = P.List.get_or(M_measure2.Seg2, segs, U32.to_nat(P.U64.to_u32(k)), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2})
      last_nonzero_seg.if_224((P.I64.is_ne(M_measure2.Seg2.get_x1(s), M_measure2.Seg2.get_x0(s)) || P.I64.is_ne(M_measure2.Seg2.get_y1(s), M_measure2.Seg2.get_y0(s))), k, start, _fuel_222, segs, end)

def last_nonzero_seg(+segs: List<&2, M_measure2.Seg2>, +start: P.U64, +end: P.U64) -> P.U64:
  +k = end
  last_nonzero_seg.while_222(U32.to_nat(65536), P.U64.is_gt(k, start), k, start, segs, end)

def stroke_solid_subpath.while_exit_227(+i: P.U64, +end: P.U64, +segs: List<&2, M_measure2.Seg2>, +has_prev: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +pux: P.I64, +puy: P.I64, +last: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def stroke_solid_subpath.if_231(cond: Bool, +pux: P.I64, +pl: Play, +puy: P.I64, +has_prev: Bool, +i: P.U64, +end: P.U64, +_fuel_226: Nat, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +last: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +pux = Play.get_ux(pl)
      +puy = Play.get_uy(pl)
      +has_prev = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      stroke_solid_subpath.while_226(_fuel_226, P.U64.is_lt(i, end), i, end, segs, has_prev, cov, row, cross, g, pux, puy, last)

def stroke_solid_subpath.if_230(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +pl: Play, +has_prev: Bool, +i: P.U64, +last: P.U64, +pux: P.I64, +puy: P.I64, +end: P.U64, +_fuel_226: Nat, +segs: List<&2, M_measure2.Seg2>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_solid_subpath.if_231(Bool.not(stroke_piece(cov, row, cross, g, pl, Play.get_x0(pl), Play.get_y0(pl), Play.get_x1(pl), Play.get_y1(pl), Bool.not(has_prev), P.U64.is_eq(i, last))), pux, pl, puy, has_prev, i, end, _fuel_226, segs, cov, row, cross, g, last)

@unsafe def stroke_solid_subpath.if_232(cond: Bool, +pux: P.I64, +pl: Play, +puy: P.I64, +has_prev: Bool, +i: P.U64, +end: P.U64, +_fuel_226: Nat, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +last: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +pux = Play.get_ux(pl)
      +puy = Play.get_uy(pl)
      +has_prev = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      stroke_solid_subpath.while_226(_fuel_226, P.U64.is_lt(i, end), i, end, segs, has_prev, cov, row, cross, g, pux, puy, last)

def stroke_solid_subpath.if_229(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +pl: Play, +pux: P.I64, +puy: P.I64, +has_prev: Bool, +i: P.U64, +last: P.U64, +end: P.U64, +_fuel_226: Nat, +segs: List<&2, M_measure2.Seg2>) -> Bool:
  match cond:
    case True{}:
      stroke_solid_subpath.if_230(Bool.not(stroke_join(cov, row, cross, g, Play.get_x0(pl), Play.get_y0(pl), pux, puy, Play.get_ux(pl), Play.get_uy(pl))), cov, row, cross, g, pl, has_prev, i, last, pux, puy, end, _fuel_226, segs)
    case False{}:
      stroke_solid_subpath.if_232(Bool.not(stroke_piece(cov, row, cross, g, pl, Play.get_x0(pl), Play.get_y0(pl), Play.get_x1(pl), Play.get_y1(pl), Bool.not(has_prev), P.U64.is_eq(i, last))), pux, pl, puy, has_prev, i, end, _fuel_226, segs, cov, row, cross, g, last)

@unsafe def stroke_solid_subpath.if_228(cond: Bool, +has_prev: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +pl: Play, +pux: P.I64, +puy: P.I64, +i: P.U64, +last: P.U64, +end: P.U64, +_fuel_226: Nat, +segs: List<&2, M_measure2.Seg2>) -> Bool:
  match cond:
    case True{}:
      stroke_solid_subpath.if_229(has_prev, cov, row, cross, g, pl, pux, puy, has_prev, i, last, end, _fuel_226, segs)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      stroke_solid_subpath.while_226(_fuel_226, P.U64.is_lt(i, end), i, end, segs, has_prev, cov, row, cross, g, pux, puy, last)

@unsafe def stroke_solid_subpath.while_226(_fuel_226: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +segs: List<&2, M_measure2.Seg2>, +has_prev: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +pux: P.I64, +puy: P.I64, +last: P.U64) -> Bool:
  match _fuel_226 _cond:
    case 0n _:
      stroke_solid_subpath.while_exit_227(i, end, segs, has_prev, cov, row, cross, g, pux, puy, last)
    case 1n+_ False{}:
      stroke_solid_subpath.while_exit_227(i, end, segs, has_prev, cov, row, cross, g, pux, puy, last)
    case 1n+_fuel_226 True{}:
      +pl = play_from_seg(P.List.get_or(M_measure2.Seg2, segs, U32.to_nat(P.U64.to_u32(i)), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2}))
      stroke_solid_subpath.if_228(P.I64.is_gt(Play.get_len(pl), {P.I64{0, 0} : P.I64}), has_prev, cov, row, cross, g, pl, pux, puy, i, last, end, _fuel_226, segs)

def stroke_solid_subpath.if_225(cond: Bool, +start: P.U64, +end: P.U64, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +last: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +has_prev = {False{} : Bool}
      +pux = {P.I64{0, 0} : P.I64}
      +puy = {P.I64{0, 0} : P.I64}
      +i = start
      stroke_solid_subpath.while_226(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, segs, has_prev, cov, row, cross, g, pux, puy, last)

def stroke_solid_subpath(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +segs: List<&2, M_measure2.Seg2>, +start: P.U64, +end: P.U64) -> Bool:
  +last = last_nonzero_seg(segs, start, end)
  stroke_solid_subpath.if_225(P.U64.is_ge(last, end), start, end, segs, cov, row, cross, g, last)

def dash_active.if_233(cond: Bool, +dashes: List<&2, P.I64>, +count: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(P.I64, dashes))
    case False{}:
      count

def dash_active.while_exit_235(+i: P.U64, +n: P.U64, +dashes: List<&2, P.I64>) -> Bool:
  {False{} : Bool}

@unsafe def dash_active.if_236(cond: Bool, +i: P.U64, +n: P.U64, +_fuel_234: Nat, +dashes: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      dash_active.while_234(_fuel_234, P.U64.is_lt(i, n), i, n, dashes)

@unsafe def dash_active.while_234(_fuel_234: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +dashes: List<&2, P.I64>) -> Bool:
  match _fuel_234 _cond:
    case 0n _:
      dash_active.while_exit_235(i, n, dashes)
    case 1n+_ False{}:
      dash_active.while_exit_235(i, n, dashes)
    case 1n+_fuel_234 True{}:
      dash_active.if_236(P.I64.is_gt(P.List.get_i64(dashes, P.U64.to_u32(i)), {P.I64{0, 0} : P.I64}), i, n, _fuel_234, dashes)

def dash_active(+dashes: List<&2, P.I64>, +count: P.U64) -> Bool:
  +n = dash_active.if_233(P.U64.is_gt(count, P.U64.from_u32(P.List.len_u32(P.I64, dashes))), dashes, count)
  +i = {P.U64{0, 0} : P.U64}
  dash_active.while_234(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, dashes)

def dash_next_idx.while_exit_240(+tries: P.U64, +count: P.U64, +dashes: List<&2, P.I64>, +idx: P.U64) -> P.Tup2<P.U64, Bool>:
  P.Tup2{{P.U64{0, 0} : P.U64}, {False{} : Bool}}

@unsafe def dash_next_idx.if_242(cond: Bool, +idx: P.U64, +tries: P.U64, +count: P.U64, +_fuel_239: Nat, +dashes: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      +idx = {P.U64{0, 0} : P.U64}
      +tries = P.U64.add(tries, {P.U64{0, 1} : P.U64})
      dash_next_idx.while_239(_fuel_239, P.U64.is_lt(tries, count), tries, count, dashes, idx)
    case False{}:
      +tries = P.U64.add(tries, {P.U64{0, 1} : P.U64})
      dash_next_idx.while_239(_fuel_239, P.U64.is_lt(tries, count), tries, count, dashes, idx)

def dash_next_idx.if_241(cond: Bool, +idx: P.U64, +count: P.U64, +tries: P.U64, +_fuel_239: Nat, +dashes: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{idx, {True{} : Bool}}
    case False{}:
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      dash_next_idx.if_242(P.U64.is_ge(idx, count), idx, tries, count, _fuel_239, dashes)

@unsafe def dash_next_idx.while_239(_fuel_239: Nat, _cond: Bool, +tries: P.U64, +count: P.U64, +dashes: List<&2, P.I64>, +idx: P.U64) -> P.Tup2<P.U64, Bool>:
  match _fuel_239 _cond:
    case 0n _:
      dash_next_idx.while_exit_240(tries, count, dashes, idx)
    case 1n+_ False{}:
      dash_next_idx.while_exit_240(tries, count, dashes, idx)
    case 1n+_fuel_239 True{}:
      dash_next_idx.if_241(P.I64.is_gt(P.List.get_i64(dashes, P.U64.to_u32(idx)), {P.I64{0, 0} : P.I64}), idx, count, tries, _fuel_239, dashes)

def dash_next_idx.while_exit_244(+tries: P.U64, +count: P.U64, +dashes: List<&2, P.I64>, +idx: P.U64) -> P.Tup2<P.U64, Bool>:
  P.Tup2{{P.U64{0, 0} : P.U64}, {False{} : Bool}}

@unsafe def dash_next_idx.if_246(cond: Bool, +idx: P.U64, +tries: P.U64, +count: P.U64, +_fuel_243: Nat, +dashes: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      +idx = {P.U64{0, 0} : P.U64}
      +tries = P.U64.add(tries, {P.U64{0, 1} : P.U64})
      dash_next_idx.while_243(_fuel_243, P.U64.is_lt(tries, count), tries, count, dashes, idx)
    case False{}:
      +tries = P.U64.add(tries, {P.U64{0, 1} : P.U64})
      dash_next_idx.while_243(_fuel_243, P.U64.is_lt(tries, count), tries, count, dashes, idx)

def dash_next_idx.if_245(cond: Bool, +idx: P.U64, +count: P.U64, +tries: P.U64, +_fuel_243: Nat, +dashes: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{idx, {True{} : Bool}}
    case False{}:
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      dash_next_idx.if_246(P.U64.is_ge(idx, count), idx, tries, count, _fuel_243, dashes)

@unsafe def dash_next_idx.while_243(_fuel_243: Nat, _cond: Bool, +tries: P.U64, +count: P.U64, +dashes: List<&2, P.I64>, +idx: P.U64) -> P.Tup2<P.U64, Bool>:
  match _fuel_243 _cond:
    case 0n _:
      dash_next_idx.while_exit_244(tries, count, dashes, idx)
    case 1n+_ False{}:
      dash_next_idx.while_exit_244(tries, count, dashes, idx)
    case 1n+_fuel_243 True{}:
      dash_next_idx.if_245(P.I64.is_gt(P.List.get_i64(dashes, P.U64.to_u32(idx)), {P.I64{0, 0} : P.I64}), idx, count, tries, _fuel_243, dashes)

def dash_next_idx.if_238(cond: Bool, +idx: P.U64, +count: P.U64, +dashes: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      +idx = {P.U64{0, 0} : P.U64}
      +tries = {P.U64{0, 0} : P.U64}
      dash_next_idx.while_239(U32.to_nat(65536), P.U64.is_lt(tries, count), tries, count, dashes, idx)
    case False{}:
      +tries = {P.U64{0, 0} : P.U64}
      dash_next_idx.while_243(U32.to_nat(65536), P.U64.is_lt(tries, count), tries, count, dashes, idx)

def dash_next_idx.if_237(cond: Bool, +after: P.U64, +count: P.U64, +dashes: List<&2, P.I64>) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.U64{0, 0} : P.U64}, {False{} : Bool}}
    case False{}:
      +idx = P.U64.add(after, {P.U64{0, 1} : P.U64})
      dash_next_idx.if_238(P.U64.is_ge(idx, count), idx, count, dashes)

def dash_next_idx(+dashes: List<&2, P.I64>, +count: P.U64, +after: P.U64) -> P.Tup2<P.U64, Bool>:
  dash_next_idx.if_237((P.U64.is_eq(count, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(count, P.U64.from_u32(P.List.len_u32(P.I64, dashes)))), after, count, dashes)

def dash_init.if_247(cond: Bool, +dashes: List<&2, P.I64>, +count: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(P.I64, dashes))
    case False{}:
      count

def dash_init.while_exit_256(+pos: P.I64, +steps: P.U64, +n: P.U64, +rem: P.I64, +dashes: List<&2, P.I64>, +idx: P.U64) -> DashState:
  {DashState{idx, rem, {True{} : Bool}} : DashState}

@unsafe def dash_init.if_259(cond: Bool, +idx: P.U64, +ni: P.U64, +rem: P.I64, +dashes: List<&2, P.I64>, +steps: P.U64, +pos: P.I64, +n: P.U64, +_fuel_255: Nat) -> DashState:
  match cond:
    case True{}:
      {DashState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : DashState}
    case False{}:
      +idx = ni
      +rem = P.List.get_i64(dashes, P.U64.to_u32(idx))
      +steps = P.U64.add(steps, {P.U64{0, 1} : P.U64})
      dash_init.while_255(_fuel_255, (P.I64.is_gt(pos, {P.I64{0, 0} : P.I64}) && P.U64.is_lt(steps, P.U64.add(P.U64.mul(n, {P.U64{0, 2} : P.U64}), {P.U64{0, 16} : P.U64}))), pos, steps, n, rem, dashes, idx)

def dash_init.unpack_258(tup: P.Tup2<P.U64, Bool>, +idx: P.U64, +rem: P.I64, +dashes: List<&2, P.I64>, +steps: P.U64, +pos: P.I64, +n: P.U64, +_fuel_255: Nat) -> DashState:
  match tup:
    case P.Tup2{+ni, +ok}:
      dash_init.if_259(Bool.not(ok), idx, ni, rem, dashes, steps, pos, n, _fuel_255)

@unsafe def dash_init.if_257(cond: Bool, +rem: P.I64, +pos: P.I64, +steps: P.U64, +n: P.U64, +_fuel_255: Nat, +dashes: List<&2, P.I64>, +idx: P.U64) -> DashState:
  match cond:
    case True{}:
      +rem = P.I64.sub(rem, pos)
      +pos = {P.I64{0, 0} : P.I64}
      +steps = P.U64.add(steps, {P.U64{0, 1} : P.U64})
      dash_init.while_255(_fuel_255, (P.I64.is_gt(pos, {P.I64{0, 0} : P.I64}) && P.U64.is_lt(steps, P.U64.add(P.U64.mul(n, {P.U64{0, 2} : P.U64}), {P.U64{0, 16} : P.U64}))), pos, steps, n, rem, dashes, idx)
    case False{}:
      +pos = P.I64.sub(pos, rem)
      dash_init.unpack_258(dash_next_idx(dashes, n, idx), idx, rem, dashes, steps, pos, n, _fuel_255)

@unsafe def dash_init.while_255(_fuel_255: Nat, _cond: Bool, +pos: P.I64, +steps: P.U64, +n: P.U64, +rem: P.I64, +dashes: List<&2, P.I64>, +idx: P.U64) -> DashState:
  match _fuel_255 _cond:
    case 0n _:
      dash_init.while_exit_256(pos, steps, n, rem, dashes, idx)
    case 1n+_ False{}:
      dash_init.while_exit_256(pos, steps, n, rem, dashes, idx)
    case 1n+_fuel_255 True{}:
      dash_init.if_257(P.I64.is_lt(pos, rem), rem, pos, steps, n, _fuel_255, dashes, idx)

def dash_init.while_exit_261(+pos: P.I64, +steps: P.U64, +n: P.U64, +rem: P.I64, +dashes: List<&2, P.I64>, +idx: P.U64) -> DashState:
  {DashState{idx, rem, {True{} : Bool}} : DashState}

@unsafe def dash_init.if_264(cond: Bool, +idx: P.U64, +ni: P.U64, +rem: P.I64, +dashes: List<&2, P.I64>, +steps: P.U64, +pos: P.I64, +n: P.U64, +_fuel_260: Nat) -> DashState:
  match cond:
    case True{}:
      {DashState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : DashState}
    case False{}:
      +idx = ni
      +rem = P.List.get_i64(dashes, P.U64.to_u32(idx))
      +steps = P.U64.add(steps, {P.U64{0, 1} : P.U64})
      dash_init.while_260(_fuel_260, (P.I64.is_gt(pos, {P.I64{0, 0} : P.I64}) && P.U64.is_lt(steps, P.U64.add(P.U64.mul(n, {P.U64{0, 2} : P.U64}), {P.U64{0, 16} : P.U64}))), pos, steps, n, rem, dashes, idx)

def dash_init.unpack_263(tup: P.Tup2<P.U64, Bool>, +idx: P.U64, +rem: P.I64, +dashes: List<&2, P.I64>, +steps: P.U64, +pos: P.I64, +n: P.U64, +_fuel_260: Nat) -> DashState:
  match tup:
    case P.Tup2{+ni, +ok}:
      dash_init.if_264(Bool.not(ok), idx, ni, rem, dashes, steps, pos, n, _fuel_260)

@unsafe def dash_init.if_262(cond: Bool, +rem: P.I64, +pos: P.I64, +steps: P.U64, +n: P.U64, +_fuel_260: Nat, +dashes: List<&2, P.I64>, +idx: P.U64) -> DashState:
  match cond:
    case True{}:
      +rem = P.I64.sub(rem, pos)
      +pos = {P.I64{0, 0} : P.I64}
      +steps = P.U64.add(steps, {P.U64{0, 1} : P.U64})
      dash_init.while_260(_fuel_260, (P.I64.is_gt(pos, {P.I64{0, 0} : P.I64}) && P.U64.is_lt(steps, P.U64.add(P.U64.mul(n, {P.U64{0, 2} : P.U64}), {P.U64{0, 16} : P.U64}))), pos, steps, n, rem, dashes, idx)
    case False{}:
      +pos = P.I64.sub(pos, rem)
      dash_init.unpack_263(dash_next_idx(dashes, n, idx), idx, rem, dashes, steps, pos, n, _fuel_260)

@unsafe def dash_init.while_260(_fuel_260: Nat, _cond: Bool, +pos: P.I64, +steps: P.U64, +n: P.U64, +rem: P.I64, +dashes: List<&2, P.I64>, +idx: P.U64) -> DashState:
  match _fuel_260 _cond:
    case 0n _:
      dash_init.while_exit_261(pos, steps, n, rem, dashes, idx)
    case 1n+_ False{}:
      dash_init.while_exit_261(pos, steps, n, rem, dashes, idx)
    case 1n+_fuel_260 True{}:
      dash_init.if_262(P.I64.is_lt(pos, rem), rem, pos, steps, n, _fuel_260, dashes, idx)

def dash_init.if_254(cond: Bool, +pos: P.I64, +period: P.I64, +dashes: List<&2, P.I64>, +idx: P.U64, +n: P.U64) -> DashState:
  match cond:
    case True{}:
      +pos = P.I64.add(pos, period)
      +rem = P.List.get_i64(dashes, P.U64.to_u32(idx))
      +steps = {P.U64{0, 0} : P.U64}
      dash_init.while_255(U32.to_nat(65536), (P.I64.is_gt(pos, {P.I64{0, 0} : P.I64}) && P.U64.is_lt(steps, P.U64.add(P.U64.mul(n, {P.U64{0, 2} : P.U64}), {P.U64{0, 16} : P.U64}))), pos, steps, n, rem, dashes, idx)
    case False{}:
      +rem = P.List.get_i64(dashes, P.U64.to_u32(idx))
      +steps = {P.U64{0, 0} : P.U64}
      dash_init.while_260(U32.to_nat(65536), (P.I64.is_gt(pos, {P.I64{0, 0} : P.I64}) && P.U64.is_lt(steps, P.U64.add(P.U64.mul(n, {P.U64{0, 2} : P.U64}), {P.U64{0, 16} : P.U64}))), pos, steps, n, rem, dashes, idx)

def dash_init.if_253(cond: Bool, +offset_q16: P.I64, +period: P.I64, +dashes: List<&2, P.I64>, +idx: P.U64, +n: P.U64) -> DashState:
  match cond:
    case True{}:
      {DashState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : DashState}
    case False{}:
      +pos = P.I64.mod(offset_q16, period)
      dash_init.if_254(P.I64.is_lt(pos, {P.I64{0, 0} : P.I64}), pos, period, dashes, idx, n)

def dash_init.while_exit_252(+i: P.U64, +n: P.U64, +dashes: List<&2, P.I64>, +period: P.I64, +offset_q16: P.I64, +idx: P.U64) -> DashState:
  dash_init.if_253(P.I64.is_le(period, {P.I64{0, 0} : P.I64}), offset_q16, period, dashes, idx, n)

@unsafe def dash_init.if_265(cond: Bool, +period: P.I64, +dashes: List<&2, P.I64>, +i: P.U64, +n: P.U64, +_fuel_251: Nat, +offset_q16: P.I64, +idx: P.U64) -> DashState:
  match cond:
    case True{}:
      +period = P.I64.add(period, P.List.get_i64(dashes, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      dash_init.while_251(_fuel_251, P.U64.is_lt(i, n), i, n, dashes, period, offset_q16, idx)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      dash_init.while_251(_fuel_251, P.U64.is_lt(i, n), i, n, dashes, period, offset_q16, idx)

@unsafe def dash_init.while_251(_fuel_251: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +dashes: List<&2, P.I64>, +period: P.I64, +offset_q16: P.I64, +idx: P.U64) -> DashState:
  match _fuel_251 _cond:
    case 0n _:
      dash_init.while_exit_252(i, n, dashes, period, offset_q16, idx)
    case 1n+_ False{}:
      dash_init.while_exit_252(i, n, dashes, period, offset_q16, idx)
    case 1n+_fuel_251 True{}:
      dash_init.if_265(P.I64.is_gt(P.List.get_i64(dashes, P.U64.to_u32(i)), {P.I64{0, 0} : P.I64}), period, dashes, i, n, _fuel_251, offset_q16, idx)

def dash_init.if_250(cond: Bool, +n: P.U64, +dashes: List<&2, P.I64>, +offset_q16: P.I64, +idx: P.U64) -> DashState:
  match cond:
    case True{}:
      {DashState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : DashState}
    case False{}:
      +period = {P.I64{0, 0} : P.I64}
      +i = {P.U64{0, 0} : P.U64}
      dash_init.while_251(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, dashes, period, offset_q16, idx)

def dash_init.unpack_249(tup: P.Tup2<P.U64, Bool>, +n: P.U64, +dashes: List<&2, P.I64>, +offset_q16: P.I64) -> DashState:
  match tup:
    case P.Tup2{+idx, +ok0}:
      dash_init.if_250(Bool.not(ok0), n, dashes, offset_q16, idx)

def dash_init.if_248(cond: Bool, +dashes: List<&2, P.I64>, +n: P.U64, +offset_q16: P.I64) -> DashState:
  match cond:
    case True{}:
      {DashState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : DashState}
    case False{}:
      dash_init.unpack_249(dash_next_idx(dashes, n, P.U64.sub(n, {P.U64{0, 1} : P.U64})), n, dashes, offset_q16)

def dash_init(+dashes: List<&2, P.I64>, +count: P.U64, +offset_q16: P.I64) -> DashState:
  +n = dash_init.if_247(P.U64.is_gt(count, P.U64.from_u32(P.List.len_u32(P.I64, dashes))), dashes, count)
  dash_init.if_248((P.U64.is_eq(n, {P.U64{0, 0} : P.U64}) || Bool.not(dash_active(dashes, n))), dashes, n, offset_q16)

def dash_ready.if_268(cond: Bool, +ds: DashState, +ni: P.U64, +dashes: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def dash_ready.unpack_267(tup: P.Tup2<P.U64, Bool>, +ds: DashState, +dashes: List<&2, P.I64>) -> Bool:
  match tup:
    case P.Tup2{+ni, +ok}:
      dash_ready.if_268(Bool.not(ok), ds, ni, dashes)

def dash_ready.if_266(cond: Bool, +dashes: List<&2, P.I64>, +count: P.U64, +ds: DashState) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      dash_ready.unpack_267(dash_next_idx(dashes, count, DashState.get_idx(ds)), ds, dashes)

def dash_ready(+dashes: List<&2, P.I64>, +count: P.U64, +ds: DashState) -> Bool:
  dash_ready.if_266(P.I64.is_gt(DashState.get_rem(ds), {P.I64{0, 0} : P.I64}), dashes, count, ds)

def stroke_dash_piece.if_272(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +pl: Play, +p0x: P.I64, +p0y: P.I64, +p1x: P.I64, +p1y: P.I64, +start_cont: Bool, +end_cont: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_piece(cov, row, cross, g, pl, p0x, p0y, p1x, p1y, Bool.not(start_cont), Bool.not(end_cont))

def stroke_dash_piece.if_271(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +pux: P.I64, +puy: P.I64, +pl: Play, +p1x: P.I64, +p1y: P.I64, +start_cont: Bool, +end_cont: Bool) -> Bool:
  match cond:
    case True{}:
      stroke_dash_piece.if_272(Bool.not(stroke_join(cov, row, cross, g, p0x, p0y, pux, puy, Play.get_ux(pl), Play.get_uy(pl))), cov, row, cross, g, pl, p0x, p0y, p1x, p1y, start_cont, end_cont)
    case False{}:
      stroke_piece(cov, row, cross, g, pl, p0x, p0y, p1x, p1y, Bool.not(start_cont), Bool.not(end_cont))

def stroke_dash_piece.unpack_270(tup: P.Tup2<P.I64, P.I64>, +start_cont: Bool, +has_prev: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +p0x: P.I64, +p0y: P.I64, +pux: P.I64, +puy: P.I64, +pl: Play, +end_cont: Bool) -> Bool:
  match tup:
    case P.Tup2{+p1x, +p1y}:
      stroke_dash_piece.if_271((start_cont && has_prev), cov, row, cross, g, p0x, p0y, pux, puy, pl, p1x, p1y, start_cont, end_cont)

def stroke_dash_piece.unpack_269(tup: P.Tup2<P.I64, P.I64>, +pl: Play, +pos: P.I64, +take: P.I64, +start_cont: Bool, +has_prev: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +pux: P.I64, +puy: P.I64, +end_cont: Bool) -> Bool:
  match tup:
    case P.Tup2{+p0x, +p0y}:
      stroke_dash_piece.unpack_270(play_point(pl, P.I64.add(pos, take)), start_cont, has_prev, cov, row, cross, g, p0x, p0y, pux, puy, pl, end_cont)

def stroke_dash_piece(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +pl: Play, +pos: P.I64, +take: P.I64, +start_cont: Bool, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +end_cont: Bool) -> Bool:
  stroke_dash_piece.unpack_269(play_point(pl, pos), pl, pos, take, start_cont, has_prev, cov, row, cross, g, pux, puy, end_cont)

def stroke_dashed_seg.while_exit_275(+pos: P.I64, +pl: Play, +ok: Bool, +guard: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +first_on: Bool, +prev_cont: Bool, +is_last: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +last_at_end: Bool) -> StrokeStep:
  +ended = (((ok && last_at_end) && P.U64.is_eq(P.U64.mod(DashState.get_idx(ds), {P.U64{0, 2} : P.U64}), {P.U64{0, 0} : P.U64})) && Bool.not(is_last))
  {StrokeStep{ok, ended} : StrokeStep}

def stroke_dashed_seg.if_277(cond: Bool, +ds: DashState, +avail: P.I64) -> P.I64:
  match cond:
    case True{}:
      DashState.get_rem(ds)
    case False{}:
      avail

@unsafe def stroke_dashed_seg.if_281(cond: Bool, +last_at_end: Bool, +pos: P.I64, +take: P.I64, +pl: Play, +ok: Bool, +guard: P.U64, +_fuel_274: Nat, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +first_on: Bool, +prev_cont: Bool, +is_last: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +has_prev: Bool, +pux: P.I64, +puy: P.I64) -> StrokeStep:
  match cond:
    case True{}:
      +last_at_end = {True{} : Bool}
      +pos = P.I64.add(pos, take)
      stroke_dashed_seg.while_274(_fuel_274, ((P.I64.is_lt(pos, Play.get_len(pl)) && ok) && P.U64.is_lt(guard, {P.U64{0, 8192} : P.U64})), pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)
    case False{}:
      +pos = P.I64.add(pos, take)
      stroke_dashed_seg.while_274(_fuel_274, ((P.I64.is_lt(pos, Play.get_len(pl)) && ok) && P.U64.is_lt(guard, {P.U64{0, 8192} : P.U64})), pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)

def stroke_dashed_seg.if_280(cond: Bool, +ok: Bool, +pos: P.I64, +pl: Play, +guard: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +first_on: Bool, +prev_cont: Bool, +is_last: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +last_at_end: Bool, +at_end: Bool, +take: P.I64, +_fuel_274: Nat) -> StrokeStep:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      stroke_dashed_seg.while_exit_275(pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)
    case False{}:
      +first_on = {False{} : Bool}
      stroke_dashed_seg.if_281(at_end, last_at_end, pos, take, pl, ok, guard, _fuel_274, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy)

@unsafe def stroke_dashed_seg.if_279(cond: Bool, +first_on: Bool, +pos: P.I64, +prev_cont: Bool, +take: P.I64, +pl: Play, +next_on: Bool, +is_last: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +ok: Bool, +guard: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +last_at_end: Bool, +_fuel_274: Nat) -> StrokeStep:
  match cond:
    case True{}:
      +start_cont = ((first_on && P.I64.is_eq(pos, {P.I64{0, 0} : P.I64})) && prev_cont)
      +at_end = P.I64.is_ge(P.I64.add(pos, take), Play.get_len(pl))
      +end_cont = ((at_end && next_on) && Bool.not(is_last))
      stroke_dashed_seg.if_280(Bool.not(stroke_dash_piece(cov, row, cross, g, pl, pos, take, start_cont, has_prev, pux, puy, end_cont)), ok, pos, pl, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end, at_end, take, _fuel_274)
    case False{}:
      +pos = P.I64.add(pos, take)
      stroke_dashed_seg.while_274(_fuel_274, ((P.I64.is_lt(pos, Play.get_len(pl)) && ok) && P.U64.is_lt(guard, {P.U64{0, 8192} : P.U64})), pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)

def stroke_dashed_seg.if_278(cond: Bool, +ok: Bool, +pos: P.I64, +pl: Play, +guard: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +first_on: Bool, +prev_cont: Bool, +is_last: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +last_at_end: Bool, +on: Bool, +take: P.I64, +_fuel_274: Nat) -> StrokeStep:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      stroke_dashed_seg.while_exit_275(pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)
    case False{}:
      +next_on = P.U64.is_eq(P.U64.mod(DashState.get_idx(ds), {P.U64{0, 2} : P.U64}), {P.U64{0, 0} : P.U64})
      stroke_dashed_seg.if_279((on && P.I64.is_gt(take, {P.I64{0, 0} : P.I64})), first_on, pos, prev_cont, take, pl, next_on, is_last, cov, row, cross, g, has_prev, pux, puy, ok, guard, dashes, dcount, ds, last_at_end, _fuel_274)

def stroke_dashed_seg.if_276(cond: Bool, +ok: Bool, +pos: P.I64, +pl: Play, +guard: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +first_on: Bool, +prev_cont: Bool, +is_last: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +last_at_end: Bool, +_fuel_274: Nat) -> StrokeStep:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      stroke_dashed_seg.while_exit_275(pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)
    case False{}:
      +avail = P.I64.sub(Play.get_len(pl), pos)
      +take = stroke_dashed_seg.if_277(P.I64.is_lt(DashState.get_rem(ds), avail), ds, avail)
      +on = P.U64.is_eq(P.U64.mod(DashState.get_idx(ds), {P.U64{0, 2} : P.U64}), {P.U64{0, 0} : P.U64})
      stroke_dashed_seg.if_278((P.I64.is_le(DashState.get_rem(ds), {P.I64{0, 0} : P.I64}) && Bool.not(dash_ready(dashes, dcount, ds))), ok, pos, pl, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end, on, take, _fuel_274)

@unsafe def stroke_dashed_seg.while_274(_fuel_274: Nat, _cond: Bool, +pos: P.I64, +pl: Play, +ok: Bool, +guard: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +first_on: Bool, +prev_cont: Bool, +is_last: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +last_at_end: Bool) -> StrokeStep:
  match _fuel_274 _cond:
    case 0n _:
      stroke_dashed_seg.while_exit_275(pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)
    case 1n+_ False{}:
      stroke_dashed_seg.while_exit_275(pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)
    case 1n+_fuel_274 True{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      stroke_dashed_seg.if_276(Bool.not(dash_ready(dashes, dcount, ds)), ok, pos, pl, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end, _fuel_274)

def stroke_dashed_seg.if_273(cond: Bool, +prev_cont: Bool, +pl: Play, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +is_last: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +has_prev: Bool, +pux: P.I64, +puy: P.I64) -> StrokeStep:
  match cond:
    case True{}:
      {StrokeStep{{True{} : Bool}, prev_cont} : StrokeStep}
    case False{}:
      +pos = {P.I64{0, 0} : P.I64}
      +first_on = {True{} : Bool}
      +last_at_end = {False{} : Bool}
      +ok = {True{} : Bool}
      +guard = {P.U64{0, 0} : P.U64}
      stroke_dashed_seg.while_274(U32.to_nat(65536), ((P.I64.is_lt(pos, Play.get_len(pl)) && ok) && P.U64.is_lt(guard, {P.U64{0, 8192} : P.U64})), pos, pl, ok, guard, dashes, dcount, ds, first_on, prev_cont, is_last, cov, row, cross, g, has_prev, pux, puy, last_at_end)

def stroke_dashed_seg(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +pl: Play, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +prev_cont: Bool, +is_last: Bool) -> StrokeStep:
  stroke_dashed_seg.if_273(P.I64.is_le(Play.get_len(pl), {P.I64{0, 0} : P.I64}), prev_cont, pl, dashes, dcount, ds, is_last, cov, row, cross, g, has_prev, pux, puy)

def stroke_dashed_subpath.while_exit_285(+i: P.U64, +end: P.U64, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +prev_cont: Bool, +last: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def stroke_dashed_subpath.if_287(cond: Bool, +pux: P.I64, +pl: Play, +puy: P.I64, +has_prev: Bool, +prev_cont: Bool, +step: StrokeStep, +i: P.U64, +end: P.U64, +_fuel_284: Nat, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +last: P.U64) -> Bool:
  match cond:
    case True{}:
      +pux = Play.get_ux(pl)
      +puy = Play.get_uy(pl)
      +has_prev = {True{} : Bool}
      +prev_cont = StrokeStep.get_ended_on(step)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      stroke_dashed_subpath.while_284(_fuel_284, P.U64.is_lt(i, end), i, end, segs, cov, row, cross, g, dashes, dcount, ds, has_prev, pux, puy, prev_cont, last)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      stroke_dashed_subpath.while_284(_fuel_284, P.U64.is_lt(i, end), i, end, segs, cov, row, cross, g, dashes, dcount, ds, has_prev, pux, puy, prev_cont, last)

def stroke_dashed_subpath.if_286(cond: Bool, +pl: Play, +pux: P.I64, +puy: P.I64, +has_prev: Bool, +prev_cont: Bool, +step: StrokeStep, +i: P.U64, +end: P.U64, +_fuel_284: Nat, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +last: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      stroke_dashed_subpath.if_287(P.I64.is_gt(Play.get_len(pl), {P.I64{0, 0} : P.I64}), pux, pl, puy, has_prev, prev_cont, step, i, end, _fuel_284, segs, cov, row, cross, g, dashes, dcount, ds, last)

@unsafe def stroke_dashed_subpath.while_284(_fuel_284: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +has_prev: Bool, +pux: P.I64, +puy: P.I64, +prev_cont: Bool, +last: P.U64) -> Bool:
  match _fuel_284 _cond:
    case 0n _:
      stroke_dashed_subpath.while_exit_285(i, end, segs, cov, row, cross, g, dashes, dcount, ds, has_prev, pux, puy, prev_cont, last)
    case 1n+_ False{}:
      stroke_dashed_subpath.while_exit_285(i, end, segs, cov, row, cross, g, dashes, dcount, ds, has_prev, pux, puy, prev_cont, last)
    case 1n+_fuel_284 True{}:
      +pl = play_from_seg(P.List.get_or(M_measure2.Seg2, segs, U32.to_nat(P.U64.to_u32(i)), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2}))
      +step = stroke_dashed_seg(cov, row, cross, g, dashes, dcount, {DashState{{P.U64{0, 0} : P.U64}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : DashState}, pl, has_prev, pux, puy, prev_cont, P.U64.is_eq(i, last))
      stroke_dashed_subpath.if_286(Bool.not(StrokeStep.get_ok(step)), pl, pux, puy, has_prev, prev_cont, step, i, end, _fuel_284, segs, cov, row, cross, g, dashes, dcount, ds, last)

def stroke_dashed_subpath.if_283(cond: Bool, +start: P.U64, +end: P.U64, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +ds: DashState, +last: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +has_prev = {False{} : Bool}
      +pux = {P.I64{0, 0} : P.I64}
      +puy = {P.I64{0, 0} : P.I64}
      +prev_cont = {False{} : Bool}
      +i = start
      stroke_dashed_subpath.while_284(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, segs, cov, row, cross, g, dashes, dcount, ds, has_prev, pux, puy, prev_cont, last)

def stroke_dashed_subpath.if_282(cond: Bool, +cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +segs: List<&2, M_measure2.Seg2>, +start: P.U64, +end: P.U64, +ds0: DashState, +dashes: List<&2, P.I64>, +dcount: P.U64) -> Bool:
  match cond:
    case True{}:
      stroke_solid_subpath(cov, row, cross, g, segs, start, end)
    case False{}:
      +ds = ds0
      +last = last_nonzero_seg(segs, start, end)
      stroke_dashed_subpath.if_283(P.U64.is_ge(last, end), start, end, segs, cov, row, cross, g, dashes, dcount, ds, last)

def stroke_dashed_subpath(+cov: List<&2, P.I64>, +row: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +segs: List<&2, M_measure2.Seg2>, +start: P.U64, +end: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +offset_q16: P.I64) -> Bool:
  +ds0 = dash_init(dashes, dcount, offset_q16)
  stroke_dashed_subpath.if_282(Bool.not(DashState.get_active(ds0)), cov, row, cross, g, segs, start, end, ds0, dashes, dcount)

def composite_stroke.while_exit_289(+p: P.U64, +total: P.U64, +cov: List<&2, P.I64>, +style: StrokeStyle, +pixels: List<&2, U32>, +touched: P.U64) -> P.U64:
  touched

@unsafe def composite_stroke.if_290(cond: Bool, +p: P.U64, +pixels: List<&2, U32>, +style: StrokeStyle, +alpha: U32, +touched: P.U64, +total: P.U64, +_fuel_288: Nat, +cov: List<&2, P.I64>) -> P.U64:
  match cond:
    case True{}:
      +idx = P.U64.mul(p, {P.U64{0, 3} : P.U64})
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(idx)), blend_channel(P.List.get_u32(pixels, P.U64.to_u32(idx)), StrokeStyle.get_r(style), alpha))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), blend_channel(P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64}))), StrokeStyle.get_g(style), alpha))
      +pixels = P.List.set_at(U32, pixels, U32.to_nat(P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), blend_channel(P.List.get_u32(pixels, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64}))), StrokeStyle.get_b(style), alpha))
      +touched = P.U64.add(touched, {P.U64{0, 1} : P.U64})
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      composite_stroke.while_288(_fuel_288, P.U64.is_lt(p, total), p, total, cov, style, pixels, touched)
    case False{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      composite_stroke.while_288(_fuel_288, P.U64.is_lt(p, total), p, total, cov, style, pixels, touched)

@unsafe def composite_stroke.while_288(_fuel_288: Nat, _cond: Bool, +p: P.U64, +total: P.U64, +cov: List<&2, P.I64>, +style: StrokeStyle, +pixels: List<&2, U32>, +touched: P.U64) -> P.U64:
  match _fuel_288 _cond:
    case 0n _:
      composite_stroke.while_exit_289(p, total, cov, style, pixels, touched)
    case 1n+_ False{}:
      composite_stroke.while_exit_289(p, total, cov, style, pixels, touched)
    case 1n+_fuel_288 True{}:
      +alpha = composite_alpha(P.List.get_i64(cov, P.U64.to_u32(p)), StrokeStyle.get_a(style))
      composite_stroke.if_290(U32.is_gt(alpha, {0 : U32}), p, pixels, style, alpha, touched, total, _fuel_288, cov)

def composite_stroke(+pixels: List<&2, U32>, +w: P.U64, +h: P.U64, +style: StrokeStyle, +cov: List<&2, P.I64>) -> P.U64:
  +total = P.U64.mul(w, h)
  +touched = {P.U64{0, 0} : P.U64}
  +p = {P.U64{0, 0} : P.U64}
  composite_stroke.while_288(U32.to_nat(65536), P.U64.is_lt(p, total), p, total, cov, style, pixels, touched)

def stroke_subpaths.while_exit_292(+start: P.U64, +count: P.U64, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +offset_q16: P.I64) -> Bool:
  {True{} : Bool}

@unsafe def stroke_subpaths.if_295(cond: Bool, +start: P.U64, +end: P.U64, +count: P.U64, +_fuel_291: Nat, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +offset_q16: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +start = end
      stroke_subpaths.while_291(_fuel_291, P.U64.is_lt(start, count), start, count, segs, cov, row_cov, cross, g, dashes, dcount, offset_q16)

def stroke_subpaths.while_exit_294(+end: P.U64, +count: P.U64, +segs: List<&2, M_measure2.Seg2>, +sub: U32, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +start: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +offset_q16: P.I64, +_fuel_291: Nat) -> Bool:
  stroke_subpaths.if_295(Bool.not(stroke_dashed_subpath(cov, row_cov, cross, g, segs, start, end, dashes, dcount, offset_q16)), start, end, count, _fuel_291, segs, cov, row_cov, cross, g, dashes, dcount, offset_q16)

def stroke_subpaths.while_293(_fuel_293: Nat, _cond: Bool, +end: P.U64, +count: P.U64, +segs: List<&2, M_measure2.Seg2>, +sub: U32, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +start: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +offset_q16: P.I64, +_fuel_291: Nat) -> Bool:
  match _fuel_293 _cond:
    case 0n _:
      stroke_subpaths.while_exit_294(end, count, segs, sub, cov, row_cov, cross, g, start, dashes, dcount, offset_q16, _fuel_291)
    case 1n+_ False{}:
      stroke_subpaths.while_exit_294(end, count, segs, sub, cov, row_cov, cross, g, start, dashes, dcount, offset_q16, _fuel_291)
    case 1n+_fuel_293 True{}:
      +end = P.U64.add(end, {P.U64{0, 1} : P.U64})
      stroke_subpaths.while_293(_fuel_293, (P.U64.is_lt(end, count) && U32.is_eq(M_measure2.Seg2.get_subpath(P.List.get_or(M_measure2.Seg2, segs, U32.to_nat(P.U64.to_u32(end)), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2})), sub)), end, count, segs, sub, cov, row_cov, cross, g, start, dashes, dcount, offset_q16, _fuel_291)

@unsafe def stroke_subpaths.while_291(_fuel_291: Nat, _cond: Bool, +start: P.U64, +count: P.U64, +segs: List<&2, M_measure2.Seg2>, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +dashes: List<&2, P.I64>, +dcount: P.U64, +offset_q16: P.I64) -> Bool:
  match _fuel_291 _cond:
    case 0n _:
      stroke_subpaths.while_exit_292(start, count, segs, cov, row_cov, cross, g, dashes, dcount, offset_q16)
    case 1n+_ False{}:
      stroke_subpaths.while_exit_292(start, count, segs, cov, row_cov, cross, g, dashes, dcount, offset_q16)
    case 1n+_fuel_291 True{}:
      +sub = M_measure2.Seg2.get_subpath(P.List.get_or(M_measure2.Seg2, segs, U32.to_nat(P.U64.to_u32(start)), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2}))
      +end = P.U64.add(start, {P.U64{0, 1} : P.U64})
      stroke_subpaths.while_293(U32.to_nat(65536), (P.U64.is_lt(end, count) && U32.is_eq(M_measure2.Seg2.get_subpath(P.List.get_or(M_measure2.Seg2, segs, U32.to_nat(P.U64.to_u32(end)), {M_measure2.Seg2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {0 : U32}, {0 : U32}} : M_measure2.Seg2})), sub)), end, count, segs, sub, cov, row_cov, cross, g, start, dashes, dcount, offset_q16, _fuel_291)

def stroke_subpaths(+cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +segs: List<&2, M_measure2.Seg2>, +count: P.U64, +dashes: List<&2, P.I64>, +dcount: P.U64, +offset_q16: P.I64) -> Bool:
  +start = {P.U64{0, 0} : P.U64}
  stroke_subpaths.while_291(U32.to_nat(65536), P.U64.is_lt(start, count), start, count, segs, cov, row_cov, cross, g, dashes, dcount, offset_q16)

def stroke_path_rgb24.if_300(cond: Bool, +pixels: List<&2, U32>, +wu: P.U64, +hu: P.U64, +style: StrokeStyle, +cov: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      +touched = composite_stroke(pixels, wu, hu, style, cov)
      {FillResult{touched, {True{} : Bool}} : FillResult}

def stroke_path_rgb24.if_299(cond: Bool, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +g: StrokeGeom, +segs: List<&2, M_measure2.Seg2>, +fr: M_measure2.FlattenResult, +dashes: List<&2, P.I64>, +style: StrokeStyle, +pixels: List<&2, U32>, +wu: P.U64, +hu: P.U64) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {True{} : Bool}} : FillResult}
    case False{}:
      stroke_path_rgb24.if_300(Bool.not(stroke_subpaths(cov, row_cov, cross, g, segs, M_measure2.FlattenResult.get_count(fr), dashes, P.U64.from_u32(P.List.len_u32(P.I64, dashes)), StrokeStyle.get_dash_offset_q16(style))), pixels, wu, hu, style, cov)

def stroke_path_rgb24.if_298(cond: Bool, +style: StrokeStyle, +wu: P.U64, +hu: P.U64, +fr: M_measure2.FlattenResult, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +segs: List<&2, M_measure2.Seg2>, +dashes: List<&2, P.I64>, +pixels: List<&2, U32>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      +g = {StrokeGeom{P.I64.div(StrokeStyle.get_width_q16(style), {P.I64{0, 2} : P.I64}), StrokeStyle.get_cap(style), StrokeStyle.get_join(style), wu, hu} : StrokeGeom}
      stroke_path_rgb24.if_299((P.I64.is_le(StrokeGeom.get_hw(g), {P.I64{0, 0} : P.I64}) || P.U64.is_eq(M_measure2.FlattenResult.get_count(fr), {P.U64{0, 0} : P.U64})), cov, row_cov, cross, g, segs, fr, dashes, style, pixels, wu, hu)

def stroke_path_rgb24.if_297(cond: Bool, +cov: List<&2, P.I64>, +wu: P.U64, +hu: P.U64, +cmds: List<&2, M_types2.PCmd>, +segs: List<&2, M_measure2.Seg2>, +tol_q16: P.I64, +style: StrokeStyle, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>, +dashes: List<&2, P.I64>, +pixels: List<&2, U32>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : FillResult}
    case False{}:
      _ = cov_zero(cov, P.U64.mul(wu, hu))
      +fr = M_measure2.flatten_path(cmds, segs, tol_q16)
      stroke_path_rgb24.if_298(Bool.not(M_measure2.FlattenResult.get_ok(fr)), style, wu, hu, fr, cov, row_cov, cross, segs, dashes, pixels)

def stroke_path_rgb24.if_296(cond: Bool, +pixels: List<&2, U32>, +wu: P.U64, +hu: P.U64, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cmds: List<&2, M_types2.PCmd>, +segs: List<&2, M_measure2.Seg2>, +tol_q16: P.I64, +style: StrokeStyle, +cross: List<&2, Crossing2>, +dashes: List<&2, P.I64>) -> FillResult:
  match cond:
    case True{}:
      {FillResult{{P.U64{0, 0} : P.U64}, {True{} : Bool}} : FillResult}
    case False{}:
      stroke_path_rgb24.if_297(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, pixels)), P.U64.mul(P.U64.mul(wu, hu), {P.U64{0, 3} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, cov)), P.U64.mul(wu, hu))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I64, row_cov)), wu)), cov, wu, hu, cmds, segs, tol_q16, style, row_cov, cross, dashes, pixels)

def stroke_path_rgb24(+pixels: List<&2, U32>, +w: U32, +h: U32, +cmds: List<&2, M_types2.PCmd>, +segs: List<&2, M_measure2.Seg2>, +tol_q16: P.I64, +style: StrokeStyle, +dashes: List<&2, P.I64>, +cov: List<&2, P.I64>, +row_cov: List<&2, P.I64>, +cross: List<&2, Crossing2>) -> FillResult:
  +wu = P.U64.from_u32(w)
  +hu = P.U64.from_u32(h)
  stroke_path_rgb24.if_296(((P.U64.is_eq(wu, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(hu, {P.U64{0, 0} : P.U64})) || P.I64.is_le(StrokeStyle.get_width_q16(style), {P.I64{0, 0} : P.I64})), pixels, wu, hu, cov, row_cov, cmds, segs, tol_q16, style, cross, dashes)
