import Base
import ../../rt/prim.bend as P
import ./io.bend as M_io
import ./sys.bend as M_sys

def PATH_ESCAPE_ERRNO() -> P.I32:
  M_sys.PATH_ESCAPE_CODE()

def S_IFMT() -> U32:
  {61440 : U32}

def S_IFREG() -> U32:
  {32768 : U32}

def S_IFDIR() -> U32:
  {16384 : U32}

def MAX_PATH_LEN() -> P.U64:
  {P.U64{0, 4088} : P.U64}

def subslice.if_1(cond: Bool, +start: P.U64, +data: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      start
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, data))

def subslice.if_2(cond: Bool, +len: P.U64, +tail: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      len
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, tail))

def subslice(+data: List<&2, U32>, +start: P.U64, +len: P.U64) -> List<&2, U32>:
  +s = subslice.if_1(P.U64.is_le(start, P.U64.from_u32(P.List.len_u32(U32, data))), start, data)
  +tail = P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, data, P.U64.to_u32(s)))
  +l = subslice.if_2(P.U64.is_le(len, P.U64.from_u32(P.List.len_u32(U32, tail))), len, tail)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, tail, P.U64.to_u32(l)))

def is_dotdot(+seg: List<&2, U32>) -> Bool:
  ((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, seg)), {P.U64{0, 2} : P.U64}) && U32.is_eq(P.List.get_u32(seg, {0 : U32}), {46 : U32})) && U32.is_eq(P.List.get_u32(seg, {1 : U32}), {46 : U32}))

def is_dot(+seg: List<&2, U32>) -> Bool:
  (P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, seg)), {P.U64{0, 1} : P.U64}) && U32.is_eq(P.List.get_u32(seg, {0 : U32}), {46 : U32}))

def has_nul_or_dotdot.while_exit_4(+i: P.U64, +path: List<&2, U32>, +seg_start: P.U64) -> Bool:
  {False{} : Bool}

@unsafe def has_nul_or_dotdot.if_6(cond: Bool, +seg_start: P.U64, +i: P.U64, +path: List<&2, U32>, +_fuel_3: Nat) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +seg_start = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      has_nul_or_dotdot.while_3(_fuel_3, P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start)

@unsafe def has_nul_or_dotdot.if_7(cond: Bool, +i: P.U64, +path: List<&2, U32>, +_fuel_3: Nat, +seg_start: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      has_nul_or_dotdot.while_3(_fuel_3, P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start)

def has_nul_or_dotdot.if_5(cond: Bool, +path: List<&2, U32>, +seg_start: P.U64, +i: P.U64, +_fuel_3: Nat) -> Bool:
  match cond:
    case True{}:
      has_nul_or_dotdot.if_6(is_dotdot(subslice(path, seg_start, P.U64.sub(i, seg_start))), seg_start, i, path, _fuel_3)
    case False{}:
      has_nul_or_dotdot.if_7(U32.is_eq(P.List.get_u32(path, P.U64.to_u32(i)), {0 : U32}), i, path, _fuel_3, seg_start)

@unsafe def has_nul_or_dotdot.while_3(_fuel_3: Nat, _cond: Bool, +i: P.U64, +path: List<&2, U32>, +seg_start: P.U64) -> Bool:
  match _fuel_3 _cond:
    case 0n _:
      has_nul_or_dotdot.while_exit_4(i, path, seg_start)
    case 1n+_ False{}:
      has_nul_or_dotdot.while_exit_4(i, path, seg_start)
    case 1n+_fuel_3 True{}:
      has_nul_or_dotdot.if_5((P.U64.is_eq(i, P.U64.from_u32(P.List.len_u32(U32, path))) || U32.is_eq(P.List.get_u32(path, P.U64.to_u32(i)), {47 : U32})), path, seg_start, i, _fuel_3)

def has_nul_or_dotdot(+path: List<&2, U32>) -> Bool:
  +i = {P.U64{0, 0} : P.U64}
  +seg_start = {P.U64{0, 0} : P.U64}
  has_nul_or_dotdot.while_3(U32.to_nat(65536), P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start)

def path_confined_syntax(+path: List<&2, U32>) -> Bool:
  ((P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 0} : P.U64}) && P.U64.is_le(P.U64.from_u32(P.List.len_u32(U32, path)), MAX_PATH_LEN())) && Bool.not(has_nul_or_dotdot(path)))

def is_real_component(+seg: List<&2, U32>) -> Bool:
  (P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, seg)), {P.U64{0, 0} : P.U64}) && Bool.not(is_dot(seg)))

def count_components.while_exit_9(+i: P.U64, +path: List<&2, U32>, +seg_start: P.U64, +count: P.U64) -> P.U64:
  count

