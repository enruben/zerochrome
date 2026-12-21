import Base
import ../../rt/prim.bend as P

type SlabHeader is Data:
  SlabHeader{next_addr: P.U64, mapped_bytes: P.U64, used: P.U64}

def SlabHeader.get_next_addr(s: SlabHeader) -> P.U64:
  match s:
    case SlabHeader{next_addr, _, _}:
      next_addr

def SlabHeader.get_mapped_bytes(s: SlabHeader) -> P.U64:
  match s:
    case SlabHeader{_, mapped_bytes, _}:
      mapped_bytes

def SlabHeader.get_used(s: SlabHeader) -> P.U64:
  match s:
    case SlabHeader{_, _, used}:
      used

type AllocBuf is Data:
  AllocBuf{ptr_addr: P.U64, len: P.U64}

def AllocBuf.get_ptr_addr(s: AllocBuf) -> P.U64:
  match s:
    case AllocBuf{ptr_addr, _}:
      ptr_addr

def AllocBuf.get_len(s: AllocBuf) -> P.U64:
  match s:
    case AllocBuf{_, len}:
      len

type PageArena is Data:
  PageArena{head_addr: P.U64, slab_bytes: P.U64, failed: Bool}

def PageArena.get_head_addr(s: PageArena) -> P.U64:
  match s:
    case PageArena{head_addr, _, _}:
      head_addr

def PageArena.get_slab_bytes(s: PageArena) -> P.U64:
  match s:
    case PageArena{_, slab_bytes, _}:
      slab_bytes

def PageArena.get_failed(s: PageArena) -> Bool:
  match s:
    case PageArena{_, _, failed}:
      failed

def SLAB_HEADER() -> P.U64:
  {P.U64{0, 64} : P.U64}

def DEFAULT_SLAB_BYTES() -> P.U64:
  {P.U64{0, 16777216} : P.U64}

def MAX_SINGLE_ALLOC() -> P.U64:
  {P.U64{256, 0} : P.U64}

def round_up.if_3(cond: Bool, +v: P.U64, +align: P.U64, +rem: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{4294967295, 4294967295} : P.U64}
    case False{}:
      P.U64.add(v, P.U64.sub(align, rem))

def round_up.if_2(cond: Bool, +v: P.U64, +align: P.U64, +rem: P.U64) -> P.U64:
  match cond:
    case True{}:
      v
    case False{}:
      round_up.if_3(P.U64.is_gt(v, P.U64.sub({P.U64{4294967295, 4294967295} : P.U64}, P.U64.sub(align, rem))), v, align, rem)

def round_up.if_1(cond: Bool, +v: P.U64, +align: P.U64) -> P.U64:
  match cond:
    case True{}:
      v
    case False{}:
      +rem = P.U64.mod(v, align)
      round_up.if_2(P.U64.is_eq(rem, {P.U64{0, 0} : P.U64}), v, align, rem)

def round_up(+v: P.U64, +align: P.U64) -> P.U64:
  round_up.if_1(P.U64.is_eq(align, {P.U64{0, 0} : P.U64}), v, align)

def norm_align.while_exit_5(+a: P.U64, +align: P.U64) -> P.U64:
  a

def norm_align.while_4(_fuel_4: Nat, _cond: Bool, +a: P.U64, +align: P.U64) -> P.U64:
  match _fuel_4 _cond:
    case 0n _:
      norm_align.while_exit_5(a, align)
    case 1n+_ False{}:
      norm_align.while_exit_5(a, align)
    case 1n+_fuel_4 True{}:
      +a = P.U64.mul(a, {P.U64{0, 2} : P.U64})
      norm_align.while_4(_fuel_4, (P.U64.is_lt(a, align) && P.U64.is_lt(a, {P.U64{0, 4096} : P.U64})), a, align)

def norm_align(+align: P.U64) -> P.U64:
  +a = {P.U64{0, 1} : P.U64}
  norm_align.while_4(U32.to_nat(65536), (P.U64.is_lt(a, align) && P.U64.is_lt(a, {P.U64{0, 4096} : P.U64})), a, align)

def load_header(+s: U32) -> SlabHeader:
  {SlabHeader{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : SlabHeader}

def store_header(+s: U32, +h: SlabHeader) -> Unit:
  {Unit{} : Unit}

def slab_ptr(+addr: P.U64) -> U32:
  P.U64.to_u32(addr)

def slab_total.if_6(cond: Bool, +want: P.U64, +slab_bytes: P.U64) -> P.U64:
  match cond:
    case True{}:
      want
    case False{}:
      slab_bytes

def slab_total(+min_payload: P.U64, +slab_bytes: P.U64) -> P.U64:
  +min_total = P.U64.add(min_payload, SLAB_HEADER())
  +want = round_up(min_total, {P.U64{0, 4096} : P.U64})
  slab_total.if_6(P.U64.is_gt(want, slab_bytes), want, slab_bytes)

def PageArena.new() -> PageArena:
  {PageArena{{P.U64{0, 0} : P.U64}, DEFAULT_SLAB_BYTES(), {False{} : Bool}} : PageArena}

def PageArena.with_slab_bytes.if_7(cond: Bool, +sb: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 65536} : P.U64}
    case False{}:
      sb

