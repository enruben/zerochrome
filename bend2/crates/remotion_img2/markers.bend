import Base
import ../../rt/prim.bend as P
import ./bitreader.bend as M_bitreader
import ./jmeta.bend as M_jmeta
import ./scan.bend as M_scan
import ./zigzag.bend as M_zigzag
import ./color.bend as M_color
import ./idct.bend as M_idct

type JpegInfo is Data:
  JpegInfo{width: U32, height: U32, components: U32, progressive: Bool, adobe: U32, hmax: U32, vmax: U32, h0: U32, v0: U32, h1: U32, v1: U32, h2: U32, v2: U32, h3: U32, v3: U32, valid: Bool}

def JpegInfo.get_width(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{width, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      width

def JpegInfo.get_height(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, height, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      height

def JpegInfo.get_components(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, components, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      components

def JpegInfo.get_progressive(s: JpegInfo) -> Bool:
  match s:
    case JpegInfo{_, _, _, progressive, _, _, _, _, _, _, _, _, _, _, _, _}:
      progressive

def JpegInfo.get_adobe(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, adobe, _, _, _, _, _, _, _, _, _, _, _}:
      adobe

def JpegInfo.get_hmax(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, hmax, _, _, _, _, _, _, _, _, _, _}:
      hmax

def JpegInfo.get_vmax(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, vmax, _, _, _, _, _, _, _, _, _}:
      vmax

def JpegInfo.get_h0(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, h0, _, _, _, _, _, _, _, _}:
      h0

def JpegInfo.get_v0(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, _, v0, _, _, _, _, _, _, _}:
      v0

def JpegInfo.get_h1(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, _, _, h1, _, _, _, _, _, _}:
      h1

def JpegInfo.get_v1(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, _, _, _, v1, _, _, _, _, _}:
      v1

def JpegInfo.get_h2(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, _, _, _, _, h2, _, _, _, _}:
      h2

def JpegInfo.get_v2(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, _, _, _, _, _, v2, _, _, _}:
      v2

def JpegInfo.get_h3(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, _, _, _, _, _, _, h3, _, _}:
      h3

def JpegInfo.get_v3(s: JpegInfo) -> U32:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, _, _, _, _, _, _, _, v3, _}:
      v3

def JpegInfo.get_valid(s: JpegInfo) -> Bool:
  match s:
    case JpegInfo{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, valid}:
      valid

type JpegDecodeResult is Data:
  JpegDecodeResult{width: U32, height: U32, components: U32, ok: Bool, err: U32}

def JpegDecodeResult.get_width(s: JpegDecodeResult) -> U32:
  match s:
    case JpegDecodeResult{width, _, _, _, _}:
      width

def JpegDecodeResult.get_height(s: JpegDecodeResult) -> U32:
  match s:
    case JpegDecodeResult{_, height, _, _, _}:
      height

def JpegDecodeResult.get_components(s: JpegDecodeResult) -> U32:
  match s:
    case JpegDecodeResult{_, _, components, _, _}:
      components

def JpegDecodeResult.get_ok(s: JpegDecodeResult) -> Bool:
  match s:
    case JpegDecodeResult{_, _, _, ok, _}:
      ok

def JpegDecodeResult.get_err(s: JpegDecodeResult) -> U32:
  match s:
    case JpegDecodeResult{_, _, _, _, err}:
      err

def jpeg_info_h.if_4(cond: Bool, +info: JpegInfo) -> U32:
  match cond:
    case True{}:
      JpegInfo.get_h3(info)
    case False{}:
      {1 : U32}

def jpeg_info_h.if_3(cond: Bool, +info: JpegInfo, +c: P.U64) -> U32:
  match cond:
    case True{}:
      JpegInfo.get_h2(info)
    case False{}:
      jpeg_info_h.if_4(P.U64.is_eq(c, {P.U64{0, 3} : P.U64}), info)

def jpeg_info_h.if_2(cond: Bool, +info: JpegInfo, +c: P.U64) -> U32:
  match cond:
    case True{}:
      JpegInfo.get_h1(info)
    case False{}:
      jpeg_info_h.if_3(P.U64.is_eq(c, {P.U64{0, 2} : P.U64}), info, c)

def jpeg_info_h.if_1(cond: Bool, +info: JpegInfo, +c: P.U64) -> U32:
  match cond:
    case True{}:
      JpegInfo.get_h0(info)
    case False{}:
      jpeg_info_h.if_2(P.U64.is_eq(c, {P.U64{0, 1} : P.U64}), info, c)

def jpeg_info_h(+info: JpegInfo, +c: P.U64) -> U32:
  jpeg_info_h.if_1(P.U64.is_eq(c, {P.U64{0, 0} : P.U64}), info, c)

def jpeg_info_v.if_8(cond: Bool, +info: JpegInfo) -> U32:
  match cond:
    case True{}:
      JpegInfo.get_v3(info)
    case False{}:
      {1 : U32}

def jpeg_info_v.if_7(cond: Bool, +info: JpegInfo, +c: P.U64) -> U32:
  match cond:
    case True{}:
      JpegInfo.get_v2(info)
    case False{}:
      jpeg_info_v.if_8(P.U64.is_eq(c, {P.U64{0, 3} : P.U64}), info)

def jpeg_info_v.if_6(cond: Bool, +info: JpegInfo, +c: P.U64) -> U32:
  match cond:
    case True{}:
      JpegInfo.get_v1(info)
    case False{}:
      jpeg_info_v.if_7(P.U64.is_eq(c, {P.U64{0, 2} : P.U64}), info, c)

def jpeg_info_v.if_5(cond: Bool, +info: JpegInfo, +c: P.U64) -> U32:
  match cond:
    case True{}:
      JpegInfo.get_v0(info)
    case False{}:
      jpeg_info_v.if_6(P.U64.is_eq(c, {P.U64{0, 1} : P.U64}), info, c)

def jpeg_info_v(+info: JpegInfo, +c: P.U64) -> U32:
  jpeg_info_v.if_5(P.U64.is_eq(c, {P.U64{0, 0} : P.U64}), info, c)

def jpeg_info_fail() -> JpegInfo:
  {JpegInfo{{0 : U32}, {0 : U32}, {0 : U32}, {False{} : Bool}, {255 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {False{} : Bool}} : JpegInfo}

def jpg_result_fail(+code: U32) -> JpegDecodeResult:
  {JpegDecodeResult{{0 : U32}, {0 : U32}, {0 : U32}, {False{} : Bool}, code} : JpegDecodeResult}

def read_u16be.if_9(cond: Bool, +src: List<&2, U32>, +off: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      U32.or(U32.shln(P.List.get_u32(src, P.U64.to_u32(off)), U32.to_nat({8 : U32})), P.List.get_u32(src, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))))

def read_u16be(+src: List<&2, U32>, +off: P.U64) -> U32:
  read_u16be.if_9(P.U64.is_ge(P.U64.add(off, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), src, off)

def bytes_eq.while_exit_12(+i: P.U64, +b: List<&2, U32>, +src: List<&2, U32>, +off: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def bytes_eq.if_13(cond: Bool, +i: P.U64, +b: List<&2, U32>, +_fuel_11: Nat, +src: List<&2, U32>, +off: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bytes_eq.while_11(_fuel_11, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, b))), i, b, src, off)

@unsafe def bytes_eq.while_11(_fuel_11: Nat, _cond: Bool, +i: P.U64, +b: List<&2, U32>, +src: List<&2, U32>, +off: P.U64) -> Bool:
  match _fuel_11 _cond:
    case 0n _:
      bytes_eq.while_exit_12(i, b, src, off)
    case 1n+_ False{}:
      bytes_eq.while_exit_12(i, b, src, off)
    case 1n+_fuel_11 True{}:
      bytes_eq.if_13(U32.is_ne(P.List.get_u32(src, P.U64.to_u32(P.U64.add(off, i))), P.List.get_u32(b, P.U64.to_u32(i))), i, b, _fuel_11, src, off)

def bytes_eq.if_10(cond: Bool, +b: List<&2, U32>, +src: List<&2, U32>, +off: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      bytes_eq.while_11(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, b))), i, b, src, off)

def bytes_eq(+src: List<&2, U32>, +off: P.U64, +b: List<&2, U32>) -> Bool:
  bytes_eq.if_10(P.U64.is_gt(P.U64.add(off, P.U64.from_u32(P.List.len_u32(U32, b))), P.U64.from_u32(P.List.len_u32(U32, src))), b, src, off)

def parse_app14_xform.if_16(cond: Bool, +t: P.I32) -> P.I32:
  match cond:
    case True{}:
      t
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

def parse_app14_xform.if_15(cond: Bool, +src: List<&2, U32>, +p: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      +t = P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(p, {P.U64{0, 11} : P.U64}))))
      parse_app14_xform.if_16((P.I32.is_ge(t, P.I32.from_u32(0)) && P.I32.is_le(t, P.I32.from_u32(2))), t)

