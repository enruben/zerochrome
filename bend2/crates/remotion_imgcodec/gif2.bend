import Base
import ../../rt/prim.bend as P

type GifInfo is Data:
  GifInfo{width: U32, height: U32, global_color_table: Bool, color_table_entries: U32, background_index: U32, version89: Bool, valid: Bool}

def GifInfo.get_width(s: GifInfo) -> U32:
  match s:
    case GifInfo{width, _, _, _, _, _, _}:
      width

def GifInfo.get_height(s: GifInfo) -> U32:
  match s:
    case GifInfo{_, height, _, _, _, _, _}:
      height

def GifInfo.get_global_color_table(s: GifInfo) -> Bool:
  match s:
    case GifInfo{_, _, global_color_table, _, _, _, _}:
      global_color_table

def GifInfo.get_color_table_entries(s: GifInfo) -> U32:
  match s:
    case GifInfo{_, _, _, color_table_entries, _, _, _}:
      color_table_entries

def GifInfo.get_background_index(s: GifInfo) -> U32:
  match s:
    case GifInfo{_, _, _, _, background_index, _, _}:
      background_index

def GifInfo.get_version89(s: GifInfo) -> Bool:
  match s:
    case GifInfo{_, _, _, _, _, version89, _}:
      version89

def GifInfo.get_valid(s: GifInfo) -> Bool:
  match s:
    case GifInfo{_, _, _, _, _, _, valid}:
      valid

type GifFrameMeta is Data:
  GifFrameMeta{delay_cs: P.I32, disposal: U32, transparent_index: P.I32, left: U32, top: U32, w: U32, h: U32}

def GifFrameMeta.get_delay_cs(s: GifFrameMeta) -> P.I32:
  match s:
    case GifFrameMeta{delay_cs, _, _, _, _, _, _}:
      delay_cs

def GifFrameMeta.get_disposal(s: GifFrameMeta) -> U32:
  match s:
    case GifFrameMeta{_, disposal, _, _, _, _, _}:
      disposal

def GifFrameMeta.get_transparent_index(s: GifFrameMeta) -> P.I32:
  match s:
    case GifFrameMeta{_, _, transparent_index, _, _, _, _}:
      transparent_index

def GifFrameMeta.get_left(s: GifFrameMeta) -> U32:
  match s:
    case GifFrameMeta{_, _, _, left, _, _, _}:
      left

def GifFrameMeta.get_top(s: GifFrameMeta) -> U32:
  match s:
    case GifFrameMeta{_, _, _, _, top, _, _}:
      top

def GifFrameMeta.get_w(s: GifFrameMeta) -> U32:
  match s:
    case GifFrameMeta{_, _, _, _, _, w, _}:
      w

def GifFrameMeta.get_h(s: GifFrameMeta) -> U32:
  match s:
    case GifFrameMeta{_, _, _, _, _, _, h}:
      h

type GifDecodeResult is Data:
  GifDecodeResult{frames: P.U64, width: U32, height: U32, total_delay_cs: P.I64, ok: Bool}

def GifDecodeResult.get_frames(s: GifDecodeResult) -> P.U64:
  match s:
    case GifDecodeResult{frames, _, _, _, _}:
      frames

def GifDecodeResult.get_width(s: GifDecodeResult) -> U32:
  match s:
    case GifDecodeResult{_, width, _, _, _}:
      width

def GifDecodeResult.get_height(s: GifDecodeResult) -> U32:
  match s:
    case GifDecodeResult{_, _, height, _, _}:
      height

def GifDecodeResult.get_total_delay_cs(s: GifDecodeResult) -> P.I64:
  match s:
    case GifDecodeResult{_, _, _, total_delay_cs, _}:
      total_delay_cs

def GifDecodeResult.get_ok(s: GifDecodeResult) -> Bool:
  match s:
    case GifDecodeResult{_, _, _, _, ok}:
      ok

type LzwResult is Data:
  LzwResult{written: P.U64, ok: Bool}

def LzwResult.get_written(s: LzwResult) -> P.U64:
  match s:
    case LzwResult{written, _}:
      written

def LzwResult.get_ok(s: LzwResult) -> Bool:
  match s:
    case LzwResult{_, ok}:
      ok

type NextPos is Data:
  NextPos{pos: P.U64, ok: Bool}

def NextPos.get_pos(s: NextPos) -> P.U64:
  match s:
    case NextPos{pos, _}:
      pos

def NextPos.get_ok(s: NextPos) -> Bool:
  match s:
    case NextPos{_, ok}:
      ok

type SubBlocks is Data:
  SubBlocks{pos: P.U64, len: P.U64, ok: Bool}

def SubBlocks.get_pos(s: SubBlocks) -> P.U64:
  match s:
    case SubBlocks{pos, _, _}:
      pos

def SubBlocks.get_len(s: SubBlocks) -> P.U64:
  match s:
    case SubBlocks{_, len, _}:
      len

def SubBlocks.get_ok(s: SubBlocks) -> Bool:
  match s:
    case SubBlocks{_, _, ok}:
      ok

type ImgDesc is Data:
  ImgDesc{left: U32, top: U32, w: U32, h: U32, packed: U32, pos: P.U64, ok: Bool}

def ImgDesc.get_left(s: ImgDesc) -> U32:
  match s:
    case ImgDesc{left, _, _, _, _, _, _}:
      left

def ImgDesc.get_top(s: ImgDesc) -> U32:
  match s:
    case ImgDesc{_, top, _, _, _, _, _}:
      top

def ImgDesc.get_w(s: ImgDesc) -> U32:
  match s:
    case ImgDesc{_, _, w, _, _, _, _}:
      w

def ImgDesc.get_h(s: ImgDesc) -> U32:
  match s:
    case ImgDesc{_, _, _, h, _, _, _}:
      h

def ImgDesc.get_packed(s: ImgDesc) -> U32:
  match s:
    case ImgDesc{_, _, _, _, packed, _, _}:
      packed

def ImgDesc.get_pos(s: ImgDesc) -> P.U64:
  match s:
    case ImgDesc{_, _, _, _, _, pos, _}:
      pos

def ImgDesc.get_ok(s: ImgDesc) -> Bool:
  match s:
    case ImgDesc{_, _, _, _, _, _, ok}:
      ok

type GceState is Data:
  GceState{pos: P.U64, delay: P.I32, disposal: U32, transparent: P.I32, ok: Bool}

def GceState.get_pos(s: GceState) -> P.U64:
  match s:
    case GceState{pos, _, _, _, _}:
      pos

def GceState.get_delay(s: GceState) -> P.I32:
  match s:
    case GceState{_, delay, _, _, _}:
      delay

def GceState.get_disposal(s: GceState) -> U32:
  match s:
    case GceState{_, _, disposal, _, _}:
      disposal

def GceState.get_transparent(s: GceState) -> P.I32:
  match s:
    case GceState{_, _, _, transparent, _}:
      transparent

def GceState.get_ok(s: GceState) -> Bool:
  match s:
    case GceState{_, _, _, _, ok}:
      ok

type FramePrep is Data:
  FramePrep{pos: P.U64, entries: P.U64, ok: Bool}

def FramePrep.get_pos(s: FramePrep) -> P.U64:
  match s:
    case FramePrep{pos, _, _}:
      pos

def FramePrep.get_entries(s: FramePrep) -> P.U64:
  match s:
    case FramePrep{_, entries, _}:
      entries

def FramePrep.get_ok(s: FramePrep) -> Bool:
  match s:
    case FramePrep{_, _, ok}:
      ok

type ExtResult is Data:
  ExtResult{pos: P.U64, is_gce: Bool, delay: P.I32, disposal: U32, transparent: P.I32, ok: Bool}

def ExtResult.get_pos(s: ExtResult) -> P.U64:
  match s:
    case ExtResult{pos, _, _, _, _, _}:
      pos

def ExtResult.get_is_gce(s: ExtResult) -> Bool:
  match s:
    case ExtResult{_, is_gce, _, _, _, _}:
      is_gce

def ExtResult.get_delay(s: ExtResult) -> P.I32:
  match s:
    case ExtResult{_, _, delay, _, _, _}:
      delay

def ExtResult.get_disposal(s: ExtResult) -> U32:
  match s:
    case ExtResult{_, _, _, disposal, _, _}:
      disposal

def ExtResult.get_transparent(s: ExtResult) -> P.I32:
  match s:
    case ExtResult{_, _, _, _, transparent, _}:
      transparent

def ExtResult.get_ok(s: ExtResult) -> Bool:
  match s:
    case ExtResult{_, _, _, _, _, ok}:
      ok

type GifRunOut is Data:
  GifRunOut{frames: P.U64, total_delay: P.I64, ok: Bool}

def GifRunOut.get_frames(s: GifRunOut) -> P.U64:
  match s:
    case GifRunOut{frames, _, _}:
      frames

def GifRunOut.get_total_delay(s: GifRunOut) -> P.I64:
  match s:
    case GifRunOut{_, total_delay, _}:
      total_delay

def GifRunOut.get_ok(s: GifRunOut) -> Bool:
  match s:
    case GifRunOut{_, _, ok}:
      ok

type LzwState is Data:
  LzwState{min_code: U32, clear: P.I32, end: P.I32, next_code: P.I32, code_width: U32, prev_code: P.I32, bitpos: P.U64, written: P.U64, done: Bool, err: Bool}

def LzwState.get_min_code(s: LzwState) -> U32:
  match s:
    case LzwState{min_code, _, _, _, _, _, _, _, _, _}:
      min_code

def LzwState.get_clear(s: LzwState) -> P.I32:
  match s:
    case LzwState{_, clear, _, _, _, _, _, _, _, _}:
      clear

def LzwState.get_end(s: LzwState) -> P.I32:
  match s:
    case LzwState{_, _, end, _, _, _, _, _, _, _}:
      end

def LzwState.get_next_code(s: LzwState) -> P.I32:
  match s:
    case LzwState{_, _, _, next_code, _, _, _, _, _, _}:
      next_code

def LzwState.get_code_width(s: LzwState) -> U32:
  match s:
    case LzwState{_, _, _, _, code_width, _, _, _, _, _}:
      code_width

def LzwState.get_prev_code(s: LzwState) -> P.I32:
  match s:
    case LzwState{_, _, _, _, _, prev_code, _, _, _, _}:
      prev_code

def LzwState.get_bitpos(s: LzwState) -> P.U64:
  match s:
    case LzwState{_, _, _, _, _, _, bitpos, _, _, _}:
      bitpos

def LzwState.get_written(s: LzwState) -> P.U64:
  match s:
    case LzwState{_, _, _, _, _, _, _, written, _, _}:
      written

def LzwState.get_done(s: LzwState) -> Bool:
  match s:
    case LzwState{_, _, _, _, _, _, _, _, done, _}:
      done

def LzwState.get_err(s: LzwState) -> Bool:
  match s:
    case LzwState{_, _, _, _, _, _, _, _, _, err}:
      err

def INTERLACE_START() -> List<&2, U32>:
  {Con{{0 : U32}, Con{{4 : U32}, Con{{2 : U32}, Con{{1 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def INTERLACE_STEP() -> List<&2, U32>:
  {Con{{8 : U32}, Con{{8 : U32}, Con{{4 : U32}, Con{{2 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}

def read_u16_le.if_1(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({8 : U32})))

def read_u16_le(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_u16_le.if_1(P.U64.is_ge(P.U64.add(off, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def gif_skip_subblocks.while_exit_3(+p: P.U64, +src: List<&2, U32>, +guard: P.U64) -> NextPos:
  {NextPos{p, {False{} : Bool}} : NextPos}

@unsafe def gif_skip_subblocks.if_5(cond: Bool, +src: List<&2, U32>, +p: P.U64, +sz: P.U64, +guard: P.U64, +_fuel_2: Nat) -> NextPos:
  match cond:
    case True{}:
      {NextPos{P.U64.from_u32(P.List.len_u32(U32, src)), {False{} : Bool}} : NextPos}
    case False{}:
      +p = P.U64.add(p, sz)
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_skip_subblocks.while_2(_fuel_2, (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), p, src, guard)

def gif_skip_subblocks.if_4(cond: Bool, +p: P.U64, +sz: P.U64, +src: List<&2, U32>, +guard: P.U64, +_fuel_2: Nat) -> NextPos:
  match cond:
    case True{}:
      {NextPos{p, {True{} : Bool}} : NextPos}
    case False{}:
      gif_skip_subblocks.if_5(P.U64.is_gt(sz, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, src)), p)), src, p, sz, guard, _fuel_2)

@unsafe def gif_skip_subblocks.while_2(_fuel_2: Nat, _cond: Bool, +p: P.U64, +src: List<&2, U32>, +guard: P.U64) -> NextPos:
  match _fuel_2 _cond:
    case 0n _:
      gif_skip_subblocks.while_exit_3(p, src, guard)
    case 1n+_ False{}:
      gif_skip_subblocks.while_exit_3(p, src, guard)
    case 1n+_fuel_2 True{}:
      +sz = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(p)))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      gif_skip_subblocks.if_4(P.U64.is_eq(sz, {P.U64{0, 0} : P.U64}), p, sz, src, guard, _fuel_2)

def gif_skip_subblocks(+src: List<&2, U32>, +pos: P.U64) -> NextPos:
  +p = pos
  +guard = {P.U64{0, 0} : P.U64}
  gif_skip_subblocks.while_2(U32.to_nat(65536), (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), p, src, guard)

def gif_collect_subblocks.while_exit_7(+p: P.U64, +src: List<&2, U32>, +guard: P.U64, +len: P.U64, +dst: List<&2, U32>) -> SubBlocks:
  {SubBlocks{p, len, {False{} : Bool}} : SubBlocks}

@unsafe def gif_collect_subblocks.while_exit_11(+i: P.U64, +sz: P.U64, +dst: List<&2, U32>, +len: P.U64, +src: List<&2, U32>, +p: P.U64, +guard: P.U64, +_fuel_6: Nat) -> SubBlocks:
  +len = P.U64.add(len, sz)
  +p = P.U64.add(p, sz)
  +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
  gif_collect_subblocks.while_6(_fuel_6, (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), p, src, guard, len, dst)

def gif_collect_subblocks.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +sz: P.U64, +dst: List<&2, U32>, +len: P.U64, +src: List<&2, U32>, +p: P.U64, +guard: P.U64, +_fuel_6: Nat) -> SubBlocks:
  match _fuel_10 _cond:
    case 0n _:
      gif_collect_subblocks.while_exit_11(i, sz, dst, len, src, p, guard, _fuel_6)
    case 1n+_ False{}:
      gif_collect_subblocks.while_exit_11(i, sz, dst, len, src, p, guard, _fuel_6)
    case 1n+_fuel_10 True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(len, i))), P.List.get_u32(src, P.U64.to_u32(P.U64.add(p, i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gif_collect_subblocks.while_10(_fuel_10, P.U64.is_lt(i, sz), i, sz, dst, len, src, p, guard, _fuel_6)

def gif_collect_subblocks.if_9(cond: Bool, +src: List<&2, U32>, +len: P.U64, +sz: P.U64, +dst: List<&2, U32>, +p: P.U64, +guard: P.U64, +_fuel_6: Nat) -> SubBlocks:
  match cond:
    case True{}:
      {SubBlocks{P.U64.from_u32(P.List.len_u32(U32, src)), len, {False{} : Bool}} : SubBlocks}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      gif_collect_subblocks.while_10(U32.to_nat(65536), P.U64.is_lt(i, sz), i, sz, dst, len, src, p, guard, _fuel_6)

def gif_collect_subblocks.if_8(cond: Bool, +p: P.U64, +len: P.U64, +sz: P.U64, +src: List<&2, U32>, +dst: List<&2, U32>, +guard: P.U64, +_fuel_6: Nat) -> SubBlocks:
  match cond:
    case True{}:
      {SubBlocks{p, len, {True{} : Bool}} : SubBlocks}
    case False{}:
      gif_collect_subblocks.if_9((P.U64.is_gt(sz, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, src)), p)) || P.U64.is_gt(sz, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, dst)), len))), src, len, sz, dst, p, guard, _fuel_6)

@unsafe def gif_collect_subblocks.while_6(_fuel_6: Nat, _cond: Bool, +p: P.U64, +src: List<&2, U32>, +guard: P.U64, +len: P.U64, +dst: List<&2, U32>) -> SubBlocks:
  match _fuel_6 _cond:
    case 0n _:
      gif_collect_subblocks.while_exit_7(p, src, guard, len, dst)
    case 1n+_ False{}:
      gif_collect_subblocks.while_exit_7(p, src, guard, len, dst)
    case 1n+_fuel_6 True{}:
      +sz = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(p)))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      gif_collect_subblocks.if_8(P.U64.is_eq(sz, {P.U64{0, 0} : P.U64}), p, len, sz, src, dst, guard, _fuel_6)

def gif_collect_subblocks(+src: List<&2, U32>, +pos: P.U64, +dst: List<&2, U32>) -> SubBlocks:
  +p = pos
  +len = {P.U64{0, 0} : P.U64}
  +guard = {P.U64{0, 0} : P.U64}
  gif_collect_subblocks.while_6(U32.to_nat(65536), (P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), p, src, guard, len, dst)

def get_gif_info.if_16(cond: Bool, +fail: GifInfo, +width: U32, +height: U32, +gct: Bool, +entries: U32, +src: List<&2, U32>) -> GifInfo:
  match cond:
    case True{}:
      fail
    case False{}:
      {GifInfo{width, height, gct, entries, P.List.get_u32(src, {11 : U32}), U32.is_eq(P.List.get_u32(src, {4 : U32}), {57 : U32}), {True{} : Bool}} : GifInfo}

def get_gif_info.if_15(cond: Bool, +fail: GifInfo, +src: List<&2, U32>, +width: U32, +height: U32) -> GifInfo:
  match cond:
    case True{}:
      fail
    case False{}:
      +packed = P.List.get_u32(src, {10 : U32})
      +gct = U32.is_ne(U32.and(packed, {128 : U32}), {0 : U32})
      +entries = U32.shln({1 : U32}, U32.to_nat((U32.and(packed, {7 : U32}) + {1 : U32} : U32)))
      get_gif_info.if_16((gct && P.U64.is_gt(P.U64.add({P.U64{0, 13} : P.U64}, P.U64.mul(P.U64.from_u32(entries), {P.U64{0, 3} : P.U64})), P.U64.from_u32(P.List.len_u32(U32, src)))), fail, width, height, gct, entries, src)

def get_gif_info.if_14(cond: Bool, +fail: GifInfo, +src: List<&2, U32>) -> GifInfo:
  match cond:
    case True{}:
      fail
    case False{}:
      +width = read_u16_le(src, {P.U64{0, 6} : P.U64})
      +height = read_u16_le(src, {P.U64{0, 8} : P.U64})
      get_gif_info.if_15(((U32.is_eq(width, {0 : U32}) || U32.is_eq(height, {0 : U32})) || P.U64.is_gt(P.U64.mul(P.U64.from_u32(width), P.U64.from_u32(height)), {P.U64{0, 67108864} : P.U64})), fail, src, width, height)

def get_gif_info.if_13(cond: Bool, +fail: GifInfo, +src: List<&2, U32>) -> GifInfo:
  match cond:
    case True{}:
      fail
    case False{}:
      get_gif_info.if_14((U32.is_ne(P.List.get_u32(src, {4 : U32}), {55 : U32}) && U32.is_ne(P.List.get_u32(src, {4 : U32}), {57 : U32})), fail, src)

def get_gif_info.if_12(cond: Bool, +fail: GifInfo, +src: List<&2, U32>) -> GifInfo:
  match cond:
    case True{}:
      fail
    case False{}:
      get_gif_info.if_13(((((U32.is_ne(P.List.get_u32(src, {0 : U32}), {71 : U32}) || U32.is_ne(P.List.get_u32(src, {1 : U32}), {73 : U32})) || U32.is_ne(P.List.get_u32(src, {2 : U32}), {70 : U32})) || U32.is_ne(P.List.get_u32(src, {3 : U32}), {56 : U32})) || U32.is_ne(P.List.get_u32(src, {5 : U32}), {97 : U32})), fail, src)

def get_gif_info(+src: List<&2, U32>) -> GifInfo:
  +fail = {GifInfo{{0 : U32}, {0 : U32}, {False{} : Bool}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}} : GifInfo}
  get_gif_info.if_12(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), {P.U64{0, 13} : P.U64}), fail, src)

