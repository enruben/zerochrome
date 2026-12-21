import Base
import ../../rt/prim.bend as P
import ./premul2.bend as M_premul2
import ./util2.bend as M_util2

type LayerSlot is Data:
  LayerSlot{offset: P.U64, w: U32, h: U32, opacity_q16: P.I64, blend: U32, used: Bool}

def LayerSlot.get_offset(s: LayerSlot) -> P.U64:
  match s:
    case LayerSlot{offset, _, _, _, _, _}:
      offset

def LayerSlot.get_w(s: LayerSlot) -> U32:
  match s:
    case LayerSlot{_, w, _, _, _, _}:
      w

def LayerSlot.get_h(s: LayerSlot) -> U32:
  match s:
    case LayerSlot{_, _, h, _, _, _}:
      h

def LayerSlot.get_opacity_q16(s: LayerSlot) -> P.I64:
  match s:
    case LayerSlot{_, _, _, opacity_q16, _, _}:
      opacity_q16

def LayerSlot.get_blend(s: LayerSlot) -> U32:
  match s:
    case LayerSlot{_, _, _, _, blend, _}:
      blend

def LayerSlot.get_used(s: LayerSlot) -> Bool:
  match s:
    case LayerSlot{_, _, _, _, _, used}:
      used

type LayerStack is Data:
  LayerStack{mem: List<&2, U32>, slots: List<&2, LayerSlot>, used_bytes: P.U64, depth: U32, w: U32, h: U32}

def LayerStack.get_mem(s: LayerStack) -> List<&2, U32>:
  match s:
    case LayerStack{mem, _, _, _, _, _}:
      mem

def LayerStack.get_slots(s: LayerStack) -> List<&2, LayerSlot>:
  match s:
    case LayerStack{_, slots, _, _, _, _}:
      slots

def LayerStack.get_used_bytes(s: LayerStack) -> P.U64:
  match s:
    case LayerStack{_, _, used_bytes, _, _, _}:
      used_bytes

def LayerStack.get_depth(s: LayerStack) -> U32:
  match s:
    case LayerStack{_, _, _, depth, _, _}:
      depth

def LayerStack.get_w(s: LayerStack) -> U32:
  match s:
    case LayerStack{_, _, _, _, w, _}:
      w

def LayerStack.get_h(s: LayerStack) -> U32:
  match s:
    case LayerStack{_, _, _, _, _, h}:
      h