@unsafe def count_components.if_11(cond: Bool, +count: P.U64, +seg_start: P.U64, +i: P.U64, +path: List<&2, U32>, +_fuel_8: Nat) -> P.U64:
  match cond:
    case True{}:
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      +seg_start = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_components.while_8(_fuel_8, P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start, count)
    case False{}:
      +seg_start = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_components.while_8(_fuel_8, P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start, count)

@unsafe def count_components.if_10(cond: Bool, +path: List<&2, U32>, +seg_start: P.U64, +i: P.U64, +count: P.U64, +_fuel_8: Nat) -> P.U64:
  match cond:
    case True{}:
      count_components.if_11(is_real_component(subslice(path, seg_start, P.U64.sub(i, seg_start))), count, seg_start, i, path, _fuel_8)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_components.while_8(_fuel_8, P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start, count)

@unsafe def count_components.while_8(_fuel_8: Nat, _cond: Bool, +i: P.U64, +path: List<&2, U32>, +seg_start: P.U64, +count: P.U64) -> P.U64:
  match _fuel_8 _cond:
    case 0n _:
      count_components.while_exit_9(i, path, seg_start, count)
    case 1n+_ False{}:
      count_components.while_exit_9(i, path, seg_start, count)
    case 1n+_fuel_8 True{}:
      count_components.if_10((P.U64.is_eq(i, P.U64.from_u32(P.List.len_u32(U32, path))) || U32.is_eq(P.List.get_u32(path, P.U64.to_u32(i)), {47 : U32})), path, seg_start, i, count, _fuel_8)

def count_components(+path: List<&2, U32>) -> P.U64:
  +count = {P.U64{0, 0} : P.U64}
  +seg_start = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  count_components.while_8(U32.to_nat(65536), P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start, count)

def nth_component.while_exit_13(+i: P.U64, +path: List<&2, U32>, +seg_start: P.U64, +seen: P.U64, +target: P.U64) -> List<&2, U32>:
  subslice(path, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64})

@unsafe def nth_component.if_16(cond: Bool, +seg: List<&2, U32>, +seen: P.U64, +seg_start: P.U64, +i: P.U64, +path: List<&2, U32>, +_fuel_12: Nat, +target: P.U64) -> List<&2, U32>:
  match cond:
    case True{}:
      seg
    case False{}:
      +seen = P.U64.add(seen, {P.U64{0, 1} : P.U64})
      +seg_start = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      nth_component.while_12(_fuel_12, P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start, seen, target)

@unsafe def nth_component.if_15(cond: Bool, +seen: P.U64, +target: P.U64, +seg: List<&2, U32>, +seg_start: P.U64, +i: P.U64, +path: List<&2, U32>, +_fuel_12: Nat) -> List<&2, U32>:
  match cond:
    case True{}:
      nth_component.if_16(P.U64.is_eq(seen, target), seg, seen, seg_start, i, path, _fuel_12, target)
    case False{}:
      +seg_start = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      nth_component.while_12(_fuel_12, P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start, seen, target)

@unsafe def nth_component.if_14(cond: Bool, +path: List<&2, U32>, +seg_start: P.U64, +i: P.U64, +seen: P.U64, +target: P.U64, +_fuel_12: Nat) -> List<&2, U32>:
  match cond:
    case True{}:
      +seg = subslice(path, seg_start, P.U64.sub(i, seg_start))
      nth_component.if_15(is_real_component(seg), seen, target, seg, seg_start, i, path, _fuel_12)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      nth_component.while_12(_fuel_12, P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start, seen, target)

@unsafe def nth_component.while_12(_fuel_12: Nat, _cond: Bool, +i: P.U64, +path: List<&2, U32>, +seg_start: P.U64, +seen: P.U64, +target: P.U64) -> List<&2, U32>:
  match _fuel_12 _cond:
    case 0n _:
      nth_component.while_exit_13(i, path, seg_start, seen, target)
    case 1n+_ False{}:
      nth_component.while_exit_13(i, path, seg_start, seen, target)
    case 1n+_fuel_12 True{}:
      nth_component.if_14((P.U64.is_eq(i, P.U64.from_u32(P.List.len_u32(U32, path))) || U32.is_eq(P.List.get_u32(path, P.U64.to_u32(i)), {47 : U32})), path, seg_start, i, seen, target, _fuel_12)

