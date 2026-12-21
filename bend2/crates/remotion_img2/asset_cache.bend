import Base
import ../../rt/prim.bend as P

type CacheStats is Data:
  CacheStats{hits: P.U64, misses: P.U64, evictions: P.U64, bytes_used: P.U64, puts: P.U64, gets: P.U64, ok: Bool}

def CacheStats.get_hits(s: CacheStats) -> P.U64:
  match s:
    case CacheStats{hits, _, _, _, _, _, _}:
      hits

def CacheStats.get_misses(s: CacheStats) -> P.U64:
  match s:
    case CacheStats{_, misses, _, _, _, _, _}:
      misses

def CacheStats.get_evictions(s: CacheStats) -> P.U64:
  match s:
    case CacheStats{_, _, evictions, _, _, _, _}:
      evictions

def CacheStats.get_bytes_used(s: CacheStats) -> P.U64:
  match s:
    case CacheStats{_, _, _, bytes_used, _, _, _}:
      bytes_used

def CacheStats.get_puts(s: CacheStats) -> P.U64:
  match s:
    case CacheStats{_, _, _, _, puts, _, _}:
      puts

def CacheStats.get_gets(s: CacheStats) -> P.U64:
  match s:
    case CacheStats{_, _, _, _, _, gets, _}:
      gets

def CacheStats.get_ok(s: CacheStats) -> Bool:
  match s:
    case CacheStats{_, _, _, _, _, _, ok}:
      ok

def STATS_LEN() -> P.U64:
  {P.U64{0, 8} : P.U64}

def cache_dims_ok(+len: P.U64, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> Bool:
  (((((P.U64.is_gt(len, {P.U64{0, 0} : P.U64}) && P.U64.is_ge(P.U64.from_u32(P.List.len_u32(P.U64, bytes)), len)) && P.U64.is_ge(P.U64.from_u32(P.List.len_u32(P.U64, ticks)), len)) && P.U64.is_ge(P.U64.from_u32(P.List.len_u32(U32, used)), len)) && P.U64.is_ge(P.U64.from_u32(P.List.len_u32(P.U64, offs)), len)) && P.U64.is_ge(P.U64.from_u32(P.List.len_u32(P.U64, stats)), STATS_LEN()))

def cache_init.while_exit_5(+s: P.U64, +stats: List<&2, P.U64>) -> Bool:
  {True{} : Bool}

def cache_init.while_4(_fuel_4: Nat, _cond: Bool, +s: P.U64, +stats: List<&2, P.U64>) -> Bool:
  match _fuel_4 _cond:
    case 0n _:
      cache_init.while_exit_5(s, stats)
    case 1n+_ False{}:
      cache_init.while_exit_5(s, stats)
    case 1n+_fuel_4 True{}:
      +stats = P.List.set_at(P.U64, stats, U32.to_nat(P.U64.to_u32(s)), {P.U64{0, 0} : P.U64})
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      cache_init.while_4(_fuel_4, P.U64.is_lt(s, STATS_LEN()), s, stats)

def cache_init.while_exit_3(+i: P.U64, +n: P.U64, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> Bool:
  +s = {P.U64{0, 0} : P.U64}
  cache_init.while_4(U32.to_nat(65536), P.U64.is_lt(s, STATS_LEN()), s, stats)

def cache_init.while_2(_fuel_2: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> Bool:
  match _fuel_2 _cond:
    case 0n _:
      cache_init.while_exit_3(i, n, keys, bytes, ticks, used, offs, stats)
    case 1n+_ False{}:
      cache_init.while_exit_3(i, n, keys, bytes, ticks, used, offs, stats)
    case 1n+_fuel_2 True{}:
      +keys = P.List.set_at(P.U64, keys, U32.to_nat(P.U64.to_u32(i)), {P.U64{0, 0} : P.U64})
      +bytes = P.List.set_at(P.U64, bytes, U32.to_nat(P.U64.to_u32(i)), {P.U64{0, 0} : P.U64})
      +ticks = P.List.set_at(P.U64, ticks, U32.to_nat(P.U64.to_u32(i)), {P.U64{0, 0} : P.U64})
      +used = P.List.set_at(U32, used, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +offs = P.List.set_at(P.U64, offs, U32.to_nat(P.U64.to_u32(i)), {P.U64{0, 0} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      cache_init.while_2(_fuel_2, P.U64.is_lt(i, n), i, n, keys, bytes, ticks, used, offs, stats)

def cache_init.if_1(cond: Bool, +n: P.U64, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      cache_init.while_2(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, keys, bytes, ticks, used, offs, stats)

def cache_init(+keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(P.U64, keys))
  cache_init.if_1((((((P.U64.is_eq(n, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, bytes)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, ticks)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, used)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, offs)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, stats)), STATS_LEN())), n, keys, bytes, ticks, used, offs, stats)

def cache_get.while_exit_8(+i: P.U64, +n: P.U64, +used: List<&2, U32>, +keys: List<&2, P.U64>, +key: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +stats: List<&2, P.U64>) -> P.I64:
  +stats = P.List.set_at(P.U64, stats, U32.to_nat({1 : U32}), P.U64.add(P.List.get_u64(stats, {1 : U32}), {P.U64{0, 1} : P.U64}))
  {P.I64{4294967295, 4294967295} : P.I64}

@unsafe def cache_get.if_9(cond: Bool, +ticks: List<&2, P.U64>, +i: P.U64, +now_tick: P.U64, +stats: List<&2, P.U64>, +n: P.U64, +_fuel_7: Nat, +used: List<&2, U32>, +keys: List<&2, P.U64>, +key: P.U64) -> P.I64:
  match cond:
    case True{}:
      +ticks = P.List.set_at(P.U64, ticks, U32.to_nat(P.U64.to_u32(i)), now_tick)
      +stats = P.List.set_at(P.U64, stats, U32.to_nat({0 : U32}), P.U64.add(P.List.get_u64(stats, {0 : U32}), {P.U64{0, 1} : P.U64}))
      P.I64.from_u64(i)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      cache_get.while_7(_fuel_7, P.U64.is_lt(i, n), i, n, used, keys, key, ticks, now_tick, stats)

@unsafe def cache_get.while_7(_fuel_7: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +used: List<&2, U32>, +keys: List<&2, P.U64>, +key: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +stats: List<&2, P.U64>) -> P.I64:
  match _fuel_7 _cond:
    case 0n _:
      cache_get.while_exit_8(i, n, used, keys, key, ticks, now_tick, stats)
    case 1n+_ False{}:
      cache_get.while_exit_8(i, n, used, keys, key, ticks, now_tick, stats)
    case 1n+_fuel_7 True{}:
      cache_get.if_9((U32.is_ne(P.List.get_u32(used, P.U64.to_u32(i)), {0 : U32}) && P.U64.is_eq(P.List.get_u64(keys, P.U64.to_u32(i)), key)), ticks, i, now_tick, stats, n, _fuel_7, used, keys, key)

def cache_get.if_6(cond: Bool, +stats: List<&2, P.U64>, +n: P.U64, +used: List<&2, U32>, +keys: List<&2, P.U64>, +key: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      +stats = P.List.set_at(P.U64, stats, U32.to_nat({5 : U32}), P.U64.add(P.List.get_u64(stats, {5 : U32}), {P.U64{0, 1} : P.U64}))
      +i = {P.U64{0, 0} : P.U64}
      cache_get.while_7(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, used, keys, key, ticks, now_tick, stats)

def cache_get(+keys: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +stats: List<&2, P.U64>, +key: P.U64, +now_tick: P.U64) -> P.I64:
  +n = P.U64.from_u32(P.List.len_u32(P.U64, keys))
  cache_get.if_6((((P.U64.is_eq(n, {P.U64{0, 0} : P.U64}) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, ticks)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, used)), n)) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, stats)), STATS_LEN())), stats, n, used, keys, key, ticks, now_tick)

