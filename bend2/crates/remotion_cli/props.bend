import Base
import ../../rt/prim.bend as P

type RenderMode is Data:
  RenderMode.Video{}
  RenderMode.Audio{}
  RenderMode.RawFrames{}
  RenderMode.SceneDsl{}

type RenderProps is Data:
  RenderProps{mode: RenderMode, width: U32, height: U32, fps: U32, duration: U32, frame_start: U32, frame_end: U32, title: List<&2, U32>, title_len: P.U64, subtitle: List<&2, U32>, subtitle_len: P.U64, tagline: List<&2, U32>, tagline_len: P.U64, badge1: List<&2, U32>, badge1_len: P.U64, badge2: List<&2, U32>, badge2_len: P.U64, badge3: List<&2, U32>, badge3_len: P.U64, accent_r: U32, accent_g: U32, accent_b: U32}

def RenderProps.get_mode(s: RenderProps) -> RenderMode:
  match s:
    case RenderProps{mode, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      mode

def RenderProps.get_width(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, width, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      width

def RenderProps.get_height(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, _, height, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      height

def RenderProps.get_fps(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, _, _, fps, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      fps

def RenderProps.get_duration(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, _, _, _, duration, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      duration

def RenderProps.get_frame_start(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, _, _, _, _, frame_start, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      frame_start

def RenderProps.get_frame_end(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, _, _, _, _, _, frame_end, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      frame_end

def RenderProps.get_title(s: RenderProps) -> List<&2, U32>:
  match s:
    case RenderProps{_, _, _, _, _, _, _, title, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      title

def RenderProps.get_title_len(s: RenderProps) -> P.U64:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, title_len, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      title_len

def RenderProps.get_subtitle(s: RenderProps) -> List<&2, U32>:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, subtitle, _, _, _, _, _, _, _, _, _, _, _, _}:
      subtitle

def RenderProps.get_subtitle_len(s: RenderProps) -> P.U64:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, subtitle_len, _, _, _, _, _, _, _, _, _, _, _}:
      subtitle_len

def RenderProps.get_tagline(s: RenderProps) -> List<&2, U32>:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, tagline, _, _, _, _, _, _, _, _, _, _}:
      tagline

def RenderProps.get_tagline_len(s: RenderProps) -> P.U64:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, tagline_len, _, _, _, _, _, _, _, _, _}:
      tagline_len

def RenderProps.get_badge1(s: RenderProps) -> List<&2, U32>:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, badge1, _, _, _, _, _, _, _, _}:
      badge1

def RenderProps.get_badge1_len(s: RenderProps) -> P.U64:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, _, badge1_len, _, _, _, _, _, _, _}:
      badge1_len

def RenderProps.get_badge2(s: RenderProps) -> List<&2, U32>:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, badge2, _, _, _, _, _, _}:
      badge2

def RenderProps.get_badge2_len(s: RenderProps) -> P.U64:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, badge2_len, _, _, _, _, _}:
      badge2_len

def RenderProps.get_badge3(s: RenderProps) -> List<&2, U32>:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, badge3, _, _, _, _}:
      badge3

def RenderProps.get_badge3_len(s: RenderProps) -> P.U64:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, badge3_len, _, _, _}:
      badge3_len

def RenderProps.get_accent_r(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, accent_r, _, _}:
      accent_r

def RenderProps.get_accent_g(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, accent_g, _}:
      accent_g

def RenderProps.get_accent_b(s: RenderProps) -> U32:
  match s:
    case RenderProps{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, accent_b}:
      accent_b

def copy_bytes.if_1(cond: Bool, +src: List<&2, U32>, +dst: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(U32, src))
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, dst))

def copy_bytes.while_exit_3(+i: P.U64, +n: P.U64, +dst: List<&2, U32>, +src: List<&2, U32>) -> P.U64:
  n

def copy_bytes.while_2(_fuel_2: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +dst: List<&2, U32>, +src: List<&2, U32>) -> P.U64:
  match _fuel_2 _cond:
    case 0n _:
      copy_bytes.while_exit_3(i, n, dst, src)
    case 1n+_ False{}:
      copy_bytes.while_exit_3(i, n, dst, src)
    case 1n+_fuel_2 True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(src, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_bytes.while_2(_fuel_2, P.U64.is_lt(i, n), i, n, dst, src)

def copy_bytes(+dst: List<&2, U32>, +src: List<&2, U32>) -> P.U64:
  +n = copy_bytes.if_1(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), P.U64.from_u32(P.List.len_u32(U32, dst))), src, dst)
  +i = {P.U64{0, 0} : P.U64}
  copy_bytes.while_2(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, dst, src)