def nth_component(+path: List<&2, U32>, +target: P.U64) -> List<&2, U32>:
  +seen = {P.U64{0, 0} : P.U64}
  +seg_start = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  nth_component.while_12(U32.to_nat(65536), P.U64.is_le(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, seg_start, seen, target)

def escape_err() -> M_io.Errno:
  {M_io.Errno{M_sys.PATH_ESCAPE_CODE()} : M_io.Errno}

def map_open_err.if_17(cond: Bool, +e: M_io.Errno) -> M_io.Errno:
  match cond:
    case True{}:
      escape_err()
    case False{}:
      e

def map_open_err(+e: M_io.Errno) -> M_io.Errno:
  map_open_err.if_17(P.I32.is_eq(M_io.Errno.get_code(e), M_sys.ELOOP_CODE()), e)

def openat_slice.match_21(+scrut: Result<&2, &2, M_io.Errno, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match scrut:
    case Done{+fd}:
      {Done{fd} : Result<&2, &2, M_io.Errno, U32>}
    case Fail{+e}:
      {Fail{map_open_err(e)} : Result<&2, &2, M_io.Errno, U32>}

def openat_slice.while_exit_20(+i: P.U64, +path: List<&2, U32>, +zbuf: List<&2, U32>, +dirfd: U32, +flags: U32) -> Result<&2, &2, M_io.Errno, U32>:
  +zbuf = P.List.set_at(U32, zbuf, U32.to_nat(P.U64.to_u32(P.U64.from_u32(P.List.len_u32(U32, path)))), {0 : U32})
  +z = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, zbuf, P.U64.to_u32(P.U64.add(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 1} : P.U64}))))
  openat_slice.match_21(M_sys.openat_nul(dirfd, z, flags))

def openat_slice.while_19(_fuel_19: Nat, _cond: Bool, +i: P.U64, +path: List<&2, U32>, +zbuf: List<&2, U32>, +dirfd: U32, +flags: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match _fuel_19 _cond:
    case 0n _:
      openat_slice.while_exit_20(i, path, zbuf, dirfd, flags)
    case 1n+_ False{}:
      openat_slice.while_exit_20(i, path, zbuf, dirfd, flags)
    case 1n+_fuel_19 True{}:
      +zbuf = P.List.set_at(U32, zbuf, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(path, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      openat_slice.while_19(_fuel_19, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, zbuf, dirfd, flags)

def openat_slice.if_18(cond: Bool, +path: List<&2, U32>, +zbuf: List<&2, U32>, +dirfd: U32, +flags: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Fail{{M_io.Errno{M_sys.ENAMETOOLONG_CODE()} : M_io.Errno}} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      openat_slice.while_19(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, zbuf, dirfd, flags)

def openat_slice(+dirfd: U32, +path: List<&2, U32>, +flags: U32) -> Result<&2, &2, M_io.Errno, U32>:
  +zbuf = P.List.repeat(U32, {256 : U32}, {0 : U32})
  openat_slice.if_18((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 0} : P.U64}) || P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 255} : P.U64})), path, zbuf, dirfd, flags)

def is_regular_fd.match_22(+scrut: Result<&2, &2, M_io.Errno, Unit>, +st: List<&2, U32>) -> Bool:
  match scrut:
    case Done{_}:
      U32.is_eq(U32.and(M_sys.read_u32_le(st, {P.U64{0, 24} : P.U64}), S_IFMT()), S_IFREG())
    case Fail{_}:
      {False{} : Bool}

def is_regular_fd(+fd: U32) -> Bool:
  +st = P.List.repeat(U32, {144 : U32}, {0 : U32})
  is_regular_fd.match_22(M_sys.fstat_fd(fd, st), st)

def is_dir_fd.match_23(+scrut: Result<&2, &2, M_io.Errno, Unit>, +st: List<&2, U32>) -> Bool:
  match scrut:
    case Done{_}:
      U32.is_eq(U32.and(M_sys.read_u32_le(st, {P.U64{0, 24} : P.U64}), S_IFMT()), S_IFDIR())
    case Fail{_}:
      {False{} : Bool}

def is_dir_fd(+fd: U32) -> Bool:
  +st = P.List.repeat(U32, {144 : U32}, {0 : U32})
  is_dir_fd.match_23(M_sys.fstat_fd(fd, st), st)

