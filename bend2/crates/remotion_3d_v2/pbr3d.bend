import Base
import ../../rt/prim.bend as P
import ../remotion_animate/fixed.bend as C_remotion_animate_fixed
import ./math3d_v2.bend as M_math3d_v2
import ./shadow3d.bend as M_shadow3d

type Color4 is Data:
  Color4{r: P.I64, g: P.I64, b: P.I64, a: P.I64}

def Color4.get_r(s: Color4) -> P.I64:
  match s:
    case Color4{r, _, _, _}:
      r

def Color4.get_g(s: Color4) -> P.I64:
  match s:
    case Color4{_, g, _, _}:
      g

def Color4.get_b(s: Color4) -> P.I64:
  match s:
    case Color4{_, _, b, _}:
      b

def Color4.get_a(s: Color4) -> P.I64:
  match s:
    case Color4{_, _, _, a}:
      a

type Rgb3 is Data:
  Rgb3{r: P.I64, g: P.I64, b: P.I64}

def Rgb3.get_r(s: Rgb3) -> P.I64:
  match s:
    case Rgb3{r, _, _}:
      r

def Rgb3.get_g(s: Rgb3) -> P.I64:
  match s:
    case Rgb3{_, g, _}:
      g

def Rgb3.get_b(s: Rgb3) -> P.I64:
  match s:
    case Rgb3{_, _, b}:
      b

type RgbOut is Data:
  RgbOut{r: U32, g: U32, b: U32}

def RgbOut.get_r(s: RgbOut) -> U32:
  match s:
    case RgbOut{r, _, _}:
      r

def RgbOut.get_g(s: RgbOut) -> U32:
  match s:
    case RgbOut{_, g, _}:
      g

def RgbOut.get_b(s: RgbOut) -> U32:
  match s:
    case RgbOut{_, _, b}:
      b

type MatInfo is Data:
  MatInfo{base_r: P.I64, base_g: P.I64, base_b: P.I64, base_a: P.I64, metallic: P.I64, roughness: P.I64, shininess: P.I64, alpha_mode: P.I64, alpha_cutoff: P.I64, wrap_clamp: P.I64, tex_off: U32, tex_w: U32, tex_h: U32, tex_enabled: U32, u_scale: P.I64, v_scale: P.I64, u_off: P.I64, v_off: P.I64}