def parse_app14_xform.if_14(cond: Bool, +src: List<&2, U32>, +p: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(1))
    case False{}:
      parse_app14_xform.if_15(Bool.not(bytes_eq(src, p, {Con{{65 : U32}, Con{{100 : U32}, Con{{111 : U32}, Con{{98 : U32}, Con{{101 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>})), src, p)

def parse_app14_xform(+src: List<&2, U32>, +p: P.U64, +end: P.U64) -> P.I32:
  parse_app14_xform.if_14(((P.U64.is_gt(end, P.U64.from_u32(P.List.len_u32(U32, src))) || P.U64.is_gt(p, end)) || P.U64.is_lt(P.U64.sub(end, p), {P.U64{0, 12} : P.U64})), src, p)

def info_set_hv.if_20(cond: Bool, +info: JpegInfo, +h: U32, +v: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      Unit{}

def info_set_hv.if_19(cond: Bool, +info: JpegInfo, +h: U32, +v: U32, +c: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      info_set_hv.if_20(P.U64.is_eq(c, {P.U64{0, 3} : P.U64}), info, h, v)

def info_set_hv.if_18(cond: Bool, +info: JpegInfo, +h: U32, +v: U32, +c: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      info_set_hv.if_19(P.U64.is_eq(c, {P.U64{0, 2} : P.U64}), info, h, v, c)

def info_set_hv.if_17(cond: Bool, +info: JpegInfo, +h: U32, +v: U32, +c: P.U64) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      info_set_hv.if_18(P.U64.is_eq(c, {P.U64{0, 1} : P.U64}), info, h, v, c)

def info_set_hv(+info: JpegInfo, +c: P.U64, +h: U32, +v: U32) -> Unit:
  info_set_hv.if_17(P.U64.is_eq(c, {P.U64{0, 0} : P.U64}), info, h, v, c)

def parse_sof_info.while_exit_25(+i: P.U64, +nf: P.U64, +p: P.U64, +src: List<&2, U32>, +hmax: U32, +vmax: U32, +info: JpegInfo, +w: U32, +h: U32, +m: U32) -> Bool:
  {True{} : Bool}

@unsafe def parse_sof_info.if_28(cond: Bool, +vmax: U32, +tv: U32, +info: JpegInfo, +i: P.U64, +th: U32, +nf: P.U64, +_fuel_24: Nat, +p: P.U64, +src: List<&2, U32>, +hmax: U32, +w: U32, +h: U32, +m: U32) -> Bool:
  match cond:
    case True{}:
      +vmax = tv
      _ = info_set_hv(info, i, th, tv)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_sof_info.while_24(_fuel_24, P.U64.is_lt(i, nf), i, nf, p, src, hmax, vmax, info, w, h, m)
    case False{}:
      _ = info_set_hv(info, i, th, tv)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_sof_info.while_24(_fuel_24, P.U64.is_lt(i, nf), i, nf, p, src, hmax, vmax, info, w, h, m)

@unsafe def parse_sof_info.if_29(cond: Bool, +vmax: U32, +tv: U32, +info: JpegInfo, +i: P.U64, +th: U32, +nf: P.U64, +_fuel_24: Nat, +p: P.U64, +src: List<&2, U32>, +hmax: U32, +w: U32, +h: U32, +m: U32) -> Bool:
  match cond:
    case True{}:
      +vmax = tv
      _ = info_set_hv(info, i, th, tv)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_sof_info.while_24(_fuel_24, P.U64.is_lt(i, nf), i, nf, p, src, hmax, vmax, info, w, h, m)
    case False{}:
      _ = info_set_hv(info, i, th, tv)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_sof_info.while_24(_fuel_24, P.U64.is_lt(i, nf), i, nf, p, src, hmax, vmax, info, w, h, m)

def parse_sof_info.if_27(cond: Bool, +hmax: U32, +th: U32, +tv: U32, +vmax: U32, +info: JpegInfo, +i: P.U64, +nf: P.U64, +_fuel_24: Nat, +p: P.U64, +src: List<&2, U32>, +w: U32, +h: U32, +m: U32) -> Bool:
  match cond:
    case True{}:
      +hmax = th
      parse_sof_info.if_28(U32.is_gt(tv, vmax), vmax, tv, info, i, th, nf, _fuel_24, p, src, hmax, w, h, m)
    case False{}:
      parse_sof_info.if_29(U32.is_gt(tv, vmax), vmax, tv, info, i, th, nf, _fuel_24, p, src, hmax, w, h, m)

def parse_sof_info.if_26(cond: Bool, +th: U32, +hmax: U32, +tv: U32, +vmax: U32, +info: JpegInfo, +i: P.U64, +nf: P.U64, +_fuel_24: Nat, +p: P.U64, +src: List<&2, U32>, +w: U32, +h: U32, +m: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      parse_sof_info.if_27(U32.is_gt(th, hmax), hmax, th, tv, vmax, info, i, nf, _fuel_24, p, src, w, h, m)

@unsafe def parse_sof_info.while_24(_fuel_24: Nat, _cond: Bool, +i: P.U64, +nf: P.U64, +p: P.U64, +src: List<&2, U32>, +hmax: U32, +vmax: U32, +info: JpegInfo, +w: U32, +h: U32, +m: U32) -> Bool:
  match _fuel_24 _cond:
    case 0n _:
      parse_sof_info.while_exit_25(i, nf, p, src, hmax, vmax, info, w, h, m)
    case 1n+_ False{}:
      parse_sof_info.while_exit_25(i, nf, p, src, hmax, vmax, info, w, h, m)
    case 1n+_fuel_24 True{}:
      +q = P.U64.add(P.U64.add(p, {P.U64{0, 6} : P.U64}), P.U64.mul(i, {P.U64{0, 3} : P.U64}))
      +hv = P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 1} : P.U64})))
      +th = U32.shrn(hv, U32.to_nat({4 : U32}))
      +tv = U32.and(hv, {15 : U32})
      parse_sof_info.if_26(((((U32.is_lt(th, {1 : U32}) || U32.is_gt(th, {4 : U32})) || U32.is_lt(tv, {1 : U32})) || U32.is_gt(tv, {4 : U32})) || U32.is_ge(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 2} : P.U64}))), {4 : U32})), th, hmax, tv, vmax, info, i, nf, _fuel_24, p, src, w, h, m)

def parse_sof_info.if_23(cond: Bool, +nf: P.U64, +p: P.U64, +src: List<&2, U32>, +info: JpegInfo, +w: U32, +h: U32, +m: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +hmax = {1 : U32}
      +vmax = {1 : U32}
      +i = {P.U64{0, 0} : P.U64}
      parse_sof_info.while_24(U32.to_nat(65536), P.U64.is_lt(i, nf), i, nf, p, src, hmax, vmax, info, w, h, m)

def parse_sof_info.if_22(cond: Bool, +p: P.U64, +nf: P.U64, +end: P.U64, +src: List<&2, U32>, +info: JpegInfo, +w: U32, +h: U32, +m: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      parse_sof_info.if_23(P.U64.is_gt(P.U64.add(P.U64.add(p, {P.U64{0, 6} : P.U64}), P.U64.mul({P.U64{0, 3} : P.U64}, nf)), end), nf, p, src, info, w, h, m)

def parse_sof_info.if_21(cond: Bool, +src: List<&2, U32>, +p: P.U64, +end: P.U64, +info: JpegInfo, +m: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +prec = P.List.get_u32(src, P.U64.to_u32(p))
      +h = read_u16be(src, P.U64.add(p, {P.U64{0, 1} : P.U64}))
      +w = read_u16be(src, P.U64.add(p, {P.U64{0, 3} : P.U64}))
      +nf = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(p, {P.U64{0, 5} : P.U64}))))
      parse_sof_info.if_22(((((((U32.is_ne(prec, {8 : U32}) || U32.is_eq(w, {0 : U32})) || U32.is_eq(h, {0 : U32})) || U32.is_gt(w, {65535 : U32})) || U32.is_gt(h, {65535 : U32})) || P.U64.is_lt(nf, {P.U64{0, 1} : P.U64})) || P.U64.is_gt(nf, {P.U64{0, 4} : P.U64})), p, nf, end, src, info, w, h, m)

def parse_sof_info(+src: List<&2, U32>, +m: U32, +p: P.U64, +end: P.U64, +info: JpegInfo) -> Bool:
  parse_sof_info.if_21((P.U64.is_gt(end, P.U64.from_u32(P.List.len_u32(U32, src))) || P.U64.is_gt(P.U64.add(p, {P.U64{0, 6} : P.U64}), end)), src, p, end, info, m)

