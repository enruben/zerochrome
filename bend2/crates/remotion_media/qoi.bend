import Base
import ../../rt/prim.bend as P

type QoiHeader is Data:
  QoiHeader{width: U32, height: U32, channels: U32}

def QoiHeader.get_width(s: QoiHeader) -> U32:
  match s:
    case QoiHeader{width, _, _}:
      width

def QoiHeader.get_height(s: QoiHeader) -> U32:
  match s:
    case QoiHeader{_, height, _}:
      height

def QoiHeader.get_channels(s: QoiHeader) -> U32:
  match s:
    case QoiHeader{_, _, channels}:
      channels

type QoiPx is Data:
  QoiPx{r: U32, g: U32, b: U32, a: U32}

def QoiPx.get_r(s: QoiPx) -> U32:
  match s:
    case QoiPx{r, _, _, _}:
      r

def QoiPx.get_g(s: QoiPx) -> U32:
  match s:
    case QoiPx{_, g, _, _}:
      g

def QoiPx.get_b(s: QoiPx) -> U32:
  match s:
    case QoiPx{_, _, b, _}:
      b

def QoiPx.get_a(s: QoiPx) -> U32:
  match s:
    case QoiPx{_, _, _, a}:
      a

type QoiState is Data:
  QoiState{px: QoiPx, pos: P.U64, run: U32}

def QoiState.get_px(s: QoiState) -> QoiPx:
  match s:
    case QoiState{px, _, _}:
      px

def QoiState.get_pos(s: QoiState) -> P.U64:
  match s:
    case QoiState{_, pos, _}:
      pos

def QoiState.get_run(s: QoiState) -> U32:
  match s:
    case QoiState{_, _, run}:
      run

def read_u32_be.if_1(cond: Bool, +bytes: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(U32.or(U32.or(U32.shln(P.List.get_u32(bytes, P.U64.to_u32(off)), U32.to_nat({24 : U32})), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), U32.to_nat({16 : U32}))), U32.shln(P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), U32.to_nat({8 : U32}))), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))))

def read_u32_be(+bytes: List<&2, U32>, +off: P.U64) -> U32:
  read_u32_be.if_1(P.U64.is_ge(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes))), bytes, off)

def qoi_hash(+px: QoiPx) -> P.U64:
  P.U64.and(P.U64.add(P.U64.add(P.U64.add(P.U64.mul(P.U64.from_u32(QoiPx.get_r(px)), {P.U64{0, 3} : P.U64}), P.U64.mul(P.U64.from_u32(QoiPx.get_g(px)), {P.U64{0, 5} : P.U64})), P.U64.mul(P.U64.from_u32(QoiPx.get_b(px)), {P.U64{0, 7} : P.U64})), P.U64.mul(P.U64.from_u32(QoiPx.get_a(px)), {P.U64{0, 11} : P.U64})), {P.U64{0, 63} : P.U64})

def parse_qoi_header.if_4(cond: Bool, +width: U32, +height: U32, +channels: U32) -> Maybe<&2, QoiHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, QoiHeader>}
    case False{}:
      {Some{{QoiHeader{width, height, channels} : QoiHeader}} : Maybe<&2, QoiHeader>}

def parse_qoi_header.if_3(cond: Bool, +bytes: List<&2, U32>) -> Maybe<&2, QoiHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, QoiHeader>}
    case False{}:
      +width = read_u32_be(bytes, {P.U64{0, 4} : P.U64})
      +height = read_u32_be(bytes, {P.U64{0, 8} : P.U64})
      +channels = P.List.get_u32(bytes, {12 : U32})
      parse_qoi_header.if_4(((U32.is_eq(width, {0 : U32}) || U32.is_eq(height, {0 : U32})) || (U32.is_ne(channels, {3 : U32}) && U32.is_ne(channels, {4 : U32}))), width, height, channels)