def RenderProps.defaults() -> RenderProps:
  +p = {RenderProps{RenderMode.Video{}, {640 : U32}, {360 : U32}, {30 : U32}, {150 : U32}, {0 : U32}, {150 : U32}, P.List.repeat(U32, {32 : U32}, {0 : U32}), {P.U64{0, 0} : P.U64}, P.List.repeat(U32, {32 : U32}, {0 : U32}), {P.U64{0, 0} : P.U64}, P.List.repeat(U32, {40 : U32}, {0 : U32}), {P.U64{0, 0} : P.U64}, P.List.repeat(U32, {16 : U32}, {0 : U32}), {P.U64{0, 0} : P.U64}, P.List.repeat(U32, {16 : U32}, {0 : U32}), {P.U64{0, 0} : P.U64}, P.List.repeat(U32, {16 : U32}, {0 : U32}), {P.U64{0, 0} : P.U64}, {124 : U32}, {58 : U32}, {237 : U32}} : RenderProps}
  p

def RenderProps.title_slice.if_4(cond: Bool, +self: RenderProps, +s: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      RenderProps.get_title_len(self)
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, s))

def RenderProps.title_slice(+self: RenderProps) -> List<&2, U32>:
  +s = RenderProps.get_title(self)
  +len = RenderProps.title_slice.if_4(P.U64.is_le(RenderProps.get_title_len(self), P.U64.from_u32(P.List.len_u32(U32, s))), self, s)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, s, P.U64.to_u32(len)))

def RenderProps.subtitle_slice.if_5(cond: Bool, +self: RenderProps, +s: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      RenderProps.get_subtitle_len(self)
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, s))

def RenderProps.subtitle_slice(+self: RenderProps) -> List<&2, U32>:
  +s = RenderProps.get_subtitle(self)
  +len = RenderProps.subtitle_slice.if_5(P.U64.is_le(RenderProps.get_subtitle_len(self), P.U64.from_u32(P.List.len_u32(U32, s))), self, s)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, s, P.U64.to_u32(len)))

def RenderProps.tagline_slice.if_6(cond: Bool, +self: RenderProps, +s: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      RenderProps.get_tagline_len(self)
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, s))

def RenderProps.tagline_slice(+self: RenderProps) -> List<&2, U32>:
  +s = RenderProps.get_tagline(self)
  +len = RenderProps.tagline_slice.if_6(P.U64.is_le(RenderProps.get_tagline_len(self), P.U64.from_u32(P.List.len_u32(U32, s))), self, s)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, s, P.U64.to_u32(len)))

def RenderProps.badge1_slice.if_7(cond: Bool, +self: RenderProps, +s: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      RenderProps.get_badge1_len(self)
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, s))

def RenderProps.badge1_slice(+self: RenderProps) -> List<&2, U32>:
  +s = RenderProps.get_badge1(self)
  +len = RenderProps.badge1_slice.if_7(P.U64.is_le(RenderProps.get_badge1_len(self), P.U64.from_u32(P.List.len_u32(U32, s))), self, s)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, s, P.U64.to_u32(len)))

def RenderProps.badge2_slice.if_8(cond: Bool, +self: RenderProps, +s: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      RenderProps.get_badge2_len(self)
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, s))

def RenderProps.badge2_slice(+self: RenderProps) -> List<&2, U32>:
  +s = RenderProps.get_badge2(self)
  +len = RenderProps.badge2_slice.if_8(P.U64.is_le(RenderProps.get_badge2_len(self), P.U64.from_u32(P.List.len_u32(U32, s))), self, s)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, s, P.U64.to_u32(len)))

def RenderProps.badge3_slice.if_9(cond: Bool, +self: RenderProps, +s: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      RenderProps.get_badge3_len(self)
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, s))

def RenderProps.badge3_slice(+self: RenderProps) -> List<&2, U32>:
  +s = RenderProps.get_badge3(self)
  +len = RenderProps.badge3_slice.if_9(P.U64.is_le(RenderProps.get_badge3_len(self), P.U64.from_u32(P.List.len_u32(U32, s))), self, s)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, s, P.U64.to_u32(len)))

def is_ws(+b: U32) -> Bool:
  (((U32.is_eq(b, {32 : U32}) || U32.is_eq(b, {9 : U32})) || U32.is_eq(b, {10 : U32})) || U32.is_eq(b, {13 : U32}))

def skip_ws.while_exit_11(+i: P.U64, +input: List<&2, U32>) -> P.U64:
  i

def skip_ws.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +input: List<&2, U32>) -> P.U64:
  match _fuel_10 _cond:
    case 0n _:
      skip_ws.while_exit_11(i, input)
    case 1n+_ False{}:
      skip_ws.while_exit_11(i, input)
    case 1n+_fuel_10 True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      skip_ws.while_10(_fuel_10, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))) && is_ws(P.List.get_u32(input, P.U64.to_u32(i)))), i, input)

