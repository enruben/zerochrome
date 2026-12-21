import Base
import ../../rt/prim.bend as P

type SfntInfo is Data:
  SfntInfo{offset: U32, num_tables: U32, kind: U32, valid: Bool}

def SfntInfo.get_offset(s: SfntInfo) -> U32:
  match s:
    case SfntInfo{offset, _, _, _}:
      offset

def SfntInfo.get_num_tables(s: SfntInfo) -> U32:
  match s:
    case SfntInfo{_, num_tables, _, _}:
      num_tables

def SfntInfo.get_kind(s: SfntInfo) -> U32:
  match s:
    case SfntInfo{_, _, kind, _}:
      kind

def SfntInfo.get_valid(s: SfntInfo) -> Bool:
  match s:
    case SfntInfo{_, _, _, valid}:
      valid

type TableRec is Data:
  TableRec{offset: U32, length: U32, found: Bool}

def TableRec.get_offset(s: TableRec) -> U32:
  match s:
    case TableRec{offset, _, _}:
      offset

def TableRec.get_length(s: TableRec) -> U32:
  match s:
    case TableRec{_, length, _}:
      length

def TableRec.get_found(s: TableRec) -> Bool:
  match s:
    case TableRec{_, _, found}:
      found

type Head is Data:
  Head{valid: Bool, units_per_em: U32, index_to_loc_format: U32, xmin: P.I64, ymin: P.I64, xmax: P.I64, ymax: P.I64}

def Head.get_valid(s: Head) -> Bool:
  match s:
    case Head{valid, _, _, _, _, _, _}:
      valid

def Head.get_units_per_em(s: Head) -> U32:
  match s:
    case Head{_, units_per_em, _, _, _, _, _}:
      units_per_em

def Head.get_index_to_loc_format(s: Head) -> U32:
  match s:
    case Head{_, _, index_to_loc_format, _, _, _, _}:
      index_to_loc_format

def Head.get_xmin(s: Head) -> P.I64:
  match s:
    case Head{_, _, _, xmin, _, _, _}:
      xmin

def Head.get_ymin(s: Head) -> P.I64:
  match s:
    case Head{_, _, _, _, ymin, _, _}:
      ymin

def Head.get_xmax(s: Head) -> P.I64:
  match s:
    case Head{_, _, _, _, _, xmax, _}:
      xmax

def Head.get_ymax(s: Head) -> P.I64:
  match s:
    case Head{_, _, _, _, _, _, ymax}:
      ymax

type Maxp is Data:
  Maxp{valid: Bool, num_glyphs: U32}

def Maxp.get_valid(s: Maxp) -> Bool:
  match s:
    case Maxp{valid, _}:
      valid

def Maxp.get_num_glyphs(s: Maxp) -> U32:
  match s:
    case Maxp{_, num_glyphs}:
      num_glyphs

type Hhea is Data:
  Hhea{valid: Bool, num_hmetrics: U32, ascent: P.I64, descent: P.I64, line_gap: P.I64}

def Hhea.get_valid(s: Hhea) -> Bool:
  match s:
    case Hhea{valid, _, _, _, _}:
      valid

def Hhea.get_num_hmetrics(s: Hhea) -> U32:
  match s:
    case Hhea{_, num_hmetrics, _, _, _}:
      num_hmetrics

def Hhea.get_ascent(s: Hhea) -> P.I64:
  match s:
    case Hhea{_, _, ascent, _, _}:
      ascent

def Hhea.get_descent(s: Hhea) -> P.I64:
  match s:
    case Hhea{_, _, _, descent, _}:
      descent

def Hhea.get_line_gap(s: Hhea) -> P.I64:
  match s:
    case Hhea{_, _, _, _, line_gap}:
      line_gap

def SFNT_INVALID_OFFSET() -> U32:
  {4294967295 : U32}

def SFNT_KIND_INVALID() -> U32:
  {0 : U32}

def SFNT_KIND_GLYF() -> U32:
  {1 : U32}

def SFNT_KIND_CFF() -> U32:
  {2 : U32}

def TAG_HEAD() -> U32:
  {1751474532 : U32}

def TAG_MAXP() -> U32:
  {1835104368 : U32}

def TAG_HHEA() -> U32:
  {1751672161 : U32}

def TAG_HMTX() -> U32:
  {1752003704 : U32}

