import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ./math3d_v2.bend as M_math3d_v2
import ./pbr3d.bend as M_pbr3d
import ./shadow3d.bend as M_shadow3d

type RenderCfg is Data:
  RenderCfg{width: U32, height: U32, cull_backfaces: U32, clear_r: U32, clear_g: U32, clear_b: U32}

def RenderCfg.get_width(s: RenderCfg) -> U32:
  match s:
    case RenderCfg{width, _, _, _, _, _}:
      width

def RenderCfg.get_height(s: RenderCfg) -> U32:
  match s:
    case RenderCfg{_, height, _, _, _, _}:
      height

def RenderCfg.get_cull_backfaces(s: RenderCfg) -> U32:
  match s:
    case RenderCfg{_, _, cull_backfaces, _, _, _}:
      cull_backfaces

def RenderCfg.get_clear_r(s: RenderCfg) -> U32:
  match s:
    case RenderCfg{_, _, _, clear_r, _, _}:
      clear_r

def RenderCfg.get_clear_g(s: RenderCfg) -> U32:
  match s:
    case RenderCfg{_, _, _, _, clear_g, _}:
      clear_g

def RenderCfg.get_clear_b(s: RenderCfg) -> U32:
  match s:
    case RenderCfg{_, _, _, _, _, clear_b}:
      clear_b

type ClipVert is Data:
  ClipVert{cx: P.I64, cy: P.I64, cz: P.I64, cw: P.I64, nx: P.I64, ny: P.I64, nz: P.I64, u: P.I64, v: P.I64, wx: P.I64, wy: P.I64, wz: P.I64}

def ClipVert.get_cx(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{cx, _, _, _, _, _, _, _, _, _, _, _}:
      cx

def ClipVert.get_cy(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, cy, _, _, _, _, _, _, _, _, _, _}:
      cy

def ClipVert.get_cz(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, cz, _, _, _, _, _, _, _, _, _}:
      cz

def ClipVert.get_cw(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, cw, _, _, _, _, _, _, _, _}:
      cw

def ClipVert.get_nx(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, _, nx, _, _, _, _, _, _, _}:
      nx

def ClipVert.get_ny(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, _, _, ny, _, _, _, _, _, _}:
      ny

def ClipVert.get_nz(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, _, _, _, nz, _, _, _, _, _}:
      nz

def ClipVert.get_u(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, _, _, _, _, u, _, _, _, _}:
      u

def ClipVert.get_v(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, _, _, _, _, _, v, _, _, _}:
      v

def ClipVert.get_wx(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, _, _, _, _, _, _, wx, _, _}:
      wx

def ClipVert.get_wy(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, _, _, _, _, _, _, _, wy, _}:
      wy

def ClipVert.get_wz(s: ClipVert) -> P.I64:
  match s:
    case ClipVert{_, _, _, _, _, _, _, _, _, _, _, wz}:
      wz

type PVert is Data:
  PVert{sx: P.I64, sy: P.I64, depth: P.I64, invw: P.I64, wx: P.I64, wy: P.I64, wz: P.I64, nx: P.I64, ny: P.I64, nz: P.I64, u: P.I64, v: P.I64}

def PVert.get_sx(s: PVert) -> P.I64:
  match s:
    case PVert{sx, _, _, _, _, _, _, _, _, _, _, _}:
      sx

def PVert.get_sy(s: PVert) -> P.I64:
  match s:
    case PVert{_, sy, _, _, _, _, _, _, _, _, _, _}:
      sy

def PVert.get_depth(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, depth, _, _, _, _, _, _, _, _, _}:
      depth

def PVert.get_invw(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, invw, _, _, _, _, _, _, _, _}:
      invw

def PVert.get_wx(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, _, wx, _, _, _, _, _, _, _}:
      wx

def PVert.get_wy(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, _, _, wy, _, _, _, _, _, _}:
      wy

def PVert.get_wz(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, _, _, _, wz, _, _, _, _, _}:
      wz

def PVert.get_nx(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, _, _, _, _, nx, _, _, _, _}:
      nx

def PVert.get_ny(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, _, _, _, _, _, ny, _, _, _}:
      ny

def PVert.get_nz(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, _, _, _, _, _, _, nz, _, _}:
      nz

def PVert.get_u(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, _, _, _, _, _, _, _, u, _}:
      u

def PVert.get_v(s: PVert) -> P.I64:
  match s:
    case PVert{_, _, _, _, _, _, _, _, _, _, _, v}:
      v

type TriProj is Data:
  TriProj{v0: PVert, v1: PVert, v2: PVert}

def TriProj.get_v0(s: TriProj) -> PVert:
  match s:
    case TriProj{v0, _, _}:
      v0

def TriProj.get_v1(s: TriProj) -> PVert:
  match s:
    case TriProj{_, v1, _}:
      v1

def TriProj.get_v2(s: TriProj) -> PVert:
  match s:
    case TriProj{_, _, v2}:
      v2

def ZBUF_FAR() -> P.I32:
  P.I32.from_u32(1073741823)

def NEAR_EPS_Q16() -> P.I64:
  {P.I64{0, 512} : P.I64}

def cv_zero() -> ClipVert:
  {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}

def lerp_cv(+a: ClipVert, +b: ClipVert, +t: P.I64) -> ClipVert:
  {ClipVert{P.I64.add(ClipVert.get_cx(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_cx(b), ClipVert.get_cx(a)), t), {16 : U32})), P.I64.add(ClipVert.get_cy(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_cy(b), ClipVert.get_cy(a)), t), {16 : U32})), P.I64.add(ClipVert.get_cz(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_cz(b), ClipVert.get_cz(a)), t), {16 : U32})), P.I64.add(ClipVert.get_cw(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_cw(b), ClipVert.get_cw(a)), t), {16 : U32})), P.I64.add(ClipVert.get_nx(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_nx(b), ClipVert.get_nx(a)), t), {16 : U32})), P.I64.add(ClipVert.get_ny(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_ny(b), ClipVert.get_ny(a)), t), {16 : U32})), P.I64.add(ClipVert.get_nz(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_nz(b), ClipVert.get_nz(a)), t), {16 : U32})), P.I64.add(ClipVert.get_u(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_u(b), ClipVert.get_u(a)), t), {16 : U32})), P.I64.add(ClipVert.get_v(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_v(b), ClipVert.get_v(a)), t), {16 : U32})), P.I64.add(ClipVert.get_wx(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_wx(b), ClipVert.get_wx(a)), t), {16 : U32})), P.I64.add(ClipVert.get_wy(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_wy(b), ClipVert.get_wy(a)), t), {16 : U32})), P.I64.add(ClipVert.get_wz(a), P.I64.sar(P.I64.mul(P.I64.sub(ClipVert.get_wz(b), ClipVert.get_wz(a)), t), {16 : U32}))} : ClipVert}

def plane_dist.if_6(cond: Bool, +v: ClipVert) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(ClipVert.get_cz(v), ClipVert.get_cw(v))
    case False{}:
      P.I64.sub(ClipVert.get_cw(v), ClipVert.get_cz(v))