def info_segment.if_31(cond: Bool, +info: JpegInfo, +x: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      P.I32.from_u32(0)

def info_segment.if_33(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      P.I32.neg(P.I32.from_u32(1))

def info_segment.if_32(cond: Bool, +src: List<&2, U32>, +m: U32, +p: P.U64, +end: P.U64, +info: JpegInfo) -> P.I32:
  match cond:
    case True{}:
      info_segment.if_33(parse_sof_info(src, m, p, end, info))
    case False{}:
      P.I32.from_u32(0)

def info_segment.if_30(cond: Bool, +src: List<&2, U32>, +p: P.U64, +end: P.U64, +info: JpegInfo, +m: U32) -> P.I32:
  match cond:
    case True{}:
      +x = parse_app14_xform(src, p, end)
      info_segment.if_31((P.I32.is_ge(x, P.I32.from_u32(0)) && P.I32.is_le(x, P.I32.from_u32(2))), info, x)
    case False{}:
      info_segment.if_32(((U32.is_eq(m, {192 : U32}) || U32.is_eq(m, {193 : U32})) || U32.is_eq(m, {194 : U32})), src, m, p, end, info)

def info_segment(+src: List<&2, U32>, +m: U32, +p: P.U64, +end: P.U64, +info: JpegInfo) -> P.I32:
  info_segment.if_30(U32.is_eq(m, {238 : U32}), src, p, end, info, m)

def parse_jpeg_info.while_exit_36(+pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +info: JpegInfo) -> JpegInfo:
  jpeg_info_fail()

@unsafe def parse_jpeg_info.if_43(cond: Bool, +info: JpegInfo, +pos: P.U64, +end: P.U64, +src: List<&2, U32>, +guard: P.U64, +_fuel_35: Nat) -> JpegInfo:
  match cond:
    case True{}:
      info
    case False{}:
      +pos = end
      parse_jpeg_info.while_35(_fuel_35, (P.U64.is_lt(P.U64.add(pos, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, guard, info)

def parse_jpeg_info.if_42(cond: Bool, +st: P.I32, +info: JpegInfo, +pos: P.U64, +end: P.U64, +src: List<&2, U32>, +guard: P.U64, +_fuel_35: Nat) -> JpegInfo:
  match cond:
    case True{}:
      jpeg_info_fail()
    case False{}:
      parse_jpeg_info.if_43(P.I32.is_gt(st, P.I32.from_u32(0)), info, pos, end, src, guard, _fuel_35)

def parse_jpeg_info.if_41(cond: Bool, +pos: P.U64, +l: P.U64, +src: List<&2, U32>, +m: U32, +info: JpegInfo, +guard: P.U64, +_fuel_35: Nat) -> JpegInfo:
  match cond:
    case True{}:
      jpeg_info_fail()
    case False{}:
      +p = P.U64.add(pos, {P.U64{0, 2} : P.U64})
      +end = P.U64.add(pos, l)
      +st = info_segment(src, m, p, end, info)
      parse_jpeg_info.if_42(P.I32.is_lt(st, P.I32.from_u32(0)), st, info, pos, end, src, guard, _fuel_35)

def parse_jpeg_info.if_40(cond: Bool, +src: List<&2, U32>, +pos: P.U64, +m: U32, +info: JpegInfo, +guard: P.U64, +_fuel_35: Nat) -> JpegInfo:
  match cond:
    case True{}:
      jpeg_info_fail()
    case False{}:
      +l = P.U64.from_u32(read_u16be(src, pos))
      parse_jpeg_info.if_41((P.U64.is_lt(l, {P.U64{0, 2} : P.U64}) || P.U64.is_gt(P.U64.add(pos, l), P.U64.from_u32(P.List.len_u32(U32, src)))), pos, l, src, m, info, guard, _fuel_35)

@unsafe def parse_jpeg_info.if_39(cond: Bool, +_fuel_35: Nat, +pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +info: JpegInfo, +m: U32) -> JpegInfo:
  match cond:
    case True{}:
      parse_jpeg_info.while_35(_fuel_35, (P.U64.is_lt(P.U64.add(pos, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, guard, info)
    case False{}:
      parse_jpeg_info.if_40(P.U64.is_gt(P.U64.add(pos, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), src, pos, m, info, guard, _fuel_35)

def parse_jpeg_info.if_38(cond: Bool, +m: U32, +_fuel_35: Nat, +pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +info: JpegInfo) -> JpegInfo:
  match cond:
    case True{}:
      jpeg_info_fail()
    case False{}:
      parse_jpeg_info.if_39(((U32.is_eq(m, {216 : U32}) || U32.is_eq(m, {1 : U32})) || (U32.is_ge(m, {208 : U32}) && U32.is_le(m, {215 : U32}))), _fuel_35, pos, src, guard, info, m)

def parse_jpeg_info.if_37(cond: Bool, +mk: M_bitreader.JMarker, +pos: P.U64, +_fuel_35: Nat, +src: List<&2, U32>, +guard: P.U64, +info: JpegInfo) -> JpegInfo:
  match cond:
    case True{}:
      jpeg_info_fail()
    case False{}:
      +m = P.I32.to_u32(M_bitreader.JMarker.get_code(mk))
      +pos = M_bitreader.JMarker.get_pos(mk)
      parse_jpeg_info.if_38((U32.is_eq(m, {217 : U32}) || U32.is_eq(m, {218 : U32})), m, _fuel_35, pos, src, guard, info)

@unsafe def parse_jpeg_info.while_35(_fuel_35: Nat, _cond: Bool, +pos: P.U64, +src: List<&2, U32>, +guard: P.U64, +info: JpegInfo) -> JpegInfo:
  match _fuel_35 _cond:
    case 0n _:
      parse_jpeg_info.while_exit_36(pos, src, guard, info)
    case 1n+_ False{}:
      parse_jpeg_info.while_exit_36(pos, src, guard, info)
    case 1n+_fuel_35 True{}:
      +guard = P.U64.add(guard, {P.U64{0, 1} : P.U64})
      +mk = M_bitreader.jb_next_marker(src, pos)
      parse_jpeg_info.if_37(Bool.not(M_bitreader.JMarker.get_ok(mk)), mk, pos, _fuel_35, src, guard, info)

def parse_jpeg_info.if_34(cond: Bool, +info: JpegInfo, +src: List<&2, U32>) -> JpegInfo:
  match cond:
    case True{}:
      info
    case False{}:
      +pos = {P.U64{0, 2} : P.U64}
      +guard = {P.U64{0, 0} : P.U64}
      parse_jpeg_info.while_35(U32.to_nat(65536), (P.U64.is_lt(P.U64.add(pos, {P.U64{0, 1} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_le(guard, P.U64.from_u32(P.List.len_u32(U32, src)))), pos, src, guard, info)

def parse_jpeg_info(+src: List<&2, U32>) -> JpegInfo:
  +info = jpeg_info_fail()
  parse_jpeg_info.if_34(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), {P.U64{0, 4} : P.U64}) || U32.is_ne(P.List.get_u32(src, {0 : U32}), {255 : U32})) || U32.is_ne(P.List.get_u32(src, {1 : U32}), {216 : U32})), info, src)

def parse_dqt.while_exit_45(+q: P.U64, +end: P.U64, +src: List<&2, U32>, +qt: List<&2, P.I32>) -> Bool:
  P.U64.is_eq(q, end)

def parse_dqt.if_47(cond: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 2} : P.U64}
    case False{}:
      {P.U64{0, 1} : P.U64}

@unsafe def parse_dqt.while_exit_50(+k: P.U64, +pq: U32, +src: List<&2, U32>, +q: P.U64, +step: P.U64, +qt: List<&2, P.I32>, +tq: P.U64, +end: P.U64, +_fuel_44: Nat) -> Bool:
  +qt = P.List.set_at(P.I32, qt, U32.to_nat(P.U64.to_u32(P.U64.add({P.U64{0, 256} : P.U64}, tq))), P.I32.from_u32(1))
  parse_dqt.while_44(_fuel_44, P.U64.is_lt(q, end), q, end, src, qt)

def parse_dqt.if_51(cond: Bool, +src: List<&2, U32>, +q: P.U64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(read_u16be(src, q))
    case False{}:
      P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(q)))

def parse_dqt.while_49(_fuel_49: Nat, _cond: Bool, +k: P.U64, +pq: U32, +src: List<&2, U32>, +q: P.U64, +step: P.U64, +qt: List<&2, P.I32>, +tq: P.U64, +end: P.U64, +_fuel_44: Nat) -> Bool:
  match _fuel_49 _cond:
    case 0n _:
      parse_dqt.while_exit_50(k, pq, src, q, step, qt, tq, end, _fuel_44)
    case 1n+_ False{}:
      parse_dqt.while_exit_50(k, pq, src, q, step, qt, tq, end, _fuel_44)
    case 1n+_fuel_49 True{}:
      +v = parse_dqt.if_51(U32.is_eq(pq, {1 : U32}), src, q)
      +q = P.U64.add(q, step)
      +qt = P.List.set_at(P.I32, qt, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(tq, {P.U64{0, 64} : P.U64}), M_zigzag.zigzag_at(k)))), v)
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      parse_dqt.while_49(_fuel_49, P.U64.is_lt(k, {P.U64{0, 64} : P.U64}), k, pq, src, q, step, qt, tq, end, _fuel_44)

def parse_dqt.if_48(cond: Bool, +pq: U32, +src: List<&2, U32>, +q: P.U64, +step: P.U64, +qt: List<&2, P.I32>, +tq: P.U64, +end: P.U64, +_fuel_44: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +k = {P.U64{0, 0} : P.U64}
      parse_dqt.while_49(U32.to_nat(65536), P.U64.is_lt(k, {P.U64{0, 64} : P.U64}), k, pq, src, q, step, qt, tq, end, _fuel_44)

def parse_dqt.if_46(cond: Bool, +pq: U32, +q: P.U64, +end: P.U64, +tq: P.U64, +qt: List<&2, P.I32>, +src: List<&2, U32>, +_fuel_44: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +step = parse_dqt.if_47(U32.is_eq(pq, {1 : U32}))
      parse_dqt.if_48((P.U64.is_gt(P.U64.add(q, P.U64.mul({P.U64{0, 64} : P.U64}, step)), end) || P.U64.is_gt(P.U64.add(P.U64.mul(tq, {P.U64{0, 64} : P.U64}), {P.U64{0, 64} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I32, qt)))), pq, src, q, step, qt, tq, end, _fuel_44)

@unsafe def parse_dqt.while_44(_fuel_44: Nat, _cond: Bool, +q: P.U64, +end: P.U64, +src: List<&2, U32>, +qt: List<&2, P.I32>) -> Bool:
  match _fuel_44 _cond:
    case 0n _:
      parse_dqt.while_exit_45(q, end, src, qt)
    case 1n+_ False{}:
      parse_dqt.while_exit_45(q, end, src, qt)
    case 1n+_fuel_44 True{}:
      +pq = U32.shrn(P.List.get_u32(src, P.U64.to_u32(q)), U32.to_nat({4 : U32}))
      +tq = P.U64.from_u32(U32.and(P.List.get_u32(src, P.U64.to_u32(q)), {15 : U32}))
      +q = P.U64.add(q, {P.U64{0, 1} : P.U64})
      parse_dqt.if_46((P.U64.is_ge(tq, {P.U64{0, 4} : P.U64}) || U32.is_gt(pq, {1 : U32})), pq, q, end, tq, qt, src, _fuel_44)

def parse_dqt(+src: List<&2, U32>, +p: P.U64, +end: P.U64, +qt: List<&2, P.I32>) -> Bool:
  +q = p
  parse_dqt.while_44(U32.to_nat(65536), P.U64.is_lt(q, end), q, end, src, qt)

def parse_dht.while_exit_53(+q: P.U64, +end: P.U64, +src: List<&2, U32>, +huff: List<&2, P.I32>) -> Bool:
  P.U64.is_eq(q, end)

@unsafe def parse_dht.while_exit_60(+i: P.U64, +total: P.U64, +huff: List<&2, P.I32>, +base: P.U64, +src: List<&2, U32>, +q: P.U64, +end: P.U64, +_fuel_52: Nat) -> Bool:
  +q = P.U64.add(q, total)
  +huff = P.List.set_at(P.I32, huff, U32.to_nat(P.U64.to_u32(base)), P.I32.from_u32(1))
  parse_dht.while_52(_fuel_52, P.U64.is_lt(q, end), q, end, src, huff)

def parse_dht.while_59(_fuel_59: Nat, _cond: Bool, +i: P.U64, +total: P.U64, +huff: List<&2, P.I32>, +base: P.U64, +src: List<&2, U32>, +q: P.U64, +end: P.U64, +_fuel_52: Nat) -> Bool:
  match _fuel_59 _cond:
    case 0n _:
      parse_dht.while_exit_60(i, total, huff, base, src, q, end, _fuel_52)
    case 1n+_ False{}:
      parse_dht.while_exit_60(i, total, huff, base, src, q, end, _fuel_52)
    case 1n+_fuel_59 True{}:
      +huff = P.List.set_at(P.I32, huff, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.add(base, M_jmeta.H_SYMS()), i))), P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, i)))))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_dht.while_59(_fuel_59, P.U64.is_lt(i, total), i, total, huff, base, src, q, end, _fuel_52)

def parse_dht.if_58(cond: Bool, +total: P.U64, +huff: List<&2, P.I32>, +base: P.U64, +src: List<&2, U32>, +q: P.U64, +end: P.U64, +_fuel_52: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      parse_dht.while_59(U32.to_nat(65536), P.U64.is_lt(i, total), i, total, huff, base, src, q, end, _fuel_52)

def parse_dht.while_exit_57(+ln: P.U64, +src: List<&2, U32>, +q: P.U64, +huff: List<&2, P.I32>, +base: P.U64, +total: P.U64, +end: P.U64, +_fuel_52: Nat) -> Bool:
  parse_dht.if_58((P.U64.is_gt(total, {P.U64{0, 256} : P.U64}) || P.U64.is_gt(P.U64.add(q, total), end)), total, huff, base, src, q, end, _fuel_52)

@unsafe def parse_dht.if_61(cond: Bool, +huff: List<&2, P.I32>, +base: P.U64, +ln: P.U64, +c: P.U64, +total: P.U64, +_fuel_56: Nat, +src: List<&2, U32>, +q: P.U64, +end: P.U64, +_fuel_52: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +huff = P.List.set_at(P.I32, huff, U32.to_nat(P.U64.to_u32(P.U64.sub(P.U64.add(P.U64.add(base, M_jmeta.H_COUNTS()), ln), {P.U64{0, 1} : P.U64}))), P.I32.from_u32(P.U64.to_u32(c)))
      +total = P.U64.add(total, c)
      +ln = P.U64.add(ln, {P.U64{0, 1} : P.U64})
      parse_dht.while_56(_fuel_56, P.U64.is_le(ln, {P.U64{0, 16} : P.U64}), ln, src, q, huff, base, total, end, _fuel_52)

@unsafe def parse_dht.while_56(_fuel_56: Nat, _cond: Bool, +ln: P.U64, +src: List<&2, U32>, +q: P.U64, +huff: List<&2, P.I32>, +base: P.U64, +total: P.U64, +end: P.U64, +_fuel_52: Nat) -> Bool:
  match _fuel_56 _cond:
    case 0n _:
      parse_dht.while_exit_57(ln, src, q, huff, base, total, end, _fuel_52)
    case 1n+_ False{}:
      parse_dht.while_exit_57(ln, src, q, huff, base, total, end, _fuel_52)
    case 1n+_fuel_56 True{}:
      +c = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(q)))
      +q = P.U64.add(q, {P.U64{0, 1} : P.U64})
      parse_dht.if_61(P.U64.is_gt(c, {P.U64{0, 255} : P.U64}), huff, base, ln, c, total, _fuel_56, src, q, end, _fuel_52)

