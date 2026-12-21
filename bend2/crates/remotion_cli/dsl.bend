import Base
import ../../rt/prim.bend as P
import ./io.bend as M_io
import ../remotion_3d/meshes.bend as C_remotion_3d_meshes
import ../remotion_3d/raster3d.bend as C_remotion_3d_raster3d
import ../remotion_animate/easing.bend as C_remotion_animate_easing
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/spring.bend as C_remotion_animate_spring
import ../remotion_animate/interpolate.bend as C_remotion_animate_interpolate
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_fx/luts.bend as C_remotion_fx_luts
import ../remotion_fx/cinema_fx.bend as C_remotion_fx_cinema_fx
import ../remotion_fx/leaks.bend as C_remotion_fx_leaks
import ../remotion_fx/cinema.bend as C_remotion_fx_cinema
import ../remotion_fx/noise.bend as C_remotion_fx_noise
import ../remotion_fx/vfont.bend as C_remotion_fx_vfont
import ../remotion_fx/cinema_audio.bend as C_remotion_fx_cinema_audio
import ../remotion_media/video.bend as C_remotion_media_video
import ../remotion_media/qoi.bend as C_remotion_media_qoi
import ../remotion_media/bmp.bend as C_remotion_media_bmp
import ../remotion_media/wav.bend as C_remotion_media_wav
import ../remotion_render/audio.bend as C_remotion_render_audio
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/captions.bend as C_remotion_render_captions
import ../remotion_render/filters.bend as C_remotion_render_filters
import ../remotion_render/shapes.bend as C_remotion_render_shapes
import ../remotion_render/text.bend as C_remotion_render_text
import ../stage0_std/arena.bend as C_stage0_std_arena
import ../stage0_std/fs.bend as C_stage0_std_fs
import ../stage0_std/io.bend as C_stage0_std_io

type DslOutputMode is Data:
  DslOutputMode.Ppm{}
  DslOutputMode.Raw{}
  DslOutputMode.Audio{}

type DslKind is Data:
  DslKind.Bg{}
  DslKind.Glow{}
  DslKind.Rect{}
  DslKind.Circle{}
  DslKind.Star{}
  DslKind.Ring{}
  DslKind.Bar{}
  DslKind.Blur{}
  DslKind.Img{}
  DslKind.Text{}
  DslKind.VText{}
  DslKind.ImgMask{}
  DslKind.Video{}
  DslKind.Mesh3D{}
  DslKind.Noise{}
  DslKind.Leak{}
  DslKind.Lut{}
  DslKind.Sprite{}
  DslKind.Fade{}
  DslKind.Grain{}
  DslKind.MeshBg{}
  DslKind.PinwheelOrb{}
  DslKind.HexRadar{}
  DslKind.Waveform{}
  DslKind.Rain{}
  DslKind.Sparkle{}

type DslLayer is Data:
  DslLayer{kind: DslKind, ease: U32, from: U32, dur: U32, str_off: U32, str_len: U32, line_no: U32, c: List<&2, U32>, p: List<&2, P.I32>}

def DslLayer.get_kind(s: DslLayer) -> DslKind:
  match s:
    case DslLayer{kind, _, _, _, _, _, _, _, _}:
      kind

def DslLayer.get_ease(s: DslLayer) -> U32:
  match s:
    case DslLayer{_, ease, _, _, _, _, _, _, _}:
      ease

def DslLayer.get_from(s: DslLayer) -> U32:
  match s:
    case DslLayer{_, _, from, _, _, _, _, _, _}:
      from

def DslLayer.get_dur(s: DslLayer) -> U32:
  match s:
    case DslLayer{_, _, _, dur, _, _, _, _, _}:
      dur

def DslLayer.get_str_off(s: DslLayer) -> U32:
  match s:
    case DslLayer{_, _, _, _, str_off, _, _, _, _}:
      str_off

def DslLayer.get_str_len(s: DslLayer) -> U32:
  match s:
    case DslLayer{_, _, _, _, _, str_len, _, _, _}:
      str_len

def DslLayer.get_line_no(s: DslLayer) -> U32:
  match s:
    case DslLayer{_, _, _, _, _, _, line_no, _, _}:
      line_no

def DslLayer.get_c(s: DslLayer) -> List<&2, U32>:
  match s:
    case DslLayer{_, _, _, _, _, _, _, c, _}:
      c

def DslLayer.get_p(s: DslLayer) -> List<&2, P.I32>:
  match s:
    case DslLayer{_, _, _, _, _, _, _, _, p}:
      p

type DslCaption is Data:
  DslCaption{start_frame: U32, end_frame: U32, str_off: U32, str_len: U32}

def DslCaption.get_start_frame(s: DslCaption) -> U32:
  match s:
    case DslCaption{start_frame, _, _, _}:
      start_frame

def DslCaption.get_end_frame(s: DslCaption) -> U32:
  match s:
    case DslCaption{_, end_frame, _, _}:
      end_frame

def DslCaption.get_str_off(s: DslCaption) -> U32:
  match s:
    case DslCaption{_, _, str_off, _}:
      str_off

def DslCaption.get_str_len(s: DslCaption) -> U32:
  match s:
    case DslCaption{_, _, _, str_len}:
      str_len

type DslAudioFile is Data:
  DslAudioFile{start_frame: U32, duration_frames: U32, trim_frames: U32, volume_pct: U32, pan_pct: U32, str_off: U32, str_len: U32, line_no: U32}

def DslAudioFile.get_start_frame(s: DslAudioFile) -> U32:
  match s:
    case DslAudioFile{start_frame, _, _, _, _, _, _, _}:
      start_frame

def DslAudioFile.get_duration_frames(s: DslAudioFile) -> U32:
  match s:
    case DslAudioFile{_, duration_frames, _, _, _, _, _, _}:
      duration_frames

def DslAudioFile.get_trim_frames(s: DslAudioFile) -> U32:
  match s:
    case DslAudioFile{_, _, trim_frames, _, _, _, _, _}:
      trim_frames

def DslAudioFile.get_volume_pct(s: DslAudioFile) -> U32:
  match s:
    case DslAudioFile{_, _, _, volume_pct, _, _, _, _}:
      volume_pct

def DslAudioFile.get_pan_pct(s: DslAudioFile) -> U32:
  match s:
    case DslAudioFile{_, _, _, _, pan_pct, _, _, _}:
      pan_pct

def DslAudioFile.get_str_off(s: DslAudioFile) -> U32:
  match s:
    case DslAudioFile{_, _, _, _, _, str_off, _, _}:
      str_off

def DslAudioFile.get_str_len(s: DslAudioFile) -> U32:
  match s:
    case DslAudioFile{_, _, _, _, _, _, str_len, _}:
      str_len

def DslAudioFile.get_line_no(s: DslAudioFile) -> U32:
  match s:
    case DslAudioFile{_, _, _, _, _, _, _, line_no}:
      line_no

type DslIssue is Data:
  DslIssue{line_no: U32, col: U32, code: U32}

def DslIssue.get_line_no(s: DslIssue) -> U32:
  match s:
    case DslIssue{line_no, _, _}:
      line_no

def DslIssue.get_col(s: DslIssue) -> U32:
  match s:
    case DslIssue{_, col, _}:
      col

def DslIssue.get_code(s: DslIssue) -> U32:
  match s:
    case DslIssue{_, _, code}:
      code

type DslScene is Data:
  DslScene{output_mode: DslOutputMode, has_range: Bool, render_start: U32, render_end: U32, width: U32, height: U32, fps: U32, duration: U32, score_enabled: Bool, score_start: U32, score_dur: U32, score_bpm: U32, score_vol_pct: U32, layers: List<&2, DslLayer>, layer_count: P.U64, captions: List<&2, DslCaption>, caption_count: P.U64, audio: List<&2, C_remotion_render_audio.AudioClip>, audio_count: P.U64, audio_files: List<&2, DslAudioFile>, audio_file_count: P.U64, pool: C_stage0_std_arena.AllocBuf, pool_len: P.U64, issues: List<&2, DslIssue>, issue_count: P.U64, error_count: P.U64, max_pixels: P.U64}

def DslScene.get_output_mode(s: DslScene) -> DslOutputMode:
  match s:
    case DslScene{output_mode, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      output_mode

def DslScene.get_has_range(s: DslScene) -> Bool:
  match s:
    case DslScene{_, has_range, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      has_range

def DslScene.get_render_start(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, render_start, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      render_start

def DslScene.get_render_end(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, render_end, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      render_end

def DslScene.get_width(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, _, width, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      width

def DslScene.get_height(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, _, _, height, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      height

def DslScene.get_fps(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, _, _, _, fps, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      fps

def DslScene.get_duration(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, _, _, _, _, duration, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      duration

def DslScene.get_score_enabled(s: DslScene) -> Bool:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, score_enabled, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      score_enabled

def DslScene.get_score_start(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, score_start, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      score_start

def DslScene.get_score_dur(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, score_dur, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      score_dur

def DslScene.get_score_bpm(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, score_bpm, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      score_bpm

def DslScene.get_score_vol_pct(s: DslScene) -> U32:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, score_vol_pct, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      score_vol_pct

def DslScene.get_layers(s: DslScene) -> List<&2, DslLayer>:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, layers, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      layers

def DslScene.get_layer_count(s: DslScene) -> P.U64:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, layer_count, _, _, _, _, _, _, _, _, _, _, _, _}:
      layer_count

def DslScene.get_captions(s: DslScene) -> List<&2, DslCaption>:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, captions, _, _, _, _, _, _, _, _, _, _, _}:
      captions

def DslScene.get_caption_count(s: DslScene) -> P.U64:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, caption_count, _, _, _, _, _, _, _, _, _, _}:
      caption_count

def DslScene.get_audio(s: DslScene) -> List<&2, C_remotion_render_audio.AudioClip>:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, audio, _, _, _, _, _, _, _, _, _}:
      audio

def DslScene.get_audio_count(s: DslScene) -> P.U64:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, audio_count, _, _, _, _, _, _, _, _}:
      audio_count

def DslScene.get_audio_files(s: DslScene) -> List<&2, DslAudioFile>:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, audio_files, _, _, _, _, _, _, _}:
      audio_files

def DslScene.get_audio_file_count(s: DslScene) -> P.U64:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, audio_file_count, _, _, _, _, _, _}:
      audio_file_count

def DslScene.get_pool(s: DslScene) -> C_stage0_std_arena.AllocBuf:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, pool, _, _, _, _, _}:
      pool

def DslScene.get_pool_len(s: DslScene) -> P.U64:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, pool_len, _, _, _, _}:
      pool_len

def DslScene.get_issues(s: DslScene) -> List<&2, DslIssue>:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, issues, _, _, _}:
      issues

def DslScene.get_issue_count(s: DslScene) -> P.U64:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, issue_count, _, _}:
      issue_count

def DslScene.get_error_count(s: DslScene) -> P.U64:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, error_count, _}:
      error_count

def DslScene.get_max_pixels(s: DslScene) -> P.U64:
  match s:
    case DslScene{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, max_pixels}:
      max_pixels

type FileCacheSlot is Data:
  FileCacheSlot{key_off: U32, key_len: U32, tag: U32, raw: C_stage0_std_arena.AllocBuf, raw_len: P.U64, rgba: C_stage0_std_arena.AllocBuf, rgba_len: P.U64, qoi_w: U32, qoi_h: U32, loaded: Bool, ok: Bool, qoi_ready: Bool}

def FileCacheSlot.get_key_off(s: FileCacheSlot) -> U32:
  match s:
    case FileCacheSlot{key_off, _, _, _, _, _, _, _, _, _, _, _}:
      key_off

def FileCacheSlot.get_key_len(s: FileCacheSlot) -> U32:
  match s:
    case FileCacheSlot{_, key_len, _, _, _, _, _, _, _, _, _, _}:
      key_len

def FileCacheSlot.get_tag(s: FileCacheSlot) -> U32:
  match s:
    case FileCacheSlot{_, _, tag, _, _, _, _, _, _, _, _, _}:
      tag

def FileCacheSlot.get_raw(s: FileCacheSlot) -> C_stage0_std_arena.AllocBuf:
  match s:
    case FileCacheSlot{_, _, _, raw, _, _, _, _, _, _, _, _}:
      raw

def FileCacheSlot.get_raw_len(s: FileCacheSlot) -> P.U64:
  match s:
    case FileCacheSlot{_, _, _, _, raw_len, _, _, _, _, _, _, _}:
      raw_len

def FileCacheSlot.get_rgba(s: FileCacheSlot) -> C_stage0_std_arena.AllocBuf:
  match s:
    case FileCacheSlot{_, _, _, _, _, rgba, _, _, _, _, _, _}:
      rgba

def FileCacheSlot.get_rgba_len(s: FileCacheSlot) -> P.U64:
  match s:
    case FileCacheSlot{_, _, _, _, _, _, rgba_len, _, _, _, _, _}:
      rgba_len

def FileCacheSlot.get_qoi_w(s: FileCacheSlot) -> U32:
  match s:
    case FileCacheSlot{_, _, _, _, _, _, _, qoi_w, _, _, _, _}:
      qoi_w

def FileCacheSlot.get_qoi_h(s: FileCacheSlot) -> U32:
  match s:
    case FileCacheSlot{_, _, _, _, _, _, _, _, qoi_h, _, _, _}:
      qoi_h

def FileCacheSlot.get_loaded(s: FileCacheSlot) -> Bool:
  match s:
    case FileCacheSlot{_, _, _, _, _, _, _, _, _, loaded, _, _}:
      loaded

def FileCacheSlot.get_ok(s: FileCacheSlot) -> Bool:
  match s:
    case FileCacheSlot{_, _, _, _, _, _, _, _, _, _, ok, _}:
      ok

def FileCacheSlot.get_qoi_ready(s: FileCacheSlot) -> Bool:
  match s:
    case FileCacheSlot{_, _, _, _, _, _, _, _, _, _, _, qoi_ready}:
      qoi_ready

type RenderEnv is Data:
  RenderEnv{arena: C_stage0_std_arena.PageArena, slots: List<&2, FileCacheSlot>, root_fd: U32, blur: C_stage0_std_arena.AllocBuf, star: C_stage0_std_arena.AllocBuf, proj: C_stage0_std_arena.AllocBuf}

def RenderEnv.get_arena(s: RenderEnv) -> C_stage0_std_arena.PageArena:
  match s:
    case RenderEnv{arena, _, _, _, _, _}:
      arena

def RenderEnv.get_slots(s: RenderEnv) -> List<&2, FileCacheSlot>:
  match s:
    case RenderEnv{_, slots, _, _, _, _}:
      slots

def RenderEnv.get_root_fd(s: RenderEnv) -> U32:
  match s:
    case RenderEnv{_, _, root_fd, _, _, _}:
      root_fd

def RenderEnv.get_blur(s: RenderEnv) -> C_stage0_std_arena.AllocBuf:
  match s:
    case RenderEnv{_, _, _, blur, _, _}:
      blur

def RenderEnv.get_star(s: RenderEnv) -> C_stage0_std_arena.AllocBuf:
  match s:
    case RenderEnv{_, _, _, _, star, _}:
      star

def RenderEnv.get_proj(s: RenderEnv) -> C_stage0_std_arena.AllocBuf:
  match s:
    case RenderEnv{_, _, _, _, _, proj}:
      proj

def DEFAULT_MAX_PIXELS() -> P.U64:
  {P.U64{0, 268435456} : P.U64}

def MAX_DIM() -> U32:
  {2147483647 : U32}

def MAX_FPS() -> U32:
  {1000000 : U32}

def MAX_PIXEL_CAP_CEILING() -> P.U64:
  {P.U64{536870911, 4294967295} : P.U64}

def AUDIO_SAMPLE_RATE() -> U32:
  {44100 : U32}

def PROJ_BUF_BYTES() -> P.U64:
  {P.U64{0, 32768} : P.U64}

def PROJ_BUF_COUNT() -> P.U64:
  {P.U64{0, 256} : P.U64}

def MAX_DIAG_EMIT() -> P.U64:
  {P.U64{0, 32} : P.U64}

def ISSUE_UNKNOWN() -> U32:
  {1 : U32}

def ISSUE_ARGS() -> U32:
  {2 : U32}

def ISSUE_INT() -> U32:
  {3 : U32}

def ISSUE_QUOTE() -> U32:
  {4 : U32}

def ISSUE_CONFIG() -> U32:
  {5 : U32}

def ISSUE_POOL() -> U32:
  {6 : U32}

def ISSUE_CAPACITY() -> U32:
  {7 : U32}

def ISSUE_MAX_PIXELS() -> U32:
  {9 : U32}

def empty_alloc() -> C_stage0_std_arena.AllocBuf:
  {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}

def empty_slot() -> FileCacheSlot:
  {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, empty_alloc(), {P.U64{0, 0} : P.U64}, empty_alloc(), {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}

def empty_layer() -> DslLayer:
  {DslLayer{DslKind.Bg{}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, P.List.repeat(U32, {6 : U32}, {0 : U32}), P.List.repeat(P.I32, {8 : U32}, P.I32.from_u32(0))} : DslLayer}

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

def bytes_eq.while_exit_5(+i: P.U64, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def bytes_eq.if_6(cond: Bool, +i: P.U64, +a: List<&2, U32>, +_fuel_4: Nat, +b: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bytes_eq.while_4(_fuel_4, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, a))), i, a, b)

@unsafe def bytes_eq.while_4(_fuel_4: Nat, _cond: Bool, +i: P.U64, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  match _fuel_4 _cond:
    case 0n _:
      bytes_eq.while_exit_5(i, a, b)
    case 1n+_ False{}:
      bytes_eq.while_exit_5(i, a, b)
    case 1n+_fuel_4 True{}:
      bytes_eq.if_6(U32.is_ne(P.List.get_u32(a, P.U64.to_u32(i)), P.List.get_u32(b, P.U64.to_u32(i))), i, a, _fuel_4, b)

def bytes_eq.if_3(cond: Bool, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      bytes_eq.while_4(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, a))), i, a, b)