def parse_qoi_header.if_2(cond: Bool, +bytes: List<&2, U32>) -> Maybe<&2, QoiHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, QoiHeader>}
    case False{}:
      parse_qoi_header.if_3((((U32.is_ne(P.List.get_u32(bytes, {0 : U32}), {113 : U32}) || U32.is_ne(P.List.get_u32(bytes, {1 : U32}), {111 : U32})) || U32.is_ne(P.List.get_u32(bytes, {2 : U32}), {105 : U32})) || U32.is_ne(P.List.get_u32(bytes, {3 : U32}), {102 : U32})), bytes)

def parse_qoi_header(+bytes: List<&2, U32>) -> Maybe<&2, QoiHeader>:
  parse_qoi_header.if_2(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 14} : P.U64}), bytes)

def decode_qoi_diff(+px: QoiPx, +b1: U32) -> QoiPx:
  +dr = U32.and(U32.shrn(b1, U32.to_nat({4 : U32})), {3 : U32})
  +dg = U32.and(U32.shrn(b1, U32.to_nat({2 : U32})), {3 : U32})
  +db = U32.and(b1, {3 : U32})
  {QoiPx{U32.and(((QoiPx.get_r(px) + dr : U32) + {254 : U32} : U32), {255 : U32}), U32.and(((QoiPx.get_g(px) + dg : U32) + {254 : U32} : U32), {255 : U32}), U32.and(((QoiPx.get_b(px) + db : U32) + {254 : U32} : U32), {255 : U32}), QoiPx.get_a(px)} : QoiPx}

def decode_qoi_luma(+px: QoiPx, +b1: U32, +b2: U32) -> QoiPx:
  +vg = P.I32.sub(P.I32.from_u32(U32.and(b1, {63 : U32})), P.I32.from_u32(32))
  +dr_dg = P.I32.sub(P.I32.from_u32(U32.and(U32.shrn(b2, U32.to_nat({4 : U32})), {15 : U32})), P.I32.from_u32(8))
  +db_dg = P.I32.sub(P.I32.from_u32(U32.and(b2, {15 : U32})), P.I32.from_u32(8))
  {QoiPx{P.I32.to_u32(P.I32.and(P.I32.add(P.I32.add(P.I32.add(P.I32.from_u32(QoiPx.get_r(px)), vg), dr_dg), P.I32.from_u32(256)), P.I32.from_u32(255))), P.I32.to_u32(P.I32.and(P.I32.add(P.I32.add(P.I32.from_u32(QoiPx.get_g(px)), vg), P.I32.from_u32(256)), P.I32.from_u32(255))), P.I32.to_u32(P.I32.and(P.I32.add(P.I32.add(P.I32.add(P.I32.from_u32(QoiPx.get_b(px)), vg), db_dg), P.I32.from_u32(256)), P.I32.from_u32(255))), QoiPx.get_a(px)} : QoiPx}

def decode_qoi_literal.if_6(cond: Bool, +bytes: List<&2, U32>, +p: P.U64, +prev: QoiPx, +end_limit: P.U64) -> QoiState:
  match cond:
    case True{}:
      +px = {QoiPx{P.List.get_u32(bytes, P.U64.to_u32(p)), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(p, {P.U64{0, 1} : P.U64}))), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(p, {P.U64{0, 2} : P.U64}))), QoiPx.get_a(prev)} : QoiPx}
      {QoiState{px, P.U64.add(p, {P.U64{0, 3} : P.U64}), {0 : U32}} : QoiState}
    case False{}:
      {QoiState{prev, end_limit, {0 : U32}} : QoiState}

def decode_qoi_literal.if_7(cond: Bool, +bytes: List<&2, U32>, +p: P.U64, +prev: QoiPx, +end_limit: P.U64) -> QoiState:
  match cond:
    case True{}:
      +px = {QoiPx{P.List.get_u32(bytes, P.U64.to_u32(p)), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(p, {P.U64{0, 1} : P.U64}))), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(p, {P.U64{0, 2} : P.U64}))), P.List.get_u32(bytes, P.U64.to_u32(P.U64.add(p, {P.U64{0, 3} : P.U64})))} : QoiPx}
      {QoiState{px, P.U64.add(p, {P.U64{0, 4} : P.U64}), {0 : U32}} : QoiState}
    case False{}:
      {QoiState{prev, end_limit, {0 : U32}} : QoiState}

