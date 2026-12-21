import Base
import ../../rt/prim.bend as P
import ./m4math.bend as M_m4math

type SpringCfg4 is Data:
  SpringCfg4{damping: P.I64, mass: P.I64, stiffness: P.I64, from: P.I64, to: P.I64, delay: P.I32, duration_in_frames: P.I32, duration_rest_threshold: P.I64, reverse: Bool, overshoot_clamping: Bool}

def SpringCfg4.get_damping(s: SpringCfg4) -> P.I64:
  match s:
    case SpringCfg4{damping, _, _, _, _, _, _, _, _, _}:
      damping

def SpringCfg4.get_mass(s: SpringCfg4) -> P.I64:
  match s:
    case SpringCfg4{_, mass, _, _, _, _, _, _, _, _}:
      mass

def SpringCfg4.get_stiffness(s: SpringCfg4) -> P.I64:
  match s:
    case SpringCfg4{_, _, stiffness, _, _, _, _, _, _, _}:
      stiffness

def SpringCfg4.get_from(s: SpringCfg4) -> P.I64:
  match s:
    case SpringCfg4{_, _, _, from, _, _, _, _, _, _}:
      from

def SpringCfg4.get_to(s: SpringCfg4) -> P.I64:
  match s:
    case SpringCfg4{_, _, _, _, to, _, _, _, _, _}:
      to

def SpringCfg4.get_delay(s: SpringCfg4) -> P.I32:
  match s:
    case SpringCfg4{_, _, _, _, _, delay, _, _, _, _}:
      delay

def SpringCfg4.get_duration_in_frames(s: SpringCfg4) -> P.I32:
  match s:
    case SpringCfg4{_, _, _, _, _, _, duration_in_frames, _, _, _}:
      duration_in_frames

def SpringCfg4.get_duration_rest_threshold(s: SpringCfg4) -> P.I64:
  match s:
    case SpringCfg4{_, _, _, _, _, _, _, duration_rest_threshold, _, _}:
      duration_rest_threshold

def SpringCfg4.get_reverse(s: SpringCfg4) -> Bool:
  match s:
    case SpringCfg4{_, _, _, _, _, _, _, _, reverse, _}:
      reverse

def SpringCfg4.get_overshoot_clamping(s: SpringCfg4) -> Bool:
  match s:
    case SpringCfg4{_, _, _, _, _, _, _, _, _, overshoot_clamping}:
      overshoot_clamping

type SpringConsts4 is Data:
  SpringConsts4{zeta: P.I64, omega0: P.I64, omega1: P.I64, sin1: P.I64, cos1: P.I64, env: P.I64, env_c: P.I64, step_ms: P.I64, under: Bool, valid: Bool}

def SpringConsts4.get_zeta(s: SpringConsts4) -> P.I64:
  match s:
    case SpringConsts4{zeta, _, _, _, _, _, _, _, _, _}:
      zeta

def SpringConsts4.get_omega0(s: SpringConsts4) -> P.I64:
  match s:
    case SpringConsts4{_, omega0, _, _, _, _, _, _, _, _}:
      omega0

def SpringConsts4.get_omega1(s: SpringConsts4) -> P.I64:
  match s:
    case SpringConsts4{_, _, omega1, _, _, _, _, _, _, _}:
      omega1

def SpringConsts4.get_sin1(s: SpringConsts4) -> P.I64:
  match s:
    case SpringConsts4{_, _, _, sin1, _, _, _, _, _, _}:
      sin1

def SpringConsts4.get_cos1(s: SpringConsts4) -> P.I64:
  match s:
    case SpringConsts4{_, _, _, _, cos1, _, _, _, _, _}:
      cos1

def SpringConsts4.get_env(s: SpringConsts4) -> P.I64:
  match s:
    case SpringConsts4{_, _, _, _, _, env, _, _, _, _}:
      env

def SpringConsts4.get_env_c(s: SpringConsts4) -> P.I64:
  match s:
    case SpringConsts4{_, _, _, _, _, _, env_c, _, _, _}:
      env_c

def SpringConsts4.get_step_ms(s: SpringConsts4) -> P.I64:
  match s:
    case SpringConsts4{_, _, _, _, _, _, _, step_ms, _, _}:
      step_ms

