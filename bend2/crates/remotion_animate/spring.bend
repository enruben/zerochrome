import Base
import ../../rt/prim.bend as P
import ./fixed.bend as M_fixed

type SpringConfig is Data:
  SpringConfig{damping_q16: P.I64, stiffness_q16: P.I64, mass_q16: P.I64, overshoot_clamping: Bool}

def SpringConfig.get_damping_q16(s: SpringConfig) -> P.I64:
  match s:
    case SpringConfig{damping_q16, _, _, _}:
      damping_q16

def SpringConfig.get_stiffness_q16(s: SpringConfig) -> P.I64:
  match s:
    case SpringConfig{_, stiffness_q16, _, _}:
      stiffness_q16

def SpringConfig.get_mass_q16(s: SpringConfig) -> P.I64:
  match s:
    case SpringConfig{_, _, mass_q16, _}:
      mass_q16

def SpringConfig.get_overshoot_clamping(s: SpringConfig) -> Bool:
  match s:
    case SpringConfig{_, _, _, overshoot_clamping}:
      overshoot_clamping

def SUBSTEPS() -> P.I64:
  {P.I64{0, 4} : P.I64}

def POS_EPSILON() -> P.I64:
  {P.I64{0, 131} : P.I64}

def VEL_EPSILON() -> P.I64:
  {P.I64{0, 1310} : P.I64}

def SpringConfig.default_config() -> SpringConfig:
  {SpringConfig{P.I64.mul({P.I64{0, 10} : P.I64}, M_fixed.SCALE()), P.I64.mul({P.I64{0, 100} : P.I64}, M_fixed.SCALE()), M_fixed.SCALE(), {False{} : Bool}} : SpringConfig}

def SpringConfig.snappy() -> SpringConfig:
  {SpringConfig{P.I64.mul({P.I64{0, 14} : P.I64}, M_fixed.SCALE()), P.I64.mul({P.I64{0, 180} : P.I64}, M_fixed.SCALE()), M_fixed.SCALE(), {False{} : Bool}} : SpringConfig}

def SpringConfig.bouncy() -> SpringConfig:
  {SpringConfig{P.I64.mul({P.I64{0, 8} : P.I64}, M_fixed.SCALE()), P.I64.mul({P.I64{0, 140} : P.I64}, M_fixed.SCALE()), M_fixed.SCALE(), {False{} : Bool}} : SpringConfig}

def SpringConfig.smooth() -> SpringConfig:
  {SpringConfig{P.I64.mul({P.I64{0, 20} : P.I64}, M_fixed.SCALE()), P.I64.mul({P.I64{0, 100} : P.I64}, M_fixed.SCALE()), M_fixed.SCALE(), {True{} : Bool}} : SpringConfig}

