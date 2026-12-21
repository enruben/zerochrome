import Base
import ../../rt/prim.bend as P
import ./math2.bend as M_math2

type PCmd is Data:
  PCmd{kind: U32, p: List<&2, P.I64>}

def PCmd.get_kind(s: PCmd) -> U32:
  match s:
    case PCmd{kind, _}:
      kind

def PCmd.get_p(s: PCmd) -> List<&2, P.I64>:
  match s:
    case PCmd{_, p}:
      p

type ParseResult is Data:
  ParseResult{count: P.U64, ok: Bool}

def ParseResult.get_count(s: ParseResult) -> P.U64:
  match s:
    case ParseResult{count, _}:
      count

def ParseResult.get_ok(s: ParseResult) -> Bool:
  match s:
    case ParseResult{_, ok}:
      ok

type ShapeOut is Data:
  ShapeOut{count: P.U64, width: P.I64, height: P.I64, origin_x: P.I64, origin_y: P.I64, ok: Bool}

def ShapeOut.get_count(s: ShapeOut) -> P.U64:
  match s:
    case ShapeOut{count, _, _, _, _, _}:
      count

def ShapeOut.get_width(s: ShapeOut) -> P.I64:
  match s:
    case ShapeOut{_, width, _, _, _, _}:
      width

def ShapeOut.get_height(s: ShapeOut) -> P.I64:
  match s:
    case ShapeOut{_, _, height, _, _, _}:
      height

def ShapeOut.get_origin_x(s: ShapeOut) -> P.I64:
  match s:
    case ShapeOut{_, _, _, origin_x, _, _}:
      origin_x

def ShapeOut.get_origin_y(s: ShapeOut) -> P.I64:
  match s:
    case ShapeOut{_, _, _, _, origin_y, _}:
      origin_y

def ShapeOut.get_ok(s: ShapeOut) -> Bool:
  match s:
    case ShapeOut{_, _, _, _, _, ok}:
      ok

type Affine2 is Data:
  Affine2{a: P.I64, b: P.I64, c: P.I64, d: P.I64, tx: P.I64, ty: P.I64}

def Affine2.get_a(s: Affine2) -> P.I64:
  match s:
    case Affine2{a, _, _, _, _, _}:
      a

def Affine2.get_b(s: Affine2) -> P.I64:
  match s:
    case Affine2{_, b, _, _, _, _}:
      b

def Affine2.get_c(s: Affine2) -> P.I64:
  match s:
    case Affine2{_, _, c, _, _, _}:
      c

def Affine2.get_d(s: Affine2) -> P.I64:
  match s:
    case Affine2{_, _, _, d, _, _}:
      d

def Affine2.get_tx(s: Affine2) -> P.I64:
  match s:
    case Affine2{_, _, _, _, tx, _}:
      tx

def Affine2.get_ty(s: Affine2) -> P.I64:
  match s:
    case Affine2{_, _, _, _, _, ty}:
      ty

def KIND_MOVE() -> U32:
  {0 : U32}

def KIND_LINE() -> U32:
  {1 : U32}

def KIND_QUAD() -> U32:
  {2 : U32}

def KIND_CUBIC() -> U32:
  {3 : U32}

def KIND_CLOSE() -> U32:
  {4 : U32}

def pc_zero() -> PCmd:
  {PCmd{{0 : U32}, {Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}} : List<&2, P.I64>}} : PCmd}

def pc_move(+x: P.I64, +y: P.I64) -> PCmd:
  {PCmd{KIND_MOVE(), {Con{x, Con{y, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}} : List<&2, P.I64>}} : PCmd}

def pc_line(+x: P.I64, +y: P.I64) -> PCmd:
  {PCmd{KIND_LINE(), {Con{x, Con{y, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}} : List<&2, P.I64>}} : PCmd}

def pc_quad(+cx: P.I64, +cy: P.I64, +x: P.I64, +y: P.I64) -> PCmd:
  {PCmd{KIND_QUAD(), {Con{cx, Con{cy, Con{x, Con{y, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}} : List<&2, P.I64>}} : PCmd}

def pc_cubic(+c1x: P.I64, +c1y: P.I64, +c2x: P.I64, +c2y: P.I64, +x: P.I64, +y: P.I64) -> PCmd:
  {PCmd{KIND_CUBIC(), {Con{c1x, Con{c1y, Con{c2x, Con{c2y, Con{x, Con{y, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}} : List<&2, P.I64>}} : PCmd}

def pc_close() -> PCmd:
  {PCmd{KIND_CLOSE(), {Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, Con{{P.I64{0, 0} : P.I64}, {Nil{} : List<&2, P.I64>}}}}}}}}} : List<&2, P.I64>}} : PCmd}

def pc_end_x.if_3(cond: Bool, +c: PCmd) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(PCmd.get_p(c), {4 : U32})
    case False{}:
      {P.I64{0, 0} : P.I64}

def pc_end_x.if_2(cond: Bool, +c: PCmd) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(PCmd.get_p(c), {2 : U32})
    case False{}:
      pc_end_x.if_3(U32.is_eq(PCmd.get_kind(c), KIND_CUBIC()), c)

def pc_end_x.if_1(cond: Bool, +c: PCmd) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(PCmd.get_p(c), {0 : U32})
    case False{}:
      pc_end_x.if_2(U32.is_eq(PCmd.get_kind(c), KIND_QUAD()), c)

def pc_end_x(+c: PCmd) -> P.I64:
  pc_end_x.if_1((U32.is_eq(PCmd.get_kind(c), KIND_MOVE()) || U32.is_eq(PCmd.get_kind(c), KIND_LINE())), c)