def gif_skip_gct.if_19(cond: Bool, +pos: P.U64, +sz: P.U64) -> NextPos:
  match cond:
    case True{}:
      {NextPos{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : NextPos}
    case False{}:
      +pos = P.U64.add(pos, sz)
      {NextPos{pos, {True{} : Bool}} : NextPos}

def gif_skip_gct.if_18(cond: Bool, +packed: U32, +src: List<&2, U32>, +pos: P.U64) -> NextPos:
  match cond:
    case True{}:
      +entries = U32.shln({1 : U32}, U32.to_nat((U32.and(packed, {7 : U32}) + {1 : U32} : U32)))
      +sz = P.U64.mul(P.U64.from_u32(entries), {P.U64{0, 3} : P.U64})
      gif_skip_gct.if_19(P.U64.is_gt(sz, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, src)), pos)), pos, sz)
    case False{}:
      {NextPos{pos, {True{} : Bool}} : NextPos}

def gif_skip_gct.if_17(cond: Bool, +src: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : NextPos}
    case False{}:
      +packed = P.List.get_u32(src, {10 : U32})
      +pos = {P.U64{0, 13} : P.U64}
      gif_skip_gct.if_18(U32.is_ne(U32.and(packed, {128 : U32}), {0 : U32}), packed, src, pos)

def gif_skip_gct(+src: List<&2, U32>) -> NextPos:
  gif_skip_gct.if_17(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), {P.U64{0, 13} : P.U64}), src)

def gif_count_image.if_23(cond: Bool, +p: P.U64, +src: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{p, {False{} : Bool}} : NextPos}
    case False{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +sk = gif_skip_subblocks(src, p)
      {NextPos{NextPos.get_pos(sk), NextPos.get_ok(sk)} : NextPos}

def gif_count_image.if_22(cond: Bool, +pos: P.U64, +p: P.U64, +sz: P.U64, +src: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{pos, {False{} : Bool}} : NextPos}
    case False{}:
      +p = P.U64.add(p, sz)
      gif_count_image.if_23(P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, src))), p, src)

def gif_count_image.if_24(cond: Bool, +p: P.U64, +src: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{p, {False{} : Bool}} : NextPos}
    case False{}:
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +sk = gif_skip_subblocks(src, p)
      {NextPos{NextPos.get_pos(sk), NextPos.get_ok(sk)} : NextPos}

def gif_count_image.if_21(cond: Bool, +ipacked: U32, +src: List<&2, U32>, +p: P.U64, +pos: P.U64) -> NextPos:
  match cond:
    case True{}:
      +entries = U32.shln({1 : U32}, U32.to_nat((U32.and(ipacked, {7 : U32}) + {1 : U32} : U32)))
      +sz = P.U64.mul(P.U64.from_u32(entries), {P.U64{0, 3} : P.U64})
      gif_count_image.if_22(P.U64.is_gt(sz, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, src)), p)), pos, p, sz, src)
    case False{}:
      gif_count_image.if_24(P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, src))), p, src)

def gif_count_image.if_20(cond: Bool, +pos: P.U64, +src: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{pos, {False{} : Bool}} : NextPos}
    case False{}:
      +ipacked = P.List.get_u32(src, P.U64.to_u32(P.U64.add(pos, {P.U64{0, 9} : P.U64})))
      +p = P.U64.add(pos, {P.U64{0, 10} : P.U64})
      gif_count_image.if_21(U32.is_ne(U32.and(ipacked, {128 : U32}), {0 : U32}), ipacked, src, p, pos)

def gif_count_image(+src: List<&2, U32>, +pos: P.U64) -> NextPos:
  gif_count_image.if_20(P.U64.is_gt(P.U64.add(pos, {P.U64{0, 10} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), pos, src)

def gif_count_frames.while_exit_27(+pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +count: U32) -> U32:
  count

@unsafe def gif_count_frames.if_30(cond: Bool, +pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +count: U32, +_fuel_26: Nat) -> U32:
  match cond:
    case True{}:
      gif_count_frames.while_exit_27(pos, src, guard, count)
    case False{}:
      +sk = gif_skip_subblocks(src, P.U64.add(pos, {P.U64{0, 2} : P.U64}))
      +pos = NextPos.get_pos(sk)
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_count_frames.while_26(_fuel_26, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, guard, count)

@unsafe def gif_count_frames.if_32(cond: Bool, +pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +count: U32, +ni: NextPos, +_fuel_26: Nat) -> U32:
  match cond:
    case True{}:
      gif_count_frames.while_exit_27(pos, src, guard, count)
    case False{}:
      +count = (count + {1 : U32} : U32)
      +pos = NextPos.get_pos(ni)
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_count_frames.while_26(_fuel_26, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, guard, count)

@unsafe def gif_count_frames.if_31(cond: Bool, +src: List<&2, U32>, +pos: P.U64, +guard: P.U64, +count: U32, +_fuel_26: Nat) -> U32:
  match cond:
    case True{}:
      +ni = gif_count_image(src, pos)
      gif_count_frames.if_32(Bool.not(NextPos.get_ok(ni)), pos, src, guard, count, ni, _fuel_26)
    case False{}:
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_count_frames.while_26(_fuel_26, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, guard, count)

def gif_count_frames.if_29(cond: Bool, +pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +count: U32, +_fuel_26: Nat, +b: U32) -> U32:
  match cond:
    case True{}:
      gif_count_frames.if_30(P.U64.is_ge(P.U64.add(pos, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), pos, src, guard, count, _fuel_26)
    case False{}:
      gif_count_frames.if_31(U32.is_eq(b, {44 : U32}), src, pos, guard, count, _fuel_26)

def gif_count_frames.if_28(cond: Bool, +pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +count: U32, +b: U32, +_fuel_26: Nat) -> U32:
  match cond:
    case True{}:
      gif_count_frames.while_exit_27(pos, src, guard, count)
    case False{}:
      gif_count_frames.if_29(U32.is_eq(b, {33 : U32}), pos, src, guard, count, _fuel_26, b)

@unsafe def gif_count_frames.while_26(_fuel_26: Nat, _cond: Bool, +pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +count: U32) -> U32:
  match _fuel_26 _cond:
    case 0n _:
      gif_count_frames.while_exit_27(pos, src, guard, count)
    case 1n+_ False{}:
      gif_count_frames.while_exit_27(pos, src, guard, count)
    case 1n+_fuel_26 True{}:
      +b = P.List.get_u32(src, P.U64.to_u32(pos))
      gif_count_frames.if_28(U32.is_eq(b, {59 : U32}), pos, src, guard, count, b, _fuel_26)

def gif_count_frames.if_25(cond: Bool, +g0: NextPos, +src: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +pos = NextPos.get_pos(g0)
      +count = {0 : U32}
      +guard = {P.U64{0, 0} : P.U64}
      gif_count_frames.while_26(U32.to_nat(65536), (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, guard, count)

def gif_count_frames(+src: List<&2, U32>) -> U32:
  +g0 = gif_skip_gct(src)
  gif_count_frames.if_25(Bool.not(NextPos.get_ok(g0)), g0, src)

def lzw_init_tables.while_exit_37(+c: P.U64, +clear: P.I32, +suffix: List<&2, U32>, +first_ch: List<&2, U32>) -> Bool:
  {True{} : Bool}

def lzw_init_tables.while_36(_fuel_36: Nat, _cond: Bool, +c: P.U64, +clear: P.I32, +suffix: List<&2, U32>, +first_ch: List<&2, U32>) -> Bool:
  match _fuel_36 _cond:
    case 0n _:
      lzw_init_tables.while_exit_37(c, clear, suffix, first_ch)
    case 1n+_ False{}:
      lzw_init_tables.while_exit_37(c, clear, suffix, first_ch)
    case 1n+_fuel_36 True{}:
      +suffix = P.List.set_at(U32, suffix, U32.to_nat(P.U64.to_u32(c)), P.U64.to_u32(c))
      +first_ch = P.List.set_at(U32, first_ch, U32.to_nat(P.U64.to_u32(c)), P.U64.to_u32(c))
      +c = P.U64.add(c, {P.U64{0, 1} : P.U64})
      lzw_init_tables.while_36(_fuel_36, P.U64.is_lt(c, P.I64.to_u64(P.I64.from_i32(clear))), c, clear, suffix, first_ch)

def lzw_init_tables.while_exit_35(+i: P.U64, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +clear: P.I32) -> Bool:
  +c = {P.U64{0, 0} : P.U64}
  lzw_init_tables.while_36(U32.to_nat(65536), P.U64.is_lt(c, P.I64.to_u64(P.I64.from_i32(clear))), c, clear, suffix, first_ch)

def lzw_init_tables.while_34(_fuel_34: Nat, _cond: Bool, +i: P.U64, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +clear: P.I32) -> Bool:
  match _fuel_34 _cond:
    case 0n _:
      lzw_init_tables.while_exit_35(i, prefix, suffix, first_ch, clear)
    case 1n+_ False{}:
      lzw_init_tables.while_exit_35(i, prefix, suffix, first_ch, clear)
    case 1n+_fuel_34 True{}:
      +prefix = P.List.set_at(U32, prefix, U32.to_nat(P.U64.to_u32(i)), {65535 : U32})
      +suffix = P.List.set_at(U32, suffix, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +first_ch = P.List.set_at(U32, first_ch, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      lzw_init_tables.while_34(_fuel_34, P.U64.is_lt(i, {P.U64{0, 4096} : P.U64}), i, prefix, suffix, first_ch, clear)

def lzw_init_tables.if_33(cond: Bool, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +clear: P.I32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      lzw_init_tables.while_34(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 4096} : P.U64}), i, prefix, suffix, first_ch, clear)

def lzw_init_tables(+clear: P.I32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>) -> Bool:
  lzw_init_tables.if_33(((((P.I32.is_le(clear, P.I32.from_u32(0)) || P.I32.is_gt(clear, P.I32.from_u32(256))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, prefix)), {P.U64{0, 4096} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, suffix)), {P.U64{0, 4096} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, first_ch)), {P.U64{0, 4096} : P.U64})), prefix, suffix, first_ch, clear)

def lzw_peek_bits.while_exit_39(+i: U32, +width: U32, +bitpos: P.U64, +dlen: P.U64, +data: List<&2, U32>, +val: U32) -> U32:
  val

@unsafe def lzw_peek_bits.if_40(cond: Bool, +data: List<&2, U32>, +bp: P.U64, +val: U32, +i: U32, +width: U32, +_fuel_38: Nat, +bitpos: P.U64, +dlen: P.U64) -> U32:
  match cond:
    case True{}:
      +byte = P.List.get_u32(data, P.U64.to_u32(P.U64.div(bp, {P.U64{0, 8} : P.U64})))
      +bit = U32.and(U32.shrn(byte, U32.to_nat(P.U64.to_u32(P.U64.mod(bp, {P.U64{0, 8} : P.U64})))), {1 : U32})
      +val = U32.or(val, U32.shln(bit, U32.to_nat(i)))
      +i = (i + {1 : U32} : U32)
      lzw_peek_bits.while_38(_fuel_38, U32.is_lt(i, width), i, width, bitpos, dlen, data, val)
    case False{}:
      +i = (i + {1 : U32} : U32)
      lzw_peek_bits.while_38(_fuel_38, U32.is_lt(i, width), i, width, bitpos, dlen, data, val)

@unsafe def lzw_peek_bits.while_38(_fuel_38: Nat, _cond: Bool, +i: U32, +width: U32, +bitpos: P.U64, +dlen: P.U64, +data: List<&2, U32>, +val: U32) -> U32:
  match _fuel_38 _cond:
    case 0n _:
      lzw_peek_bits.while_exit_39(i, width, bitpos, dlen, data, val)
    case 1n+_ False{}:
      lzw_peek_bits.while_exit_39(i, width, bitpos, dlen, data, val)
    case 1n+_fuel_38 True{}:
      +bp = P.U64.add(bitpos, P.U64.from_u32(i))
      lzw_peek_bits.if_40(P.U64.is_lt(P.U64.div(bp, {P.U64{0, 8} : P.U64}), dlen), data, bp, val, i, width, _fuel_38, bitpos, dlen)

def lzw_peek_bits(+data: List<&2, U32>, +dlen: P.U64, +bitpos: P.U64, +width: U32) -> U32:
  +val = {0 : U32}
  +i = {0 : U32}
  lzw_peek_bits.while_38(U32.to_nat(65536), U32.is_lt(i, width), i, width, bitpos, dlen, data, val)

def lzw_reset(+st: LzwState) -> Unit:
  Unit{}

def lzw_expand.if_46(cond: Bool, +stack_len: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      P.I32.from_u32(P.U64.to_u32(stack_len))

def lzw_expand.while_exit_45(+cur: P.I32, +steps: U32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +stack_len: P.U64, +stack: List<&2, U32>) -> P.I32:
  lzw_expand.if_46(P.I32.is_ge(cur, P.I32.from_u32(0)), stack_len)

@unsafe def lzw_expand.if_48(cond: Bool, +cur: P.I32, +steps: U32, +_fuel_44: Nat, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +stack_len: P.U64, +stack: List<&2, U32>, +p: U32) -> P.I32:
  match cond:
    case True{}:
      +cur = P.I32.neg(P.I32.from_u32(1))
      +steps = (steps + {1 : U32} : U32)
      lzw_expand.while_44(_fuel_44, (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(steps, {4096 : U32})), cur, steps, prefix, suffix, stack_len, stack)
    case False{}:
      +cur = P.I32.from_u32(p)
      +steps = (steps + {1 : U32} : U32)
      lzw_expand.while_44(_fuel_44, (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(steps, {4096 : U32})), cur, steps, prefix, suffix, stack_len, stack)

def lzw_expand.if_47(cond: Bool, +stack: List<&2, U32>, +stack_len: P.U64, +suffix: List<&2, U32>, +idx: P.U64, +prefix: List<&2, U32>, +cur: P.I32, +steps: U32, +_fuel_44: Nat) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +stack = P.List.set_at(U32, stack, U32.to_nat(P.U64.to_u32(stack_len)), P.List.get_u32(suffix, P.U64.to_u32(idx)))
      +stack_len = P.U64.add(stack_len, {P.U64{0, 1} : P.U64})
      +p = P.List.get_u32(prefix, P.U64.to_u32(idx))
      lzw_expand.if_48(U32.is_eq(p, {65535 : U32}), cur, steps, _fuel_44, prefix, suffix, stack_len, stack, p)

@unsafe def lzw_expand.while_44(_fuel_44: Nat, _cond: Bool, +cur: P.I32, +steps: U32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +stack_len: P.U64, +stack: List<&2, U32>) -> P.I32:
  match _fuel_44 _cond:
    case 0n _:
      lzw_expand.while_exit_45(cur, steps, prefix, suffix, stack_len, stack)
    case 1n+_ False{}:
      lzw_expand.while_exit_45(cur, steps, prefix, suffix, stack_len, stack)
    case 1n+_fuel_44 True{}:
      +idx = P.I64.to_u64(P.I64.from_i32(cur))
      lzw_expand.if_47(((P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(U32, prefix))) || P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(U32, suffix)))) || P.U64.is_ge(stack_len, P.U64.from_u32(P.List.len_u32(U32, stack)))), stack, stack_len, suffix, idx, prefix, cur, steps, _fuel_44)

