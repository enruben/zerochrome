import Base
import ../../rt/prim.bend as P

def CRC_NIBBLE() -> List<&2, U32>:
  {Con{{0 : U32}, Con{{498536548 : U32}, Con{{997073096 : U32}, Con{{651767980 : U32}, Con{{1994146192 : U32}, Con{{1802195444 : U32}, Con{{1303535960 : U32}, Con{{1342533948 : U32}, Con{{3988292384 : U32}, Con{{4027552580 : U32}, Con{{3604390888 : U32}, Con{{3412177804 : U32}, Con{{2607071920 : U32}, Con{{2262029012 : U32}, Con{{2685067896 : U32}, Con{{3183342108 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}} : List<&2, U32>}

def crc32_byte(+crc: U32, +b: U32) -> U32:
  +c = U32.xor(crc, b)
  +c = U32.xor(U32.shrn(c, U32.to_nat({4 : U32})), P.List.get_u32(CRC_NIBBLE(), P.U64.to_u32(P.U64.from_u32(U32.and(c, {15 : U32})))))
  +c = U32.xor(U32.shrn(c, U32.to_nat({4 : U32})), P.List.get_u32(CRC_NIBBLE(), P.U64.to_u32(P.U64.from_u32(U32.and(c, {15 : U32})))))
  c

def crc32_update.while_exit_2(+i: P.U64, +data: List<&2, U32>, +c: U32) -> U32:
  c

def crc32_update.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +data: List<&2, U32>, +c: U32) -> U32:
  match _fuel_1 _cond:
    case 0n _:
      crc32_update.while_exit_2(i, data, c)
    case 1n+_ False{}:
      crc32_update.while_exit_2(i, data, c)
    case 1n+_fuel_1 True{}:
      +c = crc32_byte(c, P.List.get_u32(data, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      crc32_update.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, data))), i, data, c)

def crc32_update(+crc: U32, +data: List<&2, U32>) -> U32:
  +c = crc
  +i = {P.U64{0, 0} : P.U64}
  crc32_update.while_1(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, data))), i, data, c)

def crc32_range.while_exit_4(+i: P.U64, +len: P.U64, +off: P.U64, +data: List<&2, U32>, +c: U32) -> U32:
  U32.xor(c, {4294967295 : U32})

def crc32_range.while_3(_fuel_3: Nat, _cond: Bool, +i: P.U64, +len: P.U64, +off: P.U64, +data: List<&2, U32>, +c: U32) -> U32:
  match _fuel_3 _cond:
    case 0n _:
      crc32_range.while_exit_4(i, len, off, data, c)
    case 1n+_ False{}:
      crc32_range.while_exit_4(i, len, off, data, c)
    case 1n+_fuel_3 True{}:
      +c = crc32_byte(c, P.List.get_u32(data, P.U64.to_u32(P.U64.add(off, i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      crc32_range.while_3(_fuel_3, (P.U64.is_lt(i, len) && P.U64.is_lt(P.U64.add(off, i), P.U64.from_u32(P.List.len_u32(U32, data)))), i, len, off, data, c)

def crc32_range(+data: List<&2, U32>, +off: P.U64, +len: P.U64) -> U32:
  +c = {4294967295 : U32}
  +i = {P.U64{0, 0} : P.U64}
  crc32_range.while_3(U32.to_nat(65536), (P.U64.is_lt(i, len) && P.U64.is_lt(P.U64.add(off, i), P.U64.from_u32(P.List.len_u32(U32, data)))), i, len, off, data, c)

def crc32_ieee(+data: List<&2, U32>) -> U32:
  U32.xor(crc32_update({4294967295 : U32}, data), {4294967295 : U32})

def adler32_prefix.if_5(cond: Bool, +len: P.U64, +data: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      len
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, data))

def adler32_prefix.while_exit_7(+i: P.U64, +limit: P.U64, +a: U32, +data: List<&2, U32>, +b: U32) -> U32:
  U32.or(U32.shln((b % {65521 : U32} : U32), U32.to_nat({16 : U32})), (a % {65521 : U32} : U32))

def adler32_prefix.if_8(cond: Bool, +end0: P.U64, +limit: P.U64) -> P.U64:
  match cond:
    case True{}:
      end0
    case False{}:
      limit

@unsafe def adler32_prefix.while_exit_10(+i: P.U64, +end: P.U64, +a: U32, +data: List<&2, U32>, +b: U32, +limit: P.U64, +_fuel_6: Nat) -> U32:
  +a = (a % {65521 : U32} : U32)
  +b = (b % {65521 : U32} : U32)
  adler32_prefix.while_6(_fuel_6, P.U64.is_lt(i, limit), i, limit, a, data, b)

def adler32_prefix.while_9(_fuel_9: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +a: U32, +data: List<&2, U32>, +b: U32, +limit: P.U64, +_fuel_6: Nat) -> U32:
  match _fuel_9 _cond:
    case 0n _:
      adler32_prefix.while_exit_10(i, end, a, data, b, limit, _fuel_6)
    case 1n+_ False{}:
      adler32_prefix.while_exit_10(i, end, a, data, b, limit, _fuel_6)
    case 1n+_fuel_9 True{}:
      +a = (a + P.List.get_u32(data, P.U64.to_u32(i)) : U32)
      +b = (b + a : U32)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      adler32_prefix.while_9(_fuel_9, P.U64.is_lt(i, end), i, end, a, data, b, limit, _fuel_6)

@unsafe def adler32_prefix.while_6(_fuel_6: Nat, _cond: Bool, +i: P.U64, +limit: P.U64, +a: U32, +data: List<&2, U32>, +b: U32) -> U32:
  match _fuel_6 _cond:
    case 0n _:
      adler32_prefix.while_exit_7(i, limit, a, data, b)
    case 1n+_ False{}:
      adler32_prefix.while_exit_7(i, limit, a, data, b)
    case 1n+_fuel_6 True{}:
      +end0 = P.U64.add(i, {P.U64{0, 5552} : P.U64})
      +end = adler32_prefix.if_8(P.U64.is_lt(end0, limit), end0, limit)
      adler32_prefix.while_9(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, a, data, b, limit, _fuel_6)

def adler32_prefix(+data: List<&2, U32>, +len: P.U64) -> U32:
  +limit = adler32_prefix.if_5(P.U64.is_lt(len, P.U64.from_u32(P.List.len_u32(U32, data))), len, data)
  +a = {1 : U32}
  +b = {0 : U32}
  +i = {P.U64{0, 0} : P.U64}
  adler32_prefix.while_6(U32.to_nat(65536), P.U64.is_lt(i, limit), i, limit, a, data, b)

def adler32(+data: List<&2, U32>) -> U32:
  adler32_prefix(data, P.U64.from_u32(P.List.len_u32(U32, data)))
