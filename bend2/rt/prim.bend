import Base

# ============================================================================
# ZeroChrome Bend2 Primitive Runtime (I32, U64, I64, U8/I16 helpers, Buf)
# 100% total, zero @unsafe, bit-exact two's-complement semantics for Rattle.
# ============================================================================

# --- Signed 32-bit integer (two's complement) ---
type I32 is Data:
  I32{bits: U32}

def I32.zero() -> I32:
  I32{0}

def I32.from_u32(x: U32) -> I32:
  I32{x}

def I32.to_u32(x: I32) -> U32:
  match x:
    case I32{b}:
      b

def I32.is_neg(x: I32) -> Bool:
  match x:
    case I32{b}:
      U32.is_ge(b, 2147483648)

def I32.neg(x: I32) -> I32:
  match x:
    case I32{b}:
      I32{(0 - b : U32)}

def I32.abs_u32.if(+b: U32, neg: Bool) -> U32:
  match neg:
    case True{}:
      (0 - b : U32)
    case False{}:
      b

def I32.abs_u32(x: I32) -> U32:
  match x:
    case I32{+b}:
      I32.abs_u32.if(b, U32.is_ge(b, 2147483648))

def I32.abs(x: I32) -> I32:
  I32{I32.abs_u32(x)}

def I32.add(a: I32, b: I32) -> I32:
  match a b:
    case I32{x} I32{y}:
      I32{(x + y : U32)}

def I32.sub(a: I32, b: I32) -> I32:
  match a b:
    case I32{x} I32{y}:
      I32{(x - y : U32)}

def I32.mul(a: I32, b: I32) -> I32:
  match a b:
    case I32{x} I32{y}:
      I32{(x * y : U32)}

def I32.and(a: I32, b: I32) -> I32:
  match a b:
    case I32{x} I32{y}:
      I32{U32.and(x, y)}

def I32.or(a: I32, b: I32) -> I32:
  match a b:
    case I32{x} I32{y}:
      I32{U32.or(x, y)}

def I32.xor(a: I32, b: I32) -> I32:
  match a b:
    case I32{x} I32{y}:
      I32{U32.xor(x, y)}

def I32.shl(a: I32, n: U32) -> I32:
  match a:
    case I32{x}:
      I32{U32.shln(x, U32.to_nat(U32.and(n, 31)))}

def I32.shr_u(a: I32, n: U32) -> I32:
  match a:
    case I32{x}:
      I32{U32.shrn(x, U32.to_nat(U32.and(n, 31)))}

def I32.sar.if(+x: U32, +s: U32, neg: Bool) -> U32:
  match neg:
    case True{}:
      inv = U32.not(x)
      U32.not(U32.shrn(inv, U32.to_nat(s)))
    case False{}:
      U32.shrn(x, U32.to_nat(s))

def I32.sar(a: I32, n: U32) -> I32:
  match a:
    case I32{+x}:
      I32{I32.sar.if(x, U32.and(n, 31), U32.is_ge(x, 2147483648))}

def I32.is_eq(a: I32, b: I32) -> Bool:
  match a b:
    case I32{x} I32{y}:
      U32.is_eq(x, y)

def I32.is_ne(a: I32, b: I32) -> Bool:
  Bool.not(I32.is_eq(a, b))

def I32.is_lt(a: I32, b: I32) -> Bool:
  match a b:
    case I32{x} I32{y}:
      U32.is_lt(U32.xor(x, 2147483648), U32.xor(y, 2147483648))

def I32.is_le(a: I32, b: I32) -> Bool:
  match a b:
    case I32{x} I32{y}:
      U32.is_le(U32.xor(x, 2147483648), U32.xor(y, 2147483648))

def I32.is_gt(a: I32, b: I32) -> Bool:
  I32.is_lt(b, a)

def I32.is_ge(a: I32, b: I32) -> Bool:
  I32.is_le(b, a)

def I32.div.apply(q: U32, neg: Bool) -> I32:
  match neg:
    case True{}:
      I32{(0 - q : U32)}
    case False{}:
      I32{q}