def lzw_expand.if_43(cond: Bool, +stack: List<&2, U32>, +stack_len: P.U64, +first_ch: List<&2, U32>, +pidx: P.U64, +cur: P.I32, +st: LzwState, +prefix: List<&2, U32>, +suffix: List<&2, U32>) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +stack = P.List.set_at(U32, stack, U32.to_nat(P.U64.to_u32(stack_len)), P.List.get_u32(first_ch, P.U64.to_u32(pidx)))
      +stack_len = P.U64.add(stack_len, {P.U64{0, 1} : P.U64})
      +cur = LzwState.get_prev_code(st)
      +steps = {0 : U32}
      lzw_expand.while_44(U32.to_nat(65536), (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(steps, {4096 : U32})), cur, steps, prefix, suffix, stack_len, stack)

def lzw_expand.if_42(cond: Bool, +st: LzwState, +first_ch: List<&2, U32>, +stack_len: P.U64, +stack: List<&2, U32>, +cur: P.I32, +prefix: List<&2, U32>, +suffix: List<&2, U32>) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +pidx = P.I64.to_u64(P.I64.from_i32(LzwState.get_prev_code(st)))
      lzw_expand.if_43((P.U64.is_ge(pidx, P.U64.from_u32(P.List.len_u32(U32, first_ch))) || P.U64.is_ge(stack_len, P.U64.from_u32(P.List.len_u32(U32, stack)))), stack, stack_len, first_ch, pidx, cur, st, prefix, suffix)

def lzw_expand.if_51(cond: Bool, +stack_len: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      P.I32.from_u32(P.U64.to_u32(stack_len))

def lzw_expand.while_exit_50(+cur: P.I32, +steps: U32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +stack_len: P.U64, +stack: List<&2, U32>) -> P.I32:
  lzw_expand.if_51(P.I32.is_ge(cur, P.I32.from_u32(0)), stack_len)

@unsafe def lzw_expand.if_53(cond: Bool, +cur: P.I32, +steps: U32, +_fuel_49: Nat, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +stack_len: P.U64, +stack: List<&2, U32>, +p: U32) -> P.I32:
  match cond:
    case True{}:
      +cur = P.I32.neg(P.I32.from_u32(1))
      +steps = (steps + {1 : U32} : U32)
      lzw_expand.while_49(_fuel_49, (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(steps, {4096 : U32})), cur, steps, prefix, suffix, stack_len, stack)
    case False{}:
      +cur = P.I32.from_u32(p)
      +steps = (steps + {1 : U32} : U32)
      lzw_expand.while_49(_fuel_49, (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(steps, {4096 : U32})), cur, steps, prefix, suffix, stack_len, stack)

def lzw_expand.if_52(cond: Bool, +stack: List<&2, U32>, +stack_len: P.U64, +suffix: List<&2, U32>, +idx: P.U64, +prefix: List<&2, U32>, +cur: P.I32, +steps: U32, +_fuel_49: Nat) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +stack = P.List.set_at(U32, stack, U32.to_nat(P.U64.to_u32(stack_len)), P.List.get_u32(suffix, P.U64.to_u32(idx)))
      +stack_len = P.U64.add(stack_len, {P.U64{0, 1} : P.U64})
      +p = P.List.get_u32(prefix, P.U64.to_u32(idx))
      lzw_expand.if_53(U32.is_eq(p, {65535 : U32}), cur, steps, _fuel_49, prefix, suffix, stack_len, stack, p)

@unsafe def lzw_expand.while_49(_fuel_49: Nat, _cond: Bool, +cur: P.I32, +steps: U32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +stack_len: P.U64, +stack: List<&2, U32>) -> P.I32:
  match _fuel_49 _cond:
    case 0n _:
      lzw_expand.while_exit_50(cur, steps, prefix, suffix, stack_len, stack)
    case 1n+_ False{}:
      lzw_expand.while_exit_50(cur, steps, prefix, suffix, stack_len, stack)
    case 1n+_fuel_49 True{}:
      +idx = P.I64.to_u64(P.I64.from_i32(cur))
      lzw_expand.if_52(((P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(U32, prefix))) || P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(U32, suffix)))) || P.U64.is_ge(stack_len, P.U64.from_u32(P.List.len_u32(U32, stack)))), stack, stack_len, suffix, idx, prefix, cur, steps, _fuel_49)

def lzw_expand.if_41(cond: Bool, +st: LzwState, +first_ch: List<&2, U32>, +stack_len: P.U64, +stack: List<&2, U32>, +cur: P.I32, +prefix: List<&2, U32>, +suffix: List<&2, U32>) -> P.I32:
  match cond:
    case True{}:
      lzw_expand.if_42((P.I32.is_lt(LzwState.get_prev_code(st), P.I32.from_u32(0)) || P.I32.is_ge(LzwState.get_next_code(st), P.I32.from_u32(4096))), st, first_ch, stack_len, stack, cur, prefix, suffix)
    case False{}:
      +steps = {0 : U32}
      lzw_expand.while_49(U32.to_nat(65536), (P.I32.is_ge(cur, P.I32.from_u32(0)) && U32.is_lt(steps, {4096 : U32})), cur, steps, prefix, suffix, stack_len, stack)

def lzw_expand(+code: P.I32, +st: LzwState, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> P.I32:
  +stack_len = {P.U64{0, 0} : P.U64}
  +cur = code
  lzw_expand.if_41(P.I32.is_eq(code, LzwState.get_next_code(st)), st, first_ch, stack_len, stack, cur, prefix, suffix)

def lzw_emit.while_exit_58(+k: P.U64, +indices_out: List<&2, U32>, +st: LzwState, +stack: List<&2, U32>) -> Bool:
  {True{} : Bool}

def lzw_emit.while_57(_fuel_57: Nat, _cond: Bool, +k: P.U64, +indices_out: List<&2, U32>, +st: LzwState, +stack: List<&2, U32>) -> Bool:
  match _fuel_57 _cond:
    case 0n _:
      lzw_emit.while_exit_58(k, indices_out, st, stack)
    case 1n+_ False{}:
      lzw_emit.while_exit_58(k, indices_out, st, stack)
    case 1n+_fuel_57 True{}:
      +k = P.U64.sub(k, {P.U64{0, 1} : P.U64})
      +indices_out = P.List.set_at(U32, indices_out, U32.to_nat(P.U64.to_u32(LzwState.get_written(st))), P.List.get_u32(stack, P.U64.to_u32(k)))
      lzw_emit.while_57(_fuel_57, P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), k, indices_out, st, stack)