def plane_dist.if_5(cond: Bool, +v: ClipVert, +plane: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(ClipVert.get_cw(v), ClipVert.get_cy(v))
    case False{}:
      plane_dist.if_6(U32.is_eq(plane, {5 : U32}), v)

def plane_dist.if_4(cond: Bool, +v: ClipVert, +plane: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(ClipVert.get_cy(v), ClipVert.get_cw(v))
    case False{}:
      plane_dist.if_5(U32.is_eq(plane, {4 : U32}), v, plane)

def plane_dist.if_3(cond: Bool, +v: ClipVert, +plane: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(ClipVert.get_cw(v), ClipVert.get_cx(v))
    case False{}:
      plane_dist.if_4(U32.is_eq(plane, {3 : U32}), v, plane)

def plane_dist.if_2(cond: Bool, +v: ClipVert, +plane: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(ClipVert.get_cx(v), ClipVert.get_cw(v))
    case False{}:
      plane_dist.if_3(U32.is_eq(plane, {2 : U32}), v, plane)

def plane_dist.if_1(cond: Bool, +v: ClipVert, +plane: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(ClipVert.get_cw(v), NEAR_EPS_Q16())
    case False{}:
      plane_dist.if_2(U32.is_eq(plane, {1 : U32}), v, plane)

def plane_dist(+v: ClipVert, +plane: U32) -> P.I64:
  plane_dist.if_1(U32.is_eq(plane, {0 : U32}), v, plane)

def clip_plane.while_exit_9(+i: P.U64, +n: P.U64, +src: List<&2, ClipVert>, +plane: U32, +prev_in: Bool, +dprev: P.I64, +out: P.U64, +dst: List<&2, ClipVert>, +prev: ClipVert) -> P.U64:
  out

def clip_plane.if_11(cond: Bool, +dprev: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(dprev, C_remotion_animate_fixed.SCALE()), den)

@unsafe def clip_plane.if_13(cond: Bool, +dst: List<&2, ClipVert>, +out: P.U64, +cur: ClipVert, +prev: ClipVert, +dprev: P.I64, +dcur: P.I64, +prev_in: Bool, +cur_in: Bool, +i: P.U64, +n: P.U64, +_fuel_8: Nat, +src: List<&2, ClipVert>, +plane: U32) -> P.U64:
  match cond:
    case True{}:
      +dst = P.List.set_at(ClipVert, dst, U32.to_nat(P.U64.to_u32(out)), cur)
      +out = P.U64.add(out, {P.U64{0, 1} : P.U64})
      +prev = cur
      +dprev = dcur
      +prev_in = cur_in
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      clip_plane.while_8(_fuel_8, P.U64.is_lt(i, n), i, n, src, plane, prev_in, dprev, out, dst, prev)
    case False{}:
      +prev = cur
      +dprev = dcur
      +prev_in = cur_in
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      clip_plane.while_8(_fuel_8, P.U64.is_lt(i, n), i, n, src, plane, prev_in, dprev, out, dst, prev)

@unsafe def clip_plane.if_14(cond: Bool, +dst: List<&2, ClipVert>, +out: P.U64, +cur: ClipVert, +prev: ClipVert, +dprev: P.I64, +dcur: P.I64, +prev_in: Bool, +cur_in: Bool, +i: P.U64, +n: P.U64, +_fuel_8: Nat, +src: List<&2, ClipVert>, +plane: U32) -> P.U64:
  match cond:
    case True{}:
      +dst = P.List.set_at(ClipVert, dst, U32.to_nat(P.U64.to_u32(out)), cur)
      +out = P.U64.add(out, {P.U64{0, 1} : P.U64})
      +prev = cur
      +dprev = dcur
      +prev_in = cur_in
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      clip_plane.while_8(_fuel_8, P.U64.is_lt(i, n), i, n, src, plane, prev_in, dprev, out, dst, prev)
    case False{}:
      +prev = cur
      +dprev = dcur
      +prev_in = cur_in
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      clip_plane.while_8(_fuel_8, P.U64.is_lt(i, n), i, n, src, plane, prev_in, dprev, out, dst, prev)

def clip_plane.if_12(cond: Bool, +dst: List<&2, ClipVert>, +out: P.U64, +prev: ClipVert, +cur: ClipVert, +t: P.I64, +cur_in: Bool, +dprev: P.I64, +dcur: P.I64, +prev_in: Bool, +i: P.U64, +n: P.U64, +_fuel_8: Nat, +src: List<&2, ClipVert>, +plane: U32) -> P.U64:
  match cond:
    case True{}:
      +dst = P.List.set_at(ClipVert, dst, U32.to_nat(P.U64.to_u32(out)), lerp_cv(prev, cur, t))
      +out = P.U64.add(out, {P.U64{0, 1} : P.U64})
      clip_plane.if_13((cur_in && P.U64.is_lt(out, P.U64.from_u32(P.List.len_u32(ClipVert, dst)))), dst, out, cur, prev, dprev, dcur, prev_in, cur_in, i, n, _fuel_8, src, plane)
    case False{}:
      clip_plane.if_14((cur_in && P.U64.is_lt(out, P.U64.from_u32(P.List.len_u32(ClipVert, dst)))), dst, out, cur, prev, dprev, dcur, prev_in, cur_in, i, n, _fuel_8, src, plane)

@unsafe def clip_plane.if_15(cond: Bool, +dst: List<&2, ClipVert>, +out: P.U64, +cur: ClipVert, +prev: ClipVert, +dprev: P.I64, +dcur: P.I64, +prev_in: Bool, +cur_in: Bool, +i: P.U64, +n: P.U64, +_fuel_8: Nat, +src: List<&2, ClipVert>, +plane: U32) -> P.U64:
  match cond:
    case True{}:
      +dst = P.List.set_at(ClipVert, dst, U32.to_nat(P.U64.to_u32(out)), cur)
      +out = P.U64.add(out, {P.U64{0, 1} : P.U64})
      +prev = cur
      +dprev = dcur
      +prev_in = cur_in
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      clip_plane.while_8(_fuel_8, P.U64.is_lt(i, n), i, n, src, plane, prev_in, dprev, out, dst, prev)
    case False{}:
      +prev = cur
      +dprev = dcur
      +prev_in = cur_in
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      clip_plane.while_8(_fuel_8, P.U64.is_lt(i, n), i, n, src, plane, prev_in, dprev, out, dst, prev)

def clip_plane.if_10(cond: Bool, +dprev: P.I64, +dcur: P.I64, +out: P.U64, +dst: List<&2, ClipVert>, +prev: ClipVert, +cur: ClipVert, +cur_in: Bool, +prev_in: Bool, +i: P.U64, +n: P.U64, +_fuel_8: Nat, +src: List<&2, ClipVert>, +plane: U32) -> P.U64:
  match cond:
    case True{}:
      +den = P.I64.sub(dprev, dcur)
      +t = clip_plane.if_11(P.I64.is_eq(den, {P.I64{0, 0} : P.I64}), dprev, den)
      clip_plane.if_12(P.U64.is_lt(out, P.U64.from_u32(P.List.len_u32(ClipVert, dst))), dst, out, prev, cur, t, cur_in, dprev, dcur, prev_in, i, n, _fuel_8, src, plane)
    case False{}:
      clip_plane.if_15((cur_in && P.U64.is_lt(out, P.U64.from_u32(P.List.len_u32(ClipVert, dst)))), dst, out, cur, prev, dprev, dcur, prev_in, cur_in, i, n, _fuel_8, src, plane)

@unsafe def clip_plane.while_8(_fuel_8: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +src: List<&2, ClipVert>, +plane: U32, +prev_in: Bool, +dprev: P.I64, +out: P.U64, +dst: List<&2, ClipVert>, +prev: ClipVert) -> P.U64:
  match _fuel_8 _cond:
    case 0n _:
      clip_plane.while_exit_9(i, n, src, plane, prev_in, dprev, out, dst, prev)
    case 1n+_ False{}:
      clip_plane.while_exit_9(i, n, src, plane, prev_in, dprev, out, dst, prev)
    case 1n+_fuel_8 True{}:
      +cur = P.List.get_or(ClipVert, src, U32.to_nat(P.U64.to_u32(i)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert})
      +dcur = plane_dist(cur, plane)
      +cur_in = P.I64.is_ge(dcur, {P.I64{0, 0} : P.I64})
      clip_plane.if_10(Bool.xor(cur_in, prev_in), dprev, dcur, out, dst, prev, cur, cur_in, prev_in, i, n, _fuel_8, src, plane)

def clip_plane.if_7(cond: Bool, +src: List<&2, ClipVert>, +n: P.U64, +plane: U32, +dst: List<&2, ClipVert>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +out = {P.U64{0, 0} : P.U64}
      +prev = P.List.get_or(ClipVert, src, U32.to_nat(P.U64.to_u32(P.U64.sub(n, {P.U64{0, 1} : P.U64}))), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert})
      +dprev = plane_dist(prev, plane)
      +prev_in = P.I64.is_ge(dprev, {P.I64{0, 0} : P.I64})
      +i = {P.U64{0, 0} : P.U64}
      clip_plane.while_8(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, src, plane, prev_in, dprev, out, dst, prev)

def clip_plane(+src: List<&2, ClipVert>, +n: P.U64, +plane: U32, +dst: List<&2, ClipVert>) -> P.U64:
  clip_plane.if_7(P.U64.is_eq(n, {P.U64{0, 0} : P.U64}), src, n, plane, dst)

def clip_poly3.while_exit_19(+j: P.U64, +n: P.U64, +out: List<&2, ClipVert>, +buf_a: List<&2, ClipVert>) -> P.U64:
  n

def clip_poly3.while_18(_fuel_18: Nat, _cond: Bool, +j: P.U64, +n: P.U64, +out: List<&2, ClipVert>, +buf_a: List<&2, ClipVert>) -> P.U64:
  match _fuel_18 _cond:
    case 0n _:
      clip_poly3.while_exit_19(j, n, out, buf_a)
    case 1n+_ False{}:
      clip_poly3.while_exit_19(j, n, out, buf_a)
    case 1n+_fuel_18 True{}:
      +out = P.List.set_at(ClipVert, out, U32.to_nat(P.U64.to_u32(j)), P.List.get_or(ClipVert, buf_a, U32.to_nat(P.U64.to_u32(j)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}))
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      clip_poly3.while_18(_fuel_18, (P.U64.is_lt(j, n) && P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(ClipVert, out)))), j, n, out, buf_a)

def clip_poly3.while_exit_17(+plane: U32, +buf_a: List<&2, ClipVert>, +n: P.U64, +buf_b: List<&2, ClipVert>, +out: List<&2, ClipVert>) -> P.U64:
  +j = {P.U64{0, 0} : P.U64}
  clip_poly3.while_18(U32.to_nat(65536), (P.U64.is_lt(j, n) && P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(ClipVert, out)))), j, n, out, buf_a)

@unsafe def clip_poly3.while_exit_22(+i: P.U64, +m: P.U64, +buf_a: List<&2, ClipVert>, +buf_b: List<&2, ClipVert>, +n: P.U64, +plane: U32, +_fuel_16: Nat, +out: List<&2, ClipVert>) -> P.U64:
  +n = m
  +plane = (plane + {1 : U32} : U32)
  clip_poly3.while_16(_fuel_16, U32.is_lt(plane, {7 : U32}), plane, buf_a, n, buf_b, out)

def clip_poly3.while_21(_fuel_21: Nat, _cond: Bool, +i: P.U64, +m: P.U64, +buf_a: List<&2, ClipVert>, +buf_b: List<&2, ClipVert>, +n: P.U64, +plane: U32, +_fuel_16: Nat, +out: List<&2, ClipVert>) -> P.U64:
  match _fuel_21 _cond:
    case 0n _:
      clip_poly3.while_exit_22(i, m, buf_a, buf_b, n, plane, _fuel_16, out)
    case 1n+_ False{}:
      clip_poly3.while_exit_22(i, m, buf_a, buf_b, n, plane, _fuel_16, out)
    case 1n+_fuel_21 True{}:
      +buf_a = P.List.set_at(ClipVert, buf_a, U32.to_nat(P.U64.to_u32(i)), P.List.get_or(ClipVert, buf_b, U32.to_nat(P.U64.to_u32(i)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      clip_poly3.while_21(_fuel_21, (P.U64.is_lt(i, m) && P.U64.is_lt(i, {P.U64{0, 12} : P.U64})), i, m, buf_a, buf_b, n, plane, _fuel_16, out)

def clip_poly3.if_20(cond: Bool, +m: P.U64, +buf_a: List<&2, ClipVert>, +buf_b: List<&2, ClipVert>, +n: P.U64, +plane: U32, +_fuel_16: Nat, +out: List<&2, ClipVert>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      clip_poly3.while_21(U32.to_nat(65536), (P.U64.is_lt(i, m) && P.U64.is_lt(i, {P.U64{0, 12} : P.U64})), i, m, buf_a, buf_b, n, plane, _fuel_16, out)

@unsafe def clip_poly3.while_16(_fuel_16: Nat, _cond: Bool, +plane: U32, +buf_a: List<&2, ClipVert>, +n: P.U64, +buf_b: List<&2, ClipVert>, +out: List<&2, ClipVert>) -> P.U64:
  match _fuel_16 _cond:
    case 0n _:
      clip_poly3.while_exit_17(plane, buf_a, n, buf_b, out)
    case 1n+_ False{}:
      clip_poly3.while_exit_17(plane, buf_a, n, buf_b, out)
    case 1n+_fuel_16 True{}:
      +m = clip_plane(buf_a, n, plane, buf_b)
      clip_poly3.if_20(P.U64.is_lt(m, {P.U64{0, 3} : P.U64}), m, buf_a, buf_b, n, plane, _fuel_16, out)

def clip_poly3(+a: ClipVert, +b: ClipVert, +c: ClipVert, +out: List<&2, ClipVert>) -> P.U64:
  +buf_a = P.List.repeat(ClipVert, {12 : U32}, cv_zero())
  +buf_b = P.List.repeat(ClipVert, {12 : U32}, cv_zero())
  +buf_a = P.List.set_at(ClipVert, buf_a, U32.to_nat({0 : U32}), a)
  +buf_a = P.List.set_at(ClipVert, buf_a, U32.to_nat({1 : U32}), b)
  +buf_a = P.List.set_at(ClipVert, buf_a, U32.to_nat({2 : U32}), c)
  +n = {P.U64{0, 3} : P.U64}
  +plane = {0 : U32}
  clip_poly3.while_16(U32.to_nat(65536), U32.is_lt(plane, {7 : U32}), plane, buf_a, n, buf_b, out)

def transform_vertices_main.while_exit_24(+i: P.U64, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +verts: List<&2, P.I64>, +model: M_math3d_v2.Mat4, +view_proj: M_math3d_v2.Mat4, +normals: List<&2, P.I64>, +nm: List<&2, P.I64>, +uvs: List<&2, P.I64>) -> Unit:
  Unit{}

@unsafe def transform_vertices_main.if_27(cond: Bool, +u: P.I64, +uvs: List<&2, P.I64>, +q: P.U64, +v: P.I64, +clipv: List<&2, ClipVert>, +i: P.U64, +c: M_math3d_v2.Vec4, +nx: P.I64, +ny: P.I64, +nz: P.I64, +w: M_math3d_v2.Vec4, +n_verts: P.U64, +_fuel_23: Nat, +verts: List<&2, P.I64>, +model: M_math3d_v2.Mat4, +view_proj: M_math3d_v2.Mat4, +normals: List<&2, P.I64>, +nm: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      +u = P.List.get_i64(uvs, P.U64.to_u32(q))
      +v = P.List.get_i64(uvs, P.U64.to_u32(P.U64.add(q, {P.U64{0, 1} : P.U64})))
      +clipv = P.List.set_at(ClipVert, clipv, U32.to_nat(P.U64.to_u32(i)), {ClipVert{M_math3d_v2.Vec4.get_x(c), M_math3d_v2.Vec4.get_y(c), M_math3d_v2.Vec4.get_z(c), M_math3d_v2.Vec4.get_w(c), nx, ny, nz, u, v, M_math3d_v2.Vec4.get_x(w), M_math3d_v2.Vec4.get_y(w), M_math3d_v2.Vec4.get_z(w)} : ClipVert})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_vertices_main.while_23(_fuel_23, (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, model, view_proj, normals, nm, uvs)
    case False{}:
      +clipv = P.List.set_at(ClipVert, clipv, U32.to_nat(P.U64.to_u32(i)), {ClipVert{M_math3d_v2.Vec4.get_x(c), M_math3d_v2.Vec4.get_y(c), M_math3d_v2.Vec4.get_z(c), M_math3d_v2.Vec4.get_w(c), nx, ny, nz, u, v, M_math3d_v2.Vec4.get_x(w), M_math3d_v2.Vec4.get_y(w), M_math3d_v2.Vec4.get_z(w)} : ClipVert})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_vertices_main.while_23(_fuel_23, (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, model, view_proj, normals, nm, uvs)

@unsafe def transform_vertices_main.if_28(cond: Bool, +u: P.I64, +uvs: List<&2, P.I64>, +q: P.U64, +v: P.I64, +clipv: List<&2, ClipVert>, +i: P.U64, +c: M_math3d_v2.Vec4, +nx: P.I64, +ny: P.I64, +nz: P.I64, +w: M_math3d_v2.Vec4, +n_verts: P.U64, +_fuel_23: Nat, +verts: List<&2, P.I64>, +model: M_math3d_v2.Mat4, +view_proj: M_math3d_v2.Mat4, +normals: List<&2, P.I64>, +nm: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      +u = P.List.get_i64(uvs, P.U64.to_u32(q))
      +v = P.List.get_i64(uvs, P.U64.to_u32(P.U64.add(q, {P.U64{0, 1} : P.U64})))
      +clipv = P.List.set_at(ClipVert, clipv, U32.to_nat(P.U64.to_u32(i)), {ClipVert{M_math3d_v2.Vec4.get_x(c), M_math3d_v2.Vec4.get_y(c), M_math3d_v2.Vec4.get_z(c), M_math3d_v2.Vec4.get_w(c), nx, ny, nz, u, v, M_math3d_v2.Vec4.get_x(w), M_math3d_v2.Vec4.get_y(w), M_math3d_v2.Vec4.get_z(w)} : ClipVert})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_vertices_main.while_23(_fuel_23, (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, model, view_proj, normals, nm, uvs)
    case False{}:
      +clipv = P.List.set_at(ClipVert, clipv, U32.to_nat(P.U64.to_u32(i)), {ClipVert{M_math3d_v2.Vec4.get_x(c), M_math3d_v2.Vec4.get_y(c), M_math3d_v2.Vec4.get_z(c), M_math3d_v2.Vec4.get_w(c), nx, ny, nz, u, v, M_math3d_v2.Vec4.get_x(w), M_math3d_v2.Vec4.get_y(w), M_math3d_v2.Vec4.get_z(w)} : ClipVert})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_vertices_main.while_23(_fuel_23, (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, model, view_proj, normals, nm, uvs)

def transform_vertices_main.if_26(cond: Bool, +normals: List<&2, P.I64>, +p: P.U64, +nm: List<&2, P.I64>, +nx: P.I64, +ny: P.I64, +nz: P.I64, +q: P.U64, +uvs: List<&2, P.I64>, +clipv: List<&2, ClipVert>, +i: P.U64, +c: M_math3d_v2.Vec4, +w: M_math3d_v2.Vec4, +n_verts: P.U64, +_fuel_23: Nat, +verts: List<&2, P.I64>, +model: M_math3d_v2.Mat4, +view_proj: M_math3d_v2.Mat4) -> Unit:
  match cond:
    case True{}:
      +rx = P.List.get_i64(normals, P.U64.to_u32(p))
      +ry = P.List.get_i64(normals, P.U64.to_u32(P.U64.add(p, {P.U64{0, 1} : P.U64})))
      +rz = P.List.get_i64(normals, P.U64.to_u32(P.U64.add(p, {P.U64{0, 2} : P.U64})))
      +tx = P.I64.sar(P.I64.add(P.I64.add(P.I64.mul(P.List.get_i64(nm, {0 : U32}), rx), P.I64.mul(P.List.get_i64(nm, {1 : U32}), ry)), P.I64.mul(P.List.get_i64(nm, {2 : U32}), rz)), {16 : U32})
      +ty = P.I64.sar(P.I64.add(P.I64.add(P.I64.mul(P.List.get_i64(nm, {3 : U32}), rx), P.I64.mul(P.List.get_i64(nm, {4 : U32}), ry)), P.I64.mul(P.List.get_i64(nm, {5 : U32}), rz)), {16 : U32})
      +tz = P.I64.sar(P.I64.add(P.I64.add(P.I64.mul(P.List.get_i64(nm, {6 : U32}), rx), P.I64.mul(P.List.get_i64(nm, {7 : U32}), ry)), P.I64.mul(P.List.get_i64(nm, {8 : U32}), rz)), {16 : U32})
      +nn = M_math3d_v2.vec3_normalize(M_math3d_v2.vec3(tx, ty, tz))
      +nx = M_math3d_v2.Vec3.get_x(nn)
      +ny = M_math3d_v2.Vec3.get_y(nn)
      +nz = M_math3d_v2.Vec3.get_z(nn)
      +u = {P.I64{0, 0} : P.I64}
      +v = {P.I64{0, 0} : P.I64}
      transform_vertices_main.if_27(P.U64.is_lt(P.U64.add(q, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, uvs))), u, uvs, q, v, clipv, i, c, nx, ny, nz, w, n_verts, _fuel_23, verts, model, view_proj, normals, nm)
    case False{}:
      +u = {P.I64{0, 0} : P.I64}
      +v = {P.I64{0, 0} : P.I64}
      transform_vertices_main.if_28(P.U64.is_lt(P.U64.add(q, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, uvs))), u, uvs, q, v, clipv, i, c, nx, ny, nz, w, n_verts, _fuel_23, verts, model, view_proj, normals, nm)

@unsafe def transform_vertices_main.if_25(cond: Bool, +clipv: List<&2, ClipVert>, +i: P.U64, +n_verts: P.U64, +_fuel_23: Nat, +verts: List<&2, P.I64>, +model: M_math3d_v2.Mat4, +view_proj: M_math3d_v2.Mat4, +normals: List<&2, P.I64>, +nm: List<&2, P.I64>, +uvs: List<&2, P.I64>, +p: P.U64, +q: P.U64) -> Unit:
  match cond:
    case True{}:
      +clipv = P.List.set_at(ClipVert, clipv, U32.to_nat(P.U64.to_u32(i)), cv_zero())
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_vertices_main.while_23(_fuel_23, (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, model, view_proj, normals, nm, uvs)
    case False{}:
      +px = P.List.get_i64(verts, P.U64.to_u32(p))
      +py = P.List.get_i64(verts, P.U64.to_u32(P.U64.add(p, {P.U64{0, 1} : P.U64})))
      +pz = P.List.get_i64(verts, P.U64.to_u32(P.U64.add(p, {P.U64{0, 2} : P.U64})))
      +w = M_math3d_v2.mat4_transform_point4(model, px, py, pz)
      +c = M_math3d_v2.mat4_transform_point4(view_proj, M_math3d_v2.Vec4.get_x(w), M_math3d_v2.Vec4.get_y(w), M_math3d_v2.Vec4.get_z(w))
      +nx = {P.I64{0, 0} : P.I64}
      +ny = {P.I64{0, 0} : P.I64}
      +nz = {P.I64{0, 0} : P.I64}
      transform_vertices_main.if_26(P.U64.is_lt(P.U64.add(p, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, normals))), normals, p, nm, nx, ny, nz, q, uvs, clipv, i, c, w, n_verts, _fuel_23, verts, model, view_proj)

@unsafe def transform_vertices_main.while_23(_fuel_23: Nat, _cond: Bool, +i: P.U64, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +verts: List<&2, P.I64>, +model: M_math3d_v2.Mat4, +view_proj: M_math3d_v2.Mat4, +normals: List<&2, P.I64>, +nm: List<&2, P.I64>, +uvs: List<&2, P.I64>) -> Unit:
  match _fuel_23 _cond:
    case 0n _:
      transform_vertices_main.while_exit_24(i, n_verts, clipv, verts, model, view_proj, normals, nm, uvs)
    case 1n+_ False{}:
      transform_vertices_main.while_exit_24(i, n_verts, clipv, verts, model, view_proj, normals, nm, uvs)
    case 1n+_fuel_23 True{}:
      +p = P.U64.mul(i, {P.U64{0, 3} : P.U64})
      +q = P.U64.mul(i, {P.U64{0, 2} : P.U64})
      transform_vertices_main.if_25(P.U64.is_ge(P.U64.add(p, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, verts))), clipv, i, n_verts, _fuel_23, verts, model, view_proj, normals, nm, uvs, p, q)

def transform_vertices_main(+cfg: RenderCfg, +verts: List<&2, P.I64>, +normals: List<&2, P.I64>, +uvs: List<&2, P.I64>, +n_verts: P.U64, +view_proj: M_math3d_v2.Mat4, +model: M_math3d_v2.Mat4, +clipv: List<&2, ClipVert>) -> Unit:
  +nm = M_math3d_v2.mat4_normal_matrix(model)
  +i = {P.U64{0, 0} : P.U64}
  transform_vertices_main.while_23(U32.to_nat(65536), (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, model, view_proj, normals, nm, uvs)

def transform_vertices_shadow.while_exit_30(+i: P.U64, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +verts: List<&2, P.I64>, +mvp: M_math3d_v2.Mat4) -> Unit:
  Unit{}

@unsafe def transform_vertices_shadow.if_31(cond: Bool, +clipv: List<&2, ClipVert>, +i: P.U64, +n_verts: P.U64, +_fuel_29: Nat, +verts: List<&2, P.I64>, +mvp: M_math3d_v2.Mat4, +p: P.U64) -> Unit:
  match cond:
    case True{}:
      +clipv = P.List.set_at(ClipVert, clipv, U32.to_nat(P.U64.to_u32(i)), cv_zero())
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_vertices_shadow.while_29(_fuel_29, (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, mvp)
    case False{}:
      +c = M_math3d_v2.mat4_transform_point4(mvp, P.List.get_i64(verts, P.U64.to_u32(p)), P.List.get_i64(verts, P.U64.to_u32(P.U64.add(p, {P.U64{0, 1} : P.U64}))), P.List.get_i64(verts, P.U64.to_u32(P.U64.add(p, {P.U64{0, 2} : P.U64}))))
      +z = cv_zero()
      +clipv = P.List.set_at(ClipVert, clipv, U32.to_nat(P.U64.to_u32(i)), z)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      transform_vertices_shadow.while_29(_fuel_29, (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, mvp)

@unsafe def transform_vertices_shadow.while_29(_fuel_29: Nat, _cond: Bool, +i: P.U64, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +verts: List<&2, P.I64>, +mvp: M_math3d_v2.Mat4) -> Unit:
  match _fuel_29 _cond:
    case 0n _:
      transform_vertices_shadow.while_exit_30(i, n_verts, clipv, verts, mvp)
    case 1n+_ False{}:
      transform_vertices_shadow.while_exit_30(i, n_verts, clipv, verts, mvp)
    case 1n+_fuel_29 True{}:
      +p = P.U64.mul(i, {P.U64{0, 3} : P.U64})
      transform_vertices_shadow.if_31(P.U64.is_ge(P.U64.add(p, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, verts))), clipv, i, n_verts, _fuel_29, verts, mvp, p)

def transform_vertices_shadow(+verts: List<&2, P.I64>, +n_verts: P.U64, +light_vp: M_math3d_v2.Mat4, +model: M_math3d_v2.Mat4, +clipv: List<&2, ClipVert>) -> Unit:
  +mvp = M_math3d_v2.mat4_mul(light_vp, model)
  +i = {P.U64{0, 0} : P.U64}
  transform_vertices_shadow.while_29(U32.to_nat(65536), (P.U64.is_lt(i, n_verts) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), i, n_verts, clipv, verts, mvp)

def project_cv(+cv: ClipVert, +w: P.I64, +h: P.I64) -> PVert:
  +ndcx = M_math3d_v2.q16_div(ClipVert.get_cx(cv), ClipVert.get_cw(cv))
  +ndcy = M_math3d_v2.q16_div(ClipVert.get_cy(cv), ClipVert.get_cw(cv))
  +ndcz = M_math3d_v2.q16_div(ClipVert.get_cz(cv), ClipVert.get_cw(cv))
  {PVert{P.I64.div(P.I64.mul(P.I64.add(ndcx, C_remotion_animate_fixed.SCALE()), w), {P.I64{0, 2} : P.I64}), P.I64.div(P.I64.mul(P.I64.sub(C_remotion_animate_fixed.SCALE(), ndcy), h), {P.I64{0, 2} : P.I64}), P.I64.div(P.I64.add(ndcz, C_remotion_animate_fixed.SCALE()), {P.I64{0, 2} : P.I64}), M_math3d_v2.q16_div(C_remotion_animate_fixed.SCALE(), ClipVert.get_cw(cv)), ClipVert.get_wx(cv), ClipVert.get_wy(cv), ClipVert.get_wz(cv), ClipVert.get_nx(cv), ClipVert.get_ny(cv), ClipVert.get_nz(cv), ClipVert.get_u(cv), ClipVert.get_v(cv)} : PVert}

def persp_attr.if_32(cond: Bool, +p0: P.I64, +a0: P.I64, +p1: P.I64, +a1: P.I64, +p2: P.I64, +a2: P.I64, +psum: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.add(P.I64.add(P.I64.mul(p0, a0), P.I64.mul(p1, a1)), P.I64.mul(p2, a2)), psum)

def persp_attr(+a0: P.I64, +a1: P.I64, +a2: P.I64, +p0: P.I64, +p1: P.I64, +p2: P.I64, +psum: P.I64) -> P.I64:
  persp_attr.if_32(P.I64.is_le(psum, {P.I64{0, 0} : P.I64}), p0, a0, p1, a1, p2, a2, psum)

def interp_frag(+tri: TriProj, +p0: P.I64, +p1: P.I64, +p2: P.I64, +psum: P.I64) -> M_pbr3d.Frag:
  {M_pbr3d.Frag{persp_attr(PVert.get_wx(TriProj.get_v0(tri)), PVert.get_wx(TriProj.get_v1(tri)), PVert.get_wx(TriProj.get_v2(tri)), p0, p1, p2, psum), persp_attr(PVert.get_wy(TriProj.get_v0(tri)), PVert.get_wy(TriProj.get_v1(tri)), PVert.get_wy(TriProj.get_v2(tri)), p0, p1, p2, psum), persp_attr(PVert.get_wz(TriProj.get_v0(tri)), PVert.get_wz(TriProj.get_v1(tri)), PVert.get_wz(TriProj.get_v2(tri)), p0, p1, p2, psum), persp_attr(PVert.get_nx(TriProj.get_v0(tri)), PVert.get_nx(TriProj.get_v1(tri)), PVert.get_nx(TriProj.get_v2(tri)), p0, p1, p2, psum), persp_attr(PVert.get_ny(TriProj.get_v0(tri)), PVert.get_ny(TriProj.get_v1(tri)), PVert.get_ny(TriProj.get_v2(tri)), p0, p1, p2, psum), persp_attr(PVert.get_nz(TriProj.get_v0(tri)), PVert.get_nz(TriProj.get_v1(tri)), PVert.get_nz(TriProj.get_v2(tri)), p0, p1, p2, psum), persp_attr(PVert.get_u(TriProj.get_v0(tri)), PVert.get_u(TriProj.get_v1(tri)), PVert.get_u(TriProj.get_v2(tri)), p0, p1, p2, psum), persp_attr(PVert.get_v(TriProj.get_v0(tri)), PVert.get_v(TriProj.get_v1(tri)), PVert.get_v(TriProj.get_v2(tri)), p0, p1, p2, psum)} : M_pbr3d.Frag}

def edge_ab(+a: PVert, +b: PVert, +px: P.I64, +py: P.I64) -> P.I64:
  P.I64.sub(P.I64.mul(P.I64.sub(PVert.get_sx(b), PVert.get_sx(a)), P.I64.sub(py, PVert.get_sy(a))), P.I64.mul(P.I64.sub(PVert.get_sy(b), PVert.get_sy(a)), P.I64.sub(px, PVert.get_sx(a))))

def edge_inside.if_34(cond: Bool, +a: PVert, +b: PVert) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      (P.I64.is_lt(PVert.get_sy(a), PVert.get_sy(b)) || (P.I64.is_eq(PVert.get_sy(a), PVert.get_sy(b)) && P.I64.is_lt(PVert.get_sx(a), PVert.get_sx(b))))

def edge_inside.if_33(cond: Bool, +e: P.I64, +a: PVert, +b: PVert) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      edge_inside.if_34(P.I64.is_lt(e, {P.I64{0, 0} : P.I64}), a, b)

def edge_inside(+e: P.I64, +a: PVert, +b: PVert) -> Bool:
  edge_inside.if_33(P.I64.is_gt(e, {P.I64{0, 0} : P.I64}), e, a, b)

def floor_q16.if_35(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(v, C_remotion_animate_fixed.SCALE())
    case False{}:
      P.I64.neg(P.I64.div(P.I64.sub(P.I64.add(P.I64.neg(v), C_remotion_animate_fixed.SCALE()), {P.I64{0, 1} : P.I64}), C_remotion_animate_fixed.SCALE()))

def floor_q16(+v: P.I64) -> P.I64:
  floor_q16.if_35(P.I64.is_ge(v, {P.I64{0, 0} : P.I64}), v)

def min_i64.if_36(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def min_i64(+a: P.I64, +b: P.I64) -> P.I64:
  min_i64.if_36(P.I64.is_lt(a, b), a, b)

def max_i64.if_37(cond: Bool, +a: P.I64, +b: P.I64) -> P.I64:
  match cond:
    case True{}:
      a
    case False{}:
      b

def max_i64(+a: P.I64, +b: P.I64) -> P.I64:
  max_i64.if_37(P.I64.is_gt(a, b), a, b)

def tri_bbox.if_42(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_43(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_41(cond: Bool, +y1: P.I64, +h: P.I64, +x0: P.I64, +x1: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y1 = h
      tri_bbox.if_42((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)
    case False{}:
      tri_bbox.if_43((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)

def tri_bbox.if_45(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_46(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_44(cond: Bool, +y1: P.I64, +h: P.I64, +x0: P.I64, +x1: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y1 = h
      tri_bbox.if_45((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)
    case False{}:
      tri_bbox.if_46((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)

def tri_bbox.if_40(cond: Bool, +x1: P.I64, +w: P.I64, +y1: P.I64, +h: P.I64, +x0: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +x1 = w
      tri_bbox.if_41(P.I64.is_gt(y1, h), y1, h, x0, x1, y0)
    case False{}:
      tri_bbox.if_44(P.I64.is_gt(y1, h), y1, h, x0, x1, y0)

def tri_bbox.if_49(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_50(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_48(cond: Bool, +y1: P.I64, +h: P.I64, +x0: P.I64, +x1: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y1 = h
      tri_bbox.if_49((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)
    case False{}:
      tri_bbox.if_50((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)

def tri_bbox.if_52(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_53(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_51(cond: Bool, +y1: P.I64, +h: P.I64, +x0: P.I64, +x1: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y1 = h
      tri_bbox.if_52((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)
    case False{}:
      tri_bbox.if_53((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)

def tri_bbox.if_47(cond: Bool, +x1: P.I64, +w: P.I64, +y1: P.I64, +h: P.I64, +x0: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +x1 = w
      tri_bbox.if_48(P.I64.is_gt(y1, h), y1, h, x0, x1, y0)
    case False{}:
      tri_bbox.if_51(P.I64.is_gt(y1, h), y1, h, x0, x1, y0)

def tri_bbox.if_39(cond: Bool, +y0: P.I64, +x1: P.I64, +w: P.I64, +y1: P.I64, +h: P.I64, +x0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y0 = {P.I64{0, 0} : P.I64}
      tri_bbox.if_40(P.I64.is_gt(x1, w), x1, w, y1, h, x0, y0)
    case False{}:
      tri_bbox.if_47(P.I64.is_gt(x1, w), x1, w, y1, h, x0, y0)

def tri_bbox.if_57(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_58(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_56(cond: Bool, +y1: P.I64, +h: P.I64, +x0: P.I64, +x1: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y1 = h
      tri_bbox.if_57((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)
    case False{}:
      tri_bbox.if_58((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)

def tri_bbox.if_60(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_61(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_59(cond: Bool, +y1: P.I64, +h: P.I64, +x0: P.I64, +x1: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y1 = h
      tri_bbox.if_60((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)
    case False{}:
      tri_bbox.if_61((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)

def tri_bbox.if_55(cond: Bool, +x1: P.I64, +w: P.I64, +y1: P.I64, +h: P.I64, +x0: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +x1 = w
      tri_bbox.if_56(P.I64.is_gt(y1, h), y1, h, x0, x1, y0)
    case False{}:
      tri_bbox.if_59(P.I64.is_gt(y1, h), y1, h, x0, x1, y0)

def tri_bbox.if_64(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_65(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_63(cond: Bool, +y1: P.I64, +h: P.I64, +x0: P.I64, +x1: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y1 = h
      tri_bbox.if_64((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)
    case False{}:
      tri_bbox.if_65((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)

def tri_bbox.if_67(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_68(cond: Bool, +x0: P.I64, +x1: P.I64, +y0: P.I64, +y1: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}
    case False{}:
      {Some{P.Tup4{x0, x1, y0, y1}} : Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>}

def tri_bbox.if_66(cond: Bool, +y1: P.I64, +h: P.I64, +x0: P.I64, +x1: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y1 = h
      tri_bbox.if_67((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)
    case False{}:
      tri_bbox.if_68((P.I64.is_ge(x0, x1) || P.I64.is_ge(y0, y1)), x0, x1, y0, y1)

def tri_bbox.if_62(cond: Bool, +x1: P.I64, +w: P.I64, +y1: P.I64, +h: P.I64, +x0: P.I64, +y0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +x1 = w
      tri_bbox.if_63(P.I64.is_gt(y1, h), y1, h, x0, x1, y0)
    case False{}:
      tri_bbox.if_66(P.I64.is_gt(y1, h), y1, h, x0, x1, y0)

def tri_bbox.if_54(cond: Bool, +y0: P.I64, +x1: P.I64, +w: P.I64, +y1: P.I64, +h: P.I64, +x0: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +y0 = {P.I64{0, 0} : P.I64}
      tri_bbox.if_55(P.I64.is_gt(x1, w), x1, w, y1, h, x0, y0)
    case False{}:
      tri_bbox.if_62(P.I64.is_gt(x1, w), x1, w, y1, h, x0, y0)

def tri_bbox.if_38(cond: Bool, +x0: P.I64, +y0: P.I64, +x1: P.I64, +w: P.I64, +y1: P.I64, +h: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  match cond:
    case True{}:
      +x0 = {P.I64{0, 0} : P.I64}
      tri_bbox.if_39(P.I64.is_lt(y0, {P.I64{0, 0} : P.I64}), y0, x1, w, y1, h, x0)
    case False{}:
      tri_bbox.if_54(P.I64.is_lt(y0, {P.I64{0, 0} : P.I64}), y0, x1, w, y1, h, x0)

def tri_bbox(+t: TriProj, +w: P.I64, +h: P.I64) -> Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>:
  +minx = min_i64(min_i64(PVert.get_sx(TriProj.get_v0(t)), PVert.get_sx(TriProj.get_v1(t))), PVert.get_sx(TriProj.get_v2(t)))
  +maxx = max_i64(max_i64(PVert.get_sx(TriProj.get_v0(t)), PVert.get_sx(TriProj.get_v1(t))), PVert.get_sx(TriProj.get_v2(t)))
  +miny = min_i64(min_i64(PVert.get_sy(TriProj.get_v0(t)), PVert.get_sy(TriProj.get_v1(t))), PVert.get_sy(TriProj.get_v2(t)))
  +maxy = max_i64(max_i64(PVert.get_sy(TriProj.get_v0(t)), PVert.get_sy(TriProj.get_v1(t))), PVert.get_sy(TriProj.get_v2(t)))
  +x0 = floor_q16(minx)
  +x1 = P.I64.add(floor_q16(maxx), {P.I64{0, 1} : P.I64})
  +y0 = floor_q16(miny)
  +y1 = P.I64.add(floor_q16(maxy), {P.I64{0, 1} : P.I64})
  tri_bbox.if_38(P.I64.is_lt(x0, {P.I64{0, 0} : P.I64}), x0, y0, x1, w, y1, h)

def rgba_clear.while_exit_70(+i: P.U64, +pixels: P.U64, +rgba: List<&2, U32>, +r: U32, +g: U32, +b: U32) -> Unit:
  Unit{}

@unsafe def rgba_clear.if_71(cond: Bool, +rgba: List<&2, U32>, +off: P.U64, +r: U32, +g: U32, +b: U32, +i: P.U64, +pixels: P.U64, +_fuel_69: Nat) -> Unit:
  match cond:
    case True{}:
      +rgba = P.List.set_at(U32, rgba, U32.to_nat(P.U64.to_u32(off)), r)
      +rgba = P.List.set_at(U32, rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), g)
      +rgba = P.List.set_at(U32, rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), b)
      +rgba = P.List.set_at(U32, rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))), {255 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      rgba_clear.while_69(_fuel_69, P.U64.is_lt(i, pixels), i, pixels, rgba, r, g, b)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      rgba_clear.while_69(_fuel_69, P.U64.is_lt(i, pixels), i, pixels, rgba, r, g, b)

@unsafe def rgba_clear.while_69(_fuel_69: Nat, _cond: Bool, +i: P.U64, +pixels: P.U64, +rgba: List<&2, U32>, +r: U32, +g: U32, +b: U32) -> Unit:
  match _fuel_69 _cond:
    case 0n _:
      rgba_clear.while_exit_70(i, pixels, rgba, r, g, b)
    case 1n+_ False{}:
      rgba_clear.while_exit_70(i, pixels, rgba, r, g, b)
    case 1n+_fuel_69 True{}:
      +off = P.U64.mul(i, {P.U64{0, 4} : P.U64})
      rgba_clear.if_71(P.U64.is_lt(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, rgba))), rgba, off, r, g, b, i, pixels, _fuel_69)

def rgba_clear(+rgba: List<&2, U32>, +pixels: P.U64, +r: U32, +g: U32, +b: U32) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  rgba_clear.while_69(U32.to_nat(65536), P.U64.is_lt(i, pixels), i, pixels, rgba, r, g, b)

def zbuf_clear.while_exit_73(+i: P.U64, +pixels: P.U64, +zbuf: List<&2, P.I32>) -> Unit:
  Unit{}

def zbuf_clear.while_72(_fuel_72: Nat, _cond: Bool, +i: P.U64, +pixels: P.U64, +zbuf: List<&2, P.I32>) -> Unit:
  match _fuel_72 _cond:
    case 0n _:
      zbuf_clear.while_exit_73(i, pixels, zbuf)
    case 1n+_ False{}:
      zbuf_clear.while_exit_73(i, pixels, zbuf)
    case 1n+_fuel_72 True{}:
      +zbuf = P.List.set_at(P.I32, zbuf, U32.to_nat(P.U64.to_u32(i)), ZBUF_FAR())
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      zbuf_clear.while_72(_fuel_72, (P.U64.is_lt(i, pixels) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, zbuf)))), i, pixels, zbuf)

def zbuf_clear(+zbuf: List<&2, P.I32>, +pixels: P.U64) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  zbuf_clear.while_72(U32.to_nat(65536), (P.U64.is_lt(i, pixels) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, zbuf)))), i, pixels, zbuf)

def pixel_pass.if_77(cond: Bool, +rgba: List<&2, U32>, +off: P.U64, +out: M_pbr3d.RgbOut, +zbuf: List<&2, P.I32>, +idx: P.U64, +depth: P.I32) -> Unit:
  match cond:
    case True{}:
      +rgba = P.List.set_at(U32, rgba, U32.to_nat(P.U64.to_u32(off)), M_pbr3d.RgbOut.get_r(out))
      +rgba = P.List.set_at(U32, rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), M_pbr3d.RgbOut.get_g(out))
      +rgba = P.List.set_at(U32, rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), M_pbr3d.RgbOut.get_b(out))
      +rgba = P.List.set_at(U32, rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))), {255 : U32})
      +zbuf = P.List.set_at(P.I32, zbuf, U32.to_nat(P.U64.to_u32(idx)), depth)
      Unit{}
    case False{}:
      Unit{}

def pixel_pass.match_76(+scrut: Maybe<&2, M_pbr3d.RgbOut>, +idx: P.U64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +depth: P.I32) -> Unit:
  match scrut:
    case Some{+out}:
      +off = P.U64.mul(idx, {P.U64{0, 4} : P.U64})
      pixel_pass.if_77(P.U64.is_lt(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, rgba))), rgba, off, out, zbuf, idx, depth)
    case None{}:
      Unit{}

def pixel_pass.if_75(cond: Bool, +tri: TriProj, +p0: P.I64, +p1: P.I64, +p2: P.I64, +psum: P.I64, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64, +idx: P.U64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +depth: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +frag = interp_frag(tri, p0, p1, p2, psum)
      pixel_pass.match_76(M_pbr3d.shade_frag(scfg, frag, m, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx), idx, rgba, zbuf, depth)

def pixel_pass.if_74(cond: Bool, +w0: P.I64, +tri: TriProj, +w1: P.I64, +w2: P.I64, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64, +idx: P.U64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +depth: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +p0 = P.I64.sar(P.I64.mul(w0, PVert.get_invw(TriProj.get_v0(tri))), {16 : U32})
      +p1 = P.I64.sar(P.I64.mul(w1, PVert.get_invw(TriProj.get_v1(tri))), {16 : U32})
      +p2 = P.I64.sar(P.I64.mul(w2, PVert.get_invw(TriProj.get_v2(tri))), {16 : U32})
      +psum = P.I64.add(P.I64.add(p0, p1), p2)
      pixel_pass.if_75(P.I64.is_le(psum, {P.I64{0, 0} : P.I64}), tri, p0, p1, p2, psum, scfg, m, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx, idx, rgba, zbuf, depth)

def pixel_pass(+cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +tri: TriProj, +e0: P.I64, +e1: P.I64, +e2: P.I64, +den_q: P.I64, +px: P.I64, +py: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  +w0 = P.I64.div(e0, den_q)
  +w1 = P.I64.div(e1, den_q)
  +w2 = P.I64.div(e2, den_q)
  +dsum = P.I64.add(P.I64.add(P.I64.mul(w0, PVert.get_depth(TriProj.get_v0(tri))), P.I64.mul(w1, PVert.get_depth(TriProj.get_v1(tri)))), P.I64.mul(w2, PVert.get_depth(TriProj.get_v2(tri))))
  +depth = P.I64.to_i32(C_remotion_animate_fixed.clamp_i64(P.I64.sar(dsum, {16 : U32}), {P.I64{0, 0} : P.I64}, {P.I64{0, 1000000} : P.I64}))
  +idx = P.U64.add(P.U64.mul(P.I64.to_u64(py), P.U64.from_u32(RenderCfg.get_width(cfg))), P.I64.to_u64(px))
  pixel_pass.if_74((P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(P.I32, zbuf))) || P.I32.is_ge(depth, P.List.get_i32(zbuf, P.U64.to_u32(idx)))), w0, tri, w1, w2, scfg, m, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx, idx, rgba, zbuf, depth)

def raster_tri.while_exit_83(+py: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  Unit{}

@unsafe def raster_tri.while_exit_85(+px: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +pyc: P.I64, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +py: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +_fuel_82: Nat) -> Unit:
  +py = P.I64.add(py, {P.I64{0, 1} : P.I64})
  raster_tri.while_82(_fuel_82, P.I64.is_lt(py, P.Tup4.get_3(P.I64, P.I64, P.I64, P.I64, bb)), py, bb, tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

@unsafe def raster_tri.if_86(cond: Bool, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +tri: TriProj, +e0: P.I64, +e1: P.I64, +e2: P.I64, +den_q: P.I64, +px: P.I64, +py: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +_fuel_84: Nat, +pyc: P.I64, +_fuel_82: Nat) -> Unit:
  match cond:
    case True{}:
      _ = pixel_pass(cfg, scfg, m, mat_idx, tri, e0, e1, e2, den_q, px, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      raster_tri.while_84(_fuel_84, P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_82)
    case False{}:
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      raster_tri.while_84(_fuel_84, P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_82)

@unsafe def raster_tri.while_84(_fuel_84: Nat, _cond: Bool, +px: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +pyc: P.I64, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +py: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +_fuel_82: Nat) -> Unit:
  match _fuel_84 _cond:
    case 0n _:
      raster_tri.while_exit_85(px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_82)
    case 1n+_ False{}:
      raster_tri.while_exit_85(px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_82)
    case 1n+_fuel_84 True{}:
      +pxc = P.I64.add(P.I64.mul(px, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +e0 = edge_ab(TriProj.get_v1(tri), TriProj.get_v2(tri), pxc, pyc)
      +e1 = edge_ab(TriProj.get_v2(tri), TriProj.get_v0(tri), pxc, pyc)
      +e2 = edge_ab(TriProj.get_v0(tri), TriProj.get_v1(tri), pxc, pyc)
      raster_tri.if_86(((edge_inside(e0, TriProj.get_v1(tri), TriProj.get_v2(tri)) && edge_inside(e1, TriProj.get_v2(tri), TriProj.get_v0(tri))) && edge_inside(e2, TriProj.get_v0(tri), TriProj.get_v1(tri))), cfg, scfg, m, mat_idx, tri, e0, e1, e2, den_q, px, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, bb, _fuel_84, pyc, _fuel_82)

@unsafe def raster_tri.while_82(_fuel_82: Nat, _cond: Bool, +py: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match _fuel_82 _cond:
    case 0n _:
      raster_tri.while_exit_83(py, bb, tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case 1n+_ False{}:
      raster_tri.while_exit_83(py, bb, tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case 1n+_fuel_82 True{}:
      +pyc = P.I64.add(P.I64.mul(py, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +px = P.Tup4.get_0(P.I64, P.I64, P.I64, P.I64, bb)
      raster_tri.while_84(U32.to_nat(65536), P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_82)

def raster_tri.match_81(+scrut: Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match scrut:
    case Some{+v}:
      +bb = v
      +py = P.Tup4.get_2(P.I64, P.I64, P.I64, P.I64, bb)
      raster_tri.while_82(U32.to_nat(65536), P.I64.is_lt(py, P.Tup4.get_3(P.I64, P.I64, P.I64, P.I64, bb)), py, bb, tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case None{}:
      Unit{}

def raster_tri.if_80(cond: Bool, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      raster_tri.match_81(tri_bbox(tri, P.I64.from_u32(RenderCfg.get_width(cfg)), P.I64.from_u32(RenderCfg.get_height(cfg))), tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def raster_tri.while_exit_90(+py: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  Unit{}

@unsafe def raster_tri.while_exit_92(+px: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +pyc: P.I64, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +py: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +_fuel_89: Nat) -> Unit:
  +py = P.I64.add(py, {P.I64{0, 1} : P.I64})
  raster_tri.while_89(_fuel_89, P.I64.is_lt(py, P.Tup4.get_3(P.I64, P.I64, P.I64, P.I64, bb)), py, bb, tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

@unsafe def raster_tri.if_93(cond: Bool, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +tri: TriProj, +e0: P.I64, +e1: P.I64, +e2: P.I64, +den_q: P.I64, +px: P.I64, +py: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +_fuel_91: Nat, +pyc: P.I64, +_fuel_89: Nat) -> Unit:
  match cond:
    case True{}:
      _ = pixel_pass(cfg, scfg, m, mat_idx, tri, e0, e1, e2, den_q, px, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      raster_tri.while_91(_fuel_91, P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_89)
    case False{}:
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      raster_tri.while_91(_fuel_91, P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_89)

@unsafe def raster_tri.while_91(_fuel_91: Nat, _cond: Bool, +px: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +pyc: P.I64, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +py: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +_fuel_89: Nat) -> Unit:
  match _fuel_91 _cond:
    case 0n _:
      raster_tri.while_exit_92(px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_89)
    case 1n+_ False{}:
      raster_tri.while_exit_92(px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_89)
    case 1n+_fuel_91 True{}:
      +pxc = P.I64.add(P.I64.mul(px, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +e0 = edge_ab(TriProj.get_v1(tri), TriProj.get_v2(tri), pxc, pyc)
      +e1 = edge_ab(TriProj.get_v2(tri), TriProj.get_v0(tri), pxc, pyc)
      +e2 = edge_ab(TriProj.get_v0(tri), TriProj.get_v1(tri), pxc, pyc)
      raster_tri.if_93(((edge_inside(e0, TriProj.get_v1(tri), TriProj.get_v2(tri)) && edge_inside(e1, TriProj.get_v2(tri), TriProj.get_v0(tri))) && edge_inside(e2, TriProj.get_v0(tri), TriProj.get_v1(tri))), cfg, scfg, m, mat_idx, tri, e0, e1, e2, den_q, px, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, bb, _fuel_91, pyc, _fuel_89)

@unsafe def raster_tri.while_89(_fuel_89: Nat, _cond: Bool, +py: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match _fuel_89 _cond:
    case 0n _:
      raster_tri.while_exit_90(py, bb, tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case 1n+_ False{}:
      raster_tri.while_exit_90(py, bb, tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case 1n+_fuel_89 True{}:
      +pyc = P.I64.add(P.I64.mul(py, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +px = P.Tup4.get_0(P.I64, P.I64, P.I64, P.I64, bb)
      raster_tri.while_91(U32.to_nat(65536), P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, cfg, scfg, m, mat_idx, den_q, py, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, _fuel_89)

def raster_tri.match_88(+scrut: Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match scrut:
    case Some{+v}:
      +bb = v
      +py = P.Tup4.get_2(P.I64, P.I64, P.I64, P.I64, bb)
      raster_tri.while_89(U32.to_nat(65536), P.I64.is_lt(py, P.Tup4.get_3(P.I64, P.I64, P.I64, P.I64, bb)), py, bb, tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case None{}:
      Unit{}

def raster_tri.if_87(cond: Bool, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +den_q: P.I64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      raster_tri.match_88(tri_bbox(tri, P.I64.from_u32(RenderCfg.get_width(cfg)), P.I64.from_u32(RenderCfg.get_height(cfg))), tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def raster_tri.if_79(cond: Bool, +tri: TriProj, +area: P.I64, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      +tmp = TriProj.get_v1(tri)
      +area = P.I64.neg(area)
      +den_q = P.I64.sar(area, {16 : U32})
      raster_tri.if_80(P.I64.is_le(den_q, {P.I64{0, 0} : P.I64}), tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case False{}:
      +den_q = P.I64.sar(area, {16 : U32})
      raster_tri.if_87(P.I64.is_le(den_q, {P.I64{0, 0} : P.I64}), tri, cfg, scfg, m, mat_idx, den_q, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def raster_tri.if_78(cond: Bool, +area: P.I64, +tri: TriProj, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      raster_tri.if_79(P.I64.is_lt(area, {P.I64{0, 0} : P.I64}), tri, area, cfg, scfg, m, mat_idx, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def raster_tri(+cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +tri_in: TriProj, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  +tri = tri_in
  +area = P.I64.sub(P.I64.mul(P.I64.sub(PVert.get_sx(TriProj.get_v1(tri)), PVert.get_sx(TriProj.get_v0(tri))), P.I64.sub(PVert.get_sy(TriProj.get_v2(tri)), PVert.get_sy(TriProj.get_v0(tri)))), P.I64.mul(P.I64.sub(PVert.get_sy(TriProj.get_v1(tri)), PVert.get_sy(TriProj.get_v0(tri))), P.I64.sub(PVert.get_sx(TriProj.get_v2(tri)), PVert.get_sx(TriProj.get_v0(tri)))))
  raster_tri.if_78((P.I64.is_eq(area, {P.I64{0, 0} : P.I64}) || (U32.is_ne(RenderCfg.get_cull_backfaces(cfg), {0 : U32}) && P.I64.is_gt(area, {P.I64{0, 0} : P.I64}))), area, tri, cfg, scfg, m, mat_idx, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def draw_clipped.while_exit_96(+i: P.U64, +n: P.U64, +poly: List<&2, ClipVert>, +w: P.I64, +h: P.I64, +p0: PVert, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  Unit{}

def draw_clipped.while_95(_fuel_95: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +poly: List<&2, ClipVert>, +w: P.I64, +h: P.I64, +p0: PVert, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match _fuel_95 _cond:
    case 0n _:
      draw_clipped.while_exit_96(i, n, poly, w, h, p0, cfg, scfg, m, mat_idx, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case 1n+_ False{}:
      draw_clipped.while_exit_96(i, n, poly, w, h, p0, cfg, scfg, m, mat_idx, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case 1n+_fuel_95 True{}:
      +p1 = project_cv(P.List.get_or(ClipVert, poly, U32.to_nat(P.U64.to_u32(i)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}), w, h)
      +p2 = project_cv(P.List.get_or(ClipVert, poly, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}), w, h)
      +tri = {TriProj{p0, p1, p2} : TriProj}
      _ = raster_tri(cfg, scfg, m, mat_idx, tri, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_clipped.while_95(_fuel_95, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), n), i, n, poly, w, h, p0, cfg, scfg, m, mat_idx, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def draw_clipped.if_94(cond: Bool, +cfg: RenderCfg, +poly: List<&2, ClipVert>, +n: P.U64, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +w = P.I64.from_u32(RenderCfg.get_width(cfg))
      +h = P.I64.from_u32(RenderCfg.get_height(cfg))
      +p0 = project_cv(P.List.get_or(ClipVert, poly, U32.to_nat({0 : U32}), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}), w, h)
      +i = {P.U64{0, 1} : P.U64}
      draw_clipped.while_95(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), n), i, n, poly, w, h, p0, cfg, scfg, m, mat_idx, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def draw_clipped(+cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +m: M_pbr3d.MatInfo, +mat_idx: P.U64, +a: ClipVert, +b: ClipVert, +c: ClipVert, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Unit:
  +poly = P.List.repeat(ClipVert, {12 : U32}, cv_zero())
  +n = clip_poly3(a, b, c, poly)
  draw_clipped.if_94(P.U64.is_lt(n, {P.U64{0, 3} : P.U64}), cfg, poly, n, scfg, m, mat_idx, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def render_scene.while_exit_100(+tri: P.U64, +n_tris: P.U64, +indices: List<&2, U32>, +tri_mat: List<&2, U32>, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +mat_rgba: List<&2, U32>, +mat_params: List<&2, P.I64>, +mat_tex_meta: List<&2, U32>, +mat_uv_xform: List<&2, P.I64>, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Bool:
  {True{} : Bool}

@unsafe def render_scene.if_102(cond: Bool, +tri_mat: List<&2, U32>, +tri: P.U64, +mat_rgba: List<&2, U32>, +mat_params: List<&2, P.I64>, +mat_tex_meta: List<&2, U32>, +mat_uv_xform: List<&2, P.I64>, +clipv: List<&2, ClipVert>, +ia: P.U64, +ib: P.U64, +ic: P.U64, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +n_tris: P.U64, +_fuel_99: Nat, +indices: List<&2, U32>, +n_verts: P.U64) -> Bool:
  match cond:
    case True{}:
      +mi = P.U64.from_u32(P.List.get_u32(tri_mat, P.U64.to_u32(tri)))
      +m = M_pbr3d.load_mat_info(mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, mi)
      +a = P.List.get_or(ClipVert, clipv, U32.to_nat(P.U64.to_u32(ia)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert})
      +b = P.List.get_or(ClipVert, clipv, U32.to_nat(P.U64.to_u32(ib)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert})
      +c = P.List.get_or(ClipVert, clipv, U32.to_nat(P.U64.to_u32(ic)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert})
      _ = draw_clipped(cfg, scfg, m, mi, a, b, c, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
      +tri = P.U64.add(tri, {P.U64{0, 1} : P.U64})
      render_scene.while_99(_fuel_99, P.U64.is_lt(tri, n_tris), tri, n_tris, indices, tri_mat, n_verts, clipv, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, cfg, scfg, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case False{}:
      +tri = P.U64.add(tri, {P.U64{0, 1} : P.U64})
      render_scene.while_99(_fuel_99, P.U64.is_lt(tri, n_tris), tri, n_tris, indices, tri_mat, n_verts, clipv, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, cfg, scfg, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

@unsafe def render_scene.if_101(cond: Bool, +indices: List<&2, U32>, +io: P.U64, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +tri_mat: List<&2, U32>, +tri: P.U64, +mat_rgba: List<&2, U32>, +mat_params: List<&2, P.I64>, +mat_tex_meta: List<&2, U32>, +mat_uv_xform: List<&2, P.I64>, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +n_tris: P.U64, +_fuel_99: Nat) -> Bool:
  match cond:
    case True{}:
      +ia = P.U64.from_u32(P.List.get_u32(indices, P.U64.to_u32(io)))
      +ib = P.U64.from_u32(P.List.get_u32(indices, P.U64.to_u32(P.U64.add(io, {P.U64{0, 1} : P.U64}))))
      +ic = P.U64.from_u32(P.List.get_u32(indices, P.U64.to_u32(P.U64.add(io, {P.U64{0, 2} : P.U64}))))
      render_scene.if_102((((((P.U64.is_lt(ia, n_verts) && P.U64.is_lt(ib, n_verts)) && P.U64.is_lt(ic, n_verts)) && P.U64.is_lt(ia, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))) && P.U64.is_lt(ib, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))) && P.U64.is_lt(ic, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), tri_mat, tri, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, clipv, ia, ib, ic, cfg, scfg, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, n_tris, _fuel_99, indices, n_verts)
    case False{}:
      +tri = P.U64.add(tri, {P.U64{0, 1} : P.U64})
      render_scene.while_99(_fuel_99, P.U64.is_lt(tri, n_tris), tri, n_tris, indices, tri_mat, n_verts, clipv, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, cfg, scfg, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

@unsafe def render_scene.while_99(_fuel_99: Nat, _cond: Bool, +tri: P.U64, +n_tris: P.U64, +indices: List<&2, U32>, +tri_mat: List<&2, U32>, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +mat_rgba: List<&2, U32>, +mat_params: List<&2, P.I64>, +mat_tex_meta: List<&2, U32>, +mat_uv_xform: List<&2, P.I64>, +cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Bool:
  match _fuel_99 _cond:
    case 0n _:
      render_scene.while_exit_100(tri, n_tris, indices, tri_mat, n_verts, clipv, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, cfg, scfg, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case 1n+_ False{}:
      render_scene.while_exit_100(tri, n_tris, indices, tri_mat, n_verts, clipv, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, cfg, scfg, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)
    case 1n+_fuel_99 True{}:
      +io = P.U64.mul(tri, {P.U64{0, 3} : P.U64})
      render_scene.if_101((P.U64.is_lt(P.U64.add(io, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, indices))) && P.U64.is_lt(tri, P.U64.from_u32(P.List.len_u32(U32, tri_mat)))), indices, io, n_verts, clipv, tri_mat, tri, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, cfg, scfg, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, n_tris, _fuel_99)

def render_scene.if_98(cond: Bool, +rgba: List<&2, U32>, +pixels: P.U64, +cfg: RenderCfg, +zbuf: List<&2, P.I32>, +verts: List<&2, P.I64>, +normals: List<&2, P.I64>, +uvs: List<&2, P.I64>, +n_verts: P.U64, +view_proj: M_math3d_v2.Mat4, +model: M_math3d_v2.Mat4, +clipv: List<&2, ClipVert>, +n_tris: P.U64, +indices: List<&2, U32>, +tri_mat: List<&2, U32>, +mat_rgba: List<&2, U32>, +mat_params: List<&2, P.I64>, +mat_tex_meta: List<&2, U32>, +mat_uv_xform: List<&2, P.I64>, +scfg: M_pbr3d.ShadeCfg, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = rgba_clear(rgba, pixels, RenderCfg.get_clear_r(cfg), RenderCfg.get_clear_g(cfg), RenderCfg.get_clear_b(cfg))
      _ = zbuf_clear(zbuf, pixels)
      _ = transform_vertices_main(cfg, verts, normals, uvs, n_verts, view_proj, model, clipv)
      +tri = {P.U64{0, 0} : P.U64}
      render_scene.while_99(U32.to_nat(65536), P.U64.is_lt(tri, n_tris), tri, n_tris, indices, tri_mat, n_verts, clipv, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, cfg, scfg, rgba, zbuf, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def render_scene.if_97(cond: Bool, +rgba: List<&2, U32>, +pixels: P.U64, +zbuf: List<&2, P.I32>, +clipv: List<&2, ClipVert>, +n_verts: P.U64, +cfg: RenderCfg, +verts: List<&2, P.I64>, +normals: List<&2, P.I64>, +uvs: List<&2, P.I64>, +view_proj: M_math3d_v2.Mat4, +model: M_math3d_v2.Mat4, +n_tris: P.U64, +indices: List<&2, U32>, +tri_mat: List<&2, U32>, +mat_rgba: List<&2, U32>, +mat_params: List<&2, P.I64>, +mat_tex_meta: List<&2, U32>, +mat_uv_xform: List<&2, P.I64>, +scfg: M_pbr3d.ShadeCfg, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      render_scene.if_98(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, rgba)), P.U64.mul(pixels, {P.U64{0, 4} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, zbuf)), pixels)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(ClipVert, clipv)), n_verts)), rgba, pixels, cfg, zbuf, verts, normals, uvs, n_verts, view_proj, model, clipv, n_tris, indices, tri_mat, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, scfg, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def render_scene(+cfg: RenderCfg, +scfg: M_pbr3d.ShadeCfg, +view_proj: M_math3d_v2.Mat4, +model: M_math3d_v2.Mat4, +n_verts: P.U64, +n_tris: P.U64, +n_lights: P.U64, +verts: List<&2, P.I64>, +normals: List<&2, P.I64>, +uvs: List<&2, P.I64>, +indices: List<&2, U32>, +tri_mat: List<&2, U32>, +mat_rgba: List<&2, U32>, +mat_params: List<&2, P.I64>, +mat_tex_meta: List<&2, U32>, +mat_uv_xform: List<&2, P.I64>, +mat_emissive: List<&2, P.I64>, +shadow_zbuf: List<&2, P.I32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +tex_rgba: List<&2, U32>, +rgba: List<&2, U32>, +zbuf: List<&2, P.I32>, +clipv: List<&2, ClipVert>) -> Bool:
  +w = P.U64.from_u32(RenderCfg.get_width(cfg))
  +h = P.U64.from_u32(RenderCfg.get_height(cfg))
  +pixels = P.U64.mul(w, h)
  render_scene.if_97(((P.U64.is_eq(w, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(h, {P.U64{0, 0} : P.U64})) || P.U64.is_eq(pixels, {P.U64{0, 0} : P.U64})), rgba, pixels, zbuf, clipv, n_verts, cfg, verts, normals, uvs, view_proj, model, n_tris, indices, tri_mat, mat_rgba, mat_params, mat_tex_meta, mat_uv_xform, scfg, tex_rgba, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive)

def shadow_pixel.if_103(cond: Bool, +zbuf: List<&2, P.I32>, +idx: P.U64, +depth: P.I32) -> Unit:
  match cond:
    case True{}:
      +zbuf = P.List.set_at(P.I32, zbuf, U32.to_nat(P.U64.to_u32(idx)), depth)
      Unit{}
    case False{}:
      Unit{}

def shadow_pixel(+sw: P.I64, +tri: TriProj, +e0: P.I64, +e1: P.I64, +e2: P.I64, +den_q: P.I64, +px: P.I64, +py: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  +w0 = P.I64.div(e0, den_q)
  +w1 = P.I64.div(e1, den_q)
  +w2 = P.I64.div(e2, den_q)
  +dsum = P.I64.add(P.I64.add(P.I64.mul(w0, PVert.get_depth(TriProj.get_v0(tri))), P.I64.mul(w1, PVert.get_depth(TriProj.get_v1(tri)))), P.I64.mul(w2, PVert.get_depth(TriProj.get_v2(tri))))
  +depth = P.I64.to_i32(C_remotion_animate_fixed.clamp_i64(P.I64.sar(dsum, {16 : U32}), {P.I64{0, 0} : P.I64}, {P.I64{0, 1000000} : P.I64}))
  +idx = P.U64.add(P.U64.mul(P.I64.to_u64(py), P.I64.to_u64(sw)), P.I64.to_u64(px))
  shadow_pixel.if_103((P.U64.is_lt(idx, P.U64.from_u32(P.List.len_u32(P.I32, zbuf))) && P.I32.is_lt(depth, P.List.get_i32(zbuf, P.U64.to_u32(idx)))), zbuf, idx, depth)

def raster_shadow_tri.while_exit_109(+py: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +sw: P.I64, +den_q: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  Unit{}

@unsafe def raster_shadow_tri.while_exit_111(+px: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +pyc: P.I64, +sw: P.I64, +den_q: P.I64, +py: P.I64, +zbuf: List<&2, P.I32>, +_fuel_108: Nat) -> Unit:
  +py = P.I64.add(py, {P.I64{0, 1} : P.I64})
  raster_shadow_tri.while_108(_fuel_108, P.I64.is_lt(py, P.Tup4.get_3(P.I64, P.I64, P.I64, P.I64, bb)), py, bb, tri, sw, den_q, zbuf)

@unsafe def raster_shadow_tri.if_112(cond: Bool, +sw: P.I64, +tri: TriProj, +e0: P.I64, +e1: P.I64, +e2: P.I64, +den_q: P.I64, +px: P.I64, +py: P.I64, +zbuf: List<&2, P.I32>, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +_fuel_110: Nat, +pyc: P.I64, +_fuel_108: Nat) -> Unit:
  match cond:
    case True{}:
      _ = shadow_pixel(sw, tri, e0, e1, e2, den_q, px, py, zbuf)
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      raster_shadow_tri.while_110(_fuel_110, P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_108)
    case False{}:
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      raster_shadow_tri.while_110(_fuel_110, P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_108)

@unsafe def raster_shadow_tri.while_110(_fuel_110: Nat, _cond: Bool, +px: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +pyc: P.I64, +sw: P.I64, +den_q: P.I64, +py: P.I64, +zbuf: List<&2, P.I32>, +_fuel_108: Nat) -> Unit:
  match _fuel_110 _cond:
    case 0n _:
      raster_shadow_tri.while_exit_111(px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_108)
    case 1n+_ False{}:
      raster_shadow_tri.while_exit_111(px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_108)
    case 1n+_fuel_110 True{}:
      +pxc = P.I64.add(P.I64.mul(px, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +e0 = edge_ab(TriProj.get_v1(tri), TriProj.get_v2(tri), pxc, pyc)
      +e1 = edge_ab(TriProj.get_v2(tri), TriProj.get_v0(tri), pxc, pyc)
      +e2 = edge_ab(TriProj.get_v0(tri), TriProj.get_v1(tri), pxc, pyc)
      raster_shadow_tri.if_112(((edge_inside(e0, TriProj.get_v1(tri), TriProj.get_v2(tri)) && edge_inside(e1, TriProj.get_v2(tri), TriProj.get_v0(tri))) && edge_inside(e2, TriProj.get_v0(tri), TriProj.get_v1(tri))), sw, tri, e0, e1, e2, den_q, px, py, zbuf, bb, _fuel_110, pyc, _fuel_108)

@unsafe def raster_shadow_tri.while_108(_fuel_108: Nat, _cond: Bool, +py: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +sw: P.I64, +den_q: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  match _fuel_108 _cond:
    case 0n _:
      raster_shadow_tri.while_exit_109(py, bb, tri, sw, den_q, zbuf)
    case 1n+_ False{}:
      raster_shadow_tri.while_exit_109(py, bb, tri, sw, den_q, zbuf)
    case 1n+_fuel_108 True{}:
      +pyc = P.I64.add(P.I64.mul(py, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +px = P.Tup4.get_0(P.I64, P.I64, P.I64, P.I64, bb)
      raster_shadow_tri.while_110(U32.to_nat(65536), P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_108)

def raster_shadow_tri.match_107(+scrut: Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>, +tri: TriProj, +sw: P.I64, +den_q: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  match scrut:
    case Some{+v}:
      +bb = v
      +py = P.Tup4.get_2(P.I64, P.I64, P.I64, P.I64, bb)
      raster_shadow_tri.while_108(U32.to_nat(65536), P.I64.is_lt(py, P.Tup4.get_3(P.I64, P.I64, P.I64, P.I64, bb)), py, bb, tri, sw, den_q, zbuf)
    case None{}:
      Unit{}

def raster_shadow_tri.if_106(cond: Bool, +tri: TriProj, +sw: P.I64, +sh: P.I64, +den_q: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      raster_shadow_tri.match_107(tri_bbox(tri, sw, sh), tri, sw, den_q, zbuf)

def raster_shadow_tri.while_exit_116(+py: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +sw: P.I64, +den_q: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  Unit{}

@unsafe def raster_shadow_tri.while_exit_118(+px: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +pyc: P.I64, +sw: P.I64, +den_q: P.I64, +py: P.I64, +zbuf: List<&2, P.I32>, +_fuel_115: Nat) -> Unit:
  +py = P.I64.add(py, {P.I64{0, 1} : P.I64})
  raster_shadow_tri.while_115(_fuel_115, P.I64.is_lt(py, P.Tup4.get_3(P.I64, P.I64, P.I64, P.I64, bb)), py, bb, tri, sw, den_q, zbuf)

@unsafe def raster_shadow_tri.if_119(cond: Bool, +sw: P.I64, +tri: TriProj, +e0: P.I64, +e1: P.I64, +e2: P.I64, +den_q: P.I64, +px: P.I64, +py: P.I64, +zbuf: List<&2, P.I32>, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +_fuel_117: Nat, +pyc: P.I64, +_fuel_115: Nat) -> Unit:
  match cond:
    case True{}:
      _ = shadow_pixel(sw, tri, e0, e1, e2, den_q, px, py, zbuf)
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      raster_shadow_tri.while_117(_fuel_117, P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_115)
    case False{}:
      +px = P.I64.add(px, {P.I64{0, 1} : P.I64})
      raster_shadow_tri.while_117(_fuel_117, P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_115)

@unsafe def raster_shadow_tri.while_117(_fuel_117: Nat, _cond: Bool, +px: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +pyc: P.I64, +sw: P.I64, +den_q: P.I64, +py: P.I64, +zbuf: List<&2, P.I32>, +_fuel_115: Nat) -> Unit:
  match _fuel_117 _cond:
    case 0n _:
      raster_shadow_tri.while_exit_118(px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_115)
    case 1n+_ False{}:
      raster_shadow_tri.while_exit_118(px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_115)
    case 1n+_fuel_117 True{}:
      +pxc = P.I64.add(P.I64.mul(px, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +e0 = edge_ab(TriProj.get_v1(tri), TriProj.get_v2(tri), pxc, pyc)
      +e1 = edge_ab(TriProj.get_v2(tri), TriProj.get_v0(tri), pxc, pyc)
      +e2 = edge_ab(TriProj.get_v0(tri), TriProj.get_v1(tri), pxc, pyc)
      raster_shadow_tri.if_119(((edge_inside(e0, TriProj.get_v1(tri), TriProj.get_v2(tri)) && edge_inside(e1, TriProj.get_v2(tri), TriProj.get_v0(tri))) && edge_inside(e2, TriProj.get_v0(tri), TriProj.get_v1(tri))), sw, tri, e0, e1, e2, den_q, px, py, zbuf, bb, _fuel_117, pyc, _fuel_115)

@unsafe def raster_shadow_tri.while_115(_fuel_115: Nat, _cond: Bool, +py: P.I64, +bb: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +tri: TriProj, +sw: P.I64, +den_q: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  match _fuel_115 _cond:
    case 0n _:
      raster_shadow_tri.while_exit_116(py, bb, tri, sw, den_q, zbuf)
    case 1n+_ False{}:
      raster_shadow_tri.while_exit_116(py, bb, tri, sw, den_q, zbuf)
    case 1n+_fuel_115 True{}:
      +pyc = P.I64.add(P.I64.mul(py, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))
      +px = P.Tup4.get_0(P.I64, P.I64, P.I64, P.I64, bb)
      raster_shadow_tri.while_117(U32.to_nat(65536), P.I64.is_lt(px, P.Tup4.get_1(P.I64, P.I64, P.I64, P.I64, bb)), px, bb, tri, pyc, sw, den_q, py, zbuf, _fuel_115)

def raster_shadow_tri.match_114(+scrut: Maybe<&2, P.Tup4<P.I64, P.I64, P.I64, P.I64>>, +tri: TriProj, +sw: P.I64, +den_q: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  match scrut:
    case Some{+v}:
      +bb = v
      +py = P.Tup4.get_2(P.I64, P.I64, P.I64, P.I64, bb)
      raster_shadow_tri.while_115(U32.to_nat(65536), P.I64.is_lt(py, P.Tup4.get_3(P.I64, P.I64, P.I64, P.I64, bb)), py, bb, tri, sw, den_q, zbuf)
    case None{}:
      Unit{}

def raster_shadow_tri.if_113(cond: Bool, +tri: TriProj, +sw: P.I64, +sh: P.I64, +den_q: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      raster_shadow_tri.match_114(tri_bbox(tri, sw, sh), tri, sw, den_q, zbuf)

def raster_shadow_tri.if_105(cond: Bool, +tri: TriProj, +area: P.I64, +sw: P.I64, +sh: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  match cond:
    case True{}:
      +tmp = TriProj.get_v1(tri)
      +area = P.I64.neg(area)
      +den_q = P.I64.sar(area, {16 : U32})
      raster_shadow_tri.if_106(P.I64.is_le(den_q, {P.I64{0, 0} : P.I64}), tri, sw, sh, den_q, zbuf)
    case False{}:
      +den_q = P.I64.sar(area, {16 : U32})
      raster_shadow_tri.if_113(P.I64.is_le(den_q, {P.I64{0, 0} : P.I64}), tri, sw, sh, den_q, zbuf)

def raster_shadow_tri.if_104(cond: Bool, +area: P.I64, +tri: TriProj, +sw: P.I64, +sh: P.I64, +zbuf: List<&2, P.I32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      raster_shadow_tri.if_105(P.I64.is_lt(area, {P.I64{0, 0} : P.I64}), tri, area, sw, sh, zbuf)

def raster_shadow_tri(+sw: P.I64, +sh: P.I64, +tri_in: TriProj, +zbuf: List<&2, P.I32>) -> Unit:
  +tri = tri_in
  +area = P.I64.sub(P.I64.mul(P.I64.sub(PVert.get_sx(TriProj.get_v1(tri)), PVert.get_sx(TriProj.get_v0(tri))), P.I64.sub(PVert.get_sy(TriProj.get_v2(tri)), PVert.get_sy(TriProj.get_v0(tri)))), P.I64.mul(P.I64.sub(PVert.get_sy(TriProj.get_v1(tri)), PVert.get_sy(TriProj.get_v0(tri))), P.I64.sub(PVert.get_sx(TriProj.get_v2(tri)), PVert.get_sx(TriProj.get_v0(tri)))))
  raster_shadow_tri.if_104(P.I64.is_eq(area, {P.I64{0, 0} : P.I64}), area, tri, sw, sh, zbuf)

def shadow_draw_clipped.while_exit_122(+i: P.U64, +n: P.U64, +poly: List<&2, ClipVert>, +sw: P.I64, +sh: P.I64, +p0: PVert, +zbuf: List<&2, P.I32>) -> Unit:
  Unit{}

def shadow_draw_clipped.while_121(_fuel_121: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +poly: List<&2, ClipVert>, +sw: P.I64, +sh: P.I64, +p0: PVert, +zbuf: List<&2, P.I32>) -> Unit:
  match _fuel_121 _cond:
    case 0n _:
      shadow_draw_clipped.while_exit_122(i, n, poly, sw, sh, p0, zbuf)
    case 1n+_ False{}:
      shadow_draw_clipped.while_exit_122(i, n, poly, sw, sh, p0, zbuf)
    case 1n+_fuel_121 True{}:
      +p1 = project_cv(P.List.get_or(ClipVert, poly, U32.to_nat(P.U64.to_u32(i)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}), sw, sh)
      +p2 = project_cv(P.List.get_or(ClipVert, poly, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}), sw, sh)
      +tri = {TriProj{p0, p1, p2} : TriProj}
      _ = raster_shadow_tri(sw, sh, tri, zbuf)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      shadow_draw_clipped.while_121(_fuel_121, P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), n), i, n, poly, sw, sh, p0, zbuf)

def shadow_draw_clipped.if_120(cond: Bool, +poly: List<&2, ClipVert>, +sw: P.I64, +sh: P.I64, +n: P.U64, +zbuf: List<&2, P.I32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +p0 = project_cv(P.List.get_or(ClipVert, poly, U32.to_nat({0 : U32}), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert}), sw, sh)
      +i = {P.U64{0, 1} : P.U64}
      shadow_draw_clipped.while_121(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), n), i, n, poly, sw, sh, p0, zbuf)

def shadow_draw_clipped(+sw: P.I64, +sh: P.I64, +a: ClipVert, +b: ClipVert, +c: ClipVert, +zbuf: List<&2, P.I32>) -> Unit:
  +poly = P.List.repeat(ClipVert, {12 : U32}, cv_zero())
  +n = clip_poly3(a, b, c, poly)
  shadow_draw_clipped.if_120(P.U64.is_lt(n, {P.U64{0, 3} : P.U64}), poly, sw, sh, n, zbuf)

def render_shadow_map.while_exit_126(+tri: P.U64, +n_tris: P.U64, +indices: List<&2, U32>, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +sw: P.I64, +sh: P.I64, +shadow_zbuf: List<&2, P.I32>) -> Bool:
  {True{} : Bool}

@unsafe def render_shadow_map.if_128(cond: Bool, +clipv: List<&2, ClipVert>, +ia: P.U64, +ib: P.U64, +ic: P.U64, +sw: P.I64, +sh: P.I64, +shadow_zbuf: List<&2, P.I32>, +tri: P.U64, +n_tris: P.U64, +_fuel_125: Nat, +indices: List<&2, U32>, +n_verts: P.U64) -> Bool:
  match cond:
    case True{}:
      +a = P.List.get_or(ClipVert, clipv, U32.to_nat(P.U64.to_u32(ia)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert})
      +b = P.List.get_or(ClipVert, clipv, U32.to_nat(P.U64.to_u32(ib)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert})
      +c = P.List.get_or(ClipVert, clipv, U32.to_nat(P.U64.to_u32(ic)), {ClipVert{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : ClipVert})
      _ = shadow_draw_clipped(sw, sh, a, b, c, shadow_zbuf)
      +tri = P.U64.add(tri, {P.U64{0, 1} : P.U64})
      render_shadow_map.while_125(_fuel_125, P.U64.is_lt(tri, n_tris), tri, n_tris, indices, n_verts, clipv, sw, sh, shadow_zbuf)
    case False{}:
      +tri = P.U64.add(tri, {P.U64{0, 1} : P.U64})
      render_shadow_map.while_125(_fuel_125, P.U64.is_lt(tri, n_tris), tri, n_tris, indices, n_verts, clipv, sw, sh, shadow_zbuf)

@unsafe def render_shadow_map.if_127(cond: Bool, +indices: List<&2, U32>, +io: P.U64, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +sw: P.I64, +sh: P.I64, +shadow_zbuf: List<&2, P.I32>, +tri: P.U64, +n_tris: P.U64, +_fuel_125: Nat) -> Bool:
  match cond:
    case True{}:
      +ia = P.U64.from_u32(P.List.get_u32(indices, P.U64.to_u32(io)))
      +ib = P.U64.from_u32(P.List.get_u32(indices, P.U64.to_u32(P.U64.add(io, {P.U64{0, 1} : P.U64}))))
      +ic = P.U64.from_u32(P.List.get_u32(indices, P.U64.to_u32(P.U64.add(io, {P.U64{0, 2} : P.U64}))))
      render_shadow_map.if_128((((((P.U64.is_lt(ia, n_verts) && P.U64.is_lt(ib, n_verts)) && P.U64.is_lt(ic, n_verts)) && P.U64.is_lt(ia, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))) && P.U64.is_lt(ib, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))) && P.U64.is_lt(ic, P.U64.from_u32(P.List.len_u32(ClipVert, clipv)))), clipv, ia, ib, ic, sw, sh, shadow_zbuf, tri, n_tris, _fuel_125, indices, n_verts)
    case False{}:
      +tri = P.U64.add(tri, {P.U64{0, 1} : P.U64})
      render_shadow_map.while_125(_fuel_125, P.U64.is_lt(tri, n_tris), tri, n_tris, indices, n_verts, clipv, sw, sh, shadow_zbuf)

@unsafe def render_shadow_map.while_125(_fuel_125: Nat, _cond: Bool, +tri: P.U64, +n_tris: P.U64, +indices: List<&2, U32>, +n_verts: P.U64, +clipv: List<&2, ClipVert>, +sw: P.I64, +sh: P.I64, +shadow_zbuf: List<&2, P.I32>) -> Bool:
  match _fuel_125 _cond:
    case 0n _:
      render_shadow_map.while_exit_126(tri, n_tris, indices, n_verts, clipv, sw, sh, shadow_zbuf)
    case 1n+_ False{}:
      render_shadow_map.while_exit_126(tri, n_tris, indices, n_verts, clipv, sw, sh, shadow_zbuf)
    case 1n+_fuel_125 True{}:
      +io = P.U64.mul(tri, {P.U64{0, 3} : P.U64})
      render_shadow_map.if_127(P.U64.is_lt(P.U64.add(io, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, indices))), indices, io, n_verts, clipv, sw, sh, shadow_zbuf, tri, n_tris, _fuel_125)

def render_shadow_map.if_124(cond: Bool, +shadow_zbuf: List<&2, P.I32>, +verts: List<&2, P.I64>, +n_verts: P.U64, +light_vp: M_math3d_v2.Mat4, +model: M_math3d_v2.Mat4, +clipv: List<&2, ClipVert>, +n_tris: P.U64, +indices: List<&2, U32>, +sw: P.I64, +sh: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = M_shadow3d.shadow_zbuf_clear(shadow_zbuf)
      _ = transform_vertices_shadow(verts, n_verts, light_vp, model, clipv)
      +tri = {P.U64{0, 0} : P.U64}
      render_shadow_map.while_125(U32.to_nat(65536), P.U64.is_lt(tri, n_tris), tri, n_tris, indices, n_verts, clipv, sw, sh, shadow_zbuf)

def render_shadow_map.if_123(cond: Bool, +clipv: List<&2, ClipVert>, +n_verts: P.U64, +shadow_zbuf: List<&2, P.I32>, +verts: List<&2, P.I64>, +light_vp: M_math3d_v2.Mat4, +model: M_math3d_v2.Mat4, +n_tris: P.U64, +indices: List<&2, U32>, +sw: P.I64, +sh: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      render_shadow_map.if_124(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(ClipVert, clipv)), n_verts), shadow_zbuf, verts, n_verts, light_vp, model, clipv, n_tris, indices, sw, sh)

def render_shadow_map(+sm_w: U32, +sm_h: U32, +n_verts: P.U64, +n_tris: P.U64, +verts: List<&2, P.I64>, +indices: List<&2, U32>, +model: M_math3d_v2.Mat4, +light_vp: M_math3d_v2.Mat4, +shadow_zbuf: List<&2, P.I32>, +clipv: List<&2, ClipVert>) -> Bool:
  +sw = P.I64.from_u32(sm_w)
  +sh = P.I64.from_u32(sm_h)
  render_shadow_map.if_123(((P.I64.is_le(sw, {P.I64{0, 0} : P.I64}) || P.I64.is_le(sh, {P.I64{0, 0} : P.I64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, shadow_zbuf)), P.I64.to_u64(P.I64.mul(sw, sh)))), clipv, n_verts, shadow_zbuf, verts, light_vp, model, n_tris, indices, sw, sh)

def downsample2x_rgba.while_exit_132(+y: U32, +h: U32, +w: U32, +w2: U32, +src: List<&2, U32>, +dst: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def downsample2x_rgba.while_exit_134(+x: U32, +w: U32, +y: U32, +w2: U32, +src: List<&2, U32>, +dst: List<&2, U32>, +h: U32, +_fuel_131: Nat) -> Bool:
  +y = (y + {1 : U32} : U32)
  downsample2x_rgba.while_131(_fuel_131, U32.is_lt(y, h), y, h, w, w2, src, dst)

@unsafe def downsample2x_rgba.while_exit_136(+c: P.U64, +src: List<&2, U32>, +o00: P.U64, +o01: P.U64, +o10: P.U64, +o11: P.U64, +dst: List<&2, U32>, +od: P.U64, +x: U32, +w: U32, +_fuel_133: Nat, +y: U32, +w2: U32, +h: U32, +_fuel_131: Nat) -> Bool:
  +x = (x + {1 : U32} : U32)
  downsample2x_rgba.while_133(_fuel_133, U32.is_lt(x, w), x, w, y, w2, src, dst, h, _fuel_131)

def downsample2x_rgba.while_135(_fuel_135: Nat, _cond: Bool, +c: P.U64, +src: List<&2, U32>, +o00: P.U64, +o01: P.U64, +o10: P.U64, +o11: P.U64, +dst: List<&2, U32>, +od: P.U64, +x: U32, +w: U32, +_fuel_133: Nat, +y: U32, +w2: U32, +h: U32, +_fuel_131: Nat) -> Bool:
  match _fuel_135 _cond:
    case 0n _:
      downsample2x_rgba.while_exit_136(c, src, o00, o01, o10, o11, dst, od, x, w, _fuel_133, y, w2, h, _fuel_131)
    case 1n+_ False{}:
      downsample2x_rgba.while_exit_136(c, src, o00, o01, o10, o11, dst, od, x, w, _fuel_133, y, w2, h, _fuel_131)
    case 1n+_fuel_135 True{}:
      +s = (((P.List.get_u32(src, P.U64.to_u32(P.U64.add(o00, c))) + P.List.get_u32(src, P.U64.to_u32(P.U64.add(o01, c))) : U32) + P.List.get_u32(src, P.U64.to_u32(P.U64.add(o10, c))) : U32) + P.List.get_u32(src, P.U64.to_u32(P.U64.add(o11, c))) : U32)
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(od, c))), U32.shrn((s + {2 : U32} : U32), U32.to_nat({2 : U32})))
      +c = P.U64.add(c, {P.U64{0, 1} : P.U64})
      downsample2x_rgba.while_135(_fuel_135, P.U64.is_lt(c, {P.U64{0, 4} : P.U64}), c, src, o00, o01, o10, o11, dst, od, x, w, _fuel_133, y, w2, h, _fuel_131)

@unsafe def downsample2x_rgba.while_133(_fuel_133: Nat, _cond: Bool, +x: U32, +w: U32, +y: U32, +w2: U32, +src: List<&2, U32>, +dst: List<&2, U32>, +h: U32, +_fuel_131: Nat) -> Bool:
  match _fuel_133 _cond:
    case 0n _:
      downsample2x_rgba.while_exit_134(x, w, y, w2, src, dst, h, _fuel_131)
    case 1n+_ False{}:
      downsample2x_rgba.while_exit_134(x, w, y, w2, src, dst, h, _fuel_131)
    case 1n+_fuel_133 True{}:
      +o00 = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32((y * {2 : U32} : U32)), P.U64.from_u32(w2)), P.U64.from_u32((x * {2 : U32} : U32))), {P.U64{0, 4} : P.U64})
      +o01 = P.U64.add(o00, {P.U64{0, 4} : P.U64})
      +o10 = P.U64.add(o00, P.U64.mul(P.U64.from_u32(w2), {P.U64{0, 4} : P.U64}))
      +o11 = P.U64.add(o10, {P.U64{0, 4} : P.U64})
      +od = P.U64.mul(P.U64.add(P.U64.mul(P.U64.from_u32(y), P.U64.from_u32(w)), P.U64.from_u32(x)), {P.U64{0, 4} : P.U64})
      +c = {P.U64{0, 0} : P.U64}
      downsample2x_rgba.while_135(U32.to_nat(65536), P.U64.is_lt(c, {P.U64{0, 4} : P.U64}), c, src, o00, o01, o10, o11, dst, od, x, w, _fuel_133, y, w2, h, _fuel_131)

@unsafe def downsample2x_rgba.while_131(_fuel_131: Nat, _cond: Bool, +y: U32, +h: U32, +w: U32, +w2: U32, +src: List<&2, U32>, +dst: List<&2, U32>) -> Bool:
  match _fuel_131 _cond:
    case 0n _:
      downsample2x_rgba.while_exit_132(y, h, w, w2, src, dst)
    case 1n+_ False{}:
      downsample2x_rgba.while_exit_132(y, h, w, w2, src, dst)
    case 1n+_fuel_131 True{}:
      +x = {0 : U32}
      downsample2x_rgba.while_133(U32.to_nat(65536), U32.is_lt(x, w), x, w, y, w2, src, dst, h, _fuel_131)

def downsample2x_rgba.if_130(cond: Bool, +h: U32, +w: U32, +w2: U32, +src: List<&2, U32>, +dst: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +y = {0 : U32}
      downsample2x_rgba.while_131(U32.to_nat(65536), U32.is_lt(y, h), y, h, w, w2, src, dst)

def downsample2x_rgba.if_129(cond: Bool, +w2: U32, +h2: U32, +w: U32, +h: U32, +src: List<&2, U32>, +dst: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +need_src = P.U64.mul(P.U64.mul(P.U64.from_u32(w2), P.U64.from_u32(h2)), {P.U64{0, 4} : P.U64})
      +need_dst = P.U64.mul(P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h)), {P.U64{0, 4} : P.U64})
      downsample2x_rgba.if_130((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), need_src) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, dst)), need_dst)), h, w, w2, src, dst)

def downsample2x_rgba(+src: List<&2, U32>, +w2: U32, +h2: U32, +dst: List<&2, U32>, +w: U32, +h: U32) -> Bool:
  downsample2x_rgba.if_129((((U32.is_eq(w, {0 : U32}) || U32.is_eq(h, {0 : U32})) || U32.is_ne((w * {2 : U32} : U32), w2)) || U32.is_ne((h * {2 : U32} : U32), h2)), w2, h2, w, h, src, dst)
