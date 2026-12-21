import Base
import ../../rt/prim.bend as P

type Rect is Data:
  Rect{x: P.I32, y: P.I32, w: P.I32, h: P.I32}

def Rect.get_x(s: Rect) -> P.I32:
  match s:
    case Rect{x, _, _, _}:
      x

def Rect.get_y(s: Rect) -> P.I32:
  match s:
    case Rect{_, y, _, _}:
      y

def Rect.get_w(s: Rect) -> P.I32:
  match s:
    case Rect{_, _, w, _}:
      w

def Rect.get_h(s: Rect) -> P.I32:
  match s:
    case Rect{_, _, _, h}:
      h

def clamp_to_i32.if_2(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 2147483647} : P.I64}
    case False{}:
      v

def clamp_to_i32.if_1(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 2147483648} : P.I64}
    case False{}:
      clamp_to_i32.if_2(P.I64.is_gt(v, {P.I64{0, 2147483647} : P.I64}), v)

def clamp_to_i32(+v: P.I64) -> P.I32:
  +clamped = clamp_to_i32.if_1(P.I64.is_lt(v, {P.I64{4294967295, 2147483648} : P.I64}), v)
  P.I64.to_i32(clamped)

def clamp_nonneg_i32.if_4(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 2147483647} : P.I64}
    case False{}:
      v