def lzw_emit.if_56(cond: Bool, +sl: P.U64, +indices_out: List<&2, U32>, +st: LzwState, +stack: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = sl
      lzw_emit.while_57(U32.to_nat(65536), P.U64.is_gt(k, {P.U64{0, 0} : P.U64}), k, indices_out, st, stack)

def lzw_emit.if_55(cond: Bool, +st: LzwState, +sl: P.U64, +indices_out: List<&2, U32>, +stack: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      lzw_emit.if_56((P.U64.is_gt(P.U64.add(LzwState.get_written(st), sl), P.U64.from_u32(P.List.len_u32(U32, indices_out))) || P.U64.is_gt(sl, P.U64.from_u32(P.List.len_u32(U32, stack)))), sl, indices_out, st, stack)

def lzw_emit.if_54(cond: Bool, +stack_len: P.I32, +st: LzwState, +expected: P.U64, +indices_out: List<&2, U32>, +stack: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +sl = P.I64.to_u64(P.I64.from_i32(stack_len))
      lzw_emit.if_55((P.U64.is_gt(LzwState.get_written(st), expected) || P.U64.is_gt(sl, P.U64.sub(expected, LzwState.get_written(st)))), st, sl, indices_out, stack)

def lzw_emit(+stack: List<&2, U32>, +stack_len: P.I32, +st: LzwState, +indices_out: List<&2, U32>, +expected: P.U64) -> Bool:
  lzw_emit.if_54(P.I32.is_le(stack_len, P.I32.from_u32(0)), stack_len, st, expected, indices_out, stack)

def lzw_add_entry.if_61(cond: Bool, +st: LzwState) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      Unit{}

def lzw_add_entry.if_60(cond: Bool, +st: LzwState, +prefix: List<&2, U32>, +slot: P.U64, +suffix: List<&2, U32>, +first_char: U32, +first_ch: List<&2, U32>, +pidx: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +prefix = P.List.set_at(U32, prefix, U32.to_nat(P.U64.to_u32(slot)), P.I32.to_u32(LzwState.get_prev_code(st)))
      +suffix = P.List.set_at(U32, suffix, U32.to_nat(P.U64.to_u32(slot)), first_char)
      +first_ch = P.List.set_at(U32, first_ch, U32.to_nat(P.U64.to_u32(slot)), P.List.get_u32(first_ch, P.U64.to_u32(pidx)))
      lzw_add_entry.if_61((U32.is_lt(LzwState.get_code_width(st), {12 : U32}) && U32.is_eq(P.I32.to_u32(LzwState.get_next_code(st)), U32.shln({1 : U32}, U32.to_nat(LzwState.get_code_width(st))))), st)

def lzw_add_entry.if_59(cond: Bool, +st: LzwState, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +first_char: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +slot = P.I64.to_u64(P.I64.from_i32(LzwState.get_next_code(st)))
      +pidx = P.I64.to_u64(P.I64.from_i32(LzwState.get_prev_code(st)))
      lzw_add_entry.if_60((((P.U64.is_ge(slot, P.U64.from_u32(P.List.len_u32(U32, prefix))) || P.U64.is_ge(slot, P.U64.from_u32(P.List.len_u32(U32, suffix)))) || P.U64.is_ge(slot, P.U64.from_u32(P.List.len_u32(U32, first_ch)))) || P.U64.is_ge(pidx, P.U64.from_u32(P.List.len_u32(U32, first_ch)))), st, prefix, slot, suffix, first_char, first_ch, pidx)

def lzw_add_entry(+st: LzwState, +first_char: U32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>) -> Unit:
  lzw_add_entry.if_59(((P.I32.is_lt(LzwState.get_prev_code(st), P.I32.from_u32(0)) || P.I32.is_lt(LzwState.get_next_code(st), P.I32.from_u32(0))) || P.I32.is_ge(LzwState.get_next_code(st), P.I32.from_u32(4096))), st, prefix, suffix, first_ch, first_char)

def lzw_process_code.if_65(cond: Bool, +st: LzwState, +indices_out: List<&2, U32>, +code: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +indices_out = P.List.set_at(U32, indices_out, U32.to_nat(P.U64.to_u32(LzwState.get_written(st))), P.I32.to_u32(code))
      Unit{}

def lzw_process_code.if_68(cond: Bool, +st: LzwState, +cur_first: U32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +code: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      _ = lzw_add_entry(st, cur_first, prefix, suffix, first_ch)
      Unit{}

def lzw_process_code.if_67(cond: Bool, +st: LzwState, +stack: List<&2, U32>, +stack_len: P.I32, +indices_out: List<&2, U32>, +expected: P.U64, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +code: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +cur_first = P.List.get_u32(stack, P.U64.to_u32(P.U64.sub(P.I64.to_u64(P.I64.from_i32(stack_len)), {P.U64{0, 1} : P.U64})))
      lzw_process_code.if_68(Bool.not(lzw_emit(stack, stack_len, st, indices_out, expected)), st, cur_first, prefix, suffix, first_ch, code)

def lzw_process_code.if_66(cond: Bool, +st: LzwState, +code: P.I32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +indices_out: List<&2, U32>, +expected: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +stack_len = lzw_expand(code, {LzwState{{0 : U32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}, {False{} : Bool}} : LzwState}, prefix, suffix, first_ch, stack)
      lzw_process_code.if_67(P.I32.is_le(stack_len, P.I32.from_u32(0)), st, stack, stack_len, indices_out, expected, prefix, suffix, first_ch, code)

def lzw_process_code.if_64(cond: Bool, +code: P.I32, +st: LzwState, +expected: P.U64, +indices_out: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      lzw_process_code.if_65((((P.I32.is_lt(code, P.I32.from_u32(0)) || P.I32.is_ge(code, LzwState.get_clear(st))) || P.U64.is_ge(LzwState.get_written(st), expected)) || P.U64.is_ge(LzwState.get_written(st), P.U64.from_u32(P.List.len_u32(U32, indices_out)))), st, indices_out, code)
    case False{}:
      lzw_process_code.if_66((P.I32.is_lt(code, P.I32.from_u32(0)) || P.I32.is_gt(code, LzwState.get_next_code(st))), st, code, prefix, suffix, first_ch, stack, indices_out, expected)

def lzw_process_code.if_63(cond: Bool, +st: LzwState, +code: P.I32, +expected: P.U64, +indices_out: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      lzw_process_code.if_64(P.I32.is_lt(LzwState.get_prev_code(st), P.I32.from_u32(0)), code, st, expected, indices_out, prefix, suffix, first_ch, stack)

def lzw_process_code.if_62(cond: Bool, +st: LzwState, +code: P.I32, +expected: P.U64, +indices_out: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      _ = lzw_reset(st)
      Unit{}
    case False{}:
      lzw_process_code.if_63(P.I32.is_eq(code, LzwState.get_end(st)), st, code, expected, indices_out, prefix, suffix, first_ch, stack)

def lzw_process_code(+st: LzwState, +code: P.I32, +indices_out: List<&2, U32>, +expected: P.U64, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> Unit:
  lzw_process_code.if_62(P.I32.is_eq(code, LzwState.get_clear(st)), st, code, expected, indices_out, prefix, suffix, first_ch, stack)

def lzw_decode.if_71(cond: Bool, +dlen: P.U64, +data: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      dlen
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, data))

def lzw_decode.while_exit_74(+st: LzwState, +total_bits: P.U64, +data: List<&2, U32>, +d: P.U64, +indices_out: List<&2, U32>, +expected: P.U64, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> LzwResult:
  {LzwResult{LzwState.get_written(st), (Bool.not(LzwState.get_err(st)) && P.U64.is_eq(LzwState.get_written(st), expected))} : LzwResult}

def lzw_decode.while_73(_fuel_73: Nat, _cond: Bool, +st: LzwState, +total_bits: P.U64, +data: List<&2, U32>, +d: P.U64, +indices_out: List<&2, U32>, +expected: P.U64, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> LzwResult:
  match _fuel_73 _cond:
    case 0n _:
      lzw_decode.while_exit_74(st, total_bits, data, d, indices_out, expected, prefix, suffix, first_ch, stack)
    case 1n+_ False{}:
      lzw_decode.while_exit_74(st, total_bits, data, d, indices_out, expected, prefix, suffix, first_ch, stack)
    case 1n+_fuel_73 True{}:
      +code = P.I32.from_u32(lzw_peek_bits(data, d, LzwState.get_bitpos(st), LzwState.get_code_width(st)))
      _ = lzw_process_code({LzwState{{0 : U32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}, {False{} : Bool}} : LzwState}, code, indices_out, expected, prefix, suffix, first_ch, stack)
      lzw_decode.while_73(_fuel_73, ((Bool.not(LzwState.get_done(st)) && Bool.not(LzwState.get_err(st))) && P.U64.is_le(P.U64.add(LzwState.get_bitpos(st), P.U64.from_u32(LzwState.get_code_width(st))), total_bits)), st, total_bits, data, d, indices_out, expected, prefix, suffix, first_ch, stack)

def lzw_decode.if_72(cond: Bool, +fail: LzwResult, +min_code_size: U32, +clear: P.I32, +d: P.U64, +data: List<&2, U32>, +indices_out: List<&2, U32>, +expected: P.U64, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> LzwResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +st = {LzwState{min_code_size, clear, P.I32.add(clear, P.I32.from_u32(1)), P.I32.add(clear, P.I32.from_u32(2)), (min_code_size + {1 : U32} : U32), P.I32.neg(P.I32.from_u32(1)), {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}, {False{} : Bool}} : LzwState}
      +total_bits = P.U64.mul(d, {P.U64{0, 8} : P.U64})
      lzw_decode.while_73(U32.to_nat(65536), ((Bool.not(LzwState.get_done(st)) && Bool.not(LzwState.get_err(st))) && P.U64.is_le(P.U64.add(LzwState.get_bitpos(st), P.U64.from_u32(LzwState.get_code_width(st))), total_bits)), st, total_bits, data, d, indices_out, expected, prefix, suffix, first_ch, stack)

def lzw_decode.if_70(cond: Bool, +fail: LzwResult, +dlen: P.U64, +data: List<&2, U32>, +min_code_size: U32, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +indices_out: List<&2, U32>, +expected: P.U64, +stack: List<&2, U32>) -> LzwResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +d = lzw_decode.if_71(P.U64.is_lt(dlen, P.U64.from_u32(P.List.len_u32(U32, data))), dlen, data)
      +clear = P.I32.from_u32(U32.shln({1 : U32}, U32.to_nat(min_code_size)))
      lzw_decode.if_72(Bool.not(lzw_init_tables(clear, prefix, suffix, first_ch)), fail, min_code_size, clear, d, data, indices_out, expected, prefix, suffix, first_ch, stack)

def lzw_decode.if_69(cond: Bool, +fail: LzwResult, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +dlen: P.U64, +data: List<&2, U32>, +min_code_size: U32, +indices_out: List<&2, U32>, +expected: P.U64) -> LzwResult:
  match cond:
    case True{}:
      fail
    case False{}:
      lzw_decode.if_70((((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, prefix)), {P.U64{0, 4096} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, suffix)), {P.U64{0, 4096} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, first_ch)), {P.U64{0, 4096} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, stack)), {P.U64{0, 4096} : P.U64})), fail, dlen, data, min_code_size, prefix, suffix, first_ch, indices_out, expected, stack)

def lzw_decode(+min_code_size: U32, +data: List<&2, U32>, +dlen: P.U64, +expected: P.U64, +indices_out: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> LzwResult:
  +fail = {LzwResult{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : LzwResult}
  lzw_decode.if_69(((U32.is_lt(min_code_size, {1 : U32}) || U32.is_gt(min_code_size, {8 : U32})) || P.U64.is_gt(expected, P.U64.from_u32(P.List.len_u32(U32, indices_out)))), fail, prefix, suffix, first_ch, stack, dlen, data, min_code_size, indices_out, expected)

def gif_interlace_row.while_exit_76(+p: P.U64, +fh: P.U64, +rem: P.U64) -> P.U64:
  {P.U64{0, 0} : P.U64}

def gif_interlace_row.if_77(cond: Bool, +fh: P.U64, +start: P.U64, +step: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.div(P.U64.sub(P.U64.add(P.U64.sub(fh, start), step), {P.U64{0, 1} : P.U64}), step)

@unsafe def gif_interlace_row.if_78(cond: Bool, +start: P.U64, +rem: P.U64, +step: P.U64, +cnt: P.U64, +p: P.U64, +_fuel_75: Nat, +fh: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(start, P.U64.mul(rem, step))
    case False{}:
      +rem = P.U64.sub(rem, cnt)
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      gif_interlace_row.while_75(_fuel_75, P.U64.is_lt(p, {P.U64{0, 4} : P.U64}), p, fh, rem)

@unsafe def gif_interlace_row.while_75(_fuel_75: Nat, _cond: Bool, +p: P.U64, +fh: P.U64, +rem: P.U64) -> P.U64:
  match _fuel_75 _cond:
    case 0n _:
      gif_interlace_row.while_exit_76(p, fh, rem)
    case 1n+_ False{}:
      gif_interlace_row.while_exit_76(p, fh, rem)
    case 1n+_fuel_75 True{}:
      +start = P.U64.from_u32(P.List.get_u32(INTERLACE_START(), P.U64.to_u32(p)))
      +step = P.U64.from_u32(P.List.get_u32(INTERLACE_STEP(), P.U64.to_u32(p)))
      +cnt = gif_interlace_row.if_77(P.U64.is_le(fh, start), fh, start, step)
      gif_interlace_row.if_78(P.U64.is_lt(rem, cnt), start, rem, step, cnt, p, _fuel_75, fh)

def gif_interlace_row(+r_in: P.U64, +fh: P.U64) -> P.U64:
  +rem = r_in
  +p = {P.U64{0, 0} : P.U64}
  gif_interlace_row.while_75(U32.to_nat(65536), P.U64.is_lt(p, {P.U64{0, 4} : P.U64}), p, fh, rem)

def gif_copy_same.while_exit_81(+i: P.U64, +src: List<&2, U32>, +dst: List<&2, U32>) -> Bool:
  {True{} : Bool}

def gif_copy_same.while_80(_fuel_80: Nat, _cond: Bool, +i: P.U64, +src: List<&2, U32>, +dst: List<&2, U32>) -> Bool:
  match _fuel_80 _cond:
    case 0n _:
      gif_copy_same.while_exit_81(i, src, dst)
    case 1n+_ False{}:
      gif_copy_same.while_exit_81(i, src, dst)
    case 1n+_fuel_80 True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(src, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gif_copy_same.while_80(_fuel_80, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, src))), i, src, dst)

def gif_copy_same.if_79(cond: Bool, +src: List<&2, U32>, +dst: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      gif_copy_same.while_80(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, src))), i, src, dst)

def gif_copy_same(+dst: List<&2, U32>, +src: List<&2, U32>) -> Bool:
  gif_copy_same.if_79(P.U64.is_ne(P.U64.from_u32(P.List.len_u32(U32, dst)), P.U64.from_u32(P.List.len_u32(U32, src))), src, dst)

def gif_init_canvas_palette.while_exit_88(+k: P.U64, +bytes: P.U64, +global_pal: List<&2, U32>, +src: List<&2, U32>, +pos: P.U64, +active_pal: List<&2, U32>) -> NextPos:
  +pos = P.U64.add(pos, bytes)
  {NextPos{pos, {True{} : Bool}} : NextPos}

def gif_init_canvas_palette.while_87(_fuel_87: Nat, _cond: Bool, +k: P.U64, +bytes: P.U64, +global_pal: List<&2, U32>, +src: List<&2, U32>, +pos: P.U64, +active_pal: List<&2, U32>) -> NextPos:
  match _fuel_87 _cond:
    case 0n _:
      gif_init_canvas_palette.while_exit_88(k, bytes, global_pal, src, pos, active_pal)
    case 1n+_ False{}:
      gif_init_canvas_palette.while_exit_88(k, bytes, global_pal, src, pos, active_pal)
    case 1n+_fuel_87 True{}:
      +global_pal = P.List.set_at(U32, global_pal, U32.to_nat(P.U64.to_u32(k)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(pos, k))))
      +active_pal = P.List.set_at(U32, active_pal, U32.to_nat(P.U64.to_u32(k)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(pos, k))))
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      gif_init_canvas_palette.while_87(_fuel_87, P.U64.is_lt(k, bytes), k, bytes, global_pal, src, pos, active_pal)

def gif_init_canvas_palette.if_86(cond: Bool, +bytes: P.U64, +global_pal: List<&2, U32>, +src: List<&2, U32>, +pos: P.U64, +active_pal: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : NextPos}
    case False{}:
      +k = {P.U64{0, 0} : P.U64}
      gif_init_canvas_palette.while_87(U32.to_nat(65536), P.U64.is_lt(k, bytes), k, bytes, global_pal, src, pos, active_pal)

def gif_init_canvas_palette.if_85(cond: Bool, +info: GifInfo, +src: List<&2, U32>, +pos: P.U64, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      +bytes = P.U64.mul(P.U64.from_u32(GifInfo.get_color_table_entries(info)), {P.U64{0, 3} : P.U64})
      gif_init_canvas_palette.if_86((P.U64.is_gt(bytes, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, src)), pos)) || P.U64.is_gt(bytes, {P.U64{0, 768} : P.U64})), bytes, global_pal, src, pos, active_pal)
    case False{}:
      {NextPos{pos, {True{} : Bool}} : NextPos}

def gif_init_canvas_palette.while_exit_84(+i: P.U64, +cbytes: P.U64, +canvas: List<&2, U32>, +info: GifInfo, +src: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>) -> NextPos:
  +pos = {P.U64{0, 13} : P.U64}
  gif_init_canvas_palette.if_85(GifInfo.get_global_color_table(info), info, src, pos, global_pal, active_pal)

def gif_init_canvas_palette.while_83(_fuel_83: Nat, _cond: Bool, +i: P.U64, +cbytes: P.U64, +canvas: List<&2, U32>, +info: GifInfo, +src: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>) -> NextPos:
  match _fuel_83 _cond:
    case 0n _:
      gif_init_canvas_palette.while_exit_84(i, cbytes, canvas, info, src, global_pal, active_pal)
    case 1n+_ False{}:
      gif_init_canvas_palette.while_exit_84(i, cbytes, canvas, info, src, global_pal, active_pal)
    case 1n+_fuel_83 True{}:
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gif_init_canvas_palette.while_83(_fuel_83, P.U64.is_lt(i, cbytes), i, cbytes, canvas, info, src, global_pal, active_pal)

def gif_init_canvas_palette.if_82(cond: Bool, +cbytes: P.U64, +canvas: List<&2, U32>, +info: GifInfo, +src: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{{P.U64{0, 0} : P.U64}, {False{} : Bool}} : NextPos}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      gif_init_canvas_palette.while_83(U32.to_nat(65536), P.U64.is_lt(i, cbytes), i, cbytes, canvas, info, src, global_pal, active_pal)

def gif_init_canvas_palette(+src: List<&2, U32>, +info: GifInfo, +cbytes: P.U64, +canvas: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>) -> NextPos:
  gif_init_canvas_palette.if_82(((P.U64.is_gt(cbytes, P.U64.from_u32(P.List.len_u32(U32, canvas))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, global_pal)), {P.U64{0, 768} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, active_pal)), {P.U64{0, 768} : P.U64})), cbytes, canvas, info, src, global_pal, active_pal)

def gif_read_image_desc.if_89(cond: Bool, +fail: ImgDesc, +src: List<&2, U32>, +pos: P.U64) -> ImgDesc:
  match cond:
    case True{}:
      fail
    case False{}:
      {ImgDesc{read_u16_le(src, P.U64.add(pos, {P.U64{0, 1} : P.U64})), read_u16_le(src, P.U64.add(pos, {P.U64{0, 3} : P.U64})), read_u16_le(src, P.U64.add(pos, {P.U64{0, 5} : P.U64})), read_u16_le(src, P.U64.add(pos, {P.U64{0, 7} : P.U64})), P.List.get_u32(src, P.U64.to_u32(P.U64.add(pos, {P.U64{0, 9} : P.U64}))), P.U64.add(pos, {P.U64{0, 10} : P.U64}), {True{} : Bool}} : ImgDesc}

def gif_read_image_desc(+src: List<&2, U32>, +pos: P.U64) -> ImgDesc:
  +fail = {ImgDesc{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, pos, {False{} : Bool}} : ImgDesc}
  gif_read_image_desc.if_89(P.U64.is_gt(P.U64.add(pos, {P.U64{0, 10} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), fail, src, pos)

def gif_read_gce.if_93(cond: Bool, +fail: GceState, +sk: NextPos, +delay: P.I32, +disposal: U32, +transparency: P.I32) -> GceState:
  match cond:
    case True{}:
      fail
    case False{}:
      {GceState{NextPos.get_pos(sk), delay, disposal, transparency, {True{} : Bool}} : GceState}

def gif_read_gce.if_94(cond: Bool, +fail: GceState, +sk: NextPos, +delay: P.I32, +disposal: U32, +transparency: P.I32) -> GceState:
  match cond:
    case True{}:
      fail
    case False{}:
      {GceState{NextPos.get_pos(sk), delay, disposal, transparency, {True{} : Bool}} : GceState}

def gif_read_gce.if_92(cond: Bool, +transparency: P.I32, +src: List<&2, U32>, +data: P.U64, +sz: P.U64, +fail: GceState, +delay: P.I32, +disposal: U32) -> GceState:
  match cond:
    case True{}:
      +transparency = P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(data, {P.U64{0, 3} : P.U64}))))
      +sk = gif_skip_subblocks(src, P.U64.add(data, sz))
      gif_read_gce.if_93(Bool.not(NextPos.get_ok(sk)), fail, sk, delay, disposal, transparency)
    case False{}:
      +sk = gif_skip_subblocks(src, P.U64.add(data, sz))
      gif_read_gce.if_94(Bool.not(NextPos.get_ok(sk)), fail, sk, delay, disposal, transparency)

def gif_read_gce.if_91(cond: Bool, +fail: GceState, +src: List<&2, U32>, +data: P.U64, +sz: P.U64) -> GceState:
  match cond:
    case True{}:
      fail
    case False{}:
      +packed = P.List.get_u32(src, P.U64.to_u32(data))
      +delay = P.I32.or(P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(data, {P.U64{0, 1} : P.U64})))), P.I32.shl(P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(data, {P.U64{0, 2} : P.U64})))), {8 : U32}))
      +disposal = U32.and(U32.shrn(packed, U32.to_nat({2 : U32})), {7 : U32})
      +transparency = P.I32.neg(P.I32.from_u32(1))
      gif_read_gce.if_92(U32.is_ne(U32.and(packed, {1 : U32}), {0 : U32}), transparency, src, data, sz, fail, delay, disposal)

