import Base
import ../../rt/prim.bend as P

type VideoConfig is Data:
  VideoConfig{width: U32, height: U32, fps: U32, duration_in_frames: U32}

def VideoConfig.get_width(s: VideoConfig) -> U32:
  match s:
    case VideoConfig{width, _, _, _}:
      width

def VideoConfig.get_height(s: VideoConfig) -> U32:
  match s:
    case VideoConfig{_, height, _, _}:
      height

def VideoConfig.get_fps(s: VideoConfig) -> U32:
  match s:
    case VideoConfig{_, _, fps, _}:
      fps

def VideoConfig.get_duration_in_frames(s: VideoConfig) -> U32:
  match s:
    case VideoConfig{_, _, _, duration_in_frames}:
      duration_in_frames

type Composition is Data:
  Composition{id_hash: U32, config: VideoConfig}

def Composition.get_id_hash(s: Composition) -> U32:
  match s:
    case Composition{id_hash, _}:
      id_hash

def Composition.get_config(s: Composition) -> VideoConfig:
  match s:
    case Composition{_, config}:
      config

def VideoConfig.new(+width: U32, +height: U32, +fps: U32, +duration_in_frames: U32) -> VideoConfig:
  {VideoConfig{width, height, fps, duration_in_frames} : VideoConfig}

def VideoConfig.pixel_count(+self: VideoConfig) -> P.U64:
  P.U64.mul(P.U64.from_u32(VideoConfig.get_width(self)), P.U64.from_u32(VideoConfig.get_height(self)))

def VideoConfig.frame_bytes(+self: VideoConfig) -> P.U64:
  P.U64.mul(P.U64.mul(P.U64.from_u32(VideoConfig.get_width(self)), P.U64.from_u32(VideoConfig.get_height(self))), {P.U64{0, 3} : P.U64})

def VideoConfig.is_valid(+self: VideoConfig) -> Bool:
  (((U32.is_gt(VideoConfig.get_width(self), {0 : U32}) && U32.is_gt(VideoConfig.get_height(self), {0 : U32})) && U32.is_gt(VideoConfig.get_fps(self), {0 : U32})) && U32.is_gt(VideoConfig.get_duration_in_frames(self), {0 : U32}))

def VideoConfig.is_valid_frame(+self: VideoConfig, +frame: U32) -> Bool:
  U32.is_lt(frame, VideoConfig.get_duration_in_frames(self))

def Composition.new(+id_hash: U32, +config: VideoConfig) -> Composition:
  {Composition{id_hash, config} : Composition}
