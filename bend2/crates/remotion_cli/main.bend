import Base
import ../../rt/prim.bend as P
import ./dsl.bend as M_dsl
import ./props.bend as M_props
import ../remotion_3d/meshes.bend as C_remotion_3d_meshes
import ../remotion_3d/math3d.bend as C_remotion_3d_math3d
import ../remotion_animate/easing.bend as C_remotion_animate_easing
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ../remotion_animate/spring.bend as C_remotion_animate_spring
import ../remotion_animate/interpolate.bend as C_remotion_animate_interpolate
import ../remotion_animate/trig.bend as C_remotion_animate_trig
import ../remotion_core/config.bend as C_remotion_core_config
import ../remotion_core/sequence.bend as C_remotion_core_sequence
import ../remotion_core/random.bend as C_remotion_core_random
import ../remotion_core/layout.bend as C_remotion_core_layout
import ../remotion_fx/luts.bend as C_remotion_fx_luts
import ../remotion_fx/leaks.bend as C_remotion_fx_leaks
import ../remotion_fx/noise.bend as C_remotion_fx_noise
import ../remotion_fx/path_fill.bend as C_remotion_fx_path_fill
import ../remotion_fx/vfont.bend as C_remotion_fx_vfont
import ../remotion_fx/motion_blur.bend as C_remotion_fx_motion_blur
import ../remotion_media/video.bend as C_remotion_media_video
import ../remotion_media/qoi.bend as C_remotion_media_qoi
import ../remotion_media/bmp.bend as C_remotion_media_bmp
import ../remotion_media/wav.bend as C_remotion_media_wav
import ../remotion_render/color.bend as C_remotion_render_color
import ../remotion_render/canvas.bend as C_remotion_render_canvas
import ../remotion_render/captions.bend as C_remotion_render_captions
import ../remotion_render/paths.bend as C_remotion_render_paths
import ../remotion_render/filters.bend as C_remotion_render_filters
import ../remotion_render/text.bend as C_remotion_render_text
import ../remotion_render/audio.bend as C_remotion_render_audio
import ../remotion_render/media.bend as C_remotion_render_media
import ./scenes.bend as M_scenes
import ../stage0_std/arena.bend as C_stage0_std_arena
import ../stage0_std/sys.bend as C_stage0_std_sys
import ./io.bend as M_io
import ../stage0_std/env.bend as C_stage0_std_env
import ../stage0_std/fs.bend as C_stage0_std_fs
import ../stage0_std/io.bend as C_stage0_std_io

type CliOpts is Data:
  CliOpts{self_test_only: Bool, help: Bool, asset_root: List<&2, U32>, asset_root_len: P.U64, input_path: List<&2, U32>, input_path_len: P.U64, max_pixels: P.U64}

def CliOpts.get_self_test_only(s: CliOpts) -> Bool:
  match s:
    case CliOpts{self_test_only, _, _, _, _, _, _}:
      self_test_only

def CliOpts.get_help(s: CliOpts) -> Bool:
  match s:
    case CliOpts{_, help, _, _, _, _, _}:
      help

def CliOpts.get_asset_root(s: CliOpts) -> List<&2, U32>:
  match s:
    case CliOpts{_, _, asset_root, _, _, _, _}:
      asset_root

def CliOpts.get_asset_root_len(s: CliOpts) -> P.U64:
  match s:
    case CliOpts{_, _, _, asset_root_len, _, _, _}:
      asset_root_len

def CliOpts.get_input_path(s: CliOpts) -> List<&2, U32>:
  match s:
    case CliOpts{_, _, _, _, input_path, _, _}:
      input_path

def CliOpts.get_input_path_len(s: CliOpts) -> P.U64:
  match s:
    case CliOpts{_, _, _, _, _, input_path_len, _}:
      input_path_len

def CliOpts.get_max_pixels(s: CliOpts) -> P.U64:
  match s:
    case CliOpts{_, _, _, _, _, _, max_pixels}:
      max_pixels

def CliOpts.defaults() -> CliOpts:
  {CliOpts{{False{} : Bool}, {False{} : Bool}, P.List.repeat(U32, {4096 : U32}, {0 : U32}), {P.U64{0, 0} : P.U64}, P.List.repeat(U32, {4096 : U32}, {0 : U32}), {P.U64{0, 0} : P.U64}, M_dsl.DEFAULT_MAX_PIXELS()} : CliOpts}

def CliOpts.asset_root_slice(+self: CliOpts) -> List<&2, U32>:
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, CliOpts.get_asset_root(self), P.U64.to_u32(CliOpts.get_asset_root_len(self))))

def CliOpts.input_path_slice(+self: CliOpts) -> List<&2, U32>:
  P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, CliOpts.get_input_path(self), P.U64.to_u32(CliOpts.get_input_path_len(self))))

def bytes_eq.while_exit_3(+i: P.U64, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def bytes_eq.if_4(cond: Bool, +i: P.U64, +a: List<&2, U32>, +_fuel_2: Nat, +b: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      bytes_eq.while_2(_fuel_2, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, a))), i, a, b)

@unsafe def bytes_eq.while_2(_fuel_2: Nat, _cond: Bool, +i: P.U64, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  match _fuel_2 _cond:
    case 0n _:
      bytes_eq.while_exit_3(i, a, b)
    case 1n+_ False{}:
      bytes_eq.while_exit_3(i, a, b)
    case 1n+_fuel_2 True{}:
      bytes_eq.if_4(U32.is_ne(P.List.get_u32(a, P.U64.to_u32(i)), P.List.get_u32(b, P.U64.to_u32(i))), i, a, _fuel_2, b)

def bytes_eq.if_1(cond: Bool, +a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +i = {P.U64{0, 0} : P.U64}
      bytes_eq.while_2(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, a))), i, a, b)

def bytes_eq(+a: List<&2, U32>, +b: List<&2, U32>) -> Bool:
  bytes_eq.if_1(P.U64.is_ne(P.U64.from_u32(P.List.len_u32(U32, a)), P.U64.from_u32(P.List.len_u32(U32, b))), a, b)

def prefix_eq.if_5(cond: Bool, +a: List<&2, U32>, +p: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      bytes_eq(P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, a, P.U64.to_u32(P.U64.from_u32(P.List.len_u32(U32, p))))), p)

def prefix_eq(+a: List<&2, U32>, +p: List<&2, U32>) -> Bool:
  prefix_eq.if_5(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, a)), P.U64.from_u32(P.List.len_u32(U32, p))), a, p)

def copy_slice.if_6(cond: Bool, +src: List<&2, U32>, +dst: List<&2, U32>) -> P.U64:
  match cond:
    case True{}:
      P.U64.from_u32(P.List.len_u32(U32, src))
    case False{}:
      P.U64.from_u32(P.List.len_u32(U32, dst))

def copy_slice.while_exit_8(+i: P.U64, +n: P.U64, +dst: List<&2, U32>, +src: List<&2, U32>) -> P.U64:
  n

def copy_slice.while_7(_fuel_7: Nat, _cond: Bool, +i: P.U64, +n: P.U64, +dst: List<&2, U32>, +src: List<&2, U32>) -> P.U64:
  match _fuel_7 _cond:
    case 0n _:
      copy_slice.while_exit_8(i, n, dst, src)
    case 1n+_ False{}:
      copy_slice.while_exit_8(i, n, dst, src)
    case 1n+_fuel_7 True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(src, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_slice.while_7(_fuel_7, P.U64.is_lt(i, n), i, n, dst, src)

def copy_slice(+dst: List<&2, U32>, +src: List<&2, U32>) -> P.U64:
  +n = copy_slice.if_6(P.U64.is_lt(P.U64.from_u32(P.List.len_u32(U32, src)), P.U64.from_u32(P.List.len_u32(U32, dst))), src, dst)
  +i = {P.U64{0, 0} : P.U64}
  copy_slice.while_7(U32.to_nat(65536), P.U64.is_lt(i, n), i, n, dst, src)

def parse_u64_dec.while_exit_11(+i: P.U64, +b: List<&2, U32>, +v: P.U64) -> Maybe<&2, P.U64>:
  {Some{v} : Maybe<&2, P.U64>}

@unsafe def parse_u64_dec.if_13(cond: Bool, +v: P.U64, +d: P.U64, +i: P.U64, +b: List<&2, U32>, +_fuel_10: Nat) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.U64>}
    case False{}:
      +v = P.U64.add(P.U64.mul(v, {P.U64{0, 10} : P.U64}), d)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_u64_dec.while_10(_fuel_10, P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, b))), i, b, v)

def parse_u64_dec.if_12(cond: Bool, +b: List<&2, U32>, +i: P.U64, +v: P.U64, +_fuel_10: Nat) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.U64>}
    case False{}:
      +d = P.U64.from_u32((P.List.get_u32(b, P.U64.to_u32(i)) - {48 : U32} : U32))
      parse_u64_dec.if_13(P.U64.is_gt(v, {P.U64{429496729, 2576980377} : P.U64}), v, d, i, b, _fuel_10)

@unsafe def parse_u64_dec.while_10(_fuel_10: Nat, _cond: Bool, +i: P.U64, +b: List<&2, U32>, +v: P.U64) -> Maybe<&2, P.U64>:
  match _fuel_10 _cond:
    case 0n _:
      parse_u64_dec.while_exit_11(i, b, v)
    case 1n+_ False{}:
      parse_u64_dec.while_exit_11(i, b, v)
    case 1n+_fuel_10 True{}:
      parse_u64_dec.if_12((U32.is_lt(P.List.get_u32(b, P.U64.to_u32(i)), {48 : U32}) || U32.is_gt(P.List.get_u32(b, P.U64.to_u32(i)), {57 : U32})), b, i, v, _fuel_10)

def parse_u64_dec.if_9(cond: Bool, +b: List<&2, U32>) -> Maybe<&2, P.U64>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, P.U64>}
    case False{}:
      +v = {P.U64{0, 0} : P.U64}
      +i = {P.U64{0, 0} : P.U64}
      parse_u64_dec.while_10(U32.to_nat(65536), P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, b))), i, b, v)

