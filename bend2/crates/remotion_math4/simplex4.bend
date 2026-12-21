import Base
import ../../rt/prim.bend as P
import ./m4math.bend as M_m4math
import ./random4.bend as M_random4

def HALF_Q24() -> P.I64:
  {P.I64{0, 8388608} : P.I64}

def F2_Q24() -> P.I64:
  {P.I64{0, 6140887} : P.I64}

def G2_Q24() -> P.I64:
  {P.I64{0, 3545443} : P.I64}

def F3_Q24() -> P.I64:
  {P.I64{0, 5592405} : P.I64}

def G3_Q24() -> P.I64:
  {P.I64{0, 2796203} : P.I64}

def F4_Q24() -> P.I64:
  {P.I64{0, 5184445} : P.I64}

def G4_Q24() -> P.I64:
  {P.I64{0, 2318554} : P.I64}

def C06_Q24() -> P.I64:
  {P.I64{0, 10066330} : P.I64}

def mix_mul(+state: U32) -> U32:
  +t = state
  +a = (U32.xor(t, U32.shrn(t, U32.to_nat({15 : U32}))) * U32.or(t, {1 : U32}) : U32)
  +b = U32.xor(a, (a + (U32.xor(a, U32.shrn(a, U32.to_nat({7 : U32}))) * U32.or(a, {61 : U32}) : U32) : U32))
  U32.xor(b, U32.shrn(b, U32.to_nat({14 : U32})))

def perm_table_from_seed.while_exit_7(+c: P.U64, +out: List<&2, U32>) -> Unit:
  Unit{}

def perm_table_from_seed.while_6(_fuel_6: Nat, _cond: Bool, +c: P.U64, +out: List<&2, U32>) -> Unit:
  match _fuel_6 _cond:
    case 0n _:
      perm_table_from_seed.while_exit_7(c, out)
    case 1n+_ False{}:
      perm_table_from_seed.while_exit_7(c, out)
    case 1n+_fuel_6 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add({P.U64{0, 256} : P.U64}, c))), P.List.get_u32(out, P.U64.to_u32(c)))
      +c = P.U64.add(c, {P.U64{0, 1} : P.U64})
      perm_table_from_seed.while_6(_fuel_6, P.U64.is_lt(c, {P.U64{0, 256} : P.U64}), c, out)

def perm_table_from_seed.while_exit_5(+k: P.U64, +state: U32, +out: List<&2, U32>) -> Unit:
  +c = {P.U64{0, 0} : P.U64}
  perm_table_from_seed.while_6(U32.to_nat(65536), P.U64.is_lt(c, {P.U64{0, 256} : P.U64}), c, out)

def perm_table_from_seed.while_4(_fuel_4: Nat, _cond: Bool, +k: P.U64, +state: U32, +out: List<&2, U32>) -> Unit:
  match _fuel_4 _cond:
    case 0n _:
      perm_table_from_seed.while_exit_5(k, state, out)
    case 1n+_ False{}:
      perm_table_from_seed.while_exit_5(k, state, out)
    case 1n+_fuel_4 True{}:
      +state = (state + M_random4.RAND_ADD() : U32)
      +r = mix_mul(state)
      +j = P.U64.mod(P.U64.from_u32(r), P.U64.add(k, {P.U64{0, 1} : P.U64}))
      +tmp = P.List.get_u32(out, P.U64.to_u32(k))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(k)), P.List.get_u32(out, P.U64.to_u32(j)))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(j)), tmp)
      +k = P.U64.sub(k, {P.U64{0, 1} : P.U64})
      perm_table_from_seed.while_4(_fuel_4, P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), k, state, out)

def perm_table_from_seed.while_exit_3(+i: P.U64, +out: List<&2, U32>, +seed: List<&2, U32>) -> Unit:
  +state = M_random4.hash_seed_bytes(seed)
  +k = {P.U64{0, 255} : P.U64}
  perm_table_from_seed.while_4(U32.to_nat(65536), P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), k, state, out)

def perm_table_from_seed.while_2(_fuel_2: Nat, _cond: Bool, +i: P.U64, +out: List<&2, U32>, +seed: List<&2, U32>) -> Unit:
  match _fuel_2 _cond:
    case 0n _:
      perm_table_from_seed.while_exit_3(i, out, seed)
    case 1n+_ False{}:
      perm_table_from_seed.while_exit_3(i, out, seed)
    case 1n+_fuel_2 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(i)), P.U64.to_u32(i))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      perm_table_from_seed.while_2(_fuel_2, P.U64.is_lt(i, {P.U64{0, 256} : P.U64}), i, out, seed)

def perm_table_from_seed.if_1(cond: Bool, +out: List<&2, U32>, +seed: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      perm_table_from_seed.while_2(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 256} : P.U64}), i, out, seed)

def perm_table_from_seed(+seed: List<&2, U32>, +out: List<&2, U32>) -> Unit:
  perm_table_from_seed.if_1(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out)), {P.U64{0, 512} : P.U64}), out, seed)