def decode_qoi_literal.if_5(cond: Bool, +p: P.U64, +end_limit: P.U64, +bytes: List<&2, U32>, +prev: QoiPx) -> QoiState:
  match cond:
    case True{}:
      decode_qoi_literal.if_6((P.U64.is_lt(P.U64.add(p, {P.U64{0, 2} : P.U64}), end_limit) && P.U64.is_lt(P.U64.add(p, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes)))), bytes, p, prev, end_limit)
    case False{}:
      decode_qoi_literal.if_7((P.U64.is_lt(P.U64.add(p, {P.U64{0, 3} : P.U64}), end_limit) && P.U64.is_lt(P.U64.add(p, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, bytes)))), bytes, p, prev, end_limit)

def decode_qoi_literal(+bytes: List<&2, U32>, +p: P.U64, +end_limit: P.U64, +b1: U32, +prev: QoiPx) -> QoiState:
  decode_qoi_literal.if_5(U32.is_eq(b1, {254 : U32}), p, end_limit, bytes, prev)

def decode_qoi_chunk.if_10(cond: Bool, +table: List<&2, QoiPx>, +h: P.U64, +next: QoiState) -> QoiState:
  match cond:
    case True{}:
      +table = P.List.set_at(QoiPx, table, U32.to_nat(P.U64.to_u32(h)), QoiState.get_px(next))
      next
    case False{}:
      next

def decode_qoi_chunk.if_13(cond: Bool, +table: List<&2, QoiPx>, +h: P.U64, +next: QoiState) -> QoiState:
  match cond:
    case True{}:
      +table = P.List.set_at(QoiPx, table, U32.to_nat(P.U64.to_u32(h)), QoiState.get_px(next))
      next
    case False{}:
      next

def decode_qoi_chunk.if_14(cond: Bool, +table: List<&2, QoiPx>, +h: P.U64, +next: QoiState) -> QoiState:
  match cond:
    case True{}:
      +table = P.List.set_at(QoiPx, table, U32.to_nat(P.U64.to_u32(h)), QoiState.get_px(next))
      next
    case False{}:
      next

def decode_qoi_chunk.if_12(cond: Bool, +next: QoiState, +table: List<&2, QoiPx>, +idx: P.U64) -> QoiState:
  match cond:
    case True{}:
      +h = qoi_hash(QoiState.get_px(next))
      decode_qoi_chunk.if_13(P.U64.is_lt(h, P.U64.from_u32(P.List.len_u32(QoiPx, table))), table, h, next)
    case False{}:
      +h = qoi_hash(QoiState.get_px(next))
      decode_qoi_chunk.if_14(P.U64.is_lt(h, P.U64.from_u32(P.List.len_u32(QoiPx, table))), table, h, next)

def decode_qoi_chunk.if_16(cond: Bool, +table: List<&2, QoiPx>, +h: P.U64, +next: QoiState) -> QoiState:
  match cond:
    case True{}:
      +table = P.List.set_at(QoiPx, table, U32.to_nat(P.U64.to_u32(h)), QoiState.get_px(next))
      next
    case False{}:
      next

def decode_qoi_chunk.if_19(cond: Bool, +table: List<&2, QoiPx>, +h: P.U64, +next: QoiState) -> QoiState:
  match cond:
    case True{}:
      +table = P.List.set_at(QoiPx, table, U32.to_nat(P.U64.to_u32(h)), QoiState.get_px(next))
      next
    case False{}:
      next

def decode_qoi_chunk.if_20(cond: Bool, +table: List<&2, QoiPx>, +h: P.U64, +next: QoiState) -> QoiState:
  match cond:
    case True{}:
      +table = P.List.set_at(QoiPx, table, U32.to_nat(P.U64.to_u32(h)), QoiState.get_px(next))
      next
    case False{}:
      next

