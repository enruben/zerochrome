import Base
import ../../rt/prim.bend as P
import ./sfnt.bend as M_sfnt

type Woff1Info is Data:
  Woff1Info{valid: Bool, flavor: U32, length: U32, num_tables: U32, total_sfnt_size: U32}

def Woff1Info.get_valid(s: Woff1Info) -> Bool:
  match s:
    case Woff1Info{valid, _, _, _, _}:
      valid

def Woff1Info.get_flavor(s: Woff1Info) -> U32:
  match s:
    case Woff1Info{_, flavor, _, _, _}:
      flavor

def Woff1Info.get_length(s: Woff1Info) -> U32:
  match s:
    case Woff1Info{_, _, length, _, _}:
      length

def Woff1Info.get_num_tables(s: Woff1Info) -> U32:
  match s:
    case Woff1Info{_, _, _, num_tables, _}:
      num_tables

def Woff1Info.get_total_sfnt_size(s: Woff1Info) -> U32:
  match s:
    case Woff1Info{_, _, _, _, total_sfnt_size}:
      total_sfnt_size

type Woff1Table is Data:
  Woff1Table{found: Bool, offset: U32, comp_len: U32, orig_len: U32, uncompressed: Bool}

def Woff1Table.get_found(s: Woff1Table) -> Bool:
  match s:
    case Woff1Table{found, _, _, _, _}:
      found

def Woff1Table.get_offset(s: Woff1Table) -> U32:
  match s:
    case Woff1Table{_, offset, _, _, _}:
      offset

def Woff1Table.get_comp_len(s: Woff1Table) -> U32:
  match s:
    case Woff1Table{_, _, comp_len, _, _}:
      comp_len

def Woff1Table.get_orig_len(s: Woff1Table) -> U32:
  match s:
    case Woff1Table{_, _, _, orig_len, _}:
      orig_len

def Woff1Table.get_uncompressed(s: Woff1Table) -> Bool:
  match s:
    case Woff1Table{_, _, _, _, uncompressed}:
      uncompressed

def WOFF1_MAGIC() -> U32:
  {2001684038 : U32}

def woff1_parse_header.if_1(cond: Bool, +bytes: List<&2, U32>) -> Woff1Info:
  match cond:
    case True{}:
      {Woff1Info{{False{} : Bool}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : Woff1Info}
    case False{}:
      +magic = M_sfnt.read_be_u32(bytes, {P.U64{0, 0} : P.U64})
      +num_tables = M_sfnt.read_be_u16(bytes, {P.U64{0, 12} : P.U64})
      +dir_end = P.U64.add({P.U64{0, 44} : P.U64}, P.U64.mul(P.U64.from_u32(num_tables), {P.U64{0, 20} : P.U64}))
      +valid = (((U32.is_eq(magic, WOFF1_MAGIC()) && U32.is_gt(num_tables, {0 : U32})) && U32.is_le(num_tables, {4096 : U32})) && P.U64.is_le(dir_end, P.U64.from_u32(P.List.len_u32(U32, bytes))))
      {Woff1Info{valid, M_sfnt.read_be_u32(bytes, {P.U64{0, 4} : P.U64}), M_sfnt.read_be_u32(bytes, {P.U64{0, 8} : P.U64}), num_tables, M_sfnt.read_be_u32(bytes, {P.U64{0, 16} : P.U64})} : Woff1Info}

def woff1_parse_header(+bytes: List<&2, U32>) -> Woff1Info:
  woff1_parse_header.if_1(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 44} : P.U64}), bytes)

def woff1_find_table.while_exit_4(+i: U32, +info: Woff1Info, +bytes: List<&2, U32>, +tag: U32) -> Woff1Table:
  {Woff1Table{{False{} : Bool}, {0 : U32}, {0 : U32}, {0 : U32}, {False{} : Bool}} : Woff1Table}

