import Base
import ../../rt/prim.bend as P

def U64_MAX() -> P.U64:
  {P.U64{4294967295, 4294967295} : P.U64}

def I64_MAX_U() -> P.U64:
  {P.U64{2147483647, 4294967295} : P.U64}

def I64_MIN_MAG() -> P.U64:
  {P.U64{2147483648, 0} : P.U64}

def mul_u64_sat.if_3(cond: Bool, +a: P.U64, +b: P.U64) -> P.U64:
  match cond:
    case True{}:
      U64_MAX()
    case False{}:
      P.U64.mul(a, b)

def mul_u64_sat.if_2(cond: Bool, +a: P.U64, +b: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      mul_u64_sat.if_3(P.U64.is_gt(a, P.U64.div(U64_MAX(), b)), a, b)

def mul_u64_sat.if_1(cond: Bool, +a: P.U64, +b: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      mul_u64_sat.if_2(P.U64.is_eq(a, {P.U64{0, 0} : P.U64}), a, b)

def mul_u64_sat(+a: P.U64, +b: P.U64) -> P.U64:
  mul_u64_sat.if_1(P.U64.is_eq(b, {P.U64{0, 0} : P.U64}), a, b)

def add_u64_sat.if_4(cond: Bool, +a: P.U64, +b: P.U64) -> P.U64:
  match cond:
    case True{}:
      U64_MAX()
    case False{}:
      P.U64.add(a, b)

def add_u64_sat(+a: P.U64, +b: P.U64) -> P.U64:
  add_u64_sat.if_4(P.U64.is_gt(b, P.U64.sub(U64_MAX(), a)), a, b)

def sample_boundary.if_5(cond: Bool, +frame: P.I64, +sample_rate: U32, +fps_den: U32, +fps_num: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +f = P.I64.to_u64(frame)
      +sr = P.U64.from_u32(sample_rate)
      +den = P.U64.from_u32(fps_den)
      +num = P.U64.from_u32(fps_num)
      +prod = mul_u64_sat(mul_u64_sat(f, sr), den)
      P.U64.div(prod, num)

def sample_boundary(+frame: P.I64, +sample_rate: U32, +fps_num: U32, +fps_den: U32) -> P.U64:
  sample_boundary.if_5((((P.I64.is_le(frame, {P.I64{0, 0} : P.I64}) || U32.is_eq(fps_num, {0 : U32})) || U32.is_eq(sample_rate, {0 : U32})) || U32.is_eq(fps_den, {0 : U32})), frame, sample_rate, fps_den, fps_num)

def sample_boundary_signed.if_8(cond: Bool, +b: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{2147483647, 4294967295} : P.I64}
    case False{}:
      P.I64.from_u64(b)

def sample_boundary_signed.if_9(cond: Bool, +frame: P.I64) -> P.U64:
  match cond:
    case True{}:
      I64_MIN_MAG()
    case False{}:
      P.I64.to_u64(P.I64.neg(frame))

def sample_boundary_signed.if_10(cond: Bool, +q: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(q, {P.U64{0, 1} : P.U64})
    case False{}:
      q

def sample_boundary_signed.if_11(cond: Bool, +fl: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub({P.I64{2147483648, 1} : P.I64}, {P.I64{0, 1} : P.I64})
    case False{}:
      P.I64.neg(P.I64.from_u64(fl))

def sample_boundary_signed.if_7(cond: Bool, +frame: P.I64, +sample_rate: U32, +fps_num: U32, +fps_den: U32) -> P.I64:
  match cond:
    case True{}:
      +b = sample_boundary(frame, sample_rate, fps_num, fps_den)
      sample_boundary_signed.if_8(P.U64.is_gt(b, I64_MAX_U()), b)
    case False{}:
      +mag = sample_boundary_signed.if_9(P.I64.is_eq(frame, P.I64.sub({P.I64{2147483648, 1} : P.I64}, {P.I64{0, 1} : P.I64})), frame)
      +prod = mul_u64_sat(mul_u64_sat(mag, P.U64.from_u32(sample_rate)), P.U64.from_u32(fps_den))
      +num = P.U64.from_u32(fps_num)
      +q = P.U64.div(prod, num)
      +r = P.U64.mod(prod, num)
      +fl = sample_boundary_signed.if_10(P.U64.is_ne(r, {P.U64{0, 0} : P.U64}), q)
      sample_boundary_signed.if_11(P.U64.is_ge(fl, I64_MIN_MAG()), fl)

def sample_boundary_signed.if_6(cond: Bool, +frame: P.I64, +sample_rate: U32, +fps_num: U32, +fps_den: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      sample_boundary_signed.if_7(P.I64.is_ge(frame, {P.I64{0, 0} : P.I64}), frame, sample_rate, fps_num, fps_den)

def sample_boundary_signed(+frame: P.I64, +sample_rate: U32, +fps_num: U32, +fps_den: U32) -> P.I64:
  sample_boundary_signed.if_6(((U32.is_eq(fps_num, {0 : U32}) || U32.is_eq(sample_rate, {0 : U32})) || U32.is_eq(fps_den, {0 : U32})), frame, sample_rate, fps_num, fps_den)

def frame_sample_count.if_13(cond: Bool, +b: P.U64, +a: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(b, a)
    case False{}:
      {P.U64{0, 0} : P.U64}

def frame_sample_count.if_12(cond: Bool, +frame: P.I64, +sample_rate: U32, +fps_num: U32, +fps_den: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +a = sample_boundary(frame, sample_rate, fps_num, fps_den)
      +b = sample_boundary(P.I64.add(frame, {P.I64{0, 1} : P.I64}), sample_rate, fps_num, fps_den)
      frame_sample_count.if_13(P.U64.is_gt(b, a), b, a)

def frame_sample_count(+frame: P.I64, +sample_rate: U32, +fps_num: U32, +fps_den: U32) -> P.U64:
  frame_sample_count.if_12((P.I64.is_lt(frame, {P.I64{0, 0} : P.I64}) || P.I64.is_eq(frame, {P.I64{2147483647, 4294967295} : P.I64})), frame, sample_rate, fps_num, fps_den)

def ms_to_sample(+ms: P.U64, +sample_rate: U32) -> P.U64:
  +n = mul_u64_sat(ms, P.U64.from_u32(sample_rate))
  P.U64.div(n, {P.U64{0, 1000} : P.U64})

def sample_to_ms.if_14(cond: Bool, +sample: P.U64, +sample_rate: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +n = mul_u64_sat(sample, {P.U64{0, 1000} : P.U64})
      P.U64.div(n, P.U64.from_u32(sample_rate))

def sample_to_ms(+sample: P.U64, +sample_rate: U32) -> P.U64:
  sample_to_ms.if_14(U32.is_eq(sample_rate, {0 : U32}), sample, sample_rate)

def sample_to_frame_q16.if_17(cond: Bool, +q: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{2147483647, 4294967295} : P.I64}
    case False{}:
      P.I64.from_u64(q)

def sample_to_frame_q16.if_16(cond: Bool, +sample: P.U64, +fps_num: U32, +denom: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +num = mul_u64_sat(mul_u64_sat(sample, P.U64.from_u32(fps_num)), {P.U64{0, 65536} : P.U64})
      +q = P.U64.div(num, denom)
      sample_to_frame_q16.if_17(P.U64.is_gt(q, I64_MAX_U()), q)

def sample_to_frame_q16.if_15(cond: Bool, +sample_rate: U32, +fps_den: U32, +sample: P.U64, +fps_num: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +denom = mul_u64_sat(P.U64.from_u32(sample_rate), P.U64.from_u32(fps_den))
      sample_to_frame_q16.if_16(P.U64.is_eq(denom, {P.U64{0, 0} : P.U64}), sample, fps_num, denom)

def sample_to_frame_q16(+sample: P.U64, +sample_rate: U32, +fps_num: U32, +fps_den: U32) -> P.I64:
  sample_to_frame_q16.if_15((U32.is_eq(sample_rate, {0 : U32}) || U32.is_eq(fps_den, {0 : U32})), sample_rate, fps_den, sample, fps_num)

def frame_to_ms_q16.if_19(cond: Bool, +q: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{2147483647, 4294967295} : P.I64}
    case False{}:
      P.I64.from_u64(q)

def frame_to_ms_q16.if_18(cond: Bool, +frame: P.I64, +fps_den: U32, +fps_num: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +n = mul_u64_sat(mul_u64_sat(P.I64.to_u64(frame), P.U64.from_u32(fps_den)), {P.U64{0, 1000} : P.U64})
      +scaled = mul_u64_sat(n, {P.U64{0, 65536} : P.U64})
      +q = P.U64.div(scaled, P.U64.from_u32(fps_num))
      frame_to_ms_q16.if_19(P.U64.is_gt(q, I64_MAX_U()), q)

def frame_to_ms_q16(+frame: P.I64, +fps_num: U32, +fps_den: U32) -> P.I64:
  frame_to_ms_q16.if_18(((P.I64.is_le(frame, {P.I64{0, 0} : P.I64}) || U32.is_eq(fps_num, {0 : U32})) || U32.is_eq(fps_den, {0 : U32})), frame, fps_den, fps_num)