def parse_dht.if_55(cond: Bool, +src: List<&2, U32>, +q: P.U64, +huff: List<&2, P.I32>, +base: P.U64, +end: P.U64, +_fuel_52: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +total = {P.U64{0, 0} : P.U64}
      +ln = {P.U64{0, 1} : P.U64}
      parse_dht.while_56(U32.to_nat(65536), P.U64.is_le(ln, {P.U64{0, 16} : P.U64}), ln, src, q, huff, base, total, end, _fuel_52)

def parse_dht.if_54(cond: Bool, +tc: P.U64, +th: P.U64, +huff: List<&2, P.I32>, +src: List<&2, U32>, +q: P.U64, +end: P.U64, +_fuel_52: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +slot = P.U64.add(P.U64.mul(tc, {P.U64{0, 4} : P.U64}), th)
      +base = P.U64.mul(slot, M_jmeta.H_STRIDE())
      parse_dht.if_55(P.U64.is_gt(P.U64.add(base, M_jmeta.H_STRIDE()), P.U64.from_u32(P.List.len_u32(P.I32, huff))), src, q, huff, base, end, _fuel_52)

@unsafe def parse_dht.while_52(_fuel_52: Nat, _cond: Bool, +q: P.U64, +end: P.U64, +src: List<&2, U32>, +huff: List<&2, P.I32>) -> Bool:
  match _fuel_52 _cond:
    case 0n _:
      parse_dht.while_exit_53(q, end, src, huff)
    case 1n+_ False{}:
      parse_dht.while_exit_53(q, end, src, huff)
    case 1n+_fuel_52 True{}:
      +tc = P.U64.from_u32(U32.shrn(P.List.get_u32(src, P.U64.to_u32(q)), U32.to_nat({4 : U32})))
      +th = P.U64.from_u32(U32.and(P.List.get_u32(src, P.U64.to_u32(q)), {15 : U32}))
      +q = P.U64.add(q, {P.U64{0, 1} : P.U64})
      parse_dht.if_54(((P.U64.is_gt(tc, {P.U64{0, 1} : P.U64}) || P.U64.is_ge(th, {P.U64{0, 4} : P.U64})) || P.U64.is_gt(P.U64.add(q, {P.U64{0, 16} : P.U64}), end)), tc, th, huff, src, q, end, _fuel_52)

def parse_dht(+src: List<&2, U32>, +p: P.U64, +end: P.U64, +huff: List<&2, P.I32>) -> Bool:
  +q = p
  parse_dht.while_52(U32.to_nat(65536), P.U64.is_lt(q, end), q, end, src, huff)

def clear_meta_and_tables.while_exit_67(+s: P.U64, +huff: List<&2, P.I32>) -> Unit:
  Unit{}

def clear_meta_and_tables.while_66(_fuel_66: Nat, _cond: Bool, +s: P.U64, +huff: List<&2, P.I32>) -> Unit:
  match _fuel_66 _cond:
    case 0n _:
      clear_meta_and_tables.while_exit_67(s, huff)
    case 1n+_ False{}:
      clear_meta_and_tables.while_exit_67(s, huff)
    case 1n+_fuel_66 True{}:
      +huff = P.List.set_at(P.I32, huff, U32.to_nat(P.U64.to_u32(P.U64.mul(s, M_jmeta.H_STRIDE()))), P.I32.from_u32(0))
      +s = P.U64.add(s, {P.U64{0, 1} : P.U64})
      clear_meta_and_tables.while_66(_fuel_66, (P.U64.is_lt(s, {P.U64{0, 8} : P.U64}) && P.U64.is_lt(P.U64.mul(s, M_jmeta.H_STRIDE()), P.U64.from_u32(P.List.len_u32(P.I32, huff)))), s, huff)

def clear_meta_and_tables.while_exit_65(+t: P.U64, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>) -> Unit:
  +s = {P.U64{0, 0} : P.U64}
  clear_meta_and_tables.while_66(U32.to_nat(65536), (P.U64.is_lt(s, {P.U64{0, 8} : P.U64}) && P.U64.is_lt(P.U64.mul(s, M_jmeta.H_STRIDE()), P.U64.from_u32(P.List.len_u32(P.I32, huff)))), s, huff)

def clear_meta_and_tables.while_64(_fuel_64: Nat, _cond: Bool, +t: P.U64, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>) -> Unit:
  match _fuel_64 _cond:
    case 0n _:
      clear_meta_and_tables.while_exit_65(t, qt, huff)
    case 1n+_ False{}:
      clear_meta_and_tables.while_exit_65(t, qt, huff)
    case 1n+_fuel_64 True{}:
      +qt = P.List.set_at(P.I32, qt, U32.to_nat(P.U64.to_u32(P.U64.add({P.U64{0, 256} : P.U64}, t))), P.I32.from_u32(0))
      +t = P.U64.add(t, {P.U64{0, 1} : P.U64})
      clear_meta_and_tables.while_64(_fuel_64, (P.U64.is_lt(t, {P.U64{0, 4} : P.U64}) && P.U64.is_lt(P.U64.add({P.U64{0, 256} : P.U64}, t), P.U64.from_u32(P.List.len_u32(P.I32, qt)))), t, qt, huff)

def clear_meta_and_tables.while_exit_63(+i: P.U64, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>) -> Unit:
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_ADOBE())), P.I32.from_u32(255))
  +t = {P.U64{0, 0} : P.U64}
  clear_meta_and_tables.while_64(U32.to_nat(65536), (P.U64.is_lt(t, {P.U64{0, 4} : P.U64}) && P.U64.is_lt(P.U64.add({P.U64{0, 256} : P.U64}, t), P.U64.from_u32(P.List.len_u32(P.I32, qt)))), t, qt, huff)

def clear_meta_and_tables.while_62(_fuel_62: Nat, _cond: Bool, +i: P.U64, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>) -> Unit:
  match _fuel_62 _cond:
    case 0n _:
      clear_meta_and_tables.while_exit_63(i, meta, qt, huff)
    case 1n+_ False{}:
      clear_meta_and_tables.while_exit_63(i, meta, qt, huff)
    case 1n+_fuel_62 True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(i)), P.I32.from_u32(0))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      clear_meta_and_tables.while_62(_fuel_62, (P.U64.is_lt(i, M_jmeta.META_MIN_LEN()) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, meta)))), i, meta, qt, huff)

def clear_meta_and_tables(+meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  clear_meta_and_tables.while_62(U32.to_nat(65536), (P.U64.is_lt(i, M_jmeta.META_MIN_LEN()) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, meta)))), i, meta, qt, huff)

def sof_read_comp.while_exit_72(+j: P.U64, +i: P.U64, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def sof_read_comp.if_73(cond: Bool, +j: P.U64, +i: P.U64, +_fuel_71: Nat, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      sof_read_comp.while_71(_fuel_71, P.U64.is_lt(j, i), j, i, meta, base)

@unsafe def sof_read_comp.while_71(_fuel_71: Nat, _cond: Bool, +j: P.U64, +i: P.U64, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  match _fuel_71 _cond:
    case 0n _:
      sof_read_comp.while_exit_72(j, i, meta, base)
    case 1n+_ False{}:
      sof_read_comp.while_exit_72(j, i, meta, base)
    case 1n+_fuel_71 True{}:
      sof_read_comp.if_73(P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(j, M_jmeta.M_STRIDE()), M_jmeta.M_ID()))), P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_ID())))), j, i, _fuel_71, meta, base)

def sof_read_comp.while_exit_75(+j: P.U64, +i: P.U64, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def sof_read_comp.if_76(cond: Bool, +j: P.U64, +i: P.U64, +_fuel_74: Nat, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      sof_read_comp.while_74(_fuel_74, P.U64.is_lt(j, i), j, i, meta, base)

@unsafe def sof_read_comp.while_74(_fuel_74: Nat, _cond: Bool, +j: P.U64, +i: P.U64, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  match _fuel_74 _cond:
    case 0n _:
      sof_read_comp.while_exit_75(j, i, meta, base)
    case 1n+_ False{}:
      sof_read_comp.while_exit_75(j, i, meta, base)
    case 1n+_fuel_74 True{}:
      sof_read_comp.if_76(P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(j, M_jmeta.M_STRIDE()), M_jmeta.M_ID()))), P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_ID())))), j, i, _fuel_74, meta, base)

def sof_read_comp.if_70(cond: Bool, +meta: List<&2, P.I32>, +tv: P.U64, +i: P.U64, +base: P.U64) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_VMAX())), P.I32.from_u32(P.U64.to_u32(tv)))
      +j = {P.U64{0, 0} : P.U64}
      sof_read_comp.while_71(U32.to_nat(65536), P.U64.is_lt(j, i), j, i, meta, base)
    case False{}:
      +j = {P.U64{0, 0} : P.U64}
      sof_read_comp.while_74(U32.to_nat(65536), P.U64.is_lt(j, i), j, i, meta, base)

def sof_read_comp.while_exit_79(+j: P.U64, +i: P.U64, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def sof_read_comp.if_80(cond: Bool, +j: P.U64, +i: P.U64, +_fuel_78: Nat, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      sof_read_comp.while_78(_fuel_78, P.U64.is_lt(j, i), j, i, meta, base)

@unsafe def sof_read_comp.while_78(_fuel_78: Nat, _cond: Bool, +j: P.U64, +i: P.U64, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  match _fuel_78 _cond:
    case 0n _:
      sof_read_comp.while_exit_79(j, i, meta, base)
    case 1n+_ False{}:
      sof_read_comp.while_exit_79(j, i, meta, base)
    case 1n+_fuel_78 True{}:
      sof_read_comp.if_80(P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(j, M_jmeta.M_STRIDE()), M_jmeta.M_ID()))), P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_ID())))), j, i, _fuel_78, meta, base)

def sof_read_comp.while_exit_82(+j: P.U64, +i: P.U64, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def sof_read_comp.if_83(cond: Bool, +j: P.U64, +i: P.U64, +_fuel_81: Nat, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      sof_read_comp.while_81(_fuel_81, P.U64.is_lt(j, i), j, i, meta, base)

@unsafe def sof_read_comp.while_81(_fuel_81: Nat, _cond: Bool, +j: P.U64, +i: P.U64, +meta: List<&2, P.I32>, +base: P.U64) -> Bool:
  match _fuel_81 _cond:
    case 0n _:
      sof_read_comp.while_exit_82(j, i, meta, base)
    case 1n+_ False{}:
      sof_read_comp.while_exit_82(j, i, meta, base)
    case 1n+_fuel_81 True{}:
      sof_read_comp.if_83(P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(j, M_jmeta.M_STRIDE()), M_jmeta.M_ID()))), P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_ID())))), j, i, _fuel_81, meta, base)