def TAG_LOCA() -> U32:
  {1819239265 : U32}

def TAG_GLYF() -> U32:
  {1735162214 : U32}

def TAG_CMAP() -> U32:
  {1668112752 : U32}

def TAG_KERN() -> U32:
  {1801810542 : U32}

def TAG_CFF() -> U32:
  {1128678944 : U32}

def TAG_NAME() -> U32:
  {1851878757 : U32}

def read_be_u8.if_1(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.List.get_u32(bytes, P.U64.to_u32(off))

def read_be_u8(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_be_u8.if_1(P.U64.is_ge(off, P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def read_be_u16.if_2(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +hi = P.List.get_u32(bytes, P.U64.to_u32(off))
      +lo = P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64})))
      U32.or(U32.shln(hi, U32.to_nat({8 : U32})), lo)

def read_be_u16(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_be_u16.if_2((P.U64.is_ge(off, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), off), {P.U64{0, 2} : P.U64})), bytes, off)

def read_be_u32.if_3(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +b0 = P.List.get_u32(bytes, P.U64.to_u32(off))
      +b1 = P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64})))
      +b2 = P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64})))
      +b3 = P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64})))
      U32.or(U32.or(U32.or(U32.shln(b0, U32.to_nat({24 : U32})), U32.shln(b1, U32.to_nat({16 : U32}))), U32.shln(b2, U32.to_nat({8 : U32}))), b3)

def read_be_u32(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_be_u32.if_3((P.U64.is_ge(off, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), off), {P.U64{0, 4} : P.U64})), bytes, off)

def read_be_i16.if_5(cond: Bool, +raw: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(raw, {P.I64{0, 65536} : P.I64})
    case False{}:
      raw

def read_be_i16.if_4(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +raw = P.I64.from_u32(read_be_u16(bytes, off))
      read_be_i16.if_5(P.I64.is_ge(raw, {P.I64{0, 32768} : P.I64}), raw)

def read_be_i16(+bytes: List<&2, U32>, +off: P.U64) -> P.I64:
  read_be_i16.if_4((P.U64.is_ge(off, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), off), {P.U64{0, 2} : P.U64})), bytes, off)

def read_be_i8.if_7(cond: Bool, +raw: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(raw, {P.I64{0, 256} : P.I64})
    case False{}:
      raw

def read_be_i8.if_6(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +raw = P.I64.from_u32(P.List.get_u32(bytes, P.U64.to_u32(off)))
      read_be_i8.if_7(P.I64.is_ge(raw, {P.I64{0, 128} : P.I64}), raw)

def read_be_i8(+bytes: List<&2, U32>, +off: P.U64) -> P.I64:
  read_be_i8.if_6(P.U64.is_ge(off, P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def sfnt_offset_for_index.if_12(cond: Bool, +bytes: List<&2, U32>, +pos: P.U64) -> U32:
  match cond:
    case True{}:
      SFNT_INVALID_OFFSET()
    case False{}:
      read_be_u32(bytes, pos)

def sfnt_offset_for_index.if_11(cond: Bool, +ttc_index: U32, +bytes: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      SFNT_INVALID_OFFSET()
    case False{}:
      +pos = P.U64.add({P.U64{0, 12} : P.U64}, P.U64.mul(P.U64.from_u32(ttc_index), {P.U64{0, 4} : P.U64}))
      sfnt_offset_for_index.if_12((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), {P.U64{0, 4} : P.U64})), bytes, pos)

def sfnt_offset_for_index.if_10(cond: Bool, +bytes: List<&2, U32>, +ttc_index: U32) -> U32:
  match cond:
    case True{}:
      SFNT_INVALID_OFFSET()
    case False{}:
      +n = read_be_u32(bytes, {P.U64{0, 8} : P.U64})
      sfnt_offset_for_index.if_11((U32.is_ge(ttc_index, n) || U32.is_gt(ttc_index, {1024 : U32})), ttc_index, bytes)

def sfnt_offset_for_index.if_13(cond: Bool) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      SFNT_INVALID_OFFSET()

def sfnt_offset_for_index.if_9(cond: Bool, +bytes: List<&2, U32>, +ttc_index: U32) -> U32:
  match cond:
    case True{}:
      sfnt_offset_for_index.if_10(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 12} : P.U64}), bytes, ttc_index)
    case False{}:
      sfnt_offset_for_index.if_13(U32.is_eq(ttc_index, {0 : U32}))