def layer_stride_checked.if_2(cond: Bool, +total: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      P.U64.mul(total, {P.U64{0, 4} : P.U64})

def layer_stride_checked.if_1(cond: Bool, +total: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      layer_stride_checked.if_2(P.U64.is_eq(total, {P.U64{0, 0} : P.U64}), total)

def layer_stride_checked(+w: U32, +h: U32) -> P.U64:
  +total = P.U64.mul(P.U64.from_u32(w), P.U64.from_u32(h))
  layer_stride_checked.if_1(P.U64.is_gt(total, {P.U64{1073741823, 4294967295} : P.U64}), total)

def layer_offset_ok.if_3(cond: Bool, +stride: P.U64, +cap: P.U64, +used: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      P.U64.is_le(stride, P.U64.sub(cap, used))

def layer_offset_ok(+used: P.U64, +stride: P.U64, +cap: P.U64) -> Bool:
  layer_offset_ok.if_3((P.U64.is_eq(stride, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(used, cap)), stride, cap, used)

def LayerStack.new(+mem: List<&2, U32>, +slots: List<&2, LayerSlot>, +w: U32, +h: U32) -> LayerStack:
  {LayerStack{mem, slots, {P.U64{0, 0} : P.U64}, {0 : U32}, w, h} : LayerStack}

def LayerStack.push.while_exit_7(+i: P.U64, +end: P.U64, +self: LayerStack, +depth_idx: P.U64, +off: P.U64, +opacity_q16: P.I64, +blend: U32) -> Bool:
  {True{} : Bool}

@unsafe def LayerStack.push.if_8(cond: Bool, +self: LayerStack, +i: P.U64, +end: P.U64, +_fuel_6: Nat, +depth_idx: P.U64, +off: P.U64, +opacity_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      LayerStack.push.while_6(_fuel_6, P.U64.is_lt(i, end), i, end, self, depth_idx, off, opacity_q16, blend)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      LayerStack.push.while_6(_fuel_6, P.U64.is_lt(i, end), i, end, self, depth_idx, off, opacity_q16, blend)

@unsafe def LayerStack.push.while_6(_fuel_6: Nat, _cond: Bool, +i: P.U64, +end: P.U64, +self: LayerStack, +depth_idx: P.U64, +off: P.U64, +opacity_q16: P.I64, +blend: U32) -> Bool:
  match _fuel_6 _cond:
    case 0n _:
      LayerStack.push.while_exit_7(i, end, self, depth_idx, off, opacity_q16, blend)
    case 1n+_ False{}:
      LayerStack.push.while_exit_7(i, end, self, depth_idx, off, opacity_q16, blend)
    case 1n+_fuel_6 True{}:
      LayerStack.push.if_8(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, LayerStack.get_mem(self)))), self, i, end, _fuel_6, depth_idx, off, opacity_q16, blend)

def LayerStack.push.if_5(cond: Bool, +self: LayerStack, +stride: P.U64, +depth_idx: P.U64, +opacity_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +off = LayerStack.get_used_bytes(self)
      +end = P.U64.add(off, stride)
      +i = off
      LayerStack.push.while_6(U32.to_nat(65536), P.U64.is_lt(i, end), i, end, self, depth_idx, off, opacity_q16, blend)

def LayerStack.push.if_4(cond: Bool, +self: LayerStack, +stride: P.U64, +depth_idx: P.U64, +opacity_q16: P.I64, +blend: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      LayerStack.push.if_5(Bool.not(layer_offset_ok(LayerStack.get_used_bytes(self), stride, P.U64.from_u32(P.List.len_u32(U32, LayerStack.get_mem(self))))), self, stride, depth_idx, opacity_q16, blend)

def LayerStack.push(+self: LayerStack, +opacity_q16: P.I64, +blend: U32) -> Bool:
  +stride = layer_stride_checked(LayerStack.get_w(self), LayerStack.get_h(self))
  +depth_idx = P.U64.from_u32(LayerStack.get_depth(self))
  LayerStack.push.if_4((P.U64.is_eq(stride, {P.U64{0, 0} : P.U64}) || P.U64.is_ge(depth_idx, P.U64.from_u32(P.List.len_u32(LayerSlot, LayerStack.get_slots(self))))), self, stride, depth_idx, opacity_q16, blend)

def LayerStack.current_buf.unpack_13(tup: P.Tup2<List<&2, U32>, List<&2, U32>>) -> List<&2, U32>:
  match tup:
    case P.Tup2{+want, +_}:
      want

def LayerStack.current_buf.unpack_12(tup: P.Tup2<List<&2, U32>, List<&2, U32>>, +stride: P.U64) -> List<&2, U32>:
  match tup:
    case P.Tup2{+_, +rest}:
      LayerStack.current_buf.unpack_13(P.List.split_at(U32, rest, P.U64.to_u32(stride)))

def LayerStack.current_buf.if_11(cond: Bool, +self: LayerStack, +slot: LayerSlot, +stride: P.U64) -> List<&2, U32>:
  match cond:
    case True{}:
      P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, LayerStack.get_mem(self), {0 : U32}))
    case False{}:
      LayerStack.current_buf.unpack_12(P.List.split_at(U32, LayerStack.get_mem(self), P.U64.to_u32(LayerSlot.get_offset(slot))), stride)

def LayerStack.current_buf.if_10(cond: Bool, +self: LayerStack, +stride: P.U64, +slot: LayerSlot) -> List<&2, U32>:
  match cond:
    case True{}:
      P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, LayerStack.get_mem(self), {0 : U32}))
    case False{}:
      LayerStack.current_buf.if_11(P.U64.is_gt(stride, P.U64.sub(P.U64.from_u32(P.List.len_u32(U32, LayerStack.get_mem(self))), LayerSlot.get_offset(slot))), self, slot, stride)