def I32.div.nz(+x: U32, +y: U32, zero: Bool) -> I32:
  match zero:
    case True{}:
      I32{0}
    case False{}:
      +nx = U32.is_ge(x, 2147483648)
      +ny = U32.is_ge(y, 2147483648)
      ax = I32.abs_u32.if(x, nx)
      ay = I32.abs_u32.if(y, ny)
      I32.div.apply(U32.div(ax, ay), Bool.xor(nx, ny))

def I32.div(a: I32, b: I32) -> I32:
  match a b:
    case I32{x} I32{+y}:
      I32.div.nz(x, y, U32.is_eq(y, 0))

def I32.mod.nz(+x: U32, +y: U32, zero: Bool) -> I32:
  match zero:
    case True{}:
      I32{0}
    case False{}:
      +nx = U32.is_ge(x, 2147483648)
      ny = U32.is_ge(y, 2147483648)
      ax = I32.abs_u32.if(x, nx)
      ay = I32.abs_u32.if(y, ny)
      I32.div.apply(U32.mod(ax, ay), nx)

def I32.mod(a: I32, b: I32) -> I32:
  match a b:
    case I32{x} I32{+y}:
      I32.mod.nz(x, y, U32.is_eq(y, 0))

def I32.min(+a: I32, +b: I32) -> I32:
  Bool.pick(I32, I32.is_lt(a, b), a, b)

def I32.max(+a: I32, +b: I32) -> I32:
  Bool.pick(I32, I32.is_gt(a, b), a, b)

def I32.clamp(+x: I32, +lo: I32, +hi: I32) -> I32:
  I32.min(I32.max(x, lo), hi)

def I32.show.if(+b: U32, neg: Bool) -> String:
  match neg:
    case True{}:
      "-" ++ U32.show((0 - b : U32))
    case False{}:
      U32.show(b)

def I32.show(x: I32) -> String:
  match x:
    case I32{+b}:
      I32.show.if(b, U32.is_ge(b, 2147483648))

# --- Unsigned 64-bit integer (two 32-bit limbs: hi, lo) ---
type U64 is Data:
  U64{hi: U32, lo: U32}

def U64.zero() -> U64:
  U64{0, 0}

def U64.from_u32(x: U32) -> U64:
  U64{0, x}

def U64.to_u32(x: U64) -> U32:
  match x:
    case U64{_, lo}:
      lo

def U64.add(a: U64, b: U64) -> U64:
  match a b:
    case U64{ahi, +alo} U64{bhi, +blo}:
      +lo = (alo + blo : U32)
      carry = Bool.to_u32(U32.is_lt(lo, alo))
      U64{((ahi + bhi : U32) + carry : U32), lo}

def U64.sub(a: U64, b: U64) -> U64:
  match a b:
    case U64{ahi, +alo} U64{bhi, +blo}:
      lo = (alo - blo : U32)
      borrow = Bool.to_u32(U32.is_lt(alo, blo))
      U64{((ahi - bhi : U32) - borrow : U32), lo}

def U64.mul_u32_wide(+a: U32, +b: U32) -> U64:
  +a0 = U32.and(a, 65535)
  +a1 = U32.shrn(a, 16n)
  +b0 = U32.and(b, 65535)
  +b1 = U32.shrn(b, 16n)
  +p00 = (a0 * b0 : U32)
  +p01 = (a0 * b1 : U32)
  +p10 = (a1 * b0 : U32)
  +p11 = (a1 * b1 : U32)
  +mid1 = (U32.shrn(p00, 16n) + U32.and(p01, 65535) : U32)
  +mid2 = (mid1 + U32.and(p10, 65535) : U32)
  lo = U32.or(U32.and(p00, 65535), U32.shln(U32.and(mid2, 65535), 16n))
  hi1 = (p11 + U32.shrn(p01, 16n) : U32)
  hi2 = (hi1 + U32.shrn(p10, 16n) : U32)
  hi = (hi2 + U32.shrn(mid2, 16n) : U32)
  U64{hi, lo}

def U64.mul.fin(ahi: U32, alo: U32, bhi: U32, blo: U32, w: U64) -> U64:
  match w:
    case U64{whi, wlo}:
      hi = ((whi + (ahi * blo : U32) : U32) + (alo * bhi : U32) : U32)
      U64{hi, wlo}

def U64.mul(a: U64, b: U64) -> U64:
  match a b:
    case U64{ahi, +alo} U64{bhi, +blo}:
      U64.mul.fin(ahi, alo, bhi, blo, U64.mul_u32_wide(alo, blo))