def open_child.if_26(cond: Bool, +fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Done{fd} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      _ = M_sys.close_fd(fd)
      {Fail{escape_err()} : Result<&2, &2, M_io.Errno, U32>}

def open_child.match_25(+scrut: Result<&2, &2, M_io.Errno, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match scrut:
    case Done{+fd}:
      open_child.if_26(is_regular_fd(fd), fd)
    case Fail{+e}:
      {Fail{e} : Result<&2, &2, M_io.Errno, U32>}

def open_child.if_24(cond: Bool, +dirfd: U32, +comp: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      open_child.match_25(openat_slice(dirfd, comp, U32.or(M_sys.O_RDONLY(), M_sys.O_NOFOLLOW())))
    case False{}:
      openat_slice(dirfd, comp, U32.or(U32.or(M_sys.O_RDONLY(), M_sys.O_DIRECTORY()), M_sys.O_NOFOLLOW()))

def open_child(+dirfd: U32, +comp: List<&2, U32>, +final_is_file: Bool) -> Result<&2, &2, M_io.Errno, U32>:
  open_child.if_24(final_is_file, dirfd, comp)

def same_inode.match_28(+scrut: Result<&2, &2, M_io.Errno, Unit>, +sa: List<&2, U32>, +sb: List<&2, U32>) -> Bool:
  match scrut:
    case Done{_}:
      (P.U64.is_eq(M_sys.read_u64_le(sa, {P.U64{0, 0} : P.U64}), M_sys.read_u64_le(sb, {P.U64{0, 0} : P.U64})) && P.U64.is_eq(M_sys.read_u64_le(sa, {P.U64{0, 8} : P.U64}), M_sys.read_u64_le(sb, {P.U64{0, 8} : P.U64})))
    case Fail{_}:
      {False{} : Bool}

def same_inode.match_27(+scrut: Result<&2, &2, M_io.Errno, Unit>, +b: U32, +sb: List<&2, U32>, +sa: List<&2, U32>) -> Bool:
  match scrut:
    case Done{_}:
      same_inode.match_28(M_sys.fstat_fd(b, sb), sa, sb)
    case Fail{_}:
      {False{} : Bool}

def same_inode(+a: U32, +b: U32) -> Bool:
  +sa = P.List.repeat(U32, {144 : U32}, {0 : U32})
  +sb = P.List.repeat(U32, {144 : U32}, {0 : U32})
  same_inode.match_27(M_sys.fstat_fd(a, sa), b, sb, sa)

def close_if_owned.if_29(cond: Bool, +fd: U32) -> Unit:
  match cond:
    case True{}:
      M_sys.close_fd(fd)
    case False{}:
      Unit{}

def close_if_owned(+fd: U32, +root_fd: U32) -> Unit:
  close_if_owned.if_29(U32.is_ne(fd, root_fd), fd)

def walk_beneath.while_exit_31(+idx: P.U64, +ncomp: P.U64, +path: List<&2, U32>, +cur: U32, +root_fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  {Done{cur} : Result<&2, &2, M_io.Errno, U32>}

@unsafe def walk_beneath.match_32(+scrut: Result<&2, &2, M_io.Errno, U32>, +cur: U32, +root_fd: U32, +idx: P.U64, +ncomp: P.U64, +_fuel_30: Nat, +path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match scrut:
    case Done{+nfd}:
      _ = close_if_owned(cur, root_fd)
      +cur = nfd
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      walk_beneath.while_30(_fuel_30, P.U64.is_lt(idx, ncomp), idx, ncomp, path, cur, root_fd)
    case Fail{+e}:
      _ = close_if_owned(cur, root_fd)
      {Fail{e} : Result<&2, &2, M_io.Errno, U32>}

@unsafe def walk_beneath.while_30(_fuel_30: Nat, _cond: Bool, +idx: P.U64, +ncomp: P.U64, +path: List<&2, U32>, +cur: U32, +root_fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match _fuel_30 _cond:
    case 0n _:
      walk_beneath.while_exit_31(idx, ncomp, path, cur, root_fd)
    case 1n+_ False{}:
      walk_beneath.while_exit_31(idx, ncomp, path, cur, root_fd)
    case 1n+_fuel_30 True{}:
      +comp = nth_component(path, idx)
      +res = open_child(cur, comp, P.U64.is_eq(P.U64.add(idx, {P.U64{0, 1} : P.U64}), ncomp))
      walk_beneath.match_32(res, cur, root_fd, idx, ncomp, _fuel_30, path)

def walk_beneath(+root_fd: U32, +path: List<&2, U32>, +ncomp: P.U64) -> Result<&2, &2, M_io.Errno, U32>:
  +cur = root_fd
  +idx = {P.U64{0, 0} : P.U64}
  walk_beneath.while_30(U32.to_nat(65536), P.U64.is_lt(idx, ncomp), idx, ncomp, path, cur, root_fd)

def open_root_dir.if_37(cond: Bool, +fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Done{fd} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      _ = M_sys.close_fd(fd)
      {Fail{{M_io.Errno{M_sys.EINVAL_CODE()} : M_io.Errno}} : Result<&2, &2, M_io.Errno, U32>}

def open_root_dir.match_36(+scrut: Result<&2, &2, M_io.Errno, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match scrut:
    case Done{+fd}:
      open_root_dir.if_37(is_dir_fd(fd), fd)
    case Fail{+e}:
      {Fail{e} : Result<&2, &2, M_io.Errno, U32>}

def open_root_dir.while_exit_35(+i: P.U64, +path: List<&2, U32>, +buf: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  +buf = P.List.set_at(U32, buf, U32.to_nat(P.U64.to_u32(P.U64.from_u32(P.List.len_u32(U32, path)))), {0 : U32})
  +z = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, buf, P.U64.to_u32(P.U64.add(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 1} : P.U64}))))
  open_root_dir.match_36(M_sys.openat_nul(M_sys.AT_FDCWD(), z, U32.or(M_sys.O_RDONLY(), M_sys.O_DIRECTORY())))

def open_root_dir.while_34(_fuel_34: Nat, _cond: Bool, +i: P.U64, +path: List<&2, U32>, +buf: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match _fuel_34 _cond:
    case 0n _:
      open_root_dir.while_exit_35(i, path, buf)
    case 1n+_ False{}:
      open_root_dir.while_exit_35(i, path, buf)
    case 1n+_fuel_34 True{}:
      +buf = P.List.set_at(U32, buf, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(path, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      open_root_dir.while_34(_fuel_34, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, buf)

def open_root_dir.if_33(cond: Bool, +path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Fail{{M_io.Errno{M_sys.ENAMETOOLONG_CODE()} : M_io.Errno}} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      +buf = P.List.repeat(U32, {4096 : U32}, {0 : U32})
      +i = {P.U64{0, 0} : P.U64}
      open_root_dir.while_34(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, path))), i, path, buf)

def open_root_dir(+path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  open_root_dir.if_33((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 0} : P.U64}) || P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, path)), MAX_PATH_LEN())), path)

def walk_absolute.while_exit_40(+idx: P.U64, +ncomp: P.U64, +path: List<&2, U32>, +cur: U32, +matched: Bool, +root_fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  _ = M_sys.close_fd(cur)
  {Fail{escape_err()} : Result<&2, &2, M_io.Errno, U32>}

def walk_absolute.if_43(cond: Bool, +nfd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Done{nfd} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      _ = M_sys.close_fd(nfd)
      {Fail{escape_err()} : Result<&2, &2, M_io.Errno, U32>}

@unsafe def walk_absolute.if_44(cond: Bool, +matched: Bool, +idx: P.U64, +ncomp: P.U64, +_fuel_39: Nat, +path: List<&2, U32>, +cur: U32, +root_fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      +matched = {True{} : Bool}
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      walk_absolute.while_39(_fuel_39, P.U64.is_lt(idx, ncomp), idx, ncomp, path, cur, matched, root_fd)
    case False{}:
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      walk_absolute.while_39(_fuel_39, P.U64.is_lt(idx, ncomp), idx, ncomp, path, cur, matched, root_fd)

def walk_absolute.if_42(cond: Bool, +matched: Bool, +nfd: U32, +cur: U32, +root_fd: U32, +idx: P.U64, +ncomp: P.U64, +_fuel_39: Nat, +path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      walk_absolute.if_43(matched, nfd)
    case False{}:
      +cur = nfd
      walk_absolute.if_44((Bool.not(matched) && same_inode(cur, root_fd)), matched, idx, ncomp, _fuel_39, path, cur, root_fd)

def walk_absolute.match_41(+scrut: Result<&2, &2, M_io.Errno, U32>, +cur: U32, +is_last: Bool, +matched: Bool, +root_fd: U32, +idx: P.U64, +ncomp: P.U64, +_fuel_39: Nat, +path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match scrut:
    case Done{+nfd}:
      _ = M_sys.close_fd(cur)
      walk_absolute.if_42(is_last, matched, nfd, cur, root_fd, idx, ncomp, _fuel_39, path)
    case Fail{+e}:
      _ = M_sys.close_fd(cur)
      {Fail{e} : Result<&2, &2, M_io.Errno, U32>}

@unsafe def walk_absolute.while_39(_fuel_39: Nat, _cond: Bool, +idx: P.U64, +ncomp: P.U64, +path: List<&2, U32>, +cur: U32, +matched: Bool, +root_fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match _fuel_39 _cond:
    case 0n _:
      walk_absolute.while_exit_40(idx, ncomp, path, cur, matched, root_fd)
    case 1n+_ False{}:
      walk_absolute.while_exit_40(idx, ncomp, path, cur, matched, root_fd)
    case 1n+_fuel_39 True{}:
      +comp = nth_component(path, idx)
      +is_last = P.U64.is_eq(P.U64.add(idx, {P.U64{0, 1} : P.U64}), ncomp)
      walk_absolute.match_41(open_child(cur, comp, is_last), cur, is_last, matched, root_fd, idx, ncomp, _fuel_39, path)

def walk_absolute.match_38(+scrut: Result<&2, &2, M_io.Errno, U32>, +root_fd: U32, +ncomp: P.U64, +path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match scrut:
    case Done{+fd}:
      +cur = fd
      +matched = same_inode(cur, root_fd)
      +idx = {P.U64{0, 0} : P.U64}
      walk_absolute.while_39(U32.to_nat(65536), P.U64.is_lt(idx, ncomp), idx, ncomp, path, cur, matched, root_fd)
    case Fail{+e}:
      {Fail{e} : Result<&2, &2, M_io.Errno, U32>}

def walk_absolute(+root_fd: U32, +path: List<&2, U32>, +ncomp: P.U64) -> Result<&2, &2, M_io.Errno, U32>:
  +root_slash = {Con{{47 : U32}, {Nil{} : List<&2, U32>}} : List<&2, U32>}
  walk_absolute.match_38(open_root_dir(root_slash), root_fd, ncomp, path)

def open_beneath_fd.if_46(cond: Bool, +root_fd: U32, +path: List<&2, U32>, +ncomp: P.U64) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Fail{escape_err()} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      walk_beneath(root_fd, path, ncomp)

def open_beneath_fd.if_45(cond: Bool, +path: List<&2, U32>, +root_fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Fail{escape_err()} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      +ncomp = count_components(path)
      open_beneath_fd.if_46(P.U64.is_eq(ncomp, {P.U64{0, 0} : P.U64}), root_fd, path, ncomp)

def open_beneath_fd(+root_fd: U32, +path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  open_beneath_fd.if_45(Bool.not(path_confined_syntax(path)), path, root_fd)

def open_asset_fd.if_49(cond: Bool, +root_fd: U32, +path: List<&2, U32>, +ncomp: P.U64) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      walk_absolute(root_fd, path, ncomp)
    case False{}:
      walk_beneath(root_fd, path, ncomp)

def open_asset_fd.if_48(cond: Bool, +path: List<&2, U32>, +root_fd: U32, +ncomp: P.U64) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Fail{escape_err()} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      open_asset_fd.if_49(U32.is_eq(P.List.get_u32(path, {0 : U32}), {47 : U32}), root_fd, path, ncomp)

def open_asset_fd.if_47(cond: Bool, +path: List<&2, U32>, +root_fd: U32) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      {Fail{escape_err()} : Result<&2, &2, M_io.Errno, U32>}
    case False{}:
      +ncomp = count_components(path)
      open_asset_fd.if_48(P.U64.is_eq(ncomp, {P.U64{0, 0} : P.U64}), path, root_fd, ncomp)

def open_asset_fd(+root_fd: U32, +path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  open_asset_fd.if_47(Bool.not(path_confined_syntax(path)), path, root_fd)

def open_asset_root.if_50(cond: Bool, +asset_root: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  match cond:
    case True{}:
      open_root_dir({Con{{46 : U32}, {Nil{} : List<&2, U32>}} : List<&2, U32>})
    case False{}:
      open_root_dir(asset_root)

def open_asset_root(+asset_root: List<&2, U32>) -> Result<&2, &2, M_io.Errno, U32>:
  open_asset_root.if_50(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, asset_root)), {P.U64{0, 0} : P.U64}), asset_root)

def asset_file_size.if_53(cond: Bool, +sz: P.U64) -> Result<&2, &2, M_io.Errno, P.U64>:
  match cond:
    case True{}:
      {Fail{escape_err()} : Result<&2, &2, M_io.Errno, P.U64>}
    case False{}:
      {Done{sz} : Result<&2, &2, M_io.Errno, P.U64>}

def asset_file_size.match_52(+scrut: Result<&2, &2, M_io.Errno, Unit>, +st: List<&2, U32>) -> Result<&2, &2, M_io.Errno, P.U64>:
  match scrut:
    case Done{_}:
      +sz = M_sys.read_u64_le(st, {P.U64{0, 48} : P.U64})
      asset_file_size.if_53(P.I64.is_lt(P.I64.from_u64(sz), {P.I64{0, 0} : P.I64}), sz)
    case Fail{+e}:
      {Fail{e} : Result<&2, &2, M_io.Errno, P.U64>}

def asset_file_size.match_51(+scrut: Result<&2, &2, M_io.Errno, U32>) -> Result<&2, &2, M_io.Errno, P.U64>:
  match scrut:
    case Done{+fd}:
      +st = P.List.repeat(U32, {144 : U32}, {0 : U32})
      +r = M_sys.fstat_fd(fd, st)
      _ = M_sys.close_fd(fd)
      asset_file_size.match_52(r, st)
    case Fail{+e}:
      {Fail{e} : Result<&2, &2, M_io.Errno, P.U64>}

def asset_file_size(+root_fd: U32, +path: List<&2, U32>) -> Result<&2, &2, M_io.Errno, P.U64>:
  asset_file_size.match_51(open_asset_fd(root_fd, path))

def read_fd_pread.while_exit_55(+rest: List<&2, U32>, +fd: U32, +total: P.U64) -> Result<&2, &2, M_io.Errno, P.U64>:
  {Done{total} : Result<&2, &2, M_io.Errno, P.U64>}

@unsafe def read_fd_pread.if_57(cond: Bool, +total: P.U64, +count: P.U64, +rest: List<&2, U32>, +_fuel_54: Nat, +fd: U32) -> Result<&2, &2, M_io.Errno, P.U64>:
  match cond:
    case True{}:
      {Done{total} : Result<&2, &2, M_io.Errno, P.U64>}
    case False{}:
      +total = P.U64.add(total, count)
      +rest = P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, rest, P.U64.to_u32(count)))
      read_fd_pread.while_54(_fuel_54, P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, rest)), {P.U64{0, 0} : P.U64}), rest, fd, total)

@unsafe def read_fd_pread.if_58(cond: Bool, +_fuel_54: Nat, +rest: List<&2, U32>, +fd: U32, +total: P.U64, +err: M_io.Errno) -> Result<&2, &2, M_io.Errno, P.U64>:
  match cond:
    case True{}:
      read_fd_pread.while_54(_fuel_54, P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, rest)), {P.U64{0, 0} : P.U64}), rest, fd, total)
    case False{}:
      {Fail{err} : Result<&2, &2, M_io.Errno, P.U64>}

def read_fd_pread.match_56(+scrut: Result<&2, &2, M_io.Errno, P.U64>, +rest: List<&2, U32>, +total: P.U64, +_fuel_54: Nat, +fd: U32) -> Result<&2, &2, M_io.Errno, P.U64>:
  match scrut:
    case Done{+count}:
      read_fd_pread.if_57((P.U64.is_eq(count, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(count, P.U64.from_u32(P.List.len_u32(U32, rest)))), total, count, rest, _fuel_54, fd)
    case Fail{+err}:
      read_fd_pread.if_58(P.I32.is_eq(M_io.Errno.get_code(err), M_sys.EINTR_CODE()), _fuel_54, rest, fd, total, err)

@unsafe def read_fd_pread.while_54(_fuel_54: Nat, _cond: Bool, +rest: List<&2, U32>, +fd: U32, +total: P.U64) -> Result<&2, &2, M_io.Errno, P.U64>:
  match _fuel_54 _cond:
    case 0n _:
      read_fd_pread.while_exit_55(rest, fd, total)
    case 1n+_ False{}:
      read_fd_pread.while_exit_55(rest, fd, total)
    case 1n+_fuel_54 True{}:
      read_fd_pread.match_56(M_sys.pread_at(fd, rest, total), rest, total, _fuel_54, fd)

def read_fd_pread(+fd: U32, +out: List<&2, U32>) -> Result<&2, &2, M_io.Errno, P.U64>:
  +total = {P.U64{0, 0} : P.U64}
  +rest = out
  read_fd_pread.while_54(U32.to_nat(65536), P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, rest)), {P.U64{0, 0} : P.U64}), rest, fd, total)