def abs_i64.if_1(cond: Bool, +x: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(x)
    case False{}:
      x

def abs_i64(+x: P.I64) -> P.I64:
  abs_i64.if_1(P.I64.is_lt(x, {P.I64{0, 0} : P.I64}), x)

def spring_dt.if_3(cond: Bool, +dt: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      dt

def spring_dt.if_2(cond: Bool, +denom: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +dt = P.I64.div(M_fixed.SCALE(), denom)
      spring_dt.if_3(P.I64.is_eq(dt, {P.I64{0, 0} : P.I64}), dt)

def spring_dt(+fps: U32) -> P.I64:
  +denom = P.I64.mul(P.I64.from_u32(fps), SUBSTEPS())
  spring_dt.if_2(P.I64.is_le(denom, {P.I64{0, 0} : P.I64}), denom)

def spring_substep.if_4(cond: Bool, +nx: P.I64, +nv: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{M_fixed.SCALE(), {P.I64{0, 0} : P.I64}}
    case False{}:
      P.Tup2{nx, nv}

def spring_substep(+x: P.I64, +v: P.I64, +dt: P.I64, +config: SpringConfig) -> P.Tup2<P.I64, P.I64>:
  +force_spring = M_fixed.mul_q16(P.I64.neg(SpringConfig.get_stiffness_q16(config)), P.I64.sub(x, M_fixed.SCALE()))
  +force_damp = M_fixed.mul_q16(P.I64.neg(SpringConfig.get_damping_q16(config)), v)
  +accel = M_fixed.div_q16(P.I64.add(force_spring, force_damp), SpringConfig.get_mass_q16(config))
  +nv = P.I64.add(v, M_fixed.mul_q16(accel, dt))
  +nx = P.I64.add(x, M_fixed.mul_q16(nv, dt))
  spring_substep.if_4((SpringConfig.get_overshoot_clamping(config) && P.I64.is_gt(nx, M_fixed.SCALE())), nx, nv)

def spring_frame.unpack_7(tup: P.Tup2<P.I64, P.I64>, +dt: P.I64, +config: SpringConfig) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+x3, +v3}:
      spring_substep(x3, v3, dt, config)

def spring_frame.unpack_6(tup: P.Tup2<P.I64, P.I64>, +dt: P.I64, +config: SpringConfig) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+x2, +v2}:
      spring_frame.unpack_7(spring_substep(x2, v2, dt, config), dt, config)

def spring_frame.unpack_5(tup: P.Tup2<P.I64, P.I64>, +dt: P.I64, +config: SpringConfig) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+x1, +v1}:
      spring_frame.unpack_6(spring_substep(x1, v1, dt, config), dt, config)

def spring_frame(+x: P.I64, +v: P.I64, +dt: P.I64, +config: SpringConfig) -> P.Tup2<P.I64, P.I64>:
  spring_frame.unpack_5(spring_substep(x, v, dt, config), dt, config)

def spring.while_exit_10(+f: U32, +frame: U32, +x: P.I64, +v: P.I64, +dt: P.I64, +config: SpringConfig) -> P.I64:
  x

@unsafe def spring.unpack_11(tup: P.Tup2<P.I64, P.I64>, +x: P.I64, +v: P.I64, +f: U32, +frame: U32, +_fuel_9: Nat, +dt: P.I64, +config: SpringConfig) -> P.I64:
  match tup:
    case P.Tup2{+nx, +nv}:
      +x = nx
      +v = nv
      +f = (f + {1 : U32} : U32)
      spring.while_9(_fuel_9, U32.is_lt(f, frame), f, frame, x, v, dt, config)

@unsafe def spring.while_9(_fuel_9: Nat, _cond: Bool, +f: U32, +frame: U32, +x: P.I64, +v: P.I64, +dt: P.I64, +config: SpringConfig) -> P.I64:
  match _fuel_9 _cond:
    case 0n _:
      spring.while_exit_10(f, frame, x, v, dt, config)
    case 1n+_ False{}:
      spring.while_exit_10(f, frame, x, v, dt, config)
    case 1n+_fuel_9 True{}:
      spring.unpack_11(spring_frame(x, v, dt, config), x, v, f, frame, _fuel_9, dt, config)

def spring.if_8(cond: Bool, +fps: U32, +frame: U32, +config: SpringConfig) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +dt = spring_dt(fps)
      +x = {P.I64{0, 0} : P.I64}
      +v = {P.I64{0, 0} : P.I64}
      +f = {0 : U32}
      spring.while_9(U32.to_nat(65536), U32.is_lt(f, frame), f, frame, x, v, dt, config)

def spring(+frame: U32, +fps: U32, +config: SpringConfig) -> P.I64:
  spring.if_8(((U32.is_eq(frame, {0 : U32}) || U32.is_eq(fps, {0 : U32})) || P.I64.is_le(SpringConfig.get_mass_q16(config), {P.I64{0, 0} : P.I64})), fps, frame, config)

def measure_spring.while_exit_14(+f: U32, +max_frames: U32, +x: P.I64, +v: P.I64, +dt: P.I64, +config: SpringConfig, +stable: U32) -> U32:
  max_frames

@unsafe def measure_spring.if_17(cond: Bool, +f: U32, +max_frames: U32, +_fuel_13: Nat, +x: P.I64, +v: P.I64, +dt: P.I64, +config: SpringConfig, +stable: U32) -> U32:
  match cond:
    case True{}:
      f
    case False{}:
      measure_spring.while_13(_fuel_13, U32.is_lt(f, max_frames), f, max_frames, x, v, dt, config, stable)

@unsafe def measure_spring.if_16(cond: Bool, +stable: U32, +f: U32, +max_frames: U32, +_fuel_13: Nat, +x: P.I64, +v: P.I64, +dt: P.I64, +config: SpringConfig) -> U32:
  match cond:
    case True{}:
      +stable = (stable + {1 : U32} : U32)
      measure_spring.if_17(U32.is_ge(stable, {2 : U32}), f, max_frames, _fuel_13, x, v, dt, config, stable)
    case False{}:
      +stable = {0 : U32}
      measure_spring.while_13(_fuel_13, U32.is_lt(f, max_frames), f, max_frames, x, v, dt, config, stable)

def measure_spring.unpack_15(tup: P.Tup2<P.I64, P.I64>, +x: P.I64, +v: P.I64, +f: U32, +stable: U32, +max_frames: U32, +_fuel_13: Nat, +dt: P.I64, +config: SpringConfig) -> U32:
  match tup:
    case P.Tup2{+nx, +nv}:
      +x = nx
      +v = nv
      +f = (f + {1 : U32} : U32)
      measure_spring.if_16((P.I64.is_le(abs_i64(P.I64.sub(x, M_fixed.SCALE())), POS_EPSILON()) && P.I64.is_le(abs_i64(v), VEL_EPSILON())), stable, f, max_frames, _fuel_13, x, v, dt, config)

@unsafe def measure_spring.while_13(_fuel_13: Nat, _cond: Bool, +f: U32, +max_frames: U32, +x: P.I64, +v: P.I64, +dt: P.I64, +config: SpringConfig, +stable: U32) -> U32:
  match _fuel_13 _cond:
    case 0n _:
      measure_spring.while_exit_14(f, max_frames, x, v, dt, config, stable)
    case 1n+_ False{}:
      measure_spring.while_exit_14(f, max_frames, x, v, dt, config, stable)
    case 1n+_fuel_13 True{}:
      measure_spring.unpack_15(spring_frame(x, v, dt, config), x, v, f, stable, max_frames, _fuel_13, dt, config)

def measure_spring.if_12(cond: Bool, +fps: U32, +max_frames: U32, +config: SpringConfig) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +dt = spring_dt(fps)
      +x = {P.I64{0, 0} : P.I64}
      +v = {P.I64{0, 0} : P.I64}
      +stable = {0 : U32}
      +f = {0 : U32}
      measure_spring.while_13(U32.to_nat(65536), U32.is_lt(f, max_frames), f, max_frames, x, v, dt, config, stable)

def measure_spring(+fps: U32, +config: SpringConfig, +max_frames: U32) -> U32:
  measure_spring.if_12(((U32.is_eq(fps, {0 : U32}) || P.I64.is_le(SpringConfig.get_mass_q16(config), {P.I64{0, 0} : P.I64})) || U32.is_eq(max_frames, {0 : U32})), fps, max_frames, config)