def skip_ws(+input: List<&2, U32>, +i: P.U64) -> P.U64:
  skip_ws.while_10(U32.to_nat(65536), (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))) && is_ws(P.List.get_u32(input, P.U64.to_u32(i)))), i, input)

def bytes_eq.while_exit_14(+i: P.U64, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def bytes_eq.if_15(cond: Bool, +i: P.U64, +a: List<&2, U32>, +_fuel_13: Nat, +b: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bytes_eq.while_13(_fuel_13, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, a))), i, a, b)

@unsafe def bytes_eq.while_13(_fuel_13: Nat, _cond: Bool, +i: P.U64, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  match _fuel_13 _cond:
    case 0n _:
      bytes_eq.while_exit_14(i, a, b)
    case 1n+_ False{}:
      bytes_eq.while_exit_14(i, a, b)
    case 1n+_fuel_13 True{}:
      bytes_eq.if_15(U32.is_ne(P.List.get_u32(a, P.U64.to_u32(i)), P.List.get_u32(b, P.U64.to_u32(i))), i, a, _fuel_13, b)

def bytes_eq.if_12(cond: Bool, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      bytes_eq.while_13(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, a))), i, a, b)

def bytes_eq(+a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  bytes_eq.if_12(P.U64.is_ne(P.U64.from_u32(P.List.len_u32(U32, a)), P.U64.from_u32(P.List.len_u32(U32, b))), a, b)

def matches_key_at.while_exit_19(+i: P.U64, +key: List<&2, U32>, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def matches_key_at.if_20(cond: Bool, +i: P.U64, +key: List<&2, U32>, +_fuel_18: Nat, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      matches_key_at.while_18(_fuel_18, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, key))), i, key, input, pos)

@unsafe def matches_key_at.while_18(_fuel_18: Nat, _cond: Bool, +i: P.U64, +key: List<&2, U32>, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match _fuel_18 _cond:
    case 0n _:
      matches_key_at.while_exit_19(i, key, input, pos)
    case 1n+_ False{}:
      matches_key_at.while_exit_19(i, key, input, pos)
    case 1n+_fuel_18 True{}:
      matches_key_at.if_20(U32.is_ne(P.List.get_u32(input, P.U64.to_u32(P.U64.add(P.U64.add(pos, {P.U64{0, 1} : P.U64}), i))), P.List.get_u32(key, P.U64.to_u32(i))), i, key, _fuel_18, input, pos)

def matches_key_at.if_17(cond: Bool, +key: List<&2, U32>, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      matches_key_at.while_18(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, key))), i, key, input, pos)

def matches_key_at.if_16(cond: Bool, +input: List<&2, U32>, +pos: P.U64, +key: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      matches_key_at.if_17((U32.is_ne(P.List.get_u32(input, P.U64.to_u32(pos)), {34 : U32}) || U32.is_ne(P.List.get_u32(input, P.U64.to_u32(P.U64.add(P.U64.add(pos, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, key))))), {34 : U32})), key, input, pos)

def matches_key_at(+input: List<&2, U32>, +pos: P.U64, +key: List<&2, U32>) -> Bool:
  matches_key_at.if_16(P.U64.is_gt(P.U64.add(P.U64.add(pos, P.U64.from_u32(P.List.len_u32(U32, key))), {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, input))), input, pos, key)

def find_value.while_exit_22(+i: P.U64, +input: List<&2, U32>, +key: List<&2, U32>) -> Maybe<&2, P.U64>:
  {None{} : Maybe<&2, P.U64>}

@unsafe def find_value.if_24(cond: Bool, +input: List<&2, U32>, +colon: P.U64, +i: P.U64, +_fuel_21: Nat, +key: List<&2, U32>) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {Some{skip_ws(input, P.U64.add(colon, {P.U64{0, 1} : P.U64}))} : Maybe<&2, P.U64>}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      find_value.while_21(_fuel_21, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, key)

@unsafe def find_value.if_23(cond: Bool, +input: List<&2, U32>, +i: P.U64, +key: List<&2, U32>, +_fuel_21: Nat) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      +colon = skip_ws(input, P.U64.add(P.U64.add(i, P.U64.from_u32(P.List.len_u32(U32, key))), {P.U64{0, 2} : P.U64}))
      find_value.if_24((P.U64.is_lt(colon, P.U64.from_u32(P.List.len_u32(U32, input))) && U32.is_eq(P.List.get_u32(input, P.U64.to_u32(colon)), {58 : U32})), input, colon, i, _fuel_21, key)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      find_value.while_21(_fuel_21, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, key)