def gif_read_gce.if_90(cond: Bool, +fail: GceState, +src: List<&2, U32>, +pos: P.U64) -> GceState:
  match cond:
    case True{}:
      fail
    case False{}:
      +sz = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(pos)))
      +data = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      gif_read_gce.if_91((P.U64.is_lt(sz, {P.U64{0, 4} : P.U64}) || P.U64.is_gt(sz, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, src)), data))), fail, src, data, sz)

def gif_read_gce(+src: List<&2, U32>, +pos: P.U64) -> GceState:
  +fail = {GceState{pos, P.I32.from_u32(0), {0 : U32}, P.I32.neg(P.I32.from_u32(1)), {False{} : Bool}} : GceState}
  gif_read_gce.if_90(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, src))), fail, src, pos)

def gif_load_palette.while_exit_99(+i: P.U64, +bytes: P.U64, +active_pal: List<&2, U32>, +src: List<&2, U32>, +pos: P.U64) -> NextPos:
  {NextPos{P.U64.add(pos, bytes), {True{} : Bool}} : NextPos}

def gif_load_palette.while_98(_fuel_98: Nat, _cond: Bool, +i: P.U64, +bytes: P.U64, +active_pal: List<&2, U32>, +src: List<&2, U32>, +pos: P.U64) -> NextPos:
  match _fuel_98 _cond:
    case 0n _:
      gif_load_palette.while_exit_99(i, bytes, active_pal, src, pos)
    case 1n+_ False{}:
      gif_load_palette.while_exit_99(i, bytes, active_pal, src, pos)
    case 1n+_fuel_98 True{}:
      +active_pal = P.List.set_at(U32, active_pal, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(src, P.U64.to_u32(P.U64.add(pos, i))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gif_load_palette.while_98(_fuel_98, P.U64.is_lt(i, bytes), i, bytes, active_pal, src, pos)

def gif_load_palette.if_97(cond: Bool, +pos: P.U64, +bytes: P.U64, +active_pal: List<&2, U32>, +src: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{pos, {False{} : Bool}} : NextPos}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      gif_load_palette.while_98(U32.to_nat(65536), P.U64.is_lt(i, bytes), i, bytes, active_pal, src, pos)

def gif_load_palette.while_exit_102(+i: P.U64, +bytes: P.U64, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>, +pos: P.U64) -> NextPos:
  {NextPos{pos, {True{} : Bool}} : NextPos}

def gif_load_palette.while_101(_fuel_101: Nat, _cond: Bool, +i: P.U64, +bytes: P.U64, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>, +pos: P.U64) -> NextPos:
  match _fuel_101 _cond:
    case 0n _:
      gif_load_palette.while_exit_102(i, bytes, active_pal, global_pal, pos)
    case 1n+_ False{}:
      gif_load_palette.while_exit_102(i, bytes, active_pal, global_pal, pos)
    case 1n+_fuel_101 True{}:
      +active_pal = P.List.set_at(U32, active_pal, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(global_pal, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gif_load_palette.while_101(_fuel_101, P.U64.is_lt(i, bytes), i, bytes, active_pal, global_pal, pos)

def gif_load_palette.if_100(cond: Bool, +pos: P.U64, +bytes: P.U64, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{pos, {False{} : Bool}} : NextPos}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      gif_load_palette.while_101(U32.to_nat(65536), P.U64.is_lt(i, bytes), i, bytes, active_pal, global_pal, pos)

def gif_load_palette.if_96(cond: Bool, +bytes: P.U64, +src: List<&2, U32>, +pos: P.U64, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      gif_load_palette.if_97(P.U64.is_gt(bytes, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, src)), pos)), pos, bytes, active_pal, src)
    case False{}:
      gif_load_palette.if_100(P.U64.is_gt(bytes, P.U64.from_u32(P.List.len_u32(U32, global_pal))), pos, bytes, active_pal, global_pal)

def gif_load_palette.if_95(cond: Bool, +pos: P.U64, +packed: U32, +bytes: P.U64, +src: List<&2, U32>, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      {NextPos{pos, {False{} : Bool}} : NextPos}
    case False{}:
      gif_load_palette.if_96(U32.is_ne(U32.and(packed, {128 : U32}), {0 : U32}), bytes, src, pos, active_pal, global_pal)

def gif_load_palette(+src: List<&2, U32>, +pos: P.U64, +packed: U32, +entries: P.U64, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>) -> NextPos:
  +bytes = P.U64.mul(entries, {P.U64{0, 3} : P.U64})
  gif_load_palette.if_95((P.U64.is_gt(bytes, P.U64.from_u32(P.List.len_u32(U32, active_pal))) || P.U64.is_gt(bytes, {P.U64{0, 768} : P.U64})), pos, packed, bytes, src, active_pal, global_pal)

def gif_prepare_frame.if_103(cond: Bool, +local_n: U32, +global_entries: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(local_n)
    case False{}:
      global_entries

def gif_prepare_frame.if_108(cond: Bool, +fail: FramePrep, +sb: SubBlocks, +entries: P.U64) -> FramePrep:
  match cond:
    case True{}:
      fail
    case False{}:
      {FramePrep{SubBlocks.get_pos(sb), entries, {True{} : Bool}} : FramePrep}

def gif_prepare_frame.if_107(cond: Bool, +fail: FramePrep, +min_code: U32, +lzw_scratch: List<&2, U32>, +sb: SubBlocks, +expected: P.U64, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +entries: P.U64) -> FramePrep:
  match cond:
    case True{}:
      fail
    case False{}:
      +lz = lzw_decode(min_code, lzw_scratch, SubBlocks.get_len(sb), expected, indices, prefix, suffix, first_ch, stack)
      gif_prepare_frame.if_108((Bool.not(LzwResult.get_ok(lz)) || P.U64.is_ne(LzwResult.get_written(lz), expected)), fail, sb, entries)

def gif_prepare_frame.if_106(cond: Bool, +fail: FramePrep, +d: ImgDesc, +indices: List<&2, U32>, +min_code: U32, +lzw_scratch: List<&2, U32>, +sb: SubBlocks, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +entries: P.U64) -> FramePrep:
  match cond:
    case True{}:
      fail
    case False{}:
      +expected = P.U64.mul(P.U64.from_u32(ImgDesc.get_w(d)), P.U64.from_u32(ImgDesc.get_h(d)))
      gif_prepare_frame.if_107((P.U64.is_eq(expected, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(expected, P.U64.from_u32(P.List.len_u32(U32, indices)))), fail, min_code, lzw_scratch, sb, expected, indices, prefix, suffix, first_ch, stack, entries)

def gif_prepare_frame.if_105(cond: Bool, +fail: FramePrep, +src: List<&2, U32>, +pos: P.U64, +lzw_scratch: List<&2, U32>, +d: ImgDesc, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +entries: P.U64) -> FramePrep:
  match cond:
    case True{}:
      fail
    case False{}:
      +min_code = P.List.get_u32(src, P.U64.to_u32(pos))
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      +sb = gif_collect_subblocks(src, pos, lzw_scratch)
      gif_prepare_frame.if_106(Bool.not(SubBlocks.get_ok(sb)), fail, d, indices, min_code, lzw_scratch, sb, prefix, suffix, first_ch, stack, entries)

def gif_prepare_frame.if_104(cond: Bool, +fail: FramePrep, +pl: NextPos, +src: List<&2, U32>, +lzw_scratch: List<&2, U32>, +d: ImgDesc, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +entries: P.U64) -> FramePrep:
  match cond:
    case True{}:
      fail
    case False{}:
      +pos = NextPos.get_pos(pl)
      gif_prepare_frame.if_105(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, src))), fail, src, pos, lzw_scratch, d, indices, prefix, suffix, first_ch, stack, entries)

def gif_prepare_frame(+src: List<&2, U32>, +d: ImgDesc, +global_entries: P.U64, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>) -> FramePrep:
  +fail = {FramePrep{ImgDesc.get_pos(d), {P.U64{0, 0} : P.U64}, {False{} : Bool}} : FramePrep}
  +local_n = U32.shln({1 : U32}, U32.to_nat((U32.and(ImgDesc.get_packed(d), {7 : U32}) + {1 : U32} : U32)))
  +entries = gif_prepare_frame.if_103(U32.is_ne(U32.and(ImgDesc.get_packed(d), {128 : U32}), {0 : U32}), local_n, global_entries)
  +pl = gif_load_palette(src, ImgDesc.get_pos(d), ImgDesc.get_packed(d), entries, global_pal, active_pal)
  gif_prepare_frame.if_104(Bool.not(NextPos.get_ok(pl)), fail, pl, src, lzw_scratch, d, indices, prefix, suffix, first_ch, stack, entries)

def gif_fill_canvas_init.while_exit_111(+i: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32) -> Bool:
  {True{} : Bool}

def gif_fill_canvas_init.while_110(_fuel_110: Nat, _cond: Bool, +i: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32) -> Bool:
  match _fuel_110 _cond:
    case 0n _:
      gif_fill_canvas_init.while_exit_111(i, canvas, r, g, b, a)
    case 1n+_ False{}:
      gif_fill_canvas_init.while_exit_111(i, canvas, r, g, b, a)
    case 1n+_fuel_110 True{}:
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(i)), r)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), g)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 2} : P.U64}))), b)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 3} : P.U64}))), a)
      +i = P.U64.add(i, {P.U64{0, 4} : P.U64})
      gif_fill_canvas_init.while_110(_fuel_110, P.U64.is_lt(P.U64.add(i, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, canvas))), i, canvas, r, g, b, a)

def gif_fill_canvas_init.while_exit_114(+i: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32) -> Bool:
  {True{} : Bool}

def gif_fill_canvas_init.while_113(_fuel_113: Nat, _cond: Bool, +i: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32) -> Bool:
  match _fuel_113 _cond:
    case 0n _:
      gif_fill_canvas_init.while_exit_114(i, canvas, r, g, b, a)
    case 1n+_ False{}:
      gif_fill_canvas_init.while_exit_114(i, canvas, r, g, b, a)
    case 1n+_fuel_113 True{}:
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(i)), r)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), g)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 2} : P.U64}))), b)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 3} : P.U64}))), a)
      +i = P.U64.add(i, {P.U64{0, 4} : P.U64})
      gif_fill_canvas_init.while_113(_fuel_113, P.U64.is_lt(P.U64.add(i, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, canvas))), i, canvas, r, g, b, a)

def gif_fill_canvas_init.if_112(cond: Bool, +r: U32, +active_pal: List<&2, U32>, +g: U32, +b: U32, +canvas: List<&2, U32>, +a: U32) -> Bool:
  match cond:
    case True{}:
      +r = P.List.get_u32(active_pal, {0 : U32})
      +g = P.List.get_u32(active_pal, {1 : U32})
      +b = P.List.get_u32(active_pal, {2 : U32})
      +i = {P.U64{0, 0} : P.U64}
      gif_fill_canvas_init.while_113(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, canvas))), i, canvas, r, g, b, a)
    case False{}:
      {False{} : Bool}

def gif_fill_canvas_init.if_109(cond: Bool, +r: U32, +active_pal: List<&2, U32>, +ti: P.U64, +g: U32, +b: U32, +a: U32, +canvas: List<&2, U32>, +entries: P.U64) -> Bool:
  match cond:
    case True{}:
      +r = P.List.get_u32(active_pal, P.U64.to_u32(P.U64.mul(ti, {P.U64{0, 3} : P.U64})))
      +g = P.List.get_u32(active_pal, P.U64.to_u32(P.U64.add(P.U64.mul(ti, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64})))
      +b = P.List.get_u32(active_pal, P.U64.to_u32(P.U64.add(P.U64.mul(ti, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64})))
      +a = {0 : U32}
      +i = {P.U64{0, 0} : P.U64}
      gif_fill_canvas_init.while_110(U32.to_nat(65536), P.U64.is_lt(P.U64.add(i, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, canvas))), i, canvas, r, g, b, a)
    case False{}:
      gif_fill_canvas_init.if_112((P.U64.is_gt(entries, {P.U64{0, 0} : P.U64}) && P.U64.is_ge(P.U64.from_u32(P.List.len_u32(U32, active_pal)), {P.U64{0, 3} : P.U64})), r, active_pal, g, b, canvas, a)

def gif_fill_canvas_init(+canvas: List<&2, U32>, +transparent: P.I32, +entries: P.U64, +active_pal: List<&2, U32>) -> Bool:
  +r = {0 : U32}
  +g = {0 : U32}
  +b = {0 : U32}
  +a = {255 : U32}
  +ti = P.I64.to_u64(P.I64.from_i32(transparent))
  gif_fill_canvas_init.if_109(((P.I32.is_ge(transparent, P.I32.from_u32(0)) && P.U64.is_lt(ti, entries)) && P.U64.is_lt(P.U64.add(P.U64.mul(ti, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, active_pal)))), r, active_pal, ti, g, b, a, canvas, entries)

def gif_draw_row.while_exit_117(+x: P.U64, +fw: P.U64, +indices: List<&2, U32>, +row_off: P.U64, +transparent: P.I32, +entries: P.U64, +active_pal: List<&2, U32>, +left: P.U64, +w: P.U64, +cy: P.U64, +canvas: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def gif_draw_row.if_120(cond: Bool, +canvas: List<&2, U32>, +dst: P.U64, +active_pal: List<&2, U32>, +idx: P.U64, +x: P.U64, +fw: P.U64, +_fuel_116: Nat, +indices: List<&2, U32>, +row_off: P.U64, +transparent: P.I32, +entries: P.U64, +left: P.U64, +w: P.U64, +cy: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(dst)), P.List.get_u32(active_pal, P.U64.to_u32(P.U64.mul(idx, {P.U64{0, 3} : P.U64}))))
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 1} : P.U64}))), P.List.get_u32(active_pal, P.U64.to_u32(P.U64.add(P.U64.mul(idx, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64}))))
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 2} : P.U64}))), P.List.get_u32(active_pal, P.U64.to_u32(P.U64.add(P.U64.mul(idx, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}))))
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 3} : P.U64}))), {255 : U32})
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      gif_draw_row.while_116(_fuel_116, P.U64.is_lt(x, fw), x, fw, indices, row_off, transparent, entries, active_pal, left, w, cy, canvas)

def gif_draw_row.if_119(cond: Bool, +cy: P.U64, +w: P.U64, +left: P.U64, +x: P.U64, +canvas: List<&2, U32>, +active_pal: List<&2, U32>, +idx: P.U64, +fw: P.U64, +_fuel_116: Nat, +indices: List<&2, U32>, +row_off: P.U64, +transparent: P.I32, +entries: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +dst = P.U64.mul(P.U64.add(P.U64.add(P.U64.mul(cy, w), left), x), {P.U64{0, 4} : P.U64})
      gif_draw_row.if_120(P.U64.is_ge(P.U64.add(dst, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, canvas))), canvas, dst, active_pal, idx, x, fw, _fuel_116, indices, row_off, transparent, entries, left, w, cy)