def read_asset_into.match_59(+scrut: Result<&2, &2, M_io.Errno, U32>, +out: List<&2, U32>) -> Result<&2, &2, M_io.Errno, P.U64>:
  match scrut:
    case Done{+fd}:
      +r = read_fd_pread(fd, out)
      _ = M_sys.close_fd(fd)
      r
    case Fail{+e}:
      {Fail{e} : Result<&2, &2, M_io.Errno, P.U64>}

def read_asset_into(+root_fd: U32, +path: List<&2, U32>, +out: List<&2, U32>) -> Result<&2, &2, M_io.Errno, P.U64>:
  read_asset_into.match_59(open_asset_fd(root_fd, path), out)

def close_file(+fd: U32) -> Unit:
  M_sys.close_fd(fd)

def read_file.match_60(+scrut: Result<&2, &2, M_io.Errno, U32>, +path: List<&2, U32>, +out: List<&2, U32>) -> Result<&2, &2, M_io.Errno, P.U64>:
  match scrut:
    case Done{+root}:
      +r = read_asset_into(root, path, out)
      _ = M_sys.close_fd(root)
      r
    case Fail{+e}:
      {Fail{e} : Result<&2, &2, M_io.Errno, P.U64>}

def read_file(+path: List<&2, U32>, +out: List<&2, U32>) -> Result<&2, &2, M_io.Errno, P.U64>:
  read_file.match_60(open_asset_root({{Nil{} : List<&2, U32>} : List<&2, U32>}), path, out)