@unsafe def find_value.while_21(_fuel_21: Nat, _cond: Bool, +i: P.U64, +input: List<&2, U32>, +key: List<&2, U32>) -> Maybe<&2, P.U64>:
  match _fuel_21 _cond:
    case 0n _:
      find_value.while_exit_22(i, input, key)
    case 1n+_ False{}:
      find_value.while_exit_22(i, input, key)
    case 1n+_fuel_21 True{}:
      find_value.if_23(matches_key_at(input, i, key), input, i, key, _fuel_21)

def find_value(+input: List<&2, U32>, +key: List<&2, U32>) -> Maybe<&2, P.U64>:
  +i = {P.U64{0, 0} : P.U64}
  find_value.while_21(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, key)

def parse_u32_at.if_28(cond: Bool, +val: P.U64) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, U32>}
    case False{}:
      {Some{P.U64.to_u32(val)} : Maybe<&2, U32>}

def parse_u32_at.while_exit_27(+i: P.U64, +input: List<&2, U32>, +val: P.U64, +digits: P.U64) -> Maybe<&2, U32>:
  parse_u32_at.if_28(P.U64.is_eq(digits, {P.U64{0, 0} : P.U64}), val)

@unsafe def parse_u32_at.if_29(cond: Bool, +val: P.U64, +d: P.U64, +digits: P.U64, +i: P.U64, +input: List<&2, U32>, +_fuel_26: Nat) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      +val = P.U64.add(P.U64.mul(val, {P.U64{0, 10} : P.U64}), d)
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_u32_at.while_26(_fuel_26, ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))) && U32.is_ge(P.List.get_u32(input, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(input, P.U64.to_u32(i)), {57 : U32})), i, input, val, digits)
    case False{}:
      +val = {P.U64{0, 4294967295} : P.U64}
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_u32_at.while_26(_fuel_26, ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))) && U32.is_ge(P.List.get_u32(input, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(input, P.U64.to_u32(i)), {57 : U32})), i, input, val, digits)

@unsafe def parse_u32_at.while_26(_fuel_26: Nat, _cond: Bool, +i: P.U64, +input: List<&2, U32>, +val: P.U64, +digits: P.U64) -> Maybe<&2, U32>:
  match _fuel_26 _cond:
    case 0n _:
      parse_u32_at.while_exit_27(i, input, val, digits)
    case 1n+_ False{}:
      parse_u32_at.while_exit_27(i, input, val, digits)
    case 1n+_fuel_26 True{}:
      +d = P.U64.from_u32((P.List.get_u32(input, P.U64.to_u32(i)) - {48 : U32} : U32))
      parse_u32_at.if_29(P.U64.is_lt(val, {P.U64{0, 429496729} : P.U64}), val, d, digits, i, input, _fuel_26)

def parse_u32_at.if_25(cond: Bool, +start: P.U64, +input: List<&2, U32>) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, U32>}
    case False{}:
      +i = start
      +val = {P.U64{0, 0} : P.U64}
      +digits = {P.U64{0, 0} : P.U64}
      parse_u32_at.while_26(U32.to_nat(65536), ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))) && U32.is_ge(P.List.get_u32(input, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(input, P.U64.to_u32(i)), {57 : U32})), i, input, val, digits)

def parse_u32_at(+input: List<&2, U32>, +start: P.U64) -> Maybe<&2, U32>:
  parse_u32_at.if_25(P.U64.is_ge(start, P.U64.from_u32(P.List.len_u32(U32, input))), start, input)

def parse_str_at.while_exit_32(+i: P.U64, +input: List<&2, U32>, +len: P.U64, +dst: List<&2, U32>) -> Maybe<&2, P.U64>:
  {Some{len} : Maybe<&2, P.U64>}

@unsafe def parse_str_at.if_35(cond: Bool, +dst: List<&2, U32>, +len: P.U64, +ch: U32, +i: P.U64, +input: List<&2, U32>, +_fuel_31: Nat) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(len)), ch)
      +len = P.U64.add(len, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_str_at.while_31(_fuel_31, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, len, dst)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_str_at.while_31(_fuel_31, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, len, dst)

@unsafe def parse_str_at.if_36(cond: Bool, +dst: List<&2, U32>, +len: P.U64, +ch: U32, +i: P.U64, +input: List<&2, U32>, +_fuel_31: Nat) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(len)), ch)
      +len = P.U64.add(len, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_str_at.while_31(_fuel_31, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, len, dst)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_str_at.while_31(_fuel_31, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, len, dst)

def parse_str_at.if_34(cond: Bool, +i: P.U64, +ch: U32, +input: List<&2, U32>, +len: P.U64, +dst: List<&2, U32>, +_fuel_31: Nat) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +ch = P.List.get_u32(input, P.U64.to_u32(i))
      parse_str_at.if_35(P.U64.is_lt(len, P.U64.from_u32(P.List.len_u32(U32, dst))), dst, len, ch, i, input, _fuel_31)
    case False{}:
      parse_str_at.if_36(P.U64.is_lt(len, P.U64.from_u32(P.List.len_u32(U32, dst))), dst, len, ch, i, input, _fuel_31)

def parse_str_at.if_33(cond: Bool, +len: P.U64, +ch: U32, +i: P.U64, +input: List<&2, U32>, +dst: List<&2, U32>, +_fuel_31: Nat) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {Some{len} : Maybe<&2, P.U64>}
    case False{}:
      parse_str_at.if_34((U32.is_eq(ch, {92 : U32}) && P.U64.is_lt(P.U64.add(i, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, input)))), i, ch, input, len, dst, _fuel_31)

