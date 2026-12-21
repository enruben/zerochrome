import Base
import ../../rt/prim.bend as P
import ./io.bend as M_io

def AT_FDCWD() -> U32:
  {4294967196 : U32}

def O_RDONLY() -> U32:
  {0 : U32}

def O_DIRECTORY() -> U32:
  {65536 : U32}

def O_NOFOLLOW() -> U32:
  {131072 : U32}

def ELOOP_CODE() -> P.I32:
  P.I32.from_u32(40)

def EINTR_CODE() -> P.I32:
  P.I32.from_u32(4)

def ENAMETOOLONG_CODE() -> P.I32:
  P.I32.from_u32(36)

def EINVAL_CODE() -> P.I32:
  P.I32.from_u32(22)

def PATH_ESCAPE_CODE() -> P.I32:
  P.I32.from_u32(1001)

@unsafe def sys_openat(+dirfd: U32, +path: U32, +flags: U32, +mode: U32, +path_size: P.U64) -> P.I64:
  {P.I64{0, 0} : P.I64}

@unsafe def sys_close(+fd: U32) -> P.I64:
  {P.I64{0, 0} : P.I64}

@unsafe def sys_fstat(+fd: U32, +buf: U32) -> P.I64:
  {P.I64{0, 0} : P.I64}

@unsafe def sys_pread64(+fd: U32, +buf: U32, +size: P.U64, +offset: P.U64) -> P.I64:
  {P.I64{0, 0} : P.I64}

@unsafe def sys_lseek(+fd: U32, +offset: P.U64, +origin: U32) -> P.I64:
  {P.I64{0, 0} : P.I64}

def openat_nul.if_2(cond: Bool, +res: P.I64) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Fail{{M_io.Errno{P.I64.to_i32(P.I64.neg(res))} : M_io.Errno}} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      {Done{P.I64.to_u32(res)} : Result<&2, &2, M_io.Errno, U32>}

def openat_nul.if_1(cond: Bool, +path_nul: List<&2, U32>, +dirfd: U32, +flags: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Fail{{M_io.Errno{ENAMETOOLONG_CODE()} : M_io.Errno}} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      +len = P.U64.from_u32(P.List.len_u32(U32, path_nul))
      +res = sys_openat(dirfd, {0 : U32}, flags, {0 : U32}, len)
      openat_nul.if_2(P.I64.is_lt(res, {P.I64{0, 0} : P.I64}), res)

def openat_nul(+dirfd: U32, +path_nul: List<&2, U32>, +flags: U32) -> Result<&2, &2, M_io.Errno, U32>:
  openat_nul.if_1((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, path_nul)), {P.U64{0, 0} : P.U64}) || P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, path_nul)), {P.U64{0, 4096} : P.U64})), path_nul, dirfd, flags)

def close_fd(+fd: U32) -> Unit:
  +_ = sys_close(fd)
  Unit{}

def fstat_fd.if_4(cond: Bool, +res: P.I64) -> Result<&2, &2, M_io.Errno, Unit>:
  match cond:
    case True{}:
      {Fail{{M_io.Errno{P.I64.to_i32(P.I64.neg(res))} : M_io.Errno}} : Result<&2, &2, M_io.Errno, Unit>}
    case False{}:
      {Done{Unit{}} : Result<&2, &2, M_io.Errno, Unit>}

def fstat_fd.if_3(cond: Bool, +fd: U32, +buf: List<&2, U32>) -> Result<&2, &2, M_io.Errno, Unit>:
  match cond:
    case True{}:
      {Fail{{M_io.Errno{EINVAL_CODE()} : M_io.Errno}} : Result<&2, &2, M_io.Errno, Unit>}
    case False{}:
      +res = sys_fstat(fd, {0 : U32})
      fstat_fd.if_4(P.I64.is_lt(res, {P.I64{0, 0} : P.I64}), res)

def fstat_fd(+fd: U32, +buf: List<&2, U32>) -> Result<&2, &2, M_io.Errno, Unit>:
  fstat_fd.if_3(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, buf)), {P.U64{0, 144} : P.U64}), fd, buf)