def sfnt_offset_for_index.if_8(cond: Bool, +bytes: List<&2, U32>, +ttc_index: U32) -> U32:
  match cond:
    case True{}:
      SFNT_INVALID_OFFSET()
    case False{}:
      +is_ttc = (((U32.is_eq(P.List.get_u32(bytes, {0 : U32}), {116 : U32}) && U32.is_eq(P.List.get_u32(bytes, {1 : U32}), {116 : U32})) && U32.is_eq(P.List.get_u32(bytes, {2 : U32}), {99 : U32})) && U32.is_eq(P.List.get_u32(bytes, {3 : U32}), {102 : U32}))
      sfnt_offset_for_index.if_9(is_ttc, bytes, ttc_index)

def sfnt_offset_for_index(+bytes: List<&2, U32>, +ttc_index: U32) -> U32:
  sfnt_offset_for_index.if_8(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 4} : P.U64}), bytes, ttc_index)

def sfnt_kind_at.if_15(cond: Bool) -> U32:
  match cond:
    case True{}:
      SFNT_KIND_CFF()
    case False{}:
      SFNT_KIND_INVALID()

def sfnt_kind_at.if_14(cond: Bool, +magic: U32) -> U32:
  match cond:
    case True{}:
      SFNT_KIND_GLYF()
    case False{}:
      sfnt_kind_at.if_15(U32.is_eq(magic, {1330926671 : U32}))

def sfnt_kind_at(+bytes: List<&2, U32>, +off: U32) -> U32:
  +magic = read_be_u32(bytes, P.U64.from_u32(off))
  sfnt_kind_at.if_14((U32.is_eq(magic, {65536 : U32}) || U32.is_eq(magic, {1953658213 : U32})), magic)

def sfnt_info.if_17(cond: Bool, +off: U32, +bytes: List<&2, U32>, +o: P.U64) -> SfntInfo:
  match cond:
    case True{}:
      {SfntInfo{off, {0 : U32}, SFNT_KIND_INVALID(), {False{} : Bool}} : SfntInfo}
    case False{}:
      +kind = sfnt_kind_at(bytes, off)
      +num_tables = read_be_u16(bytes, P.U64.add(o, {P.U64{0, 12} : P.U64}))
      +dir_end = P.U64.add(P.U64.add(P.U64.from_u32(off), {P.U64{0, 12} : P.U64}), P.U64.mul(P.U64.from_u32(num_tables), {P.U64{0, 16} : P.U64}))
      +valid = ((U32.is_ne(kind, SFNT_KIND_INVALID()) && U32.is_gt(num_tables, {0 : U32})) && P.U64.is_le(dir_end, P.U64.from_u32(P.List.len_u32(U32, bytes))))
      {SfntInfo{off, num_tables, kind, valid} : SfntInfo}

def sfnt_info.if_16(cond: Bool, +off: U32, +bytes: List<&2, U32>) -> SfntInfo:
  match cond:
    case True{}:
      {SfntInfo{off, {0 : U32}, SFNT_KIND_INVALID(), {False{} : Bool}} : SfntInfo}
    case False{}:
      +o = P.U64.from_u32(off)
      sfnt_info.if_17((P.U64.is_ge(o, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), o), {P.U64{0, 12} : P.U64})), off, bytes, o)

def sfnt_info(+bytes: List<&2, U32>, +ttc_index: U32) -> SfntInfo:
  +off = sfnt_offset_for_index(bytes, ttc_index)
  sfnt_info.if_16(U32.is_eq(off, SFNT_INVALID_OFFSET()), off, bytes)

def find_table.while_exit_19(+i: U32, +num: U32, +base_off: P.U64, +bytes: List<&2, U32>, +tag: U32) -> TableRec:
  {TableRec{{0 : U32}, {0 : U32}, {False{} : Bool}} : TableRec}

@unsafe def find_table.if_21(cond: Bool, +bytes: List<&2, U32>, +p: P.U64, +i: U32, +num: U32, +_fuel_18: Nat, +base_off: P.U64, +tag: U32) -> TableRec:
  match cond:
    case True{}:
      {TableRec{read_be_u32(bytes, P.U64.add(p, {P.U64{0, 8} : P.U64})), read_be_u32(bytes, P.U64.add(p, {P.U64{0, 12} : P.U64})), {True{} : Bool}} : TableRec}
    case False{}:
      +i = (i + {1 : U32} : U32)
      find_table.while_18(_fuel_18, (U32.is_lt(i, num) && U32.is_lt(i, {4096 : U32})), i, num, base_off, bytes, tag)