def SpringConsts4.get_under(s: SpringConsts4) -> Bool:
  match s:
    case SpringConsts4{_, _, _, _, _, _, _, _, under, _}:
      under

def SpringConsts4.get_valid(s: SpringConsts4) -> Bool:
  match s:
    case SpringConsts4{_, _, _, _, _, _, _, _, _, valid}:
      valid

def Q24_FROM_Q16() -> P.I64:
  {P.I64{0, 256} : P.I64}

def DEFAULT_REST_Q16() -> P.I64:
  {P.I64{0, 328} : P.I64}

def spring_default_cfg() -> SpringCfg4:
  {SpringCfg4{P.I64.mul({P.I64{0, 10} : P.I64}, M_m4math.SCALE_Q16()), P.I64.mul({P.I64{0, 1} : P.I64}, M_m4math.SCALE_Q16()), P.I64.mul({P.I64{0, 100} : P.I64}, M_m4math.SCALE_Q16()), {P.I64{0, 0} : P.I64}, M_m4math.SCALE_Q16(), P.I32.from_u32(0), P.I32.from_u32(0), DEFAULT_REST_Q16(), {False{} : Bool}, {False{} : Bool}} : SpringCfg4}

def zero_consts() -> SpringConsts4:
  {SpringConsts4{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24(), M_m4math.ONE_Q24(), M_m4math.ONE_Q24(), {P.I64{0, 0} : P.I64}, {True{} : Bool}, {False{} : Bool}} : SpringConsts4}

def spring_step_ms.if_2(cond: Bool, +step: P.I64) -> P.I64:
  match cond:
    case True{}:
      +step = P.I64.mul({P.I64{0, 64} : P.I64}, M_m4math.ONE_Q24())
      step
    case False{}:
      step

