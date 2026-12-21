import Base
import ./rt/prim.bend as P
import ./crates/remotion_core/config.bend as Cfg
import ./crates/remotion_core/sequence.bend as Seq
import ./crates/remotion_core/random.bend as Rng
import ./crates/remotion_core/layout.bend as Lay
import ./crates/remotion_animate/fixed.bend as Fix
import ./crates/remotion_animate/easing.bend as Ease
import ./crates/remotion_animate/interpolate.bend as Interp
import ./crates/remotion_animate/spring.bend as Spr
import ./crates/remotion_render/color.bend as Col
import ./crates/remotion_render/canvas_pure.bend as Canv

def show_hash(label: String, pair: Canv.Canvas & U32) -> IO(Unit):
  match pair:
    case (_, h):
      IO.print(label ++ " fnv1a=0x" ++ U32.hex(h))

def render_frame(+frame: U32) -> Canv.Canvas:
  +bg = {Col.Rgba{16, 20, 32, 255} : Col.Rgba}
  +fg1 = {Col.Rgba{255, 80, 120, 255} : Col.Rgba}
  +fg2 = {Col.Rgba{60, 200, 255, 220} : Col.Rgba}
  # Spring progress (Q16.16)
  +sp = Spr.spring(frame, 30, Spr.SpringConfig.default_config())
  # Interpolate box x from 2..20 using eased progress
  +t_lin = Interp.interpolate(P.I64.from_u32(frame), P.I64.from_u32(0), P.I64.from_u32(30), P.I64.from_u32(0), Fix.SCALE(), Interp.ExtrapolateMode.Clamp{}, Interp.ExtrapolateMode.Clamp{})
  +t_ease = Ease.ease(Ease.Easing.CubicOut{}, t_lin)
  +bx = Fix.to_int(P.I64.add(Fix.from_int(P.I32.from_u32(2)), Fix.mul_q16(Fix.from_int(P.I32.from_u32(18)), t_ease)))
  +by = Fix.to_int(P.I64.add(Fix.from_int(P.I32.from_u32(4)), Fix.mul_q16(Fix.from_int(P.I32.from_u32(12)), sp)))
  +col = Col.lerp_color(fg1, fg2, t_ease)
  c0 = Canv.Canvas.clear(Canv.Canvas.new(32, 32), bg)
  c1 = Canv.Canvas.fill_rect(c0, Lay.Rect.new(bx, by, P.I32.from_u32(10), P.I32.from_u32(10)), col)
  Canv.Canvas.fill_rect(c1, Lay.Rect.new(P.I32.from_u32(4), P.I32.from_u32(24), P.I32.from_u32(24), P.I32.from_u32(4)), fg2)

def main() -> IO(Unit):
  +vc = Cfg.VideoConfig.new(32, 32, 30, 90)
  +seq = Seq.Sequence.new(10, 30)
  +r0 = Rng.random_u32(42)
  +sp0 = Spr.spring(0, 30, Spr.SpringConfig.default_config())
  +sp15 = Spr.spring(15, 30, Spr.SpringConfig.default_config())
  +sp30 = Spr.spring(30, 30, Spr.SpringConfig.default_config())
  f0 = render_frame(0)
  f15 = render_frame(15)
  f30 = render_frame(30)
  do IO<Unit>:
    IO.print("=== ZeroChrome Bend2 Engine Verification ===")
    IO.print("VideoConfig valid=" ++ Bool.show(Cfg.VideoConfig.is_valid(vc)) ++ " pixels=" ++ U32.show(P.U64.to_u32(Cfg.VideoConfig.pixel_count(vc))))
    IO.print("Sequence(10,30) active@5=" ++ Bool.show(Seq.Sequence.is_active(seq, 5)) ++ " active@15=" ++ Bool.show(Seq.Sequence.is_active(seq, 15)))
    IO.print("random_u32(42)=0x" ++ U32.hex(r0))
    IO.print("spring(0,15,30) Q16=" ++ P.I64.show(sp0) ++ "," ++ P.I64.show(sp15) ++ "," ++ P.I64.show(sp30))
    show_hash("frame 0  (32x32 RGBA):", Canv.Canvas.checksum(f0))
    show_hash("frame 15 (32x32 RGBA):", Canv.Canvas.checksum(f15))
    show_hash("frame 30 (32x32 RGBA):", Canv.Canvas.checksum(f30))