@unsafe def woff1_find_table.if_6(cond: Bool, +bytes: List<&2, U32>, +p: P.U64, +i: U32, +info: Woff1Info, +_fuel_3: Nat, +tag: U32) -> Woff1Table:
  match cond:
    case True{}:
      +off = M_sfnt.read_be_u32(bytes, P.U64.add(p, {P.U64{0, 4} : P.U64}))
      +comp = M_sfnt.read_be_u32(bytes, P.U64.add(p, {P.U64{0, 8} : P.U64}))
      +orig = M_sfnt.read_be_u32(bytes, P.U64.add(p, {P.U64{0, 12} : P.U64}))
      {Woff1Table{{True{} : Bool}, off, comp, orig, U32.is_eq(comp, orig)} : Woff1Table}
    case False{}:
      +i = (i + {1 : U32} : U32)
      woff1_find_table.while_3(_fuel_3, U32.is_lt(i, Woff1Info.get_num_tables(info)), i, info, bytes, tag)

def woff1_find_table.if_5(cond: Bool, +i: U32, +info: Woff1Info, +bytes: List<&2, U32>, +tag: U32, +p: P.U64, +_fuel_3: Nat) -> Woff1Table:
  match cond:
    case True{}:
      woff1_find_table.while_exit_4(i, info, bytes, tag)
    case False{}:
      woff1_find_table.if_6(U32.is_eq(M_sfnt.read_be_u32(bytes, p), tag), bytes, p, i, info, _fuel_3, tag)

@unsafe def woff1_find_table.while_3(_fuel_3: Nat, _cond: Bool, +i: U32, +info: Woff1Info, +bytes: List<&2, U32>, +tag: U32) -> Woff1Table:
  match _fuel_3 _cond:
    case 0n _:
      woff1_find_table.while_exit_4(i, info, bytes, tag)
    case 1n+_ False{}:
      woff1_find_table.while_exit_4(i, info, bytes, tag)
    case 1n+_fuel_3 True{}:
      +p = P.U64.add({P.U64{0, 44} : P.U64}, P.U64.mul(P.U64.from_u32(i), {P.U64{0, 20} : P.U64}))
      woff1_find_table.if_5((P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), p), {P.U64{0, 20} : P.U64})), i, info, bytes, tag, p, _fuel_3)

def woff1_find_table.if_2(cond: Bool, +info: Woff1Info, +bytes: List<&2, U32>, +tag: U32) -> Woff1Table:
  match cond:
    case True{}:
      {Woff1Table{{False{} : Bool}, {0 : U32}, {0 : U32}, {0 : U32}, {False{} : Bool}} : Woff1Table}
    case False{}:
      +i = {0 : U32}
      woff1_find_table.while_3(U32.to_nat(65536), U32.is_lt(i, Woff1Info.get_num_tables(info)), i, info, bytes, tag)

def woff1_find_table(+bytes: List<&2, U32>, +tag: U32) -> Woff1Table:
  +info = woff1_parse_header(bytes)
  woff1_find_table.if_2(Bool.not(Woff1Info.get_valid(info)), info, bytes, tag)

def woff1_copy_raw.while_exit_9(+i: P.U64, +n: P.U64, +out: List<&2, U32>, +bytes: List<&2, U32>, +src: P.U64) -> Bool:
  {True{} : Bool}

def woff1_copy_raw.while_8(_fuel_8: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +out: List<&2, U32>, +bytes: List<&2, U32>, +src: P.U64) -> Bool:
  match _fuel_8 _cond:
    case 0n _:
      woff1_copy_raw.while_exit_9(i, n, out, bytes, src)
    case 1n+_ False{}:
      woff1_copy_raw.while_exit_9(i, n, out, bytes, src)
    case 1n+_fuel_8 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(src, i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      woff1_copy_raw.while_8(_fuel_8, P.U64.is_lt(i, n), i, n, out, bytes, src)

def woff1_copy_raw.if_7(cond: Bool, +n: P.U64, +out: List<&2, U32>, +bytes: List<&2, U32>, +src: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      woff1_copy_raw.while_8(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, out, bytes, src)

def woff1_copy_raw(+bytes: List<&2, U32>, +src: P.U64, +out: List<&2, U32>, +n: P.U64) -> Bool:
  woff1_copy_raw.if_7(((P.U64.is_gt(n, P.U64.from_u32(P.List.len_u32(U32, out))) || P.U64.is_gt(src, P.U64.from_u32(P.List.len_u32(U32, bytes)))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), src), n)), n, out, bytes, src)

def read_be_u16_le.if_10(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({8 : U32})))

def read_be_u16_le(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_be_u16_le.if_10((P.U64.is_ge(off, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), off), {P.U64{0, 2} : P.U64})), bytes, off)