@unsafe def parse_str_at.while_31(_fuel_31: Nat, _cond: Bool, +i: P.U64, +input: List<&2, U32>, +len: P.U64, +dst: List<&2, U32>) -> Maybe<&2, P.U64>:
  match _fuel_31 _cond:
    case 0n _:
      parse_str_at.while_exit_32(i, input, len, dst)
    case 1n+_ False{}:
      parse_str_at.while_exit_32(i, input, len, dst)
    case 1n+_fuel_31 True{}:
      +ch = P.List.get_u32(input, P.U64.to_u32(i))
      parse_str_at.if_33(U32.is_eq(ch, {34 : U32}), len, ch, i, input, dst, _fuel_31)

def parse_str_at.if_30(cond: Bool, +start: P.U64, +input: List<&2, U32>, +dst: List<&2, U32>) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.U64>}
    case False{}:
      +i = P.U64.add(start, {P.U64{0, 1} : P.U64})
      +len = {P.U64{0, 0} : P.U64}
      parse_str_at.while_31(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, len, dst)

def parse_str_at(+input: List<&2, U32>, +start: P.U64, +dst: List<&2, U32>) -> Maybe<&2, P.U64>:
  parse_str_at.if_30((P.U64.is_ge(start, P.U64.from_u32(P.List.len_u32(U32, input))) || U32.is_ne(P.List.get_u32(input, P.U64.to_u32(start)), {34 : U32})), start, input, dst)

def parse_string_field.match_38(+scrut: Maybe<&2, P.U64>, +cur_len: P.U64) -> P.U64:
  match scrut:
    case Some{+n}:
      n
    case None{}:
      cur_len

def parse_string_field.match_37(+scrut: Maybe<&2, P.U64>, +input: List<&2, U32>, +dst: List<&2, U32>, +cur_len: P.U64) -> P.U64:
  match scrut:
    case Some{+pos}:
      parse_string_field.match_38(parse_str_at(input, pos, dst), cur_len)
    case None{}:
      cur_len

def parse_string_field(+input: List<&2, U32>, +key: List<&2, U32>, +dst: List<&2, U32>, +cur_len: P.U64) -> P.U64:
  parse_string_field.match_37(find_value(input, key), input, dst, cur_len)

def parse_u32_field.match_40(+scrut: Maybe<&2, U32>, +default_val: U32) -> U32:
  match scrut:
    case Some{+v}:
      v
    case None{}:
      default_val

def parse_u32_field.match_39(+scrut: Maybe<&2, P.U64>, +input: List<&2, U32>, +default_val: U32) -> U32:
  match scrut:
    case Some{+pos}:
      parse_u32_field.match_40(parse_u32_at(input, pos), default_val)
    case None{}:
      default_val

def parse_u32_field(+input: List<&2, U32>, +key: List<&2, U32>, +default_val: U32) -> U32:
  parse_u32_field.match_39(find_value(input, key), input, default_val)

def parse_u8_field.if_41(cond: Bool, +v: U32) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      v

def parse_u8_field(+input: List<&2, U32>, +key: List<&2, U32>, +default_val: U32) -> U32:
  +v = parse_u32_field(input, key, default_val)
  parse_u8_field.if_41(U32.is_gt(v, {255 : U32}), v)

def hex_nibble.if_44(cond: Bool, +b: U32) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {Some{({10 : U32} + (b - {65 : U32} : U32) : U32)} : Maybe<&2, U32>}
    case False{}:
      {None{} : Maybe<&2, U32>}

def hex_nibble.if_43(cond: Bool, +b: U32) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {Some{({10 : U32} + (b - {97 : U32} : U32) : U32)} : Maybe<&2, U32>}
    case False{}:
      hex_nibble.if_44((U32.is_ge(b, {65 : U32}) && U32.is_le(b, {70 : U32})), b)