def U64.and(a: U64, b: U64) -> U64:
  match a b:
    case U64{ahi, alo} U64{bhi, blo}:
      U64{U32.and(ahi, bhi), U32.and(alo, blo)}

def U64.or(a: U64, b: U64) -> U64:
  match a b:
    case U64{ahi, alo} U64{bhi, blo}:
      U64{U32.or(ahi, bhi), U32.or(alo, blo)}

def U64.xor(a: U64, b: U64) -> U64:
  match a b:
    case U64{ahi, alo} U64{bhi, blo}:
      U64{U32.xor(ahi, bhi), U32.xor(alo, blo)}

def U64.not(a: U64) -> U64:
  match a:
    case U64{hi, lo}:
      U64{U32.not(hi), U32.not(lo)}

def U64.shl1(a: U64) -> U64:
  match a:
    case U64{hi, +lo}:
      top = U32.shrn(lo, 31n)
      U64{U32.or(U32.shln(hi, 1n), top), U32.shln(lo, 1n)}

def U64.shr1(a: U64) -> U64:
  match a:
    case U64{+hi, lo}:
      bot = U32.shln(U32.and(hi, 1), 31n)
      U64{U32.shrn(hi, 1n), U32.or(U32.shrn(lo, 1n), bot)}

def U64.shl.go(n: Nat, a: U64) -> U64:
  match n:
    case 0n:
      a
    case 1n+p:
      U64.shl.go(p, U64.shl1(a))

def U64.shl(a: U64, n: U32) -> U64:
  U64.shl.go(U32.to_nat(U32.and(n, 63)), a)

def U64.shr.go(n: Nat, a: U64) -> U64:
  match n:
    case 0n:
      a
    case 1n+p:
      U64.shr.go(p, U64.shr1(a))

def U64.shr(a: U64, n: U32) -> U64:
  U64.shr.go(U32.to_nat(U32.and(n, 63)), a)

def U64.is_eq(a: U64, b: U64) -> Bool:
  match a b:
    case U64{ahi, alo} U64{bhi, blo}:
      U32.is_eq(ahi, bhi) && U32.is_eq(alo, blo)

def U64.is_ne(a: U64, b: U64) -> Bool:
  Bool.not(U64.is_eq(a, b))

def U64.is_lt(a: U64, b: U64) -> Bool:
  match a b:
    case U64{+ahi, alo} U64{+bhi, blo}:
      U32.is_lt(ahi, bhi) || (U32.is_eq(ahi, bhi) && U32.is_lt(alo, blo))

def U64.is_le(+a: U64, +b: U64) -> Bool:
  U64.is_lt(a, b) || U64.is_eq(a, b)

def U64.is_gt(a: U64, b: U64) -> Bool:
  U64.is_lt(b, a)

def U64.is_ge(a: U64, b: U64) -> Bool:
  U64.is_le(b, a)

def U64.is_zero(a: U64) -> Bool:
  match a:
    case U64{hi, lo}:
      U32.is_eq(hi, 0) && U32.is_eq(lo, 0)

def U64.top_bit(a: U64) -> U32:
  match a:
    case U64{hi, _}:
      U32.shrn(hi, 31n)

def U64.divmod.go(steps: Nat, +b: U64, +num: U64, r: U64, q: U64) -> U64 & U64:
  match steps:
    case 0n:
      (q, r)
    case 1n+p:
      bit = U64.top_bit(num)
      next_num = U64.shl1(num)
      +r2 = U64.or(U64.shl1(r), U64{0, bit})
      +q2 = U64.shl1(q)
      +ge = U64.is_ge(r2, b)
      nr = Bool.pick(U64, ge, U64.sub(r2, b), r2)
      nq = Bool.pick(U64, ge, U64.or(q2, U64{0, 1}), q2)
      U64.divmod.go(p, b, next_num, nr, nq)

def U64.divmod.nz(a: U64, +b: U64, zero: Bool) -> U64 & U64:
  match zero:
    case True{}:
      (U64{0, 0}, U64{0, 0})
    case False{}:
      U64.divmod.go(64n, b, a, U64{0, 0}, U64{0, 0})