def sof_read_comp.if_77(cond: Bool, +meta: List<&2, P.I32>, +tv: P.U64, +i: P.U64, +base: P.U64) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_VMAX())), P.I32.from_u32(P.U64.to_u32(tv)))
      +j = {P.U64{0, 0} : P.U64}
      sof_read_comp.while_78(U32.to_nat(65536), P.U64.is_lt(j, i), j, i, meta, base)
    case False{}:
      +j = {P.U64{0, 0} : P.U64}
      sof_read_comp.while_81(U32.to_nat(65536), P.U64.is_lt(j, i), j, i, meta, base)

def sof_read_comp.if_69(cond: Bool, +meta: List<&2, P.I32>, +th: P.U64, +tv: P.U64, +i: P.U64, +base: P.U64) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_HMAX())), P.I32.from_u32(P.U64.to_u32(th)))
      sof_read_comp.if_70(P.U64.is_gt(tv, P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_VMAX()))))), meta, tv, i, base)
    case False{}:
      sof_read_comp.if_77(P.U64.is_gt(tv, P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_VMAX()))))), meta, tv, i, base)

def sof_read_comp.if_68(cond: Bool, +i: P.U64, +meta: List<&2, P.I32>, +src: List<&2, U32>, +q: P.U64, +th: P.U64, +tv: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +base = P.U64.mul(i, M_jmeta.M_STRIDE())
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_ID()))), P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(q))))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_H()))), P.I32.from_u32(P.U64.to_u32(th)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_V()))), P.I32.from_u32(P.U64.to_u32(tv)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_TQ()))), P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 2} : P.U64})))))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_RSV15()))), P.I32.from_u32(0))
      sof_read_comp.if_69(P.U64.is_gt(th, P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_HMAX()))))), meta, th, tv, i, base)

def sof_read_comp(+src: List<&2, U32>, +q: P.U64, +meta: List<&2, P.I32>, +i: P.U64) -> Bool:
  +th = P.U64.from_u32(U32.shrn(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 1} : P.U64}))), U32.to_nat({4 : U32})))
  +tv = P.U64.from_u32(U32.and(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 1} : P.U64}))), {15 : U32}))
  sof_read_comp.if_68(((((P.U64.is_lt(th, {P.U64{0, 1} : P.U64}) || P.U64.is_gt(th, {P.U64{0, 4} : P.U64})) || P.U64.is_lt(tv, {P.U64{0, 1} : P.U64})) || P.U64.is_gt(tv, {P.U64{0, 4} : P.U64})) || U32.is_ge(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 2} : P.U64}))), {4 : U32})), i, meta, src, q, th, tv)

def init_sof_comp.if_85(cond: Bool, +meta: List<&2, P.I32>, +base: P.U64, +blocks_prev: P.U64, +nblk: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_BOFF()))), P.I32.from_u32(P.U64.to_u32(blocks_prev)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_BLOCKS())), P.I32.from_u32(P.U64.to_u32(P.U64.add(blocks_prev, nblk))))
      {True{} : Bool}

def init_sof_comp.if_84(cond: Bool, +meta: List<&2, P.I32>, +base: P.U64, +cw: P.U64, +ch: P.U64, +gbx: P.U64, +gby: P.U64, +bw: P.U64, +bh: P.U64, +plane_prev: P.U64, +bytes: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_CW()))), P.I32.from_u32(P.U64.to_u32(cw)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_CH()))), P.I32.from_u32(P.U64.to_u32(ch)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_GBX()))), P.I32.from_u32(P.U64.to_u32(gbx)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_GBY()))), P.I32.from_u32(P.U64.to_u32(gby)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_BW()))), P.I32.from_u32(P.U64.to_u32(bw)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_BH()))), P.I32.from_u32(P.U64.to_u32(bh)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(base, M_jmeta.M_POFF()))), P.I32.from_u32(P.U64.to_u32(plane_prev)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_PLANE())), P.I32.from_u32(P.U64.to_u32(P.U64.add(plane_prev, bytes))))
      +blocks_prev = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_BLOCKS()))))
      +nblk = P.U64.mul(gbx, gby)
      init_sof_comp.if_85(P.U64.is_gt(P.U64.add(blocks_prev, nblk), P.U64.div({P.U64{0, 2147483647} : P.U64}, {P.U64{0, 64} : P.U64})), meta, base, blocks_prev, nblk)

def init_sof_comp(+meta: List<&2, P.I32>, +c: P.U64, +mcus_x: P.U64, +mcus_y: P.U64, +w: P.U64, +h: P.U64, +hmax: P.U64, +vmax: P.U64) -> Bool:
  +base = P.U64.mul(c, M_jmeta.M_STRIDE())
  +hs = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_H())))))
  +vs = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(base, M_jmeta.M_V())))))
  +cw = P.U64.div(P.U64.sub(P.U64.add(P.U64.mul(w, hs), hmax), {P.U64{0, 1} : P.U64}), hmax)
  +ch = P.U64.div(P.U64.sub(P.U64.add(P.U64.mul(h, vs), vmax), {P.U64{0, 1} : P.U64}), vmax)
  +gbx = P.U64.mul(mcus_x, hs)
  +gby = P.U64.mul(mcus_y, vs)
  +bw = P.U64.div(P.U64.add(cw, {P.U64{0, 7} : P.U64}), {P.U64{0, 8} : P.U64})
  +bh = P.U64.div(P.U64.add(ch, {P.U64{0, 7} : P.U64}), {P.U64{0, 8} : P.U64})
  +plane_prev = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_PLANE()))))
  +bytes = P.U64.mul(cw, ch)
  init_sof_comp.if_84(P.U64.is_gt(P.U64.add(plane_prev, bytes), {P.U64{0, 2147483647} : P.U64}), meta, base, cw, ch, gbx, gby, bw, bh, plane_prev, bytes)

def init_sof_grid.if_86(cond: Bool) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(1)
    case False{}:
      P.I32.from_u32(0)

def init_sof_grid.while_exit_88(+c: P.U64, +nf: P.U64, +meta: List<&2, P.I32>, +mcus_x: P.U64, +mcus_y: P.U64, +w: P.U64, +h: P.U64, +hmax: P.U64, +vmax: P.U64) -> Bool:
  {True{} : Bool}

@unsafe def init_sof_grid.if_89(cond: Bool, +c: P.U64, +nf: P.U64, +_fuel_87: Nat, +meta: List<&2, P.I32>, +mcus_x: P.U64, +mcus_y: P.U64, +w: P.U64, +h: P.U64, +hmax: P.U64, +vmax: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +c = P.U64.add(c, {P.U64{0, 1} : P.U64})
      init_sof_grid.while_87(_fuel_87, P.U64.is_lt(c, nf), c, nf, meta, mcus_x, mcus_y, w, h, hmax, vmax)

@unsafe def init_sof_grid.while_87(_fuel_87: Nat, _cond: Bool, +c: P.U64, +nf: P.U64, +meta: List<&2, P.I32>, +mcus_x: P.U64, +mcus_y: P.U64, +w: P.U64, +h: P.U64, +hmax: P.U64, +vmax: P.U64) -> Bool:
  match _fuel_87 _cond:
    case 0n _:
      init_sof_grid.while_exit_88(c, nf, meta, mcus_x, mcus_y, w, h, hmax, vmax)
    case 1n+_ False{}:
      init_sof_grid.while_exit_88(c, nf, meta, mcus_x, mcus_y, w, h, hmax, vmax)
    case 1n+_fuel_87 True{}:
      init_sof_grid.if_89(Bool.not(init_sof_comp(meta, c, mcus_x, mcus_y, w, h, hmax, vmax)), c, nf, _fuel_87, meta, mcus_x, mcus_y, w, h, hmax, vmax)

def init_sof_grid(+w: P.U64, +h: P.U64, +nf: P.U64, +m: U32, +hmax: P.U64, +vmax: P.U64, +meta: List<&2, P.I32>) -> Bool:
  +mcus_x = P.U64.div(P.U64.sub(P.U64.add(w, P.U64.mul({P.U64{0, 8} : P.U64}, hmax)), {P.U64{0, 1} : P.U64}), P.U64.mul({P.U64{0, 8} : P.U64}, hmax))
  +mcus_y = P.U64.div(P.U64.sub(P.U64.add(h, P.U64.mul({P.U64{0, 8} : P.U64}, vmax)), {P.U64{0, 1} : P.U64}), P.U64.mul({P.U64{0, 8} : P.U64}, vmax))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_W())), P.I32.from_u32(P.U64.to_u32(w)))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_H())), P.I32.from_u32(P.U64.to_u32(h)))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_NCOMP())), P.I32.from_u32(P.U64.to_u32(nf)))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_HMAX())), P.I32.from_u32(P.U64.to_u32(hmax)))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_VMAX())), P.I32.from_u32(P.U64.to_u32(vmax)))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_PROG())), init_sof_grid.if_86(U32.is_eq(m, {194 : U32})))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_SOFM())), P.I32.from_u32(m))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_BLOCKS())), P.I32.from_u32(0))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_PLANE())), P.I32.from_u32(0))
  +c = {P.U64{0, 0} : P.U64}
  init_sof_grid.while_87(U32.to_nat(65536), P.U64.is_lt(c, nf), c, nf, meta, mcus_x, mcus_y, w, h, hmax, vmax)

def parse_sof_full.while_exit_94(+i: P.U64, +nf: P.U64, +src: List<&2, U32>, +p: P.U64, +meta: List<&2, P.I32>, +w: P.U64, +h: P.U64, +m: U32) -> Bool:
  +hmax = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_HMAX()))))
  +vmax = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_VMAX()))))
  init_sof_grid(w, h, nf, m, hmax, vmax, meta)

@unsafe def parse_sof_full.if_95(cond: Bool, +i: P.U64, +nf: P.U64, +_fuel_93: Nat, +src: List<&2, U32>, +p: P.U64, +meta: List<&2, P.I32>, +w: P.U64, +h: P.U64, +m: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_sof_full.while_93(_fuel_93, P.U64.is_lt(i, nf), i, nf, src, p, meta, w, h, m)

@unsafe def parse_sof_full.while_93(_fuel_93: Nat, _cond: Bool, +i: P.U64, +nf: P.U64, +src: List<&2, U32>, +p: P.U64, +meta: List<&2, P.I32>, +w: P.U64, +h: P.U64, +m: U32) -> Bool:
  match _fuel_93 _cond:
    case 0n _:
      parse_sof_full.while_exit_94(i, nf, src, p, meta, w, h, m)
    case 1n+_ False{}:
      parse_sof_full.while_exit_94(i, nf, src, p, meta, w, h, m)
    case 1n+_fuel_93 True{}:
      parse_sof_full.if_95(Bool.not(sof_read_comp(src, P.U64.add(P.U64.add(p, {P.U64{0, 6} : P.U64}), P.U64.mul(i, {P.U64{0, 3} : P.U64})), meta, i)), i, nf, _fuel_93, src, p, meta, w, h, m)

def parse_sof_full.if_92(cond: Bool, +meta: List<&2, P.I32>, +nf: P.U64, +src: List<&2, U32>, +p: P.U64, +w: P.U64, +h: P.U64, +m: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_HMAX())), P.I32.from_u32(1))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_VMAX())), P.I32.from_u32(1))
      +i = {P.U64{0, 0} : P.U64}
      parse_sof_full.while_93(U32.to_nat(65536), P.U64.is_lt(i, nf), i, nf, src, p, meta, w, h, m)

