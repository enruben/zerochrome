import Base
import ../rt/prim.bend as P
import ../crates/remotion_core/config.bend as Cfg
import ../crates/remotion_core/layout.bend as Lay
import ../crates/remotion_animate/fixed.bend as Fix
import ../crates/remotion_animate/easing.bend as Ease

# ============================================================================
# ZeroChrome Bend2 Formal Laws (LAWS.bend)
# Machine-checked specifications migrated from Rattle ensures & AnTT specs.
# ============================================================================

# --- 1. VideoConfig constructor field preservation (config.rt ensures) ---
law video_config_new_width:
  for +w: U32
  for +h: U32
  for +fps: U32
  for +dur: U32
  {Cfg.VideoConfig.get_width(Cfg.VideoConfig.new(w, h, fps, dur)) == w : U32}

law video_config_new_height:
  for +w: U32
  for +h: U32
  for +fps: U32
  for +dur: U32
  {Cfg.VideoConfig.get_height(Cfg.VideoConfig.new(w, h, fps, dur)) == h : U32}

law video_config_new_fps:
  for +w: U32
  for +h: U32
  for +fps: U32
  for +dur: U32
  {Cfg.VideoConfig.get_fps(Cfg.VideoConfig.new(w, h, fps, dur)) == fps : U32}

law video_config_new_duration:
  for +w: U32
  for +h: U32
  for +fps: U32
  for +dur: U32
  {Cfg.VideoConfig.get_duration_in_frames(Cfg.VideoConfig.new(w, h, fps, dur)) == dur : U32}

# --- 2. Q16.16 Fixed-Point Laws (fixed.rt ensures) ---
law div_q16_zero_guard:
  for +a: P.I64
  {Fix.div_q16(a, P.I64{0, 0}) == P.I64{0, 0} : P.I64}

law from_int_zero:
  {Fix.from_int(P.I32{0}) == P.I64{0, 0} : P.I64}

law scale_is_65536:
  {Fix.SCALE() == P.I64{0, 65536} : P.I64}

# --- 3. Easing Curve Boundary Laws (easing.rt) ---
law ease_linear_zero:
  {Ease.ease(Ease.Easing.Linear{}, P.I64{0, 0}) == P.I64{0, 0} : P.I64}

law ease_linear_one:
  {Ease.ease(Ease.Easing.Linear{}, Fix.SCALE()) == Fix.SCALE() : P.I64}

law ease_quad_in_zero:
  {Ease.ease(Ease.Easing.QuadIn{}, P.I64{0, 0}) == P.I64{0, 0} : P.I64}

law ease_cubic_in_zero:
  {Ease.ease(Ease.Easing.CubicIn{}, P.I64{0, 0}) == P.I64{0, 0} : P.I64}

law ease_smoothstep_zero:
  {Ease.ease(Ease.Easing.Smoothstep{}, P.I64{0, 0}) == P.I64{0, 0} : P.I64}

# --- 4. Constructive Nat Overshoot Clamp & Min Laws (Math4.antt) ---
def nat_min(a: Nat, b: Nat) -> Nat:
  match a b:
    case 0n _:
      0n
    case 1n+_ 0n:
      0n
    case 1n+ap 1n+bp:
      1n+nat_min(ap, bp)

def overshoot_clamp(s: Nat, to: Nat) -> Nat:
  nat_min(s, to)

law nat_min_refl:
  for +x: Nat
  {nat_min(x, x) == x : Nat}

law nat_min_comm:
  for x: Nat
  for y: Nat
  {nat_min(x, y) == nat_min(y, x) : Nat}

law overshoot_clamp_zero_left:
  for to: Nat
  {overshoot_clamp(0n, to) == 0n : Nat}

law overshoot_clamp_zero_right:
  for s: Nat
  {overshoot_clamp(s, 0n) == 0n : Nat}

law overshoot_clamp_idempotent:
  for s: Nat
  for +to: Nat
  {overshoot_clamp(overshoot_clamp(s, to), to) == overshoot_clamp(s, to) : Nat}
