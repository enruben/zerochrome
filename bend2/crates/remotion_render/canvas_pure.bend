import Base
import ../../rt/prim.bend as P
import ../remotion_core/layout.bend as L
import ./color.bend as C

# ============================================================================
# Idiomatic Pure Affine Bend2 Canvas (zero @unsafe, O(log N) in-place pixels)
# Threads Canvas -> Canvas via Bend2's single-owner Array<U32>.
# ============================================================================

type Canvas is Type:
  Canvas{width: U32, height: U32, clip: L.Rect, pixels: P.Buf}

def Canvas.new(+width: U32, +height: U32) -> Canvas:
  nbytes = (((width * height : U32) * {4 : U32}) : U32)
  clip = L.Rect.new(P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(width), P.I32.from_u32(height))
  Canvas{width, height, clip, P.Buf.new(nbytes, 0)}

def Canvas.in_clip(+clip: L.Rect, +x: P.I32, +y: P.I32) -> Bool:
  P.I32.is_ge(x, L.Rect.get_x(clip)) &&
  P.I32.is_lt(x, L.Rect.right(clip)) &&
  P.I32.is_ge(y, L.Rect.get_y(clip)) &&
  P.I32.is_lt(y, L.Rect.bottom(clip))

def Canvas.write_rgba(buf: P.Buf, +base: U32, +c: C.Rgba) -> P.Buf:
  b1 = P.Buf.set(buf, base, C.Rgba.get_r(c))
  b2 = P.Buf.set(b1, (base + {1 : U32} : U32), C.Rgba.get_g(c))
  b3 = P.Buf.set(b2, (base + {2 : U32} : U32), C.Rgba.get_b(c))
  P.Buf.set(b3, (base + {3 : U32} : U32), C.Rgba.get_a(c))

def Canvas.set_pixel.if(ok: Bool, +width: U32, +height: U32, +clip: L.Rect, pixels: P.Buf, +x: P.I32, +y: P.I32, +c: C.Rgba) -> Canvas:
  match ok:
    case True{}:
      idx = ((((P.I32.to_u32(y) * width : U32) + P.I32.to_u32(x) : U32) * {4 : U32}) : U32)
      Canvas{width, height, clip, Canvas.write_rgba(pixels, idx, c)}
    case False{}:
      Canvas{width, height, clip, pixels}

def Canvas.set_pixel(canvas: Canvas, +x: P.I32, +y: P.I32, +c: C.Rgba) -> Canvas:
  match canvas:
    case Canvas{+width, +height, +clip, pixels}:
      Canvas.set_pixel.if(Canvas.in_clip(clip, x, y), width, height, clip, pixels, x, y, c)

def Canvas.read_rgba_a(+r: U32, +g: U32, +b: U32, pair: P.Buf & U32) -> P.Buf & C.Rgba:
  match pair:
    case (buf, a):
      (buf, C.Rgba{r, g, b, a})

def Canvas.read_rgba_b(+base: U32, +r: U32, +g: U32, pair: P.Buf & U32) -> P.Buf & C.Rgba:
  match pair:
    case (buf, b):
      Canvas.read_rgba_a(r, g, b, P.Buf.get(buf, (base + {3 : U32} : U32)))

def Canvas.read_rgba_g(+base: U32, +r: U32, pair: P.Buf & U32) -> P.Buf & C.Rgba:
  match pair:
    case (buf, g):
      Canvas.read_rgba_b(base, r, g, P.Buf.get(buf, (base + {2 : U32} : U32)))

def Canvas.read_rgba_r(+base: U32, pair: P.Buf & U32) -> P.Buf & C.Rgba:
  match pair:
    case (buf, r):
      Canvas.read_rgba_g(base, r, P.Buf.get(buf, (base + {1 : U32} : U32)))

def Canvas.read_rgba(buf: P.Buf, +base: U32) -> P.Buf & C.Rgba:
  Canvas.read_rgba_r(base, P.Buf.get(buf, base))

