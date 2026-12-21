import Base
import ../../rt/prim.bend as P
import ./fixed.bend as M_fixed

type Transform2D is Data:
  Transform2D{a: P.I64, b: P.I64, c: P.I64, d: P.I64, tx: P.I64, ty: P.I64}

def Transform2D.get_a(s: Transform2D) -> P.I64:
  match s:
    case Transform2D{a, _, _, _, _, _}:
      a

def Transform2D.get_b(s: Transform2D) -> P.I64:
  match s:
    case Transform2D{_, b, _, _, _, _}:
      b

def Transform2D.get_c(s: Transform2D) -> P.I64:
  match s:
    case Transform2D{_, _, c, _, _, _}:
      c

def Transform2D.get_d(s: Transform2D) -> P.I64:
  match s:
    case Transform2D{_, _, _, d, _, _}:
      d

def Transform2D.get_tx(s: Transform2D) -> P.I64:
  match s:
    case Transform2D{_, _, _, _, tx, _}:
      tx

def Transform2D.get_ty(s: Transform2D) -> P.I64:
  match s:
    case Transform2D{_, _, _, _, _, ty}:
      ty

def TURN_Q16() -> P.I64:
  {P.I64{0, 65536} : P.I64}

def HALF_TURN_Q16() -> P.I64:
  {P.I64{0, 32768} : P.I64}

def QUARTER_TURN_Q16() -> P.I64:
  {P.I64{0, 16384} : P.I64}

def sin_q16.if_1(cond: Bool, +a: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(a, HALF_TURN_Q16())
    case False{}:
      a

def sin_q16.if_2(cond: Bool, +num: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(num, den)

def sin_q16.if_3(cond: Bool, +clamped: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(clamped)
    case False{}:
      clamped

def sin_q16(+angle_turns_q16: P.I64) -> P.I64:
  +rem = P.I64.mod(angle_turns_q16, TURN_Q16())
  +a = P.I64.mod(P.I64.add(rem, TURN_Q16()), TURN_Q16())
  +neg = P.I64.is_ge(a, HALF_TURN_Q16())
  +u = sin_q16.if_1(neg, a)
  +p = P.I64.mul(u, P.I64.sub(HALF_TURN_Q16(), u))
  +num = P.I64.mul(P.I64.mul({P.I64{0, 16} : P.I64}, p), M_fixed.SCALE())
  +den = P.I64.sub(P.I64.mul(P.I64.mul({P.I64{0, 5} : P.I64}, HALF_TURN_Q16()), HALF_TURN_Q16()), P.I64.mul({P.I64{0, 4} : P.I64}, p))
  +mag = sin_q16.if_2(P.I64.is_eq(den, {P.I64{0, 0} : P.I64}), num, den)
  +clamped = M_fixed.clamp_i64(mag, {P.I64{0, 0} : P.I64}, M_fixed.SCALE())
  sin_q16.if_3(neg, clamped)

def cos_q16(+angle_turns_q16: P.I64) -> P.I64:
  +rem = P.I64.mod(angle_turns_q16, TURN_Q16())
  +a = P.I64.mod(P.I64.add(rem, TURN_Q16()), TURN_Q16())
  sin_q16(P.I64.add(a, QUARTER_TURN_Q16()))

def Transform2D.identity() -> Transform2D:
  {Transform2D{M_fixed.SCALE(), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, M_fixed.SCALE(), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Transform2D}

def Transform2D.translate(+dx: P.I64, +dy: P.I64) -> Transform2D:
  {Transform2D{M_fixed.SCALE(), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, M_fixed.SCALE(), dx, dy} : Transform2D}

def Transform2D.scale(+sx_q16: P.I64, +sy_q16: P.I64) -> Transform2D:
  {Transform2D{sx_q16, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, sy_q16, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Transform2D}

def Transform2D.rotate(+angle_turns_q16: P.I64) -> Transform2D:
  +cs = cos_q16(angle_turns_q16)
  +sn = sin_q16(angle_turns_q16)
  {Transform2D{cs, P.I64.neg(sn), sn, cs, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Transform2D}

def Transform2D.compose(+self: Transform2D, +other: Transform2D) -> Transform2D:
  {Transform2D{P.I64.add(M_fixed.mul_q16(Transform2D.get_a(self), Transform2D.get_a(other)), M_fixed.mul_q16(Transform2D.get_b(self), Transform2D.get_c(other))), P.I64.add(M_fixed.mul_q16(Transform2D.get_a(self), Transform2D.get_b(other)), M_fixed.mul_q16(Transform2D.get_b(self), Transform2D.get_d(other))), P.I64.add(M_fixed.mul_q16(Transform2D.get_c(self), Transform2D.get_a(other)), M_fixed.mul_q16(Transform2D.get_d(self), Transform2D.get_c(other))), P.I64.add(M_fixed.mul_q16(Transform2D.get_c(self), Transform2D.get_b(other)), M_fixed.mul_q16(Transform2D.get_d(self), Transform2D.get_d(other))), P.I64.add(P.I64.add(M_fixed.mul_q16(Transform2D.get_a(self), Transform2D.get_tx(other)), M_fixed.mul_q16(Transform2D.get_b(self), Transform2D.get_ty(other))), Transform2D.get_tx(self)), P.I64.add(P.I64.add(M_fixed.mul_q16(Transform2D.get_c(self), Transform2D.get_tx(other)), M_fixed.mul_q16(Transform2D.get_d(self), Transform2D.get_ty(other))), Transform2D.get_ty(self))} : Transform2D}

def Transform2D.apply_i32(+self: Transform2D, +x: P.I32, +y: P.I32) -> P.Tup2<P.I32, P.I32>:
  +xi = P.I64.from_i32(x)
  +yi = P.I64.from_i32(y)
  +nx = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(Transform2D.get_a(self), xi), P.I64.mul(Transform2D.get_b(self), yi)), Transform2D.get_tx(self)), M_fixed.SCALE())
  +ny = P.I64.div(P.I64.add(P.I64.add(P.I64.mul(Transform2D.get_c(self), xi), P.I64.mul(Transform2D.get_d(self), yi)), Transform2D.get_ty(self)), M_fixed.SCALE())
  +cx = P.I64.to_i32(M_fixed.clamp_i64(nx, {P.I64{4294967295, 2147483648} : P.I64}, {P.I64{0, 2147483647} : P.I64}))
  +cy = P.I64.to_i32(M_fixed.clamp_i64(ny, {P.I64{4294967295, 2147483648} : P.I64}, {P.I64{0, 2147483647} : P.I64}))
  P.Tup2{cx, cy}

def Transform2D.rotate_around(+cx: P.I32, +cy: P.I32, +angle_turns_q16: P.I64) -> Transform2D:
  +dx = P.I64.mul(P.I64.from_i32(cx), M_fixed.SCALE())
  +dy = P.I64.mul(P.I64.from_i32(cy), M_fixed.SCALE())
  +t_to = Transform2D.translate(dx, dy)
  +rot = Transform2D.rotate(angle_turns_q16)
  +t_back = Transform2D.translate(P.I64.neg(dx), P.I64.neg(dy))
  Transform2D.compose(Transform2D.compose(t_to, rot), t_back)