def LayerStack.current_buf.if_9(cond: Bool, +self: LayerStack) -> List<&2, U32>:
  match cond:
    case True{}:
      P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, LayerStack.get_mem(self), {0 : U32}))
    case False{}:
      +slot = P.List.get_or(LayerSlot, LayerStack.get_slots(self), U32.to_nat(P.U64.to_u32(P.U64.from_u32((LayerStack.get_depth(self) - {1 : U32} : U32)))), {LayerSlot{{P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {0 : U32}, {False{} : Bool}} : LayerSlot})
      +stride = layer_stride_checked(LayerSlot.get_w(slot), LayerSlot.get_h(slot))
      LayerStack.current_buf.if_10((P.U64.is_eq(stride, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(LayerSlot.get_offset(slot), P.U64.from_u32(P.List.len_u32(U32, LayerStack.get_mem(self))))), self, stride, slot)

def LayerStack.current_buf(+self: LayerStack) -> List<&2, U32>:
  LayerStack.current_buf.if_9(U32.is_eq(LayerStack.get_depth(self), {0 : U32}), self)

def LayerStack.pop_layer.while_exit_19(+i: P.U64, +stride: P.U64, +child: LayerSlot, +parent: LayerSlot, +self: LayerStack, +ci: P.U64) -> Bool:
  +freed = child
  {True{} : Bool}

def LayerStack.pop_layer.while_18(_fuel_18: Nat, _cond: Bool, +i: P.U64, +stride: P.U64, +child: LayerSlot, +parent: LayerSlot, +self: LayerStack, +ci: P.U64) -> Bool:
  match _fuel_18 _cond:
    case 0n _:
      LayerStack.pop_layer.while_exit_19(i, stride, child, parent, self, ci)
    case 1n+_ False{}:
      LayerStack.pop_layer.while_exit_19(i, stride, child, parent, self, ci)
    case 1n+_fuel_18 True{}:
      +si = P.U64.add(LayerSlot.get_offset(child), i)
      +di = P.U64.add(LayerSlot.get_offset(parent), i)
      +sp = {M_premul2.Px{P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(si)), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +dp = {M_premul2.Px{P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(di)), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(di, {P.U64{0, 1} : P.U64}))), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(di, {P.U64{0, 2} : P.U64}))), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(di, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +scaled = M_premul2.px_scale_alpha(sp, LayerSlot.get_opacity_q16(child))
      +out = M_premul2.source_over(dp, scaled, LayerSlot.get_blend(child))
      +i = P.U64.add(i, {P.U64{0, 4} : P.U64})
      LayerStack.pop_layer.while_18(_fuel_18, P.U64.is_lt(i, stride), i, stride, child, parent, self, ci)

def LayerStack.pop_layer.if_17(cond: Bool, +stride: P.U64, +child: LayerSlot, +parent: LayerSlot, +self: LayerStack, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      LayerStack.pop_layer.while_18(U32.to_nat(65536), P.U64.is_lt(i, stride), i, stride, child, parent, self, ci)

def LayerStack.pop_layer.if_16(cond: Bool, +child: LayerSlot, +stride: P.U64, +self: LayerStack, +parent: LayerSlot, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      LayerStack.pop_layer.if_17((P.U64.is_gt(P.U64.add(LayerSlot.get_offset(child), stride), P.U64.from_u32(P.List.len_u32(U32, LayerStack.get_mem(self)))) || P.U64.is_gt(P.U64.add(LayerSlot.get_offset(parent), stride), P.U64.from_u32(P.List.len_u32(U32, LayerStack.get_mem(self))))), stride, child, parent, self, ci)

def LayerStack.pop_layer.if_15(cond: Bool, +self: LayerStack, +child: LayerSlot, +parent: LayerSlot, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +stride = layer_stride_checked(LayerStack.get_w(self), LayerStack.get_h(self))
      LayerStack.pop_layer.if_16(((P.U64.is_eq(stride, {P.U64{0, 0} : P.U64}) || U32.is_ne(LayerSlot.get_w(child), LayerStack.get_w(self))) || U32.is_ne(LayerSlot.get_h(child), LayerStack.get_h(self))), child, stride, self, parent, ci)

def LayerStack.pop_layer.if_14(cond: Bool, +self: LayerStack) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ci = P.U64.from_u32((LayerStack.get_depth(self) - {1 : U32} : U32))
      +pi = P.U64.from_u32((LayerStack.get_depth(self) - {2 : U32} : U32))
      +child = P.List.get_or(LayerSlot, LayerStack.get_slots(self), U32.to_nat(P.U64.to_u32(ci)), {LayerSlot{{P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {0 : U32}, {False{} : Bool}} : LayerSlot})
      +parent = P.List.get_or(LayerSlot, LayerStack.get_slots(self), U32.to_nat(P.U64.to_u32(pi)), {LayerSlot{{P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {0 : U32}, {False{} : Bool}} : LayerSlot})
      LayerStack.pop_layer.if_15((Bool.not(LayerSlot.get_used(child)) || Bool.not(LayerSlot.get_used(parent))), self, child, parent, ci)

def LayerStack.pop_layer(+self: LayerStack) -> Bool:
  LayerStack.pop_layer.if_14(U32.is_lt(LayerStack.get_depth(self), {2 : U32}), self)

def LayerStack.pop_layer_onto.while_exit_24(+i: P.U64, +stride: P.U64, +child: LayerSlot, +self: LayerStack, +canvas: List<&2, U32>, +ci: P.U64) -> Bool:
  +freed = child
  {True{} : Bool}

def LayerStack.pop_layer_onto.while_23(_fuel_23: Nat, _cond: Bool, +i: P.U64, +stride: P.U64, +child: LayerSlot, +self: LayerStack, +canvas: List<&2, U32>, +ci: P.U64) -> Bool:
  match _fuel_23 _cond:
    case 0n _:
      LayerStack.pop_layer_onto.while_exit_24(i, stride, child, self, canvas, ci)
    case 1n+_ False{}:
      LayerStack.pop_layer_onto.while_exit_24(i, stride, child, self, canvas, ci)
    case 1n+_fuel_23 True{}:
      +si = P.U64.add(LayerSlot.get_offset(child), i)
      +sp = {M_premul2.Px{P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(si)), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(si, {P.U64{0, 1} : P.U64}))), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(si, {P.U64{0, 2} : P.U64}))), P.List.get_u32(LayerStack.get_mem(self), P.U64.to_u32(P.U64.add(si, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +dp = {M_premul2.Px{P.List.get_u32(canvas, P.U64.to_u32(i)), P.List.get_u32(canvas, P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), P.List.get_u32(canvas, P.U64.to_u32(P.U64.add(i, {P.U64{0, 2} : P.U64}))), P.List.get_u32(canvas, P.U64.to_u32(P.U64.add(i, {P.U64{0, 3} : P.U64})))} : M_premul2.Px}
      +scaled = M_premul2.px_scale_alpha(sp, LayerSlot.get_opacity_q16(child))
      +out = M_premul2.source_over(dp, scaled, LayerSlot.get_blend(child))
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(i)), M_premul2.Px.get_r(out))
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 1} : P.U64}))), M_premul2.Px.get_g(out))
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 2} : P.U64}))), M_premul2.Px.get_b(out))
      +canvas = P.List.set_at(U32, canvas, U32.to_nat(P.U64.to_u32(P.U64.add(i, {P.U64{0, 3} : P.U64}))), M_premul2.Px.get_a(out))
      +i = P.U64.add(i, {P.U64{0, 4} : P.U64})
      LayerStack.pop_layer_onto.while_23(_fuel_23, P.U64.is_lt(i, stride), i, stride, child, self, canvas, ci)