def parse_u64_dec(+b: List<&2, U32>) -> Maybe<&2, P.U64>:
  parse_u64_dec.if_9(P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, b)), {P.U64{0, 0} : P.U64}), b)

def set_arg_value.if_14(cond: Bool, +dst: List<&2, U32>, +val: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      _ = copy_slice(dst, val)
      {True{} : Bool}

def set_arg_value(+dst: List<&2, U32>, +val: List<&2, U32>) -> Bool:
  set_arg_value.if_14((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, val)), {P.U64{0, 0} : P.U64}) || P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, val)), P.U64.from_u32(P.List.len_u32(U32, dst)))), dst, val)

def handle_flag_value.if_16(cond: Bool, +opts: CliOpts, +val: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      {2 : U32}

def handle_flag_value.if_19(cond: Bool, +opts: CliOpts, +v: P.U64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      {2 : U32}

def handle_flag_value.match_18(+scrut: Maybe<&2, P.U64>, +opts: CliOpts) -> U32:
  match scrut:
    case Some{+v}:
      handle_flag_value.if_19(P.U64.is_gt(v, {P.U64{0, 0} : P.U64}), opts, v)
    case _:
      {2 : U32}

def handle_flag_value.if_17(cond: Bool, +val: List<&2, U32>, +opts: CliOpts) -> U32:
  match cond:
    case True{}:
      handle_flag_value.match_18(parse_u64_dec(val), opts)
    case False{}:
      {2 : U32}

def handle_flag_value.if_15(cond: Bool, +opts: CliOpts, +val: List<&2, U32>, +flag: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      handle_flag_value.if_16(set_arg_value(CliOpts.get_asset_root(opts), val), opts, val)
    case False{}:
      handle_flag_value.if_17(bytes_eq(flag, {Con{{45 : U32}, Con{{45 : U32}, Con{{109 : U32}, Con{{97 : U32}, Con{{120 : U32}, Con{{45 : U32}, Con{{112 : U32}, Con{{105 : U32}, Con{{120 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{115 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}} : List<&2, U32>}), val, opts)

def handle_flag_value(+opts: CliOpts, +flag: List<&2, U32>, +val: List<&2, U32>) -> U32:
  handle_flag_value.if_15(bytes_eq(flag, {Con{{45 : U32}, Con{{45 : U32}, Con{{97 : U32}, Con{{115 : U32}, Con{{115 : U32}, Con{{101 : U32}, Con{{116 : U32}, Con{{45 : U32}, Con{{114 : U32}, Con{{111 : U32}, Con{{111 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}} : List<&2, U32>}), opts, val, flag)

def parse_simple_flag.if_24(cond: Bool, +opts: CliOpts, +arg: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      handle_flag_value(opts, {Con{{45 : U32}, Con{{45 : U32}, Con{{109 : U32}, Con{{97 : U32}, Con{{120 : U32}, Con{{45 : U32}, Con{{112 : U32}, Con{{105 : U32}, Con{{120 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{115 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}} : List<&2, U32>}, P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, arg, {13 : U32})))
    case False{}:
      {255 : U32}

def parse_simple_flag.if_23(cond: Bool, +opts: CliOpts, +arg: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      handle_flag_value(opts, {Con{{45 : U32}, Con{{45 : U32}, Con{{97 : U32}, Con{{115 : U32}, Con{{115 : U32}, Con{{101 : U32}, Con{{116 : U32}, Con{{45 : U32}, Con{{114 : U32}, Con{{111 : U32}, Con{{111 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}} : List<&2, U32>}, P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, arg, {13 : U32})))
    case False{}:
      parse_simple_flag.if_24(prefix_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{109 : U32}, Con{{97 : U32}, Con{{120 : U32}, Con{{45 : U32}, Con{{112 : U32}, Con{{105 : U32}, Con{{120 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{115 : U32}, Con{{61 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}), opts, arg)

def parse_simple_flag.if_22(cond: Bool, +arg: List<&2, U32>, +opts: CliOpts) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      parse_simple_flag.if_23(prefix_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{97 : U32}, Con{{115 : U32}, Con{{115 : U32}, Con{{101 : U32}, Con{{116 : U32}, Con{{45 : U32}, Con{{114 : U32}, Con{{111 : U32}, Con{{111 : U32}, Con{{116 : U32}, Con{{61 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}), opts, arg)

def parse_simple_flag.if_21(cond: Bool, +opts: CliOpts, +arg: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      parse_simple_flag.if_22(((bytes_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{106 : U32}, Con{{115 : U32}, Con{{111 : U32}, Con{{110 : U32}, Con{{45 : U32}, Con{{101 : U32}, Con{{114 : U32}, Con{{114 : U32}, Con{{111 : U32}, Con{{114 : U32}, Con{{115 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}) || bytes_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{110 : U32}, Con{{111 : U32}, Con{{45 : U32}, Con{{115 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{102 : U32}, Con{{45 : U32}, Con{{116 : U32}, Con{{101 : U32}, Con{{115 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>})) || bytes_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{115 : U32}, Con{{107 : U32}, Con{{105 : U32}, Con{{112 : U32}, Con{{45 : U32}, Con{{115 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{102 : U32}, Con{{45 : U32}, Con{{116 : U32}, Con{{101 : U32}, Con{{115 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}} : List<&2, U32>})), arg, opts)

def parse_simple_flag.if_20(cond: Bool, +opts: CliOpts, +arg: List<&2, U32>) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      parse_simple_flag.if_21((bytes_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{104 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{112 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}) || bytes_eq(arg, {Con{{45 : U32}, Con{{104 : U32}, {Nil{} : List<&2, U32>}}} : List<&2, U32>})), opts, arg)

def parse_simple_flag(+opts: CliOpts, +arg: List<&2, U32>) -> U32:
  parse_simple_flag.if_20(bytes_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{115 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{102 : U32}, Con{{45 : U32}, Con{{116 : U32}, Con{{101 : U32}, Con{{115 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}} : List<&2, U32>}), opts, arg)

def parse_cli.while_exit_26(+i: P.U64, +argc: P.U64, +opts: CliOpts) -> Result<&2, &2, U32, CliOpts>:
  {Done{opts} : Result<&2, &2, U32, CliOpts>}

@unsafe def parse_cli.if_29(cond: Bool, +rc: U32, +i: P.U64, +_fuel_25: Nat, +argc: P.U64, +opts: CliOpts) -> Result<&2, &2, U32, CliOpts>:
  match cond:
    case True{}:
      {Fail{rc} : Result<&2, &2, U32, CliOpts>}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 2} : P.U64})
      parse_cli.while_25(_fuel_25, P.U64.is_lt(i, argc), i, argc, opts)

def parse_cli.if_28(cond: Bool, +i: P.U64, +opts: CliOpts, +arg: List<&2, U32>, +_fuel_25: Nat, +argc: P.U64) -> Result<&2, &2, U32, CliOpts>:
  match cond:
    case True{}:
      {Fail{{2 : U32}} : Result<&2, &2, U32, CliOpts>}
    case False{}:
      +vb = P.List.repeat(U32, {4096 : U32}, {0 : U32})
      +nn = C_stage0_std_env.argv_copy(P.U64.add(i, {P.U64{0, 1} : P.U64}), vb)
      +rc = handle_flag_value(opts, arg, P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, vb, P.U64.to_u32(nn))))
      parse_cli.if_29(U32.is_ne(rc, {0 : U32}), rc, i, _fuel_25, argc, opts)

@unsafe def parse_cli.if_32(cond: Bool, +opts: CliOpts, +arg: List<&2, U32>, +i: P.U64, +argc: P.U64, +_fuel_25: Nat) -> Result<&2, &2, U32, CliOpts>:
  match cond:
    case True{}:
      {Fail{{2 : U32}} : Result<&2, &2, U32, CliOpts>}
    case False{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_cli.while_25(_fuel_25, P.U64.is_lt(i, argc), i, argc, opts)

def parse_cli.if_31(cond: Bool, +opts: CliOpts, +arg: List<&2, U32>, +i: P.U64, +argc: P.U64, +_fuel_25: Nat) -> Result<&2, &2, U32, CliOpts>:
  match cond:
    case True{}:
      {Fail{{2 : U32}} : Result<&2, &2, U32, CliOpts>}
    case False{}:
      parse_cli.if_32(Bool.not(set_arg_value(CliOpts.get_input_path(opts), arg)), opts, arg, i, argc, _fuel_25)

@unsafe def parse_cli.if_30(cond: Bool, +i: P.U64, +_fuel_25: Nat, +argc: P.U64, +opts: CliOpts, +rc: U32, +arg: List<&2, U32>) -> Result<&2, &2, U32, CliOpts>:
  match cond:
    case True{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      parse_cli.while_25(_fuel_25, P.U64.is_lt(i, argc), i, argc, opts)
    case False{}:
      parse_cli.if_31((U32.is_ne(rc, {255 : U32}) || (P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, arg)), {P.U64{0, 0} : P.U64}) && U32.is_eq(P.List.get_u32(arg, {0 : U32}), {45 : U32}))), opts, arg, i, argc, _fuel_25)

def parse_cli.if_27(cond: Bool, +i: P.U64, +argc: P.U64, +opts: CliOpts, +arg: List<&2, U32>, +_fuel_25: Nat) -> Result<&2, &2, U32, CliOpts>:
  match cond:
    case True{}:
      parse_cli.if_28(P.U64.is_ge(P.U64.add(i, {P.U64{0, 1} : P.U64}), argc), i, opts, arg, _fuel_25, argc)
    case False{}:
      +rc = parse_simple_flag(opts, arg)
      parse_cli.if_30(U32.is_eq(rc, {0 : U32}), i, _fuel_25, argc, opts, rc, arg)

@unsafe def parse_cli.while_25(_fuel_25: Nat, _cond: Bool, +i: P.U64, +argc: P.U64, +opts: CliOpts) -> Result<&2, &2, U32, CliOpts>:
  match _fuel_25 _cond:
    case 0n _:
      parse_cli.while_exit_26(i, argc, opts)
    case 1n+_ False{}:
      parse_cli.while_exit_26(i, argc, opts)
    case 1n+_fuel_25 True{}:
      +cb = P.List.repeat(U32, {4096 : U32}, {0 : U32})
      +n = C_stage0_std_env.argv_copy(i, cb)
      +arg = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, cb, P.U64.to_u32(n)))
      parse_cli.if_27((bytes_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{97 : U32}, Con{{115 : U32}, Con{{115 : U32}, Con{{101 : U32}, Con{{116 : U32}, Con{{45 : U32}, Con{{114 : U32}, Con{{111 : U32}, Con{{111 : U32}, Con{{116 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}} : List<&2, U32>}) || bytes_eq(arg, {Con{{45 : U32}, Con{{45 : U32}, Con{{109 : U32}, Con{{97 : U32}, Con{{120 : U32}, Con{{45 : U32}, Con{{112 : U32}, Con{{105 : U32}, Con{{120 : U32}, Con{{101 : U32}, Con{{108 : U32}, Con{{115 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}} : List<&2, U32>})), i, argc, opts, arg, _fuel_25)

def parse_cli(+argc: P.U64) -> Result<&2, &2, U32, CliOpts>:
  +opts = CliOpts.defaults()
  +i = {P.U64{0, 1} : P.U64}
  parse_cli.while_25(U32.to_nat(65536), P.U64.is_lt(i, argc), i, argc, opts)

def print_usage() -> Unit:
  +_ = C_stage0_std_io.write({1 : U32}, {Nil{} : List<&2, U32>})
  Unit{}

def copy_bytes_into.while_exit_34(+i: P.U64, +src: List<&2, U32>, +dst: List<&2, U32>) -> Unit:
  Unit{}

def copy_bytes_into.while_33(_fuel_33: Nat, _cond: Bool, +i: P.U64, +src: List<&2, U32>, +dst: List<&2, U32>) -> Unit:
  match _fuel_33 _cond:
    case 0n _:
      copy_bytes_into.while_exit_34(i, src, dst)
    case 1n+_ False{}:
      copy_bytes_into.while_exit_34(i, src, dst)
    case 1n+_fuel_33 True{}:
      +dst = P.List.set_at(U32, dst, U32.to_nat(P.U64.to_u32(i)), P.List.get_u32(src, P.U64.to_u32(i)))
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      copy_bytes_into.while_33(_fuel_33, (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, dst)))), i, src, dst)

def copy_bytes_into(+dst: List<&2, U32>, +src: List<&2, U32>) -> Unit:
  +i = {P.U64{0, 0} : P.U64}
  copy_bytes_into.while_33(U32.to_nat(65536), (P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, src))) && P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, dst)))), i, src, dst)

def grow_stdin_buf.if_36(cond: Bool, +old: C_stage0_std_arena.AllocBuf, +nb: C_stage0_std_arena.AllocBuf, +total: P.U64) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +old_s = C_stage0_std_arena.byte_view(old)
      +new_s = C_stage0_std_arena.byte_slice(nb)
      _ = copy_bytes_into(new_s, P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, old_s, P.U64.to_u32(total))))
      {Some{nb} : Maybe<&2, C_stage0_std_arena.AllocBuf>}

def grow_stdin_buf.if_35(cond: Bool, +arena: C_stage0_std_arena.PageArena, +cap: P.U64, +old: C_stage0_std_arena.AllocBuf, +total: P.U64) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +nb = C_stage0_std_arena.PageArena.alloc_bytes(arena, P.U64.mul(cap, {P.U64{0, 2} : P.U64}))
      grow_stdin_buf.if_36(P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(nb), {P.U64{0, 0} : P.U64}), old, nb, total)

def grow_stdin_buf(+arena: C_stage0_std_arena.PageArena, +old: C_stage0_std_arena.AllocBuf, +total: P.U64, +cap: P.U64) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  grow_stdin_buf.if_35(P.U64.is_gt(cap, {P.U64{4, 0} : P.U64}), arena, cap, old, total)

def read_stdin_arena.while_exit_39(+total: P.U64, +cap: P.U64, +buf: C_stage0_std_arena.AllocBuf, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}

@unsafe def read_stdin_arena.if_43(cond: Bool, +total: P.U64, +n: P.U64, +_fuel_38: Nat, +cap: P.U64, +buf: C_stage0_std_arena.AllocBuf, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +total = P.U64.add(total, n)
      read_stdin_arena.while_38(_fuel_38, {True{} : Bool}, total, cap, buf, arena)

@unsafe def read_stdin_arena.if_44(cond: Bool, +_fuel_38: Nat, +total: P.U64, +cap: P.U64, +buf: C_stage0_std_arena.AllocBuf, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      read_stdin_arena.while_38(_fuel_38, {True{} : Bool}, total, cap, buf, arena)

def read_stdin_arena.match_42(+scrut: Result<&2, &2, C_stage0_std_io.Errno, P.U64>, +buf: C_stage0_std_arena.AllocBuf, +total: P.U64, +cap: P.U64, +_fuel_38: Nat, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match scrut:
    case Done{_}:
      {Some{{C_stage0_std_arena.AllocBuf{C_stage0_std_arena.AllocBuf.get_ptr_addr(buf), total} : C_stage0_std_arena.AllocBuf}} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case Done{+n}:
      read_stdin_arena.if_43(P.U64.is_gt(n, P.U64.sub(cap, total)), total, n, _fuel_38, cap, buf, arena)
    case Fail{+e}:
      read_stdin_arena.if_44(P.I32.is_ne(C_stage0_std_io.Errno.get_code(e), P.I32.from_u32(4)), _fuel_38, total, cap, buf, arena)

def read_stdin_arena.match_41(+scrut: Maybe<&2, C_stage0_std_arena.AllocBuf>, +buf: C_stage0_std_arena.AllocBuf, +cap: P.U64, +total: P.U64, +_fuel_38: Nat, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match scrut:
    case Some{+nb}:
      +buf = nb
      +cap = P.U64.mul(cap, {P.U64{0, 2} : P.U64})
      +dst_full = C_stage0_std_arena.byte_slice(buf)
      +tail = P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, dst_full, P.U64.to_u32(total)))
      read_stdin_arena.match_42(C_stage0_std_io.read({0 : U32}, tail), buf, total, cap, _fuel_38, arena)
    case None{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}

@unsafe def read_stdin_arena.if_46(cond: Bool, +total: P.U64, +n: P.U64, +_fuel_38: Nat, +cap: P.U64, +buf: C_stage0_std_arena.AllocBuf, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +total = P.U64.add(total, n)
      read_stdin_arena.while_38(_fuel_38, {True{} : Bool}, total, cap, buf, arena)

@unsafe def read_stdin_arena.if_47(cond: Bool, +_fuel_38: Nat, +total: P.U64, +cap: P.U64, +buf: C_stage0_std_arena.AllocBuf, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      read_stdin_arena.while_38(_fuel_38, {True{} : Bool}, total, cap, buf, arena)

def read_stdin_arena.match_45(+scrut: Result<&2, &2, C_stage0_std_io.Errno, P.U64>, +buf: C_stage0_std_arena.AllocBuf, +total: P.U64, +cap: P.U64, +_fuel_38: Nat, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match scrut:
    case Done{_}:
      {Some{{C_stage0_std_arena.AllocBuf{C_stage0_std_arena.AllocBuf.get_ptr_addr(buf), total} : C_stage0_std_arena.AllocBuf}} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case Done{+n}:
      read_stdin_arena.if_46(P.U64.is_gt(n, P.U64.sub(cap, total)), total, n, _fuel_38, cap, buf, arena)
    case Fail{+e}:
      read_stdin_arena.if_47(P.I32.is_ne(C_stage0_std_io.Errno.get_code(e), P.I32.from_u32(4)), _fuel_38, total, cap, buf, arena)

def read_stdin_arena.if_40(cond: Bool, +buf: C_stage0_std_arena.AllocBuf, +arena: C_stage0_std_arena.PageArena, +total: P.U64, +cap: P.U64, +_fuel_38: Nat) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      read_stdin_arena.match_41(grow_stdin_buf(arena, buf, total, cap), buf, cap, total, _fuel_38, arena)
    case False{}:
      +dst_full = C_stage0_std_arena.byte_slice(buf)
      +tail = P.Tup2.get_1(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, dst_full, P.U64.to_u32(total)))
      read_stdin_arena.match_45(C_stage0_std_io.read({0 : U32}, tail), buf, total, cap, _fuel_38, arena)

@unsafe def read_stdin_arena.while_38(_fuel_38: Nat, _cond: Bool, +total: P.U64, +cap: P.U64, +buf: C_stage0_std_arena.AllocBuf, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match _fuel_38 _cond:
    case 0n _:
      read_stdin_arena.while_exit_39(total, cap, buf, arena)
    case 1n+_ False{}:
      read_stdin_arena.while_exit_39(total, cap, buf, arena)
    case 1n+_fuel_38 True{}:
      read_stdin_arena.if_40(P.U64.is_eq(total, cap), buf, arena, total, cap, _fuel_38)

def read_stdin_arena.if_37(cond: Bool, +cap: P.U64, +buf: C_stage0_std_arena.AllocBuf, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +total = {P.U64{0, 0} : P.U64}
      read_stdin_arena.while_38(U32.to_nat(65536), {True{} : Bool}, total, cap, buf, arena)

def read_stdin_arena(+arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  +cap = {P.U64{0, 1048576} : P.U64}
  +buf = C_stage0_std_arena.PageArena.alloc_bytes(arena, cap)
  read_stdin_arena.if_37(P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(buf), {P.U64{0, 0} : P.U64}), cap, buf, arena)

def read_file_arena.match_53(+scrut: Result<&2, &2, C_stage0_std_io.Errno, P.U64>, +b: C_stage0_std_arena.AllocBuf) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match scrut:
    case Done{+n}:
      {Some{{C_stage0_std_arena.AllocBuf{C_stage0_std_arena.AllocBuf.get_ptr_addr(b), n} : C_stage0_std_arena.AllocBuf}} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case Fail{_}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}

def read_file_arena.if_52(cond: Bool, +fd: U32, +b: C_stage0_std_arena.AllocBuf) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      _ = C_stage0_std_sys.close_fd(fd)
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +dst = C_stage0_std_arena.byte_slice(b)
      +res = C_stage0_std_fs.read_fd_pread(fd, dst)
      _ = C_stage0_std_sys.close_fd(fd)
      read_file_arena.match_53(res, b)

def read_file_arena.match_55(+scrut: Result<&2, &2, C_stage0_std_io.Errno, P.U64>, +b: C_stage0_std_arena.AllocBuf) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match scrut:
    case Done{+n}:
      {Some{{C_stage0_std_arena.AllocBuf{C_stage0_std_arena.AllocBuf.get_ptr_addr(b), n} : C_stage0_std_arena.AllocBuf}} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case Fail{_}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}

def read_file_arena.if_54(cond: Bool, +fd: U32, +b: C_stage0_std_arena.AllocBuf) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      _ = C_stage0_std_sys.close_fd(fd)
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +dst = C_stage0_std_arena.byte_slice(b)
      +res = C_stage0_std_fs.read_fd_pread(fd, dst)
      _ = C_stage0_std_sys.close_fd(fd)
      read_file_arena.match_55(res, b)

def read_file_arena.if_51(cond: Bool, +out_len: P.U64, +sz: P.U64, +arena: C_stage0_std_arena.PageArena, +fd: U32) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      +out_len = sz
      +b = C_stage0_std_arena.PageArena.alloc_bytes(arena, out_len)
      read_file_arena.if_52(P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(b), {P.U64{0, 0} : P.U64}), fd, b)
    case False{}:
      +b = C_stage0_std_arena.PageArena.alloc_bytes(arena, out_len)
      read_file_arena.if_54(P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(b), {P.U64{0, 0} : P.U64}), fd, b)

def read_file_arena.match_57(+scrut: Result<&2, &2, C_stage0_std_io.Errno, P.U64>, +b: C_stage0_std_arena.AllocBuf) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match scrut:
    case Done{+n}:
      {Some{{C_stage0_std_arena.AllocBuf{C_stage0_std_arena.AllocBuf.get_ptr_addr(b), n} : C_stage0_std_arena.AllocBuf}} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case Fail{_}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}

def read_file_arena.if_56(cond: Bool, +fd: U32, +b: C_stage0_std_arena.AllocBuf) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      _ = C_stage0_std_sys.close_fd(fd)
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +dst = C_stage0_std_arena.byte_slice(b)
      +res = C_stage0_std_fs.read_fd_pread(fd, dst)
      _ = C_stage0_std_sys.close_fd(fd)
      read_file_arena.match_57(res, b)

def read_file_arena.match_50(+scrut: Result<&2, &2, C_stage0_std_io.Errno, Unit>, +st: List<&2, U32>, +out_len: P.U64, +arena: C_stage0_std_arena.PageArena, +fd: U32) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match scrut:
    case Done{_}:
      +sz = C_stage0_std_sys.read_u64_le(st, {P.U64{0, 48} : P.U64})
      read_file_arena.if_51((P.U64.is_gt(sz, {P.U64{0, 0} : P.U64}) && P.U64.is_le(sz, {P.U64{4, 0} : P.U64})), out_len, sz, arena, fd)
    case Fail{_}:
      +b = C_stage0_std_arena.PageArena.alloc_bytes(arena, out_len)
      read_file_arena.if_56(P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(b), {P.U64{0, 0} : P.U64}), fd, b)

def read_file_arena.match_49(+scrut: Result<&2, &2, C_stage0_std_io.Errno, U32>, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match scrut:
    case Done{+f}:
      +fd = f
      +st = P.List.repeat(U32, {144 : U32}, {0 : U32})
      +out_len = {P.U64{0, 1048576} : P.U64}
      read_file_arena.match_50(C_stage0_std_sys.fstat_fd(fd, st), st, out_len, arena, fd)
    case Fail{_}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}

def read_file_arena.if_48(cond: Bool, +path: List<&2, U32>, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, C_stage0_std_arena.AllocBuf>}
    case False{}:
      +zb = P.List.repeat(U32, {4096 : U32}, {0 : U32})
      _ = copy_slice(zb, path)
      +zb = P.List.set_at(U32, zb, U32.to_nat(P.U64.to_u32(P.U64.from_u32(P.List.len_u32(U32, path)))), {0 : U32})
      +z = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, zb, P.U64.to_u32(P.U64.add(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 1} : P.U64}))))
      read_file_arena.match_49(C_stage0_std_sys.openat_nul(C_stage0_std_sys.AT_FDCWD(), z, C_stage0_std_sys.O_RDONLY()), arena)

def read_file_arena(+path: List<&2, U32>, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  read_file_arena.if_48((P.U64.is_eq(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 0} : P.U64}) || P.U64.is_gt(P.U64.from_u32(P.List.len_u32(U32, path)), {P.U64{0, 4088} : P.U64})), path, arena)

def is_some_u32.match_58(+scrut: Maybe<&2, U32>, +expected: U32) -> Bool:
  match scrut:
    case Some{+v}:
      U32.is_eq(v, expected)
    case None{}:
      {False{} : Bool}

def is_some_u32(+opt: Maybe<&2, U32>, +expected: U32) -> Bool:
  is_some_u32.match_58(opt, expected)

def is_none_u32.match_59(+scrut: Maybe<&2, U32>) -> Bool:
  match scrut:
    case Some{_}:
      {False{} : Bool}
    case None{}:
      {True{} : Bool}

def is_none_u32(+opt: Maybe<&2, U32>) -> Bool:
  is_none_u32.match_59(opt)

def is_some_usize.match_60(+scrut: Maybe<&2, P.U64>, +expected: P.U64) -> Bool:
  match scrut:
    case Some{+v}:
      P.U64.is_eq(v, expected)
    case None{}:
      {False{} : Bool}

def is_some_usize(+opt: Maybe<&2, P.U64>, +expected: P.U64) -> Bool:
  is_some_usize.match_60(opt, expected)

def test_core.if_61(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +frz = C_remotion_core_sequence.Freeze.new({7 : U32})
      +durs = {Con{{10 : U32}, Con{{20 : U32}, {Nil{} : List<&2, U32>}}} : List<&2, U32>}
      +offs = {Con{P.I32.from_u32(0), Con{P.I32.neg(P.I32.from_u32(2)), {Nil{} : List<&2, P.I32>}}} : List<&2, P.I32>}
      +r = C_remotion_core_random.random_range({42 : U32}, P.I32.from_u32(10), P.I32.from_u32(20))
      (((((U32.is_eq(C_remotion_core_sequence.Freeze.frozen_frame(frz, {99 : U32}), {7 : U32}) && U32.is_eq(C_remotion_core_sequence.series_start(durs, offs, {P.U64{0, 1} : P.U64}), {8 : U32})) && U32.is_eq(C_remotion_core_sequence.series_total_duration(durs, offs), {28 : U32})) && U32.is_eq(C_remotion_core_random.random_u32({42 : U32}), C_remotion_core_random.random_u32({42 : U32}))) && P.I32.is_ge(r, P.I32.from_u32(10))) && P.I32.is_le(r, P.I32.from_u32(20)))

def test_core() -> Bool:
  +cfg = C_remotion_core_config.VideoConfig.new(M_scenes.WIDTH(), M_scenes.HEIGHT(), M_scenes.FPS(), M_scenes.DURATION())
  +comp = C_remotion_core_config.Composition.new({1380273487 : U32}, cfg)
  +seq = C_remotion_core_sequence.Sequence.new({10 : U32}, {20 : U32})
  +lp = C_remotion_core_sequence.Loop.new({12 : U32}, {2 : U32})
  +lp_zero = C_remotion_core_sequence.Loop.new({0 : U32}, {0 : U32})
  test_core.if_61(((((((Bool.not(C_remotion_core_config.VideoConfig.is_valid(C_remotion_core_config.Composition.get_config(comp))) || P.U64.is_ne(C_remotion_core_config.VideoConfig.pixel_count(C_remotion_core_config.Composition.get_config(comp)), P.U64.mul(P.U64.from_u32(M_scenes.WIDTH()), P.U64.from_u32(M_scenes.HEIGHT())))) || Bool.not(is_none_u32(C_remotion_core_sequence.Sequence.local_frame(seq, {9 : U32})))) || Bool.not(is_some_u32(C_remotion_core_sequence.Sequence.local_frame(seq, {10 : U32}), {0 : U32}))) || U32.is_ne(C_remotion_core_sequence.Sequence.end_frame(seq), {30 : U32})) || Bool.not(is_none_u32(C_remotion_core_sequence.Loop.loop_frame(lp, {24 : U32})))) || Bool.not(is_none_u32(C_remotion_core_sequence.Loop.loop_frame(lp_zero, {0 : U32})))))

def test_layout() -> Bool:
  +parent = C_remotion_core_layout.Rect.new(P.I32.from_u32(10), P.I32.from_u32(20), P.I32.from_u32(300), P.I32.from_u32(120))
  +inner = C_remotion_core_layout.Rect.inset(parent, P.I32.from_u32(10), P.I32.from_u32(10))
  +row0 = C_remotion_core_layout.flex_row_item(parent, {3 : U32}, P.I32.from_u32(15), {0 : U32})
  +row2 = C_remotion_core_layout.flex_row_item(parent, {3 : U32}, P.I32.from_u32(15), {2 : U32})
  +col1 = C_remotion_core_layout.flex_col_item(parent, {2 : U32}, P.I32.from_u32(10), {1 : U32})
  +ctr = C_remotion_core_layout.center_in(parent, P.I32.from_u32(100), P.I32.from_u32(40))
  ((((((((P.I32.is_eq(C_remotion_core_layout.Rect.get_w(inner), P.I32.from_u32(280)) && P.I32.is_eq(C_remotion_core_layout.Rect.get_h(inner), P.I32.from_u32(100))) && P.I32.is_eq(C_remotion_core_layout.Rect.get_x(row0), P.I32.from_u32(10))) && P.I32.is_eq(C_remotion_core_layout.Rect.get_w(row0), P.I32.from_u32(90))) && P.I32.is_eq(C_remotion_core_layout.Rect.right(row2), P.I32.from_u32(310))) && P.I32.is_eq(C_remotion_core_layout.Rect.get_y(col1), P.I32.from_u32(85))) && P.I32.is_eq(C_remotion_core_layout.Rect.get_h(col1), P.I32.from_u32(55))) && P.I32.is_eq(C_remotion_core_layout.Rect.get_x(ctr), P.I32.from_u32(110))) && P.I32.is_eq(C_remotion_core_layout.Rect.get_y(ctr), P.I32.from_u32(60)))

def test_animate.if_62(cond: Bool) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +s0 = C_remotion_animate_spring.spring({0 : U32}, M_scenes.FPS(), C_remotion_animate_spring.SpringConfig.smooth())
      +s_end = C_remotion_animate_spring.spring({120 : U32}, M_scenes.FPS(), C_remotion_animate_spring.SpringConfig.smooth())
      +xf = C_remotion_animate_trig.Transform2D.rotate_around(P.I32.from_u32(100), P.I32.from_u32(100), P.I64.div(C_remotion_animate_trig.TURN_Q16(), {P.I64{0, 4} : P.I64}))
      +p = C_remotion_animate_trig.Transform2D.apply_i32(xf, P.I32.from_u32(110), P.I32.from_u32(100))
      (((((((P.I64.is_eq(s0, {P.I64{0, 0} : P.I64}) && P.I64.is_ge(s_end, P.I64.sub(C_remotion_animate_fixed.SCALE(), {P.I64{0, 512} : P.I64}))) && P.I64.is_le(s_end, P.I64.add(C_remotion_animate_fixed.SCALE(), {P.I64{0, 512} : P.I64}))) && P.I64.is_eq(C_remotion_animate_trig.sin_q16({P.I64{0, 0} : P.I64}), {P.I64{0, 0} : P.I64})) && P.I64.is_eq(C_remotion_animate_trig.sin_q16(P.I64.div(C_remotion_animate_trig.TURN_Q16(), {P.I64{0, 4} : P.I64})), C_remotion_animate_fixed.SCALE())) && P.I64.is_eq(C_remotion_animate_trig.cos_q16({P.I64{0, 0} : P.I64}), C_remotion_animate_fixed.SCALE())) && P.I32.is_eq(P.Tup2.get_0(P.I32, P.I32, p), P.I32.from_u32(100))) && P.I32.is_eq(P.Tup2.get_1(P.I32, P.I32, p), P.I32.from_u32(110)))

def test_animate() -> Bool:
  test_animate.if_62((((((P.I64.is_ne(C_remotion_animate_interpolate.interpolate_clamped({P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 100} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()), {P.I64{0, 0} : P.I64}) || P.I64.is_ne(C_remotion_animate_interpolate.interpolate_clamped({P.I64{0, 50} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 100} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}))) || P.I64.is_ne(C_remotion_animate_interpolate.interpolate_clamped({P.I64{0, 200} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 100} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE())) || P.I64.is_ne(C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.QuadOut{}, {P.I64{0, 0} : P.I64}), {P.I64{0, 0} : P.I64})) || P.I64.is_ne(C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.QuadOut{}, C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE())) || P.I64.is_ne(C_remotion_animate_easing.ease(C_remotion_animate_easing.Easing.Smoothstep{}, C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE())))

def test_render() -> Bool:
  ((((((U32.is_eq(C_remotion_render_color.blend_u8({100 : U32}, {200 : U32}, {0 : U32}), {100 : U32}) && U32.is_eq(C_remotion_render_color.blend_u8({100 : U32}, {200 : U32}, {255 : U32}), {200 : U32})) && U32.is_eq(C_remotion_render_color.blend_channel_mode({255 : U32}, {128 : U32}, C_remotion_render_color.BlendMode.Multiply{}), {128 : U32})) && U32.is_eq(C_remotion_render_color.blend_channel_mode({0 : U32}, {128 : U32}, C_remotion_render_color.BlendMode.Screen{}), {128 : U32})) && U32.is_eq(C_remotion_render_color.blend_channel_mode({200 : U32}, {200 : U32}, C_remotion_render_color.BlendMode.Add{}), {255 : U32})) && P.I32.is_eq(C_remotion_render_audio.mix_clamp_i16(P.I32.from_u32(30000), P.I32.from_u32(30000)), P.I32.from_u32(32767))) && P.I32.is_eq(C_remotion_render_audio.mix_clamp_i16(P.I32.neg(P.I32.from_u32(30000)), P.I32.neg(P.I32.from_u32(30000))), P.I32.neg(P.I32.from_u32(32768))))

def test_media_and_captions.match_63(+scrut: Maybe<&2, C_remotion_render_media.PpmInfo>) -> Bool:
  match scrut:
    case Some{+info}:
      ((U32.is_eq(C_remotion_render_media.PpmInfo.get_width(info), {2 : U32}) && U32.is_eq(C_remotion_render_media.PpmInfo.get_height(info), {1 : U32})) && P.U64.is_eq(C_remotion_render_media.PpmInfo.get_data_offset(info), {P.U64{0, 11} : P.U64}))
    case None{}:
      {False{} : Bool}

def test_media_and_captions() -> Bool:
  +ppm = {Con{{80 : U32}, Con{{54 : U32}, Con{{10 : U32}, Con{{50 : U32}, Con{{32 : U32}, Con{{49 : U32}, Con{{10 : U32}, Con{{50 : U32}, Con{{53 : U32}, Con{{53 : U32}, Con{{10 : U32}, Con{{255 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{255 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}} : List<&2, U32>}
  +ppm_ok = test_media_and_captions.match_63(C_remotion_render_media.parse_ppm(ppm))
  +cues = {Con{{C_remotion_render_captions.CaptionCue{{0 : U32}, {30 : U32}, {Con{{79 : U32}, Con{{78 : U32}, Con{{69 : U32}, Con{{32 : U32}, Con{{84 : U32}, Con{{87 : U32}, Con{{79 : U32}, Con{{32 : U32}, Con{{84 : U32}, Con{{72 : U32}, Con{{82 : U32}, Con{{69 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}} : List<&2, U32>}} : C_remotion_render_captions.CaptionCue}, Con{{C_remotion_render_captions.CaptionCue{{30 : U32}, {60 : U32}, {Con{{70 : U32}, Con{{79 : U32}, Con{{85 : U32}, Con{{82 : U32}, Con{{32 : U32}, Con{{70 : U32}, Con{{73 : U32}, Con{{86 : U32}, Con{{69 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}} : List<&2, U32>}} : C_remotion_render_captions.CaptionCue}, {Nil{} : List<&2, C_remotion_render_captions.CaptionCue>}}} : List<&2, C_remotion_render_captions.CaptionCue>}
  +cap_ok = ((is_some_usize(C_remotion_render_captions.active_caption_index(cues, {15 : U32}), {P.U64{0, 0} : P.U64}) && is_some_usize(C_remotion_render_captions.active_caption_index(cues, {45 : U32}), {P.U64{0, 1} : P.U64})) && P.U64.is_eq(C_remotion_render_captions.caption_word_index(P.List.get_or(C_remotion_render_captions.CaptionCue, cues, U32.to_nat({0 : U32}), {C_remotion_render_captions.CaptionCue{{0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>}} : C_remotion_render_captions.CaptionCue}), {0 : U32}), {P.U64{0, 0} : P.U64}))
  +pix = P.List.repeat(U32, {768 : U32}, {0 : U32})
  +c = C_remotion_render_canvas.Canvas.new({16 : U32}, {16 : U32}, pix)
  _ = C_remotion_render_filters.tint_rect(c, P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(16), P.I32.from_u32(16), C_remotion_render_color.Rgba.rgb({40 : U32}, {80 : U32}, {120 : U32}))
  _ = C_remotion_render_filters.box_blur_rect(c, P.I32.from_u32(2), P.I32.from_u32(2), P.I32.from_u32(12), P.I32.from_u32(12), P.I32.from_u32(2))
  +scr = P.List.repeat(U32, {256 : U32}, {0 : U32})
  +scr_ok = C_remotion_render_filters.box_blur_rect_scratch(c, P.I32.from_u32(1), P.I32.from_u32(1), P.I32.from_u32(8), P.I32.from_u32(8), P.I32.from_u32(2), scr)
  +h = C_remotion_render_text.draw_text_wrapped(c, {Con{{72 : U32}, Con{{73 : U32}, {Nil{} : List<&2, U32>}}} : List<&2, U32>}, P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(16), P.I32.from_u32(1), P.I32.from_u32(2), C_remotion_render_color.Rgba.rgb({255 : U32}, {255 : U32}, {255 : U32}))
  +px = C_remotion_render_canvas.Canvas.get_pixel(c, {8 : U32}, {8 : U32})
  (((((ppm_ok && cap_ok) && scr_ok) && P.I32.is_ge(h, P.I32.from_u32(7))) && U32.is_eq(C_remotion_render_color.Rgba.get_r(px), {40 : U32})) && U32.is_eq(C_remotion_render_color.Rgba.get_b(px), {120 : U32}))

def test_media_img.match_64(+scrut: Maybe<&2, C_remotion_media_qoi.QoiHeader>, +rgba: List<&2, U32>) -> Bool:
  match scrut:
    case Some{+h}:
      ((U32.is_eq(C_remotion_media_qoi.QoiHeader.get_width(h), {1 : U32}) && U32.is_eq(P.List.get_u32(rgba, {0 : U32}), {10 : U32})) && U32.is_eq(P.List.get_u32(rgba, {3 : U32}), {255 : U32}))
    case None{}:
      {False{} : Bool}

def test_media_img.match_65(+scrut: Maybe<&2, C_remotion_media_bmp.BmpHeader>) -> Bool:
  match scrut:
    case Some{+h}:
      (((U32.is_eq(C_remotion_media_bmp.BmpHeader.get_width(h), {1 : U32}) && U32.is_eq(C_remotion_media_bmp.BmpHeader.get_height(h), {1 : U32})) && U32.is_eq(C_remotion_media_bmp.BmpHeader.get_bpp(h), {24 : U32})) && P.U64.is_eq(C_remotion_media_bmp.BmpHeader.get_data_offset(h), {P.U64{0, 54} : P.U64}))
    case None{}:
      {False{} : Bool}

def test_media_img() -> Bool:
  +qoi = {Con{{113 : U32}, Con{{111 : U32}, Con{{105 : U32}, Con{{102 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{4 : U32}, Con{{0 : U32}, Con{{255 : U32}, Con{{10 : U32}, Con{{20 : U32}, Con{{30 : U32}, Con{{255 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}
  +rgba = P.List.repeat(U32, {4 : U32}, {0 : U32})
  +qoi_dec = test_media_img.match_64(C_remotion_media_qoi.decode_qoi_rgba(qoi, rgba), rgba)
  +bmp = {Con{{66 : U32}, Con{{77 : U32}, Con{{58 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{54 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{40 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{0 : U32}, Con{{24 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{4 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{30 : U32}, Con{{20 : U32}, Con{{10 : U32}, Con{{0 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}
  +bmp_hdr = test_media_img.match_65(C_remotion_media_bmp.parse_bmp_header(bmp))
  +ppm = {Con{{80 : U32}, Con{{54 : U32}, Con{{10 : U32}, Con{{49 : U32}, Con{{32 : U32}, Con{{49 : U32}, Con{{10 : U32}, Con{{50 : U32}, Con{{53 : U32}, Con{{53 : U32}, Con{{10 : U32}, Con{{90 : U32}, Con{{140 : U32}, Con{{210 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}
  +pix = P.List.repeat(U32, {192 : U32}, {0 : U32})
  +c = C_remotion_render_canvas.Canvas.new({8 : U32}, {8 : U32}, pix)
  +bmp_ok = C_remotion_media_bmp.draw_bmp_masked_scaled(c, bmp, P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(4), P.I32.from_u32(4), {255 : U32}, C_remotion_media_video.MaskShape.None{}, C_remotion_render_color.BlendMode.Normal{})
  +ppm_ok = C_remotion_media_video.draw_ppm_masked_scaled(c, ppm, P.I32.from_u32(0), P.I32.from_u32(0), P.I32.from_u32(8), P.I32.from_u32(8), {255 : U32}, C_remotion_media_video.MaskShape.Circle{}, C_remotion_render_color.BlendMode.Normal{})
  (((qoi_dec && bmp_hdr) && bmp_ok) && ppm_ok)

def test_media_av.match_66(+scrut: Maybe<&2, C_remotion_media_wav.WavHeader>) -> Bool:
  match scrut:
    case Some{+h}:
      ((U32.is_eq(C_remotion_media_wav.WavHeader.get_sample_rate(h), {44100 : U32}) && U32.is_eq(C_remotion_media_wav.WavHeader.get_channels(h), {1 : U32})) && U32.is_eq(C_remotion_media_wav.WavHeader.get_total_sample_frames(h), {2 : U32}))
    case None{}:
      {False{} : Bool}

def test_media_av() -> Bool:
  +wav = {Con{{82 : U32}, Con{{73 : U32}, Con{{70 : U32}, Con{{70 : U32}, Con{{40 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{87 : U32}, Con{{65 : U32}, Con{{86 : U32}, Con{{69 : U32}, Con{{102 : U32}, Con{{109 : U32}, Con{{116 : U32}, Con{{32 : U32}, Con{{16 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{0 : U32}, Con{{1 : U32}, Con{{0 : U32}, Con{{68 : U32}, Con{{172 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{136 : U32}, Con{{88 : U32}, Con{{1 : U32}, Con{{0 : U32}, Con{{2 : U32}, Con{{0 : U32}, Con{{16 : U32}, Con{{0 : U32}, Con{{100 : U32}, Con{{97 : U32}, Con{{116 : U32}, Con{{97 : U32}, Con{{4 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{0 : U32}, Con{{16 : U32}, Con{{0 : U32}, Con{{16 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}
  +wav_hdr = test_media_av.match_66(C_remotion_media_wav.parse_wav_header(wav))
  +stereo = P.List.repeat(P.I32, {4 : U32}, P.I32.from_u32(0))
  +wav_mix = C_remotion_media_wav.mix_wav_frame(wav, {0 : U32}, {10 : U32}, {0 : U32}, {100 : U32}, {50 : U32}, {0 : U32}, {30 : U32}, {44100 : U32}, stereo)
  +v_ok = (is_some_u32(C_remotion_media_video.video_source_frame({5 : U32}, {2 : U32}, C_remotion_animate_fixed.SCALE(), {10 : U32}, {False{} : Bool}), {7 : U32}) && is_none_u32(C_remotion_media_video.video_source_frame({0 : U32}, {0 : U32}, C_remotion_animate_fixed.SCALE(), {0 : U32}, {True{} : Bool})))
  ((wav_hdr && wav_mix) && v_ok)

def test_3d.unpack_68(tup: P.Tup2<P.I32, P.I32>) -> Bool:
  match tup:
    case P.Tup2{+x, +y}:
      (P.I32.is_eq(x, P.I32.from_u32(320)) && P.I32.is_eq(y, P.I32.from_u32(180)))

def test_3d.match_67(+scrut: Maybe<&2, P.Tup2<P.I32, P.I32>>) -> Bool:
  match scrut:
    case Some{+_ptup_67}:
      test_3d.unpack_68(_ptup_67)
    case None{}:
      {False{} : Bool}

def test_3d() -> Bool:
  +v = C_remotion_3d_math3d.vec3(C_remotion_animate_fixed.SCALE(), {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64})
  +r = C_remotion_3d_math3d.rotate_xyz(v, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64})
  +rot_ok = ((P.I64.is_eq(C_remotion_3d_math3d.Vec3.get_x(r), C_remotion_animate_fixed.SCALE()) && P.I64.is_eq(C_remotion_3d_math3d.Vec3.get_y(r), {P.I64{0, 0} : P.I64})) && P.I64.is_eq(C_remotion_3d_math3d.Vec3.get_z(r), {P.I64{0, 0} : P.I64}))
  +p_ok = test_3d.match_67(C_remotion_3d_math3d.project_point(C_remotion_3d_math3d.vec3({P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}), P.I32.from_u32(320), P.I32.from_u32(180), {P.I64{0, 200} : P.I64}, P.I64.mul({P.I64{0, 3} : P.I64}, C_remotion_animate_fixed.SCALE())))
  +pix = P.List.repeat(U32, {768 : U32}, {0 : U32})
  +c = C_remotion_render_canvas.Canvas.new({16 : U32}, {16 : U32}, pix)
  _ = C_remotion_3d_meshes.draw_grid_floor_3d(c, P.I32.from_u32(8), P.I32.from_u32(8), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}), C_remotion_render_color.Rgba.rgba({56 : U32}, {189 : U32}, {248 : U32}, {180 : U32}))
  _ = C_remotion_3d_meshes.draw_mesh_3d(c, C_remotion_3d_meshes.MeshKind.Cube{}, P.I32.from_u32(8), P.I32.from_u32(8), P.I32.from_u32(6), {P.I64{0, 4096} : P.I64}, {P.I64{0, 8192} : P.I64}, {P.I64{0, 0} : P.I64}, C_remotion_render_color.Rgba.rgb({124 : U32}, {58 : U32}, {237 : U32}), C_remotion_render_color.Rgba.rgba({255 : U32}, {255 : U32}, {255 : U32}, {180 : U32}))
  (rot_ok && p_ok)

def test_fx() -> Bool:
  +n2 = C_remotion_fx_noise.noise_2d_q16(C_remotion_animate_fixed.SCALE(), C_remotion_animate_fixed.SCALE(), {7 : U32})
  +n3 = C_remotion_fx_noise.noise_3d_q16(C_remotion_animate_fixed.SCALE(), C_remotion_animate_fixed.SCALE(), C_remotion_animate_fixed.SCALE(), {7 : U32})
  +fb = C_remotion_fx_noise.fbm_2d_q16(C_remotion_animate_fixed.SCALE(), C_remotion_animate_fixed.SCALE(), {7 : U32}, {3 : U32})
  +noise_ok = (((((P.I64.is_ge(n2, {P.I64{0, 0} : P.I64}) && P.I64.is_le(n2, C_remotion_animate_fixed.SCALE())) && P.I64.is_ge(n3, {P.I64{0, 0} : P.I64})) && P.I64.is_le(n3, C_remotion_animate_fixed.SCALE())) && P.I64.is_ge(fb, {P.I64{0, 0} : P.I64})) && P.I64.is_le(fb, C_remotion_animate_fixed.SCALE()))
  +g = C_remotion_fx_luts.grade_pixel({100 : U32}, {150 : U32}, {200 : U32}, C_remotion_fx_luts.LutPreset.None{})
  +lut_ok = ((U32.is_eq(P.Tup3.get_0(U32, U32, U32, g), {100 : U32}) && U32.is_eq(P.Tup3.get_1(U32, U32, U32, g), {150 : U32})) && U32.is_eq(P.Tup3.get_2(U32, U32, U32, g), {200 : U32}))
  +vw = C_remotion_fx_vfont.measure_vtext_width({P.U64{0, 5} : P.U64}, P.I32.from_u32(20))
  +vsz = C_remotion_fx_vfont.fit_vtext_size({P.U64{0, 10} : P.U64}, P.I32.from_u32(100), P.I32.from_u32(40))
  +pix = P.List.repeat(U32, {768 : U32}, {0 : U32})
  +c = C_remotion_render_canvas.Canvas.new({16 : U32}, {16 : U32}, pix)
  _ = C_remotion_fx_noise.draw_noise_field(c, {1 : U32}, {P.I64{0, 0} : P.I64}, {4 : U32}, C_remotion_render_color.Rgba.rgb({10 : U32}, {20 : U32}, {40 : U32}), C_remotion_render_color.Rgba.rgb({60 : U32}, {100 : U32}, {180 : U32}), {160 : U32})
  _ = C_remotion_fx_leaks.draw_light_leak(c, {2 : U32}, P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64}), C_remotion_render_color.Rgba.rgb({255 : U32}, {160 : U32}, {60 : U32}), C_remotion_render_color.Rgba.rgb({60 : U32}, {180 : U32}, {255 : U32}), {140 : U32})
  _ = C_remotion_fx_vfont.draw_vtext_shadow(c, {Con{{72 : U32}, Con{{73 : U32}, {Nil{} : List<&2, U32>}}} : List<&2, U32>}, P.I32.from_u32(8), P.I32.from_u32(2), P.I32.from_u32(10), C_remotion_render_color.Rgba.rgb({255 : U32}, {255 : U32}, {255 : U32}), C_remotion_render_color.Rgba.rgba({0 : U32}, {0 : U32}, {0 : U32}, {180 : U32}))
  +cmds = {Con{{C_remotion_render_paths.PathCmd.MoveTo{P.I32.from_u32(2), P.I32.from_u32(2)} : C_remotion_render_paths.PathCmd}, Con{{C_remotion_render_paths.PathCmd.LineTo{P.I32.from_u32(12), P.I32.from_u32(2)} : C_remotion_render_paths.PathCmd}, Con{{C_remotion_render_paths.PathCmd.LineTo{P.I32.from_u32(12), P.I32.from_u32(12)} : C_remotion_render_paths.PathCmd}, Con{C_remotion_render_paths.PathCmd.Close{}, {Nil{} : List<&2, C_remotion_render_paths.PathCmd>}}}}} : List<&2, C_remotion_render_paths.PathCmd>}
  _ = C_remotion_fx_path_fill.draw_path_fill(c, cmds, C_remotion_render_color.Rgba.rgb({80 : U32}, {200 : U32}, {120 : U32}))
  _ = C_remotion_fx_luts.apply_lut_and_vignette(c, C_remotion_fx_luts.LutPreset.LinearDark{}, {25 : U32})
  +acc = P.List.repeat(U32, {6 : U32}, {0 : U32})
  +f1 = {Con{{100 : U32}, Con{{200 : U32}, Con{{50 : U32}, Con{{20 : U32}, Con{{40 : U32}, Con{{60 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}
  +f2 = {Con{{200 : U32}, Con{{100 : U32}, Con{{150 : U32}, Con{{40 : U32}, Con{{80 : U32}, Con{{120 : U32}, {Nil{} : List<&2, U32>}}}}}}} : List<&2, U32>}
  +out = P.List.repeat(U32, {6 : U32}, {0 : U32})
  _ = C_remotion_fx_motion_blur.mblur_clear(acc)
  _ = C_remotion_fx_motion_blur.mblur_accumulate(acc, f1)
  _ = C_remotion_fx_motion_blur.mblur_accumulate(acc, f2)
  _ = C_remotion_fx_motion_blur.mblur_resolve(acc, {2 : U32}, out)
  ((((noise_ok && lut_ok) && P.I32.is_gt(vw, P.I32.from_u32(0))) && P.I32.is_gt(vsz, P.I32.from_u32(0))) && U32.is_eq(P.List.get_u32(out, {0 : U32}), {150 : U32}))

def test_scene_fields.match_69(+scrut: M_dsl.DslOutputMode) -> Bool:
  match scrut:
    case M_dsl.DslOutputMode.Raw{}:
      {True{} : Bool}
    case _:
      {False{} : Bool}

def test_scene_fields(+s: M_dsl.DslScene) -> Bool:
  +mode_ok = test_scene_fields.match_69(M_dsl.DslScene.get_output_mode(s))
  ((((((((((((mode_ok && P.U64.is_eq(M_dsl.DslScene.get_error_count(s), {P.U64{0, 0} : P.U64})) && M_dsl.DslScene.get_has_range(s)) && U32.is_eq(M_dsl.DslScene.get_render_start(s), {10 : U32})) && U32.is_eq(M_dsl.DslScene.get_render_end(s), {20 : U32})) && U32.is_eq(M_dsl.DslScene.get_width(s), {320 : U32})) && U32.is_eq(M_dsl.DslScene.get_height(s), {180 : U32})) && U32.is_eq(M_dsl.DslScene.get_fps(s), {24 : U32})) && U32.is_eq(M_dsl.DslScene.get_duration(s), {60 : U32})) && P.U64.is_eq(M_dsl.DslScene.get_layer_count(s), {P.U64{0, 7} : P.U64})) && P.U64.is_eq(M_dsl.DslScene.get_caption_count(s), {P.U64{0, 1} : P.U64})) && P.U64.is_eq(M_dsl.DslScene.get_audio_count(s), {P.U64{0, 1} : P.U64})) && P.U64.is_eq(M_dsl.DslScene.get_audio_file_count(s), {P.U64{0, 1} : P.U64}))

def test_dsl.match_70(+scrut: M_props.RenderMode) -> Bool:
  match scrut:
    case M_props.RenderMode.SceneDsl{}:
      {True{} : Bool}
    case _:
      {False{} : Bool}

def test_dsl.match_71(+scrut: Maybe<&2, M_dsl.DslScene>) -> Bool:
  match scrut:
    case Some{+s}:
      test_scene_fields(s)
    case None{}:
      {False{} : Bool}

def test_dsl() -> Bool:
  +script = {Nil{} : List<&2, U32>}
  +p = M_props.parse_props(script)
  +is_dsl_mode = test_dsl.match_70(M_props.RenderProps.get_mode(p))
  +arena = C_stage0_std_arena.PageArena.new()
  +ok = test_dsl.match_71(M_dsl.parse_dsl(script, arena, M_dsl.DEFAULT_MAX_PIXELS()))
  _ = C_stage0_std_arena.PageArena.free(arena)
  (is_dsl_mode && ok)

def self_test() -> Bool:
  (((((((((test_core() && test_layout()) && test_animate()) && test_render()) && test_media_and_captions()) && test_media_img()) && test_media_av()) && test_3d()) && test_fx()) && test_dsl())

def run_audio.if_72(cond: Bool, +props: M_props.RenderProps) -> U32:
  match cond:
    case True{}:
      M_props.RenderProps.get_fps(props)
    case False{}:
      {30 : U32}

def run_audio.while_exit_76(+frame: U32, +props: M_props.RenderProps, +pcm_ptr: U32, +pcm_items: P.U64, +arena: C_stage0_std_arena.PageArena) -> U32:
  _ = C_stage0_std_arena.PageArena.free(arena)
  {0 : U32}

def run_audio.if_77(cond: Bool, +count: P.U64, +pcm_items: P.U64) -> P.U64:
  match cond:
    case True{}:
      count
    case False{}:
      pcm_items

@unsafe def run_audio.if_78(cond: Bool, +arena: C_stage0_std_arena.PageArena, +frame: U32, +props: M_props.RenderProps, +_fuel_75: Nat, +pcm_ptr: U32, +pcm_items: P.U64) -> U32:
  match cond:
    case True{}:
      _ = C_stage0_std_arena.PageArena.free(arena)
      {1 : U32}
    case False{}:
      +frame = (frame + {1 : U32} : U32)
      run_audio.while_75(_fuel_75, U32.is_lt(frame, M_props.RenderProps.get_duration(props)), frame, props, pcm_ptr, pcm_items, arena)

@unsafe def run_audio.while_75(_fuel_75: Nat, _cond: Bool, +frame: U32, +props: M_props.RenderProps, +pcm_ptr: U32, +pcm_items: P.U64, +arena: C_stage0_std_arena.PageArena) -> U32:
  match _fuel_75 _cond:
    case 0n _:
      run_audio.while_exit_76(frame, props, pcm_ptr, pcm_items, arena)
    case 1n+_ False{}:
      run_audio.while_exit_76(frame, props, pcm_ptr, pcm_items, arena)
    case 1n+_fuel_75 True{}:
      +pcm = C_stage0_std_arena.view_mut(pcm_ptr, pcm_items)
      +count = M_scenes.render_soundtrack_frame(frame, {Nil{} : List<&2, P.I32>})
      +clamped = run_audio.if_77(P.U64.is_le(count, pcm_items), count, pcm_items)
      run_audio.if_78(Bool.not(M_io.write_pcm_i16({Nil{} : List<&2, P.I32>})), arena, frame, props, _fuel_75, pcm_ptr, pcm_items)

def run_audio.if_74(cond: Bool, +arena: C_stage0_std_arena.PageArena, +props: M_props.RenderProps, +pcm_ptr: U32, +pcm_items: P.U64) -> U32:
  match cond:
    case True{}:
      _ = C_stage0_std_arena.PageArena.free(arena)
      {1 : U32}
    case False{}:
      +frame = {0 : U32}
      run_audio.while_75(U32.to_nat(65536), U32.is_lt(frame, M_props.RenderProps.get_duration(props)), frame, props, pcm_ptr, pcm_items, arena)

def run_audio.if_73(cond: Bool, +arena: C_stage0_std_arena.PageArena, +props: M_props.RenderProps, +spf: U32, +pcm_ptr: U32, +pcm_items: P.U64) -> U32:
  match cond:
    case True{}:
      _ = C_stage0_std_arena.PageArena.free(arena)
      {1 : U32}
    case False{}:
      +total_frames = P.U64.mul(P.U64.from_u32(M_props.RenderProps.get_duration(props)), P.U64.from_u32(spf))
      run_audio.if_74(Bool.not(M_io.write_wav_header_u64(M_scenes.AUDIO_SAMPLE_RATE(), {2 : U32}, total_frames)), arena, props, pcm_ptr, pcm_items)

def run_audio(+props: M_props.RenderProps) -> U32:
  +arena = C_stage0_std_arena.PageArena.new()
  +fps = run_audio.if_72(U32.is_gt(M_props.RenderProps.get_fps(props), {0 : U32}), props)
  +spf = (M_scenes.AUDIO_SAMPLE_RATE() / fps : U32)
  +pcm_items = P.U64.add(P.U64.mul(P.U64.from_u32(spf), {P.U64{0, 2} : P.U64}), {P.U64{0, 64} : P.U64})
  +pcm_ptr = C_stage0_std_arena.PageArena.alloc_typed(arena, pcm_items)
  run_audio.if_73({False{} : Bool}, arena, props, spf, pcm_ptr, pcm_items)

def run_video.if_81(cond: Bool, +dur: U32, +props: M_props.RenderProps) -> U32:
  match cond:
    case True{}:
      dur
    case False{}:
      M_props.RenderProps.get_frame_start(props)

def run_video.if_82(cond: Bool, +dur: U32, +props: M_props.RenderProps) -> U32:
  match cond:
    case True{}:
      dur
    case False{}:
      M_props.RenderProps.get_frame_end(props)

def run_video.if_83(cond: Bool, +start: U32, +end_raw: U32) -> U32:
  match cond:
    case True{}:
      start
    case False{}:
      end_raw

def run_video.while_exit_85(+frame: U32, +end: U32, +a: C_stage0_std_arena.AllocBuf, +fb: P.U64, +b: C_stage0_std_arena.AllocBuf, +o: C_stage0_std_arena.AllocBuf, +props: M_props.RenderProps, +raw_mode: Bool, +arena: C_stage0_std_arena.PageArena) -> U32:
  _ = C_stage0_std_arena.PageArena.free(arena)
  {0 : U32}

def run_video.if_86(cond: Bool, +bo: List<&2, U32>, +props: M_props.RenderProps) -> Bool:
  match cond:
    case True{}:
      M_io.write_all(M_io.STDOUT_FD(), bo)
    case False{}:
      M_io.write_ppm_frame(M_props.RenderProps.get_width(props), M_props.RenderProps.get_height(props), bo)

@unsafe def run_video.if_87(cond: Bool, +arena: C_stage0_std_arena.PageArena, +frame: U32, +end: U32, +_fuel_84: Nat, +a: C_stage0_std_arena.AllocBuf, +fb: P.U64, +b: C_stage0_std_arena.AllocBuf, +o: C_stage0_std_arena.AllocBuf, +props: M_props.RenderProps, +raw_mode: Bool) -> U32:
  match cond:
    case True{}:
      _ = C_stage0_std_arena.PageArena.free(arena)
      {1 : U32}
    case False{}:
      +frame = (frame + {1 : U32} : U32)
      run_video.while_84(_fuel_84, U32.is_lt(frame, end), frame, end, a, fb, b, o, props, raw_mode, arena)

@unsafe def run_video.while_84(_fuel_84: Nat, _cond: Bool, +frame: U32, +end: U32, +a: C_stage0_std_arena.AllocBuf, +fb: P.U64, +b: C_stage0_std_arena.AllocBuf, +o: C_stage0_std_arena.AllocBuf, +props: M_props.RenderProps, +raw_mode: Bool, +arena: C_stage0_std_arena.PageArena) -> U32:
  match _fuel_84 _cond:
    case 0n _:
      run_video.while_exit_85(frame, end, a, fb, b, o, props, raw_mode, arena)
    case 1n+_ False{}:
      run_video.while_exit_85(frame, end, a, fb, b, o, props, raw_mode, arena)
    case 1n+_fuel_84 True{}:
      +ba = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, C_stage0_std_arena.byte_slice(a), P.U64.to_u32(fb)))
      +bb = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, C_stage0_std_arena.byte_slice(b), P.U64.to_u32(fb)))
      +bo = P.Tup2.get_0(List<&2, U32>, List<&2, U32>, P.List.split_at(U32, C_stage0_std_arena.byte_slice(o), P.U64.to_u32(fb)))
      _ = M_scenes.render_frame(frame, props, ba, bb, bo)
      +ok = run_video.if_86(raw_mode, bo, props)
      run_video.if_87(Bool.not(ok), arena, frame, end, _fuel_84, a, fb, b, o, props, raw_mode)

def run_video.if_80(cond: Bool, +arena: C_stage0_std_arena.PageArena, +props: M_props.RenderProps, +a: C_stage0_std_arena.AllocBuf, +fb: P.U64, +b: C_stage0_std_arena.AllocBuf, +o: C_stage0_std_arena.AllocBuf, +raw_mode: Bool) -> U32:
  match cond:
    case True{}:
      _ = C_stage0_std_arena.PageArena.free(arena)
      {6 : U32}
    case False{}:
      +dur = M_props.RenderProps.get_duration(props)
      +start = run_video.if_81(U32.is_gt(M_props.RenderProps.get_frame_start(props), dur), dur, props)
      +end_raw = run_video.if_82(U32.is_gt(M_props.RenderProps.get_frame_end(props), dur), dur, props)
      +end = run_video.if_83(U32.is_lt(end_raw, start), start, end_raw)
      +frame = start
      run_video.while_84(U32.to_nat(65536), U32.is_lt(frame, end), frame, end, a, fb, b, o, props, raw_mode, arena)

def run_video.if_79(cond: Bool, +w64: P.U64, +h64: P.U64, +props: M_props.RenderProps, +raw_mode: Bool) -> U32:
  match cond:
    case True{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{77 : U32}, Con{{65 : U32}, Con{{88 : U32}, Con{{95 : U32}, Con{{80 : U32}, Con{{73 : U32}, Con{{88 : U32}, Con{{69 : U32}, Con{{76 : U32}, Con{{83 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      {3 : U32}
    case False{}:
      +fb = P.U64.mul(P.U64.mul(w64, h64), {P.U64{0, 3} : P.U64})
      +arena = C_stage0_std_arena.PageArena.new()
      +a = C_stage0_std_arena.PageArena.alloc_bytes(arena, fb)
      +b = C_stage0_std_arena.PageArena.alloc_bytes(arena, fb)
      +o = C_stage0_std_arena.PageArena.alloc_bytes(arena, fb)
      run_video.if_80(((P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(a), {P.U64{0, 0} : P.U64}) || P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(b), {P.U64{0, 0} : P.U64})) || P.U64.is_eq(C_stage0_std_arena.AllocBuf.get_ptr_addr(o), {P.U64{0, 0} : P.U64})), arena, props, a, fb, b, o, raw_mode)

def run_video(+props: M_props.RenderProps, +raw_mode: Bool, +max_pixels: P.U64) -> U32:
  +w64 = P.U64.from_u32(M_props.RenderProps.get_width(props))
  +h64 = P.U64.from_u32(M_props.RenderProps.get_height(props))
  run_video.if_79((((U32.is_eq(M_props.RenderProps.get_width(props), {0 : U32}) || U32.is_eq(M_props.RenderProps.get_height(props), {0 : U32})) || P.U64.is_gt(P.U64.mul(w64, h64), max_pixels)) || P.U64.is_gt(P.U64.mul(w64, h64), {P.U64{536870911, 4294967295} : P.U64})), w64, h64, props, raw_mode)

def run_from_input.if_88(cond: Bool, +input: List<&2, U32>) -> M_props.RenderProps:
  match cond:
    case True{}:
      +p = M_props.RenderProps.defaults()
      p
    case False{}:
      M_props.parse_props(input)

def run_from_input.match_89(+scrut: M_props.RenderMode, +render_props: M_props.RenderProps, +opts: CliOpts, +input: List<&2, U32>) -> U32:
  match scrut:
    case M_props.RenderMode.Audio{}:
      run_audio(render_props)
    case M_props.RenderMode.RawFrames{}:
      run_video(render_props, {True{} : Bool}, CliOpts.get_max_pixels(opts))
    case M_props.RenderMode.Video{}:
      run_video(render_props, {False{} : Bool}, CliOpts.get_max_pixels(opts))
    case M_props.RenderMode.SceneDsl{}:
      M_dsl.run_dsl(input, CliOpts.asset_root_slice(opts), CliOpts.get_max_pixels(opts))

def run_from_input(+opts: CliOpts, +input: List<&2, U32>) -> U32:
  +render_props = run_from_input.if_88(P.U64.is_gt(CliOpts.get_input_path_len(opts), {P.U64{0, 0} : P.U64}), input)
  run_from_input.match_89(M_props.RenderProps.get_mode(render_props), render_props, opts, input)

def main.if_93(cond: Bool) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      {2 : U32}

def main.if_94(cond: Bool, +opts: CliOpts, +arena: C_stage0_std_arena.PageArena) -> Maybe<&2, C_stage0_std_arena.AllocBuf>:
  match cond:
    case True{}:
      read_file_arena(CliOpts.input_path_slice(opts), arena)
    case False{}:
      read_stdin_arena(arena)

def main.match_95(+scrut: Maybe<&2, C_stage0_std_arena.AllocBuf>, +opts: CliOpts, +arena: C_stage0_std_arena.PageArena) -> U32:
  match scrut:
    case Some{+v}:
      +buf = v
      +input = C_stage0_std_arena.byte_view(buf)
      +rc = run_from_input(opts, input)
      _ = C_stage0_std_arena.PageArena.free(arena)
      rc
    case None{}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{83 : U32}, Con{{84 : U32}, Con{{68 : U32}, Con{{73 : U32}, Con{{78 : U32}, Con{{95 : U32}, Con{{82 : U32}, Con{{69 : U32}, Con{{65 : U32}, Con{{68 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}} : List<&2, U32>}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      _ = C_stage0_std_arena.PageArena.free(arena)
      {1 : U32}

def main.if_92(cond: Bool, +opts: CliOpts) -> U32:
  match cond:
    case True{}:
      main.if_93(self_test())
    case False{}:
      +arena = C_stage0_std_arena.PageArena.new()
      +b = main.if_94(P.U64.is_gt(CliOpts.get_input_path_len(opts), {P.U64{0, 0} : P.U64}), opts, arena)
      main.match_95(b, opts, arena)

def main.if_91(cond: Bool, +opts: CliOpts) -> U32:
  match cond:
    case True{}:
      _ = print_usage()
      {0 : U32}
    case False{}:
      main.if_92(CliOpts.get_self_test_only(opts), opts)

def main.match_90(+scrut: Result<&2, &2, U32, CliOpts>) -> U32:
  match scrut:
    case Done{+o}:
      +opts = o
      main.if_91(CliOpts.get_help(opts), opts)
    case Fail{+rc}:
      _ = M_io.write_json_diag({Con{{69 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{95 : U32}, Con{{85 : U32}, Con{{78 : U32}, Con{{75 : U32}, Con{{78 : U32}, Con{{79 : U32}, Con{{87 : U32}, Con{{78 : U32}, Con{{95 : U32}, Con{{70 : U32}, Con{{76 : U32}, Con{{65 : U32}, Con{{71 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}} : List<&2, U32>}, {0 : U32}, {0 : U32}, {0 : U32}, {Nil{} : List<&2, U32>})
      rc

def main() -> U32:
  +argc = C_stage0_std_env.argc()
  main.match_90(parse_cli(argc))