def prefix_has_root_inode.while_exit_64(+idx: P.U64, +ncomp: P.U64, +path: List<&2, U32>, +cur: U32, +root_fd: U32) -> Bool:
  _ = M_sys.close_fd(cur)
  {False{} : Bool}

@unsafe def prefix_has_root_inode.if_66(cond: Bool, +cur: U32, +idx: P.U64, +ncomp: P.U64, +_fuel_63: Nat, +path: List<&2, U32>, +root_fd: U32) -> Bool:
  match cond:
    case True{}:
      _ = M_sys.close_fd(cur)
      {True{} : Bool}
    case False{}:
      +idx = P.U64.add(idx, {P.U64{0, 1} : P.U64})
      prefix_has_root_inode.while_63(_fuel_63, P.U64.is_lt(idx, ncomp), idx, ncomp, path, cur, root_fd)

def prefix_has_root_inode.match_65(+scrut: Result<&2, &2, M_io.Errno, U32>, +cur: U32, +root_fd: U32, +idx: P.U64, +ncomp: P.U64, +_fuel_63: Nat, +path: List<&2, U32>) -> Bool:
  match scrut:
    case Done{+nfd}:
      _ = M_sys.close_fd(cur)
      +cur = nfd
      prefix_has_root_inode.if_66(same_inode(cur, root_fd), cur, idx, ncomp, _fuel_63, path, root_fd)
    case Fail{_}:
      _ = M_sys.close_fd(cur)
      {False{} : Bool}

