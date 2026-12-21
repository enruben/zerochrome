import Base
import ../../rt/prim.bend as P
import ./canvas.bend as M_canvas
import ./color.bend as M_color
import ./shapes.bend as M_shapes
import ./text.bend as M_text

type CaptionCue is Data:
  CaptionCue{start_frame: U32, end_frame: U32, text: List<&2, U32>}

def CaptionCue.get_start_frame(s: CaptionCue) -> U32:
  match s:
    case CaptionCue{start_frame, _, _}:
      start_frame

def CaptionCue.get_end_frame(s: CaptionCue) -> U32:
  match s:
    case CaptionCue{_, end_frame, _}:
      end_frame

def CaptionCue.get_text(s: CaptionCue) -> List<&2, U32>:
  match s:
    case CaptionCue{_, _, text}:
      text

def active_caption_index.while_exit_2(+i: P.U64, +cues: List<&2, CaptionCue>, +frame: U32) -> Maybe<&2, P.U64>:
  {None{} : Maybe<&2, P.U64>}

@unsafe def active_caption_index.if_3(cond: Bool, +i: P.U64, +cues: List<&2, CaptionCue>, +_fuel_1: Nat, +frame: U32) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {Some{i} : Maybe<&2, P.U64>}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      active_caption_index.while_1(_fuel_1, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionCue, cues))), i, cues, frame)

@unsafe def active_caption_index.while_1(_fuel_1: Nat, _cond: Bool, +i: P.U64, +cues: List<&2, CaptionCue>, +frame: U32) -> Maybe<&2, P.U64>:
  match _fuel_1 _cond:
    case 0n _:
      active_caption_index.while_exit_2(i, cues, frame)
    case 1n+_ False{}:
      active_caption_index.while_exit_2(i, cues, frame)
    case 1n+_fuel_1 True{}:
      +cue = P.List.get_or(CaptionCue, cues, U32.to_nat(P.U64.to_u32(i)), {CaptionCue{{0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}} : CaptionCue})
      active_caption_index.if_3((U32.is_ge(frame, CaptionCue.get_start_frame(cue)) && U32.is_lt(frame, CaptionCue.get_end_frame(cue))), i, cues, _fuel_1, frame)

def active_caption_index(+cues: List<&2, CaptionCue>, +frame: U32) -> Maybe<&2, P.U64>:
  +i = {P.U64{0, 0} : P.U64}
  active_caption_index.while_1(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(CaptionCue, cues))), i, cues, frame)

def count_words.while_exit_5(+i: P.U64, +text: List<&2, U32>, +in_word: Bool, +words: P.U64) -> P.U64:
  words