def bytes_eq(+a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  bytes_eq.if_3(P.U64.is_ne(P.U64.from_u32(P.List.len_u32(U32, a)), P.U64.from_u32(P.List.len_u32(U32, b))), a, b)

def clamp_u8_i64.if_8(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(v)

def clamp_u8_i64.if_7(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      clamp_u8_i64.if_8(P.I64.is_gt(v, {P.I64{0, 255} : P.I64}), v)

def clamp_u8_i64(+v: P.I64) -> U32:
  clamp_u8_i64.if_7(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v)

@unsafe def to_i32.if_10(cond: Bool, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(2147483647)
    case False{}:
      P.I64.to_i32(v)

def to_i32.if_9(cond: Bool, +v: P.I64) -> P.I32:
  match cond:
    case True{}:
      P.I32.neg(P.I32.from_u32(2147483648))
    case False{}:
      to_i32.if_10(P.I64.is_gt(v, {P.I64{0, 2147483647} : P.I64}), v)

@unsafe def to_i32(+v: P.I64) -> P.I32:
  to_i32.if_9(P.I64.is_lt(v, {P.I64{4294967295, 2147483648} : P.I64}), v)

def to_u32_nonneg.if_12(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {4294967295 : U32}
    case False{}:
      P.I64.to_u32(v)

def to_u32_nonneg.if_11(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      to_u32_nonneg.if_12(P.I64.is_gt(v, {P.I64{0, 4294967295} : P.I64}), v)

def to_u32_nonneg(+v: P.I64) -> U32:
  to_u32_nonneg.if_11(P.I64.is_lt(v, {P.I64{0, 0} : P.I64}), v)

def to_u32_min1.if_14(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {4294967295 : U32}
    case False{}:
      P.I64.to_u32(v)

def to_u32_min1.if_13(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      to_u32_min1.if_14(P.I64.is_gt(v, {P.I64{0, 4294967295} : P.I64}), v)

def to_u32_min1(+v: P.I64) -> U32:
  to_u32_min1.if_13(P.I64.is_lt(v, {P.I64{0, 1} : P.I64}), v)

def to_u32_range.if_16(cond: Bool, +hi: U32, +v: P.I64) -> U32:
  match cond:
    case True{}:
      hi
    case False{}:
      P.I64.to_u32(v)

def to_u32_range.if_15(cond: Bool, +lo: U32, +v: P.I64, +hi: U32) -> U32:
  match cond:
    case True{}:
      lo
    case False{}:
      to_u32_range.if_16(P.I64.is_gt(v, P.I64.from_u32(hi)), hi, v)

def to_u32_range(+v: P.I64, +lo: U32, +hi: U32) -> U32:
  to_u32_range.if_15(P.I64.is_lt(v, P.I64.from_u32(lo)), lo, v, hi)

def pack_seed.if_17(cond: Bool, +seed: P.I32) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(0)
    case False{}:
      seed

def pack_seed(+seed: P.I32) -> P.Tup2<P.I32, P.I32>:
  +s = pack_seed.if_17(P.I32.is_lt(seed, P.I32.from_u32(0)), seed)
  P.Tup2{P.I32.mod(s, P.I32.from_u32(32768)), P.I32.mod(P.I32.div(s, P.I32.from_u32(32768)), P.I32.from_u32(32768))}

def unpack_seed.if_18(cond: Bool, +lo: P.I32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.I32.to_u32(lo)

def unpack_seed.if_19(cond: Bool, +hi: P.I32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.I32.to_u32(hi)

def unpack_seed(+lo: P.I32, +hi: P.I32) -> U32:
  +a = unpack_seed.if_18(P.I32.is_lt(lo, P.I32.from_u32(0)), lo)
  +b = unpack_seed.if_19(P.I32.is_lt(hi, P.I32.from_u32(0)), hi)
  (a + (b * {32768 : U32} : U32) : U32)

def skip_hspace.while_exit_21(+pos: P.U64, +line: List<&2, U32>) -> P.U64:
  pos

def skip_hspace.while_20(_fuel_20: Nat, _cond: Bool, +pos: P.U64, +line: List<&2, U32>) -> P.U64:
  match _fuel_20 _cond:
    case 0n _:
      skip_hspace.while_exit_21(pos, line)
    case 1n+_ False{}:
      skip_hspace.while_exit_21(pos, line)
    case 1n+_fuel_20 True{}:
      +pos = P.U64.add(pos, {P.U64{0, 1} : P.U64})
      skip_hspace.while_20(_fuel_20, (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, line))) && ((U32.is_eq(P.List.get_u32(line, P.U64.to_u32(pos)), {32 : U32}) || U32.is_eq(P.List.get_u32(line, P.U64.to_u32(pos)), {9 : U32})) || U32.is_eq(P.List.get_u32(line, P.U64.to_u32(pos)), {13 : U32}))), pos, line)

def skip_hspace(+line: List<&2, U32>, +pos: P.U64) -> P.U64:
  skip_hspace.while_20(U32.to_nat(65536), (P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, line))) && ((U32.is_eq(P.List.get_u32(line, P.U64.to_u32(pos)), {32 : U32}) || U32.is_eq(P.List.get_u32(line, P.U64.to_u32(pos)), {9 : U32})) || U32.is_eq(P.List.get_u32(line, P.U64.to_u32(pos)), {13 : U32}))), pos, line)

def next_word.while_exit_23(+end: P.U64, +line: List<&2, U32>, +start: P.U64) -> P.Tup3<P.U64, P.U64, P.U64>:
  P.Tup3{start, P.U64.sub(end, start), end}

@unsafe def next_word.if_24(cond: Bool, +end: P.U64, +line: List<&2, U32>, +start: P.U64, +_fuel_22: Nat) -> P.Tup3<P.U64, P.U64, P.U64>:
  match cond:
    case True{}:
      next_word.while_exit_23(end, line, start)
    case False{}:
      +end = P.U64.add(end, {P.U64{0, 1} : P.U64})
      next_word.while_22(_fuel_22, P.U64.is_lt(end, P.U64.from_u32(P.List.len_u32(U32, line))), end, line, start)

@unsafe def next_word.while_22(_fuel_22: Nat, _cond: Bool, +end: P.U64, +line: List<&2, U32>, +start: P.U64) -> P.Tup3<P.U64, P.U64, P.U64>:
  match _fuel_22 _cond:
    case 0n _:
      next_word.while_exit_23(end, line, start)
    case 1n+_ False{}:
      next_word.while_exit_23(end, line, start)
    case 1n+_fuel_22 True{}:
      +ch = P.List.get_u32(line, P.U64.to_u32(end))
      next_word.if_24(((((U32.is_eq(ch, {32 : U32}) || U32.is_eq(ch, {9 : U32})) || U32.is_eq(ch, {13 : U32})) || U32.is_eq(ch, {35 : U32})) || U32.is_eq(ch, {34 : U32})), end, line, start, _fuel_22)

def next_word(+line: List<&2, U32>, +pos: P.U64) -> P.Tup3<P.U64, P.U64, P.U64>:
  +start = skip_hspace(line, pos)
  +end = start
  next_word.while_22(U32.to_nat(65536), P.U64.is_lt(end, P.U64.from_u32(P.List.len_u32(U32, line))), end, line, start)

def token_end.if_25(cond: Bool, +line: List<&2, U32>, +i: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +c = P.List.get_u32(line, P.U64.to_u32(i))
      ((((U32.is_eq(c, {32 : U32}) || U32.is_eq(c, {9 : U32})) || U32.is_eq(c, {13 : U32})) || U32.is_eq(c, {35 : U32})) || U32.is_eq(c, {34 : U32}))

def token_end(+line: List<&2, U32>, +i: P.U64) -> Bool:
  token_end.if_25(P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(U32, line))), line, i)

def next_i64.if_31(cond: Bool, +val: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(val)
    case False{}:
      val

def next_i64.if_30(cond: Bool, +orig: P.U64, +neg: Bool, +val: P.I64, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, orig, {False{} : Bool}}
    case False{}:
      +signed = next_i64.if_31(neg, val)
      P.Tup3{signed, i, {True{} : Bool}}

def next_i64.while_exit_29(+i: P.U64, +line: List<&2, U32>, +val: P.I64, +overflow: Bool, +digits: P.U64, +orig: P.U64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  next_i64.if_30(((P.U64.is_eq(digits, {P.U64{0, 0} : P.U64}) || overflow) || Bool.not(token_end(line, i))), orig, neg, val, i)

@unsafe def next_i64.if_32(cond: Bool, +overflow: Bool, +digits: P.U64, +i: P.U64, +line: List<&2, U32>, +_fuel_28: Nat, +val: P.I64, +orig: P.U64, +neg: Bool, +d: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +overflow = {True{} : Bool}
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      next_i64.while_28(_fuel_28, ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)
    case False{}:
      +val = P.I64.add(P.I64.mul(val, {P.I64{0, 10} : P.I64}), d)
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      next_i64.while_28(_fuel_28, ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)

@unsafe def next_i64.while_28(_fuel_28: Nat, _cond: Bool, +i: P.U64, +line: List<&2, U32>, +val: P.I64, +overflow: Bool, +digits: P.U64, +orig: P.U64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match _fuel_28 _cond:
    case 0n _:
      next_i64.while_exit_29(i, line, val, overflow, digits, orig, neg)
    case 1n+_ False{}:
      next_i64.while_exit_29(i, line, val, overflow, digits, orig, neg)
    case 1n+_fuel_28 True{}:
      +d = P.I64.from_u32((P.List.get_u32(line, P.U64.to_u32(i)) - {48 : U32} : U32))
      next_i64.if_32(P.I64.is_gt(val, {P.I64{107374182, 1717986918} : P.I64}), overflow, digits, i, line, _fuel_28, val, orig, neg, d)

def next_i64.if_37(cond: Bool, +val: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(val)
    case False{}:
      val

def next_i64.if_36(cond: Bool, +orig: P.U64, +neg: Bool, +val: P.I64, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, orig, {False{} : Bool}}
    case False{}:
      +signed = next_i64.if_37(neg, val)
      P.Tup3{signed, i, {True{} : Bool}}

def next_i64.while_exit_35(+i: P.U64, +line: List<&2, U32>, +val: P.I64, +overflow: Bool, +digits: P.U64, +orig: P.U64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  next_i64.if_36(((P.U64.is_eq(digits, {P.U64{0, 0} : P.U64}) || overflow) || Bool.not(token_end(line, i))), orig, neg, val, i)

@unsafe def next_i64.if_38(cond: Bool, +overflow: Bool, +digits: P.U64, +i: P.U64, +line: List<&2, U32>, +_fuel_34: Nat, +val: P.I64, +orig: P.U64, +neg: Bool, +d: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +overflow = {True{} : Bool}
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      next_i64.while_34(_fuel_34, ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)
    case False{}:
      +val = P.I64.add(P.I64.mul(val, {P.I64{0, 10} : P.I64}), d)
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      next_i64.while_34(_fuel_34, ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)

@unsafe def next_i64.while_34(_fuel_34: Nat, _cond: Bool, +i: P.U64, +line: List<&2, U32>, +val: P.I64, +overflow: Bool, +digits: P.U64, +orig: P.U64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match _fuel_34 _cond:
    case 0n _:
      next_i64.while_exit_35(i, line, val, overflow, digits, orig, neg)
    case 1n+_ False{}:
      next_i64.while_exit_35(i, line, val, overflow, digits, orig, neg)
    case 1n+_fuel_34 True{}:
      +d = P.I64.from_u32((P.List.get_u32(line, P.U64.to_u32(i)) - {48 : U32} : U32))
      next_i64.if_38(P.I64.is_gt(val, {P.I64{107374182, 1717986918} : P.I64}), overflow, digits, i, line, _fuel_34, val, orig, neg, d)

def next_i64.if_42(cond: Bool, +val: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(val)
    case False{}:
      val

def next_i64.if_41(cond: Bool, +orig: P.U64, +neg: Bool, +val: P.I64, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, orig, {False{} : Bool}}
    case False{}:
      +signed = next_i64.if_42(neg, val)
      P.Tup3{signed, i, {True{} : Bool}}

def next_i64.while_exit_40(+i: P.U64, +line: List<&2, U32>, +val: P.I64, +overflow: Bool, +digits: P.U64, +orig: P.U64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  next_i64.if_41(((P.U64.is_eq(digits, {P.U64{0, 0} : P.U64}) || overflow) || Bool.not(token_end(line, i))), orig, neg, val, i)

@unsafe def next_i64.if_43(cond: Bool, +overflow: Bool, +digits: P.U64, +i: P.U64, +line: List<&2, U32>, +_fuel_39: Nat, +val: P.I64, +orig: P.U64, +neg: Bool, +d: P.I64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +overflow = {True{} : Bool}
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      next_i64.while_39(_fuel_39, ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)
    case False{}:
      +val = P.I64.add(P.I64.mul(val, {P.I64{0, 10} : P.I64}), d)
      +digits = P.U64.add(digits, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      next_i64.while_39(_fuel_39, ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)

@unsafe def next_i64.while_39(_fuel_39: Nat, _cond: Bool, +i: P.U64, +line: List<&2, U32>, +val: P.I64, +overflow: Bool, +digits: P.U64, +orig: P.U64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match _fuel_39 _cond:
    case 0n _:
      next_i64.while_exit_40(i, line, val, overflow, digits, orig, neg)
    case 1n+_ False{}:
      next_i64.while_exit_40(i, line, val, overflow, digits, orig, neg)
    case 1n+_fuel_39 True{}:
      +d = P.I64.from_u32((P.List.get_u32(line, P.U64.to_u32(i)) - {48 : U32} : U32))
      next_i64.if_43(P.I64.is_gt(val, {P.I64{107374182, 1717986918} : P.I64}), overflow, digits, i, line, _fuel_39, val, orig, neg, d)

def next_i64.if_33(cond: Bool, +i: P.U64, +line: List<&2, U32>, +orig: P.U64, +neg: Bool) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +val = {P.I64{0, 0} : P.I64}
      +digits = {P.U64{0, 0} : P.U64}
      +overflow = {False{} : Bool}
      next_i64.while_34(U32.to_nat(65536), ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)
    case False{}:
      +val = {P.I64{0, 0} : P.I64}
      +digits = {P.U64{0, 0} : P.U64}
      +overflow = {False{} : Bool}
      next_i64.while_39(U32.to_nat(65536), ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)

def next_i64.if_27(cond: Bool, +neg: Bool, +i: P.U64, +line: List<&2, U32>, +orig: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      +neg = {True{} : Bool}
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +val = {P.I64{0, 0} : P.I64}
      +digits = {P.U64{0, 0} : P.U64}
      +overflow = {False{} : Bool}
      next_i64.while_28(U32.to_nat(65536), ((P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ge(P.List.get_u32(line, P.U64.to_u32(i)), {48 : U32})) && U32.is_le(P.List.get_u32(line, P.U64.to_u32(i)), {57 : U32})), i, line, val, overflow, digits, orig, neg)
    case False{}:
      next_i64.if_33(U32.is_eq(P.List.get_u32(line, P.U64.to_u32(i)), {43 : U32}), i, line, orig, neg)

def next_i64.if_26(cond: Bool, +orig: P.U64, +line: List<&2, U32>, +i: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.I64{0, 0} : P.I64}, orig, {False{} : Bool}}
    case False{}:
      +neg = {False{} : Bool}
      next_i64.if_27(U32.is_eq(P.List.get_u32(line, P.U64.to_u32(i)), {45 : U32}), neg, i, line, orig)

def next_i64(+line: List<&2, U32>, +pos: P.U64) -> P.Tup3<P.I64, P.U64, Bool>:
  +orig = pos
  +i = skip_hspace(line, pos)
  next_i64.if_26(P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(U32, line))), orig, line, i)

def parse_ints.while_exit_45(+count: P.U64, +out: List<&2, P.I64>, +line: List<&2, U32>, +cur: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  P.Tup3{count, cur, {False{} : Bool}}

@unsafe def parse_ints.if_48(cond: Bool, +count: P.U64, +cur: P.U64, +out: List<&2, P.I64>, +v: P.I64, +np: P.U64, +_fuel_44: Nat, +line: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{count, cur, {True{} : Bool}}
    case False{}:
      +out = P.List.set_at(P.I64, out, U32.to_nat(P.U64.to_u32(count)), v)
      +count = P.U64.add(count, {P.U64{0, 1} : P.U64})
      +cur = np
      parse_ints.while_44(_fuel_44, P.U64.is_lt(count, P.U64.from_u32(P.List.len_u32(P.I64, out))), count, out, line, cur)

def parse_ints.unpack_47(tup: P.Tup3<P.I64, P.U64, Bool>, +count: P.U64, +cur: P.U64, +out: List<&2, P.I64>, +_fuel_44: Nat, +line: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match tup:
    case P.Tup3{+v, +np, +ok}:
      parse_ints.if_48(Bool.not(ok), count, cur, out, v, np, _fuel_44, line)

def parse_ints.if_46(cond: Bool, +count: P.U64, +cur: P.U64, +line: List<&2, U32>, +out: List<&2, P.I64>, +_fuel_44: Nat) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{count, cur, {False{} : Bool}}
    case False{}:
      parse_ints.unpack_47(next_i64(line, cur), count, cur, out, _fuel_44, line)

@unsafe def parse_ints.while_44(_fuel_44: Nat, _cond: Bool, +count: P.U64, +out: List<&2, P.I64>, +line: List<&2, U32>, +cur: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  match _fuel_44 _cond:
    case 0n _:
      parse_ints.while_exit_45(count, out, line, cur)
    case 1n+_ False{}:
      parse_ints.while_exit_45(count, out, line, cur)
    case 1n+_fuel_44 True{}:
      +p = skip_hspace(line, cur)
      parse_ints.if_46(((P.U64.is_ge(p, P.U64.from_u32(P.List.len_u32(U32, line))) || U32.is_eq(P.List.get_u32(line, P.U64.to_u32(p)), {34 : U32})) || U32.is_eq(P.List.get_u32(line, P.U64.to_u32(p)), {35 : U32})), count, cur, line, out, _fuel_44)

def parse_ints(+line: List<&2, U32>, +pos: P.U64, +out: List<&2, P.I64>) -> P.Tup3<P.U64, P.U64, Bool>:
  +count = {P.U64{0, 0} : P.U64}
  +cur = pos
  parse_ints.while_44(U32.to_nat(65536), P.U64.is_lt(count, P.U64.from_u32(P.List.len_u32(P.I64, out))), count, out, line, cur)

def next_quoted.if_52(cond: Bool, +inner: P.U64, +i: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}}
    case False{}:
      P.Tup3{inner, P.U64.sub(i, inner), {True{} : Bool}}

def next_quoted.while_exit_51(+i: P.U64, +line: List<&2, U32>, +inner: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  next_quoted.if_52(P.U64.is_ge(i, P.U64.from_u32(P.List.len_u32(U32, line))), inner, i)

def next_quoted.while_50(_fuel_50: Nat, _cond: Bool, +i: P.U64, +line: List<&2, U32>, +inner: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  match _fuel_50 _cond:
    case 0n _:
      next_quoted.while_exit_51(i, line, inner)
    case 1n+_ False{}:
      next_quoted.while_exit_51(i, line, inner)
    case 1n+_fuel_50 True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      next_quoted.while_50(_fuel_50, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ne(P.List.get_u32(line, P.U64.to_u32(i)), {34 : U32})), i, line, inner)

def next_quoted.if_49(cond: Bool, +start: P.U64, +line: List<&2, U32>) -> P.Tup3<P.U64, P.U64, Bool>:
  match cond:
    case True{}:
      P.Tup3{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, {False{} : Bool}}
    case False{}:
      +inner = P.U64.add(start, {P.U64{0, 1} : P.U64})
      +i = inner
      next_quoted.while_50(U32.to_nat(65536), (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, line))) && U32.is_ne(P.List.get_u32(line, P.U64.to_u32(i)), {34 : U32})), i, line, inner)

def next_quoted(+line: List<&2, U32>, +pos: P.U64) -> P.Tup3<P.U64, P.U64, Bool>:
  +start = skip_hspace(line, pos)
  next_quoted.if_49((P.U64.is_ge(start, P.U64.from_u32(P.List.len_u32(U32, line))) || U32.is_ne(P.List.get_u32(line, P.U64.to_u32(start)), {34 : U32})), start, line)

def count_newlines.while_exit_54(+i: P.U64, +input: List<&2, U32>, +n: P.U64) -> P.U64:
  n

@unsafe def count_newlines.if_55(cond: Bool, +n: P.U64, +i: P.U64, +input: List<&2, U32>, +_fuel_53: Nat) -> P.U64:
  match cond:
    case True{}:
      +n = P.U64.add(n, {P.U64{0, 1} : P.U64})
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_newlines.while_53(_fuel_53, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, n)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      count_newlines.while_53(_fuel_53, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, n)

@unsafe def count_newlines.while_53(_fuel_53: Nat, _cond: Bool, +i: P.U64, +input: List<&2, U32>, +n: P.U64) -> P.U64:
  match _fuel_53 _cond:
    case 0n _:
      count_newlines.while_exit_54(i, input, n)
    case 1n+_ False{}:
      count_newlines.while_exit_54(i, input, n)
    case 1n+_fuel_53 True{}:
      count_newlines.if_55(U32.is_eq(P.List.get_u32(input, P.U64.to_u32(i)), {10 : U32}), n, i, input, _fuel_53)

def count_newlines(+input: List<&2, U32>) -> P.U64:
  +n = {P.U64{0, 0} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  count_newlines.while_53(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, input))), i, input, n)

def issue_str.if_62(cond: Bool) -> P.Tup2<List<&2, U32>, List<&2, U32>>:
  match cond:
    case True{}:
      P.Tup2{{Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{83 : U32}, Con{{84 : U32}, Con{{82 : U32}, Con{{73 : U32}, Con{{78 : U32}, Con{{71 : U32}, Con{{95 : U32}, Con{{80 : U32}, Con{{79 : U32}, Con{{79 : U32}, Con{{76 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, U32>}}
    case False{}:
      P.Tup2{{Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{67 : U32}, Con{{65 : U32}, Con{{80 : U32}, Con{{65 : U32}, Con{{67 : U32}, Con{{73 : U32}, Con{{84 : U32}, Con{{89 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, U32>}}

def issue_str.if_61(cond: Bool, +code: U32) -> P.Tup2<List<&2, U32>, List<&2, U32>>:
  match cond:
    case True{}:
      P.Tup2{{Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{77 : U32}, Con{{65 : U32}, Con{{88 : U32}, Con{{95 : U32}, Con{{80 : U32}, Con{{73 : U32}, Con{{88 : U32}, Con{{69 : U32}, Con{{76 : U32}, Con{{83 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, U32>}}
    case False{}:
      issue_str.if_62(U32.is_eq(code, ISSUE_POOL()))

def issue_str.if_60(cond: Bool, +code: U32) -> P.Tup2<List<&2, U32>, List<&2, U32>>:
  match cond:
    case True{}:
      P.Tup2{{Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{73 : U32}, Con{{78 : U32}, Con{{86 : U32}, Con{{65 : U32}, Con{{76 : U32}, Con{{73 : U32}, Con{{68 : U32}, Con{{95 : U32}, Con{{67 : U32}, Con{{79 : U32}, Con{{78 : U32}, Con{{70 : U32}, Con{{73 : U32}, Con{{71 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, U32>}}
    case False{}:
      issue_str.if_61(U32.is_eq(code, ISSUE_MAX_PIXELS()), code)

def issue_str.if_59(cond: Bool, +code: U32) -> P.Tup2<List<&2, U32>, List<&2, U32>>:
  match cond:
    case True{}:
      P.Tup2{{Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{81 : U32}, Con{{85 : U32}, Con{{79 : U32}, Con{{84 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, U32>}}
    case False{}:
      issue_str.if_60(U32.is_eq(code, ISSUE_CONFIG()), code)

def issue_str.if_58(cond: Bool, +code: U32) -> P.Tup2<List<&2, U32>, List<&2, U32>>:
  match cond:
    case True{}:
      P.Tup2{{Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{80 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{83 : U32}, Con{{69 : U32}, Con{{95 : U32}, Con{{73 : U32}, Con{{78 : U32}, Con{{84 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, U32>}}
    case False{}:
      issue_str.if_59(U32.is_eq(code, ISSUE_QUOTE()), code)

def issue_str.if_57(cond: Bool, +code: U32) -> P.Tup2<List<&2, U32>, List<&2, U32>>:
  match cond:
    case True{}:
      P.Tup2{{Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{80 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{83 : U32}, Con{{69 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{71 : U32}, Con{{83 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, U32>}}
    case False{}:
      issue_str.if_58(U32.is_eq(code, ISSUE_INT()), code)

def issue_str.if_56(cond: Bool, +code: U32) -> P.Tup2<List<&2, U32>, List<&2, U32>>:
  match cond:
    case True{}:
      P.Tup2{{Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{85 : U32}, Con{{78 : U32}, Con{{75 : U32}, Con{{78 : U32}, Con{{79 : U32}, Con{{87 : U32}, Con{{78 : U32}, Con{{95 : U32}, Con{{68 : U32}, Con{{73 : U32}, Con{{82 : U32}, Con{{69 : U32}, Con{{67 : U32}, Con{{84 : U32}, Con{{73 : U32}, Con{{86 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}, {Nil{} : List<&2, U32>}}
    case False{}:
      issue_str.if_57(U32.is_eq(code, ISSUE_ARGS()), code)

def issue_str(+code: U32) -> P.Tup2<List<&2, U32>, List<&2, U32>>:
  issue_str.if_56(U32.is_eq(code, ISSUE_UNKNOWN()), code)

def push_issue.if_63(cond: Bool, +scene: DslScene, +line_no: U32, +col: U32, +code: U32) -> Unit:
  match cond:
    case True{}:
      +idx = DslScene.get_issue_count(scene)
      Unit{}
    case False{}:
      Unit{}

def push_issue(+scene: DslScene, +line_no: U32, +col: U32, +code: U32) -> Unit:
  push_issue.if_63(P.U64.is_lt(DslScene.get_issue_count(scene), P.U64.from_u32(P.List.len_u32(DslIssue, DslScene.get_issues(scene)))), scene, line_no, col, code)

def emit_parse_issues.if_64(cond: Bool, +scene: DslScene) -> P.U64:
  match cond:
    case True{}:
      DslScene.get_issue_count(scene)
    case False{}:
      MAX_DIAG_EMIT()

def emit_parse_issues.while_exit_66(+i: P.U64, +n: P.U64, +scene: DslScene) -> Unit:
  Unit{}

@unsafe def emit_parse_issues.unpack_67(tup: P.Tup2<List<&2, U32>, List<&2, U32>>, +iss: DslIssue, +i: P.U64, +n: P.U64, +_fuel_65: Nat, +scene: DslScene) -> Unit:
  match tup:
    case P.Tup2{+code_s, +msg_s}:
      _ = M_io.write_json_diag(code_s, DslIssue.get_line_no(iss), DslIssue.get_col(iss), {0 : U32}, msg_s)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      emit_parse_issues.while_65(_fuel_65, P.U64.is_lt(i, n), i, n, scene)

@unsafe def emit_parse_issues.while_65(_fuel_65: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +scene: DslScene) -> Unit:
  match _fuel_65 _cond:
    case 0n _:
      emit_parse_issues.while_exit_66(i, n, scene)
    case 1n+_ False{}:
      emit_parse_issues.while_exit_66(i, n, scene)
    case 1n+_fuel_65 True{}:
      +iss = P.List.get_or(DslIssue, DslScene.get_issues(scene), U32.to_nat(P.U64.to_u32(i)), {DslIssue{{0 : U32}, {0 : U32}, {0 : U32}} : DslIssue})
      emit_parse_issues.unpack_67(issue_str(DslIssue.get_code(iss)), iss, i, n, _fuel_65, scene)

def emit_parse_issues(+scene: DslScene) -> Unit:
  +n = emit_parse_issues.if_64(P.U64.is_lt(DslScene.get_issue_count(scene), MAX_DIAG_EMIT()), scene)
  +i = {P.U64{0, 0} : P.U64}
  emit_parse_issues.while_65(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, scene)

def intern_str.while_exit_69(+i: P.U64, +text: List<&2, U32>, +off: P.U64, +cap: P.U64, +dst: List<&2, U32>, +scene: DslScene) -> P.Tup2<U32, U32>:
  P.Tup2{P.U64.to_u32(off), P.U64.to_u32(i)}

def intern_str.while_68(_fuel_68: Nat, _cond: Bool, +i: P.U64, +text: List<&2, U32>, +off: P.U64, +cap: P.U64, +dst: List<&2, U32>, +scene: DslScene) -> P.Tup2<U32, U32>:
  match _fuel_68 _cond:
    case 0n _:
      intern_str.while_exit_69(i, text, off, cap, dst, scene)
    case 1n+_ False{}:
      intern_str.while_exit_69(i, text, off, cap, dst, scene)
    case 1n+_fuel_68 True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(P.U64.add(off, i))), P.List.get_u32(text, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      intern_str.while_68(_fuel_68, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))) && P.U64.is_lt(P.U64.add(off, i), cap)), i, text, off, cap, dst, scene)

def intern_str(+scene: DslScene, +text: List<&2, U32>) -> P.Tup2<U32, U32>:
  +off = DslScene.get_pool_len(scene)
  +cap = C_stage0_std_arena.AllocBuf.get_len(DslScene.get_pool(scene))
  +dst = C_stage0_std_arena.byte_slice(DslScene.get_pool(scene))
  +i = {P.U64{0, 0} : P.U64}
  intern_str.while_68(U32.to_nat(65536), (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, text))) && P.U64.is_lt(P.U64.add(off, i), cap)), i, text, off, cap, dst, scene)

def pool_slice(+scene: DslScene, +off: U32, +len: U32) -> List<&2, U32>:
  +raw = C_stage0_std_arena.byte_view(DslScene.get_pool(scene))
  subslice(raw, P.U64.from_u32(off), P.U64.from_u32(len))

def push_layer.if_70(cond: Bool, +l: DslLayer, +line_no: U32, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      ISSUE_CAPACITY()
    case False{}:
      +item = l
      +idx = DslScene.get_layer_count(scene)
      {0 : U32}

def push_layer(+scene: DslScene, +l: DslLayer, +line_no: U32) -> U32:
  push_layer.if_70(P.U64.is_ge(DslScene.get_layer_count(scene), P.U64.from_u32(P.List.len_u32(DslLayer, DslScene.get_layers(scene)))), l, line_no, scene)

def finish_quoted_str.unpack_74(tup: P.Tup2<U32, U32>) -> P.Tup3<U32, U32, U32>:
  match tup:
    case P.Tup2{+off, +len}:
      P.Tup3{off, len, {0 : U32}}

def finish_quoted_str.if_73(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +qs: P.U64, +ql: P.U64) -> P.Tup3<U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup3{{0 : U32}, {0 : U32}, ISSUE_POOL()}
    case False{}:
      finish_quoted_str.unpack_74(intern_str(scene, subslice(line, qs, ql)))

def finish_quoted_str.if_72(cond: Bool, +scene: DslScene, +ql: P.U64, +line: List<&2, U32>, +qs: P.U64) -> P.Tup3<U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup3{{0 : U32}, {0 : U32}, ISSUE_QUOTE()}
    case False{}:
      finish_quoted_str.if_73((P.U64.is_ge(DslScene.get_pool_len(scene), C_stage0_std_arena.AllocBuf.get_len(DslScene.get_pool(scene))) || P.U64.is_gt(ql, P.U64.sub(C_stage0_std_arena.AllocBuf.get_len(DslScene.get_pool(scene)), DslScene.get_pool_len(scene)))), scene, line, qs, ql)

def finish_quoted_str.unpack_71(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +line: List<&2, U32>) -> P.Tup3<U32, U32, U32>:
  match tup:
    case P.Tup3{+qs, +ql, +ok}:
      finish_quoted_str.if_72(Bool.not(ok), scene, ql, line, qs)

def finish_quoted_str(+scene: DslScene, +line: List<&2, U32>, +p1: P.U64) -> P.Tup3<U32, U32, U32>:
  finish_quoted_str.unpack_71(next_quoted(line, p1), scene, line)

def parse_render_cmd.if_80(cond: Bool, +scene: DslScene, +nums: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      {0 : U32}

def parse_render_cmd.if_79(cond: Bool, +n: P.U64, +scene: DslScene, +nums: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_render_cmd.if_80(P.U64.is_lt(n, {P.U64{0, 2} : P.U64}), scene, nums)

def parse_render_cmd.unpack_78(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +nums: List<&2, P.I64>) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_render_cmd.if_79(bad, n, scene, nums)

def parse_render_cmd.if_84(cond: Bool, +scene: DslScene, +nums: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      {0 : U32}

def parse_render_cmd.if_83(cond: Bool, +n: P.U64, +scene: DslScene, +nums: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_render_cmd.if_84(P.U64.is_lt(n, {P.U64{0, 2} : P.U64}), scene, nums)

def parse_render_cmd.unpack_82(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +nums: List<&2, P.I64>) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_render_cmd.if_83(bad, n, scene, nums)

def parse_render_cmd.if_81(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64) -> U32:
  match cond:
    case True{}:
      +nums = P.List.repeat(P.I64, {2 : U32}, {P.I64{0, 0} : P.I64})
      parse_render_cmd.unpack_82(parse_ints(line, p1, nums), scene, nums)
    case False{}:
      ISSUE_ARGS()

def parse_render_cmd.if_77(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +kind: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      +nums = P.List.repeat(P.I64, {2 : U32}, {P.I64{0, 0} : P.I64})
      parse_render_cmd.unpack_78(parse_ints(line, p1, nums), scene, nums)
    case False{}:
      parse_render_cmd.if_81(bytes_eq(kind, {Con{{112 : U32}, Con{{112 : U32}, Con{{109 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}), scene, line, p1)

def parse_render_cmd.if_76(cond: Bool, +scene: DslScene, +kind: List<&2, U32>, +line: List<&2, U32>, +p1: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      parse_render_cmd.if_77(bytes_eq(kind, {Con{{114 : U32}, Con{{97 : U32}, Con{{119 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}), scene, line, p1, kind)

def parse_render_cmd.unpack_75(tup: P.Tup3<P.U64, P.U64, P.U64>, +line: List<&2, U32>, +scene: DslScene) -> U32:
  match tup:
    case P.Tup3{+w0, +wl, +p1}:
      +kind = subslice(line, w0, wl)
      parse_render_cmd.if_76(bytes_eq(kind, {Con{{97 : U32}, Con{{117 : U32}, Con{{100 : U32}, Con{{105 : U32}, Con{{111 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), scene, kind, line, p1)

def parse_render_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64) -> U32:
  parse_render_cmd.unpack_75(next_word(line, pos), line, scene)

def parse_config_cmd.if_90(cond: Bool, +scene: DslScene, +v: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_MAX_PIXELS()
    case False{}:
      {0 : U32}

def parse_config_cmd.if_89(cond: Bool, +v: List<&2, P.I64>, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      ISSUE_CONFIG()
    case False{}:
      +w = P.I64.to_u64(P.List.get_i64(v, {0 : U32}))
      +h = P.I64.to_u64(P.List.get_i64(v, {1 : U32}))
      parse_config_cmd.if_90(P.U64.is_gt(P.U64.mul(w, h), DslScene.get_max_pixels(scene)), scene, v)

def parse_config_cmd.if_88(cond: Bool, +v: List<&2, P.I64>, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      ISSUE_CONFIG()
    case False{}:
      parse_config_cmd.if_89((((P.I64.is_gt(P.List.get_i64(v, {0 : U32}), P.I64.from_u32(MAX_DIM())) || P.I64.is_gt(P.List.get_i64(v, {1 : U32}), P.I64.from_u32(MAX_DIM()))) || P.I64.is_gt(P.List.get_i64(v, {2 : U32}), P.I64.from_u32(MAX_FPS()))) || P.I64.is_gt(P.List.get_i64(v, {3 : U32}), {P.I64{0, 4294967295} : P.I64})), v, scene)

def parse_config_cmd.if_87(cond: Bool, +v: List<&2, P.I64>, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_config_cmd.if_88((((P.I64.is_lt(P.List.get_i64(v, {0 : U32}), {P.I64{0, 1} : P.I64}) || P.I64.is_lt(P.List.get_i64(v, {1 : U32}), {P.I64{0, 1} : P.I64})) || P.I64.is_lt(P.List.get_i64(v, {2 : U32}), {P.I64{0, 1} : P.I64})) || P.I64.is_lt(P.List.get_i64(v, {3 : U32}), {P.I64{0, 1} : P.I64})), v, scene)

def parse_config_cmd.if_86(cond: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_config_cmd.if_87(P.U64.is_lt(n, {P.U64{0, 4} : P.U64}), v, scene)

def parse_config_cmd.unpack_85(tup: P.Tup3<P.U64, P.U64, Bool>, +v: List<&2, P.I64>, +scene: DslScene) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_config_cmd.if_86(bad, n, v, scene)

def parse_config_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64) -> U32:
  +v = P.List.repeat(P.I64, {4 : U32}, {P.I64{0, 0} : P.I64})
  parse_config_cmd.unpack_85(parse_ints(line, pos, v), v, scene)

def parse_bg_glow.if_94(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_bg_glow.if_95(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_bg_glow.if_93(cond: Bool, +n: P.U64, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_bg_glow.if_94(P.U64.is_lt(n, {P.U64{0, 8} : P.U64}), l, v, scene, line_no)
    case False{}:
      parse_bg_glow.if_95(P.U64.is_lt(n, {P.U64{0, 9} : P.U64}), l, v, scene, line_no)

def parse_bg_glow.if_92(cond: Bool, +is_bg: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      +l = empty_layer()
      parse_bg_glow.if_93(is_bg, n, l, v, scene, line_no)

def parse_bg_glow.unpack_91(tup: P.Tup3<P.U64, P.U64, Bool>, +is_bg: Bool, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_bg_glow.if_92(bad, is_bg, n, v, scene, line_no)

def parse_bg_glow(+scene: DslScene, +is_bg: Bool, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {9 : U32}, {P.I64{0, 0} : P.I64})
  parse_bg_glow.unpack_91(parse_ints(line, pos, v), is_bg, v, scene, line_no)

def parse_rect_cmd.if_98(cond: Bool, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      +l = empty_layer()
      push_layer(scene, l, line_no)

def parse_rect_cmd.if_97(cond: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_rect_cmd.if_98(P.U64.is_lt(n, {P.U64{0, 14} : P.U64}), v, scene, line_no)

def parse_rect_cmd.unpack_96(tup: P.Tup3<P.U64, P.U64, Bool>, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_rect_cmd.if_97(bad, n, v, scene, line_no)

def parse_rect_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {14 : U32}, {P.I64{0, 0} : P.I64})
  parse_rect_cmd.unpack_96(parse_ints(line, pos, v), v, scene, line_no)

def parse_circle_cmd.if_101(cond: Bool, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      +l = empty_layer()
      push_layer(scene, l, line_no)

def parse_circle_cmd.if_100(cond: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_circle_cmd.if_101(P.U64.is_lt(n, {P.U64{0, 13} : P.U64}), v, scene, line_no)

def parse_circle_cmd.unpack_99(tup: P.Tup3<P.U64, P.U64, Bool>, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_circle_cmd.if_100(bad, n, v, scene, line_no)

def parse_circle_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {13 : U32}, {P.I64{0, 0} : P.I64})
  parse_circle_cmd.unpack_99(parse_ints(line, pos, v), v, scene, line_no)

def parse_star_ring.if_105(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_star_ring.if_106(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_star_ring.if_104(cond: Bool, +n: P.U64, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_star_ring.if_105(P.U64.is_lt(n, {P.U64{0, 12} : P.U64}), l, v, scene, line_no)
    case False{}:
      parse_star_ring.if_106(P.U64.is_lt(n, {P.U64{0, 10} : P.U64}), l, v, scene, line_no)

def parse_star_ring.if_103(cond: Bool, +is_star: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      +l = empty_layer()
      parse_star_ring.if_104(is_star, n, l, v, scene, line_no)

def parse_star_ring.unpack_102(tup: P.Tup3<P.U64, P.U64, Bool>, +is_star: Bool, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_star_ring.if_103(bad, is_star, n, v, scene, line_no)

def parse_star_ring(+scene: DslScene, +is_star: Bool, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {12 : U32}, {P.I64{0, 0} : P.I64})
  parse_star_ring.unpack_102(parse_ints(line, pos, v), is_star, v, scene, line_no)

def parse_bar_blur.if_110(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_bar_blur.if_111(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_bar_blur.if_109(cond: Bool, +n: P.U64, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_bar_blur.if_110(P.U64.is_lt(n, {P.U64{0, 10} : P.U64}), l, v, scene, line_no)
    case False{}:
      parse_bar_blur.if_111(P.U64.is_lt(n, {P.U64{0, 7} : P.U64}), l, v, scene, line_no)

def parse_bar_blur.if_108(cond: Bool, +is_bar: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      +l = empty_layer()
      parse_bar_blur.if_109(is_bar, n, l, v, scene, line_no)

def parse_bar_blur.unpack_107(tup: P.Tup3<P.U64, P.U64, Bool>, +is_bar: Bool, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_bar_blur.if_108(bad, is_bar, n, v, scene, line_no)

def parse_bar_blur(+scene: DslScene, +is_bar: Bool, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {10 : U32}, {P.I64{0, 0} : P.I64})
  parse_bar_blur.unpack_107(parse_ints(line, pos, v), is_bar, v, scene, line_no)

def parse_img_text.match_117(+scrut: DslKind, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match scrut:
    case DslKind.Img{}:
      push_layer(scene, l, line_no)
    case _:
      push_layer(scene, l, line_no)

def parse_img_text.if_116(cond: Bool, +qe: U32, +kind: DslKind, +v: List<&2, P.I64>, +off: U32, +len: U32, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      qe
    case False{}:
      +l = empty_layer()
      parse_img_text.match_117(kind, l, v, scene, line_no)

def parse_img_text.unpack_115(tup: P.Tup3<U32, U32, U32>, +kind: DslKind, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+off, +len, +qe}:
      parse_img_text.if_116(U32.is_ne(qe, {0 : U32}), qe, kind, v, off, len, scene, line_no)

def parse_img_text.if_114(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +kind: DslKind, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_img_text.unpack_115(finish_quoted_str(scene, line, p1), kind, v, scene, line_no)

def parse_img_text.if_113(cond: Bool, +n: P.U64, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +kind: DslKind, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_img_text.if_114(P.U64.is_lt(n, {P.U64{0, 10} : P.U64}), scene, line, p1, kind, v, line_no)

def parse_img_text.unpack_112(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +line: List<&2, U32>, +kind: DslKind, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +p1, +bad}:
      parse_img_text.if_113(bad, n, scene, line, p1, kind, v, line_no)

def parse_img_text(+scene: DslScene, +kind: DslKind, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {10 : U32}, {P.I64{0, 0} : P.I64})
  parse_img_text.unpack_112(parse_ints(line, pos, v), scene, line, kind, v, line_no)

def parse_img_mask_cmd.if_122(cond: Bool, +qe: U32, +v: List<&2, P.I64>, +off: U32, +len: U32, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      qe
    case False{}:
      +l = empty_layer()
      push_layer(scene, l, line_no)

def parse_img_mask_cmd.unpack_121(tup: P.Tup3<U32, U32, U32>, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+off, +len, +qe}:
      parse_img_mask_cmd.if_122(U32.is_ne(qe, {0 : U32}), qe, v, off, len, scene, line_no)

def parse_img_mask_cmd.if_120(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_img_mask_cmd.unpack_121(finish_quoted_str(scene, line, p1), v, scene, line_no)

def parse_img_mask_cmd.if_119(cond: Bool, +n: P.U64, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_img_mask_cmd.if_120(P.U64.is_lt(n, {P.U64{0, 11} : P.U64}), scene, line, p1, v, line_no)

def parse_img_mask_cmd.unpack_118(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +line: List<&2, U32>, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +p1, +bad}:
      parse_img_mask_cmd.if_119(bad, n, scene, line, p1, v, line_no)

def parse_img_mask_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {11 : U32}, {P.I64{0, 0} : P.I64})
  parse_img_mask_cmd.unpack_118(parse_ints(line, pos, v), scene, line, v, line_no)

def parse_video_cmd.if_127(cond: Bool, +qe: U32, +v: List<&2, P.I64>, +off: U32, +len: U32, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      qe
    case False{}:
      +l = empty_layer()
      push_layer(scene, l, line_no)

def parse_video_cmd.unpack_126(tup: P.Tup3<U32, U32, U32>, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+off, +len, +qe}:
      parse_video_cmd.if_127(U32.is_ne(qe, {0 : U32}), qe, v, off, len, scene, line_no)

def parse_video_cmd.if_125(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_video_cmd.unpack_126(finish_quoted_str(scene, line, p1), v, scene, line_no)

def parse_video_cmd.if_124(cond: Bool, +n: P.U64, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_video_cmd.if_125(P.U64.is_lt(n, {P.U64{0, 12} : P.U64}), scene, line, p1, v, line_no)

def parse_video_cmd.unpack_123(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +line: List<&2, U32>, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +p1, +bad}:
      parse_video_cmd.if_124(bad, n, scene, line, p1, v, line_no)

def parse_video_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {12 : U32}, {P.I64{0, 0} : P.I64})
  parse_video_cmd.unpack_123(parse_ints(line, pos, v), scene, line, v, line_no)

def parse_mesh3d_cmd.if_130(cond: Bool, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      +l = empty_layer()
      push_layer(scene, l, line_no)

def parse_mesh3d_cmd.if_129(cond: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_mesh3d_cmd.if_130(P.U64.is_lt(n, {P.U64{0, 14} : P.U64}), v, scene, line_no)

def parse_mesh3d_cmd.unpack_128(tup: P.Tup3<P.U64, P.U64, Bool>, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_mesh3d_cmd.if_129(bad, n, v, scene, line_no)

def parse_mesh3d_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {14 : U32}, {P.I64{0, 0} : P.I64})
  parse_mesh3d_cmd.unpack_128(parse_ints(line, pos, v), v, scene, line_no)

def parse_noise_leak_lut.unpack_135(tup: P.Tup2<P.I32, P.I32>, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup2{+slo, +shi}:
      push_layer(scene, l, line_no)

def parse_noise_leak_lut.if_134(cond: Bool, +v: List<&2, P.I64>, +l: DslLayer, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_noise_leak_lut.unpack_135(pack_seed(to_i32(P.List.get_i64(v, {2 : U32}))), l, v, scene, line_no)

def parse_noise_leak_lut.unpack_138(tup: P.Tup2<P.I32, P.I32>, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup2{+slo, +shi}:
      push_layer(scene, l, line_no)

def parse_noise_leak_lut.if_137(cond: Bool, +v: List<&2, P.I64>, +l: DslLayer, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_noise_leak_lut.unpack_138(pack_seed(to_i32(P.List.get_i64(v, {2 : U32}))), l, v, scene, line_no)

def parse_noise_leak_lut.if_139(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_noise_leak_lut.if_136(cond: Bool, +n: P.U64, +v: List<&2, P.I64>, +l: DslLayer, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_noise_leak_lut.if_137(P.U64.is_lt(n, {P.U64{0, 10} : P.U64}), v, l, scene, line_no)
    case False{}:
      parse_noise_leak_lut.if_139(P.U64.is_lt(n, {P.U64{0, 4} : P.U64}), l, v, scene, line_no)

def parse_noise_leak_lut.if_133(cond: Bool, +n: P.U64, +v: List<&2, P.I64>, +l: DslLayer, +scene: DslScene, +line_no: U32, +mode: U32) -> U32:
  match cond:
    case True{}:
      parse_noise_leak_lut.if_134(P.U64.is_lt(n, {P.U64{0, 11} : P.U64}), v, l, scene, line_no)
    case False{}:
      parse_noise_leak_lut.if_136(U32.is_eq(mode, {1 : U32}), n, v, l, scene, line_no)

def parse_noise_leak_lut.if_132(cond: Bool, +mode: U32, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      +l = empty_layer()
      parse_noise_leak_lut.if_133(U32.is_eq(mode, {0 : U32}), n, v, l, scene, line_no, mode)

def parse_noise_leak_lut.unpack_131(tup: P.Tup3<P.U64, P.U64, Bool>, +mode: U32, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_noise_leak_lut.if_132(bad, mode, n, v, scene, line_no)

def parse_noise_leak_lut(+scene: DslScene, +mode: U32, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {11 : U32}, {P.I64{0, 0} : P.I64})
  parse_noise_leak_lut.unpack_131(parse_ints(line, pos, v), mode, v, scene, line_no)

def parse_caption_cmd.if_145(cond: Bool, +qe: U32, +scene: DslScene, +v: List<&2, P.I64>, +off: U32, +len: U32) -> U32:
  match cond:
    case True{}:
      qe
    case False{}:
      +idx = DslScene.get_caption_count(scene)
      {0 : U32}

def parse_caption_cmd.unpack_144(tup: P.Tup3<U32, U32, U32>, +scene: DslScene, +v: List<&2, P.I64>) -> U32:
  match tup:
    case P.Tup3{+off, +len, +qe}:
      parse_caption_cmd.if_145(U32.is_ne(qe, {0 : U32}), qe, scene, v, off, len)

def parse_caption_cmd.if_143(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_CAPACITY()
    case False{}:
      parse_caption_cmd.unpack_144(finish_quoted_str(scene, line, p1), scene, v)

def parse_caption_cmd.if_142(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_caption_cmd.if_143(P.U64.is_ge(DslScene.get_caption_count(scene), P.U64.from_u32(P.List.len_u32(DslCaption, DslScene.get_captions(scene)))), scene, line, p1, v)

def parse_caption_cmd.if_141(cond: Bool, +n: P.U64, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_caption_cmd.if_142(P.U64.is_lt(n, {P.U64{0, 2} : P.U64}), scene, line, p1, v)

def parse_caption_cmd.unpack_140(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +line: List<&2, U32>, +v: List<&2, P.I64>) -> U32:
  match tup:
    case P.Tup3{+n, +p1, +bad}:
      parse_caption_cmd.if_141(bad, n, scene, line, p1, v)

def parse_caption_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {2 : U32}, {P.I64{0, 0} : P.I64})
  parse_caption_cmd.unpack_140(parse_ints(line, pos, v), scene, line, v)

def parse_audio_cmd.if_152(cond: Bool) -> C_remotion_render_audio.AudioWaveform:
  match cond:
    case True{}:
      C_remotion_render_audio.AudioWaveform.Saw{}
    case False{}:
      C_remotion_render_audio.AudioWaveform.Noise{}

def parse_audio_cmd.if_151(cond: Bool, +v: List<&2, P.I64>) -> C_remotion_render_audio.AudioWaveform:
  match cond:
    case True{}:
      C_remotion_render_audio.AudioWaveform.Triangle{}
    case False{}:
      parse_audio_cmd.if_152(P.I64.is_eq(P.List.get_i64(v, {5 : U32}), {P.I64{0, 2} : P.I64}))

def parse_audio_cmd.if_150(cond: Bool, +v: List<&2, P.I64>) -> C_remotion_render_audio.AudioWaveform:
  match cond:
    case True{}:
      C_remotion_render_audio.AudioWaveform.Sine{}
    case False{}:
      parse_audio_cmd.if_151(P.I64.is_eq(P.List.get_i64(v, {5 : U32}), {P.I64{0, 1} : P.I64}), v)

def parse_audio_cmd.if_154(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def parse_audio_cmd.if_153(cond: Bool, +dur: U32) -> U32:
  match cond:
    case True{}:
      {2 : U32}
    case False{}:
      parse_audio_cmd.if_154(U32.is_ge(dur, {4 : U32}))

def parse_audio_cmd.if_156(cond: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      {0 : U32}

def parse_audio_cmd.if_155(cond: Bool, +dur: U32) -> U32:
  match cond:
    case True{}:
      {3 : U32}
    case False{}:
      parse_audio_cmd.if_156(U32.is_ge(dur, {4 : U32}))

def parse_audio_cmd.if_149(cond: Bool, +v: List<&2, P.I64>, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      ISSUE_CAPACITY()
    case False{}:
      +dur = to_u32_min1(P.List.get_i64(v, {1 : U32}))
      +wf = parse_audio_cmd.if_150(P.I64.is_eq(P.List.get_i64(v, {5 : U32}), {P.I64{0, 0} : P.I64}), v)
      +pan = P.I64.div(P.I64.mul(P.I64.from_u32(to_u32_range(P.List.get_i64(v, {6 : U32}), {0 : U32}, {100 : U32})), C_remotion_animate_fixed.SCALE()), {P.I64{0, 100} : P.I64})
      +fi = parse_audio_cmd.if_153(U32.is_ge(dur, {8 : U32}), dur)
      +fo = parse_audio_cmd.if_155(U32.is_ge(dur, {9 : U32}), dur)
      +idx = DslScene.get_audio_count(scene)
      {0 : U32}

def parse_audio_cmd.if_148(cond: Bool, +scene: DslScene, +v: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_audio_cmd.if_149(P.U64.is_ge(DslScene.get_audio_count(scene), P.U64.from_u32(P.List.len_u32(C_remotion_render_audio.AudioClip, DslScene.get_audio(scene)))), v, scene)

def parse_audio_cmd.if_147(cond: Bool, +n: P.U64, +scene: DslScene, +v: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_audio_cmd.if_148(P.U64.is_lt(n, {P.U64{0, 7} : P.U64}), scene, v)

def parse_audio_cmd.unpack_146(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +v: List<&2, P.I64>) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_audio_cmd.if_147(bad, n, scene, v)

def parse_audio_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {7 : U32}, {P.I64{0, 0} : P.I64})
  parse_audio_cmd.unpack_146(parse_ints(line, pos, v), scene, v)

def parse_audio_file_cmd.if_162(cond: Bool, +qe: U32, +scene: DslScene, +v: List<&2, P.I64>, +off: U32, +len: U32, +line_no: U32) -> U32:
  match cond:
    case True{}:
      qe
    case False{}:
      +idx = DslScene.get_audio_file_count(scene)
      {0 : U32}

def parse_audio_file_cmd.unpack_161(tup: P.Tup3<U32, U32, U32>, +scene: DslScene, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+off, +len, +qe}:
      parse_audio_file_cmd.if_162(U32.is_ne(qe, {0 : U32}), qe, scene, v, off, len, line_no)

def parse_audio_file_cmd.if_160(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_CAPACITY()
    case False{}:
      parse_audio_file_cmd.unpack_161(finish_quoted_str(scene, line, p1), scene, v, line_no)

def parse_audio_file_cmd.if_159(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_audio_file_cmd.if_160(P.U64.is_ge(DslScene.get_audio_file_count(scene), P.U64.from_u32(P.List.len_u32(DslAudioFile, DslScene.get_audio_files(scene)))), scene, line, p1, v, line_no)

def parse_audio_file_cmd.if_158(cond: Bool, +n: P.U64, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_audio_file_cmd.if_159(P.U64.is_lt(n, {P.U64{0, 5} : P.U64}), scene, line, p1, v, line_no)

def parse_audio_file_cmd.unpack_157(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +line: List<&2, U32>, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +p1, +bad}:
      parse_audio_file_cmd.if_158(bad, n, scene, line, p1, v, line_no)

def parse_audio_file_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {5 : U32}, {P.I64{0, 0} : P.I64})
  parse_audio_file_cmd.unpack_157(parse_ints(line, pos, v), scene, line, v, line_no)

def parse_sprite_cmd.if_168(cond: Bool, +v: List<&2, P.I64>) -> P.I32:
  match cond:
    case True{}:
      to_i32(P.List.get_i64(v, {13 : U32}))
    case False{}:
      P.I32.from_u32(0)

def parse_sprite_cmd.if_167(cond: Bool, +qe: U32, +n: P.U64, +v: List<&2, P.I64>, +off: U32, +len: U32, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      qe
    case False{}:
      +rot0 = parse_sprite_cmd.if_168(P.U64.is_ge(n, {P.U64{0, 14} : P.U64}), v)
      +l = empty_layer()
      push_layer(scene, l, line_no)

def parse_sprite_cmd.unpack_166(tup: P.Tup3<U32, U32, U32>, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+off, +len, +qe}:
      parse_sprite_cmd.if_167(U32.is_ne(qe, {0 : U32}), qe, n, v, off, len, scene, line_no)

def parse_sprite_cmd.if_165(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +n: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      parse_sprite_cmd.unpack_166(finish_quoted_str(scene, line, p1), n, v, scene, line_no)

def parse_sprite_cmd.if_164(cond: Bool, +n: P.U64, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_sprite_cmd.if_165(P.U64.is_lt(n, {P.U64{0, 13} : P.U64}), scene, line, p1, n, v, line_no)

def parse_sprite_cmd.unpack_163(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +line: List<&2, U32>, +v: List<&2, P.I64>, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +p1, +bad}:
      parse_sprite_cmd.if_164(bad, n, scene, line, p1, v, line_no)

def parse_sprite_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {14 : U32}, {P.I64{0, 0} : P.I64})
  parse_sprite_cmd.unpack_163(parse_ints(line, pos, v), scene, line, v, line_no)

def parse_fade_grain_cmd.if_172(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_fade_grain_cmd.if_173(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_fade_grain_cmd.if_171(cond: Bool, +n: P.U64, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_fade_grain_cmd.if_172(P.U64.is_lt(n, {P.U64{0, 8} : P.U64}), l, v, scene, line_no)
    case False{}:
      parse_fade_grain_cmd.if_173(P.U64.is_lt(n, {P.U64{0, 3} : P.U64}), l, v, scene, line_no)

def parse_fade_grain_cmd.if_170(cond: Bool, +is_fade: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      +l = empty_layer()
      parse_fade_grain_cmd.if_171(is_fade, n, l, v, scene, line_no)

def parse_fade_grain_cmd.unpack_169(tup: P.Tup3<P.U64, P.U64, Bool>, +is_fade: Bool, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_fade_grain_cmd.if_170(bad, is_fade, n, v, scene, line_no)

def parse_fade_grain_cmd(+scene: DslScene, +is_fade: Bool, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {8 : U32}, {P.I64{0, 0} : P.I64})
  parse_fade_grain_cmd.unpack_169(parse_ints(line, pos, v), is_fade, v, scene, line_no)

def parse_orb_cmd.if_176(cond: Bool, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      +l = empty_layer()
      push_layer(scene, l, line_no)

def parse_orb_cmd.if_175(cond: Bool, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_orb_cmd.if_176(P.U64.is_lt(n, {P.U64{0, 15} : P.U64}), v, scene, line_no)

def parse_orb_cmd.unpack_174(tup: P.Tup3<P.U64, P.U64, Bool>, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_orb_cmd.if_175(bad, n, v, scene, line_no)

def parse_orb_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {15 : U32}, {P.I64{0, 0} : P.I64})
  parse_orb_cmd.unpack_174(parse_ints(line, pos, v), v, scene, line_no)

def parse_cinema_a.if_180(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_cinema_a.if_182(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_cinema_a.if_183(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_cinema_a.if_181(cond: Bool, +n: P.U64, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_cinema_a.if_182(P.U64.is_lt(n, {P.U64{0, 5} : P.U64}), l, v, scene, line_no)
    case False{}:
      parse_cinema_a.if_183(P.U64.is_lt(n, {P.U64{0, 7} : P.U64}), l, v, scene, line_no)

def parse_cinema_a.if_179(cond: Bool, +n: P.U64, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32, +sub: U32) -> U32:
  match cond:
    case True{}:
      parse_cinema_a.if_180(P.U64.is_lt(n, {P.U64{0, 7} : P.U64}), l, v, scene, line_no)
    case False{}:
      parse_cinema_a.if_181(U32.is_eq(sub, {1 : U32}), n, l, v, scene, line_no)

def parse_cinema_a.if_178(cond: Bool, +sub: U32, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      +l = empty_layer()
      parse_cinema_a.if_179(U32.is_eq(sub, {0 : U32}), n, l, v, scene, line_no, sub)

def parse_cinema_a.unpack_177(tup: P.Tup3<P.U64, P.U64, Bool>, +sub: U32, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_cinema_a.if_178(bad, sub, n, v, scene, line_no)

def parse_cinema_a(+scene: DslScene, +sub: U32, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {7 : U32}, {P.I64{0, 0} : P.I64})
  parse_cinema_a.unpack_177(parse_ints(line, pos, v), sub, v, scene, line_no)

def parse_cinema_b.if_187(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_cinema_b.if_188(cond: Bool, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      push_layer(scene, l, line_no)

def parse_cinema_b.if_186(cond: Bool, +n: P.U64, +l: DslLayer, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_cinema_b.if_187(P.U64.is_lt(n, {P.U64{0, 5} : P.U64}), l, v, scene, line_no)
    case False{}:
      parse_cinema_b.if_188(P.U64.is_lt(n, {P.U64{0, 4} : P.U64}), l, v, scene, line_no)

def parse_cinema_b.if_185(cond: Bool, +sub: U32, +n: P.U64, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      +l = empty_layer()
      parse_cinema_b.if_186(U32.is_eq(sub, {0 : U32}), n, l, v, scene, line_no)

def parse_cinema_b.unpack_184(tup: P.Tup3<P.U64, P.U64, Bool>, +sub: U32, +v: List<&2, P.I64>, +scene: DslScene, +line_no: U32) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_cinema_b.if_185(bad, sub, n, v, scene, line_no)

def parse_cinema_b(+scene: DslScene, +sub: U32, +line: List<&2, U32>, +pos: P.U64, +line_no: U32) -> U32:
  +v = P.List.repeat(P.I64, {5 : U32}, {P.I64{0, 0} : P.I64})
  parse_cinema_b.unpack_184(parse_ints(line, pos, v), sub, v, scene, line_no)

def parse_score_cmd.if_191(cond: Bool, +scene: DslScene, +v: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_ARGS()
    case False{}:
      {0 : U32}

def parse_score_cmd.if_190(cond: Bool, +n: P.U64, +scene: DslScene, +v: List<&2, P.I64>) -> U32:
  match cond:
    case True{}:
      ISSUE_INT()
    case False{}:
      parse_score_cmd.if_191(P.U64.is_lt(n, {P.U64{0, 4} : P.U64}), scene, v)

def parse_score_cmd.unpack_189(tup: P.Tup3<P.U64, P.U64, Bool>, +scene: DslScene, +v: List<&2, P.I64>) -> U32:
  match tup:
    case P.Tup3{+n, +_, +bad}:
      parse_score_cmd.if_190(bad, n, scene, v)

def parse_score_cmd(+scene: DslScene, +line: List<&2, U32>, +pos: P.U64) -> U32:
  +v = P.List.repeat(P.I64, {4 : U32}, {P.I64{0, 0} : P.I64})
  parse_score_cmd.unpack_189(parse_ints(line, pos, v), scene, v)

def parse_line_v5.if_198(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64) -> U32:
  match cond:
    case True{}:
      parse_score_cmd(scene, line, p1)
    case False{}:
      ISSUE_UNKNOWN()

def parse_line_v5.if_197(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_cinema_b(scene, {1 : U32}, line, p1, line_no)
    case False{}:
      parse_line_v5.if_198(bytes_eq(cmd, {Con{{83 : U32}, Con{{67 : U32}, Con{{79 : U32}, Con{{82 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), scene, line, p1)

def parse_line_v5.if_196(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_cinema_b(scene, {0 : U32}, line, p1, line_no)
    case False{}:
      parse_line_v5.if_197(bytes_eq(cmd, {Con{{83 : U32}, Con{{80 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{75 : U32}, Con{{76 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v5.if_195(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_cinema_a(scene, {2 : U32}, line, p1, line_no)
    case False{}:
      parse_line_v5.if_196(bytes_eq(cmd, {Con{{82 : U32}, Con{{65 : U32}, Con{{73 : U32}, Con{{78 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v5.if_194(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_cinema_a(scene, {1 : U32}, line, p1, line_no)
    case False{}:
      parse_line_v5.if_195(bytes_eq(cmd, {Con{{87 : U32}, Con{{65 : U32}, Con{{86 : U32}, Con{{69 : U32}, Con{{70 : U32}, Con{{79 : U32}, Con{{82 : U32}, Con{{77 : U32}, {Nil{} : List<&2, U32>}}}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v5.if_193(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_orb_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_v5.if_194(bytes_eq(cmd, {Con{{72 : U32}, Con{{69 : U32}, Con{{88 : U32}, Con{{95 : U32}, Con{{82 : U32}, Con{{65 : U32}, Con{{68 : U32}, Con{{65 : U32}, Con{{82 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v5.if_192(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_cinema_a(scene, {0 : U32}, line, p1, line_no)
    case False{}:
      parse_line_v5.if_193(bytes_eq(cmd, {Con{{79 : U32}, Con{{82 : U32}, Con{{66 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v5(+scene: DslScene, +cmd: List<&2, U32>, +line: List<&2, U32>, +p1: P.U64, +line_no: U32) -> U32:
  parse_line_v5.if_192(bytes_eq(cmd, {Con{{77 : U32}, Con{{69 : U32}, Con{{83 : U32}, Con{{72 : U32}, Con{{95 : U32}, Con{{66 : U32}, Con{{71 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v45b.if_201(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_fade_grain_cmd(scene, {False{} : Bool}, line, p1, line_no)
    case False{}:
      parse_line_v5(scene, cmd, line, p1, line_no)

def parse_line_v45b.if_200(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_fade_grain_cmd(scene, {True{} : Bool}, line, p1, line_no)
    case False{}:
      parse_line_v45b.if_201(bytes_eq(cmd, {Con{{71 : U32}, Con{{82 : U32}, Con{{65 : U32}, Con{{73 : U32}, Con{{78 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v45b.if_199(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_sprite_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_v45b.if_200(bytes_eq(cmd, {Con{{70 : U32}, Con{{65 : U32}, Con{{68 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v45b(+scene: DslScene, +cmd: List<&2, U32>, +line: List<&2, U32>, +p1: P.U64, +line_no: U32) -> U32:
  parse_line_v45b.if_199(bytes_eq(cmd, {Con{{83 : U32}, Con{{80 : U32}, Con{{82 : U32}, Con{{73 : U32}, Con{{84 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v4.if_209(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_audio_file_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_v45b(scene, cmd, line, p1, line_no)

def parse_line_v4.if_208(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_noise_leak_lut(scene, {2 : U32}, line, p1, line_no)
    case False{}:
      parse_line_v4.if_209(bytes_eq(cmd, {Con{{65 : U32}, Con{{85 : U32}, Con{{68 : U32}, Con{{73 : U32}, Con{{79 : U32}, Con{{95 : U32}, Con{{70 : U32}, Con{{73 : U32}, Con{{76 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v4.if_207(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_noise_leak_lut(scene, {1 : U32}, line, p1, line_no)
    case False{}:
      parse_line_v4.if_208(bytes_eq(cmd, {Con{{76 : U32}, Con{{85 : U32}, Con{{84 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v4.if_206(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_noise_leak_lut(scene, {0 : U32}, line, p1, line_no)
    case False{}:
      parse_line_v4.if_207(bytes_eq(cmd, {Con{{76 : U32}, Con{{69 : U32}, Con{{65 : U32}, Con{{75 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v4.if_205(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_mesh3d_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_v4.if_206(bytes_eq(cmd, {Con{{78 : U32}, Con{{79 : U32}, Con{{73 : U32}, Con{{83 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v4.if_204(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_video_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_v4.if_205(bytes_eq(cmd, {Con{{77 : U32}, Con{{69 : U32}, Con{{83 : U32}, Con{{72 : U32}, Con{{51 : U32}, Con{{68 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v4.if_203(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_img_mask_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_v4.if_204(bytes_eq(cmd, {Con{{86 : U32}, Con{{73 : U32}, Con{{68 : U32}, Con{{69 : U32}, Con{{79 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v4.if_202(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_img_text(scene, DslKind.VText{}, line, p1, line_no)
    case False{}:
      parse_line_v4.if_203(bytes_eq(cmd, {Con{{73 : U32}, Con{{77 : U32}, Con{{71 : U32}, Con{{95 : U32}, Con{{77 : U32}, Con{{65 : U32}, Con{{83 : U32}, Con{{75 : U32}, {Nil{} : List<&2, U32>}}}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_v4(+scene: DslScene, +cmd: List<&2, U32>, +line: List<&2, U32>, +p1: P.U64, +line_no: U32) -> U32:
  parse_line_v4.if_202(bytes_eq(cmd, {Con{{86 : U32}, Con{{84 : U32}, Con{{69 : U32}, Con{{88 : U32}, Con{{84 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_c.if_213(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_audio_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_v4(scene, cmd, line, p1, line_no)

def parse_line_geom_c.if_212(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_caption_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_geom_c.if_213(bytes_eq(cmd, {Con{{65 : U32}, Con{{85 : U32}, Con{{68 : U32}, Con{{73 : U32}, Con{{79 : U32}, {Nil{} : List<&2, U32>}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_c.if_211(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_img_text(scene, DslKind.Text{}, line, p1, line_no)
    case False{}:
      parse_line_geom_c.if_212(bytes_eq(cmd, {Con{{67 : U32}, Con{{65 : U32}, Con{{80 : U32}, Con{{84 : U32}, Con{{73 : U32}, Con{{79 : U32}, Con{{78 : U32}, {Nil{} : List<&2, U32>}}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_c.if_210(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_img_text(scene, DslKind.Img{}, line, p1, line_no)
    case False{}:
      parse_line_geom_c.if_211(bytes_eq(cmd, {Con{{84 : U32}, Con{{69 : U32}, Con{{88 : U32}, Con{{84 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_c(+scene: DslScene, +cmd: List<&2, U32>, +line: List<&2, U32>, +p1: P.U64, +line_no: U32) -> U32:
  parse_line_geom_c.if_210(bytes_eq(cmd, {Con{{73 : U32}, Con{{77 : U32}, Con{{71 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_b.if_219(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_bar_blur(scene, {False{} : Bool}, line, p1, line_no)
    case False{}:
      parse_line_geom_c(scene, cmd, line, p1, line_no)

def parse_line_geom_b.if_218(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_bar_blur(scene, {True{} : Bool}, line, p1, line_no)
    case False{}:
      parse_line_geom_b.if_219(bytes_eq(cmd, {Con{{66 : U32}, Con{{76 : U32}, Con{{85 : U32}, Con{{82 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_b.if_217(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_star_ring(scene, {False{} : Bool}, line, p1, line_no)
    case False{}:
      parse_line_geom_b.if_218(bytes_eq(cmd, {Con{{66 : U32}, Con{{65 : U32}, Con{{82 : U32}, {Nil{} : List<&2, U32>}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_b.if_216(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_star_ring(scene, {True{} : Bool}, line, p1, line_no)
    case False{}:
      parse_line_geom_b.if_217(bytes_eq(cmd, {Con{{82 : U32}, Con{{73 : U32}, Con{{78 : U32}, Con{{71 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_b.if_215(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_circle_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_geom_b.if_216(bytes_eq(cmd, {Con{{83 : U32}, Con{{84 : U32}, Con{{65 : U32}, Con{{82 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_b.if_214(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_rect_cmd(scene, line, p1, line_no)
    case False{}:
      parse_line_geom_b.if_215(bytes_eq(cmd, {Con{{67 : U32}, Con{{73 : U32}, Con{{82 : U32}, Con{{67 : U32}, Con{{76 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_geom_b(+scene: DslScene, +cmd: List<&2, U32>, +line: List<&2, U32>, +p1: P.U64, +line_no: U32) -> U32:
  parse_line_geom_b.if_214(bytes_eq(cmd, {Con{{82 : U32}, Con{{69 : U32}, Con{{67 : U32}, Con{{84 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_core.if_224(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_bg_glow(scene, {False{} : Bool}, line, p1, line_no)
    case False{}:
      parse_line_geom_b(scene, cmd, line, p1, line_no)

def parse_line_core.if_223(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32, +cmd: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      parse_bg_glow(scene, {True{} : Bool}, line, p1, line_no)
    case False{}:
      parse_line_core.if_224(bytes_eq(cmd, {Con{{71 : U32}, Con{{76 : U32}, Con{{79 : U32}, Con{{87 : U32}, {Nil{} : List<&2, U32>}}}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_core.if_222(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +cmd: List<&2, U32>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_config_cmd(scene, line, p1)
    case False{}:
      parse_line_core.if_223(bytes_eq(cmd, {Con{{66 : U32}, Con{{71 : U32}, {Nil{} : List<&2, U32>}}} : List<&2, U32>}), scene, line, p1, line_no, cmd)

def parse_line_core.if_221(cond: Bool, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +cmd: List<&2, U32>, +line_no: U32) -> U32:
  match cond:
    case True{}:
      parse_render_cmd(scene, line, p1)
    case False{}:
      parse_line_core.if_222(bytes_eq(cmd, {Con{{67 : U32}, Con{{79 : U32}, Con{{78 : U32}, Con{{70 : U32}, Con{{73 : U32}, Con{{71 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), scene, line, p1, cmd, line_no)

def parse_line_core.if_220(cond: Bool, +cmd: List<&2, U32>, +scene: DslScene, +line: List<&2, U32>, +p1: P.U64, +line_no: U32) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      parse_line_core.if_221(bytes_eq(cmd, {Con{{82 : U32}, Con{{69 : U32}, Con{{78 : U32}, Con{{68 : U32}, Con{{69 : U32}, Con{{82 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), scene, line, p1, cmd, line_no)

def parse_line_core(+scene: DslScene, +cmd: List<&2, U32>, +line: List<&2, U32>, +p1: P.U64, +line_no: U32) -> U32:
  parse_line_core.if_220(bytes_eq(cmd, {Con{{82 : U32}, Con{{83 : U32}, Con{{67 : U32}, Con{{69 : U32}, Con{{78 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}), cmd, scene, line, p1, line_no)

def parse_line.if_228(cond: Bool, +scene: DslScene, +line_no: U32, +p1: P.U64, +ec: U32) -> Unit:
  match cond:
    case True{}:
      push_issue(scene, line_no, P.U64.to_u32(P.U64.add(p1, {P.U64{0, 1} : P.U64})), ec)
    case False{}:
      Unit{}

def parse_line.if_227(cond: Bool, +line: List<&2, U32>, +w0: P.U64, +wl: P.U64, +scene: DslScene, +p1: P.U64, +line_no: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +cmd = subslice(line, w0, wl)
      +ec = parse_line_core(scene, cmd, line, p1, line_no)
      parse_line.if_228(U32.is_ne(ec, {0 : U32}), scene, line_no, p1, ec)

def parse_line.unpack_226(tup: P.Tup3<P.U64, P.U64, P.U64>, +line: List<&2, U32>, +scene: DslScene, +line_no: U32) -> Unit:
  match tup:
    case P.Tup3{+w0, +wl, +p1}:
      parse_line.if_227(P.U64.is_eq(wl, {P.U64{0, 0} : P.U64}), line, w0, wl, scene, p1, line_no)

def parse_line.if_225(cond: Bool, +line: List<&2, U32>, +scene: DslScene, +line_no: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      parse_line.unpack_226(next_word(line, {P.U64{0, 0} : P.U64}), line, scene, line_no)

def parse_line(+scene: DslScene, +line: List<&2, U32>, +line_no: U32) -> Unit:
  +p0 = skip_hspace(line, {P.U64{0, 0} : P.U64})
  parse_line.if_225((P.U64.is_ge(p0, P.U64.from_u32(P.List.len_u32(U32, line))) || U32.is_eq(P.List.get_u32(line, P.U64.to_u32(p0)), {35 : U32})), line, scene, line_no)

def alloc_slice.if_229(cond: Bool, +p: U32, +cap: P.U64) -> Maybe<&2, List<&2, U32>>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, List<&2, U32>>}
    case False{}:
      {Some{C_stage0_std_arena.view_mut(p, cap)} : Maybe<&2, List<&2, U32>>}

def alloc_slice(+arena: C_stage0_std_arena.PageArena, +cap: P.U64) -> Maybe<&2, List<&2, U32>>:
  +p = C_stage0_std_arena.PageArena.alloc_typed(arena, cap)
  alloc_slice.if_229({False{} : Bool}, p, cap)

def build_scene_skeleton.if_230(cond: Bool, +p_layers: U32, +line_cap: P.U64, +p_captions: U32, +p_audio: U32, +p_audio_files: U32, +p_issues: U32, +pool: C_stage0_std_arena.AllocBuf, +max_pixels: P.U64) -> Maybe<&2, DslScene>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, DslScene>}
    case False{}:
      +layers = C_stage0_std_arena.view_mut(p_layers, line_cap)
      +captions = C_stage0_std_arena.view_mut(p_captions, line_cap)
      +audio = C_stage0_std_arena.view_mut(p_audio, line_cap)
      +audio_files = C_stage0_std_arena.view_mut(p_audio_files, line_cap)
      +issues = C_stage0_std_arena.view_mut(p_issues, line_cap)
      {Some{{DslScene{DslOutputMode.Ppm{}, {False{} : Bool}, {0 : U32}, {120 : U32}, {640 : U32}, {360 : U32}, {30 : U32}, {120 : U32}, {False{} : Bool}, {0 : U32}, {0 : U32}, {124 : U32}, {100 : U32}, {Nil{} : List<&2, DslLayer>}, {P.U64{0, 0} : P.U64}, {Nil{} : List<&2, DslCaption>}, {P.U64{0, 0} : P.U64}, {Nil{} : List<&2, C_remotion_render_audio.AudioClip>}, {P.U64{0, 0} : P.U64}, {Nil{} : List<&2, DslAudioFile>}, {P.U64{0, 0} : P.U64}, pool, {P.U64{0, 0} : P.U64}, {Nil{} : List<&2, DslIssue>}, {P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}, max_pixels} : DslScene}} : Maybe<&2, DslScene>}

def build_scene_skeleton(+arena: C_stage0_std_arena.PageArena, +line_cap: P.U64, +pool_bytes: P.U64, +max_pixels: P.U64) -> Maybe<&2, DslScene>:
  +p_layers = C_stage0_std_arena.PageArena.alloc_typed(arena, line_cap)
  +p_captions = C_stage0_std_arena.PageArena.alloc_typed(arena, line_cap)
  +p_audio = C_stage0_std_arena.PageArena.alloc_typed(arena, line_cap)
  +p_audio_files = C_stage0_std_arena.PageArena.alloc_typed(arena, line_cap)
  +p_issues = C_stage0_std_arena.PageArena.alloc_typed(arena, line_cap)
  +pool = C_stage0_std_arena.PageArena.alloc_bytes(arena, pool_bytes)
  build_scene_skeleton.if_230(((((({False{} : Bool} || {False{} : Bool}) || {False{} : Bool}) || {False{} : Bool}) || {False{} : Bool}) || P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(pool), {P.U64{0, 0} : P.U64})), p_layers, line_cap, p_captions, p_audio, p_audio_files, p_issues, pool, max_pixels)

def parse_dsl.if_231(cond: Bool, +max_pixels: P.U64) -> P.U64:
  match cond:
    case True{}:
      MAX_PIXEL_CAP_CEILING()
    case False{}:
      max_pixels

def parse_dsl.while_exit_234(+pos: P.U64, +input: List<&2, U32>, +scene: DslScene, +line_no: U32) -> Maybe<&2, DslScene>:
  {Some{scene} : Maybe<&2, DslScene>}

def parse_dsl.if_237(cond: Bool, +end: P.U64, +input: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      P.U64.add(end, {P.U64{0, 1} : P.U64})
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, input))

@unsafe def parse_dsl.while_exit_236(+end: P.U64, +input: List<&2, U32>, +scene: DslScene, +pos: P.U64, +line_no: U32, +_fuel_233: Nat) -> Maybe<&2, DslScene>:
  _ = parse_line(scene, subslice(input, pos, P.U64.sub(end, pos)), line_no)
  +pos = parse_dsl.if_237(P.U64.is_lt(end, P.U64.from_u32(P.List.len_u32(U32, input))), end, input)
  +line_no = (line_no + {1 : U32} : U32)
  parse_dsl.while_233(_fuel_233, P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))), pos, input, scene, line_no)

def parse_dsl.while_235(_fuel_235: Nat, _cond: Bool, +end: P.U64, +input: List<&2, U32>, +scene: DslScene, +pos: P.U64, +line_no: U32, +_fuel_233: Nat) -> Maybe<&2, DslScene>:
  match _fuel_235 _cond:
    case 0n _:
      parse_dsl.while_exit_236(end, input, scene, pos, line_no, _fuel_233)
    case 1n+_ False{}:
      parse_dsl.while_exit_236(end, input, scene, pos, line_no, _fuel_233)
    case 1n+_fuel_235 True{}:
      +end = P.U64.add(end, {P.U64{0, 1} : P.U64})
      parse_dsl.while_235(_fuel_235, (P.U64.is_lt(end, P.U64.from_u32(P.List.len_u32(U32, input))) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(end)), {10 : U32})), end, input, scene, pos, line_no, _fuel_233)

@unsafe def parse_dsl.while_233(_fuel_233: Nat, _cond: Bool, +pos: P.U64, +input: List<&2, U32>, +scene: DslScene, +line_no: U32) -> Maybe<&2, DslScene>:
  match _fuel_233 _cond:
    case 0n _:
      parse_dsl.while_exit_234(pos, input, scene, line_no)
    case 1n+_ False{}:
      parse_dsl.while_exit_234(pos, input, scene, line_no)
    case 1n+_fuel_233 True{}:
      +end = pos
      parse_dsl.while_235(U32.to_nat(65536), (P.U64.is_lt(end, P.U64.from_u32(P.List.len_u32(U32, input))) && U32.is_ne(P.List.get_u32(input, P.U64.to_u32(end)), {10 : U32})), end, input, scene, pos, line_no, _fuel_233)

def parse_dsl.match_232(+scrut: Maybe<&2, DslScene>, +input: List<&2, U32>) -> Maybe<&2, DslScene>:
  match scrut:
    case Some{+s}:
      +scene = s
      +pos = {P.U64{0, 0} : P.U64}
      +line_no = {1 : U32}
      parse_dsl.while_233(U32.to_nat(65536), P.U64.is_lt(pos, P.U64.from_u32(P.List.len_u32(U32, input))), pos, input, scene, line_no)
    case None{}:
      {None{} : Maybe<&2, DslScene>}

def parse_dsl(+input: List<&2, U32>, +arena: C_stage0_std_arena.PageArena, +max_pixels: P.U64) -> Maybe<&2, DslScene>:
  +line_cap = P.U64.add(count_newlines(input), {P.U64{0, 16} : P.U64})
  +eff_max = parse_dsl.if_231(P.U64.is_gt(max_pixels, MAX_PIXEL_CAP_CEILING()), max_pixels)
  parse_dsl.match_232(build_scene_skeleton(arena, line_cap, P.U64.add(P.U64.from_u32(P.List.len_u32(U32, input)), {P.U64{0, 16} : P.U64}), eff_max), input)

def eval_ease_q16.if_239(cond: Bool, +dur: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u32((dur - {1 : U32} : U32))
    case False{}:
      {P.I64{0, 1} : P.I64}

def eval_ease_q16.if_242(cond: Bool) -> C_remotion_animate_easing.Easing:
  match cond:
    case True{}:
      C_remotion_animate_easing.Easing.Smoothstep{}
    case False{}:
      C_remotion_animate_easing.Easing.Linear{}

def eval_ease_q16.if_241(cond: Bool, +ease_id: U32) -> C_remotion_animate_easing.Easing:
  match cond:
    case True{}:
      C_remotion_animate_easing.Easing.CubicInOut{}
    case False{}:
      eval_ease_q16.if_242(U32.is_eq(ease_id, {4 : U32}))

def eval_ease_q16.if_240(cond: Bool, +ease_id: U32) -> C_remotion_animate_easing.Easing:
  match cond:
    case True{}:
      C_remotion_animate_easing.Easing.QuadOut{}
    case False{}:
      eval_ease_q16.if_241(U32.is_eq(ease_id, {2 : U32}), ease_id)

def eval_ease_q16.if_238(cond: Bool, +local: U32, +fps: U32, +dur: U32, +ease_id: U32) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_spring.spring(local, fps, C_remotion_animate_spring.SpringConfig.snappy())
    case False{}:
      +span = eval_ease_q16.if_239(U32.is_gt(dur, {1 : U32}), dur)
      +raw = C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(local), {P.I64{0, 0} : P.I64}, span, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +kind = eval_ease_q16.if_240(U32.is_eq(ease_id, {1 : U32}), ease_id)
      C_remotion_animate_easing.ease(kind, raw)

def eval_ease_q16(+local: U32, +dur: U32, +fps: U32, +ease_id: U32) -> P.I64:
  eval_ease_q16.if_238(U32.is_eq(ease_id, {3 : U32}), local, fps, dur, ease_id)

def lerp_i32_q16(+a: P.I32, +b: P.I32, +t_q16: P.I64) -> P.I32:
  P.I32.add(a, P.I64.to_i32(P.I64.div(P.I64.mul(P.I64.sub(P.I64.from_i32(b), P.I64.from_i32(a)), t_q16), C_remotion_animate_fixed.SCALE())))

def mask_from_i32.if_244(cond: Bool, +m: P.I32) -> C_remotion_media_video.MaskShape:
  match cond:
    case True{}:
      {C_remotion_media_video.MaskShape.RoundedRect{m} : C_remotion_media_video.MaskShape}
    case False{}:
      C_remotion_media_video.MaskShape.None{}

def mask_from_i32.if_243(cond: Bool, +m: P.I32) -> C_remotion_media_video.MaskShape:
  match cond:
    case True{}:
      C_remotion_media_video.MaskShape.Circle{}
    case False{}:
      mask_from_i32.if_244(P.I32.is_gt(m, P.I32.from_u32(1)), m)

def mask_from_i32(+m: P.I32) -> C_remotion_media_video.MaskShape:
  mask_from_i32.if_243(P.I32.is_eq(m, P.I32.from_u32(1)), m)

def mesh_kind_from_u8.if_248(cond: Bool) -> C_remotion_3d_meshes.MeshKind:
  match cond:
    case True{}:
      C_remotion_3d_meshes.MeshKind.GridFloor{}
    case False{}:
      C_remotion_3d_meshes.MeshKind.Cube{}

def mesh_kind_from_u8.if_247(cond: Bool, +id: U32) -> C_remotion_3d_meshes.MeshKind:
  match cond:
    case True{}:
      C_remotion_3d_meshes.MeshKind.Diamond{}
    case False{}:
      mesh_kind_from_u8.if_248(U32.is_eq(id, {4 : U32}))

def mesh_kind_from_u8.if_246(cond: Bool, +id: U32) -> C_remotion_3d_meshes.MeshKind:
  match cond:
    case True{}:
      C_remotion_3d_meshes.MeshKind.Pyramid{}
    case False{}:
      mesh_kind_from_u8.if_247(U32.is_eq(id, {3 : U32}), id)

def mesh_kind_from_u8.if_245(cond: Bool, +id: U32) -> C_remotion_3d_meshes.MeshKind:
  match cond:
    case True{}:
      C_remotion_3d_meshes.MeshKind.Octahedron{}
    case False{}:
      mesh_kind_from_u8.if_246(U32.is_eq(id, {2 : U32}), id)

def mesh_kind_from_u8(+id: U32) -> C_remotion_3d_meshes.MeshKind:
  mesh_kind_from_u8.if_245(U32.is_eq(id, {1 : U32}), id)

def lut_preset_from_u8.if_253(cond: Bool) -> C_remotion_fx_luts.LutPreset:
  match cond:
    case True{}:
      C_remotion_fx_luts.LutPreset.NoirMono{}
    case False{}:
      C_remotion_fx_luts.LutPreset.None{}

def lut_preset_from_u8.if_252(cond: Bool, +id: U32) -> C_remotion_fx_luts.LutPreset:
  match cond:
    case True{}:
      C_remotion_fx_luts.LutPreset.WarmFilm{}
    case False{}:
      lut_preset_from_u8.if_253(U32.is_eq(id, {5 : U32}))

def lut_preset_from_u8.if_251(cond: Bool, +id: U32) -> C_remotion_fx_luts.LutPreset:
  match cond:
    case True{}:
      C_remotion_fx_luts.LutPreset.CyberNeon{}
    case False{}:
      lut_preset_from_u8.if_252(U32.is_eq(id, {4 : U32}), id)

def lut_preset_from_u8.if_250(cond: Bool, +id: U32) -> C_remotion_fx_luts.LutPreset:
  match cond:
    case True{}:
      C_remotion_fx_luts.LutPreset.LinearDark{}
    case False{}:
      lut_preset_from_u8.if_251(U32.is_eq(id, {3 : U32}), id)

def lut_preset_from_u8.if_249(cond: Bool, +id: U32) -> C_remotion_fx_luts.LutPreset:
  match cond:
    case True{}:
      C_remotion_fx_luts.LutPreset.CinematicTealOrange{}
    case False{}:
      lut_preset_from_u8.if_250(U32.is_eq(id, {2 : U32}), id)

def lut_preset_from_u8(+id: U32) -> C_remotion_fx_luts.LutPreset:
  lut_preset_from_u8.if_249(U32.is_eq(id, {1 : U32}), id)

def blend_mode_from_u8.if_257(cond: Bool) -> C_remotion_render_color.BlendMode:
  match cond:
    case True{}:
      C_remotion_render_color.BlendMode.Overlay{}
    case False{}:
      C_remotion_render_color.BlendMode.Normal{}

def blend_mode_from_u8.if_256(cond: Bool, +id: U32) -> C_remotion_render_color.BlendMode:
  match cond:
    case True{}:
      C_remotion_render_color.BlendMode.Add{}
    case False{}:
      blend_mode_from_u8.if_257(U32.is_eq(id, {4 : U32}))

def blend_mode_from_u8.if_255(cond: Bool, +id: U32) -> C_remotion_render_color.BlendMode:
  match cond:
    case True{}:
      C_remotion_render_color.BlendMode.Screen{}
    case False{}:
      blend_mode_from_u8.if_256(U32.is_eq(id, {3 : U32}), id)

def blend_mode_from_u8.if_254(cond: Bool, +id: U32) -> C_remotion_render_color.BlendMode:
  match cond:
    case True{}:
      C_remotion_render_color.BlendMode.Multiply{}
    case False{}:
      blend_mode_from_u8.if_255(U32.is_eq(id, {2 : U32}), id)

def blend_mode_from_u8(+id: U32) -> C_remotion_render_color.BlendMode:
  blend_mode_from_u8.if_254(U32.is_eq(id, {1 : U32}), id)

def ensure_buf_cap.if_260(cond: Bool, +needed: P.U64) -> P.U64:
  match cond:
    case True{}:
      needed
    case False{}:
      P.U64.mul(needed, {P.U64{0, 2} : P.U64})

def ensure_buf_cap.if_259(cond: Bool, +cur: C_stage0_std_arena.AllocBuf, +needed: P.U64, +arena: C_stage0_std_arena.PageArena) -> C_stage0_std_arena.AllocBuf:
  match cond:
    case True{}:
      cur
    case False{}:
      +cap = ensure_buf_cap.if_260(P.U64.is_gt(needed, {P.U64{2, 0} : P.U64}), needed)
      C_stage0_std_arena.PageArena.alloc_bytes(arena, cap)

def ensure_buf_cap.if_258(cond: Bool, +cur: C_stage0_std_arena.AllocBuf, +needed: P.U64, +arena: C_stage0_std_arena.PageArena) -> C_stage0_std_arena.AllocBuf:
  match cond:
    case True{}:
      cur
    case False{}:
      ensure_buf_cap.if_259((P.U64.is_ne(C_stage0_std_arena.AllocBuf.get_ptr_addr(cur), {P.U64{0, 0} : P.U64}) && P.U64.is_ge(C_stage0_std_arena.AllocBuf.get_len(cur), needed)), cur, needed, arena)

def ensure_buf_cap(+cur: C_stage0_std_arena.AllocBuf, +needed: P.U64, +arena: C_stage0_std_arena.PageArena) -> C_stage0_std_arena.AllocBuf:
  ensure_buf_cap.if_258(P.U64.is_eq(needed, {P.U64{0, 0} : P.U64}), cur, needed, arena)

def raw_bytes.if_261(cond: Bool, +slot: FileCacheSlot, +all: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      FileCacheSlot.get_raw_len(slot)
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, all))

def raw_bytes(+slot: FileCacheSlot) -> List<&2, U32>:
  +all = C_stage0_std_arena.byte_view(FileCacheSlot.get_raw(slot))
  +n = raw_bytes.if_261(P.U64.is_le(FileCacheSlot.get_raw_len(slot), P.U64.from_u32(P.List.len_u32(U32, all))), slot, all)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, all, P.U64.to_u32(n)))

def rgba_bytes.if_262(cond: Bool, +slot: FileCacheSlot, +all: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      FileCacheSlot.get_rgba_len(slot)
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, all))

def rgba_bytes(+slot: FileCacheSlot) -> List<&2, U32>:
  +all = C_stage0_std_arena.byte_view(FileCacheSlot.get_rgba(slot))
  +n = rgba_bytes.if_262(P.U64.is_le(FileCacheSlot.get_rgba_len(slot), P.U64.from_u32(P.List.len_u32(U32, all))), slot, all)
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, all, P.U64.to_u32(n)))

def load_path_slot.match_267(+scrut: Result<&2, &2, C_stage0_std_io.Errno, P.U64>, +slot: FileCacheSlot) -> Bool:
  match scrut:
    case Done{+n}:
      +got = n
      FileCacheSlot.get_ok(slot)
    case Fail{_}:
      {False{} : Bool}

def load_path_slot.if_266(cond: Bool, +rawb: C_stage0_std_arena.AllocBuf, +need: P.U64, +root_fd: U32, +path: List<&2, U32>, +slot: FileCacheSlot) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +full = C_stage0_std_arena.byte_slice(rawb)
      +dst = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, full, P.U64.to_u32(need)))
      load_path_slot.match_267(C_stage0_std_fs.read_asset_into(root_fd, path, dst), slot)

def load_path_slot.if_265(cond: Bool, +sz: P.U64, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena, +root_fd: U32, +path: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +need = sz
      +rawb = ensure_buf_cap(FileCacheSlot.get_raw(slot), need, arena)
      load_path_slot.if_266((P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(rawb), {P.U64{0, 0} : P.U64}) || P.U64.is_lt(C_stage0_std_arena.AllocBuf.get_len(rawb), need)), rawb, need, root_fd, path, slot)

def load_path_slot.match_264(+scrut: Result<&2, &2, C_stage0_std_io.Errno, P.U64>, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena, +root_fd: U32, +path: List<&2, U32>) -> Bool:
  match scrut:
    case Done{+v}:
      +sz = v
      load_path_slot.if_265((P.U64.is_eq(sz, {P.U64{0, 0} : P.U64}) || P.U64.is_gt(sz, {P.U64{2, 0} : P.U64})), sz, slot, arena, root_fd, path)
    case Fail{_}:
      {False{} : Bool}

def load_path_slot.if_263(cond: Bool, +slot: FileCacheSlot, +key_off: U32, +key_len: U32, +tag: U32, +root_fd: U32, +path: List<&2, U32>, +arena: C_stage0_std_arena.PageArena) -> Bool:
  match cond:
    case True{}:
      FileCacheSlot.get_ok(slot)
    case False{}:
      load_path_slot.match_264(C_stage0_std_fs.asset_file_size(root_fd, path), slot, arena, root_fd, path)

def load_path_slot(+path: List<&2, U32>, +key_off: U32, +key_len: U32, +tag: U32, +root_fd: U32, +arena: C_stage0_std_arena.PageArena, +slot: FileCacheSlot) -> Bool:
  load_path_slot.if_263((((FileCacheSlot.get_loaded(slot) && U32.is_eq(FileCacheSlot.get_key_off(slot), key_off)) && U32.is_eq(FileCacheSlot.get_key_len(slot), key_len)) && U32.is_eq(FileCacheSlot.get_tag(slot), tag)), slot, key_off, key_len, tag, root_fd, path, arena)

def is_qoi_bytes(+data: List<&2, U32>) -> Bool:
  ((((P.U64.is_ge(P.U64.from_u32(P.List.len_u32(U32, data)), {P.U64{0, 4} : P.U64}) && U32.is_eq(P.List.get_u32(data, {0 : U32}), {113 : U32})) && U32.is_eq(P.List.get_u32(data, {1 : U32}), {111 : U32})) && U32.is_eq(P.List.get_u32(data, {2 : U32}), {105 : U32})) && U32.is_eq(P.List.get_u32(data, {3 : U32}), {102 : U32}))

def ensure_qoi_rgba.match_275(+scrut: Maybe<&2, C_remotion_media_qoi.QoiHeader>, +slot: FileCacheSlot, +hdr: C_remotion_media_qoi.QoiHeader, +need: P.U64) -> Bool:
  match scrut:
    case Some{_}:
      {True{} : Bool}
    case None{}:
      {False{} : Bool}

def ensure_qoi_rgba.if_274(cond: Bool, +rb: C_stage0_std_arena.AllocBuf, +need: P.U64, +data: List<&2, U32>, +slot: FileCacheSlot, +hdr: C_remotion_media_qoi.QoiHeader) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out_full = C_stage0_std_arena.byte_slice(rb)
      +out = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, out_full, P.U64.to_u32(need)))
      ensure_qoi_rgba.match_275(C_remotion_media_qoi.decode_qoi_rgba(data, out), slot, hdr, need)

def ensure_qoi_rgba.if_273(cond: Bool, +need64: P.U64, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena, +data: List<&2, U32>, +hdr: C_remotion_media_qoi.QoiHeader) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +need = need64
      +rb = ensure_buf_cap(FileCacheSlot.get_rgba(slot), need, arena)
      ensure_qoi_rgba.if_274((P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(rb), {P.U64{0, 0} : P.U64}) || P.U64.is_lt(C_stage0_std_arena.AllocBuf.get_len(rb), need)), rb, need, data, slot, hdr)

def ensure_qoi_rgba.if_272(cond: Bool, +hdr: C_remotion_media_qoi.QoiHeader, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena, +data: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +need64 = P.U64.mul(P.U64.mul(P.U64.from_u32(C_remotion_media_qoi.QoiHeader.get_width(hdr)), P.U64.from_u32(C_remotion_media_qoi.QoiHeader.get_height(hdr))), {P.U64{0, 4} : P.U64})
      ensure_qoi_rgba.if_273(P.U64.is_gt(need64, {P.U64{2, 0} : P.U64}), need64, slot, arena, data, hdr)

def ensure_qoi_rgba.match_271(+scrut: Maybe<&2, C_remotion_media_qoi.QoiHeader>, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena, +data: List<&2, U32>) -> Bool:
  match scrut:
    case Some{+h}:
      +hdr = h
      ensure_qoi_rgba.if_272((U32.is_eq(C_remotion_media_qoi.QoiHeader.get_width(hdr), {0 : U32}) || U32.is_eq(C_remotion_media_qoi.QoiHeader.get_height(hdr), {0 : U32})), hdr, slot, arena, data)
    case None{}:
      {False{} : Bool}

def ensure_qoi_rgba.if_270(cond: Bool, +data: List<&2, U32>, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      ensure_qoi_rgba.match_271(C_remotion_media_qoi.parse_qoi_header(data), slot, arena, data)

def ensure_qoi_rgba.if_269(cond: Bool, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +data = raw_bytes(slot)
      ensure_qoi_rgba.if_270(Bool.not(is_qoi_bytes(data)), data, slot, arena)

def ensure_qoi_rgba.if_268(cond: Bool, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      ensure_qoi_rgba.if_269(Bool.not(FileCacheSlot.get_ok(slot)), slot, arena)

def ensure_qoi_rgba(+slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena) -> Bool:
  ensure_qoi_rgba.if_268(FileCacheSlot.get_qoi_ready(slot), slot, arena)

def draw_auto_img_masked.if_277(cond: Bool, +slot: FileCacheSlot, +canvas: C_remotion_render_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +alpha: U32, +mask: C_remotion_media_video.MaskShape) -> Unit:
  match cond:
    case True{}:
      +rs = rgba_bytes(slot)
      +_ = C_remotion_media_video.draw_rgba_masked_scaled(canvas, rs, FileCacheSlot.get_qoi_w(slot), FileCacheSlot.get_qoi_h(slot), x, y, w, h, alpha, mask, C_remotion_render_color.BlendMode.Normal{})
      Unit{}
    case False{}:
      Unit{}

def draw_auto_img_masked.match_280(+scrut: C_remotion_media_video.MaskShape, +canvas: C_remotion_render_canvas.Canvas, +data: List<&2, U32>, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +alpha: U32, +mask: C_remotion_media_video.MaskShape) -> Unit:
  match scrut:
    case C_remotion_media_video.MaskShape.None{}:
      +_ = C_remotion_media_video.draw_ppm_bilinear(canvas, data, x, y, w, h, alpha, C_remotion_render_color.BlendMode.Normal{})
      Unit{}
    case _:
      +_ = C_remotion_media_video.draw_ppm_masked_scaled(canvas, data, x, y, w, h, alpha, mask, C_remotion_render_color.BlendMode.Normal{})
      Unit{}

def draw_auto_img_masked.if_279(cond: Bool, +mask: C_remotion_media_video.MaskShape, +canvas: C_remotion_render_canvas.Canvas, +data: List<&2, U32>, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +alpha: U32) -> Unit:
  match cond:
    case True{}:
      draw_auto_img_masked.match_280(mask, canvas, data, x, y, w, h, alpha, mask)
    case False{}:
      Unit{}

def draw_auto_img_masked.if_278(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +data: List<&2, U32>, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +alpha: U32, +mask: C_remotion_media_video.MaskShape) -> Unit:
  match cond:
    case True{}:
      +_ = C_remotion_media_bmp.draw_bmp_masked_scaled(canvas, data, x, y, w, h, alpha, mask, C_remotion_render_color.BlendMode.Normal{})
      Unit{}
    case False{}:
      draw_auto_img_masked.if_279(((P.U64.is_ge(P.U64.from_u32(P.List.len_u32(U32, data)), {P.U64{0, 2} : P.U64}) && U32.is_eq(P.List.get_u32(data, {0 : U32}), {80 : U32})) && U32.is_eq(P.List.get_u32(data, {1 : U32}), {54 : U32})), mask, canvas, data, x, y, w, h, alpha)

def draw_auto_img_masked.if_276(cond: Bool, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena, +canvas: C_remotion_render_canvas.Canvas, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +alpha: U32, +mask: C_remotion_media_video.MaskShape, +data: List<&2, U32>) -> Unit:
  match cond:
    case True{}:
      draw_auto_img_masked.if_277(ensure_qoi_rgba(slot, arena), slot, canvas, x, y, w, h, alpha, mask)
    case False{}:
      draw_auto_img_masked.if_278(((P.U64.is_ge(P.U64.from_u32(P.List.len_u32(U32, data)), {P.U64{0, 2} : P.U64}) && U32.is_eq(P.List.get_u32(data, {0 : U32}), {66 : U32})) && U32.is_eq(P.List.get_u32(data, {1 : U32}), {77 : U32})), canvas, data, x, y, w, h, alpha, mask)

def draw_auto_img_masked(+canvas: C_remotion_render_canvas.Canvas, +data: List<&2, U32>, +x: P.I32, +y: P.I32, +w: P.I32, +h: P.I32, +alpha: U32, +mask: C_remotion_media_video.MaskShape, +slot: FileCacheSlot, +arena: C_stage0_std_arena.PageArena) -> Unit:
  draw_auto_img_masked.if_276(is_qoi_bytes(data), slot, arena, canvas, x, y, w, h, alpha, mask, data)

def render_img_layer.if_282(cond: Bool, +l: DslLayer) -> C_remotion_media_video.MaskShape:
  match cond:
    case True{}:
      mask_from_i32(P.List.get_i32(DslLayer.get_p(l), {6 : U32}))
    case False{}:
      C_remotion_media_video.MaskShape.None{}

def render_img_layer.if_281(cond: Bool, +l: DslLayer, +t_q16: P.I64, +env: RenderEnv, +slot_idx: P.U64, +masked: Bool, +canvas: C_remotion_render_canvas.Canvas) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +x = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), t_q16)
      +y = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), t_q16)
      +data = raw_bytes(P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}))
      +mask = render_img_layer.if_282(masked, l)
      _ = draw_auto_img_masked(canvas, data, x, y, P.List.get_i32(DslLayer.get_p(l), {4 : U32}), P.List.get_i32(DslLayer.get_p(l), {5 : U32}), P.List.get_u32(DslLayer.get_c(l), {3 : U32}), mask, P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}), RenderEnv.get_arena(env))
      {True{} : Bool}

def render_img_layer(+canvas: C_remotion_render_canvas.Canvas, +scene: DslScene, +l: DslLayer, +t_q16: P.I64, +masked: Bool, +env: RenderEnv, +slot_idx: P.U64) -> Bool:
  +path = pool_slice(scene, DslLayer.get_str_off(l), DslLayer.get_str_len(l))
  +ok = load_path_slot(path, DslLayer.get_str_off(l), DslLayer.get_str_len(l), {0 : U32}, RenderEnv.get_root_fd(env), RenderEnv.get_arena(env), P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}))
  render_img_layer.if_281(Bool.not(ok), l, t_q16, env, slot_idx, masked, canvas)

def render_sprite_layer.if_283(cond: Bool, +l: DslLayer, +t_q16: P.I64, +local: U32, +env: RenderEnv, +slot_idx: P.U64, +canvas: C_remotion_render_canvas.Canvas) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +cx = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), t_q16)
      +cy = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), t_q16)
      +s_pct = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {4 : U32}), P.List.get_i32(DslLayer.get_p(l), {5 : U32}), t_q16)
      +scale_q16 = P.I64.div(P.I64.mul(P.I64.from_i32(s_pct), C_remotion_animate_fixed.SCALE()), {P.I64{0, 100} : P.I64})
      +alpha = clamp_u8_i64(P.I64.from_i32(lerp_i32_q16(P.I32.from_u32(P.List.get_u32(DslLayer.get_c(l), {0 : U32})), P.I32.from_u32(P.List.get_u32(DslLayer.get_c(l), {1 : U32})), t_q16)))
      +ang_tenths = P.I64.add(P.I64.mul(P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {7 : U32})), {P.I64{0, 10} : P.I64}), P.I64.mul(P.I64.from_u32(local), P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {6 : U32}))))
      +angle_q16 = P.I64.div(P.I64.mul(ang_tenths, C_remotion_animate_trig.TURN_Q16()), {P.I64{0, 3600} : P.I64})
      +mode = blend_mode_from_u8(P.List.get_u32(DslLayer.get_c(l), {2 : U32}))
      +slot = P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot})
      +rs = rgba_bytes(slot)
      +_ = C_remotion_media_video.draw_rgba_transformed(canvas, rs, FileCacheSlot.get_qoi_w(slot), FileCacheSlot.get_qoi_h(slot), cx, cy, scale_q16, angle_q16, alpha, mode)
      {True{} : Bool}

def render_sprite_layer(+canvas: C_remotion_render_canvas.Canvas, +scene: DslScene, +l: DslLayer, +local: U32, +t_q16: P.I64, +env: RenderEnv, +slot_idx: P.U64) -> Bool:
  +path = pool_slice(scene, DslLayer.get_str_off(l), DslLayer.get_str_len(l))
  +ok = load_path_slot(path, DslLayer.get_str_off(l), DslLayer.get_str_len(l), {0 : U32}, RenderEnv.get_root_fd(env), RenderEnv.get_arena(env), P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}))
  render_sprite_layer.if_283((Bool.not(ok) || Bool.not(ensure_qoi_rgba(P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}), RenderEnv.get_arena(env)))), l, t_q16, local, env, slot_idx, canvas)

def render_fade_layer.while_exit_286(+i: P.U64, +total: P.U64, +idx: P.U64, +len: P.U64, +canvas: C_remotion_render_canvas.Canvas, +r: U32, +alpha: U32, +g: U32, +b: U32) -> Unit:
  Unit{}

def render_fade_layer.while_285(_fuel_285: Nat, _cond: Bool, +i: P.U64, +total: P.U64, +idx: P.U64, +len: P.U64, +canvas: C_remotion_render_canvas.Canvas, +r: U32, +alpha: U32, +g: U32, +b: U32) -> Unit:
  match _fuel_285 _cond:
    case 0n _:
      render_fade_layer.while_exit_286(i, total, idx, len, canvas, r, alpha, g, b)
    case 1n+_ False{}:
      render_fade_layer.while_exit_286(i, total, idx, len, canvas, r, alpha, g, b)
    case 1n+_fuel_285 True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      render_fade_layer.while_285(_fuel_285, (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, canvas, r, alpha, g, b)

def render_fade_layer.if_284(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +alpha: U32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +total = P.U64.mul(P.U64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas)), P.U64.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas)))
      +len = P.U64.from_u32(P.List.len_u32(U32, C_remotion_render_canvas.Canvas.get_pixels(canvas)))
      +r = P.List.get_u32(DslLayer.get_c(l), {0 : U32})
      +g = P.List.get_u32(DslLayer.get_c(l), {1 : U32})
      +b = P.List.get_u32(DslLayer.get_c(l), {2 : U32})
      +i = {P.U64{0, 0} : P.U64}
      +idx = {P.U64{0, 0} : P.U64}
      render_fade_layer.while_285(U32.to_nat(65536), (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, canvas, r, alpha, g, b)

def render_fade_layer(+canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +t_q16: P.I64) -> Unit:
  +alpha = clamp_u8_i64(P.I64.from_i32(lerp_i32_q16(P.I32.from_u32(P.List.get_u32(DslLayer.get_c(l), {3 : U32})), P.I32.from_u32(P.List.get_u32(DslLayer.get_c(l), {4 : U32})), t_q16)))
  render_fade_layer.if_284(U32.is_eq(alpha, {0 : U32}), canvas, l, alpha)

def render_grain_layer.if_287(cond: Bool, +l: DslLayer) -> P.I32:
  match cond:
    case True{}:
      P.I32.from_u32(32)
    case False{}:
      P.I32.from_u32(P.List.get_u32(DslLayer.get_c(l), {0 : U32}))

def render_grain_layer.while_exit_291(+i: P.U64, +total: P.U64, +idx: P.U64, +len: P.U64, +st: U32, +strength: P.I32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def render_grain_layer.if_292(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +d: P.I32, +i: P.U64, +total: P.U64, +len: P.U64, +_fuel_290: Nat, +st: U32, +strength: P.I32) -> Unit:
  match cond:
    case True{}:
      +r = P.I32.add(P.I32.from_u32(P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(idx))), d)
      +g = P.I32.add(P.I32.from_u32(P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64})))), d)
      +b = P.I32.add(P.I32.from_u32(P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64})))), d)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      render_grain_layer.while_290(_fuel_290, (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, st, strength, canvas)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      render_grain_layer.while_290(_fuel_290, (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, st, strength, canvas)

@unsafe def render_grain_layer.while_290(_fuel_290: Nat, _cond: Bool, +i: P.U64, +total: P.U64, +idx: P.U64, +len: P.U64, +st: U32, +strength: P.I32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_290 _cond:
    case 0n _:
      render_grain_layer.while_exit_291(i, total, idx, len, st, strength, canvas)
    case 1n+_ False{}:
      render_grain_layer.while_exit_291(i, total, idx, len, st, strength, canvas)
    case 1n+_fuel_290 True{}:
      +st = U32.xor(st, U32.shln(st, U32.to_nat({13 : U32})))
      +st = U32.xor(st, U32.shrn(st, U32.to_nat({17 : U32})))
      +st = U32.xor(st, U32.shln(st, U32.to_nat({5 : U32})))
      +d = P.I32.sub(P.I32.sar(P.I32.mul(P.I32.from_u32(U32.and(st, {255 : U32})), P.I32.add(P.I32.mul(strength, P.I32.from_u32(2)), P.I32.from_u32(1))), {8 : U32}), strength)
      render_grain_layer.if_292(P.I32.is_ne(d, P.I32.from_u32(0)), canvas, idx, d, i, total, len, _fuel_290, st, strength)

def render_grain_layer.while_exit_294(+i: P.U64, +total: P.U64, +idx: P.U64, +len: P.U64, +st: U32, +strength: P.I32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

@unsafe def render_grain_layer.if_295(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +idx: P.U64, +d: P.I32, +i: P.U64, +total: P.U64, +len: P.U64, +_fuel_293: Nat, +st: U32, +strength: P.I32) -> Unit:
  match cond:
    case True{}:
      +r = P.I32.add(P.I32.from_u32(P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(idx))), d)
      +g = P.I32.add(P.I32.from_u32(P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64})))), d)
      +b = P.I32.add(P.I32.from_u32(P.List.get_u32(C_remotion_render_canvas.Canvas.get_pixels(canvas), P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64})))), d)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      render_grain_layer.while_293(_fuel_293, (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, st, strength, canvas)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      +idx = P.U64.add(idx, {P.U64{0, 3} : P.U64})
      render_grain_layer.while_293(_fuel_293, (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, st, strength, canvas)

@unsafe def render_grain_layer.while_293(_fuel_293: Nat, _cond: Bool, +i: P.U64, +total: P.U64, +idx: P.U64, +len: P.U64, +st: U32, +strength: P.I32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_293 _cond:
    case 0n _:
      render_grain_layer.while_exit_294(i, total, idx, len, st, strength, canvas)
    case 1n+_ False{}:
      render_grain_layer.while_exit_294(i, total, idx, len, st, strength, canvas)
    case 1n+_fuel_293 True{}:
      +st = U32.xor(st, U32.shln(st, U32.to_nat({13 : U32})))
      +st = U32.xor(st, U32.shrn(st, U32.to_nat({17 : U32})))
      +st = U32.xor(st, U32.shln(st, U32.to_nat({5 : U32})))
      +d = P.I32.sub(P.I32.sar(P.I32.mul(P.I32.from_u32(U32.and(st, {255 : U32})), P.I32.add(P.I32.mul(strength, P.I32.from_u32(2)), P.I32.from_u32(1))), {8 : U32}), strength)
      render_grain_layer.if_295(P.I32.is_ne(d, P.I32.from_u32(0)), canvas, idx, d, i, total, len, _fuel_293, st, strength)

def render_grain_layer.if_289(cond: Bool, +st: U32, +total: P.U64, +len: P.U64, +strength: P.I32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match cond:
    case True{}:
      +st = {305419896 : U32}
      +i = {P.U64{0, 0} : P.U64}
      +idx = {P.U64{0, 0} : P.U64}
      render_grain_layer.while_290(U32.to_nat(65536), (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, st, strength, canvas)
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      +idx = {P.U64{0, 0} : P.U64}
      render_grain_layer.while_293(U32.to_nat(65536), (P.U64.is_lt(i, total) && P.U64.is_lt(P.U64.add(idx, {P.U64{0, 2} : P.U64}), len)), i, total, idx, len, st, strength, canvas)

def render_grain_layer.if_288(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +frame: U32, +strength: P.I32) -> Unit:
  match cond:
    case True{}:
      Unit{}
    case False{}:
      +total = P.U64.mul(P.U64.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas)), P.U64.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas)))
      +len = P.U64.from_u32(P.List.len_u32(U32, C_remotion_render_canvas.Canvas.get_pixels(canvas)))
      +st = ((frame * {2654435769 : U32} : U32) + {1663821211 : U32} : U32)
      render_grain_layer.if_289(U32.is_eq(st, {0 : U32}), st, total, len, strength, canvas)

def render_grain_layer(+canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +frame: U32) -> Unit:
  +strength = render_grain_layer.if_287(U32.is_gt(P.List.get_u32(DslLayer.get_c(l), {0 : U32}), {32 : U32}), l)
  render_grain_layer.if_288(P.I32.is_le(strength, P.I32.from_u32(0)), canvas, frame, strength)

def write_u32_min4_dec.while_exit_300(+n: P.U64, +p: P.U64, +out: List<&2, U32>, +ts: List<&2, U32>) -> P.U64:
  p

@unsafe def write_u32_min4_dec.if_301(cond: Bool, +out: List<&2, U32>, +p: P.U64, +ts: List<&2, U32>, +n: P.U64, +_fuel_299: Nat) -> P.U64:
  match cond:
    case True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(p)), P.List.get_u32(ts, P.U64.to_u32(n)))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.while_299(_fuel_299, P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, out, ts)
    case False{}:
      write_u32_min4_dec.while_299(_fuel_299, P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, out, ts)

@unsafe def write_u32_min4_dec.while_299(_fuel_299: Nat, _cond: Bool, +n: P.U64, +p: P.U64, +out: List<&2, U32>, +ts: List<&2, U32>) -> P.U64:
  match _fuel_299 _cond:
    case 0n _:
      write_u32_min4_dec.while_exit_300(n, p, out, ts)
    case 1n+_ False{}:
      write_u32_min4_dec.while_exit_300(n, p, out, ts)
    case 1n+_fuel_299 True{}:
      +n = P.U64.sub(n, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.if_301(P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, out))), out, p, ts, n, _fuel_299)

def write_u32_min4_dec.while_exit_298(+z: P.U64, +p: P.U64, +out: List<&2, U32>, +tmp: List<&2, U32>, +n: P.U64) -> P.U64:
  +ts = tmp
  write_u32_min4_dec.while_299(U32.to_nat(65536), P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, out, ts)

@unsafe def write_u32_min4_dec.if_302(cond: Bool, +out: List<&2, U32>, +p: P.U64, +z: P.U64, +_fuel_297: Nat, +tmp: List<&2, U32>, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(p)), {48 : U32})
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +z = P.U64.add(z, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.while_297(_fuel_297, P.U64.is_lt(z, {P.U64{0, 4} : P.U64}), z, p, out, tmp, n)
    case False{}:
      +z = P.U64.add(z, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.while_297(_fuel_297, P.U64.is_lt(z, {P.U64{0, 4} : P.U64}), z, p, out, tmp, n)

@unsafe def write_u32_min4_dec.while_297(_fuel_297: Nat, _cond: Bool, +z: P.U64, +p: P.U64, +out: List<&2, U32>, +tmp: List<&2, U32>, +n: P.U64) -> P.U64:
  match _fuel_297 _cond:
    case 0n _:
      write_u32_min4_dec.while_exit_298(z, p, out, tmp, n)
    case 1n+_ False{}:
      write_u32_min4_dec.while_exit_298(z, p, out, tmp, n)
    case 1n+_fuel_297 True{}:
      write_u32_min4_dec.if_302(P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, out))), out, p, z, _fuel_297, tmp, n)

def write_u32_min4_dec.while_exit_308(+n: P.U64, +p: P.U64, +out: List<&2, U32>, +ts: List<&2, U32>) -> P.U64:
  p

@unsafe def write_u32_min4_dec.if_309(cond: Bool, +out: List<&2, U32>, +p: P.U64, +ts: List<&2, U32>, +n: P.U64, +_fuel_307: Nat) -> P.U64:
  match cond:
    case True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(p)), P.List.get_u32(ts, P.U64.to_u32(n)))
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.while_307(_fuel_307, P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, out, ts)
    case False{}:
      write_u32_min4_dec.while_307(_fuel_307, P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, out, ts)

@unsafe def write_u32_min4_dec.while_307(_fuel_307: Nat, _cond: Bool, +n: P.U64, +p: P.U64, +out: List<&2, U32>, +ts: List<&2, U32>) -> P.U64:
  match _fuel_307 _cond:
    case 0n _:
      write_u32_min4_dec.while_exit_308(n, p, out, ts)
    case 1n+_ False{}:
      write_u32_min4_dec.while_exit_308(n, p, out, ts)
    case 1n+_fuel_307 True{}:
      +n = P.U64.sub(n, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.if_309(P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, out))), out, p, ts, n, _fuel_307)

def write_u32_min4_dec.while_exit_306(+z: P.U64, +p: P.U64, +out: List<&2, U32>, +tmp: List<&2, U32>, +n: P.U64) -> P.U64:
  +ts = tmp
  write_u32_min4_dec.while_307(U32.to_nat(65536), P.U64.is_gt(n, {P.U64{0, 0} : P.U64}), n, p, out, ts)

@unsafe def write_u32_min4_dec.if_310(cond: Bool, +out: List<&2, U32>, +p: P.U64, +z: P.U64, +_fuel_305: Nat, +tmp: List<&2, U32>, +n: P.U64) -> P.U64:
  match cond:
    case True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(p)), {48 : U32})
      +p = P.U64.add(p, {P.U64{0, 1} : P.U64})
      +z = P.U64.add(z, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.while_305(_fuel_305, P.U64.is_lt(z, {P.U64{0, 4} : P.U64}), z, p, out, tmp, n)
    case False{}:
      +z = P.U64.add(z, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.while_305(_fuel_305, P.U64.is_lt(z, {P.U64{0, 4} : P.U64}), z, p, out, tmp, n)

@unsafe def write_u32_min4_dec.while_305(_fuel_305: Nat, _cond: Bool, +z: P.U64, +p: P.U64, +out: List<&2, U32>, +tmp: List<&2, U32>, +n: P.U64) -> P.U64:
  match _fuel_305 _cond:
    case 0n _:
      write_u32_min4_dec.while_exit_306(z, p, out, tmp, n)
    case 1n+_ False{}:
      write_u32_min4_dec.while_exit_306(z, p, out, tmp, n)
    case 1n+_fuel_305 True{}:
      write_u32_min4_dec.if_310(P.U64.is_lt(p, P.U64.from_u32(P.List.len_u32(U32, out))), out, p, z, _fuel_305, tmp, n)

def write_u32_min4_dec.while_exit_304(+v: U32, +n: P.U64, +tmp: List<&2, U32>, +pos: P.U64, +out: List<&2, U32>) -> P.U64:
  +p = pos
  +z = n
  write_u32_min4_dec.while_305(U32.to_nat(65536), P.U64.is_lt(z, {P.U64{0, 4} : P.U64}), z, p, out, tmp, n)

def write_u32_min4_dec.while_303(_fuel_303: Nat, _cond: Bool, +v: U32, +n: P.U64, +tmp: List<&2, U32>, +pos: P.U64, +out: List<&2, U32>) -> P.U64:
  match _fuel_303 _cond:
    case 0n _:
      write_u32_min4_dec.while_exit_304(v, n, tmp, pos, out)
    case 1n+_ False{}:
      write_u32_min4_dec.while_exit_304(v, n, tmp, pos, out)
    case 1n+_fuel_303 True{}:
      +tmp = P.List.set_at(U32, tmp, U32.to_nat(P.U64.to_u32(n)), ({48 : U32} + (v % {10 : U32} : U32) : U32))
      +v = (v / {10 : U32} : U32)
      +n = P.U64.add(n, {P.U64{0, 1} : P.U64})
      write_u32_min4_dec.while_303(_fuel_303, (U32.is_gt(v, {0 : U32}) && P.U64.is_lt(n, {P.U64{0, 10} : P.U64})), v, n, tmp, pos, out)

def write_u32_min4_dec.if_296(cond: Bool, +tmp: List<&2, U32>, +n: P.U64, +pos: P.U64, +out: List<&2, U32>, +v: U32) -> P.U64:
  match cond:
    case True{}:
      +tmp = P.List.set_at(U32, tmp, U32.to_nat({0 : U32}), {48 : U32})
      +n = {P.U64{0, 1} : P.U64}
      +p = pos
      +z = n
      write_u32_min4_dec.while_297(U32.to_nat(65536), P.U64.is_lt(z, {P.U64{0, 4} : P.U64}), z, p, out, tmp, n)
    case False{}:
      write_u32_min4_dec.while_303(U32.to_nat(65536), (U32.is_gt(v, {0 : U32}) && P.U64.is_lt(n, {P.U64{0, 10} : P.U64})), v, n, tmp, pos, out)

def write_u32_min4_dec(+out: List<&2, U32>, +pos: P.U64, +val: U32) -> P.U64:
  +tmp = P.List.repeat(U32, {10 : U32}, {0 : U32})
  +v = val
  +n = {P.U64{0, 0} : P.U64}
  write_u32_min4_dec.if_296(U32.is_eq(v, {0 : U32}), tmp, n, pos, out, v)

def build_video_path.if_313(cond: Bool, +n: P.U64, +out: List<&2, U32>, +frame_idx: U32) -> P.U64:
  match cond:
    case True{}:
      +n = write_u32_min4_dec(out, n, frame_idx)
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(n)), {46 : U32})
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(n, {P.U64{0, 1} : P.U64}))), {112 : U32})
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(n, {P.U64{0, 2} : P.U64}))), {112 : U32})
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(P.U64.add(n, {P.U64{0, 3} : P.U64}))), {109 : U32})
      +n = P.U64.add(n, {P.U64{0, 4} : P.U64})
      n
    case False{}:
      n

def build_video_path.while_exit_312(+n: P.U64, +prefix: List<&2, U32>, +out: List<&2, U32>, +frame_idx: U32) -> P.U64:
  +has_ext = (P.U64.is_ge(n, {P.U64{0, 4} : P.U64}) && U32.is_eq(P.List.get_u32(out, P.U64.to_u32(P.U64.sub(n, {P.U64{0, 4} : P.U64}))), {46 : U32}))
  build_video_path.if_313((Bool.not(has_ext) && P.U64.is_le(P.U64.add(n, {P.U64{0, 12} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out)))), n, out, frame_idx)

def build_video_path.while_311(_fuel_311: Nat, _cond: Bool, +n: P.U64, +prefix: List<&2, U32>, +out: List<&2, U32>, +frame_idx: U32) -> P.U64:
  match _fuel_311 _cond:
    case 0n _:
      build_video_path.while_exit_312(n, prefix, out, frame_idx)
    case 1n+_ False{}:
      build_video_path.while_exit_312(n, prefix, out, frame_idx)
    case 1n+_fuel_311 True{}:
      +out = P.List.set_at(U32, out, U32.to_nat(P.U64.to_u32(n)), P.List.get_u32(prefix, P.U64.to_u32(n)))
      +n = P.U64.add(n, {P.U64{0, 1} : P.U64})
      build_video_path.while_311(_fuel_311, (P.U64.is_lt(n, P.U64.from_u32(P.List.len_u32(U32, prefix))) && P.U64.is_lt(P.U64.add(n, {P.U64{0, 16} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out)))), n, prefix, out, frame_idx)

def build_video_path(+prefix: List<&2, U32>, +frame_idx: U32, +out: List<&2, U32>) -> P.U64:
  +n = {P.U64{0, 0} : P.U64}
  build_video_path.while_311(U32.to_nat(65536), (P.U64.is_lt(n, P.U64.from_u32(P.List.len_u32(U32, prefix))) && P.U64.is_lt(P.U64.add(n, {P.U64{0, 16} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out)))), n, prefix, out, frame_idx)

def render_video_layer.if_314(cond: Bool, +l: DslLayer) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.I32.to_u32(P.List.get_i32(DslLayer.get_p(l), {5 : U32}))

def render_video_layer.if_315(cond: Bool, +l: DslLayer) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.SCALE()
    case False{}:
      P.I64.div(P.I64.mul(P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {6 : U32})), C_remotion_animate_fixed.SCALE()), {P.I64{0, 100} : P.I64})

def render_video_layer.if_316(cond: Bool, +l: DslLayer) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      P.I32.to_u32(P.List.get_i32(DslLayer.get_p(l), {7 : U32}))

def render_video_layer.if_318(cond: Bool, +env: RenderEnv, +slot_idx: P.U64, +l: DslLayer, +canvas: C_remotion_render_canvas.Canvas) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +data = raw_bytes(P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}))
      +mask = mask_from_i32(P.List.get_i32(DslLayer.get_p(l), {4 : U32}))
      _ = draw_auto_img_masked(canvas, data, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), P.List.get_u32(DslLayer.get_c(l), {3 : U32}), mask, P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}), RenderEnv.get_arena(env))
      {True{} : Bool}

def render_video_layer.match_317(+scrut: Maybe<&2, U32>, +scene: DslScene, +l: DslLayer, +env: RenderEnv, +slot_idx: P.U64, +canvas: C_remotion_render_canvas.Canvas) -> Bool:
  match scrut:
    case Some{+f}:
      +src_frame = f
      +path_buf = P.List.repeat(U32, {1024 : U32}, {0 : U32})
      +plen = build_video_path(pool_slice(scene, DslLayer.get_str_off(l), DslLayer.get_str_len(l)), src_frame, path_buf)
      +pslice = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, path_buf, P.U64.to_u32(plen)))
      +ok = load_path_slot(pslice, DslLayer.get_str_off(l), DslLayer.get_str_len(l), src_frame, RenderEnv.get_root_fd(env), RenderEnv.get_arena(env), P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(slot_idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}))
      render_video_layer.if_318(Bool.not(ok), env, slot_idx, l, canvas)
    case None{}:
      {True{} : Bool}

def render_video_layer(+canvas: C_remotion_render_canvas.Canvas, +scene: DslScene, +l: DslLayer, +local: U32, +env: RenderEnv, +slot_idx: P.U64) -> Bool:
  +trim = render_video_layer.if_314(P.I32.is_lt(P.List.get_i32(DslLayer.get_p(l), {5 : U32}), P.I32.from_u32(0)), l)
  +rate_q16 = render_video_layer.if_315(P.I32.is_le(P.List.get_i32(DslLayer.get_p(l), {6 : U32}), P.I32.from_u32(0)), l)
  +total = render_video_layer.if_316(P.I32.is_lt(P.List.get_i32(DslLayer.get_p(l), {7 : U32}), P.I32.from_u32(0)), l)
  render_video_layer.match_317(C_remotion_media_video.video_source_frame(local, trim, rate_q16, total, U32.is_ne(P.List.get_u32(DslLayer.get_c(l), {0 : U32}), {0 : U32})), scene, l, env, slot_idx, canvas)

def render_mesh3d_layer.if_319(cond: Bool) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      {200 : U32}

def render_mesh3d_layer(+canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +local: U32, +env: RenderEnv) -> Bool:
  +kind = mesh_kind_from_u8(DslLayer.get_ease(l))
  +step = P.I64.div(C_remotion_animate_trig.TURN_Q16(), {P.I64{0, 360} : P.I64})
  +rx = P.I64.mul(P.I64.mul(P.I64.from_u32(local), P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {3 : U32}))), step)
  +ry = P.I64.mul(P.I64.mul(P.I64.from_u32(local), P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {4 : U32}))), step)
  +base = C_remotion_render_color.Rgba.rgb(P.List.get_u32(DslLayer.get_c(l), {0 : U32}), P.List.get_u32(DslLayer.get_c(l), {1 : U32}), P.List.get_u32(DslLayer.get_c(l), {2 : U32}))
  +wa = render_mesh3d_layer.if_319(((U32.is_eq(P.List.get_u32(DslLayer.get_c(l), {3 : U32}), {0 : U32}) && U32.is_eq(P.List.get_u32(DslLayer.get_c(l), {4 : U32}), {0 : U32})) && U32.is_eq(P.List.get_u32(DslLayer.get_c(l), {5 : U32}), {0 : U32})))
  +wire = C_remotion_render_color.Rgba.rgba(P.List.get_u32(DslLayer.get_c(l), {3 : U32}), P.List.get_u32(DslLayer.get_c(l), {4 : U32}), P.List.get_u32(DslLayer.get_c(l), {5 : U32}), wa)
  +pb = C_stage0_std_arena.view_mut(P.U64.to_u32(C_stage0_std_arena.AllocBuf.get_ptr_addr(RenderEnv.get_proj(env))), PROJ_BUF_COUNT())
  C_remotion_3d_meshes.draw_mesh_3d_scratch(canvas, kind, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), rx, ry, {P.I64{0, 0} : P.I64}, base, wire, {Nil{} : List<&2, C_remotion_3d_raster3d.ProjTri>})

def render_fx_layer.if_322(cond: Bool, +l: DslLayer) -> U32:
  match cond:
    case True{}:
      {10 : U32}
    case False{}:
      P.I32.to_u32(P.List.get_i32(DslLayer.get_p(l), {2 : U32}))

def render_fx_layer.if_321(cond: Bool, +l: DslLayer) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      render_fx_layer.if_322(P.I32.is_gt(P.List.get_i32(DslLayer.get_p(l), {2 : U32}), P.I32.from_u32(10)), l)

def render_fx_layer.if_323(cond: Bool, +dur: U32) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u32((dur - {1 : U32} : U32))
    case False{}:
      {P.I64{0, 1} : P.I64}

def render_fx_layer.if_325(cond: Bool, +l: DslLayer) -> U32:
  match cond:
    case True{}:
      {100 : U32}
    case False{}:
      P.I32.to_u32(P.List.get_i32(DslLayer.get_p(l), {0 : U32}))

def render_fx_layer.if_324(cond: Bool, +l: DslLayer) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      render_fx_layer.if_325(P.I32.is_gt(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.I32.from_u32(100)), l)

def render_fx_layer.match_320(+scrut: DslKind, +l: DslLayer, +local: U32, +canvas: C_remotion_render_canvas.Canvas, +ca: C_remotion_render_color.Rgba, +cb: C_remotion_render_color.Rgba, +dur: U32) -> Unit:
  match scrut:
    case DslKind.Noise{}:
      +seed = unpack_seed(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}))
      +shift = render_fx_layer.if_321(P.I32.is_lt(P.List.get_i32(DslLayer.get_p(l), {2 : U32}), P.I32.from_u32(0)), l)
      +time_q16 = P.I64.mul(P.I64.from_u32(local), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 12} : P.I64}))
      C_remotion_fx_noise.draw_noise_field(canvas, seed, time_q16, shift, ca, cb, DslLayer.get_ease(l))
    case DslKind.Leak{}:
      +seed = unpack_seed(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}))
      +span = render_fx_layer.if_323(U32.is_gt(dur, {1 : U32}), dur)
      +prog = C_remotion_animate_interpolate.interpolate_clamped(P.I64.from_u32(local), {P.I64{0, 0} : P.I64}, span, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      C_remotion_fx_leaks.draw_light_leak(canvas, seed, prog, ca, cb, DslLayer.get_ease(l))
    case DslKind.Lut{}:
      +preset = lut_preset_from_u8(DslLayer.get_ease(l))
      +vig = render_fx_layer.if_324(P.I32.is_lt(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.I32.from_u32(0)), l)
      C_remotion_fx_luts.apply_lut_and_vignette(canvas, preset, vig)
    case _:
      Unit{}

def render_fx_layer(+canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +local: U32, +dur: U32) -> Unit:
  +ca = C_remotion_render_color.Rgba.rgb(P.List.get_u32(DslLayer.get_c(l), {0 : U32}), P.List.get_u32(DslLayer.get_c(l), {1 : U32}), P.List.get_u32(DslLayer.get_c(l), {2 : U32}))
  +cb = C_remotion_render_color.Rgba.rgb(P.List.get_u32(DslLayer.get_c(l), {3 : U32}), P.List.get_u32(DslLayer.get_c(l), {4 : U32}), P.List.get_u32(DslLayer.get_c(l), {5 : U32}))
  render_fx_layer.match_320(DslLayer.get_kind(l), l, local, canvas, ca, cb, dur)

def render_text_layer.if_326(cond: Bool, +canvas: C_remotion_render_canvas.Canvas) -> P.I32:
  match cond:
    case True{}:
      P.I32.sub(P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas)), P.I32.from_u32(32))
    case False{}:
      P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))

def render_text_layer.if_327(cond: Bool, +txt: List<&2, U32>, +max_w: P.I32, +l: DslLayer, +canvas: C_remotion_render_canvas.Canvas, +y: P.I32, +col: C_remotion_render_color.Rgba, +shadow: C_remotion_render_color.Rgba) -> Unit:
  match cond:
    case True{}:
      +sz = C_remotion_fx_vfont.fit_vtext_size(P.U64.from_u32(P.List.len_u32(U32, txt)), max_w, P.List.get_i32(DslLayer.get_p(l), {3 : U32}))
      C_remotion_fx_vfont.draw_vtext_shadow(canvas, txt, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), y, sz, col, shadow)
    case False{}:
      +sc = C_remotion_render_text.fit_text_scale(P.U64.from_u32(P.List.len_u32(U32, txt)), max_w, P.List.get_i32(DslLayer.get_p(l), {3 : U32}))
      C_remotion_render_text.draw_text_centered_smooth(canvas, txt, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), y, sc, col, shadow)

def render_text_layer(+canvas: C_remotion_render_canvas.Canvas, +scene: DslScene, +l: DslLayer, +t_q16: P.I64, +vector: Bool) -> Unit:
  +txt = pool_slice(scene, DslLayer.get_str_off(l), DslLayer.get_str_len(l))
  +y = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), t_q16)
  +max_w = render_text_layer.if_326(U32.is_gt(C_remotion_render_canvas.Canvas.get_width(canvas), {32 : U32}), canvas)
  +col = C_remotion_render_color.Rgba.rgb(P.List.get_u32(DslLayer.get_c(l), {0 : U32}), P.List.get_u32(DslLayer.get_c(l), {1 : U32}), P.List.get_u32(DslLayer.get_c(l), {2 : U32}))
  +shadow = C_remotion_render_color.Rgba.rgba({4 : U32}, {6 : U32}, {18 : U32}, {200 : U32})
  render_text_layer.if_327(vector, txt, max_w, l, canvas, y, col, shadow)

def render_star_layer.if_328(cond: Bool, +l: DslLayer) -> U32:
  match cond:
    case True{}:
      {3 : U32}
    case False{}:
      P.I32.to_u32(P.List.get_i32(DslLayer.get_p(l), {4 : U32}))

def render_star_layer(+canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +local: U32, +col: C_remotion_render_color.Rgba, +env: RenderEnv) -> Bool:
  +pts = render_star_layer.if_328(P.I32.is_lt(P.List.get_i32(DslLayer.get_p(l), {4 : U32}), P.I32.from_u32(3)), l)
  +ang = P.I64.mul(P.I64.mul(P.I64.from_u32(local), P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {5 : U32}))), P.I64.div(C_remotion_animate_trig.TURN_Q16(), {P.I64{0, 360} : P.I64}))
  +sbuf = C_stage0_std_arena.view_mut(P.U64.to_u32(C_stage0_std_arena.AllocBuf.get_ptr_addr(RenderEnv.get_star(env))), P.U64.div(C_stage0_std_arena.AllocBuf.get_len(RenderEnv.get_star(env)), {P.U64{0, 4} : P.U64}))
  C_remotion_render_shapes.draw_star_scratch(canvas, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), pts, ang, col, {Nil{} : List<&2, P.I32>})

def render_geom_layer.match_329(+scrut: DslKind, +canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +col: C_remotion_render_color.Rgba, +t_q16: P.I64, +local: U32, +env: RenderEnv) -> Bool:
  match scrut:
    case DslKind.Bg{}:
      _ = C_remotion_render_canvas.Canvas.fill_linear_gradient_v(canvas, C_remotion_render_color.Rgba.rgb(P.List.get_u32(DslLayer.get_c(l), {0 : U32}), P.List.get_u32(DslLayer.get_c(l), {1 : U32}), P.List.get_u32(DslLayer.get_c(l), {2 : U32})), C_remotion_render_color.Rgba.rgb(P.List.get_u32(DslLayer.get_c(l), {3 : U32}), P.List.get_u32(DslLayer.get_c(l), {4 : U32}), P.List.get_u32(DslLayer.get_c(l), {5 : U32})))
      {True{} : Bool}
    case DslKind.Glow{}:
      _ = C_remotion_render_canvas.Canvas.fill_radial_glow(canvas, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), col)
      {True{} : Bool}
    case DslKind.Rect{}:
      +x = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), t_q16)
      +y = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), t_q16)
      _ = C_remotion_render_shapes.draw_rounded_rect_aa(canvas, x, y, P.List.get_i32(DslLayer.get_p(l), {4 : U32}), P.List.get_i32(DslLayer.get_p(l), {5 : U32}), P.List.get_i32(DslLayer.get_p(l), {6 : U32}), col)
      {True{} : Bool}
    case DslKind.Circle{}:
      +cx = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), t_q16)
      +cy = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), t_q16)
      +r = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {4 : U32}), P.List.get_i32(DslLayer.get_p(l), {5 : U32}), t_q16)
      _ = C_remotion_render_shapes.draw_circle_aa(canvas, cx, cy, r, col)
      {True{} : Bool}
    case DslKind.Star{}:
      render_star_layer(canvas, l, local, col, env)
    case DslKind.Ring{}:
      _ = C_remotion_render_shapes.draw_ring(canvas, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), col)
      {True{} : Bool}
    case DslKind.Bar{}:
      _ = C_remotion_render_shapes.draw_progress_bar(canvas, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), t_q16, C_remotion_render_color.Rgba.rgba({24 : U32}, {34 : U32}, {54 : U32}, {195 : U32}), col)
      {True{} : Bool}
    case DslKind.Blur{}:
      +bs = C_stage0_std_arena.byte_slice(RenderEnv.get_blur(env))
      C_remotion_render_filters.box_blur_rect_scratch(canvas, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), P.List.get_i32(DslLayer.get_p(l), {4 : U32}), bs)
    case _:
      {True{} : Bool}

def render_geom_layer(+canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +local: U32, +t_q16: P.I64, +env: RenderEnv) -> Bool:
  +col = C_remotion_render_color.Rgba.rgba(P.List.get_u32(DslLayer.get_c(l), {0 : U32}), P.List.get_u32(DslLayer.get_c(l), {1 : U32}), P.List.get_u32(DslLayer.get_c(l), {2 : U32}), P.List.get_u32(DslLayer.get_c(l), {3 : U32}))
  render_geom_layer.match_329(DslLayer.get_kind(l), canvas, l, col, t_q16, local, env)

def render_cinema_layer.match_330(+scrut: DslKind, +l: DslLayer, +canvas: C_remotion_render_canvas.Canvas, +local: U32, +t_q16: P.I64) -> Unit:
  match scrut:
    case DslKind.MeshBg{}:
      +tint = C_remotion_render_color.Rgba.rgb(P.List.get_u32(DslLayer.get_c(l), {1 : U32}), P.List.get_u32(DslLayer.get_c(l), {2 : U32}), P.List.get_u32(DslLayer.get_c(l), {3 : U32}))
      C_remotion_fx_cinema.draw_mesh_bg(canvas, P.List.get_u32(DslLayer.get_c(l), {0 : U32}), local, tint, P.List.get_u32(DslLayer.get_c(l), {4 : U32}))
    case DslKind.PinwheelOrb{}:
      +cx = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), t_q16)
      +cy = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), t_q16)
      +rad = lerp_i32_q16(P.List.get_i32(DslLayer.get_p(l), {4 : U32}), P.List.get_i32(DslLayer.get_p(l), {5 : U32}), t_q16)
      +alpha = clamp_u8_i64(P.I64.from_i32(lerp_i32_q16(P.I32.from_u32(P.List.get_u32(DslLayer.get_c(l), {1 : U32})), P.I32.from_u32(P.List.get_u32(DslLayer.get_c(l), {2 : U32})), t_q16)))
      +ang_tenths = P.I64.add(P.I64.mul(P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {7 : U32})), {P.I64{0, 10} : P.I64}), P.I64.mul(P.I64.from_u32(local), P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {6 : U32}))))
      +rot_q16 = P.I64.div(P.I64.mul(ang_tenths, C_remotion_animate_trig.TURN_Q16()), {P.I64{0, 3600} : P.I64})
      C_remotion_fx_cinema.draw_pinwheel_orb(canvas, cx, cy, rad, rot_q16, P.List.get_u32(DslLayer.get_c(l), {0 : U32}), alpha, P.List.get_u32(DslLayer.get_c(l), {3 : U32}))
    case DslKind.HexRadar{}:
      C_remotion_fx_cinema_fx.draw_hex_radar(canvas, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), local)
    case DslKind.Waveform{}:
      C_remotion_fx_cinema_fx.draw_waveform_bars(canvas, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_i32(DslLayer.get_p(l), {2 : U32}), P.List.get_i32(DslLayer.get_p(l), {3 : U32}), local, P.List.get_u32(DslLayer.get_c(l), {0 : U32}))
    case DslKind.Rain{}:
      C_remotion_fx_cinema_fx.draw_rain_streaks(canvas, local, P.List.get_i32(DslLayer.get_p(l), {0 : U32}), P.List.get_i32(DslLayer.get_p(l), {1 : U32}), P.List.get_u32(DslLayer.get_c(l), {0 : U32}))
    case DslKind.Sparkle{}:
      C_remotion_fx_cinema_fx.draw_sparkle_field(canvas, local, P.List.get_u32(DslLayer.get_c(l), {0 : U32}), P.List.get_u32(DslLayer.get_c(l), {1 : U32}))
    case _:
      Unit{}

def render_cinema_layer(+canvas: C_remotion_render_canvas.Canvas, +l: DslLayer, +local: U32, +t_q16: P.I64) -> Unit:
  render_cinema_layer.match_330(DslLayer.get_kind(l), l, canvas, local, t_q16)

def render_layer.match_332(+scrut: DslKind, +canvas: C_remotion_render_canvas.Canvas, +scene: DslScene, +l: DslLayer, +t_q16: P.I64, +env: RenderEnv, +slot_idx: P.U64, +local: U32, +frame: U32, +dur: U32) -> Bool:
  match scrut:
    case DslKind.Img{}:
      render_img_layer(canvas, scene, l, t_q16, {False{} : Bool}, env, slot_idx)
    case DslKind.ImgMask{}:
      render_img_layer(canvas, scene, l, t_q16, {True{} : Bool}, env, slot_idx)
    case DslKind.Sprite{}:
      render_sprite_layer(canvas, scene, l, local, t_q16, env, slot_idx)
    case DslKind.Video{}:
      render_video_layer(canvas, scene, l, local, env, slot_idx)
    case DslKind.Fade{}:
      _ = render_fade_layer(canvas, l, t_q16)
      {True{} : Bool}
    case DslKind.Grain{}:
      _ = render_grain_layer(canvas, l, frame)
      {True{} : Bool}
    case DslKind.Text{}:
      _ = render_text_layer(canvas, scene, l, t_q16, {False{} : Bool})
      {True{} : Bool}
    case DslKind.VText{}:
      _ = render_text_layer(canvas, scene, l, t_q16, {True{} : Bool})
      {True{} : Bool}
    case DslKind.Mesh3D{}:
      render_mesh3d_layer(canvas, l, local, env)
    case DslKind.Noise{}:
      _ = render_fx_layer(canvas, l, local, dur)
      {True{} : Bool}
    case DslKind.Leak{}:
      _ = render_fx_layer(canvas, l, local, dur)
      {True{} : Bool}
    case DslKind.Lut{}:
      _ = render_fx_layer(canvas, l, local, dur)
      {True{} : Bool}
    case DslKind.MeshBg{}:
      _ = render_cinema_layer(canvas, l, local, t_q16)
      {True{} : Bool}
    case DslKind.PinwheelOrb{}:
      _ = render_cinema_layer(canvas, l, local, t_q16)
      {True{} : Bool}
    case DslKind.HexRadar{}:
      _ = render_cinema_layer(canvas, l, local, t_q16)
      {True{} : Bool}
    case DslKind.Waveform{}:
      _ = render_cinema_layer(canvas, l, local, t_q16)
      {True{} : Bool}
    case DslKind.Rain{}:
      _ = render_cinema_layer(canvas, l, local, t_q16)
      {True{} : Bool}
    case DslKind.Sparkle{}:
      _ = render_cinema_layer(canvas, l, local, t_q16)
      {True{} : Bool}
    case _:
      render_geom_layer(canvas, l, local, t_q16, env)

def render_layer.if_331(cond: Bool, +frame: U32, +from: U32, +dur: U32, +scene: DslScene, +l: DslLayer, +canvas: C_remotion_render_canvas.Canvas, +env: RenderEnv, +slot_idx: P.U64) -> Bool:
  match cond:
    case True{}:
      {True{} : Bool}
    case False{}:
      +local = (frame - from : U32)
      +t_q16 = eval_ease_q16(local, dur, DslScene.get_fps(scene), DslLayer.get_ease(l))
      render_layer.match_332(DslLayer.get_kind(l), canvas, scene, l, t_q16, env, slot_idx, local, frame, dur)

def render_layer(+canvas: C_remotion_render_canvas.Canvas, +scene: DslScene, +l: DslLayer, +frame: U32, +env: RenderEnv, +slot_idx: P.U64) -> Bool:
  +from = DslLayer.get_from(l)
  +dur = DslLayer.get_dur(l)
  render_layer.if_331(((U32.is_eq(dur, {0 : U32}) || U32.is_lt(frame, from)) || U32.is_ge((frame - from : U32), dur)), frame, from, dur, scene, l, canvas, env, slot_idx)

def render_dsl_captions.while_exit_334(+i: P.U64, +scene: DslScene, +frame: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  Unit{}

def render_dsl_captions.if_336(cond: Bool, +canvas: C_remotion_render_canvas.Canvas) -> P.I32:
  match cond:
    case True{}:
      P.I32.sub(P.I32.from_u32(C_remotion_render_canvas.Canvas.get_height(canvas)), P.I32.from_u32(52))
    case False{}:
      P.I32.from_u32(4)

def render_dsl_captions.if_337(cond: Bool, +canvas: C_remotion_render_canvas.Canvas) -> P.I32:
  match cond:
    case True{}:
      P.I32.sub(P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas)), P.I32.from_u32(40))
    case False{}:
      P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas))

@unsafe def render_dsl_captions.match_335(+scrut: Maybe<&2, P.U64>, +canvas: C_remotion_render_canvas.Canvas, +cue: C_remotion_render_captions.CaptionCue, +frame: U32, +i: P.U64, +scene: DslScene, +_fuel_333: Nat) -> Unit:
  match scrut:
    case Some{_}:
      +cx = P.I32.div(P.I32.from_u32(C_remotion_render_canvas.Canvas.get_width(canvas)), P.I32.from_u32(2))
      +y = render_dsl_captions.if_336(U32.is_gt(C_remotion_render_canvas.Canvas.get_height(canvas), {56 : U32}), canvas)
      +max_w = render_dsl_captions.if_337(U32.is_gt(C_remotion_render_canvas.Canvas.get_width(canvas), {40 : U32}), canvas)
      _ = C_remotion_render_captions.draw_caption_bar(canvas, cue, frame, cx, y, max_w, C_remotion_render_color.Rgba.rgba({8 : U32}, {13 : U32}, {28 : U32}, {210 : U32}), C_remotion_render_color.Rgba.rgb({226 : U32}, {232 : U32}, {240 : U32}), C_remotion_render_color.Rgba.rgb({56 : U32}, {189 : U32}, {248 : U32}))
      Unit{}
    case _:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      render_dsl_captions.while_333(_fuel_333, P.U64.is_lt(i, DslScene.get_caption_count(scene)), i, scene, frame, canvas)

@unsafe def render_dsl_captions.while_333(_fuel_333: Nat, _cond: Bool, +i: P.U64, +scene: DslScene, +frame: U32, +canvas: C_remotion_render_canvas.Canvas) -> Unit:
  match _fuel_333 _cond:
    case 0n _:
      render_dsl_captions.while_exit_334(i, scene, frame, canvas)
    case 1n+_ False{}:
      render_dsl_captions.while_exit_334(i, scene, frame, canvas)
    case 1n+_fuel_333 True{}:
      +cap = P.List.get_or(DslCaption, DslScene.get_captions(scene), U32.to_nat(P.U64.to_u32(i)), {DslCaption{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : DslCaption})
      +cue = {C_remotion_render_captions.CaptionCue{DslCaption.get_start_frame(cap), DslCaption.get_end_frame(cap), pool_slice(scene, DslCaption.get_str_off(cap), DslCaption.get_str_len(cap))} : C_remotion_render_captions.CaptionCue}
      +single = {Con{cue, {Nil{} : List<&2, C_remotion_render_captions.CaptionCue>}} : List<&2, C_remotion_render_captions.CaptionCue>}
      render_dsl_captions.match_335(C_remotion_render_captions.active_caption_index(single, frame), canvas, cue, frame, i, scene, _fuel_333)

def render_dsl_captions(+canvas: C_remotion_render_canvas.Canvas, +scene: DslScene, +frame: U32) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  render_dsl_captions.while_333(U32.to_nat(65536), P.U64.is_lt(i, DslScene.get_caption_count(scene)), i, scene, frame, canvas)

def has_opaque_bg.while_exit_339(+i: P.U64, +scene: DslScene, +frame: U32) -> Bool:
  {False{} : Bool}

@unsafe def has_opaque_bg.match_341(+scrut: DslKind, +i: P.U64, +scene: DslScene, +_fuel_338: Nat, +frame: U32) -> Bool:
  match scrut:
    case DslKind.MeshBg{}:
      {True{} : Bool}
    case DslKind.Bg{}:
      {True{} : Bool}
    case _:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      has_opaque_bg.while_338(_fuel_338, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, frame)

@unsafe def has_opaque_bg.if_340(cond: Bool, +l: DslLayer, +i: P.U64, +scene: DslScene, +_fuel_338: Nat, +frame: U32) -> Bool:
  match cond:
    case True{}:
      has_opaque_bg.match_341(DslLayer.get_kind(l), i, scene, _fuel_338, frame)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      has_opaque_bg.while_338(_fuel_338, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, frame)

@unsafe def has_opaque_bg.while_338(_fuel_338: Nat, _cond: Bool, +i: P.U64, +scene: DslScene, +frame: U32) -> Bool:
  match _fuel_338 _cond:
    case 0n _:
      has_opaque_bg.while_exit_339(i, scene, frame)
    case 1n+_ False{}:
      has_opaque_bg.while_exit_339(i, scene, frame)
    case 1n+_fuel_338 True{}:
      +l = P.List.get_or(DslLayer, DslScene.get_layers(scene), U32.to_nat(P.U64.to_u32(i)), {DslLayer{{DslKind.Bg{} : DslKind}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, P.I32>}} : DslLayer})
      +from = DslLayer.get_from(l)
      +dur = DslLayer.get_dur(l)
      has_opaque_bg.if_340(((U32.is_gt(dur, {0 : U32}) && U32.is_ge(frame, from)) && U32.is_lt((frame - from : U32), dur)), l, i, scene, _fuel_338, frame)

def has_opaque_bg(+scene: DslScene, +frame: U32) -> Bool:
  +i = {P.U64{0, 0} : P.U64}
  has_opaque_bg.while_338(U32.to_nat(65536), P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, frame)

def render_dsl_frame.while_exit_344(+i: P.U64, +scene: DslScene, +canvas: C_remotion_render_canvas.Canvas, +frame: U32, +env: RenderEnv) -> Bool:
  _ = render_dsl_captions(canvas, scene, frame)
  {True{} : Bool}

@unsafe def render_dsl_frame.if_345(cond: Bool, +i: P.U64, +scene: DslScene, +_fuel_343: Nat, +canvas: C_remotion_render_canvas.Canvas, +frame: U32, +env: RenderEnv) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      render_dsl_frame.while_343(_fuel_343, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, canvas, frame, env)

@unsafe def render_dsl_frame.while_343(_fuel_343: Nat, _cond: Bool, +i: P.U64, +scene: DslScene, +canvas: C_remotion_render_canvas.Canvas, +frame: U32, +env: RenderEnv) -> Bool:
  match _fuel_343 _cond:
    case 0n _:
      render_dsl_frame.while_exit_344(i, scene, canvas, frame, env)
    case 1n+_ False{}:
      render_dsl_frame.while_exit_344(i, scene, canvas, frame, env)
    case 1n+_fuel_343 True{}:
      render_dsl_frame.if_345(Bool.not(render_layer(canvas, scene, P.List.get_or(DslLayer, DslScene.get_layers(scene), U32.to_nat(P.U64.to_u32(i)), {DslLayer{{DslKind.Bg{} : DslKind}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, P.I32>}} : DslLayer}), frame, env, i)), i, scene, _fuel_343, canvas, frame, env)

def render_dsl_frame.while_exit_347(+i: P.U64, +scene: DslScene, +canvas: C_remotion_render_canvas.Canvas, +frame: U32, +env: RenderEnv) -> Bool:
  _ = render_dsl_captions(canvas, scene, frame)
  {True{} : Bool}

@unsafe def render_dsl_frame.if_348(cond: Bool, +i: P.U64, +scene: DslScene, +_fuel_346: Nat, +canvas: C_remotion_render_canvas.Canvas, +frame: U32, +env: RenderEnv) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      render_dsl_frame.while_346(_fuel_346, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, canvas, frame, env)

@unsafe def render_dsl_frame.while_346(_fuel_346: Nat, _cond: Bool, +i: P.U64, +scene: DslScene, +canvas: C_remotion_render_canvas.Canvas, +frame: U32, +env: RenderEnv) -> Bool:
  match _fuel_346 _cond:
    case 0n _:
      render_dsl_frame.while_exit_347(i, scene, canvas, frame, env)
    case 1n+_ False{}:
      render_dsl_frame.while_exit_347(i, scene, canvas, frame, env)
    case 1n+_fuel_346 True{}:
      render_dsl_frame.if_348(Bool.not(render_layer(canvas, scene, P.List.get_or(DslLayer, DslScene.get_layers(scene), U32.to_nat(P.U64.to_u32(i)), {DslLayer{{DslKind.Bg{} : DslKind}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, P.I32>}} : DslLayer}), frame, env, i)), i, scene, _fuel_346, canvas, frame, env)

def render_dsl_frame.if_342(cond: Bool, +canvas: C_remotion_render_canvas.Canvas, +scene: DslScene, +frame: U32, +env: RenderEnv) -> Bool:
  match cond:
    case True{}:
      _ = C_remotion_render_canvas.Canvas.clear(canvas, C_remotion_render_color.Rgba.rgb({8 : U32}, {10 : U32}, {20 : U32}))
      +i = {P.U64{0, 0} : P.U64}
      render_dsl_frame.while_343(U32.to_nat(65536), P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, canvas, frame, env)
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      render_dsl_frame.while_346(U32.to_nat(65536), P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, canvas, frame, env)

def render_dsl_frame(+scene: DslScene, +frame: U32, +pixels: List<&2, U32>, +env: RenderEnv) -> Bool:
  +canvas = C_remotion_render_canvas.Canvas.new(DslScene.get_width(scene), DslScene.get_height(scene), pixels)
  render_dsl_frame.if_342(Bool.not(has_opaque_bg(scene, frame)), canvas, scene, frame, env)

def check_asset_regular.if_350(cond: Bool, +line_no: U32, +e: C_stage0_std_io.Errno) -> U32:
  match cond:
    case True{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{80 : U32}, Con{{65 : U32}, Con{{84 : U32}, Con{{72 : U32}, Con{{95 : U32}, Con{{69 : U32}, Con{{83 : U32}, Con{{67 : U32}, Con{{65 : U32}, Con{{80 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}} : List<&2, U32>}, line_no, {1 : U32}, P.I32.to_u32(C_stage0_std_io.Errno.get_code(e)), {Nil{} : List<&2, U32>})
      {4 : U32}
    case False{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{83 : U32}, Con{{83 : U32}, Con{{69 : U32}, Con{{84 : U32}, Con{{95 : U32}, Con{{79 : U32}, Con{{80 : U32}, Con{{69 : U32}, Con{{78 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}, line_no, {1 : U32}, P.I32.to_u32(C_stage0_std_io.Errno.get_code(e)), {Nil{} : List<&2, U32>})
      {5 : U32}

def check_asset_regular.match_349(+scrut: Result<&2, &2, C_stage0_std_io.Errno, P.U64>, +line_no: U32) -> U32:
  match scrut:
    case Done{_}:
      {0 : U32}
    case Fail{+e}:
      check_asset_regular.if_350(P.I32.is_eq(C_stage0_std_io.Errno.get_code(e), C_stage0_std_fs.PATH_ESCAPE_ERRNO()), line_no, e)

def check_asset_regular(+root_fd: U32, +path: List<&2, U32>, +line_no: U32) -> U32:
  check_asset_regular.match_349(C_stage0_std_fs.asset_file_size(root_fd, path), line_no)

def preflight_static_layers.while_exit_352(+i: P.U64, +scene: DslScene, +root_fd: U32) -> U32:
  {0 : U32}

@unsafe def preflight_static_layers.if_354(cond: Bool, +rc: U32, +i: P.U64, +scene: DslScene, +_fuel_351: Nat, +root_fd: U32) -> U32:
  match cond:
    case True{}:
      rc
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      preflight_static_layers.while_351(_fuel_351, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, root_fd)

@unsafe def preflight_static_layers.if_355(cond: Bool, +rc: U32, +i: P.U64, +scene: DslScene, +_fuel_351: Nat, +root_fd: U32) -> U32:
  match cond:
    case True{}:
      rc
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      preflight_static_layers.while_351(_fuel_351, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, root_fd)

@unsafe def preflight_static_layers.if_356(cond: Bool, +rc: U32, +i: P.U64, +scene: DslScene, +_fuel_351: Nat, +root_fd: U32) -> U32:
  match cond:
    case True{}:
      rc
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      preflight_static_layers.while_351(_fuel_351, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, root_fd)

@unsafe def preflight_static_layers.match_353(+scrut: DslKind, +root_fd: U32, +scene: DslScene, +l: DslLayer, +i: P.U64, +_fuel_351: Nat) -> U32:
  match scrut:
    case DslKind.Img{}:
      +rc = check_asset_regular(root_fd, pool_slice(scene, DslLayer.get_str_off(l), DslLayer.get_str_len(l)), DslLayer.get_line_no(l))
      preflight_static_layers.if_354(U32.is_ne(rc, {0 : U32}), rc, i, scene, _fuel_351, root_fd)
    case DslKind.ImgMask{}:
      +rc = check_asset_regular(root_fd, pool_slice(scene, DslLayer.get_str_off(l), DslLayer.get_str_len(l)), DslLayer.get_line_no(l))
      preflight_static_layers.if_355(U32.is_ne(rc, {0 : U32}), rc, i, scene, _fuel_351, root_fd)
    case DslKind.Sprite{}:
      +rc = check_asset_regular(root_fd, pool_slice(scene, DslLayer.get_str_off(l), DslLayer.get_str_len(l)), DslLayer.get_line_no(l))
      preflight_static_layers.if_356(U32.is_ne(rc, {0 : U32}), rc, i, scene, _fuel_351, root_fd)
    case _:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      preflight_static_layers.while_351(_fuel_351, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, root_fd)

@unsafe def preflight_static_layers.while_351(_fuel_351: Nat, _cond: Bool, +i: P.U64, +scene: DslScene, +root_fd: U32) -> U32:
  match _fuel_351 _cond:
    case 0n _:
      preflight_static_layers.while_exit_352(i, scene, root_fd)
    case 1n+_ False{}:
      preflight_static_layers.while_exit_352(i, scene, root_fd)
    case 1n+_fuel_351 True{}:
      +l = P.List.get_or(DslLayer, DslScene.get_layers(scene), U32.to_nat(P.U64.to_u32(i)), {DslLayer{{DslKind.Bg{} : DslKind}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, P.I32>}} : DslLayer})
      preflight_static_layers.match_353(DslLayer.get_kind(l), root_fd, scene, l, i, _fuel_351)

def preflight_static_layers(+scene: DslScene, +root_fd: U32) -> U32:
  +i = {P.U64{0, 0} : P.U64}
  preflight_static_layers.while_351(U32.to_nat(65536), P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, root_fd)

def preflight_video_layers.while_exit_358(+i: P.U64, +scene: DslScene, +root_fd: U32) -> U32:
  {0 : U32}

@unsafe def preflight_video_layers.if_360(cond: Bool, +l: DslLayer, +i: P.U64, +scene: DslScene, +_fuel_357: Nat, +root_fd: U32) -> U32:
  match cond:
    case True{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{80 : U32}, Con{{65 : U32}, Con{{84 : U32}, Con{{72 : U32}, Con{{95 : U32}, Con{{69 : U32}, Con{{83 : U32}, Con{{67 : U32}, Con{{65 : U32}, Con{{80 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}} : List<&2, U32>}, DslLayer.get_line_no(l), {1 : U32}, P.I32.to_u32(C_stage0_std_fs.PATH_ESCAPE_ERRNO()), {Nil{} : List<&2, U32>})
      {4 : U32}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      preflight_video_layers.while_357(_fuel_357, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, root_fd)

@unsafe def preflight_video_layers.match_359(+scrut: DslKind, +scene: DslScene, +l: DslLayer, +root_fd: U32, +i: P.U64, +_fuel_357: Nat) -> U32:
  match scrut:
    case DslKind.Video{}:
      +p = pool_slice(scene, DslLayer.get_str_off(l), DslLayer.get_str_len(l))
      preflight_video_layers.if_360(Bool.not(C_stage0_std_fs.path_beneath_root(root_fd, p)), l, i, scene, _fuel_357, root_fd)
    case _:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      preflight_video_layers.while_357(_fuel_357, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, root_fd)

@unsafe def preflight_video_layers.while_357(_fuel_357: Nat, _cond: Bool, +i: P.U64, +scene: DslScene, +root_fd: U32) -> U32:
  match _fuel_357 _cond:
    case 0n _:
      preflight_video_layers.while_exit_358(i, scene, root_fd)
    case 1n+_ False{}:
      preflight_video_layers.while_exit_358(i, scene, root_fd)
    case 1n+_fuel_357 True{}:
      +l = P.List.get_or(DslLayer, DslScene.get_layers(scene), U32.to_nat(P.U64.to_u32(i)), {DslLayer{{DslKind.Bg{} : DslKind}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, P.I32>}} : DslLayer})
      preflight_video_layers.match_359(DslLayer.get_kind(l), scene, l, root_fd, i, _fuel_357)

def preflight_video_layers(+scene: DslScene, +root_fd: U32) -> U32:
  +i = {P.U64{0, 0} : P.U64}
  preflight_video_layers.while_357(U32.to_nat(65536), P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, root_fd)

def preflight_audio_files.while_exit_362(+j: P.U64, +scene: DslScene, +root_fd: U32) -> U32:
  {0 : U32}

@unsafe def preflight_audio_files.if_363(cond: Bool, +rc: U32, +j: P.U64, +scene: DslScene, +_fuel_361: Nat, +root_fd: U32) -> U32:
  match cond:
    case True{}:
      rc
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      preflight_audio_files.while_361(_fuel_361, P.U64.is_lt(j, DslScene.get_audio_file_count(scene)), j, scene, root_fd)

@unsafe def preflight_audio_files.while_361(_fuel_361: Nat, _cond: Bool, +j: P.U64, +scene: DslScene, +root_fd: U32) -> U32:
  match _fuel_361 _cond:
    case 0n _:
      preflight_audio_files.while_exit_362(j, scene, root_fd)
    case 1n+_ False{}:
      preflight_audio_files.while_exit_362(j, scene, root_fd)
    case 1n+_fuel_361 True{}:
      +af = P.List.get_or(DslAudioFile, DslScene.get_audio_files(scene), U32.to_nat(P.U64.to_u32(j)), {DslAudioFile{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : DslAudioFile})
      +rc = check_asset_regular(root_fd, pool_slice(scene, DslAudioFile.get_str_off(af), DslAudioFile.get_str_len(af)), DslAudioFile.get_line_no(af))
      preflight_audio_files.if_363(U32.is_ne(rc, {0 : U32}), rc, j, scene, _fuel_361, root_fd)

def preflight_audio_files(+scene: DslScene, +root_fd: U32) -> U32:
  +j = {P.U64{0, 0} : P.U64}
  preflight_audio_files.while_361(U32.to_nat(65536), P.U64.is_lt(j, DslScene.get_audio_file_count(scene)), j, scene, root_fd)

def preflight_assets.if_365(cond: Bool, +r2: U32, +scene: DslScene, +root_fd: U32) -> U32:
  match cond:
    case True{}:
      r2
    case False{}:
      preflight_audio_files(scene, root_fd)

def preflight_assets.if_364(cond: Bool, +r1: U32, +scene: DslScene, +root_fd: U32) -> U32:
  match cond:
    case True{}:
      r1
    case False{}:
      +r2 = preflight_video_layers(scene, root_fd)
      preflight_assets.if_365(U32.is_ne(r2, {0 : U32}), r2, scene, root_fd)

def preflight_assets(+scene: DslScene, +root_fd: U32) -> U32:
  +r1 = preflight_static_layers(scene, root_fd)
  preflight_assets.if_364(U32.is_ne(r1, {0 : U32}), r1, scene, root_fd)

def mix_dsl_audio_files.while_exit_367(+j: P.U64, +scene: DslScene, +frame: U32, +base: P.U64, +env: RenderEnv, +pcm_frame: List<&2, P.I32>) -> Bool:
  {True{} : Bool}

@unsafe def mix_dsl_audio_files.if_369(cond: Bool, +af: DslAudioFile, +env: RenderEnv, +idx: P.U64, +frame: U32, +scene: DslScene, +pcm_frame: List<&2, P.I32>, +j: P.U64, +_fuel_366: Nat, +base: P.U64) -> Bool:
  match cond:
    case True{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{83 : U32}, Con{{83 : U32}, Con{{69 : U32}, Con{{84 : U32}, Con{{95 : U32}, Con{{79 : U32}, Con{{80 : U32}, Con{{69 : U32}, Con{{78 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}, DslAudioFile.get_line_no(af), {1 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      {False{} : Bool}
    case False{}:
      +data = raw_bytes(P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}))
      +_ = C_remotion_media_wav.mix_wav_frame(data, DslAudioFile.get_start_frame(af), DslAudioFile.get_duration_frames(af), DslAudioFile.get_trim_frames(af), DslAudioFile.get_volume_pct(af), DslAudioFile.get_pan_pct(af), frame, DslScene.get_fps(scene), AUDIO_SAMPLE_RATE(), pcm_frame)
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      mix_dsl_audio_files.while_366(_fuel_366, P.U64.is_lt(j, DslScene.get_audio_file_count(scene)), j, scene, frame, base, env, pcm_frame)

@unsafe def mix_dsl_audio_files.if_368(cond: Bool, +base: P.U64, +j: P.U64, +scene: DslScene, +af: DslAudioFile, +env: RenderEnv, +frame: U32, +pcm_frame: List<&2, P.I32>, +_fuel_366: Nat) -> Bool:
  match cond:
    case True{}:
      +idx = P.U64.add(base, j)
      +path = pool_slice(scene, DslAudioFile.get_str_off(af), DslAudioFile.get_str_len(af))
      +ok = load_path_slot(path, DslAudioFile.get_str_off(af), DslAudioFile.get_str_len(af), {0 : U32}, RenderEnv.get_root_fd(env), RenderEnv.get_arena(env), P.List.get_or(FileCacheSlot, RenderEnv.get_slots(env), U32.to_nat(P.U64.to_u32(idx)), {FileCacheSlot{{0 : U32}, {0 : U32}, {0 : U32}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {C_stage0_std_arena.AllocBuf{{P.U64{0, 0} : P.U64}, {P.U64{0, 0} : P.U64}} : C_stage0_std_arena.AllocBuf}, {P.U64{0, 0} : P.U64}, {0 : U32}, {0 : U32}, {False{} : Bool}, {False{} : Bool}, {False{} : Bool}} : FileCacheSlot}))
      mix_dsl_audio_files.if_369(Bool.not(ok), af, env, idx, frame, scene, pcm_frame, j, _fuel_366, base)
    case False{}:
      +j = P.U64.add(j, {P.U64{0, 1} : P.U64})
      mix_dsl_audio_files.while_366(_fuel_366, P.U64.is_lt(j, DslScene.get_audio_file_count(scene)), j, scene, frame, base, env, pcm_frame)

@unsafe def mix_dsl_audio_files.while_366(_fuel_366: Nat, _cond: Bool, +j: P.U64, +scene: DslScene, +frame: U32, +base: P.U64, +env: RenderEnv, +pcm_frame: List<&2, P.I32>) -> Bool:
  match _fuel_366 _cond:
    case 0n _:
      mix_dsl_audio_files.while_exit_367(j, scene, frame, base, env, pcm_frame)
    case 1n+_ False{}:
      mix_dsl_audio_files.while_exit_367(j, scene, frame, base, env, pcm_frame)
    case 1n+_fuel_366 True{}:
      +af = P.List.get_or(DslAudioFile, DslScene.get_audio_files(scene), U32.to_nat(P.U64.to_u32(j)), {DslAudioFile{{0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}} : DslAudioFile})
      +active = (U32.is_ge(frame, DslAudioFile.get_start_frame(af)) && (U32.is_eq(DslAudioFile.get_duration_frames(af), {0 : U32}) || U32.is_lt((frame - DslAudioFile.get_start_frame(af) : U32), DslAudioFile.get_duration_frames(af))))
      mix_dsl_audio_files.if_368(active, base, j, scene, af, env, frame, pcm_frame, _fuel_366)

def mix_dsl_audio_files(+scene: DslScene, +frame: U32, +pcm_frame: List<&2, P.I32>, +env: RenderEnv) -> Bool:
  +base = P.U64.from_u32(P.List.len_u32(DslLayer, DslScene.get_layers(scene)))
  +j = {P.U64{0, 0} : P.U64}
  mix_dsl_audio_files.while_366(U32.to_nat(65536), P.U64.is_lt(j, DslScene.get_audio_file_count(scene)), j, scene, frame, base, env, pcm_frame)

def run_dsl_audio.if_370(cond: Bool, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      {1470 : U32}
    case False{}:
      (AUDIO_SAMPLE_RATE() / DslScene.get_fps(scene) : U32)

def run_dsl_audio.while_exit_374(+frame: U32, +scene: DslScene, +pcm_ptr: U32, +pcm_items: P.U64, +spf: U32, +env: RenderEnv) -> U32:
  {0 : U32}

def run_dsl_audio.if_375(cond: Bool, +count: P.U64, +max_i16: P.U64) -> P.U64:
  match cond:
    case True{}:
      count
    case False{}:
      max_i16

@unsafe def run_dsl_audio.if_378(cond: Bool, +frame: U32, +scene: DslScene, +_fuel_373: Nat, +pcm_ptr: U32, +pcm_items: P.U64, +spf: U32, +env: RenderEnv) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      +frame = (frame + {1 : U32} : U32)
      run_dsl_audio.while_373(_fuel_373, U32.is_lt(frame, DslScene.get_duration(scene)), frame, scene, pcm_ptr, pcm_items, spf, env)

def run_dsl_audio.if_377(cond: Bool, +pcm: List<&2, U32>, +clamped: P.U64, +frame: U32, +scene: DslScene, +_fuel_373: Nat, +pcm_ptr: U32, +pcm_items: P.U64, +spf: U32, +env: RenderEnv) -> U32:
  match cond:
    case True{}:
      {5 : U32}
    case False{}:
      run_dsl_audio.if_378(Bool.not(M_io.write_pcm_i16({Nil{} : List<&2, P.I32>})), frame, scene, _fuel_373, pcm_ptr, pcm_items, spf, env)

@unsafe def run_dsl_audio.if_380(cond: Bool, +frame: U32, +scene: DslScene, +_fuel_373: Nat, +pcm_ptr: U32, +pcm_items: P.U64, +spf: U32, +env: RenderEnv) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      +frame = (frame + {1 : U32} : U32)
      run_dsl_audio.while_373(_fuel_373, U32.is_lt(frame, DslScene.get_duration(scene)), frame, scene, pcm_ptr, pcm_items, spf, env)

def run_dsl_audio.if_379(cond: Bool, +pcm: List<&2, U32>, +clamped: P.U64, +frame: U32, +scene: DslScene, +_fuel_373: Nat, +pcm_ptr: U32, +pcm_items: P.U64, +spf: U32, +env: RenderEnv) -> U32:
  match cond:
    case True{}:
      {5 : U32}
    case False{}:
      run_dsl_audio.if_380(Bool.not(M_io.write_pcm_i16({Nil{} : List<&2, P.I32>})), frame, scene, _fuel_373, pcm_ptr, pcm_items, spf, env)

def run_dsl_audio.if_376(cond: Bool, +frame: U32, +scene: DslScene, +pcm: List<&2, U32>, +clamped: P.U64, +env: RenderEnv, +_fuel_373: Nat, +pcm_ptr: U32, +pcm_items: P.U64, +spf: U32) -> U32:
  match cond:
    case True{}:
      _ = C_remotion_fx_cinema_audio.render_cinema_score_frame((frame - DslScene.get_score_start(scene) : U32), DslScene.get_fps(scene), AUDIO_SAMPLE_RATE(), DslScene.get_score_bpm(scene), DslScene.get_score_vol_pct(scene), {Nil{} : List<&2, P.I32>})
      run_dsl_audio.if_377((P.U64.is_gt(DslScene.get_audio_file_count(scene), {P.U64{0, 0} : P.U64}) && Bool.not(mix_dsl_audio_files(scene, frame, {Nil{} : List<&2, P.I32>}, env))), pcm, clamped, frame, scene, _fuel_373, pcm_ptr, pcm_items, spf, env)
    case False{}:
      run_dsl_audio.if_379((P.U64.is_gt(DslScene.get_audio_file_count(scene), {P.U64{0, 0} : P.U64}) && Bool.not(mix_dsl_audio_files(scene, frame, {Nil{} : List<&2, P.I32>}, env))), pcm, clamped, frame, scene, _fuel_373, pcm_ptr, pcm_items, spf, env)

@unsafe def run_dsl_audio.while_373(_fuel_373: Nat, _cond: Bool, +frame: U32, +scene: DslScene, +pcm_ptr: U32, +pcm_items: P.U64, +spf: U32, +env: RenderEnv) -> U32:
  match _fuel_373 _cond:
    case 0n _:
      run_dsl_audio.while_exit_374(frame, scene, pcm_ptr, pcm_items, spf, env)
    case 1n+_ False{}:
      run_dsl_audio.while_exit_374(frame, scene, pcm_ptr, pcm_items, spf, env)
    case 1n+_fuel_373 True{}:
      +pcm = C_stage0_std_arena.view_mut(pcm_ptr, pcm_items)
      +count = C_remotion_render_audio.render_audio_frame(frame, DslScene.get_fps(scene), AUDIO_SAMPLE_RATE(), P.Tup2.get_0(List<&2, C_remotion_render_audio.AudioClip>, List<&2, C_remotion_render_audio.AudioClip>, P.List.split_at(C_remotion_render_audio.AudioClip, DslScene.get_audio(scene), P.U64.to_u32(DslScene.get_audio_count(scene)))), {Nil{} : List<&2, P.I32>})
      +max_i16 = P.U64.mul(P.U64.add(P.U64.from_u32(spf), {P.U64{0, 8} : P.U64}), {P.U64{0, 2} : P.U64})
      +clamped = run_dsl_audio.if_375(P.U64.is_le(count, max_i16), count, max_i16)
      run_dsl_audio.if_376(((DslScene.get_score_enabled(scene) && U32.is_ge(frame, DslScene.get_score_start(scene))) && (U32.is_eq(DslScene.get_score_dur(scene), {0 : U32}) || U32.is_lt((frame - DslScene.get_score_start(scene) : U32), DslScene.get_score_dur(scene)))), frame, scene, pcm, clamped, env, _fuel_373, pcm_ptr, pcm_items, spf)

def run_dsl_audio.if_372(cond: Bool, +scene: DslScene, +pcm_ptr: U32, +pcm_items: P.U64, +spf: U32, +env: RenderEnv) -> U32:
  match cond:
    case True{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{69 : U32}, Con{{78 : U32}, Con{{65 : U32}, Con{{95 : U32}, Con{{79 : U32}, Con{{79 : U32}, Con{{77 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      {6 : U32}
    case False{}:
      +frame = {0 : U32}
      run_dsl_audio.while_373(U32.to_nat(65536), U32.is_lt(frame, DslScene.get_duration(scene)), frame, scene, pcm_ptr, pcm_items, spf, env)

def run_dsl_audio.if_371(cond: Bool, +spf: U32, +env: RenderEnv, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      +pcm_items = P.U64.mul(P.U64.add(P.U64.from_u32(spf), {P.U64{0, 8} : P.U64}), {P.U64{0, 2} : P.U64})
      +pcm_ptr = C_stage0_std_arena.PageArena.alloc_typed(RenderEnv.get_arena(env), pcm_items)
      run_dsl_audio.if_372({False{} : Bool}, scene, pcm_ptr, pcm_items, spf, env)

def run_dsl_audio(+scene: DslScene, +env: RenderEnv) -> U32:
  +spf = run_dsl_audio.if_370(U32.is_eq(DslScene.get_fps(scene), {0 : U32}), scene)
  +total_sf = P.U64.mul(P.U64.from_u32(DslScene.get_duration(scene)), P.U64.from_u32(spf))
  run_dsl_audio.if_371(Bool.not(M_io.write_wav_header_u64(AUDIO_SAMPLE_RATE(), {2 : U32}, total_sf)), spf, env, scene)

def max_star_points.while_exit_382(+i: P.U64, +scene: DslScene, +m: P.U64) -> P.U64:
  m

@unsafe def max_star_points.if_384(cond: Bool, +m: P.U64, +l: DslLayer, +i: P.U64, +scene: DslScene, +_fuel_381: Nat) -> P.U64:
  match cond:
    case True{}:
      +m = P.I64.to_u64(P.I64.from_i32(P.List.get_i32(DslLayer.get_p(l), {4 : U32})))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      max_star_points.while_381(_fuel_381, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, m)
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      max_star_points.while_381(_fuel_381, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, m)

@unsafe def max_star_points.match_383(+scrut: DslKind, +l: DslLayer, +m: P.U64, +i: P.U64, +scene: DslScene, +_fuel_381: Nat) -> P.U64:
  match scrut:
    case DslKind.Star{}:
      max_star_points.if_384((P.I32.is_gt(P.List.get_i32(DslLayer.get_p(l), {4 : U32}), P.I32.from_u32(P.U64.to_u32(m))) && P.I32.is_gt(P.List.get_i32(DslLayer.get_p(l), {4 : U32}), P.I32.from_u32(0))), m, l, i, scene, _fuel_381)
    case _:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      max_star_points.while_381(_fuel_381, P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, m)

@unsafe def max_star_points.while_381(_fuel_381: Nat, _cond: Bool, +i: P.U64, +scene: DslScene, +m: P.U64) -> P.U64:
  match _fuel_381 _cond:
    case 0n _:
      max_star_points.while_exit_382(i, scene, m)
    case 1n+_ False{}:
      max_star_points.while_exit_382(i, scene, m)
    case 1n+_fuel_381 True{}:
      +l = P.List.get_or(DslLayer, DslScene.get_layers(scene), U32.to_nat(P.U64.to_u32(i)), {DslLayer{{DslKind.Bg{} : DslKind}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}, {Nil{} : List<&2, P.I32>}} : DslLayer})
      max_star_points.match_383(DslLayer.get_kind(l), l, m, i, scene, _fuel_381)

def max_star_points(+scene: DslScene) -> P.U64:
  +m = {P.U64{0, 8} : P.U64}
  +i = {P.U64{0, 0} : P.U64}
  max_star_points.while_381(U32.to_nat(65536), P.U64.is_lt(i, DslScene.get_layer_count(scene)), i, scene, m)

def build_render_env.if_388(cond: Bool, +cw: P.U64, +ch: P.U64) -> P.U64:
  match cond:
    case True{}:
      cw
    case False{}:
      ch

def build_render_env.if_389(cond: Bool, +arena: C_stage0_std_arena.PageArena, +slots: List<&2, U32>, +root_fd: U32, +blur: C_stage0_std_arena.AllocBuf, +star: C_stage0_std_arena.AllocBuf, +proj: C_stage0_std_arena.AllocBuf) -> Maybe<&2, RenderEnv>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, RenderEnv>}
    case False{}:
      {Some{{RenderEnv{arena, {Nil{} : List<&2, FileCacheSlot>}, root_fd, blur, star, proj} : RenderEnv}} : Maybe<&2, RenderEnv>}

def build_render_env.while_exit_387(+k: P.U64, +slots: List<&2, U32>, +scene: DslScene, +arena: C_stage0_std_arena.PageArena, +root_fd: U32) -> Maybe<&2, RenderEnv>:
  +cw = P.U64.from_u32(DslScene.get_width(scene))
  +ch = P.U64.from_u32(DslScene.get_height(scene))
  +max_dim = build_render_env.if_388(P.U64.is_gt(cw, ch), cw, ch)
  +blur = C_stage0_std_arena.PageArena.alloc_bytes(arena, P.U64.add(P.U64.mul(max_dim, {P.U64{0, 4} : P.U64}), {P.U64{0, 64} : P.U64}))
  +star_pts = max_star_points(scene)
  +star = C_stage0_std_arena.PageArena.alloc_bytes(arena, P.U64.add(P.U64.mul(star_pts, {P.U64{0, 24} : P.U64}), {P.U64{0, 256} : P.U64}))
  +proj = C_stage0_std_arena.PageArena.alloc_bytes(arena, PROJ_BUF_BYTES())
  build_render_env.if_389(((P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(blur), {P.U64{0, 0} : P.U64}) || P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(star), {P.U64{0, 0} : P.U64})) || P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(proj), {P.U64{0, 0} : P.U64})), arena, slots, root_fd, blur, star, proj)

def build_render_env.while_386(_fuel_386: Nat, _cond: Bool, +k: P.U64, +slots: List<&2, U32>, +scene: DslScene, +arena: C_stage0_std_arena.PageArena, +root_fd: U32) -> Maybe<&2, RenderEnv>:
  match _fuel_386 _cond:
    case 0n _:
      build_render_env.while_exit_387(k, slots, scene, arena, root_fd)
    case 1n+_ False{}:
      build_render_env.while_exit_387(k, slots, scene, arena, root_fd)
    case 1n+_fuel_386 True{}:
      +k = P.U64.add(k, {P.U64{0, 1} : P.U64})
      build_render_env.while_386(_fuel_386, P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(U32, slots))), k, slots, scene, arena, root_fd)

def build_render_env.if_385(cond: Bool, +sp: U32, +slot_total: P.U64, +scene: DslScene, +arena: C_stage0_std_arena.PageArena, +root_fd: U32) -> Maybe<&2, RenderEnv>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, RenderEnv>}
    case False{}:
      +slots = C_stage0_std_arena.view_mut(sp, slot_total)
      +k = {P.U64{0, 0} : P.U64}
      build_render_env.while_386(U32.to_nat(65536), P.U64.is_lt(k, P.U64.from_u32(P.List.len_u32(U32, slots))), k, slots, scene, arena, root_fd)

def build_render_env(+arena: C_stage0_std_arena.PageArena, +scene: DslScene, +root_fd: U32) -> Maybe<&2, RenderEnv>:
  +max_lines = P.U64.from_u32(P.List.len_u32(DslLayer, DslScene.get_layers(scene)))
  +slot_total = P.U64.add(P.U64.mul({P.U64{0, 2} : P.U64}, max_lines), {P.U64{0, 16} : P.U64})
  +sp = C_stage0_std_arena.PageArena.alloc_typed(arena, slot_total)
  build_render_env.if_385({False{} : Bool}, sp, slot_total, scene, arena, root_fd)

def render_dsl_video.if_390(cond: Bool, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      DslScene.get_render_start(scene)
    case False{}:
      {0 : U32}

def render_dsl_video.if_391(cond: Bool, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      DslScene.get_render_end(scene)
    case False{}:
      DslScene.get_duration(scene)

def render_dsl_video.if_392(cond: Bool, +scene: DslScene, +req_start: U32) -> U32:
  match cond:
    case True{}:
      DslScene.get_duration(scene)
    case False{}:
      req_start

def render_dsl_video.if_393(cond: Bool, +scene: DslScene, +req_end: U32) -> U32:
  match cond:
    case True{}:
      DslScene.get_duration(scene)
    case False{}:
      req_end

def render_dsl_video.if_394(cond: Bool, +start: U32, +end_raw: U32) -> U32:
  match cond:
    case True{}:
      start
    case False{}:
      end_raw

def render_dsl_video.while_exit_397(+frame: U32, +end: U32, +outb: C_stage0_std_arena.AllocBuf, +frame_bytes: P.U64, +scene: DslScene, +env: RenderEnv, +raw_mode: Bool) -> U32:
  {0 : U32}

def render_dsl_video.if_399(cond: Bool, +px: List<&2, U32>, +scene: DslScene) -> Bool:
  match cond:
    case True{}:
      M_io.write_all(M_io.STDOUT_FD(), px)
    case False{}:
      M_io.write_ppm_frame(DslScene.get_width(scene), DslScene.get_height(scene), px)

@unsafe def render_dsl_video.if_400(cond: Bool, +frame: U32, +end: U32, +_fuel_396: Nat, +outb: C_stage0_std_arena.AllocBuf, +frame_bytes: P.U64, +scene: DslScene, +env: RenderEnv, +raw_mode: Bool) -> U32:
  match cond:
    case True{}:
      {1 : U32}
    case False{}:
      +frame = (frame + {1 : U32} : U32)
      render_dsl_video.while_396(_fuel_396, U32.is_lt(frame, end), frame, end, outb, frame_bytes, scene, env, raw_mode)

def render_dsl_video.if_398(cond: Bool, +frame: U32, +raw_mode: Bool, +px: List<&2, U32>, +scene: DslScene, +end: U32, +_fuel_396: Nat, +outb: C_stage0_std_arena.AllocBuf, +frame_bytes: P.U64, +env: RenderEnv) -> U32:
  match cond:
    case True{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{83 : U32}, Con{{83 : U32}, Con{{69 : U32}, Con{{84 : U32}, Con{{95 : U32}, Con{{79 : U32}, Con{{80 : U32}, Con{{69 : U32}, Con{{78 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}, frame, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      {5 : U32}
    case False{}:
      +ok = render_dsl_video.if_399(raw_mode, px, scene)
      render_dsl_video.if_400(Bool.not(ok), frame, end, _fuel_396, outb, frame_bytes, scene, env, raw_mode)

@unsafe def render_dsl_video.while_396(_fuel_396: Nat, _cond: Bool, +frame: U32, +end: U32, +outb: C_stage0_std_arena.AllocBuf, +frame_bytes: P.U64, +scene: DslScene, +env: RenderEnv, +raw_mode: Bool) -> U32:
  match _fuel_396 _cond:
    case 0n _:
      render_dsl_video.while_exit_397(frame, end, outb, frame_bytes, scene, env, raw_mode)
    case 1n+_ False{}:
      render_dsl_video.while_exit_397(frame, end, outb, frame_bytes, scene, env, raw_mode)
    case 1n+_fuel_396 True{}:
      +full = C_stage0_std_arena.byte_slice(outb)
      +px = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, full, P.U64.to_u32(frame_bytes)))
      render_dsl_video.if_398(Bool.not(render_dsl_frame(scene, frame, px, env)), frame, raw_mode, px, scene, end, _fuel_396, outb, frame_bytes, env)

def render_dsl_video.if_395(cond: Bool, +start: U32, +end: U32, +outb: C_stage0_std_arena.AllocBuf, +frame_bytes: P.U64, +scene: DslScene, +env: RenderEnv, +raw_mode: Bool) -> U32:
  match cond:
    case True{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{69 : U32}, Con{{78 : U32}, Con{{65 : U32}, Con{{95 : U32}, Con{{79 : U32}, Con{{79 : U32}, Con{{77 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      {6 : U32}
    case False{}:
      +frame = start
      render_dsl_video.while_396(U32.to_nat(65536), U32.is_lt(frame, end), frame, end, outb, frame_bytes, scene, env, raw_mode)

def render_dsl_video(+scene: DslScene, +raw_mode: Bool, +env: RenderEnv) -> U32:
  +req_start = render_dsl_video.if_390(DslScene.get_has_range(scene), scene)
  +req_end = render_dsl_video.if_391(DslScene.get_has_range(scene), scene)
  +start = render_dsl_video.if_392(U32.is_gt(req_start, DslScene.get_duration(scene)), scene, req_start)
  +end_raw = render_dsl_video.if_393(U32.is_gt(req_end, DslScene.get_duration(scene)), scene, req_end)
  +end = render_dsl_video.if_394(U32.is_lt(end_raw, start), start, end_raw)
  +frame_bytes = P.U64.mul(P.U64.mul(P.U64.from_u32(DslScene.get_width(scene)), P.U64.from_u32(DslScene.get_height(scene))), {P.U64{0, 3} : P.U64})
  +outb = C_stage0_std_arena.PageArena.alloc_bytes(RenderEnv.get_arena(env), frame_bytes)
  render_dsl_video.if_395(P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(outb), {P.U64{0, 0} : P.U64}), start, end, outb, frame_bytes, scene, env, raw_mode)

def close_and_ret(+root_fd: U32, +arena: C_stage0_std_arena.PageArena, +rc: U32) -> U32:
  _ = C_stage0_std_fs.close_file(root_fd)
  _ = C_stage0_std_arena.PageArena.free(arena)
  rc

def close_and_ret_two(+root_fd: U32, +parse_arena: C_stage0_std_arena.PageArena, +env_arena: C_stage0_std_arena.PageArena, +rc: U32) -> U32:
  _ = C_stage0_std_fs.close_file(root_fd)
  _ = C_stage0_std_arena.PageArena.free(env_arena)
  _ = C_stage0_std_arena.PageArena.free(parse_arena)
  rc

def run_dsl.match_406(+scrut: DslOutputMode, +scene: DslScene, +env: RenderEnv) -> U32:
  match scrut:
    case DslOutputMode.Audio{}:
      run_dsl_audio(scene, env)
    case DslOutputMode.Raw{}:
      render_dsl_video(scene, {True{} : Bool}, env)
    case DslOutputMode.Ppm{}:
      render_dsl_video(scene, {False{} : Bool}, env)

def run_dsl.match_405(+scrut: Maybe<&2, RenderEnv>, +scene: DslScene, +root_fd: U32, +parse_arena: C_stage0_std_arena.PageArena, +env_arena: C_stage0_std_arena.PageArena) -> U32:
  match scrut:
    case Some{+e}:
      +env = e
      run_dsl.match_406(DslScene.get_output_mode(scene), scene, env)
    case None{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{69 : U32}, Con{{78 : U32}, Con{{65 : U32}, Con{{95 : U32}, Con{{79 : U32}, Con{{79 : U32}, Con{{77 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      close_and_ret_two(root_fd, parse_arena, env_arena, {6 : U32})

def run_dsl.if_404(cond: Bool, +root_fd: U32, +parse_arena: C_stage0_std_arena.PageArena, +env_arena: C_stage0_std_arena.PageArena, +pre: U32, +scene: DslScene) -> U32:
  match cond:
    case True{}:
      close_and_ret_two(root_fd, parse_arena, env_arena, pre)
    case False{}:
      run_dsl.match_405(build_render_env(env_arena, scene, root_fd), scene, root_fd, parse_arena, env_arena)

def run_dsl.if_403(cond: Bool, +scene: DslScene, +root_fd: U32, +parse_arena: C_stage0_std_arena.PageArena, +env_arena: C_stage0_std_arena.PageArena) -> U32:
  match cond:
    case True{}:
      _ = emit_parse_issues(scene)
      close_and_ret_two(root_fd, parse_arena, env_arena, {3 : U32})
    case False{}:
      +pre = preflight_assets(scene, root_fd)
      run_dsl.if_404(U32.is_ne(pre, {0 : U32}), root_fd, parse_arena, env_arena, pre, scene)

def run_dsl.match_402(+scrut: Maybe<&2, DslScene>, +root_fd: U32, +parse_arena: C_stage0_std_arena.PageArena, +env_arena: C_stage0_std_arena.PageArena) -> U32:
  match scrut:
    case Some{+s}:
      +scene = s
      run_dsl.if_403(P.U64.is_gt(DslScene.get_error_count(scene), {P.U64{0, 0} : P.U64}), scene, root_fd, parse_arena, env_arena)
    case None{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{82 : U32}, Con{{69 : U32}, Con{{78 : U32}, Con{{65 : U32}, Con{{95 : U32}, Con{{79 : U32}, Con{{79 : U32}, Con{{77 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      close_and_ret_two(root_fd, parse_arena, env_arena, {6 : U32})

def run_dsl.match_401(+scrut: Result<&2, &2, C_stage0_std_io.Errno, U32>, +input: List<&2, U32>, +max_pixels: P.U64) -> U32:
  match scrut:
    case Done{+fd}:
      +root_fd = fd
      +parse_arena = C_stage0_std_arena.PageArena.new()
      +env_arena = C_stage0_std_arena.PageArena.new()
      +rc = run_dsl.match_402(parse_dsl(input, parse_arena, max_pixels), root_fd, parse_arena, env_arena)
      close_and_ret_two(root_fd, parse_arena, env_arena, rc)
    case Fail{+e}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{65 : U32}, Con{{83 : U32}, Con{{83 : U32}, Con{{69 : U32}, Con{{84 : U32}, Con{{95 : U32}, Con{{82 : U32}, Con{{79 : U32}, Con{{79 : U32}, Con{{84 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}, {0 : U32}, {0 : U32}, P.I32.to_u32(C_stage0_std_io.Errno.get_code(e)), {Nil{} : List<&2, U32>})
      {7 : U32}

def run_dsl(+input: List<&2, U32>, +asset_root: List<&2, U32>, +max_pixels: P.U64) -> U32:
  run_dsl.match_401(C_stage0_std_fs.open_asset_root(asset_root), input, max_pixels)
