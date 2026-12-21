import Base
import ../../rt/prim.bend as P

def ZIGZAG() -> List<&2, P.U64>:
  {Con{{P.U64{0, 0} : P.U64}, Con{{P.U64{0, 1} : P.U64}, Con{{P.U64{0, 8} : P.U64}, Con{{P.U64{0, 16} : P.U64}, Con{{P.U64{0, 9} : P.U64}, Con{{P.U64{0, 2} : P.U64}, Con{{P.U64{0, 3} : P.U64}, Con{{P.U64{0, 10} : P.U64}, Con{{P.U64{0, 17} : P.U64}, Con{{P.U64{0, 24} : P.U64}, Con{{P.U64{0, 32} : P.U64}, Con{{P.U64{0, 25} : P.U64}, Con{{P.U64{0, 18} : P.U64}, Con{{P.U64{0, 11} : P.U64}, Con{{P.U64{0, 4} : P.U64}, Con{{P.U64{0, 5} : P.U64}, Con{{P.U64{0, 12} : P.U64}, Con{{P.U64{0, 19} : P.U64}, Con{{P.U64{0, 26} : P.U64}, Con{{P.U64{0, 33} : P.U64}, Con{{P.U64{0, 40} : P.U64}, Con{{P.U64{0, 48} : P.U64}, Con{{P.U64{0, 41} : P.U64}, Con{{P.U64{0, 34} : P.U64}, Con{{P.U64{0, 27} : P.U64}, Con{{P.U64{0, 20} : P.U64}, Con{{P.U64{0, 13} : P.U64}, Con{{P.U64{0, 6} : P.U64}, Con{{P.U64{0, 7} : P.U64}, Con{{P.U64{0, 14} : P.U64}, Con{{P.U64{0, 21} : P.U64}, Con{{P.U64{0, 28} : P.U64}, Con{{P.U64{0, 35} : P.U64}, Con{{P.U64{0, 42} : P.U64}, Con{{P.U64{0, 49} : P.U64}, Con{{P.U64{0, 56} : P.U64}, Con{{P.U64{0, 57} : P.U64}, Con{{P.U64{0, 50} : P.U64}, Con{{P.U64{0, 43} : P.U64}, Con{{P.U64{0, 36} : P.U64}, Con{{P.U64{0, 29} : P.U64}, Con{{P.U64{0, 22} : P.U64}, Con{{P.U64{0, 15} : P.U64}, Con{{P.U64{0, 23} : P.U64}, Con{{P.U64{0, 30} : P.U64}, Con{{P.U64{0, 37} : P.U64}, Con{{P.U64{0, 44} : P.U64}, Con{{P.U64{0, 51} : P.U64}, Con{{P.U64{0, 58} : P.U64}, Con{{P.U64{0, 59} : P.U64}, Con{{P.U64{0, 52} : P.U64}, Con{{P.U64{0, 45} : P.U64}, Con{{P.U64{0, 38} : P.U64}, Con{{P.U64{0, 31} : P.U64}, Con{{P.U64{0, 39} : P.U64}, Con{{P.U64{0, 46} : P.U64}, Con{{P.U64{0, 53} : P.U64}, Con{{P.U64{0, 60} : P.U64}, Con{{P.U64{0, 61} : P.U64}, Con{{P.U64{0, 54} : P.U64}, Con{{P.U64{0, 47} : P.U64}, Con{{P.U64{0, 55} : P.U64}, Con{{P.U64{0, 62} : P.U64}, Con{{P.U64{0, 63} : P.U64}, {Nil{} : List<&2, P.U64>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, P.U64>}

def zigzag_at.if_1(cond: Bool, +k: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.List.get_u64(ZIGZAG(), P.U64.to_u32(k))
    case False{}:
      {P.U64{0, 0} : P.U64}

def zigzag_at(+k: P.U64) -> P.U64:
  zigzag_at.if_1(P.U64.is_lt(k, {P.U64{0, 64} : P.U64}), k)

def zigzag_coeff_index.if_2(cond: Bool, +k: P.U64) -> P.U64:
  match cond:
    case True{}:
      P.List.get_u64(ZIGZAG(), P.U64.to_u32(k))
    case False{}:
      {P.U64{0, 0} : P.U64}

def zigzag_coeff_index(+k: P.U64) -> P.U64:
  zigzag_coeff_index.if_2(P.U64.is_lt(k, {P.U64{0, 64} : P.U64}), k)