@unsafe def count_words.if_7(cond: Bool, +in_word: Bool, +words: P.U64, +i: P.U64, +text: List<&2, U32>, +_fuel_4: Nat) -> P.U64:
  match cond:
    case True{}:
      +in_word = {True{} : Bool}
      +words = P.U64.add(words, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_words.while_4(_fuel_4, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, in_word, words)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_words.while_4(_fuel_4, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, in_word, words)

@unsafe def count_words.if_6(cond: Bool, +in_word: Bool, +i: P.U64, +text: List<&2, U32>, +_fuel_4: Nat, +words: P.U64) -> P.U64:
  match cond:
    case True{}:
      +in_word = {False{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_words.while_4(_fuel_4, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, in_word, words)
    case False{}:
      count_words.if_7(Bool.not(in_word), in_word, words, i, text, _fuel_4)

@unsafe def count_words.while_4(_fuel_4: Nat, _cond: Bool, +i: P.U64, +text: List<&2, U32>, +in_word: Bool, +words: P.U64) -> P.U64:
  match _fuel_4 _cond:
    case 0n _:
      count_words.while_exit_5(i, text, in_word, words)
    case 1n+_ False{}:
      count_words.while_exit_5(i, text, in_word, words)
    case 1n+_fuel_4 True{}:
      count_words.if_6(U32.is_eq(P.List.get_u32(text, P.U64.to_u32(i)), {32 : U32}), in_word, i, text, _fuel_4, words)

def count_words(+text: List<&2, U32>) -> P.U64:
  +words = {P.U64{0, 0} : P.U64}
  +in_word = {False{} : Bool}
  +i = {P.U64{0, 0} : P.U64}
  count_words.while_4(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, in_word, words)

def caption_word_index.if_11(cond: Bool, +words: P.U64, +idx: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(words, {P.U64{0, 1} : P.U64})
    case False{}:
      idx

def caption_word_index.if_10(cond: Bool, +words: P.U64, +elapsed: P.U64, +dur: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.U64.sub(words, {P.U64{0, 1} : P.U64})
    case False{}:
      +idx = P.U64.div(P.U64.mul(elapsed, words), dur)
      caption_word_index.if_11(P.U64.is_ge(idx, words), words, idx)

def caption_word_index.if_9(cond: Bool, +cue: CaptionCue, +frame: U32, +words: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +dur = P.U64.from_u32((CaptionCue.get_end_frame(cue) - CaptionCue.get_start_frame(cue) : U32))
      +elapsed = P.U64.from_u32((frame - CaptionCue.get_start_frame(cue) : U32))
      caption_word_index.if_10(P.U64.is_ge(elapsed, dur), words, elapsed, dur)

def caption_word_index.if_8(cond: Bool, +frame: U32, +cue: CaptionCue, +words: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      caption_word_index.if_9((U32.is_le(frame, CaptionCue.get_start_frame(cue)) || U32.is_le(CaptionCue.get_end_frame(cue), CaptionCue.get_start_frame(cue))), cue, frame, words)

def caption_word_index(+cue: CaptionCue, +frame: U32) -> P.U64:
  +words = count_words(CaptionCue.get_text(cue))
  caption_word_index.if_8(P.U64.is_eq(words, {P.U64{0, 0} : P.U64}), frame, cue, words)

def draw_caption_words.while_exit_13(+i: P.U64, +text: List<&2, U32>, +in_word: Bool, +word_idx: P.U64, +active_word: P.U64, +highlight_color: M_color.Rgba, +text_color: M_color.Rgba, +canvas: M_canvas.Canvas, +cx: P.I32, +y: P.I32, +scale: P.I32, +advance: P.I32) -> Unit:
  Unit{}

@unsafe def draw_caption_words.if_15(cond: Bool, +in_word: Bool, +word_idx: P.U64, +cx: P.I32, +advance: P.I32, +i: P.U64, +text: List<&2, U32>, +_fuel_12: Nat, +active_word: P.U64, +highlight_color: M_color.Rgba, +text_color: M_color.Rgba, +canvas: M_canvas.Canvas, +y: P.I32, +scale: P.I32) -> Unit:
  match cond:
    case True{}:
      +in_word = {False{} : Bool}
      +word_idx = P.U64.add(word_idx, {P.U64{0, 1} : P.U64})
      +cx = P.I32.add(cx, advance)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_caption_words.while_12(_fuel_12, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, in_word, word_idx, active_word, highlight_color, text_color, canvas, cx, y, scale, advance)
    case False{}:
      +cx = P.I32.add(cx, advance)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_caption_words.while_12(_fuel_12, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, in_word, word_idx, active_word, highlight_color, text_color, canvas, cx, y, scale, advance)

def draw_caption_words.if_16(cond: Bool, +highlight_color: M_color.Rgba, +text_color: M_color.Rgba) -> M_color.Rgba:
  match cond:
    case True{}:
      highlight_color
    case False{}:
      text_color

@unsafe def draw_caption_words.if_14(cond: Bool, +in_word: Bool, +word_idx: P.U64, +cx: P.I32, +advance: P.I32, +i: P.U64, +text: List<&2, U32>, +_fuel_12: Nat, +active_word: P.U64, +highlight_color: M_color.Rgba, +text_color: M_color.Rgba, +canvas: M_canvas.Canvas, +y: P.I32, +scale: P.I32, +ch: U32) -> Unit:
  match cond:
    case True{}:
      draw_caption_words.if_15(in_word, in_word, word_idx, cx, advance, i, text, _fuel_12, active_word, highlight_color, text_color, canvas, y, scale)
    case False{}:
      +in_word = {True{} : Bool}
      +col = draw_caption_words.if_16(P.U64.is_eq(word_idx, active_word), highlight_color, text_color)
      _ = M_text.draw_char_smooth(canvas, ch, cx, y, scale, col)
      +cx = P.I32.add(cx, advance)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      draw_caption_words.while_12(_fuel_12, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, in_word, word_idx, active_word, highlight_color, text_color, canvas, cx, y, scale, advance)

@unsafe def draw_caption_words.while_12(_fuel_12: Nat, _cond: Bool, +i: P.U64, +text: List<&2, U32>, +in_word: Bool, +word_idx: P.U64, +active_word: P.U64, +highlight_color: M_color.Rgba, +text_color: M_color.Rgba, +canvas: M_canvas.Canvas, +cx: P.I32, +y: P.I32, +scale: P.I32, +advance: P.I32) -> Unit:
  match _fuel_12 _cond:
    case 0n _:
      draw_caption_words.while_exit_13(i, text, in_word, word_idx, active_word, highlight_color, text_color, canvas, cx, y, scale, advance)
    case 1n+_ False{}:
      draw_caption_words.while_exit_13(i, text, in_word, word_idx, active_word, highlight_color, text_color, canvas, cx, y, scale, advance)
    case 1n+_fuel_12 True{}:
      +ch = P.List.get_u32(text, P.U64.to_u32(i))
      draw_caption_words.if_14(U32.is_eq(ch, {32 : U32}), in_word, word_idx, cx, advance, i, text, _fuel_12, active_word, highlight_color, text_color, canvas, y, scale, ch)

def draw_caption_words(+canvas: M_canvas.Canvas, +text: List<&2, U32>, +x: P.I32, +y: P.I32, +scale: P.I32, +active_word: P.U64, +text_color: M_color.Rgba, +highlight_color: M_color.Rgba) -> Unit:
  +advance = P.I32.mul(P.I32.from_u32(6), scale)
  +word_idx = {P.U64{0, 0} : P.U64}
  +in_word = {False{} : Bool}
  +cx = x
  +i = {P.U64{0, 0} : P.U64}
  draw_caption_words.while_12(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))), i, text, in_word, word_idx, active_word, highlight_color, text_color, canvas, cx, y, scale, advance)

def draw_caption_bar.if_18(cond: Bool, +max_width: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.sub(max_width, P.I32.from_u32(24))
    case False{}:
      max_width

def draw_caption_bar.if_17(cond: Bool, +max_width: P.I32, +cue: CaptionCue, +center_x: P.I32, +canvas: M_canvas.Canvas, +y: P.I32, +bg: M_color.Rgba, +frame: U32, +text_color: M_color.Rgba, +highlight_color: M_color.Rgba) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +inner_max = draw_caption_bar.if_18(P.I32.is_gt(max_width, P.I32.from_u32(24)), max_width)
      +scale = M_text.fit_text_scale(P.U64.from_u32(P.List.len_u32(U32, CaptionCue.get_text(cue))), inner_max, P.I32.from_u32(3))
      +text_w = M_text.measure_text_width(P.U64.from_u32(P.List.len_u32(U32, CaptionCue.get_text(cue))), scale)
      +text_h = P.I32.mul(P.I32.from_u32(7), scale)
      +pad_x = P.I32.add(P.I32.mul(P.I32.from_u32(4), scale), P.I32.from_u32(6))
      +pad_y = P.I32.add(P.I32.mul(P.I32.from_u32(2), scale), P.I32.from_u32(4))
      +pill_w = P.I32.add(text_w, P.I32.mul(pad_x, P.I32.from_u32(2)))
      +pill_h = P.I32.add(text_h, P.I32.mul(pad_y, P.I32.from_u32(2)))
      +pill_x = P.I32.sub(center_x, P.I32.div(pill_w, P.I32.from_u32(2)))
      +radius = P.I32.div(pill_h, P.I32.from_u32(2))
      _ = M_shapes.draw_rounded_rect_aa(canvas, pill_x, y, pill_w, pill_h, radius, bg)
      +active_word = caption_word_index(cue, frame)
      +text_x = P.I32.sub(center_x, P.I32.div(text_w, P.I32.from_u32(2)))
      +text_y = P.I32.add(y, pad_y)
      draw_caption_words(canvas, CaptionCue.get_text(cue), text_x, text_y, scale, active_word, text_color, highlight_color)

def draw_caption_bar(+canvas: M_canvas.Canvas, +cue: CaptionCue, +frame: U32, +center_x: P.I32, +y: P.I32, +max_width: P.I32, +bg: M_color.Rgba, +text_color: M_color.Rgba, +highlight_color: M_color.Rgba) -> Unit:
  draw_caption_bar.if_17((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, CaptionCue.get_text(cue))), {P.U64{0, 0} : P.U64}) || P.I32.is_le(max_width, P.I32.from_u32(0))), max_width, cue, center_x, canvas, y, bg, frame, text_color, highlight_color)