@unsafe def gif_draw_row.if_118(cond: Bool, +idx: P.U64, +entries: P.U64, +active_pal: List<&2, U32>, +left: P.U64, +x: P.U64, +w: P.U64, +cy: P.U64, +canvas: List<&2, U32>, +fw: P.U64, +_fuel_116: Nat, +indices: List<&2, U32>, +row_off: P.U64, +transparent: P.I32) -> Bool:
  match cond:
    case True{}:
      gif_draw_row.if_119(((P.U64.is_ge(idx, entries) || P.U64.is_ge(P.U64.add(P.U64.mul(idx, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, active_pal)))) || P.U64.is_ge(P.U64.add(left, x), w)), cy, w, left, x, canvas, active_pal, idx, fw, _fuel_116, indices, row_off, transparent, entries)
    case False{}:
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      gif_draw_row.while_116(_fuel_116, P.U64.is_lt(x, fw), x, fw, indices, row_off, transparent, entries, active_pal, left, w, cy, canvas)

@unsafe def gif_draw_row.while_116(_fuel_116: Nat, _cond: Bool, +x: P.U64, +fw: P.U64, +indices: List<&2, U32>, +row_off: P.U64, +transparent: P.I32, +entries: P.U64, +active_pal: List<&2, U32>, +left: P.U64, +w: P.U64, +cy: P.U64, +canvas: List<&2, U32>) -> Bool:
  match _fuel_116 _cond:
    case 0n _:
      gif_draw_row.while_exit_117(x, fw, indices, row_off, transparent, entries, active_pal, left, w, cy, canvas)
    case 1n+_ False{}:
      gif_draw_row.while_exit_117(x, fw, indices, row_off, transparent, entries, active_pal, left, w, cy, canvas)
    case 1n+_fuel_116 True{}:
      +idx = P.U64.from_u32(P.List.get_u32(indices, P.U64.to_u32(P.U64.add(row_off, x))))
      +is_trans = (P.I32.is_ge(transparent, P.I32.from_u32(0)) && P.U64.is_eq(idx, P.I64.to_u64(P.I64.from_i32(transparent))))
      gif_draw_row.if_118(Bool.not(is_trans), idx, entries, active_pal, left, x, w, cy, canvas, fw, _fuel_116, indices, row_off, transparent)

def gif_draw_row.if_115(cond: Bool, +fw: P.U64, +indices: List<&2, U32>, +row_off: P.U64, +transparent: P.I32, +entries: P.U64, +active_pal: List<&2, U32>, +left: P.U64, +w: P.U64, +cy: P.U64, +canvas: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +x = {P.U64{0, 0} : P.U64}
      gif_draw_row.while_116(U32.to_nat(65536), P.U64.is_lt(x, fw), x, fw, indices, row_off, transparent, entries, active_pal, left, w, cy, canvas)

def gif_draw_row(+indices: List<&2, U32>, +row_off: P.U64, +fw: P.U64, +cy: P.U64, +left: P.U64, +w: P.U64, +entries: P.U64, +active_pal: List<&2, U32>, +transparent: P.I32, +canvas: List<&2, U32>) -> Bool:
  gif_draw_row.if_115(P.U64.is_gt(P.U64.add(row_off, fw), P.U64.from_u32(P.List.len_u32(U32, indices))), fw, indices, row_off, transparent, entries, active_pal, left, w, cy, canvas)

def gif_draw_frame.while_exit_122(+r_in: P.U64, +fh: P.U64, +interlace: Bool, +d: ImgDesc, +h: P.U64, +indices: List<&2, U32>, +fw: P.U64, +w: P.U64, +entries: P.U64, +active_pal: List<&2, U32>, +transparent: P.I32, +canvas: List<&2, U32>) -> Bool:
  {True{} : Bool}

def gif_draw_frame.if_123(cond: Bool, +r_in: P.U64, +fh: P.U64) -> P.U64:
  match cond:
    case True{}:
      gif_interlace_row(r_in, fh)
    case False{}:
      r_in

@unsafe def gif_draw_frame.if_125(cond: Bool, +r_in: P.U64, +fh: P.U64, +_fuel_121: Nat, +interlace: Bool, +d: ImgDesc, +h: P.U64, +indices: List<&2, U32>, +fw: P.U64, +w: P.U64, +entries: P.U64, +active_pal: List<&2, U32>, +transparent: P.I32, +canvas: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +r_in = P.U64.add(r_in, {P.U64{0, 1} : P.U64})
      gif_draw_frame.while_121(_fuel_121, P.U64.is_lt(r_in, fh), r_in, fh, interlace, d, h, indices, fw, w, entries, active_pal, transparent, canvas)

def gif_draw_frame.if_124(cond: Bool, +indices: List<&2, U32>, +r_in: P.U64, +fw: P.U64, +cy: P.U64, +d: ImgDesc, +w: P.U64, +entries: P.U64, +active_pal: List<&2, U32>, +transparent: P.I32, +canvas: List<&2, U32>, +fh: P.U64, +_fuel_121: Nat, +interlace: Bool, +h: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      gif_draw_frame.if_125(Bool.not(gif_draw_row(indices, P.U64.mul(r_in, fw), fw, cy, P.U64.from_u32(ImgDesc.get_left(d)), w, entries, active_pal, transparent, canvas)), r_in, fh, _fuel_121, interlace, d, h, indices, fw, w, entries, active_pal, transparent, canvas)

@unsafe def gif_draw_frame.while_121(_fuel_121: Nat, _cond: Bool, +r_in: P.U64, +fh: P.U64, +interlace: Bool, +d: ImgDesc, +h: P.U64, +indices: List<&2, U32>, +fw: P.U64, +w: P.U64, +entries: P.U64, +active_pal: List<&2, U32>, +transparent: P.I32, +canvas: List<&2, U32>) -> Bool:
  match _fuel_121 _cond:
    case 0n _:
      gif_draw_frame.while_exit_122(r_in, fh, interlace, d, h, indices, fw, w, entries, active_pal, transparent, canvas)
    case 1n+_ False{}:
      gif_draw_frame.while_exit_122(r_in, fh, interlace, d, h, indices, fw, w, entries, active_pal, transparent, canvas)
    case 1n+_fuel_121 True{}:
      +y_local = gif_draw_frame.if_123(interlace, r_in, fh)
      +cy = P.U64.add(P.U64.from_u32(ImgDesc.get_top(d)), y_local)
      gif_draw_frame.if_124(P.U64.is_ge(cy, h), indices, r_in, fw, cy, d, w, entries, active_pal, transparent, canvas, fh, _fuel_121, interlace, h)

def gif_draw_frame(+indices: List<&2, U32>, +d: ImgDesc, +interlace: Bool, +entries: P.U64, +active_pal: List<&2, U32>, +transparent: P.I32, +w: P.U64, +h: P.U64, +canvas: List<&2, U32>) -> Bool:
  +fw = P.U64.from_u32(ImgDesc.get_w(d))
  +fh = P.U64.from_u32(ImgDesc.get_h(d))
  +r_in = {P.U64{0, 0} : P.U64}
  gif_draw_frame.while_121(U32.to_nat(65536), P.U64.is_lt(r_in, fh), r_in, fh, interlace, d, h, indices, fw, w, entries, active_pal, transparent, canvas)

def gif_store_frame.if_126(cond: Bool, +clen: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 1} : P.U64}
    case False{}:
      clen

def gif_store_frame.while_exit_130(+i: P.U64, +clen: P.U64, +all_rgba: List<&2, U32>, +off: P.U64, +canvas: List<&2, U32>) -> Bool:
  {True{} : Bool}

def gif_store_frame.while_129(_fuel_129: Nat, _cond: Bool, +i: P.U64, +clen: P.U64, +all_rgba: List<&2, U32>, +off: P.U64, +canvas: List<&2, U32>) -> Bool:
  match _fuel_129 _cond:
    case 0n _:
      gif_store_frame.while_exit_130(i, clen, all_rgba, off, canvas)
    case 1n+_ False{}:
      gif_store_frame.while_exit_130(i, clen, all_rgba, off, canvas)
    case 1n+_fuel_129 True{}:
      +all_rgba = P.List.set_at(U32, all_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, i))), P.List.get_u32(canvas, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      gif_store_frame.while_129(_fuel_129, P.U64.is_lt(i, clen), i, clen, all_rgba, off, canvas)

def gif_store_frame.if_128(cond: Bool, +clen: P.U64, +all_rgba: List<&2, U32>, +off: P.U64, +canvas: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      gif_store_frame.while_129(U32.to_nat(65536), P.U64.is_lt(i, clen), i, clen, all_rgba, off, canvas)

def gif_store_frame.if_127(cond: Bool, +frame_slot: P.U64, +clen: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +off = P.U64.mul(frame_slot, clen)
      gif_store_frame.if_128(P.U64.is_gt(clen, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, all_rgba)), off)), clen, all_rgba, off, canvas)

def gif_store_frame(+all_rgba: List<&2, U32>, +frame_slot: P.U64, +canvas: List<&2, U32>) -> Bool:
  +clen = P.U64.from_u32(P.List.len_u32(U32, canvas))
  +div = gif_store_frame.if_126(P.U64.is_eq(clen, {P.U64{0, 0} : P.U64}), clen)
  gif_store_frame.if_127(P.U64.is_gt(frame_slot, P.U64.div(P.U64.from_u32(P.List.len_u32(U32, all_rgba)), div)), frame_slot, clen, all_rgba, canvas)

def gif_bg_color.if_133(cond: Bool, +global_pal: List<&2, U32>, +bi: P.U64) -> U32:
  match cond:
    case True{}:
      U32.or(U32.or(U32.or(P.List.get_u32(global_pal, P.U64.to_u32(P.U64.mul(bi, {P.U64{0, 3} : P.U64}))), U32.shln(P.List.get_u32(global_pal, P.U64.to_u32(P.U64.add(P.U64.mul(bi, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64}))), U32.to_nat({8 : U32}))), U32.shln(P.List.get_u32(global_pal, P.U64.to_u32(P.U64.add(P.U64.mul(bi, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}))), U32.to_nat({16 : U32}))), U32.shln({255 : U32}, U32.to_nat({24 : U32})))
    case False{}:
      {0 : U32}

def gif_bg_color.if_132(cond: Bool, +info: GifInfo, +global_pal: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      +bi = P.U64.from_u32(GifInfo.get_background_index(info))
      gif_bg_color.if_133((P.U64.is_lt(bi, P.U64.from_u32(GifInfo.get_color_table_entries(info))) && P.U64.is_lt(P.U64.add(P.U64.mul(bi, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, global_pal)))), global_pal, bi)
    case False{}:
      {0 : U32}

def gif_bg_color.if_131(cond: Bool, +active_pal: List<&2, U32>, +ti: P.U64, +info: GifInfo, +global_pal: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      U32.or(U32.or(P.List.get_u32(active_pal, P.U64.to_u32(P.U64.mul(ti, {P.U64{0, 3} : P.U64}))), U32.shln(P.List.get_u32(active_pal, P.U64.to_u32(P.U64.add(P.U64.mul(ti, {P.U64{0, 3} : P.U64}), {P.U64{0, 1} : P.U64}))), U32.to_nat({8 : U32}))), U32.shln(P.List.get_u32(active_pal, P.U64.to_u32(P.U64.add(P.U64.mul(ti, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}))), U32.to_nat({16 : U32})))
    case False{}:
      gif_bg_color.if_132(GifInfo.get_global_color_table(info), info, global_pal)

def gif_bg_color(+transparent: P.I32, +entries: P.U64, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>, +info: GifInfo) -> U32:
  +ti = P.I64.to_u64(P.I64.from_i32(transparent))
  gif_bg_color.if_131(((P.I32.is_ge(transparent, P.I32.from_u32(0)) && P.U64.is_lt(ti, entries)) && P.U64.is_lt(P.U64.add(P.U64.mul(ti, {P.U64{0, 3} : P.U64}), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, active_pal)))), active_pal, ti, info, global_pal)

def gif_dispose_bg.while_exit_135(+yy: P.U64, +d: ImgDesc, +h: P.U64, +w: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32) -> Bool:
  {True{} : Bool}

@unsafe def gif_dispose_bg.while_exit_138(+xx: P.U64, +d: ImgDesc, +w: P.U64, +cy: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32, +yy: P.U64, +_fuel_134: Nat, +h: P.U64) -> Bool:
  +yy = P.U64.add(yy, {P.U64{0, 1} : P.U64})
  gif_dispose_bg.while_134(_fuel_134, P.U64.is_lt(yy, P.U64.from_u32(ImgDesc.get_h(d))), yy, d, h, w, canvas, r, g, b, a)

@unsafe def gif_dispose_bg.if_140(cond: Bool, +canvas: List<&2, U32>, +dst: P.U64, +r: U32, +g: U32, +b: U32, +a: U32, +xx: P.U64, +d: ImgDesc, +_fuel_137: Nat, +w: P.U64, +cy: P.U64, +yy: P.U64, +_fuel_134: Nat, +h: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(dst)), r)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 1} : P.U64}))), g)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 2} : P.U64}))), b)
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(dst, {P.U64{0, 3} : P.U64}))), a)
      +xx = P.U64.add(xx, {P.U64{0, 1} : P.U64})
      gif_dispose_bg.while_137(_fuel_137, P.U64.is_lt(xx, P.U64.from_u32(ImgDesc.get_w(d))), xx, d, w, cy, canvas, r, g, b, a, yy, _fuel_134, h)

def gif_dispose_bg.if_139(cond: Bool, +cy: P.U64, +w: P.U64, +cx: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32, +xx: P.U64, +d: ImgDesc, +_fuel_137: Nat, +yy: P.U64, +_fuel_134: Nat, +h: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +dst = P.U64.mul(P.U64.add(P.U64.mul(cy, w), cx), {P.U64{0, 4} : P.U64})
      gif_dispose_bg.if_140(P.U64.is_ge(P.U64.add(dst, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, canvas))), canvas, dst, r, g, b, a, xx, d, _fuel_137, w, cy, yy, _fuel_134, h)

@unsafe def gif_dispose_bg.while_137(_fuel_137: Nat, _cond: Bool, +xx: P.U64, +d: ImgDesc, +w: P.U64, +cy: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32, +yy: P.U64, +_fuel_134: Nat, +h: P.U64) -> Bool:
  match _fuel_137 _cond:
    case 0n _:
      gif_dispose_bg.while_exit_138(xx, d, w, cy, canvas, r, g, b, a, yy, _fuel_134, h)
    case 1n+_ False{}:
      gif_dispose_bg.while_exit_138(xx, d, w, cy, canvas, r, g, b, a, yy, _fuel_134, h)
    case 1n+_fuel_137 True{}:
      +cx = P.U64.add(P.U64.from_u32(ImgDesc.get_left(d)), xx)
      gif_dispose_bg.if_139(P.U64.is_ge(cx, w), cy, w, cx, canvas, r, g, b, a, xx, d, _fuel_137, yy, _fuel_134, h)

