import Base
import ../../rt/prim.bend as P
import ./fixed.bend as M_fixed

type Easing is Data:
  Easing.Linear{}
  Easing.QuadIn{}
  Easing.QuadOut{}
  Easing.QuadInOut{}
  Easing.CubicIn{}
  Easing.CubicOut{}
  Easing.CubicInOut{}
  Easing.Smoothstep{}
  Easing.BackOut{}

def HALF_SCALE() -> P.I64:
  {P.I64{0, 32768} : P.I64}

def BACK_C1() -> P.I64:
  {P.I64{0, 111515} : P.I64}

def BACK_C3() -> P.I64:
  {P.I64{0, 177051} : P.I64}

def ease_quad_in_out.if_1(cond: Bool, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul({P.I64{0, 2} : P.I64}, M_fixed.mul_q16(t, t))
    case False{}:
      +u = P.I64.sub(M_fixed.SCALE(), t)
      P.I64.sub(M_fixed.SCALE(), P.I64.mul({P.I64{0, 2} : P.I64}, M_fixed.mul_q16(u, u)))

def ease_quad_in_out(+t: P.I64) -> P.I64:
  ease_quad_in_out.if_1(P.I64.is_lt(t, HALF_SCALE()), t)

def ease_cubic_in_out.if_2(cond: Bool, +t: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul({P.I64{0, 4} : P.I64}, M_fixed.mul_q16(M_fixed.mul_q16(t, t), t))
    case False{}:
      +u = P.I64.sub(M_fixed.SCALE(), t)
      P.I64.sub(M_fixed.SCALE(), P.I64.mul({P.I64{0, 4} : P.I64}, M_fixed.mul_q16(M_fixed.mul_q16(u, u), u)))

def ease_cubic_in_out(+t: P.I64) -> P.I64:
  ease_cubic_in_out.if_2(P.I64.is_lt(t, HALF_SCALE()), t)

def ease_back_out(+t: P.I64) -> P.I64:
  +u = P.I64.sub(t, M_fixed.SCALE())
  +u2 = M_fixed.mul_q16(u, u)
  +u3 = M_fixed.mul_q16(u2, u)
  P.I64.add(P.I64.add(M_fixed.SCALE(), M_fixed.mul_q16(BACK_C3(), u3)), M_fixed.mul_q16(BACK_C1(), u2))

def ease.match_3(+scrut: Easing, +t: P.I64) -> P.I64:
  match scrut:
    case Easing.Linear{}:
      t
    case Easing.QuadIn{}:
      M_fixed.mul_q16(t, t)
    case Easing.QuadOut{}:
      +u = P.I64.sub(M_fixed.SCALE(), t)
      P.I64.sub(M_fixed.SCALE(), M_fixed.mul_q16(u, u))
    case Easing.QuadInOut{}:
      ease_quad_in_out(t)
    case Easing.CubicIn{}:
      M_fixed.mul_q16(M_fixed.mul_q16(t, t), t)
    case Easing.CubicOut{}:
      +u = P.I64.sub(M_fixed.SCALE(), t)
      P.I64.sub(M_fixed.SCALE(), M_fixed.mul_q16(M_fixed.mul_q16(u, u), u))
    case Easing.CubicInOut{}:
      ease_cubic_in_out(t)
    case Easing.Smoothstep{}:
      +t2 = M_fixed.mul_q16(t, t)
      M_fixed.mul_q16(t2, P.I64.sub(P.I64.mul({P.I64{0, 3} : P.I64}, M_fixed.SCALE()), P.I64.mul({P.I64{0, 2} : P.I64}, t)))
    case Easing.BackOut{}:
      ease_back_out(t)

def ease(+kind: Easing, +t_q16: P.I64) -> P.I64:
  +t = M_fixed.clamp_i64(t_q16, {P.I64{0, 0} : P.I64}, M_fixed.SCALE())
  ease.match_3(kind, t)

def cubic_bezier(+t_q16: P.I64, +p1y: P.I64, +p2y: P.I64) -> P.I64:
  +t = M_fixed.clamp_i64(t_q16, {P.I64{0, 0} : P.I64}, M_fixed.SCALE())
  +a = M_fixed.lerp_q16({P.I64{0, 0} : P.I64}, p1y, t)
  +b = M_fixed.lerp_q16(p1y, p2y, t)
  +c = M_fixed.lerp_q16(p2y, M_fixed.SCALE(), t)
  +d = M_fixed.lerp_q16(a, b, t)
  +e = M_fixed.lerp_q16(b, c, t)
  M_fixed.lerp_q16(d, e, t)