def hex_nibble.if_42(cond: Bool, +b: U32) -> Maybe<&2, U32>:
  match cond:
    case True{}:
      {Some{(b - {48 : U32} : U32)} : Maybe<&2, U32>}
    case False{}:
      hex_nibble.if_43((U32.is_ge(b, {97 : U32}) && U32.is_le(b, {102 : U32})), b)

def hex_nibble(+b: U32) -> Maybe<&2, U32>:
  hex_nibble.if_42((U32.is_ge(b, {48 : U32}) && U32.is_le(b, {57 : U32})), b)

def parse_hex_byte.match_46(+scrut: Maybe<&2, U32>, +h: U32) -> Maybe<&2, U32>:
  match scrut:
    case Some{+l}:
      {Some{((h * {16 : U32} : U32) + l : U32)} : Maybe<&2, U32>}
    case None{}:
      {None{} : Maybe<&2, U32>}

def parse_hex_byte.match_45(+scrut: Maybe<&2, U32>, +lo: U32) -> Maybe<&2, U32>:
  match scrut:
    case Some{+h}:
      parse_hex_byte.match_46(hex_nibble(lo), h)
    case None{}:
      {None{} : Maybe<&2, U32>}

def parse_hex_byte(+hi: U32, +lo: U32) -> Maybe<&2, U32>:
  parse_hex_byte.match_45(hex_nibble(hi), lo)