def perm_table_from_u32.while_exit_14(+c: P.U64, +out: List<&2, U32>) -> Unit:
  Unit{}

def perm_table_from_u32.while_13(_fuel_13: Nat, _cond: Bool, +c: P.U64, +out: List<&2, U32>) -> Unit:
  match _fuel_13 _cond:
    case 0n _:
      perm_table_from_u32.while_exit_14(c, out)
    case 1n+_ False{}:
      perm_table_from_u32.while_exit_14(c, out)
    case 1n+_fuel_13 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add({P.U64{0, 256} : P.U64}, c))), P.List.get_u32(out, P.U64.to_u32(c)))
      +c = P.U64.add(c, {P.U64{0, 1} : P.U64})
      perm_table_from_u32.while_13(_fuel_13, P.U64.is_lt(c, {P.U64{0, 256} : P.U64}), c, out)

def perm_table_from_u32.while_exit_12(+k: P.U64, +state: U32, +out: List<&2, U32>) -> Unit:
  +c = {P.U64{0, 0} : P.U64}
  perm_table_from_u32.while_13(U32.to_nat(65536), P.U64.is_lt(c, {P.U64{0, 256} : P.U64}), c, out)

def perm_table_from_u32.while_11(_fuel_11: Nat, _cond: Bool, +k: P.U64, +state: U32, +out: List<&2, U32>) -> Unit:
  match _fuel_11 _cond:
    case 0n _:
      perm_table_from_u32.while_exit_12(k, state, out)
    case 1n+_ False{}:
      perm_table_from_u32.while_exit_12(k, state, out)
    case 1n+_fuel_11 True{}:
      +state = (state + M_random4.RAND_ADD() : U32)
      +r = mix_mul(state)
      +j = P.U64.mod(P.U64.from_u32(r), P.U64.add(k, {P.U64{0, 1} : P.U64}))
      +tmp = P.List.get_u32(out, P.U64.to_u32(k))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(k)), P.List.get_u32(out, P.U64.to_u32(j)))
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(j)), tmp)
      +k = P.U64.sub(k, {P.U64{0, 1} : P.U64})
      perm_table_from_u32.while_11(_fuel_11, P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), k, state, out)

def perm_table_from_u32.while_exit_10(+i: P.U64, +out: List<&2, U32>, +seed: U32) -> Unit:
  +state = seed
  +k = {P.U64{0, 255} : P.U64}
  perm_table_from_u32.while_11(U32.to_nat(65536), P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), k, state, out)

def perm_table_from_u32.while_9(_fuel_9: Nat, _cond: Bool, +i: P.U64, +out: List<&2, U32>, +seed: U32) -> Unit:
  match _fuel_9 _cond:
    case 0n _:
      perm_table_from_u32.while_exit_10(i, out, seed)
    case 1n+_ False{}:
      perm_table_from_u32.while_exit_10(i, out, seed)
    case 1n+_fuel_9 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(i)), P.U64.to_u32(i))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      perm_table_from_u32.while_9(_fuel_9, P.U64.is_lt(i, {P.U64{0, 256} : P.U64}), i, out, seed)

def perm_table_from_u32.if_8(cond: Bool, +out: List<&2, U32>, +seed: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      perm_table_from_u32.while_9(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 256} : P.U64}), i, out, seed)

def perm_table_from_u32(+seed: U32, +out: List<&2, U32>) -> Unit:
  perm_table_from_u32.if_8(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, out)), {P.U64{0, 512} : P.U64}), out, seed)

def idx8.if_15(cond: Bool, +r: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(r, {P.I64{0, 256} : P.I64})
    case False{}:
      r

def idx8(+v: P.I64) -> P.U64:
  +r = P.I64.mod(v, {P.I64{0, 256} : P.I64})
  +p = idx8.if_15(P.I64.is_lt(r, {P.I64{0, 0} : P.I64}), r)
  P.I64.to_u64(p)

def shift_if.if_16(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      {P.I64{0, 0} : P.I64}

def shift_if(+rank: P.I64, +level: P.I64) -> P.I64:
  shift_if.if_16(P.I64.is_lt(rank, level))

def coord_corner(+c0: P.I64, +rank: P.I64, +level: P.I64, +g: P.I64) -> P.I64:
  P.I64.add(P.I64.sub(c0, P.I64.mul(shift_if(rank, level), M_m4math.ONE_Q24())), P.I64.mul(level, g))

def grad3.match_17(+scrut: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  match scrut:
    case _:
      P.Tup3{{P.I64{0, 1} : P.I64}, {P.I64{0, 1} : P.I64}, {P.I64{0, 0} : P.I64}}
    case _:
      P.Tup3{{P.I64{4294967295, 4294967295} : P.I64}, {P.I64{0, 1} : P.I64}, {P.I64{0, 0} : P.I64}}
    case _:
      P.Tup3{{P.I64{0, 1} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}, {P.I64{0, 0} : P.I64}}
    case _:
      P.Tup3{{P.I64{4294967295, 4294967295} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}, {P.I64{0, 0} : P.I64}}
    case _:
      P.Tup3{{P.I64{0, 1} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 1} : P.I64}}
    case _:
      P.Tup3{{P.I64{4294967295, 4294967295} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 1} : P.I64}}
    case _:
      P.Tup3{{P.I64{0, 1} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}}
    case _:
      P.Tup3{{P.I64{4294967295, 4294967295} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}}
    case _:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{0, 1} : P.I64}, {P.I64{0, 1} : P.I64}}
    case _:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}, {P.I64{0, 1} : P.I64}}
    case _:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{0, 1} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}}
    case _:
      P.Tup3{{P.I64{0, 0} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}}