def find_table.if_20(cond: Bool, +i: U32, +num: U32, +base_off: P.U64, +bytes: List<&2, U32>, +tag: U32, +p: P.U64, +_fuel_18: Nat) -> TableRec:
  match cond:
    case True{}:
      find_table.while_exit_19(i, num, base_off, bytes, tag)
    case False{}:
      find_table.if_21(U32.is_eq(read_be_u32(bytes, p), tag), bytes, p, i, num, _fuel_18, base_off, tag)

@unsafe def find_table.while_18(_fuel_18: Nat, _cond: Bool, +i: U32, +num: U32, +base_off: P.U64, +bytes: List<&2, U32>, +tag: U32) -> TableRec:
  match _fuel_18 _cond:
    case 0n _:
      find_table.while_exit_19(i, num, base_off, bytes, tag)
    case 1n+_ False{}:
      find_table.while_exit_19(i, num, base_off, bytes, tag)
    case 1n+_fuel_18 True{}:
      +p = P.U64.add(base_off, P.U64.mul(P.U64.from_u32(i), {P.U64{0, 16} : P.U64}))
      find_table.if_20((P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), p), {P.U64{0, 16} : P.U64})), i, num, base_off, bytes, tag, p, _fuel_18)

def find_table(+bytes: List<&2, U32>, +sfnt_off: U32, +tag: U32) -> TableRec:
  +base_off = P.U64.add(P.U64.from_u32(sfnt_off), {P.U64{0, 12} : P.U64})
  +num = read_be_u16(bytes, base_off)
  +i = {0 : U32}
  find_table.while_18(U32.to_nat(65536), (U32.is_lt(i, num) && U32.is_lt(i, {4096 : U32})), i, num, base_off, bytes, tag)

def parse_head.if_23(cond: Bool, +ilf_raw: P.I64) -> U32:
  match cond:
    case True{}:
      P.I64.to_u32(ilf_raw)
    case False{}:
      {0 : U32}

def parse_head.if_22(cond: Bool, +bytes: List<&2, U32>, +o: P.U64) -> Head:
  match cond:
    case True{}:
      {Head{{False{} : Bool}, {0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Head}
    case False{}:
      +upem = read_be_u16(bytes, P.U64.add(o, {P.U64{0, 18} : P.U64}))
      +ilf_raw = read_be_i16(bytes, P.U64.add(o, {P.U64{0, 50} : P.U64}))
      +ilf = parse_head.if_23((P.I64.is_eq(ilf_raw, {P.I64{0, 0} : P.I64}) || P.I64.is_eq(ilf_raw, {P.I64{0, 1} : P.I64})), ilf_raw)
      {Head{U32.is_gt(upem, {0 : U32}), upem, ilf, read_be_i16(bytes, P.U64.add(o, {P.U64{0, 36} : P.U64})), read_be_i16(bytes, P.U64.add(o, {P.U64{0, 38} : P.U64})), read_be_i16(bytes, P.U64.add(o, {P.U64{0, 40} : P.U64})), read_be_i16(bytes, P.U64.add(o, {P.U64{0, 42} : P.U64}))} : Head}

def parse_head(+bytes: List<&2, U32>, +off: U32) -> Head:
  +o = P.U64.from_u32(off)
  parse_head.if_22((P.U64.is_ge(o, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), o), {P.U64{0, 54} : P.U64})), bytes, o)

def parse_maxp.if_24(cond: Bool, +bytes: List<&2, U32>, +o: P.U64) -> Maxp:
  match cond:
    case True{}:
      {Maxp{{False{} : Bool}, {0 : U32}} : Maxp}
    case False{}:
      {Maxp{{True{} : Bool}, read_be_u16(bytes, P.U64.add(o, {P.U64{0, 4} : P.U64}))} : Maxp}

def parse_maxp(+bytes: List<&2, U32>, +off: U32) -> Maxp:
  +o = P.U64.from_u32(off)
  parse_maxp.if_24((P.U64.is_ge(o, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), o), {P.U64{0, 6} : P.U64})), bytes, o)