def evict_lru.if_13(cond: Bool, +stats: List<&2, P.U64>, +old: P.U64, +best: P.I64) -> P.I64:
  match cond:
    case True{}:
      +stats = P.List.set_at(P.U64, stats, U32.to_nat({3 : U32}), P.U64.sub(P.List.get_u64(stats, {3 : U32}), old))
      +stats = P.List.set_at(P.U64, stats, U32.to_nat({2 : U32}), P.U64.add(P.List.get_u64(stats, {2 : U32}), {P.U64{0, 1} : P.U64}))
      best
    case False{}:
      +stats = P.List.set_at(P.U64, stats, U32.to_nat({3 : U32}), {P.U64{0, 0} : P.U64})
      +stats = P.List.set_at(P.U64, stats, U32.to_nat({2 : U32}), P.U64.add(P.List.get_u64(stats, {2 : U32}), {P.U64{0, 1} : P.U64}))
      best

def evict_lru.if_12(cond: Bool, +best: P.I64, +bytes: List<&2, P.U64>, +used: List<&2, U32>, +ticks: List<&2, P.U64>, +offs: List<&2, P.U64>, +keys: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      +b = P.I64.to_u64(best)
      +old = P.List.get_u64(bytes, P.U64.to_u32(b))
      +used = P.List.set_at(U32, used, U32.to_nat(P.U64.to_u32(b)), {0 : U32})
      +bytes = P.List.set_at(P.U64, bytes, U32.to_nat(P.U64.to_u32(b)), {P.U64{0, 0} : P.U64})
      +ticks = P.List.set_at(P.U64, ticks, U32.to_nat(P.U64.to_u32(b)), {P.U64{0, 0} : P.U64})
      +offs = P.List.set_at(P.U64, offs, U32.to_nat(P.U64.to_u32(b)), {P.U64{0, 0} : P.U64})
      +keys = P.List.set_at(P.U64, keys, U32.to_nat(P.U64.to_u32(b)), {P.U64{0, 0} : P.U64})
      evict_lru.if_13(P.U64.is_ge(P.List.get_u64(stats, {3 : U32}), old), stats, old, best)

def evict_lru.while_exit_11(+i: P.U64, +n: P.U64, +used: List<&2, U32>, +best: P.I64, +ticks: List<&2, P.U64>, +bytes: List<&2, P.U64>, +offs: List<&2, P.U64>, +keys: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  evict_lru.if_12(P.I64.is_lt(best, {P.I64{0, 0} : P.I64}), best, bytes, used, ticks, offs, keys, stats)

def evict_lru.if_15(cond: Bool, +ticks: List<&2, P.U64>, +i: P.U64, +best: P.I64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      P.U64.is_lt(P.List.get_u64(ticks, P.U64.to_u32(i)), P.List.get_u64(ticks, P.U64.to_u32(P.I64.to_u64(best))))

@unsafe def evict_lru.if_16(cond: Bool, +best: P.I64, +i: P.U64, +n: P.U64, +_fuel_10: Nat, +used: List<&2, U32>, +ticks: List<&2, P.U64>, +bytes: List<&2, P.U64>, +offs: List<&2, P.U64>, +keys: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match cond:
    case True{}:
      +best = P.I64.from_u64(i)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      evict_lru.while_10(_fuel_10, P.U64.is_lt(i, n), i, n, used, best, ticks, bytes, offs, keys, stats)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      evict_lru.while_10(_fuel_10, P.U64.is_lt(i, n), i, n, used, best, ticks, bytes, offs, keys, stats)

@unsafe def evict_lru.if_14(cond: Bool, +best: P.I64, +ticks: List<&2, P.U64>, +i: P.U64, +n: P.U64, +_fuel_10: Nat, +used: List<&2, U32>, +bytes: List<&2, P.U64>, +offs: List<&2, P.U64>, +keys: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match cond:
    case True{}:
      +take = evict_lru.if_15(P.I64.is_lt(best, {P.I64{0, 0} : P.I64}), ticks, i, best)
      evict_lru.if_16(take, best, i, n, _fuel_10, used, ticks, bytes, offs, keys, stats)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      evict_lru.while_10(_fuel_10, P.U64.is_lt(i, n), i, n, used, best, ticks, bytes, offs, keys, stats)

@unsafe def evict_lru.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +used: List<&2, U32>, +best: P.I64, +ticks: List<&2, P.U64>, +bytes: List<&2, P.U64>, +offs: List<&2, P.U64>, +keys: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match _fuel_10 _cond:
    case 0n _:
      evict_lru.while_exit_11(i, n, used, best, ticks, bytes, offs, keys, stats)
    case 1n+_ False{}:
      evict_lru.while_exit_11(i, n, used, best, ticks, bytes, offs, keys, stats)
    case 1n+_fuel_10 True{}:
      evict_lru.if_14(U32.is_ne(P.List.get_u32(used, P.U64.to_u32(i)), {0 : U32}), best, ticks, i, n, _fuel_10, used, bytes, offs, keys, stats)

def evict_lru(+keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  +n = P.U64.from_u32(P.List.len_u32(P.U64, keys))
  +best = {P.I64{4294967295, 4294967295} : P.I64}
  +i = {P.U64{0, 0} : P.U64}
  evict_lru.while_10(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, used, best, ticks, bytes, offs, keys, stats)

def remove_dup.while_exit_18(+i: P.U64, +n: P.U64, +used: List<&2, U32>, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  {P.I64{4294967295, 4294967295} : P.I64}

def remove_dup.if_20(cond: Bool, +stats: List<&2, P.U64>, +old: P.U64, +i: P.U64) -> P.I64:
  match cond:
    case True{}:
      +stats = P.List.set_at(P.U64, stats, U32.to_nat({3 : U32}), P.U64.sub(P.List.get_u64(stats, {3 : U32}), old))
      P.I64.from_u64(i)
    case False{}:
      +stats = P.List.set_at(P.U64, stats, U32.to_nat({3 : U32}), {P.U64{0, 0} : P.U64})
      P.I64.from_u64(i)

@unsafe def remove_dup.if_19(cond: Bool, +bytes: List<&2, P.U64>, +i: P.U64, +used: List<&2, U32>, +ticks: List<&2, P.U64>, +offs: List<&2, P.U64>, +keys: List<&2, P.U64>, +stats: List<&2, P.U64>, +n: P.U64, +_fuel_17: Nat, +key: P.U64) -> P.I64:
  match cond:
    case True{}:
      +old = P.List.get_u64(bytes, P.U64.to_u32(i))
      +used = P.List.set_at(U32, used, U32.to_nat(P.U64.to_u32(i)), {0 : U32})
      +bytes = P.List.set_at(P.U64, bytes, U32.to_nat(P.U64.to_u32(i)), {P.U64{0, 0} : P.U64})
      +ticks = P.List.set_at(P.U64, ticks, U32.to_nat(P.U64.to_u32(i)), {P.U64{0, 0} : P.U64})
      +offs = P.List.set_at(P.U64, offs, U32.to_nat(P.U64.to_u32(i)), {P.U64{0, 0} : P.U64})
      +keys = P.List.set_at(P.U64, keys, U32.to_nat(P.U64.to_u32(i)), {P.U64{0, 0} : P.U64})
      remove_dup.if_20(P.U64.is_ge(P.List.get_u64(stats, {3 : U32}), old), stats, old, i)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      remove_dup.while_17(_fuel_17, P.U64.is_lt(i, n), i, n, used, keys, key, bytes, ticks, offs, stats)

@unsafe def remove_dup.while_17(_fuel_17: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +used: List<&2, U32>, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match _fuel_17 _cond:
    case 0n _:
      remove_dup.while_exit_18(i, n, used, keys, key, bytes, ticks, offs, stats)
    case 1n+_ False{}:
      remove_dup.while_exit_18(i, n, used, keys, key, bytes, ticks, offs, stats)
    case 1n+_fuel_17 True{}:
      remove_dup.if_19((U32.is_ne(P.List.get_u32(used, P.U64.to_u32(i)), {0 : U32}) && P.U64.is_eq(P.List.get_u64(keys, P.U64.to_u32(i)), key)), bytes, i, used, ticks, offs, keys, stats, n, _fuel_17, key)

def remove_dup(+keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>, +key: P.U64) -> P.I64:
  +n = P.U64.from_u32(P.List.len_u32(P.U64, keys))
  +i = {P.U64{0, 0} : P.U64}
  remove_dup.while_17(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, used, keys, key, bytes, ticks, offs, stats)

def first_unused.while_exit_22(+i: P.U64, +n: P.U64, +used: List<&2, U32>) -> P.I64:
  {P.I64{4294967295, 4294967295} : P.I64}

@unsafe def first_unused.if_23(cond: Bool, +i: P.U64, +n: P.U64, +_fuel_21: Nat, +used: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u64(i)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      first_unused.while_21(_fuel_21, P.U64.is_lt(i, n), i, n, used)

@unsafe def first_unused.while_21(_fuel_21: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +used: List<&2, U32>) -> P.I64:
  match _fuel_21 _cond:
    case 0n _:
      first_unused.while_exit_22(i, n, used)
    case 1n+_ False{}:
      first_unused.while_exit_22(i, n, used)
    case 1n+_fuel_21 True{}:
      first_unused.if_23(U32.is_eq(P.List.get_u32(used, P.U64.to_u32(i)), {0 : U32}), i, n, _fuel_21, used)

def first_unused(+used: List<&2, U32>) -> P.I64:
  +n = P.U64.from_u32(P.List.len_u32(U32, used))
  +i = {P.U64{0, 0} : P.U64}
  first_unused.while_21(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, used)

def pool_copy_left.while_exit_26(+j: P.U64, +len: P.U64, +pool: List<&2, U32>, +dst: P.U64, +src: P.U64) -> Bool:
  {True{} : Bool}

def pool_copy_left.while_25(_fuel_25: Nat, _cond: Bool, +j: P.U64, +len: P.U64, +pool: List<&2, U32>, +dst: P.U64, +src: P.U64) -> Bool:
  match _fuel_25 _cond:
    case 0n _:
      pool_copy_left.while_exit_26(j, len, pool, dst, src)
    case 1n+_ False{}:
      pool_copy_left.while_exit_26(j, len, pool, dst, src)
    case 1n+_fuel_25 True{}:
      +pool = P.List.set_at(U32, pool, U32.to_nat(P.U64.to_u32(P.U64.add(dst, j))), P.List.get_u32(pool, P.U64.to_u32(P.U64.add(src, j))))
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      pool_copy_left.while_25(_fuel_25, P.U64.is_lt(j, len), j, len, pool, dst, src)

def pool_copy_left.if_24(cond: Bool, +len: P.U64, +pool: List<&2, U32>, +dst: P.U64, +src: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +j = {P.U64{0, 0} : P.U64}
      pool_copy_left.while_25(U32.to_nat(65536), P.U64.is_lt(j, len), j, len, pool, dst, src)

def pool_copy_left(+pool: List<&2, U32>, +dst: P.U64, +src: P.U64, +len: P.U64) -> Bool:
  pool_copy_left.if_24((((P.U64.is_gt(len, P.U64.from_u32(P.List.len_u32(U32, pool))) || P.U64.is_gt(dst, src)) || P.U64.is_gt(P.U64.add(dst, len), P.U64.from_u32(P.List.len_u32(U32, pool)))) || P.U64.is_gt(P.U64.add(src, len), P.U64.from_u32(P.List.len_u32(U32, pool)))), len, pool, dst, src)

def min_unprocessed.while_exit_28(+i: P.U64, +n: P.U64, +used: List<&2, U32>, +best: P.I64, +offs: List<&2, P.U64>) -> P.I64:
  best

def min_unprocessed.if_30(cond: Bool, +offs: List<&2, P.U64>, +i: P.U64, +best: P.I64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      P.U64.is_lt(P.List.get_u64(offs, P.U64.to_u32(i)), P.List.get_u64(offs, P.U64.to_u32(P.I64.to_u64(best))))

@unsafe def min_unprocessed.if_31(cond: Bool, +best: P.I64, +i: P.U64, +n: P.U64, +_fuel_27: Nat, +used: List<&2, U32>, +offs: List<&2, P.U64>) -> P.I64:
  match cond:
    case True{}:
      +best = P.I64.from_u64(i)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      min_unprocessed.while_27(_fuel_27, P.U64.is_lt(i, n), i, n, used, best, offs)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      min_unprocessed.while_27(_fuel_27, P.U64.is_lt(i, n), i, n, used, best, offs)

@unsafe def min_unprocessed.if_29(cond: Bool, +best: P.I64, +offs: List<&2, P.U64>, +i: P.U64, +n: P.U64, +_fuel_27: Nat, +used: List<&2, U32>) -> P.I64:
  match cond:
    case True{}:
      +take = min_unprocessed.if_30(P.I64.is_lt(best, {P.I64{0, 0} : P.I64}), offs, i, best)
      min_unprocessed.if_31(take, best, i, n, _fuel_27, used, offs)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      min_unprocessed.while_27(_fuel_27, P.U64.is_lt(i, n), i, n, used, best, offs)

@unsafe def min_unprocessed.while_27(_fuel_27: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +used: List<&2, U32>, +best: P.I64, +offs: List<&2, P.U64>) -> P.I64:
  match _fuel_27 _cond:
    case 0n _:
      min_unprocessed.while_exit_28(i, n, used, best, offs)
    case 1n+_ False{}:
      min_unprocessed.while_exit_28(i, n, used, best, offs)
    case 1n+_fuel_27 True{}:
      min_unprocessed.if_29(U32.is_eq(P.List.get_u32(used, P.U64.to_u32(i)), {1 : U32}), best, offs, i, n, _fuel_27, used)

def min_unprocessed(+used: List<&2, U32>, +offs: List<&2, P.U64>) -> P.I64:
  +n = P.U64.from_u32(P.List.len_u32(U32, used))
  +best = {P.I64{4294967295, 4294967295} : P.I64}
  +i = {P.U64{0, 0} : P.U64}
  min_unprocessed.while_27(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, used, best, offs)

def compact_pool.while_exit_35(+r: P.U64, +n: P.U64, +used: List<&2, U32>, +stats: List<&2, P.U64>, +write_pos: P.U64) -> Bool:
  +stats = P.List.set_at(P.U64, stats, U32.to_nat({3 : U32}), write_pos)
  {True{} : Bool}

@unsafe def compact_pool.if_36(cond: Bool, +used: List<&2, U32>, +r: P.U64, +n: P.U64, +_fuel_34: Nat, +stats: List<&2, P.U64>, +write_pos: P.U64) -> Bool:
  match cond:
    case True{}:
      +used = P.List.set_at(U32, used, U32.to_nat(P.U64.to_u32(r)), {1 : U32})
      +r = P.U64.add(r, {P.U64{0, 1} : P.U64})
      compact_pool.while_34(_fuel_34, P.U64.is_lt(r, n), r, n, used, stats, write_pos)
    case False{}:
      +r = P.U64.add(r, {P.U64{0, 1} : P.U64})
      compact_pool.while_34(_fuel_34, P.U64.is_lt(r, n), r, n, used, stats, write_pos)

@unsafe def compact_pool.while_34(_fuel_34: Nat, _cond: Bool, +r: P.U64, +n: P.U64, +used: List<&2, U32>, +stats: List<&2, P.U64>, +write_pos: P.U64) -> Bool:
  match _fuel_34 _cond:
    case 0n _:
      compact_pool.while_exit_35(r, n, used, stats, write_pos)
    case 1n+_ False{}:
      compact_pool.while_exit_35(r, n, used, stats, write_pos)
    case 1n+_fuel_34 True{}:
      compact_pool.if_36(U32.is_eq(P.List.get_u32(used, P.U64.to_u32(r)), {2 : U32}), used, r, n, _fuel_34, stats, write_pos)

def compact_pool.while_exit_33(+count: P.U64, +n: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +bytes: List<&2, P.U64>, +write_pos: P.U64, +pool: List<&2, U32>, +stats: List<&2, P.U64>) -> Bool:
  +r = {P.U64{0, 0} : P.U64}
  compact_pool.while_34(U32.to_nat(65536), P.U64.is_lt(r, n), r, n, used, stats, write_pos)

@unsafe def compact_pool.if_38(cond: Bool, +offs: List<&2, P.U64>, +b: P.U64, +write_pos: P.U64, +bytes: List<&2, P.U64>, +used: List<&2, U32>, +count: P.U64, +n: P.U64, +_fuel_32: Nat, +pool: List<&2, U32>, +stats: List<&2, P.U64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +offs = P.List.set_at(P.U64, offs, U32.to_nat(P.U64.to_u32(b)), write_pos)
      +write_pos = P.U64.add(write_pos, P.List.get_u64(bytes, P.U64.to_u32(b)))
      +used = P.List.set_at(U32, used, U32.to_nat(P.U64.to_u32(b)), {2 : U32})
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      compact_pool.while_32(_fuel_32, P.U64.is_lt(count, n), count, n, used, offs, bytes, write_pos, pool, stats)

def compact_pool.if_37(cond: Bool, +count: P.U64, +n: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +bytes: List<&2, P.U64>, +write_pos: P.U64, +pool: List<&2, U32>, +stats: List<&2, P.U64>, +best: P.I64, +_fuel_32: Nat) -> Bool:
  match cond:
    case True{}:
      compact_pool.while_exit_33(count, n, used, offs, bytes, write_pos, pool, stats)
    case False{}:
      +b = P.I64.to_u64(best)
      +src = P.List.get_u64(offs, P.U64.to_u32(b))
      +blen = P.List.get_u64(bytes, P.U64.to_u32(b))
      +dst = write_pos
      compact_pool.if_38((P.U64.is_ne(dst, src) && Bool.not(pool_copy_left(pool, dst, src, blen))), offs, b, write_pos, bytes, used, count, n, _fuel_32, pool, stats)

@unsafe def compact_pool.while_32(_fuel_32: Nat, _cond: Bool, +count: P.U64, +n: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +bytes: List<&2, P.U64>, +write_pos: P.U64, +pool: List<&2, U32>, +stats: List<&2, P.U64>) -> Bool:
  match _fuel_32 _cond:
    case 0n _:
      compact_pool.while_exit_33(count, n, used, offs, bytes, write_pos, pool, stats)
    case 1n+_ False{}:
      compact_pool.while_exit_33(count, n, used, offs, bytes, write_pos, pool, stats)
    case 1n+_fuel_32 True{}:
      +best = min_unprocessed(used, offs)
      compact_pool.if_37(P.I64.is_lt(best, {P.I64{0, 0} : P.I64}), count, n, used, offs, bytes, write_pos, pool, stats, best, _fuel_32)

def compact_pool(+bytes: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +pool: List<&2, U32>, +stats: List<&2, P.U64>) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(P.U64, bytes))
  +write_pos = {P.U64{0, 0} : P.U64}
  +count = {P.U64{0, 0} : P.U64}
  compact_pool.while_32(U32.to_nat(65536), P.U64.is_lt(count, n), count, n, used, offs, bytes, write_pos, pool, stats)

def make_room.while_exit_40(+stats: List<&2, P.U64>, +cap: P.U64, +len64: P.U64, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +evicted: P.U64, +n: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def make_room.if_42(cond: Bool, +stats: List<&2, P.U64>, +cap: P.U64, +len64: P.U64, +_fuel_39: Nat, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +evicted: P.U64, +n: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      make_room.while_39(_fuel_39, P.U64.is_gt(P.List.get_u64(stats, {3 : U32}), P.U64.sub(cap, len64)), stats, cap, len64, keys, bytes, ticks, used, offs, evicted, n)

def make_room.if_41(cond: Bool, +evicted: P.U64, +n: P.U64, +stats: List<&2, P.U64>, +cap: P.U64, +len64: P.U64, +_fuel_39: Nat, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +evicted = P.U64.add(evicted, {P.U64{0, 1} : P.U64})
      make_room.if_42(P.U64.is_gt(evicted, P.U64.add(n, {P.U64{0, 2} : P.U64})), stats, cap, len64, _fuel_39, keys, bytes, ticks, used, offs, evicted, n)

@unsafe def make_room.while_39(_fuel_39: Nat, _cond: Bool, +stats: List<&2, P.U64>, +cap: P.U64, +len64: P.U64, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +evicted: P.U64, +n: P.U64) -> Bool:
  match _fuel_39 _cond:
    case 0n _:
      make_room.while_exit_40(stats, cap, len64, keys, bytes, ticks, used, offs, evicted, n)
    case 1n+_ False{}:
      make_room.while_exit_40(stats, cap, len64, keys, bytes, ticks, used, offs, evicted, n)
    case 1n+_fuel_39 True{}:
      make_room.if_41(P.I64.is_lt(evict_lru(keys, bytes, ticks, used, offs, stats), {P.I64{0, 0} : P.I64}), evicted, n, stats, cap, len64, _fuel_39, keys, bytes, ticks, used, offs)

def make_room(+keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>, +cap: P.U64, +len64: P.U64) -> Bool:
  +n = P.U64.from_u32(P.List.len_u32(P.U64, keys))
  +evicted = {P.U64{0, 0} : P.U64}
  make_room.while_39(U32.to_nat(65536), P.U64.is_gt(P.List.get_u64(stats, {3 : U32}), P.U64.sub(cap, len64)), stats, cap, len64, keys, bytes, ticks, used, offs, evicted, n)

def cache_put.while_exit_50(+j: P.U64, +data: List<&2, U32>, +pool: List<&2, U32>, +write_pos: P.U64, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  +t = P.I64.to_u64(target)
  +keys = P.List.set_at(P.U64, keys, U32.to_nat(P.U64.to_u32(t)), key)
  +bytes = P.List.set_at(P.U64, bytes, U32.to_nat(P.U64.to_u32(t)), len64)
  +ticks = P.List.set_at(P.U64, ticks, U32.to_nat(P.U64.to_u32(t)), now_tick)
  +used = P.List.set_at(U32, used, U32.to_nat(P.U64.to_u32(t)), {1 : U32})
  +offs = P.List.set_at(P.U64, offs, U32.to_nat(P.U64.to_u32(t)), write_pos)
  +stats = P.List.set_at(P.U64, stats, U32.to_nat({3 : U32}), P.U64.add(P.List.get_u64(stats, {3 : U32}), len64))
  +stats = P.List.set_at(P.U64, stats, U32.to_nat({4 : U32}), P.U64.add(P.List.get_u64(stats, {4 : U32}), {P.U64{0, 1} : P.U64}))
  target

def cache_put.while_49(_fuel_49: Nat, _cond: Bool, +j: P.U64, +data: List<&2, U32>, +pool: List<&2, U32>, +write_pos: P.U64, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match _fuel_49 _cond:
    case 0n _:
      cache_put.while_exit_50(j, data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)
    case 1n+_ False{}:
      cache_put.while_exit_50(j, data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)
    case 1n+_fuel_49 True{}:
      +pool = P.List.set_at(U32, pool, U32.to_nat(P.U64.to_u32(P.U64.add(write_pos, j))), P.List.get_u32(data, P.U64.to_u32(j)))
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      cache_put.while_49(_fuel_49, P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(U32, data))), j, data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)

def cache_put.if_48(cond: Bool, +data: List<&2, U32>, +pool: List<&2, U32>, +write_pos: P.U64, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      +j = {P.U64{0, 0} : P.U64}
      cache_put.while_49(U32.to_nat(65536), P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(U32, data))), j, data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)

def cache_put.if_47(cond: Bool, +stats: List<&2, P.U64>, +data: List<&2, U32>, +pool: List<&2, U32>, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      +write_pos = P.List.get_u64(stats, {3 : U32})
      cache_put.if_48(P.U64.is_gt(P.U64.add(write_pos, P.U64.from_u32(P.List.len_u32(U32, data))), P.U64.from_u32(P.List.len_u32(U32, pool))), data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)

def cache_put.if_46(cond: Bool, +bytes: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +pool: List<&2, U32>, +stats: List<&2, P.U64>, +data: List<&2, U32>, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      cache_put.if_47(Bool.not(compact_pool(bytes, used, offs, pool, stats)), stats, data, pool, target, keys, key, bytes, len64, ticks, now_tick, used, offs)

def cache_put.while_exit_55(+j: P.U64, +data: List<&2, U32>, +pool: List<&2, U32>, +write_pos: P.U64, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  +t = P.I64.to_u64(target)
  +keys = P.List.set_at(P.U64, keys, U32.to_nat(P.U64.to_u32(t)), key)
  +bytes = P.List.set_at(P.U64, bytes, U32.to_nat(P.U64.to_u32(t)), len64)
  +ticks = P.List.set_at(P.U64, ticks, U32.to_nat(P.U64.to_u32(t)), now_tick)
  +used = P.List.set_at(U32, used, U32.to_nat(P.U64.to_u32(t)), {1 : U32})
  +offs = P.List.set_at(P.U64, offs, U32.to_nat(P.U64.to_u32(t)), write_pos)
  +stats = P.List.set_at(P.U64, stats, U32.to_nat({3 : U32}), P.U64.add(P.List.get_u64(stats, {3 : U32}), len64))
  +stats = P.List.set_at(P.U64, stats, U32.to_nat({4 : U32}), P.U64.add(P.List.get_u64(stats, {4 : U32}), {P.U64{0, 1} : P.U64}))
  target

def cache_put.while_54(_fuel_54: Nat, _cond: Bool, +j: P.U64, +data: List<&2, U32>, +pool: List<&2, U32>, +write_pos: P.U64, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match _fuel_54 _cond:
    case 0n _:
      cache_put.while_exit_55(j, data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)
    case 1n+_ False{}:
      cache_put.while_exit_55(j, data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)
    case 1n+_fuel_54 True{}:
      +pool = P.List.set_at(U32, pool, U32.to_nat(P.U64.to_u32(P.U64.add(write_pos, j))), P.List.get_u32(data, P.U64.to_u32(j)))
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      cache_put.while_54(_fuel_54, P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(U32, data))), j, data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)

def cache_put.if_53(cond: Bool, +data: List<&2, U32>, +pool: List<&2, U32>, +write_pos: P.U64, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      +j = {P.U64{0, 0} : P.U64}
      cache_put.while_54(U32.to_nat(65536), P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(U32, data))), j, data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)

def cache_put.if_52(cond: Bool, +stats: List<&2, P.U64>, +data: List<&2, U32>, +pool: List<&2, U32>, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +bytes: List<&2, P.U64>, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64, +used: List<&2, U32>, +offs: List<&2, P.U64>) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      +write_pos = P.List.get_u64(stats, {3 : U32})
      cache_put.if_53(P.U64.is_gt(P.U64.add(write_pos, P.U64.from_u32(P.List.len_u32(U32, data))), P.U64.from_u32(P.List.len_u32(U32, pool))), data, pool, write_pos, target, keys, key, bytes, len64, ticks, now_tick, used, offs, stats)

def cache_put.if_51(cond: Bool, +bytes: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +pool: List<&2, U32>, +stats: List<&2, P.U64>, +data: List<&2, U32>, +target: P.I64, +keys: List<&2, P.U64>, +key: P.U64, +len64: P.U64, +ticks: List<&2, P.U64>, +now_tick: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      cache_put.if_52(Bool.not(compact_pool(bytes, used, offs, pool, stats)), stats, data, pool, target, keys, key, bytes, len64, ticks, now_tick, used, offs)

def cache_put.if_45(cond: Bool, +target: P.I64, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>, +cap: P.U64, +len64: P.U64, +pool: List<&2, U32>, +data: List<&2, U32>, +key: P.U64, +now_tick: P.U64) -> P.I64:
  match cond:
    case True{}:
      +target = evict_lru(keys, bytes, ticks, used, offs, stats)
      cache_put.if_46((P.I64.is_lt(target, {P.I64{0, 0} : P.I64}) || Bool.not(make_room(keys, bytes, ticks, used, offs, stats, cap, len64))), bytes, used, offs, pool, stats, data, target, keys, key, len64, ticks, now_tick)
    case False{}:
      cache_put.if_51((P.I64.is_lt(target, {P.I64{0, 0} : P.I64}) || Bool.not(make_room(keys, bytes, ticks, used, offs, stats, cap, len64))), bytes, used, offs, pool, stats, data, target, keys, key, len64, ticks, now_tick)

def cache_put.if_44(cond: Bool, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>, +key: P.U64, +cap: P.U64, +len64: P.U64, +pool: List<&2, U32>, +data: List<&2, U32>, +now_tick: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      +_dup = remove_dup(keys, bytes, ticks, used, offs, stats, key)
      +target = first_unused(used)
      cache_put.if_45(P.I64.is_lt(target, {P.I64{0, 0} : P.I64}), target, keys, bytes, ticks, used, offs, stats, cap, len64, pool, data, key, now_tick)

def cache_put.if_43(cond: Bool, +data: List<&2, U32>, +pool: List<&2, U32>, +keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +stats: List<&2, P.U64>, +key: P.U64, +now_tick: P.U64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{4294967295, 4294967295} : P.I64}
    case False{}:
      +len64 = P.U64.from_u32(P.List.len_u32(U32, data))
      +cap = P.U64.from_u32(P.List.len_u32(U32, pool))
      cache_put.if_44(P.U64.is_gt(len64, cap), keys, bytes, ticks, used, offs, stats, key, cap, len64, pool, data, now_tick)

def cache_put(+keys: List<&2, P.U64>, +bytes: List<&2, P.U64>, +ticks: List<&2, P.U64>, +used: List<&2, U32>, +offs: List<&2, P.U64>, +pool: List<&2, U32>, +stats: List<&2, P.U64>, +key: P.U64, +data: List<&2, U32>, +now_tick: P.U64) -> P.I64:
  +n = P.U64.from_u32(P.List.len_u32(P.U64, keys))
  cache_put.if_43(Bool.not(cache_dims_ok(n, bytes, ticks, used, offs, stats)), data, pool, keys, bytes, ticks, used, offs, stats, key, now_tick)

def cache_stats.while_exit_58(+i: P.U64, +used: List<&2, U32>, +sum: P.U64, +bytes: List<&2, P.U64>, +stats: List<&2, P.U64>) -> CacheStats:
  {CacheStats{P.List.get_u64(stats, {0 : U32}), P.List.get_u64(stats, {1 : U32}), P.List.get_u64(stats, {2 : U32}), sum, P.List.get_u64(stats, {4 : U32}), P.List.get_u64(stats, {5 : U32}), P.U64.is_eq(sum, P.List.get_u64(stats, {3 : U32}))} : CacheStats}

@unsafe def cache_stats.if_59(cond: Bool, +sum: P.U64, +bytes: List<&2, P.U64>, +i: P.U64, +used: List<&2, U32>, +_fuel_57: Nat, +stats: List<&2, P.U64>) -> CacheStats:
  match cond:
    case True{}:
      +sum = P.U64.add(sum, P.List.get_u64(bytes, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      cache_stats.while_57(_fuel_57, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, used))), i, used, sum, bytes, stats)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      cache_stats.while_57(_fuel_57, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, used))), i, used, sum, bytes, stats)

@unsafe def cache_stats.while_57(_fuel_57: Nat, _cond: Bool, +i: P.U64, +used: List<&2, U32>, +sum: P.U64, +bytes: List<&2, P.U64>, +stats: List<&2, P.U64>) -> CacheStats:
  match _fuel_57 _cond:
    case 0n _:
      cache_stats.while_exit_58(i, used, sum, bytes, stats)
    case 1n+_ False{}:
      cache_stats.while_exit_58(i, used, sum, bytes, stats)
    case 1n+_fuel_57 True{}:
      cache_stats.if_59(U32.is_ne(P.List.get_u32(used, P.U64.to_u32(i)), {0 : U32}), sum, bytes, i, used, _fuel_57, stats)

def cache_stats.if_56(cond: Bool, +fail: CacheStats, +used: List<&2, U32>, +bytes: List<&2, P.U64>, +stats: List<&2, P.U64>) -> CacheStats:
  match cond:
    case True{}:
      fail
    case False{}:
      +sum = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      cache_stats.while_57(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, used))), i, used, sum, bytes, stats)

def cache_stats(+bytes: List<&2, P.U64>, +used: List<&2, U32>, +stats: List<&2, P.U64>) -> CacheStats:
  +fail = {CacheStats{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}} : CacheStats}
  cache_stats.if_56((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, stats)), STATS_LEN()) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.U64, bytes)), P.U64.from_u32(P.List.len_u32(U32, used)))), fail, used, bytes, stats)