def woff1_extract_table.if_19(cond: Bool, +bytes: List<&2, U32>, +off: P.U64, +out: List<&2, U32>, +orig: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      woff1_copy_raw(bytes, P.U64.add(off, {P.U64{0, 7} : P.U64}), out, orig)

def woff1_extract_table.if_18(cond: Bool, +bytes: List<&2, U32>, +off: P.U64, +orig: P.U64, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +len = read_be_u16_le(bytes, P.U64.add(off, {P.U64{0, 3} : P.U64}))
      +nlen = read_be_u16_le(bytes, P.U64.add(off, {P.U64{0, 5} : P.U64}))
      woff1_extract_table.if_19((U32.is_ne(U32.xor(len, nlen), {65535 : U32}) || P.U64.is_ne(P.U64.from_u32(len), orig)), bytes, off, out, orig)

def woff1_extract_table.if_17(cond: Bool, +off: P.U64, +bytes: List<&2, U32>, +orig: P.U64, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      woff1_extract_table.if_18((P.U64.is_gt(off, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), off), {P.U64{0, 7} : P.U64})), bytes, off, orig, out)

def woff1_extract_table.if_16(cond: Bool, +bytes: List<&2, U32>, +off: P.U64, +orig: P.U64, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +d0 = P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64})))
      +bfinal = U32.and(d0, {1 : U32})
      +btype = U32.and(U32.shrn(d0, U32.to_nat({1 : U32})), {3 : U32})
      woff1_extract_table.if_17((U32.is_ne(btype, {0 : U32}) || U32.is_ne(bfinal, {1 : U32})), off, bytes, orig, out)

def woff1_extract_table.if_15(cond: Bool, +bytes: List<&2, U32>, +off: P.U64, +orig: P.U64, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cmf = P.List.get_u32(bytes, P.U64.to_u32(off))
      +flg = P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64})))
      woff1_extract_table.if_16(((U32.is_ne(U32.and(cmf, {15 : U32}), {8 : U32}) || U32.is_ne((U32.or(U32.shln(cmf, U32.to_nat({8 : U32})), flg) % {31 : U32} : U32), {0 : U32})) || U32.is_ne(U32.and(flg, {32 : U32}), {0 : U32})), bytes, off, orig, out)

def woff1_extract_table.if_14(cond: Bool, +tbl: Woff1Table, +bytes: List<&2, U32>, +off: P.U64, +orig: P.U64, +out: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      woff1_extract_table.if_15(U32.is_lt(Woff1Table.get_comp_len(tbl), {7 : U32}), bytes, off, orig, out)

def woff1_extract_table.if_13(cond: Bool, +bytes: List<&2, U32>, +off: P.U64, +out: List<&2, U32>, +orig: P.U64, +tbl: Woff1Table) -> Bool:
  match cond:
    case True{}:
      woff1_copy_raw(bytes, off, out, orig)
    case False{}:
      woff1_extract_table.if_14((P.U64.is_gt(off, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), off), {P.U64{0, 3} : P.U64})), tbl, bytes, off, orig, out)

def woff1_extract_table.if_12(cond: Bool, +tbl: Woff1Table, +bytes: List<&2, U32>, +out: List<&2, U32>, +orig: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +off = P.U64.from_u32(Woff1Table.get_offset(tbl))
      woff1_extract_table.if_13(U32.is_eq(Woff1Table.get_comp_len(tbl), Woff1Table.get_orig_len(tbl)), bytes, off, out, orig, tbl)

def woff1_extract_table.if_11(cond: Bool, +tbl: Woff1Table, +out: List<&2, U32>, +bytes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +orig = P.U64.from_u32(Woff1Table.get_orig_len(tbl))
      woff1_extract_table.if_12((P.U64.is_gt(orig, P.U64.from_u32(P.List.len_u32(U32, out))) || U32.is_eq(Woff1Table.get_offset(tbl), M_sfnt.SFNT_INVALID_OFFSET())), tbl, bytes, out, orig)

def woff1_extract_table(+bytes: List<&2, U32>, +tbl: Woff1Table, +out: List<&2, U32>) -> Bool:
  woff1_extract_table.if_11(Bool.not(Woff1Table.get_found(tbl)), tbl, out, bytes)