def gif_dispose_bg.if_136(cond: Bool, +d: ImgDesc, +w: P.U64, +cy: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32, +yy: P.U64, +_fuel_134: Nat, +h: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +xx = {P.U64{0, 0} : P.U64}
      gif_dispose_bg.while_137(U32.to_nat(65536), P.U64.is_lt(xx, P.U64.from_u32(ImgDesc.get_w(d))), xx, d, w, cy, canvas, r, g, b, a, yy, _fuel_134, h)

@unsafe def gif_dispose_bg.while_134(_fuel_134: Nat, _cond: Bool, +yy: P.U64, +d: ImgDesc, +h: P.U64, +w: P.U64, +canvas: List<&2, U32>, +r: U32, +g: U32, +b: U32, +a: U32) -> Bool:
  match _fuel_134 _cond:
    case 0n _:
      gif_dispose_bg.while_exit_135(yy, d, h, w, canvas, r, g, b, a)
    case 1n+_ False{}:
      gif_dispose_bg.while_exit_135(yy, d, h, w, canvas, r, g, b, a)
    case 1n+_fuel_134 True{}:
      +cy = P.U64.add(P.U64.from_u32(ImgDesc.get_top(d)), yy)
      gif_dispose_bg.if_136(P.U64.is_ge(cy, h), d, w, cy, canvas, r, g, b, a, yy, _fuel_134, h)

def gif_dispose_bg(+canvas: List<&2, U32>, +w: P.U64, +h: P.U64, +d: ImgDesc, +transparent: P.I32, +entries: P.U64, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>, +info: GifInfo) -> Bool:
  +color = gif_bg_color(transparent, entries, active_pal, global_pal, info)
  +r = U32.and(color, {255 : U32})
  +g = U32.and(U32.shrn(color, U32.to_nat({8 : U32})), {255 : U32})
  +b = U32.and(U32.shrn(color, U32.to_nat({16 : U32})), {255 : U32})
  +a = U32.and(U32.shrn(color, U32.to_nat({24 : U32})), {255 : U32})
  +yy = {P.U64{0, 0} : P.U64}
  gif_dispose_bg.while_134(U32.to_nat(65536), P.U64.is_lt(yy, P.U64.from_u32(ImgDesc.get_h(d))), yy, d, h, w, canvas, r, g, b, a)

def gif_handle_image.if_149(cond: Bool, +fail: NextPos, +prep: FramePrep) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      {NextPos{FramePrep.get_pos(prep), {True{} : Bool}} : NextPos}

def gif_handle_image.if_151(cond: Bool, +fail: NextPos, +prep: FramePrep) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      {NextPos{FramePrep.get_pos(prep), {True{} : Bool}} : NextPos}

def gif_handle_image.if_150(cond: Bool, +canvas: List<&2, U32>, +saved: List<&2, U32>, +fail: NextPos, +prep: FramePrep) -> NextPos:
  match cond:
    case True{}:
      gif_handle_image.if_151(Bool.not(gif_copy_same(canvas, saved)), fail, prep)
    case False{}:
      {NextPos{FramePrep.get_pos(prep), {True{} : Bool}} : NextPos}

def gif_handle_image.if_148(cond: Bool, +canvas: List<&2, U32>, +w: P.U64, +h: P.U64, +d: ImgDesc, +gce_transparent: P.I32, +prep: FramePrep, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>, +info: GifInfo, +fail: NextPos, +gce_disposal: U32, +saved: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      gif_handle_image.if_149(Bool.not(gif_dispose_bg(canvas, w, h, d, gce_transparent, FramePrep.get_entries(prep), active_pal, global_pal, info)), fail, prep)
    case False{}:
      gif_handle_image.if_150(U32.is_eq(gce_disposal, {3 : U32}), canvas, saved, fail, prep)

def gif_handle_image.if_147(cond: Bool, +fail: NextPos, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +d: ImgDesc, +canvas: List<&2, U32>, +w: P.U64, +h: P.U64, +prep: FramePrep, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>, +info: GifInfo, +saved: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      +meta = P.List.set_at(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(frame_count)), {GifFrameMeta{gce_delay, gce_disposal, gce_transparent, ImgDesc.get_left(d), ImgDesc.get_top(d), ImgDesc.get_w(d), ImgDesc.get_h(d)} : GifFrameMeta})
      gif_handle_image.if_148(U32.is_eq(gce_disposal, {2 : U32}), canvas, w, h, d, gce_transparent, prep, active_pal, global_pal, info, fail, gce_disposal, saved)

def gif_handle_image.if_146(cond: Bool, +fail: NextPos, +all_rgba: List<&2, U32>, +frame_count: P.U64, +canvas: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +d: ImgDesc, +w: P.U64, +h: P.U64, +prep: FramePrep, +active_pal: List<&2, U32>, +global_pal: List<&2, U32>, +info: GifInfo, +saved: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      gif_handle_image.if_147(Bool.not(gif_store_frame(all_rgba, frame_count, canvas)), fail, meta, frame_count, gce_delay, gce_disposal, gce_transparent, d, canvas, w, h, prep, active_pal, global_pal, info, saved)

def gif_handle_image.if_145(cond: Bool, +fail: NextPos, +indices: List<&2, U32>, +d: ImgDesc, +prep: FramePrep, +active_pal: List<&2, U32>, +gce_transparent: P.I32, +w: P.U64, +h: P.U64, +canvas: List<&2, U32>, +all_rgba: List<&2, U32>, +frame_count: P.U64, +meta: List<&2, GifFrameMeta>, +gce_delay: P.I32, +gce_disposal: U32, +global_pal: List<&2, U32>, +info: GifInfo, +saved: List<&2, U32>) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      gif_handle_image.if_146(Bool.not(gif_draw_frame(indices, d, U32.is_ne(U32.and(ImgDesc.get_packed(d), {64 : U32}), {0 : U32}), FramePrep.get_entries(prep), active_pal, gce_transparent, w, h, canvas)), fail, all_rgba, frame_count, canvas, meta, gce_delay, gce_disposal, gce_transparent, d, w, h, prep, active_pal, global_pal, info, saved)

def gif_handle_image.if_144(cond: Bool, +fail: NextPos, +saved: List<&2, U32>, +canvas: List<&2, U32>, +indices: List<&2, U32>, +d: ImgDesc, +prep: FramePrep, +active_pal: List<&2, U32>, +gce_transparent: P.I32, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +frame_count: P.U64, +meta: List<&2, GifFrameMeta>, +gce_delay: P.I32, +gce_disposal: U32, +global_pal: List<&2, U32>, +info: GifInfo) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      gif_handle_image.if_145(Bool.not(gif_copy_same(saved, canvas)), fail, indices, d, prep, active_pal, gce_transparent, w, h, canvas, all_rgba, frame_count, meta, gce_delay, gce_disposal, global_pal, info, saved)

def gif_handle_image.if_143(cond: Bool, +fail: NextPos, +frame_count: P.U64, +canvas: List<&2, U32>, +gce_transparent: P.I32, +prep: FramePrep, +active_pal: List<&2, U32>, +saved: List<&2, U32>, +indices: List<&2, U32>, +d: ImgDesc, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +gce_delay: P.I32, +gce_disposal: U32, +global_pal: List<&2, U32>, +info: GifInfo) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      gif_handle_image.if_144((P.U64.is_eq(frame_count, {P.U64{0, 0} : P.U64}) && Bool.not(gif_fill_canvas_init(canvas, gce_transparent, FramePrep.get_entries(prep), active_pal))), fail, saved, canvas, indices, d, prep, active_pal, gce_transparent, w, h, all_rgba, frame_count, meta, gce_delay, gce_disposal, global_pal, info)

def gif_handle_image.if_142(cond: Bool, +fail: NextPos, +src: List<&2, U32>, +d: ImgDesc, +info: GifInfo, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +frame_count: P.U64, +canvas: List<&2, U32>, +gce_transparent: P.I32, +saved: List<&2, U32>, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +gce_delay: P.I32, +gce_disposal: U32) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      +prep = gif_prepare_frame(src, d, P.U64.from_u32(GifInfo.get_color_table_entries(info)), global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack)
      gif_handle_image.if_143(Bool.not(FramePrep.get_ok(prep)), fail, frame_count, canvas, gce_transparent, prep, active_pal, saved, indices, d, w, h, all_rgba, meta, gce_delay, gce_disposal, global_pal, info)

def gif_handle_image.if_141(cond: Bool, +fail: NextPos, +d: ImgDesc, +frame_count: P.U64, +max_frames: P.U64, +meta: List<&2, GifFrameMeta>, +src: List<&2, U32>, +info: GifInfo, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +canvas: List<&2, U32>, +gce_transparent: P.I32, +saved: List<&2, U32>, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +gce_delay: P.I32, +gce_disposal: U32) -> NextPos:
  match cond:
    case True{}:
      fail
    case False{}:
      gif_handle_image.if_142((((U32.is_eq(ImgDesc.get_w(d), {0 : U32}) || U32.is_eq(ImgDesc.get_h(d), {0 : U32})) || P.U64.is_ge(frame_count, max_frames)) || P.U64.is_ge(frame_count, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)))), fail, src, d, info, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, frame_count, canvas, gce_transparent, saved, w, h, all_rgba, meta, gce_delay, gce_disposal)

def gif_handle_image(+src: List<&2, U32>, +d: ImgDesc, +info: GifInfo, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64) -> NextPos:
  +fail = {NextPos{ImgDesc.get_pos(d), {False{} : Bool}} : NextPos}
  gif_handle_image.if_141((P.U64.is_gt(P.U64.add(P.U64.from_u32(ImgDesc.get_left(d)), P.U64.from_u32(ImgDesc.get_w(d))), w) || P.U64.is_gt(P.U64.add(P.U64.from_u32(ImgDesc.get_top(d)), P.U64.from_u32(ImgDesc.get_h(d))), h)), fail, d, frame_count, max_frames, meta, src, info, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, canvas, gce_transparent, saved, w, h, all_rgba, gce_delay, gce_disposal)

def gif_read_extension.if_154(cond: Bool, +fail: ExtResult, +gs: GceState) -> ExtResult:
  match cond:
    case True{}:
      fail
    case False{}:
      {ExtResult{GceState.get_pos(gs), {True{} : Bool}, GceState.get_delay(gs), GceState.get_disposal(gs), GceState.get_transparent(gs), {True{} : Bool}} : ExtResult}

def gif_read_extension.if_155(cond: Bool, +fail: ExtResult, +sk: NextPos) -> ExtResult:
  match cond:
    case True{}:
      fail
    case False{}:
      {ExtResult{NextPos.get_pos(sk), {False{} : Bool}, P.I32.from_u32(0), {0 : U32}, P.I32.neg(P.I32.from_u32(1)), {True{} : Bool}} : ExtResult}

def gif_read_extension.if_153(cond: Bool, +src: List<&2, U32>, +pos: P.U64, +fail: ExtResult) -> ExtResult:
  match cond:
    case True{}:
      +gs = gif_read_gce(src, P.U64.add(pos, {P.U64{0, 2} : P.U64}))
      gif_read_extension.if_154(Bool.not(GceState.get_ok(gs)), fail, gs)
    case False{}:
      +sk = gif_skip_subblocks(src, P.U64.add(pos, {P.U64{0, 2} : P.U64}))
      gif_read_extension.if_155(Bool.not(NextPos.get_ok(sk)), fail, sk)

def gif_read_extension.if_152(cond: Bool, +fail: ExtResult, +src: List<&2, U32>, +pos: P.U64) -> ExtResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +label = P.List.get_u32(src, P.U64.to_u32(P.U64.add(pos, {P.U64{0, 1} : P.U64})))
      gif_read_extension.if_153(U32.is_eq(label, {249 : U32}), src, pos, fail)

def gif_read_extension(+src: List<&2, U32>, +pos: P.U64) -> ExtResult:
  +fail = {ExtResult{pos, {False{} : Bool}, P.I32.from_u32(0), {0 : U32}, P.I32.neg(P.I32.from_u32(1)), {False{} : Bool}} : ExtResult}
  gif_read_extension.if_152(P.U64.is_ge(P.U64.add(pos, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), fail, src, pos)

def gif_run_loop.while_exit_157(+pos: P.U64, +src: List<&2, U32>, +done: Bool, +ok: Bool, +guard: P.U64, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64) -> GifRunOut:
  {GifRunOut{frame_count, total_delay, ((ok && P.U64.is_gt(frame_count, {P.U64{0, 0} : P.U64})) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src))))} : GifRunOut}