def Canvas.blend_pixel.fin(+width: U32, +height: U32, +clip: L.Rect, +base: U32, +src: C.Rgba, pair: P.Buf & C.Rgba) -> Canvas:
  match pair:
    case (buf, dst):
      out = C.source_over(dst, src)
      Canvas{width, height, clip, Canvas.write_rgba(buf, base, out)}

def Canvas.blend_pixel.if(ok: Bool, +width: U32, +height: U32, +clip: L.Rect, pixels: P.Buf, +x: P.I32, +y: P.I32, +src: C.Rgba) -> Canvas:
  match ok:
    case True{}:
      +base = ((((P.I32.to_u32(y) * width : U32) + P.I32.to_u32(x) : U32) * {4 : U32}) : U32)
      Canvas.blend_pixel.fin(width, height, clip, base, src, Canvas.read_rgba(pixels, base))
    case False{}:
      Canvas{width, height, clip, pixels}

def Canvas.blend_pixel(canvas: Canvas, +x: P.I32, +y: P.I32, +src: C.Rgba) -> Canvas:
  match canvas:
    case Canvas{+width, +height, +clip, pixels}:
      Canvas.blend_pixel.if(Canvas.in_clip(clip, x, y), width, height, clip, pixels, x, y, src)

def Canvas.fill_row(rem: Nat, canvas: Canvas, +x: P.I32, +y: P.I32, +c: C.Rgba) -> Canvas:
  match rem:
    case 0n:
      canvas
    case 1n+p:
      c2 = Canvas.blend_pixel(canvas, x, y, c)
      Canvas.fill_row(p, c2, P.I32.add(x, P.I32.from_u32(1)), y, c)

def Canvas.fill_rect.go(rem_h: Nat, canvas: Canvas, +x: P.I32, +y: P.I32, +w: Nat, +c: C.Rgba) -> Canvas:
  match rem_h:
    case 0n:
      canvas
    case 1n+p:
      c2 = Canvas.fill_row(w, canvas, x, y, c)
      Canvas.fill_rect.go(p, c2, x, P.I32.add(y, P.I32.from_u32(1)), w, c)

def Canvas.fill_rect(canvas: Canvas, +rect: L.Rect, +c: C.Rgba) -> Canvas:
  Canvas.fill_rect.go(
    U32.to_nat(P.I32.to_u32(L.Rect.get_h(rect))),
    canvas,
    L.Rect.get_x(rect),
    L.Rect.get_y(rect),
    U32.to_nat(P.I32.to_u32(L.Rect.get_w(rect))),
    c
  )

def Canvas.clear(canvas: Canvas, +c: C.Rgba) -> Canvas:
  match canvas:
    case Canvas{+w, +h, +clip, pixels}:
      r = L.Rect.new(P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(w), P.I32.from_u32(h))
      Canvas.fill_rect(Canvas{w, h, clip, pixels}, r, c)

# Deterministic FNV-1a 32-bit pixel buffer checksum (100% total, zero @unsafe)
def Canvas.hash_step(+h: U32, pair: P.Buf & U32) -> P.Buf & U32:
  match pair:
    case (buf, byte):
      (buf, (U32.xor(h, byte) * {16777619 : U32} : U32))

def Canvas.hash_go(rem: Nat, +i: U32, state: P.Buf & U32) -> P.Buf & U32:
  match rem:
    case 0n:
      state
    case 1n+p:
      match state:
        case (buf, h):
          Canvas.hash_go(p, (i + {1 : U32} : U32), Canvas.hash_step(h, P.Buf.get(buf, i)))

def Canvas.checksum.fin(+w: U32, +h: U32, +clip: L.Rect, pair: P.Buf & U32) -> Canvas & U32:
  match pair:
    case (pixels, hash):
      (Canvas{w, h, clip, pixels}, hash)

def Canvas.checksum(canvas: Canvas) -> Canvas & U32:
  match canvas:
    case Canvas{+w, +h, +clip, pixels}:
      n = (((w * h : U32) * {4 : U32}) : U32)
      Canvas.checksum.fin(w, h, clip, Canvas.hash_go(U32.to_nat(n), 0, (pixels, 2166136261)))
