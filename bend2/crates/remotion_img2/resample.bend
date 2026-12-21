import Base
import ../../rt/prim.bend as P

type AxisCfg is Data:
  AxisCfg{center_q16: P.I64, scale_q16: P.I64, i_start: P.I64, i_end: P.I64, taps: P.I64}

def AxisCfg.get_center_q16(s: AxisCfg) -> P.I64:
  match s:
    case AxisCfg{center_q16, _, _, _, _}:
      center_q16

def AxisCfg.get_scale_q16(s: AxisCfg) -> P.I64:
  match s:
    case AxisCfg{_, scale_q16, _, _, _}:
      scale_q16

def AxisCfg.get_i_start(s: AxisCfg) -> P.I64:
  match s:
    case AxisCfg{_, _, i_start, _, _}:
      i_start

def AxisCfg.get_i_end(s: AxisCfg) -> P.I64:
  match s:
    case AxisCfg{_, _, _, i_end, _}:
      i_end

def AxisCfg.get_taps(s: AxisCfg) -> P.I64:
  match s:
    case AxisCfg{_, _, _, _, taps}:
      taps

def LANCZOS3() -> List<&2, P.I32>:
  {Con{P.I32.from_u32(65536), Con{P.I32.from_u32(65535), Con{P.I32.from_u32(65532), Con{P.I32.from_u32(65527), Con{P.I32.from_u32(65520), Con{P.I32.from_u32(65510), Con{P.I32.from_u32(65499), Con{P.I32.from_u32(65486), Con{P.I32.from_u32(65470), Con{P.I32.from_u32(65453), Con{P.I32.from_u32(65433), Con{P.I32.from_u32(65412), Con{P.I32.from_u32(65388), Con{P.I32.from_u32(65362), Con{P.I32.from_u32(65335), Con{P.I32.from_u32(65305), Con{P.I32.from_u32(65273), Con{P.I32.from_u32(65239), Con{P.I32.from_u32(65203), Con{P.I32.from_u32(65166), Con{P.I32.from_u32(65126), Con{P.I32.from_u32(65084), Con{P.I32.from_u32(65040), Con{P.I32.from_u32(64994), Con{P.I32.from_u32(64946), Con{P.I32.from_u32(64896), Con{P.I32.from_u32(64843), Con{P.I32.from_u32(64789), Con{P.I32.from_u32(64733), Con{P.I32.from_u32(64675), Con{P.I32.from_u32(64615), Con{P.I32.from_u32(64553), Con{P.I32.from_u32(64489), Con{P.I32.from_u32(64423), Con{P.I32.from_u32(64355), Con{P.I32.from_u32(64285), Con{P.I32.from_u32(64213), Con{P.I32.from_u32(64139), Con{P.I32.from_u32(64063), Con{P.I32.from_u32(63985), Con{P.I32.from_u32(63905), Con{P.I32.from_u32(63823), Con{P.I32.from_u32(63739), Con{P.I32.from_u32(63654), Con{P.I32.from_u32(63566), Con{P.I32.from_u32(63476), Con{P.I32.from_u32(63385), Con{P.I32.from_u32(63291), Con{P.I32.from_u32(63196), Con{P.I32.from_u32(63099), Con{P.I32.from_u32(62999), Con{P.I32.from_u32(62898), Con{P.I32.from_u32(62795), Con{P.I32.from_u32(62691), Con{P.I32.from_u32(62584), Con{P.I32.from_u32(62475), Con{P.I32.from_u32(62365), Con{P.I32.from_u32(62252), Con{P.I32.from_u32(62138), Con{P.I32.from_u32(62022), Con{P.I32.from_u32(61904), Con{P.I32.from_u32(61785), Con{P.I32.from_u32(61663), Con{P.I32.from_u32(61540), Con{P.I32.from_u32(61415), Con{P.I32.from_u32(61288), Con{P.I32.from_u32(61159), Con{P.I32.from_u32(61029), Con{P.I32.from_u32(60897), Con{P.I32.from_u32(60763), Con{P.I32.from_u32(60627), Con{P.I32.from_u32(60489), Con{P.I32.from_u32(60350), Con{P.I32.from_u32(60209), Con{P.I32.from_u32(60066), Con{P.I32.from_u32(59922), Con{P.I32.from_u32(59776), Con{P.I32.from_u32(59628), Con{P.I32.from_u32(59478), Con{P.I32.from_u32(59327), Con{P.I32.from_u32(59174), Con{P.I32.from_u32(59020), Con{P.I32.from_u32(58864), Con{P.I32.from_u32(58706), Con{P.I32.from_u32(58547), Con{P.I32.from_u32(58385), Con{P.I32.from_u32(58223), Con{P.I32.from_u32(58059), Con{P.I32.from_u32(57893), Con{P.I32.from_u32(57725), Con{P.I32.from_u32(57556), Con{P.I32.from_u32(57386), Con{P.I32.from_u32(57214), Con{P.I32.from_u32(57040), Con{P.I32.from_u32(56865), Con{P.I32.from_u32(56688), Con{P.I32.from_u32(56510), Con{P.I32.from_u32(56330), Con{P.I32.from_u32(56149), Con{P.I32.from_u32(55967), Con{P.I32.from_u32(55783), Con{P.I32.from_u32(55597), Con{P.I32.from_u32(55410), Con{P.I32.from_u32(55222), Con{P.I32.from_u32(55032), Con{P.I32.from_u32(54841), Con{P.I32.from_u32(54648), Con{P.I32.from_u32(54454), Con{P.I32.from_u32(54259), Con{P.I32.from_u32(54062), Con{P.I32.from_u32(53864), Con{P.I32.from_u32(53665), Con{P.I32.from_u32(53464), Con{P.I32.from_u32(53262), Con{P.I32.from_u32(53059), Con{P.I32.from_u32(52854), Con{P.I32.from_u32(52648), Con{P.I32.from_u32(52441), Con{P.I32.from_u32(52233), Con{P.I32.from_u32(52023), Con{P.I32.from_u32(51812), Con{P.I32.from_u32(51600), Con{P.I32.from_u32(51387), Con{P.I32.from_u32(51173), Con{P.I32.from_u32(50957), Con{P.I32.from_u32(50740), Con{P.I32.from_u32(50523), Con{P.I32.from_u32(50304), Con{P.I32.from_u32(50083), Con{P.I32.from_u32(49862), Con{P.I32.from_u32(49640), Con{P.I32.from_u32(49417), Con{P.I32.from_u32(49192), Con{P.I32.from_u32(48967), Con{P.I32.from_u32(48740), Con{P.I32.from_u32(48512), Con{P.I32.from_u32(48284), Con{P.I32.from_u32(48054), Con{P.I32.from_u32(47824), Con{P.I32.from_u32(47592), Con{P.I32.from_u32(47360), Con{P.I32.from_u32(47126), Con{P.I32.from_u32(46892), Con{P.I32.from_u32(46657), Con{P.I32.from_u32(46421), Con{P.I32.from_u32(46184), Con{P.I32.from_u32(45946), Con{P.I32.from_u32(45707), Con{P.I32.from_u32(45467), Con{P.I32.from_u32(45227), Con{P.I32.from_u32(44986), Con{P.I32.from_u32(44744), Con{P.I32.from_u32(44501), Con{P.I32.from_u32(44257), Con{P.I32.from_u32(44013), Con{P.I32.from_u32(43768), Con{P.I32.from_u32(43522), Con{P.I32.from_u32(43275), Con{P.I32.from_u32(43028), Con{P.I32.from_u32(42780), Con{P.I32.from_u32(42531), Con{P.I32.from_u32(42282), Con{P.I32.from_u32(42032), Con{P.I32.from_u32(41782), Con{P.I32.from_u32(41530), Con{P.I32.from_u32(41279), Con{P.I32.from_u32(41026), Con{P.I32.from_u32(40773), Con{P.I32.from_u32(40520), Con{P.I32.from_u32(40266), Con{P.I32.from_u32(40011), Con{P.I32.from_u32(39756), Con{P.I32.from_u32(39500), Con{P.I32.from_u32(39244), Con{P.I32.from_u32(38988), Con{P.I32.from_u32(38731), Con{P.I32.from_u32(38473), Con{P.I32.from_u32(38215), Con{P.I32.from_u32(37957), Con{P.I32.from_u32(37698), Con{P.I32.from_u32(37439), Con{P.I32.from_u32(37180), Con{P.I32.from_u32(36920), Con{P.I32.from_u32(36660), Con{P.I32.from_u32(36400), Con{P.I32.from_u32(36139), Con{P.I32.from_u32(35878), Con{P.I32.from_u32(35616), Con{P.I32.from_u32(35355), Con{P.I32.from_u32(35093), Con{P.I32.from_u32(34831), Con{P.I32.from_u32(34568), Con{P.I32.from_u32(34306), Con{P.I32.from_u32(34043), Con{P.I32.from_u32(33780), Con{P.I32.from_u32(33517), Con{P.I32.from_u32(33254), Con{P.I32.from_u32(32991), Con{P.I32.from_u32(32727), Con{P.I32.from_u32(32463), Con{P.I32.from_u32(32200), Con{P.I32.from_u32(31936), Con{P.I32.from_u32(31672), Con{P.I32.from_u32(31408), Con{P.I32.from_u32(31144), Con{P.I32.from_u32(30880), Con{P.I32.from_u32(30616), Con{P.I32.from_u32(30352), Con{P.I32.from_u32(30088), Con{P.I32.from_u32(29825), Con{P.I32.from_u32(29561), Con{P.I32.from_u32(29297), Con{P.I32.from_u32(29033), Con{P.I32.from_u32(28769), Con{P.I32.from_u32(28506), Con{P.I32.from_u32(28243), Con{P.I32.from_u32(27979), Con{P.I32.from_u32(27716), Con{P.I32.from_u32(27453), Con{P.I32.from_u32(27190), Con{P.I32.from_u32(26928), Con{P.I32.from_u32(26665), Con{P.I32.from_u32(26403), Con{P.I32.from_u32(26141), Con{P.I32.from_u32(25879), Con{P.I32.from_u32(25618), Con{P.I32.from_u32(25356), Con{P.I32.from_u32(25096), Con{P.I32.from_u32(24835), Con{P.I32.from_u32(24574), Con{P.I32.from_u32(24314), Con{P.I32.from_u32(24055), Con{P.I32.from_u32(23795), Con{P.I32.from_u32(23536), Con{P.I32.from_u32(23278), Con{P.I32.from_u32(23019), Con{P.I32.from_u32(22762), Con{P.I32.from_u32(22504), Con{P.I32.from_u32(22247), Con{P.I32.from_u32(21991), Con{P.I32.from_u32(21734), Con{P.I32.from_u32(21479), Con{P.I32.from_u32(21224), Con{P.I32.from_u32(20969), Con{P.I32.from_u32(20715), Con{P.I32.from_u32(20461), Con{P.I32.from_u32(20208), Con{P.I32.from_u32(19955), Con{P.I32.from_u32(19703), Con{P.I32.from_u32(19451), Con{P.I32.from_u32(19200), Con{P.I32.from_u32(18950), Con{P.I32.from_u32(18700), Con{P.I32.from_u32(18451), Con{P.I32.from_u32(18202), Con{P.I32.from_u32(17954), Con{P.I32.from_u32(17707), Con{P.I32.from_u32(17461), Con{P.I32.from_u32(17215), Con{P.I32.from_u32(16969), Con{P.I32.from_u32(16725), Con{P.I32.from_u32(16481), Con{P.I32.from_u32(16237), Con{P.I32.from_u32(15995), Con{P.I32.from_u32(15753), Con{P.I32.from_u32(15512), Con{P.I32.from_u32(15272), Con{P.I32.from_u32(15032), Con{P.I32.from_u32(14793), Con{P.I32.from_u32(14556), Con{P.I32.from_u32(14318), Con{P.I32.from_u32(14082), Con{P.I32.from_u32(13846), Con{P.I32.from_u32(13612), Con{P.I32.from_u32(13378), Con{P.I32.from_u32(13145), Con{P.I32.from_u32(12913), Con{P.I32.from_u32(12681), Con{P.I32.from_u32(12451), Con{P.I32.from_u32(12221), Con{P.I32.from_u32(11993), Con{P.I32.from_u32(11765), Con{P.I32.from_u32(11538), Con{P.I32.from_u32(11312), Con{P.I32.from_u32(11087), Con{P.I32.from_u32(10863), Con{P.I32.from_u32(10640), Con{P.I32.from_u32(10418), Con{P.I32.from_u32(10196), Con{P.I32.from_u32(9976), Con{P.I32.from_u32(9757), Con{P.I32.from_u32(9539), Con{P.I32.from_u32(9321), Con{P.I32.from_u32(9105), Con{P.I32.from_u32(8890), Con{P.I32.from_u32(8676), Con{P.I32.from_u32(8463), Con{P.I32.from_u32(8251), Con{P.I32.from_u32(8039), Con{P.I32.from_u32(7829), Con{P.I32.from_u32(7621), Con{P.I32.from_u32(7413), Con{P.I32.from_u32(7206), Con{P.I32.from_u32(7000), Con{P.I32.from_u32(6796), Con{P.I32.from_u32(6592), Con{P.I32.from_u32(6390), Con{P.I32.from_u32(6188), Con{P.I32.from_u32(5988), Con{P.I32.from_u32(5789), Con{P.I32.from_u32(5591), Con{P.I32.from_u32(5395), Con{P.I32.from_u32(5199), Con{P.I32.from_u32(5005), Con{P.I32.from_u32(4811), Con{P.I32.from_u32(4619), Con{P.I32.from_u32(4428), Con{P.I32.from_u32(4239), Con{P.I32.from_u32(4050), Con{P.I32.from_u32(3863), Con{P.I32.from_u32(3677), Con{P.I32.from_u32(3492), Con{P.I32.from_u32(3308), Con{P.I32.from_u32(3125), Con{P.I32.from_u32(2944), Con{P.I32.from_u32(2764), Con{P.I32.from_u32(2585), Con{P.I32.from_u32(2407), Con{P.I32.from_u32(2231), Con{P.I32.from_u32(2056), Con{P.I32.from_u32(1882), Con{P.I32.from_u32(1709), Con{P.I32.from_u32(1538), Con{P.I32.from_u32(1368), Con{P.I32.from_u32(1199), Con{P.I32.from_u32(1032), Con{P.I32.from_u32(865), Con{P.I32.from_u32(700), Con{P.I32.from_u32(536), Con{P.I32.from_u32(374), Con{P.I32.from_u32(213), Con{P.I32.from_u32(53), Con{P.I32.neg(P.I32.from_u32(106)), Con{P.I32.neg(P.I32.from_u32(263)), Con{P.I32.neg(P.I32.from_u32(419)), Con{P.I32.neg(P.I32.from_u32(573)), Con{P.I32.neg(P.I32.from_u32(727)), Con{P.I32.neg(P.I32.from_u32(879)), Con{P.I32.neg(P.I32.from_u32(1030)), Con{P.I32.neg(P.I32.from_u32(1179)), Con{P.I32.neg(P.I32.from_u32(1327)), Con{P.I32.neg(P.I32.from_u32(1474)), Con{P.I32.neg(P.I32.from_u32(1619)), Con{P.I32.neg(P.I32.from_u32(1763)), Con{P.I32.neg(P.I32.from_u32(1906)), Con{P.I32.neg(P.I32.from_u32(2048)), Con{P.I32.neg(P.I32.from_u32(2188)), Con{P.I32.neg(P.I32.from_u32(2326)), Con{P.I32.neg(P.I32.from_u32(2464)), Con{P.I32.neg(P.I32.from_u32(2600)), Con{P.I32.neg(P.I32.from_u32(2735)), Con{P.I32.neg(P.I32.from_u32(2868)), Con{P.I32.neg(P.I32.from_u32(3000)), Con{P.I32.neg(P.I32.from_u32(3131)), Con{P.I32.neg(P.I32.from_u32(3260)), Con{P.I32.neg(P.I32.from_u32(3388)), Con{P.I32.neg(P.I32.from_u32(3515)), Con{P.I32.neg(P.I32.from_u32(3640)), Con{P.I32.neg(P.I32.from_u32(3764)), Con{P.I32.neg(P.I32.from_u32(3887)), Con{P.I32.neg(P.I32.from_u32(4008)), Con{P.I32.neg(P.I32.from_u32(4128)), Con{P.I32.neg(P.I32.from_u32(4247)), Con{P.I32.neg(P.I32.from_u32(4364)), Con{P.I32.neg(P.I32.from_u32(4480)), Con{P.I32.neg(P.I32.from_u32(4595)), Con{P.I32.neg(P.I32.from_u32(4708)), Con{P.I32.neg(P.I32.from_u32(4820)), Con{P.I32.neg(P.I32.from_u32(4930)), Con{P.I32.neg(P.I32.from_u32(5039)), Con{P.I32.neg(P.I32.from_u32(5147)), Con{P.I32.neg(P.I32.from_u32(5254)), Con{P.I32.neg(P.I32.from_u32(5359)), Con{P.I32.neg(P.I32.from_u32(5462)), Con{P.I32.neg(P.I32.from_u32(5565)), Con{P.I32.neg(P.I32.from_u32(5666)), Con{P.I32.neg(P.I32.from_u32(5766)), Con{P.I32.neg(P.I32.from_u32(5864)), Con{P.I32.neg(P.I32.from_u32(5961)), Con{P.I32.neg(P.I32.from_u32(6057)), Con{P.I32.neg(P.I32.from_u32(6151)), Con{P.I32.neg(P.I32.from_u32(6244)), Con{P.I32.neg(P.I32.from_u32(6336)), Con{P.I32.neg(P.I32.from_u32(6426)), Con{P.I32.neg(P.I32.from_u32(6515)), Con{P.I32.neg(P.I32.from_u32(6603)), Con{P.I32.neg(P.I32.from_u32(6689)), Con{P.I32.neg(P.I32.from_u32(6774)), Con{P.I32.neg(P.I32.from_u32(6858)), Con{P.I32.neg(P.I32.from_u32(6940)), Con{P.I32.neg(P.I32.from_u32(7021)), Con{P.I32.neg(P.I32.from_u32(7101)), Con{P.I32.neg(P.I32.from_u32(7180)), Con{P.I32.neg(P.I32.from_u32(7257)), Con{P.I32.neg(P.I32.from_u32(7333)), Con{P.I32.neg(P.I32.from_u32(7407)), Con{P.I32.neg(P.I32.from_u32(7480)), Con{P.I32.neg(P.I32.from_u32(7552)), Con{P.I32.neg(P.I32.from_u32(7623)), Con{P.I32.neg(P.I32.from_u32(7692)), Con{P.I32.neg(P.I32.from_u32(7760)), Con{P.I32.neg(P.I32.from_u32(7827)), Con{P.I32.neg(P.I32.from_u32(7893)), Con{P.I32.neg(P.I32.from_u32(7957)), Con{P.I32.neg(P.I32.from_u32(8020)), Con{P.I32.neg(P.I32.from_u32(8081)), Con{P.I32.neg(P.I32.from_u32(8142)), Con{P.I32.neg(P.I32.from_u32(8201)), Con{P.I32.neg(P.I32.from_u32(8259)), Con{P.I32.neg(P.I32.from_u32(8315)), Con{P.I32.neg(P.I32.from_u32(8371)), Con{P.I32.neg(P.I32.from_u32(8425)), Con{P.I32.neg(P.I32.from_u32(8478)), Con{P.I32.neg(P.I32.from_u32(8529)), Con{P.I32.neg(P.I32.from_u32(8580)), Con{P.I32.neg(P.I32.from_u32(8629)), Con{P.I32.neg(P.I32.from_u32(8677)), Con{P.I32.neg(P.I32.from_u32(8723)), Con{P.I32.neg(P.I32.from_u32(8769)), Con{P.I32.neg(P.I32.from_u32(8813)), Con{P.I32.neg(P.I32.from_u32(8856)), Con{P.I32.neg(P.I32.from_u32(8898)), Con{P.I32.neg(P.I32.from_u32(8939)), Con{P.I32.neg(P.I32.from_u32(8978)), Con{P.I32.neg(P.I32.from_u32(9016)), Con{P.I32.neg(P.I32.from_u32(9053)), Con{P.I32.neg(P.I32.from_u32(9089)), Con{P.I32.neg(P.I32.from_u32(9124)), Con{P.I32.neg(P.I32.from_u32(9158)), Con{P.I32.neg(P.I32.from_u32(9190)), Con{P.I32.neg(P.I32.from_u32(9221)), Con{P.I32.neg(P.I32.from_u32(9251)), Con{P.I32.neg(P.I32.from_u32(9280)), Con{P.I32.neg(P.I32.from_u32(9308)), Con{P.I32.neg(P.I32.from_u32(9335)), Con{P.I32.neg(P.I32.from_u32(9360)), Con{P.I32.neg(P.I32.from_u32(9385)), Con{P.I32.neg(P.I32.from_u32(9408)), Con{P.I32.neg(P.I32.from_u32(9430)), Con{P.I32.neg(P.I32.from_u32(9451)), Con{P.I32.neg(P.I32.from_u32(9471)), Con{P.I32.neg(P.I32.from_u32(9490)), Con{P.I32.neg(P.I32.from_u32(9508)), Con{P.I32.neg(P.I32.from_u32(9525)), Con{P.I32.neg(P.I32.from_u32(9540)), Con{P.I32.neg(P.I32.from_u32(9555)), Con{P.I32.neg(P.I32.from_u32(9569)), Con{P.I32.neg(P.I32.from_u32(9581)), Con{P.I32.neg(P.I32.from_u32(9593)), Con{P.I32.neg(P.I32.from_u32(9603)), Con{P.I32.neg(P.I32.from_u32(9612)), Con{P.I32.neg(P.I32.from_u32(9621)), Con{P.I32.neg(P.I32.from_u32(9628)), Con{P.I32.neg(P.I32.from_u32(9634)), Con{P.I32.neg(P.I32.from_u32(9640)), Con{P.I32.neg(P.I32.from_u32(9644)), Con{P.I32.neg(P.I32.from_u32(9647)), Con{P.I32.neg(P.I32.from_u32(9650)), Con{P.I32.neg(P.I32.from_u32(9651)), Con{P.I32.neg(P.I32.from_u32(9651)), Con{P.I32.neg(P.I32.from_u32(9651)), Con{P.I32.neg(P.I32.from_u32(9649)), Con{P.I32.neg(P.I32.from_u32(9647)), Con{P.I32.neg(P.I32.from_u32(9643)), Con{P.I32.neg(P.I32.from_u32(9639)), Con{P.I32.neg(P.I32.from_u32(9633)), Con{P.I32.neg(P.I32.from_u32(9627)), Con{P.I32.neg(P.I32.from_u32(9620)), Con{P.I32.neg(P.I32.from_u32(9612)), Con{P.I32.neg(P.I32.from_u32(9603)), Con{P.I32.neg(P.I32.from_u32(9593)), Con{P.I32.neg(P.I32.from_u32(9583)), Con{P.I32.neg(P.I32.from_u32(9571)), Con{P.I32.neg(P.I32.from_u32(9558)), Con{P.I32.neg(P.I32.from_u32(9545)), Con{P.I32.neg(P.I32.from_u32(9531)), Con{P.I32.neg(P.I32.from_u32(9516)), Con{P.I32.neg(P.I32.from_u32(9500)), Con{P.I32.neg(P.I32.from_u32(9483)), Con{P.I32.neg(P.I32.from_u32(9466)), Con{P.I32.neg(P.I32.from_u32(9447)), Con{P.I32.neg(P.I32.from_u32(9428)), Con{P.I32.neg(P.I32.from_u32(9408)), Con{P.I32.neg(P.I32.from_u32(9388)), Con{P.I32.neg(P.I32.from_u32(9366)), Con{P.I32.neg(P.I32.from_u32(9344)), Con{P.I32.neg(P.I32.from_u32(9321)), Con{P.I32.neg(P.I32.from_u32(9297)), Con{P.I32.neg(P.I32.from_u32(9272)), Con{P.I32.neg(P.I32.from_u32(9247)), Con{P.I32.neg(P.I32.from_u32(9221)), Con{P.I32.neg(P.I32.from_u32(9194)), Con{P.I32.neg(P.I32.from_u32(9167)), Con{P.I32.neg(P.I32.from_u32(9138)), Con{P.I32.neg(P.I32.from_u32(9109)), Con{P.I32.neg(P.I32.from_u32(9080)), Con{P.I32.neg(P.I32.from_u32(9049)), Con{P.I32.neg(P.I32.from_u32(9018)), Con{P.I32.neg(P.I32.from_u32(8987)), Con{P.I32.neg(P.I32.from_u32(8954)), Con{P.I32.neg(P.I32.from_u32(8921)), Con{P.I32.neg(P.I32.from_u32(8888)), Con{P.I32.neg(P.I32.from_u32(8854)), Con{P.I32.neg(P.I32.from_u32(8819)), Con{P.I32.neg(P.I32.from_u32(8783)), Con{P.I32.neg(P.I32.from_u32(8747)), Con{P.I32.neg(P.I32.from_u32(8710)), Con{P.I32.neg(P.I32.from_u32(8673)), Con{P.I32.neg(P.I32.from_u32(8635)), Con{P.I32.neg(P.I32.from_u32(8597)), Con{P.I32.neg(P.I32.from_u32(8557)), Con{P.I32.neg(P.I32.from_u32(8518)), Con{P.I32.neg(P.I32.from_u32(8478)), Con{P.I32.neg(P.I32.from_u32(8437)), Con{P.I32.neg(P.I32.from_u32(8396)), Con{P.I32.neg(P.I32.from_u32(8354)), Con{P.I32.neg(P.I32.from_u32(8311)), Con{P.I32.neg(P.I32.from_u32(8268)), Con{P.I32.neg(P.I32.from_u32(8225)), Con{P.I32.neg(P.I32.from_u32(8181)), Con{P.I32.neg(P.I32.from_u32(8137)), Con{P.I32.neg(P.I32.from_u32(8092)), Con{P.I32.neg(P.I32.from_u32(8047)), Con{P.I32.neg(P.I32.from_u32(8001)), Con{P.I32.neg(P.I32.from_u32(7955)), Con{P.I32.neg(P.I32.from_u32(7908)), Con{P.I32.neg(P.I32.from_u32(7861)), Con{P.I32.neg(P.I32.from_u32(7813)), Con{P.I32.neg(P.I32.from_u32(7765)), Con{P.I32.neg(P.I32.from_u32(7717)), Con{P.I32.neg(P.I32.from_u32(7668)), Con{P.I32.neg(P.I32.from_u32(7619)), Con{P.I32.neg(P.I32.from_u32(7569)), Con{P.I32.neg(P.I32.from_u32(7519)), Con{P.I32.neg(P.I32.from_u32(7469)), Con{P.I32.neg(P.I32.from_u32(7418)), Con{P.I32.neg(P.I32.from_u32(7367)), Con{P.I32.neg(P.I32.from_u32(7315)), Con{P.I32.neg(P.I32.from_u32(7264)), Con{P.I32.neg(P.I32.from_u32(7211)), Con{P.I32.neg(P.I32.from_u32(7159)), Con{P.I32.neg(P.I32.from_u32(7106)), Con{P.I32.neg(P.I32.from_u32(7053)), Con{P.I32.neg(P.I32.from_u32(7000)), Con{P.I32.neg(P.I32.from_u32(6946)), Con{P.I32.neg(P.I32.from_u32(6892)), Con{P.I32.neg(P.I32.from_u32(6838)), Con{P.I32.neg(P.I32.from_u32(6783)), Con{P.I32.neg(P.I32.from_u32(6728)), Con{P.I32.neg(P.I32.from_u32(6673)), Con{P.I32.neg(P.I32.from_u32(6618)), Con{P.I32.neg(P.I32.from_u32(6562)), Con{P.I32.neg(P.I32.from_u32(6507)), Con{P.I32.neg(P.I32.from_u32(6450)), Con{P.I32.neg(P.I32.from_u32(6394)), Con{P.I32.neg(P.I32.from_u32(6338)), Con{P.I32.neg(P.I32.from_u32(6281)), Con{P.I32.neg(P.I32.from_u32(6224)), Con{P.I32.neg(P.I32.from_u32(6167)), Con{P.I32.neg(P.I32.from_u32(6110)), Con{P.I32.neg(P.I32.from_u32(6052)), Con{P.I32.neg(P.I32.from_u32(5995)), Con{P.I32.neg(P.I32.from_u32(5937)), Con{P.I32.neg(P.I32.from_u32(5879)), Con{P.I32.neg(P.I32.from_u32(5821)), Con{P.I32.neg(P.I32.from_u32(5763)), Con{P.I32.neg(P.I32.from_u32(5705)), Con{P.I32.neg(P.I32.from_u32(5646)), Con{P.I32.neg(P.I32.from_u32(5588)), Con{P.I32.neg(P.I32.from_u32(5529)), Con{P.I32.neg(P.I32.from_u32(5470)), Con{P.I32.neg(P.I32.from_u32(5411)), Con{P.I32.neg(P.I32.from_u32(5353)), Con{P.I32.neg(P.I32.from_u32(5294)), Con{P.I32.neg(P.I32.from_u32(5234)), Con{P.I32.neg(P.I32.from_u32(5175)), Con{P.I32.neg(P.I32.from_u32(5116)), Con{P.I32.neg(P.I32.from_u32(5057)), Con{P.I32.neg(P.I32.from_u32(4997)), Con{P.I32.neg(P.I32.from_u32(4938)), Con{P.I32.neg(P.I32.from_u32(4879)), Con{P.I32.neg(P.I32.from_u32(4819)), Con{P.I32.neg(P.I32.from_u32(4760)), Con{P.I32.neg(P.I32.from_u32(4700)), Con{P.I32.neg(P.I32.from_u32(4641)), Con{P.I32.neg(P.I32.from_u32(4581)), Con{P.I32.neg(P.I32.from_u32(4522)), Con{P.I32.neg(P.I32.from_u32(4463)), Con{P.I32.neg(P.I32.from_u32(4403)), Con{P.I32.neg(P.I32.from_u32(4344)), Con{P.I32.neg(P.I32.from_u32(4284)), Con{P.I32.neg(P.I32.from_u32(4225)), Con{P.I32.neg(P.I32.from_u32(4166)), Con{P.I32.neg(P.I32.from_u32(4107)), Con{P.I32.neg(P.I32.from_u32(4047)), Con{P.I32.neg(P.I32.from_u32(3988)), Con{P.I32.neg(P.I32.from_u32(3929)), Con{P.I32.neg(P.I32.from_u32(3870)), Con{P.I32.neg(P.I32.from_u32(3811)), Con{P.I32.neg(P.I32.from_u32(3753)), Con{P.I32.neg(P.I32.from_u32(3694)), Con{P.I32.neg(P.I32.from_u32(3635)), Con{P.I32.neg(P.I32.from_u32(3577)), Con{P.I32.neg(P.I32.from_u32(3519)), Con{P.I32.neg(P.I32.from_u32(3460)), Con{P.I32.neg(P.I32.from_u32(3402)), Con{P.I32.neg(P.I32.from_u32(3344)), Con{P.I32.neg(P.I32.from_u32(3286)), Con{P.I32.neg(P.I32.from_u32(3229)), Con{P.I32.neg(P.I32.from_u32(3171)), Con{P.I32.neg(P.I32.from_u32(3113)), Con{P.I32.neg(P.I32.from_u32(3056)), Con{P.I32.neg(P.I32.from_u32(2999)), Con{P.I32.neg(P.I32.from_u32(2942)), Con{P.I32.neg(P.I32.from_u32(2885)), Con{P.I32.neg(P.I32.from_u32(2829)), Con{P.I32.neg(P.I32.from_u32(2772)), Con{P.I32.neg(P.I32.from_u32(2716)), Con{P.I32.neg(P.I32.from_u32(2660)), Con{P.I32.neg(P.I32.from_u32(2604)), Con{P.I32.neg(P.I32.from_u32(2548)), Con{P.I32.neg(P.I32.from_u32(2493)), Con{P.I32.neg(P.I32.from_u32(2437)), Con{P.I32.neg(P.I32.from_u32(2382)), Con{P.I32.neg(P.I32.from_u32(2328)), Con{P.I32.neg(P.I32.from_u32(2273)), Con{P.I32.neg(P.I32.from_u32(2219)), Con{P.I32.neg(P.I32.from_u32(2164)), Con{P.I32.neg(P.I32.from_u32(2110)), Con{P.I32.neg(P.I32.from_u32(2057)), Con{P.I32.neg(P.I32.from_u32(2003)), Con{P.I32.neg(P.I32.from_u32(1950)), Con{P.I32.neg(P.I32.from_u32(1897)), Con{P.I32.neg(P.I32.from_u32(1845)), Con{P.I32.neg(P.I32.from_u32(1792)), Con{P.I32.neg(P.I32.from_u32(1740)), Con{P.I32.neg(P.I32.from_u32(1688)), Con{P.I32.neg(P.I32.from_u32(1636)), Con{P.I32.neg(P.I32.from_u32(1585)), Con{P.I32.neg(P.I32.from_u32(1534)), Con{P.I32.neg(P.I32.from_u32(1483)), Con{P.I32.neg(P.I32.from_u32(1433)), Con{P.I32.neg(P.I32.from_u32(1382)), Con{P.I32.neg(P.I32.from_u32(1333)), Con{P.I32.neg(P.I32.from_u32(1283)), Con{P.I32.neg(P.I32.from_u32(1234)), Con{P.I32.neg(P.I32.from_u32(1185)), Con{P.I32.neg(P.I32.from_u32(1136)), Con{P.I32.neg(P.I32.from_u32(1088)), Con{P.I32.neg(P.I32.from_u32(1039)), Con{P.I32.neg(P.I32.from_u32(992)), Con{P.I32.neg(P.I32.from_u32(944)), Con{P.I32.neg(P.I32.from_u32(897)), Con{P.I32.neg(P.I32.from_u32(850)), Con{P.I32.neg(P.I32.from_u32(804)), Con{P.I32.neg(P.I32.from_u32(758)), Con{P.I32.neg(P.I32.from_u32(712)), Con{P.I32.neg(P.I32.from_u32(666)), Con{P.I32.neg(P.I32.from_u32(621)), Con{P.I32.neg(P.I32.from_u32(577)), Con{P.I32.neg(P.I32.from_u32(532)), Con{P.I32.neg(P.I32.from_u32(488)), Con{P.I32.neg(P.I32.from_u32(444)), Con{P.I32.neg(P.I32.from_u32(401)), Con{P.I32.neg(P.I32.from_u32(358)), Con{P.I32.neg(P.I32.from_u32(315)), Con{P.I32.neg(P.I32.from_u32(273)), Con{P.I32.neg(P.I32.from_u32(231)), Con{P.I32.neg(P.I32.from_u32(189)), Con{P.I32.neg(P.I32.from_u32(148)), Con{P.I32.neg(P.I32.from_u32(107)), Con{P.I32.neg(P.I32.from_u32(67)), Con{P.I32.neg(P.I32.from_u32(27)), Con{P.I32.from_u32(13), Con{P.I32.from_u32(53), Con{P.I32.from_u32(92), Con{P.I32.from_u32(130), Con{P.I32.from_u32(168), Con{P.I32.from_u32(206), Con{P.I32.from_u32(244), Con{P.I32.from_u32(281), Con{P.I32.from_u32(318), Con{P.I32.from_u32(354), Con{P.I32.from_u32(390), Con{P.I32.from_u32(426), Con{P.I32.from_u32(461), Con{P.I32.from_u32(495), Con{P.I32.from_u32(530), Con{P.I32.from_u32(564), Con{P.I32.from_u32(597), Con{P.I32.from_u32(631), Con{P.I32.from_u32(664), Con{P.I32.from_u32(696), Con{P.I32.from_u32(728), Con{P.I32.from_u32(760), Con{P.I32.from_u32(791), Con{P.I32.from_u32(822), Con{P.I32.from_u32(852), Con{P.I32.from_u32(882), Con{P.I32.from_u32(912), Con{P.I32.from_u32(941), Con{P.I32.from_u32(970), Con{P.I32.from_u32(998), Con{P.I32.from_u32(1026), Con{P.I32.from_u32(1054), Con{P.I32.from_u32(1081), Con{P.I32.from_u32(1108), Con{P.I32.from_u32(1135), Con{P.I32.from_u32(1161), Con{P.I32.from_u32(1186), Con{P.I32.from_u32(1211), Con{P.I32.from_u32(1236), Con{P.I32.from_u32(1261), Con{P.I32.from_u32(1285), Con{P.I32.from_u32(1308), Con{P.I32.from_u32(1332), Con{P.I32.from_u32(1355), Con{P.I32.from_u32(1377), Con{P.I32.from_u32(1399), Con{P.I32.from_u32(1421), Con{P.I32.from_u32(1442), Con{P.I32.from_u32(1463), Con{P.I32.from_u32(1483), Con{P.I32.from_u32(1503), Con{P.I32.from_u32(1523), Con{P.I32.from_u32(1542), Con{P.I32.from_u32(1561), Con{P.I32.from_u32(1580), Con{P.I32.from_u32(1598), Con{P.I32.from_u32(1616), Con{P.I32.from_u32(1633), Con{P.I32.from_u32(1650), Con{P.I32.from_u32(1667), Con{P.I32.from_u32(1683), Con{P.I32.from_u32(1699), Con{P.I32.from_u32(1714), Con{P.I32.from_u32(1729), Con{P.I32.from_u32(1744), Con{P.I32.from_u32(1758), Con{P.I32.from_u32(1772), Con{P.I32.from_u32(1786), Con{P.I32.from_u32(1799), Con{P.I32.from_u32(1812), Con{P.I32.from_u32(1824), Con{P.I32.from_u32(1836), Con{P.I32.from_u32(1848), Con{P.I32.from_u32(1859), Con{P.I32.from_u32(1870), Con{P.I32.from_u32(1881), Con{P.I32.from_u32(1891), Con{P.I32.from_u32(1901), Con{P.I32.from_u32(1910), Con{P.I32.from_u32(1920), Con{P.I32.from_u32(1928), Con{P.I32.from_u32(1937), Con{P.I32.from_u32(1945), Con{P.I32.from_u32(1953), Con{P.I32.from_u32(1960), Con{P.I32.from_u32(1967), Con{P.I32.from_u32(1974), Con{P.I32.from_u32(1981), Con{P.I32.from_u32(1987), Con{P.I32.from_u32(1993), Con{P.I32.from_u32(1998), Con{P.I32.from_u32(2003), Con{P.I32.from_u32(2008), Con{P.I32.from_u32(2012), Con{P.I32.from_u32(2017), Con{P.I32.from_u32(2020), Con{P.I32.from_u32(2024), Con{P.I32.from_u32(2027), Con{P.I32.from_u32(2030), Con{P.I32.from_u32(2033), Con{P.I32.from_u32(2035), Con{P.I32.from_u32(2037), Con{P.I32.from_u32(2038), Con{P.I32.from_u32(2040), Con{P.I32.from_u32(2041), Con{P.I32.from_u32(2042), Con{P.I32.from_u32(2042), Con{P.I32.from_u32(2042), Con{P.I32.from_u32(2042), Con{P.I32.from_u32(2042), Con{P.I32.from_u32(2041), Con{P.I32.from_u32(2040), Con{P.I32.from_u32(2039), Con{P.I32.from_u32(2038), Con{P.I32.from_u32(2036), Con{P.I32.from_u32(2034), Con{P.I32.from_u32(2031), Con{P.I32.from_u32(2029), Con{P.I32.from_u32(2026), Con{P.I32.from_u32(2023), Con{P.I32.from_u32(2020), Con{P.I32.from_u32(2016), Con{P.I32.from_u32(2012), Con{P.I32.from_u32(2008), Con{P.I32.from_u32(2004), Con{P.I32.from_u32(1999), Con{P.I32.from_u32(1995), Con{P.I32.from_u32(1990), Con{P.I32.from_u32(1984), Con{P.I32.from_u32(1979), Con{P.I32.from_u32(1973), Con{P.I32.from_u32(1967), Con{P.I32.from_u32(1961), Con{P.I32.from_u32(1955), Con{P.I32.from_u32(1948), Con{P.I32.from_u32(1942), Con{P.I32.from_u32(1935), Con{P.I32.from_u32(1928), Con{P.I32.from_u32(1920), Con{P.I32.from_u32(1913), Con{P.I32.from_u32(1905), Con{P.I32.from_u32(1897), Con{P.I32.from_u32(1889), Con{P.I32.from_u32(1881), Con{P.I32.from_u32(1872), Con{P.I32.from_u32(1863), Con{P.I32.from_u32(1855), Con{P.I32.from_u32(1845), Con{P.I32.from_u32(1836), Con{P.I32.from_u32(1827), Con{P.I32.from_u32(1817), Con{P.I32.from_u32(1808), Con{P.I32.from_u32(1798), Con{P.I32.from_u32(1788), Con{P.I32.from_u32(1778), Con{P.I32.from_u32(1768), Con{P.I32.from_u32(1757), Con{P.I32.from_u32(1747), Con{P.I32.from_u32(1736), Con{P.I32.from_u32(1725), Con{P.I32.from_u32(1714), Con{P.I32.from_u32(1703), Con{P.I32.from_u32(1692), Con{P.I32.from_u32(1680), Con{P.I32.from_u32(1669), Con{P.I32.from_u32(1657), Con{P.I32.from_u32(1646), Con{P.I32.from_u32(1634), Con{P.I32.from_u32(1622), Con{P.I32.from_u32(1610), Con{P.I32.from_u32(1598), Con{P.I32.from_u32(1585), Con{P.I32.from_u32(1573), Con{P.I32.from_u32(1561), Con{P.I32.from_u32(1548), Con{P.I32.from_u32(1536), Con{P.I32.from_u32(1523), Con{P.I32.from_u32(1510), Con{P.I32.from_u32(1497), Con{P.I32.from_u32(1485), Con{P.I32.from_u32(1472), Con{P.I32.from_u32(1459), Con{P.I32.from_u32(1445), Con{P.I32.from_u32(1432), Con{P.I32.from_u32(1419), Con{P.I32.from_u32(1406), Con{P.I32.from_u32(1392), Con{P.I32.from_u32(1379), Con{P.I32.from_u32(1366), Con{P.I32.from_u32(1352), Con{P.I32.from_u32(1339), Con{P.I32.from_u32(1325), Con{P.I32.from_u32(1311), Con{P.I32.from_u32(1298), Con{P.I32.from_u32(1284), Con{P.I32.from_u32(1270), Con{P.I32.from_u32(1257), Con{P.I32.from_u32(1243), Con{P.I32.from_u32(1229), Con{P.I32.from_u32(1215), Con{P.I32.from_u32(1202), Con{P.I32.from_u32(1188), Con{P.I32.from_u32(1174), Con{P.I32.from_u32(1160), Con{P.I32.from_u32(1146), Con{P.I32.from_u32(1133), Con{P.I32.from_u32(1119), Con{P.I32.from_u32(1105), Con{P.I32.from_u32(1091), Con{P.I32.from_u32(1077), Con{P.I32.from_u32(1063), Con{P.I32.from_u32(1050), Con{P.I32.from_u32(1036), Con{P.I32.from_u32(1022), Con{P.I32.from_u32(1008), Con{P.I32.from_u32(995), Con{P.I32.from_u32(981), Con{P.I32.from_u32(967), Con{P.I32.from_u32(954), Con{P.I32.from_u32(940), Con{P.I32.from_u32(927), Con{P.I32.from_u32(913), Con{P.I32.from_u32(899), Con{P.I32.from_u32(886), Con{P.I32.from_u32(873), Con{P.I32.from_u32(859), Con{P.I32.from_u32(846), Con{P.I32.from_u32(833), Con{P.I32.from_u32(819), Con{P.I32.from_u32(806), Con{P.I32.from_u32(793), Con{P.I32.from_u32(780), Con{P.I32.from_u32(767), Con{P.I32.from_u32(754), Con{P.I32.from_u32(741), Con{P.I32.from_u32(729), Con{P.I32.from_u32(716), Con{P.I32.from_u32(703), Con{P.I32.from_u32(691), Con{P.I32.from_u32(678), Con{P.I32.from_u32(666), Con{P.I32.from_u32(653), Con{P.I32.from_u32(641), Con{P.I32.from_u32(629), Con{P.I32.from_u32(617), Con{P.I32.from_u32(605), Con{P.I32.from_u32(593), Con{P.I32.from_u32(581), Con{P.I32.from_u32(569), Con{P.I32.from_u32(557), Con{P.I32.from_u32(546), Con{P.I32.from_u32(534), Con{P.I32.from_u32(523), Con{P.I32.from_u32(512), Con{P.I32.from_u32(501), Con{P.I32.from_u32(489), Con{P.I32.from_u32(478), Con{P.I32.from_u32(468), Con{P.I32.from_u32(457), Con{P.I32.from_u32(446), Con{P.I32.from_u32(435), Con{P.I32.from_u32(425), Con{P.I32.from_u32(415), Con{P.I32.from_u32(404), Con{P.I32.from_u32(394), Con{P.I32.from_u32(384), Con{P.I32.from_u32(374), Con{P.I32.from_u32(364), Con{P.I32.from_u32(355), Con{P.I32.from_u32(345), Con{P.I32.from_u32(336), Con{P.I32.from_u32(326), Con{P.I32.from_u32(317), Con{P.I32.from_u32(308), Con{P.I32.from_u32(299), Con{P.I32.from_u32(290), Con{P.I32.from_u32(282), Con{P.I32.from_u32(273), Con{P.I32.from_u32(264), Con{P.I32.from_u32(256), Con{P.I32.from_u32(248), Con{P.I32.from_u32(240), Con{P.I32.from_u32(232), Con{P.I32.from_u32(224), Con{P.I32.from_u32(216), Con{P.I32.from_u32(209), Con{P.I32.from_u32(201), Con{P.I32.from_u32(194), Con{P.I32.from_u32(187), Con{P.I32.from_u32(180), Con{P.I32.from_u32(173), Con{P.I32.from_u32(166), Con{P.I32.from_u32(159), Con{P.I32.from_u32(153), Con{P.I32.from_u32(146), Con{P.I32.from_u32(140), Con{P.I32.from_u32(134), Con{P.I32.from_u32(128), Con{P.I32.from_u32(122), Con{P.I32.from_u32(117), Con{P.I32.from_u32(111), Con{P.I32.from_u32(106), Con{P.I32.from_u32(100), Con{P.I32.from_u32(95), Con{P.I32.from_u32(90), Con{P.I32.from_u32(85), Con{P.I32.from_u32(81), Con{P.I32.from_u32(76), Con{P.I32.from_u32(71), Con{P.I32.from_u32(67), Con{P.I32.from_u32(63), Con{P.I32.from_u32(59), Con{P.I32.from_u32(55), Con{P.I32.from_u32(51), Con{P.I32.from_u32(48), Con{P.I32.from_u32(44), Con{P.I32.from_u32(41), Con{P.I32.from_u32(37), Con{P.I32.from_u32(34), Con{P.I32.from_u32(31), Con{P.I32.from_u32(29), Con{P.I32.from_u32(26), Con{P.I32.from_u32(23), Con{P.I32.from_u32(21), Con{P.I32.from_u32(19), Con{P.I32.from_u32(16), Con{P.I32.from_u32(14), Con{P.I32.from_u32(13), Con{P.I32.from_u32(11), Con{P.I32.from_u32(9), Con{P.I32.from_u32(8), Con{P.I32.from_u32(6), Con{P.I32.from_u32(5), Con{P.I32.from_u32(4), Con{P.I32.from_u32(3), Con{P.I32.from_u32(2), Con{P.I32.from_u32(2), Con{P.I32.from_u32(1), Con{P.I32.from_u32(1), Con{P.I32.from_u32(0), Con{P.I32.from_u32(0), Con{P.I32.from_u32(0), {Nil{} : List<&2, P.I32>}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}} : List<&2, P.I32>}

def MAX_TAPS() -> P.I64:
  {P.I64{0, 512} : P.I64}

def MAX_PREMUL_Q16() -> P.I64:
  {P.I64{0, 4261478400} : P.I64}

def floor_div_q16.if_1(cond: Bool, +q: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.sub(q, {P.I64{0, 1} : P.I64})
    case False{}:
      q

def floor_div_q16(+v: P.I64) -> P.I64:
  +q = P.I64.div(v, {P.I64{0, 65536} : P.I64})
  +r = P.I64.mod(v, {P.I64{0, 65536} : P.I64})
  floor_div_q16.if_1(P.I64.is_lt(r, {P.I64{0, 0} : P.I64}), q)

def div_round_i64.if_3(cond: Bool, +num: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.add(num, P.I64.div(den, {P.I64{0, 2} : P.I64})), den)
    case False{}:
      P.I64.neg(P.I64.div(P.I64.add(P.I64.neg(num), P.I64.div(den, {P.I64{0, 2} : P.I64})), den))

def div_round_i64.if_2(cond: Bool, +num: P.I64, +den: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      div_round_i64.if_3(P.I64.is_ge(num, {P.I64{0, 0} : P.I64}), num, den)

def div_round_i64(+num: P.I64, +den: P.I64) -> P.I64:
  div_round_i64.if_2(P.I64.is_le(den, {P.I64{0, 0} : P.I64}), num, den)

def clamp_u8_i64.if_5(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {255 : U32}
    case False{}:
      P.I64.to_u32(v)

def clamp_u8_i64.if_4(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      clamp_u8_i64.if_5(P.I64.is_ge(v, {P.I64{0, 255} : P.I64}), v)

def clamp_u8_i64(+v: P.I64) -> U32:
  clamp_u8_i64.if_4(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def kernel_radius.if_7(cond: Bool) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 2} : P.U64}
    case False{}:
      {P.U64{0, 3} : P.U64}

def kernel_radius.if_6(cond: Bool, +kind: U32) -> P.U64:
  match cond:
    case True{}:
      {P.U64{0, 1} : P.U64}
    case False{}:
      kernel_radius.if_7(U32.is_eq(kind, {1 : U32}))

def kernel_radius(+kind: U32) -> P.U64:
  kernel_radius.if_6(U32.is_eq(kind, {0 : U32}), kind)

def kernel_weight.if_8(cond: Bool, +dist_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.neg(dist_q16)
    case False{}:
      dist_q16

def kernel_weight.if_10(cond: Bool, +d: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      P.I64.sub({P.I64{0, 65536} : P.I64}, d)

def kernel_weight.if_13(cond: Bool, +x3: P.I64, +x2: P.I64, +d: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.add(P.I64.div(P.I64.sub(P.I64.mul({P.I64{0, 3} : P.I64}, x3), P.I64.mul({P.I64{0, 5} : P.I64}, x2)), {P.I64{0, 2} : P.I64}), {P.I64{0, 65536} : P.I64})
    case False{}:
      P.I64.div(P.I64.add(P.I64.sub(P.I64.add(P.I64.neg(x3), P.I64.mul({P.I64{0, 5} : P.I64}, x2)), P.I64.mul({P.I64{0, 8} : P.I64}, d)), P.I64.mul({P.I64{0, 4} : P.I64}, {P.I64{0, 65536} : P.I64})), {P.I64{0, 2} : P.I64})

def kernel_weight.if_12(cond: Bool, +d: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +x2 = P.I64.sar(P.I64.mul(d, d), {16 : U32})
      +x3 = P.I64.sar(P.I64.mul(x2, d), {16 : U32})
      kernel_weight.if_13(P.I64.is_lt(d, {P.I64{0, 65536} : P.I64}), x3, x2, d)

def kernel_weight.if_15(cond: Bool, +d: P.I64, +idx: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +frac = P.I64.mod(d, {P.I64{0, 192} : P.I64})
      +iu = P.I64.to_u64(idx)
      +v0 = P.I64.from_i32(P.List.get_i32(LANCZOS3(), P.U64.to_u32(iu)))
      +v1 = P.I64.from_i32(P.List.get_i32(LANCZOS3(), P.U64.to_u32(P.U64.add(iu, {P.U64{0, 1} : P.U64}))))
      P.I64.add(v0, P.I64.div(P.I64.mul(P.I64.sub(v1, v0), frac), {P.I64{0, 192} : P.I64}))

def kernel_weight.if_14(cond: Bool, +d: P.I64) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +idx = P.I64.div(d, {P.I64{0, 192} : P.I64})
      kernel_weight.if_15((P.I64.is_ge(idx, {P.I64{0, 1024} : P.I64}) || P.I64.is_lt(idx, {P.I64{0, 0} : P.I64})), d, idx)

def kernel_weight.if_11(cond: Bool, +d: P.I64) -> P.I64:
  match cond:
    case True{}:
      kernel_weight.if_12(P.I64.is_ge(d, {P.I64{0, 131072} : P.I64}), d)
    case False{}:
      kernel_weight.if_14(P.I64.is_ge(d, {P.I64{0, 196608} : P.I64}), d)

def kernel_weight.if_9(cond: Bool, +d: P.I64, +kind: U32) -> P.I64:
  match cond:
    case True{}:
      kernel_weight.if_10(P.I64.is_ge(d, {P.I64{0, 65536} : P.I64}), d)
    case False{}:
      kernel_weight.if_11(U32.is_eq(kind, {1 : U32}), d)

def kernel_weight(+kind: U32, +dist_q16: P.I64) -> P.I64:
  +d = kernel_weight.if_8(P.I64.is_lt(dist_q16, {P.I64{0, 0} : P.I64}), dist_q16)
  kernel_weight.if_9(U32.is_eq(kind, {0 : U32}), d, kind)

def axis_cfg.if_17(cond: Bool, +radius: P.U64, +scale_q16: P.I64) -> P.I64:
  match cond:
    case True{}:
      P.I64.mul(P.I64.from_u64(radius), scale_q16)
    case False{}:
      P.I64.mul(P.I64.from_u64(radius), {P.I64{0, 65536} : P.I64})

def axis_cfg.if_16(cond: Bool, +in_len: P.U64, +out_len: P.U64, +o: P.U64, +radius: P.U64) -> AxisCfg:
  match cond:
    case True{}:
      {AxisCfg{{P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{0, 0} : P.I64}, {P.I64{4294967295, 4294967295} : P.I64}, {P.I64{0, 0} : P.I64}} : AxisCfg}
    case False{}:
      +scale_q16 = P.I64.div(P.I64.shl(P.I64.from_u64(in_len), {16 : U32}), P.I64.from_u64(out_len))
      +center_q16 = P.I64.sub(P.I64.div(P.I64.mul(P.I64.mul(P.I64.add(P.I64.mul({P.I64{0, 2} : P.I64}, P.I64.from_u64(o)), {P.I64{0, 1} : P.I64}), P.I64.from_u64(in_len)), {P.I64{0, 32768} : P.I64}), P.I64.from_u64(out_len)), {P.I64{0, 32768} : P.I64})
      +rad_q16 = axis_cfg.if_17(P.I64.is_gt(scale_q16, {P.I64{0, 65536} : P.I64}), radius, scale_q16)
      +i_start = P.I64.sub(floor_div_q16(P.I64.sub(center_q16, rad_q16)), {P.I64{0, 1} : P.I64})
      +i_end = P.I64.add(floor_div_q16(P.I64.add(center_q16, rad_q16)), {P.I64{0, 1} : P.I64})
      +taps = P.I64.add(P.I64.sub(i_end, i_start), {P.I64{0, 1} : P.I64})
      {AxisCfg{center_q16, scale_q16, i_start, i_end, taps} : AxisCfg}

def axis_cfg(+in_len: P.U64, +out_len: P.U64, +o: P.U64, +radius: P.U64) -> AxisCfg:
  axis_cfg.if_16((P.U64.is_eq(in_len, {P.U64{0, 0} : P.U64}) || P.U64.is_eq(out_len, {P.U64{0, 0} : P.U64})), in_len, out_len, o, radius)

def axis_tap_weight.if_19(cond: Bool, +delta: P.I64, +cfg: AxisCfg) -> P.I64:
  match cond:
    case True{}:
      P.I64.div(P.I64.mul(delta, {P.I64{0, 65536} : P.I64}), AxisCfg.get_scale_q16(cfg))
    case False{}:
      delta

def axis_tap_weight.if_18(cond: Bool, +i: P.I64, +cfg: AxisCfg, +kind: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +delta = P.I64.sub(P.I64.mul(i, {P.I64{0, 65536} : P.I64}), AxisCfg.get_center_q16(cfg))
      +arg = axis_tap_weight.if_19(P.I64.is_gt(AxisCfg.get_scale_q16(cfg), {P.I64{0, 65536} : P.I64}), delta, cfg)
      kernel_weight(kind, arg)

def axis_tap_weight(+cfg: AxisCfg, +kind: U32, +i: P.I64) -> P.I64:
  axis_tap_weight.if_18(P.I64.is_le(AxisCfg.get_scale_q16(cfg), {P.I64{0, 0} : P.I64}), i, cfg, kind)

def tap_weight_sum.while_exit_22(+i: P.I64, +cfg: AxisCfg, +in_len: P.U64, +sum: P.I64, +kind: U32) -> P.I64:
  sum

@unsafe def tap_weight_sum.if_23(cond: Bool, +sum: P.I64, +cfg: AxisCfg, +kind: U32, +i: P.I64, +_fuel_21: Nat, +in_len: P.U64) -> P.I64:
  match cond:
    case True{}:
      +sum = P.I64.add(sum, axis_tap_weight(cfg, kind, i))
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      tap_weight_sum.while_21(_fuel_21, P.I64.is_le(i, AxisCfg.get_i_end(cfg)), i, cfg, in_len, sum, kind)
    case False{}:
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      tap_weight_sum.while_21(_fuel_21, P.I64.is_le(i, AxisCfg.get_i_end(cfg)), i, cfg, in_len, sum, kind)

@unsafe def tap_weight_sum.while_21(_fuel_21: Nat, _cond: Bool, +i: P.I64, +cfg: AxisCfg, +in_len: P.U64, +sum: P.I64, +kind: U32) -> P.I64:
  match _fuel_21 _cond:
    case 0n _:
      tap_weight_sum.while_exit_22(i, cfg, in_len, sum, kind)
    case 1n+_ False{}:
      tap_weight_sum.while_exit_22(i, cfg, in_len, sum, kind)
    case 1n+_fuel_21 True{}:
      tap_weight_sum.if_23((P.I64.is_ge(i, {P.I64{0, 0} : P.I64}) && P.U64.is_lt(P.I64.to_u64(i), in_len)), sum, cfg, kind, i, _fuel_21, in_len)

def tap_weight_sum.if_20(cond: Bool, +cfg: AxisCfg, +in_len: P.U64, +kind: U32) -> P.I64:
  match cond:
    case True{}:
      {P.I64{0, 0} : P.I64}
    case False{}:
      +sum = {P.I64{0, 0} : P.I64}
      +i = AxisCfg.get_i_start(cfg)
      tap_weight_sum.while_21(U32.to_nat(65536), P.I64.is_le(i, AxisCfg.get_i_end(cfg)), i, cfg, in_len, sum, kind)

def tap_weight_sum(+cfg: AxisCfg, +kind: U32, +in_len: P.U64) -> P.I64:
  tap_weight_sum.if_20(((P.I64.is_le(AxisCfg.get_scale_q16(cfg), {P.I64{0, 0} : P.I64}) || P.I64.is_lt(AxisCfg.get_taps(cfg), {P.I64{0, 1} : P.I64})) || P.I64.is_gt(AxisCfg.get_taps(cfg), MAX_TAPS())), cfg, in_len, kind)

def pack_premul_q16.if_26(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      P.I64.to_u32(MAX_PREMUL_Q16())
    case False{}:
      P.I64.to_u32(v)

def pack_premul_q16.if_25(cond: Bool, +v: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      pack_premul_q16.if_26(P.I64.is_ge(v, MAX_PREMUL_Q16()), v)

def pack_premul_q16.if_24(cond: Bool, +sum: P.I64, +wsum: P.I64) -> U32:
  match cond:
    case True{}:
      {0 : U32}
    case False{}:
      +v = div_round_i64(P.I64.mul(sum, {P.I64{0, 65536} : P.I64}), wsum)
      pack_premul_q16.if_25(P.I64.is_le(v, {P.I64{0, 0} : P.I64}), v)

def pack_premul_q16(+sum: P.I64, +wsum: P.I64) -> U32:
  pack_premul_q16.if_24(P.I64.is_le(wsum, {P.I64{0, 0} : P.I64}), sum, wsum)

def h_row_accum.if_29(cond: Bool, +tmp: List<&2, U32>, +toff: P.U64, +sr: P.I64, +wsum: P.I64, +sg: P.I64, +sb: P.I64, +sa: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +tmp = P.List.set_at(U32, tmp, U32.to_nat(P.U64.to_u32(toff)), pack_premul_q16(sr, wsum))
      +tmp = P.List.set_at(U32, tmp, U32.to_nat(P.U64.to_u32(P.U64.add(toff, {P.U64{0, 1} : P.U64}))), pack_premul_q16(sg, wsum))
      +tmp = P.List.set_at(U32, tmp, U32.to_nat(P.U64.to_u32(P.U64.add(toff, {P.U64{0, 2} : P.U64}))), pack_premul_q16(sb, wsum))
      +tmp = P.List.set_at(U32, tmp, U32.to_nat(P.U64.to_u32(P.U64.add(toff, {P.U64{0, 3} : P.U64}))), pack_premul_q16(sa, wsum))
      {True{} : Bool}

def h_row_accum.while_exit_28(+i: P.I64, +cfgx: AxisCfg, +kind: U32, +in_w: P.U64, +y: P.U64, +in_rgba: List<&2, U32>, +sr: P.I64, +sg: P.I64, +sb: P.I64, +sa: P.I64, +out_w: P.U64, +ox: P.U64, +tmp: List<&2, U32>, +wsum: P.I64) -> Bool:
  +toff = P.U64.mul(P.U64.add(P.U64.mul(y, out_w), ox), {P.U64{0, 4} : P.U64})
  h_row_accum.if_29(P.U64.is_ge(P.U64.add(toff, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, tmp))), tmp, toff, sr, wsum, sg, sb, sa)

@unsafe def h_row_accum.if_31(cond: Bool, +in_rgba: List<&2, U32>, +off: P.U64, +sr: P.I64, +w: P.I64, +sg: P.I64, +sb: P.I64, +sa: P.I64, +i: P.I64, +cfgx: AxisCfg, +_fuel_27: Nat, +kind: U32, +in_w: P.U64, +y: P.U64, +out_w: P.U64, +ox: P.U64, +tmp: List<&2, U32>, +wsum: P.I64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +r = P.I64.from_u32(P.List.get_u32(in_rgba, P.U64.to_u32(off)))
      +g = P.I64.from_u32(P.List.get_u32(in_rgba, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))))
      +b = P.I64.from_u32(P.List.get_u32(in_rgba, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))))
      +a = P.I64.from_u32(P.List.get_u32(in_rgba, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))))
      +sr = P.I64.add(sr, P.I64.mul(w, P.I64.mul(r, a)))
      +sg = P.I64.add(sg, P.I64.mul(w, P.I64.mul(g, a)))
      +sb = P.I64.add(sb, P.I64.mul(w, P.I64.mul(b, a)))
      +sa = P.I64.add(sa, P.I64.mul(w, P.I64.mul(a, {P.I64{0, 255} : P.I64})))
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      h_row_accum.while_27(_fuel_27, P.I64.is_le(i, AxisCfg.get_i_end(cfgx)), i, cfgx, kind, in_w, y, in_rgba, sr, sg, sb, sa, out_w, ox, tmp, wsum)

@unsafe def h_row_accum.if_30(cond: Bool, +i: P.I64, +y: P.U64, +in_w: P.U64, +in_rgba: List<&2, U32>, +sr: P.I64, +w: P.I64, +sg: P.I64, +sb: P.I64, +sa: P.I64, +cfgx: AxisCfg, +_fuel_27: Nat, +kind: U32, +out_w: P.U64, +ox: P.U64, +tmp: List<&2, U32>, +wsum: P.I64) -> Bool:
  match cond:
    case True{}:
      +ix = P.I64.to_u64(i)
      +off = P.U64.mul(P.U64.add(P.U64.mul(y, in_w), ix), {P.U64{0, 4} : P.U64})
      h_row_accum.if_31(P.U64.is_ge(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, in_rgba))), in_rgba, off, sr, w, sg, sb, sa, i, cfgx, _fuel_27, kind, in_w, y, out_w, ox, tmp, wsum)
    case False{}:
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      h_row_accum.while_27(_fuel_27, P.I64.is_le(i, AxisCfg.get_i_end(cfgx)), i, cfgx, kind, in_w, y, in_rgba, sr, sg, sb, sa, out_w, ox, tmp, wsum)

@unsafe def h_row_accum.while_27(_fuel_27: Nat, _cond: Bool, +i: P.I64, +cfgx: AxisCfg, +kind: U32, +in_w: P.U64, +y: P.U64, +in_rgba: List<&2, U32>, +sr: P.I64, +sg: P.I64, +sb: P.I64, +sa: P.I64, +out_w: P.U64, +ox: P.U64, +tmp: List<&2, U32>, +wsum: P.I64) -> Bool:
  match _fuel_27 _cond:
    case 0n _:
      h_row_accum.while_exit_28(i, cfgx, kind, in_w, y, in_rgba, sr, sg, sb, sa, out_w, ox, tmp, wsum)
    case 1n+_ False{}:
      h_row_accum.while_exit_28(i, cfgx, kind, in_w, y, in_rgba, sr, sg, sb, sa, out_w, ox, tmp, wsum)
    case 1n+_fuel_27 True{}:
      +w = axis_tap_weight(cfgx, kind, i)
      h_row_accum.if_30(((P.I64.is_ne(w, {P.I64{0, 0} : P.I64}) && P.I64.is_ge(i, {P.I64{0, 0} : P.I64})) && P.U64.is_lt(P.I64.to_u64(i), in_w)), i, y, in_w, in_rgba, sr, w, sg, sb, sa, cfgx, _fuel_27, kind, out_w, ox, tmp, wsum)

def h_row_accum(+in_rgba: List<&2, U32>, +in_w: P.U64, +y: P.U64, +cfgx: AxisCfg, +kind: U32, +wsum: P.I64, +tmp: List<&2, U32>, +out_w: P.U64, +ox: P.U64) -> Bool:
  +sr = {P.I64{0, 0} : P.I64}
  +sg = {P.I64{0, 0} : P.I64}
  +sb = {P.I64{0, 0} : P.I64}
  +sa = {P.I64{0, 0} : P.I64}
  +i = AxisCfg.get_i_start(cfgx)
  h_row_accum.while_27(U32.to_nat(65536), P.I64.is_le(i, AxisCfg.get_i_end(cfgx)), i, cfgx, kind, in_w, y, in_rgba, sr, sg, sb, sa, out_w, ox, tmp, wsum)

def h_plane.while_exit_33(+ox: P.U64, +out_w: P.U64, +in_w: P.U64, +radius: P.U64, +kind: U32, +in_h: P.U64, +in_rgba: List<&2, U32>, +tmp: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def h_plane.while_exit_37(+y: P.U64, +in_h: P.U64, +in_rgba: List<&2, U32>, +in_w: P.U64, +cfgx: AxisCfg, +kind: U32, +wsum: P.I64, +tmp: List<&2, U32>, +out_w: P.U64, +ox: P.U64, +_fuel_32: Nat, +radius: P.U64) -> Bool:
  +ox = P.U64.add(ox, {P.U64{0, 1} : P.U64})
  h_plane.while_32(_fuel_32, P.U64.is_lt(ox, out_w), ox, out_w, in_w, radius, kind, in_h, in_rgba, tmp)

@unsafe def h_plane.if_38(cond: Bool, +y: P.U64, +in_h: P.U64, +_fuel_36: Nat, +in_rgba: List<&2, U32>, +in_w: P.U64, +cfgx: AxisCfg, +kind: U32, +wsum: P.I64, +tmp: List<&2, U32>, +out_w: P.U64, +ox: P.U64, +_fuel_32: Nat, +radius: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +y = P.U64.add(y, {P.U64{0, 1} : P.U64})
      h_plane.while_36(_fuel_36, P.U64.is_lt(y, in_h), y, in_h, in_rgba, in_w, cfgx, kind, wsum, tmp, out_w, ox, _fuel_32, radius)

@unsafe def h_plane.while_36(_fuel_36: Nat, _cond: Bool, +y: P.U64, +in_h: P.U64, +in_rgba: List<&2, U32>, +in_w: P.U64, +cfgx: AxisCfg, +kind: U32, +wsum: P.I64, +tmp: List<&2, U32>, +out_w: P.U64, +ox: P.U64, +_fuel_32: Nat, +radius: P.U64) -> Bool:
  match _fuel_36 _cond:
    case 0n _:
      h_plane.while_exit_37(y, in_h, in_rgba, in_w, cfgx, kind, wsum, tmp, out_w, ox, _fuel_32, radius)
    case 1n+_ False{}:
      h_plane.while_exit_37(y, in_h, in_rgba, in_w, cfgx, kind, wsum, tmp, out_w, ox, _fuel_32, radius)
    case 1n+_fuel_36 True{}:
      h_plane.if_38(Bool.not(h_row_accum(in_rgba, in_w, y, cfgx, kind, wsum, tmp, out_w, ox)), y, in_h, _fuel_36, in_rgba, in_w, cfgx, kind, wsum, tmp, out_w, ox, _fuel_32, radius)

def h_plane.if_35(cond: Bool, +in_h: P.U64, +in_rgba: List<&2, U32>, +in_w: P.U64, +cfgx: AxisCfg, +kind: U32, +wsum: P.I64, +tmp: List<&2, U32>, +out_w: P.U64, +ox: P.U64, +_fuel_32: Nat, +radius: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +y = {P.U64{0, 0} : P.U64}
      h_plane.while_36(U32.to_nat(65536), P.U64.is_lt(y, in_h), y, in_h, in_rgba, in_w, cfgx, kind, wsum, tmp, out_w, ox, _fuel_32, radius)

def h_plane.if_34(cond: Bool, +cfgx: AxisCfg, +kind: U32, +in_w: P.U64, +in_h: P.U64, +in_rgba: List<&2, U32>, +tmp: List<&2, U32>, +out_w: P.U64, +ox: P.U64, +_fuel_32: Nat, +radius: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +wsum = tap_weight_sum(cfgx, kind, in_w)
      h_plane.if_35(P.I64.is_le(wsum, {P.I64{0, 0} : P.I64}), in_h, in_rgba, in_w, cfgx, kind, wsum, tmp, out_w, ox, _fuel_32, radius)

@unsafe def h_plane.while_32(_fuel_32: Nat, _cond: Bool, +ox: P.U64, +out_w: P.U64, +in_w: P.U64, +radius: P.U64, +kind: U32, +in_h: P.U64, +in_rgba: List<&2, U32>, +tmp: List<&2, U32>) -> Bool:
  match _fuel_32 _cond:
    case 0n _:
      h_plane.while_exit_33(ox, out_w, in_w, radius, kind, in_h, in_rgba, tmp)
    case 1n+_ False{}:
      h_plane.while_exit_33(ox, out_w, in_w, radius, kind, in_h, in_rgba, tmp)
    case 1n+_fuel_32 True{}:
      +cfgx = axis_cfg(in_w, out_w, ox, radius)
      h_plane.if_34(((P.I64.is_le(AxisCfg.get_scale_q16(cfgx), {P.I64{0, 0} : P.I64}) || P.I64.is_lt(AxisCfg.get_taps(cfgx), {P.I64{0, 1} : P.I64})) || P.I64.is_gt(AxisCfg.get_taps(cfgx), MAX_TAPS())), cfgx, kind, in_w, in_h, in_rgba, tmp, out_w, ox, _fuel_32, radius)

def h_plane(+in_rgba: List<&2, U32>, +in_w: P.U64, +in_h: P.U64, +out_w: P.U64, +kind: U32, +radius: P.U64, +tmp: List<&2, U32>) -> Bool:
  +ox = {P.U64{0, 0} : P.U64}
  h_plane.while_32(U32.to_nat(65536), P.U64.is_lt(ox, out_w), ox, out_w, in_w, radius, kind, in_h, in_rgba, tmp)

def v_pixel.if_45(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_47(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_48(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_46(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_47(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_48(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_44(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_45(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_46(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_51(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_53(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_54(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_52(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_53(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_54(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_50(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_51(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_52(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_56(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_58(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_59(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_57(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_58(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_59(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_55(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_56(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_57(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_49(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_50(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_55(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_43(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_44(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_49(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_63(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_65(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_66(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_64(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_65(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_66(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_62(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_63(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_64(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_69(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_71(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_72(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_70(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_71(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_72(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_68(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_69(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_70(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_74(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_76(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_77(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_75(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_76(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_77(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_73(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_74(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_75(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_67(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_68(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_73(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_61(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_62(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_67(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_80(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_82(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_83(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_81(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_82(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_83(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_79(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_80(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_81(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_86(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_88(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_89(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_87(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_88(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_89(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_85(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_86(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_87(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_91(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_93(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_94(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_92(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_93(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_94(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_90(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_91(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_92(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_84(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_85(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_90(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_78(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_79(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_84(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_60(cond: Bool, +vg: P.I64, +vb: P.I64, +va: P.I64, +vr: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vg = MAX_PREMUL_Q16()
      v_pixel.if_61(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)
    case False{}:
      v_pixel.if_78(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)

def v_pixel.if_42(cond: Bool, +vg: P.I64, +vb: P.I64, +va: P.I64, +vr: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vg = {P.I64{0, 0} : P.I64}
      v_pixel.if_43(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)
    case False{}:
      v_pixel.if_60(P.I64.is_gt(vg, MAX_PREMUL_Q16()), vg, vb, va, vr)

def v_pixel.if_99(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_101(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_102(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_100(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_101(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_102(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_98(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_99(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_100(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_105(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_107(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_108(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_106(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_107(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_108(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_104(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_105(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_106(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_110(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_112(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_113(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_111(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_112(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_113(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_109(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_110(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_111(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_103(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_104(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_109(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_97(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_98(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_103(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_117(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_119(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_120(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_118(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_119(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_120(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_116(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_117(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_118(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_123(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_125(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_126(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_124(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_125(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_126(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_122(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_123(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_124(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_128(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_130(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_131(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_129(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_130(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_131(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_127(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_128(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_129(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_121(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_122(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_127(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_115(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_116(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_121(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_134(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_136(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_137(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_135(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_136(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_137(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_133(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_134(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_135(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_140(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_142(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_143(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_141(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_142(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_143(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_139(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_140(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_141(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_145(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_147(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_148(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_146(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_147(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_148(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_144(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_145(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_146(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_138(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_139(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_144(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_132(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_133(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_138(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_114(cond: Bool, +vg: P.I64, +vb: P.I64, +va: P.I64, +vr: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vg = MAX_PREMUL_Q16()
      v_pixel.if_115(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)
    case False{}:
      v_pixel.if_132(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)

def v_pixel.if_96(cond: Bool, +vg: P.I64, +vb: P.I64, +va: P.I64, +vr: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vg = {P.I64{0, 0} : P.I64}
      v_pixel.if_97(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)
    case False{}:
      v_pixel.if_114(P.I64.is_gt(vg, MAX_PREMUL_Q16()), vg, vb, va, vr)

def v_pixel.if_152(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_154(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_155(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_153(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_154(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_155(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_151(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_152(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_153(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_158(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_160(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_161(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_159(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_160(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_161(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_157(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_158(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_159(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_163(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_165(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_166(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_164(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_165(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_166(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_162(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_163(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_164(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_156(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_157(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_162(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_150(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_151(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_156(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_170(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_172(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_173(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_171(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_172(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_173(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_169(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_170(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_171(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_176(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_178(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_179(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_177(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_178(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_179(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_175(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_176(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_177(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_181(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_183(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_184(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_182(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_183(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_184(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_180(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_181(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_182(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_174(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_175(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_180(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_168(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_169(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_174(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_187(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_189(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_190(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_188(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_189(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_190(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_186(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_187(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_188(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_193(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_195(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_196(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_194(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_195(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_196(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_192(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_193(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_194(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_198(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_200(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_201(cond: Bool, +a_out: U32, +pr: P.I64, +pa: P.I64, +pg: P.I64, +pb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      P.Tup4{{0 : U32}, {0 : U32}, {0 : U32}, a_out}
    case False{}:
      +r_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pr, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +g_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pg, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      +b_out = clamp_u8_i64(P.I64.div(P.I64.add(P.I64.mul(pb, {P.I64{0, 255} : P.I64}), P.I64.div(pa, {P.I64{0, 2} : P.I64})), pa))
      P.Tup4{r_out, g_out, b_out, a_out}

def v_pixel.if_199(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = MAX_PREMUL_Q16()
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_200(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_201(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)

def v_pixel.if_197(cond: Bool, +va: P.I64, +vr: P.I64, +vg: P.I64, +vb: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +va = {P.I64{0, 0} : P.I64}
      +pr = P.I64.sar(P.I64.add(vr, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pg = P.I64.sar(P.I64.add(vg, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pb = P.I64.sar(P.I64.add(vb, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +pa = P.I64.sar(P.I64.add(va, {P.I64{0, 32768} : P.I64}), {16 : U32})
      +a_out = clamp_u8_i64(P.I64.div(P.I64.add(pa, {P.I64{0, 127} : P.I64}), {P.I64{0, 255} : P.I64}))
      v_pixel.if_198(P.I64.is_le(pa, {P.I64{0, 0} : P.I64}), a_out, pr, pa, pg, pb)
    case False{}:
      v_pixel.if_199(P.I64.is_gt(va, MAX_PREMUL_Q16()), va, vr, vg, vb)

def v_pixel.if_191(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = MAX_PREMUL_Q16()
      v_pixel.if_192(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_197(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)

def v_pixel.if_185(cond: Bool, +vb: P.I64, +va: P.I64, +vr: P.I64, +vg: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vb = {P.I64{0, 0} : P.I64}
      v_pixel.if_186(P.I64.is_lt(va, {P.I64{0, 0} : P.I64}), va, vr, vg, vb)
    case False{}:
      v_pixel.if_191(P.I64.is_gt(vb, MAX_PREMUL_Q16()), vb, va, vr, vg)

def v_pixel.if_167(cond: Bool, +vg: P.I64, +vb: P.I64, +va: P.I64, +vr: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vg = MAX_PREMUL_Q16()
      v_pixel.if_168(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)
    case False{}:
      v_pixel.if_185(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)

def v_pixel.if_149(cond: Bool, +vg: P.I64, +vb: P.I64, +va: P.I64, +vr: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vg = {P.I64{0, 0} : P.I64}
      v_pixel.if_150(P.I64.is_lt(vb, {P.I64{0, 0} : P.I64}), vb, va, vr, vg)
    case False{}:
      v_pixel.if_167(P.I64.is_gt(vg, MAX_PREMUL_Q16()), vg, vb, va, vr)

def v_pixel.if_95(cond: Bool, +vr: P.I64, +vg: P.I64, +vb: P.I64, +va: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vr = MAX_PREMUL_Q16()
      v_pixel.if_96(P.I64.is_lt(vg, {P.I64{0, 0} : P.I64}), vg, vb, va, vr)
    case False{}:
      v_pixel.if_149(P.I64.is_lt(vg, {P.I64{0, 0} : P.I64}), vg, vb, va, vr)

def v_pixel.if_41(cond: Bool, +vr: P.I64, +vg: P.I64, +vb: P.I64, +va: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +vr = {P.I64{0, 0} : P.I64}
      v_pixel.if_42(P.I64.is_lt(vg, {P.I64{0, 0} : P.I64}), vg, vb, va, vr)
    case False{}:
      v_pixel.if_95(P.I64.is_gt(vr, MAX_PREMUL_Q16()), vr, vg, vb, va)

def v_pixel.while_exit_40(+i: P.I64, +cfg: AxisCfg, +kind: U32, +in_h: P.U64, +out_w: P.U64, +x: P.U64, +tmp: List<&2, U32>, +sr: P.I64, +sg: P.I64, +sb: P.I64, +sa: P.I64, +wsum: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  +vr = div_round_i64(sr, wsum)
  +vg = div_round_i64(sg, wsum)
  +vb = div_round_i64(sb, wsum)
  +va = div_round_i64(sa, wsum)
  v_pixel.if_41(P.I64.is_lt(vr, {P.I64{0, 0} : P.I64}), vr, vg, vb, va)

@unsafe def v_pixel.if_203(cond: Bool, +sr: P.I64, +w: P.I64, +tmp: List<&2, U32>, +off: P.U64, +sg: P.I64, +sb: P.I64, +sa: P.I64, +i: P.I64, +cfg: AxisCfg, +_fuel_39: Nat, +kind: U32, +in_h: P.U64, +out_w: P.U64, +x: P.U64, +wsum: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +sr = P.I64.add(sr, P.I64.mul(w, P.I64.from_u32(P.List.get_u32(tmp, P.U64.to_u32(off)))))
      +sg = P.I64.add(sg, P.I64.mul(w, P.I64.from_u32(P.List.get_u32(tmp, P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))))))
      +sb = P.I64.add(sb, P.I64.mul(w, P.I64.from_u32(P.List.get_u32(tmp, P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))))))
      +sa = P.I64.add(sa, P.I64.mul(w, P.I64.from_u32(P.List.get_u32(tmp, P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))))))
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      v_pixel.while_39(_fuel_39, P.I64.is_le(i, AxisCfg.get_i_end(cfg)), i, cfg, kind, in_h, out_w, x, tmp, sr, sg, sb, sa, wsum)
    case False{}:
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      v_pixel.while_39(_fuel_39, P.I64.is_le(i, AxisCfg.get_i_end(cfg)), i, cfg, kind, in_h, out_w, x, tmp, sr, sg, sb, sa, wsum)

@unsafe def v_pixel.if_202(cond: Bool, +i: P.I64, +out_w: P.U64, +x: P.U64, +tmp: List<&2, U32>, +sr: P.I64, +w: P.I64, +sg: P.I64, +sb: P.I64, +sa: P.I64, +cfg: AxisCfg, +_fuel_39: Nat, +kind: U32, +in_h: P.U64, +wsum: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match cond:
    case True{}:
      +off = P.U64.mul(P.U64.add(P.U64.mul(P.I64.to_u64(i), out_w), x), {P.U64{0, 4} : P.U64})
      v_pixel.if_203(P.U64.is_lt(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, tmp))), sr, w, tmp, off, sg, sb, sa, i, cfg, _fuel_39, kind, in_h, out_w, x, wsum)
    case False{}:
      +i = P.I64.add(i, {P.I64{0, 1} : P.I64})
      v_pixel.while_39(_fuel_39, P.I64.is_le(i, AxisCfg.get_i_end(cfg)), i, cfg, kind, in_h, out_w, x, tmp, sr, sg, sb, sa, wsum)

@unsafe def v_pixel.while_39(_fuel_39: Nat, _cond: Bool, +i: P.I64, +cfg: AxisCfg, +kind: U32, +in_h: P.U64, +out_w: P.U64, +x: P.U64, +tmp: List<&2, U32>, +sr: P.I64, +sg: P.I64, +sb: P.I64, +sa: P.I64, +wsum: P.I64) -> P.Tup4<U32, U32, U32, U32>:
  match _fuel_39 _cond:
    case 0n _:
      v_pixel.while_exit_40(i, cfg, kind, in_h, out_w, x, tmp, sr, sg, sb, sa, wsum)
    case 1n+_ False{}:
      v_pixel.while_exit_40(i, cfg, kind, in_h, out_w, x, tmp, sr, sg, sb, sa, wsum)
    case 1n+_fuel_39 True{}:
      +w = axis_tap_weight(cfg, kind, i)
      v_pixel.if_202(((P.I64.is_ne(w, {P.I64{0, 0} : P.I64}) && P.I64.is_ge(i, {P.I64{0, 0} : P.I64})) && P.U64.is_lt(P.I64.to_u64(i), in_h)), i, out_w, x, tmp, sr, w, sg, sb, sa, cfg, _fuel_39, kind, in_h, wsum)

def v_pixel(+tmp: List<&2, U32>, +out_w: P.U64, +in_h: P.U64, +cfg: AxisCfg, +kind: U32, +wsum: P.I64, +x: P.U64) -> P.Tup4<U32, U32, U32, U32>:
  +sr = {P.I64{0, 0} : P.I64}
  +sg = {P.I64{0, 0} : P.I64}
  +sb = {P.I64{0, 0} : P.I64}
  +sa = {P.I64{0, 0} : P.I64}
  +i = AxisCfg.get_i_start(cfg)
  v_pixel.while_39(U32.to_nat(65536), P.I64.is_le(i, AxisCfg.get_i_end(cfg)), i, cfg, kind, in_h, out_w, x, tmp, sr, sg, sb, sa, wsum)

def v_plane.while_exit_205(+oy: P.U64, +out_h: P.U64, +in_h: P.U64, +radius: P.U64, +kind: U32, +out_w: P.U64, +tmp: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  {True{} : Bool}

@unsafe def v_plane.while_exit_209(+x: P.U64, +out_w: P.U64, +tmp: List<&2, U32>, +in_h: P.U64, +cfgy: AxisCfg, +kind: U32, +wsum: P.I64, +oy: P.U64, +out_rgba: List<&2, U32>, +out_h: P.U64, +_fuel_204: Nat, +radius: P.U64) -> Bool:
  +oy = P.U64.add(oy, {P.U64{0, 1} : P.U64})
  v_plane.while_204(_fuel_204, P.U64.is_lt(oy, out_h), oy, out_h, in_h, radius, kind, out_w, tmp, out_rgba)

@unsafe def v_plane.if_211(cond: Bool, +out_rgba: List<&2, U32>, +off: P.U64, +r: U32, +g: U32, +b: U32, +a: U32, +x: P.U64, +out_w: P.U64, +_fuel_208: Nat, +tmp: List<&2, U32>, +in_h: P.U64, +cfgy: AxisCfg, +kind: U32, +wsum: P.I64, +oy: P.U64, +out_h: P.U64, +_fuel_204: Nat, +radius: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(off)), r)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 1} : P.U64}))), g)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 2} : P.U64}))), b)
      +out_rgba = P.List.set_at(U32, out_rgba, U32.to_nat(P.U64.to_u32(P.U64.add(off, {P.U64{0, 3} : P.U64}))), a)
      +x = P.U64.add(x, {P.U64{0, 1} : P.U64})
      v_plane.while_208(_fuel_208, P.U64.is_lt(x, out_w), x, out_w, tmp, in_h, cfgy, kind, wsum, oy, out_rgba, out_h, _fuel_204, radius)

def v_plane.unpack_210(tup: P.Tup4<U32, U32, U32, U32>, +oy: P.U64, +out_w: P.U64, +x: P.U64, +out_rgba: List<&2, U32>, +_fuel_208: Nat, +tmp: List<&2, U32>, +in_h: P.U64, +cfgy: AxisCfg, +kind: U32, +wsum: P.I64, +out_h: P.U64, +_fuel_204: Nat, +radius: P.U64) -> Bool:
  match tup:
    case P.Tup4{+r, +g, +b, +a}:
      +off = P.U64.mul(P.U64.add(P.U64.mul(oy, out_w), x), {P.U64{0, 4} : P.U64})
      v_plane.if_211(P.U64.is_ge(P.U64.add(off, {P.U64{0, 3} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba))), out_rgba, off, r, g, b, a, x, out_w, _fuel_208, tmp, in_h, cfgy, kind, wsum, oy, out_h, _fuel_204, radius)

@unsafe def v_plane.while_208(_fuel_208: Nat, _cond: Bool, +x: P.U64, +out_w: P.U64, +tmp: List<&2, U32>, +in_h: P.U64, +cfgy: AxisCfg, +kind: U32, +wsum: P.I64, +oy: P.U64, +out_rgba: List<&2, U32>, +out_h: P.U64, +_fuel_204: Nat, +radius: P.U64) -> Bool:
  match _fuel_208 _cond:
    case 0n _:
      v_plane.while_exit_209(x, out_w, tmp, in_h, cfgy, kind, wsum, oy, out_rgba, out_h, _fuel_204, radius)
    case 1n+_ False{}:
      v_plane.while_exit_209(x, out_w, tmp, in_h, cfgy, kind, wsum, oy, out_rgba, out_h, _fuel_204, radius)
    case 1n+_fuel_208 True{}:
      v_plane.unpack_210(v_pixel(tmp, out_w, in_h, cfgy, kind, wsum, x), oy, out_w, x, out_rgba, _fuel_208, tmp, in_h, cfgy, kind, wsum, out_h, _fuel_204, radius)

def v_plane.if_207(cond: Bool, +out_w: P.U64, +tmp: List<&2, U32>, +in_h: P.U64, +cfgy: AxisCfg, +kind: U32, +wsum: P.I64, +oy: P.U64, +out_rgba: List<&2, U32>, +out_h: P.U64, +_fuel_204: Nat, +radius: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +x = {P.U64{0, 0} : P.U64}
      v_plane.while_208(U32.to_nat(65536), P.U64.is_lt(x, out_w), x, out_w, tmp, in_h, cfgy, kind, wsum, oy, out_rgba, out_h, _fuel_204, radius)

def v_plane.if_206(cond: Bool, +cfgy: AxisCfg, +kind: U32, +in_h: P.U64, +out_w: P.U64, +tmp: List<&2, U32>, +oy: P.U64, +out_rgba: List<&2, U32>, +out_h: P.U64, +_fuel_204: Nat, +radius: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +wsum = tap_weight_sum(cfgy, kind, in_h)
      v_plane.if_207(P.I64.is_le(wsum, {P.I64{0, 0} : P.I64}), out_w, tmp, in_h, cfgy, kind, wsum, oy, out_rgba, out_h, _fuel_204, radius)

@unsafe def v_plane.while_204(_fuel_204: Nat, _cond: Bool, +oy: P.U64, +out_h: P.U64, +in_h: P.U64, +radius: P.U64, +kind: U32, +out_w: P.U64, +tmp: List<&2, U32>, +out_rgba: List<&2, U32>) -> Bool:
  match _fuel_204 _cond:
    case 0n _:
      v_plane.while_exit_205(oy, out_h, in_h, radius, kind, out_w, tmp, out_rgba)
    case 1n+_ False{}:
      v_plane.while_exit_205(oy, out_h, in_h, radius, kind, out_w, tmp, out_rgba)
    case 1n+_fuel_204 True{}:
      +cfgy = axis_cfg(in_h, out_h, oy, radius)
      v_plane.if_206(((P.I64.is_le(AxisCfg.get_scale_q16(cfgy), {P.I64{0, 0} : P.I64}) || P.I64.is_lt(AxisCfg.get_taps(cfgy), {P.I64{0, 1} : P.I64})) || P.I64.is_gt(AxisCfg.get_taps(cfgy), MAX_TAPS())), cfgy, kind, in_h, out_w, tmp, oy, out_rgba, out_h, _fuel_204, radius)

def v_plane(+tmp: List<&2, U32>, +out_w: P.U64, +in_h: P.U64, +out_h: P.U64, +kind: U32, +radius: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  +oy = {P.U64{0, 0} : P.U64}
  v_plane.while_204(U32.to_nat(65536), P.U64.is_lt(oy, out_h), oy, out_h, in_h, radius, kind, out_w, tmp, out_rgba)

def resample_rgba.if_217(cond: Bool, +tmp: List<&2, U32>, +ow: P.U64, +ih: P.U64, +oh: P.U64, +kernel_kind: U32, +radius: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      v_plane(tmp, ow, ih, oh, kernel_kind, radius, out_rgba)

def resample_rgba.if_216(cond: Bool, +kernel_kind: U32, +in_rgba: List<&2, U32>, +iw: P.U64, +ih: P.U64, +ow: P.U64, +tmp: List<&2, U32>, +oh: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +radius = kernel_radius(kernel_kind)
      resample_rgba.if_217(Bool.not(h_plane(in_rgba, iw, ih, ow, kernel_kind, radius, tmp)), tmp, ow, ih, oh, kernel_kind, radius, out_rgba)

def resample_rgba.if_215(cond: Bool, +ow: P.U64, +ih: P.U64, +tmp: List<&2, U32>, +kernel_kind: U32, +in_rgba: List<&2, U32>, +iw: P.U64, +oh: P.U64, +out_rgba: List<&2, U32>) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      resample_rgba.if_216(P.U64.is_gt(P.U64.mul(P.U64.mul(ow, ih), {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, tmp))), kernel_kind, in_rgba, iw, ih, ow, tmp, oh, out_rgba)

def resample_rgba.if_214(cond: Bool, +ow: P.U64, +oh: P.U64, +out_rgba: List<&2, U32>, +ih: P.U64, +tmp: List<&2, U32>, +kernel_kind: U32, +in_rgba: List<&2, U32>, +iw: P.U64) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      resample_rgba.if_215(P.U64.is_gt(P.U64.mul(P.U64.mul(ow, oh), {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, out_rgba))), ow, ih, tmp, kernel_kind, in_rgba, iw, oh, out_rgba)

def resample_rgba.if_213(cond: Bool, +in_w: U32, +in_h: U32, +out_w: U32, +out_h: U32, +in_rgba: List<&2, U32>, +out_rgba: List<&2, U32>, +tmp: List<&2, U32>, +kernel_kind: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      +iw = P.U64.from_u32(in_w)
      +ih = P.U64.from_u32(in_h)
      +ow = P.U64.from_u32(out_w)
      +oh = P.U64.from_u32(out_h)
      resample_rgba.if_214(P.U64.is_gt(P.U64.mul(P.U64.mul(iw, ih), {P.U64{0, 4} : P.U64}), P.U64.from_u32(P.List.len_u32(U32, in_rgba))), ow, oh, out_rgba, ih, tmp, kernel_kind, in_rgba, iw)

def resample_rgba.if_212(cond: Bool, +in_w: U32, +in_h: U32, +out_w: U32, +out_h: U32, +in_rgba: List<&2, U32>, +out_rgba: List<&2, U32>, +tmp: List<&2, U32>, +kernel_kind: U32) -> Bool:
  match cond:
    case True{}:
      {False{} : Bool}
    case False{}:
      resample_rgba.if_213((((U32.is_gt(in_w, {32768 : U32}) || U32.is_gt(in_h, {32768 : U32})) || U32.is_gt(out_w, {32768 : U32})) || U32.is_gt(out_h, {32768 : U32})), in_w, in_h, out_w, out_h, in_rgba, out_rgba, tmp, kernel_kind)

def resample_rgba(+in_rgba: List<&2, U32>, +in_w: U32, +in_h: U32, +out_rgba: List<&2, U32>, +out_w: U32, +out_h: U32, +kernel_kind: U32, +tmp: List<&2, U32>) -> Bool:
  resample_rgba.if_212(((((U32.is_eq(in_w, {0 : U32}) || U32.is_eq(in_h, {0 : U32})) || U32.is_eq(out_w, {0 : U32})) || U32.is_eq(out_h, {0 : U32})) || U32.is_gt(kernel_kind, {2 : U32})), in_w, in_h, out_w, out_h, in_rgba, out_rgba, tmp, kernel_kind)
