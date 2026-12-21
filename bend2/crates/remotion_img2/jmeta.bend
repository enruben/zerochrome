import Base
import ../../rt/prim.bend as P

def M_STRIDE() -> P.U64:
  {P.U64{0, 24} : P.U64}

def M_ID() -> P.U64:
  {P.U64{0, 0} : P.U64}

def M_H() -> P.U64:
  {P.U64{0, 1} : P.U64}

def M_V() -> P.U64:
  {P.U64{0, 2} : P.U64}

def M_TQ() -> P.U64:
  {P.U64{0, 3} : P.U64}

def M_DC() -> P.U64:
  {P.U64{0, 4} : P.U64}

def M_AC() -> P.U64:
  {P.U64{0, 5} : P.U64}

def M_CW() -> P.U64:
  {P.U64{0, 6} : P.U64}

def M_CH() -> P.U64:
  {P.U64{0, 7} : P.U64}

def M_GBX() -> P.U64:
  {P.U64{0, 8} : P.U64}

def M_GBY() -> P.U64:
  {P.U64{0, 9} : P.U64}

def M_POFF() -> P.U64:
  {P.U64{0, 10} : P.U64}

def M_BOFF() -> P.U64:
  {P.U64{0, 11} : P.U64}

def M_PRED() -> P.U64:
  {P.U64{0, 12} : P.U64}

def M_BW() -> P.U64:
  {P.U64{0, 13} : P.U64}

def M_BH() -> P.U64:
  {P.U64{0, 14} : P.U64}

def M_RSV15() -> P.U64:
  {P.U64{0, 15} : P.U64}

def G_BASE() -> P.U64:
  {P.U64{0, 96} : P.U64}

def G_W() -> P.U64:
  {P.U64{0, 96} : P.U64}

def G_H() -> P.U64:
  {P.U64{0, 97} : P.U64}

def G_NCOMP() -> P.U64:
  {P.U64{0, 98} : P.U64}

def G_HMAX() -> P.U64:
  {P.U64{0, 99} : P.U64}

def G_VMAX() -> P.U64:
  {P.U64{0, 100} : P.U64}

def G_PROG() -> P.U64:
  {P.U64{0, 101} : P.U64}

def G_ADOBE() -> P.U64:
  {P.U64{0, 102} : P.U64}

def G_DRI() -> P.U64:
  {P.U64{0, 103} : P.U64}

def G_SOFM() -> P.U64:
  {P.U64{0, 104} : P.U64}

def G_SCANS() -> P.U64:
  {P.U64{0, 105} : P.U64}

def G_NS() -> P.U64:
  {P.U64{0, 106} : P.U64}

def G_SS() -> P.U64:
  {P.U64{0, 107} : P.U64}

def G_SE() -> P.U64:
  {P.U64{0, 108} : P.U64}

def G_AH() -> P.U64:
  {P.U64{0, 109} : P.U64}

def G_AL() -> P.U64:
  {P.U64{0, 110} : P.U64}

def G_EOBRUN() -> P.U64:
  {P.U64{0, 111} : P.U64}

def G_SCAN0() -> P.U64:
  {P.U64{0, 112} : P.U64}

def G_SCAN1() -> P.U64:
  {P.U64{0, 113} : P.U64}

def G_SCAN2() -> P.U64:
  {P.U64{0, 114} : P.U64}

def G_SCAN3() -> P.U64:
  {P.U64{0, 115} : P.U64}

def G_ERR() -> P.U64:
  {P.U64{0, 116} : P.U64}

def G_BLOCKS() -> P.U64:
  {P.U64{0, 117} : P.U64}

def G_PLANE() -> P.U64:
  {P.U64{0, 118} : P.U64}

def G_RSV119() -> P.U64:
  {P.U64{0, 119} : P.U64}

def G_POS() -> P.U64:
  {P.U64{0, 120} : P.U64}

def G_PENDING() -> P.U64:
  {P.U64{0, 121} : P.U64}

def G_DONE() -> P.U64:
  {P.U64{0, 122} : P.U64}

def G_GUARD() -> P.U64:
  {P.U64{0, 123} : P.U64}

def META_MIN_LEN() -> P.U64:
  {P.U64{0, 160} : P.U64}

def QT_LEN() -> P.U64:
  {P.U64{0, 260} : P.U64}

def H_STRIDE() -> P.U64:
  {P.U64{0, 274} : P.U64}

def H_COUNTS() -> P.U64:
  {P.U64{0, 1} : P.U64}

def H_SYMS() -> P.U64:
  {P.U64{0, 17} : P.U64}

def HUFF_LEN() -> P.U64:
  P.U64.mul({P.U64{0, 8} : P.U64}, {P.U64{0, 274} : P.U64})
