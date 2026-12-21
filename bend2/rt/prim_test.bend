import Base
import ./prim.bend as P

def show_buf2(v5: U32, r: P.Buf & U32) -> IO(Unit):
  match r:
    case (_, blen):
      IO.print("Buf: v5=" ++ U32.show(v5) ++ " len=" ++ U32.show(blen))

def show_buf(r: P.Buf & U32) -> IO(Unit):
  match r:
    case (buf, v5):
      show_buf2(v5, P.Buf.len(buf))

def main() -> IO(Unit):
  +a = P.I32.neg(P.I32.from_u32(100))
  b = P.I32.from_u32(30)
  c = P.I32.add(a, b)
  d = P.I32.div(a, P.I32.from_u32(7))
  q1 = P.I64.neg(P.I64.from_u32(98304))
  q2 = P.I64.from_u32(131072)
  q3 = P.I64.div(P.I64.mul(q1, q2), P.I64.from_u32(65536))
  buf = P.Buf.set(P.Buf.new(16, 0), 5, 255)
  do IO<Unit>:
    IO.print("I32: " ++ P.I32.show(c) ++ " div=" ++ P.I32.show(d))
    IO.print("I64 Q16: " ++ P.I64.show(q3))
    show_buf(P.Buf.get(buf, 5))