def LayerStack.pop_layer_onto.if_22(cond: Bool, +stride: P.U64, +child: LayerSlot, +self: LayerStack, +canvas: List<&2, U32>, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      LayerStack.pop_layer_onto.while_23(U32.to_nat(65536), P.U64.is_lt(i, stride), i, stride, child, self, canvas, ci)

def LayerStack.pop_layer_onto.if_21(cond: Bool, +child: LayerSlot, +stride: P.U64, +self: LayerStack, +canvas: List<&2, U32>, +ci: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      LayerStack.pop_layer_onto.if_22((P.U64.is_gt(P.U64.add(LayerSlot.get_offset(child), stride), P.U64.from_u32(P.List.len_u32(U32, LayerStack.get_mem(self)))) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, canvas)), stride)), stride, child, self, canvas, ci)

def LayerStack.pop_layer_onto.if_20(cond: Bool, +self: LayerStack, +canvas: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ci = P.U64.from_u32((LayerStack.get_depth(self) - {1 : U32} : U32))
      +child = P.List.get_or(LayerSlot, LayerStack.get_slots(self), U32.to_nat(P.U64.to_u32(ci)), {LayerSlot{{P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {P.I64{0, 0} : P.I64}, {0 : U32}, {False{} : Bool}} : LayerSlot})
      +stride = layer_stride_checked(LayerStack.get_w(self), LayerStack.get_h(self))
      LayerStack.pop_layer_onto.if_21((((Bool.not(LayerSlot.get_used(child)) || P.U64.is_eq(stride, {P.U64{0, 0} : P.U64})) || U32.is_ne(LayerSlot.get_w(child), LayerStack.get_w(self))) || U32.is_ne(LayerSlot.get_h(child), LayerStack.get_h(self))), child, stride, self, canvas, ci)

def LayerStack.pop_layer_onto(+self: LayerStack, +canvas: List<&2, U32>) -> Bool:
  LayerStack.pop_layer_onto.if_20(U32.is_eq(LayerStack.get_depth(self), {0 : U32}), self, canvas)