def decode_qoi_chunk.if_18(cond: Bool, +next: QoiState, +st: QoiState, +b1: U32, +bytes: List<&2, U32>, +p: P.U64, +table: List<&2, QoiPx>, +end_limit: P.U64) -> QoiState:
  match cond:
    case True{}:
      +h = qoi_hash(QoiState.get_px(next))
      decode_qoi_chunk.if_19(P.U64.is_lt(h, P.U64.from_u32(P.List.len_u32(QoiPx, table))), table, h, next)
    case False{}:
      +h = qoi_hash(QoiState.get_px(next))
      decode_qoi_chunk.if_20(P.U64.is_lt(h, P.U64.from_u32(P.List.len_u32(QoiPx, table))), table, h, next)

def decode_qoi_chunk.if_21(cond: Bool, +table: List<&2, QoiPx>, +h: P.U64, +next: QoiState) -> QoiState:
  match cond:
    case True{}:
      +table = P.List.set_at(QoiPx, table, U32.to_nat(P.U64.to_u32(h)), QoiState.get_px(next))
      next
    case False{}:
      next

def decode_qoi_chunk.if_17(cond: Bool, +p: P.U64, +end_limit: P.U64, +bytes: List<&2, U32>, +next: QoiState, +st: QoiState, +b1: U32, +table: List<&2, QoiPx>) -> QoiState:
  match cond:
    case True{}:
      decode_qoi_chunk.if_18((P.U64.is_lt(p, end_limit) && P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, bytes)))), next, st, b1, bytes, p, table, end_limit)
    case False{}:
      +h = qoi_hash(QoiState.get_px(next))
      decode_qoi_chunk.if_21(P.U64.is_lt(h, P.U64.from_u32(P.List.len_u32(QoiPx, table))), table, h, next)

def decode_qoi_chunk.if_15(cond: Bool, +next: QoiState, +st: QoiState, +b1: U32, +table: List<&2, QoiPx>, +p: P.U64, +end_limit: P.U64, +bytes: List<&2, U32>) -> QoiState:
  match cond:
    case True{}:
      +h = qoi_hash(QoiState.get_px(next))
      decode_qoi_chunk.if_16(P.U64.is_lt(h, P.U64.from_u32(P.List.len_u32(QoiPx, table))), table, h, next)
    case False{}:
      decode_qoi_chunk.if_17(U32.is_eq(U32.and(b1, {192 : U32}), {128 : U32}), p, end_limit, bytes, next, st, b1, table)

def decode_qoi_chunk.if_11(cond: Bool, +b1: U32, +table: List<&2, QoiPx>, +next: QoiState, +st: QoiState, +p: P.U64, +end_limit: P.U64, +bytes: List<&2, U32>) -> QoiState:
  match cond:
    case True{}:
      +idx = P.U64.from_u32(U32.and(b1, {63 : U32}))
      decode_qoi_chunk.if_12(P.U64.is_lt(idx, P.U64.from_u32(P.List.len_u32(QoiPx, table))), next, table, idx)
    case False{}:
      decode_qoi_chunk.if_15(U32.is_eq(U32.and(b1, {192 : U32}), {64 : U32}), next, st, b1, table, p, end_limit, bytes)

def decode_qoi_chunk.if_9(cond: Bool, +next: QoiState, +bytes: List<&2, U32>, +p: P.U64, +end_limit: P.U64, +b1: U32, +st: QoiState, +table: List<&2, QoiPx>) -> QoiState:
  match cond:
    case True{}:
      +next = decode_qoi_literal(bytes, p, end_limit, b1, QoiState.get_px(st))
      +h = qoi_hash(QoiState.get_px(next))
      decode_qoi_chunk.if_10(P.U64.is_lt(h, P.U64.from_u32(P.List.len_u32(QoiPx, table))), table, h, next)
    case False{}:
      decode_qoi_chunk.if_11(U32.is_eq(U32.and(b1, {192 : U32}), {0 : U32}), b1, table, next, st, p, end_limit, bytes)