def PageArena.with_slab_bytes(+slab_bytes: P.U64) -> PageArena:
  +sb = round_up(slab_bytes, {P.U64{0, 4096} : P.U64})
  +effective = PageArena.with_slab_bytes.if_7(P.U64.is_lt(sb, {P.U64{0, 65536} : P.U64}), sb)
  {PageArena{{P.U64{0, 0} : P.U64}, effective, {False{} : Bool}} : PageArena}

def PageArena.ok(+self: PageArena) -> Bool:
  Bool.not(PageArena.get_failed(self))

def PageArena.push_slab.if_9(cond: Bool, +self: PageArena, +total: P.U64, +s: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +h = {SlabHeader{PageArena.get_head_addr(self), total, {P.U64{0, 0} : P.U64}} : SlabHeader}
      _ = store_header(s, h)
      {True{} : Bool}

def PageArena.push_slab.if_8(cond: Bool, +self: PageArena, +need_bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +total = slab_total(need_bytes, PageArena.get_slab_bytes(self))
      +s = {0 : U32}
      PageArena.push_slab.if_9({False{} : Bool}, self, total, s)

def PageArena.push_slab(+self: PageArena, +need_bytes: P.U64) -> Bool:
  PageArena.push_slab.if_8(P.U64.is_gt(need_bytes, P.U64.sub(P.U64.sub(MAX_SINGLE_ALLOC(), SLAB_HEADER()), {P.U64{0, 8192} : P.U64})), self, need_bytes)

def PageArena.try_alloc_in.while_exit_11(+cur: P.U64, +a: P.U64, +size: P.U64) -> P.Tup2<U32, Bool>:
  P.Tup2{{0 : U32}, {False{} : Bool}}

@unsafe def PageArena.try_alloc_in.if_13(cond: Bool, +h: SlabHeader, +aligned: P.U64, +size: P.U64, +s: U32, +cur: P.U64, +_fuel_10: Nat, +a: P.U64) -> P.Tup2<U32, Bool>:
  match cond:
    case True{}:
      _ = store_header(s, h)
      +off = P.U64.add(SLAB_HEADER(), aligned)
      P.Tup2{slab_ptr(P.U64.add(cur, off)), {True{} : Bool}}
    case False{}:
      +cur = SlabHeader.get_next_addr(h)
      PageArena.try_alloc_in.while_10(_fuel_10, P.U64.is_ne(cur, {P.U64{0, 0} : P.U64}), cur, a, size)

def PageArena.try_alloc_in.if_12(cond: Bool, +h: SlabHeader, +a: P.U64, +size: P.U64, +s: U32, +cur: P.U64, +_fuel_10: Nat) -> P.Tup2<U32, Bool>:
  match cond:
    case True{}:
      P.Tup2{{0 : U32}, {False{} : Bool}}
    case False{}:
      +payload_cap = P.U64.sub(SlabHeader.get_mapped_bytes(h), SLAB_HEADER())
      +aligned = round_up(SlabHeader.get_used(h), a)
      PageArena.try_alloc_in.if_13((P.U64.is_le(aligned, payload_cap) && P.U64.is_le(size, P.U64.sub(payload_cap, aligned))), h, aligned, size, s, cur, _fuel_10, a)

@unsafe def PageArena.try_alloc_in.while_10(_fuel_10: Nat, _cond: Bool, +cur: P.U64, +a: P.U64, +size: P.U64) -> P.Tup2<U32, Bool>:
  match _fuel_10 _cond:
    case 0n _:
      PageArena.try_alloc_in.while_exit_11(cur, a, size)
    case 1n+_ False{}:
      PageArena.try_alloc_in.while_exit_11(cur, a, size)
    case 1n+_fuel_10 True{}:
      +s = slab_ptr(cur)
      +h = load_header(s)
      PageArena.try_alloc_in.if_12(P.U64.is_lt(SlabHeader.get_mapped_bytes(h), SLAB_HEADER()), h, a, size, s, cur, _fuel_10)

def PageArena.try_alloc_in(+head_addr: P.U64, +size: P.U64, +align: P.U64) -> P.Tup2<U32, Bool>:
  +a = norm_align(align)
  +cur = head_addr
  PageArena.try_alloc_in.while_10(U32.to_nat(65536), P.U64.is_ne(cur, {P.U64{0, 0} : P.U64}), cur, a, size)

def PageArena.alloc.if_14(cond: Bool, +size: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 1} : P.U64}
    case False{}:
      size

def PageArena.alloc.if_20(cond: Bool, +self: PageArena, +p2: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      p2

def PageArena.alloc.unpack_19(tup: P.Tup2<U32, Bool>, +self: PageArena) -> U32:
  match tup:
    case P.Tup2{+p2, +ok2}:
      PageArena.alloc.if_20(Bool.not(ok2), self, p2)

def PageArena.alloc.if_18(cond: Bool, +self: PageArena, +sz: P.U64, +align: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      PageArena.alloc.unpack_19(PageArena.try_alloc_in(PageArena.get_head_addr(self), sz, align), self)

def PageArena.alloc.if_17(cond: Bool, +p: U32, +self: PageArena, +sz: P.U64, +align: P.U64) -> U32:
  match cond:
    case True{}:
      p
    case False{}:
      PageArena.alloc.if_18(Bool.not(PageArena.push_slab(self, P.U64.add(sz, {P.U64{0, 4096} : P.U64}))), self, sz, align)

def PageArena.alloc.unpack_16(tup: P.Tup2<U32, Bool>, +self: PageArena, +sz: P.U64, +align: P.U64) -> U32:
  match tup:
    case P.Tup2{+p, +ok}:
      PageArena.alloc.if_17(ok, p, self, sz, align)

def PageArena.alloc.if_15(cond: Bool, +self: PageArena, +sz: P.U64, +align: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      PageArena.alloc.unpack_16(PageArena.try_alloc_in(PageArena.get_head_addr(self), sz, align), self, sz, align)

def PageArena.alloc(+self: PageArena, +size: P.U64, +align: P.U64) -> U32:
  +sz = PageArena.alloc.if_14(P.U64.is_eq(size, {P.U64{0, 0} : P.U64}), size)
  PageArena.alloc.if_15((PageArena.get_failed(self) || P.U64.is_gt(sz, MAX_SINGLE_ALLOC())), self, sz, align)

def PageArena.alloc_bytes.if_21(cond: Bool, +p: U32, +len: P.U64) -> AllocBuf:
  match cond:
    case True{}:
      {AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : AllocBuf}
    case False{}:
      {AllocBuf{P.U64.from_u32({0 : U32}), len} : AllocBuf}

def PageArena.alloc_bytes(+self: PageArena, +len: P.U64) -> AllocBuf:
  +p = PageArena.alloc(self, len, {P.U64{0, 16} : P.U64})
  PageArena.alloc_bytes.if_21({False{} : Bool}, p, len)

def PageArena.alloc_typed.if_22(cond: Bool, +self: PageArena, +count: P.U64, +esz: U32, +al: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      PageArena.alloc(self, P.U64.mul(count, P.U64.from_u32(esz)), P.U64.from_u32(al))

def PageArena.alloc_typed(+self: PageArena, +count: P.U64) -> U32:
  +esz = {0 : U32}
  +al = {0 : U32}
  PageArena.alloc_typed.if_22((U32.is_eq(esz, {0 : U32}) || P.U64.is_gt(count, P.U64.div(MAX_SINGLE_ALLOC(), P.U64.from_u32(esz)))), self, count, esz, al)

def PageArena.free.while_exit_24(+cur: P.U64, +self: PageArena) -> Unit:
  Unit{}

def PageArena.free.while_23(_fuel_23: Nat, _cond: Bool, +cur: P.U64, +self: PageArena) -> Unit:
  match _fuel_23 _cond:
    case 0n _:
      PageArena.free.while_exit_24(cur, self)
    case 1n+_ False{}:
      PageArena.free.while_exit_24(cur, self)
    case 1n+_fuel_23 True{}:
      +s = slab_ptr(cur)
      +h = load_header(s)
      _ = {Unit{} : Unit}
      +cur = SlabHeader.get_next_addr(h)
      PageArena.free.while_23(_fuel_23, P.U64.is_ne(cur, {P.U64{0, 0} : P.U64}), cur, self)

def PageArena.free(+self: PageArena) -> Unit:
  +cur = PageArena.get_head_addr(self)
  PageArena.free.while_23(U32.to_nat(65536), P.U64.is_ne(cur, {P.U64{0, 0} : P.U64}), cur, self)

def view_mut(+p: U32, +n: P.U64) -> List<&2, U32>:
  {Nil{} : List<&2, U32>}

def view(+p: U32, +n: P.U64) -> List<&2, U32>:
  {Nil{} : List<&2, U32>}

def byte_slice(+b: AllocBuf) -> List<&2, U32>:
  {Nil{} : List<&2, U32>}

def byte_view(+b: AllocBuf) -> List<&2, U32>:
  {Nil{} : List<&2, U32>}
