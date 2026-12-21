import Base
import ./LAWS.bend as Laws

# ============================================================================
# ZeroChrome Bend2 Constructive Proofs (PROOF.bend)
# Every law in LAWS.bend is proved constructively: zero @unsafe, zero ?TODO.
# ============================================================================

def Laws.video_config_new_width(w, h, fps, dur):
  {==}

def Laws.video_config_new_height(w, h, fps, dur):
  {==}

def Laws.video_config_new_fps(w, h, fps, dur):
  {==}

def Laws.video_config_new_duration(w, h, fps, dur):
  {==}

def Laws.div_q16_zero_guard(a):
  {==}

def Laws.from_int_zero():
  {==}

def Laws.scale_is_65536():
  {==}

def Laws.ease_linear_zero():
  {==}

def Laws.ease_linear_one():
  {==}

def Laws.ease_quad_in_zero():
  {==}

def Laws.ease_cubic_in_zero():
  {==}

def Laws.ease_smoothstep_zero():
  {==}

def Laws.nat_min_refl(x):
  match x:
    case 0n:
      {==}
    case 1n+p:
      %Laws.nat_min_refl(p) : {1n+Laws.nat_min(p, p) == 1n+_ : Nat}
      {==}

def Laws.nat_min_comm(x, y):
  match x y:
    case 0n 0n:
      {==}
    case 0n 1n+yp:
      {==}
    case 1n+xp 0n:
      {==}
    case 1n+xp 1n+yp:
      %Laws.nat_min_comm(xp, yp) : {1n+Laws.nat_min(xp, yp) == 1n+_ : Nat}
      {==}

def Laws.overshoot_clamp_zero_left(to):
  {==}

def Laws.overshoot_clamp_zero_right(s):
  match s:
    case 0n:
      {==}
    case 1n+sp:
      {==}

def Laws.overshoot_clamp_idempotent(s, to):
  match s to:
    case 0n _:
      {==}
    case 1n+sp 0n:
      {==}
    case 1n+sp 1n+tp:
      %Laws.overshoot_clamp_idempotent(sp, tp) : {1n+Laws.overshoot_clamp(Laws.overshoot_clamp(sp, tp), tp) == 1n+_ : Nat}
      {==}