def parse_hhea.if_25(cond: Bool, +bytes: List<&2, U32>, +o: P.U64) -> Hhea:
  match cond:
    case True{}:
      {Hhea{{False{} : Bool}, {0 : U32}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Hhea}
    case False{}:
      {Hhea{{True{} : Bool}, read_be_u16(bytes, P.U64.add(o, {P.U64{0, 34} : P.U64})), read_be_i16(bytes, P.U64.add(o, {P.U64{0, 4} : P.U64})), read_be_i16(bytes, P.U64.add(o, {P.U64{0, 6} : P.U64})), read_be_i16(bytes, P.U64.add(o, {P.U64{0, 8} : P.U64}))} : Hhea}

def parse_hhea(+bytes: List<&2, U32>, +off: U32) -> Hhea:
  +o = P.U64.from_u32(off)
  parse_hhea.if_25((P.U64.is_ge(o, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), o), {P.U64{0, 36} : P.U64})), bytes, o)

def advance_width.if_27(cond: Bool, +gid: U32, +num_hmetrics: U32) -> U32:
  match cond:
    case True{}:
      gid
    case False{}:
      (num_hmetrics - {1 : U32} : U32)

def advance_width.if_26(cond: Bool, +gid: U32, +num_hmetrics: U32, +hmtx_off: U32, +bytes: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +idx = advance_width.if_27(U32.is_lt(gid, num_hmetrics), gid, num_hmetrics)
      +pos = P.U64.add(P.U64.from_u32(hmtx_off), P.U64.mul(P.U64.from_u32(idx), {P.U64{0, 4} : P.U64}))
      P.I64.from_u32(read_be_u16(bytes, pos))

def advance_width(+bytes: List<&2, U32>, +hmtx_off: U32, +num_hmetrics: U32, +gid: U32) -> P.I64:
  advance_width.if_26(U32.is_eq(num_hmetrics, {0 : U32}), gid, num_hmetrics, hmtx_off, bytes)

def lsb.if_29(cond: Bool, +bytes: List<&2, U32>, +base: P.U64, +gid: U32, +num_hmetrics: U32) -> P.I64:
  match cond:
    case True{}:
      read_be_i16(bytes, P.U64.add(P.U64.add(base, P.U64.mul(P.U64.from_u32(gid), {P.U64{0, 4} : P.U64})), {P.U64{0, 2} : P.U64}))
    case False{}:
      +pos = P.U64.add(P.U64.add(base, P.U64.mul(P.U64.from_u32(num_hmetrics), {P.U64{0, 4} : P.U64})), P.U64.mul(P.U64.from_u32((gid - num_hmetrics : U32)), {P.U64{0, 2} : P.U64}))
      read_be_i16(bytes, pos)

def lsb.if_28(cond: Bool, +hmtx_off: U32, +gid: U32, +num_hmetrics: U32, +bytes: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +base = P.U64.from_u32(hmtx_off)
      lsb.if_29(U32.is_lt(gid, num_hmetrics), bytes, base, gid, num_hmetrics)

def lsb(+bytes: List<&2, U32>, +hmtx_off: U32, +num_hmetrics: U32, +gid: U32) -> P.I64:
  lsb.if_28(U32.is_eq(num_hmetrics, {0 : U32}), hmtx_off, gid, num_hmetrics, bytes)

def loca_entry.if_31(cond: Bool, +idx: U32) -> P.U64:
  match cond:
    case True{}:
      P.U64.mul(P.U64.from_u32(idx), {P.U64{0, 2} : P.U64})
    case False{}:
      P.U64.mul(P.U64.from_u32(idx), {P.U64{0, 4} : P.U64})

def loca_entry.if_32(cond: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 2} : P.U64}
    case False{}:
      {P.U64{0, 4} : P.U64}

def loca_entry.if_35(cond: Bool, +bytes: List<&2, U32>, +pos: P.U64) -> U32:
  match cond:
    case True{}:
      (read_be_u16(bytes, pos) * {2 : U32} : U32)
    case False{}:
      read_be_u32(bytes, pos)

def loca_entry.if_34(cond: Bool, +loc_fmt: U32, +bytes: List<&2, U32>, +pos: P.U64) -> U32:
  match cond:
    case True{}:
      SFNT_INVALID_OFFSET()
    case False{}:
      loca_entry.if_35(U32.is_eq(loc_fmt, {0 : U32}), bytes, pos)

def loca_entry.if_33(cond: Bool, +base: P.U64, +rel: P.U64, +bytes: List<&2, U32>, +need: P.U64, +loc_fmt: U32) -> U32:
  match cond:
    case True{}:
      SFNT_INVALID_OFFSET()
    case False{}:
      +pos = P.U64.add(base, rel)
      loca_entry.if_34((P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), pos), need)), loc_fmt, bytes, pos)