def clamp_nonneg_i32.if_3(cond: Bool, +v: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      clamp_nonneg_i32.if_4(P.I64.is_gt(v, {P.I64{0, 2147483647} : P.I64}), v)

def clamp_nonneg_i32(+v: P.I64) -> P.I32:
  +clamped = clamp_nonneg_i32.if_3(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)
  P.I64.to_i32(clamped)

def Rect.new.if_5(cond: Bool, +w: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      w

def Rect.new.if_6(cond: Bool, +h: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      h

def Rect.new(+x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32) -> Rect:
  +cw = Rect.new.if_5(P.I32.is_lt(w, P.I32.from_u32(0)), w)
  +ch = Rect.new.if_6(P.I32.is_lt(h, P.I32.from_u32(0)), h)
  {Rect{x, y, cw, ch} : Rect}

def Rect.right(+self: Rect) -> P.I32:
  clamp_to_i32(P.I64.add(P.I64.from_i32(Rect.get_x(self)), P.I64.from_i32(Rect.get_w(self))))

def Rect.bottom(+self: Rect) -> P.I32:
  clamp_to_i32(P.I64.add(P.I64.from_i32(Rect.get_y(self)), P.I64.from_i32(Rect.get_h(self))))

def Rect.center_x(+self: Rect) -> P.I32:
  clamp_to_i32(P.I64.add(P.I64.from_i32(Rect.get_x(self)), P.I64.div(P.I64.from_i32(Rect.get_w(self)), {P.I64{0, 2} : P.I64})))

def Rect.center_y(+self: Rect) -> P.I32:
  clamp_to_i32(P.I64.add(P.I64.from_i32(Rect.get_y(self)), P.I64.div(P.I64.from_i32(Rect.get_h(self)), {P.I64{0, 2} : P.I64})))

def Rect.inset(+self: Rect, +pad_x: P.I32, +pad_y: P.I32) -> Rect:
  +nx = clamp_to_i32(P.I64.add(P.I64.from_i32(Rect.get_x(self)), P.I64.from_i32(pad_x)))
  +ny = clamp_to_i32(P.I64.add(P.I64.from_i32(Rect.get_y(self)), P.I64.from_i32(pad_y)))
  +nw = clamp_nonneg_i32(P.I64.sub(P.I64.from_i32(Rect.get_w(self)), P.I64.mul({P.I64{0, 2} : P.I64}, P.I64.from_i32(pad_x))))
  +nh = clamp_nonneg_i32(P.I64.sub(P.I64.from_i32(Rect.get_h(self)), P.I64.mul({P.I64{0, 2} : P.I64}, P.I64.from_i32(pad_y))))
  Rect.new(nx, ny, nw, nh)

def Rect.intersect.if_7(cond: Bool, +ax1: P.I64, +bx1: P.I64) -> P.I64:
  match cond:
    case True{}:
      ax1
    case False{}:
      bx1

def Rect.intersect.if_8(cond: Bool, +ay1: P.I64, +by1: P.I64) -> P.I64:
  match cond:
    case True{}:
      ay1
    case False{}:
      by1

def Rect.intersect.if_9(cond: Bool, +ax2: P.I64, +bx2: P.I64) -> P.I64:
  match cond:
    case True{}:
      ax2
    case False{}:
      bx2

def Rect.intersect.if_10(cond: Bool, +ay2: P.I64, +by2: P.I64) -> P.I64:
  match cond:
    case True{}:
      ay2
    case False{}:
      by2

def Rect.intersect(+self: Rect, +other: Rect) -> Rect:
  +ax1 = P.I64.from_i32(Rect.get_x(self))
  +ay1 = P.I64.from_i32(Rect.get_y(self))
  +ax2 = P.I64.add(ax1, P.I64.from_i32(Rect.get_w(self)))
  +ay2 = P.I64.add(ay1, P.I64.from_i32(Rect.get_h(self)))
  +bx1 = P.I64.from_i32(Rect.get_x(other))
  +by1 = P.I64.from_i32(Rect.get_y(other))
  +bx2 = P.I64.add(bx1, P.I64.from_i32(Rect.get_w(other)))
  +by2 = P.I64.add(by1, P.I64.from_i32(Rect.get_h(other)))
  +x1 = Rect.intersect.if_7(P.I64.is_gt(ax1, bx1), ax1, bx1)
  +y1 = Rect.intersect.if_8(P.I64.is_gt(ay1, by1), ay1, by1)
  +x2 = Rect.intersect.if_9(P.I64.is_lt(ax2, bx2), ax2, bx2)
  +y2 = Rect.intersect.if_10(P.I64.is_lt(ay2, by2), ay2, by2)
  +w = clamp_nonneg_i32(P.I64.sub(x2, x1))
  +h = clamp_nonneg_i32(P.I64.sub(y2, y1))
  Rect.new(clamp_to_i32(x1), clamp_to_i32(y1), w, h)

def flex_row_item.if_12(cond: Bool, +raw_gap: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      raw_gap

def flex_row_item.if_13(cond: Bool, +raw_avail: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      raw_avail

def flex_row_item.if_14(cond: Bool, +avail_w: P.I64, +count_i: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(avail_w, count_i)

def flex_row_item.if_11(cond: Bool, +container: Rect, +count: U32, +gap: P.I32, +index: U32) -> Rect:
  match cond:
    case True{}:
      Rect.new(Rect.get_x(container), Rect.get_y(container), P.I32.from_u32(0), Rect.get_h(container))
    case False{}:
      +count_i = P.I64.from_u32(count)
      +gap_i = P.I64.from_i32(gap)
      +raw_gap = P.I64.mul(gap_i, P.I64.sub(count_i, {P.I64{0, 1} : P.I64}))
      +total_gap = flex_row_item.if_12(P.I64.is_lt(raw_gap, {P.I64{0, 0} : P.I64}), raw_gap)
      +raw_avail = P.I64.sub(P.I64.from_i32(Rect.get_w(container)), total_gap)
      +avail_w = flex_row_item.if_13(P.I64.is_lt(raw_avail, {P.I64{0, 0} : P.I64}), raw_avail)
      +item_w = flex_row_item.if_14(P.I64.is_eq(count_i, {P.I64{0, 0} : P.I64}), avail_w, count_i)
      +item_x = P.I64.add(P.I64.from_i32(Rect.get_x(container)), P.I64.mul(P.I64.from_u32(index), P.I64.add(item_w, gap_i)))
      Rect.new(clamp_to_i32(item_x), Rect.get_y(container), clamp_nonneg_i32(item_w), Rect.get_h(container))

def flex_row_item(+container: Rect, +count: U32, +gap: P.I32, +index: U32) -> Rect:
  flex_row_item.if_11((U32.is_eq(count, {0 : U32}) || U32.is_ge(index, count)), container, count, gap, index)

def flex_col_item.if_16(cond: Bool, +raw_gap: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      raw_gap

def flex_col_item.if_17(cond: Bool, +raw_avail: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      raw_avail

def flex_col_item.if_18(cond: Bool, +avail_h: P.I64, +count_i: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.div(avail_h, count_i)

def flex_col_item.if_15(cond: Bool, +container: Rect, +count: U32, +gap: P.I32, +index: U32) -> Rect:
  match cond:
    case True{}:
      Rect.new(Rect.get_x(container), Rect.get_y(container), Rect.get_w(container), P.I32.from_u32(0))
    case False{}:
      +count_i = P.I64.from_u32(count)
      +gap_i = P.I64.from_i32(gap)
      +raw_gap = P.I64.mul(gap_i, P.I64.sub(count_i, {P.I64{0, 1} : P.I64}))
      +total_gap = flex_col_item.if_16(P.I64.is_lt(raw_gap, {P.I64{0, 0} : P.I64}), raw_gap)
      +raw_avail = P.I64.sub(P.I64.from_i32(Rect.get_h(container)), total_gap)
      +avail_h = flex_col_item.if_17(P.I64.is_lt(raw_avail, {P.I64{0, 0} : P.I64}), raw_avail)
      +item_h = flex_col_item.if_18(P.I64.is_eq(count_i, {P.I64{0, 0} : P.I64}), avail_h, count_i)
      +item_y = P.I64.add(P.I64.from_i32(Rect.get_y(container)), P.I64.mul(P.I64.from_u32(index), P.I64.add(item_h, gap_i)))
      Rect.new(Rect.get_x(container), clamp_to_i32(item_y), Rect.get_w(container), clamp_nonneg_i32(item_h))

def flex_col_item(+container: Rect, +count: U32, +gap: P.I32, +index: U32) -> Rect:
  flex_col_item.if_15((U32.is_eq(count, {0 : U32}) || U32.is_ge(index, count)), container, count, gap, index)

def center_in(+container: Rect, +child_w: P.I32, +child_h: P.I32) -> Rect:
  +cx = P.I64.add(P.I64.from_i32(Rect.get_x(container)), P.I64.div(P.I64.sub(P.I64.from_i32(Rect.get_w(container)), P.I64.from_i32(child_w)), {P.I64{0, 2} : P.I64}))
  +cy = P.I64.add(P.I64.from_i32(Rect.get_y(container)), P.I64.div(P.I64.sub(P.I64.from_i32(Rect.get_h(container)), P.I64.from_i32(child_h)), {P.I64{0, 2} : P.I64}))
  Rect.new(clamp_to_i32(cx), clamp_to_i32(cy), child_w, child_h)