def U64.divmod(a: U64, +b: U64) -> U64 & U64:
  U64.divmod.nz(a, b, U64.is_zero(b))

def U64.fst(p: U64 & U64) -> U64:
  match p:
    case (q, _):
      q

def U64.snd(p: U64 & U64) -> U64:
  match p:
    case (_, r):
      r

def U64.div(a: U64, b: U64) -> U64:
  U64.fst(U64.divmod(a, b))

def U64.mod(a: U64, b: U64) -> U64:
  U64.snd(U64.divmod(a, b))

# --- Signed 64-bit integer (two's complement, hi/lo U32 limbs) ---
type I64 is Data:
  I64{hi: U32, lo: U32}

def I64.zero() -> I64:
  I64{0, 0}

def I64.from_u32(x: U32) -> I64:
  I64{0, x}

def I64.from_i32.if(b: U32, neg: Bool) -> I64:
  match neg:
    case True{}:
      I64{4294967295, b}
    case False{}:
      I64{0, b}

def I64.from_i32(x: I32) -> I64:
  match x:
    case I32{+b}:
      I64.from_i32.if(b, U32.is_ge(b, 2147483648))

def I64.to_i32(x: I64) -> I32:
  match x:
    case I64{_, lo}:
      I32{lo}

def I64.to_u32(x: I64) -> U32:
  match x:
    case I64{_, lo}:
      lo

def I64.from_u64(x: U64) -> I64:
  match x:
    case U64{hi, lo}:
      I64{hi, lo}

def I64.to_u64(x: I64) -> U64:
  match x:
    case I64{hi, lo}:
      U64{hi, lo}

def I64.is_neg(x: I64) -> Bool:
  match x:
    case I64{hi, _}:
      U32.is_ge(hi, 2147483648)

def I64.neg(x: I64) -> I64:
  I64.from_u64(U64.sub(U64{0, 0}, I64.to_u64(x)))

def I64.abs_u64.if(+x: U64, neg: Bool) -> U64:
  match neg:
    case True{}:
      U64.sub(U64{0, 0}, x)
    case False{}:
      x

def I64.abs_u64(+x: I64) -> U64:
  I64.abs_u64.if(I64.to_u64(x), I64.is_neg(x))

def I64.abs(x: I64) -> I64:
  I64.from_u64(I64.abs_u64(x))

def I64.add(a: I64, b: I64) -> I64:
  I64.from_u64(U64.add(I64.to_u64(a), I64.to_u64(b)))

def I64.sub(a: I64, b: I64) -> I64:
  I64.from_u64(U64.sub(I64.to_u64(a), I64.to_u64(b)))

def I64.mul(a: I64, b: I64) -> I64:
  I64.from_u64(U64.mul(I64.to_u64(a), I64.to_u64(b)))

def I64.and(a: I64, b: I64) -> I64:
  I64.from_u64(U64.and(I64.to_u64(a), I64.to_u64(b)))

def I64.or(a: I64, b: I64) -> I64:
  I64.from_u64(U64.or(I64.to_u64(a), I64.to_u64(b)))

def I64.xor(a: I64, b: I64) -> I64:
  I64.from_u64(U64.xor(I64.to_u64(a), I64.to_u64(b)))

def I64.shl(a: I64, n: U32) -> I64:
  I64.from_u64(U64.shl(I64.to_u64(a), n))

def I64.shr_u(a: I64, n: U32) -> I64:
  I64.from_u64(U64.shr(I64.to_u64(a), n))

def I64.sar.if(+u: U64, n: U32, neg: Bool) -> I64:
  match neg:
    case True{}:
      I64.from_u64(U64.not(U64.shr(U64.not(u), n)))
    case False{}:
      I64.from_u64(U64.shr(u, n))

def I64.sar(+a: I64, n: U32) -> I64:
  I64.sar.if(I64.to_u64(a), n, I64.is_neg(a))

def I64.is_eq(a: I64, b: I64) -> Bool:
  U64.is_eq(I64.to_u64(a), I64.to_u64(b))

def I64.is_ne(a: I64, b: I64) -> Bool:
  Bool.not(I64.is_eq(a, b))

def I64.is_lt(a: I64, b: I64) -> Bool:
  match a b:
    case I64{ahi, alo} I64{bhi, blo}:
      U64.is_lt(U64{U32.xor(ahi, 2147483648), alo}, U64{U32.xor(bhi, 2147483648), blo})