def grad3(+h_in: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +h = P.I64.mod(P.I64.add(P.I64.mod(h_in, {P.I64{0, 12} : P.I64}), {P.I64{0, 12} : P.I64}), {P.I64{0, 12} : P.I64})
  grad3.match_17(h)

def bit_pow2.if_19(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 2} : P.I64}
    case False{}:
      {P.I64{0, 4} : P.I64}

def bit_pow2.if_18(cond: Bool, +bit: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      bit_pow2.if_19(P.I64.is_eq(bit, {P.I64{0, 1} : P.I64}))

def bit_pow2(+bit: P.I64) -> P.I64:
  bit_pow2.if_18(P.I64.is_le(bit, {P.I64{0, 0} : P.I64}), bit)

def grad4.while_exit_21(+idx: P.I64, +zero: P.I64, +g: List<&2, P.I64>, +rank: P.I64, +bits: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  P.Tup4{P.List.get_i64(g, {0 : U32}), P.List.get_i64(g, {1 : U32}), P.List.get_i64(g, {2 : U32}), P.List.get_i64(g, {3 : U32})}

def grad4.if_23(cond: Bool) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      {P.I64{4294967295, 4294967295} : P.I64}

@unsafe def grad4.if_22(cond: Bool, +g: List<&2, P.I64>, +idx: P.I64, +_fuel_20: Nat, +zero: P.I64, +rank: P.I64, +bits: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match cond:
    case True{}:
      +g = P.List.set_at(P.I64, g, U32.to_nat(P.U64.to_u32(P.I64.to_u64(idx))), {P.I64{0, 0} : P.I64})
      +idx = P.I64.add(idx, {P.I64{0, 1} : P.I64})
      grad4.while_20(_fuel_20, P.I64.is_lt(idx, {P.I64{0, 4} : P.I64}), idx, zero, g, rank, bits)
    case False{}:
      +bitpos = P.I64.sub({P.I64{0, 2} : P.I64}, rank)
      +bitv = P.I64.mod(P.I64.div(bits, bit_pow2(bitpos)), {P.I64{0, 2} : P.I64})
      +g = P.List.set_at(P.I64, g, U32.to_nat(P.U64.to_u32(P.I64.to_u64(idx))), grad4.if_23(P.I64.is_eq(bitv, {P.I64{0, 0} : P.I64})))
      +rank = P.I64.add(rank, {P.I64{0, 1} : P.I64})
      +idx = P.I64.add(idx, {P.I64{0, 1} : P.I64})
      grad4.while_20(_fuel_20, P.I64.is_lt(idx, {P.I64{0, 4} : P.I64}), idx, zero, g, rank, bits)

@unsafe def grad4.while_20(_fuel_20: Nat, _cond: Bool, +idx: P.I64, +zero: P.I64, +g: List<&2, P.I64>, +rank: P.I64, +bits: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  match _fuel_20 _cond:
    case 0n _:
      grad4.while_exit_21(idx, zero, g, rank, bits)
    case 1n+_ False{}:
      grad4.while_exit_21(idx, zero, g, rank, bits)
    case 1n+_fuel_20 True{}:
      grad4.if_22(P.I64.is_eq(idx, zero), g, idx, _fuel_20, zero, rank, bits)

def grad4(+h_in: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  +h = P.I64.mod(P.I64.add(P.I64.mod(h_in, {P.I64{0, 32} : P.I64}), {P.I64{0, 32} : P.I64}), {P.I64{0, 32} : P.I64})
  +zero = P.I64.div(h, {P.I64{0, 8} : P.I64})
  +bits = P.I64.mod(h, {P.I64{0, 8} : P.I64})
  +g = {Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}}} : List<&2, P.I64>}
  +rank = {P.I64{0, 0} : P.I64}
  +idx = {P.I64{0, 0} : P.I64}
  grad4.while_20(U32.to_nat(65536), P.I64.is_lt(idx, {P.I64{0, 4} : P.I64}), idx, zero, g, rank, bits)

def hash2_at(+i: P.I64, +j: P.I64, +di: P.I64, +dj: P.I64, +perm: List<&2, U32>) -> P.I64:
  +a = idx8(P.I64.add(i, di))
  +b = idx8(P.I64.add(j, dj))
  +h = P.List.get_u32(perm, P.U64.to_u32(P.U64.add(a, P.U64.from_u32(P.List.get_u32(perm, P.U64.to_u32(b))))))
  P.I64.from_u32((h % {12 : U32} : U32))

def hash3_at(+i: P.I64, +j: P.I64, +k: P.I64, +di: P.I64, +dj: P.I64, +dk: P.I64, +perm: List<&2, U32>) -> P.I64:
  +a = idx8(P.I64.add(i, di))
  +b = idx8(P.I64.add(j, dj))
  +c = idx8(P.I64.add(k, dk))
  +inner = P.U64.from_u32(P.List.get_u32(perm, P.U64.to_u32(P.U64.add(b, P.U64.from_u32(P.List.get_u32(perm, P.U64.to_u32(c)))))))
  +h = P.List.get_u32(perm, P.U64.to_u32(P.U64.add(a, inner)))
  P.I64.from_u32((h % {12 : U32} : U32))

def hash4_at(+i: P.I64, +j: P.I64, +k: P.I64, +l: P.I64, +d: List<&2, P.I64>, +perm: List<&2, U32>) -> P.I64:
  +a = idx8(P.I64.add(i, P.List.get_i64(d, {0 : U32})))
  +b = idx8(P.I64.add(j, P.List.get_i64(d, {1 : U32})))
  +c = idx8(P.I64.add(k, P.List.get_i64(d, {2 : U32})))
  +e = idx8(P.I64.add(l, P.List.get_i64(d, {3 : U32})))
  +t1 = P.U64.from_u32(P.List.get_u32(perm, P.U64.to_u32(P.U64.add(b, P.U64.from_u32(P.List.get_u32(perm, P.U64.to_u32(P.U64.add(c, P.U64.from_u32(P.List.get_u32(perm, P.U64.to_u32(e)))))))))))
  +h = P.List.get_u32(perm, P.U64.to_u32(P.U64.add(a, t1)))
  P.I64.from_u32((h % {32 : U32} : U32))

def corner2.if_24(cond: Bool, +t: P.I64, +gx: P.I64, +x: P.I64, +gy: P.I64, +y: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +t2 = M_m4math.mul_q24(t, t)
      M_m4math.mul_q24(M_m4math.mul_q24(t2, t2), P.I64.add(P.I64.mul(gx, x), P.I64.mul(gy, y)))

def corner2(+t: P.I64, +x: P.I64, +y: P.I64, +gx: P.I64, +gy: P.I64) -> P.I64:
  corner2.if_24(P.I64.is_le(t, {P.I64{0, 0} : P.I64}), t, gx, x, gy, y)

def corner3.if_25(cond: Bool, +t: P.I64, +gx: P.I64, +x: P.I64, +gy: P.I64, +y: P.I64, +gz: P.I64, +z: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +t2 = M_m4math.mul_q24(t, t)
      M_m4math.mul_q24(M_m4math.mul_q24(t2, t2), P.I64.add(P.I64.add(P.I64.mul(gx, x), P.I64.mul(gy, y)), P.I64.mul(gz, z)))

def corner3(+t: P.I64, +x: P.I64, +y: P.I64, +z: P.I64, +gx: P.I64, +gy: P.I64, +gz: P.I64) -> P.I64:
  corner3.if_25(P.I64.is_le(t, {P.I64{0, 0} : P.I64}), t, gx, x, gy, y, gz, z)

def corner4.if_26(cond: Bool, +t: P.I64, +gx: P.I64, +x: P.I64, +gy: P.I64, +y: P.I64, +gz: P.I64, +z: P.I64, +gw: P.I64, +w: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +t2 = M_m4math.mul_q24(t, t)
      M_m4math.mul_q24(M_m4math.mul_q24(t2, t2), P.I64.add(P.I64.add(P.I64.add(P.I64.mul(gx, x), P.I64.mul(gy, y)), P.I64.mul(gz, z)), P.I64.mul(gw, w)))

def corner4(+t: P.I64, +x: P.I64, +y: P.I64, +z: P.I64, +w: P.I64, +gx: P.I64, +gy: P.I64, +gz: P.I64, +gw: P.I64) -> P.I64:
  corner4.if_26(P.I64.is_le(t, {P.I64{0, 0} : P.I64}), t, gx, x, gy, y, gz, z, gw, w)

def rank_of2.if_27(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of2.if_28(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of2(+x: P.I64, +y: P.I64) -> P.Tup2<P.I64, P.I64>:
  +rx = rank_of2.if_27(P.I64.is_gt(y, x))
  +ry = rank_of2.if_28(P.I64.is_ge(x, y))
  P.Tup2{P.I64.from_u32(rx), P.I64.from_u32(ry)}

def rank_of3.if_29(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of3.if_30(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of3.if_31(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of3.if_32(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of3.if_33(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of3.if_34(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of3(+x: P.I64, +y: P.I64, +z: P.I64) -> P.Tup3<P.I64, P.I64, P.I64>:
  +rx = (rank_of3.if_29(P.I64.is_gt(y, x)) + rank_of3.if_30(P.I64.is_gt(z, x)) : U32)
  +ry = (rank_of3.if_31(P.I64.is_ge(x, y)) + rank_of3.if_32(P.I64.is_gt(z, y)) : U32)
  +rz = (rank_of3.if_33(P.I64.is_ge(x, z)) + rank_of3.if_34(P.I64.is_ge(y, z)) : U32)
  P.Tup3{P.I64.from_u32(rx), P.I64.from_u32(ry), P.I64.from_u32(rz)}

def rank_of4.if_35(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_36(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_37(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_38(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_39(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_40(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_41(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_42(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_43(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_44(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_45(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4.if_46(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def rank_of4(+x: P.I64, +y: P.I64, +z: P.I64, +w: P.I64) -> P.Tup4<P.I64, P.I64, P.I64, P.I64>:
  +rx = ((rank_of4.if_35(P.I64.is_gt(y, x)) + rank_of4.if_36(P.I64.is_gt(z, x)) : U32) + rank_of4.if_37(P.I64.is_gt(w, x)) : U32)
  +ry = ((rank_of4.if_38(P.I64.is_ge(x, y)) + rank_of4.if_39(P.I64.is_gt(z, y)) : U32) + rank_of4.if_40(P.I64.is_gt(w, y)) : U32)
  +rz = ((rank_of4.if_41(P.I64.is_ge(x, z)) + rank_of4.if_42(P.I64.is_ge(y, z)) : U32) + rank_of4.if_43(P.I64.is_gt(w, z)) : U32)
  +rw = ((rank_of4.if_44(P.I64.is_ge(x, w)) + rank_of4.if_45(P.I64.is_ge(y, w)) : U32) + rank_of4.if_46(P.I64.is_ge(z, w)) : U32)
  P.Tup4{P.I64.from_u32(rx), P.I64.from_u32(ry), P.I64.from_u32(rz), P.I64.from_u32(rw)}

def grad3_pair.unpack_47(tup: P.Tup3<P.I64, P.I64, P.I64>) -> P.Tup2<P.I64, P.I64>:
  match tup:
    case P.Tup3{+gx, +gy, +gz}:
      +_u = gz
      P.Tup2{gx, gy}

def grad3_pair(+h: P.I64) -> P.Tup2<P.I64, P.I64>:
  grad3_pair.unpack_47(grad3(h))

def simplex2_q24.unpack_52(tup: P.Tup2<P.I64, P.I64>, +x0: P.I64, +y0: P.I64, +gx0: P.I64, +gy0: P.I64, +rx: P.I64, +ry: P.I64, +gx1: P.I64, +gy1: P.I64) -> P.I64:
  match tup:
    case P.Tup2{+gx2, +gy2}:
      +h2 = G2_Q24()
      +n0 = corner2(P.I64.sub(P.I64.sub(HALF_Q24(), M_m4math.mul_q24(x0, x0)), M_m4math.mul_q24(y0, y0)), x0, y0, gx0, gy0)
      +n1 = corner2(P.I64.sub(P.I64.sub(HALF_Q24(), M_m4math.mul_q24(coord_corner(x0, rx, {P.I64{0, 1} : P.I64}, h2), coord_corner(x0, rx, {P.I64{0, 1} : P.I64}, h2))), M_m4math.mul_q24(coord_corner(y0, ry, {P.I64{0, 1} : P.I64}, h2), coord_corner(y0, ry, {P.I64{0, 1} : P.I64}, h2))), coord_corner(x0, rx, {P.I64{0, 1} : P.I64}, h2), coord_corner(y0, ry, {P.I64{0, 1} : P.I64}, h2), gx1, gy1)
      +x2 = coord_corner(x0, rx, {P.I64{0, 2} : P.I64}, h2)
      +y2 = coord_corner(y0, ry, {P.I64{0, 2} : P.I64}, h2)
      +n2 = corner2(P.I64.sub(P.I64.sub(HALF_Q24(), M_m4math.mul_q24(x2, x2)), M_m4math.mul_q24(y2, y2)), x2, y2, gx2, gy2)
      P.I64.mul({P.I64{0, 70} : P.I64}, P.I64.add(P.I64.add(n0, n1), n2))

def simplex2_q24.unpack_51(tup: P.Tup2<P.I64, P.I64>, +i: P.I64, +j: P.I64, +perm: List<&2, U32>, +x0: P.I64, +y0: P.I64, +gx0: P.I64, +gy0: P.I64, +rx: P.I64, +ry: P.I64) -> P.I64:
  match tup:
    case P.Tup2{+gx1, +gy1}:
      simplex2_q24.unpack_52(grad3_pair(hash2_at(i, j, {P.I64{0, 1} : P.I64}, {P.I64{0, 1} : P.I64}, perm)), x0, y0, gx0, gy0, rx, ry, gx1, gy1)

def simplex2_q24.unpack_50(tup: P.Tup2<P.I64, P.I64>, +i: P.I64, +j: P.I64, +rx: P.I64, +ry: P.I64, +perm: List<&2, U32>, +x0: P.I64, +y0: P.I64) -> P.I64:
  match tup:
    case P.Tup2{+gx0, +gy0}:
      simplex2_q24.unpack_51(grad3_pair(hash2_at(i, j, shift_if(rx, {P.I64{0, 1} : P.I64}), shift_if(ry, {P.I64{0, 1} : P.I64}), perm)), i, j, perm, x0, y0, gx0, gy0, rx, ry)

def simplex2_q24.unpack_49(tup: P.Tup2<P.I64, P.I64>, +i: P.I64, +j: P.I64, +perm: List<&2, U32>, +x0: P.I64, +y0: P.I64) -> P.I64:
  match tup:
    case P.Tup2{+rx, +ry}:
      simplex2_q24.unpack_50(grad3_pair(hash2_at(i, j, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, perm)), i, j, rx, ry, perm, x0, y0)

def simplex2_q24.if_48(cond: Bool, +x: P.I64, +y: P.I64, +perm: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +s = M_m4math.mul_q24(P.I64.add(x, y), F2_Q24())
      +i = M_m4math.floor_q24(P.I64.add(x, s))
      +j = M_m4math.floor_q24(P.I64.add(y, s))
      +tt = P.I64.mul(P.I64.add(i, j), G2_Q24())
      +x0 = P.I64.sub(x, P.I64.sub(P.I64.mul(i, M_m4math.ONE_Q24()), tt))
      +y0 = P.I64.sub(y, P.I64.sub(P.I64.mul(j, M_m4math.ONE_Q24()), tt))
      simplex2_q24.unpack_49(rank_of2(x0, y0), i, j, perm, x0, y0)

def simplex2_q24(+x: P.I64, +y: P.I64, +perm: List<&2, U32>) -> P.I64:
  simplex2_q24.if_48(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, perm)), {P.U64{0, 512} : P.U64}), x, y, perm)

def simplex3_single.while_exit_55(+level: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +x0: P.I64, +y0: P.I64, +z0: P.I64, +i: P.I64, +j: P.I64, +k: P.I64, +perm: List<&2, U32>, +total: P.I64) -> P.I64:
  total

@unsafe def simplex3_single.unpack_56(tup: P.Tup3<P.I64, P.I64, P.I64>, +total: P.I64, +t: P.I64, +xc: P.I64, +yc: P.I64, +zc: P.I64, +level: P.I64, +_fuel_54: Nat, +rx: P.I64, +ry: P.I64, +rz: P.I64, +x0: P.I64, +y0: P.I64, +z0: P.I64, +i: P.I64, +j: P.I64, +k: P.I64, +perm: List<&2, U32>) -> P.I64:
  match tup:
    case P.Tup3{+gx, +gy, +gz}:
      +total = P.I64.add(total, corner3(t, xc, yc, zc, gx, gy, gz))
      +level = P.I64.add(level, {P.I64{0, 1} : P.I64})
      simplex3_single.while_54(_fuel_54, P.I64.is_lt(level, {P.I64{0, 4} : P.I64}), level, rx, ry, rz, x0, y0, z0, i, j, k, perm, total)

@unsafe def simplex3_single.while_54(_fuel_54: Nat, _cond: Bool, +level: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +x0: P.I64, +y0: P.I64, +z0: P.I64, +i: P.I64, +j: P.I64, +k: P.I64, +perm: List<&2, U32>, +total: P.I64) -> P.I64:
  match _fuel_54 _cond:
    case 0n _:
      simplex3_single.while_exit_55(level, rx, ry, rz, x0, y0, z0, i, j, k, perm, total)
    case 1n+_ False{}:
      simplex3_single.while_exit_55(level, rx, ry, rz, x0, y0, z0, i, j, k, perm, total)
    case 1n+_fuel_54 True{}:
      +di = shift_if(rx, level)
      +dj = shift_if(ry, level)
      +dk = shift_if(rz, level)
      +xc = coord_corner(x0, rx, level, G3_Q24())
      +yc = coord_corner(y0, ry, level, G3_Q24())
      +zc = coord_corner(z0, rz, level, G3_Q24())
      +t = P.I64.sub(P.I64.sub(P.I64.sub(C06_Q24(), M_m4math.mul_q24(xc, xc)), M_m4math.mul_q24(yc, yc)), M_m4math.mul_q24(zc, zc))
      simplex3_single.unpack_56(grad3(hash3_at(i, j, k, di, dj, dk, perm)), total, t, xc, yc, zc, level, _fuel_54, rx, ry, rz, x0, y0, z0, i, j, k, perm)

def simplex3_single.unpack_53(tup: P.Tup3<P.I64, P.I64, P.I64>, +x0: P.I64, +y0: P.I64, +z0: P.I64, +i: P.I64, +j: P.I64, +k: P.I64, +perm: List<&2, U32>) -> P.I64:
  match tup:
    case P.Tup3{+rx, +ry, +rz}:
      +total = {P.I64{0, 0} : P.I64}
      +level = {P.I64{0, 0} : P.I64}
      simplex3_single.while_54(U32.to_nat(65536), P.I64.is_lt(level, {P.I64{0, 4} : P.I64}), level, rx, ry, rz, x0, y0, z0, i, j, k, perm, total)

def simplex3_single(+i: P.I64, +j: P.I64, +k: P.I64, +x0: P.I64, +y0: P.I64, +z0: P.I64, +perm: List<&2, U32>) -> P.I64:
  simplex3_single.unpack_53(rank_of3(x0, y0, z0), x0, y0, z0, i, j, k, perm)

def simplex3_q24.if_57(cond: Bool, +x: P.I64, +y: P.I64, +z: P.I64, +perm: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +s = M_m4math.mul_q24(P.I64.add(P.I64.add(x, y), z), F3_Q24())
      +i = M_m4math.floor_q24(P.I64.add(x, s))
      +j = M_m4math.floor_q24(P.I64.add(y, s))
      +k = M_m4math.floor_q24(P.I64.add(z, s))
      +tt = P.I64.mul(P.I64.add(P.I64.add(i, j), k), G3_Q24())
      +x0 = P.I64.sub(x, P.I64.sub(P.I64.mul(i, M_m4math.ONE_Q24()), tt))
      +y0 = P.I64.sub(y, P.I64.sub(P.I64.mul(j, M_m4math.ONE_Q24()), tt))
      +z0 = P.I64.sub(z, P.I64.sub(P.I64.mul(k, M_m4math.ONE_Q24()), tt))
      +sum = simplex3_single(i, j, k, x0, y0, z0, perm)
      P.I64.mul({P.I64{0, 32} : P.I64}, sum)

def simplex3_q24(+x: P.I64, +y: P.I64, +z: P.I64, +perm: List<&2, U32>) -> P.I64:
  simplex3_q24.if_57(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, perm)), {P.U64{0, 512} : P.U64}), x, y, z, perm)

def simplex4_single.while_exit_60(+level: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +rw: P.I64, +x0: P.I64, +y0: P.I64, +z0: P.I64, +w0: P.I64, +i: P.I64, +j: P.I64, +k: P.I64, +l: P.I64, +perm: List<&2, U32>, +total: P.I64) -> P.I64:
  total

@unsafe def simplex4_single.unpack_61(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +total: P.I64, +t: P.I64, +xc: P.I64, +yc: P.I64, +zc: P.I64, +wc: P.I64, +level: P.I64, +_fuel_59: Nat, +rx: P.I64, +ry: P.I64, +rz: P.I64, +rw: P.I64, +x0: P.I64, +y0: P.I64, +z0: P.I64, +w0: P.I64, +i: P.I64, +j: P.I64, +k: P.I64, +l: P.I64, +perm: List<&2, U32>) -> P.I64:
  match tup:
    case P.Tup4{+gx, +gy, +gz, +gw}:
      +total = P.I64.add(total, corner4(t, xc, yc, zc, wc, gx, gy, gz, gw))
      +level = P.I64.add(level, {P.I64{0, 1} : P.I64})
      simplex4_single.while_59(_fuel_59, P.I64.is_lt(level, {P.I64{0, 5} : P.I64}), level, rx, ry, rz, rw, x0, y0, z0, w0, i, j, k, l, perm, total)

@unsafe def simplex4_single.while_59(_fuel_59: Nat, _cond: Bool, +level: P.I64, +rx: P.I64, +ry: P.I64, +rz: P.I64, +rw: P.I64, +x0: P.I64, +y0: P.I64, +z0: P.I64, +w0: P.I64, +i: P.I64, +j: P.I64, +k: P.I64, +l: P.I64, +perm: List<&2, U32>, +total: P.I64) -> P.I64:
  match _fuel_59 _cond:
    case 0n _:
      simplex4_single.while_exit_60(level, rx, ry, rz, rw, x0, y0, z0, w0, i, j, k, l, perm, total)
    case 1n+_ False{}:
      simplex4_single.while_exit_60(level, rx, ry, rz, rw, x0, y0, z0, w0, i, j, k, l, perm, total)
    case 1n+_fuel_59 True{}:
      +di = shift_if(rx, level)
      +dj = shift_if(ry, level)
      +dk = shift_if(rz, level)
      +dl = shift_if(rw, level)
      +xc = coord_corner(x0, rx, level, G4_Q24())
      +yc = coord_corner(y0, ry, level, G4_Q24())
      +zc = coord_corner(z0, rz, level, G4_Q24())
      +wc = coord_corner(w0, rw, level, G4_Q24())
      +t = P.I64.sub(P.I64.sub(P.I64.sub(P.I64.sub(C06_Q24(), M_m4math.mul_q24(xc, xc)), M_m4math.mul_q24(yc, yc)), M_m4math.mul_q24(zc, zc)), M_m4math.mul_q24(wc, wc))
      +d = {Con{di, Con{dj, Con{dk, Con{dl, {Nil{} : List<&2, P.I64>}}}}} : List<&2, P.I64>}
      simplex4_single.unpack_61(grad4(hash4_at(i, j, k, l, d, perm)), total, t, xc, yc, zc, wc, level, _fuel_59, rx, ry, rz, rw, x0, y0, z0, w0, i, j, k, l, perm)

def simplex4_single.unpack_58(tup: P.Tup4<P.I64, P.I64, P.I64, P.I64>, +x0: P.I64, +y0: P.I64, +z0: P.I64, +w0: P.I64, +i: P.I64, +j: P.I64, +k: P.I64, +l: P.I64, +perm: List<&2, U32>) -> P.I64:
  match tup:
    case P.Tup4{+rx, +ry, +rz, +rw}:
      +total = {P.I64{0, 0} : P.I64}
      +level = {P.I64{0, 0} : P.I64}
      simplex4_single.while_59(U32.to_nat(65536), P.I64.is_lt(level, {P.I64{0, 5} : P.I64}), level, rx, ry, rz, rw, x0, y0, z0, w0, i, j, k, l, perm, total)

def simplex4_single(+i: P.I64, +j: P.I64, +k: P.I64, +l: P.I64, +x0: P.I64, +y0: P.I64, +z0: P.I64, +w0: P.I64, +perm: List<&2, U32>) -> P.I64:
  simplex4_single.unpack_58(rank_of4(x0, y0, z0, w0), x0, y0, z0, w0, i, j, k, l, perm)

def simplex4_q24.if_62(cond: Bool, +x: P.I64, +y: P.I64, +z: P.I64, +w: P.I64, +perm: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +s = M_m4math.mul_q24(P.I64.add(P.I64.add(P.I64.add(x, y), z), w), F4_Q24())
      +i = M_m4math.floor_q24(P.I64.add(x, s))
      +j = M_m4math.floor_q24(P.I64.add(y, s))
      +k = M_m4math.floor_q24(P.I64.add(z, s))
      +l = M_m4math.floor_q24(P.I64.add(w, s))
      +tt = P.I64.mul(P.I64.add(P.I64.add(P.I64.add(i, j), k), l), G4_Q24())
      +x0 = P.I64.sub(x, P.I64.sub(P.I64.mul(i, M_m4math.ONE_Q24()), tt))
      +y0 = P.I64.sub(y, P.I64.sub(P.I64.mul(j, M_m4math.ONE_Q24()), tt))
      +z0 = P.I64.sub(z, P.I64.sub(P.I64.mul(k, M_m4math.ONE_Q24()), tt))
      +w0 = P.I64.sub(w, P.I64.sub(P.I64.mul(l, M_m4math.ONE_Q24()), tt))
      +sum = simplex4_single(i, j, k, l, x0, y0, z0, w0, perm)
      P.I64.mul({P.I64{0, 27} : P.I64}, sum)

def simplex4_q24(+x: P.I64, +y: P.I64, +z: P.I64, +w: P.I64, +perm: List<&2, U32>) -> P.I64:
  simplex4_q24.if_62(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, perm)), {P.U64{0, 512} : P.U64}), x, y, z, w, perm)

def wrap_q16(+v: P.I64) -> P.I64:
  M_m4math.clamp_i64(M_m4math.q24_to_q16(v), P.I64.neg(M_m4math.SCALE_Q16()), M_m4math.SCALE_Q16())

def simplex2_q16.if_63(cond: Bool, +x_q16: P.I64, +y_q16: P.I64, +perm: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      wrap_q16(simplex2_q24(P.I64.mul(x_q16, {P.I64{0, 256} : P.I64}), P.I64.mul(y_q16, {P.I64{0, 256} : P.I64}), perm))

def simplex2_q16(+x_q16: P.I64, +y_q16: P.I64, +perm: List<&2, U32>) -> P.I64:
  simplex2_q16.if_63(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, perm)), {P.U64{0, 512} : P.U64}), x_q16, y_q16, perm)

def simplex3_q16.if_64(cond: Bool, +x_q16: P.I64, +y_q16: P.I64, +z_q16: P.I64, +perm: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      wrap_q16(simplex3_q24(P.I64.mul(x_q16, {P.I64{0, 256} : P.I64}), P.I64.mul(y_q16, {P.I64{0, 256} : P.I64}), P.I64.mul(z_q16, {P.I64{0, 256} : P.I64}), perm))

def simplex3_q16(+x_q16: P.I64, +y_q16: P.I64, +z_q16: P.I64, +perm: List<&2, U32>) -> P.I64:
  simplex3_q16.if_64(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, perm)), {P.U64{0, 512} : P.U64}), x_q16, y_q16, z_q16, perm)

def simplex4_q16.if_65(cond: Bool, +x_q16: P.I64, +y_q16: P.I64, +z_q16: P.I64, +w_q16: P.I64, +perm: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      wrap_q16(simplex4_q24(P.I64.mul(x_q16, {P.I64{0, 256} : P.I64}), P.I64.mul(y_q16, {P.I64{0, 256} : P.I64}), P.I64.mul(z_q16, {P.I64{0, 256} : P.I64}), P.I64.mul(w_q16, {P.I64{0, 256} : P.I64}), perm))

def simplex4_q16(+x_q16: P.I64, +y_q16: P.I64, +z_q16: P.I64, +w_q16: P.I64, +perm: List<&2, U32>) -> P.I64:
  simplex4_q16.if_65(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, perm)), {P.U64{0, 512} : P.U64}), x_q16, y_q16, z_q16, w_q16, perm)
