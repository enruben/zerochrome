import Base
import ../../rt/prim.bend as P

type Errno is Data:
  Errno{code: P.I32}

def Errno.get_code(s: Errno) -> P.I32:
  match s:
    case Errno{code}:
      code

@unsafe def sys_write(+fd: U32, +bytes: U32, +size: P.U64) -> P.I64:
  {P.I64{0, 0} : P.I64}

@unsafe def sys_read(+fd: U32, +buf: U32, +size: P.U64) -> P.I64:
  {P.I64{0, 0} : P.I64}

def write.if_1(cond: Bool, +res: P.I64) -> Result<&2, &2, Errno, P.U64>:
  match cond:
    case True{}:
      {Fail{{Errno{P.I64.to_i32(P.I64.neg(res))} : Errno}} : Result<&2, &2, Errno, P.U64>}
    case False{}:
      {Done{P.I64.to_u64(res)} : Result<&2, &2, Errno, P.U64>}

@unsafe def write(+fd: U32, +bytes: List<&2, U32>) -> Result<&2, &2, Errno, P.U64>:
  +res = sys_write(fd, {0 : U32}, P.U64.from_u32(P.List.len_u32(U32, bytes)))
  write.if_1(P.I64.is_lt(res, {P.I64{0, 0} : P.I64}), res)

def read.if_2(cond: Bool, +res: P.I64) -> Result<&2, &2, Errno, P.U64>:
  match cond:
    case True{}:
      {Fail{{Errno{P.I64.to_i32(P.I64.neg(res))} : Errno}} : Result<&2, &2, Errno, P.U64>}
    case False{}:
      {Done{P.I64.to_u64(res)} : Result<&2, &2, Errno, P.U64>}

@unsafe def read(+fd: U32, +buf: List<&2, U32>) -> Result<&2, &2, Errno, P.U64>:
  +len = P.U64.from_u32(P.List.len_u32(U32, buf))
  +res = sys_read(fd, {0 : U32}, len)
  read.if_2(P.I64.is_lt(res, {P.I64{0, 0} : P.I64}), res)