def loca_entry.if_30(cond: Bool, +loca_off: U32, +loc_fmt: U32, +idx: U32, +loca_len: U32, +bytes: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      SFNT_INVALID_OFFSET()
    case False{}:
      +base = P.U64.from_u32(loca_off)
      +rel = loca_entry.if_31(U32.is_eq(loc_fmt, {0 : U32}), idx)
      +need = loca_entry.if_32(U32.is_eq(loc_fmt, {0 : U32}))
      loca_entry.if_33(P.U64.is_gt(P.U64.add(rel, need), P.U64.from_u32(loca_len)), base, rel, bytes, need, loc_fmt)

def loca_entry(+bytes: List<&2, U32>, +loca_off: U32, +loca_len: U32, +loc_fmt: U32, +idx: U32) -> U32:
  loca_entry.if_30(U32.is_gt(idx, {65536 : U32}), loca_off, loc_fmt, idx, loca_len, bytes)

def glyph_range.if_39(cond: Bool, +glyf_off: U32, +start: U32, +end: U32) -> P.Tup3<U32, U32, Bool>:
  match cond:
    case True{}:
      P.Tup3{{0 : U32}, {0 : U32}, {False{} : Bool}}
    case False{}:
      P.Tup3{(glyf_off + start : U32), (end - start : U32), {True{} : Bool}}

def glyph_range.if_38(cond: Bool, +glyf_off: U32, +start: U32, +bytes: List<&2, U32>, +end: U32) -> P.Tup3<U32, U32, Bool>:
  match cond:
    case True{}:
      P.Tup3{{0 : U32}, {0 : U32}, {False{} : Bool}}
    case False{}:
      +abs_start = P.U64.add(P.U64.from_u32(glyf_off), P.U64.from_u32(start))
      glyph_range.if_39(P.U64.is_gt(abs_start, P.U64.from_u32(P.List.len_u32(U32, bytes))), glyf_off, start, end)

def glyph_range.if_37(cond: Bool, +glyf_off: U32, +end: U32, +bytes: List<&2, U32>, +start: U32) -> P.Tup3<U32, U32, Bool>:
  match cond:
    case True{}:
      P.Tup3{{0 : U32}, {0 : U32}, {False{} : Bool}}
    case False{}:
      +abs_end = P.U64.add(P.U64.from_u32(glyf_off), P.U64.from_u32(end))
      glyph_range.if_38(P.U64.is_gt(abs_end, P.U64.from_u32(P.List.len_u32(U32, bytes))), glyf_off, start, bytes, end)

def glyph_range.if_36(cond: Bool, +bytes: List<&2, U32>, +loca_off: U32, +loca_len: U32, +loc_fmt: U32, +gid: U32, +glyf_off: U32) -> P.Tup3<U32, U32, Bool>:
  match cond:
    case True{}:
      P.Tup3{{0 : U32}, {0 : U32}, {False{} : Bool}}
    case False{}:
      +start = loca_entry(bytes, loca_off, loca_len, loc_fmt, gid)
      +end = loca_entry(bytes, loca_off, loca_len, loc_fmt, (gid + {1 : U32} : U32))
      glyph_range.if_37(((U32.is_eq(start, SFNT_INVALID_OFFSET()) || U32.is_eq(end, SFNT_INVALID_OFFSET())) || U32.is_lt(end, start)), glyf_off, end, bytes, start)

def glyph_range(+bytes: List<&2, U32>, +loca_off: U32, +loca_len: U32, +loc_fmt: U32, +glyf_off: U32, +num_glyphs: U32, +gid: U32) -> P.Tup3<U32, U32, Bool>:
  glyph_range.if_36(U32.is_ge(gid, num_glyphs), bytes, loca_off, loca_len, loc_fmt, gid, glyf_off)

def kern_search_pairs.while_exit_41(+lo: U32, +hi: U32, +guard: U32, +pairs_off: P.U64, +bytes: List<&2, U32>, +key: U32) -> P.I64:
  {P.I64{0, 0} : P.I64}

@unsafe def kern_search_pairs.if_44(cond: Bool, +lo: U32, +mid: U32, +guard: U32, +hi: U32, +_fuel_40: Nat, +pairs_off: P.U64, +bytes: List<&2, U32>, +key: U32) -> P.I64:
  match cond:
    case True{}:
      +lo = (mid + {1 : U32} : U32)
      +guard = (guard + {1 : U32} : U32)
      kern_search_pairs.while_40(_fuel_40, (U32.is_lt(lo, hi) && U32.is_lt(guard, {64 : U32})), lo, hi, guard, pairs_off, bytes, key)
    case False{}:
      +hi = mid
      +guard = (guard + {1 : U32} : U32)
      kern_search_pairs.while_40(_fuel_40, (U32.is_lt(lo, hi) && U32.is_lt(guard, {64 : U32})), lo, hi, guard, pairs_off, bytes, key)

def kern_search_pairs.if_43(cond: Bool, +bytes: List<&2, U32>, +p: P.U64, +lk: U32, +key: U32, +lo: U32, +mid: U32, +hi: U32, +guard: U32, +_fuel_40: Nat, +pairs_off: P.U64) -> P.I64:
  match cond:
    case True{}:
      read_be_i16(bytes, P.U64.add(p, {P.U64{0, 4} : P.U64}))
    case False{}:
      kern_search_pairs.if_44(U32.is_lt(lk, key), lo, mid, guard, hi, _fuel_40, pairs_off, bytes, key)

def kern_search_pairs.if_42(cond: Bool, +lo: U32, +hi: U32, +guard: U32, +pairs_off: P.U64, +bytes: List<&2, U32>, +key: U32, +p: P.U64, +mid: U32, +_fuel_40: Nat) -> P.I64:
  match cond:
    case True{}:
      kern_search_pairs.while_exit_41(lo, hi, guard, pairs_off, bytes, key)
    case False{}:
      +lk = U32.or(U32.shln(read_be_u16(bytes, p), U32.to_nat({16 : U32})), read_be_u16(bytes, P.U64.add(p, {P.U64{0, 2} : P.U64})))
      kern_search_pairs.if_43(U32.is_eq(lk, key), bytes, p, lk, key, lo, mid, hi, guard, _fuel_40, pairs_off)

@unsafe def kern_search_pairs.while_40(_fuel_40: Nat, _cond: Bool, +lo: U32, +hi: U32, +guard: U32, +pairs_off: P.U64, +bytes: List<&2, U32>, +key: U32) -> P.I64:
  match _fuel_40 _cond:
    case 0n _:
      kern_search_pairs.while_exit_41(lo, hi, guard, pairs_off, bytes, key)
    case 1n+_ False{}:
      kern_search_pairs.while_exit_41(lo, hi, guard, pairs_off, bytes, key)
    case 1n+_fuel_40 True{}:
      +mid = (lo + ((hi - lo : U32) / {2 : U32} : U32) : U32)
      +p = P.U64.add(pairs_off, P.U64.mul(P.U64.from_u32(mid), {P.U64{0, 6} : P.U64}))
      kern_search_pairs.if_42((P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), p), {P.U64{0, 6} : P.U64})), lo, hi, guard, pairs_off, bytes, key, p, mid, _fuel_40)