def spring_step_ms.if_1(cond: Bool, +fps: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +step = P.I64.div(P.I64.mul({P.I64{0, 1000} : P.I64}, M_m4math.ONE_Q24()), P.I64.from_u32(fps))
      spring_step_ms.if_2(P.I64.is_gt(step, P.I64.mul({P.I64{0, 64} : P.I64}, M_m4math.ONE_Q24())), step)

def spring_step_ms(+fps: U32) -> P.I64:
  spring_step_ms.if_1(U32.is_eq(fps, {0 : U32}), fps)

def spring_build_consts.if_4(cond: Bool, +c: P.I64, +sqkm: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.div_q24(c, P.I64.mul({P.I64{0, 2} : P.I64}, sqkm))
    case False{}:
      {P.I64{0, 0} : P.I64}

def spring_build_consts.unpack_5(tup: P.Tup2<P.I64, P.I64>, +zeta: P.I64, +omega0: P.I64, +t: P.I64, +omega1: P.I64, +step_ms: P.I64) -> SpringConsts4:
  match tup:
    case P.Tup2{+sin1, +cos1}:
      +env = M_m4math.exp_q24(P.I64.neg(M_m4math.mul_q24(M_m4math.mul_q24(zeta, omega0), t)))
      +env_c = M_m4math.exp_q24(P.I64.neg(M_m4math.mul_q24(omega0, t)))
      {SpringConsts4{zeta, omega0, omega1, sin1, cos1, env, env_c, step_ms, P.I64.is_lt(zeta, M_m4math.ONE_Q24()), {True{} : Bool}} : SpringConsts4}

def spring_build_consts.if_3(cond: Bool, +k: P.I64, +m: P.I64, +c: P.I64, +fps: U32) -> SpringConsts4:
  match cond:
    case True{}:
      zero_consts()
    case False{}:
      +km = M_m4math.mul_q24(k, m)
      +sqkm = M_m4math.sqrt_q24(km)
      +zeta = spring_build_consts.if_4(P.I64.is_gt(sqkm, {P.I64{0, 0} : P.I64}), c, sqkm)
      +omega0 = M_m4math.sqrt_q24(M_m4math.div_q24(k, m))
      +omin = M_m4math.clamp_i64(P.I64.sub(M_m4math.ONE_Q24(), M_m4math.mul_q24(zeta, zeta)), {P.I64{0, 0} : P.I64}, M_m4math.ONE_Q24())
      +omega1 = M_m4math.mul_q24(omega0, M_m4math.sqrt_q24(omin))
      +step_ms = spring_step_ms(fps)
      +t = P.I64.div(P.I64.add(step_ms, {P.I64{0, 500} : P.I64}), {P.I64{0, 1000} : P.I64})
      +w1t = M_m4math.mul_q24(omega1, t)
      spring_build_consts.unpack_5(M_m4math.sin_cos_q24(w1t), zeta, omega0, t, omega1, step_ms)

def spring_build_consts(+cfg: SpringCfg4, +fps: U32) -> SpringConsts4:
  +c = P.I64.mul(SpringCfg4.get_damping(cfg), Q24_FROM_Q16())
  +m = P.I64.mul(SpringCfg4.get_mass(cfg), Q24_FROM_Q16())
  +k = P.I64.mul(SpringCfg4.get_stiffness(cfg), Q24_FROM_Q16())
  spring_build_consts.if_3((((P.I64.is_le(m, {P.I64{0, 0} : P.I64}) || P.I64.is_le(k, {P.I64{0, 0} : P.I64})) || U32.is_eq(fps, {0 : U32})) || P.I64.is_lt(c, {P.I64{0, 0} : P.I64})), k, m, c, fps)

def under_step.if_6(cond: Bool, +a: P.I64, +cn: SpringConsts4) -> P.I64:
  match cond:
    case True{}:
      M_m4math.div_q24(a, SpringConsts4.get_omega1(cn))
    case False{}:
      {P.I64{0, 0} : P.I64}

def under_step(+current: P.I64, +velocity: P.I64, +t: P.I64, +sin1: P.I64, +cos1: P.I64, +env: P.I64, +cn: SpringConsts4) -> P.Tup2<P.I64, P.I64>:
  +v0 = P.I64.neg(velocity)
  +x0 = P.I64.sub(M_m4math.ONE_Q24(), current)
  +zo = M_m4math.mul_q24(SpringConsts4.get_zeta(cn), SpringConsts4.get_omega0(cn))
  +a = P.I64.add(v0, M_m4math.mul_q24(zo, x0))
  +b = under_step.if_6(P.I64.is_ne(SpringConsts4.get_omega1(cn), {P.I64{0, 0} : P.I64}), a, cn)
  +frag1 = M_m4math.mul_q24(env, P.I64.add(M_m4math.mul_q24(sin1, b), M_m4math.mul_q24(x0, cos1)))
  +pos = P.I64.sub(M_m4math.ONE_Q24(), frag1)
  +inner = P.I64.sub(M_m4math.mul_q24(cos1, a), M_m4math.mul_q24(M_m4math.mul_q24(SpringConsts4.get_omega1(cn), x0), sin1))
  +vel = P.I64.sub(M_m4math.mul_q24(zo, frag1), M_m4math.mul_q24(env, inner))
  P.Tup2{pos, vel}

def critical_step(+current: P.I64, +velocity: P.I64, +t: P.I64, +env_c: P.I64, +cn: SpringConsts4) -> P.Tup2<P.I64, P.I64>:
  +v0 = P.I64.neg(velocity)
  +x0 = P.I64.sub(M_m4math.ONE_Q24(), current)
  +w0x = M_m4math.mul_q24(SpringConsts4.get_omega0(cn), x0)
  +pos = P.I64.sub(M_m4math.ONE_Q24(), M_m4math.mul_q24(env_c, P.I64.add(x0, M_m4math.mul_q24(P.I64.add(v0, w0x), t))))
  +tw0 = P.I64.sub(M_m4math.mul_q24(t, SpringConsts4.get_omega0(cn)), M_m4math.ONE_Q24())
  +tt = M_m4math.mul_q24(t, x0)
  +w02 = M_m4math.mul_q24(SpringConsts4.get_omega0(cn), SpringConsts4.get_omega0(cn))
  +vel = M_m4math.mul_q24(env_c, P.I64.add(M_m4math.mul_q24(v0, tw0), M_m4math.mul_q24(tt, w02)))
  P.Tup2{pos, vel}

def advance_step.if_10(cond: Bool, +up: P.Tup2<P.I64, P.I64>, +cp: P.Tup2<P.I64, P.I64>) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      up
    case False{}:
      cp

def advance_step.unpack_9(tup: P.Tup2<P.I64, P.I64>, +sin1: P.I64, +cos1: P.I64, +env: P.I64, +cn: SpringConsts4, +t: P.I64, +env_c: P.I64, +current: P.I64, +velocity: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+s, +c}:
      +sin1 = s
      +cos1 = c
      +env = M_m4math.exp_q24(P.I64.neg(M_m4math.mul_q24(M_m4math.mul_q24(SpringConsts4.get_zeta(cn), SpringConsts4.get_omega0(cn)), t)))
      +env_c = M_m4math.exp_q24(P.I64.neg(M_m4math.mul_q24(SpringConsts4.get_omega0(cn), t)))
      +up = under_step(current, velocity, t, sin1, cos1, env, cn)
      +cp = critical_step(current, velocity, t, env_c, cn)
      advance_step.if_10(SpringConsts4.get_under(cn), up, cp)

def advance_step.if_11(cond: Bool, +up: P.Tup2<P.I64, P.I64>, +cp: P.Tup2<P.I64, P.I64>) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      up
    case False{}:
      cp

def advance_step.if_8(cond: Bool, +cn: SpringConsts4, +t: P.I64, +sin1: P.I64, +cos1: P.I64, +env: P.I64, +env_c: P.I64, +current: P.I64, +velocity: P.I64) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      advance_step.unpack_9(M_m4math.sin_cos_q24(M_m4math.mul_q24(SpringConsts4.get_omega1(cn), t)), sin1, cos1, env, cn, t, env_c, current, velocity)
    case False{}:
      +up = under_step(current, velocity, t, sin1, cos1, env, cn)
      +cp = critical_step(current, velocity, t, env_c, cn)
      advance_step.if_11(SpringConsts4.get_under(cn), up, cp)

def advance_step.if_7(cond: Bool, +current: P.I64, +velocity: P.I64, +dt_ms: P.I64, +cn: SpringConsts4) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{current, velocity}
    case False{}:
      +t = P.I64.div(P.I64.add(dt_ms, {P.I64{0, 500} : P.I64}), {P.I64{0, 1000} : P.I64})
      +sin1 = SpringConsts4.get_sin1(cn)
      +cos1 = SpringConsts4.get_cos1(cn)
      +env = SpringConsts4.get_env(cn)
      +env_c = SpringConsts4.get_env_c(cn)
      advance_step.if_8(P.I64.is_ne(dt_ms, SpringConsts4.get_step_ms(cn)), cn, t, sin1, cos1, env, env_c, current, velocity)

def advance_step(+current: P.I64, +velocity: P.I64, +cn: SpringConsts4, +dt_ms: P.I64) -> P.Tup2<P.I64, P.I64>:
  advance_step.if_7(Bool.not(SpringConsts4.get_valid(cn)), current, velocity, dt_ms, cn)

def spring_state_at_q24.if_13(cond: Bool, +frame_q24: P.I64) -> P.I64:
  match cond:
    case True{}:
      frame_q24
    case False{}:
      {P.I64{0, 0} : P.I64}

def spring_state_at_q24.unpack_18(tup: P.Tup2<P.I64, P.I64>, +cur: P.I64, +vel: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+nc, +nv}:
      +cur = nc
      +vel = nv
      P.Tup2{cur, vel}

def spring_state_at_q24.unpack_19(tup: P.Tup2<P.I64, P.I64>, +cur: P.I64, +vel: P.I64) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+nc, +nv}:
      +cur = nc
      +vel = nv
      P.Tup2{cur, vel}

def spring_state_at_q24.if_17(cond: Bool, +dt: P.I64, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +dt = P.I64.mul({P.I64{0, 64} : P.I64}, M_m4math.ONE_Q24())
      spring_state_at_q24.unpack_18(advance_step(cur, vel, cn, dt), cur, vel)
    case False{}:
      spring_state_at_q24.unpack_19(advance_step(cur, vel, cn, dt), cur, vel)

def spring_state_at_q24.if_16(cond: Bool, +rem: P.I64, +fps: U32, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      +dt = P.I64.div(P.I64.mul(rem, {P.I64{0, 1000} : P.I64}), P.I64.from_u32(fps))
      spring_state_at_q24.if_17(P.I64.is_gt(dt, P.I64.mul({P.I64{0, 64} : P.I64}, M_m4math.ONE_Q24())), dt, cur, vel, cn)
    case False{}:
      P.Tup2{cur, vel}

def spring_state_at_q24.while_exit_15(+f: P.I64, +floors: P.I64, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4, +fc: P.I64, +fps: U32) -> P.Tup2<P.I64, P.I64>:
  +rem = P.I64.sub(fc, P.I64.mul(floors, M_m4math.ONE_Q24()))
  spring_state_at_q24.if_16((P.I64.is_gt(rem, {P.I64{0, 0} : P.I64}) && U32.is_gt(fps, {0 : U32})), rem, fps, cur, vel, cn)

@unsafe def spring_state_at_q24.unpack_20(tup: P.Tup2<P.I64, P.I64>, +cur: P.I64, +vel: P.I64, +f: P.I64, +floors: P.I64, +_fuel_14: Nat, +cn: SpringConsts4, +fc: P.I64, +fps: U32) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup2{+nc, +nv}:
      +cur = nc
      +vel = nv
      +f = P.I64.add(f, {P.I64{0, 1} : P.I64})
      spring_state_at_q24.while_14(_fuel_14, P.I64.is_le(f, floors), f, floors, cur, vel, cn, fc, fps)

@unsafe def spring_state_at_q24.while_14(_fuel_14: Nat, _cond: Bool, +f: P.I64, +floors: P.I64, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4, +fc: P.I64, +fps: U32) -> P.Tup2<P.I64, P.I64>:
  match _fuel_14 _cond:
    case 0n _:
      spring_state_at_q24.while_exit_15(f, floors, cur, vel, cn, fc, fps)
    case 1n+_ False{}:
      spring_state_at_q24.while_exit_15(f, floors, cur, vel, cn, fc, fps)
    case 1n+_fuel_14 True{}:
      spring_state_at_q24.unpack_20(advance_step(cur, vel, cn, SpringConsts4.get_step_ms(cn)), cur, vel, f, floors, _fuel_14, cn, fc, fps)

def spring_state_at_q24.if_12(cond: Bool, +frame_q24: P.I64, +cn: SpringConsts4, +fps: U32) -> P.Tup2<P.I64, P.I64>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}}
    case False{}:
      +fc = spring_state_at_q24.if_13(P.I64.is_gt(frame_q24, {P.I64{0, 0} : P.I64}), frame_q24)
      +floors = P.I64.div(fc, M_m4math.ONE_Q24())
      +cur = {P.I64{0, 0} : P.I64}
      +vel = {P.I64{0, 0} : P.I64}
      +f = {P.I64{0, 1} : P.I64}
      spring_state_at_q24.while_14(U32.to_nat(65536), P.I64.is_le(f, floors), f, floors, cur, vel, cn, fc, fps)

def spring_state_at_q24(+frame_q24: P.I64, +fps: U32, +cfg: SpringCfg4) -> P.Tup2<P.I64, P.I64>:
  +cn = spring_build_consts(cfg, fps)
  spring_state_at_q24.if_12(Bool.not(SpringConsts4.get_valid(cn)), frame_q24, cn, fps)

def measure_tail.while_exit_22(+i: U32, +frame: U32, +max_iters: U32, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4, +threshold: P.I64, +finished: U32) -> U32:
  finished

@unsafe def measure_tail.if_25(cond: Bool, +i: U32, +finished: U32, +frame: U32, +_fuel_21: Nat, +max_iters: U32, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4, +threshold: P.I64) -> U32:
  match cond:
    case True{}:
      +i = {0 : U32}
      +finished = (frame + {1 : U32} : U32)
      +i = (i + {1 : U32} : U32)
      measure_tail.while_21(_fuel_21, U32.is_lt(i, {20 : U32}), i, frame, max_iters, cur, vel, cn, threshold, finished)
    case False{}:
      +i = (i + {1 : U32} : U32)
      measure_tail.while_21(_fuel_21, U32.is_lt(i, {20 : U32}), i, frame, max_iters, cur, vel, cn, threshold, finished)

def measure_tail.unpack_24(tup: P.Tup2<P.I64, P.I64>, +cur: P.I64, +vel: P.I64, +threshold: P.I64, +i: U32, +finished: U32, +frame: U32, +_fuel_21: Nat, +max_iters: U32, +cn: SpringConsts4) -> U32:
  match tup:
    case P.Tup2{+nc, +nv}:
      +cur = nc
      +vel = nv
      +diff = M_m4math.abs_i64(P.I64.sub(cur, M_m4math.ONE_Q24()))
      measure_tail.if_25(P.I64.is_ge(diff, threshold), i, finished, frame, _fuel_21, max_iters, cur, vel, cn, threshold)

def measure_tail.if_23(cond: Bool, +max_iters: U32, +frame: U32, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4, +threshold: P.I64, +i: U32, +finished: U32, +_fuel_21: Nat) -> U32:
  match cond:
    case True{}:
      max_iters
    case False{}:
      +frame = (frame + {1 : U32} : U32)
      measure_tail.unpack_24(advance_step(cur, vel, cn, SpringConsts4.get_step_ms(cn)), cur, vel, threshold, i, finished, frame, _fuel_21, max_iters, cn)

@unsafe def measure_tail.while_21(_fuel_21: Nat, _cond: Bool, +i: U32, +frame: U32, +max_iters: U32, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4, +threshold: P.I64, +finished: U32) -> U32:
  match _fuel_21 _cond:
    case 0n _:
      measure_tail.while_exit_22(i, frame, max_iters, cur, vel, cn, threshold, finished)
    case 1n+_ False{}:
      measure_tail.while_exit_22(i, frame, max_iters, cur, vel, cn, threshold, finished)
    case 1n+_fuel_21 True{}:
      measure_tail.if_23(U32.is_ge(frame, max_iters), max_iters, frame, cur, vel, cn, threshold, i, finished, _fuel_21)

def measure_tail(+cur_in: P.I64, +vel_in: P.I64, +cn: SpringConsts4, +threshold: P.I64, +frame_in: U32, +finished_in: U32, +max_iters: U32) -> U32:
  +cur = cur_in
  +vel = vel_in
  +frame = frame_in
  +finished = finished_in
  +i = {0 : U32}
  measure_tail.while_21(U32.to_nat(65536), U32.is_lt(i, {20 : U32}), i, frame, max_iters, cur, vel, cn, threshold, finished)

def measure_spring_q16.while_exit_31(+diff: P.I64, +threshold: P.I64, +frame: U32, +max_iters: U32, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4) -> U32:
  measure_tail(cur, vel, cn, threshold, frame, frame, max_iters)

@unsafe def measure_spring_q16.unpack_33(tup: P.Tup2<P.I64, P.I64>, +cur: P.I64, +vel: P.I64, +diff: P.I64, +threshold: P.I64, +_fuel_30: Nat, +frame: U32, +max_iters: U32, +cn: SpringConsts4) -> U32:
  match tup:
    case P.Tup2{+nc, +nv}:
      +cur = nc
      +vel = nv
      +diff = M_m4math.abs_i64(P.I64.sub(cur, M_m4math.ONE_Q24()))
      measure_spring_q16.while_30(_fuel_30, P.I64.is_ge(diff, threshold), diff, threshold, frame, max_iters, cur, vel, cn)

def measure_spring_q16.if_32(cond: Bool, +max_iters: U32, +frame: U32, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4, +diff: P.I64, +threshold: P.I64, +_fuel_30: Nat) -> U32:
  match cond:
    case True{}:
      max_iters
    case False{}:
      +frame = (frame + {1 : U32} : U32)
      measure_spring_q16.unpack_33(advance_step(cur, vel, cn, SpringConsts4.get_step_ms(cn)), cur, vel, diff, threshold, _fuel_30, frame, max_iters, cn)

@unsafe def measure_spring_q16.while_30(_fuel_30: Nat, _cond: Bool, +diff: P.I64, +threshold: P.I64, +frame: U32, +max_iters: U32, +cur: P.I64, +vel: P.I64, +cn: SpringConsts4) -> U32:
  match _fuel_30 _cond:
    case 0n _:
      measure_spring_q16.while_exit_31(diff, threshold, frame, max_iters, cur, vel, cn)
    case 1n+_ False{}:
      measure_spring_q16.while_exit_31(diff, threshold, frame, max_iters, cur, vel, cn)
    case 1n+_fuel_30 True{}:
      measure_spring_q16.if_32(U32.is_ge(frame, max_iters), max_iters, frame, cur, vel, cn, diff, threshold, _fuel_30)

def measure_spring_q16.if_29(cond: Bool, +threshold: P.I64, +max_iters: U32, +cn: SpringConsts4) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +cur = {P.I64{0, 0} : P.I64}
      +vel = {P.I64{0, 0} : P.I64}
      +frame = {0 : U32}
      +diff = M_m4math.abs_i64(P.I64.sub(cur, M_m4math.ONE_Q24()))
      measure_spring_q16.while_30(U32.to_nat(65536), P.I64.is_ge(diff, threshold), diff, threshold, frame, max_iters, cur, vel, cn)

def measure_spring_q16.if_28(cond: Bool, +cfg: SpringCfg4, +fps: U32, +threshold: P.I64, +max_iters: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +cn = spring_build_consts(cfg, fps)
      measure_spring_q16.if_29(Bool.not(SpringConsts4.get_valid(cn)), threshold, max_iters, cn)

def measure_spring_q16.if_27(cond: Bool, +max_iters: U32, +threshold: P.I64, +cfg: SpringCfg4, +fps: U32) -> U32:
  match cond:
    case True{}:
      max_iters
    case False{}:
      measure_spring_q16.if_28(P.I64.is_eq(threshold, M_m4math.ONE_Q24()), cfg, fps, threshold, max_iters)

def measure_spring_q16.if_26(cond: Bool, +cfg: SpringCfg4, +max_iters: U32, +fps: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +threshold = P.I64.mul(SpringCfg4.get_duration_rest_threshold(cfg), Q24_FROM_Q16())
      measure_spring_q16.if_27(P.I64.is_eq(threshold, {P.I64{0, 0} : P.I64}), max_iters, threshold, cfg, fps)

def measure_spring_q16(+fps: U32, +cfg: SpringCfg4, +max_iters: U32) -> U32:
  measure_spring_q16.if_26((U32.is_eq(fps, {0 : U32}) || U32.is_eq(max_iters, {0 : U32})), cfg, max_iters, fps)

def map_spring_frame.if_34(cond: Bool, +natural: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u32(natural)
    case False{}:
      {P.I64{0, 0} : P.I64}

def map_spring_frame.if_36(cond: Bool, +dur: P.I32, +nat_frames: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_i32(dur)
    case False{}:
      nat_frames

def map_spring_frame.if_35(cond: Bool, +dur: P.I32, +nat_frames: P.I64, +frame24: P.I64) -> P.I64:
  match cond:
    case True{}:
      +span = map_spring_frame.if_36(P.I32.is_gt(dur, P.I32.from_u32(0)), dur, nat_frames)
      P.I64.sub(P.I64.mul(span, M_m4math.ONE_Q24()), frame24)
    case False{}:
      frame24

def map_spring_frame.if_37(cond: Bool, +rev: P.I64, +delay24: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(rev, delay24)
    case False{}:
      P.I64.sub(rev, delay24)

def map_spring_frame.if_39(cond: Bool, +dp: P.I64, +nat_frames: P.I64, +dur: P.I32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(P.I64.mul(dp, nat_frames), P.I64.from_i32(dur))

def map_spring_frame.if_38(cond: Bool, +nat_frames: P.I64, +dp: P.I64, +dur: P.I32) -> P.I64:
  match cond:
    case True{}:
      map_spring_frame.if_39(P.I64.is_le(nat_frames, {P.I64{0, 0} : P.I64}), dp, nat_frames, dur)
    case False{}:
      dp

def map_spring_frame.if_40(cond: Bool, +dproc: P.I64) -> P.Tup2<P.I64, Bool>:
  match cond:
    case True{}:
      P.Tup2{{P.I64{0, 0} : P.I64}, {True{} : Bool}}
    case False{}:
      P.Tup2{dproc, {False{} : Bool}}

def map_spring_frame(+cfg: SpringCfg4, +natural: U32, +frame_q16: P.I64) -> P.Tup2<P.I64, Bool>:
  +dur = SpringCfg4.get_duration_in_frames(cfg)
  +needs = (SpringCfg4.get_reverse(cfg) || P.I32.is_gt(dur, P.I32.from_u32(0)))
  +nat_frames = map_spring_frame.if_34(needs, natural)
  +frame24 = P.I64.mul(frame_q16, Q24_FROM_Q16())
  +rev = map_spring_frame.if_35(SpringCfg4.get_reverse(cfg), dur, nat_frames, frame24)
  +delay24 = P.I64.mul(P.I64.from_i32(SpringCfg4.get_delay(cfg)), M_m4math.ONE_Q24())
  +dp = map_spring_frame.if_37(SpringCfg4.get_reverse(cfg), rev, delay24)
  +dproc = map_spring_frame.if_38(P.I32.is_gt(dur, P.I32.from_u32(0)), nat_frames, dp, dur)
  map_spring_frame.if_40((P.I32.is_gt(dur, P.I32.from_u32(0)) && P.I64.is_gt(dp, P.I64.mul(P.I64.from_i32(dur), M_m4math.ONE_Q24()))), dproc)

@unsafe def spring_q16.if_41(cond: Bool, +fps: U32, +cfg: SpringCfg4) -> U32:
  match cond:
    case True{}:
      measure_spring_q16(fps, cfg, {100000 : U32})
    case False{}:
      {0 : U32}

def spring_q16.if_45(cond: Bool, +spr: P.I64) -> P.I64:
  match cond:
    case True{}:
      M_m4math.ONE_Q24()
    case False{}:
      spr

def spring_q16.if_46(cond: Bool, +inner: P.I64, +cfg: SpringCfg4) -> P.I64:
  match cond:
    case True{}:
      M_m4math.q24_to_q16(inner)
    case False{}:
      +from24 = P.I64.mul(SpringCfg4.get_from(cfg), Q24_FROM_Q16())
      +to24 = P.I64.mul(SpringCfg4.get_to(cfg), Q24_FROM_Q16())
      M_m4math.q24_to_q16(P.I64.add(from24, M_m4math.mul_q24(P.I64.sub(to24, from24), inner)))

def spring_q16.unpack_44(tup: P.Tup2<P.I64, P.I64>, +cfg: SpringCfg4) -> P.I64:
  match tup:
    case P.Tup2{+spr, +_vel}:
      +inner = spring_q16.if_45((SpringCfg4.get_overshoot_clamping(cfg) && P.I64.is_gt(spr, M_m4math.ONE_Q24())), spr)
      spring_q16.if_46((P.I64.is_eq(SpringCfg4.get_from(cfg), {P.I64{0, 0} : P.I64}) && P.I64.is_eq(SpringCfg4.get_to(cfg), M_m4math.SCALE_Q16())), inner, cfg)

def spring_q16.if_43(cond: Bool, +cfg: SpringCfg4, +dproc: P.I64, +fps: U32) -> P.I64:
  match cond:
    case True{}:
      SpringCfg4.get_to(cfg)
    case False{}:
      spring_q16.unpack_44(spring_state_at_q24(dproc, fps, cfg), cfg)

def spring_q16.unpack_42(tup: P.Tup2<P.I64, Bool>, +cfg: SpringCfg4, +fps: U32) -> P.I64:
  match tup:
    case P.Tup2{+dproc, +early_to}:
      spring_q16.if_43(early_to, cfg, dproc, fps)

@unsafe def spring_q16(+frame_q16: P.I64, +fps: U32, +cfg: SpringCfg4) -> P.I64:
  +needs = (SpringCfg4.get_reverse(cfg) || P.I32.is_gt(SpringCfg4.get_duration_in_frames(cfg), P.I32.from_u32(0)))
  +natural = spring_q16.if_41(needs, fps, cfg)
  spring_q16.unpack_42(map_spring_frame(cfg, natural, frame_q16), cfg, fps)