def parse_sof_full.if_91(cond: Bool, +p: P.U64, +nf: P.U64, +end: P.U64, +meta: List<&2, P.I32>, +src: List<&2, U32>, +w: P.U64, +h: P.U64, +m: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      parse_sof_full.if_92(P.U64.is_gt(P.U64.add(P.U64.add(p, {P.U64{0, 6} : P.U64}), P.U64.mul({P.U64{0, 3} : P.U64}, nf)), end), meta, nf, src, p, w, h, m)

def parse_sof_full.if_90(cond: Bool, +src: List<&2, U32>, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>, +m: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +prec = P.List.get_u32(src, P.U64.to_u32(p))
      +h = P.U64.from_u32(read_u16be(src, P.U64.add(p, {P.U64{0, 1} : P.U64})))
      +w = P.U64.from_u32(read_u16be(src, P.U64.add(p, {P.U64{0, 3} : P.U64})))
      +nf = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(p, {P.U64{0, 5} : P.U64}))))
      parse_sof_full.if_91(((((((U32.is_ne(prec, {8 : U32}) || P.U64.is_eq(w, {P.U64{0, 0} : P.U64})) || P.U64.is_eq(h, {P.U64{0, 0} : P.U64})) || P.U64.is_gt(w, {P.U64{0, 65535} : P.U64})) || P.U64.is_gt(h, {P.U64{0, 65535} : P.U64})) || P.U64.is_lt(nf, {P.U64{0, 1} : P.U64})) || P.U64.is_gt(nf, {P.U64{0, 4} : P.U64})), p, nf, end, meta, src, w, h, m)

def parse_sof_full(+src: List<&2, U32>, +m: U32, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>) -> Bool:
  parse_sof_full.if_90(((P.I32.is_ne(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SOFM())), P.I32.from_u32(0)) || P.U64.is_gt(end, P.U64.from_u32(P.List.len_u32(U32, src)))) || P.U64.is_gt(P.U64.add(p, {P.U64{0, 6} : P.U64}), end)), src, p, end, meta, m)

def parse_dri.if_96(cond: Bool, +meta: List<&2, P.I32>, +src: List<&2, U32>, +p: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_DRI())), P.I32.from_u32(read_u16be(src, p)))
      {True{} : Bool}

def parse_dri(+src: List<&2, U32>, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>) -> Bool:
  parse_dri.if_96((P.U64.is_ne(P.U64.sub(end, p), {P.U64{0, 2} : P.U64}) || P.U64.is_gt(P.U64.add(p, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src)))), meta, src, p)

def find_comp.while_exit_98(+i: P.U64, +nf: P.U64, +meta: List<&2, P.I32>, +cid: P.I32) -> P.I32:
  P.I32.neg(P.I32.from_u32(1))

@unsafe def find_comp.if_99(cond: Bool, +i: P.U64, +nf: P.U64, +_fuel_97: Nat, +meta: List<&2, P.I32>, +cid: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(P.U64.to_u32(i))
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      find_comp.while_97(_fuel_97, P.U64.is_lt(i, nf), i, nf, meta, cid)

@unsafe def find_comp.while_97(_fuel_97: Nat, _cond: Bool, +i: P.U64, +nf: P.U64, +meta: List<&2, P.I32>, +cid: P.I32) -> P.I32:
  match _fuel_97 _cond:
    case 0n _:
      find_comp.while_exit_98(i, nf, meta, cid)
    case 1n+_ False{}:
      find_comp.while_exit_98(i, nf, meta, cid)
    case 1n+_fuel_97 True{}:
      find_comp.if_99(P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(P.U64.add(P.U64.mul(i, M_jmeta.M_STRIDE()), M_jmeta.M_ID()))), cid), i, nf, _fuel_97, meta, cid)

def find_comp(+meta: List<&2, P.I32>, +cid: P.I32) -> P.I32:
  +nf = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NCOMP()))))
  +i = {P.U64{0, 0} : P.U64}
  find_comp.while_97(U32.to_nat(65536), P.U64.is_lt(i, nf), i, nf, meta, cid)

def validate_scan_params.if_104(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def validate_scan_params.if_103(cond: Bool, +ah: P.U64, +al: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      validate_scan_params.if_104((P.U64.is_ne(ah, {P.U64{0, 0} : P.U64}) && P.U64.is_ne(al, P.U64.sub(ah, {P.U64{0, 1} : P.U64}))))

def validate_scan_params.if_106(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      {True{} : Bool}

def validate_scan_params.if_105(cond: Bool, +ah: P.U64, +al: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      validate_scan_params.if_106((P.U64.is_ne(ah, {P.U64{0, 0} : P.U64}) && P.U64.is_ne(al, P.U64.sub(ah, {P.U64{0, 1} : P.U64}))))

def validate_scan_params.if_102(cond: Bool, +se: P.U64, +ah: P.U64, +al: P.U64, +ns: P.U64) -> Bool:
  match cond:
    case True{}:
      validate_scan_params.if_103(P.U64.is_ne(se, {P.U64{0, 0} : P.U64}), ah, al)
    case False{}:
      validate_scan_params.if_105(P.U64.is_ne(ns, {P.U64{0, 1} : P.U64}), ah, al)

def validate_scan_params.if_101(cond: Bool, +ss: P.U64, +se: P.U64, +ah: P.U64, +al: P.U64, +ns: P.U64) -> Bool:
  match cond:
    case True{}:
      (((P.U64.is_eq(ss, {P.U64{0, 0} : P.U64}) && P.U64.is_eq(se, {P.U64{0, 63} : P.U64})) && P.U64.is_eq(ah, {P.U64{0, 0} : P.U64})) && P.U64.is_eq(al, {P.U64{0, 0} : P.U64}))
    case False{}:
      validate_scan_params.if_102(P.U64.is_eq(ss, {P.U64{0, 0} : P.U64}), se, ah, al, ns)

def validate_scan_params.if_100(cond: Bool, +prog: Bool, +ss: P.U64, +se: P.U64, +ah: P.U64, +al: P.U64, +ns: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      validate_scan_params.if_101(Bool.not(prog), ss, se, ah, al, ns)

def validate_scan_params(+meta: List<&2, P.I32>, +ns: P.U64, +ss: P.U64, +se: P.U64, +ah: P.U64, +al: P.U64) -> Bool:
  +prog = P.I32.is_ne(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_PROG())), P.I32.from_u32(0))
  validate_scan_params.if_100(((((P.U64.is_ge(ss, {P.U64{0, 64} : P.U64}) || P.U64.is_ge(se, {P.U64{0, 64} : P.U64})) || P.U64.is_gt(ss, se)) || P.U64.is_gt(ah, {P.U64{0, 14} : P.U64})) || P.U64.is_gt(al, {P.U64{0, 13} : P.U64})), prog, ss, se, ah, al, ns)

def parse_sos_header.if_111(cond: Bool, +meta: List<&2, P.I32>, +ns: P.U64, +ss: P.U64, +se: P.U64, +ah: P.U64, +al: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_NS())), P.I32.from_u32(P.U64.to_u32(ns)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_SS())), P.I32.from_u32(P.U64.to_u32(ss)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_SE())), P.I32.from_u32(P.U64.to_u32(se)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_AH())), P.I32.from_u32(P.U64.to_u32(ah)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_AL())), P.I32.from_u32(P.U64.to_u32(al)))
      {True{} : Bool}

def parse_sos_header.while_exit_110(+i: P.U64, +ns: P.U64, +src: List<&2, U32>, +p: P.U64, +meta: List<&2, P.I32>) -> Bool:
  +q = P.U64.add(P.U64.add(p, {P.U64{0, 1} : P.U64}), P.U64.mul({P.U64{0, 2} : P.U64}, ns))
  +ss = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(q)))
  +se = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 1} : P.U64}))))
  +ah = P.U64.from_u32(U32.shrn(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 2} : P.U64}))), U32.to_nat({4 : U32})))
  +al = P.U64.from_u32(U32.and(P.List.get_u32(src, P.U64.to_u32(P.U64.add(q, {P.U64{0, 2} : P.U64}))), {15 : U32}))
  parse_sos_header.if_111(Bool.not(validate_scan_params(meta, ns, ss, se, ah, al)), meta, ns, ss, se, ah, al)

@unsafe def parse_sos_header.if_113(cond: Bool, +meta: List<&2, P.I32>, +c: P.U64, +dc: P.U64, +ac: P.U64, +i: P.U64, +ns: P.U64, +_fuel_109: Nat, +src: List<&2, U32>, +p: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_DC()))), P.I32.from_u32(P.U64.to_u32(dc)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(P.U64.mul(c, M_jmeta.M_STRIDE()), M_jmeta.M_AC()))), P.I32.from_u32(P.U64.to_u32(ac)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(P.U64.add(M_jmeta.G_SCAN0(), i))), P.I32.from_u32(P.U64.to_u32(c)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_sos_header.while_109(_fuel_109, P.U64.is_lt(i, ns), i, ns, src, p, meta)

def parse_sos_header.if_112(cond: Bool, +ci: P.I32, +sel: U32, +meta: List<&2, P.I32>, +i: P.U64, +ns: P.U64, +_fuel_109: Nat, +src: List<&2, U32>, +p: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +c = P.I64.to_u64(P.I64.from_i32(ci))
      +dc = P.U64.from_u32(U32.shrn(sel, U32.to_nat({4 : U32})))
      +ac = P.U64.from_u32(U32.and(sel, {15 : U32}))
      parse_sos_header.if_113((P.U64.is_ge(dc, {P.U64{0, 4} : P.U64}) || P.U64.is_ge(ac, {P.U64{0, 4} : P.U64})), meta, c, dc, ac, i, ns, _fuel_109, src, p)

@unsafe def parse_sos_header.while_109(_fuel_109: Nat, _cond: Bool, +i: P.U64, +ns: P.U64, +src: List<&2, U32>, +p: P.U64, +meta: List<&2, P.I32>) -> Bool:
  match _fuel_109 _cond:
    case 0n _:
      parse_sos_header.while_exit_110(i, ns, src, p, meta)
    case 1n+_ False{}:
      parse_sos_header.while_exit_110(i, ns, src, p, meta)
    case 1n+_fuel_109 True{}:
      +cid = P.I32.from_u32(P.List.get_u32(src, P.U64.to_u32(P.U64.add(P.U64.add(p, {P.U64{0, 1} : P.U64}), P.U64.mul({P.U64{0, 2} : P.U64}, i)))))
      +sel = P.List.get_u32(src, P.U64.to_u32(P.U64.add(P.U64.add(p, {P.U64{0, 2} : P.U64}), P.U64.mul({P.U64{0, 2} : P.U64}, i))))
      +ci = find_comp(meta, cid)
      parse_sos_header.if_112(P.I32.is_lt(ci, P.I32.from_u32(0)), ci, sel, meta, i, ns, _fuel_109, src, p)

def parse_sos_header.if_108(cond: Bool, +ns: P.U64, +src: List<&2, U32>, +p: P.U64, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      parse_sos_header.while_109(U32.to_nat(65536), P.U64.is_lt(i, ns), i, ns, src, p, meta)

def parse_sos_header.if_107(cond: Bool, +src: List<&2, U32>, +p: P.U64, +meta: List<&2, P.I32>, +end: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +ns = P.U64.from_u32(P.List.get_u32(src, P.U64.to_u32(p)))
      +nf = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NCOMP()))))
      parse_sos_header.if_108((((P.U64.is_lt(ns, {P.U64{0, 1} : P.U64}) || P.U64.is_gt(ns, nf)) || P.U64.is_gt(ns, {P.U64{0, 4} : P.U64})) || P.U64.is_gt(P.U64.add(P.U64.add(P.U64.add(p, {P.U64{0, 1} : P.U64}), P.U64.mul({P.U64{0, 2} : P.U64}, ns)), {P.U64{0, 3} : P.U64}), end)), ns, src, p, meta)