@unsafe def prefix_has_root_inode.while_63(_fuel_63: Nat, _cond: Bool, +idx: P.U64, +ncomp: P.U64, +path: List<&2, U32>, +cur: U32, +root_fd: U32) -> Bool:
  match _fuel_63 _cond:
    case 0n _:
      prefix_has_root_inode.while_exit_64(idx, ncomp, path, cur, root_fd)
    case 1n+_ False{}:
      prefix_has_root_inode.while_exit_64(idx, ncomp, path, cur, root_fd)
    case 1n+_fuel_63 True{}:
      +comp = nth_component(path, idx)
      prefix_has_root_inode.match_65(openat_slice(cur, comp, U32.or(U32.or(M_sys.O_RDONLY(), M_sys.O_DIRECTORY()), M_sys.O_NOFOLLOW())), cur, root_fd, idx, ncomp, _fuel_63, path)

def prefix_has_root_inode.if_62(cond: Bool, +cur: U32, +path: List<&2, U32>, +root_fd: U32) -> Bool:
  match cond:
    case True{}:
      _ = M_sys.close_fd(cur)
      {True{} : Bool}
    case False{}:
      +ncomp = count_components(path)
      +idx = {P.U64{0, 0} : P.U64}
      prefix_has_root_inode.while_63(U32.to_nat(65536), P.U64.is_lt(idx, ncomp), idx, ncomp, path, cur, root_fd)

def prefix_has_root_inode.match_61(+scrut: Result<&2, &2, M_io.Errno, U32>, +root_fd: U32, +path: List<&2, U32>) -> Bool:
  match scrut:
    case Done{+fd}:
      +cur = fd
      prefix_has_root_inode.if_62(same_inode(cur, root_fd), cur, path, root_fd)
    case Fail{_}:
      {False{} : Bool}

def prefix_has_root_inode(+root_fd: U32, +path: List<&2, U32>) -> Bool:
  +root_slash = {Con{{47 : U32}, {Nil{} : List<&2, U32>}} : List<&2, U32>}
  prefix_has_root_inode.match_61(open_root_dir(root_slash), root_fd, path)

def path_beneath_root.if_68(cond: Bool, +root_fd: U32, +path: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      prefix_has_root_inode(root_fd, path)

def path_beneath_root.if_67(cond: Bool, +path: List<&2, U32>, +root_fd: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      path_beneath_root.if_68(U32.is_ne(P.List.get_u32(path, {0 : U32}), {47 : U32}), root_fd, path)

def path_beneath_root(+root_fd: U32, +path: List<&2, U32>) -> Bool:
  path_beneath_root.if_67(Bool.not(path_confined_syntax(path)), path, root_fd)