def apply_hex_accent.if_47(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def apply_hex_accent.match_51(+scrut: Maybe<&2, U32>, +props: RenderProps, +rv: U32, +gv: U32) -> Unit:
  match scrut:
    case Some{+bv}:
      Unit{}
    case _:
      Unit{}

def apply_hex_accent.match_50(+scrut: Maybe<&2, U32>, +buf: List<&2, U32>, +off: U32, +props: RenderProps, +rv: U32) -> Unit:
  match scrut:
    case Some{+gv}:
      apply_hex_accent.match_51(parse_hex_byte(P.List.get_u32(buf, (off + {4 : U32} : U32)), P.List.get_u32(buf, (off + {5 : U32} : U32))), props, rv, gv)
    case _:
      Unit{}

def apply_hex_accent.match_49(+scrut: Maybe<&2, U32>, +buf: List<&2, U32>, +off: U32, +props: RenderProps) -> Unit:
  match scrut:
    case Some{+rv}:
      apply_hex_accent.match_50(parse_hex_byte(P.List.get_u32(buf, (off + {2 : U32} : U32)), P.List.get_u32(buf, (off + {3 : U32} : U32))), buf, off, props, rv)
    case _:
      Unit{}

def apply_hex_accent.if_48(cond: Bool, +buf: List<&2, U32>, +off: U32, +props: RenderProps) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      apply_hex_accent.match_49(parse_hex_byte(P.List.get_u32(buf, off), P.List.get_u32(buf, (off + {1 : U32} : U32))), buf, off, props)

def apply_hex_accent(+input: List<&2, U32>, +props: RenderProps) -> Unit:
  +buf = P.List.repeat(U32, {16 : U32}, {0 : U32})
  +len = parse_string_field(input, {Con{{97 : U32}, Con{{99 : U32}, Con{{99 : U32}, Con{{101 : U32}, Con{{110 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}, buf, {P.U64{0, 0} : P.U64})
  +off = apply_hex_accent.if_47((P.U64.is_ge(len, {P.U64{0, 7} : P.U64}) && U32.is_eq(P.List.get_u32(buf, {0 : U32}), {35 : U32})))
  apply_hex_accent.if_48(P.U64.is_lt(len, P.U64.from_u32((off + {6 : U32} : U32))), buf, off, props)

def clamp_u32_range.if_53(cond: Bool, +hi: U32, +v: U32) -> U32:
  match cond:
    case True{}:
      hi
    case False{}:
      v

def clamp_u32_range.if_52(cond: Bool, +lo: U32, +v: U32, +hi: U32) -> U32:
  match cond:
    case True{}:
      lo
    case False{}:
      clamp_u32_range.if_53(U32.is_gt(v, hi), hi, v)

def clamp_u32_range(+v: U32, +lo: U32, +hi: U32) -> U32:
  clamp_u32_range.if_52(U32.is_lt(v, lo), lo, v, hi)

def starts_with_bytes.while_exit_56(+i: P.U64, +pat: List<&2, U32>, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def starts_with_bytes.if_57(cond: Bool, +i: P.U64, +pat: List<&2, U32>, +_fuel_55: Nat, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      starts_with_bytes.while_55(_fuel_55, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, pat))), i, pat, input, pos)

@unsafe def starts_with_bytes.while_55(_fuel_55: Nat, _cond: Bool, +i: P.U64, +pat: List<&2, U32>, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match _fuel_55 _cond:
    case 0n _:
      starts_with_bytes.while_exit_56(i, pat, input, pos)
    case 1n+_ False{}:
      starts_with_bytes.while_exit_56(i, pat, input, pos)
    case 1n+_fuel_55 True{}:
      starts_with_bytes.if_57(U32.is_ne(P.List.get_u32(input, P.U64.to_u32(P.U64.add(pos, i))), P.List.get_u32(pat, P.U64.to_u32(i))), i, pat, _fuel_55, input, pos)

def starts_with_bytes.if_54(cond: Bool, +pat: List<&2, U32>, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      starts_with_bytes.while_55(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, pat))), i, pat, input, pos)

def starts_with_bytes(+input: List<&2, U32>, +pos: P.U64, +pat: List<&2, U32>) -> Bool:
  starts_with_bytes.if_54(P.U64.is_gt(P.U64.add(pos, P.U64.from_u32(P.List.len_u32(U32, pat))), P.U64.from_u32(P.List.len_u32(U32, input))), pat, input, pos)

def is_token_boundary(+input: List<&2, U32>, +idx: P.U64) -> Bool:
  (P.U64.is_ge(idx, P.U64.from_u32(P.List.len_u32(U32, input))) || is_ws(P.List.get_u32(input, P.U64.to_u32(idx))))

def is_dsl_input.while_exit_64(+i: P.U64, +dirs: List<&2, List<&2, U32>>, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  {False{} : Bool}

@unsafe def is_dsl_input.if_65(cond: Bool, +i: P.U64, +dirs: List<&2, List<&2, U32>>, +_fuel_63: Nat, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      is_dsl_input.while_63(_fuel_63, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(List<&2, U32>, dirs))), i, dirs, input, pos)

@unsafe def is_dsl_input.while_63(_fuel_63: Nat, _cond: Bool, +i: P.U64, +dirs: List<&2, List<&2, U32>>, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match _fuel_63 _cond:
    case 0n _:
      is_dsl_input.while_exit_64(i, dirs, input, pos)
    case 1n+_ False{}:
      is_dsl_input.while_exit_64(i, dirs, input, pos)
    case 1n+_fuel_63 True{}:
      +pat = P.List.get_or(List<&2, U32>, dirs, U32.to_nat(P.U64.to_u32(i)), {Nil{} : List<&2, U32>})
      is_dsl_input.if_65(starts_with_bytes(input, pos, pat), i, dirs, _fuel_63, input, pos)

def is_dsl_input.if_62(cond: Bool, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +dirs = {Con{{Con{{66 : U32}, Con{{71 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}, Con{{Con{{71 : U32}, Con{{76 : U32}, Con{{79 : U32}, Con{{87 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}, Con{{Con{{82 : U32}, Con{{69 : U32}, Con{{67 : U32}, Con{{84 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}, Con{{Con{{67 : U32}, Con{{73 : U32}, Con{{82 : U32}, Con{{67 : U32}, Con{{76 : U32}, Con{{69 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}, Con{{Con{{83 : U32}, Con{{84 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}, Con{{Con{{82 : U32}, Con{{73 : U32}, Con{{78 : U32}, Con{{71 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}, Con{{Con{{66 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}, Con{{Con{{66 : U32}, Con{{76 : U32}, Con{{85 : U32}, Con{{82 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}, Con{{Con{{73 : U32}, Con{{77 : U32}, Con{{71 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}, Con{{Con{{77 : U32}, Con{{69 : U32}, Con{{83 : U32}, Con{{72 : U32}, Con{{95 : U32}, Con{{66 : U32}, Con{{71 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}}}}} : List<&2, U32>}, Con{{Con{{83 : U32}, Con{{80 : U32}, Con{{82 : U32}, Con{{73 : U32}, Con{{84 : U32}, Con{{69 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}, Con{{Con{{86 : U32}, Con{{84 : U32}, Con{{69 : U32}, Con{{88 : U32}, Con{{84 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}, Con{{Con{{67 : U32}, Con{{65 : U32}, Con{{80 : U32}, Con{{84 : U32}, Con{{73 : U32}, Con{{79 : U32}, Con{{78 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}}}}} : List<&2, U32>}, Con{{Con{{78 : U32}, Con{{79 : U32}, Con{{73 : U32}, Con{{83 : U32}, Con{{69 : U32}, Con{{32 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, List<&2, U32>>}}}}}}}}}}}}}}} : List<&2, List<&2, U32>>}
      +i = {P.U64{0, 0} : P.U64}
      is_dsl_input.while_63(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(List<&2, U32>, dirs))), i, dirs, input, pos)

def is_dsl_input.if_61(cond: Bool, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      is_dsl_input.if_62((starts_with_bytes(input, pos, {Con{{67 : U32}, Con{{79 : U32}, Con{{78 : U32}, Con{{70 : U32}, Con{{73 : U32}, Con{{71 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}) && is_token_boundary(input, P.U64.add(pos, {P.U64{0, 6} : P.U64}))), input, pos)

def is_dsl_input.if_60(cond: Bool, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      is_dsl_input.if_61((starts_with_bytes(input, pos, {Con{{82 : U32}, Con{{69 : U32}, Con{{78 : U32}, Con{{68 : U32}, Con{{69 : U32}, Con{{82 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}) && is_token_boundary(input, P.U64.add(pos, {P.U64{0, 6} : P.U64}))), input, pos)

def is_dsl_input.if_59(cond: Bool, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      is_dsl_input.if_60((starts_with_bytes(input, pos, {Con{{82 : U32}, Con{{83 : U32}, Con{{67 : U32}, Con{{69 : U32}, Con{{78 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}) && is_token_boundary(input, P.U64.add(pos, {P.U64{0, 6} : P.U64}))), input, pos)

def is_dsl_input.if_58(cond: Bool, +input: List<&2, U32>, +pos: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      is_dsl_input.if_59(U32.is_eq(P.List.get_u32(input, P.U64.to_u32(pos)), {35 : U32}), input, pos)

def is_dsl_input(+input: List<&2, U32>) -> Bool:
  +pos = skip_ws(input, {P.U64{0, 0} : P.U64})
  is_dsl_input.if_58(P.U64.is_ge(pos, P.U64.from_u32(P.List.len_u32(U32, input))), input, pos)

def parse_mode.if_69(cond: Bool) -> RenderMode:
  match cond:
    case True{}:
      RenderMode.SceneDsl{}
    case False{}:
      RenderMode.Video{}

def parse_mode.if_68(cond: Bool, +m: List<&2, U32>) -> RenderMode:
  match cond:
    case True{}:
      RenderMode.RawFrames{}
    case False{}:
      parse_mode.if_69(((bytes_eq(m, {Con{{115 : U32}, Con{{99 : U32}, Con{{101 : U32}, Con{{110 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}) || bytes_eq(m, {Con{{100 : U32}, Con{{115 : U32}, Con{{108 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>})) || bytes_eq(m, {Con{{115 : U32}, Con{{99 : U32}, Con{{101 : U32}, Con{{110 : U32}, Con{{101 : U32}, Con{{95 : U32}, Con{{100 : U32}, Con{{115 : U32}, Con{{108 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>})))

def parse_mode.if_67(cond: Bool, +m: List<&2, U32>) -> RenderMode:
  match cond:
    case True{}:
      RenderMode.Audio{}
    case False{}:
      parse_mode.if_68((bytes_eq(m, {Con{{114 : U32}, Con{{97 : U32}, Con{{119 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}) || bytes_eq(m, {Con{{114 : U32}, Con{{97 : U32}, Con{{119 : U32}, Con{{95 : U32}, Con{{102 : U32}, Con{{114 : U32}, Con{{97 : U32}, Con{{109 : U32}, Con{{101 : U32}, Con{{115 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}} : List<&2, U32>})), m)

def parse_mode.if_66(cond: Bool, +buf: List<&2, U32>, +len: P.U64) -> RenderMode:
  match cond:
    case True{}:
      RenderMode.Video{}
    case False{}:
      +slice = buf
      +m = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, slice, P.U64.to_u32(len)))
      parse_mode.if_67(bytes_eq(m, {Con{{97 : U32}, Con{{117 : U32}, Con{{100 : U32}, Con{{105 : U32}, Con{{111 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), m)

def parse_mode(+input: List<&2, U32>) -> RenderMode:
  +buf = P.List.repeat(U32, {16 : U32}, {0 : U32})
  +len = parse_string_field(input, {Con{{109 : U32}, Con{{111 : U32}, Con{{100 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}, buf, {P.U64{0, 0} : P.U64})
  parse_mode.if_66(P.U64.is_eq(len, {P.U64{0, 0} : P.U64}), buf, len)

def parse_props.if_71(cond: Bool, +p: RenderProps, +input: List<&2, U32>) -> RenderProps:
  match cond:
    case True{}:
      p
    case False{}:
      _ = apply_hex_accent(input, p)
      p

def parse_props.if_70(cond: Bool, +p: RenderProps, +input: List<&2, U32>) -> RenderProps:
  match cond:
    case True{}:
      p
    case False{}:
      parse_props.if_71(is_dsl_input(input), p, input)

def parse_props(+input: List<&2, U32>) -> RenderProps:
  +p = RenderProps.defaults()
  parse_props.if_70(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, input)), {P.U64{0, 0} : P.U64}), p, input)