def pread_at.if_6(cond: Bool, +res: P.I64) -> Result<&2, &2, M_io.Errno, P.U64>:
  match cond:
    case True{}:
      {Fail{{M_io.Errno{P.I64.to_i32(P.I64.neg(res))} : M_io.Errno}} : Result<&2, &2, M_io.Errno, P.U64>}
    case False{}:
      {Done{P.I64.to_u64(res)} : Result<&2, &2, M_io.Errno, P.U64>}

def pread_at.if_5(cond: Bool, +fd: U32, +out: List<&2, U32>, +len: P.U64, +offset: P.U64) -> Result<&2, &2, M_io.Errno, P.U64>:
  match cond:
    case True{}:
      {Done{{P.U64{0, 0} : P.U64}} : Result<&2, &2, M_io.Errno, P.U64>}
    case False{}:
      +res = sys_pread64(fd, {0 : U32}, len, offset)
      pread_at.if_6(P.I64.is_lt(res, {P.I64{0, 0} : P.I64}), res)

def pread_at(+fd: U32, +out: List<&2, U32>, +offset: P.U64) -> Result<&2, &2, M_io.Errno, P.U64>:
  +len = P.U64.from_u32(P.List.len_u32(U32, out))
  pread_at.if_5(P.U64.is_eq(len, {P.U64{0, 0} : P.U64}), fd, out, len, offset)

def lseek_set.if_7(cond: Bool, +res: P.I64) -> Result<&2, &2, M_io.Errno, P.U64>:
  match cond:
    case True{}:
      {Fail{{M_io.Errno{P.I64.to_i32(P.I64.neg(res))} : M_io.Errno}} : Result<&2, &2, M_io.Errno, P.U64>}
    case False{}:
      {Done{P.I64.to_u64(res)} : Result<&2, &2, M_io.Errno, P.U64>}

def lseek_set(+fd: U32) -> Result<&2, &2, M_io.Errno, P.U64>:
  +res = sys_lseek(fd, {P.U64{0, 0} : P.U64}, {0 : U32})
  lseek_set.if_7(P.I64.is_lt(res, {P.I64{0, 0} : P.I64}), res)

def read_u32_le.if_8(cond: Bool, +b: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +b0 = P.List.get_u32(b, P.U64.to_u32(off))
      +b1 = (P.List.get_u32(b, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))) * {256 : U32} : U32)
      +b2 = (P.List.get_u32(b, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))) * {65536 : U32} : U32)
      +b3 = (P.List.get_u32(b, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))) * {16777216 : U32} : U32)
      (((b0 + b1 : U32) + b2 : U32) + b3 : U32)

def read_u32_le(+b: List<&2, U32>, +off: P.U64) -> U32:
  read_u32_le.if_8(P.U64.is_gt(P.U64.add(off, {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, b))), b, off)

def read_u64_le.while_exit_11(+i: P.U64, +v: P.U64, +b: List<&2, U32>, +off: P.U64, +mul: P.U64) -> P.U64:
  v

def read_u64_le.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +v: P.U64, +b: List<&2, U32>, +off: P.U64, +mul: P.U64) -> P.U64:
  match _fuel_10 _cond:
    case 0n _:
      read_u64_le.while_exit_11(i, v, b, off, mul)
    case 1n+_ False{}:
      read_u64_le.while_exit_11(i, v, b, off, mul)
    case 1n+_fuel_10 True{}:
      +v = P.U64.add(v, P.U64.mul(P.U64.from_u32(P.List.get_u32(b, P.U64.to_u32(P.U64.add(off, i)))), mul))
      +mul = P.U64.mul(mul, {P.U64{0, 256} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      read_u64_le.while_10(_fuel_10, P.U64.is_lt(i, {P.U64{0, 8} : P.U64}), i, v, b, off, mul)

def read_u64_le.if_9(cond: Bool, +b: List<&2, U32>, +off: P.U64) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 0} : P.U64}
    case False{}:
      +v = {P.U64{0, 0} : P.U64}
      +mul = {P.U64{0, 1} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      read_u64_le.while_10(U32.to_nat(65536), P.U64.is_lt(i, {P.U64{0, 8} : P.U64}), i, v, b, off, mul)

def read_u64_le(+b: List<&2, U32>, +off: P.U64) -> P.U64:
  read_u64_le.if_9(P.U64.is_gt(P.U64.add(off, {P.U64{0, 8} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, b))), b, off)