@unsafe def gif_run_loop.if_161(cond: Bool, +gce_delay: P.I32, +ex: ExtResult, +gce_disposal: U32, +gce_transparent: P.I32, +guard: P.U64, +pos: P.U64, +src: List<&2, U32>, +done: Bool, +ok: Bool, +_fuel_156: Nat, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64) -> GifRunOut:
  match cond:
    case True{}:
      +gce_delay = ExtResult.get_delay(ex)
      +gce_disposal = ExtResult.get_disposal(ex)
      +gce_transparent = ExtResult.get_transparent(ex)
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_run_loop.while_156(_fuel_156, (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)
    case False{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_run_loop.while_156(_fuel_156, (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)

@unsafe def gif_run_loop.if_160(cond: Bool, +ok: Bool, +guard: P.U64, +pos: P.U64, +src: List<&2, U32>, +done: Bool, +_fuel_156: Nat, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64, +ex: ExtResult) -> GifRunOut:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_run_loop.while_156(_fuel_156, (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)
    case False{}:
      +pos = ExtResult.get_pos(ex)
      gif_run_loop.if_161(ExtResult.get_is_gce(ex), gce_delay, ex, gce_disposal, gce_transparent, guard, pos, src, done, ok, _fuel_156, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)

@unsafe def gif_run_loop.if_164(cond: Bool, +ok: Bool, +guard: P.U64, +pos: P.U64, +src: List<&2, U32>, +done: Bool, +_fuel_156: Nat, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64, +r: NextPos) -> GifRunOut:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_run_loop.while_156(_fuel_156, (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)
    case False{}:
      +pos = NextPos.get_pos(r)
      +frame_count = P.U64.add(frame_count, {P.U64{0, 1} : P.U64})
      +total_delay = P.I64.add(total_delay, P.I64.from_i32(gce_delay))
      +gce_delay = P.I32.from_u32(0)
      +gce_disposal = {0 : U32}
      +gce_transparent = P.I32.neg(P.I32.from_u32(1))
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_run_loop.while_156(_fuel_156, (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)

@unsafe def gif_run_loop.if_163(cond: Bool, +ok: Bool, +guard: P.U64, +pos: P.U64, +src: List<&2, U32>, +done: Bool, +_fuel_156: Nat, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64, +d: ImgDesc) -> GifRunOut:
  match cond:
    case True{}:
      +ok = {False{} : Bool}
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_run_loop.while_156(_fuel_156, (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)
    case False{}:
      +r = gif_handle_image(src, d, info, gce_delay, gce_disposal, gce_transparent, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames)
      gif_run_loop.if_164(Bool.not(NextPos.get_ok(r)), ok, guard, pos, src, done, _fuel_156, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay, r)

@unsafe def gif_run_loop.if_162(cond: Bool, +src: List<&2, U32>, +pos: P.U64, +ok: Bool, +info: GifInfo, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64, +guard: P.U64, +done: Bool, +_fuel_156: Nat) -> GifRunOut:
  match cond:
    case True{}:
      +d = gif_read_image_desc(src, pos)
      gif_run_loop.if_163(Bool.not(ImgDesc.get_ok(d)), ok, guard, pos, src, done, _fuel_156, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay, d)
    case False{}:
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_run_loop.while_156(_fuel_156, (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)

def gif_run_loop.if_159(cond: Bool, +src: List<&2, U32>, +pos: P.U64, +ok: Bool, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +guard: P.U64, +done: Bool, +_fuel_156: Nat, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64, +b: U32) -> GifRunOut:
  match cond:
    case True{}:
      +ex = gif_read_extension(src, pos)
      gif_run_loop.if_160(Bool.not(ExtResult.get_ok(ex)), ok, guard, pos, src, done, _fuel_156, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay, ex)
    case False{}:
      gif_run_loop.if_162(U32.is_eq(b, {44 : U32}), src, pos, ok, info, gce_delay, gce_disposal, gce_transparent, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay, guard, done, _fuel_156)

@unsafe def gif_run_loop.if_158(cond: Bool, +done: Bool, +guard: P.U64, +pos: P.U64, +src: List<&2, U32>, +ok: Bool, +_fuel_156: Nat, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64, +b: U32) -> GifRunOut:
  match cond:
    case True{}:
      +done = {True{} : Bool}
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      gif_run_loop.while_156(_fuel_156, (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)
    case False{}:
      gif_run_loop.if_159(U32.is_eq(b, {33 : U32}), src, pos, ok, gce_delay, gce_disposal, gce_transparent, guard, done, _fuel_156, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay, b)

@unsafe def gif_run_loop.while_156(_fuel_156: Nat, _cond: Bool, +pos: P.U64, +src: List<&2, U32>, +done: Bool, +ok: Bool, +guard: P.U64, +gce_delay: P.I32, +gce_disposal: U32, +gce_transparent: P.I32, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +frame_count: P.U64, +max_frames: P.U64, +total_delay: P.I64) -> GifRunOut:
  match _fuel_156 _cond:
    case 0n _:
      gif_run_loop.while_exit_157(pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)
    case 1n+_ False{}:
      gif_run_loop.while_exit_157(pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)
    case 1n+_fuel_156 True{}:
      +b = P.List.get_u32(src, P.U64.to_u32(pos))
      gif_run_loop.if_158(U32.is_eq(b, {59 : U32}), done, guard, pos, src, ok, _fuel_156, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay, b)

def gif_run_loop(+src: List<&2, U32>, +start: P.U64, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +max_frames: P.U64) -> GifRunOut:
  +pos = start
  +frame_count = {P.U64{0, 0} : P.U64}
  +total_delay = {P.I64{0, 0} : P.I64}
  +ok = {True{} : Bool}
  +done = {False{} : Bool}
  +gce_delay = P.I32.from_u32(0)
  +gce_disposal = {0 : U32}
  +gce_transparent = P.I32.neg(P.I32.from_u32(1))
  +guard = {P.U64{0, 0} : P.U64}
  gif_run_loop.while_156(U32.to_nat(65536), (((P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, src))) && Bool.not(done)) && ok) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, done, ok, guard, gce_delay, gce_disposal, gce_transparent, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, frame_count, max_frames, total_delay)

def decode_gif_frames.if_168(cond: Bool, +fail: GifDecodeResult, +run: GifRunOut, +info: GifInfo) -> GifDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      {GifDecodeResult{GifRunOut.get_frames(run), GifInfo.get_width(info), GifInfo.get_height(info), GifRunOut.get_total_delay(run), {True{} : Bool}} : GifDecodeResult}

def decode_gif_frames.if_167(cond: Bool, +fail: GifDecodeResult, +src: List<&2, U32>, +init: NextPos, +info: GifInfo, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +max_frames: P.U64) -> GifDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +run = gif_run_loop(src, NextPos.get_pos(init), info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, max_frames)
      decode_gif_frames.if_168(Bool.not(GifRunOut.get_ok(run)), fail, run, info)

def decode_gif_frames.if_166(cond: Bool, +fail: GifDecodeResult, +src: List<&2, U32>, +info: GifInfo, +cbytes: P.U64, +canvas: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +w: P.U64, +h: P.U64, +all_rgba: List<&2, U32>, +saved: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +max_frames: P.U64) -> GifDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +init = gif_init_canvas_palette(src, info, cbytes, canvas, global_pal, active_pal)
      decode_gif_frames.if_167(Bool.not(NextPos.get_ok(init)), fail, src, init, info, w, h, all_rgba, canvas, saved, global_pal, active_pal, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, max_frames)

def decode_gif_frames.if_165(cond: Bool, +fail: GifDecodeResult, +info: GifInfo, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +indices: List<&2, U32>, +src: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +max_frames: P.U64) -> GifDecodeResult:
  match cond:
    case True{}:
      fail
    case False{}:
      +w = P.U64.from_u32(GifInfo.get_width(info))
      +h = P.U64.from_u32(GifInfo.get_height(info))
      +cbytes = P.U64.mul(P.U64.mul(w, h), {P.U64{0, 4} : P.U64})
      decode_gif_frames.if_166(((((P.U64.is_eq(cbytes, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(cbytes, P.U64.from_u32(P.List.len_u32(U32, all_rgba)))) || P.U64.is_gt(cbytes, P.U64.from_u32(P.List.len_u32(U32, canvas)))) || P.U64.is_gt(cbytes, P.U64.from_u32(P.List.len_u32(U32, saved)))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, indices)), P.U64.mul(w, h))), fail, src, info, cbytes, canvas, global_pal, active_pal, w, h, all_rgba, saved, lzw_scratch, indices, prefix, suffix, first_ch, stack, meta, max_frames)

def decode_gif_frames(+src: List<&2, U32>, +all_rgba: List<&2, U32>, +canvas: List<&2, U32>, +saved: List<&2, U32>, +global_pal: List<&2, U32>, +active_pal: List<&2, U32>, +lzw_scratch: List<&2, U32>, +indices: List<&2, U32>, +prefix: List<&2, U32>, +suffix: List<&2, U32>, +first_ch: List<&2, U32>, +stack: List<&2, U32>, +meta: List<&2, GifFrameMeta>, +max_frames: P.U64) -> GifDecodeResult:
  +info = get_gif_info(src)
  +fail = {GifDecodeResult{{P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {False{} : Bool}} : GifDecodeResult}
  decode_gif_frames.if_165((((((Bool.not(GifInfo.get_valid(info)) || P.U64.is_eq(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 0} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, prefix)), {P.U64{0, 4096} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, suffix)), {P.U64{0, 4096} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, first_ch)), {P.U64{0, 4096} : P.U64})) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, stack)), {P.U64{0, 4096} : P.U64})), fail, info, all_rgba, canvas, saved, indices, src, global_pal, active_pal, lzw_scratch, prefix, suffix, first_ch, stack, meta, max_frames)

def gif_effective_delay_cs.if_169(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 2} : P.I64}
    case False{}:
      v

def gif_effective_delay_cs(+raw_cs: P.I32) -> P.I64:
  +v = P.I64.from_i32(raw_cs)
  gif_effective_delay_cs.if_169(P.I64.is_lt(v, {P.I64{0, 2} : P.I64}), v)

def get_gif_duration_cs.while_exit_171(+i: P.U64, +meta: List<&2, GifFrameMeta>, +sum: P.I64) -> P.I64:
  sum

def get_gif_duration_cs.while_170(_fuel_170: Nat, _cond: Bool, +i: P.U64, +meta: List<&2, GifFrameMeta>, +sum: P.I64) -> P.I64:
  match _fuel_170 _cond:
    case 0n _:
      get_gif_duration_cs.while_exit_171(i, meta, sum)
    case 1n+_ False{}:
      get_gif_duration_cs.while_exit_171(i, meta, sum)
    case 1n+_fuel_170 True{}:
      +sum = P.I64.add(sum, gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(i)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      get_gif_duration_cs.while_170(_fuel_170, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), i, meta, sum)

def get_gif_duration_cs(+meta: List<&2, GifFrameMeta>) -> P.I64:
  +sum = {P.I64{0, 0} : P.I64}
  +i = {P.U64{0, 0} : P.U64}
  get_gif_duration_cs.while_170(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), i, meta, sum)

def get_gif_duration_in_seconds(+meta: List<&2, GifFrameMeta>) -> P.I64:
  P.I64.div(get_gif_duration_cs(meta), {P.I64{0, 100} : P.I64})

def playback_frame_at_time.if_173(cond: Bool, +playback_rate_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      playback_rate_q16
    case False{}:
      {P.I64{0, 65536} : P.I64}

def playback_frame_at_time.while_exit_178(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_179(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_177: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_177(_fuel_177, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_177(_fuel_177: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_177 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_178(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_178(k, meta, t, acc)
    case 1n+_fuel_177 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_179(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_177, t)

def playback_frame_at_time.while_exit_182(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_183(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_181: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_181(_fuel_181, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_181(_fuel_181: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_181 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_182(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_182(k, meta, t, acc)
    case 1n+_fuel_181 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_183(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_181, t)

def playback_frame_at_time.while_exit_185(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_186(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_184: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_184(_fuel_184, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_184(_fuel_184: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_184 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_185(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_185(k, meta, t, acc)
    case 1n+_fuel_184 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_186(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_184, t)

def playback_frame_at_time.if_180(cond: Bool, +t: P.I64, +total: P.I64, +meta: List<&2, GifFrameMeta>) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.sub(total, {P.I64{0, 1} : P.I64})
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_181(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)
    case False{}:
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_184(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

def playback_frame_at_time.if_176(cond: Bool, +t: P.I64, +total: P.I64, +meta: List<&2, GifFrameMeta>) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.mod(t, total)
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_177(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)
    case False{}:
      playback_frame_at_time.if_180(P.I64.is_ge(t, total), t, total, meta)

def playback_frame_at_time.while_exit_189(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_190(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_188: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_188(_fuel_188, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_188(_fuel_188: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_188 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_189(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_189(k, meta, t, acc)
    case 1n+_fuel_188 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_190(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_188, t)

def playback_frame_at_time.while_exit_193(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_194(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_192: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_192(_fuel_192, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_192(_fuel_192: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_192 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_193(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_193(k, meta, t, acc)
    case 1n+_fuel_192 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_194(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_192, t)

def playback_frame_at_time.while_exit_196(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_197(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_195: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_195(_fuel_195, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_195(_fuel_195: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_195 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_196(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_196(k, meta, t, acc)
    case 1n+_fuel_195 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_197(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_195, t)

def playback_frame_at_time.if_191(cond: Bool, +t: P.I64, +total: P.I64, +meta: List<&2, GifFrameMeta>) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.sub(total, {P.I64{0, 1} : P.I64})
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_192(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)
    case False{}:
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_195(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

def playback_frame_at_time.if_187(cond: Bool, +t: P.I64, +total: P.I64, +meta: List<&2, GifFrameMeta>) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.mod(t, total)
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_188(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)
    case False{}:
      playback_frame_at_time.if_191(P.I64.is_ge(t, total), t, total, meta)

def playback_frame_at_time.if_175(cond: Bool, +total: P.I64, +meta: List<&2, GifFrameMeta>, +loop_flag: Bool, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      +total = P.I64.mul(P.I64.from_u64(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), {P.I64{0, 20} : P.I64})
      playback_frame_at_time.if_176(loop_flag, t, total, meta)
    case False{}:
      playback_frame_at_time.if_187(loop_flag, t, total, meta)

def playback_frame_at_time.while_exit_201(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_202(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_200: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_200(_fuel_200, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_200(_fuel_200: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_200 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_201(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_201(k, meta, t, acc)
    case 1n+_fuel_200 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_202(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_200, t)

def playback_frame_at_time.while_exit_205(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_206(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_204: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_204(_fuel_204, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_204(_fuel_204: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_204 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_205(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_205(k, meta, t, acc)
    case 1n+_fuel_204 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_206(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_204, t)

def playback_frame_at_time.while_exit_208(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_209(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_207: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_207(_fuel_207, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_207(_fuel_207: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_207 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_208(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_208(k, meta, t, acc)
    case 1n+_fuel_207 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_209(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_207, t)

def playback_frame_at_time.if_203(cond: Bool, +t: P.I64, +total: P.I64, +meta: List<&2, GifFrameMeta>) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.sub(total, {P.I64{0, 1} : P.I64})
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_204(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)
    case False{}:
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_207(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

def playback_frame_at_time.if_199(cond: Bool, +t: P.I64, +total: P.I64, +meta: List<&2, GifFrameMeta>) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.mod(t, total)
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_200(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)
    case False{}:
      playback_frame_at_time.if_203(P.I64.is_ge(t, total), t, total, meta)

def playback_frame_at_time.while_exit_212(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_213(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_211: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_211(_fuel_211, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_211(_fuel_211: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_211 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_212(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_212(k, meta, t, acc)
    case 1n+_fuel_211 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_213(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_211, t)

def playback_frame_at_time.while_exit_216(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_217(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_215: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_215(_fuel_215, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_215(_fuel_215: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_215 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_216(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_216(k, meta, t, acc)
    case 1n+_fuel_215 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_217(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_215, t)

def playback_frame_at_time.while_exit_219(+k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  P.U64.sub(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 1} : P.U64})

@unsafe def playback_frame_at_time.if_220(cond: Bool, +k: P.U64, +acc: P.I64, +dur: P.I64, +meta: List<&2, GifFrameMeta>, +_fuel_218: Nat, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      k
    case False{}:
      +acc = P.I64.add(acc, dur)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      playback_frame_at_time.while_218(_fuel_218, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

@unsafe def playback_frame_at_time.while_218(_fuel_218: Nat, _cond: Bool, +k: P.U64, +meta: List<&2, GifFrameMeta>, +t: P.I64, +acc: P.I64) -> P.U64:
  match _fuel_218 _cond:
    case 0n _:
      playback_frame_at_time.while_exit_219(k, meta, t, acc)
    case 1n+_ False{}:
      playback_frame_at_time.while_exit_219(k, meta, t, acc)
    case 1n+_fuel_218 True{}:
      +dur = P.I64.mul(gif_effective_delay_cs(GifFrameMeta.get_delay_cs(P.List.get_or(GifFrameMeta, meta, U32.to_nat(P.U64.to_u32(k)), {GifFrameMeta{{P.I32{0} : P.I32}, {0 : U32}, {P.I32{0} : P.I32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : GifFrameMeta}))), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_220(P.I64.is_lt(t, P.I64.add(acc, dur)), k, acc, dur, meta, _fuel_218, t)

def playback_frame_at_time.if_214(cond: Bool, +t: P.I64, +total: P.I64, +meta: List<&2, GifFrameMeta>) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.sub(total, {P.I64{0, 1} : P.I64})
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_215(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)
    case False{}:
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_218(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)

def playback_frame_at_time.if_210(cond: Bool, +t: P.I64, +total: P.I64, +meta: List<&2, GifFrameMeta>) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.mod(t, total)
      +acc = {P.I64{0, 0} : P.I64}
      +k = {P.U64{0, 0} : P.U64}
      playback_frame_at_time.while_211(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), k, meta, t, acc)
    case False{}:
      playback_frame_at_time.if_214(P.I64.is_ge(t, total), t, total, meta)

def playback_frame_at_time.if_198(cond: Bool, +total: P.I64, +meta: List<&2, GifFrameMeta>, +loop_flag: Bool, +t: P.I64) -> P.U64:
  match cond:
    case True{}:
      +total = P.I64.mul(P.I64.from_u64(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta))), {P.I64{0, 20} : P.I64})
      playback_frame_at_time.if_199(loop_flag, t, total, meta)
    case False{}:
      playback_frame_at_time.if_210(loop_flag, t, total, meta)

def playback_frame_at_time.if_174(cond: Bool, +t: P.I64, +time_ms: P.I64, +rate: P.I64, +meta: List<&2, GifFrameMeta>, +loop_flag: Bool) -> P.U64:
  match cond:
    case True{}:
      +t = P.I64.div(P.I64.mul(time_ms, rate), {P.I64{0, 65536} : P.I64})
      +total = P.I64.mul(get_gif_duration_cs(meta), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_175(P.I64.is_le(total, {P.I64{0, 0} : P.I64}), total, meta, loop_flag, t)
    case False{}:
      +total = P.I64.mul(get_gif_duration_cs(meta), {P.I64{0, 10} : P.I64})
      playback_frame_at_time.if_198(P.I64.is_le(total, {P.I64{0, 0} : P.I64}), total, meta, loop_flag, t)

def playback_frame_at_time.if_172(cond: Bool, +playback_rate_q16: P.I64, +time_ms: P.I64, +meta: List<&2, GifFrameMeta>, +loop_flag: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +rate = playback_frame_at_time.if_173(P.I64.is_gt(playback_rate_q16, {P.I64{0, 0} : P.I64}), playback_rate_q16)
      +t = {P.I64{0, 0} : P.I64}
      playback_frame_at_time.if_174(P.I64.is_gt(time_ms, {P.I64{0, 0} : P.I64}), t, time_ms, rate, meta, loop_flag)

def playback_frame_at_time(+meta: List<&2, GifFrameMeta>, +time_ms: P.I64, +loop_flag: Bool, +playback_rate_q16: P.I64) -> P.U64:
  playback_frame_at_time.if_172(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(GifFrameMeta, meta)), {P.U64{0, 0} : P.U64}), playback_rate_q16, time_ms, meta, loop_flag)