def kern_search_pairs(+bytes: List<&2, U32>, +pairs_off: P.U64, +n_pairs: U32, +left_gid: U32, +right_gid: U32) -> P.I64:
  +key = U32.or(U32.shln(U32.and(left_gid, {65535 : U32}), U32.to_nat({16 : U32})), U32.and(right_gid, {65535 : U32}))
  +lo = {0 : U32}
  +hi = n_pairs
  +guard = {0 : U32}
  kern_search_pairs.while_40(U32.to_nat(65536), (U32.is_lt(lo, hi) && U32.is_lt(guard, {64 : U32})), lo, hi, guard, pairs_off, bytes, key)

def kern_adjust.while_exit_48(+t: U32, +n_tables: U32, +sub: P.U64, +bytes: List<&2, U32>, +left_gid: U32, +right_gid: U32) -> P.I64:
  {P.I64{0, 0} : P.I64}

@unsafe def kern_adjust.if_51(cond: Bool, +sub: P.U64, +sub_len: U32, +t: U32, +n_tables: U32, +_fuel_47: Nat, +bytes: List<&2, U32>, +left_gid: U32, +right_gid: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +sub = P.U64.add(sub, P.U64.from_u32(sub_len))
      +t = (t + {1 : U32} : U32)
      kern_adjust.while_47(_fuel_47, (U32.is_lt(t, n_tables) && U32.is_lt(t, {64 : U32})), t, n_tables, sub, bytes, left_gid, right_gid)

def kern_adjust.if_50(cond: Bool, +bytes: List<&2, U32>, +sub: P.U64, +left_gid: U32, +right_gid: U32, +sub_len: U32, +t: U32, +n_tables: U32, +_fuel_47: Nat) -> P.I64:
  match cond:
    case True{}:
      +n_pairs = read_be_u16(bytes, P.U64.add(sub, {P.U64{0, 6} : P.U64}))
      kern_search_pairs(bytes, P.U64.add(sub, {P.U64{0, 14} : P.U64}), n_pairs, left_gid, right_gid)
    case False{}:
      kern_adjust.if_51(U32.is_lt(sub_len, {6 : U32}), sub, sub_len, t, n_tables, _fuel_47, bytes, left_gid, right_gid)

def kern_adjust.if_49(cond: Bool, +bytes: List<&2, U32>, +sub: P.U64, +left_gid: U32, +right_gid: U32, +t: U32, +n_tables: U32, +_fuel_47: Nat) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +sub_len = read_be_u16(bytes, P.U64.add(sub, {P.U64{0, 2} : P.U64}))
      +coverage = read_be_u16(bytes, P.U64.add(sub, {P.U64{0, 4} : P.U64}))
      +format = U32.shrn(coverage, U32.to_nat({8 : U32}))
      kern_adjust.if_50((U32.is_eq(format, {0 : U32}) && P.U64.is_ge(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), sub), {P.U64{0, 14} : P.U64})), bytes, sub, left_gid, right_gid, sub_len, t, n_tables, _fuel_47)