def parse_sos_header(+src: List<&2, U32>, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>) -> Bool:
  parse_sos_header.if_107(((P.U64.is_gt(end, P.U64.from_u32(P.List.len_u32(U32, src))) || P.U64.is_gt(P.U64.add(p, {P.U64{0, 1} : P.U64}), end)) || P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SOFM())), P.I32.from_u32(0))), src, p, meta, end)

def handle_header_marker.if_118(cond: Bool, +meta: List<&2, P.I32>, +x: P.I32) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_ADOBE())), x)
      {True{} : Bool}
    case False{}:
      {True{} : Bool}

def handle_header_marker.if_119(cond: Bool, +src: List<&2, U32>, +m: U32, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      parse_sof_full(src, m, p, end, meta)
    case False{}:
      {True{} : Bool}

def handle_header_marker.if_117(cond: Bool, +src: List<&2, U32>, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>, +m: U32) -> Bool:
  match cond:
    case True{}:
      +x = parse_app14_xform(src, p, end)
      handle_header_marker.if_118((P.I32.is_ge(x, P.I32.from_u32(0)) && P.I32.is_le(x, P.I32.from_u32(2))), meta, x)
    case False{}:
      handle_header_marker.if_119(((U32.is_eq(m, {192 : U32}) || U32.is_eq(m, {193 : U32})) || U32.is_eq(m, {194 : U32})), src, m, p, end, meta)

def handle_header_marker.if_116(cond: Bool, +src: List<&2, U32>, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>, +m: U32) -> Bool:
  match cond:
    case True{}:
      parse_dri(src, p, end, meta)
    case False{}:
      handle_header_marker.if_117(U32.is_eq(m, {238 : U32}), src, p, end, meta, m)

def handle_header_marker.if_115(cond: Bool, +src: List<&2, U32>, +p: P.U64, +end: P.U64, +huff: List<&2, P.I32>, +m: U32, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      parse_dht(src, p, end, huff)
    case False{}:
      handle_header_marker.if_116(U32.is_eq(m, {221 : U32}), src, p, end, meta, m)

def handle_header_marker.if_114(cond: Bool, +src: List<&2, U32>, +p: P.U64, +end: P.U64, +qt: List<&2, P.I32>, +m: U32, +huff: List<&2, P.I32>, +meta: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      parse_dqt(src, p, end, qt)
    case False{}:
      handle_header_marker.if_115(U32.is_eq(m, {196 : U32}), src, p, end, huff, m, meta)

def handle_header_marker(+src: List<&2, U32>, +m: U32, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>) -> Bool:
  handle_header_marker.if_114(U32.is_eq(m, {219 : U32}), src, p, end, qt, m, huff, meta)

def prepare_scan_buffers.while_exit_125(+j: P.U64, +plane_bytes: P.U64, +planes: List<&2, U32>) -> Bool:
  {True{} : Bool}

def prepare_scan_buffers.while_124(_fuel_124: Nat, _cond: Bool, +j: P.U64, +plane_bytes: P.U64, +planes: List<&2, U32>) -> Bool:
  match _fuel_124 _cond:
    case 0n _:
      prepare_scan_buffers.while_exit_125(j, plane_bytes, planes)
    case 1n+_ False{}:
      prepare_scan_buffers.while_exit_125(j, plane_bytes, planes)
    case 1n+_fuel_124 True{}:
      +planes = P.List.set_at(U32, planes, U32.to_nat(P.U64.to_u32(j)), {128 : U32})
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      prepare_scan_buffers.while_124(_fuel_124, (P.U64.is_lt(j, plane_bytes) && P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(U32, planes)))), j, plane_bytes, planes)

def prepare_scan_buffers.while_exit_123(+i: P.U64, +blocks: P.U64, +coeffs: List<&2, P.I32>, +plane_bytes: P.U64, +planes: List<&2, U32>) -> Bool:
  +j = {P.U64{0, 0} : P.U64}
  prepare_scan_buffers.while_124(U32.to_nat(65536), (P.U64.is_lt(j, plane_bytes) && P.U64.is_lt(j, P.U64.from_u32(P.List.len_u32(U32, planes)))), j, plane_bytes, planes)

def prepare_scan_buffers.while_122(_fuel_122: Nat, _cond: Bool, +i: P.U64, +blocks: P.U64, +coeffs: List<&2, P.I32>, +plane_bytes: P.U64, +planes: List<&2, U32>) -> Bool:
  match _fuel_122 _cond:
    case 0n _:
      prepare_scan_buffers.while_exit_123(i, blocks, coeffs, plane_bytes, planes)
    case 1n+_ False{}:
      prepare_scan_buffers.while_exit_123(i, blocks, coeffs, plane_bytes, planes)
    case 1n+_fuel_122 True{}:
      +coeffs = P.List.set_at(P.I32, coeffs, U32.to_nat(P.U64.to_u32(i)), P.I32.from_u32(0))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      prepare_scan_buffers.while_122(_fuel_122, (P.U64.is_lt(i, P.U64.mul(blocks, {P.U64{0, 64} : P.U64})) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, coeffs)))), i, blocks, coeffs, plane_bytes, planes)

def prepare_scan_buffers.if_121(cond: Bool, +blocks: P.U64, +coeffs: List<&2, P.I32>, +plane_bytes: P.U64, +planes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      prepare_scan_buffers.while_122(U32.to_nat(65536), (P.U64.is_lt(i, P.U64.mul(blocks, {P.U64{0, 64} : P.U64})) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I32, coeffs)))), i, blocks, coeffs, plane_bytes, planes)

def prepare_scan_buffers.if_120(cond: Bool, +w: P.U64, +h: P.U64, +out_rgba: List<&2, U32>, +blocks: P.U64, +coeffs: List<&2, P.I32>, +plane_bytes: P.U64, +planes: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      prepare_scan_buffers.if_121(((P.U64.is_eq(w, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(h, {P.U64{0, 0} : P.U64})) || P.U64.is_gt(P.U64.mul(P.U64.mul(w, h), {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba)))), blocks, coeffs, plane_bytes, planes)

def prepare_scan_buffers(+meta: List<&2, P.I32>, +out_rgba: List<&2, U32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>) -> Bool:
  +blocks = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_BLOCKS()))))
  +plane_bytes = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_PLANE()))))
  +w = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_W()))))
  +h = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_H()))))
  prepare_scan_buffers.if_120(((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, coeffs)), {P.U64{0, 64} : P.U64}) || P.U64.is_gt(blocks, P.U64.div(P.U64.from_u32(P.List.len_u32(P.I32, coeffs)), {P.U64{0, 64} : P.U64}))) || P.U64.is_gt(plane_bytes, P.U64.from_u32(P.List.len_u32(U32, planes)))), w, h, out_rgba, blocks, coeffs, plane_bytes, planes)

def handle_sos_marker.if_129(cond: Bool, +meta: List<&2, P.I32>, +sn: M_scan.JScanNext) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_SCANS())), P.I32.add(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SCANS())), P.I32.from_u32(1)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_POS())), P.I32.from_u32(P.U64.to_u32(M_scan.JScanNext.get_pos(sn))))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_PENDING())), M_scan.JScanNext.get_code(sn))
      P.I32.is_ge(M_scan.JScanNext.get_code(sn), P.I32.from_u32(0))

def handle_sos_marker.if_128(cond: Bool, +src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +end: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +sn = M_scan.decode_scan_cur(src, meta, huff, coeffs, end)
      handle_sos_marker.if_129(Bool.not(M_scan.JScanNext.get_ok(sn)), meta, sn)

def handle_sos_marker.if_127(cond: Bool, +meta: List<&2, P.I32>, +out_rgba: List<&2, U32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +src: List<&2, U32>, +huff: List<&2, P.I32>, +end: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      handle_sos_marker.if_128((P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SCANS())), P.I32.from_u32(0)) && Bool.not(prepare_scan_buffers(meta, out_rgba, coeffs, planes))), src, meta, huff, coeffs, end)

def handle_sos_marker.if_126(cond: Bool, +src: List<&2, U32>, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>, +out_rgba: List<&2, U32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +huff: List<&2, P.I32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      handle_sos_marker.if_127(Bool.not(parse_sos_header(src, p, end, meta)), meta, out_rgba, coeffs, planes, src, huff, end)

def handle_sos_marker(+src: List<&2, U32>, +meta: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +p: P.U64, +end: P.U64) -> Bool:
  handle_sos_marker.if_126((P.U64.is_gt(end, P.U64.from_u32(P.List.len_u32(U32, src))) || P.U64.is_gt(p, end)), src, p, end, meta, out_rgba, coeffs, planes, huff)

def marker_iteration.if_136(cond: Bool, +meta: List<&2, P.I32>, +end: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_POS())), P.I32.from_u32(P.U64.to_u32(end)))
      {True{} : Bool}