def I64.is_le(+a: I64, +b: I64) -> Bool:
  I64.is_lt(a, b) || I64.is_eq(a, b)

def I64.is_gt(a: I64, b: I64) -> Bool:
  I64.is_lt(b, a)

def I64.is_ge(a: I64, b: I64) -> Bool:
  I64.is_le(b, a)

def I64.apply_sign(u: U64, neg: Bool) -> I64:
  match neg:
    case True{}:
      I64.from_u64(U64.sub(U64{0, 0}, u))
    case False{}:
      I64.from_u64(u)

def I64.div(+a: I64, +b: I64) -> I64:
  +na = I64.is_neg(a)
  +nb = I64.is_neg(b)
  q = U64.div(I64.abs_u64(a), I64.abs_u64(b))
  I64.apply_sign(q, Bool.xor(na, nb))

def I64.mod(+a: I64, +b: I64) -> I64:
  +na = I64.is_neg(a)
  r = U64.mod(I64.abs_u64(a), I64.abs_u64(b))
  I64.apply_sign(r, na)

def I64.min(+a: I64, +b: I64) -> I64:
  Bool.pick(I64, I64.is_lt(a, b), a, b)

def I64.max(+a: I64, +b: I64) -> I64:
  Bool.pick(I64, I64.is_gt(a, b), a, b)

def I64.clamp(+x: I64, +lo: I64, +hi: I64) -> I64:
  I64.min(I64.max(x, lo), hi)

def I64.show.if(+u: U64, neg: Bool) -> String:
  match neg:
    case True{}:
      "-" ++ U32.show(U64.to_u32(U64.sub(U64{0, 0}, u)))
    case False{}:
      U32.show(U64.to_u32(u))

def I64.show(+x: I64) -> String:
  I64.show.if(I64.to_u64(x), I64.is_neg(x))

# --- Byte / I16 clamping helpers ---
def U8.clamp_i64(+v: I64) -> U32:
  I64.to_u32(I64.clamp(v, I64{0, 0}, I64{0, 255}))

def I16.clamp_i64(+v: I64) -> I32:
  I64.to_i32(I64.clamp(v, I64.neg(I64{0, 32768}), I64{0, 32767}))

# --- Affine mutable buffer (wraps power-of-two Array<U32>) ---
type Buf is Type:
  Buf{len: U32, data: Array<U32>}

def Buf.depth_for.go(fuel: Nat, +cap: U32, +len: U32, +d: Nat) -> Nat:
  match fuel:
    case 0n:
      d
    case 1n+p:
      Bool.pick(Nat, U32.is_ge(cap, len), d, Buf.depth_for.go(p, U32.shln(cap, 1n), len, 1n+d))

def Buf.new(+len: U32, +init: U32) -> Buf:
  d = Buf.depth_for.go(24n, 1, len, 0n)
  Buf{len, Array.new(U32, d, init)}

def Buf.get.fin(len: U32, r: Array<U32> & U32) -> Buf & U32:
  match r:
    case (data2, v):
      (Buf{len, data2}, v)

def Buf.get(b: Buf, +i: U32) -> Buf & U32:
  match b:
    case Buf{len, data}:
      Buf.get.fin(len, Array.get(U32, data, i))

def Buf.set(b: Buf, i: U32, v: U32) -> Buf:
  match b:
    case Buf{len, data}:
      Buf{len, Array.set(U32, data, i, v)}

def Buf.len(b: Buf) -> Buf & U32:
  match b:
    case Buf{+len, data}:
      (Buf{len, data}, len)

# --- Read-only slice helpers (List<T> is Data, reusable without affine threading) ---
def List.len_u32.go(-T: Data, xs: List<&2, T>, acc: U32) -> U32:
  match xs:
    case Nil{}:
      acc
    case Con{_, t}:
      List.len_u32.go(T, t, (acc + 1 : U32))

def List.len_u32(-T: Data, xs: List<&2, T>) -> U32:
  List.len_u32.go(T, xs, 0)

def List.get_or(-T: Data, xs: List<&2, T>, idx: Nat, default: T) -> T:
  match xs idx:
    case Nil{} _:
      default
    case Con{h, _} 0n:
      h
    case Con{_, t} 1n+p:
      List.get_or(T, t, p, default)