@unsafe def kern_adjust.while_47(_fuel_47: Nat, _cond: Bool, +t: U32, +n_tables: U32, +sub: P.U64, +bytes: List<&2, U32>, +left_gid: U32, +right_gid: U32) -> P.I64:
  match _fuel_47 _cond:
    case 0n _:
      kern_adjust.while_exit_48(t, n_tables, sub, bytes, left_gid, right_gid)
    case 1n+_ False{}:
      kern_adjust.while_exit_48(t, n_tables, sub, bytes, left_gid, right_gid)
    case 1n+_fuel_47 True{}:
      kern_adjust.if_49((P.U64.is_ge(sub, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), sub), {P.U64{0, 6} : P.U64})), bytes, sub, left_gid, right_gid, t, n_tables, _fuel_47)

def kern_adjust.if_46(cond: Bool, +bytes: List<&2, U32>, +base: P.U64, +left_gid: U32, +right_gid: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +n_tables = read_be_u16(bytes, P.U64.add(base, {P.U64{0, 2} : P.U64}))
      +sub = P.U64.add(base, {P.U64{0, 4} : P.U64})
      +t = {0 : U32}
      kern_adjust.while_47(U32.to_nat(65536), (U32.is_lt(t, n_tables) && U32.is_lt(t, {64 : U32})), t, n_tables, sub, bytes, left_gid, right_gid)

def kern_adjust.if_45(cond: Bool, +bytes: List<&2, U32>, +base: P.U64, +left_gid: U32, +right_gid: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      kern_adjust.if_46(U32.is_ne(read_be_u16(bytes, base), {0 : U32}), bytes, base, left_gid, right_gid)

def kern_adjust(+bytes: List<&2, U32>, +kern_off: U32, +left_gid: U32, +right_gid: U32) -> P.I64:
  +base = P.U64.from_u32(kern_off)
  kern_adjust.if_45((P.U64.is_ge(base, P.U64.from_u32(P.List.len_u32(U32, bytes))) || P.U64.is_lt(P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), base), {P.U64{0, 4} : P.U64})), bytes, base, left_gid, right_gid)