def MatInfo.get_base_r(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{base_r, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      base_r

def MatInfo.get_base_g(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, base_g, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      base_g

def MatInfo.get_base_b(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, base_b, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      base_b

def MatInfo.get_base_a(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, base_a, _, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      base_a

def MatInfo.get_metallic(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, metallic, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      metallic

def MatInfo.get_roughness(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, roughness, _, _, _, _, _, _, _, _, _, _, _, _}:
      roughness

def MatInfo.get_shininess(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, _, shininess, _, _, _, _, _, _, _, _, _, _, _}:
      shininess

def MatInfo.get_alpha_mode(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, _, _, alpha_mode, _, _, _, _, _, _, _, _, _, _}:
      alpha_mode

def MatInfo.get_alpha_cutoff(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, alpha_cutoff, _, _, _, _, _, _, _, _, _}:
      alpha_cutoff

def MatInfo.get_wrap_clamp(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, wrap_clamp, _, _, _, _, _, _, _, _}:
      wrap_clamp

def MatInfo.get_tex_off(s: MatInfo) -> U32:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, _, tex_off, _, _, _, _, _, _, _}:
      tex_off

def MatInfo.get_tex_w(s: MatInfo) -> U32:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, _, _, tex_w, _, _, _, _, _, _}:
      tex_w

def MatInfo.get_tex_h(s: MatInfo) -> U32:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, _, _, _, tex_h, _, _, _, _, _}:
      tex_h

def MatInfo.get_tex_enabled(s: MatInfo) -> U32:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, _, _, _, _, tex_enabled, _, _, _, _}:
      tex_enabled

def MatInfo.get_u_scale(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, _, _, _, _, _, u_scale, _, _, _}:
      u_scale

def MatInfo.get_v_scale(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, v_scale, _, _}:
      v_scale

def MatInfo.get_u_off(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, u_off, _}:
      u_off

def MatInfo.get_v_off(s: MatInfo) -> P.I64:
  match s:
    case MatInfo{_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, v_off}:
      v_off

type ShadeCfg is Data:
  ShadeCfg{model: U32, shadow_enabled: U32, shadow_light_idx: U32, sm_w: U32, sm_h: U32, shadow_bias: P.I64, cam_x: P.I64, cam_y: P.I64, cam_z: P.I64, amb_r: P.I64, amb_g: P.I64, amb_b: P.I64, shininess_global: P.I64, shadow_vp: M_math3d_v2.Mat4}

def ShadeCfg.get_model(s: ShadeCfg) -> U32:
  match s:
    case ShadeCfg{model, _, _, _, _, _, _, _, _, _, _, _, _, _}:
      model

def ShadeCfg.get_shadow_enabled(s: ShadeCfg) -> U32:
  match s:
    case ShadeCfg{_, shadow_enabled, _, _, _, _, _, _, _, _, _, _, _, _}:
      shadow_enabled

def ShadeCfg.get_shadow_light_idx(s: ShadeCfg) -> U32:
  match s:
    case ShadeCfg{_, _, shadow_light_idx, _, _, _, _, _, _, _, _, _, _, _}:
      shadow_light_idx

def ShadeCfg.get_sm_w(s: ShadeCfg) -> U32:
  match s:
    case ShadeCfg{_, _, _, sm_w, _, _, _, _, _, _, _, _, _, _}:
      sm_w

def ShadeCfg.get_sm_h(s: ShadeCfg) -> U32:
  match s:
    case ShadeCfg{_, _, _, _, sm_h, _, _, _, _, _, _, _, _, _}:
      sm_h

def ShadeCfg.get_shadow_bias(s: ShadeCfg) -> P.I64:
  match s:
    case ShadeCfg{_, _, _, _, _, shadow_bias, _, _, _, _, _, _, _, _}:
      shadow_bias

def ShadeCfg.get_cam_x(s: ShadeCfg) -> P.I64:
  match s:
    case ShadeCfg{_, _, _, _, _, _, cam_x, _, _, _, _, _, _, _}:
      cam_x

def ShadeCfg.get_cam_y(s: ShadeCfg) -> P.I64:
  match s:
    case ShadeCfg{_, _, _, _, _, _, _, cam_y, _, _, _, _, _, _}:
      cam_y

def ShadeCfg.get_cam_z(s: ShadeCfg) -> P.I64:
  match s:
    case ShadeCfg{_, _, _, _, _, _, _, _, cam_z, _, _, _, _, _}:
      cam_z

def ShadeCfg.get_amb_r(s: ShadeCfg) -> P.I64:
  match s:
    case ShadeCfg{_, _, _, _, _, _, _, _, _, amb_r, _, _, _, _}:
      amb_r

def ShadeCfg.get_amb_g(s: ShadeCfg) -> P.I64:
  match s:
    case ShadeCfg{_, _, _, _, _, _, _, _, _, _, amb_g, _, _, _}:
      amb_g

def ShadeCfg.get_amb_b(s: ShadeCfg) -> P.I64:
  match s:
    case ShadeCfg{_, _, _, _, _, _, _, _, _, _, _, amb_b, _, _}:
      amb_b

def ShadeCfg.get_shininess_global(s: ShadeCfg) -> P.I64:
  match s:
    case ShadeCfg{_, _, _, _, _, _, _, _, _, _, _, _, shininess_global, _}:
      shininess_global

def ShadeCfg.get_shadow_vp(s: ShadeCfg) -> M_math3d_v2.Mat4:
  match s:
    case ShadeCfg{_, _, _, _, _, _, _, _, _, _, _, _, _, shadow_vp}:
      shadow_vp

type Frag is Data:
  Frag{wx: P.I64, wy: P.I64, wz: P.I64, nx: P.I64, ny: P.I64, nz: P.I64, u: P.I64, v: P.I64}

def Frag.get_wx(s: Frag) -> P.I64:
  match s:
    case Frag{wx, _, _, _, _, _, _, _}:
      wx

def Frag.get_wy(s: Frag) -> P.I64:
  match s:
    case Frag{_, wy, _, _, _, _, _, _}:
      wy

def Frag.get_wz(s: Frag) -> P.I64:
  match s:
    case Frag{_, _, wz, _, _, _, _, _}:
      wz

def Frag.get_nx(s: Frag) -> P.I64:
  match s:
    case Frag{_, _, _, nx, _, _, _, _}:
      nx

def Frag.get_ny(s: Frag) -> P.I64:
  match s:
    case Frag{_, _, _, _, ny, _, _, _}:
      ny

def Frag.get_nz(s: Frag) -> P.I64:
  match s:
    case Frag{_, _, _, _, _, nz, _, _}:
      nz

def Frag.get_u(s: Frag) -> P.I64:
  match s:
    case Frag{_, _, _, _, _, _, u, _}:
      u

def Frag.get_v(s: Frag) -> P.I64:
  match s:
    case Frag{_, _, _, _, _, _, _, v}:
      v

type LightSample is Data:
  LightSample{lx: P.I64, ly: P.I64, lz: P.I64, r: P.I64, g: P.I64, b: P.I64}

def LightSample.get_lx(s: LightSample) -> P.I64:
  match s:
    case LightSample{lx, _, _, _, _, _}:
      lx

def LightSample.get_ly(s: LightSample) -> P.I64:
  match s:
    case LightSample{_, ly, _, _, _, _}:
      ly

def LightSample.get_lz(s: LightSample) -> P.I64:
  match s:
    case LightSample{_, _, lz, _, _, _}:
      lz

def LightSample.get_r(s: LightSample) -> P.I64:
  match s:
    case LightSample{_, _, _, r, _, _}:
      r

def LightSample.get_g(s: LightSample) -> P.I64:
  match s:
    case LightSample{_, _, _, _, g, _}:
      g

def LightSample.get_b(s: LightSample) -> P.I64:
  match s:
    case LightSample{_, _, _, _, _, b}:
      b

def SRGB_LUT() -> List<&2, U32>:
  {Con{{0 : U32}, Con{{3 : U32}, Con{{6 : U32}, Con{{10 : U32}, Con{{13 : U32}, Con{{15 : U32}, Con{{18 : U32}, Con{{20 : U32}, Con{{22 : U32}, Con{{23 : U32}, Con{{25 : U32}, Con{{27 : U32}, Con{{28 : U32}, Con{{30 : U32}, Con{{31 : U32}, Con{{32 : U32}, Con{{34 : U32}, Con{{35 : U32}, Con{{36 : U32}, Con{{37 : U32}, Con{{38 : U32}, Con{{39 : U32}, Con{{40 : U32}, Con{{41 : U32}, Con{{42 : U32}, Con{{43 : U32}, Con{{44 : U32}, Con{{45 : U32}, Con{{46 : U32}, Con{{47 : U32}, Con{{48 : U32}, Con{{49 : U32}, Con{{49 : U32}, Con{{50 : U32}, Con{{51 : U32}, Con{{52 : U32}, Con{{53 : U32}, Con{{53 : U32}, Con{{54 : U32}, Con{{55 : U32}, Con{{56 : U32}, Con{{56 : U32}, Con{{57 : U32}, Con{{58 : U32}, Con{{58 : U32}, Con{{59 : U32}, Con{{60 : U32}, Con{{61 : U32}, Con{{61 : U32}, Con{{62 : U32}, Con{{62 : U32}, Con{{63 : U32}, Con{{64 : U32}, Con{{64 : U32}, Con{{65 : U32}, Con{{66 : U32}, Con{{66 : U32}, Con{{67 : U32}, Con{{67 : U32}, Con{{68 : U32}, Con{{68 : U32}, Con{{69 : U32}, Con{{70 : U32}, Con{{70 : U32}, Con{{71 : U32}, Con{{71 : U32}, Con{{72 : U32}, Con{{72 : U32}, Con{{73 : U32}, Con{{73 : U32}, Con{{74 : U32}, Con{{74 : U32}, Con{{75 : U32}, Con{{76 : U32}, Con{{76 : U32}, Con{{77 : U32}, Con{{77 : U32}, Con{{78 : U32}, Con{{78 : U32}, Con{{79 : U32}, Con{{79 : U32}, Con{{79 : U32}, Con{{80 : U32}, Con{{80 : U32}, Con{{81 : U32}, Con{{81 : U32}, Con{{82 : U32}, Con{{82 : U32}, Con{{83 : U32}, Con{{83 : U32}, Con{{84 : U32}, Con{{84 : U32}, Con{{85 : U32}, Con{{85 : U32}, Con{{85 : U32}, Con{{86 : U32}, Con{{86 : U32}, Con{{87 : U32}, Con{{87 : U32}, Con{{88 : U32}, Con{{88 : U32}, Con{{88 : U32}, Con{{89 : U32}, Con{{89 : U32}, Con{{90 : U32}, Con{{90 : U32}, Con{{91 : U32}, Con{{91 : U32}, Con{{91 : U32}, Con{{92 : U32}, Con{{92 : U32}, Con{{93 : U32}, Con{{93 : U32}, Con{{93 : U32}, Con{{94 : U32}, Con{{94 : U32}, Con{{95 : U32}, Con{{95 : U32}, Con{{95 : U32}, Con{{96 : U32}, Con{{96 : U32}, Con{{97 : U32}, Con{{97 : U32}, Con{{97 : U32}, Con{{98 : U32}, Con{{98 : U32}, Con{{98 : U32}, Con{{99 : U32}, Con{{99 : U32}, Con{{99 : U32}, Con{{100 : U32}, Con{{100 : U32}, Con{{101 : U32}, Con{{101 : U32}, Con{{101 : U32}, Con{{102 : U32}, Con{{102 : U32}, Con{{102 : U32}, Con{{103 : U32}, Con{{103 : U32}, Con{{103 : U32}, Con{{104 : U32}, Con{{104 : U32}, Con{{104 : U32}, Con{{105 : U32}, Con{{105 : U32}, Con{{106 : U32}, Con{{106 : U32}, Con{{106 : U32}, Con{{107 : U32}, Con{{107 : U32}, Con{{107 : U32}, Con{{108 : U32}, Con{{108 : U32}, Con{{108 : U32}, Con{{109 : U32}, Con{{109 : U32}, Con{{109 : U32}, Con{{110 : U32}, Con{{110 : U32}, Con{{110 : U32}, Con{{110 : U32}, Con{{111 : U32}, Con{{111 : U32}, Con{{111 : U32}, Con{{112 : U32}, Con{{112 : U32}, Con{{112 : U32}, Con{{113 : U32}, Con{{113 : U32}, Con{{113 : U32}, Con{{114 : U32}, Con{{114 : U32}, Con{{114 : U32}, Con{{115 : U32}, Con{{115 : U32}, Con{{115 : U32}, Con{{115 : U32}, Con{{116 : U32}, Con{{116 : U32}, Con{{116 : U32}, Con{{117 : U32}, Con{{117 : U32}, Con{{117 : U32}, Con{{118 : U32}, Con{{118 : U32}, Con{{118 : U32}, Con{{118 : U32}, Con{{119 : U32}, Con{{119 : U32}, Con{{119 : U32}, Con{{120 : U32}, Con{{120 : U32}, Con{{120 : U32}, Con{{121 : U32}, Con{{121 : U32}, Con{{121 : U32}, Con{{121 : U32}, Con{{122 : U32}, Con{{122 : U32}, Con{{122 : U32}, Con{{123 : U32}, Con{{123 : U32}, Con{{123 : U32}, Con{{123 : U32}, Con{{124 : U32}, Con{{124 : U32}, Con{{124 : U32}, Con{{125 : U32}, Con{{125 : U32}, Con{{125 : U32}, Con{{125 : U32}, Con{{126 : U32}, Con{{126 : U32}, Con{{126 : U32}, Con{{126 : U32}, Con{{127 : U32}, Con{{127 : U32}, Con{{127 : U32}, Con{{128 : U32}, Con{{128 : U32}, Con{{128 : U32}, Con{{128 : U32}, Con{{129 : U32}, Con{{129 : U32}, Con{{129 : U32}, Con{{129 : U32}, Con{{130 : U32}, Con{{130 : U32}, Con{{130 : U32}, Con{{130 : U32}, Con{{131 : U32}, Con{{131 : U32}, Con{{131 : U32}, Con{{131 : U32}, Con{{132 : U32}, Con{{132 : U32}, Con{{132 : U32}, Con{{133 : U32}, Con{{133 : U32}, Con{{133 : U32}, Con{{133 : U32}, Con{{134 : U32}, Con{{134 : U32}, Con{{134 : U32}, Con{{134 : U32}, Con{{135 : U32}, Con{{135 : U32}, Con{{135 : U32}, Con{{135 : U32}, Con{{136 : U32}, Con{{136 : U32}, Con{{136 : U32}, Con{{136 : U32}, Con{{137 : U32}, Con{{137 : U32}, Con{{137 : U32}, Con{{137 : U32}, Con{{138 : U32}, Con{{138 : U32}, Con{{138 : U32}, Con{{138 : U32}, Con{{138 : U32}, Con{{139 : U32}, Con{{139 : U32}, Con{{139 : U32}, Con{{139 : U32}, Con{{140 : U32}, Con{{140 : U32}, Con{{140 : U32}, Con{{140 : U32}, Con{{141 : U32}, Con{{141 : U32}, Con{{141 : U32}, Con{{141 : U32}, Con{{142 : U32}, Con{{142 : U32}, Con{{142 : U32}, Con{{142 : U32}, Con{{143 : U32}, Con{{143 : U32}, Con{{143 : U32}, Con{{143 : U32}, Con{{143 : U32}, Con{{144 : U32}, Con{{144 : U32}, Con{{144 : U32}, Con{{144 : U32}, Con{{145 : U32}, Con{{145 : U32}, Con{{145 : U32}, Con{{145 : U32}, Con{{146 : U32}, Con{{146 : U32}, Con{{146 : U32}, Con{{146 : U32}, Con{{146 : U32}, Con{{147 : U32}, Con{{147 : U32}, Con{{147 : U32}, Con{{147 : U32}, Con{{148 : U32}, Con{{148 : U32}, Con{{148 : U32}, Con{{148 : U32}, Con{{148 : U32}, Con{{149 : U32}, Con{{149 : U32}, Con{{149 : U32}, Con{{149 : U32}, Con{{150 : U32}, Con{{150 : U32}, Con{{150 : U32}, Con{{150 : U32}, Con{{150 : U32}, Con{{151 : U32}, Con{{151 : U32}, Con{{151 : U32}, Con{{151 : U32}, Con{{152 : U32}, Con{{152 : U32}, Con{{152 : U32}, Con{{152 : U32}, Con{{152 : U32}, Con{{153 : U32}, Con{{153 : U32}, Con{{153 : U32}, Con{{153 : U32}, Con{{153 : U32}, Con{{154 : U32}, Con{{154 : U32}, Con{{154 : U32}, Con{{154 : U32}, Con{{155 : U32}, Con{{155 : U32}, Con{{155 : U32}, Con{{155 : U32}, Con{{155 : U32}, Con{{156 : U32}, Con{{156 : U32}, Con{{156 : U32}, Con{{156 : U32}, Con{{156 : U32}, Con{{157 : U32}, Con{{157 : U32}, Con{{157 : U32}, Con{{157 : U32}, Con{{157 : U32}, Con{{158 : U32}, Con{{158 : U32}, Con{{158 : U32}, Con{{158 : U32}, Con{{158 : U32}, Con{{159 : U32}, Con{{159 : U32}, Con{{159 : U32}, Con{{159 : U32}, Con{{159 : U32}, Con{{160 : U32}, Con{{160 : U32}, Con{{160 : U32}, Con{{160 : U32}, Con{{160 : U32}, Con{{161 : U32}, Con{{161 : U32}, Con{{161 : U32}, Con{{161 : U32}, Con{{161 : U32}, Con{{162 : U32}, Con{{162 : U32}, Con{{162 : U32}, Con{{162 : U32}, Con{{162 : U32}, Con{{163 : U32}, Con{{163 : U32}, Con{{163 : U32}, Con{{163 : U32}, Con{{163 : U32}, Con{{164 : U32}, Con{{164 : U32}, Con{{164 : U32}, Con{{164 : U32}, Con{{164 : U32}, Con{{165 : U32}, Con{{165 : U32}, Con{{165 : U32}, Con{{165 : U32}, Con{{165 : U32}, Con{{166 : U32}, Con{{166 : U32}, Con{{166 : U32}, Con{{166 : U32}, Con{{166 : U32}, Con{{167 : U32}, Con{{167 : U32}, Con{{167 : U32}, Con{{167 : U32}, Con{{167 : U32}, Con{{168 : U32}, Con{{168 : U32}, Con{{168 : U32}, Con{{168 : U32}, Con{{168 : U32}, Con{{168 : U32}, Con{{169 : U32}, Con{{169 : U32}, Con{{169 : U32}, Con{{169 : U32}, Con{{169 : U32}, Con{{170 : U32}, Con{{170 : U32}, Con{{170 : U32}, Con{{170 : U32}, Con{{170 : U32}, Con{{171 : U32}, Con{{171 : U32}, Con{{171 : U32}, Con{{171 : U32}, Con{{171 : U32}, Con{{171 : U32}, Con{{172 : U32}, Con{{172 : U32}, Con{{172 : U32}, Con{{172 : U32}, Con{{172 : U32}, Con{{173 : U32}, Con{{173 : U32}, Con{{173 : U32}, Con{{173 : U32}, Con{{173 : U32}, Con{{173 : U32}, Con{{174 : U32}, Con{{174 : U32}, Con{{174 : U32}, Con{{174 : U32}, Con{{174 : U32}, Con{{175 : U32}, Con{{175 : U32}, Con{{175 : U32}, Con{{175 : U32}, Con{{175 : U32}, Con{{175 : U32}, Con{{176 : U32}, Con{{176 : U32}, Con{{176 : U32}, Con{{176 : U32}, Con{{176 : U32}, Con{{177 : U32}, Con{{177 : U32}, Con{{177 : U32}, Con{{177 : U32}, Con{{177 : U32}, Con{{177 : U32}, Con{{178 : U32}, Con{{178 : U32}, Con{{178 : U32}, Con{{178 : U32}, Con{{178 : U32}, Con{{178 : U32}, Con{{179 : U32}, Con{{179 : U32}, Con{{179 : U32}, Con{{179 : U32}, Con{{179 : U32}, Con{{179 : U32}, Con{{180 : U32}, Con{{180 : U32}, Con{{180 : U32}, Con{{180 : U32}, Con{{180 : U32}, Con{{181 : U32}, Con{{181 : U32}, Con{{181 : U32}, Con{{181 : U32}, Con{{181 : U32}, Con{{181 : U32}, Con{{182 : U32}, Con{{182 : U32}, Con{{182 : U32}, Con{{182 : U32}, Con{{182 : U32}, Con{{182 : U32}, Con{{183 : U32}, Con{{183 : U32}, Con{{183 : U32}, Con{{183 : U32}, Con{{183 : U32}, Con{{183 : U32}, Con{{184 : U32}, Con{{184 : U32}, Con{{184 : U32}, Con{{184 : U32}, Con{{184 : U32}, Con{{184 : U32}, Con{{185 : U32}, Con{{185 : U32}, Con{{185 : U32}, Con{{185 : U32}, Con{{185 : U32}, Con{{185 : U32}, Con{{186 : U32}, Con{{186 : U32}, Con{{186 : U32}, Con{{186 : U32}, Con{{186 : U32}, Con{{186 : U32}, Con{{187 : U32}, Con{{187 : U32}, Con{{187 : U32}, Con{{187 : U32}, Con{{187 : U32}, Con{{187 : U32}, Con{{188 : U32}, Con{{188 : U32}, Con{{188 : U32}, Con{{188 : U32}, Con{{188 : U32}, Con{{188 : U32}, Con{{189 : U32}, Con{{189 : U32}, Con{{189 : U32}, Con{{189 : U32}, Con{{189 : U32}, Con{{189 : U32}, Con{{190 : U32}, Con{{190 : U32}, Con{{190 : U32}, Con{{190 : U32}, Con{{190 : U32}, Con{{190 : U32}, Con{{191 : U32}, Con{{191 : U32}, Con{{191 : U32}, Con{{191 : U32}, Con{{191 : U32}, Con{{191 : U32}, Con{{191 : U32}, Con{{192 : U32}, Con{{192 : U32}, Con{{192 : U32}, Con{{192 : U32}, Con{{192 : U32}, Con{{192 : U32}, Con{{193 : U32}, Con{{193 : U32}, Con{{193 : U32}, Con{{193 : U32}, Con{{193 : U32}, Con{{193 : U32}, Con{{194 : U32}, Con{{194 : U32}, Con{{194 : U32}, Con{{194 : U32}, Con{{194 : U32}, Con{{194 : U32}, Con{{194 : U32}, Con{{195 : U32}, Con{{195 : U32}, Con{{195 : U32}, Con{{195 : U32}, Con{{195 : U32}, Con{{195 : U32}, Con{{196 : U32}, Con{{196 : U32}, Con{{196 : U32}, Con{{196 : U32}, Con{{196 : U32}, Con{{196 : U32}, Con{{197 : U32}, Con{{197 : U32}, Con{{197 : U32}, Con{{197 : U32}, Con{{197 : U32}, Con{{197 : U32}, Con{{197 : U32}, Con{{198 : U32}, Con{{198 : U32}, Con{{198 : U32}, Con{{198 : U32}, Con{{198 : U32}, Con{{198 : U32}, Con{{199 : U32}, Con{{199 : U32}, Con{{199 : U32}, Con{{199 : U32}, Con{{199 : U32}, Con{{199 : U32}, Con{{199 : U32}, Con{{200 : U32}, Con{{200 : U32}, Con{{200 : U32}, Con{{200 : U32}, Con{{200 : U32}, Con{{200 : U32}, Con{{200 : U32}, Con{{201 : U32}, Con{{201 : U32}, Con{{201 : U32}, Con{{201 : U32}, Con{{201 : U32}, Con{{201 : U32}, Con{{202 : U32}, Con{{202 : U32}, Con{{202 : U32}, Con{{202 : U32}, Con{{202 : U32}, Con{{202 : U32}, Con{{202 : U32}, Con{{203 : U32}, Con{{203 : U32}, Con{{203 : U32}, Con{{203 : U32}, Con{{203 : U32}, Con{{203 : U32}, Con{{203 : U32}, Con{{204 : U32}, Con{{204 : U32}, Con{{204 : U32}, Con{{204 : U32}, Con{{204 : U32}, Con{{204 : U32}, Con{{204 : U32}, Con{{205 : U32}, Con{{205 : U32}, Con{{205 : U32}, Con{{205 : U32}, Con{{205 : U32}, Con{{205 : U32}, Con{{206 : U32}, Con{{206 : U32}, Con{{206 : U32}, Con{{206 : U32}, Con{{206 : U32}, Con{{206 : U32}, Con{{206 : U32}, Con{{207 : U32}, Con{{207 : U32}, Con{{207 : U32}, Con{{207 : U32}, Con{{207 : U32}, Con{{207 : U32}, Con{{207 : U32}, Con{{208 : U32}, Con{{208 : U32}, Con{{208 : U32}, Con{{208 : U32}, Con{{208 : U32}, Con{{208 : U32}, Con{{208 : U32}, Con{{209 : U32}, Con{{209 : U32}, Con{{209 : U32}, Con{{209 : U32}, Con{{209 : U32}, Con{{209 : U32}, Con{{209 : U32}, Con{{210 : U32}, Con{{210 : U32}, Con{{210 : U32}, Con{{210 : U32}, Con{{210 : U32}, Con{{210 : U32}, Con{{210 : U32}, Con{{211 : U32}, Con{{211 : U32}, Con{{211 : U32}, Con{{211 : U32}, Con{{211 : U32}, Con{{211 : U32}, Con{{211 : U32}, Con{{212 : U32}, Con{{212 : U32}, Con{{212 : U32}, Con{{212 : U32}, Con{{212 : U32}, Con{{212 : U32}, Con{{212 : U32}, Con{{212 : U32}, Con{{213 : U32}, Con{{213 : U32}, Con{{213 : U32}, Con{{213 : U32}, Con{{213 : U32}, Con{{213 : U32}, Con{{213 : U32}, Con{{214 : U32}, Con{{214 : U32}, Con{{214 : U32}, Con{{214 : U32}, Con{{214 : U32}, Con{{214 : U32}, Con{{214 : U32}, Con{{215 : U32}, Con{{215 : U32}, Con{{215 : U32}, Con{{215 : U32}, Con{{215 : U32}, Con{{215 : U32}, Con{{215 : U32}, Con{{216 : U32}, Con{{216 : U32}, Con{{216 : U32}, Con{{216 : U32}, Con{{216 : U32}, Con{{216 : U32}, Con{{216 : U32}, Con{{216 : U32}, Con{{217 : U32}, Con{{217 : U32}, Con{{217 : U32}, Con{{217 : U32}, Con{{217 : U32}, Con{{217 : U32}, Con{{217 : U32}, Con{{218 : U32}, Con{{218 : U32}, Con{{218 : U32}, Con{{218 : U32}, Con{{218 : U32}, Con{{218 : U32}, Con{{218 : U32}, Con{{219 : U32}, Con{{219 : U32}, Con{{219 : U32}, Con{{219 : U32}, Con{{219 : U32}, Con{{219 : U32}, Con{{219 : U32}, Con{{219 : U32}, Con{{220 : U32}, Con{{220 : U32}, Con{{220 : U32}, Con{{220 : U32}, Con{{220 : U32}, Con{{220 : U32}, Con{{220 : U32}, Con{{221 : U32}, Con{{221 : U32}, Con{{221 : U32}, Con{{221 : U32}, Con{{221 : U32}, Con{{221 : U32}, Con{{221 : U32}, Con{{221 : U32}, Con{{222 : U32}, Con{{222 : U32}, Con{{222 : U32}, Con{{222 : U32}, Con{{222 : U32}, Con{{222 : U32}, Con{{222 : U32}, Con{{222 : U32}, Con{{223 : U32}, Con{{223 : U32}, Con{{223 : U32}, Con{{223 : U32}, Con{{223 : U32}, Con{{223 : U32}, Con{{223 : U32}, Con{{224 : U32}, Con{{224 : U32}, Con{{224 : U32}, Con{{224 : U32}, Con{{224 : U32}, Con{{224 : U32}, Con{{224 : U32}, Con{{224 : U32}, Con{{225 : U32}, Con{{225 : U32}, Con{{225 : U32}, Con{{225 : U32}, Con{{225 : U32}, Con{{225 : U32}, Con{{225 : U32}, Con{{225 : U32}, Con{{226 : U32}, Con{{226 : U32}, Con{{226 : U32}, Con{{226 : U32}, Con{{226 : U32}, Con{{226 : U32}, Con{{226 : U32}, Con{{227 : U32}, Con{{227 : U32}, Con{{227 : U32}, Con{{227 : U32}, Con{{227 : U32}, Con{{227 : U32}, Con{{227 : U32}, Con{{227 : U32}, Con{{228 : U32}, Con{{228 : U32}, Con{{228 : U32}, Con{{228 : U32}, Con{{228 : U32}, Con{{228 : U32}, Con{{228 : U32}, Con{{228 : U32}, Con{{229 : U32}, Con{{229 : U32}, Con{{229 : U32}, Con{{229 : U32}, Con{{229 : U32}, Con{{229 : U32}, Con{{229 : U32}, Con{{229 : U32}, Con{{230 : U32}, Con{{230 : U32}, Con{{230 : U32}, Con{{230 : U32}, Con{{230 : U32}, Con{{230 : U32}, Con{{230 : U32}, Con{{230 : U32}, Con{{231 : U32}, Con{{231 : U32}, Con{{231 : U32}, Con{{231 : U32}, Con{{231 : U32}, Con{{231 : U32}, Con{{231 : U32}, Con{{231 : U32}, Con{{232 : U32}, Con{{232 : U32}, Con{{232 : U32}, Con{{232 : U32}, Con{{232 : U32}, Con{{232 : U32}, Con{{232 : U32}, Con{{232 : U32}, Con{{233 : U32}, Con{{233 : U32}, Con{{233 : U32}, Con{{233 : U32}, Con{{233 : U32}, Con{{233 : U32}, Con{{233 : U32}, Con{{233 : U32}, Con{{234 : U32}, Con{{234 : U32}, Con{{234 : U32}, Con{{234 : U32}, Con{{234 : U32}, Con{{234 : U32}, Con{{234 : U32}, Con{{234 : U32}, Con{{235 : U32}, Con{{235 : U32}, Con{{235 : U32}, Con{{235 : U32}, Con{{235 : U32}, Con{{235 : U32}, Con{{235 : U32}, Con{{235 : U32}, Con{{236 : U32}, Con{{236 : U32}, Con{{236 : U32}, Con{{236 : U32}, Con{{236 : U32}, Con{{236 : U32}, Con{{236 : U32}, Con{{236 : U32}, Con{{236 : U32}, Con{{237 : U32}, Con{{237 : U32}, Con{{237 : U32}, Con{{237 : U32}, Con{{237 : U32}, Con{{237 : U32}, Con{{237 : U32}, Con{{237 : U32}, Con{{238 : U32}, Con{{238 : U32}, Con{{238 : U32}, Con{{238 : U32}, Con{{238 : U32}, Con{{238 : U32}, Con{{238 : U32}, Con{{238 : U32}, Con{{239 : U32}, Con{{239 : U32}, Con{{239 : U32}, Con{{239 : U32}, Con{{239 : U32}, Con{{239 : U32}, Con{{239 : U32}, Con{{239 : U32}, Con{{239 : U32}, Con{{240 : U32}, Con{{240 : U32}, Con{{240 : U32}, Con{{240 : U32}, Con{{240 : U32}, Con{{240 : U32}, Con{{240 : U32}, Con{{240 : U32}, Con{{241 : U32}, Con{{241 : U32}, Con{{241 : U32}, Con{{241 : U32}, Con{{241 : U32}, Con{{241 : U32}, Con{{241 : U32}, Con{{241 : U32}, Con{{241 : U32}, Con{{242 : U32}, Con{{242 : U32}, Con{{242 : U32}, Con{{242 : U32}, Con{{242 : U32}, Con{{242 : U32}, Con{{242 : U32}, Con{{242 : U32}, Con{{243 : U32}, Con{{243 : U32}, Con{{243 : U32}, Con{{243 : U32}, Con{{243 : U32}, Con{{243 : U32}, Con{{243 : U32}, Con{{243 : U32}, Con{{243 : U32}, Con{{244 : U32}, Con{{244 : U32}, Con{{244 : U32}, Con{{244 : U32}, Con{{244 : U32}, Con{{244 : U32}, Con{{244 : U32}, Con{{244 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{245 : U32}, Con{{246 : U32}, Con{{246 : U32}, Con{{246 : U32}, Con{{246 : U32}, Con{{246 : U32}, Con{{246 : U32}, Con{{246 : U32}, Con{{246 : U32}, Con{{246 : U32}, Con{{247 : U32}, Con{{247 : U32}, Con{{247 : U32}, Con{{247 : U32}, Con{{247 : U32}, Con{{247 : U32}, Con{{247 : U32}, Con{{247 : U32}, Con{{248 : U32}, Con{{248 : U32}, Con{{248 : U32}, Con{{248 : U32}, Con{{248 : U32}, Con{{248 : U32}, Con{{248 : U32}, Con{{248 : U32}, Con{{248 : U32}, Con{{249 : U32}, Con{{249 : U32}, Con{{249 : U32}, Con{{249 : U32}, Con{{249 : U32}, Con{{249 : U32}, Con{{249 : U32}, Con{{249 : U32}, Con{{249 : U32}, Con{{250 : U32}, Con{{250 : U32}, Con{{250 : U32}, Con{{250 : U32}, Con{{250 : U32}, Con{{250 : U32}, Con{{250 : U32}, Con{{250 : U32}, Con{{250 : U32}, Con{{251 : U32}, Con{{251 : U32}, Con{{251 : U32}, Con{{251 : U32}, Con{{251 : U32}, Con{{251 : U32}, Con{{251 : U32}, Con{{251 : U32}, Con{{251 : U32}, Con{{252 : U32}, Con{{252 : U32}, Con{{252 : U32}, Con{{252 : U32}, Con{{252 : U32}, Con{{252 : U32}, Con{{252 : U32}, Con{{252 : U32}, Con{{252 : U32}, Con{{253 : U32}, Con{{253 : U32}, Con{{253 : U32}, Con{{253 : U32}, Con{{253 : U32}, Con{{253 : U32}, Con{{253 : U32}, Con{{253 : U32}, Con{{253 : U32}, Con{{254 : U32}, Con{{254 : U32}, Con{{254 : U32}, Con{{254 : U32}, Con{{254 : U32}, Con{{254 : U32}, Con{{254 : U32}, Con{{254 : U32}, Con{{254 : U32}, Con{{255 : U32}, Con{{255 : U32}, Con{{255 : U32}, Con{{255 : U32}, Con{{255 : U32}, {Nil{} : List<&2, U32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, U32>}

def slice_i64.if_1(cond: Bool, +s: List<&2, P.I64>, +i: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.List.get_i64(s, P.U64.to_u32(i))
    case False{}:
      {P.I64{0, 0} : P.I64}

def slice_i64(+s: List<&2, P.I64>, +i: P.U64) -> P.I64:
  slice_i64.if_1(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(P.I64, s))), s, i)

def slice_u32.if_2(cond: Bool, +s: List<&2, U32>, +i: P.U64) -> U32:
  match cond:
    case True{}:
      P.List.get_u32(s, P.U64.to_u32(i))
    case False{}:
      {0 : U32}

def slice_u32(+s: List<&2, U32>, +i: P.U64) -> U32:
  slice_u32.if_2(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, s))), s, i)

def slice_u8.if_3(cond: Bool, +s: List<&2, U32>, +i: P.U64) -> P.I64:
  match cond:
    case True{}:
      P.I64.from_u32(P.List.get_u32(s, P.U64.to_u32(i)))
    case False{}:
      {P.I64{0, 0} : P.I64}

def slice_u8(+s: List<&2, U32>, +i: P.U64) -> P.I64:
  slice_u8.if_3(P.U64.is_lt(i, P.U64.from_u32(P.List.len_u32(U32, s))), s, i)

def load_mat_info.if_5(cond: Bool, +metallic: P.I64, +mat_rgba: List<&2, U32>, +ro: P.U64, +roughness: P.I64, +mat_params: List<&2, P.I64>, +po: P.U64, +mat_tex_meta: List<&2, U32>, +to: P.U64, +mat_uv_xform: List<&2, P.I64>, +uo: P.U64) -> MatInfo:
  match cond:
    case True{}:
      +metallic = {P.I64{0, 0} : P.I64}
      {MatInfo{slice_u8(mat_rgba, ro), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 1} : P.U64})), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 2} : P.U64})), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 3} : P.U64})), metallic, roughness, slice_i64(mat_params, P.U64.add(po, {P.U64{0, 3} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 4} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 5} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 7} : P.U64})), slice_u32(mat_tex_meta, to), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 1} : P.U64})), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 2} : P.U64})), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 3} : P.U64})), slice_i64(mat_uv_xform, uo), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 1} : P.U64})), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 2} : P.U64})), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 3} : P.U64}))} : MatInfo}
    case False{}:
      {MatInfo{slice_u8(mat_rgba, ro), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 1} : P.U64})), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 2} : P.U64})), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 3} : P.U64})), metallic, roughness, slice_i64(mat_params, P.U64.add(po, {P.U64{0, 3} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 4} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 5} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 7} : P.U64})), slice_u32(mat_tex_meta, to), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 1} : P.U64})), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 2} : P.U64})), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 3} : P.U64})), slice_i64(mat_uv_xform, uo), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 1} : P.U64})), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 2} : P.U64})), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 3} : P.U64}))} : MatInfo}

def load_mat_info.if_6(cond: Bool, +metallic: P.I64, +mat_rgba: List<&2, U32>, +ro: P.U64, +roughness: P.I64, +mat_params: List<&2, P.I64>, +po: P.U64, +mat_tex_meta: List<&2, U32>, +to: P.U64, +mat_uv_xform: List<&2, P.I64>, +uo: P.U64) -> MatInfo:
  match cond:
    case True{}:
      +metallic = {P.I64{0, 0} : P.I64}
      {MatInfo{slice_u8(mat_rgba, ro), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 1} : P.U64})), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 2} : P.U64})), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 3} : P.U64})), metallic, roughness, slice_i64(mat_params, P.U64.add(po, {P.U64{0, 3} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 4} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 5} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 7} : P.U64})), slice_u32(mat_tex_meta, to), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 1} : P.U64})), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 2} : P.U64})), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 3} : P.U64})), slice_i64(mat_uv_xform, uo), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 1} : P.U64})), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 2} : P.U64})), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 3} : P.U64}))} : MatInfo}
    case False{}:
      {MatInfo{slice_u8(mat_rgba, ro), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 1} : P.U64})), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 2} : P.U64})), slice_u8(mat_rgba, P.U64.add(ro, {P.U64{0, 3} : P.U64})), metallic, roughness, slice_i64(mat_params, P.U64.add(po, {P.U64{0, 3} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 4} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 5} : P.U64})), slice_i64(mat_params, P.U64.add(po, {P.U64{0, 7} : P.U64})), slice_u32(mat_tex_meta, to), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 1} : P.U64})), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 2} : P.U64})), slice_u32(mat_tex_meta, P.U64.add(to, {P.U64{0, 3} : P.U64})), slice_i64(mat_uv_xform, uo), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 1} : P.U64})), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 2} : P.U64})), slice_i64(mat_uv_xform, P.U64.add(uo, {P.U64{0, 3} : P.U64}))} : MatInfo}

def load_mat_info.if_4(cond: Bool, +roughness: P.I64, +metallic: P.I64, +mat_rgba: List<&2, U32>, +ro: P.U64, +mat_params: List<&2, P.I64>, +po: P.U64, +mat_tex_meta: List<&2, U32>, +to: P.U64, +mat_uv_xform: List<&2, P.I64>, +uo: P.U64) -> MatInfo:
  match cond:
    case True{}:
      +roughness = {P.I64{0, 2621} : P.I64}
      load_mat_info.if_5(P.I64.is_lt(metallic, {P.I64{0, 0} : P.I64}), metallic, mat_rgba, ro, roughness, mat_params, po, mat_tex_meta, to, mat_uv_xform, uo)
    case False{}:
      load_mat_info.if_6(P.I64.is_lt(metallic, {P.I64{0, 0} : P.I64}), metallic, mat_rgba, ro, roughness, mat_params, po, mat_tex_meta, to, mat_uv_xform, uo)

def load_mat_info(+mat_rgba: List<&2, U32>, +mat_params: List<&2, P.I64>, +mat_tex_meta: List<&2, U32>, +mat_uv_xform: List<&2, P.I64>, +idx: P.U64) -> MatInfo:
  +ro = P.U64.mul(idx, {P.U64{0, 4} : P.U64})
  +po = P.U64.mul(idx, {P.U64{0, 8} : P.U64})
  +to = P.U64.mul(idx, {P.U64{0, 4} : P.U64})
  +uo = P.U64.mul(idx, {P.U64{0, 4} : P.U64})
  +metallic = C_remotion_animate_fixed.clamp_i64(slice_i64(mat_params, po), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +roughness = C_remotion_animate_fixed.clamp_i64(slice_i64(mat_params, P.U64.add(po, {P.U64{0, 1} : P.U64})), {P.I64{0, 2621} : P.I64}, C_remotion_animate_fixed.SCALE())
  load_mat_info.if_4(P.I64.is_lt(roughness, {P.I64{0, 2621} : P.I64}), roughness, metallic, mat_rgba, ro, mat_params, po, mat_tex_meta, to, mat_uv_xform, uo)

def srgb_encode_byte.if_8(cond: Bool, +idx: P.I64) -> U32:
  match cond:
    case True{}:
      +idx = {P.I64{0, 1023} : P.I64}
      P.List.get_u32(SRGB_LUT(), P.U64.to_u32(P.I64.to_u64(idx)))
    case False{}:
      P.List.get_u32(SRGB_LUT(), P.U64.to_u32(P.I64.to_u64(idx)))

def srgb_encode_byte.if_9(cond: Bool, +idx: P.I64) -> U32:
  match cond:
    case True{}:
      +idx = {P.I64{0, 1023} : P.I64}
      P.List.get_u32(SRGB_LUT(), P.U64.to_u32(P.I64.to_u64(idx)))
    case False{}:
      P.List.get_u32(SRGB_LUT(), P.U64.to_u32(P.I64.to_u64(idx)))

def srgb_encode_byte.if_7(cond: Bool, +idx: P.I64) -> U32:
  match cond:
    case True{}:
      +idx = {P.I64{0, 0} : P.I64}
      srgb_encode_byte.if_8(P.I64.is_gt(idx, {P.I64{0, 1023} : P.I64}), idx)
    case False{}:
      srgb_encode_byte.if_9(P.I64.is_gt(idx, {P.I64{0, 1023} : P.I64}), idx)

def srgb_encode_byte(+linear_q16: P.I64) -> U32:
  +x = C_remotion_animate_fixed.clamp_i64(linear_q16, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +idx = P.I64.div(P.I64.add(P.I64.mul(x, {P.I64{0, 1023} : P.I64}), P.I64.div(C_remotion_animate_fixed.SCALE(), {P.I64{0, 2} : P.I64})), C_remotion_animate_fixed.SCALE())
  srgb_encode_byte.if_7(P.I64.is_lt(idx, {P.I64{0, 0} : P.I64}), idx)

def linearize_u8(+u: P.I64) -> P.I64:
  +x = P.I64.div(P.I64.mul(C_remotion_animate_fixed.clamp_i64(u, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}), C_remotion_animate_fixed.SCALE()), {P.I64{0, 255} : P.I64})
  P.I64.sar(P.I64.mul(x, x), {16 : U32})

def combine_bytes(+src: P.I64, +base: P.I64) -> P.I64:
  P.I64.div(P.I64.mul(C_remotion_animate_fixed.clamp_i64(src, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}), C_remotion_animate_fixed.clamp_i64(base, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})), {P.I64{0, 255} : P.I64})

def wrap_coord.if_13(cond: Bool, +sz: P.I64, +c: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(sz, {P.I64{0, 1} : P.I64})
    case False{}:
      P.I64.div(c, C_remotion_animate_fixed.SCALE())

def wrap_coord.if_12(cond: Bool, +c: P.I64, +sz: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      wrap_coord.if_13(P.I64.is_ge(c, P.I64.mul(sz, C_remotion_animate_fixed.SCALE())), sz, c)

def wrap_coord.if_14(cond: Bool, +r: P.I64, +period: P.I64) -> P.I64:
  match cond:
    case True{}:
      +r = P.I64.add(r, period)
      P.I64.div(r, C_remotion_animate_fixed.SCALE())
    case False{}:
      P.I64.div(r, C_remotion_animate_fixed.SCALE())

def wrap_coord.if_11(cond: Bool, +c: P.I64, +sz: P.I64) -> P.I64:
  match cond:
    case True{}:
      wrap_coord.if_12(P.I64.is_le(c, {P.I64{0, 0} : P.I64}), c, sz)
    case False{}:
      +period = P.I64.mul(sz, C_remotion_animate_fixed.SCALE())
      +r = P.I64.mod(c, period)
      wrap_coord.if_14(P.I64.is_lt(r, {P.I64{0, 0} : P.I64}), r, period)

def wrap_coord.if_10(cond: Bool, +wrap_clamp: P.I64, +c: P.I64, +sz: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      wrap_coord.if_11(P.I64.is_ne(wrap_clamp, {P.I64{0, 0} : P.I64}), c, sz)

def wrap_coord(+c: P.I64, +size: U32, +wrap_clamp: P.I64) -> P.I64:
  +sz = P.I64.from_u32(size)
  wrap_coord.if_10(P.I64.is_le(sz, {P.I64{0, 0} : P.I64}), wrap_clamp, c, sz)

def sample_texture.if_16(cond: Bool, +tex_rgba: List<&2, U32>, +idx: P.U64) -> Color4:
  match cond:
    case True{}:
      {Color4{{P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}} : Color4}
    case False{}:
      {Color4{P.I64.from_u32(P.List.get_u32(tex_rgba, P.U64.to_u32(idx))), P.I64.from_u32(P.List.get_u32(tex_rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 1} : P.U64})))), P.I64.from_u32(P.List.get_u32(tex_rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 2} : P.U64})))), P.I64.from_u32(P.List.get_u32(tex_rgba, P.U64.to_u32(P.U64.add(idx, {P.U64{0, 3} : P.U64}))))} : Color4}

def sample_texture.if_15(cond: Bool, +m: MatInfo, +ty: P.I64, +tw: P.U64, +tx: P.I64, +tex_rgba: List<&2, U32>) -> Color4:
  match cond:
    case True{}:
      {Color4{{P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}} : Color4}
    case False{}:
      +off = P.U64.from_u32(MatInfo.get_tex_off(m))
      +idx = P.U64.add(off, P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(ty), tw), P.I64.to_u64(tx)), {P.U64{0, 4} : P.U64}))
      sample_texture.if_16(P.U64.is_ge(P.U64.add(idx, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, tex_rgba))), tex_rgba, idx)

def sample_texture(+m: MatInfo, +u: P.I64, +v: P.I64, +tex_rgba: List<&2, U32>) -> Color4:
  +uu = P.I64.add(P.I64.sar(P.I64.mul(u, MatInfo.get_u_scale(m)), {16 : U32}), MatInfo.get_u_off(m))
  +vv = P.I64.add(P.I64.sar(P.I64.mul(v, MatInfo.get_v_scale(m)), {16 : U32}), MatInfo.get_v_off(m))
  +tx = wrap_coord(P.I64.mul(uu, P.I64.from_u32(MatInfo.get_tex_w(m))), MatInfo.get_tex_w(m), MatInfo.get_wrap_clamp(m))
  +ty = wrap_coord(P.I64.mul(vv, P.I64.from_u32(MatInfo.get_tex_h(m))), MatInfo.get_tex_h(m), MatInfo.get_wrap_clamp(m))
  +tw = P.U64.from_u32(MatInfo.get_tex_w(m))
  +th = P.U64.from_u32(MatInfo.get_tex_h(m))
  sample_texture.if_15(((P.U64.is_eq(tw, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(th, {P.U64{0, 0} : P.U64})) || U32.is_eq(MatInfo.get_tex_enabled(m), {0 : U32})), m, ty, tw, tx, tex_rgba)

def fetch_src_color.if_17(cond: Bool, +m: MatInfo, +frag: Frag, +tex_rgba: List<&2, U32>) -> Color4:
  match cond:
    case True{}:
      sample_texture(m, Frag.get_u(frag), Frag.get_v(frag), tex_rgba)
    case False{}:
      {Color4{{P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}, {P.I64{0, 255} : P.I64}} : Color4}

def fetch_src_color(+frag: Frag, +m: MatInfo, +tex_rgba: List<&2, U32>) -> Color4:
  fetch_src_color.if_17(U32.is_ne(MatInfo.get_tex_enabled(m), {0 : U32}), m, frag, tex_rgba)

def mix_q16(+a: P.I64, +b: P.I64, +t: P.I64) -> P.I64:
  P.I64.add(a, P.I64.sar(P.I64.mul(P.I64.sub(b, a), C_remotion_animate_fixed.clamp_i64(t, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())), {16 : U32}))

def base_linear(+src: Color4, +m: MatInfo) -> Rgb3:
  +fr = P.I64.div(P.I64.mul(C_remotion_animate_fixed.clamp_i64(MatInfo.get_base_r(m), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}), C_remotion_animate_fixed.SCALE()), {P.I64{0, 255} : P.I64})
  +fg = P.I64.div(P.I64.mul(C_remotion_animate_fixed.clamp_i64(MatInfo.get_base_g(m), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}), C_remotion_animate_fixed.SCALE()), {P.I64{0, 255} : P.I64})
  +fb = P.I64.div(P.I64.mul(C_remotion_animate_fixed.clamp_i64(MatInfo.get_base_b(m), {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}), C_remotion_animate_fixed.SCALE()), {P.I64{0, 255} : P.I64})
  {Rgb3{M_math3d_v2.q16_mul(linearize_u8(Color4.get_r(src)), fr), M_math3d_v2.q16_mul(linearize_u8(Color4.get_g(src)), fg), M_math3d_v2.q16_mul(linearize_u8(Color4.get_b(src)), fb)} : Rgb3}

def f0_linear(+base: Rgb3, +metallic: P.I64) -> Rgb3:
  {Rgb3{mix_q16({P.I64{0, 2621} : P.I64}, Rgb3.get_r(base), metallic), mix_q16({P.I64{0, 2621} : P.I64}, Rgb3.get_g(base), metallic), mix_q16({P.I64{0, 2621} : P.I64}, Rgb3.get_b(base), metallic)} : Rgb3}

def d_ggx.if_18(cond: Bool, +t2: P.I64, +a2: P.I64) -> P.I64:
  match cond:
    case True{}:
      +t2 = {P.I64{0, 1024} : P.I64}
      +num = P.I64.mul(a2, C_remotion_animate_fixed.SCALE())
      +q = P.I64.div(P.I64.mul(num, C_remotion_animate_fixed.SCALE()), t2)
      +d = P.I64.div(P.I64.mul(q, C_remotion_animate_fixed.SCALE()), M_math3d_v2.PI_Q16())
      C_remotion_animate_fixed.clamp_i64(d, {P.I64{0, 0} : P.I64}, P.I64.mul({P.I64{0, 32} : P.I64}, C_remotion_animate_fixed.SCALE()))
    case False{}:
      +num = P.I64.mul(a2, C_remotion_animate_fixed.SCALE())
      +q = P.I64.div(P.I64.mul(num, C_remotion_animate_fixed.SCALE()), t2)
      +d = P.I64.div(P.I64.mul(q, C_remotion_animate_fixed.SCALE()), M_math3d_v2.PI_Q16())
      C_remotion_animate_fixed.clamp_i64(d, {P.I64{0, 0} : P.I64}, P.I64.mul({P.I64{0, 32} : P.I64}, C_remotion_animate_fixed.SCALE()))

def d_ggx(+ndoth: P.I64, +rough: P.I64) -> P.I64:
  +nh = C_remotion_animate_fixed.clamp_i64(ndoth, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +a = M_math3d_v2.q16_mul(rough, rough)
  +a2 = M_math3d_v2.q16_mul(a, a)
  +n2 = P.I64.sar(P.I64.mul(nh, nh), {16 : U32})
  +t = P.I64.add(P.I64.sar(P.I64.mul(n2, P.I64.sub(a2, C_remotion_animate_fixed.SCALE())), {16 : U32}), C_remotion_animate_fixed.SCALE())
  +t2 = P.I64.mul(t, t)
  d_ggx.if_18(P.I64.is_lt(t2, {P.I64{0, 1024} : P.I64}), t2, a2)

def g1_smith.if_19(cond: Bool, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      den

def g1_smith(+x: P.I64, +k: P.I64) -> P.I64:
  +xc = C_remotion_animate_fixed.clamp_i64(x, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +den = P.I64.add(P.I64.sar(P.I64.mul(xc, P.I64.sub(C_remotion_animate_fixed.SCALE(), k)), {16 : U32}), k)
  +ds = g1_smith.if_19(P.I64.is_lt(den, {P.I64{0, 1} : P.I64}), den)
  C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(xc, C_remotion_animate_fixed.SCALE()), ds), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())

def g_smith(+ndotv: P.I64, +ndotl: P.I64, +rough: P.I64) -> P.I64:
  +r1 = P.I64.add(C_remotion_animate_fixed.clamp_i64(rough, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()), C_remotion_animate_fixed.SCALE())
  +k = P.I64.div(P.I64.sar(P.I64.mul(r1, r1), {16 : U32}), {P.I64{0, 8} : P.I64})
  +gv = g1_smith(ndotv, k)
  +gl = g1_smith(ndotl, k)
  M_math3d_v2.q16_mul(gv, gl)

def schlick_f(+f0: P.I64, +vdoth: P.I64) -> P.I64:
  +f0c = C_remotion_animate_fixed.clamp_i64(f0, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +t = P.I64.sub(C_remotion_animate_fixed.SCALE(), C_remotion_animate_fixed.clamp_i64(vdoth, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +t2 = P.I64.sar(P.I64.mul(t, t), {16 : U32})
  +t4 = P.I64.sar(P.I64.mul(t2, t2), {16 : U32})
  +t5 = P.I64.sar(P.I64.mul(t4, t), {16 : U32})
  C_remotion_animate_fixed.clamp_i64(P.I64.add(f0c, P.I64.sar(P.I64.mul(P.I64.sub(C_remotion_animate_fixed.SCALE(), f0c), t5), {16 : U32})), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())

def pbr_channel.if_20(cond: Bool, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 64} : P.I64}
    case False{}:
      den

def pbr_channel(+base_c: P.I64, +f0_c: P.I64, +metallic: P.I64, +d_val: P.I64, +g_val: P.I64, +ndotl: P.I64, +ndotv: P.I64, +vdoth: P.I64) -> P.I64:
  +f = schlick_f(f0_c, vdoth)
  +kd = P.I64.sar(P.I64.mul(P.I64.sub(C_remotion_animate_fixed.SCALE(), f), P.I64.sub(C_remotion_animate_fixed.SCALE(), metallic)), {16 : U32})
  +t1 = M_math3d_v2.q16_mul(kd, base_c)
  +t2 = M_math3d_v2.q16_mul(t1, M_math3d_v2.INV_PI_Q16())
  +diff = M_math3d_v2.q16_mul(t2, ndotl)
  +num = M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(d_val, g_val), f)
  +den = P.I64.mul({P.I64{0, 4} : P.I64}, C_remotion_animate_fixed.clamp_i64(ndotv, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +ds = pbr_channel.if_20(P.I64.is_lt(den, {P.I64{0, 64} : P.I64}), den)
  +spec_raw = P.I64.div(P.I64.mul(num, C_remotion_animate_fixed.SCALE()), ds)
  +spec = C_remotion_animate_fixed.clamp_i64(spec_raw, {P.I64{0, 0} : P.I64}, P.I64.mul({P.I64{0, 32} : P.I64}, C_remotion_animate_fixed.SCALE()))
  P.I64.add(diff, spec)

def light_sample.if_24(cond: Bool, +att: P.I64, +d2: P.I64, +l: M_math3d_v2.Vec3, +cr: P.I64, +cg: P.I64, +cb: P.I64) -> Maybe<&2, LightSample>:
  match cond:
    case True{}:
      +att = P.I64.div(P.I64.mul(C_remotion_animate_fixed.SCALE(), C_remotion_animate_fixed.SCALE()), d2)
      {Some{{LightSample{M_math3d_v2.Vec3.get_x(l), M_math3d_v2.Vec3.get_y(l), M_math3d_v2.Vec3.get_z(l), M_math3d_v2.q16_mul(cr, att), M_math3d_v2.q16_mul(cg, att), M_math3d_v2.q16_mul(cb, att)} : LightSample}} : Maybe<&2, LightSample>}
    case False{}:
      {Some{{LightSample{M_math3d_v2.Vec3.get_x(l), M_math3d_v2.Vec3.get_y(l), M_math3d_v2.Vec3.get_z(l), M_math3d_v2.q16_mul(cr, att), M_math3d_v2.q16_mul(cg, att), M_math3d_v2.q16_mul(cb, att)} : LightSample}} : Maybe<&2, LightSample>}

def light_sample.if_23(cond: Bool, +d: M_math3d_v2.Vec3, +len: P.I64, +cr: P.I64, +cg: P.I64, +cb: P.I64) -> Maybe<&2, LightSample>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, LightSample>}
    case False{}:
      +l = M_math3d_v2.vec3_normalize(d)
      +d2 = P.I64.sar(P.I64.mul(len, len), {16 : U32})
      +att = C_remotion_animate_fixed.SCALE()
      light_sample.if_24(P.I64.is_gt(d2, C_remotion_animate_fixed.SCALE()), att, d2, l, cr, cg, cb)

def light_sample.if_22(cond: Bool, +px: P.I64, +py: P.I64, +pz: P.I64, +cr: P.I64, +cg: P.I64, +cb: P.I64, +frag: Frag) -> Maybe<&2, LightSample>:
  match cond:
    case True{}:
      +l = M_math3d_v2.vec3_normalize(M_math3d_v2.vec3(px, py, pz))
      {Some{{LightSample{M_math3d_v2.Vec3.get_x(l), M_math3d_v2.Vec3.get_y(l), M_math3d_v2.Vec3.get_z(l), cr, cg, cb} : LightSample}} : Maybe<&2, LightSample>}
    case False{}:
      +dx = P.I64.sub(px, Frag.get_wx(frag))
      +dy = P.I64.sub(py, Frag.get_wy(frag))
      +dz = P.I64.sub(pz, Frag.get_wz(frag))
      +d = M_math3d_v2.vec3(dx, dy, dz)
      +len = M_math3d_v2.vec3_len(d)
      light_sample.if_23(P.I64.is_le(len, {P.I64{0, 0} : P.I64}), d, len, cr, cg, cb)

def light_sample.if_21(cond: Bool, +light_pd: List<&2, P.I64>, +po: P.U64, +light_col: List<&2, P.I64>, +co: P.U64, +frag: Frag) -> Maybe<&2, LightSample>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, LightSample>}
    case False{}:
      +px = P.List.get_i64(light_pd, P.U64.to_u32(po))
      +py = P.List.get_i64(light_pd, P.U64.to_u32(P.U64.add(po, {P.U64{0, 1} : P.U64})))
      +pz = P.List.get_i64(light_pd, P.U64.to_u32(P.U64.add(po, {P.U64{0, 2} : P.U64})))
      +kind = P.List.get_i64(light_pd, P.U64.to_u32(P.U64.add(po, {P.U64{0, 3} : P.U64})))
      +cr = C_remotion_animate_fixed.clamp_i64(P.List.get_i64(light_col, P.U64.to_u32(co)), {P.I64{0, 0} : P.I64}, P.I64.mul({P.I64{0, 64} : P.I64}, C_remotion_animate_fixed.SCALE()))
      +cg = C_remotion_animate_fixed.clamp_i64(P.List.get_i64(light_col, P.U64.to_u32(P.U64.add(co, {P.U64{0, 1} : P.U64}))), {P.I64{0, 0} : P.I64}, P.I64.mul({P.I64{0, 64} : P.I64}, C_remotion_animate_fixed.SCALE()))
      +cb = C_remotion_animate_fixed.clamp_i64(P.List.get_i64(light_col, P.U64.to_u32(P.U64.add(co, {P.U64{0, 2} : P.U64}))), {P.I64{0, 0} : P.I64}, P.I64.mul({P.I64{0, 64} : P.I64}, C_remotion_animate_fixed.SCALE()))
      light_sample.if_22(P.I64.is_eq(kind, {P.I64{0, 0} : P.I64}), px, py, pz, cr, cg, cb, frag)

def light_sample(+frag: Frag, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +i: P.U64) -> Maybe<&2, LightSample>:
  +po = P.U64.mul(i, {P.U64{0, 4} : P.U64})
  +co = P.U64.mul(i, {P.U64{0, 3} : P.U64})
  light_sample.if_21((P.U64.is_ge(P.U64.add(po, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, light_pd))) || P.U64.is_ge(P.U64.add(co, {P.U64{0, 2} : P.U64}), P.U64.from_u32(P.List.len_u32(P.I64, light_col)))), light_pd, po, light_col, co, frag)

def shadow_factor.if_25(cond: Bool, +scfg: ShadeCfg, +frag: Frag, +shadow_zbuf: List<&2, P.I32>) -> P.I64:
  match cond:
    case True{}:
      C_remotion_animate_fixed.SCALE()
    case False{}:
      M_shadow3d.sample_shadow(ShadeCfg.get_shadow_vp(scfg), Frag.get_wx(frag), Frag.get_wy(frag), Frag.get_wz(frag), ShadeCfg.get_sm_w(scfg), ShadeCfg.get_sm_h(scfg), ShadeCfg.get_shadow_bias(scfg), shadow_zbuf)

def shadow_factor(+scfg: ShadeCfg, +frag: Frag, +shadow_zbuf: List<&2, P.I32>) -> P.I64:
  shadow_factor.if_25(((U32.is_eq(ShadeCfg.get_shadow_enabled(scfg), {0 : U32}) || U32.is_eq(ShadeCfg.get_sm_w(scfg), {0 : U32})) || U32.is_eq(ShadeCfg.get_sm_h(scfg), {0 : U32})), scfg, frag, shadow_zbuf)

def pbr_add_light.if_26(cond: Bool, +acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +l: M_math3d_v2.Vec3, +m: MatInfo, +ndotl: P.I64, +base: Rgb3, +f0: Rgb3, +ld: LightSample, +sf: P.I64) -> Rgb3:
  match cond:
    case True{}:
      acc
    case False{}:
      +ndotv = C_remotion_animate_fixed.clamp_i64(M_math3d_v2.vec3_dot(n, v), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +h = M_math3d_v2.vec3_normalize(M_math3d_v2.vec3_add(l, v))
      +ndoth = C_remotion_animate_fixed.clamp_i64(M_math3d_v2.vec3_dot(n, h), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +vdoth = C_remotion_animate_fixed.clamp_i64(M_math3d_v2.vec3_dot(v, h), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +d = d_ggx(ndoth, MatInfo.get_roughness(m))
      +g = g_smith(ndotv, ndotl, MatInfo.get_roughness(m))
      +rr = pbr_channel(Rgb3.get_r(base), Rgb3.get_r(f0), MatInfo.get_metallic(m), d, g, ndotl, ndotv, vdoth)
      +rg = pbr_channel(Rgb3.get_g(base), Rgb3.get_g(f0), MatInfo.get_metallic(m), d, g, ndotl, ndotv, vdoth)
      +rb = pbr_channel(Rgb3.get_b(base), Rgb3.get_b(f0), MatInfo.get_metallic(m), d, g, ndotl, ndotv, vdoth)
      {Rgb3{P.I64.add(Rgb3.get_r(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(rr, LightSample.get_r(ld)), sf)), P.I64.add(Rgb3.get_g(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(rg, LightSample.get_g(ld)), sf)), P.I64.add(Rgb3.get_b(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(rb, LightSample.get_b(ld)), sf))} : Rgb3}

def pbr_add_light(+acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +base: Rgb3, +f0: Rgb3, +m: MatInfo, +ld: LightSample, +sf: P.I64) -> Rgb3:
  +l = M_math3d_v2.vec3(LightSample.get_lx(ld), LightSample.get_ly(ld), LightSample.get_lz(ld))
  +ndotl = C_remotion_animate_fixed.clamp_i64(M_math3d_v2.vec3_dot(n, l), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  pbr_add_light.if_26(P.I64.is_le(ndotl, {P.I64{0, 0} : P.I64}), acc, n, v, l, m, ndotl, base, f0, ld, sf)

def tm_channel.if_27(cond: Bool, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 1} : P.I64}
    case False{}:
      den

def tm_channel(+x: P.I64) -> P.I64:
  +xc = C_remotion_animate_fixed.clamp_i64(x, {P.I64{0, 0} : P.I64}, P.I64.mul({P.I64{0, 64} : P.I64}, C_remotion_animate_fixed.SCALE()))
  +x2 = P.I64.sar(P.I64.mul(xc, xc), {16 : U32})
  +num = P.I64.add(P.I64.sar(P.I64.mul({P.I64{0, 164495} : P.I64}, x2), {16 : U32}), P.I64.sar(P.I64.mul({P.I64{0, 1966} : P.I64}, xc), {16 : U32}))
  +den = P.I64.add(P.I64.add(P.I64.sar(P.I64.mul({P.I64{0, 159252} : P.I64}, x2), {16 : U32}), P.I64.sar(P.I64.mul({P.I64{0, 38666} : P.I64}, xc), {16 : U32})), {P.I64{0, 9175} : P.I64})
  +ds = tm_channel.if_27(P.I64.is_lt(den, {P.I64{0, 1} : P.I64}), den)
  C_remotion_animate_fixed.clamp_i64(P.I64.div(P.I64.mul(num, C_remotion_animate_fixed.SCALE()), ds), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())

def finish_rgb(+acc: Rgb3) -> RgbOut:
  {RgbOut{srgb_encode_byte(tm_channel(Rgb3.get_r(acc))), srgb_encode_byte(tm_channel(Rgb3.get_g(acc))), srgb_encode_byte(tm_channel(Rgb3.get_b(acc)))} : RgbOut}

def shade_pbr.while_exit_29(+i: P.U64, +n_lights: P.U64, +frag: Frag, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +scfg: ShadeCfg, +sf: P.I64, +acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +base: Rgb3, +f0: Rgb3, +m: MatInfo) -> RgbOut:
  finish_rgb(acc)

def shade_pbr.if_31(cond: Bool, +sf: P.I64) -> P.I64:
  match cond:
    case True{}:
      sf
    case False{}:
      C_remotion_animate_fixed.SCALE()

@unsafe def shade_pbr.match_30(+scrut: Maybe<&2, LightSample>, +scfg: ShadeCfg, +i: P.U64, +sf: P.I64, +acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +base: Rgb3, +f0: Rgb3, +m: MatInfo, +n_lights: P.U64, +_fuel_28: Nat, +frag: Frag, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>) -> RgbOut:
  match scrut:
    case Some{+ld}:
      +use_sf = (U32.is_ne(ShadeCfg.get_shadow_enabled(scfg), {0 : U32}) && (U32.is_eq(ShadeCfg.get_shadow_light_idx(scfg), {4294967295 : U32}) || U32.is_eq(ShadeCfg.get_shadow_light_idx(scfg), P.U64.to_u32(i))))
      +k = shade_pbr.if_31(use_sf, sf)
      +acc = pbr_add_light(acc, n, v, base, f0, m, {LightSample{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : LightSample}, k)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      shade_pbr.while_28(_fuel_28, (P.U64.is_lt(i, n_lights) && P.U64.is_lt(i, {P.U64{0, 64} : P.U64})), i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, f0, m)
    case None{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      shade_pbr.while_28(_fuel_28, (P.U64.is_lt(i, n_lights) && P.U64.is_lt(i, {P.U64{0, 64} : P.U64})), i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, f0, m)

@unsafe def shade_pbr.while_28(_fuel_28: Nat, _cond: Bool, +i: P.U64, +n_lights: P.U64, +frag: Frag, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +scfg: ShadeCfg, +sf: P.I64, +acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +base: Rgb3, +f0: Rgb3, +m: MatInfo) -> RgbOut:
  match _fuel_28 _cond:
    case 0n _:
      shade_pbr.while_exit_29(i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, f0, m)
    case 1n+_ False{}:
      shade_pbr.while_exit_29(i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, f0, m)
    case 1n+_fuel_28 True{}:
      shade_pbr.match_30(light_sample(frag, light_pd, light_col, i), scfg, i, sf, acc, n, v, base, f0, m, n_lights, _fuel_28, frag, light_pd, light_col)

def shade_pbr(+scfg: ShadeCfg, +frag: Frag, +m: MatInfo, +src: Color4, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> RgbOut:
  +base = base_linear(src, m)
  +f0 = f0_linear(base, MatInfo.get_metallic(m))
  +n = M_math3d_v2.vec3_normalize(M_math3d_v2.vec3(Frag.get_nx(frag), Frag.get_ny(frag), Frag.get_nz(frag)))
  +v = M_math3d_v2.vec3_normalize(M_math3d_v2.vec3(P.I64.sub(ShadeCfg.get_cam_x(scfg), Frag.get_wx(frag)), P.I64.sub(ShadeCfg.get_cam_y(scfg), Frag.get_wy(frag)), P.I64.sub(ShadeCfg.get_cam_z(scfg), Frag.get_wz(frag))))
  +emo = P.U64.mul(mat_idx, {P.U64{0, 3} : P.U64})
  +acc = {Rgb3{P.I64.add(M_math3d_v2.q16_mul(ShadeCfg.get_amb_r(scfg), Rgb3.get_r(base)), slice_i64(mat_emissive, emo)), P.I64.add(M_math3d_v2.q16_mul(ShadeCfg.get_amb_g(scfg), Rgb3.get_g(base)), slice_i64(mat_emissive, P.U64.add(emo, {P.U64{0, 1} : P.U64}))), P.I64.add(M_math3d_v2.q16_mul(ShadeCfg.get_amb_b(scfg), Rgb3.get_b(base)), slice_i64(mat_emissive, P.U64.add(emo, {P.U64{0, 2} : P.U64})))} : Rgb3}
  +sf = shadow_factor(scfg, frag, shadow_zbuf)
  +i = {P.U64{0, 0} : P.U64}
  shade_pbr.while_28(U32.to_nat(65536), (P.U64.is_lt(i, n_lights) && P.U64.is_lt(i, {P.U64{0, 64} : P.U64})), i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, f0, m)

def pow_q16.while_exit_33(+e: P.I64, +r: P.I64, +b: P.I64) -> P.I64:
  r

@unsafe def pow_q16.if_34(cond: Bool, +r: P.I64, +b: P.I64, +e: P.I64, +_fuel_32: Nat) -> P.I64:
  match cond:
    case True{}:
      +r = M_math3d_v2.q16_mul(r, b)
      +b = M_math3d_v2.q16_mul(b, b)
      +e = P.I64.div(e, {P.I64{0, 2} : P.I64})
      pow_q16.while_32(_fuel_32, P.I64.is_gt(e, {P.I64{0, 0} : P.I64}), e, r, b)
    case False{}:
      +b = M_math3d_v2.q16_mul(b, b)
      +e = P.I64.div(e, {P.I64{0, 2} : P.I64})
      pow_q16.while_32(_fuel_32, P.I64.is_gt(e, {P.I64{0, 0} : P.I64}), e, r, b)

@unsafe def pow_q16.while_32(_fuel_32: Nat, _cond: Bool, +e: P.I64, +r: P.I64, +b: P.I64) -> P.I64:
  match _fuel_32 _cond:
    case 0n _:
      pow_q16.while_exit_33(e, r, b)
    case 1n+_ False{}:
      pow_q16.while_exit_33(e, r, b)
    case 1n+_fuel_32 True{}:
      pow_q16.if_34(P.I64.is_eq(P.I64.mod(e, {P.I64{0, 2} : P.I64}), {P.I64{0, 1} : P.I64}), r, b, e, _fuel_32)

def pow_q16(+base: P.I64, +exp: P.I64) -> P.I64:
  +e = exp
  +b = C_remotion_animate_fixed.clamp_i64(base, {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  +r = C_remotion_animate_fixed.SCALE()
  pow_q16.while_32(U32.to_nat(65536), P.I64.is_gt(e, {P.I64{0, 0} : P.I64}), e, r, b)

def blinn_add_light.if_37(cond: Bool, +exp: P.I64, +ndoth: P.I64, +base: Rgb3, +ndotl: P.I64, +acc: Rgb3, +ld: LightSample, +sf: P.I64) -> Rgb3:
  match cond:
    case True{}:
      +exp = {P.I64{0, 128} : P.I64}
      +spec = pow_q16(ndoth, exp)
      +dr = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_r(base), ndotl), spec)
      +dg = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_g(base), ndotl), spec)
      +db = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_b(base), ndotl), spec)
      {Rgb3{P.I64.add(Rgb3.get_r(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(dr, LightSample.get_r(ld)), sf)), P.I64.add(Rgb3.get_g(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(dg, LightSample.get_g(ld)), sf)), P.I64.add(Rgb3.get_b(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(db, LightSample.get_b(ld)), sf))} : Rgb3}
    case False{}:
      +spec = pow_q16(ndoth, exp)
      +dr = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_r(base), ndotl), spec)
      +dg = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_g(base), ndotl), spec)
      +db = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_b(base), ndotl), spec)
      {Rgb3{P.I64.add(Rgb3.get_r(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(dr, LightSample.get_r(ld)), sf)), P.I64.add(Rgb3.get_g(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(dg, LightSample.get_g(ld)), sf)), P.I64.add(Rgb3.get_b(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(db, LightSample.get_b(ld)), sf))} : Rgb3}

def blinn_add_light.if_38(cond: Bool, +exp: P.I64, +ndoth: P.I64, +base: Rgb3, +ndotl: P.I64, +acc: Rgb3, +ld: LightSample, +sf: P.I64) -> Rgb3:
  match cond:
    case True{}:
      +exp = {P.I64{0, 128} : P.I64}
      +spec = pow_q16(ndoth, exp)
      +dr = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_r(base), ndotl), spec)
      +dg = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_g(base), ndotl), spec)
      +db = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_b(base), ndotl), spec)
      {Rgb3{P.I64.add(Rgb3.get_r(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(dr, LightSample.get_r(ld)), sf)), P.I64.add(Rgb3.get_g(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(dg, LightSample.get_g(ld)), sf)), P.I64.add(Rgb3.get_b(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(db, LightSample.get_b(ld)), sf))} : Rgb3}
    case False{}:
      +spec = pow_q16(ndoth, exp)
      +dr = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_r(base), ndotl), spec)
      +dg = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_g(base), ndotl), spec)
      +db = P.I64.add(M_math3d_v2.q16_mul(Rgb3.get_b(base), ndotl), spec)
      {Rgb3{P.I64.add(Rgb3.get_r(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(dr, LightSample.get_r(ld)), sf)), P.I64.add(Rgb3.get_g(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(dg, LightSample.get_g(ld)), sf)), P.I64.add(Rgb3.get_b(acc), M_math3d_v2.q16_mul(M_math3d_v2.q16_mul(db, LightSample.get_b(ld)), sf))} : Rgb3}

def blinn_add_light.if_36(cond: Bool, +exp: P.I64, +ndoth: P.I64, +base: Rgb3, +ndotl: P.I64, +acc: Rgb3, +ld: LightSample, +sf: P.I64) -> Rgb3:
  match cond:
    case True{}:
      +exp = {P.I64{0, 1} : P.I64}
      blinn_add_light.if_37(P.I64.is_gt(exp, {P.I64{0, 128} : P.I64}), exp, ndoth, base, ndotl, acc, ld, sf)
    case False{}:
      blinn_add_light.if_38(P.I64.is_gt(exp, {P.I64{0, 128} : P.I64}), exp, ndoth, base, ndotl, acc, ld, sf)

def blinn_add_light.if_35(cond: Bool, +acc: Rgb3, +l: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +n: M_math3d_v2.Vec3, +shininess_q16: P.I64, +base: Rgb3, +ndotl: P.I64, +ld: LightSample, +sf: P.I64) -> Rgb3:
  match cond:
    case True{}:
      acc
    case False{}:
      +h = M_math3d_v2.vec3_normalize(M_math3d_v2.vec3_add(l, v))
      +ndoth = C_remotion_animate_fixed.clamp_i64(M_math3d_v2.vec3_dot(n, h), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
      +exp = P.I64.sar(shininess_q16, {16 : U32})
      blinn_add_light.if_36(P.I64.is_lt(exp, {P.I64{0, 1} : P.I64}), exp, ndoth, base, ndotl, acc, ld, sf)

def blinn_add_light(+acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +base: Rgb3, +shininess_q16: P.I64, +ld: LightSample, +sf: P.I64) -> Rgb3:
  +l = M_math3d_v2.vec3(LightSample.get_lx(ld), LightSample.get_ly(ld), LightSample.get_lz(ld))
  +ndotl = C_remotion_animate_fixed.clamp_i64(M_math3d_v2.vec3_dot(n, l), {P.I64{0, 0} : P.I64}, C_remotion_animate_fixed.SCALE())
  blinn_add_light.if_35(P.I64.is_le(ndotl, {P.I64{0, 0} : P.I64}), acc, l, v, n, shininess_q16, base, ndotl, ld, sf)

def shade_blinn.if_39(cond: Bool, +m: MatInfo, +scfg: ShadeCfg) -> P.I64:
  match cond:
    case True{}:
      MatInfo.get_shininess(m)
    case False{}:
      ShadeCfg.get_shininess_global(scfg)

def shade_blinn.while_exit_41(+i: P.U64, +n_lights: P.U64, +frag: Frag, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +scfg: ShadeCfg, +sf: P.I64, +acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +base: Rgb3, +shin: P.I64) -> RgbOut:
  finish_rgb(acc)

def shade_blinn.if_43(cond: Bool, +sf: P.I64) -> P.I64:
  match cond:
    case True{}:
      sf
    case False{}:
      C_remotion_animate_fixed.SCALE()

@unsafe def shade_blinn.match_42(+scrut: Maybe<&2, LightSample>, +scfg: ShadeCfg, +i: P.U64, +sf: P.I64, +acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +base: Rgb3, +shin: P.I64, +n_lights: P.U64, +_fuel_40: Nat, +frag: Frag, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>) -> RgbOut:
  match scrut:
    case Some{+ld}:
      +use_sf = (U32.is_ne(ShadeCfg.get_shadow_enabled(scfg), {0 : U32}) && (U32.is_eq(ShadeCfg.get_shadow_light_idx(scfg), {4294967295 : U32}) || U32.is_eq(ShadeCfg.get_shadow_light_idx(scfg), P.U64.to_u32(i))))
      +k = shade_blinn.if_43(use_sf, sf)
      +acc = blinn_add_light(acc, n, v, base, shin, {LightSample{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : LightSample}, k)
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      shade_blinn.while_40(_fuel_40, (P.U64.is_lt(i, n_lights) && P.U64.is_lt(i, {P.U64{0, 64} : P.U64})), i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, shin)
    case None{}:
      +i = P.U64.add(i, {P.U64{0, 1} : P.U64})
      shade_blinn.while_40(_fuel_40, (P.U64.is_lt(i, n_lights) && P.U64.is_lt(i, {P.U64{0, 64} : P.U64})), i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, shin)

@unsafe def shade_blinn.while_40(_fuel_40: Nat, _cond: Bool, +i: P.U64, +n_lights: P.U64, +frag: Frag, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +scfg: ShadeCfg, +sf: P.I64, +acc: Rgb3, +n: M_math3d_v2.Vec3, +v: M_math3d_v2.Vec3, +base: Rgb3, +shin: P.I64) -> RgbOut:
  match _fuel_40 _cond:
    case 0n _:
      shade_blinn.while_exit_41(i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, shin)
    case 1n+_ False{}:
      shade_blinn.while_exit_41(i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, shin)
    case 1n+_fuel_40 True{}:
      shade_blinn.match_42(light_sample(frag, light_pd, light_col, i), scfg, i, sf, acc, n, v, base, shin, n_lights, _fuel_40, frag, light_pd, light_col)

def shade_blinn(+scfg: ShadeCfg, +frag: Frag, +m: MatInfo, +src: Color4, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> RgbOut:
  +base = base_linear(src, m)
  +n = M_math3d_v2.vec3_normalize(M_math3d_v2.vec3(Frag.get_nx(frag), Frag.get_ny(frag), Frag.get_nz(frag)))
  +v = M_math3d_v2.vec3_normalize(M_math3d_v2.vec3(P.I64.sub(ShadeCfg.get_cam_x(scfg), Frag.get_wx(frag)), P.I64.sub(ShadeCfg.get_cam_y(scfg), Frag.get_wy(frag)), P.I64.sub(ShadeCfg.get_cam_z(scfg), Frag.get_wz(frag))))
  +emo = P.U64.mul(mat_idx, {P.U64{0, 3} : P.U64})
  +acc = {Rgb3{P.I64.add(M_math3d_v2.q16_mul(ShadeCfg.get_amb_r(scfg), Rgb3.get_r(base)), slice_i64(mat_emissive, emo)), P.I64.add(M_math3d_v2.q16_mul(ShadeCfg.get_amb_g(scfg), Rgb3.get_g(base)), slice_i64(mat_emissive, P.U64.add(emo, {P.U64{0, 1} : P.U64}))), P.I64.add(M_math3d_v2.q16_mul(ShadeCfg.get_amb_b(scfg), Rgb3.get_b(base)), slice_i64(mat_emissive, P.U64.add(emo, {P.U64{0, 2} : P.U64})))} : Rgb3}
  +shin = shade_blinn.if_39(P.I64.is_gt(MatInfo.get_shininess(m), {P.I64{0, 0} : P.I64}), m, scfg)
  +sf = shadow_factor(scfg, frag, shadow_zbuf)
  +i = {P.U64{0, 0} : P.U64}
  shade_blinn.while_40(U32.to_nat(65536), (P.U64.is_lt(i, n_lights) && P.U64.is_lt(i, {P.U64{0, 64} : P.U64})), i, n_lights, frag, light_pd, light_col, scfg, sf, acc, n, v, base, shin)

def shade_frag.if_47(cond: Bool, +scfg: ShadeCfg, +frag: Frag, +m: MatInfo, +src: Color4, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> Maybe<&2, RgbOut>:
  match cond:
    case True{}:
      {Some{shade_blinn(scfg, frag, m, {Color4{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Color4}, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)} : Maybe<&2, RgbOut>}
    case False{}:
      {Some{shade_pbr(scfg, frag, m, {Color4{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Color4}, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)} : Maybe<&2, RgbOut>}

def shade_frag.if_46(cond: Bool, +eff_r: P.I64, +eff_g: P.I64, +eff_b: P.I64, +scfg: ShadeCfg, +frag: Frag, +m: MatInfo, +src: Color4, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> Maybe<&2, RgbOut>:
  match cond:
    case True{}:
      {Some{{RgbOut{P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(eff_r, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})), P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(eff_g, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})), P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(eff_b, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))} : RgbOut}} : Maybe<&2, RgbOut>}
    case False{}:
      shade_frag.if_47(U32.is_eq(ShadeCfg.get_model(scfg), {1 : U32}), scfg, frag, m, src, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)

def shade_frag.if_45(cond: Bool, +scfg: ShadeCfg, +eff_r: P.I64, +eff_g: P.I64, +eff_b: P.I64, +frag: Frag, +m: MatInfo, +src: Color4, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> Maybe<&2, RgbOut>:
  match cond:
    case True{}:
      {None{} : Maybe<&2, RgbOut>}
    case False{}:
      shade_frag.if_46(U32.is_eq(ShadeCfg.get_model(scfg), {2 : U32}), eff_r, eff_g, eff_b, scfg, frag, m, src, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)

def shade_frag.if_49(cond: Bool, +scfg: ShadeCfg, +frag: Frag, +m: MatInfo, +src: Color4, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> Maybe<&2, RgbOut>:
  match cond:
    case True{}:
      {Some{shade_blinn(scfg, frag, m, {Color4{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Color4}, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)} : Maybe<&2, RgbOut>}
    case False{}:
      {Some{shade_pbr(scfg, frag, m, {Color4{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}} : Color4}, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)} : Maybe<&2, RgbOut>}

def shade_frag.if_48(cond: Bool, +eff_r: P.I64, +eff_g: P.I64, +eff_b: P.I64, +scfg: ShadeCfg, +frag: Frag, +m: MatInfo, +src: Color4, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> Maybe<&2, RgbOut>:
  match cond:
    case True{}:
      {Some{{RgbOut{P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(eff_r, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})), P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(eff_g, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64})), P.I64.to_u32(C_remotion_animate_fixed.clamp_i64(eff_b, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}))} : RgbOut}} : Maybe<&2, RgbOut>}
    case False{}:
      shade_frag.if_49(U32.is_eq(ShadeCfg.get_model(scfg), {1 : U32}), scfg, frag, m, src, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)

def shade_frag.if_44(cond: Bool, +eff_a: P.I64, +m: MatInfo, +scfg: ShadeCfg, +eff_r: P.I64, +eff_g: P.I64, +eff_b: P.I64, +frag: Frag, +src: Color4, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> Maybe<&2, RgbOut>:
  match cond:
    case True{}:
      +aq = P.I64.div(P.I64.mul(C_remotion_animate_fixed.clamp_i64(eff_a, {P.I64{0, 0} : P.I64}, {P.I64{0, 255} : P.I64}), C_remotion_animate_fixed.SCALE()), {P.I64{0, 255} : P.I64})
      shade_frag.if_45(P.I64.is_lt(aq, MatInfo.get_alpha_cutoff(m)), scfg, eff_r, eff_g, eff_b, frag, m, src, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)
    case False{}:
      shade_frag.if_48(U32.is_eq(ShadeCfg.get_model(scfg), {2 : U32}), eff_r, eff_g, eff_b, scfg, frag, m, src, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)

def shade_frag(+scfg: ShadeCfg, +frag: Frag, +m: MatInfo, +tex_rgba: List<&2, U32>, +light_pd: List<&2, P.I64>, +light_col: List<&2, P.I64>, +n_lights: P.U64, +shadow_zbuf: List<&2, P.I32>, +mat_emissive: List<&2, P.I64>, +mat_idx: P.U64) -> Maybe<&2, RgbOut>:
  +src = fetch_src_color(frag, m, tex_rgba)
  +eff_r = combine_bytes(Color4.get_r(src), MatInfo.get_base_r(m))
  +eff_g = combine_bytes(Color4.get_g(src), MatInfo.get_base_g(m))
  +eff_b = combine_bytes(Color4.get_b(src), MatInfo.get_base_b(m))
  +eff_a = combine_bytes(Color4.get_a(src), MatInfo.get_base_a(m))
  shade_frag.if_44(P.I64.is_eq(MatInfo.get_alpha_mode(m), {P.I64{0, 1} : P.I64}), eff_a, m, scfg, eff_r, eff_g, eff_b, frag, src, light_pd, light_col, n_lights, shadow_zbuf, mat_emissive, mat_idx)
