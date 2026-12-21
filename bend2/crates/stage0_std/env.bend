import Base
import ../../rt/prim.bend as P

def word_at_abs(+anchor: U32, +abs_addr: P.U64) -> P.U64:
  +p = {0 : U32}
  {P.U64{0, 0} : P.U64}

def bounds_base() -> P.Tup2<U32, Bool>:
  +nn = {0 : U32}
  +bp = {0 : U32}
  P.Tup2{bp, U32.is_ne({0 : U32}, {0 : U32})}

def argc.if_4(cond: Bool, +slots: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.sub(slots, {P.U64{0, 1} : P.U64})

def argc.if_3(cond: Bool, +envp_addr: P.U64, +argv_addr: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +slots = P.U64.div(P.U64.sub(envp_addr, argv_addr), {P.U64{0, 8} : P.U64})
      argc.if_4(P.U64.is_eq(slots, {P.U64{0, 0} : P.U64}), slots)

def argc.if_2(cond: Bool, +bp: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +base = {0 : U32}
      +argv_addr = word_at_abs(bp, P.U64.from_u32((base + {24 : U32} : U32)))
      +envp_addr = word_at_abs(bp, P.U64.from_u32((base + {32 : U32} : U32)))
      argc.if_3((P.U64.is_le(envp_addr, argv_addr) || P.U64.is_eq(argv_addr, {P.U64{0, 0} : P.U64})), envp_addr, argv_addr)

def argc.unpack_1(tup: P.Tup2<U32, Bool>) -> P.U64:
  match tup:
    case P.Tup2{+bp, +ok}:
      argc.if_2(Bool.not(ok), bp)

def argc() -> P.U64:
  argc.unpack_1(bounds_base())

def argv_copy.while_exit_10(+j: P.U64, +out: List<&2, U32>, +bp: U32, +str_addr: P.U64) -> P.U64:
  P.U64.from_u32(P.List.len_u32(U32, out))

@unsafe def argv_copy.if_11(cond: Bool, +j: P.U64, +out: List<&2, U32>, +b: U32, +_fuel_9: Nat, +bp: U32, +str_addr: P.U64) -> P.U64:
  match cond:
    case True{}:
      j
    case False{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(j)), b)
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      argv_copy.while_9(_fuel_9, P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(U32, out))), j, out, bp, str_addr)

@unsafe def argv_copy.while_9(_fuel_9: Nat, _cond: Bool, +j: P.U64, +out: List<&2, U32>, +bp: U32, +str_addr: P.U64) -> P.U64:
  match _fuel_9 _cond:
    case 0n _:
      argv_copy.while_exit_10(j, out, bp, str_addr)
    case 1n+_ False{}:
      argv_copy.while_exit_10(j, out, bp, str_addr)
    case 1n+_fuel_9 True{}:
      +b = {0 : U32}
      argv_copy.if_11(U32.is_eq(b, {0 : U32}), j, out, b, _fuel_9, bp, str_addr)

def argv_copy.if_8(cond: Bool, +out: List<&2, U32>, +bp: U32, +str_addr: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +j = {P.U64{0, 0} : P.U64}
      argv_copy.while_9(U32.to_nat(65536), P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(U32, out))), j, out, bp, str_addr)

def argv_copy.if_7(cond: Bool, +bp: U32, +i: P.U64, +out: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +argv_addr = word_at_abs(bp, P.U64.from_u32(({0 : U32} + {24 : U32} : U32)))
      +str_addr = word_at_abs(bp, P.U64.add(argv_addr, P.U64.mul(i, {P.U64{0, 8} : P.U64})))
      argv_copy.if_8(P.U64.is_eq(str_addr, {P.U64{0, 0} : P.U64}), out, bp, str_addr)

def argv_copy.unpack_6(tup: P.Tup2<U32, Bool>, +i: P.U64, +out: List<&2, U32>) -> P.U64:
  match tup:
    case P.Tup2{+bp, +ok}:
      argv_copy.if_7(Bool.not(ok), bp, i, out)

def argv_copy.if_5(cond: Bool, +i: P.U64, +out: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      argv_copy.unpack_6(bounds_base(), i, out)

def argv_copy(+i: P.U64, +out: List<&2, U32>) -> P.U64:
  +n = argc()
  argv_copy.if_5(P.U64.is_ge(i, n), i, out)