def marker_iteration.if_135(cond: Bool, +src: List<&2, U32>, +m: P.I32, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      marker_iteration.if_136(Bool.not(handle_header_marker(src, P.I32.to_u32(m), p, end, meta, qt, huff)), meta, end)
    case False{}:
      handle_sos_marker(src, meta, huff, coeffs, planes, out_rgba, p, end)

def marker_iteration.if_134(cond: Bool, +pos: P.U64, +l: P.U64, +m: P.I32, +src: List<&2, U32>, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +p = P.U64.add(pos, {P.U64{0, 2} : P.U64})
      +end = P.U64.add(pos, l)
      marker_iteration.if_135(P.I32.is_ne(m, P.I32.from_u32(218)), src, m, p, end, meta, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_133(cond: Bool, +src: List<&2, U32>, +pos: P.U64, +m: P.I32, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +l = P.U64.from_u32(read_u16be(src, pos))
      marker_iteration.if_134((P.U64.is_lt(l, {P.U64{0, 2} : P.U64}) || P.U64.is_gt(P.U64.add(pos, l), P.U64.from_u32(P.List.len_u32(U32, src)))), pos, l, m, src, meta, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_132(cond: Bool, +meta: List<&2, P.I32>, +pos: P.U64, +src: List<&2, U32>, +m: P.I32, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_POS())), P.I32.from_u32(P.U64.to_u32(pos)))
      {True{} : Bool}
    case False{}:
      marker_iteration.if_133(P.U64.is_gt(P.U64.add(pos, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), src, pos, m, meta, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_131(cond: Bool, +meta: List<&2, P.I32>, +pos: P.U64, +m: P.I32, +src: List<&2, U32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_POS())), P.I32.from_u32(P.U64.to_u32(pos)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_DONE())), P.I32.from_u32(1))
      {True{} : Bool}
    case False{}:
      marker_iteration.if_132(((P.I32.is_eq(m, P.I32.from_u32(216)) || P.I32.is_eq(m, P.I32.from_u32(1))) || (P.I32.is_ge(m, P.I32.from_u32(208)) && P.I32.is_le(m, P.I32.from_u32(215)))), meta, pos, src, m, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_143(cond: Bool, +meta: List<&2, P.I32>, +end: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_POS())), P.I32.from_u32(P.U64.to_u32(end)))
      {True{} : Bool}

def marker_iteration.if_142(cond: Bool, +src: List<&2, U32>, +m: P.I32, +p: P.U64, +end: P.U64, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      marker_iteration.if_143(Bool.not(handle_header_marker(src, P.I32.to_u32(m), p, end, meta, qt, huff)), meta, end)
    case False{}:
      handle_sos_marker(src, meta, huff, coeffs, planes, out_rgba, p, end)

def marker_iteration.if_141(cond: Bool, +pos: P.U64, +l: P.U64, +m: P.I32, +src: List<&2, U32>, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +p = P.U64.add(pos, {P.U64{0, 2} : P.U64})
      +end = P.U64.add(pos, l)
      marker_iteration.if_142(P.I32.is_ne(m, P.I32.from_u32(218)), src, m, p, end, meta, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_140(cond: Bool, +src: List<&2, U32>, +pos: P.U64, +m: P.I32, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +l = P.U64.from_u32(read_u16be(src, pos))
      marker_iteration.if_141((P.U64.is_lt(l, {P.U64{0, 2} : P.U64}) || P.U64.is_gt(P.U64.add(pos, l), P.U64.from_u32(P.List.len_u32(U32, src)))), pos, l, m, src, meta, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_139(cond: Bool, +meta: List<&2, P.I32>, +pos: P.U64, +src: List<&2, U32>, +m: P.I32, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_POS())), P.I32.from_u32(P.U64.to_u32(pos)))
      {True{} : Bool}
    case False{}:
      marker_iteration.if_140(P.U64.is_gt(P.U64.add(pos, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, src))), src, pos, m, meta, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_138(cond: Bool, +meta: List<&2, P.I32>, +pos: P.U64, +m: P.I32, +src: List<&2, U32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_POS())), P.I32.from_u32(P.U64.to_u32(pos)))
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_DONE())), P.I32.from_u32(1))
      {True{} : Bool}
    case False{}:
      marker_iteration.if_139(((P.I32.is_eq(m, P.I32.from_u32(216)) || P.I32.is_eq(m, P.I32.from_u32(1))) || (P.I32.is_ge(m, P.I32.from_u32(208)) && P.I32.is_le(m, P.I32.from_u32(215)))), meta, pos, src, m, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_137(cond: Bool, +m: P.I32, +mk: M_bitreader.JMarker, +pos: P.U64, +meta: List<&2, P.I32>, +src: List<&2, U32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +m = M_bitreader.JMarker.get_code(mk)
      +pos = M_bitreader.JMarker.get_pos(mk)
      marker_iteration.if_138(P.I32.is_eq(m, P.I32.from_u32(217)), meta, pos, m, src, qt, huff, coeffs, planes, out_rgba)

def marker_iteration.if_130(cond: Bool, +m: P.I32, +pending: P.I32, +meta: List<&2, P.I32>, +pos: P.U64, +src: List<&2, U32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      +m = pending
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_PENDING())), P.I32.neg(P.I32.from_u32(1)))
      marker_iteration.if_131(P.I32.is_eq(m, P.I32.from_u32(217)), meta, pos, m, src, qt, huff, coeffs, planes, out_rgba)
    case False{}:
      +mk = M_bitreader.jb_next_marker(src, pos)
      marker_iteration.if_137(Bool.not(M_bitreader.JMarker.get_ok(mk)), m, mk, pos, meta, src, qt, huff, coeffs, planes, out_rgba)

def marker_iteration(+src: List<&2, U32>, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  +pos = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_POS()))))
  +pending = P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_PENDING()))
  +m = {P.I32{0} : P.I32}
  marker_iteration.if_130(P.I32.is_ge(pending, P.I32.from_u32(0)), m, pending, meta, pos, src, qt, huff, coeffs, planes, out_rgba)

def drive_markers.while_exit_145(+meta: List<&2, P.I32>, +src: List<&2, U32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  (P.I32.is_ne(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SOFM())), P.I32.from_u32(0)) && P.I32.is_gt(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_SCANS())), P.I32.from_u32(0)))

@unsafe def drive_markers.if_148(cond: Bool, +meta: List<&2, P.I32>, +_fuel_144: Nat, +src: List<&2, U32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      drive_markers.while_144(_fuel_144, P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_DONE())), P.I32.from_u32(0)), meta, src, qt, huff, coeffs, planes, out_rgba)

def drive_markers.if_147(cond: Bool, +meta: List<&2, P.I32>, +src: List<&2, U32>, +_fuel_144: Nat, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      drive_markers.if_148((P.U64.is_gt(P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_POS())))), P.U64.from_u32(P.List.len_u32(U32, src))) || P.I32.is_gt(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_PENDING())), P.I32.from_u32(300))), meta, _fuel_144, src, qt, huff, coeffs, planes, out_rgba)

def drive_markers.if_146(cond: Bool, +src: List<&2, U32>, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>, +_fuel_144: Nat) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      drive_markers.if_147(Bool.not(marker_iteration(src, meta, qt, huff, coeffs, planes, out_rgba)), meta, src, _fuel_144, qt, huff, coeffs, planes, out_rgba)

@unsafe def drive_markers.while_144(_fuel_144: Nat, _cond: Bool, +meta: List<&2, P.I32>, +src: List<&2, U32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match _fuel_144 _cond:
    case 0n _:
      drive_markers.while_exit_145(meta, src, qt, huff, coeffs, planes, out_rgba)
    case 1n+_ False{}:
      drive_markers.while_exit_145(meta, src, qt, huff, coeffs, planes, out_rgba)
    case 1n+_fuel_144 True{}:
      +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_GUARD())), P.I32.add(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_GUARD())), P.I32.from_u32(1)))
      drive_markers.if_146(P.U64.is_gt(P.I64.to_u64(P.I64.from_i32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_GUARD())))), P.U64.add(P.U64.from_u32(P.List.len_u32(U32, src)), {P.U64{0, 16} : P.U64})), src, meta, qt, huff, coeffs, planes, out_rgba, _fuel_144)

def drive_markers(+src: List<&2, U32>, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_POS())), P.I32.from_u32(2))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_PENDING())), P.I32.neg(P.I32.from_u32(1)))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_DONE())), P.I32.from_u32(0))
  +meta = P.List.set_at(P.I32, meta, U32.to_nat(P.U64.to_u32(M_jmeta.G_GUARD())), P.I32.from_u32(0))
  drive_markers.while_144(U32.to_nat(65536), P.I32.is_eq(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_DONE())), P.I32.from_u32(0)), meta, src, qt, huff, coeffs, planes, out_rgba)

def decode_jpeg.if_153(cond: Bool, +meta: List<&2, P.I32>) -> JpegDecodeResult:
  match cond:
    case True{}:
      jpg_result_fail({6 : U32})
    case False{}:
      {JpegDecodeResult{P.I32.to_u32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_W()))), P.I32.to_u32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_H()))), P.I32.to_u32(P.List.get_i32(meta, P.U64.to_u32(M_jmeta.G_NCOMP()))), {True{} : Bool}, {0 : U32}} : JpegDecodeResult}

def decode_jpeg.if_152(cond: Bool, +meta: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> JpegDecodeResult:
  match cond:
    case True{}:
      jpg_result_fail({5 : U32})
    case False{}:
      decode_jpeg.if_153(Bool.not(M_color.convert_planes_rgba(meta, planes, out_rgba)), meta)

def decode_jpeg.if_151(cond: Bool, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> JpegDecodeResult:
  match cond:
    case True{}:
      jpg_result_fail({4 : U32})
    case False{}:
      decode_jpeg.if_152(Bool.not(M_idct.idct_all_planes(meta, qt, coeffs, planes)), meta, planes, out_rgba)

def decode_jpeg.if_150(cond: Bool, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +src: List<&2, U32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> JpegDecodeResult:
  match cond:
    case True{}:
      jpg_result_fail({2 : U32})
    case False{}:
      _ = clear_meta_and_tables(meta, qt, huff)
      decode_jpeg.if_151(Bool.not(drive_markers(src, meta, qt, huff, coeffs, planes, out_rgba)), meta, qt, coeffs, planes, out_rgba)

def decode_jpeg.if_149(cond: Bool, +src: List<&2, U32>, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>, +out_rgba: List<&2, U32>) -> JpegDecodeResult:
  match cond:
    case True{}:
      jpg_result_fail({1 : U32})
    case False{}:
      decode_jpeg.if_150((U32.is_ne(P.List.get_u32(src, {0 : U32}), {255 : U32}) || U32.is_ne(P.List.get_u32(src, {1 : U32}), {216 : U32})), meta, qt, huff, src, coeffs, planes, out_rgba)

def decode_jpeg(+src: List<&2, U32>, +out_rgba: List<&2, U32>, +meta: List<&2, P.I32>, +qt: List<&2, P.I32>, +huff: List<&2, P.I32>, +coeffs: List<&2, P.I32>, +planes: List<&2, U32>) -> JpegDecodeResult:
  decode_jpeg.if_149((((P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, meta)), M_jmeta.META_MIN_LEN()) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, qt)), M_jmeta.QT_LEN())) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(P.I32, huff)), M_jmeta.HUFF_LEN())) || P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), {P.U64{0, 4} : P.U64})), src, meta, qt, huff, coeffs, planes, out_rgba)