def decode_qoi_chunk.if_8(cond: Bool, +st: QoiState, +bytes: List<&2, U32>, +end_limit: P.U64, +table: List<&2, QoiPx>) -> QoiState:
  match cond:
    case True{}:
      st
    case False{}:
      +b1 = P.List.get_u32(bytes, P.U64.to_u32(QoiState.get_pos(st)))
      +p = P.U64.add(QoiState.get_pos(st), {P.U64{0, 1} : P.U64})
      +next = {QoiState{QoiState.get_px(st), p, {0 : U32}} : QoiState}
      decode_qoi_chunk.if_9((U32.is_eq(b1, {254 : U32}) || U32.is_eq(b1, {255 : U32})), next, bytes, p, end_limit, b1, st, table)

def decode_qoi_chunk(+bytes: List<&2, U32>, +end_limit: P.U64, +st: QoiState, +table: List<&2, QoiPx>) -> QoiState:
  decode_qoi_chunk.if_8((P.U64.is_ge(QoiState.get_pos(st), end_limit) || P.U64.is_ge(QoiState.get_pos(st), P.U64.from_u32(P.List.len_u32(U32, bytes)))), st, bytes, end_limit, table)

def decode_qoi_rgba.while_exit_25(+pix: P.U64, +total_pixels: P.U64, +out_pos: P.U64, +out_rgba: List<&2, U32>, +st: QoiState, +end_limit: P.U64, +bytes: List<&2, U32>, +table: List<&2, QoiPx>, +hdr: QoiHeader) -> Maybe<&2, QoiHeader>:
  {Some{hdr} : Maybe<&2, QoiHeader>}

@unsafe def decode_qoi_rgba.if_27(cond: Bool, +st: QoiState, +bytes: List<&2, U32>, +end_limit: P.U64, +table: List<&2, QoiPx>, +out_rgba: List<&2, U32>, +out_pos: P.U64, +pix: P.U64, +total_pixels: P.U64, +_fuel_24: Nat, +hdr: QoiHeader) -> Maybe<&2, QoiHeader>:
  match cond:
    case True{}:
      +st = decode_qoi_chunk(bytes, end_limit, st, {Nil{} : List<&2, QoiPx>})
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(out_pos)), QoiPx.get_r(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 1} : P.U64}))), QoiPx.get_g(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 2} : P.U64}))), QoiPx.get_b(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 3} : P.U64}))), QoiPx.get_a(QoiState.get_px(st)))
      +out_pos = P.U64.add(out_pos, {P.U64{0, 4} : P.U64})
      +pix = P.U64.add(pix, {P.U64{0, 1} : P.U64})
      decode_qoi_rgba.while_24(_fuel_24, (P.U64.is_lt(pix, total_pixels) && P.U64.is_lt(P.U64.add(out_pos, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba)))), pix, total_pixels, out_pos, out_rgba, st, end_limit, bytes, table, hdr)
    case False{}:
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(out_pos)), QoiPx.get_r(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 1} : P.U64}))), QoiPx.get_g(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 2} : P.U64}))), QoiPx.get_b(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 3} : P.U64}))), QoiPx.get_a(QoiState.get_px(st)))
      +out_pos = P.U64.add(out_pos, {P.U64{0, 4} : P.U64})
      +pix = P.U64.add(pix, {P.U64{0, 1} : P.U64})
      decode_qoi_rgba.while_24(_fuel_24, (P.U64.is_lt(pix, total_pixels) && P.U64.is_lt(P.U64.add(out_pos, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba)))), pix, total_pixels, out_pos, out_rgba, st, end_limit, bytes, table, hdr)