def List.get_u32(xs: List<&2, U32>, idx: U32) -> U32:
  List.get_or(U32, xs, U32.to_nat(idx), 0)

def List.get_i32(xs: List<&2, I32>, idx: U32) -> I32:
  List.get_or(I32, xs, U32.to_nat(idx), I32{0})

def List.get_i64(xs: List<&2, I64>, idx: U32) -> I64:
  List.get_or(I64, xs, U32.to_nat(idx), I64{0, 0})

def List.get_u64(xs: List<&2, U64>, idx: U32) -> U64:
  List.get_or(U64, xs, U32.to_nat(idx), U64{0, 0})

# --- Data-kinded tuples for multi-value returns ---
type Tup2<-A: Data, -B: Data> is Data:
  Tup2{f0: A, f1: B}

type Tup3<-A: Data, -B: Data, -C: Data> is Data:
  Tup3{f0: A, f1: B, f2: C}

type Tup4<-A: Data, -B: Data, -C: Data, -D: Data> is Data:
  Tup4{f0: A, f1: B, f2: C, f3: D}

def Tup2.get_0(-A: Data, -B: Data, t: Tup2<A, B>) -> A:
  match t:
    case Tup2{a, _}:
      a

def Tup2.get_1(-A: Data, -B: Data, t: Tup2<A, B>) -> B:
  match t:
    case Tup2{_, b}:
      b

def Tup3.get_0(-A: Data, -B: Data, -C: Data, t: Tup3<A, B, C>) -> A:
  match t:
    case Tup3{a, _, _}:
      a

def Tup3.get_1(-A: Data, -B: Data, -C: Data, t: Tup3<A, B, C>) -> B:
  match t:
    case Tup3{_, b, _}:
      b

def Tup3.get_2(-A: Data, -B: Data, -C: Data, t: Tup3<A, B, C>) -> C:
  match t:
    case Tup3{_, _, c}:
      c

def Tup4.get_0(-A: Data, -B: Data, -C: Data, -D: Data, t: Tup4<A, B, C, D>) -> A:
  match t:
    case Tup4{a, _, _, _}:
      a

def Tup4.get_1(-A: Data, -B: Data, -C: Data, -D: Data, t: Tup4<A, B, C, D>) -> B:
  match t:
    case Tup4{_, b, _, _}:
      b

def Tup4.get_2(-A: Data, -B: Data, -C: Data, -D: Data, t: Tup4<A, B, C, D>) -> C:
  match t:
    case Tup4{_, _, c, _}:
      c

def Tup4.get_3(-A: Data, -B: Data, -C: Data, -D: Data, t: Tup4<A, B, C, D>) -> D:
  match t:
    case Tup4{_, _, _, d}:
      d

def List.split_at.go(-T: Data, n: Nat, xs: List<&2, T>, acc: List<&2, T>) -> Tup2<List<&2, T>, List<&2, T>>:
  match n xs:
    case 0n rest:
      Tup2{List.reverse(&2, T, acc), rest}
    case 1n+_ Nil{}:
      Tup2{List.reverse(&2, T, acc), Nil{}}
    case 1n+p Con{h, t}:
      List.split_at.go(T, p, t, Con{h, acc})

def List.split_at(-T: Data, xs: List<&2, T>, idx: U32) -> Tup2<List<&2, T>, List<&2, T>>:
  List.split_at.go(T, U32.to_nat(idx), xs, Nil{})

def List.repeat.go(-T: Data, n: Nat, +v: T, acc: List<&2, T>) -> List<&2, T>:
  match n:
    case 0n:
      acc
    case 1n+p:
      List.repeat.go(T, p, v, Con{v, acc})

def List.repeat(-T: Data, count: U32, +v: T) -> List<&2, T>:
  List.repeat.go(T, U32.to_nat(count), v, Nil{})

def List.set_at(-T: Data, xs: List<&2, T>, idx: Nat, v: T) -> List<&2, T>:
  match xs idx:
    case Nil{} _:
      Nil{}
    case Con{_, t} 0n:
      Con{v, t}
    case Con{h, t} 1n+p:
      Con{h, List.set_at(T, t, p, v)}