def pc_end_y.if_6(cond: Bool, +c: PCmd) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(PCmd.get_p(c), {5 : U32})
    case False{}:
      {P.I64{0, 0} : P.I64}

def pc_end_y.if_5(cond: Bool, +c: PCmd) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(PCmd.get_p(c), {3 : U32})
    case False{}:
      pc_end_y.if_6(U32.is_eq(PCmd.get_kind(c), KIND_CUBIC()), c)

def pc_end_y.if_4(cond: Bool, +c: PCmd) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(PCmd.get_p(c), {1 : U32})
    case False{}:
      pc_end_y.if_5(U32.is_eq(PCmd.get_kind(c), KIND_QUAD()), c)

def pc_end_y(+c: PCmd) -> P.I64:
  pc_end_y.if_4((U32.is_eq(PCmd.get_kind(c), KIND_MOVE()) || U32.is_eq(PCmd.get_kind(c), KIND_LINE())), c)

def pc_is_close(+c: PCmd) -> Bool:
  U32.is_eq(PCmd.get_kind(c), KIND_CLOSE())

def pc_push.if_7(cond: Bool, +n: P.U64, +out: List<&2, PCmd>, +cmd: PCmd) -> P.Tup2<P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup2{n, {False{} : Bool}}
    case False{}:
      +out = P.List.set_at(PCmd, out, U32.to_nat(P.U64.to_u32(n)), cmd)
      P.Tup2{P.U64.add(n, {P.U64{0, 1} : P.U64}), {True{} : Bool}}

def pc_push(+out: List<&2, PCmd>, +n: P.U64, +cmd: PCmd) -> P.Tup2<P.U64, Bool>:
  pc_push.if_7(P.U64.is_ge(n, P.U64.from_u32(P.List.len_u32(PCmd, out))), n, out, cmd)

def pc_push_move(+out: List<&2, PCmd>, +n: P.U64, +x: P.I64, +y: P.I64) -> P.Tup2<P.U64, Bool>:
  pc_push(out, n, pc_move(x, y))

def pc_push_line(+out: List<&2, PCmd>, +n: P.U64, +x: P.I64, +y: P.I64) -> P.Tup2<P.U64, Bool>:
  pc_push(out, n, pc_line(x, y))

def pc_push_quad(+out: List<&2, PCmd>, +n: P.U64, +cx: P.I64, +cy: P.I64, +x: P.I64, +y: P.I64) -> P.Tup2<P.U64, Bool>:
  pc_push(out, n, pc_quad(cx, cy, x, y))

def pc_push_cubic(+out: List<&2, PCmd>, +n: P.U64, +c1x: P.I64, +c1y: P.I64, +c2x: P.I64, +c2y: P.I64, +x: P.I64, +y: P.I64) -> P.Tup2<P.U64, Bool>:
  pc_push(out, n, pc_cubic(c1x, c1y, c2x, c2y, x, y))

def pc_push_close(+out: List<&2, PCmd>, +n: P.U64) -> P.Tup2<P.U64, Bool>:
  pc_push(out, n, pc_close())

def affine_identity() -> Affine2:
  {Affine2{M_math2.SCALE_Q16(), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16(), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Affine2}

def affine_translate(+dx: P.I64, +dy: P.I64) -> Affine2:
  {Affine2{M_math2.SCALE_Q16(), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, M_math2.SCALE_Q16(), dx, dy} : Affine2}

def affine_scale(+sx: P.I64, +sy: P.I64) -> Affine2:
  {Affine2{sx, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, sy, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Affine2}

def affine_rotate(+angle_turn: P.I64) -> Affine2:
  +s = M_math2.qsin_turn(angle_turn)
  +c = M_math2.qcos_turn(angle_turn)
  {Affine2{c, P.I64.neg(s), s, c, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Affine2}

def affine_compose(+self_: Affine2, +other: Affine2) -> Affine2:
  {Affine2{P.I64.add(M_math2.qmul(Affine2.get_a(self_), Affine2.get_a(other)), M_math2.qmul(Affine2.get_b(self_), Affine2.get_c(other))), P.I64.add(M_math2.qmul(Affine2.get_a(self_), Affine2.get_b(other)), M_math2.qmul(Affine2.get_b(self_), Affine2.get_d(other))), P.I64.add(M_math2.qmul(Affine2.get_c(self_), Affine2.get_a(other)), M_math2.qmul(Affine2.get_d(self_), Affine2.get_c(other))), P.I64.add(M_math2.qmul(Affine2.get_c(self_), Affine2.get_b(other)), M_math2.qmul(Affine2.get_d(self_), Affine2.get_d(other))), P.I64.add(P.I64.add(M_math2.qmul(Affine2.get_a(self_), Affine2.get_tx(other)), M_math2.qmul(Affine2.get_b(self_), Affine2.get_ty(other))), Affine2.get_tx(self_)), P.I64.add(P.I64.add(M_math2.qmul(Affine2.get_c(self_), Affine2.get_tx(other)), M_math2.qmul(Affine2.get_d(self_), Affine2.get_ty(other))), Affine2.get_ty(self_))} : Affine2}

def affine_apply(+m: Affine2, +x: P.I64, +y: P.I64) -> P.Tup2<P.I64, P.I64>:
  +nx = P.I64.add(P.I64.add(M_math2.qmul(Affine2.get_a(m), x), M_math2.qmul(Affine2.get_b(m), y)), Affine2.get_tx(m))
  +ny = P.I64.add(P.I64.add(M_math2.qmul(Affine2.get_c(m), x), M_math2.qmul(Affine2.get_d(m), y)), Affine2.get_ty(m))
  P.Tup2{nx, ny}