@unsafe def decode_qoi_rgba.if_26(cond: Bool, +st: QoiState, +out_rgba: List<&2, U32>, +out_pos: P.U64, +pix: P.U64, +total_pixels: P.U64, +_fuel_24: Nat, +end_limit: P.U64, +bytes: List<&2, U32>, +table: List<&2, QoiPx>, +hdr: QoiHeader) -> Maybe<&2, QoiHeader>:
  match cond:
    case True{}:
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(out_pos)), QoiPx.get_r(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 1} : P.U64}))), QoiPx.get_g(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 2} : P.U64}))), QoiPx.get_b(QoiState.get_px(st)))
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(out_pos, {P.U64{0, 3} : P.U64}))), QoiPx.get_a(QoiState.get_px(st)))
      +out_pos = P.U64.add(out_pos, {P.U64{0, 4} : P.U64})
      +pix = P.U64.add(pix, {P.U64{0, 1} : P.U64})
      decode_qoi_rgba.while_24(_fuel_24, (P.U64.is_lt(pix, total_pixels) && P.U64.is_lt(P.U64.add(out_pos, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba)))), pix, total_pixels, out_pos, out_rgba, st, end_limit, bytes, table, hdr)
    case False{}:
      decode_qoi_rgba.if_27(P.U64.is_lt(QoiState.get_pos(st), end_limit), st, bytes, end_limit, table, out_rgba, out_pos, pix, total_pixels, _fuel_24, hdr)

@unsafe def decode_qoi_rgba.while_24(_fuel_24: Nat, _cond: Bool, +pix: P.U64, +total_pixels: P.U64, +out_pos: P.U64, +out_rgba: List<&2, U32>, +st: QoiState, +end_limit: P.U64, +bytes: List<&2, U32>, +table: List<&2, QoiPx>, +hdr: QoiHeader) -> Maybe<&2, QoiHeader>:
  match _fuel_24 _cond:
    case 0n _:
      decode_qoi_rgba.while_exit_25(pix, total_pixels, out_pos, out_rgba, st, end_limit, bytes, table, hdr)
    case 1n+_ False{}:
      decode_qoi_rgba.while_exit_25(pix, total_pixels, out_pos, out_rgba, st, end_limit, bytes, table, hdr)
    case 1n+_fuel_24 True{}:
      decode_qoi_rgba.if_26(U32.is_gt(QoiState.get_run(st), {0 : U32}), st, out_rgba, out_pos, pix, total_pixels, _fuel_24, end_limit, bytes, table, hdr)

def decode_qoi_rgba.if_23(cond: Bool, +bytes: List<&2, U32>, +hdr: QoiHeader, +out_rgba: List<&2, U32>) -> Maybe<&2, QoiHeader>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, QoiHeader>}
    case False{}:
      +end_limit = P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 8} : P.U64})
      +total_pixels = P.U64.mul(P.U64.from_u32(QoiHeader.get_width(hdr)), P.U64.from_u32(QoiHeader.get_height(hdr)))
      +table = P.List.repeat(QoiPx, {64 : U32}, {QoiPx{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : QoiPx})
      +st = {QoiState{{QoiPx{{0 : U32}, {0 : U32}, {0 : U32}, {255 : U32}} : QoiPx}, {P.U64{0, 14} : P.U64}, {0 : U32}} : QoiState}
      +pix = {P.U64{0, 0} : P.U64}
      +out_pos = {P.U64{0, 0} : P.U64}
      decode_qoi_rgba.while_24(U32.to_nat(65536), (P.U64.is_lt(pix, total_pixels) && P.U64.is_lt(P.U64.add(out_pos, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba)))), pix, total_pixels, out_pos, out_rgba, st, end_limit, bytes, table, hdr)

def decode_qoi_rgba.match_22(+scrut: Maybe<&2, QoiHeader>, +bytes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Maybe<&2, QoiHeader>:
  match scrut:
    case Some{+v}:
      +hdr = v
      decode_qoi_rgba.if_23(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, bytes)), {P.U64{0, 22} : P.U64}), bytes, hdr, out_rgba)
    case None{}:
      {None{} : Maybe<&2, QoiHeader>}

def decode_qoi_rgba(+bytes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Maybe<&2, QoiHeader>:
  decode_qoi_rgba.match_22(parse_qoi_header(bytes), bytes, out_rgba)
