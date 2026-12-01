module tt_um_dvirdc_gf180_diff8 (VDPWR,
    VGND,
    clk,
    ena,
    rst_n,
    ua,
    ui_in,
    uio_in,
    uio_oe,
    uio_out,
    uo_out);
 inout VDPWR;
 inout VGND;
 input clk;
 input ena;
 input rst_n;
 inout [7:0] ua;
 input [7:0] ui_in;
 input [7:0] uio_in;
 output [7:0] uio_oe;
 output [7:0] uio_out;
 output [7:0] uo_out;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire _0581_;
 wire _0582_;
 wire _0583_;
 wire _0584_;
 wire _0585_;
 wire _0586_;
 wire _0587_;
 wire _0588_;
 wire _0589_;
 wire _0590_;
 wire _0591_;
 wire _0592_;
 wire _0593_;
 wire _0594_;
 wire _0595_;
 wire _0596_;
 wire _0597_;
 wire _0598_;
 wire _0599_;
 wire _0600_;
 wire _0601_;
 wire _0602_;
 wire _0603_;
 wire _0604_;
 wire _0605_;
 wire _0606_;
 wire _0607_;
 wire _0608_;
 wire _0609_;
 wire _0610_;
 wire _0611_;
 wire _0612_;
 wire _0613_;
 wire _0614_;
 wire _0615_;
 wire _0616_;
 wire _0617_;
 wire _0618_;
 wire _0619_;
 wire _0620_;
 wire _0621_;
 wire _0622_;
 wire _0623_;
 wire _0624_;
 wire _0625_;
 wire _0626_;
 wire _0627_;
 wire _0628_;
 wire _0629_;
 wire _0630_;
 wire _0631_;
 wire _0632_;
 wire _0633_;
 wire _0634_;
 wire _0635_;
 wire _0636_;
 wire _0637_;
 wire _0638_;
 wire _0639_;
 wire _0640_;
 wire _0641_;
 wire _0642_;
 wire _0643_;
 wire _0644_;
 wire _0645_;
 wire _0646_;
 wire _0647_;
 wire _0648_;
 wire _0649_;
 wire _0650_;
 wire _0651_;
 wire _0652_;
 wire _0653_;
 wire _0654_;
 wire _0655_;
 wire _0656_;
 wire _0657_;
 wire _0658_;
 wire _0659_;
 wire _0660_;
 wire _0661_;
 wire _0662_;
 wire _0663_;
 wire _0664_;
 wire _0665_;
 wire _0666_;
 wire _0667_;
 wire _0668_;
 wire _0669_;
 wire _0670_;
 wire _0671_;
 wire _0672_;
 wire _0673_;
 wire _0674_;
 wire _0675_;
 wire _0676_;
 wire _0677_;
 wire _0678_;
 wire _0679_;
 wire _0680_;
 wire _0681_;
 wire _0682_;
 wire _0683_;
 wire _0684_;
 wire _0685_;
 wire _0686_;
 wire _0687_;
 wire _0688_;
 wire _0689_;
 wire _0690_;
 wire _0691_;
 wire _0692_;
 wire _0693_;
 wire _0694_;
 wire _0695_;
 wire _0696_;
 wire _0697_;
 wire _0698_;
 wire _0699_;
 wire _0700_;
 wire _0701_;
 wire _0702_;
 wire _0703_;
 wire _0704_;
 wire _0705_;
 wire _0706_;
 wire _0707_;
 wire _0708_;
 wire _0709_;
 wire _0710_;
 wire _0711_;
 wire _0712_;
 wire _0713_;
 wire _0714_;
 wire _0715_;
 wire _0716_;
 wire _0717_;
 wire _0718_;
 wire _0719_;
 wire _0720_;
 wire _0721_;
 wire _0722_;
 wire _0723_;
 wire _0724_;
 wire _0725_;
 wire _0726_;
 wire _0727_;
 wire _0728_;
 wire _0729_;
 wire _0730_;
 wire _0731_;
 wire _0732_;
 wire _0733_;
 wire _0734_;
 wire _0735_;
 wire _0736_;
 wire _0737_;
 wire _0738_;
 wire _0739_;
 wire _0740_;
 wire _0741_;
 wire _0742_;
 wire _0743_;
 wire _0744_;
 wire _0745_;
 wire _0746_;
 wire _0747_;
 wire _0748_;
 wire _0749_;
 wire _0750_;
 wire _0751_;
 wire _0752_;
 wire _0753_;
 wire _0754_;
 wire _0755_;
 wire _0756_;
 wire _0757_;
 wire _0758_;
 wire _0759_;
 wire _0760_;
 wire _0761_;
 wire _0762_;
 wire _0763_;
 wire _0764_;
 wire _0765_;
 wire _0766_;
 wire _0767_;
 wire _0768_;
 wire _0769_;
 wire _0770_;
 wire _0771_;
 wire _0772_;
 wire _0773_;
 wire _0774_;
 wire _0775_;
 wire _0776_;
 wire _0777_;
 wire _0778_;
 wire _0779_;
 wire _0780_;
 wire _0781_;
 wire _0782_;
 wire _0783_;
 wire _0784_;
 wire _0785_;
 wire _0786_;
 wire _0787_;
 wire _0788_;
 wire _0789_;
 wire _0790_;
 wire _0791_;
 wire _0792_;
 wire _0793_;
 wire _0794_;
 wire _0795_;
 wire _0796_;
 wire _0797_;
 wire _0798_;
 wire _0799_;
 wire _0800_;
 wire _0801_;
 wire _0802_;
 wire _0803_;
 wire _0804_;
 wire _0805_;
 wire _0806_;
 wire _0807_;
 wire _0808_;
 wire _0809_;
 wire _0810_;
 wire _0811_;
 wire _0812_;
 wire _0813_;
 wire _0814_;
 wire _0815_;
 wire _0816_;
 wire _0817_;
 wire _0818_;
 wire _0819_;
 wire _0820_;
 wire _0821_;
 wire _0822_;
 wire _0823_;
 wire _0824_;
 wire _0825_;
 wire _0826_;
 wire _0827_;
 wire _0828_;
 wire _0829_;
 wire _0830_;
 wire _0831_;
 wire _0832_;
 wire _0833_;
 wire _0834_;
 wire _0835_;
 wire _0836_;
 wire _0837_;
 wire _0838_;
 wire _0839_;
 wire _0840_;
 wire _0841_;
 wire _0842_;
 wire _0843_;
 wire _0844_;
 wire _0845_;
 wire _0846_;
 wire _0847_;
 wire _0848_;
 wire _0849_;
 wire _0850_;
 wire _0851_;
 wire _0852_;
 wire _0853_;
 wire _0854_;
 wire _0855_;
 wire _0856_;
 wire _0857_;
 wire _0858_;
 wire _0859_;
 wire _0860_;
 wire _0861_;
 wire _0862_;
 wire _0863_;
 wire _0864_;
 wire _0865_;
 wire _0866_;
 wire _0867_;
 wire _0868_;
 wire _0869_;
 wire _0870_;
 wire _0871_;
 wire _0872_;
 wire _0873_;
 wire _0874_;
 wire _0875_;
 wire _0876_;
 wire _0877_;
 wire _0878_;
 wire _0879_;
 wire _0880_;
 wire _0881_;
 wire _0882_;
 wire _0883_;
 wire _0884_;
 wire _0885_;
 wire _0886_;
 wire _0887_;
 wire _0888_;
 wire _0889_;
 wire _0890_;
 wire _0891_;
 wire _0892_;
 wire _0893_;
 wire _0894_;
 wire _0895_;
 wire _0896_;
 wire _0897_;
 wire _0898_;
 wire _0899_;
 wire _0900_;
 wire _0901_;
 wire _0902_;
 wire _0903_;
 wire _0904_;
 wire _0905_;
 wire _0906_;
 wire _0907_;
 wire _0908_;
 wire _0909_;
 wire _0910_;
 wire _0911_;
 wire _0912_;
 wire _0913_;
 wire _0914_;
 wire _0915_;
 wire _0916_;
 wire _0917_;
 wire _0918_;
 wire _0919_;
 wire _0920_;
 wire _0921_;
 wire _0922_;
 wire _0923_;
 wire _0924_;
 wire _0925_;
 wire _0926_;
 wire _0927_;
 wire _0928_;
 wire _0929_;
 wire _0930_;
 wire _0931_;
 wire _0932_;
 wire _0933_;
 wire _0934_;
 wire _0935_;
 wire _0936_;
 wire _0937_;
 wire _0938_;
 wire _0939_;
 wire _0940_;
 wire _0941_;
 wire _0942_;
 wire _0943_;
 wire _0944_;
 wire _0945_;
 wire _0946_;
 wire _0947_;
 wire _0948_;
 wire _0949_;
 wire _0950_;
 wire _0951_;
 wire _0952_;
 wire _0953_;
 wire _0954_;
 wire _0955_;
 wire _0956_;
 wire _0957_;
 wire _0958_;
 wire _0959_;
 wire _0960_;
 wire _0961_;
 wire _0962_;
 wire _0963_;
 wire _0964_;
 wire _0965_;
 wire _0966_;
 wire _0967_;
 wire _0968_;
 wire _0969_;
 wire _0970_;
 wire _0971_;
 wire _0972_;
 wire _0973_;
 wire _0974_;
 wire _0975_;
 wire _0976_;
 wire _0977_;
 wire _0978_;
 wire _0979_;
 wire _0980_;
 wire _0981_;
 wire _0982_;
 wire _0983_;
 wire _0984_;
 wire _0985_;
 wire _0986_;
 wire _0987_;
 wire _0988_;
 wire _0989_;
 wire _0990_;
 wire _0991_;
 wire _0992_;
 wire _0993_;
 wire _0994_;
 wire _0995_;
 wire _0996_;
 wire _0997_;
 wire _0998_;
 wire _0999_;
 wire _1000_;
 wire _1001_;
 wire _1002_;
 wire _1003_;
 wire _1004_;
 wire _1005_;
 wire _1006_;
 wire _1007_;
 wire _1008_;
 wire _1009_;
 wire _1010_;
 wire _1011_;
 wire _1012_;
 wire _1013_;
 wire _1014_;
 wire _1015_;
 wire _1016_;
 wire _1017_;
 wire _1018_;
 wire _1019_;
 wire _1020_;
 wire _1021_;
 wire _1022_;
 wire _1023_;
 wire _1024_;
 wire _1025_;
 wire _1026_;
 wire _1027_;
 wire _1028_;
 wire _1029_;
 wire _1030_;
 wire _1031_;
 wire _1032_;
 wire _1033_;
 wire _1034_;
 wire _1035_;
 wire _1036_;
 wire _1037_;
 wire _1038_;
 wire _1039_;
 wire _1040_;
 wire _1041_;
 wire _1042_;
 wire _1043_;
 wire _1044_;
 wire _1045_;
 wire _1046_;
 wire _1047_;
 wire _1048_;
 wire _1049_;
 wire _1050_;
 wire _1051_;
 wire _1052_;
 wire _1053_;
 wire _1054_;
 wire _1055_;
 wire _1056_;
 wire _1057_;
 wire _1058_;
 wire _1059_;
 wire _1060_;
 wire _1061_;
 wire _1062_;
 wire _1063_;
 wire _1064_;
 wire _1065_;
 wire _1066_;
 wire _1067_;
 wire _1068_;
 wire _1069_;
 wire _1070_;
 wire _1071_;
 wire _1072_;
 wire _1073_;
 wire _1074_;
 wire _1075_;
 wire _1076_;
 wire _1077_;
 wire _1078_;
 wire _1079_;
 wire _1080_;
 wire _1081_;
 wire _1082_;
 wire _1083_;
 wire _1084_;
 wire _1085_;
 wire _1086_;
 wire _1087_;
 wire _1088_;
 wire _1089_;
 wire _1090_;
 wire _1091_;
 wire _1092_;
 wire _1093_;
 wire _1094_;
 wire _1095_;
 wire _1096_;
 wire _1097_;
 wire _1098_;
 wire _1099_;
 wire _1100_;
 wire _1101_;
 wire _1102_;
 wire _1103_;
 wire _1104_;
 wire _1105_;
 wire _1106_;
 wire _1107_;
 wire _1108_;
 wire _1109_;
 wire _1110_;
 wire _1111_;
 wire _1112_;
 wire _1113_;
 wire _1114_;
 wire _1115_;
 wire _1116_;
 wire _1117_;
 wire _1118_;
 wire _1119_;
 wire _1120_;
 wire _1121_;
 wire _1122_;
 wire _1123_;
 wire _1124_;
 wire _1125_;
 wire _1126_;
 wire _1127_;
 wire _1128_;
 wire _1129_;
 wire _1130_;
 wire _1131_;
 wire _1132_;
 wire _1133_;
 wire _1134_;
 wire _1135_;
 wire _1136_;
 wire _1137_;
 wire _1138_;
 wire _1139_;
 wire _1140_;
 wire _1141_;
 wire _1142_;
 wire _1143_;
 wire _1144_;
 wire _1145_;
 wire _1146_;
 wire _1147_;
 wire _1148_;
 wire _1149_;
 wire _1150_;
 wire _1151_;
 wire _1152_;
 wire _1153_;
 wire _1154_;
 wire _1155_;
 wire _1156_;
 wire _1157_;
 wire _1158_;
 wire _1159_;
 wire _1160_;
 wire _1161_;
 wire _1162_;
 wire _1163_;
 wire _1164_;
 wire _1165_;
 wire _1166_;
 wire _1167_;
 wire _1168_;
 wire _1169_;
 wire _1170_;
 wire _1171_;
 wire _1172_;
 wire _1173_;
 wire _1174_;
 wire _1175_;
 wire _1176_;
 wire _1177_;
 wire _1178_;
 wire _1179_;
 wire _1180_;
 wire _1181_;
 wire _1182_;
 wire _1183_;
 wire _1184_;
 wire _1185_;
 wire _1186_;
 wire _1187_;
 wire _1188_;
 wire _1189_;
 wire _1190_;
 wire _1191_;
 wire _1192_;
 wire _1193_;
 wire _1194_;
 wire _1195_;
 wire _1196_;
 wire _1197_;
 wire _1198_;
 wire _1199_;
 wire _1200_;
 wire _1201_;
 wire _1202_;
 wire _1203_;
 wire _1204_;
 wire _1205_;
 wire _1206_;
 wire _1207_;
 wire _1208_;
 wire _1209_;
 wire _1210_;
 wire _1211_;
 wire _1212_;
 wire _1213_;
 wire _1214_;
 wire _1215_;
 wire _1216_;
 wire _1217_;
 wire _1218_;
 wire _1219_;
 wire _1220_;
 wire _1221_;
 wire _1222_;
 wire _1223_;
 wire _1224_;
 wire _1225_;
 wire _1226_;
 wire _1227_;
 wire _1228_;
 wire _1229_;
 wire _1230_;
 wire _1231_;
 wire _1232_;
 wire _1233_;
 wire _1234_;
 wire _1235_;
 wire _1236_;
 wire _1237_;
 wire _1238_;
 wire _1239_;
 wire _1240_;
 wire _1241_;
 wire _1242_;
 wire _1243_;
 wire _1244_;
 wire _1245_;
 wire _1246_;
 wire _1247_;
 wire _1248_;
 wire _1249_;
 wire _1250_;
 wire _1251_;
 wire _1252_;
 wire _1253_;
 wire _1254_;
 wire _1255_;
 wire _1256_;
 wire _1257_;
 wire _1258_;
 wire _1259_;
 wire _1260_;
 wire _1261_;
 wire _1262_;
 wire _1263_;
 wire _1264_;
 wire _1265_;
 wire _1266_;
 wire _1267_;
 wire _1268_;
 wire _1269_;
 wire _1270_;
 wire _1271_;
 wire _1272_;
 wire _1273_;
 wire _1274_;
 wire _1275_;
 wire _1276_;
 wire _1277_;
 wire _1278_;
 wire _1279_;
 wire _1280_;
 wire _1281_;
 wire _1282_;
 wire _1283_;
 wire _1284_;
 wire _1285_;
 wire _1286_;
 wire _1287_;
 wire _1288_;
 wire _1289_;
 wire _1290_;
 wire _1291_;
 wire _1292_;
 wire _1293_;
 wire _1294_;
 wire _1295_;
 wire _1296_;
 wire _1297_;
 wire _1298_;
 wire _1299_;
 wire _1300_;
 wire _1301_;
 wire _1302_;
 wire _1303_;
 wire _1304_;
 wire _1305_;
 wire _1306_;
 wire _1307_;
 wire _1308_;
 wire _1309_;
 wire _1310_;
 wire _1311_;
 wire _1312_;
 wire _1313_;
 wire _1314_;
 wire _1315_;
 wire _1316_;
 wire _1317_;
 wire _1318_;
 wire _1319_;
 wire _1320_;
 wire _1321_;
 wire _1322_;
 wire _1323_;
 wire _1324_;
 wire _1325_;
 wire _1326_;
 wire _1327_;
 wire _1328_;
 wire _1329_;
 wire _1330_;
 wire _1331_;
 wire _1332_;
 wire _1333_;
 wire _1334_;
 wire _1335_;
 wire _1336_;
 wire _1337_;
 wire _1338_;
 wire _1339_;
 wire _1340_;
 wire _1341_;
 wire _1342_;
 wire _1343_;
 wire _1344_;
 wire _1345_;
 wire _1346_;
 wire _1347_;
 wire _1348_;
 wire _1349_;
 wire _1350_;
 wire _1351_;
 wire _1352_;
 wire _1353_;
 wire _1354_;
 wire _1355_;
 wire _1356_;
 wire _1357_;
 wire _1358_;
 wire _1359_;
 wire _1360_;
 wire _1361_;
 wire _1362_;
 wire _1363_;
 wire _1364_;
 wire _1365_;
 wire _1366_;
 wire _1367_;
 wire _1368_;
 wire _1369_;
 wire _1370_;
 wire _1371_;
 wire _1372_;
 wire _1373_;
 wire _1374_;
 wire _1375_;
 wire _1376_;
 wire _1377_;
 wire _1378_;
 wire _1379_;
 wire _1380_;
 wire _1381_;
 wire _1382_;
 wire _1383_;
 wire _1384_;
 wire _1385_;
 wire _1386_;
 wire _1387_;
 wire _1388_;
 wire _1389_;
 wire _1390_;
 wire _1391_;
 wire _1392_;
 wire _1393_;
 wire _1394_;
 wire _1395_;
 wire _1396_;
 wire _1397_;
 wire _1398_;
 wire _1399_;
 wire _1400_;
 wire _1401_;
 wire _1402_;
 wire _1403_;
 wire _1404_;
 wire _1405_;
 wire _1406_;
 wire _1407_;
 wire _1408_;
 wire _1409_;
 wire _1410_;
 wire _1411_;
 wire _1412_;
 wire _1413_;
 wire _1414_;
 wire _1415_;
 wire _1416_;
 wire _1417_;
 wire _1418_;
 wire _1419_;
 wire _1420_;
 wire _1421_;
 wire _1422_;
 wire _1423_;
 wire _1424_;
 wire _1425_;
 wire _1426_;
 wire _1427_;
 wire _1428_;
 wire _1429_;
 wire _1430_;
 wire _1431_;
 wire _1432_;
 wire _1433_;
 wire _1434_;
 wire _1435_;
 wire _1436_;
 wire _1437_;
 wire _1438_;
 wire _1439_;
 wire _1440_;
 wire _1441_;
 wire _1442_;
 wire _1443_;
 wire _1444_;
 wire _1445_;
 wire _1446_;
 wire _1447_;
 wire _1448_;
 wire _1449_;
 wire _1450_;
 wire _1451_;
 wire _1452_;
 wire _1453_;
 wire _1454_;
 wire _1455_;
 wire _1456_;
 wire _1457_;
 wire _1458_;
 wire _1459_;
 wire _1460_;
 wire _1461_;
 wire _1462_;
 wire _1463_;
 wire _1464_;
 wire _1465_;
 wire _1466_;
 wire _1467_;
 wire _1468_;
 wire _1469_;
 wire _1470_;
 wire _1471_;
 wire _1472_;
 wire _1473_;
 wire _1474_;
 wire _1475_;
 wire _1476_;
 wire _1477_;
 wire _1478_;
 wire _1479_;
 wire _1480_;
 wire _1481_;
 wire _1482_;
 wire _1483_;
 wire _1484_;
 wire _1485_;
 wire _1486_;
 wire _1487_;
 wire _1488_;
 wire _1489_;
 wire _1490_;
 wire _1491_;
 wire _1492_;
 wire _1493_;
 wire _1494_;
 wire _1495_;
 wire _1496_;
 wire _1497_;
 wire _1498_;
 wire _1499_;
 wire _1500_;
 wire _1501_;
 wire _1502_;
 wire _1503_;
 wire _1504_;
 wire _1505_;
 wire _1506_;
 wire _1507_;
 wire _1508_;
 wire _1509_;
 wire _1510_;
 wire _1511_;
 wire _1512_;
 wire _1513_;
 wire _1514_;
 wire _1515_;
 wire _1516_;
 wire _1517_;
 wire _1518_;
 wire _1519_;
 wire _1520_;
 wire _1521_;
 wire _1522_;
 wire _1523_;
 wire _1524_;
 wire _1525_;
 wire _1526_;
 wire _1527_;
 wire _1528_;
 wire _1529_;
 wire _1530_;
 wire _1531_;
 wire _1532_;
 wire _1533_;
 wire _1534_;
 wire _1535_;
 wire _1536_;
 wire _1537_;
 wire _1538_;
 wire _1539_;
 wire _1540_;
 wire _1541_;
 wire _1542_;
 wire _1543_;
 wire _1544_;
 wire _1545_;
 wire _1546_;
 wire _1547_;
 wire _1548_;
 wire _1549_;
 wire _1550_;
 wire _1551_;
 wire _1552_;
 wire _1553_;
 wire _1554_;
 wire _1555_;
 wire _1556_;
 wire _1557_;
 wire _1558_;
 wire _1559_;
 wire _1560_;
 wire _1561_;
 wire _1562_;
 wire _1563_;
 wire _1564_;
 wire _1565_;
 wire _1566_;
 wire _1567_;
 wire _1568_;
 wire _1569_;
 wire _1570_;
 wire _1571_;
 wire _1572_;
 wire _1573_;
 wire _1574_;
 wire _1575_;
 wire _1576_;
 wire _1577_;
 wire _1578_;
 wire _1579_;
 wire _1580_;
 wire _1581_;
 wire _1582_;
 wire _1583_;
 wire _1584_;
 wire _1585_;
 wire _1586_;
 wire _1587_;
 wire _1588_;
 wire _1589_;
 wire _1590_;
 wire _1591_;
 wire _1592_;
 wire _1593_;
 wire _1594_;
 wire _1595_;
 wire _1596_;
 wire _1597_;
 wire _1598_;
 wire _1599_;
 wire _1600_;
 wire _1601_;
 wire _1602_;
 wire _1603_;
 wire _1604_;
 wire _1605_;
 wire _1606_;
 wire _1607_;
 wire _1608_;
 wire _1609_;
 wire _1610_;
 wire _1611_;
 wire _1612_;
 wire _1613_;
 wire _1614_;
 wire _1615_;
 wire _1616_;
 wire _1617_;
 wire _1618_;
 wire _1619_;
 wire _1620_;
 wire _1621_;
 wire _1622_;
 wire _1623_;
 wire _1624_;
 wire _1625_;
 wire _1626_;
 wire _1627_;
 wire _1628_;
 wire _1629_;
 wire _1630_;
 wire _1631_;
 wire _1632_;
 wire _1633_;
 wire _1634_;
 wire _1635_;
 wire _1636_;
 wire _1637_;
 wire _1638_;
 wire _1639_;
 wire _1640_;
 wire _1641_;
 wire _1642_;
 wire _1643_;
 wire _1644_;
 wire _1645_;
 wire _1646_;
 wire _1647_;
 wire _1648_;
 wire _1649_;
 wire _1650_;
 wire _1651_;
 wire _1652_;
 wire _1653_;
 wire _1654_;
 wire _1655_;
 wire _1656_;
 wire _1657_;
 wire _1658_;
 wire _1659_;
 wire _1660_;
 wire _1661_;
 wire _1662_;
 wire _1663_;
 wire _1664_;
 wire _1665_;
 wire _1666_;
 wire _1667_;
 wire _1668_;
 wire _1669_;
 wire _1670_;
 wire _1671_;
 wire _1672_;
 wire _1673_;
 wire _1674_;
 wire _1675_;
 wire _1676_;
 wire _1677_;
 wire _1678_;
 wire _1679_;
 wire _1680_;
 wire _1681_;
 wire _1682_;
 wire _1683_;
 wire _1684_;
 wire _1685_;
 wire _1686_;
 wire _1687_;
 wire _1688_;
 wire _1689_;
 wire _1690_;
 wire _1691_;
 wire _1692_;
 wire _1693_;
 wire _1694_;
 wire _1695_;
 wire _1696_;
 wire _1697_;
 wire _1698_;
 wire _1699_;
 wire _1700_;
 wire _1701_;
 wire _1702_;
 wire _1703_;
 wire _1704_;
 wire _1705_;
 wire _1706_;
 wire _1707_;
 wire _1708_;
 wire _1709_;
 wire _1710_;
 wire _1711_;
 wire _1712_;
 wire _1713_;
 wire _1714_;
 wire _1715_;
 wire _1716_;
 wire _1717_;
 wire _1718_;
 wire _1719_;
 wire _1720_;
 wire _1721_;
 wire _1722_;
 wire _1723_;
 wire _1724_;
 wire _1725_;
 wire _1726_;
 wire _1727_;
 wire _1728_;
 wire _1729_;
 wire _1730_;
 wire _1731_;
 wire _1732_;
 wire _1733_;
 wire _1734_;
 wire _1735_;
 wire _1736_;
 wire _1737_;
 wire _1738_;
 wire _1739_;
 wire _1740_;
 wire _1741_;
 wire _1742_;
 wire _1743_;
 wire _1744_;
 wire _1745_;
 wire _1746_;
 wire _1747_;
 wire _1748_;
 wire _1749_;
 wire _1750_;
 wire _1751_;
 wire _1752_;
 wire _1753_;
 wire _1754_;
 wire _1755_;
 wire _1756_;
 wire _1757_;
 wire _1758_;
 wire _1759_;
 wire _1760_;
 wire _1761_;
 wire _1762_;
 wire _1763_;
 wire _1764_;
 wire _1765_;
 wire _1766_;
 wire _1767_;
 wire _1768_;
 wire _1769_;
 wire _1770_;
 wire _1771_;
 wire _1772_;
 wire _1773_;
 wire _1774_;
 wire _1775_;
 wire _1776_;
 wire _1777_;
 wire _1778_;
 wire _1779_;
 wire _1780_;
 wire _1781_;
 wire _1782_;
 wire _1783_;
 wire _1784_;
 wire _1785_;
 wire _1786_;
 wire _1787_;
 wire _1788_;
 wire _1789_;
 wire _1790_;
 wire _1791_;
 wire _1792_;
 wire _1793_;
 wire _1794_;
 wire _1795_;
 wire _1796_;
 wire _1797_;
 wire _1798_;
 wire _1799_;
 wire _1800_;
 wire _1801_;
 wire _1802_;
 wire _1803_;
 wire _1804_;
 wire _1805_;
 wire _1806_;
 wire _1807_;
 wire _1808_;
 wire _1809_;
 wire _1810_;
 wire _1811_;
 wire _1812_;
 wire _1813_;
 wire _1814_;
 wire _1815_;
 wire _1816_;
 wire _1817_;
 wire _1818_;
 wire _1819_;
 wire _1820_;
 wire _1821_;
 wire _1822_;
 wire _1823_;
 wire _1824_;
 wire _1825_;
 wire _1826_;
 wire _1827_;
 wire _1828_;
 wire _1829_;
 wire _1830_;
 wire _1831_;
 wire _1832_;
 wire _1833_;
 wire _1834_;
 wire _1835_;
 wire _1836_;
 wire _1837_;
 wire _1838_;
 wire _1839_;
 wire _1840_;
 wire _1841_;
 wire _1842_;
 wire _1843_;
 wire _1844_;
 wire _1845_;
 wire _1846_;
 wire _1847_;
 wire _1848_;
 wire _1849_;
 wire _1850_;
 wire _1851_;
 wire _1852_;
 wire _1853_;
 wire _1854_;
 wire _1855_;
 wire _1856_;
 wire _1857_;
 wire _1858_;
 wire _1859_;
 wire _1860_;
 wire _1861_;
 wire _1862_;
 wire _1863_;
 wire _1864_;
 wire _1865_;
 wire _1866_;
 wire _1867_;
 wire _1868_;
 wire _1869_;
 wire _1870_;
 wire _1871_;
 wire _1872_;
 wire _1873_;
 wire _1874_;
 wire _1875_;
 wire _1876_;
 wire _1877_;
 wire _1878_;
 wire _1879_;
 wire _1880_;
 wire _1881_;
 wire _1882_;
 wire _1883_;
 wire _1884_;
 wire _1885_;
 wire _1886_;
 wire _1887_;
 wire _1888_;
 wire _1889_;
 wire _1890_;
 wire _1891_;
 wire _1892_;
 wire _1893_;
 wire _1894_;
 wire _1895_;
 wire _1896_;
 wire _1897_;
 wire _1898_;
 wire _1899_;
 wire _1900_;
 wire _1901_;
 wire _1902_;
 wire _1903_;
 wire _1904_;
 wire _1905_;
 wire _1906_;
 wire _1907_;
 wire _1908_;
 wire _1909_;
 wire _1910_;
 wire _1911_;
 wire _1912_;
 wire _1913_;
 wire _1914_;
 wire _1915_;
 wire _1916_;
 wire _1917_;
 wire _1918_;
 wire _1919_;
 wire _1920_;
 wire _1921_;
 wire _1922_;
 wire _1923_;
 wire _1924_;
 wire _1925_;
 wire _1926_;
 wire _1927_;
 wire _1928_;
 wire _1929_;
 wire _1930_;
 wire _1931_;
 wire _1932_;
 wire _1933_;
 wire _1934_;
 wire _1935_;
 wire _1936_;
 wire _1937_;
 wire _1938_;
 wire _1939_;
 wire _1940_;
 wire _1941_;
 wire _1942_;
 wire _1943_;
 wire _1944_;
 wire _1945_;
 wire _1946_;
 wire _1947_;
 wire _1948_;
 wire _1949_;
 wire _1950_;
 wire _1951_;
 wire _1952_;
 wire _1953_;
 wire _1954_;
 wire _1955_;
 wire _1956_;
 wire _1957_;
 wire _1958_;
 wire _1959_;
 wire _1960_;
 wire _1961_;
 wire _1962_;
 wire _1963_;
 wire _1964_;
 wire _1965_;
 wire _1966_;
 wire _1967_;
 wire _1968_;
 wire _1969_;
 wire _1970_;
 wire _1971_;
 wire _1972_;
 wire _1973_;
 wire _1974_;
 wire _1975_;
 wire _1976_;
 wire _1977_;
 wire _1978_;
 wire _1979_;
 wire _1980_;
 wire _1981_;
 wire _1982_;
 wire _1983_;
 wire _1984_;
 wire _1985_;
 wire _1986_;
 wire _1987_;
 wire _1988_;
 wire _1989_;
 wire _1990_;
 wire _1991_;
 wire _1992_;
 wire _1993_;
 wire _1994_;
 wire _1995_;
 wire _1996_;
 wire _1997_;
 wire _1998_;
 wire _1999_;
 wire _2000_;
 wire _2001_;
 wire _2002_;
 wire _2003_;
 wire _2004_;
 wire _2005_;
 wire _2006_;
 wire _2007_;
 wire _2008_;
 wire _2009_;
 wire _2010_;
 wire _2011_;
 wire _2012_;
 wire _2013_;
 wire _2014_;
 wire _2015_;
 wire _2016_;
 wire _2017_;
 wire _2018_;
 wire _2019_;
 wire _2020_;
 wire _2021_;
 wire _2022_;
 wire _2023_;
 wire _2024_;
 wire _2025_;
 wire _2026_;
 wire _2027_;
 wire _2028_;
 wire _2029_;
 wire _2030_;
 wire _2031_;
 wire _2032_;
 wire _2033_;
 wire _2034_;
 wire _2035_;
 wire _2036_;
 wire _2037_;
 wire _2038_;
 wire _2039_;
 wire net89;
 wire net61;
 wire net62;
 wire net63;
 wire net64;
 wire net65;
 wire net66;
 wire net67;
 wire net68;
 wire net69;
 wire net70;
 wire net71;
 wire net72;
 wire net73;
 wire net74;
 wire net75;
 wire net76;
 wire balanced_always_clk;
 wire boost;
 wire \core.bad_actual[0] ;
 wire \core.bad_actual[1] ;
 wire \core.bad_actual[2] ;
 wire \core.bad_actual[3] ;
 wire \core.bad_actual[4] ;
 wire \core.bad_actual[5] ;
 wire \core.bad_actual[6] ;
 wire \core.bad_actual[7] ;
 wire \core.bad_expected[0] ;
 wire \core.bad_expected[1] ;
 wire \core.bad_expected[2] ;
 wire \core.bad_expected[3] ;
 wire \core.bad_expected[4] ;
 wire \core.bad_expected[5] ;
 wire \core.bad_expected[6] ;
 wire \core.bad_expected[7] ;
 wire \core.baud_div[0] ;
 wire \core.baud_div[10] ;
 wire \core.baud_div[11] ;
 wire \core.baud_div[12] ;
 wire \core.baud_div[13] ;
 wire \core.baud_div[14] ;
 wire \core.baud_div[15] ;
 wire \core.baud_div[1] ;
 wire \core.baud_div[2] ;
 wire \core.baud_div[3] ;
 wire \core.baud_div[4] ;
 wire \core.baud_div[5] ;
 wire \core.baud_div[6] ;
 wire \core.baud_div[7] ;
 wire \core.baud_div[8] ;
 wire \core.baud_div[9] ;
 wire \core.bist_state[0] ;
 wire \core.bist_state[1] ;
 wire \core.bist_state[2] ;
 wire \core.bist_state[3] ;
 wire \core.bus_address[0] ;
 wire \core.bus_address[1] ;
 wire \core.bus_address[2] ;
 wire \core.bus_address[3] ;
 wire \core.bus_address[4] ;
 wire \core.bus_address[5] ;
 wire \core.bus_address[6] ;
 wire \core.bus_data[0] ;
 wire \core.bus_data[1] ;
 wire \core.bus_data[2] ;
 wire \core.bus_data[3] ;
 wire \core.bus_data[4] ;
 wire \core.bus_data[5] ;
 wire \core.bus_data[6] ;
 wire \core.bus_data[7] ;
 wire \core.bus_rd ;
 wire \core.bus_wr ;
 wire \core.checked_bytes[0] ;
 wire \core.checked_bytes[10] ;
 wire \core.checked_bytes[11] ;
 wire \core.checked_bytes[12] ;
 wire \core.checked_bytes[13] ;
 wire \core.checked_bytes[14] ;
 wire \core.checked_bytes[15] ;
 wire \core.checked_bytes[16] ;
 wire \core.checked_bytes[17] ;
 wire \core.checked_bytes[18] ;
 wire \core.checked_bytes[19] ;
 wire \core.checked_bytes[1] ;
 wire \core.checked_bytes[20] ;
 wire \core.checked_bytes[21] ;
 wire \core.checked_bytes[22] ;
 wire \core.checked_bytes[23] ;
 wire \core.checked_bytes[24] ;
 wire \core.checked_bytes[25] ;
 wire \core.checked_bytes[26] ;
 wire \core.checked_bytes[27] ;
 wire \core.checked_bytes[28] ;
 wire \core.checked_bytes[29] ;
 wire \core.checked_bytes[2] ;
 wire \core.checked_bytes[30] ;
 wire \core.checked_bytes[31] ;
 wire \core.checked_bytes[3] ;
 wire \core.checked_bytes[4] ;
 wire \core.checked_bytes[5] ;
 wire \core.checked_bytes[6] ;
 wire \core.checked_bytes[7] ;
 wire \core.checked_bytes[8] ;
 wire \core.checked_bytes[9] ;
 wire \core.command_error ;
 wire \core.cs_pipe[0] ;
 wire \core.cs_pipe[1] ;
 wire \core.div_count[0] ;
 wire \core.div_count[10] ;
 wire \core.div_count[11] ;
 wire \core.div_count[12] ;
 wire \core.div_count[13] ;
 wire \core.div_count[14] ;
 wire \core.div_count[15] ;
 wire \core.div_count[1] ;
 wire \core.div_count[2] ;
 wire \core.div_count[3] ;
 wire \core.div_count[4] ;
 wire \core.div_count[5] ;
 wire \core.div_count[6] ;
 wire \core.div_count[7] ;
 wire \core.div_count[8] ;
 wire \core.div_count[9] ;
 wire \core.done ;
 wire \core.error_bits[0] ;
 wire \core.error_bits[10] ;
 wire \core.error_bits[11] ;
 wire \core.error_bits[12] ;
 wire \core.error_bits[13] ;
 wire \core.error_bits[14] ;
 wire \core.error_bits[15] ;
 wire \core.error_bits[16] ;
 wire \core.error_bits[17] ;
 wire \core.error_bits[18] ;
 wire \core.error_bits[19] ;
 wire \core.error_bits[1] ;
 wire \core.error_bits[20] ;
 wire \core.error_bits[21] ;
 wire \core.error_bits[22] ;
 wire \core.error_bits[23] ;
 wire \core.error_bits[24] ;
 wire \core.error_bits[25] ;
 wire \core.error_bits[26] ;
 wire \core.error_bits[27] ;
 wire \core.error_bits[28] ;
 wire \core.error_bits[29] ;
 wire \core.error_bits[2] ;
 wire \core.error_bits[30] ;
 wire \core.error_bits[31] ;
 wire \core.error_bits[3] ;
 wire \core.error_bits[4] ;
 wire \core.error_bits[5] ;
 wire \core.error_bits[6] ;
 wire \core.error_bits[7] ;
 wire \core.error_bits[8] ;
 wire \core.error_bits[9] ;
 wire \core.error_bytes[0] ;
 wire \core.error_bytes[10] ;
 wire \core.error_bytes[11] ;
 wire \core.error_bytes[12] ;
 wire \core.error_bytes[13] ;
 wire \core.error_bytes[14] ;
 wire \core.error_bytes[15] ;
 wire \core.error_bytes[16] ;
 wire \core.error_bytes[17] ;
 wire \core.error_bytes[18] ;
 wire \core.error_bytes[19] ;
 wire \core.error_bytes[1] ;
 wire \core.error_bytes[20] ;
 wire \core.error_bytes[21] ;
 wire \core.error_bytes[22] ;
 wire \core.error_bytes[23] ;
 wire \core.error_bytes[24] ;
 wire \core.error_bytes[25] ;
 wire \core.error_bytes[26] ;
 wire \core.error_bytes[27] ;
 wire \core.error_bytes[28] ;
 wire \core.error_bytes[29] ;
 wire \core.error_bytes[2] ;
 wire \core.error_bytes[30] ;
 wire \core.error_bytes[31] ;
 wire \core.error_bytes[3] ;
 wire \core.error_bytes[4] ;
 wire \core.error_bytes[5] ;
 wire \core.error_bytes[6] ;
 wire \core.error_bytes[7] ;
 wire \core.error_bytes[8] ;
 wire \core.error_bytes[9] ;
 wire \core.fail ;
 wire \core.framing_errors[0] ;
 wire \core.framing_errors[10] ;
 wire \core.framing_errors[11] ;
 wire \core.framing_errors[12] ;
 wire \core.framing_errors[13] ;
 wire \core.framing_errors[14] ;
 wire \core.framing_errors[15] ;
 wire \core.framing_errors[16] ;
 wire \core.framing_errors[17] ;
 wire \core.framing_errors[18] ;
 wire \core.framing_errors[19] ;
 wire \core.framing_errors[1] ;
 wire \core.framing_errors[20] ;
 wire \core.framing_errors[21] ;
 wire \core.framing_errors[22] ;
 wire \core.framing_errors[23] ;
 wire \core.framing_errors[24] ;
 wire \core.framing_errors[25] ;
 wire \core.framing_errors[26] ;
 wire \core.framing_errors[27] ;
 wire \core.framing_errors[28] ;
 wire \core.framing_errors[29] ;
 wire \core.framing_errors[2] ;
 wire \core.framing_errors[30] ;
 wire \core.framing_errors[31] ;
 wire \core.framing_errors[3] ;
 wire \core.framing_errors[4] ;
 wire \core.framing_errors[5] ;
 wire \core.framing_errors[6] ;
 wire \core.framing_errors[7] ;
 wire \core.framing_errors[8] ;
 wire \core.framing_errors[9] ;
 wire \core.gap_ticks[0] ;
 wire \core.gap_ticks[1] ;
 wire \core.gap_ticks[2] ;
 wire \core.gap_ticks[3] ;
 wire \core.gap_ticks[4] ;
 wire \core.gap_ticks[5] ;
 wire \core.heartbeat[0] ;
 wire \core.heartbeat[10] ;
 wire \core.heartbeat[11] ;
 wire \core.heartbeat[12] ;
 wire \core.heartbeat[13] ;
 wire \core.heartbeat[14] ;
 wire \core.heartbeat[15] ;
 wire \core.heartbeat[16] ;
 wire \core.heartbeat[17] ;
 wire \core.heartbeat[18] ;
 wire \core.heartbeat[19] ;
 wire \core.heartbeat[1] ;
 wire \core.heartbeat[2] ;
 wire \core.heartbeat[3] ;
 wire \core.heartbeat[4] ;
 wire \core.heartbeat[5] ;
 wire \core.heartbeat[6] ;
 wire \core.heartbeat[7] ;
 wire \core.heartbeat[8] ;
 wire \core.heartbeat[9] ;
 wire \core.incoming_address[0] ;
 wire \core.incoming_address[1] ;
 wire \core.incoming_address[2] ;
 wire \core.incoming_address[3] ;
 wire \core.incoming_address[4] ;
 wire \core.incoming_address[5] ;
 wire \core.incoming_address[6] ;
 wire \core.mosi_pipe[0] ;
 wire \core.overflow ;
 wire \core.overruns[0] ;
 wire \core.overruns[10] ;
 wire \core.overruns[11] ;
 wire \core.overruns[12] ;
 wire \core.overruns[13] ;
 wire \core.overruns[14] ;
 wire \core.overruns[15] ;
 wire \core.overruns[16] ;
 wire \core.overruns[17] ;
 wire \core.overruns[18] ;
 wire \core.overruns[19] ;
 wire \core.overruns[1] ;
 wire \core.overruns[20] ;
 wire \core.overruns[21] ;
 wire \core.overruns[22] ;
 wire \core.overruns[23] ;
 wire \core.overruns[24] ;
 wire \core.overruns[25] ;
 wire \core.overruns[26] ;
 wire \core.overruns[27] ;
 wire \core.overruns[28] ;
 wire \core.overruns[29] ;
 wire \core.overruns[2] ;
 wire \core.overruns[30] ;
 wire \core.overruns[31] ;
 wire \core.overruns[3] ;
 wire \core.overruns[4] ;
 wire \core.overruns[5] ;
 wire \core.overruns[6] ;
 wire \core.overruns[7] ;
 wire \core.overruns[8] ;
 wire \core.overruns[9] ;
 wire \core.passed ;
 wire \core.pattern[0] ;
 wire \core.pattern[1] ;
 wire \core.pattern[2] ;
 wire \core.phy_rx ;
 wire \core.phy_tx ;
 wire \core.phy_tx_en ;
 wire \core.remote_echo ;
 wire \core.reset_n ;
 wire \core.running ;
 wire \core.rx.bit_index[0] ;
 wire \core.rx.bit_index[1] ;
 wire \core.rx.bit_index[2] ;
 wire \core.rx.bit_index[3] ;
 wire \core.rx.busy ;
 wire \core.rx.data[0] ;
 wire \core.rx.data[1] ;
 wire \core.rx.data[2] ;
 wire \core.rx.data[3] ;
 wire \core.rx.data[4] ;
 wire \core.rx.data[5] ;
 wire \core.rx.data[6] ;
 wire \core.rx.data[7] ;
 wire \core.rx.frame_error ;
 wire \core.rx.ones[0] ;
 wire \core.rx.ones[1] ;
 wire \core.rx.phase[0] ;
 wire \core.rx.phase[1] ;
 wire \core.rx.phase[2] ;
 wire \core.rx.phase[3] ;
 wire \core.rx.reset_n ;
 wire \core.rx.rx_meta ;
 wire \core.rx.rx_sync ;
 wire \core.rx.shift[0] ;
 wire \core.rx.shift[1] ;
 wire \core.rx.shift[2] ;
 wire \core.rx.shift[3] ;
 wire \core.rx.shift[4] ;
 wire \core.rx.shift[5] ;
 wire \core.rx.shift[6] ;
 wire \core.rx.shift[7] ;
 wire \core.rx.valid ;
 wire \core.rx_ready ;
 wire \core.rx_register[0] ;
 wire \core.rx_register[1] ;
 wire \core.rx_register[2] ;
 wire \core.rx_register[3] ;
 wire \core.rx_register[4] ;
 wire \core.rx_register[5] ;
 wire \core.rx_register[6] ;
 wire \core.rx_register[7] ;
 wire \core.rx_sequence[0] ;
 wire \core.rx_sequence[1] ;
 wire \core.rx_sequence[2] ;
 wire \core.rx_sequence[3] ;
 wire \core.rx_sequence[4] ;
 wire \core.rx_sequence[5] ;
 wire \core.rx_sequence[6] ;
 wire \core.rx_sequence[7] ;
 wire \core.sck_old ;
 wire \core.sck_pipe[0] ;
 wire \core.sck_pipe[1] ;
 wire \core.sent_bytes[0] ;
 wire \core.sent_bytes[1] ;
 wire \core.sent_bytes[2] ;
 wire \core.snap_bytes[0] ;
 wire \core.snap_bytes[10] ;
 wire \core.snap_bytes[11] ;
 wire \core.snap_bytes[12] ;
 wire \core.snap_bytes[13] ;
 wire \core.snap_bytes[14] ;
 wire \core.snap_bytes[15] ;
 wire \core.snap_bytes[16] ;
 wire \core.snap_bytes[17] ;
 wire \core.snap_bytes[18] ;
 wire \core.snap_bytes[19] ;
 wire \core.snap_bytes[1] ;
 wire \core.snap_bytes[20] ;
 wire \core.snap_bytes[21] ;
 wire \core.snap_bytes[22] ;
 wire \core.snap_bytes[23] ;
 wire \core.snap_bytes[24] ;
 wire \core.snap_bytes[25] ;
 wire \core.snap_bytes[26] ;
 wire \core.snap_bytes[27] ;
 wire \core.snap_bytes[28] ;
 wire \core.snap_bytes[29] ;
 wire \core.snap_bytes[2] ;
 wire \core.snap_bytes[30] ;
 wire \core.snap_bytes[31] ;
 wire \core.snap_bytes[3] ;
 wire \core.snap_bytes[4] ;
 wire \core.snap_bytes[5] ;
 wire \core.snap_bytes[6] ;
 wire \core.snap_bytes[7] ;
 wire \core.snap_bytes[8] ;
 wire \core.snap_bytes[9] ;
 wire \core.snap_error_bits[0] ;
 wire \core.snap_error_bits[10] ;
 wire \core.snap_error_bits[11] ;
 wire \core.snap_error_bits[12] ;
 wire \core.snap_error_bits[13] ;
 wire \core.snap_error_bits[14] ;
 wire \core.snap_error_bits[15] ;
 wire \core.snap_error_bits[16] ;
 wire \core.snap_error_bits[17] ;
 wire \core.snap_error_bits[18] ;
 wire \core.snap_error_bits[19] ;
 wire \core.snap_error_bits[1] ;
 wire \core.snap_error_bits[20] ;
 wire \core.snap_error_bits[21] ;
 wire \core.snap_error_bits[22] ;
 wire \core.snap_error_bits[23] ;
 wire \core.snap_error_bits[24] ;
 wire \core.snap_error_bits[25] ;
 wire \core.snap_error_bits[26] ;
 wire \core.snap_error_bits[27] ;
 wire \core.snap_error_bits[28] ;
 wire \core.snap_error_bits[29] ;
 wire \core.snap_error_bits[2] ;
 wire \core.snap_error_bits[30] ;
 wire \core.snap_error_bits[31] ;
 wire \core.snap_error_bits[3] ;
 wire \core.snap_error_bits[4] ;
 wire \core.snap_error_bits[5] ;
 wire \core.snap_error_bits[6] ;
 wire \core.snap_error_bits[7] ;
 wire \core.snap_error_bits[8] ;
 wire \core.snap_error_bits[9] ;
 wire \core.snap_error_bytes[0] ;
 wire \core.snap_error_bytes[10] ;
 wire \core.snap_error_bytes[11] ;
 wire \core.snap_error_bytes[12] ;
 wire \core.snap_error_bytes[13] ;
 wire \core.snap_error_bytes[14] ;
 wire \core.snap_error_bytes[15] ;
 wire \core.snap_error_bytes[16] ;
 wire \core.snap_error_bytes[17] ;
 wire \core.snap_error_bytes[18] ;
 wire \core.snap_error_bytes[19] ;
 wire \core.snap_error_bytes[1] ;
 wire \core.snap_error_bytes[20] ;
 wire \core.snap_error_bytes[21] ;
 wire \core.snap_error_bytes[22] ;
 wire \core.snap_error_bytes[23] ;
 wire \core.snap_error_bytes[24] ;
 wire \core.snap_error_bytes[25] ;
 wire \core.snap_error_bytes[26] ;
 wire \core.snap_error_bytes[27] ;
 wire \core.snap_error_bytes[28] ;
 wire \core.snap_error_bytes[29] ;
 wire \core.snap_error_bytes[2] ;
 wire \core.snap_error_bytes[30] ;
 wire \core.snap_error_bytes[31] ;
 wire \core.snap_error_bytes[3] ;
 wire \core.snap_error_bytes[4] ;
 wire \core.snap_error_bytes[5] ;
 wire \core.snap_error_bytes[6] ;
 wire \core.snap_error_bytes[7] ;
 wire \core.snap_error_bytes[8] ;
 wire \core.snap_error_bytes[9] ;
 wire \core.snap_framing[0] ;
 wire \core.snap_framing[10] ;
 wire \core.snap_framing[11] ;
 wire \core.snap_framing[12] ;
 wire \core.snap_framing[13] ;
 wire \core.snap_framing[14] ;
 wire \core.snap_framing[15] ;
 wire \core.snap_framing[16] ;
 wire \core.snap_framing[17] ;
 wire \core.snap_framing[18] ;
 wire \core.snap_framing[19] ;
 wire \core.snap_framing[1] ;
 wire \core.snap_framing[20] ;
 wire \core.snap_framing[21] ;
 wire \core.snap_framing[22] ;
 wire \core.snap_framing[23] ;
 wire \core.snap_framing[24] ;
 wire \core.snap_framing[25] ;
 wire \core.snap_framing[26] ;
 wire \core.snap_framing[27] ;
 wire \core.snap_framing[28] ;
 wire \core.snap_framing[29] ;
 wire \core.snap_framing[2] ;
 wire \core.snap_framing[30] ;
 wire \core.snap_framing[31] ;
 wire \core.snap_framing[3] ;
 wire \core.snap_framing[4] ;
 wire \core.snap_framing[5] ;
 wire \core.snap_framing[6] ;
 wire \core.snap_framing[7] ;
 wire \core.snap_framing[8] ;
 wire \core.snap_framing[9] ;
 wire \core.snap_overruns[0] ;
 wire \core.snap_overruns[10] ;
 wire \core.snap_overruns[11] ;
 wire \core.snap_overruns[12] ;
 wire \core.snap_overruns[13] ;
 wire \core.snap_overruns[14] ;
 wire \core.snap_overruns[15] ;
 wire \core.snap_overruns[16] ;
 wire \core.snap_overruns[17] ;
 wire \core.snap_overruns[18] ;
 wire \core.snap_overruns[19] ;
 wire \core.snap_overruns[1] ;
 wire \core.snap_overruns[20] ;
 wire \core.snap_overruns[21] ;
 wire \core.snap_overruns[22] ;
 wire \core.snap_overruns[23] ;
 wire \core.snap_overruns[24] ;
 wire \core.snap_overruns[25] ;
 wire \core.snap_overruns[26] ;
 wire \core.snap_overruns[27] ;
 wire \core.snap_overruns[28] ;
 wire \core.snap_overruns[29] ;
 wire \core.snap_overruns[2] ;
 wire \core.snap_overruns[30] ;
 wire \core.snap_overruns[31] ;
 wire \core.snap_overruns[3] ;
 wire \core.snap_overruns[4] ;
 wire \core.snap_overruns[5] ;
 wire \core.snap_overruns[6] ;
 wire \core.snap_overruns[7] ;
 wire \core.snap_overruns[8] ;
 wire \core.snap_overruns[9] ;
 wire \core.snap_timeouts[0] ;
 wire \core.snapshot_valid ;
 wire \core.spi_address[0] ;
 wire \core.spi_address[1] ;
 wire \core.spi_address[2] ;
 wire \core.spi_address[3] ;
 wire \core.spi_address[4] ;
 wire \core.spi_address[5] ;
 wire \core.spi_address[6] ;
 wire \core.spi_count[0] ;
 wire \core.spi_count[1] ;
 wire \core.spi_count[2] ;
 wire \core.spi_count[3] ;
 wire \core.spi_count[4] ;
 wire \core.spi_reply[0] ;
 wire \core.spi_reply[1] ;
 wire \core.spi_reply[2] ;
 wire \core.spi_reply[3] ;
 wire \core.spi_reply[4] ;
 wire \core.spi_reply[5] ;
 wire \core.spi_reply[6] ;
 wire \core.spi_reply[7] ;
 wire \core.spi_shift[6] ;
 wire \core.spi_write ;
 wire \core.target_count[0] ;
 wire \core.target_count[10] ;
 wire \core.target_count[11] ;
 wire \core.target_count[12] ;
 wire \core.target_count[13] ;
 wire \core.target_count[14] ;
 wire \core.target_count[15] ;
 wire \core.target_count[16] ;
 wire \core.target_count[17] ;
 wire \core.target_count[18] ;
 wire \core.target_count[19] ;
 wire \core.target_count[1] ;
 wire \core.target_count[20] ;
 wire \core.target_count[21] ;
 wire \core.target_count[22] ;
 wire \core.target_count[23] ;
 wire \core.target_count[24] ;
 wire \core.target_count[25] ;
 wire \core.target_count[26] ;
 wire \core.target_count[27] ;
 wire \core.target_count[28] ;
 wire \core.target_count[29] ;
 wire \core.target_count[2] ;
 wire \core.target_count[30] ;
 wire \core.target_count[31] ;
 wire \core.target_count[3] ;
 wire \core.target_count[4] ;
 wire \core.target_count[5] ;
 wire \core.target_count[6] ;
 wire \core.target_count[7] ;
 wire \core.target_count[8] ;
 wire \core.target_count[9] ;
 wire \core.timeout_seen ;
 wire \core.tx.bit_index[0] ;
 wire \core.tx.bit_index[1] ;
 wire \core.tx.bit_index[2] ;
 wire \core.tx.bit_index[3] ;
 wire \core.tx.busy ;
 wire \core.tx.data[0] ;
 wire \core.tx.data[1] ;
 wire \core.tx.data[2] ;
 wire \core.tx.data[3] ;
 wire \core.tx.data[4] ;
 wire \core.tx.data[5] ;
 wire \core.tx.data[6] ;
 wire \core.tx.data[7] ;
 wire \core.tx.frame[1] ;
 wire \core.tx.frame[2] ;
 wire \core.tx.frame[3] ;
 wire \core.tx.frame[4] ;
 wire \core.tx.frame[5] ;
 wire \core.tx.frame[6] ;
 wire \core.tx.frame[7] ;
 wire \core.tx.frame[8] ;
 wire \core.tx.phase[0] ;
 wire \core.tx.phase[1] ;
 wire \core.tx.phase[2] ;
 wire \core.tx.phase[3] ;
 wire \core.tx.start ;
 wire \core.tx_register[0] ;
 wire \core.tx_register[1] ;
 wire \core.tx_register[2] ;
 wire \core.tx_register[3] ;
 wire \core.tx_register[4] ;
 wire \core.tx_register[5] ;
 wire \core.tx_register[6] ;
 wire \core.tx_register[7] ;
 wire \core.tx_sequence[0] ;
 wire \core.tx_sequence[1] ;
 wire \core.tx_sequence[2] ;
 wire \core.tx_sequence[3] ;
 wire \core.tx_sequence[4] ;
 wire \core.tx_sequence[5] ;
 wire \core.tx_sequence[6] ;
 wire \core.tx_sequence[7] ;
 wire \core.wait_ticks[0] ;
 wire \core.wait_ticks[1] ;
 wire \core.wait_ticks[2] ;
 wire \core.wait_ticks[3] ;
 wire \core.wait_ticks[4] ;
 wire \core.wait_ticks[5] ;
 wire \core.wait_ticks[6] ;
 wire \core.wait_ticks[7] ;
 wire \core.wait_ticks[8] ;
 wire \core.wait_ticks[9] ;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net90;
 wire clknet_0_clk;
 wire net77;
 wire net78;
 wire net79;
 wire net80;
 wire net81;
 wire net82;
 wire net83;
 wire net84;
 wire net85;
 wire net86;
 wire net87;
 wire net88;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;
 wire net57;
 wire net58;
 wire net59;
 wire net60;
 wire net;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire clknet_leaf_0_balanced_always_clk;
 wire clknet_leaf_1_balanced_always_clk;
 wire clknet_leaf_2_balanced_always_clk;
 wire clknet_leaf_3_balanced_always_clk;
 wire clknet_leaf_4_balanced_always_clk;
 wire clknet_leaf_5_balanced_always_clk;
 wire clknet_leaf_6_balanced_always_clk;
 wire clknet_leaf_7_balanced_always_clk;
 wire clknet_leaf_8_balanced_always_clk;
 wire clknet_leaf_9_balanced_always_clk;
 wire clknet_leaf_10_balanced_always_clk;
 wire clknet_leaf_11_balanced_always_clk;
 wire clknet_leaf_12_balanced_always_clk;
 wire clknet_leaf_13_balanced_always_clk;
 wire clknet_leaf_14_balanced_always_clk;
 wire clknet_leaf_15_balanced_always_clk;
 wire clknet_leaf_16_balanced_always_clk;
 wire clknet_leaf_17_balanced_always_clk;
 wire clknet_leaf_18_balanced_always_clk;
 wire clknet_leaf_19_balanced_always_clk;
 wire clknet_leaf_20_balanced_always_clk;
 wire clknet_leaf_21_balanced_always_clk;
 wire clknet_leaf_22_balanced_always_clk;
 wire clknet_leaf_23_balanced_always_clk;
 wire clknet_leaf_24_balanced_always_clk;
 wire clknet_leaf_25_balanced_always_clk;
 wire clknet_leaf_26_balanced_always_clk;
 wire clknet_leaf_27_balanced_always_clk;
 wire clknet_leaf_28_balanced_always_clk;
 wire clknet_leaf_29_balanced_always_clk;
 wire clknet_leaf_30_balanced_always_clk;
 wire clknet_leaf_31_balanced_always_clk;
 wire clknet_leaf_32_balanced_always_clk;
 wire clknet_leaf_33_balanced_always_clk;
 wire clknet_leaf_34_balanced_always_clk;
 wire clknet_leaf_35_balanced_always_clk;
 wire clknet_leaf_36_balanced_always_clk;
 wire clknet_leaf_37_balanced_always_clk;
 wire clknet_leaf_38_balanced_always_clk;
 wire clknet_leaf_39_balanced_always_clk;
 wire clknet_leaf_40_balanced_always_clk;
 wire clknet_leaf_41_balanced_always_clk;
 wire clknet_leaf_42_balanced_always_clk;
 wire clknet_leaf_43_balanced_always_clk;
 wire clknet_leaf_44_balanced_always_clk;
 wire clknet_leaf_45_balanced_always_clk;
 wire clknet_leaf_46_balanced_always_clk;
 wire clknet_leaf_47_balanced_always_clk;
 wire clknet_leaf_48_balanced_always_clk;
 wire clknet_leaf_49_balanced_always_clk;
 wire clknet_leaf_50_balanced_always_clk;
 wire clknet_leaf_51_balanced_always_clk;
 wire clknet_leaf_52_balanced_always_clk;
 wire clknet_leaf_53_balanced_always_clk;
 wire clknet_leaf_54_balanced_always_clk;
 wire clknet_leaf_55_balanced_always_clk;
 wire clknet_leaf_56_balanced_always_clk;
 wire clknet_leaf_57_balanced_always_clk;
 wire clknet_leaf_58_balanced_always_clk;
 wire clknet_leaf_59_balanced_always_clk;
 wire clknet_leaf_60_balanced_always_clk;
 wire clknet_leaf_61_balanced_always_clk;
 wire clknet_leaf_62_balanced_always_clk;
 wire clknet_leaf_63_balanced_always_clk;
 wire clknet_leaf_64_balanced_always_clk;
 wire clknet_leaf_65_balanced_always_clk;
 wire clknet_leaf_66_balanced_always_clk;
 wire clknet_0_balanced_always_clk;
 wire clknet_3_0__leaf_balanced_always_clk;
 wire clknet_3_1__leaf_balanced_always_clk;
 wire clknet_3_2__leaf_balanced_always_clk;
 wire clknet_3_3__leaf_balanced_always_clk;
 wire clknet_3_4__leaf_balanced_always_clk;
 wire clknet_3_5__leaf_balanced_always_clk;
 wire clknet_3_6__leaf_balanced_always_clk;
 wire clknet_3_7__leaf_balanced_always_clk;
 wire clknet_0__2039_;
 wire clknet_1_0__leaf__2039_;
 wire clknet_1_1__leaf__2039_;
 wire clknet_0__2038_;
 wire clknet_1_0__leaf__2038_;
 wire clknet_1_1__leaf__2038_;
 wire clknet_0__2037_;
 wire clknet_1_0__leaf__2037_;
 wire clknet_1_1__leaf__2037_;
 wire clknet_0__2036_;
 wire clknet_1_0__leaf__2036_;
 wire clknet_1_1__leaf__2036_;
 wire clknet_0__2035_;
 wire clknet_1_0__leaf__2035_;
 wire clknet_1_1__leaf__2035_;
 wire clknet_0__2034_;
 wire clknet_1_0__leaf__2034_;
 wire clknet_1_1__leaf__2034_;
 wire clknet_0__2033_;
 wire clknet_4_0_0__2033_;
 wire clknet_4_1_0__2033_;
 wire clknet_4_2_0__2033_;
 wire clknet_4_3_0__2033_;
 wire clknet_4_4_0__2033_;
 wire clknet_4_5_0__2033_;
 wire clknet_4_6_0__2033_;
 wire clknet_4_7_0__2033_;
 wire clknet_4_8_0__2033_;
 wire clknet_4_9_0__2033_;
 wire clknet_4_10_0__2033_;
 wire clknet_4_11_0__2033_;
 wire clknet_4_12_0__2033_;
 wire clknet_4_13_0__2033_;
 wire clknet_4_14_0__2033_;
 wire clknet_4_15_0__2033_;
 wire clknet_0__2032_;
 wire clknet_1_0__leaf__2032_;
 wire clknet_1_1__leaf__2032_;
 wire clknet_0__2031_;
 wire clknet_1_0__leaf__2031_;
 wire clknet_1_1__leaf__2031_;
 wire clknet_0__2030_;
 wire clknet_1_0__leaf__2030_;
 wire clknet_1_1__leaf__2030_;
 wire clknet_0__2029_;
 wire clknet_1_0__leaf__2029_;
 wire clknet_1_1__leaf__2029_;
 wire clknet_0__2028_;
 wire clknet_1_0__leaf__2028_;
 wire clknet_1_1__leaf__2028_;
 wire clknet_0__2027_;
 wire clknet_1_0__leaf__2027_;
 wire clknet_1_1__leaf__2027_;
 wire clknet_0__2026_;
 wire clknet_1_0__leaf__2026_;
 wire clknet_1_1__leaf__2026_;
 wire clknet_0__2025_;
 wire clknet_1_0__leaf__2025_;
 wire clknet_1_1__leaf__2025_;
 wire delaynet_0_clk;
 wire delaynet_1_clk;
 wire net91;
 wire net92;
 wire net93;
 wire net94;
 wire net95;
 wire net96;
 wire net97;
 wire net98;
 wire net99;
 wire net100;
 wire net101;
 wire net102;
 wire net103;
 wire net104;
 wire net105;
 wire net106;
 wire net107;
 wire net108;
 wire net109;
 wire net110;
 wire net111;
 wire net112;
 wire net113;
 wire net114;
 wire net115;
 wire net116;
 wire net117;
 wire net118;
 wire net119;
 wire net120;
 wire net121;
 wire net122;
 wire net123;
 wire net124;
 wire net125;
 wire net126;
 wire net127;
 wire net128;
 wire net129;
 wire net130;
 wire net131;
 wire net132;
 wire net133;
 wire net134;
 wire net135;
 wire net136;
 wire net137;
 wire net138;
 wire net139;
 wire net140;
 wire net141;
 wire net142;
 wire net143;
 wire net144;
 wire net145;
 wire net146;
 wire net147;
 wire net148;
 wire net149;
 wire net150;
 wire net151;
 wire net152;
 wire net153;
 wire net154;
 wire net155;
 wire net156;
 wire net157;
 wire net158;
 wire net159;
 wire net160;
 wire net161;
 wire net162;
 wire net163;
 wire net164;
 wire net165;
 wire net166;
 wire net167;
 wire net168;
 wire net169;
 wire net170;
 wire net171;
 wire net172;
 wire net173;
 wire net174;
 wire net175;
 wire net176;
 wire net177;
 wire net178;
 wire net179;
 wire net180;

 gf180mcu_fd_sc_mcu7t5v0__antenna ANTENNA_1 (.I(\core.checked_bytes[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__antenna ANTENNA_2 (.I(\core.overruns[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__antenna ANTENNA_3 (.I(\core.overruns[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_000_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_002_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_003_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_004_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_005_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_006_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_007_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_008_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_009_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_010_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_011_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_012_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_013_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_014_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_015_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_016_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_017_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_018_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_019_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_020_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_021_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_022_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_023_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_024_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_025_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_026_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_027_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_028_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_029_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_030_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_031_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_032_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_033_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_034_tx_rx (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_035_rx_infrastructure (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_036_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_037_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_038_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_039_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_040_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_041_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_042_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_043_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_044_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_045_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_046_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_047_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_048_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_049_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_050_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_051_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_052_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_053_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_054_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_055_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_056_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_057_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_058_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_059_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_060_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_061_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_062_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie BOUNDARY_TAP_063_snapshot_spi (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_275 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_277 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_290 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_294 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_318 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_328 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_330 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_351 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_353 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_362 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_396 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_425 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_427 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_430 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_434 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_0_460 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_500 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_0_532 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_0_538 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_0_546 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_550 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_0_556 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_0_564 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_568 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_572 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_0_586 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_0_602 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_0_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_0_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_0_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_10_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_10_262 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_10_271 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_10_313 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_10_407 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_10_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_10_431 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_10_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_10_479 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_10_538 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_10_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_10_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_10_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_10_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_10_606 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_10_609 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_10_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_11_294 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_11_296 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_11_381 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_11_400 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_11_402 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_11_423 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_11_425 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_11_431 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_11_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_11_477 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_11_485 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_11_495 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_11_506 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_11_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_11_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_11_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_12_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_12_283 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_12_382 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_12_428 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_12_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_12_471 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_12_493 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_12_538 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_12_541 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_12_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_12_605 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_12_609 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_12_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_13_300 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_13_302 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_13_404 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_13_425 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_13_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_13_431 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_13_434 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_13_436 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_13_449 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_13_502 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_13_546 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_13_560 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_13_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_13_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_14_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_14_434 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_14_559 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_14_561 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_14_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_14_606 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_14_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_15_400 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_15_402 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_15_409 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_15_411 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_15_424 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_15_502 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_15_506 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_15_564 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_15_568 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_15_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_16_351 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_16_428 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_16_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_16_563 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_16_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_16_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_16_605 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_16_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_17_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_17_262 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_17_415 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_17_421 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_17_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_17_431 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_17_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_17_514 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_17_554 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_17_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_104 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_18_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_18_206 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_208 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_18_240 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_242 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_18_258 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_274 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_36 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_18_372 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_450 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_18_473 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_475 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_18_478 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_480 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_18_606 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_18_610 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_18_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_18_70 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_19_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_19_207 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_19_209 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_19_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_19_214 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_19_309 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_19_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_19_489 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_19_50 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_19_607 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_1_396 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_1_400 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_1_428 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_1_512 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_1_533 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_1_535 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_1_572 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_1_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_1_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_1_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_115 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_177 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_192 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_20_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_20_219 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_20_289 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_20_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_436 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_454 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_20_514 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_516 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_551 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_20_592 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_594 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_20_70 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_21_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_21_209 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_21_224 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_21_226 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_21_306 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_21_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_21_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_21_362 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_21_397 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_21_452 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_21_473 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_22_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_22_209 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_22_244 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_22_271 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_22_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_22_347 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_22_421 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_22_431 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_22_457 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_22_536 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_22_588 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_22_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_22_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_137 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_23_139 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_154 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_23_18 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_23_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_300 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_23_302 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_23_314 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_23_352 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_409 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_488 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_492 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_23_494 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_23_519 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_56 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_23_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_23_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_24_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_24_109 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_24_165 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_24_187 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_24_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_24_305 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_24_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_24_351 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_24_400 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_24_527 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_24_586 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_24_603 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_24_611 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_25_150 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_25_18 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_25_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_298 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_25_340 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_362 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_385 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_441 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_456 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_25_472 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_474 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_559 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_25_601 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_25_609 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_25_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_25_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_74 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_25_87 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_173 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_177 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_26_179 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_26_18 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_26_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_26_26 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_26_30 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_26_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_368 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_26_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_441 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_26_443 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_592 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_26_594 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_26_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_76 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_26_78 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_26_87 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_121 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_123 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_176 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_27_18 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_199 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_27_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_201 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_22 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_24 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_251 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_352 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_354 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_374 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_419 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_427 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_483 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_492 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_27_603 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_27_611 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_63 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_65 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_27_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_27_74 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_28_101 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_28_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_28_139 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_28_147 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_28_151 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_28_153 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_28_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_28_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_28_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_64 FILLER_28_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_28_384 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_28_507 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_28_592 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_28_594 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_28_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_28_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_29_136 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_29_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_29_146 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_64 FILLER_29_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_29_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_29_267 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_29_278 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_29_290 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_29_299 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_29_382 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_29_430 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_29_474 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_29_487 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_29_489 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_29_559 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_29_575 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_29_607 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_29_66 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_64 FILLER_29_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_2_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_2_292 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_2_377 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_2_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_2_557 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_2_559 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_2_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_2_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_2_606 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_2_609 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_2_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_30_100 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_104 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_30_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_30_139 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_147 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_149 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_172 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_174 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_30_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_215 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_249 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_30_293 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_333 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_335 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_346 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_30_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_387 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_389 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_452 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_454 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_30_573 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_30_589 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_593 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_30_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_30_69 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_30_73 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_30_75 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_30_84 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_31_101 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_31_133 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_137 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_31_139 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_31_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_31_150 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_154 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_31_156 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_31_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_31_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_408 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_31_42 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_488 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_557 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_31_559 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_31_576 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_31_58 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_31_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_31_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_31_66 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_31_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_76 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_31_78 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_31_87 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_31_91 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_32_121 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_125 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_127 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_166 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_177 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_179 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_32_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_255 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_319 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_32_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_383 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_396 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_41 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_43 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_454 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_32_561 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_593 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_32_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_60 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_32_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_32_62 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_121 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_33_137 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_139 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_33_164 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_166 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_201 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_253 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_33_290 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_292 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_349 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_377 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_455 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_33_566 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_33_598 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_33_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_34_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_111 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_120 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_188 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_235 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_298 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_300 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_313 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_330 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_332 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_347 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_382 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_384 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_457 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_524 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_34_580 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_34_588 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_592 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_594 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_34_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_34_66 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_34_79 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_35_105 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_35_125 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_35_127 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_35_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_35_193 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_35_209 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_35_223 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_35_336 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_35_338 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_35_406 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_35_457 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_35_502 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_35_568 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_35_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_35_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_35_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_35_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_35_83 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_109 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_152 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_36_190 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_36_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_242 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_244 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_249 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_26 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_341 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_343 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_382 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_384 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_397 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_439 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_495 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_497 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_36_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_36_583 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_36_591 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_36_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_64 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_66 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_36_86 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_36_88 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_37_135 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_139 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_201 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_37_277 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_279 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_37_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_402 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_419 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_464 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_474 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_37_488 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_37_512 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_37_558 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_37_576 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_37_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_37_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_69 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_37_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_169 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_17 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_38_19 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_192 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_38_194 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_351 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_38_353 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_399 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_38_4 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_437 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_457 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_38_459 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_38_524 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_38_571 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_38_587 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_38_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_38_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_39_104 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_169 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_39_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_214 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_39_36 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_378 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_38 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_39_417 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_419 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_39_444 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_446 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_39_492 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_516 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_39_529 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_531 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_39_552 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_39_582 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_39_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_3_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_3_400 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_3_431 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_3_434 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_3_469 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_3_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_3_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_3_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_3_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_111 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_40_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_40_230 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_232 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_40_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_257 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_40_351 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_353 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_469 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_512 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_527 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_568 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_40_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_40_601 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_40_609 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_40_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_41_138 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_41_161 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_352 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_405 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_440 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_47 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_41_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_41_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_41_67 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_69 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_41_80 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_41_82 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_42_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_42_312 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_42_314 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_42_457 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_42_573 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_42_588 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_42_602 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_42_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_42_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_42_90 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_42_92 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_200 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_43_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_43_245 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_268 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_43_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_308 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_36 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_43_366 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_409 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_43_411 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_469 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_43_471 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_43_511 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_558 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_43_562 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_43_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_44_104 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_44_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_44_129 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_44_131 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_44_140 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_44_190 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_44_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_44_210 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_44_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_44_264 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_44_383 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_44_387 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_44_4 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_44_457 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_44_501 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_44_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_45_138 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_45_197 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_45_277 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_45_279 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_45_316 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_45_400 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_45_417 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_45_419 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_45_472 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_45_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_45_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_157 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_159 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_177 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_186 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_283 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_295 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_314 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_326 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_328 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_376 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_378 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_445 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_447 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_457 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_503 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_505 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_522 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_524 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_535 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_537 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_46_550 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_559 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_46_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_138 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_277 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_279 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_290 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_292 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_303 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_320 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_352 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_397 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_399 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_418 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_422 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_438 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_440 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_492 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_525 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_47_558 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_562 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_47_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_11 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_132 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_149 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_151 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_193 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_269 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_271 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_314 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_327 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_334 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_354 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_356 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_395 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_397 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_446 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_558 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_560 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_48_86 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_48_88 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_168 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_49_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_209 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_49_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_49_298 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_300 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_349 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_4 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_472 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_498 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_49_544 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_49_570 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_4_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_4_269 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_4_292 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_4_307 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_4_362 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_4_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_4_479 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_4_481 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_4_524 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_4_526 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_4_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_4_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_4_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_4_606 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_4_609 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_4_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_50_13 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_155 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_166 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_17 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_50_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_50_263 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_50_387 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_389 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_4 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_428 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_454 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_50_467 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_477 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_50_513 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_50_535 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_50_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_50_71 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_51_138 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_51_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_51_226 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_51_228 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_51_278 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_51_298 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_51_300 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_51_343 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_51_433 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_51_435 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_51_580 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_51_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_52_115 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_52_185 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_52_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_52_221 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_52_236 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_52_270 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_52_305 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_52_340 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_52_342 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_52_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_106 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_114 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_144 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_154 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_156 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_191 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_53_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_200 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_269 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_271 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_53_290 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_294 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_296 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_339 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_341 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_352 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_354 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_407 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_53_41 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_418 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_430 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_45 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_489 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_539 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_550 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_53_578 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_53_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_54_197 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_201 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_54_241 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_54_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_54_267 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_54_300 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_304 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_306 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_54_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_321 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_359 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_370 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_404 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_406 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_416 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_427 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_54_576 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_54_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_54_66 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_54_68 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_55_10 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_55_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_55_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_55_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_55_272 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_55_291 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_55_295 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_55_306 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_55_320 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_55_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_55_397 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_55_581 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_55_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_55_607 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_55_81 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_56_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_56_177 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_179 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_56_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_56_243 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_56_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_249 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_56_302 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_306 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_56_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_56_321 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_359 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_418 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_56_53 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_536 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_57 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_56_572 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_56_578 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_56_610 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_56_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_57_138 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_57_171 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_57_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_57_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_57_216 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_57_268 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_57_270 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_57_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_57_286 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_57_296 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_57_304 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_57_315 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_57_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_57_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_57_571 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_57_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_57_603 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_57_607 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_58_161 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_58_163 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_58_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_58_211 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_58_215 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_58_262 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_58_264 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_58_302 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_58_306 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_58_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_58_321 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_58_359 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_32 FILLER_58_576 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_58_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_58_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_58_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_58_91 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_58_95 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_59_127 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_59_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_59_177 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_59_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_59_221 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_59_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_59_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_59_373 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_59_375 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_59_507 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_59_509 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_59_537 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_59_587 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_59_603 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_59_607 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_59_90 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_5_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_5_306 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_5_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_5_319 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_5_396 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_5_400 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_5_402 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_5_428 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_5_434 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_5_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_5_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_5_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_5_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_60_116 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_60_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_60_235 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_60_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_60_319 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_60_359 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_60_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_60_568 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_60_584 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_60_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_60_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_60_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_60_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_61_110 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_61_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_61_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_61_245 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_61_266 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_61_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_61_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_61_586 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_61_602 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_61_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_61_607 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_112 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_62_161 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_163 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_186 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_62_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_62_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_62_299 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_62_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_62_321 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_359 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_62_370 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_372 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_62_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_62_588 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_62_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_62_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_62_75 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_129 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_144 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_194 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_63_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_63_235 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_239 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_270 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_292 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_334 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_336 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_379 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_405 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_441 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_450 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_63_579 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_63_592 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_63_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_63_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_63_607 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_64_121 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_64_151 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_64_196 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_64_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_64_229 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_64_231 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_64_243 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_64_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_64_303 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_64_313 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_64_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_64_321 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_64_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_64_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_16 FILLER_64_597 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_64_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_110 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_65_191 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_209 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_273 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_279 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_65_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_40 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_65_523 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_65_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_65_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_65_607 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_66_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_66_122 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_66_124 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_66_171 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_66_192 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_66_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_66_225 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_66_281 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_66_283 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_66_313 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_66_317 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_66_321 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_66_359 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_66_440 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_66_442 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_66_46 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_66_497 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_66_499 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_66_568 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_8 FILLER_66_603 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_66_611 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_151 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_67_153 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_162 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_175 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_67_177 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_67_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_67_221 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_239 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_278 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_67_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_292 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_603 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_67_67 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_67_69 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_67_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_67_8 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_67_92 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_68_116 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_68_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_68_227 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_68_270 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_68_272 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_68_311 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_68_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_68_359 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_68_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_68_502 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_68_504 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_68_92 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_69_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_178 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_69_180 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_69_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_277 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_69_279 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_69_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_369 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_69_371 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_69_382 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_393 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_575 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_69_577 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_602 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_69_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_69_90 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_295 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_302 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_304 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_365 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_367 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_394 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_526 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_536 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_538 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_541 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_543 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_6_606 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_6_609 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_6_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_70_103 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_70_130 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_70_186 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_70_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_70_276 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_70_278 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_70_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_70_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_70_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_71_138 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_71_142 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_71_162 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_71_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_71_235 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_71_266 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_71_268 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_71_278 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_71_291 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_71_293 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_71_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_71_327 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_71_475 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_71_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_104 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_72_138 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_213 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_72_241 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_294 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_72_32 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_395 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_72_473 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_475 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_57 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_72_580 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_73_164 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_73_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_73_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_73_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_73_393 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_73_452 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_73_521 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_73_537 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_73_539 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_73_574 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_73_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_73_67 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_73_69 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_120 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_74_163 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_74_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_207 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_74_243 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_74_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_74_260 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_74_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_327 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_546 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_74_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_580 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_74_75 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_77 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_74_88 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_75_119 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_121 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_131 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_75_193 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_195 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_75_208 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_75_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_228 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_75_282 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_284 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_75_42 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_44 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_75_54 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_591 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_75_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_75_72 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_109 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_155 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_163 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_76_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_302 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_313 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_327 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_351 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_386 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_388 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_76_66 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_76_68 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_77_109 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_77_191 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_77_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_77_207 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_77_209 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_77_217 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_77_234 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_77_290 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_77_292 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_77_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_77_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_77_385 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_77_521 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_77_6 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_77_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_103 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_107 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_118 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_148 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_156 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_158 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_165 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_167 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_177 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_211 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_247 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_249 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_325 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_34 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_37 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_4 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_432 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_78_484 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_486 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_78_580 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_79_133 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_79_203 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_79_212 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_79_220 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_79_222 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_79_258 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_79_320 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_79_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_79_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_79_69 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_79_89 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_7_330 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_7_396 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_7_400 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_7_402 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_7_491 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_7_493 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_7_503 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_7_514 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_7_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_7_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_7_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_80_104 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_80_174 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_80_253 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_80_322 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_80_359 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_80_370 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_80_372 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_80_420 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_80_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_80_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_101 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_81_168 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_81_2 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_81_202 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_81_274 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_276 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_331 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_81_344 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_346 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_361 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_370 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_4 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_81_417 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_429 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_494 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_81_560 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_562 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_58 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_81_596 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_81_99 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_8_310 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_8_347 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_8_468 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_8_471 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_8_536 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_8_538 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_8_550 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_8_567 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_8_569 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_8_600 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_8_604 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_8_606 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_8_609 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_8_613 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_9_388 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_9_397 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_9_411 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_9_431 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_4 FILLER_9_608 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_2 FILLER_9_612 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__fill_1 FILLER_9_614 (.VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_0_infrastructure_Right_99 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_0_tx_Left_17 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_10_infrastructure_Right_89 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_10_tx_Left_7 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_11_infrastructure_Right_88 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_11_tx_Left_6 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_12_infrastructure_Right_87 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_12_tx_Left_5 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_13_infrastructure_Right_86 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_13_tx_Left_4 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_14_infrastructure_Right_85 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_14_tx_Left_3 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_15_infrastructure_Right_84 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_15_tx_Left_2 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_16_infrastructure_Right_83 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_16_tx_Left_1 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_17_infrastructure_Right_82 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_17_tx_Left_0 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_18_bist_Left_135 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_18_bist_Right_79 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_19_bist_Left_134 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_19_bist_Right_78 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_1_infrastructure_Right_98 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_1_tx_Left_16 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_20_bist_Left_133 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_20_bist_Right_77 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_21_bist_Left_132 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_21_bist_Right_76 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_22_bist_Left_131 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_22_bist_Right_75 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_23_bist_Left_130 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_23_bist_Right_74 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_24_bist_Left_129 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_24_bist_Right_73 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_25_bist_Left_128 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_25_bist_Right_72 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_26_bist_Left_127 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_26_bist_Right_71 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_27_bist_Left_126 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_27_bist_Right_70 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_28_counters_Left_125 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_28_counters_Right_69 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_29_counters_Left_124 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_29_counters_Right_68 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_2_infrastructure_Right_97 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_2_tx_Left_15 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_30_counters_Left_123 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_30_counters_Right_67 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_31_counters_Left_122 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_31_counters_Right_66 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_32_counters_Left_121 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_32_counters_Right_65 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_33_counters_Left_120 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_33_counters_Right_64 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_34_counters_Left_119 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_34_counters_Right_63 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_35_counters_Left_118 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_35_counters_Right_62 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_36_counters_Left_117 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_36_counters_Right_61 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_37_counters_Left_116 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_37_counters_Right_60 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_38_counters_Left_115 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_38_counters_Right_59 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_39_counters_Left_114 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_39_counters_Right_58 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_3_infrastructure_Right_96 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_3_tx_Left_14 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_40_counters_Left_113 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_40_counters_Right_57 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_41_counters_Left_112 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_41_counters_Right_56 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_42_counters_Left_111 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_42_counters_Right_55 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_43_counters_Left_110 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_43_counters_Right_54 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_44_counters_Left_109 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_44_counters_Right_53 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_45_counters_Left_108 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_45_counters_Right_52 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_46_counters_Left_107 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_46_counters_Right_51 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_47_counters_Left_106 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_47_counters_Right_50 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_48_counters_Left_105 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_48_counters_Right_49 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_49_counters_Left_104 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_49_counters_Right_48 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_4_infrastructure_Right_95 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_4_tx_Left_13 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_50_counters_Left_103 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_50_counters_Right_47 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_51_counters_Left_102 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_51_counters_Right_46 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_52_counters_Left_101 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_52_counters_Right_45 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_53_counters_Left_100 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_53_counters_Right_44 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_54_snapshot_Left_162 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_54_spi_Right_43 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_55_snapshot_Left_161 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_55_spi_Right_42 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_56_snapshot_Left_160 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_56_spi_Right_41 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_57_snapshot_Left_159 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_57_spi_Right_40 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_58_snapshot_Left_158 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_58_spi_Right_39 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_59_snapshot_Left_157 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_59_spi_Right_38 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_5_infrastructure_Right_94 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_5_tx_Left_12 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_60_snapshot_Left_156 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_60_spi_Right_37 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_61_snapshot_Left_155 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_61_spi_Right_36 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_62_snapshot_Left_154 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_62_spi_Right_35 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_63_snapshot_Left_153 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_63_spi_Right_34 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_64_snapshot_Left_152 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_64_spi_Right_33 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_65_snapshot_Left_151 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_65_spi_Right_32 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_66_snapshot_Left_150 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_66_spi_Right_31 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_67_snapshot_Left_149 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_67_spi_Right_30 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_68_snapshot_Left_148 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_68_spi_Right_29 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_69_snapshot_Left_147 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_69_spi_Right_28 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_6_infrastructure_Right_93 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_6_tx_Left_11 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_70_snapshot_Left_146 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_70_spi_Right_27 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_71_snapshot_Left_145 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_71_spi_Right_26 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_72_snapshot_Left_144 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_72_spi_Right_25 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_73_snapshot_Left_143 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_73_spi_Right_24 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_74_snapshot_Left_142 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_74_spi_Right_23 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_75_snapshot_Left_141 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_75_spi_Right_22 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_76_snapshot_Left_140 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_76_spi_Right_21 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_77_snapshot_Left_139 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_77_spi_Right_20 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_78_snapshot_Left_138 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_78_spi_Right_19 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_79_snapshot_Left_137 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_79_spi_Right_18 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_7_infrastructure_Right_92 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_7_tx_Left_10 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_80_snapshot_Left_136 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_80_spi_Right_81 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_81_snapshot_Left_163 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_81_spi_Right_80 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_8_infrastructure_Right_91 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_8_tx_Left_9 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_9_infrastructure_Right_90 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__endcap PHY_EDGE_ROW_9_tx_Left_8 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_infrastructure_793 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_rx_789 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_rx_790 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_rx_791 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_rx_792 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_tx_617 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_tx_618 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_tx_619 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_tx_620 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_0_tx_621 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_10_infrastructure_771 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_10_rx_769 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_10_rx_770 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_10_tx_597 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_10_tx_598 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_11_rx_768 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_11_tx_595 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_11_tx_596 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_12_infrastructure_767 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_12_rx_765 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_12_rx_766 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_12_tx_593 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_12_tx_594 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_13_rx_764 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_13_tx_591 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_13_tx_592 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_14_infrastructure_763 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_14_rx_761 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_14_rx_762 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_14_tx_589 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_14_tx_590 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_15_rx_760 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_15_tx_587 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_15_tx_588 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_16_infrastructure_759 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_16_rx_757 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_16_rx_758 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_16_tx_585 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_16_tx_586 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_17_rx_756 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_17_tx_583 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_17_tx_584 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_565 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_566 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_567 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_568 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_569 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_570 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_571 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_572 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_573 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_574 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_575 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_576 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_577 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_578 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_579 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_580 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_581 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_18_bist_582 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_19_bist_557 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_19_bist_558 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_19_bist_559 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_19_bist_560 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_19_bist_561 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_19_bist_562 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_19_bist_563 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_19_bist_564 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_1_rx_788 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_1_tx_615 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_1_tx_616 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_548 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_549 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_550 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_551 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_552 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_553 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_554 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_555 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_20_bist_556 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_21_bist_540 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_21_bist_541 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_21_bist_542 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_21_bist_543 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_21_bist_544 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_21_bist_545 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_21_bist_546 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_21_bist_547 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_531 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_532 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_533 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_534 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_535 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_536 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_537 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_538 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_22_bist_539 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_23_bist_523 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_23_bist_524 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_23_bist_525 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_23_bist_526 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_23_bist_527 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_23_bist_528 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_23_bist_529 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_23_bist_530 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_514 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_515 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_516 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_517 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_518 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_519 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_520 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_521 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_24_bist_522 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_25_bist_506 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_25_bist_507 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_25_bist_508 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_25_bist_509 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_25_bist_510 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_25_bist_511 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_25_bist_512 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_25_bist_513 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_497 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_498 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_499 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_500 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_501 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_502 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_503 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_504 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_26_bist_505 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_27_bist_489 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_27_bist_490 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_27_bist_491 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_27_bist_492 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_27_bist_493 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_27_bist_494 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_27_bist_495 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_27_bist_496 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_480 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_481 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_482 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_483 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_484 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_485 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_486 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_487 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_28_counters_488 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_29_counters_472 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_29_counters_473 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_29_counters_474 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_29_counters_475 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_29_counters_476 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_29_counters_477 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_29_counters_478 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_29_counters_479 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_2_infrastructure_787 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_2_rx_785 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_2_rx_786 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_2_tx_613 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_2_tx_614 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_463 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_464 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_465 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_466 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_467 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_468 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_469 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_470 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_30_counters_471 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_31_counters_455 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_31_counters_456 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_31_counters_457 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_31_counters_458 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_31_counters_459 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_31_counters_460 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_31_counters_461 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_31_counters_462 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_446 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_447 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_448 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_449 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_450 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_451 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_452 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_453 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_32_counters_454 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_33_counters_438 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_33_counters_439 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_33_counters_440 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_33_counters_441 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_33_counters_442 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_33_counters_443 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_33_counters_444 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_33_counters_445 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_429 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_430 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_431 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_432 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_433 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_434 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_435 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_436 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_34_counters_437 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_35_counters_421 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_35_counters_422 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_35_counters_423 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_35_counters_424 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_35_counters_425 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_35_counters_426 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_35_counters_427 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_35_counters_428 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_412 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_413 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_414 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_415 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_416 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_417 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_418 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_419 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_36_counters_420 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_37_counters_404 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_37_counters_405 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_37_counters_406 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_37_counters_407 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_37_counters_408 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_37_counters_409 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_37_counters_410 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_37_counters_411 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_395 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_396 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_397 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_398 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_399 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_400 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_401 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_402 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_38_counters_403 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_39_counters_387 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_39_counters_388 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_39_counters_389 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_39_counters_390 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_39_counters_391 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_39_counters_392 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_39_counters_393 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_39_counters_394 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_3_rx_784 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_3_tx_611 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_3_tx_612 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_378 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_379 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_380 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_381 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_382 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_383 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_384 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_385 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_40_counters_386 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_41_counters_370 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_41_counters_371 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_41_counters_372 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_41_counters_373 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_41_counters_374 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_41_counters_375 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_41_counters_376 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_41_counters_377 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_361 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_362 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_363 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_364 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_365 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_366 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_367 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_368 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_42_counters_369 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_43_counters_353 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_43_counters_354 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_43_counters_355 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_43_counters_356 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_43_counters_357 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_43_counters_358 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_43_counters_359 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_43_counters_360 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_344 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_345 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_346 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_347 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_348 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_349 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_350 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_351 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_44_counters_352 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_45_counters_336 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_45_counters_337 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_45_counters_338 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_45_counters_339 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_45_counters_340 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_45_counters_341 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_45_counters_342 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_45_counters_343 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_327 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_328 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_329 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_330 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_331 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_332 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_333 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_334 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_46_counters_335 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_47_counters_319 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_47_counters_320 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_47_counters_321 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_47_counters_322 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_47_counters_323 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_47_counters_324 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_47_counters_325 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_47_counters_326 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_310 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_311 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_312 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_313 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_314 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_315 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_316 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_317 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_48_counters_318 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_49_counters_302 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_49_counters_303 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_49_counters_304 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_49_counters_305 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_49_counters_306 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_49_counters_307 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_49_counters_308 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_49_counters_309 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_4_infrastructure_783 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_4_rx_781 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_4_rx_782 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_4_tx_609 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_4_tx_610 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_293 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_294 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_295 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_296 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_297 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_298 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_299 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_300 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_50_counters_301 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_51_counters_285 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_51_counters_286 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_51_counters_287 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_51_counters_288 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_51_counters_289 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_51_counters_290 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_51_counters_291 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_51_counters_292 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_276 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_277 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_278 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_279 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_280 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_281 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_282 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_283 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_52_counters_284 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_53_counters_268 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_53_counters_269 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_53_counters_270 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_53_counters_271 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_53_counters_272 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_53_counters_273 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_53_counters_274 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_53_counters_275 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_snapshot_751 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_snapshot_752 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_snapshot_753 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_snapshot_754 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_snapshot_755 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_spi_264 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_spi_265 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_spi_266 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_54_spi_267 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_55_snapshot_747 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_55_snapshot_748 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_55_snapshot_749 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_55_snapshot_750 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_55_spi_260 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_55_spi_261 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_55_spi_262 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_55_spi_263 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_snapshot_742 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_snapshot_743 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_snapshot_744 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_snapshot_745 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_snapshot_746 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_spi_256 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_spi_257 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_spi_258 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_56_spi_259 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_57_snapshot_738 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_57_snapshot_739 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_57_snapshot_740 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_57_snapshot_741 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_57_spi_252 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_57_spi_253 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_57_spi_254 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_57_spi_255 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_snapshot_733 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_snapshot_734 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_snapshot_735 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_snapshot_736 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_snapshot_737 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_spi_248 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_spi_249 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_spi_250 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_58_spi_251 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_59_snapshot_729 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_59_snapshot_730 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_59_snapshot_731 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_59_snapshot_732 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_59_spi_244 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_59_spi_245 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_59_spi_246 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_59_spi_247 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_5_rx_780 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_5_tx_607 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_5_tx_608 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_snapshot_724 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_snapshot_725 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_snapshot_726 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_snapshot_727 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_snapshot_728 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_spi_240 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_spi_241 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_spi_242 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_60_spi_243 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_61_snapshot_720 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_61_snapshot_721 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_61_snapshot_722 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_61_snapshot_723 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_61_spi_236 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_61_spi_237 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_61_spi_238 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_61_spi_239 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_snapshot_715 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_snapshot_716 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_snapshot_717 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_snapshot_718 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_snapshot_719 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_spi_232 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_spi_233 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_spi_234 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_62_spi_235 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_63_snapshot_711 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_63_snapshot_712 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_63_snapshot_713 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_63_snapshot_714 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_63_spi_228 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_63_spi_229 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_63_spi_230 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_63_spi_231 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_snapshot_706 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_snapshot_707 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_snapshot_708 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_snapshot_709 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_snapshot_710 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_spi_224 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_spi_225 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_spi_226 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_64_spi_227 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_65_snapshot_702 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_65_snapshot_703 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_65_snapshot_704 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_65_snapshot_705 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_65_spi_220 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_65_spi_221 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_65_spi_222 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_65_spi_223 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_snapshot_697 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_snapshot_698 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_snapshot_699 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_snapshot_700 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_snapshot_701 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_spi_216 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_spi_217 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_spi_218 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_66_spi_219 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_67_snapshot_693 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_67_snapshot_694 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_67_snapshot_695 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_67_snapshot_696 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_67_spi_212 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_67_spi_213 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_67_spi_214 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_67_spi_215 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_snapshot_688 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_snapshot_689 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_snapshot_690 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_snapshot_691 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_snapshot_692 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_spi_208 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_spi_209 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_spi_210 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_68_spi_211 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_69_snapshot_684 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_69_snapshot_685 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_69_snapshot_686 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_69_snapshot_687 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_69_spi_204 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_69_spi_205 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_69_spi_206 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_69_spi_207 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_6_infrastructure_779 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_6_rx_777 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_6_rx_778 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_6_tx_605 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_6_tx_606 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_snapshot_679 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_snapshot_680 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_snapshot_681 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_snapshot_682 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_snapshot_683 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_spi_200 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_spi_201 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_spi_202 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_70_spi_203 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_71_snapshot_675 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_71_snapshot_676 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_71_snapshot_677 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_71_snapshot_678 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_71_spi_196 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_71_spi_197 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_71_spi_198 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_71_spi_199 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_snapshot_670 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_snapshot_671 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_snapshot_672 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_snapshot_673 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_snapshot_674 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_spi_192 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_spi_193 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_spi_194 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_72_spi_195 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_73_snapshot_666 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_73_snapshot_667 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_73_snapshot_668 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_73_snapshot_669 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_73_spi_188 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_73_spi_189 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_73_spi_190 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_73_spi_191 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_snapshot_661 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_snapshot_662 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_snapshot_663 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_snapshot_664 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_snapshot_665 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_spi_184 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_spi_185 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_spi_186 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_74_spi_187 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_75_snapshot_657 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_75_snapshot_658 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_75_snapshot_659 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_75_snapshot_660 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_75_spi_180 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_75_spi_181 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_75_spi_182 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_75_spi_183 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_snapshot_652 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_snapshot_653 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_snapshot_654 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_snapshot_655 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_snapshot_656 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_spi_176 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_spi_177 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_spi_178 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_76_spi_179 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_77_snapshot_648 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_77_snapshot_649 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_77_snapshot_650 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_77_snapshot_651 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_77_spi_172 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_77_spi_173 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_77_spi_174 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_77_spi_175 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_snapshot_643 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_snapshot_644 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_snapshot_645 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_snapshot_646 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_snapshot_647 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_spi_168 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_spi_169 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_spi_170 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_78_spi_171 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_79_snapshot_639 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_79_snapshot_640 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_79_snapshot_641 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_79_snapshot_642 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_79_spi_164 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_79_spi_165 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_79_spi_166 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_79_spi_167 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_7_rx_776 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_7_tx_603 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_7_tx_604 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_snapshot_634 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_snapshot_635 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_snapshot_636 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_snapshot_637 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_snapshot_638 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_spi_630 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_spi_631 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_spi_632 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_80_spi_633 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_794 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_795 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_796 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_797 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_798 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_799 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_800 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_801 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_snapshot_802 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_spi_622 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_spi_623 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_spi_624 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_spi_625 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_spi_626 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_spi_627 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_spi_628 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_81_spi_629 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_8_infrastructure_775 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_8_rx_773 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_8_rx_774 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_8_tx_601 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_8_tx_602 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_9_rx_772 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_9_tx_599 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__filltie TAP_TAPCELL_ROW_9_tx_600 (.VDD(VDPWR),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2057_ (.I(\core.rx.valid ),
    .ZN(_1969_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2058_ (.I(\core.running ),
    .ZN(_1970_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2059_ (.I(\core.heartbeat[0] ),
    .ZN(_0273_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2060_ (.I(\core.heartbeat[3] ),
    .ZN(_1971_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2061_ (.I(\core.heartbeat[7] ),
    .ZN(_1972_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2062_ (.I(\core.heartbeat[13] ),
    .ZN(_1973_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2063_ (.I(\core.heartbeat[16] ),
    .ZN(_1974_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2064_ (.I(\core.rx.bit_index[0] ),
    .ZN(_1975_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2065_ (.I(\core.rx.bit_index[2] ),
    .ZN(_1976_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2066_ (.I(\core.rx.bit_index[1] ),
    .ZN(_1977_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2067_ (.I(\core.rx.ones[1] ),
    .ZN(_1978_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2068_ (.I(\core.rx.busy ),
    .ZN(_1979_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2069_ (.I(\core.rx.phase[2] ),
    .ZN(_1980_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2070_ (.I(\core.rx.bit_index[3] ),
    .ZN(_1981_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2071_ (.I(\core.tx.busy ),
    .ZN(_1982_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2072_ (.I(\core.tx.bit_index[1] ),
    .ZN(_1983_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2073_ (.I(net91),
    .ZN(_1984_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2074_ (.I(\core.bus_data[0] ),
    .ZN(_1985_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2075_ (.I(net162),
    .ZN(_1986_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2076_ (.I(\core.bus_data[4] ),
    .ZN(_1987_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2077_ (.I(\core.bus_address[0] ),
    .ZN(_1988_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2078_ (.I(\core.bus_address[1] ),
    .ZN(_1989_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2079_ (.I(\core.bus_address[3] ),
    .ZN(_1990_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2080_ (.I(\core.bus_wr ),
    .ZN(_1991_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2081_ (.I(\core.sck_pipe[1] ),
    .ZN(_1992_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2082_ (.I(\core.cs_pipe[1] ),
    .ZN(_1993_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2083_ (.I(\core.rx.frame_error ),
    .ZN(_1994_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2084_ (.I(\core.bist_state[3] ),
    .ZN(_1995_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2085_ (.I(\core.gap_ticks[1] ),
    .ZN(_1996_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2086_ (.I(\core.gap_ticks[3] ),
    .ZN(_1997_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2087_ (.I(\core.remote_echo ),
    .ZN(_1998_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2088_ (.I(\core.gap_ticks[4] ),
    .ZN(_1999_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2089_ (.I(\core.gap_ticks[5] ),
    .ZN(_2000_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2090_ (.I(\core.target_count[5] ),
    .ZN(_2001_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2091_ (.I(\core.checked_bytes[0] ),
    .ZN(_2002_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2092_ (.I(\core.checked_bytes[1] ),
    .ZN(_2003_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2093_ (.I(\core.checked_bytes[2] ),
    .ZN(_2004_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2094_ (.I(\core.checked_bytes[4] ),
    .ZN(_2005_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2095_ (.I(\core.checked_bytes[7] ),
    .ZN(_2006_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2096_ (.I(\core.checked_bytes[10] ),
    .ZN(_2007_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2097_ (.I(\core.checked_bytes[11] ),
    .ZN(_2008_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2098_ (.I(\core.checked_bytes[12] ),
    .ZN(_2009_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2099_ (.I(\core.checked_bytes[13] ),
    .ZN(_2010_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2100_ (.I(\core.checked_bytes[17] ),
    .ZN(_2011_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2101_ (.I(\core.checked_bytes[23] ),
    .ZN(_2012_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2102_ (.I(\core.checked_bytes[30] ),
    .ZN(_2013_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2103_ (.I(\core.checked_bytes[31] ),
    .ZN(_2014_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2104_ (.I(\core.bist_state[1] ),
    .ZN(_2015_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2105_ (.I(\core.wait_ticks[2] ),
    .ZN(_2016_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2106_ (.I(\core.wait_ticks[6] ),
    .ZN(_2017_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2107_ (.I(\core.wait_ticks[7] ),
    .ZN(_2018_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2108_ (.I(\core.wait_ticks[8] ),
    .ZN(_2019_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2109_ (.I(\core.fail ),
    .ZN(_2020_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2110_ (.I(\core.overflow ),
    .ZN(_2021_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2111_ (.I(\core.pattern[1] ),
    .ZN(_2022_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2112_ (.I(\core.pattern[2] ),
    .ZN(_2023_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2113_ (.I(\core.sent_bytes[0] ),
    .ZN(_2024_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2114_ (.I(\core.sent_bytes[1] ),
    .ZN(_0349_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2115_ (.I(\core.sent_bytes[2] ),
    .ZN(_0350_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2116_ (.I(\core.tx_register[4] ),
    .ZN(_0351_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2117_ (.I(\core.rx_sequence[5] ),
    .ZN(_0352_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2118_ (.I(\core.framing_errors[21] ),
    .ZN(_0353_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2119_ (.I(\core.framing_errors[25] ),
    .ZN(_0354_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2120_ (.I(\core.framing_errors[24] ),
    .ZN(_0355_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2121_ (.I(\core.framing_errors[27] ),
    .ZN(_0356_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2122_ (.I(\core.framing_errors[26] ),
    .ZN(_0357_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2123_ (.I(\core.framing_errors[29] ),
    .ZN(_0358_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2124_ (.I(\core.framing_errors[28] ),
    .ZN(_0359_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2125_ (.I(\core.framing_errors[30] ),
    .ZN(_0360_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2126_ (.I(\core.framing_errors[3] ),
    .ZN(_0361_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2127_ (.I(\core.overruns[22] ),
    .ZN(_0362_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2128_ (.I(\core.overruns[26] ),
    .ZN(_0363_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2129_ (.I(\core.overruns[31] ),
    .ZN(_0364_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2130_ (.I(\core.overruns[30] ),
    .ZN(_0365_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2131_ (.I(\core.overruns[13] ),
    .ZN(_0366_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2132_ (.I(\core.overruns[15] ),
    .ZN(_0367_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2133_ (.I(\core.error_bytes[28] ),
    .ZN(_0368_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2134_ (.I(\core.error_bytes[23] ),
    .ZN(_0369_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2135_ (.I(\core.error_bytes[22] ),
    .ZN(_0370_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2136_ (.I(\core.error_bytes[21] ),
    .ZN(_0371_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2137_ (.I(\core.error_bytes[15] ),
    .ZN(_0372_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2138_ (.I(\core.error_bytes[11] ),
    .ZN(_0373_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2139_ (.I(\core.error_bytes[8] ),
    .ZN(_0374_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2140_ (.I(\core.error_bytes[5] ),
    .ZN(_0375_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2141_ (.I(\core.error_bits[30] ),
    .ZN(_0376_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2142_ (.I(\core.error_bits[28] ),
    .ZN(_0377_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2143_ (.I(\core.error_bits[24] ),
    .ZN(_0378_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2144_ (.I(\core.error_bits[21] ),
    .ZN(_0379_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2145_ (.I(\core.error_bits[20] ),
    .ZN(_0380_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2146_ (.I(\core.error_bits[16] ),
    .ZN(_0381_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2147_ (.I(\core.error_bits[13] ),
    .ZN(_0382_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2148_ (.I(\core.error_bits[10] ),
    .ZN(_0383_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2149_ (.I(\core.error_bits[7] ),
    .ZN(_0384_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2150_ (.I(\core.error_bits[3] ),
    .ZN(_0385_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2151_ (.I(\core.error_bits[2] ),
    .ZN(_0386_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2152_ (.I(\core.error_bits[1] ),
    .ZN(_0387_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2153_ (.I(\core.error_bits[0] ),
    .ZN(_0388_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2154_ (.I(\core.bad_expected[4] ),
    .ZN(_0389_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2155_ (.I(\core.bad_expected[6] ),
    .ZN(_0390_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2156_ (.I(\core.bad_actual[0] ),
    .ZN(_0391_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2157_ (.I(\core.bad_actual[1] ),
    .ZN(_0392_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2158_ (.I(\core.bad_actual[2] ),
    .ZN(_0393_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2159_ (.I(\core.bad_actual[3] ),
    .ZN(_0394_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2160_ (.I(\core.bad_actual[4] ),
    .ZN(_0395_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2161_ (.I(\core.bad_actual[5] ),
    .ZN(_0396_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2162_ (.I(\core.bad_actual[6] ),
    .ZN(_0397_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2163_ (.I(\core.bad_actual[7] ),
    .ZN(_0398_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2164_ (.I(\core.incoming_address[1] ),
    .ZN(_0399_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2165_ (.I(\core.incoming_address[0] ),
    .ZN(_0400_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2166_ (.I(\core.incoming_address[3] ),
    .ZN(_0401_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2167_ (.I(\core.incoming_address[5] ),
    .ZN(_0402_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2168_ (.I(\core.snapshot_valid ),
    .ZN(_0403_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2169_ (.I(\core.command_error ),
    .ZN(_0404_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2170_ (.A1(\core.div_count[0] ),
    .A2(\core.div_count[5] ),
    .A3(\core.div_count[6] ),
    .A4(\core.div_count[7] ),
    .ZN(_0405_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2171_ (.A1(\core.div_count[1] ),
    .A2(\core.div_count[2] ),
    .A3(\core.div_count[3] ),
    .A4(\core.div_count[4] ),
    .ZN(_0406_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or4_1 _2172_ (.A1(\core.div_count[8] ),
    .A2(\core.div_count[9] ),
    .A3(\core.div_count[10] ),
    .A4(\core.div_count[11] ),
    .Z(_0407_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2173_ (.A1(\core.div_count[12] ),
    .A2(\core.div_count[13] ),
    .A3(\core.div_count[14] ),
    .A4(\core.div_count[15] ),
    .ZN(_0408_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2174_ (.A1(_0405_),
    .A2(_0406_),
    .A3(_0408_),
    .ZN(_0409_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_2 _2175_ (.A1(_0407_),
    .A2(_0409_),
    .ZN(_0410_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2176_ (.I(net36),
    .ZN(_0411_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2177_ (.A1(net131),
    .A2(net38),
    .B(\core.div_count[0] ),
    .ZN(_0293_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2178_ (.A1(\core.rx.valid ),
    .A2(_1970_),
    .ZN(_0412_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2179_ (.I(_0412_),
    .ZN(_0253_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2180_ (.A1(net1),
    .A2(net2),
    .ZN(_0413_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_4 _2181_ (.I(_0413_),
    .ZN(\core.reset_n ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2182_ (.A1(\core.heartbeat[0] ),
    .A2(\core.heartbeat[1] ),
    .ZN(_0414_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2183_ (.A1(\core.heartbeat[0] ),
    .A2(\core.heartbeat[1] ),
    .Z(_0284_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2184_ (.A1(\core.heartbeat[0] ),
    .A2(\core.heartbeat[1] ),
    .A3(\core.heartbeat[2] ),
    .ZN(_0415_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2185_ (.A1(\core.heartbeat[2] ),
    .A2(_0414_),
    .ZN(_0285_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2186_ (.A1(_1971_),
    .A2(_0415_),
    .ZN(_0416_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2187_ (.A1(_1971_),
    .A2(_0415_),
    .Z(_0286_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2188_ (.A1(\core.heartbeat[4] ),
    .A2(_0416_),
    .Z(_0417_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2189_ (.A1(\core.heartbeat[4] ),
    .A2(_0416_),
    .Z(_0287_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2190_ (.A1(\core.heartbeat[5] ),
    .A2(_0417_),
    .ZN(_0418_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2191_ (.A1(\core.heartbeat[5] ),
    .A2(_0417_),
    .Z(_0288_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2192_ (.A1(\core.heartbeat[5] ),
    .A2(\core.heartbeat[6] ),
    .A3(_0417_),
    .ZN(_0419_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2193_ (.A1(\core.heartbeat[6] ),
    .A2(_0418_),
    .ZN(_0289_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2194_ (.A1(_1972_),
    .A2(_0419_),
    .ZN(_0420_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2195_ (.A1(_1972_),
    .A2(_0419_),
    .Z(_0290_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2196_ (.A1(\core.heartbeat[8] ),
    .A2(_0420_),
    .Z(_0421_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2197_ (.A1(\core.heartbeat[8] ),
    .A2(_0420_),
    .Z(_0291_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2198_ (.A1(\core.heartbeat[9] ),
    .A2(_0421_),
    .Z(_0292_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2199_ (.A1(\core.heartbeat[9] ),
    .A2(\core.heartbeat[10] ),
    .A3(_0421_),
    .Z(_0422_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2200_ (.A1(\core.heartbeat[9] ),
    .A2(_0421_),
    .B(\core.heartbeat[10] ),
    .ZN(_0423_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2201_ (.A1(_0422_),
    .A2(_0423_),
    .ZN(_0274_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2202_ (.A1(\core.heartbeat[11] ),
    .A2(_0422_),
    .ZN(_0424_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2203_ (.A1(\core.heartbeat[11] ),
    .A2(_0422_),
    .Z(_0275_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2204_ (.A1(\core.heartbeat[11] ),
    .A2(\core.heartbeat[12] ),
    .A3(_0422_),
    .ZN(_0425_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2205_ (.A1(\core.heartbeat[12] ),
    .A2(_0424_),
    .ZN(_0276_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2206_ (.A1(_1973_),
    .A2(_0425_),
    .ZN(_0426_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2207_ (.A1(_1973_),
    .A2(_0425_),
    .Z(_0277_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2208_ (.A1(\core.heartbeat[14] ),
    .A2(_0426_),
    .ZN(_0427_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2209_ (.A1(\core.heartbeat[14] ),
    .A2(_0426_),
    .Z(_0278_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2210_ (.A1(\core.heartbeat[14] ),
    .A2(\core.heartbeat[15] ),
    .A3(_0426_),
    .ZN(_0428_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2211_ (.A1(\core.heartbeat[15] ),
    .A2(_0427_),
    .ZN(_0279_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2212_ (.A1(_1974_),
    .A2(_0428_),
    .ZN(_0429_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2213_ (.A1(_1974_),
    .A2(_0428_),
    .Z(_0280_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2214_ (.A1(\core.heartbeat[17] ),
    .A2(_0429_),
    .ZN(_0430_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2215_ (.A1(\core.heartbeat[17] ),
    .A2(_0429_),
    .Z(_0281_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2216_ (.A1(\core.heartbeat[17] ),
    .A2(\core.heartbeat[18] ),
    .A3(_0429_),
    .ZN(_0431_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2217_ (.A1(\core.heartbeat[18] ),
    .A2(_0430_),
    .ZN(_0282_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2218_ (.A1(\core.heartbeat[19] ),
    .A2(_0431_),
    .ZN(_0283_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2219_ (.A1(net133),
    .A2(net38),
    .B(\core.div_count[1] ),
    .ZN(_0432_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2220_ (.A1(_0293_),
    .A2(net134),
    .ZN(_0300_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2221_ (.A1(\core.baud_div[2] ),
    .A2(net38),
    .B(\core.div_count[2] ),
    .ZN(_0433_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2222_ (.A1(_0293_),
    .A2(_0432_),
    .B(_0433_),
    .ZN(_0434_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2223_ (.A1(_0293_),
    .A2(_0432_),
    .A3(_0433_),
    .ZN(_0435_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2224_ (.I(_0435_),
    .ZN(_0436_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2225_ (.A1(_0434_),
    .A2(_0436_),
    .Z(_0301_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2226_ (.A1(net135),
    .A2(net38),
    .B(\core.div_count[3] ),
    .ZN(_0437_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2227_ (.A1(_0436_),
    .A2(_0437_),
    .ZN(_0438_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2228_ (.A1(_0435_),
    .A2(net136),
    .Z(_0302_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2229_ (.A1(net137),
    .A2(net38),
    .B(\core.div_count[4] ),
    .ZN(_0439_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2230_ (.A1(_0436_),
    .A2(_0437_),
    .A3(_0439_),
    .ZN(_0440_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2231_ (.I(_0440_),
    .ZN(_0441_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2232_ (.A1(_0438_),
    .A2(net138),
    .Z(_0303_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2233_ (.A1(net140),
    .A2(net38),
    .B(\core.div_count[5] ),
    .ZN(_0442_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2234_ (.A1(_0441_),
    .A2(_0442_),
    .ZN(_0443_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2235_ (.A1(_0440_),
    .A2(net141),
    .Z(_0304_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2236_ (.A1(net142),
    .A2(net38),
    .B(\core.div_count[6] ),
    .ZN(_0444_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2237_ (.A1(_0441_),
    .A2(_0442_),
    .A3(_0444_),
    .ZN(_0445_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2238_ (.I(_0445_),
    .ZN(_0446_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2239_ (.A1(_0443_),
    .A2(net143),
    .Z(_0305_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2240_ (.A1(net145),
    .A2(net38),
    .B(\core.div_count[7] ),
    .ZN(_0447_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2241_ (.A1(_0445_),
    .A2(net146),
    .Z(_0306_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2242_ (.A1(net147),
    .A2(_0410_),
    .B(\core.div_count[8] ),
    .ZN(_0448_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2243_ (.A1(_0446_),
    .A2(_0447_),
    .B(_0448_),
    .ZN(_0449_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2244_ (.A1(_0446_),
    .A2(_0447_),
    .A3(_0448_),
    .ZN(_0450_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2245_ (.I(_0450_),
    .ZN(_0451_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2246_ (.A1(_0449_),
    .A2(_0451_),
    .Z(_0307_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2247_ (.A1(net148),
    .A2(_0410_),
    .B(\core.div_count[9] ),
    .ZN(_0452_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2248_ (.A1(_0451_),
    .A2(_0452_),
    .ZN(_0453_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2249_ (.A1(_0450_),
    .A2(_0452_),
    .Z(_0308_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2250_ (.A1(net149),
    .A2(_0410_),
    .B(\core.div_count[10] ),
    .ZN(_0454_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2251_ (.A1(_0451_),
    .A2(_0452_),
    .A3(_0454_),
    .ZN(_0455_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2252_ (.A1(_0453_),
    .A2(net150),
    .Z(_0294_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2253_ (.A1(net151),
    .A2(_0410_),
    .B(\core.div_count[11] ),
    .ZN(_0456_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2254_ (.A1(\core.baud_div[11] ),
    .A2(net37),
    .B(_0455_),
    .C(\core.div_count[11] ),
    .ZN(_0457_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2255_ (.A1(_0455_),
    .A2(net152),
    .Z(_0295_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2256_ (.A1(net153),
    .A2(net37),
    .B(\core.div_count[12] ),
    .ZN(_0458_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2257_ (.A1(_0457_),
    .A2(_0458_),
    .ZN(_0459_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2258_ (.A1(_0457_),
    .A2(_0458_),
    .ZN(_0296_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2259_ (.A1(net155),
    .A2(net37),
    .B(\core.div_count[13] ),
    .ZN(_0460_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2260_ (.A1(_0457_),
    .A2(_0458_),
    .A3(_0460_),
    .Z(_0461_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2261_ (.A1(_0459_),
    .A2(net156),
    .Z(_0297_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2262_ (.A1(net157),
    .A2(net37),
    .B(\core.div_count[14] ),
    .ZN(_0462_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2263_ (.A1(_0461_),
    .A2(_0462_),
    .ZN(_0463_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2264_ (.A1(_0461_),
    .A2(net158),
    .ZN(_0298_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2265_ (.A1(net159),
    .A2(net37),
    .B(\core.div_count[15] ),
    .ZN(_0464_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2266_ (.A1(_0463_),
    .A2(net160),
    .Z(_0299_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2267_ (.A1(_1975_),
    .A2(\core.rx.bit_index[2] ),
    .A3(\core.rx.bit_index[1] ),
    .ZN(_0465_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2268_ (.A1(\core.rx.ones[0] ),
    .A2(\core.rx.rx_sync ),
    .ZN(_0466_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2269_ (.A1(_1978_),
    .A2(_0466_),
    .ZN(_0467_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2270_ (.I0(\core.rx.shift[0] ),
    .I1(_0467_),
    .S(_0465_),
    .Z(_0257_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2271_ (.A1(_1975_),
    .A2(_1976_),
    .A3(\core.rx.bit_index[1] ),
    .ZN(_0468_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2272_ (.I0(_0467_),
    .I1(\core.rx.shift[1] ),
    .S(_0468_),
    .Z(_0258_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2273_ (.A1(_1975_),
    .A2(_1977_),
    .ZN(_0469_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2274_ (.A1(_1976_),
    .A2(_0469_),
    .ZN(_0470_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2275_ (.I0(_0467_),
    .I1(\core.rx.shift[2] ),
    .S(_0470_),
    .Z(_0259_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2276_ (.A1(\core.rx.bit_index[0] ),
    .A2(\core.rx.bit_index[1] ),
    .ZN(_0471_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2277_ (.A1(\core.rx.bit_index[2] ),
    .A2(_0471_),
    .ZN(_0472_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2278_ (.I0(_0467_),
    .I1(\core.rx.shift[3] ),
    .S(_0472_),
    .Z(_0260_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2279_ (.A1(\core.rx.bit_index[0] ),
    .A2(\core.rx.bit_index[2] ),
    .A3(_1977_),
    .ZN(_0473_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2280_ (.I0(_0467_),
    .I1(\core.rx.shift[4] ),
    .S(_0473_),
    .Z(_0261_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2281_ (.A1(_1975_),
    .A2(\core.rx.bit_index[2] ),
    .A3(\core.rx.bit_index[1] ),
    .ZN(_0474_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2282_ (.I0(_0467_),
    .I1(\core.rx.shift[5] ),
    .S(_0474_),
    .Z(_0262_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2283_ (.A1(\core.rx.bit_index[2] ),
    .A2(_0469_),
    .ZN(_0475_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2284_ (.I0(_0467_),
    .I1(\core.rx.shift[6] ),
    .S(_0475_),
    .Z(_0263_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2285_ (.A1(\core.rx.bit_index[0] ),
    .A2(\core.rx.bit_index[2] ),
    .A3(\core.rx.bit_index[1] ),
    .ZN(_0476_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2286_ (.I0(\core.rx.shift[7] ),
    .I1(_0467_),
    .S(_0476_),
    .Z(_0264_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2287_ (.A1(\core.rx.busy ),
    .A2(net36),
    .ZN(_0477_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2288_ (.A1(\core.rx.phase[0] ),
    .A2(\core.rx.phase[1] ),
    .A3(\core.rx.phase[2] ),
    .ZN(_0478_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2289_ (.A1(\core.rx.busy ),
    .A2(\core.rx.phase[3] ),
    .A3(net36),
    .A4(_0478_),
    .ZN(_0479_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2290_ (.A1(_1981_),
    .A2(_0465_),
    .ZN(_0480_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2291_ (.A1(_0467_),
    .A2(_0476_),
    .B(\core.rx.bit_index[3] ),
    .ZN(_0481_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or3_1 _2292_ (.A1(_0479_),
    .A2(_0480_),
    .A3(_0481_),
    .Z(_0482_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2293_ (.A1(_1981_),
    .A2(_0476_),
    .ZN(_0483_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2294_ (.A1(_0467_),
    .A2(_0483_),
    .B(_0482_),
    .ZN(_0255_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2295_ (.A1(\core.rx.bit_index[3] ),
    .A2(_0476_),
    .Z(_0484_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2296_ (.A1(_0465_),
    .A2(_0467_),
    .A3(_0484_),
    .ZN(_0485_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2297_ (.A1(_0479_),
    .A2(_0485_),
    .ZN(_0256_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2298_ (.A1(\core.tx.start ),
    .A2(\core.tx.busy ),
    .ZN(_0486_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2299_ (.A1(\core.tx.start ),
    .A2(\core.tx.busy ),
    .Z(_0487_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2300_ (.A1(\core.running ),
    .A2(_0487_),
    .ZN(_0488_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2301_ (.A1(\core.running ),
    .A2(\core.rx.busy ),
    .A3(_0487_),
    .ZN(_0489_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2302_ (.A1(_1979_),
    .A2(_0488_),
    .ZN(_0490_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2303_ (.A1(\core.bus_address[0] ),
    .A2(\core.bus_address[1] ),
    .ZN(_0491_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2304_ (.A1(\core.bus_address[5] ),
    .A2(\core.bus_address[4] ),
    .A3(\core.bus_address[6] ),
    .ZN(_0492_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2305_ (.A1(_1990_),
    .A2(_0492_),
    .ZN(_0493_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2306_ (.A1(\core.bus_address[2] ),
    .A2(_0493_),
    .ZN(_0494_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2307_ (.A1(\core.bus_address[2] ),
    .A2(_0491_),
    .A3(_0493_),
    .ZN(_0495_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2308_ (.A1(\core.bus_address[0] ),
    .A2(\core.bus_address[1] ),
    .A3(_0494_),
    .ZN(_0496_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2309_ (.A1(_0489_),
    .A2(_0496_),
    .ZN(_0497_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2310_ (.A1(\core.bus_address[3] ),
    .A2(_0492_),
    .ZN(_0498_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2311_ (.A1(\core.bus_address[3] ),
    .A2(\core.bus_address[2] ),
    .A3(_0492_),
    .Z(_0499_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2312_ (.A1(_1988_),
    .A2(\core.bus_address[1] ),
    .ZN(_0500_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2313_ (.A1(_0499_),
    .A2(_0500_),
    .ZN(_0501_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2314_ (.A1(\core.bus_data[7] ),
    .A2(\core.bus_data[6] ),
    .A3(\core.bus_data[5] ),
    .ZN(_0502_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2315_ (.A1(_1986_),
    .A2(_0502_),
    .ZN(_0503_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2316_ (.A1(\core.bus_data[0] ),
    .A2(\core.bus_data[1] ),
    .ZN(_0504_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2317_ (.A1(\core.bus_data[0] ),
    .A2(\core.bus_data[1] ),
    .A3(\core.bus_data[3] ),
    .ZN(_0505_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2318_ (.A1(\core.bus_data[4] ),
    .A2(_0503_),
    .ZN(_0506_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2319_ (.A1(\core.bus_data[3] ),
    .A2(\core.bus_data[4] ),
    .A3(_0503_),
    .ZN(_0507_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2320_ (.I(_0507_),
    .ZN(_0508_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2321_ (.A1(\core.baud_div[5] ),
    .A2(\core.baud_div[6] ),
    .A3(\core.baud_div[7] ),
    .A4(\core.baud_div[0] ),
    .ZN(_0509_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2322_ (.A1(\core.baud_div[1] ),
    .A2(\core.baud_div[2] ),
    .A3(\core.baud_div[3] ),
    .A4(\core.baud_div[4] ),
    .ZN(_0510_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2323_ (.A1(_0504_),
    .A2(_0507_),
    .A3(_0509_),
    .A4(_0510_),
    .ZN(_0511_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2324_ (.I(_0511_),
    .ZN(_0512_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2325_ (.A1(_1991_),
    .A2(_0497_),
    .A3(_0501_),
    .A4(_0512_),
    .ZN(_0016_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2326_ (.A1(_1988_),
    .A2(_1989_),
    .A3(_0499_),
    .ZN(_0513_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2327_ (.A1(\core.baud_div[12] ),
    .A2(\core.baud_div[13] ),
    .A3(\core.baud_div[14] ),
    .A4(\core.baud_div[15] ),
    .ZN(_0514_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2328_ (.A1(\core.baud_div[8] ),
    .A2(\core.baud_div[9] ),
    .A3(\core.baud_div[10] ),
    .A4(\core.baud_div[11] ),
    .ZN(_0515_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2329_ (.A1(_0504_),
    .A2(_0507_),
    .A3(_0514_),
    .A4(_0515_),
    .Z(_0516_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2330_ (.I(_0516_),
    .ZN(_0517_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2331_ (.A1(_1991_),
    .A2(_0497_),
    .A3(_0513_),
    .A4(_0516_),
    .ZN(_0015_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2332_ (.A1(_1990_),
    .A2(\core.bus_address[2] ),
    .A3(_0492_),
    .ZN(_0518_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2333_ (.A1(\core.bus_wr ),
    .A2(_0489_),
    .ZN(_0519_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2334_ (.A1(\core.bus_address[0] ),
    .A2(\core.bus_address[1] ),
    .A3(_0518_),
    .A4(_0519_),
    .ZN(_0014_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or3_1 _2335_ (.A1(\core.bus_address[2] ),
    .A2(_0498_),
    .A3(_0519_),
    .Z(_0520_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2336_ (.A1(_0491_),
    .A2(_0494_),
    .A3(_0520_),
    .ZN(_0013_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2337_ (.A1(\core.bus_address[0] ),
    .A2(_1989_),
    .ZN(_0521_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2338_ (.A1(\core.bus_address[0] ),
    .A2(_1989_),
    .A3(_0520_),
    .ZN(_0012_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2339_ (.A1(_1988_),
    .A2(\core.bus_address[1] ),
    .A3(_0520_),
    .ZN(_0011_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2340_ (.A1(\core.bus_address[0] ),
    .A2(\core.bus_address[1] ),
    .A3(_0520_),
    .ZN(_0010_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2341_ (.A1(\core.spi_count[2] ),
    .A2(\core.spi_count[0] ),
    .A3(\core.spi_count[1] ),
    .ZN(_0522_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2342_ (.A1(\core.sck_old ),
    .A2(\core.spi_count[3] ),
    .ZN(_0523_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2343_ (.A1(\core.spi_count[4] ),
    .A2(\core.sck_pipe[1] ),
    .A3(_0522_),
    .A4(_0523_),
    .ZN(_0524_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2344_ (.A1(\core.cs_pipe[1] ),
    .A2(_0524_),
    .ZN(_0525_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2345_ (.A1(\core.spi_count[4] ),
    .A2(\core.sck_old ),
    .A3(_1992_),
    .ZN(_0526_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2346_ (.A1(\core.spi_count[0] ),
    .A2(\core.spi_count[1] ),
    .Z(_0527_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2347_ (.A1(\core.spi_count[2] ),
    .A2(_0526_),
    .A3(_0527_),
    .ZN(_0528_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2348_ (.I(_0528_),
    .ZN(_0529_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2349_ (.A1(\core.spi_count[3] ),
    .A2(_0528_),
    .B(_0525_),
    .ZN(_0009_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2350_ (.A1(_1993_),
    .A2(_0526_),
    .Z(_0530_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2351_ (.A1(_1993_),
    .A2(_0529_),
    .ZN(_0531_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2352_ (.A1(\core.spi_count[3] ),
    .A2(_0531_),
    .ZN(_0008_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2353_ (.A1(_1993_),
    .A2(\core.spi_count[3] ),
    .A3(_0529_),
    .ZN(_0532_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2354_ (.I(_0532_),
    .ZN(_0007_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2355_ (.A1(_0479_),
    .A2(_0484_),
    .ZN(_0005_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2356_ (.A1(\core.tx.start ),
    .A2(_1982_),
    .ZN(_0533_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2357_ (.A1(\core.tx.bit_index[0] ),
    .A2(\core.tx.bit_index[1] ),
    .A3(\core.tx.bit_index[3] ),
    .ZN(_0534_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2358_ (.A1(\core.tx.bit_index[0] ),
    .A2(\core.tx.bit_index[1] ),
    .A3(\core.tx.bit_index[2] ),
    .A4(\core.tx.bit_index[3] ),
    .ZN(_0535_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2359_ (.A1(\core.tx.bit_index[1] ),
    .A2(\core.tx.bit_index[2] ),
    .B(\core.tx.bit_index[3] ),
    .C(_0535_),
    .ZN(_0536_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2360_ (.A1(\core.tx.busy ),
    .A2(net35),
    .ZN(_0537_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2361_ (.A1(\core.tx.phase[0] ),
    .A2(\core.tx.phase[1] ),
    .A3(\core.tx.phase[2] ),
    .Z(_0538_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2362_ (.A1(\core.tx.phase[3] ),
    .A2(_0538_),
    .ZN(_0539_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2363_ (.A1(_0537_),
    .A2(_0539_),
    .ZN(_0540_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2364_ (.A1(_0536_),
    .A2(_0540_),
    .ZN(_0541_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2365_ (.A1(_0535_),
    .A2(_0536_),
    .A3(_0540_),
    .ZN(_0542_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2366_ (.A1(_0533_),
    .A2(_0542_),
    .ZN(_0004_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or3_1 _2367_ (.A1(\core.bist_state[3] ),
    .A2(\core.bist_state[0] ),
    .A3(\core.bist_state[2] ),
    .Z(_0543_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2368_ (.A1(\core.rx.valid ),
    .A2(_0543_),
    .Z(_0544_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2369_ (.A1(\core.rx.valid ),
    .A2(_0543_),
    .ZN(_0545_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2370_ (.A1(_1970_),
    .A2(\core.rx.frame_error ),
    .ZN(_0546_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2371_ (.A1(\core.running ),
    .A2(_1994_),
    .ZN(_0547_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_2 _2372_ (.A1(_0544_),
    .A2(_0547_),
    .ZN(_0548_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2373_ (.A1(_0545_),
    .A2(_0546_),
    .ZN(_0549_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2374_ (.A1(\core.running ),
    .A2(\core.rx.frame_error ),
    .ZN(_0550_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2375_ (.A1(\core.bus_wr ),
    .A2(_0495_),
    .ZN(_0551_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2376_ (.A1(_0550_),
    .A2(_0551_),
    .ZN(_0552_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2377_ (.A1(\core.bus_data[1] ),
    .A2(_0508_),
    .ZN(_0553_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2378_ (.A1(\core.bus_data[0] ),
    .A2(_0553_),
    .ZN(_0554_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2379_ (.A1(\core.target_count[21] ),
    .A2(\core.target_count[20] ),
    .A3(\core.target_count[23] ),
    .A4(\core.target_count[22] ),
    .ZN(_0555_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2380_ (.A1(\core.target_count[17] ),
    .A2(\core.target_count[16] ),
    .A3(\core.target_count[19] ),
    .A4(\core.target_count[18] ),
    .ZN(_0556_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or4_1 _2381_ (.A1(\core.target_count[25] ),
    .A2(\core.target_count[24] ),
    .A3(\core.target_count[27] ),
    .A4(\core.target_count[26] ),
    .Z(_0557_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2382_ (.A1(\core.target_count[29] ),
    .A2(\core.target_count[28] ),
    .A3(\core.target_count[31] ),
    .A4(\core.target_count[30] ),
    .ZN(_0558_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2383_ (.A1(_0555_),
    .A2(_0556_),
    .A3(_0558_),
    .ZN(_0559_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2384_ (.A1(\core.target_count[5] ),
    .A2(\core.target_count[4] ),
    .A3(\core.target_count[7] ),
    .A4(\core.target_count[6] ),
    .ZN(_0560_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2385_ (.A1(\core.target_count[1] ),
    .A2(\core.target_count[0] ),
    .A3(\core.target_count[3] ),
    .A4(\core.target_count[2] ),
    .ZN(_0561_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2386_ (.A1(\core.target_count[9] ),
    .A2(\core.target_count[8] ),
    .A3(\core.target_count[11] ),
    .A4(\core.target_count[10] ),
    .ZN(_0562_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2387_ (.A1(\core.target_count[13] ),
    .A2(\core.target_count[12] ),
    .A3(\core.target_count[15] ),
    .A4(\core.target_count[14] ),
    .ZN(_0563_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2388_ (.A1(_0560_),
    .A2(_0561_),
    .A3(_0562_),
    .A4(_0563_),
    .ZN(_0564_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2389_ (.A1(_0557_),
    .A2(_0559_),
    .A3(_0564_),
    .ZN(_0565_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2390_ (.A1(_0490_),
    .A2(_0565_),
    .ZN(_0566_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2391_ (.I(_0566_),
    .ZN(_0567_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2392_ (.A1(\core.bus_data[0] ),
    .A2(_0553_),
    .A3(_0567_),
    .ZN(_0568_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2393_ (.A1(\core.bus_data[3] ),
    .A2(_0504_),
    .A3(_0506_),
    .ZN(_0569_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2394_ (.A1(_0554_),
    .A2(_0569_),
    .ZN(_0570_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2395_ (.A1(_0568_),
    .A2(_0570_),
    .ZN(_0571_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2396_ (.A1(_0495_),
    .A2(_0571_),
    .ZN(_0572_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2397_ (.A1(_1970_),
    .A2(_0544_),
    .B(_0550_),
    .C(\core.bus_wr ),
    .ZN(_0573_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _2398_ (.A1(_0548_),
    .A2(_0552_),
    .B1(_0572_),
    .B2(_0573_),
    .ZN(_0574_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2399_ (.A1(\core.tx.busy ),
    .A2(_0411_),
    .ZN(_0575_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2400_ (.I(_0575_),
    .ZN(_0576_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2401_ (.A1(\core.gap_ticks[0] ),
    .A2(\core.gap_ticks[1] ),
    .ZN(_0577_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2402_ (.A1(\core.gap_ticks[0] ),
    .A2(\core.gap_ticks[1] ),
    .A3(\core.gap_ticks[2] ),
    .ZN(_0578_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2403_ (.A1(_1997_),
    .A2(_0578_),
    .ZN(_0579_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2404_ (.A1(_1998_),
    .A2(\core.gap_ticks[4] ),
    .A3(_2000_),
    .ZN(_0580_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2405_ (.A1(\core.remote_echo ),
    .A2(_1999_),
    .A3(\core.gap_ticks[5] ),
    .ZN(_0581_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2406_ (.A1(_0580_),
    .A2(_0581_),
    .B(_1997_),
    .C(_0578_),
    .ZN(_0582_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2407_ (.A1(\core.bus_wr ),
    .A2(_0548_),
    .ZN(_0583_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2408_ (.A1(_0572_),
    .A2(_0583_),
    .Z(_0584_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _2409_ (.A1(_0575_),
    .A2(_0582_),
    .B1(_0584_),
    .B2(_0552_),
    .ZN(_0585_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2410_ (.A1(_0574_),
    .A2(_0585_),
    .B(\core.bist_state[3] ),
    .ZN(_0586_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2411_ (.A1(_1969_),
    .A2(_2015_),
    .ZN(_0587_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2412_ (.A1(\core.rx.valid ),
    .A2(\core.bist_state[1] ),
    .ZN(_0588_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_2 _2413_ (.A1(_0549_),
    .A2(_0588_),
    .ZN(_0589_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2414_ (.A1(_0548_),
    .A2(_0587_),
    .ZN(_0590_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2415_ (.A1(_0551_),
    .A2(_0571_),
    .Z(_0591_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2416_ (.A1(_0589_),
    .A2(_0591_),
    .ZN(_0592_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2417_ (.A1(\core.checked_bytes[0] ),
    .A2(\core.checked_bytes[1] ),
    .ZN(_0593_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2418_ (.A1(_2004_),
    .A2(_0593_),
    .ZN(_0594_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2419_ (.A1(\core.checked_bytes[0] ),
    .A2(\core.checked_bytes[1] ),
    .A3(\core.checked_bytes[2] ),
    .A4(\core.checked_bytes[3] ),
    .ZN(_0595_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2420_ (.A1(_2005_),
    .A2(_0595_),
    .ZN(_0596_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2421_ (.A1(\core.checked_bytes[5] ),
    .A2(\core.checked_bytes[6] ),
    .ZN(_0597_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2422_ (.A1(\core.checked_bytes[5] ),
    .A2(\core.checked_bytes[6] ),
    .A3(_0596_),
    .ZN(_0598_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2423_ (.A1(_2005_),
    .A2(_2006_),
    .A3(_0595_),
    .A4(_0597_),
    .ZN(_0599_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2424_ (.A1(\core.checked_bytes[8] ),
    .A2(_0599_),
    .Z(_0600_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2425_ (.A1(\core.checked_bytes[9] ),
    .A2(_0600_),
    .ZN(_0601_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2426_ (.A1(\core.checked_bytes[8] ),
    .A2(\core.checked_bytes[9] ),
    .A3(\core.checked_bytes[10] ),
    .A4(_0599_),
    .ZN(_0602_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2427_ (.A1(_2008_),
    .A2(_0602_),
    .ZN(_0603_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2428_ (.A1(\core.checked_bytes[12] ),
    .A2(_0603_),
    .ZN(_0604_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2429_ (.A1(_2008_),
    .A2(_2009_),
    .A3(_2010_),
    .A4(_0602_),
    .ZN(_0605_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2430_ (.A1(\core.checked_bytes[14] ),
    .A2(_0605_),
    .Z(_0606_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2431_ (.I(_0606_),
    .ZN(_0607_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2432_ (.A1(\core.checked_bytes[15] ),
    .A2(_0606_),
    .ZN(_0608_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2433_ (.A1(\core.checked_bytes[14] ),
    .A2(\core.checked_bytes[15] ),
    .A3(\core.checked_bytes[16] ),
    .A4(_0605_),
    .ZN(_0609_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2434_ (.A1(_2011_),
    .A2(_0609_),
    .ZN(_0610_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2435_ (.A1(\core.checked_bytes[18] ),
    .A2(_0610_),
    .ZN(_0611_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2436_ (.A1(\core.checked_bytes[18] ),
    .A2(\core.checked_bytes[19] ),
    .A3(_0610_),
    .Z(_0612_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2437_ (.A1(\core.checked_bytes[20] ),
    .A2(_0612_),
    .Z(_0613_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2438_ (.A1(\core.checked_bytes[21] ),
    .A2(_0613_),
    .ZN(_0614_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2439_ (.A1(\core.checked_bytes[20] ),
    .A2(\core.checked_bytes[21] ),
    .A3(\core.checked_bytes[22] ),
    .A4(_0612_),
    .ZN(_0615_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2440_ (.A1(_2012_),
    .A2(_0615_),
    .ZN(_0616_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2441_ (.A1(\core.checked_bytes[24] ),
    .A2(_0616_),
    .ZN(_0617_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2442_ (.A1(\core.checked_bytes[24] ),
    .A2(\core.checked_bytes[25] ),
    .A3(_0616_),
    .ZN(_0618_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2443_ (.A1(\core.checked_bytes[24] ),
    .A2(\core.checked_bytes[25] ),
    .A3(\core.checked_bytes[26] ),
    .A4(_0616_),
    .Z(_0619_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2444_ (.A1(\core.checked_bytes[27] ),
    .A2(_0619_),
    .Z(_0620_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2445_ (.A1(\core.checked_bytes[27] ),
    .A2(_0619_),
    .ZN(_0621_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2446_ (.A1(\core.checked_bytes[28] ),
    .A2(_0620_),
    .Z(_0622_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2447_ (.A1(\core.checked_bytes[28] ),
    .A2(_0620_),
    .ZN(_0623_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2448_ (.A1(\core.checked_bytes[29] ),
    .A2(_0622_),
    .ZN(_0624_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2449_ (.A1(_2013_),
    .A2(_0624_),
    .ZN(_0625_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2450_ (.A1(\core.target_count[31] ),
    .A2(_2014_),
    .Z(_0626_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2451_ (.A1(_0625_),
    .A2(_0626_),
    .Z(_0627_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2452_ (.A1(\core.target_count[29] ),
    .A2(\core.checked_bytes[29] ),
    .Z(_0628_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2453_ (.I(_0628_),
    .ZN(_0629_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2454_ (.A1(\core.target_count[28] ),
    .A2(\core.checked_bytes[28] ),
    .Z(_0630_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2455_ (.A1(_0621_),
    .A2(_0630_),
    .ZN(_0631_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2456_ (.A1(\core.target_count[25] ),
    .A2(\core.checked_bytes[25] ),
    .ZN(_0632_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2457_ (.A1(\core.target_count[26] ),
    .A2(\core.checked_bytes[26] ),
    .Z(_0633_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2458_ (.A1(\core.target_count[23] ),
    .A2(_2012_),
    .Z(_0634_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2459_ (.A1(_0615_),
    .A2(_0634_),
    .Z(_0635_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2460_ (.A1(\core.target_count[22] ),
    .A2(\core.checked_bytes[22] ),
    .Z(_0636_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2461_ (.A1(_0614_),
    .A2(_0636_),
    .ZN(_0637_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2462_ (.A1(\core.target_count[21] ),
    .A2(\core.checked_bytes[21] ),
    .Z(_0638_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2463_ (.A1(\core.target_count[19] ),
    .A2(\core.checked_bytes[19] ),
    .ZN(_0639_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2464_ (.A1(_0611_),
    .A2(_0639_),
    .Z(_0640_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2465_ (.A1(\core.target_count[18] ),
    .A2(\core.checked_bytes[18] ),
    .Z(_0641_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2466_ (.A1(_0610_),
    .A2(_0641_),
    .Z(_0642_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2467_ (.A1(\core.target_count[17] ),
    .A2(_2011_),
    .Z(_0643_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2468_ (.A1(_0609_),
    .A2(_0643_),
    .Z(_0644_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2469_ (.A1(\core.target_count[16] ),
    .A2(\core.checked_bytes[16] ),
    .Z(_0645_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2470_ (.A1(\core.target_count[15] ),
    .A2(\core.checked_bytes[15] ),
    .Z(_0646_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2471_ (.A1(\core.target_count[14] ),
    .A2(\core.checked_bytes[14] ),
    .Z(_0647_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2472_ (.A1(\core.target_count[13] ),
    .A2(\core.checked_bytes[13] ),
    .Z(_0648_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2473_ (.A1(\core.target_count[11] ),
    .A2(\core.checked_bytes[11] ),
    .Z(_0649_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2474_ (.A1(_0602_),
    .A2(_0649_),
    .ZN(_0650_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2475_ (.A1(\core.target_count[10] ),
    .A2(\core.checked_bytes[10] ),
    .Z(_0651_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2476_ (.A1(_0601_),
    .A2(_0651_),
    .Z(_0652_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2477_ (.A1(\core.target_count[9] ),
    .A2(\core.checked_bytes[9] ),
    .Z(_0653_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2478_ (.A1(_0600_),
    .A2(_0653_),
    .ZN(_0654_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2479_ (.A1(\core.target_count[8] ),
    .A2(\core.checked_bytes[8] ),
    .Z(_0655_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2480_ (.A1(_0599_),
    .A2(_0655_),
    .ZN(_0656_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2481_ (.A1(\core.target_count[6] ),
    .A2(\core.checked_bytes[6] ),
    .Z(_0657_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2482_ (.A1(\core.target_count[5] ),
    .A2(\core.checked_bytes[5] ),
    .Z(_0658_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2483_ (.A1(_0657_),
    .A2(_0658_),
    .ZN(_0659_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2484_ (.A1(_2002_),
    .A2(\core.checked_bytes[1] ),
    .Z(_0660_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2485_ (.A1(\core.target_count[1] ),
    .A2(_0660_),
    .ZN(_0661_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2486_ (.A1(\core.target_count[3] ),
    .A2(\core.checked_bytes[3] ),
    .Z(_0662_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2487_ (.A1(\core.target_count[1] ),
    .A2(_0660_),
    .ZN(_0663_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2488_ (.A1(_2001_),
    .A2(\core.checked_bytes[5] ),
    .A3(_0657_),
    .ZN(_0664_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2489_ (.A1(_2001_),
    .A2(\core.checked_bytes[5] ),
    .B(_0596_),
    .C(_0664_),
    .ZN(_0665_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2490_ (.A1(\core.target_count[7] ),
    .A2(\core.checked_bytes[7] ),
    .Z(_0666_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2491_ (.A1(\core.target_count[6] ),
    .A2(_0666_),
    .B(\core.checked_bytes[5] ),
    .ZN(_0667_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2492_ (.A1(\core.target_count[4] ),
    .A2(\core.checked_bytes[4] ),
    .Z(_0668_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2493_ (.A1(_0595_),
    .A2(_0668_),
    .Z(_0669_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2494_ (.A1(\core.target_count[2] ),
    .A2(\core.checked_bytes[2] ),
    .Z(_0670_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2495_ (.A1(_0593_),
    .A2(_0670_),
    .Z(_0671_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2496_ (.A1(\core.target_count[0] ),
    .A2(\core.checked_bytes[0] ),
    .Z(_0672_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2497_ (.A1(\core.target_count[12] ),
    .A2(\core.checked_bytes[12] ),
    .Z(_0673_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2498_ (.A1(_0603_),
    .A2(_0673_),
    .Z(_0674_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2499_ (.A1(\core.target_count[20] ),
    .A2(\core.checked_bytes[20] ),
    .Z(_0675_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2500_ (.A1(_0612_),
    .A2(_0675_),
    .ZN(_0676_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2501_ (.A1(\core.target_count[24] ),
    .A2(\core.checked_bytes[24] ),
    .ZN(_0677_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2502_ (.I(_0677_),
    .ZN(_0678_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2503_ (.A1(\core.target_count[27] ),
    .A2(\core.checked_bytes[27] ),
    .ZN(_0679_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2504_ (.A1(\core.target_count[30] ),
    .A2(\core.checked_bytes[30] ),
    .Z(_0680_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2505_ (.A1(_0619_),
    .A2(_0679_),
    .B(_0635_),
    .ZN(_0681_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2506_ (.A1(_0622_),
    .A2(_0629_),
    .B(_0681_),
    .ZN(_0682_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2507_ (.A1(_0625_),
    .A2(_0626_),
    .B(_0682_),
    .ZN(_0683_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2508_ (.A1(_0608_),
    .A2(_0645_),
    .Z(_0684_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2509_ (.A1(\core.target_count[14] ),
    .A2(_0646_),
    .B(_0647_),
    .ZN(_0685_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2510_ (.I0(_0647_),
    .I1(_0685_),
    .S(_0605_),
    .Z(_0686_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2511_ (.A1(_0661_),
    .A2(_0669_),
    .A3(_0671_),
    .A4(_0672_),
    .ZN(_0687_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2512_ (.A1(_0594_),
    .A2(_0662_),
    .Z(_0688_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2513_ (.A1(_0657_),
    .A2(_0667_),
    .B(_0688_),
    .C(_0663_),
    .ZN(_0689_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2514_ (.A1(_0596_),
    .A2(_0659_),
    .B(_0665_),
    .C(_0689_),
    .ZN(_0690_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2515_ (.A1(_0598_),
    .A2(_0666_),
    .B(_0687_),
    .C(_0690_),
    .ZN(_0691_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2516_ (.A1(_0652_),
    .A2(_0654_),
    .A3(_0656_),
    .A4(_0691_),
    .ZN(_0692_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2517_ (.A1(_0650_),
    .A2(_0674_),
    .A3(_0686_),
    .A4(_0692_),
    .ZN(_0693_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2518_ (.A1(_0604_),
    .A2(_0648_),
    .Z(_0694_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2519_ (.A1(_0607_),
    .A2(_0646_),
    .ZN(_0695_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2520_ (.A1(_0684_),
    .A2(_0693_),
    .A3(_0694_),
    .A4(_0695_),
    .ZN(_0696_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2521_ (.A1(_0640_),
    .A2(_0642_),
    .A3(_0644_),
    .A4(_0696_),
    .ZN(_0697_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2522_ (.A1(_0637_),
    .A2(_0697_),
    .ZN(_0698_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _2523_ (.A1(_0618_),
    .A2(_0633_),
    .B1(_0677_),
    .B2(_0616_),
    .C(_0698_),
    .ZN(_0699_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 _2524_ (.A1(_0621_),
    .A2(_0630_),
    .B1(_0680_),
    .B2(_0624_),
    .C(_0699_),
    .ZN(_0700_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2525_ (.A1(\core.target_count[21] ),
    .A2(_0636_),
    .B(_0638_),
    .C(_0613_),
    .ZN(_0701_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2526_ (.A1(_0613_),
    .A2(_0638_),
    .B(_0701_),
    .ZN(_0702_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2527_ (.A1(_0616_),
    .A2(_0677_),
    .B(_0702_),
    .C(_0676_),
    .ZN(_0703_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2528_ (.I(_0703_),
    .ZN(_0704_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2529_ (.A1(_0618_),
    .A2(_0633_),
    .B(_0704_),
    .C(_0631_),
    .ZN(_0705_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2530_ (.A1(_0624_),
    .A2(_0680_),
    .B(_0700_),
    .C(_0705_),
    .ZN(_0706_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2531_ (.A1(_0617_),
    .A2(_0632_),
    .ZN(_0707_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 _2532_ (.A1(_0623_),
    .A2(_0628_),
    .B1(_0679_),
    .B2(_0619_),
    .C(_0707_),
    .ZN(_0708_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2533_ (.I(_0708_),
    .ZN(_0709_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2534_ (.A1(_0627_),
    .A2(_0683_),
    .A3(_0706_),
    .A4(_0709_),
    .ZN(_0710_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2535_ (.A1(_2012_),
    .A2(_0615_),
    .Z(_0711_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2536_ (.A1(_0589_),
    .A2(_0591_),
    .A3(_0710_),
    .ZN(_0712_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2537_ (.A1(_0586_),
    .A2(_0712_),
    .ZN(_0003_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2538_ (.A1(_0551_),
    .A2(_0567_),
    .ZN(_0713_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_2 _2539_ (.A1(_0551_),
    .A2(_0554_),
    .A3(_0567_),
    .ZN(_0714_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2540_ (.A1(\core.bus_data[0] ),
    .A2(_0553_),
    .A3(_0713_),
    .ZN(_0715_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2541_ (.A1(\core.bist_state[2] ),
    .A2(_0487_),
    .ZN(_0716_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2542_ (.A1(\core.bist_state[3] ),
    .A2(_0575_),
    .ZN(_0717_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2543_ (.A1(\core.bist_state[3] ),
    .A2(_0575_),
    .A3(_0582_),
    .ZN(_0718_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2544_ (.A1(_0716_),
    .A2(_0718_),
    .B(_0549_),
    .ZN(_0719_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _2545_ (.A1(\core.bist_state[2] ),
    .A2(_0574_),
    .B1(_0591_),
    .B2(_0719_),
    .ZN(_0720_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2546_ (.A1(net18),
    .A2(_0720_),
    .ZN(_0002_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2547_ (.A1(\core.bus_wr ),
    .A2(_0411_),
    .A3(_0496_),
    .ZN(_0721_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2548_ (.A1(_1997_),
    .A2(_1999_),
    .A3(_0578_),
    .ZN(_0722_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2549_ (.A1(\core.gap_ticks[5] ),
    .A2(_0722_),
    .ZN(_0723_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2550_ (.A1(\core.remote_echo ),
    .A2(_0723_),
    .ZN(_0724_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2551_ (.A1(\core.remote_echo ),
    .A2(_0487_),
    .ZN(_0725_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2552_ (.A1(_0724_),
    .A2(_0725_),
    .ZN(_0726_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2553_ (.A1(\core.wait_ticks[1] ),
    .A2(\core.wait_ticks[2] ),
    .Z(_0727_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2554_ (.A1(\core.wait_ticks[4] ),
    .A2(\core.wait_ticks[5] ),
    .A3(\core.wait_ticks[6] ),
    .A4(\core.wait_ticks[7] ),
    .Z(_0728_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2555_ (.A1(\core.wait_ticks[0] ),
    .A2(\core.wait_ticks[3] ),
    .A3(_0727_),
    .A4(_0728_),
    .ZN(_0729_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2556_ (.A1(\core.wait_ticks[9] ),
    .A2(_2019_),
    .A3(_0729_),
    .ZN(_0730_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2557_ (.A1(_2019_),
    .A2(_0729_),
    .Z(_0731_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2558_ (.A1(\core.wait_ticks[9] ),
    .A2(_0731_),
    .ZN(_0732_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2559_ (.A1(\core.wait_ticks[9] ),
    .A2(_0731_),
    .B(net36),
    .C(\core.rx.frame_error ),
    .ZN(_0733_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or4_1 _2560_ (.A1(\core.running ),
    .A2(_0551_),
    .A3(_0726_),
    .A4(_0733_),
    .Z(_0734_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2561_ (.A1(_0568_),
    .A2(_0734_),
    .B(_0721_),
    .ZN(_0735_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2562_ (.A1(\core.running ),
    .A2(_0545_),
    .A3(_0735_),
    .ZN(_0736_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2563_ (.A1(net36),
    .A2(_0724_),
    .ZN(_0737_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2564_ (.A1(net35),
    .A2(_0724_),
    .A3(_0725_),
    .A4(_0730_),
    .ZN(_0738_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2565_ (.I(_0738_),
    .ZN(_0739_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2566_ (.A1(_0584_),
    .A2(_0739_),
    .Z(_0740_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2567_ (.A1(_0736_),
    .A2(_0740_),
    .B(\core.rx.valid ),
    .C(\core.rx.frame_error ),
    .ZN(_0741_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2568_ (.A1(net35),
    .A2(_0725_),
    .ZN(_0742_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2569_ (.A1(\core.rx.valid ),
    .A2(_0495_),
    .A3(_0583_),
    .A4(_0725_),
    .ZN(_0743_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2570_ (.A1(\core.rx.frame_error ),
    .A2(net35),
    .B(\core.rx.valid ),
    .ZN(_0744_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2571_ (.A1(\core.rx.valid ),
    .A2(\core.rx.frame_error ),
    .A3(_0726_),
    .A4(_0732_),
    .ZN(_0745_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2572_ (.A1(_0742_),
    .A2(_0744_),
    .B(_0745_),
    .ZN(_0746_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2573_ (.A1(\core.bus_wr ),
    .A2(_0547_),
    .A3(_0746_),
    .ZN(_0747_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2574_ (.A1(_0574_),
    .A2(_0741_),
    .A3(_0743_),
    .A4(_0747_),
    .ZN(_0748_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2575_ (.A1(_0732_),
    .A2(_0737_),
    .ZN(_0749_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2576_ (.A1(_0411_),
    .A2(_0732_),
    .B(_0724_),
    .ZN(_0750_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2577_ (.A1(\core.bus_wr ),
    .A2(_0496_),
    .A3(_0725_),
    .ZN(_0751_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _2578_ (.A1(\core.bus_wr ),
    .A2(_0724_),
    .A3(_0742_),
    .B(_0751_),
    .ZN(_0752_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2579_ (.A1(\core.rx.valid ),
    .A2(_2015_),
    .ZN(_0753_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2580_ (.A1(_0546_),
    .A2(_0750_),
    .A3(_0752_),
    .A4(_0753_),
    .ZN(_0754_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2581_ (.A1(\core.bist_state[2] ),
    .A2(_0486_),
    .Z(_0755_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2582_ (.A1(\core.bist_state[2] ),
    .A2(_0486_),
    .ZN(_0756_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2583_ (.A1(\core.bist_state[2] ),
    .A2(_0548_),
    .ZN(_0757_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2584_ (.A1(_0549_),
    .A2(_0756_),
    .ZN(_0758_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2585_ (.A1(_0548_),
    .A2(_0755_),
    .ZN(_0759_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2586_ (.A1(_0591_),
    .A2(_0758_),
    .ZN(_0760_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2587_ (.A1(_2015_),
    .A2(_0748_),
    .B(_0754_),
    .C(_0760_),
    .ZN(_0001_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2588_ (.A1(_0551_),
    .A2(_0569_),
    .ZN(_0761_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2589_ (.A1(\core.rx.valid ),
    .A2(_2015_),
    .A3(_0738_),
    .ZN(_0762_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _2590_ (.A1(\core.running ),
    .A2(\core.rx.frame_error ),
    .B1(_0548_),
    .B2(_0762_),
    .C(\core.bist_state[0] ),
    .ZN(_0763_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2591_ (.I(_0763_),
    .ZN(_0764_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2592_ (.A1(_0591_),
    .A2(_0764_),
    .B(_0761_),
    .ZN(_0765_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2593_ (.A1(_0592_),
    .A2(_0710_),
    .B(_0765_),
    .ZN(_0000_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2594_ (.A1(_1986_),
    .A2(\core.bus_data[4] ),
    .A3(_0502_),
    .A4(_0505_),
    .ZN(_0766_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2595_ (.A1(_0413_),
    .A2(_0551_),
    .A3(_0766_),
    .ZN(_0254_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2596_ (.A1(\core.running ),
    .A2(_1998_),
    .ZN(_0767_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_2 _2597_ (.A1(\core.tx.busy ),
    .A2(_0767_),
    .B(_0413_),
    .ZN(\core.rx.reset_n ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2598_ (.A1(_1982_),
    .A2(_0413_),
    .ZN(\core.phy_tx_en ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2599_ (.A1(_0636_),
    .A2(_0675_),
    .ZN(_0768_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2600_ (.A1(_0638_),
    .A2(_0641_),
    .A3(_0645_),
    .A4(_0655_),
    .ZN(_0769_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2601_ (.A1(_0632_),
    .A2(_0634_),
    .A3(_0768_),
    .A4(_0769_),
    .Z(_0770_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2602_ (.A1(_0626_),
    .A2(_0629_),
    .A3(_0679_),
    .A4(_0770_),
    .ZN(_0771_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2603_ (.A1(_0639_),
    .A2(_0643_),
    .ZN(_0772_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2604_ (.A1(_0648_),
    .A2(_0653_),
    .A3(_0772_),
    .ZN(_0773_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2605_ (.A1(_0630_),
    .A2(_0633_),
    .A3(_0678_),
    .A4(_0680_),
    .ZN(_0774_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2606_ (.A1(_0651_),
    .A2(_0666_),
    .A3(_0668_),
    .A4(_0672_),
    .ZN(_0775_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2607_ (.A1(_0649_),
    .A2(_0662_),
    .A3(_0670_),
    .A4(_0673_),
    .ZN(_0776_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2608_ (.A1(_0773_),
    .A2(_0774_),
    .A3(_0775_),
    .A4(_0776_),
    .ZN(_0777_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2609_ (.A1(_2020_),
    .A2(\core.done ),
    .A3(_2021_),
    .ZN(_0778_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2610_ (.A1(\core.target_count[1] ),
    .A2(\core.checked_bytes[1] ),
    .Z(_0779_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2611_ (.A1(_0646_),
    .A2(_0647_),
    .A3(_0778_),
    .A4(_0779_),
    .ZN(_0780_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2612_ (.A1(_0659_),
    .A2(_0780_),
    .ZN(_0781_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2613_ (.A1(_0565_),
    .A2(_0771_),
    .A3(_0777_),
    .A4(_0781_),
    .ZN(\core.passed ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or3_1 _2614_ (.A1(\core.bist_state[3] ),
    .A2(\core.bist_state[2] ),
    .A3(\core.bist_state[1] ),
    .Z(_0782_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2615_ (.A1(_0545_),
    .A2(_0782_),
    .ZN(_0783_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2616_ (.A1(_0547_),
    .A2(_0783_),
    .ZN(_0784_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2617_ (.A1(_0548_),
    .A2(_0782_),
    .ZN(_0785_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2618_ (.A1(\core.rx.valid ),
    .A2(_0710_),
    .ZN(_0786_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2619_ (.A1(\core.rx.valid ),
    .A2(_0739_),
    .ZN(_0787_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2620_ (.A1(\core.bist_state[3] ),
    .A2(\core.bist_state[2] ),
    .A3(_0787_),
    .ZN(_0788_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2621_ (.A1(_0786_),
    .A2(_0788_),
    .ZN(_0789_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _2622_ (.A1(_0570_),
    .A2(_0713_),
    .B1(_0784_),
    .B2(_0789_),
    .ZN(_0790_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2623_ (.A1(_0761_),
    .A2(_0790_),
    .ZN(_0204_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2624_ (.A1(_1985_),
    .A2(\core.bus_data[1] ),
    .A3(_0507_),
    .ZN(_0791_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2625_ (.A1(_0554_),
    .A2(_0791_),
    .Z(_0792_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2626_ (.A1(\core.bus_data[2] ),
    .A2(_1987_),
    .A3(_0502_),
    .A4(_0505_),
    .ZN(_0793_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2627_ (.A1(\core.bus_data[2] ),
    .A2(_1987_),
    .A3(_0502_),
    .A4(_0505_),
    .Z(_0794_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2628_ (.A1(_0792_),
    .A2(_0793_),
    .Z(_0795_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2629_ (.A1(_0488_),
    .A2(_0791_),
    .B(_0568_),
    .ZN(_0796_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2630_ (.A1(_0496_),
    .A2(_0796_),
    .ZN(_0797_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2631_ (.A1(_0489_),
    .A2(_0793_),
    .B(_0797_),
    .ZN(_0798_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2632_ (.A1(_0795_),
    .A2(_0798_),
    .B(_0497_),
    .ZN(_0799_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2633_ (.A1(\core.running ),
    .A2(\core.rx.frame_error ),
    .B(\core.done ),
    .ZN(_0800_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _2634_ (.A1(\core.rx.valid ),
    .A2(_0710_),
    .B1(_0787_),
    .B2(_0800_),
    .C(_2015_),
    .ZN(_0801_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2635_ (.A1(_0783_),
    .A2(_0801_),
    .B(_0546_),
    .ZN(_0802_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2636_ (.A1(\core.running ),
    .A2(\core.rx.frame_error ),
    .B(\core.done ),
    .C(_0761_),
    .ZN(_0803_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _2637_ (.A1(\core.bus_wr ),
    .A2(_0799_),
    .B1(_0802_),
    .B2(_0803_),
    .ZN(_0067_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2638_ (.A1(_2022_),
    .A2(\core.pattern[2] ),
    .ZN(_0804_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2639_ (.A1(\core.pattern[1] ),
    .A2(_2023_),
    .ZN(_0805_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2640_ (.A1(\core.pattern[0] ),
    .A2(_0805_),
    .ZN(_0806_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2641_ (.A1(\core.pattern[0] ),
    .A2(_0805_),
    .Z(_0807_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2642_ (.A1(_1970_),
    .A2(\core.rx.frame_error ),
    .A3(_2022_),
    .A4(\core.pattern[2] ),
    .ZN(_0808_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2643_ (.A1(\core.running ),
    .A2(_1994_),
    .A3(\core.pattern[1] ),
    .A4(_2023_),
    .ZN(_0809_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2644_ (.A1(_0544_),
    .A2(_0756_),
    .A3(_0809_),
    .ZN(_0810_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _2645_ (.A1(_0544_),
    .A2(_0756_),
    .A3(_0809_),
    .B(_2002_),
    .ZN(_0811_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2646_ (.A1(_2024_),
    .A2(_0545_),
    .A3(_0755_),
    .A4(_0808_),
    .ZN(_0812_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2647_ (.A1(_0811_),
    .A2(_0812_),
    .Z(_0813_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _2648_ (.A1(_0544_),
    .A2(_0756_),
    .A3(_0809_),
    .B(_2003_),
    .ZN(_0814_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2649_ (.A1(_0349_),
    .A2(_0545_),
    .A3(_0755_),
    .A4(_0808_),
    .ZN(_0815_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2650_ (.A1(\core.sent_bytes[1] ),
    .A2(_0545_),
    .A3(_0755_),
    .A4(_0808_),
    .ZN(_0816_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _2651_ (.A1(_0544_),
    .A2(_0756_),
    .A3(_0809_),
    .B(\core.checked_bytes[1] ),
    .ZN(_0817_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2652_ (.A1(_0816_),
    .A2(_0817_),
    .ZN(_0818_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _2653_ (.A1(_0811_),
    .A2(_0812_),
    .B1(_0814_),
    .B2(_0815_),
    .ZN(_0819_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2654_ (.I0(_2004_),
    .I1(_0350_),
    .S(_0810_),
    .Z(_0820_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2655_ (.I0(\core.checked_bytes[2] ),
    .I1(\core.sent_bytes[2] ),
    .S(_0810_),
    .Z(_0821_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2656_ (.A1(_0806_),
    .A2(_0819_),
    .A3(_0820_),
    .Z(_0822_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2657_ (.A1(\core.pattern[0] ),
    .A2(_0804_),
    .Z(_0823_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2658_ (.A1(\core.pattern[0] ),
    .A2(_0804_),
    .ZN(_0824_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2659_ (.A1(_0819_),
    .A2(_0820_),
    .B(_0824_),
    .ZN(_0825_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2660_ (.A1(\core.pattern[0] ),
    .A2(_2022_),
    .Z(_0826_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2661_ (.A1(\core.pattern[0] ),
    .A2(_2022_),
    .ZN(_0827_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2662_ (.A1(\core.checked_bytes[0] ),
    .A2(_0827_),
    .B(_2023_),
    .ZN(_0828_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2663_ (.A1(\core.pattern[0] ),
    .A2(\core.pattern[1] ),
    .ZN(_0829_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2664_ (.A1(\core.rx_sequence[0] ),
    .A2(_0829_),
    .B(_0828_),
    .ZN(_0830_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2665_ (.I(_0830_),
    .ZN(_0831_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2666_ (.A1(_0822_),
    .A2(_0825_),
    .A3(_0831_),
    .B1(_2023_),
    .B2(net163),
    .ZN(_0832_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2667_ (.A1(\core.rx.data[0] ),
    .A2(_0832_),
    .Z(_0833_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2668_ (.A1(_0811_),
    .A2(_0812_),
    .A3(_0816_),
    .A4(_0817_),
    .Z(_0834_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2669_ (.A1(_0806_),
    .A2(_0820_),
    .A3(_0834_),
    .Z(_0835_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2670_ (.A1(_0820_),
    .A2(_0834_),
    .B(_0824_),
    .ZN(_0836_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2671_ (.A1(_2002_),
    .A2(_0827_),
    .B(_2023_),
    .ZN(_0837_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2672_ (.A1(\core.rx_sequence[1] ),
    .A2(_0829_),
    .B(_0837_),
    .ZN(_0838_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2673_ (.I(_0838_),
    .ZN(_0839_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2674_ (.A1(_2023_),
    .A2(\core.tx_register[1] ),
    .Z(_0840_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _2675_ (.A1(_0835_),
    .A2(_0836_),
    .A3(_0839_),
    .B(_0840_),
    .ZN(_0841_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2676_ (.A1(\core.rx.data[1] ),
    .A2(_0841_),
    .Z(_0842_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2677_ (.A1(_0833_),
    .A2(_0842_),
    .ZN(_0843_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2678_ (.A1(_0833_),
    .A2(_0842_),
    .Z(_0844_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _2679_ (.A1(_0811_),
    .A2(_0812_),
    .B1(_0816_),
    .B2(_0817_),
    .ZN(_0845_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2680_ (.A1(_0806_),
    .A2(_0820_),
    .A3(_0845_),
    .Z(_0846_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2681_ (.A1(_0820_),
    .A2(_0845_),
    .B(_0824_),
    .ZN(_0847_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2682_ (.A1(\core.rx_sequence[2] ),
    .A2(_0829_),
    .B(_0828_),
    .ZN(_0848_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2683_ (.I(_0848_),
    .ZN(_0849_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2684_ (.A1(_0846_),
    .A2(_0847_),
    .A3(_0849_),
    .B1(net168),
    .B2(_2023_),
    .ZN(_0850_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2685_ (.A1(\core.rx.data[2] ),
    .A2(_0850_),
    .Z(_0851_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor3_1 _2686_ (.A1(_0833_),
    .A2(_0842_),
    .A3(_0851_),
    .Z(_0852_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2687_ (.A1(_0819_),
    .A2(_0821_),
    .ZN(_0853_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2688_ (.I0(_0807_),
    .I1(_0824_),
    .S(_0853_),
    .Z(_0854_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2689_ (.A1(\core.rx_sequence[4] ),
    .A2(_0829_),
    .B(_0828_),
    .ZN(_0855_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _2690_ (.A1(\core.pattern[2] ),
    .A2(_0351_),
    .B1(_0854_),
    .B2(_0855_),
    .ZN(_0856_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2691_ (.A1(\core.rx.data[4] ),
    .A2(_0856_),
    .ZN(_0857_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2692_ (.A1(_0852_),
    .A2(_0857_),
    .ZN(_0858_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2693_ (.A1(_0852_),
    .A2(_0857_),
    .Z(_0859_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2694_ (.A1(_0813_),
    .A2(_0818_),
    .A3(_0821_),
    .ZN(_0860_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2695_ (.I0(_0806_),
    .I1(_0823_),
    .S(_0860_),
    .Z(_0861_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2696_ (.A1(\core.rx_sequence[7] ),
    .A2(_0829_),
    .Z(_0862_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2697_ (.A1(_0837_),
    .A2(_0861_),
    .A3(_0862_),
    .B1(\core.tx_register[7] ),
    .B2(_2023_),
    .ZN(_0863_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2698_ (.A1(\core.rx.data[7] ),
    .A2(_0863_),
    .Z(_0864_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor3_1 _2699_ (.A1(_0852_),
    .A2(_0857_),
    .A3(_0864_),
    .Z(_0865_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2700_ (.A1(_2023_),
    .A2(net174),
    .ZN(_0866_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2701_ (.A1(_0821_),
    .A2(_0845_),
    .ZN(_0867_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2702_ (.A1(_0824_),
    .A2(_0867_),
    .ZN(_0868_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2703_ (.A1(_0806_),
    .A2(_0867_),
    .B(_0868_),
    .ZN(_0869_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2704_ (.A1(\core.rx_sequence[6] ),
    .A2(_0829_),
    .B(_0828_),
    .ZN(_0870_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2705_ (.A1(_0869_),
    .A2(_0870_),
    .B(_0866_),
    .ZN(_0871_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2706_ (.A1(\core.rx.data[6] ),
    .A2(_0871_),
    .ZN(_0872_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2707_ (.A1(_0865_),
    .A2(_0872_),
    .ZN(_0873_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2708_ (.A1(_0865_),
    .A2(_0872_),
    .Z(_0874_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2709_ (.A1(_0821_),
    .A2(_0834_),
    .Z(_0875_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2710_ (.A1(_0823_),
    .A2(_0875_),
    .ZN(_0876_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2711_ (.A1(_0807_),
    .A2(_0875_),
    .B(_0876_),
    .ZN(_0877_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2712_ (.A1(\core.rx_sequence[5] ),
    .A2(_0829_),
    .Z(_0878_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2713_ (.A1(_0837_),
    .A2(_0877_),
    .A3(_0878_),
    .B1(\core.tx_register[5] ),
    .B2(_2023_),
    .ZN(_0879_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2714_ (.A1(\core.rx.data[5] ),
    .A2(_0879_),
    .Z(_0880_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor3_1 _2715_ (.A1(_0865_),
    .A2(_0872_),
    .A3(_0880_),
    .Z(_0881_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2716_ (.A1(_2023_),
    .A2(net169),
    .ZN(_0882_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2717_ (.A1(_0813_),
    .A2(_0818_),
    .A3(_0820_),
    .ZN(_0883_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _2718_ (.I0(_0806_),
    .I1(_0823_),
    .S(_0883_),
    .Z(_0884_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2719_ (.A1(\core.rx_sequence[3] ),
    .A2(_0829_),
    .B(_0837_),
    .C(_0884_),
    .ZN(_0885_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2720_ (.A1(_0882_),
    .A2(_0885_),
    .Z(_0886_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2721_ (.A1(net180),
    .A2(_0886_),
    .Z(_0887_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2722_ (.A1(_0873_),
    .A2(_0874_),
    .A3(_0880_),
    .B1(_0881_),
    .B2(_0887_),
    .ZN(_0888_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2723_ (.A1(_0843_),
    .A2(_0844_),
    .A3(_0851_),
    .B1(_0852_),
    .B2(_0857_),
    .ZN(_0889_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2724_ (.A1(_0843_),
    .A2(_0858_),
    .Z(_0890_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2725_ (.A1(_0843_),
    .A2(_0889_),
    .Z(_0891_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2726_ (.A1(_0858_),
    .A2(_0859_),
    .A3(_0864_),
    .B1(_0865_),
    .B2(_0872_),
    .ZN(_0892_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2727_ (.A1(_0891_),
    .A2(_0892_),
    .Z(_0893_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2728_ (.A1(_0891_),
    .A2(_0892_),
    .Z(_0894_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2729_ (.A1(_0888_),
    .A2(_0894_),
    .ZN(_0895_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2730_ (.A1(_0881_),
    .A2(_0887_),
    .Z(_0896_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2731_ (.A1(_0890_),
    .A2(_0893_),
    .A3(_0896_),
    .ZN(_0897_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2732_ (.A1(_0888_),
    .A2(_0894_),
    .Z(_0898_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2733_ (.A1(_0888_),
    .A2(_0894_),
    .B(_0893_),
    .C(_0890_),
    .ZN(_0899_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2734_ (.A1(_0895_),
    .A2(_0897_),
    .ZN(_0900_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2735_ (.A1(_0895_),
    .A2(_0897_),
    .B(_0588_),
    .ZN(_0901_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2736_ (.A1(_0587_),
    .A2(_0900_),
    .ZN(_0902_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _2737_ (.A1(_0762_),
    .A2(_0785_),
    .A3(_0901_),
    .B(\core.running ),
    .ZN(_0903_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2738_ (.A1(\core.bus_address[0] ),
    .A2(\core.bus_address[1] ),
    .A3(_0518_),
    .B1(_0498_),
    .B2(\core.bus_address[2] ),
    .ZN(_0904_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2739_ (.A1(_0494_),
    .A2(_0521_),
    .Z(_0905_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2740_ (.A1(_0494_),
    .A2(_0521_),
    .ZN(_0906_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2741_ (.A1(_0491_),
    .A2(_0499_),
    .ZN(_0907_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2742_ (.A1(_0491_),
    .A2(_0518_),
    .Z(_0908_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2743_ (.A1(_0907_),
    .A2(_0908_),
    .ZN(_0909_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2744_ (.A1(_0507_),
    .A2(_0794_),
    .ZN(_0910_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2745_ (.I(_0910_),
    .ZN(_0911_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2746_ (.A1(_0499_),
    .A2(_0521_),
    .ZN(_0912_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2747_ (.A1(_0906_),
    .A2(_0912_),
    .ZN(_0913_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2748_ (.I(_0913_),
    .ZN(_0914_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2749_ (.A1(_0904_),
    .A2(_0905_),
    .A3(_0909_),
    .B1(_0911_),
    .B2(_0908_),
    .ZN(_0915_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai222_1 _2750_ (.A1(_0501_),
    .A2(_0511_),
    .B1(_0513_),
    .B2(_0517_),
    .C1(_0553_),
    .C2(_0914_),
    .ZN(_0916_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2751_ (.A1(_0497_),
    .A2(_0915_),
    .A3(_0916_),
    .ZN(_0917_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2752_ (.A1(_0766_),
    .A2(_0795_),
    .B(_0798_),
    .ZN(_0918_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2753_ (.A1(_1991_),
    .A2(_0917_),
    .A3(_0918_),
    .ZN(_0919_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2754_ (.A1(\core.bus_rd ),
    .A2(_0500_),
    .ZN(_0920_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2755_ (.A1(_0518_),
    .A2(_0920_),
    .B(\core.rx_ready ),
    .ZN(_0921_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2756_ (.A1(_0412_),
    .A2(_0921_),
    .ZN(_0922_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2757_ (.A1(_0412_),
    .A2(_0921_),
    .Z(_0923_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2758_ (.A1(\core.rx.frame_error ),
    .A2(\core.fail ),
    .A3(_0919_),
    .A4(_0922_),
    .ZN(_0924_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2759_ (.A1(_0496_),
    .A2(_0792_),
    .A3(_0796_),
    .ZN(_0925_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2760_ (.A1(_0553_),
    .A2(_0913_),
    .B(_0904_),
    .ZN(_0926_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2761_ (.A1(_0489_),
    .A2(_0794_),
    .ZN(_0927_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2762_ (.A1(_0569_),
    .A2(_0766_),
    .A3(_0927_),
    .ZN(_0928_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai33_1 _2763_ (.A1(_0497_),
    .A2(_0513_),
    .A3(_0516_),
    .B1(_0908_),
    .B2(_0910_),
    .B3(_0490_),
    .ZN(_0929_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _2764_ (.A1(_0497_),
    .A2(_0501_),
    .A3(_0512_),
    .B(\core.bus_wr ),
    .ZN(_0930_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2765_ (.A1(_0495_),
    .A2(_0928_),
    .B(_0929_),
    .C(_0930_),
    .ZN(_0931_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2766_ (.A1(_0497_),
    .A2(_0926_),
    .B(_0931_),
    .ZN(_0932_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_4 _2767_ (.A1(\core.bus_wr ),
    .A2(_0925_),
    .Z(_0933_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_2 _2768_ (.A1(\core.bus_wr ),
    .A2(_0925_),
    .ZN(_0934_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_4 _2769_ (.A1(_1991_),
    .A2(_0496_),
    .A3(_0792_),
    .A4(_0796_),
    .ZN(_0935_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2770_ (.A1(_0903_),
    .A2(_0924_),
    .B(_0933_),
    .ZN(_0132_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2771_ (.A1(_0590_),
    .A2(_0623_),
    .ZN(_0936_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2772_ (.A1(\core.running ),
    .A2(_0544_),
    .B(\core.rx.frame_error ),
    .ZN(_0937_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2773_ (.A1(_1970_),
    .A2(_0545_),
    .B(_1994_),
    .ZN(_0938_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2774_ (.A1(\core.framing_errors[11] ),
    .A2(\core.framing_errors[10] ),
    .A3(\core.framing_errors[12] ),
    .ZN(_0939_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2775_ (.A1(\core.framing_errors[7] ),
    .A2(\core.framing_errors[6] ),
    .A3(\core.framing_errors[9] ),
    .A4(\core.framing_errors[8] ),
    .ZN(_0940_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2776_ (.A1(_0939_),
    .A2(_0940_),
    .ZN(_0941_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2777_ (.A1(\core.framing_errors[0] ),
    .A2(\core.framing_errors[1] ),
    .A3(\core.framing_errors[2] ),
    .ZN(_0942_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2778_ (.A1(\core.framing_errors[3] ),
    .A2(\core.framing_errors[5] ),
    .A3(\core.framing_errors[4] ),
    .ZN(_0943_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2779_ (.A1(_0942_),
    .A2(_0943_),
    .Z(_0944_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2780_ (.I(_0944_),
    .ZN(_0945_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2781_ (.A1(\core.framing_errors[13] ),
    .A2(\core.framing_errors[14] ),
    .A3(_0941_),
    .A4(_0945_),
    .ZN(_0946_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2782_ (.A1(\core.framing_errors[17] ),
    .A2(\core.framing_errors[16] ),
    .A3(\core.framing_errors[18] ),
    .A4(\core.framing_errors[15] ),
    .ZN(_0947_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2783_ (.A1(\core.framing_errors[19] ),
    .A2(\core.framing_errors[20] ),
    .ZN(_0948_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2784_ (.A1(_0946_),
    .A2(_0947_),
    .A3(_0948_),
    .ZN(_0949_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2785_ (.A1(\core.framing_errors[21] ),
    .A2(\core.framing_errors[23] ),
    .A3(\core.framing_errors[22] ),
    .A4(_0949_),
    .ZN(_0950_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2786_ (.A1(_0354_),
    .A2(_0355_),
    .A3(_0357_),
    .A4(_0950_),
    .ZN(_0951_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2787_ (.A1(\core.framing_errors[27] ),
    .A2(\core.framing_errors[29] ),
    .A3(\core.framing_errors[28] ),
    .A4(_0951_),
    .ZN(_0952_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2788_ (.A1(\core.framing_errors[31] ),
    .A2(\core.framing_errors[30] ),
    .ZN(_0953_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2789_ (.A1(_0952_),
    .A2(_0953_),
    .ZN(_0954_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2790_ (.A1(\core.overruns[27] ),
    .A2(\core.overruns[28] ),
    .Z(_0955_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2791_ (.A1(\core.overruns[26] ),
    .A2(\core.overruns[29] ),
    .A3(_0955_),
    .ZN(_0956_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2792_ (.A1(\core.overruns[5] ),
    .A2(\core.overruns[4] ),
    .A3(\core.overruns[6] ),
    .Z(_0957_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2793_ (.A1(\core.overruns[1] ),
    .A2(\core.overruns[0] ),
    .A3(\core.overruns[3] ),
    .A4(\core.overruns[2] ),
    .Z(_0958_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2794_ (.A1(\core.overruns[7] ),
    .A2(\core.overruns[8] ),
    .A3(_0957_),
    .A4(_0958_),
    .ZN(_0959_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2795_ (.I(_0959_),
    .ZN(_0960_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2796_ (.A1(\core.overruns[17] ),
    .A2(\core.overruns[16] ),
    .ZN(_0961_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2797_ (.A1(\core.overruns[21] ),
    .A2(\core.overruns[20] ),
    .A3(\core.overruns[22] ),
    .Z(_0962_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2798_ (.A1(\core.overruns[23] ),
    .A2(\core.overruns[25] ),
    .A3(\core.overruns[24] ),
    .ZN(_0963_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _2799_ (.A1(\core.checked_bytes[29] ),
    .A2(\core.checked_bytes[30] ),
    .A3(\core.checked_bytes[31] ),
    .B(_0589_),
    .ZN(_0964_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2800_ (.A1(\core.overruns[9] ),
    .A2(\core.overruns[10] ),
    .A3(_0960_),
    .Z(_0965_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2801_ (.A1(\core.overruns[11] ),
    .A2(\core.overruns[12] ),
    .A3(_0965_),
    .ZN(_0966_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2802_ (.A1(\core.overruns[15] ),
    .A2(\core.overruns[14] ),
    .ZN(_0967_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2803_ (.A1(_0366_),
    .A2(_0966_),
    .A3(_0967_),
    .ZN(_0968_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2804_ (.A1(\core.overruns[17] ),
    .A2(\core.overruns[16] ),
    .A3(_0968_),
    .Z(_0969_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2805_ (.A1(\core.overruns[19] ),
    .A2(\core.overruns[18] ),
    .A3(_0962_),
    .A4(_0969_),
    .ZN(_0970_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2806_ (.A1(_0956_),
    .A2(_0963_),
    .A3(_0970_),
    .ZN(_0971_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2807_ (.A1(\core.overruns[30] ),
    .A2(_0922_),
    .A3(_0971_),
    .ZN(_0972_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2808_ (.A1(_0364_),
    .A2(_0972_),
    .Z(_0973_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2809_ (.A1(\core.framing_errors[6] ),
    .A2(\core.framing_errors[9] ),
    .A3(\core.framing_errors[11] ),
    .A4(\core.framing_errors[12] ),
    .ZN(_0974_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2810_ (.A1(\core.framing_errors[7] ),
    .A2(\core.framing_errors[8] ),
    .A3(\core.framing_errors[10] ),
    .ZN(_0975_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2811_ (.A1(_0944_),
    .A2(_0974_),
    .A3(_0975_),
    .ZN(_0976_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2812_ (.A1(\core.framing_errors[13] ),
    .A2(\core.framing_errors[14] ),
    .A3(_0976_),
    .ZN(_0977_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2813_ (.A1(_0947_),
    .A2(_0977_),
    .ZN(_0978_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2814_ (.A1(\core.framing_errors[19] ),
    .A2(\core.framing_errors[20] ),
    .A3(_0978_),
    .Z(_0979_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2815_ (.A1(\core.framing_errors[21] ),
    .A2(\core.framing_errors[23] ),
    .A3(\core.framing_errors[22] ),
    .A4(_0979_),
    .ZN(_0980_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2816_ (.A1(_0355_),
    .A2(_0980_),
    .ZN(_0981_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2817_ (.A1(_0354_),
    .A2(_0355_),
    .A3(_0980_),
    .ZN(_0982_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2818_ (.A1(\core.framing_errors[27] ),
    .A2(\core.framing_errors[26] ),
    .A3(_0982_),
    .ZN(_0983_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2819_ (.A1(_0359_),
    .A2(_0983_),
    .ZN(_0984_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2820_ (.A1(\core.framing_errors[29] ),
    .A2(_0938_),
    .A3(_0984_),
    .ZN(_0985_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2821_ (.A1(_0360_),
    .A2(_0985_),
    .ZN(_0986_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2822_ (.A1(\core.framing_errors[31] ),
    .A2(_0986_),
    .ZN(_0987_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2823_ (.A1(_2021_),
    .A2(_0964_),
    .A3(_0973_),
    .A4(_0987_),
    .ZN(_0988_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2824_ (.A1(_0366_),
    .A2(_0961_),
    .A3(_0966_),
    .A4(_0967_),
    .ZN(_0989_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2825_ (.A1(\core.overruns[19] ),
    .A2(\core.overruns[18] ),
    .A3(\core.overruns[20] ),
    .A4(_0989_),
    .Z(_0990_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2826_ (.A1(\core.overruns[21] ),
    .A2(\core.overruns[22] ),
    .A3(_0990_),
    .ZN(_0991_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2827_ (.A1(_0363_),
    .A2(_0963_),
    .A3(_0991_),
    .ZN(_0992_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2828_ (.A1(\core.overruns[27] ),
    .A2(\core.overruns[29] ),
    .A3(\core.overruns[28] ),
    .A4(_0992_),
    .ZN(_0993_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2829_ (.A1(_0365_),
    .A2(_0993_),
    .ZN(_0994_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2830_ (.A1(\core.overruns[31] ),
    .A2(_0994_),
    .ZN(_0995_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2831_ (.A1(_0543_),
    .A2(_0902_),
    .ZN(_0996_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2832_ (.A1(_0543_),
    .A2(_0902_),
    .Z(_0997_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2833_ (.A1(_2015_),
    .A2(_0549_),
    .ZN(_0998_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2834_ (.A1(\core.bist_state[1] ),
    .A2(_0548_),
    .ZN(_0999_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_2 _2835_ (.A1(_0549_),
    .A2(_0902_),
    .ZN(_1000_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_4 _2836_ (.A1(net124),
    .A2(net110),
    .ZN(_1001_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2837_ (.A1(\core.error_bytes[18] ),
    .A2(\core.error_bytes[17] ),
    .A3(\core.error_bytes[16] ),
    .ZN(_1002_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2838_ (.I(_1002_),
    .ZN(_1003_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2839_ (.A1(\core.error_bytes[14] ),
    .A2(\core.error_bytes[13] ),
    .A3(\core.error_bytes[12] ),
    .ZN(_1004_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2840_ (.A1(\core.error_bytes[4] ),
    .A2(\core.error_bytes[3] ),
    .ZN(_1005_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2841_ (.I(_1005_),
    .ZN(_1006_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2842_ (.A1(\core.error_bytes[2] ),
    .A2(\core.error_bytes[0] ),
    .A3(\core.error_bytes[1] ),
    .ZN(_1007_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2843_ (.A1(_0375_),
    .A2(_1005_),
    .A3(_1007_),
    .ZN(_1008_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2844_ (.A1(\core.error_bytes[6] ),
    .A2(_1008_),
    .Z(_1009_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2845_ (.A1(\core.error_bytes[10] ),
    .A2(\core.error_bytes[9] ),
    .A3(\core.error_bytes[8] ),
    .A4(\core.error_bytes[7] ),
    .Z(_1010_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2846_ (.A1(\core.error_bytes[11] ),
    .A2(_1009_),
    .A3(_1010_),
    .ZN(_1011_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2847_ (.A1(_0372_),
    .A2(_1002_),
    .A3(_1004_),
    .A4(_1011_),
    .ZN(_1012_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2848_ (.A1(\core.error_bytes[21] ),
    .A2(\core.error_bytes[20] ),
    .A3(\core.error_bytes[19] ),
    .A4(_1012_),
    .ZN(_1013_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2849_ (.A1(_0888_),
    .A2(_0890_),
    .A3(_0892_),
    .Z(_1014_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or3_1 _2850_ (.A1(_0386_),
    .A2(_0899_),
    .A3(_1014_),
    .Z(_1015_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2851_ (.A1(\core.error_bits[3] ),
    .A2(_1014_),
    .ZN(_1016_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2852_ (.A1(\core.error_bits[1] ),
    .A2(_0898_),
    .Z(_1017_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2853_ (.A1(\core.error_bits[1] ),
    .A2(_0898_),
    .Z(_1018_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2854_ (.A1(\core.error_bits[0] ),
    .A2(_0896_),
    .Z(_1019_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2855_ (.A1(_1018_),
    .A2(_1019_),
    .B(_1017_),
    .ZN(_1020_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2856_ (.A1(_0899_),
    .A2(_1014_),
    .B(_0386_),
    .ZN(_1021_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2857_ (.A1(_1015_),
    .A2(_1021_),
    .Z(_1022_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2858_ (.A1(\core.error_bits[3] ),
    .A2(_1014_),
    .ZN(_1023_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2859_ (.A1(\core.error_bits[3] ),
    .A2(_1014_),
    .Z(_1024_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2860_ (.A1(_1022_),
    .A2(_1024_),
    .ZN(_1025_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 _2861_ (.A1(_0385_),
    .A2(_1015_),
    .B1(_1020_),
    .B2(_1025_),
    .C(_1016_),
    .ZN(_1026_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor3_1 _2862_ (.A1(\core.error_bits[1] ),
    .A2(_0888_),
    .A3(_0894_),
    .Z(_1027_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2863_ (.A1(_0388_),
    .A2(_0896_),
    .Z(_1028_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2864_ (.A1(_1022_),
    .A2(_1024_),
    .A3(_1027_),
    .ZN(_1029_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _2865_ (.A1(_1028_),
    .A2(_1029_),
    .Z(_1030_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2866_ (.A1(\core.error_bits[19] ),
    .A2(\core.error_bits[18] ),
    .A3(\core.error_bits[17] ),
    .ZN(_1031_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2867_ (.I(_1031_),
    .ZN(_1032_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2868_ (.A1(\core.error_bits[23] ),
    .A2(\core.error_bits[22] ),
    .A3(\core.error_bits[20] ),
    .ZN(_1033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2869_ (.A1(_0379_),
    .A2(_0381_),
    .A3(_1031_),
    .A4(_1033_),
    .ZN(_1034_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2870_ (.A1(\core.error_bits[27] ),
    .A2(\core.error_bits[26] ),
    .A3(\core.error_bits[25] ),
    .ZN(_1035_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2871_ (.A1(\core.error_bits[15] ),
    .A2(\core.error_bits[14] ),
    .A3(\core.error_bits[13] ),
    .Z(_1036_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2872_ (.A1(\core.error_bits[31] ),
    .A2(\core.error_bits[30] ),
    .A3(\core.error_bits[24] ),
    .A4(_1036_),
    .ZN(_1037_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2873_ (.A1(\core.error_bits[11] ),
    .A2(\core.error_bits[10] ),
    .A3(\core.error_bits[9] ),
    .A4(\core.error_bits[8] ),
    .Z(_1038_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2874_ (.A1(\core.error_bits[12] ),
    .A2(_1038_),
    .Z(_1039_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2875_ (.A1(\core.error_bits[7] ),
    .A2(\core.error_bits[6] ),
    .Z(_1040_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2876_ (.A1(\core.error_bits[5] ),
    .A2(\core.error_bits[4] ),
    .Z(_1041_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2877_ (.A1(\core.error_bits[29] ),
    .A2(\core.error_bits[28] ),
    .ZN(_1042_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2878_ (.I(_1042_),
    .ZN(_1043_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2879_ (.A1(_1039_),
    .A2(_1040_),
    .A3(_1041_),
    .A4(_1043_),
    .ZN(_1044_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2880_ (.A1(_1035_),
    .A2(_1037_),
    .A3(_1044_),
    .ZN(_1045_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2881_ (.A1(_1026_),
    .A2(_1030_),
    .A3(_1034_),
    .A4(_1045_),
    .Z(_1046_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2882_ (.A1(\core.error_bytes[8] ),
    .A2(\core.error_bytes[7] ),
    .A3(_1009_),
    .Z(_1047_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2883_ (.A1(\core.error_bytes[10] ),
    .A2(\core.error_bytes[9] ),
    .A3(_1047_),
    .ZN(_1048_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or4_1 _2884_ (.A1(_0372_),
    .A2(_0373_),
    .A3(_1004_),
    .A4(_1048_),
    .Z(_1049_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2885_ (.I(_1049_),
    .ZN(_1050_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2886_ (.A1(\core.error_bytes[19] ),
    .A2(_1003_),
    .A3(_1050_),
    .Z(_1051_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2887_ (.A1(\core.error_bytes[20] ),
    .A2(_1051_),
    .ZN(_1052_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _2888_ (.A1(_0369_),
    .A2(_0370_),
    .A3(_0371_),
    .A4(_1052_),
    .ZN(_1053_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2889_ (.A1(\core.error_bytes[24] ),
    .A2(_1053_),
    .ZN(_1054_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2890_ (.A1(_0378_),
    .A2(_1035_),
    .ZN(_1055_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2891_ (.A1(\core.error_bits[14] ),
    .A2(\core.error_bits[13] ),
    .A3(_1039_),
    .ZN(_1056_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2892_ (.A1(\core.error_bits[15] ),
    .A2(_1040_),
    .A3(_1041_),
    .ZN(_1057_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2893_ (.A1(_1056_),
    .A2(_1057_),
    .ZN(_1058_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2894_ (.A1(\core.error_bits[31] ),
    .A2(\core.error_bits[30] ),
    .A3(_1043_),
    .A4(_1055_),
    .Z(_1059_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2895_ (.A1(\core.error_bits[0] ),
    .A2(_0896_),
    .A3(_1027_),
    .Z(_1060_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2896_ (.A1(_1017_),
    .A2(_1060_),
    .ZN(_1061_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _2897_ (.A1(_1017_),
    .A2(_1060_),
    .B(_1021_),
    .C(_1015_),
    .ZN(_1062_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 _2898_ (.A1(_0385_),
    .A2(_1015_),
    .B1(_1023_),
    .B2(_1062_),
    .C(_1016_),
    .ZN(_1063_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2899_ (.A1(_1034_),
    .A2(_1058_),
    .A3(_1059_),
    .A4(_1063_),
    .ZN(_1064_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2900_ (.I(_1064_),
    .ZN(_1065_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2901_ (.A1(\core.error_bytes[11] ),
    .A2(\core.error_bytes[10] ),
    .A3(\core.error_bytes[9] ),
    .A4(_1047_),
    .ZN(_1066_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2902_ (.I(_1066_),
    .ZN(_1067_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2903_ (.A1(_1004_),
    .A2(_1066_),
    .ZN(_1068_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2904_ (.A1(_0372_),
    .A2(_1004_),
    .A3(_1066_),
    .ZN(_1069_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _2905_ (.A1(\core.error_bytes[20] ),
    .A2(\core.error_bytes[19] ),
    .A3(_1003_),
    .A4(_1069_),
    .ZN(_1070_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2906_ (.A1(_0370_),
    .A2(_0371_),
    .A3(_1070_),
    .ZN(_1071_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _2907_ (.A1(\core.error_bytes[25] ),
    .A2(\core.error_bytes[24] ),
    .A3(\core.error_bytes[23] ),
    .A4(_1071_),
    .Z(_1072_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2908_ (.A1(\core.error_bytes[26] ),
    .A2(_1072_),
    .Z(_1073_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2909_ (.A1(\core.error_bytes[27] ),
    .A2(_1073_),
    .ZN(_1074_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2910_ (.A1(_0368_),
    .A2(_1074_),
    .ZN(_1075_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _2911_ (.A1(\core.error_bytes[30] ),
    .A2(\core.error_bytes[29] ),
    .A3(_1075_),
    .Z(_1076_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2912_ (.A1(\core.error_bytes[31] ),
    .A2(_1076_),
    .ZN(_1077_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2913_ (.A1(_1064_),
    .A2(_1077_),
    .B(_1001_),
    .ZN(_1078_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2914_ (.A1(_0936_),
    .A2(_0988_),
    .A3(_1078_),
    .ZN(_1079_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2915_ (.A1(net13),
    .A2(_1079_),
    .ZN(_0171_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2916_ (.A1(_0412_),
    .A2(_0921_),
    .B(net16),
    .ZN(_0205_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2917_ (.A1(\core.checked_bytes[31] ),
    .A2(_0625_),
    .ZN(_1080_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2918_ (.A1(\core.checked_bytes[31] ),
    .A2(_0625_),
    .A3(_0998_),
    .ZN(_1081_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2919_ (.A1(_2002_),
    .A2(net26),
    .Z(_1082_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2920_ (.A1(_1081_),
    .A2(_1082_),
    .B(_0933_),
    .ZN(_0035_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2921_ (.A1(net27),
    .A2(_1080_),
    .ZN(_1083_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2922_ (.I(_1083_),
    .ZN(_1084_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _2923_ (.A1(_2003_),
    .A2(_0590_),
    .B1(_0660_),
    .B2(_1084_),
    .C(_0933_),
    .ZN(_0046_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2924_ (.A1(\core.rx.valid ),
    .A2(_1080_),
    .ZN(_1085_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2925_ (.A1(_2004_),
    .A2(_0593_),
    .Z(_1086_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2926_ (.A1(_0999_),
    .A2(_1085_),
    .A3(_1086_),
    .B1(net26),
    .B2(\core.checked_bytes[2] ),
    .ZN(_1087_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2927_ (.A1(net16),
    .A2(_1087_),
    .ZN(_0057_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2928_ (.A1(\core.checked_bytes[3] ),
    .A2(_0594_),
    .Z(_1088_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2929_ (.A1(_0999_),
    .A2(_1085_),
    .A3(_1088_),
    .B1(net25),
    .B2(\core.checked_bytes[3] ),
    .ZN(_1089_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2930_ (.A1(net16),
    .A2(_1089_),
    .ZN(_0060_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2931_ (.A1(\core.checked_bytes[4] ),
    .A2(_0595_),
    .Z(_1090_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2932_ (.A1(_0998_),
    .A2(_1090_),
    .ZN(_1091_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _2933_ (.A1(\core.checked_bytes[4] ),
    .A2(net25),
    .B1(_1085_),
    .B2(_1091_),
    .ZN(_1092_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2934_ (.A1(net14),
    .A2(_1092_),
    .ZN(_0061_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2935_ (.A1(_0588_),
    .A2(_1080_),
    .B(_0548_),
    .ZN(_1093_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2936_ (.A1(_0587_),
    .A2(_0596_),
    .ZN(_1094_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2937_ (.A1(\core.checked_bytes[5] ),
    .A2(_1094_),
    .ZN(_1095_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _2938_ (.A1(\core.checked_bytes[5] ),
    .A2(_0548_),
    .B1(_1093_),
    .B2(_1095_),
    .ZN(_1096_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2939_ (.A1(net15),
    .A2(_1096_),
    .ZN(_0062_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2940_ (.A1(\core.checked_bytes[5] ),
    .A2(net25),
    .A3(_0596_),
    .ZN(_1097_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2941_ (.A1(\core.checked_bytes[6] ),
    .A2(_1097_),
    .Z(_1098_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2942_ (.A1(net28),
    .A2(_0625_),
    .ZN(_1099_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2943_ (.A1(\core.checked_bytes[31] ),
    .A2(net28),
    .A3(_0625_),
    .ZN(_1100_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2944_ (.A1(_0590_),
    .A2(_1080_),
    .ZN(_1101_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2945_ (.A1(_1098_),
    .A2(_1100_),
    .B(_0933_),
    .ZN(_0063_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2946_ (.A1(_2006_),
    .A2(_0598_),
    .Z(_1102_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2947_ (.A1(_0999_),
    .A2(_1085_),
    .A3(_1102_),
    .B1(net25),
    .B2(\core.checked_bytes[7] ),
    .ZN(_1103_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2948_ (.A1(net14),
    .A2(_1103_),
    .ZN(_0064_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2949_ (.A1(\core.checked_bytes[8] ),
    .A2(_0599_),
    .Z(_1104_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2950_ (.A1(_0999_),
    .A2(_1085_),
    .A3(_1104_),
    .B1(net25),
    .B2(\core.checked_bytes[8] ),
    .ZN(_1105_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2951_ (.A1(net14),
    .A2(_1105_),
    .ZN(_0065_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2952_ (.A1(net25),
    .A2(_0600_),
    .ZN(_1106_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2953_ (.A1(\core.checked_bytes[9] ),
    .A2(_1106_),
    .Z(_1107_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2954_ (.A1(_1100_),
    .A2(_1107_),
    .B(_0933_),
    .ZN(_0066_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2955_ (.A1(_2007_),
    .A2(_0601_),
    .ZN(_1108_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2956_ (.A1(_0602_),
    .A2(_1108_),
    .B(_1085_),
    .C(_0999_),
    .ZN(_1109_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2957_ (.A1(_2007_),
    .A2(_0590_),
    .B(net11),
    .C(_1109_),
    .ZN(_0036_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2958_ (.A1(_2008_),
    .A2(_0602_),
    .Z(_1110_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2959_ (.A1(_0999_),
    .A2(_1085_),
    .A3(_1110_),
    .B1(net25),
    .B2(\core.checked_bytes[11] ),
    .ZN(_1111_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2960_ (.A1(net14),
    .A2(_1111_),
    .ZN(_0037_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2961_ (.A1(_2008_),
    .A2(_0602_),
    .B(_2009_),
    .ZN(_1112_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2962_ (.A1(_0604_),
    .A2(_1112_),
    .B(_1085_),
    .C(_0999_),
    .ZN(_1113_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2963_ (.A1(_2009_),
    .A2(_0590_),
    .B(net11),
    .C(_1113_),
    .ZN(_0038_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2964_ (.A1(_2010_),
    .A2(_0604_),
    .Z(_1114_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2965_ (.A1(_0999_),
    .A2(_1085_),
    .A3(_1114_),
    .B1(net25),
    .B2(\core.checked_bytes[13] ),
    .ZN(_1115_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2966_ (.A1(net14),
    .A2(_1115_),
    .ZN(_0039_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2967_ (.A1(\core.checked_bytes[14] ),
    .A2(_0605_),
    .ZN(_1116_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2968_ (.A1(_0606_),
    .A2(_1116_),
    .B(_0998_),
    .ZN(_1117_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 _2969_ (.A1(\core.checked_bytes[14] ),
    .A2(net26),
    .B1(_1085_),
    .B2(_1117_),
    .C(_0934_),
    .ZN(_1118_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2970_ (.I(_1118_),
    .ZN(_0040_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2971_ (.A1(\core.checked_bytes[15] ),
    .A2(_0607_),
    .Z(_1119_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2972_ (.A1(\core.checked_bytes[15] ),
    .A2(net26),
    .B(_0934_),
    .ZN(_1120_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2973_ (.A1(_1084_),
    .A2(_1119_),
    .B(_1120_),
    .ZN(_0041_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _2974_ (.A1(\core.checked_bytes[16] ),
    .A2(_0608_),
    .ZN(_1121_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _2975_ (.A1(_0999_),
    .A2(_1085_),
    .A3(_1121_),
    .B1(net26),
    .B2(\core.checked_bytes[16] ),
    .ZN(_1122_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2976_ (.A1(net15),
    .A2(_1122_),
    .ZN(_0042_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _2977_ (.A1(_2011_),
    .A2(_0590_),
    .A3(_0609_),
    .ZN(_1123_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2978_ (.A1(\core.checked_bytes[17] ),
    .A2(_0609_),
    .Z(_1124_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _2979_ (.A1(_2011_),
    .A2(_0590_),
    .B1(_1084_),
    .B2(_1124_),
    .C(net11),
    .ZN(_0043_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2980_ (.A1(\core.checked_bytes[18] ),
    .A2(_1123_),
    .ZN(_1125_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _2981_ (.A1(_0611_),
    .A2(_1083_),
    .B(_0934_),
    .ZN(_1126_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2982_ (.A1(_1125_),
    .A2(_1126_),
    .ZN(_0044_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _2983_ (.A1(net27),
    .A2(_0612_),
    .Z(_1127_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2984_ (.A1(\core.checked_bytes[18] ),
    .A2(_1123_),
    .B(\core.checked_bytes[19] ),
    .ZN(_1128_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _2985_ (.A1(_1080_),
    .A2(_1127_),
    .B(_1128_),
    .C(net11),
    .ZN(_0045_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2986_ (.A1(net27),
    .A2(_0613_),
    .ZN(_1129_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2987_ (.A1(net27),
    .A2(_0612_),
    .B(\core.checked_bytes[20] ),
    .ZN(_1130_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2988_ (.A1(net27),
    .A2(_0613_),
    .B(_1130_),
    .ZN(_1131_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2989_ (.A1(_1101_),
    .A2(_1131_),
    .ZN(_1132_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _2990_ (.A1(net11),
    .A2(_1132_),
    .ZN(_0047_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2991_ (.A1(\core.checked_bytes[21] ),
    .A2(net27),
    .A3(_0613_),
    .ZN(_1133_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2992_ (.A1(\core.checked_bytes[21] ),
    .A2(_1129_),
    .Z(_1134_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2993_ (.A1(_1100_),
    .A2(_1134_),
    .B(net13),
    .ZN(_0048_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _2994_ (.A1(\core.checked_bytes[22] ),
    .A2(_1133_),
    .Z(_1135_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _2995_ (.A1(_1100_),
    .A2(_1135_),
    .B(net13),
    .ZN(_0049_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 _2996_ (.A1(\core.checked_bytes[23] ),
    .A2(net27),
    .B1(_0711_),
    .B2(_1083_),
    .C(net10),
    .ZN(_1136_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _2997_ (.I(_1136_),
    .ZN(_0050_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _2998_ (.A1(net28),
    .A2(_0616_),
    .ZN(_1137_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _2999_ (.A1(\core.checked_bytes[24] ),
    .A2(net27),
    .A3(_0616_),
    .ZN(_1138_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3000_ (.A1(\core.checked_bytes[24] ),
    .A2(_1137_),
    .Z(_1139_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3001_ (.A1(_1100_),
    .A2(_1139_),
    .B(net13),
    .ZN(_0051_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3002_ (.A1(_0590_),
    .A2(_0618_),
    .ZN(_1140_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3003_ (.A1(\core.checked_bytes[25] ),
    .A2(_1138_),
    .Z(_1141_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3004_ (.A1(_1100_),
    .A2(_1141_),
    .B(net13),
    .ZN(_0052_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3005_ (.A1(\core.checked_bytes[26] ),
    .A2(_1140_),
    .ZN(_1142_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3006_ (.A1(_1100_),
    .A2(_1142_),
    .B(net13),
    .ZN(_0053_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3007_ (.A1(_0587_),
    .A2(_0619_),
    .ZN(_1143_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3008_ (.A1(\core.checked_bytes[27] ),
    .A2(_1143_),
    .ZN(_1144_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _3009_ (.A1(\core.checked_bytes[27] ),
    .A2(_0548_),
    .B1(_1093_),
    .B2(_1144_),
    .ZN(_1145_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3010_ (.A1(net15),
    .A2(_1145_),
    .ZN(_0054_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3011_ (.A1(net28),
    .A2(_0620_),
    .B(\core.checked_bytes[28] ),
    .ZN(_1146_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3012_ (.A1(_0936_),
    .A2(_1146_),
    .Z(_1147_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3013_ (.A1(_1100_),
    .A2(_1147_),
    .B(net13),
    .ZN(_0055_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _3014_ (.A1(_0590_),
    .A2(_0624_),
    .B1(_0936_),
    .B2(\core.checked_bytes[29] ),
    .ZN(_1148_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3015_ (.A1(_1100_),
    .A2(_1148_),
    .B(net13),
    .ZN(_0056_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3016_ (.A1(_0590_),
    .A2(_0624_),
    .B(_2013_),
    .ZN(_1149_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3017_ (.A1(\core.checked_bytes[31] ),
    .A2(_1099_),
    .B(_1149_),
    .ZN(_1150_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3018_ (.A1(_0935_),
    .A2(_1150_),
    .ZN(_0058_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3019_ (.A1(_2014_),
    .A2(_1099_),
    .B(_0933_),
    .ZN(_0059_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3020_ (.A1(\core.error_bytes[31] ),
    .A2(_1076_),
    .B(_1001_),
    .ZN(_1151_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3021_ (.A1(net7),
    .A2(_1077_),
    .ZN(_1152_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3022_ (.A1(\core.error_bytes[0] ),
    .A2(_1151_),
    .B(_0934_),
    .ZN(_1153_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3023_ (.A1(\core.error_bytes[0] ),
    .A2(_1151_),
    .B(_1153_),
    .ZN(_0100_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3024_ (.A1(\core.error_bytes[0] ),
    .A2(_1151_),
    .B(\core.error_bytes[1] ),
    .ZN(_1154_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3025_ (.A1(\core.error_bytes[0] ),
    .A2(\core.error_bytes[1] ),
    .A3(_1151_),
    .Z(_1155_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3026_ (.A1(net13),
    .A2(_1154_),
    .A3(_1155_),
    .ZN(_0111_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3027_ (.A1(\core.error_bytes[2] ),
    .A2(_1155_),
    .ZN(_1156_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3028_ (.A1(\core.error_bytes[2] ),
    .A2(\core.error_bytes[0] ),
    .A3(\core.error_bytes[1] ),
    .A4(_1151_),
    .Z(_1157_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3029_ (.A1(net13),
    .A2(_1156_),
    .A3(_1157_),
    .ZN(_0122_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3030_ (.A1(\core.error_bytes[3] ),
    .A2(_1157_),
    .B(_0934_),
    .ZN(_1158_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3031_ (.A1(\core.error_bytes[3] ),
    .A2(_1157_),
    .B(_1158_),
    .ZN(_0125_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3032_ (.A1(\core.error_bytes[3] ),
    .A2(_1157_),
    .B(\core.error_bytes[4] ),
    .ZN(_1159_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or3_1 _3033_ (.A1(_1001_),
    .A2(_1005_),
    .A3(_1007_),
    .Z(_1160_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3034_ (.A1(_1006_),
    .A2(_1157_),
    .B(_1159_),
    .C(net13),
    .ZN(_0126_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3035_ (.A1(_1008_),
    .A2(_1151_),
    .B1(_1160_),
    .B2(_0375_),
    .C(net13),
    .ZN(_0127_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3036_ (.A1(\core.error_bytes[6] ),
    .A2(_1001_),
    .ZN(_1161_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3037_ (.A1(\core.error_bytes[6] ),
    .A2(_1008_),
    .ZN(_1162_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3038_ (.A1(_1009_),
    .A2(_1077_),
    .B(_1162_),
    .ZN(_1163_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3039_ (.A1(net126),
    .A2(_0996_),
    .A3(_1163_),
    .ZN(_1164_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3040_ (.A1(_1161_),
    .A2(_1164_),
    .B(net13),
    .ZN(_0128_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3041_ (.A1(net27),
    .A2(_0900_),
    .A3(_1009_),
    .A4(_1077_),
    .ZN(_1165_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3042_ (.A1(\core.error_bytes[7] ),
    .A2(_1165_),
    .ZN(_1166_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3043_ (.A1(\core.error_bytes[7] ),
    .A2(_0590_),
    .ZN(_1167_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3044_ (.A1(_0900_),
    .A2(_1009_),
    .A3(_1167_),
    .ZN(_1168_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3045_ (.A1(_1166_),
    .A2(_1168_),
    .B(net13),
    .ZN(_0129_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3046_ (.A1(\core.error_bytes[7] ),
    .A2(net6),
    .A3(_1009_),
    .ZN(_1169_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3047_ (.A1(_1047_),
    .A2(_1151_),
    .Z(_1170_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3048_ (.A1(_0374_),
    .A2(_1169_),
    .B(_1170_),
    .C(net11),
    .ZN(_0130_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3049_ (.A1(\core.error_bytes[9] ),
    .A2(_1170_),
    .Z(_1171_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3050_ (.A1(net6),
    .A2(_1047_),
    .B(\core.error_bytes[9] ),
    .ZN(_1172_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3051_ (.A1(net11),
    .A2(_1171_),
    .A3(_1172_),
    .ZN(_0131_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3052_ (.A1(\core.error_bytes[10] ),
    .A2(_1171_),
    .ZN(_1173_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3053_ (.A1(\core.bus_wr ),
    .A2(_0925_),
    .B1(_1171_),
    .B2(\core.error_bytes[10] ),
    .C(_1173_),
    .ZN(_0101_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3054_ (.A1(_0373_),
    .A2(_1048_),
    .ZN(_1174_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3055_ (.A1(_1066_),
    .A2(_1174_),
    .ZN(_1175_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3056_ (.A1(net6),
    .A2(_1077_),
    .A3(_1175_),
    .Z(_1176_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3057_ (.A1(_0373_),
    .A2(_1001_),
    .B(_1176_),
    .C(net11),
    .ZN(_0102_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3058_ (.A1(_1067_),
    .A2(_1151_),
    .B(\core.error_bytes[12] ),
    .ZN(_1177_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3059_ (.A1(\core.error_bytes[12] ),
    .A2(_1067_),
    .A3(_1151_),
    .Z(_1178_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3060_ (.A1(net11),
    .A2(_1177_),
    .A3(_1178_),
    .ZN(_0103_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3061_ (.A1(\core.error_bytes[13] ),
    .A2(_1178_),
    .Z(_1179_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3062_ (.A1(\core.error_bytes[13] ),
    .A2(_1178_),
    .B(_0934_),
    .ZN(_1180_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3063_ (.A1(_1179_),
    .A2(_1180_),
    .ZN(_0104_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3064_ (.A1(\core.error_bytes[14] ),
    .A2(_1179_),
    .B(_0934_),
    .ZN(_1181_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3065_ (.A1(\core.error_bytes[14] ),
    .A2(_1179_),
    .B(_1181_),
    .ZN(_0105_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3066_ (.A1(\core.error_bytes[15] ),
    .A2(_1068_),
    .ZN(_1182_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3067_ (.A1(_1069_),
    .A2(_1077_),
    .B(_1182_),
    .C(_0902_),
    .ZN(_1183_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3068_ (.A1(\core.error_bytes[15] ),
    .A2(_1001_),
    .B1(_1183_),
    .B2(net124),
    .ZN(_1184_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3069_ (.A1(net13),
    .A2(_1184_),
    .ZN(_0106_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3070_ (.A1(net6),
    .A2(_1050_),
    .B(\core.error_bytes[16] ),
    .ZN(_1185_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3071_ (.A1(\core.error_bytes[16] ),
    .A2(net6),
    .A3(_1069_),
    .A4(_1077_),
    .Z(_1186_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3072_ (.A1(net11),
    .A2(_1185_),
    .A3(_1186_),
    .ZN(_0107_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3073_ (.A1(\core.error_bytes[17] ),
    .A2(_1186_),
    .Z(_1187_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3074_ (.A1(\core.error_bytes[17] ),
    .A2(_1186_),
    .B(_0934_),
    .ZN(_1188_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3075_ (.A1(_1187_),
    .A2(_1188_),
    .ZN(_0108_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3076_ (.A1(\core.error_bytes[18] ),
    .A2(_1187_),
    .B(_0934_),
    .ZN(_1189_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3077_ (.A1(\core.error_bytes[18] ),
    .A2(_1187_),
    .B(_1189_),
    .ZN(_0109_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3078_ (.A1(\core.error_bytes[19] ),
    .A2(_1012_),
    .ZN(_1190_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3079_ (.A1(net6),
    .A2(_1077_),
    .A3(_1190_),
    .ZN(_1191_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3080_ (.A1(\core.error_bytes[19] ),
    .A2(net6),
    .B(_1191_),
    .ZN(_1192_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3081_ (.A1(net11),
    .A2(_1192_),
    .ZN(_0110_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3082_ (.A1(_1051_),
    .A2(_1151_),
    .B(\core.error_bytes[20] ),
    .ZN(_1193_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3083_ (.A1(_1052_),
    .A2(_1152_),
    .B(_0934_),
    .ZN(_1194_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3084_ (.A1(_1193_),
    .A2(_1194_),
    .ZN(_0112_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3085_ (.A1(\core.error_bytes[21] ),
    .A2(_1070_),
    .Z(_1195_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3086_ (.A1(_1077_),
    .A2(_1195_),
    .B(_0902_),
    .ZN(_1196_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3087_ (.A1(\core.error_bytes[21] ),
    .A2(_0902_),
    .B(_1196_),
    .C(_0549_),
    .ZN(_1197_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3088_ (.A1(_0371_),
    .A2(_0549_),
    .B(net13),
    .C(_1197_),
    .ZN(_0113_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3089_ (.A1(\core.error_bytes[22] ),
    .A2(_1013_),
    .Z(_1198_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3090_ (.A1(net6),
    .A2(_1077_),
    .A3(_1198_),
    .Z(_1199_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3091_ (.A1(_0370_),
    .A2(_1001_),
    .B(_1199_),
    .C(net13),
    .ZN(_0114_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3092_ (.A1(_0369_),
    .A2(_1071_),
    .Z(_1200_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3093_ (.A1(net7),
    .A2(_1077_),
    .A3(_1200_),
    .Z(_1201_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3094_ (.A1(_0369_),
    .A2(_1001_),
    .B(_1201_),
    .C(net13),
    .ZN(_0115_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3095_ (.A1(_1053_),
    .A2(_1151_),
    .B(\core.error_bytes[24] ),
    .ZN(_1202_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3096_ (.A1(_1054_),
    .A2(_1152_),
    .ZN(_1203_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3097_ (.A1(net13),
    .A2(_1202_),
    .A3(_1203_),
    .ZN(_0116_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3098_ (.A1(\core.error_bytes[25] ),
    .A2(_1054_),
    .Z(_1204_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3099_ (.A1(net7),
    .A2(_1077_),
    .A3(_1204_),
    .ZN(_1205_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3100_ (.A1(\core.error_bytes[25] ),
    .A2(net7),
    .B(_1205_),
    .ZN(_1206_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3101_ (.A1(net13),
    .A2(_1206_),
    .ZN(_0117_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3102_ (.A1(_1072_),
    .A2(_1151_),
    .B(\core.error_bytes[26] ),
    .ZN(_1207_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3103_ (.A1(_1073_),
    .A2(_1151_),
    .B(_1207_),
    .C(net13),
    .ZN(_0118_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3104_ (.A1(\core.error_bytes[27] ),
    .A2(_1073_),
    .ZN(_1208_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3105_ (.A1(net7),
    .A2(_1077_),
    .A3(_1208_),
    .ZN(_1209_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3106_ (.A1(\core.error_bytes[27] ),
    .A2(net7),
    .B(_1209_),
    .ZN(_1210_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3107_ (.A1(net13),
    .A2(_1210_),
    .ZN(_0119_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3108_ (.A1(\core.error_bytes[28] ),
    .A2(_1074_),
    .Z(_1211_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3109_ (.A1(_0368_),
    .A2(_1001_),
    .B1(_1151_),
    .B2(_1211_),
    .C(net13),
    .ZN(_0120_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3110_ (.A1(\core.error_bytes[29] ),
    .A2(_1075_),
    .ZN(_1212_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3111_ (.A1(_1077_),
    .A2(_1212_),
    .B(_0902_),
    .ZN(_1213_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3112_ (.A1(\core.error_bytes[29] ),
    .A2(_0902_),
    .B(_1213_),
    .C(_0549_),
    .ZN(_1214_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3113_ (.A1(\core.error_bytes[29] ),
    .A2(net124),
    .B(net10),
    .ZN(_1215_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3114_ (.A1(_1214_),
    .A2(_1215_),
    .ZN(_0121_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3115_ (.A1(\core.error_bytes[29] ),
    .A2(net124),
    .A3(_0901_),
    .A4(_1075_),
    .Z(_1216_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3116_ (.A1(_0901_),
    .A2(_1076_),
    .ZN(_1217_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3117_ (.A1(\core.error_bytes[31] ),
    .A2(_1217_),
    .ZN(_1218_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3118_ (.A1(\core.error_bytes[30] ),
    .A2(_1216_),
    .B(net10),
    .ZN(_1219_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3119_ (.A1(net124),
    .A2(_1218_),
    .B(_1219_),
    .ZN(_0123_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3120_ (.A1(net7),
    .A2(_1076_),
    .B(\core.error_bytes[31] ),
    .ZN(_1220_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3121_ (.A1(net13),
    .A2(_1220_),
    .ZN(_0124_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3122_ (.A1(_1001_),
    .A2(_1046_),
    .ZN(_1221_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3123_ (.A1(_0388_),
    .A2(_1001_),
    .B1(_1028_),
    .B2(net108),
    .C(net13),
    .ZN(_0068_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3124_ (.A1(\core.error_bits[0] ),
    .A2(_0896_),
    .B(_1027_),
    .ZN(_1222_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3125_ (.A1(_1060_),
    .A2(_1222_),
    .Z(_1223_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3126_ (.A1(_0387_),
    .A2(_1001_),
    .B1(net108),
    .B2(_1223_),
    .C(net13),
    .ZN(_0079_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3127_ (.A1(_1022_),
    .A2(_1061_),
    .Z(_1224_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3128_ (.A1(_0386_),
    .A2(_1001_),
    .B1(net109),
    .B2(_1224_),
    .C(net13),
    .ZN(_0090_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3129_ (.A1(_1015_),
    .A2(_1062_),
    .ZN(_1225_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3130_ (.A1(_1024_),
    .A2(_1225_),
    .ZN(_1226_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3131_ (.A1(_0385_),
    .A2(_1001_),
    .B1(net109),
    .B2(_1226_),
    .C(net13),
    .ZN(_0093_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3132_ (.A1(_0996_),
    .A2(_1065_),
    .B(_0547_),
    .ZN(_1227_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3133_ (.A1(_0996_),
    .A2(_1063_),
    .ZN(_1228_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3134_ (.A1(\core.error_bits[4] ),
    .A2(_1228_),
    .Z(_1229_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3135_ (.A1(\core.error_bits[4] ),
    .A2(net126),
    .B(net10),
    .ZN(_1230_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3136_ (.A1(_1227_),
    .A2(_1229_),
    .B(_1230_),
    .ZN(_0094_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3137_ (.A1(\core.error_bits[4] ),
    .A2(net8),
    .Z(_1231_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3138_ (.A1(_1063_),
    .A2(_1231_),
    .B(\core.error_bits[5] ),
    .ZN(_1232_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3139_ (.A1(_1041_),
    .A2(_1063_),
    .Z(_1233_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3140_ (.A1(net109),
    .A2(_1233_),
    .B(_1232_),
    .C(net12),
    .ZN(_0095_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3141_ (.A1(\core.error_bits[6] ),
    .A2(_1233_),
    .Z(_1234_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3142_ (.A1(net8),
    .A2(_1233_),
    .B(\core.error_bits[6] ),
    .ZN(_1235_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3143_ (.A1(net109),
    .A2(_1234_),
    .B(_1235_),
    .C(net12),
    .ZN(_0096_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3144_ (.A1(_0384_),
    .A2(_1234_),
    .Z(_1236_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3145_ (.A1(_0384_),
    .A2(_1001_),
    .B1(net109),
    .B2(_1236_),
    .C(net12),
    .ZN(_0097_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3146_ (.A1(_0996_),
    .A2(_1040_),
    .A3(_1233_),
    .ZN(_1237_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3147_ (.A1(\core.error_bits[8] ),
    .A2(_1040_),
    .A3(_1041_),
    .A4(_1063_),
    .Z(_1238_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3148_ (.A1(\core.error_bits[8] ),
    .A2(_1237_),
    .Z(_1239_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3149_ (.A1(\core.error_bits[8] ),
    .A2(net125),
    .B(net10),
    .ZN(_1240_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3150_ (.A1(_1227_),
    .A2(_1239_),
    .B(_1240_),
    .ZN(_0098_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3151_ (.A1(\core.error_bits[9] ),
    .A2(_1238_),
    .Z(_1241_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3152_ (.A1(net8),
    .A2(_1238_),
    .B(\core.error_bits[9] ),
    .ZN(_1242_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3153_ (.A1(net109),
    .A2(_1241_),
    .B(_1242_),
    .C(net12),
    .ZN(_0099_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3154_ (.A1(_0383_),
    .A2(_1241_),
    .Z(_1243_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3155_ (.A1(_0383_),
    .A2(_1001_),
    .B1(net109),
    .B2(_1243_),
    .C(net12),
    .ZN(_0069_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3156_ (.A1(\core.error_bits[10] ),
    .A2(_0901_),
    .A3(_1241_),
    .ZN(_1244_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3157_ (.A1(_0901_),
    .A2(_1065_),
    .B(_0549_),
    .ZN(_1245_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3158_ (.A1(\core.error_bits[11] ),
    .A2(_1244_),
    .Z(_1246_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3159_ (.A1(\core.error_bits[11] ),
    .A2(net124),
    .B(net10),
    .ZN(_1247_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3160_ (.A1(_1245_),
    .A2(_1246_),
    .B(_1247_),
    .ZN(_0070_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3161_ (.A1(_0996_),
    .A2(_1038_),
    .A3(_1040_),
    .A4(_1233_),
    .ZN(_1248_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3162_ (.A1(_1039_),
    .A2(_1040_),
    .A3(_1041_),
    .A4(_1063_),
    .Z(_1249_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3163_ (.A1(\core.error_bits[12] ),
    .A2(_1248_),
    .Z(_1250_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3164_ (.A1(\core.error_bits[12] ),
    .A2(net125),
    .B(net10),
    .ZN(_1251_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3165_ (.A1(_1227_),
    .A2(_1250_),
    .B(_1251_),
    .ZN(_0071_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3166_ (.A1(_0382_),
    .A2(_1249_),
    .Z(_1252_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3167_ (.A1(_0382_),
    .A2(_1001_),
    .B1(net108),
    .B2(_1252_),
    .C(net12),
    .ZN(_0072_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3168_ (.A1(\core.error_bits[13] ),
    .A2(_0996_),
    .A3(_1249_),
    .ZN(_1253_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3169_ (.A1(\core.error_bits[14] ),
    .A2(_1253_),
    .Z(_1254_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3170_ (.A1(\core.error_bits[14] ),
    .A2(net125),
    .B(net10),
    .ZN(_1255_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3171_ (.A1(_1227_),
    .A2(_1254_),
    .B(_1255_),
    .ZN(_0073_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3172_ (.A1(\core.error_bits[15] ),
    .A2(net8),
    .B(net10),
    .ZN(_1256_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3173_ (.A1(\core.error_bits[14] ),
    .A2(\core.error_bits[13] ),
    .A3(_1249_),
    .ZN(_1257_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3174_ (.A1(\core.error_bits[15] ),
    .A2(_1257_),
    .Z(_1258_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3175_ (.A1(net108),
    .A2(_1258_),
    .B(_1256_),
    .ZN(_0074_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3176_ (.A1(_1036_),
    .A2(_1249_),
    .B(\core.error_bits[16] ),
    .ZN(_1259_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3177_ (.A1(\core.error_bits[16] ),
    .A2(_1036_),
    .A3(_1249_),
    .Z(_1260_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3178_ (.A1(_1259_),
    .A2(_1260_),
    .Z(_1261_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3179_ (.A1(_0381_),
    .A2(_1001_),
    .B1(net108),
    .B2(_1261_),
    .C(net12),
    .ZN(_0075_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3180_ (.A1(\core.error_bits[17] ),
    .A2(net110),
    .A3(_1260_),
    .ZN(_1262_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3181_ (.A1(_0996_),
    .A2(_1260_),
    .ZN(_1263_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3182_ (.A1(\core.error_bits[17] ),
    .A2(_1263_),
    .Z(_1264_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3183_ (.A1(\core.error_bits[17] ),
    .A2(net125),
    .B(net10),
    .ZN(_1265_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3184_ (.A1(_1227_),
    .A2(_1264_),
    .B(_1265_),
    .ZN(_0076_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3185_ (.A1(\core.error_bits[18] ),
    .A2(_1262_),
    .Z(_1266_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3186_ (.A1(\core.error_bits[18] ),
    .A2(net124),
    .B(net10),
    .ZN(_1267_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3187_ (.A1(_1245_),
    .A2(_1266_),
    .B(_1267_),
    .ZN(_0077_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3188_ (.A1(\core.error_bits[16] ),
    .A2(_1032_),
    .A3(_1036_),
    .A4(_1249_),
    .Z(_1268_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3189_ (.A1(\core.error_bits[18] ),
    .A2(\core.error_bits[17] ),
    .A3(net8),
    .A4(_1260_),
    .Z(_1269_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3190_ (.A1(\core.error_bits[19] ),
    .A2(_1269_),
    .B(net10),
    .ZN(_1270_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3191_ (.A1(net108),
    .A2(_1268_),
    .B(_1270_),
    .ZN(_0078_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3192_ (.A1(\core.error_bits[20] ),
    .A2(_1268_),
    .ZN(_1271_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3193_ (.A1(_0380_),
    .A2(_1268_),
    .Z(_1272_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3194_ (.A1(_0380_),
    .A2(_1001_),
    .B1(net108),
    .B2(_1272_),
    .C(net12),
    .ZN(_0080_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3195_ (.A1(\core.error_bits[21] ),
    .A2(_1271_),
    .Z(_1273_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3196_ (.A1(_0379_),
    .A2(_1001_),
    .B1(net108),
    .B2(_1273_),
    .C(net12),
    .ZN(_0081_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3197_ (.A1(\core.error_bits[21] ),
    .A2(\core.error_bits[20] ),
    .A3(_0996_),
    .A4(_1268_),
    .ZN(_1274_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3198_ (.A1(\core.error_bits[22] ),
    .A2(_1274_),
    .Z(_1275_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3199_ (.A1(\core.error_bits[22] ),
    .A2(net125),
    .B(net10),
    .ZN(_1276_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3200_ (.A1(_1227_),
    .A2(_1275_),
    .B(_1276_),
    .ZN(_0082_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3201_ (.A1(\core.error_bits[22] ),
    .A2(net110),
    .Z(_1277_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3202_ (.A1(\core.error_bits[21] ),
    .A2(\core.error_bits[20] ),
    .A3(_1268_),
    .A4(_1277_),
    .ZN(_1278_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3203_ (.A1(\core.error_bits[23] ),
    .A2(_1278_),
    .Z(_1279_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3204_ (.A1(\core.error_bits[23] ),
    .A2(net124),
    .B(net10),
    .ZN(_1280_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3205_ (.A1(_1245_),
    .A2(_1279_),
    .B(_1280_),
    .ZN(_0083_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3206_ (.A1(_1034_),
    .A2(_1036_),
    .A3(_1249_),
    .ZN(_1281_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3207_ (.A1(\core.error_bits[24] ),
    .A2(_1034_),
    .A3(_1036_),
    .A4(_1249_),
    .Z(_1282_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3208_ (.A1(\core.error_bits[24] ),
    .A2(_1281_),
    .Z(_1283_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3209_ (.A1(_0378_),
    .A2(_1001_),
    .B1(net108),
    .B2(_1283_),
    .C(net12),
    .ZN(_0084_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3210_ (.A1(_0996_),
    .A2(_1282_),
    .ZN(_1284_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3211_ (.A1(\core.error_bits[25] ),
    .A2(_0996_),
    .A3(_1282_),
    .ZN(_1285_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3212_ (.A1(\core.error_bits[25] ),
    .A2(_1284_),
    .Z(_1286_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3213_ (.A1(\core.error_bits[25] ),
    .A2(net125),
    .B(net10),
    .ZN(_1287_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3214_ (.A1(_1227_),
    .A2(_1286_),
    .B(_1287_),
    .ZN(_0085_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3215_ (.A1(\core.error_bits[26] ),
    .A2(_1285_),
    .Z(_1288_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3216_ (.A1(\core.error_bits[26] ),
    .A2(net125),
    .B(net10),
    .ZN(_1289_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3217_ (.A1(_1227_),
    .A2(_1288_),
    .B(_1289_),
    .ZN(_0086_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3218_ (.A1(\core.error_bits[26] ),
    .A2(\core.error_bits[25] ),
    .A3(net110),
    .A4(_1282_),
    .ZN(_1290_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3219_ (.A1(\core.error_bits[27] ),
    .A2(_1290_),
    .Z(_1291_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3220_ (.A1(\core.error_bits[27] ),
    .A2(net124),
    .B(net10),
    .ZN(_1292_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3221_ (.A1(_1245_),
    .A2(_1291_),
    .B(_1292_),
    .ZN(_0087_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3222_ (.A1(_1034_),
    .A2(_1036_),
    .A3(_1055_),
    .A4(_1249_),
    .ZN(_1293_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3223_ (.A1(\core.error_bits[28] ),
    .A2(_1293_),
    .Z(_1294_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3224_ (.A1(_0377_),
    .A2(_1001_),
    .B1(net109),
    .B2(_1294_),
    .C(net13),
    .ZN(_0088_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3225_ (.A1(_0377_),
    .A2(_0997_),
    .A3(_1293_),
    .ZN(_1295_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3226_ (.A1(\core.error_bits[29] ),
    .A2(_1295_),
    .ZN(_1296_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3227_ (.A1(\core.error_bits[29] ),
    .A2(net126),
    .B(net10),
    .ZN(_1297_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3228_ (.A1(_1227_),
    .A2(_1296_),
    .B(_1297_),
    .ZN(_0089_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3229_ (.A1(\core.error_bits[30] ),
    .A2(net8),
    .B(net10),
    .ZN(_1298_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3230_ (.A1(_1042_),
    .A2(_1293_),
    .ZN(_1299_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3231_ (.A1(_0376_),
    .A2(_1299_),
    .Z(_1300_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3232_ (.A1(net108),
    .A2(_1300_),
    .B(_1298_),
    .ZN(_0091_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3233_ (.A1(\core.error_bits[31] ),
    .A2(_1000_),
    .B(net10),
    .ZN(_1301_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or4_1 _3234_ (.A1(\core.error_bits[31] ),
    .A2(_0376_),
    .A3(_1042_),
    .A4(_1293_),
    .Z(_1302_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3235_ (.A1(_0376_),
    .A2(_1042_),
    .A3(_1293_),
    .B(\core.error_bits[31] ),
    .ZN(_1303_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3236_ (.A1(net109),
    .A2(_1302_),
    .A3(_1303_),
    .Z(_1304_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3237_ (.A1(_1301_),
    .A2(_1304_),
    .ZN(_0092_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3238_ (.A1(\core.framing_errors[0] ),
    .A2(net123),
    .Z(_1305_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3239_ (.A1(\core.framing_errors[29] ),
    .A2(\core.framing_errors[31] ),
    .A3(\core.framing_errors[30] ),
    .A4(_0984_),
    .ZN(_1306_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3240_ (.A1(_1305_),
    .A2(_1306_),
    .B(net12),
    .ZN(_0133_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3241_ (.A1(net123),
    .A2(_0954_),
    .ZN(_1307_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3242_ (.A1(_0938_),
    .A2(_1306_),
    .ZN(_1308_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3243_ (.A1(\core.framing_errors[0] ),
    .A2(_1307_),
    .B(\core.framing_errors[1] ),
    .ZN(_1309_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3244_ (.A1(\core.framing_errors[0] ),
    .A2(\core.framing_errors[1] ),
    .A3(_0938_),
    .Z(_1310_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3245_ (.A1(_1306_),
    .A2(_1310_),
    .B(_1309_),
    .C(net12),
    .ZN(_0144_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _3246_ (.A1(_0942_),
    .A2(_1308_),
    .B1(_1310_),
    .B2(\core.framing_errors[2] ),
    .ZN(_1311_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3247_ (.A1(net12),
    .A2(_1311_),
    .ZN(_0155_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3248_ (.A1(\core.framing_errors[2] ),
    .A2(_1310_),
    .ZN(_1312_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3249_ (.A1(_0361_),
    .A2(_1312_),
    .ZN(_1313_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3250_ (.A1(_0361_),
    .A2(_0954_),
    .A3(_1312_),
    .ZN(_1314_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3251_ (.A1(_0361_),
    .A2(_1312_),
    .B(_1314_),
    .C(net12),
    .ZN(_0158_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3252_ (.A1(\core.framing_errors[4] ),
    .A2(_1313_),
    .B(net10),
    .ZN(_1315_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3253_ (.A1(\core.framing_errors[4] ),
    .A2(_1314_),
    .B(_1315_),
    .ZN(_0159_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3254_ (.A1(net123),
    .A2(_0944_),
    .ZN(_1316_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3255_ (.A1(_0944_),
    .A2(_1308_),
    .ZN(_1317_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3256_ (.A1(\core.framing_errors[4] ),
    .A2(_1313_),
    .B(\core.framing_errors[5] ),
    .ZN(_1318_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3257_ (.A1(net12),
    .A2(_1317_),
    .A3(_1318_),
    .ZN(_0160_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3258_ (.A1(\core.framing_errors[6] ),
    .A2(_1316_),
    .Z(_1319_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3259_ (.A1(_1306_),
    .A2(_1319_),
    .Z(_1320_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3260_ (.A1(\core.framing_errors[6] ),
    .A2(_1316_),
    .B(net10),
    .ZN(_1321_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3261_ (.A1(_1320_),
    .A2(_1321_),
    .ZN(_0161_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3262_ (.A1(\core.framing_errors[7] ),
    .A2(_1319_),
    .Z(_1322_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3263_ (.A1(\core.framing_errors[7] ),
    .A2(_1319_),
    .B(net10),
    .ZN(_1323_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3264_ (.A1(_1306_),
    .A2(_1322_),
    .B(_1323_),
    .ZN(_0162_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3265_ (.A1(\core.framing_errors[7] ),
    .A2(\core.framing_errors[8] ),
    .A3(_1320_),
    .Z(_1324_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3266_ (.A1(\core.framing_errors[8] ),
    .A2(_1322_),
    .B(net10),
    .ZN(_1325_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3267_ (.A1(_1324_),
    .A2(_1325_),
    .ZN(_0163_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3268_ (.A1(\core.framing_errors[9] ),
    .A2(_1324_),
    .Z(_1326_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3269_ (.A1(\core.framing_errors[8] ),
    .A2(_1322_),
    .B(\core.framing_errors[9] ),
    .ZN(_1327_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3270_ (.A1(net12),
    .A2(_1326_),
    .A3(_1327_),
    .ZN(_0164_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3271_ (.A1(\core.framing_errors[10] ),
    .A2(_1326_),
    .ZN(_1328_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3272_ (.A1(\core.framing_errors[10] ),
    .A2(_1326_),
    .Z(_1329_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3273_ (.A1(net12),
    .A2(_1328_),
    .A3(_1329_),
    .ZN(_0134_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3274_ (.A1(\core.framing_errors[11] ),
    .A2(_1329_),
    .Z(_1330_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3275_ (.A1(\core.framing_errors[11] ),
    .A2(_1329_),
    .B(net10),
    .ZN(_1331_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3276_ (.A1(_1330_),
    .A2(_1331_),
    .ZN(_0135_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3277_ (.A1(\core.framing_errors[12] ),
    .A2(_1330_),
    .ZN(_1332_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3278_ (.A1(_0941_),
    .A2(_1317_),
    .Z(_1333_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3279_ (.A1(net12),
    .A2(_1332_),
    .A3(_1333_),
    .ZN(_0136_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3280_ (.A1(\core.framing_errors[13] ),
    .A2(_1333_),
    .ZN(_1334_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3281_ (.A1(\core.framing_errors[13] ),
    .A2(_0976_),
    .A3(_1307_),
    .Z(_1335_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3282_ (.A1(net12),
    .A2(_1334_),
    .A3(_1335_),
    .ZN(_0137_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3283_ (.A1(\core.framing_errors[14] ),
    .A2(_1335_),
    .ZN(_1336_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3284_ (.A1(_0937_),
    .A2(_0977_),
    .ZN(_1337_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3285_ (.A1(_0937_),
    .A2(_0954_),
    .A3(_0977_),
    .ZN(_1338_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3286_ (.A1(net12),
    .A2(_1336_),
    .A3(_1338_),
    .ZN(_0138_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3287_ (.A1(\core.framing_errors[15] ),
    .A2(_1337_),
    .B(net10),
    .ZN(_1339_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3288_ (.A1(\core.framing_errors[15] ),
    .A2(_1338_),
    .B(_1339_),
    .ZN(_0139_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3289_ (.A1(\core.framing_errors[15] ),
    .A2(_1337_),
    .B(\core.framing_errors[16] ),
    .ZN(_1340_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3290_ (.A1(\core.framing_errors[16] ),
    .A2(\core.framing_errors[15] ),
    .A3(_1338_),
    .Z(_1341_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3291_ (.A1(net12),
    .A2(_1340_),
    .A3(_1341_),
    .ZN(_0140_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3292_ (.A1(\core.framing_errors[17] ),
    .A2(_1341_),
    .ZN(_1342_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3293_ (.A1(\core.framing_errors[17] ),
    .A2(_1341_),
    .B(_1342_),
    .C(net12),
    .ZN(_0141_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3294_ (.A1(\core.framing_errors[17] ),
    .A2(_1341_),
    .B(\core.framing_errors[18] ),
    .ZN(_1343_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3295_ (.A1(_0978_),
    .A2(_1307_),
    .B(_1343_),
    .C(net12),
    .ZN(_0142_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3296_ (.A1(_0938_),
    .A2(_0978_),
    .B(\core.framing_errors[19] ),
    .ZN(_1344_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3297_ (.A1(\core.framing_errors[19] ),
    .A2(_0978_),
    .A3(_1307_),
    .Z(_1345_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3298_ (.A1(net12),
    .A2(_1344_),
    .A3(_1345_),
    .ZN(_0143_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3299_ (.A1(\core.framing_errors[20] ),
    .A2(_1345_),
    .B(_0934_),
    .ZN(_1346_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3300_ (.A1(_0979_),
    .A2(_1307_),
    .B(_1346_),
    .ZN(_0145_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3301_ (.A1(_0353_),
    .A2(_0949_),
    .Z(_1347_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3302_ (.A1(_0353_),
    .A2(_0937_),
    .B1(_1307_),
    .B2(_1347_),
    .C(net12),
    .ZN(_0146_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3303_ (.A1(\core.framing_errors[21] ),
    .A2(_0938_),
    .A3(_0979_),
    .Z(_1348_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3304_ (.A1(\core.framing_errors[22] ),
    .A2(_1348_),
    .ZN(_1349_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3305_ (.A1(_0987_),
    .A2(_1349_),
    .B(net12),
    .ZN(_0147_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3306_ (.A1(\core.framing_errors[22] ),
    .A2(_1348_),
    .B(\core.framing_errors[23] ),
    .ZN(_1350_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3307_ (.A1(_0980_),
    .A2(_1308_),
    .ZN(_1351_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3308_ (.A1(net12),
    .A2(_1350_),
    .A3(_1351_),
    .ZN(_0148_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3309_ (.A1(\core.framing_errors[24] ),
    .A2(_1351_),
    .B(net10),
    .ZN(_1352_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3310_ (.A1(_0981_),
    .A2(_1307_),
    .B(_1352_),
    .ZN(_0149_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3311_ (.A1(_0354_),
    .A2(_0981_),
    .Z(_1353_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3312_ (.A1(_0354_),
    .A2(_0937_),
    .B1(_1307_),
    .B2(_1353_),
    .C(net12),
    .ZN(_0150_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3313_ (.A1(_0357_),
    .A2(_0982_),
    .Z(_1354_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3314_ (.A1(_0357_),
    .A2(net123),
    .B1(_1307_),
    .B2(_1354_),
    .C(net12),
    .ZN(_0151_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3315_ (.A1(_0356_),
    .A2(_0951_),
    .Z(_1355_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3316_ (.A1(_0356_),
    .A2(net123),
    .B1(_1307_),
    .B2(_1355_),
    .C(net12),
    .ZN(_0152_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3317_ (.A1(\core.framing_errors[28] ),
    .A2(_0983_),
    .Z(_1356_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3318_ (.A1(_0359_),
    .A2(net123),
    .B1(_1307_),
    .B2(_1356_),
    .C(net12),
    .ZN(_0153_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3319_ (.A1(_0358_),
    .A2(_0984_),
    .Z(_1357_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3320_ (.A1(_0358_),
    .A2(net123),
    .B1(_1307_),
    .B2(_1357_),
    .C(net12),
    .ZN(_0154_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3321_ (.A1(\core.framing_errors[30] ),
    .A2(_0985_),
    .Z(_1358_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3322_ (.A1(_0987_),
    .A2(_1358_),
    .B(net12),
    .ZN(_0156_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3323_ (.A1(\core.framing_errors[31] ),
    .A2(_0986_),
    .ZN(_1359_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3324_ (.A1(net12),
    .A2(_1359_),
    .ZN(_0157_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3325_ (.A1(\core.overruns[31] ),
    .A2(\core.overruns[30] ),
    .A3(_0971_),
    .ZN(_1360_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3326_ (.A1(_0922_),
    .A2(_1360_),
    .Z(_1361_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3327_ (.A1(_0922_),
    .A2(_1360_),
    .ZN(_1362_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3328_ (.A1(\core.overruns[0] ),
    .A2(_1361_),
    .Z(_1363_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3329_ (.A1(\core.overruns[0] ),
    .A2(_0922_),
    .B(_0934_),
    .ZN(_1364_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3330_ (.A1(_1363_),
    .A2(_1364_),
    .ZN(_0172_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3331_ (.A1(\core.overruns[1] ),
    .A2(_1363_),
    .B(net11),
    .ZN(_1365_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3332_ (.A1(\core.overruns[1] ),
    .A2(_1363_),
    .B(_1365_),
    .ZN(_1366_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3333_ (.I(_1366_),
    .ZN(_0183_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3334_ (.A1(\core.overruns[1] ),
    .A2(_1363_),
    .B(\core.overruns[2] ),
    .ZN(_1367_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3335_ (.A1(\core.overruns[1] ),
    .A2(\core.overruns[2] ),
    .A3(_1363_),
    .Z(_1368_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3336_ (.A1(net11),
    .A2(_1367_),
    .A3(_1368_),
    .ZN(_0194_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3337_ (.A1(_0958_),
    .A2(_1361_),
    .Z(_1369_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3338_ (.A1(\core.overruns[3] ),
    .A2(_1368_),
    .B(_0934_),
    .ZN(_1370_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3339_ (.A1(_1369_),
    .A2(_1370_),
    .ZN(_0197_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3340_ (.A1(\core.overruns[4] ),
    .A2(_1369_),
    .B(net11),
    .ZN(_1371_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3341_ (.A1(\core.overruns[4] ),
    .A2(_1369_),
    .B(_1371_),
    .ZN(_1372_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3342_ (.I(_1372_),
    .ZN(_0198_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3343_ (.A1(\core.overruns[4] ),
    .A2(_1369_),
    .B(\core.overruns[5] ),
    .ZN(_1373_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3344_ (.A1(\core.overruns[5] ),
    .A2(\core.overruns[4] ),
    .A3(_1369_),
    .Z(_1374_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3345_ (.A1(net11),
    .A2(_1373_),
    .A3(_1374_),
    .ZN(_0199_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3346_ (.A1(\core.overruns[6] ),
    .A2(_1374_),
    .B(net11),
    .ZN(_1375_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3347_ (.A1(\core.overruns[6] ),
    .A2(_1374_),
    .B(_1375_),
    .ZN(_1376_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3348_ (.I(_1376_),
    .ZN(_0200_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3349_ (.A1(_0957_),
    .A2(_1369_),
    .B(\core.overruns[7] ),
    .ZN(_1377_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3350_ (.A1(\core.overruns[7] ),
    .A2(\core.overruns[6] ),
    .A3(_1374_),
    .Z(_1378_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3351_ (.A1(net11),
    .A2(_1377_),
    .A3(_1378_),
    .ZN(_0201_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3352_ (.A1(_0923_),
    .A2(_0959_),
    .ZN(_1379_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _3353_ (.A1(_0959_),
    .A2(_1362_),
    .B1(_1378_),
    .B2(\core.overruns[8] ),
    .ZN(_1380_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3354_ (.A1(net15),
    .A2(_1380_),
    .ZN(_0202_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3355_ (.A1(\core.overruns[9] ),
    .A2(_1379_),
    .ZN(_1381_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3356_ (.A1(\core.overruns[9] ),
    .A2(_1379_),
    .Z(_1382_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3357_ (.A1(_1360_),
    .A2(_1382_),
    .B(_1381_),
    .C(net11),
    .ZN(_0203_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3358_ (.A1(\core.overruns[10] ),
    .A2(_1382_),
    .ZN(_1383_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3359_ (.A1(_0965_),
    .A2(_1361_),
    .B(_1383_),
    .C(net15),
    .ZN(_0173_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3360_ (.A1(\core.overruns[10] ),
    .A2(_1382_),
    .B(\core.overruns[11] ),
    .ZN(_1384_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3361_ (.A1(\core.overruns[11] ),
    .A2(_0922_),
    .A3(_0965_),
    .Z(_1385_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3362_ (.A1(_0995_),
    .A2(_1385_),
    .B(_1384_),
    .C(net14),
    .ZN(_0174_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _3363_ (.A1(_0966_),
    .A2(_1362_),
    .B1(_1385_),
    .B2(\core.overruns[12] ),
    .ZN(_1386_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3364_ (.A1(net11),
    .A2(_1386_),
    .ZN(_0175_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3365_ (.A1(_0923_),
    .A2(_0966_),
    .ZN(_1387_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3366_ (.A1(\core.overruns[13] ),
    .A2(_1387_),
    .ZN(_1388_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3367_ (.A1(_0366_),
    .A2(_0966_),
    .A3(_1362_),
    .ZN(_1389_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3368_ (.A1(net11),
    .A2(_1388_),
    .A3(_1389_),
    .ZN(_0176_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3369_ (.A1(\core.overruns[13] ),
    .A2(_1387_),
    .B(\core.overruns[14] ),
    .ZN(_1390_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3370_ (.A1(\core.overruns[13] ),
    .A2(\core.overruns[12] ),
    .A3(\core.overruns[14] ),
    .A4(_1385_),
    .ZN(_1391_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3371_ (.A1(\core.overruns[31] ),
    .A2(_0994_),
    .B(_1391_),
    .ZN(_1392_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3372_ (.A1(net14),
    .A2(_1390_),
    .A3(_1392_),
    .ZN(_0177_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3373_ (.A1(_0968_),
    .A2(_1361_),
    .Z(_1393_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3374_ (.A1(_0367_),
    .A2(_1391_),
    .B(_1393_),
    .C(net11),
    .ZN(_0178_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3375_ (.A1(_0922_),
    .A2(_0968_),
    .B(\core.overruns[16] ),
    .ZN(_1394_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3376_ (.A1(\core.overruns[16] ),
    .A2(_1393_),
    .B(_1394_),
    .C(net11),
    .ZN(_0179_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3377_ (.A1(\core.overruns[16] ),
    .A2(_1393_),
    .B(\core.overruns[17] ),
    .ZN(_1395_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3378_ (.A1(_0969_),
    .A2(_1361_),
    .B(_1395_),
    .C(net11),
    .ZN(_0180_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3379_ (.A1(_0922_),
    .A2(_0969_),
    .Z(_1396_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3380_ (.A1(\core.overruns[18] ),
    .A2(_1396_),
    .Z(_1397_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3381_ (.A1(\core.overruns[18] ),
    .A2(_1396_),
    .ZN(_1398_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3382_ (.A1(_0973_),
    .A2(_1398_),
    .B(net11),
    .ZN(_0181_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3383_ (.A1(\core.overruns[19] ),
    .A2(_1397_),
    .ZN(_1399_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3384_ (.A1(\core.overruns[19] ),
    .A2(_1397_),
    .Z(_1400_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3385_ (.A1(_1360_),
    .A2(_1400_),
    .B(_1399_),
    .C(net11),
    .ZN(_0182_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3386_ (.A1(\core.overruns[20] ),
    .A2(_1400_),
    .ZN(_1401_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3387_ (.A1(\core.overruns[20] ),
    .A2(_1400_),
    .ZN(_1402_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3388_ (.A1(_0973_),
    .A2(_1402_),
    .B(net11),
    .ZN(_0184_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3389_ (.A1(\core.overruns[21] ),
    .A2(\core.overruns[20] ),
    .A3(_1400_),
    .ZN(_1403_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3390_ (.A1(\core.overruns[21] ),
    .A2(_1401_),
    .Z(_1404_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3391_ (.A1(_0973_),
    .A2(_1404_),
    .B(net11),
    .ZN(_0185_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3392_ (.A1(_0970_),
    .A2(_1362_),
    .ZN(_1405_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3393_ (.A1(_0362_),
    .A2(_1403_),
    .B(_1405_),
    .C(net11),
    .ZN(_0186_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3394_ (.A1(_0412_),
    .A2(_0921_),
    .A3(_0970_),
    .ZN(_1406_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3395_ (.A1(\core.overruns[23] ),
    .A2(_1406_),
    .ZN(_1407_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3396_ (.A1(\core.overruns[23] ),
    .A2(_1405_),
    .Z(_1408_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3397_ (.A1(net11),
    .A2(_1407_),
    .A3(_1408_),
    .ZN(_0187_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3398_ (.A1(\core.overruns[24] ),
    .A2(_1408_),
    .B(_0934_),
    .ZN(_1409_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3399_ (.A1(\core.overruns[24] ),
    .A2(_1408_),
    .B(_1409_),
    .ZN(_0188_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3400_ (.A1(\core.overruns[24] ),
    .A2(_1408_),
    .B(\core.overruns[25] ),
    .ZN(_1410_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3401_ (.A1(_0963_),
    .A2(_0970_),
    .A3(_1362_),
    .ZN(_1411_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3402_ (.A1(net11),
    .A2(_1410_),
    .A3(_1411_),
    .ZN(_0189_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _3403_ (.A1(_0412_),
    .A2(_0921_),
    .A3(_0963_),
    .A4(_0970_),
    .ZN(_1412_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3404_ (.A1(\core.overruns[26] ),
    .A2(_1412_),
    .Z(_1413_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3405_ (.A1(_0363_),
    .A2(_1412_),
    .Z(_1414_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3406_ (.A1(_0973_),
    .A2(_1414_),
    .B(net11),
    .ZN(_0190_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3407_ (.A1(\core.overruns[27] ),
    .A2(_1413_),
    .ZN(_1415_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3408_ (.A1(\core.overruns[27] ),
    .A2(_1413_),
    .ZN(_1416_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3409_ (.A1(_0973_),
    .A2(_1416_),
    .B(net11),
    .ZN(_0191_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3410_ (.A1(\core.overruns[28] ),
    .A2(_1415_),
    .Z(_1417_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3411_ (.A1(_0973_),
    .A2(_1417_),
    .B(net11),
    .ZN(_0192_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3412_ (.A1(_0955_),
    .A2(_1413_),
    .B(\core.overruns[29] ),
    .ZN(_1418_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3413_ (.A1(_0993_),
    .A2(_1362_),
    .ZN(_1419_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3414_ (.A1(net14),
    .A2(_1418_),
    .A3(_1419_),
    .ZN(_0193_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3415_ (.A1(_0921_),
    .A2(_0993_),
    .ZN(_1420_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3416_ (.A1(\core.overruns[31] ),
    .A2(_0365_),
    .B(_1420_),
    .ZN(_1421_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3417_ (.A1(_0365_),
    .A2(_1420_),
    .B(_1421_),
    .ZN(_1422_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3418_ (.A1(_0412_),
    .A2(_1422_),
    .B(_0934_),
    .ZN(_1423_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3419_ (.A1(_0365_),
    .A2(_0412_),
    .B(_1423_),
    .ZN(_0195_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3420_ (.A1(_0364_),
    .A2(_0972_),
    .B(net11),
    .ZN(_0196_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3421_ (.A1(_0546_),
    .A2(_0762_),
    .B(\core.timeout_seen ),
    .ZN(_1424_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3422_ (.A1(_0935_),
    .A2(_1424_),
    .ZN(_0225_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3423_ (.A1(\core.bad_expected[0] ),
    .A2(net9),
    .B(net17),
    .ZN(_1425_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3424_ (.A1(_0832_),
    .A2(net9),
    .B(_1425_),
    .ZN(_0025_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3425_ (.A1(\core.bad_expected[1] ),
    .A2(net9),
    .B(net17),
    .ZN(_1426_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3426_ (.A1(_0841_),
    .A2(net9),
    .B(_1426_),
    .ZN(_0026_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3427_ (.A1(\core.bad_expected[2] ),
    .A2(_1000_),
    .ZN(_1427_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3428_ (.A1(_0850_),
    .A2(_1000_),
    .B(_1427_),
    .C(net22),
    .ZN(_0027_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3429_ (.A1(\core.bad_expected[3] ),
    .A2(_1000_),
    .ZN(_1428_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3430_ (.A1(_0886_),
    .A2(_1000_),
    .B(_1428_),
    .C(net22),
    .ZN(_0028_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3431_ (.A1(_0856_),
    .A2(_1001_),
    .B(net17),
    .ZN(_1429_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3432_ (.A1(_0389_),
    .A2(_1001_),
    .B(_1429_),
    .ZN(_0029_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3433_ (.A1(\core.bad_expected[5] ),
    .A2(net9),
    .ZN(_1430_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3434_ (.A1(_0879_),
    .A2(net9),
    .B(_1430_),
    .C(net20),
    .ZN(_0030_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3435_ (.A1(_0871_),
    .A2(_1001_),
    .B(net17),
    .ZN(_1431_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3436_ (.A1(_0390_),
    .A2(_1001_),
    .B(_1431_),
    .ZN(_0031_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3437_ (.A1(\core.bad_expected[7] ),
    .A2(net9),
    .ZN(_1432_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3438_ (.A1(_0863_),
    .A2(net9),
    .B(_1432_),
    .C(net20),
    .ZN(_0032_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3439_ (.A1(net97),
    .A2(_1001_),
    .B(net17),
    .ZN(_1433_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3440_ (.A1(_0391_),
    .A2(_1001_),
    .B(_1433_),
    .ZN(_0017_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3441_ (.A1(net99),
    .A2(_1001_),
    .B(net17),
    .ZN(_1434_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3442_ (.A1(_0392_),
    .A2(_1001_),
    .B(_1434_),
    .ZN(_0018_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3443_ (.A1(net98),
    .A2(_1001_),
    .B(net17),
    .ZN(_1435_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3444_ (.A1(_0393_),
    .A2(_1001_),
    .B(_1435_),
    .ZN(_0019_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3445_ (.A1(net96),
    .A2(_1001_),
    .B(net17),
    .ZN(_1436_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3446_ (.A1(_0394_),
    .A2(_1001_),
    .B(_1436_),
    .ZN(_0020_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3447_ (.A1(net93),
    .A2(_1001_),
    .B(net17),
    .ZN(_1437_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3448_ (.A1(_0395_),
    .A2(_1001_),
    .B(_1437_),
    .ZN(_0021_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3449_ (.A1(net95),
    .A2(_1001_),
    .B(net17),
    .ZN(_1438_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3450_ (.A1(_0396_),
    .A2(_1001_),
    .B(_1438_),
    .ZN(_0022_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3451_ (.A1(net92),
    .A2(_1001_),
    .B(net17),
    .ZN(_1439_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3452_ (.A1(_0397_),
    .A2(_1001_),
    .B(_1439_),
    .ZN(_0023_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3453_ (.A1(net94),
    .A2(_1001_),
    .B(net17),
    .ZN(_1440_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3454_ (.A1(_0398_),
    .A2(_1001_),
    .B(_1440_),
    .ZN(_0024_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3455_ (.A1(_0757_),
    .A2(_0999_),
    .ZN(_1441_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3456_ (.A1(_0588_),
    .A2(_0716_),
    .A3(_1441_),
    .ZN(_1442_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3457_ (.A1(_0725_),
    .A2(_0753_),
    .Z(_1443_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3458_ (.A1(_0725_),
    .A2(_0753_),
    .ZN(_1444_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3459_ (.A1(\core.wait_ticks[0] ),
    .A2(_0749_),
    .Z(_1445_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3460_ (.I(_1445_),
    .ZN(_1446_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3461_ (.A1(\core.wait_ticks[0] ),
    .A2(_1442_),
    .B1(_1443_),
    .B2(_1446_),
    .ZN(_1447_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3462_ (.A1(_0749_),
    .A2(_1441_),
    .B(\core.wait_ticks[0] ),
    .ZN(_1448_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3463_ (.A1(net19),
    .A2(_1447_),
    .A3(_1448_),
    .ZN(_0243_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3464_ (.A1(\core.wait_ticks[1] ),
    .A2(_1445_),
    .ZN(_1449_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3465_ (.A1(_0757_),
    .A2(_0999_),
    .B(_1444_),
    .ZN(_1450_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3466_ (.A1(\core.wait_ticks[1] ),
    .A2(_1442_),
    .B1(_1449_),
    .B2(_1450_),
    .ZN(_1451_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3467_ (.A1(\core.wait_ticks[1] ),
    .A2(_1445_),
    .B(_0715_),
    .ZN(_1452_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3468_ (.A1(_1451_),
    .A2(_1452_),
    .ZN(_0244_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3469_ (.A1(_2016_),
    .A2(_1449_),
    .ZN(_1453_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3470_ (.I(_1453_),
    .ZN(_1454_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3471_ (.A1(\core.wait_ticks[2] ),
    .A2(_1442_),
    .B1(_1450_),
    .B2(_1454_),
    .ZN(_1455_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3472_ (.A1(_2016_),
    .A2(_1449_),
    .B(_1455_),
    .C(net19),
    .ZN(_0245_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3473_ (.A1(\core.wait_ticks[3] ),
    .A2(_1453_),
    .Z(_1456_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3474_ (.A1(\core.wait_ticks[3] ),
    .A2(_1453_),
    .ZN(_1457_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3475_ (.A1(\core.wait_ticks[3] ),
    .A2(_1442_),
    .B1(_1450_),
    .B2(_1457_),
    .ZN(_1458_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3476_ (.A1(\core.wait_ticks[3] ),
    .A2(_1453_),
    .B(_0715_),
    .ZN(_1459_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3477_ (.A1(_1458_),
    .A2(_1459_),
    .ZN(_0246_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3478_ (.A1(\core.wait_ticks[4] ),
    .A2(_1456_),
    .ZN(_1460_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3479_ (.A1(\core.wait_ticks[3] ),
    .A2(\core.wait_ticks[4] ),
    .A3(_0727_),
    .A4(_1445_),
    .Z(_1461_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3480_ (.A1(\core.wait_ticks[4] ),
    .A2(_1442_),
    .B1(_1450_),
    .B2(_1460_),
    .ZN(_1462_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3481_ (.A1(\core.wait_ticks[4] ),
    .A2(_1456_),
    .B(_0715_),
    .ZN(_1463_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3482_ (.A1(_1462_),
    .A2(_1463_),
    .ZN(_0247_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3483_ (.A1(\core.wait_ticks[5] ),
    .A2(_1461_),
    .ZN(_1464_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3484_ (.A1(\core.wait_ticks[5] ),
    .A2(_1442_),
    .B1(_1443_),
    .B2(_1464_),
    .ZN(_1465_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3485_ (.A1(_1441_),
    .A2(_1461_),
    .B(\core.wait_ticks[5] ),
    .ZN(_1466_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3486_ (.A1(net19),
    .A2(_1465_),
    .A3(_1466_),
    .ZN(_0248_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3487_ (.A1(\core.wait_ticks[4] ),
    .A2(\core.wait_ticks[5] ),
    .A3(\core.wait_ticks[6] ),
    .A4(_1456_),
    .Z(_1467_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3488_ (.A1(_1444_),
    .A2(_1467_),
    .ZN(_1468_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3489_ (.A1(\core.wait_ticks[6] ),
    .A2(_1442_),
    .B1(_1468_),
    .B2(_1441_),
    .ZN(_1469_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3490_ (.A1(_2017_),
    .A2(_1464_),
    .B(_1469_),
    .C(net19),
    .ZN(_0249_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3491_ (.A1(_1450_),
    .A2(_1467_),
    .ZN(_1470_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3492_ (.A1(_2018_),
    .A2(_1442_),
    .A3(_1468_),
    .ZN(_1471_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3493_ (.A1(_2018_),
    .A2(_1470_),
    .B(_1471_),
    .C(net19),
    .ZN(_0250_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3494_ (.A1(_0729_),
    .A2(_0737_),
    .ZN(_1472_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3495_ (.A1(\core.wait_ticks[9] ),
    .A2(\core.wait_ticks[8] ),
    .A3(_1472_),
    .ZN(_1473_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3496_ (.A1(\core.wait_ticks[8] ),
    .A2(_1442_),
    .B1(_1450_),
    .B2(_1473_),
    .ZN(_1474_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3497_ (.A1(\core.wait_ticks[8] ),
    .A2(_1472_),
    .B(_0715_),
    .ZN(_1475_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3498_ (.A1(_1474_),
    .A2(_1475_),
    .ZN(_0251_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3499_ (.A1(\core.wait_ticks[8] ),
    .A2(_1472_),
    .B(_1444_),
    .ZN(_1476_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3500_ (.A1(_1442_),
    .A2(_1476_),
    .B(\core.wait_ticks[9] ),
    .ZN(_1477_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3501_ (.A1(net23),
    .A2(_1477_),
    .ZN(_0252_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3502_ (.A1(_1998_),
    .A2(_0411_),
    .B(_1443_),
    .ZN(_1478_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3503_ (.A1(_0716_),
    .A2(_1478_),
    .ZN(_1479_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3504_ (.A1(_0576_),
    .A2(_0582_),
    .ZN(_1480_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _3505_ (.A1(_1995_),
    .A2(_1480_),
    .B(_1478_),
    .C(_0716_),
    .ZN(_1481_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3506_ (.A1(\core.remote_echo ),
    .A2(net35),
    .A3(_1443_),
    .ZN(_1482_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3507_ (.A1(_0717_),
    .A2(_1482_),
    .B(\core.gap_ticks[0] ),
    .ZN(_1483_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3508_ (.A1(\core.gap_ticks[0] ),
    .A2(_1481_),
    .B(_1483_),
    .C(_0785_),
    .ZN(_1484_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3509_ (.A1(\core.gap_ticks[0] ),
    .A2(_0587_),
    .ZN(_1485_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3510_ (.A1(_0710_),
    .A2(_1485_),
    .B(_1484_),
    .ZN(_1486_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3511_ (.A1(\core.gap_ticks[0] ),
    .A2(_0784_),
    .B(_1486_),
    .ZN(_1487_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3512_ (.A1(net23),
    .A2(_1487_),
    .ZN(_0165_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3513_ (.A1(\core.gap_ticks[0] ),
    .A2(_1996_),
    .Z(_1488_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3514_ (.A1(_1996_),
    .A2(_0576_),
    .B1(_1480_),
    .B2(_1488_),
    .C(_1995_),
    .ZN(_1489_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3515_ (.A1(_1482_),
    .A2(_1488_),
    .B(_0784_),
    .ZN(_1490_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3516_ (.A1(\core.gap_ticks[1] ),
    .A2(_1479_),
    .B(_1489_),
    .C(_1490_),
    .ZN(_1491_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3517_ (.A1(_1996_),
    .A2(_0588_),
    .A3(_0710_),
    .B(_1491_),
    .ZN(_1492_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3518_ (.A1(_0715_),
    .A2(_1492_),
    .ZN(_1493_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3519_ (.A1(_1996_),
    .A2(_0785_),
    .B(_1493_),
    .ZN(_0166_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3520_ (.A1(\core.gap_ticks[2] ),
    .A2(_0577_),
    .Z(_1494_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3521_ (.A1(_1480_),
    .A2(_1494_),
    .ZN(_1495_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _3522_ (.A1(\core.gap_ticks[2] ),
    .A2(_0575_),
    .B(_1495_),
    .C(\core.bist_state[3] ),
    .ZN(_1496_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _3523_ (.A1(_1482_),
    .A2(_1494_),
    .B(_1496_),
    .C(_0784_),
    .ZN(_1497_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3524_ (.A1(\core.gap_ticks[2] ),
    .A2(_1479_),
    .B(_1497_),
    .ZN(_1498_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3525_ (.A1(\core.gap_ticks[2] ),
    .A2(_0587_),
    .ZN(_1499_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3526_ (.A1(_0710_),
    .A2(_1499_),
    .B(_1498_),
    .ZN(_1500_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3527_ (.A1(\core.gap_ticks[2] ),
    .A2(_0784_),
    .B(_1500_),
    .ZN(_1501_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3528_ (.A1(net23),
    .A2(_1501_),
    .ZN(_0167_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3529_ (.A1(\core.gap_ticks[3] ),
    .A2(_0578_),
    .Z(_1502_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3530_ (.A1(_1480_),
    .A2(_1502_),
    .ZN(_1503_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _3531_ (.A1(\core.gap_ticks[3] ),
    .A2(_0575_),
    .B(_1503_),
    .C(\core.bist_state[3] ),
    .ZN(_1504_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _3532_ (.A1(_1482_),
    .A2(_1502_),
    .B(_1504_),
    .C(_0784_),
    .ZN(_1505_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3533_ (.A1(\core.gap_ticks[3] ),
    .A2(_1479_),
    .B(_1505_),
    .ZN(_1506_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3534_ (.A1(_1997_),
    .A2(_0588_),
    .A3(_0710_),
    .B(_1506_),
    .ZN(_1507_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3535_ (.A1(_0715_),
    .A2(_1507_),
    .ZN(_1508_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3536_ (.A1(_1997_),
    .A2(_0785_),
    .B(_1508_),
    .ZN(_0168_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3537_ (.A1(\core.gap_ticks[4] ),
    .A2(_0579_),
    .ZN(_1509_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3538_ (.A1(\core.gap_ticks[4] ),
    .A2(_1480_),
    .B(\core.bist_state[3] ),
    .ZN(_1510_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3539_ (.A1(_1482_),
    .A2(_1510_),
    .B(_1509_),
    .C(_0722_),
    .ZN(_1511_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3540_ (.A1(\core.gap_ticks[4] ),
    .A2(_1481_),
    .B(_1511_),
    .C(_0785_),
    .ZN(_1512_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3541_ (.A1(_1999_),
    .A2(_0588_),
    .A3(_0710_),
    .B(_1512_),
    .ZN(_1513_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3542_ (.A1(_0715_),
    .A2(_1513_),
    .ZN(_1514_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3543_ (.A1(_1999_),
    .A2(_0785_),
    .B(_1514_),
    .ZN(_0169_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3544_ (.A1(_0722_),
    .A2(_1480_),
    .B(\core.gap_ticks[5] ),
    .ZN(_1515_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3545_ (.A1(\core.gap_ticks[5] ),
    .A2(_0722_),
    .B1(_1444_),
    .B2(_1995_),
    .C(_1515_),
    .ZN(_1516_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3546_ (.A1(\core.gap_ticks[5] ),
    .A2(_1481_),
    .B(_1516_),
    .C(_0785_),
    .ZN(_1517_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3547_ (.A1(_2000_),
    .A2(_0588_),
    .A3(_0710_),
    .B(_1517_),
    .ZN(_1518_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3548_ (.A1(_0715_),
    .A2(_1518_),
    .ZN(_1519_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3549_ (.A1(_2000_),
    .A2(_0785_),
    .B(_1519_),
    .ZN(_0170_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3550_ (.A1(\core.tx_sequence[3] ),
    .A2(\core.tx_sequence[5] ),
    .Z(_1520_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor3_1 _3551_ (.A1(\core.tx_sequence[7] ),
    .A2(\core.tx_sequence[4] ),
    .A3(_1520_),
    .ZN(_1521_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3552_ (.A1(\core.tx_sequence[0] ),
    .A2(_0759_),
    .ZN(_1522_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _3553_ (.A1(_0759_),
    .A2(_1521_),
    .B(_1522_),
    .C(net18),
    .ZN(_0234_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3554_ (.A1(\core.tx_sequence[1] ),
    .A2(_0759_),
    .ZN(_1523_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3555_ (.A1(\core.tx_sequence[0] ),
    .A2(net115),
    .ZN(_1524_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3556_ (.A1(_1523_),
    .A2(_1524_),
    .B(net21),
    .ZN(_0235_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3557_ (.A1(\core.tx_sequence[2] ),
    .A2(net115),
    .ZN(_1525_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3558_ (.A1(\core.tx_sequence[1] ),
    .A2(_0759_),
    .ZN(_1526_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3559_ (.A1(_1525_),
    .A2(_1526_),
    .B(net18),
    .ZN(_0236_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3560_ (.A1(\core.tx_sequence[3] ),
    .A2(_0759_),
    .ZN(_1527_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3561_ (.A1(\core.tx_sequence[2] ),
    .A2(net115),
    .ZN(_1528_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3562_ (.A1(_1527_),
    .A2(_1528_),
    .B(net21),
    .ZN(_0237_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3563_ (.A1(\core.tx_sequence[4] ),
    .A2(_0759_),
    .ZN(_1529_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3564_ (.A1(\core.tx_sequence[3] ),
    .A2(net115),
    .ZN(_1530_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3565_ (.A1(_1529_),
    .A2(_1530_),
    .B(net21),
    .ZN(_0238_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3566_ (.A1(\core.tx_sequence[5] ),
    .A2(net115),
    .ZN(_1531_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3567_ (.A1(\core.tx_sequence[4] ),
    .A2(_0759_),
    .ZN(_1532_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3568_ (.A1(_1531_),
    .A2(_1532_),
    .B(net18),
    .ZN(_0239_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3569_ (.A1(\core.tx_sequence[6] ),
    .A2(_0759_),
    .ZN(_1533_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3570_ (.A1(\core.tx_sequence[5] ),
    .A2(net115),
    .ZN(_1534_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3571_ (.A1(_1533_),
    .A2(_1534_),
    .B(net21),
    .ZN(_0240_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3572_ (.A1(\core.tx_sequence[7] ),
    .A2(net115),
    .ZN(_1535_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3573_ (.A1(\core.tx_sequence[6] ),
    .A2(_0759_),
    .ZN(_1536_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3574_ (.A1(_1535_),
    .A2(_1536_),
    .B(net18),
    .ZN(_0241_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3575_ (.A1(\core.rx_sequence[4] ),
    .A2(\core.rx_sequence[7] ),
    .Z(_1537_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor3_1 _3576_ (.A1(_0352_),
    .A2(\core.rx_sequence[3] ),
    .A3(_1537_),
    .Z(_1538_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3577_ (.A1(net24),
    .A2(_1538_),
    .ZN(_1539_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3578_ (.A1(\core.rx_sequence[0] ),
    .A2(net24),
    .B(_1539_),
    .ZN(_1540_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3579_ (.A1(net17),
    .A2(_1540_),
    .ZN(_0206_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3580_ (.A1(\core.rx_sequence[1] ),
    .A2(_0590_),
    .ZN(_1541_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3581_ (.A1(\core.rx_sequence[0] ),
    .A2(net24),
    .ZN(_1542_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3582_ (.A1(_1541_),
    .A2(_1542_),
    .B(net22),
    .ZN(_0207_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3583_ (.A1(\core.rx_sequence[2] ),
    .A2(_0589_),
    .ZN(_1543_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3584_ (.A1(\core.rx_sequence[1] ),
    .A2(_0590_),
    .ZN(_1544_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3585_ (.A1(_1543_),
    .A2(_1544_),
    .B(net17),
    .ZN(_0208_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3586_ (.A1(\core.rx_sequence[2] ),
    .A2(_0590_),
    .ZN(_1545_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3587_ (.A1(\core.rx_sequence[3] ),
    .A2(net24),
    .ZN(_1546_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3588_ (.A1(net20),
    .A2(_1545_),
    .A3(_1546_),
    .ZN(_0209_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3589_ (.A1(\core.rx_sequence[4] ),
    .A2(_0590_),
    .ZN(_1547_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3590_ (.A1(\core.rx_sequence[3] ),
    .A2(net24),
    .ZN(_1548_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3591_ (.A1(_1547_),
    .A2(_1548_),
    .B(net20),
    .ZN(_0210_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3592_ (.A1(\core.rx_sequence[5] ),
    .A2(net24),
    .ZN(_1549_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3593_ (.A1(\core.rx_sequence[4] ),
    .A2(_0590_),
    .ZN(_1550_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3594_ (.A1(_1549_),
    .A2(_1550_),
    .B(net17),
    .ZN(_0211_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3595_ (.A1(\core.rx_sequence[6] ),
    .A2(net24),
    .ZN(_1551_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3596_ (.A1(_0352_),
    .A2(net24),
    .B(net20),
    .C(_1551_),
    .ZN(_0212_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3597_ (.A1(\core.rx_sequence[7] ),
    .A2(net24),
    .ZN(_1552_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3598_ (.A1(\core.rx_sequence[6] ),
    .A2(_0590_),
    .ZN(_1553_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3599_ (.A1(_1552_),
    .A2(_1553_),
    .B(net17),
    .ZN(_0213_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3600_ (.A1(\core.sent_bytes[0] ),
    .A2(net115),
    .B(net18),
    .ZN(_1554_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3601_ (.A1(\core.sent_bytes[0] ),
    .A2(net115),
    .B(_1554_),
    .ZN(_0214_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3602_ (.A1(\core.sent_bytes[0] ),
    .A2(\core.sent_bytes[1] ),
    .A3(net115),
    .ZN(_1555_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3603_ (.A1(_2024_),
    .A2(_0759_),
    .B(_0349_),
    .ZN(_1556_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3604_ (.A1(net18),
    .A2(_1555_),
    .A3(_1556_),
    .Z(_0215_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _3605_ (.A1(\core.sent_bytes[2] ),
    .A2(_1555_),
    .Z(_1557_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3606_ (.A1(net21),
    .A2(_1557_),
    .ZN(_0216_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3607_ (.A1(\core.tx_sequence[0] ),
    .A2(net127),
    .Z(_1558_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3608_ (.A1(_2024_),
    .A2(_0826_),
    .B(\core.pattern[2] ),
    .ZN(_1559_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3609_ (.A1(\core.sent_bytes[0] ),
    .A2(_0827_),
    .B(_2023_),
    .ZN(_1560_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _3610_ (.A1(_0822_),
    .A2(_0825_),
    .A3(_1558_),
    .A4(_1560_),
    .ZN(_1561_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3611_ (.A1(net163),
    .A2(_2023_),
    .B(_0758_),
    .ZN(_1562_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3612_ (.A1(_0551_),
    .A2(_0927_),
    .ZN(_1563_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3613_ (.A1(_0758_),
    .A2(_1563_),
    .ZN(_1564_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3614_ (.I(_1564_),
    .ZN(_0242_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3615_ (.A1(net163),
    .A2(_1563_),
    .B1(_1564_),
    .B2(\core.tx.data[0] ),
    .ZN(_1565_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3616_ (.A1(_1561_),
    .A2(_1562_),
    .B(net164),
    .ZN(_0226_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3617_ (.A1(\core.tx_sequence[1] ),
    .A2(net127),
    .ZN(_1566_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3618_ (.A1(\core.sent_bytes[0] ),
    .A2(_0826_),
    .ZN(_1567_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3619_ (.A1(_2023_),
    .A2(_1567_),
    .ZN(_1568_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3620_ (.A1(_2023_),
    .A2(_1566_),
    .A3(_1567_),
    .ZN(_1569_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3621_ (.A1(_0835_),
    .A2(_0836_),
    .A3(_1569_),
    .B(_0840_),
    .ZN(_1570_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3622_ (.A1(_0759_),
    .A2(_1570_),
    .ZN(_1571_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3623_ (.A1(net165),
    .A2(_1563_),
    .B1(_1564_),
    .B2(\core.tx.data[1] ),
    .C(_1571_),
    .ZN(_1572_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3624_ (.I(net166),
    .ZN(_0227_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3625_ (.A1(\core.tx_sequence[2] ),
    .A2(net127),
    .ZN(_1573_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3626_ (.A1(_0846_),
    .A2(_0847_),
    .A3(_1560_),
    .ZN(_1574_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3627_ (.A1(_2023_),
    .A2(\core.tx_register[2] ),
    .B(_0758_),
    .ZN(_1575_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3628_ (.A1(_1573_),
    .A2(_1574_),
    .B(_1575_),
    .ZN(_1576_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3629_ (.A1(net168),
    .A2(_1563_),
    .B1(_1564_),
    .B2(\core.tx.data[2] ),
    .C(_1576_),
    .ZN(_1577_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3630_ (.I(_1577_),
    .ZN(_0228_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3631_ (.A1(\core.tx_sequence[3] ),
    .A2(net127),
    .B(_0884_),
    .C(_1568_),
    .ZN(_1578_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3632_ (.A1(net129),
    .A2(_1563_),
    .B1(_1564_),
    .B2(\core.tx.data[3] ),
    .ZN(_1579_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3633_ (.A1(_0759_),
    .A2(net170),
    .A3(_1578_),
    .B(_1579_),
    .ZN(_0229_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3634_ (.A1(\core.tx_sequence[4] ),
    .A2(net127),
    .B(_1560_),
    .ZN(_1580_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3635_ (.A1(_2023_),
    .A2(\core.tx_register[4] ),
    .B(_0758_),
    .ZN(_1581_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3636_ (.A1(_0854_),
    .A2(_1580_),
    .B(_1581_),
    .ZN(_1582_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3637_ (.A1(net172),
    .A2(_1563_),
    .B1(_1564_),
    .B2(\core.tx.data[4] ),
    .C(_1582_),
    .ZN(_1583_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3638_ (.I(_1583_),
    .ZN(_0230_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3639_ (.A1(\core.tx_sequence[5] ),
    .A2(net127),
    .B(_0877_),
    .C(_1568_),
    .ZN(_1584_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3640_ (.A1(_2023_),
    .A2(\core.tx_register[5] ),
    .B(_0758_),
    .ZN(_1585_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3641_ (.A1(_1584_),
    .A2(_1585_),
    .ZN(_1586_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3642_ (.A1(net173),
    .A2(_1563_),
    .B1(_1564_),
    .B2(\core.tx.data[5] ),
    .C(_1586_),
    .ZN(_1587_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3643_ (.I(_1587_),
    .ZN(_0231_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3644_ (.A1(\core.tx_sequence[6] ),
    .A2(net127),
    .ZN(_1588_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3645_ (.A1(_0869_),
    .A2(_1559_),
    .A3(_1588_),
    .Z(_1589_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3646_ (.A1(net175),
    .A2(_1563_),
    .B1(_1564_),
    .B2(\core.tx.data[6] ),
    .ZN(_1590_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3647_ (.A1(_0759_),
    .A2(_0866_),
    .A3(_1589_),
    .B(_1590_),
    .ZN(_0232_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3648_ (.A1(\core.tx_sequence[7] ),
    .A2(net127),
    .B(_0861_),
    .C(_1568_),
    .ZN(_1591_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3649_ (.A1(_2023_),
    .A2(\core.tx_register[7] ),
    .B(_0758_),
    .ZN(_1592_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3650_ (.A1(_1591_),
    .A2(_1592_),
    .ZN(_1593_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3651_ (.A1(net177),
    .A2(_1563_),
    .B1(_1564_),
    .B2(\core.tx.data[7] ),
    .C(_1593_),
    .ZN(_1594_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3652_ (.I(_1594_),
    .ZN(_0233_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _3653_ (.I0(\core.tx.data[0] ),
    .I1(\core.tx.frame[2] ),
    .S(_0533_),
    .Z(_0265_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _3654_ (.I0(\core.tx.data[1] ),
    .I1(\core.tx.frame[3] ),
    .S(_0533_),
    .Z(_0266_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _3655_ (.I0(\core.tx.data[2] ),
    .I1(\core.tx.frame[4] ),
    .S(_0533_),
    .Z(_0267_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _3656_ (.I0(\core.tx.data[3] ),
    .I1(\core.tx.frame[5] ),
    .S(_0533_),
    .Z(_0268_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _3657_ (.I0(\core.tx.data[4] ),
    .I1(\core.tx.frame[6] ),
    .S(_0533_),
    .Z(_0269_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _3658_ (.I0(\core.tx.data[5] ),
    .I1(\core.tx.frame[7] ),
    .S(_0533_),
    .Z(_0270_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _3659_ (.I0(\core.tx.data[6] ),
    .I1(\core.tx.frame[8] ),
    .S(_0533_),
    .Z(_0271_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3660_ (.A1(\core.tx.data[7] ),
    .A2(_0533_),
    .Z(_0272_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or3_1 _3661_ (.A1(\core.snap_bytes[30] ),
    .A2(\core.snap_bytes[29] ),
    .A3(\core.snap_bytes[31] ),
    .Z(_1595_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3662_ (.A1(\core.incoming_address[5] ),
    .A2(\core.incoming_address[6] ),
    .ZN(_1596_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3663_ (.A1(\core.incoming_address[4] ),
    .A2(_1596_),
    .ZN(_1597_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3664_ (.A1(\core.incoming_address[2] ),
    .A2(_0401_),
    .ZN(_1598_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3665_ (.A1(\core.incoming_address[1] ),
    .A2(\core.incoming_address[0] ),
    .ZN(_1599_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3666_ (.A1(\core.incoming_address[2] ),
    .A2(_0401_),
    .A3(_1599_),
    .ZN(_1600_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3667_ (.A1(_1597_),
    .A2(_1600_),
    .ZN(_1601_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3668_ (.A1(net128),
    .A2(_1601_),
    .ZN(_1602_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3669_ (.A1(\core.incoming_address[2] ),
    .A2(\core.incoming_address[3] ),
    .ZN(_1603_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3670_ (.A1(\core.incoming_address[2] ),
    .A2(\core.incoming_address[3] ),
    .A3(_1599_),
    .ZN(_1604_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3671_ (.A1(_1597_),
    .A2(_1604_),
    .ZN(_1605_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3672_ (.A1(\core.incoming_address[4] ),
    .A2(\core.incoming_address[6] ),
    .ZN(_1606_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3673_ (.A1(\core.incoming_address[5] ),
    .A2(\core.incoming_address[4] ),
    .A3(\core.incoming_address[6] ),
    .ZN(_1607_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3674_ (.A1(_0402_),
    .A2(_1606_),
    .ZN(_1608_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3675_ (.A1(\core.incoming_address[2] ),
    .A2(_0401_),
    .ZN(_1609_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3676_ (.A1(_1599_),
    .A2(_1609_),
    .ZN(_1610_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3677_ (.A1(_1608_),
    .A2(_1610_),
    .ZN(_1611_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3678_ (.A1(\core.incoming_address[1] ),
    .A2(_0400_),
    .ZN(_1612_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3679_ (.A1(_0399_),
    .A2(\core.incoming_address[0] ),
    .ZN(_1613_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3680_ (.A1(_1598_),
    .A2(_1608_),
    .A3(_1613_),
    .ZN(_1614_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3681_ (.A1(\core.incoming_address[2] ),
    .A2(\core.incoming_address[3] ),
    .ZN(_1615_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3682_ (.A1(_0399_),
    .A2(\core.incoming_address[0] ),
    .ZN(_1616_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3683_ (.A1(\core.incoming_address[1] ),
    .A2(_0400_),
    .ZN(_1617_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3684_ (.A1(_1615_),
    .A2(_1616_),
    .ZN(_1618_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3685_ (.A1(_1608_),
    .A2(_1618_),
    .ZN(_1619_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3686_ (.A1(_1609_),
    .A2(_1616_),
    .ZN(_1620_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3687_ (.A1(_1597_),
    .A2(_1620_),
    .ZN(_1621_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3688_ (.A1(boost),
    .A2(_1619_),
    .B1(_1621_),
    .B2(\core.snap_error_bytes[16] ),
    .ZN(_1622_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3689_ (.A1(\core.incoming_address[5] ),
    .A2(_1606_),
    .ZN(_1623_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3690_ (.A1(_1620_),
    .A2(_1623_),
    .ZN(_1624_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3691_ (.A1(_1597_),
    .A2(_1603_),
    .A3(_1617_),
    .ZN(_1625_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3692_ (.A1(_1599_),
    .A2(_1615_),
    .ZN(_1626_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3693_ (.A1(_1623_),
    .A2(_1626_),
    .ZN(_1627_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3694_ (.A1(\core.incoming_address[1] ),
    .A2(\core.incoming_address[0] ),
    .ZN(_1628_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3695_ (.A1(\core.incoming_address[1] ),
    .A2(\core.incoming_address[0] ),
    .A3(_1609_),
    .ZN(_1629_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3696_ (.A1(_1597_),
    .A2(_1629_),
    .ZN(_1630_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3697_ (.A1(_1608_),
    .A2(_1620_),
    .ZN(_1631_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3698_ (.A1(_1603_),
    .A2(_1608_),
    .A3(_1628_),
    .ZN(_1632_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3699_ (.A1(_1597_),
    .A2(_1618_),
    .ZN(_1633_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3700_ (.A1(_1618_),
    .A2(_1623_),
    .ZN(_1634_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _3701_ (.A1(_1998_),
    .A2(_1603_),
    .A3(_1608_),
    .A4(_1617_),
    .ZN(_1635_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3702_ (.A1(_1612_),
    .A2(_1615_),
    .ZN(_1636_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3703_ (.A1(_1597_),
    .A2(_1636_),
    .ZN(_1637_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3704_ (.A1(\core.incoming_address[1] ),
    .A2(\core.incoming_address[0] ),
    .A3(_1615_),
    .ZN(_1638_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3705_ (.A1(_1597_),
    .A2(_1638_),
    .ZN(_1639_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3706_ (.A1(_1598_),
    .A2(_1608_),
    .A3(_1628_),
    .ZN(_1640_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3707_ (.A1(_1597_),
    .A2(_1598_),
    .A3(_1628_),
    .ZN(_1641_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3708_ (.A1(\core.snap_bytes[21] ),
    .A2(net128),
    .B(net120),
    .ZN(_1642_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3709_ (.A1(_1597_),
    .A2(_1626_),
    .ZN(_1643_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3710_ (.A1(_1597_),
    .A2(_1603_),
    .A3(_1628_),
    .ZN(_1644_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3711_ (.A1(_1623_),
    .A2(_1636_),
    .ZN(_1645_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3712_ (.A1(_1598_),
    .A2(_1608_),
    .A3(_1617_),
    .ZN(_1646_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3713_ (.A1(_1608_),
    .A2(_1629_),
    .ZN(_1647_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3714_ (.A1(\core.target_count[24] ),
    .A2(_1647_),
    .ZN(_1648_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3715_ (.A1(_1623_),
    .A2(_1638_),
    .ZN(_1649_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3716_ (.A1(_1597_),
    .A2(_1598_),
    .A3(_1617_),
    .ZN(_1650_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3717_ (.A1(\core.snap_bytes[13] ),
    .A2(net128),
    .Z(_1651_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _3718_ (.A1(_1597_),
    .A2(_1598_),
    .A3(_1613_),
    .ZN(_1652_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3719_ (.A1(\core.snap_bytes[5] ),
    .A2(_1595_),
    .B(_1652_),
    .ZN(_1653_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3720_ (.A1(_1597_),
    .A2(_1610_),
    .ZN(_1654_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3721_ (.A1(_1600_),
    .A2(_1608_),
    .ZN(_1655_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3722_ (.A1(_1604_),
    .A2(_1608_),
    .ZN(_1656_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3723_ (.A1(_1610_),
    .A2(_1623_),
    .ZN(_1657_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3724_ (.A1(\core.incoming_address[2] ),
    .A2(\core.incoming_address[3] ),
    .A3(_1612_),
    .ZN(_1658_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3725_ (.A1(_1597_),
    .A2(_1658_),
    .ZN(_1659_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3726_ (.A1(\core.snap_error_bits[8] ),
    .A2(_1659_),
    .ZN(_1660_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3727_ (.A1(_1609_),
    .A2(_1612_),
    .ZN(_1661_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3728_ (.A1(_1623_),
    .A2(_1661_),
    .ZN(_1662_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3729_ (.A1(_1623_),
    .A2(_1658_),
    .ZN(_1663_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3730_ (.A1(_1597_),
    .A2(_1661_),
    .ZN(_1664_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3731_ (.A1(_1604_),
    .A2(_1623_),
    .ZN(_1665_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3732_ (.A1(_1623_),
    .A2(_1629_),
    .ZN(_1666_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3733_ (.A1(_1608_),
    .A2(_1658_),
    .ZN(_1667_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3734_ (.A1(_1608_),
    .A2(_1661_),
    .ZN(_1668_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3735_ (.A1(_1600_),
    .A2(_1623_),
    .ZN(_1669_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3736_ (.A1(\core.target_count[16] ),
    .A2(_1631_),
    .B1(_1649_),
    .B2(\core.snap_framing[24] ),
    .C1(_1669_),
    .C2(\core.snap_timeouts[0] ),
    .ZN(_1670_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3737_ (.A1(\core.snap_error_bits[16] ),
    .A2(_1625_),
    .B1(_1634_),
    .B2(\core.snap_framing[16] ),
    .ZN(_1671_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3738_ (.A1(net117),
    .A2(_1651_),
    .B1(_1665_),
    .B2(\core.bad_expected[0] ),
    .ZN(_1672_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3739_ (.A1(\core.phy_tx_en ),
    .A2(_1632_),
    .B1(_1643_),
    .B2(\core.snap_bytes[0] ),
    .C(_1635_),
    .ZN(_1673_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3740_ (.A1(_1670_),
    .A2(_1671_),
    .A3(_1672_),
    .A4(_1673_),
    .ZN(_1674_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3741_ (.A1(\core.snap_framing[0] ),
    .A2(_1627_),
    .B1(_1668_),
    .B2(\core.target_count[8] ),
    .ZN(_1675_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3742_ (.A1(\core.snap_overruns[8] ),
    .A2(_1662_),
    .B1(_1664_),
    .B2(\core.snap_error_bytes[8] ),
    .ZN(_1676_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3743_ (.A1(\core.rx_register[0] ),
    .A2(net122),
    .B1(_1624_),
    .B2(\core.snap_overruns[16] ),
    .ZN(_1677_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3744_ (.A1(\core.snap_error_bytes[24] ),
    .A2(_1630_),
    .B1(_1666_),
    .B2(\core.snap_overruns[24] ),
    .ZN(_1678_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3745_ (.A1(_1675_),
    .A2(_1676_),
    .A3(_1678_),
    .ZN(_1679_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3746_ (.A1(\core.target_count[0] ),
    .A2(_1611_),
    .B1(_1655_),
    .B2(\core.tx_register[0] ),
    .C(_1679_),
    .ZN(_1680_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3747_ (.A1(\core.snap_error_bits[0] ),
    .A2(_1605_),
    .B1(_1633_),
    .B2(\core.snap_bytes[16] ),
    .ZN(_1681_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3748_ (.A1(_1642_),
    .A2(_1648_),
    .A3(_1677_),
    .A4(_1681_),
    .ZN(_1682_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3749_ (.A1(\core.snap_error_bits[24] ),
    .A2(net119),
    .B1(_1663_),
    .B2(\core.bad_actual[0] ),
    .C(_1682_),
    .ZN(_1683_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3750_ (.A1(\core.snap_bytes[8] ),
    .A2(_1637_),
    .B1(_1640_),
    .B2(\core.pattern[0] ),
    .ZN(_1684_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3751_ (.A1(_1595_),
    .A2(_1601_),
    .B1(_1656_),
    .B2(\core.baud_div[0] ),
    .ZN(_1685_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3752_ (.A1(\core.snap_bytes[24] ),
    .A2(_1639_),
    .B1(_1645_),
    .B2(\core.snap_framing[8] ),
    .ZN(_1686_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3753_ (.A1(_1622_),
    .A2(_1684_),
    .A3(_1685_),
    .A4(_1686_),
    .ZN(_1687_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3754_ (.A1(\core.running ),
    .A2(net118),
    .B1(net114),
    .B2(\core.snap_error_bytes[0] ),
    .C1(_1657_),
    .C2(\core.snap_overruns[0] ),
    .ZN(_1688_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3755_ (.A1(_1653_),
    .A2(_1660_),
    .A3(_1688_),
    .ZN(_1689_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3756_ (.A1(\core.baud_div[8] ),
    .A2(_1667_),
    .B(_1687_),
    .C(_1689_),
    .ZN(_1690_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3757_ (.A1(_1680_),
    .A2(_1683_),
    .A3(_1690_),
    .ZN(_1691_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3758_ (.A1(_1674_),
    .A2(_1691_),
    .ZN(_1692_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3759_ (.A1(_1603_),
    .A2(_1606_),
    .A3(_1629_),
    .ZN(_1693_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3760_ (.A1(_1596_),
    .A2(_1666_),
    .ZN(_1694_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3761_ (.A1(_1693_),
    .A2(_1694_),
    .B(\core.snapshot_valid ),
    .C(_1607_),
    .ZN(_1695_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _3762_ (.A1(\core.cs_pipe[1] ),
    .A2(net40),
    .A3(_1692_),
    .A4(_1695_),
    .ZN(_0217_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3763_ (.A1(net40),
    .A2(_1695_),
    .ZN(_1696_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3764_ (.A1(\core.snap_bytes[6] ),
    .A2(_1595_),
    .B(_1652_),
    .ZN(_1697_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3765_ (.A1(\core.rx.busy ),
    .A2(_1632_),
    .ZN(_1698_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3766_ (.A1(\core.snap_overruns[17] ),
    .A2(_1624_),
    .B1(_1666_),
    .B2(\core.snap_overruns[25] ),
    .ZN(_1699_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3767_ (.A1(\core.snap_bytes[14] ),
    .A2(net128),
    .B(net117),
    .ZN(_1700_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3768_ (.A1(\core.bad_expected[1] ),
    .A2(_1665_),
    .ZN(_1701_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3769_ (.A1(\core.snap_bytes[22] ),
    .A2(net128),
    .B(net120),
    .ZN(_1702_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3770_ (.A1(\core.target_count[17] ),
    .A2(_1631_),
    .ZN(_1703_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3771_ (.A1(_1608_),
    .A2(_1636_),
    .B(_1602_),
    .ZN(_1704_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3772_ (.A1(\core.tx_register[1] ),
    .A2(_1655_),
    .B1(_1664_),
    .B2(\core.snap_error_bytes[9] ),
    .ZN(_1705_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3773_ (.A1(\core.rx_register[1] ),
    .A2(net122),
    .B1(_1662_),
    .B2(\core.snap_overruns[9] ),
    .ZN(_1706_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3774_ (.A1(\core.snap_error_bytes[17] ),
    .A2(_1621_),
    .B1(_1647_),
    .B2(\core.target_count[25] ),
    .ZN(_1707_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3775_ (.A1(\core.snap_bytes[1] ),
    .A2(_1643_),
    .B1(net114),
    .B2(\core.snap_error_bytes[1] ),
    .ZN(_1708_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3776_ (.A1(\core.snap_error_bits[1] ),
    .A2(_1605_),
    .B1(net119),
    .B2(\core.snap_error_bits[25] ),
    .ZN(_1709_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3777_ (.A1(\core.snap_bytes[25] ),
    .A2(_1639_),
    .B1(_1659_),
    .B2(\core.snap_error_bits[9] ),
    .ZN(_1710_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3778_ (.A1(\core.snap_error_bytes[25] ),
    .A2(_1630_),
    .B1(net118),
    .B2(\core.done ),
    .ZN(_1711_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3779_ (.A1(_1709_),
    .A2(_1710_),
    .A3(_1711_),
    .ZN(_1712_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3780_ (.A1(\core.snap_bytes[17] ),
    .A2(_1633_),
    .B1(_1637_),
    .B2(\core.snap_bytes[9] ),
    .C(_1712_),
    .ZN(_1713_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3781_ (.A1(_1700_),
    .A2(_1701_),
    .A3(_1702_),
    .A4(_1703_),
    .ZN(_1714_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3782_ (.A1(\core.pattern[1] ),
    .A2(_1640_),
    .B1(_1649_),
    .B2(\core.snap_framing[25] ),
    .C(_1714_),
    .ZN(_1715_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3783_ (.A1(\core.snap_framing[1] ),
    .A2(_1627_),
    .B1(_1663_),
    .B2(\core.bad_actual[1] ),
    .ZN(_1716_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3784_ (.A1(\core.snap_framing[17] ),
    .A2(_1634_),
    .B1(_1657_),
    .B2(\core.snap_overruns[1] ),
    .C(_1704_),
    .ZN(_1717_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3785_ (.A1(_1699_),
    .A2(_1705_),
    .A3(_1706_),
    .ZN(_1718_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3786_ (.A1(\core.baud_div[1] ),
    .A2(_1656_),
    .B1(_1667_),
    .B2(\core.baud_div[9] ),
    .C(_1718_),
    .ZN(_1719_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3787_ (.A1(\core.target_count[1] ),
    .A2(_1611_),
    .B1(_1668_),
    .B2(\core.target_count[9] ),
    .ZN(_1720_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3788_ (.A1(_1697_),
    .A2(_1698_),
    .A3(_1708_),
    .A4(_1720_),
    .ZN(_1721_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3789_ (.A1(\core.snap_error_bits[17] ),
    .A2(net121),
    .B1(_1645_),
    .B2(\core.snap_framing[9] ),
    .C(_1721_),
    .ZN(_1722_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3790_ (.A1(_1716_),
    .A2(_1717_),
    .A3(_1719_),
    .A4(_1722_),
    .Z(_1723_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3791_ (.A1(_1707_),
    .A2(_1713_),
    .A3(_1715_),
    .A4(_1723_),
    .ZN(_1724_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3792_ (.A1(\core.spi_reply[0] ),
    .A2(net39),
    .B1(_1696_),
    .B2(_1724_),
    .ZN(_1725_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3793_ (.A1(\core.cs_pipe[1] ),
    .A2(_1725_),
    .ZN(_0218_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3794_ (.A1(\core.snap_bytes[23] ),
    .A2(net128),
    .Z(_1726_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3795_ (.A1(\core.snap_bytes[7] ),
    .A2(net128),
    .B(net116),
    .ZN(_1727_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3796_ (.A1(\core.baud_div[2] ),
    .A2(_1656_),
    .ZN(_1728_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3797_ (.A1(\core.snap_bytes[15] ),
    .A2(_1595_),
    .Z(_1729_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3798_ (.A1(\core.rx_register[2] ),
    .A2(_1614_),
    .B1(_1665_),
    .B2(\core.bad_expected[2] ),
    .ZN(_1730_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3799_ (.A1(\core.snap_error_bytes[18] ),
    .A2(_1621_),
    .B1(_1647_),
    .B2(\core.target_count[26] ),
    .ZN(_1731_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3800_ (.A1(\core.snap_error_bits[26] ),
    .A2(net119),
    .B1(_1663_),
    .B2(\core.bad_actual[2] ),
    .ZN(_1732_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3801_ (.A1(\core.snap_bytes[10] ),
    .A2(_1637_),
    .B1(_1664_),
    .B2(\core.snap_error_bytes[10] ),
    .ZN(_1733_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3802_ (.A1(_1731_),
    .A2(_1732_),
    .A3(_1733_),
    .ZN(_1734_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3803_ (.A1(\core.snap_error_bits[18] ),
    .A2(net121),
    .B1(_1634_),
    .B2(\core.snap_framing[18] ),
    .C(_1734_),
    .ZN(_1735_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3804_ (.A1(_1727_),
    .A2(_1728_),
    .A3(_1730_),
    .A4(_1735_),
    .ZN(_1736_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3805_ (.A1(\core.snap_error_bits[2] ),
    .A2(_1605_),
    .B1(_1630_),
    .B2(\core.snap_error_bytes[26] ),
    .ZN(_1737_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3806_ (.A1(\core.target_count[2] ),
    .A2(_1611_),
    .B1(_1643_),
    .B2(\core.snap_bytes[2] ),
    .ZN(_1738_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3807_ (.A1(\core.snap_framing[2] ),
    .A2(_1627_),
    .B1(_1654_),
    .B2(\core.snap_error_bytes[2] ),
    .ZN(_1739_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3808_ (.A1(\core.snap_framing[26] ),
    .A2(_1649_),
    .B1(_1666_),
    .B2(\core.snap_overruns[26] ),
    .ZN(_1740_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3809_ (.A1(_1737_),
    .A2(_1738_),
    .A3(_1739_),
    .A4(_1740_),
    .ZN(_1741_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3810_ (.A1(\core.snap_overruns[2] ),
    .A2(_1657_),
    .B1(_1726_),
    .B2(net120),
    .ZN(_1742_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3811_ (.A1(\core.pattern[2] ),
    .A2(_1640_),
    .B1(_1659_),
    .B2(\core.snap_error_bits[10] ),
    .ZN(_1743_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3812_ (.A1(\core.target_count[18] ),
    .A2(_1631_),
    .B1(_1668_),
    .B2(\core.target_count[10] ),
    .ZN(_1744_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3813_ (.A1(\core.snap_bytes[26] ),
    .A2(_1639_),
    .B1(_1645_),
    .B2(\core.snap_framing[10] ),
    .ZN(_1745_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3814_ (.A1(_1742_),
    .A2(_1743_),
    .A3(_1744_),
    .A4(_1745_),
    .ZN(_1746_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3815_ (.A1(\core.snap_overruns[18] ),
    .A2(_1624_),
    .B1(_1633_),
    .B2(\core.snap_bytes[18] ),
    .ZN(_1747_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3816_ (.A1(\core.snap_overruns[10] ),
    .A2(_1662_),
    .B1(_1667_),
    .B2(\core.baud_div[10] ),
    .ZN(_1748_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3817_ (.A1(\core.running ),
    .A2(\core.remote_echo ),
    .A3(\core.bist_state[1] ),
    .A4(_1632_),
    .ZN(_1749_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3818_ (.A1(_0487_),
    .A2(_1749_),
    .B(_1602_),
    .ZN(_1750_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3819_ (.A1(\core.tx_register[2] ),
    .A2(_1655_),
    .B1(_1729_),
    .B2(_1650_),
    .C(_1750_),
    .ZN(_1751_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3820_ (.A1(_1747_),
    .A2(_1748_),
    .A3(_1751_),
    .ZN(_1752_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _3821_ (.A1(_1736_),
    .A2(_1741_),
    .A3(_1746_),
    .A4(_1752_),
    .ZN(_1753_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3822_ (.A1(net111),
    .A2(_1646_),
    .ZN(_1754_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3823_ (.A1(_1753_),
    .A2(_1754_),
    .ZN(_1755_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3824_ (.A1(\core.spi_reply[1] ),
    .A2(net39),
    .B1(_1696_),
    .B2(_1755_),
    .ZN(_1756_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3825_ (.A1(\core.cs_pipe[1] ),
    .A2(_1756_),
    .ZN(_0219_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3826_ (.A1(\core.snap_overruns[3] ),
    .A2(_1657_),
    .ZN(_1757_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3827_ (.A1(\core.snap_bytes[3] ),
    .A2(_1643_),
    .ZN(_1758_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3828_ (.A1(\core.snap_bytes[16] ),
    .A2(net128),
    .Z(_1759_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3829_ (.A1(\core.snap_bytes[8] ),
    .A2(net128),
    .B(_1652_),
    .ZN(_1760_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3830_ (.A1(\core.snap_bytes[24] ),
    .A2(net128),
    .B(_1641_),
    .ZN(_1761_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3831_ (.A1(\core.snap_overruns[27] ),
    .A2(_1666_),
    .ZN(_1762_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3832_ (.A1(\core.baud_div[3] ),
    .A2(_1656_),
    .ZN(_1763_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3833_ (.A1(\core.snap_bytes[0] ),
    .A2(_1595_),
    .B(_1601_),
    .ZN(_1764_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3834_ (.A1(_1599_),
    .A2(_1607_),
    .A3(_1615_),
    .ZN(_1765_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3835_ (.A1(\core.snap_error_bits[3] ),
    .A2(_1605_),
    .B1(_1665_),
    .B2(\core.bad_expected[3] ),
    .ZN(_1766_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3836_ (.A1(\core.rx_register[3] ),
    .A2(net122),
    .B1(_1624_),
    .B2(\core.snap_overruns[19] ),
    .ZN(_1767_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3837_ (.A1(\core.target_count[19] ),
    .A2(_1631_),
    .B1(_1655_),
    .B2(\core.tx_register[3] ),
    .ZN(_1768_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3838_ (.A1(\core.snap_error_bytes[19] ),
    .A2(_1621_),
    .B1(_1630_),
    .B2(\core.snap_error_bytes[27] ),
    .ZN(_1769_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3839_ (.A1(_1758_),
    .A2(_1761_),
    .ZN(_1770_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3840_ (.A1(\core.snap_bytes[19] ),
    .A2(_1633_),
    .B1(_1649_),
    .B2(\core.snap_framing[27] ),
    .ZN(_1771_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3841_ (.A1(\core.target_count[3] ),
    .A2(_1611_),
    .B1(_1647_),
    .B2(\core.target_count[27] ),
    .ZN(_1772_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3842_ (.A1(\core.snap_error_bits[19] ),
    .A2(net121),
    .B1(net119),
    .B2(\core.snap_error_bits[27] ),
    .ZN(_1773_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3843_ (.A1(\core.snap_framing[3] ),
    .A2(_1627_),
    .B1(_1668_),
    .B2(\core.target_count[11] ),
    .ZN(_1774_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3844_ (.A1(_1772_),
    .A2(_1773_),
    .A3(_1774_),
    .ZN(_1775_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3845_ (.A1(\core.snap_error_bytes[3] ),
    .A2(net114),
    .B1(_1664_),
    .B2(\core.snap_error_bytes[11] ),
    .C(_1775_),
    .ZN(_1776_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3846_ (.A1(\core.baud_div[11] ),
    .A2(_1667_),
    .B1(_1759_),
    .B2(net117),
    .ZN(_1777_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3847_ (.A1(\core.fail ),
    .A2(_1646_),
    .B1(_1663_),
    .B2(\core.bad_actual[3] ),
    .C(_1770_),
    .ZN(_1778_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3848_ (.A1(_1763_),
    .A2(_1765_),
    .A3(_1777_),
    .A4(_1778_),
    .ZN(_1779_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3849_ (.A1(\core.snap_bytes[11] ),
    .A2(_1637_),
    .B1(_1645_),
    .B2(\core.snap_framing[11] ),
    .ZN(_1780_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3850_ (.A1(_1760_),
    .A2(_1762_),
    .A3(_1768_),
    .A4(_1780_),
    .ZN(_1781_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3851_ (.A1(\core.snap_framing[19] ),
    .A2(_1634_),
    .B1(_1639_),
    .B2(\core.snap_bytes[27] ),
    .C(_1781_),
    .ZN(_1782_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3852_ (.A1(_1757_),
    .A2(_1764_),
    .A3(_1766_),
    .A4(_1767_),
    .ZN(_1783_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3853_ (.A1(\core.snap_error_bits[11] ),
    .A2(_1659_),
    .B1(_1662_),
    .B2(\core.snap_overruns[11] ),
    .C(_1783_),
    .ZN(_1784_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3854_ (.A1(_1782_),
    .A2(_1784_),
    .ZN(_1785_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3855_ (.A1(_1779_),
    .A2(_1785_),
    .ZN(_1786_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3856_ (.A1(_1769_),
    .A2(_1771_),
    .A3(_1776_),
    .A4(_1786_),
    .ZN(_1787_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3857_ (.A1(\core.spi_reply[2] ),
    .A2(net39),
    .B1(_1696_),
    .B2(_1787_),
    .ZN(_1788_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3858_ (.A1(\core.cs_pipe[1] ),
    .A2(_1788_),
    .ZN(_0220_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3859_ (.A1(\core.snap_bytes[17] ),
    .A2(net128),
    .Z(_1789_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3860_ (.A1(\core.snap_bytes[25] ),
    .A2(net128),
    .B(net120),
    .ZN(_1790_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3861_ (.A1(\core.snap_bytes[1] ),
    .A2(_1595_),
    .B(_1601_),
    .ZN(_1791_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3862_ (.A1(\core.snap_bytes[12] ),
    .A2(_1637_),
    .ZN(_1792_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3863_ (.A1(\core.snap_bytes[9] ),
    .A2(net128),
    .B(net116),
    .ZN(_1793_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3864_ (.A1(\core.snap_framing[12] ),
    .A2(_1645_),
    .ZN(_1794_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3865_ (.A1(\core.snap_error_bits[12] ),
    .A2(_1659_),
    .ZN(_1795_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3866_ (.A1(\core.bad_actual[4] ),
    .A2(_1663_),
    .B1(_1667_),
    .B2(\core.baud_div[12] ),
    .ZN(_1796_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3867_ (.A1(\core.snap_overruns[20] ),
    .A2(_1624_),
    .B1(_1639_),
    .B2(\core.snap_bytes[28] ),
    .C1(\core.tx_register[4] ),
    .C2(_1655_),
    .ZN(_1797_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3868_ (.A1(\core.target_count[28] ),
    .A2(_1647_),
    .B1(_1664_),
    .B2(\core.snap_error_bytes[12] ),
    .C1(\core.snap_error_bytes[28] ),
    .C2(_1630_),
    .ZN(_1798_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3869_ (.A1(_1765_),
    .A2(_1795_),
    .A3(_1797_),
    .A4(_1798_),
    .Z(_1799_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3870_ (.A1(\core.snap_error_bits[4] ),
    .A2(_1605_),
    .B1(net117),
    .B2(_1789_),
    .C1(_1634_),
    .C2(\core.snap_framing[20] ),
    .ZN(_1800_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3871_ (.A1(\core.snap_error_bits[20] ),
    .A2(net121),
    .B1(_1649_),
    .B2(\core.snap_framing[28] ),
    .C1(_1654_),
    .C2(\core.snap_error_bytes[4] ),
    .ZN(_1801_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3872_ (.A1(\core.snap_overruns[4] ),
    .A2(_1657_),
    .B1(_1665_),
    .B2(\core.bad_expected[4] ),
    .ZN(_1802_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3873_ (.A1(\core.snap_framing[4] ),
    .A2(_1627_),
    .B1(_1643_),
    .B2(\core.snap_bytes[4] ),
    .ZN(_1803_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3874_ (.A1(\core.snap_error_bytes[20] ),
    .A2(_1621_),
    .B1(_1633_),
    .B2(\core.snap_bytes[20] ),
    .ZN(_1804_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3875_ (.A1(_1791_),
    .A2(_1794_),
    .A3(_1802_),
    .A4(_1804_),
    .ZN(_1805_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3876_ (.A1(\core.baud_div[4] ),
    .A2(_1656_),
    .B1(_1668_),
    .B2(\core.target_count[12] ),
    .C(_1805_),
    .ZN(_1806_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3877_ (.A1(\core.target_count[4] ),
    .A2(_1611_),
    .B1(_1662_),
    .B2(\core.snap_overruns[12] ),
    .ZN(_1807_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3878_ (.A1(_1803_),
    .A2(_1806_),
    .A3(_1807_),
    .ZN(_1808_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3879_ (.A1(\core.rx_register[4] ),
    .A2(_1614_),
    .B1(_1666_),
    .B2(\core.snap_overruns[28] ),
    .C1(_1646_),
    .C2(\core.tx.busy ),
    .ZN(_1809_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3880_ (.A1(_1790_),
    .A2(_1792_),
    .A3(_1793_),
    .ZN(_1810_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3881_ (.A1(\core.target_count[20] ),
    .A2(_1631_),
    .B1(_1644_),
    .B2(\core.snap_error_bits[28] ),
    .C(_1810_),
    .ZN(_1811_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3882_ (.A1(_1796_),
    .A2(_1809_),
    .A3(_1811_),
    .ZN(_1812_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3883_ (.A1(_1808_),
    .A2(_1812_),
    .ZN(_1813_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3884_ (.A1(_1799_),
    .A2(_1800_),
    .A3(_1801_),
    .A4(_1813_),
    .ZN(_1814_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3885_ (.A1(\core.spi_reply[3] ),
    .A2(net39),
    .B1(_1696_),
    .B2(_1814_),
    .ZN(_1815_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3886_ (.A1(\core.cs_pipe[1] ),
    .A2(_1815_),
    .ZN(_0221_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3887_ (.A1(\core.snap_bytes[10] ),
    .A2(_1595_),
    .B(_1652_),
    .ZN(_1816_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3888_ (.A1(\core.snap_bytes[18] ),
    .A2(_1595_),
    .B(_1650_),
    .ZN(_1817_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3889_ (.A1(\core.snap_bytes[26] ),
    .A2(net128),
    .B(net120),
    .ZN(_1818_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3890_ (.A1(\core.snap_overruns[29] ),
    .A2(_1666_),
    .ZN(_1819_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3891_ (.A1(\core.target_count[5] ),
    .A2(_1611_),
    .ZN(_1820_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3892_ (.A1(\core.target_count[13] ),
    .A2(_1668_),
    .ZN(_1821_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3893_ (.A1(\core.baud_div[13] ),
    .A2(_1667_),
    .ZN(_1822_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3894_ (.A1(\core.snap_bytes[2] ),
    .A2(_1595_),
    .B(_1601_),
    .ZN(_1823_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3895_ (.A1(\core.snap_error_bytes[21] ),
    .A2(_1621_),
    .B1(_1630_),
    .B2(\core.snap_error_bytes[29] ),
    .ZN(_1824_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3896_ (.A1(\core.snap_error_bits[21] ),
    .A2(net121),
    .B1(_1657_),
    .B2(\core.snap_overruns[5] ),
    .ZN(_1825_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3897_ (.A1(\core.bad_actual[5] ),
    .A2(_1663_),
    .B1(_1665_),
    .B2(\core.bad_expected[5] ),
    .ZN(_1826_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3898_ (.A1(_1824_),
    .A2(_1825_),
    .A3(_1826_),
    .ZN(_1827_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3899_ (.A1(\core.snap_framing[21] ),
    .A2(_1634_),
    .B1(net118),
    .B2(\core.rx_ready ),
    .C(_1827_),
    .ZN(_1828_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3900_ (.A1(\core.snap_bytes[5] ),
    .A2(_1643_),
    .B1(net114),
    .B2(\core.snap_error_bytes[5] ),
    .C1(_1662_),
    .C2(\core.snap_overruns[13] ),
    .ZN(_1829_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3901_ (.A1(\core.target_count[21] ),
    .A2(_1631_),
    .B1(_1644_),
    .B2(\core.snap_error_bits[29] ),
    .ZN(_1830_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3902_ (.A1(\core.snap_framing[13] ),
    .A2(_1645_),
    .B1(_1649_),
    .B2(\core.snap_framing[29] ),
    .ZN(_1831_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3903_ (.A1(_1822_),
    .A2(_1823_),
    .A3(_1830_),
    .A4(_1831_),
    .ZN(_1832_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3904_ (.A1(\core.snap_error_bits[5] ),
    .A2(_1605_),
    .B1(_1647_),
    .B2(\core.target_count[29] ),
    .C(_1832_),
    .ZN(_1833_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3905_ (.A1(_1817_),
    .A2(_1818_),
    .A3(_1819_),
    .A4(_1821_),
    .ZN(_1834_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3906_ (.A1(\core.rx_register[5] ),
    .A2(_1614_),
    .B1(_1659_),
    .B2(\core.snap_error_bits[13] ),
    .ZN(_1835_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3907_ (.A1(\core.snap_bytes[13] ),
    .A2(_1637_),
    .B1(_1655_),
    .B2(\core.tx_register[5] ),
    .C(_1834_),
    .ZN(_1836_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3908_ (.A1(\core.baud_div[5] ),
    .A2(_1656_),
    .B1(_1664_),
    .B2(\core.snap_error_bytes[13] ),
    .ZN(_1837_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3909_ (.A1(\core.snap_framing[5] ),
    .A2(_1627_),
    .B1(_1633_),
    .B2(\core.snap_bytes[21] ),
    .ZN(_1838_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3910_ (.A1(_1816_),
    .A2(_1820_),
    .A3(_1837_),
    .A4(_1838_),
    .ZN(_1839_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3911_ (.A1(\core.snap_overruns[21] ),
    .A2(_1624_),
    .B1(_1639_),
    .B2(\core.snap_bytes[29] ),
    .C(_1839_),
    .ZN(_1840_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and4_1 _3912_ (.A1(_1828_),
    .A2(_1835_),
    .A3(_1836_),
    .A4(_1840_),
    .Z(_1841_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3913_ (.A1(_1829_),
    .A2(_1833_),
    .A3(_1841_),
    .ZN(_1842_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3914_ (.A1(\core.spi_reply[4] ),
    .A2(net39),
    .B1(_1696_),
    .B2(_1842_),
    .ZN(_1843_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3915_ (.A1(\core.cs_pipe[1] ),
    .A2(_1843_),
    .ZN(_0222_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3916_ (.A1(\core.snap_bytes[3] ),
    .A2(net128),
    .B(_1601_),
    .ZN(_1844_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3917_ (.A1(\core.snap_bytes[11] ),
    .A2(net128),
    .Z(_1845_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3918_ (.A1(\core.snap_bytes[27] ),
    .A2(net128),
    .B(_1641_),
    .ZN(_1846_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3919_ (.A1(\core.snap_bytes[19] ),
    .A2(net128),
    .B(net117),
    .ZN(_1847_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3920_ (.A1(\core.bad_actual[6] ),
    .A2(_1663_),
    .ZN(_1848_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3921_ (.A1(\core.snap_error_bits[14] ),
    .A2(_1659_),
    .ZN(_1849_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3922_ (.A1(\core.snap_framing[14] ),
    .A2(_1645_),
    .B1(_1666_),
    .B2(\core.snap_overruns[30] ),
    .ZN(_1850_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3923_ (.A1(\core.snap_overruns[22] ),
    .A2(_1624_),
    .B1(_1631_),
    .B2(\core.target_count[22] ),
    .ZN(_1851_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3924_ (.A1(_1765_),
    .A2(_1849_),
    .ZN(_1852_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3925_ (.A1(\core.rx_register[6] ),
    .A2(_1614_),
    .B1(_1634_),
    .B2(\core.snap_framing[22] ),
    .C(_1852_),
    .ZN(_1853_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3926_ (.A1(_1850_),
    .A2(_1851_),
    .A3(_1853_),
    .ZN(_1854_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3927_ (.A1(\core.snap_error_bits[22] ),
    .A2(net121),
    .B1(_1665_),
    .B2(\core.bad_expected[6] ),
    .ZN(_1855_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3928_ (.A1(\core.snap_bytes[22] ),
    .A2(_1633_),
    .B1(_1655_),
    .B2(\core.tx_register[6] ),
    .ZN(_1856_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3929_ (.A1(\core.target_count[30] ),
    .A2(_1647_),
    .B1(net114),
    .B2(\core.snap_error_bytes[6] ),
    .ZN(_1857_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3930_ (.A1(\core.snap_error_bytes[22] ),
    .A2(_1621_),
    .B1(_1656_),
    .B2(\core.baud_div[6] ),
    .ZN(_1858_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3931_ (.A1(\core.target_count[6] ),
    .A2(_1611_),
    .B1(_1667_),
    .B2(\core.baud_div[14] ),
    .ZN(_1859_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3932_ (.A1(\core.snap_error_bits[6] ),
    .A2(_1605_),
    .B1(_1630_),
    .B2(\core.snap_error_bytes[30] ),
    .ZN(_1860_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3933_ (.A1(_1847_),
    .A2(_1848_),
    .A3(_1857_),
    .A4(_1860_),
    .ZN(_1861_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3934_ (.A1(\core.snap_framing[6] ),
    .A2(_1627_),
    .B1(net118),
    .B2(\core.overflow ),
    .C(_1861_),
    .ZN(_1862_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3935_ (.A1(\core.snap_bytes[30] ),
    .A2(_1639_),
    .B1(_1664_),
    .B2(\core.snap_error_bytes[14] ),
    .ZN(_1863_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3936_ (.A1(\core.snap_bytes[14] ),
    .A2(_1637_),
    .B1(_1668_),
    .B2(\core.target_count[14] ),
    .ZN(_1864_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3937_ (.A1(_1855_),
    .A2(_1863_),
    .A3(_1864_),
    .ZN(_1865_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3938_ (.A1(\core.snap_overruns[6] ),
    .A2(_1657_),
    .B1(_1845_),
    .B2(net116),
    .C(_1865_),
    .ZN(_1866_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3939_ (.A1(\core.snap_bytes[6] ),
    .A2(_1643_),
    .B1(_1662_),
    .B2(\core.snap_overruns[14] ),
    .ZN(_1867_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3940_ (.A1(_1856_),
    .A2(_1867_),
    .ZN(_1868_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3941_ (.A1(\core.snap_error_bits[30] ),
    .A2(net119),
    .B1(_1649_),
    .B2(\core.snap_framing[30] ),
    .C(_1868_),
    .ZN(_1869_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3942_ (.A1(_1844_),
    .A2(_1846_),
    .A3(_1866_),
    .A4(_1869_),
    .ZN(_1870_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3943_ (.A1(_1854_),
    .A2(_1870_),
    .ZN(_1871_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3944_ (.A1(_1858_),
    .A2(_1859_),
    .A3(_1862_),
    .A4(_1871_),
    .ZN(_1872_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3945_ (.A1(\core.spi_reply[5] ),
    .A2(net39),
    .B1(_1696_),
    .B2(_1872_),
    .ZN(_1873_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3946_ (.A1(\core.cs_pipe[1] ),
    .A2(_1873_),
    .ZN(_0223_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3947_ (.A1(\core.snap_bytes[20] ),
    .A2(_1595_),
    .B(_1650_),
    .ZN(_1874_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3948_ (.A1(\core.snap_bytes[12] ),
    .A2(net128),
    .B(net116),
    .ZN(_1875_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3949_ (.A1(\core.snap_bytes[28] ),
    .A2(net128),
    .B(_1641_),
    .ZN(_1876_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3950_ (.A1(\core.snap_bytes[4] ),
    .A2(net128),
    .Z(_1877_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3951_ (.A1(\core.snap_framing[7] ),
    .A2(_1627_),
    .B1(_1634_),
    .B2(\core.snap_framing[23] ),
    .ZN(_1878_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3952_ (.A1(\core.snap_error_bytes[23] ),
    .A2(_1621_),
    .B1(_1659_),
    .B2(\core.snap_error_bits[15] ),
    .ZN(_1879_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3953_ (.A1(_1765_),
    .A2(_1876_),
    .A3(_1878_),
    .A4(_1879_),
    .ZN(_1880_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3954_ (.A1(\core.target_count[31] ),
    .A2(_1647_),
    .B1(_1649_),
    .B2(\core.snap_framing[31] ),
    .C(_1880_),
    .ZN(_1881_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3955_ (.A1(\core.rx_register[7] ),
    .A2(net122),
    .B1(net114),
    .B2(\core.snap_error_bytes[7] ),
    .C1(_1662_),
    .C2(\core.snap_overruns[15] ),
    .ZN(_1882_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3956_ (.A1(\core.snap_bytes[31] ),
    .A2(_1639_),
    .B1(net118),
    .B2(\core.command_error ),
    .ZN(_1883_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3957_ (.A1(_1874_),
    .A2(_1881_),
    .A3(_1882_),
    .A4(_1883_),
    .ZN(_1884_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3958_ (.A1(\core.snap_error_bits[23] ),
    .A2(_1625_),
    .B1(_1637_),
    .B2(\core.snap_bytes[15] ),
    .ZN(_1885_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3959_ (.A1(\core.snap_bytes[23] ),
    .A2(_1633_),
    .B1(_1645_),
    .B2(\core.snap_framing[15] ),
    .C1(_1667_),
    .C2(\core.baud_div[15] ),
    .ZN(_1886_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3960_ (.A1(\core.snap_bytes[7] ),
    .A2(_1643_),
    .B1(_1656_),
    .B2(\core.baud_div[7] ),
    .ZN(_1887_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3961_ (.A1(\core.snap_error_bytes[31] ),
    .A2(_1630_),
    .B1(_1631_),
    .B2(\core.target_count[23] ),
    .ZN(_1888_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3962_ (.A1(_1885_),
    .A2(_1887_),
    .A3(_1888_),
    .ZN(_1889_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _3963_ (.A1(\core.bad_actual[7] ),
    .A2(_1663_),
    .B1(_1665_),
    .B2(\core.bad_expected[7] ),
    .C(_1889_),
    .ZN(_1890_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _3964_ (.A1(_1875_),
    .A2(_1886_),
    .A3(_1890_),
    .ZN(_1891_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3965_ (.A1(\core.snap_error_bits[7] ),
    .A2(_1605_),
    .B1(_1877_),
    .B2(_1601_),
    .C1(_1655_),
    .C2(\core.tx_register[7] ),
    .ZN(_1892_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3966_ (.A1(\core.snap_overruns[23] ),
    .A2(_1624_),
    .B1(_1668_),
    .B2(\core.target_count[15] ),
    .ZN(_1893_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi222_1 _3967_ (.A1(\core.target_count[7] ),
    .A2(_1611_),
    .B1(_1644_),
    .B2(\core.snap_error_bits[31] ),
    .C1(_1664_),
    .C2(\core.snap_error_bytes[15] ),
    .ZN(_1894_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _3968_ (.A1(\core.snap_overruns[7] ),
    .A2(_1657_),
    .B1(_1666_),
    .B2(\core.snap_overruns[31] ),
    .ZN(_1895_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _3969_ (.A1(_1892_),
    .A2(_1893_),
    .A3(_1894_),
    .A4(_1895_),
    .ZN(_1896_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _3970_ (.A1(_1884_),
    .A2(_1891_),
    .A3(_1896_),
    .B(_1696_),
    .ZN(_1897_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3971_ (.A1(\core.spi_reply[6] ),
    .A2(net40),
    .ZN(_1898_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3972_ (.A1(_1897_),
    .A2(_1898_),
    .B(\core.cs_pipe[1] ),
    .ZN(_0224_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _3973_ (.A1(net100),
    .A2(_0007_),
    .Z(_0034_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3974_ (.A1(net100),
    .A2(_0532_),
    .ZN(_0033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3975_ (.A1(\core.rx.rx_sync ),
    .A2(_0411_),
    .ZN(_1899_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3976_ (.A1(\core.rx.busy ),
    .A2(_1899_),
    .B(_0482_),
    .ZN(_1900_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3977_ (.I(_1900_),
    .ZN(_0309_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3978_ (.A1(\core.rx.busy ),
    .A2(net36),
    .B(_1899_),
    .ZN(_1901_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _3979_ (.I(_1901_),
    .ZN(_1902_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3980_ (.A1(\core.rx.phase[0] ),
    .A2(_1901_),
    .ZN(_1903_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3981_ (.A1(\core.rx.phase[0] ),
    .A2(_0477_),
    .B(_1903_),
    .ZN(_0310_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3982_ (.A1(\core.rx.phase[1] ),
    .A2(_1901_),
    .ZN(_1904_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _3983_ (.A1(\core.rx.phase[0] ),
    .A2(\core.rx.phase[1] ),
    .ZN(_1905_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3984_ (.A1(_0477_),
    .A2(_1905_),
    .B(_1904_),
    .ZN(_0311_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3985_ (.A1(\core.rx.phase[1] ),
    .A2(\core.rx.phase[2] ),
    .ZN(_1906_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and3_1 _3986_ (.A1(\core.rx.phase[0] ),
    .A2(\core.rx.phase[1] ),
    .A3(\core.rx.phase[2] ),
    .Z(_1907_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _3987_ (.A1(\core.rx.phase[0] ),
    .A2(\core.rx.phase[1] ),
    .B(\core.rx.phase[2] ),
    .ZN(_1908_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _3988_ (.A1(_0477_),
    .A2(_1907_),
    .A3(_1908_),
    .B1(_1902_),
    .B2(_1980_),
    .ZN(_0312_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3989_ (.A1(\core.rx.rx_sync ),
    .A2(_0411_),
    .B(\core.rx.phase[3] ),
    .ZN(_1909_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3990_ (.A1(\core.rx.phase[3] ),
    .A2(_1907_),
    .ZN(_1910_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3991_ (.A1(_0477_),
    .A2(_1910_),
    .ZN(_1911_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or2_1 _3992_ (.A1(_0477_),
    .A2(_1910_),
    .Z(_1912_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _3993_ (.A1(\core.rx.phase[3] ),
    .A2(_1907_),
    .ZN(_1913_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _3994_ (.A1(_0477_),
    .A2(_1909_),
    .B(_1911_),
    .C(_1913_),
    .ZN(_0313_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3995_ (.A1(\core.rx.busy ),
    .A2(_1910_),
    .ZN(_1914_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3996_ (.A1(_1902_),
    .A2(_1914_),
    .ZN(_1915_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3997_ (.A1(\core.rx.bit_index[0] ),
    .A2(_1915_),
    .ZN(_1916_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _3998_ (.A1(\core.rx.bit_index[0] ),
    .A2(_1912_),
    .B(_1916_),
    .ZN(_0314_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _3999_ (.A1(\core.rx.bit_index[1] ),
    .A2(_1915_),
    .ZN(_1917_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _4000_ (.A1(_0469_),
    .A2(_0471_),
    .A3(_1912_),
    .B(_1917_),
    .ZN(_0315_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4001_ (.A1(_0475_),
    .A2(_1911_),
    .B(_1915_),
    .ZN(_1918_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4002_ (.A1(_0469_),
    .A2(_1911_),
    .ZN(_1919_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4003_ (.A1(_1976_),
    .A2(_1919_),
    .B(_1918_),
    .ZN(_0316_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _4004_ (.A1(\core.rx.bit_index[2] ),
    .A2(_1981_),
    .A3(_0469_),
    .A4(_1911_),
    .ZN(_1920_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4005_ (.A1(_1981_),
    .A2(_1918_),
    .B(_1920_),
    .ZN(_0317_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _4006_ (.A1(\core.rx.phase[3] ),
    .A2(_1901_),
    .A3(_1906_),
    .ZN(_1921_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _4007_ (.I(_1921_),
    .ZN(_1922_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _4008_ (.A1(\core.rx.ones[0] ),
    .A2(\core.rx.rx_sync ),
    .A3(_1921_),
    .ZN(_1923_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4009_ (.A1(_1915_),
    .A2(_1923_),
    .ZN(_1924_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4010_ (.A1(_1915_),
    .A2(_1922_),
    .ZN(_1925_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4011_ (.A1(\core.rx.rx_sync ),
    .A2(_1925_),
    .B(\core.rx.ones[0] ),
    .ZN(_1926_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4012_ (.A1(_1924_),
    .A2(_1926_),
    .ZN(_0318_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _4013_ (.A1(_1978_),
    .A2(\core.rx.busy ),
    .A3(_1910_),
    .ZN(_1927_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _4014_ (.A1(_1978_),
    .A2(_1923_),
    .B1(_1924_),
    .B2(_1927_),
    .ZN(_0319_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4015_ (.A1(\core.tx.bit_index[2] ),
    .A2(_0534_),
    .ZN(_1928_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4016_ (.A1(_0540_),
    .A2(_1928_),
    .B(_0486_),
    .ZN(_0320_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _4017_ (.A1(_0533_),
    .A2(_0537_),
    .Z(_1929_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _4018_ (.A1(\core.tx.bit_index[0] ),
    .A2(_1983_),
    .A3(\core.tx.bit_index[2] ),
    .A4(\core.tx.bit_index[3] ),
    .ZN(_1930_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _4019_ (.A1(\core.tx.busy ),
    .A2(net35),
    .A3(_1930_),
    .ZN(_1931_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4020_ (.A1(\core.tx.phase[0] ),
    .A2(_1929_),
    .ZN(_1932_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4021_ (.A1(\core.tx.phase[0] ),
    .A2(_1931_),
    .B(_1932_),
    .ZN(_0321_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4022_ (.A1(\core.tx.phase[1] ),
    .A2(_1929_),
    .ZN(_1933_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _4023_ (.A1(\core.tx.phase[0] ),
    .A2(\core.tx.phase[1] ),
    .ZN(_1934_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4024_ (.A1(_1931_),
    .A2(_1934_),
    .B(_1933_),
    .ZN(_0322_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4025_ (.A1(\core.tx.phase[2] ),
    .A2(_1929_),
    .ZN(_1935_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4026_ (.A1(\core.tx.phase[0] ),
    .A2(\core.tx.phase[1] ),
    .B(\core.tx.phase[2] ),
    .ZN(_1936_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _4027_ (.A1(_0538_),
    .A2(_1931_),
    .A3(_1936_),
    .B(_1935_),
    .ZN(_0323_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4028_ (.A1(\core.tx.phase[3] ),
    .A2(_0538_),
    .ZN(_1937_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _4029_ (.A1(_0539_),
    .A2(_1930_),
    .Z(_1938_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4030_ (.A1(_1931_),
    .A2(_1937_),
    .ZN(_1939_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _4031_ (.A1(\core.tx.phase[3] ),
    .A2(_1929_),
    .B1(_1939_),
    .B2(_0539_),
    .ZN(_1940_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _4032_ (.I(_1940_),
    .ZN(_0324_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai31_1 _4033_ (.A1(_0537_),
    .A2(_1928_),
    .A3(_1938_),
    .B(_0533_),
    .ZN(_1941_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4034_ (.A1(\core.tx.bit_index[0] ),
    .A2(_1941_),
    .ZN(_1942_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _4035_ (.A1(\core.tx.bit_index[0] ),
    .A2(_1941_),
    .Z(_1943_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4036_ (.A1(\core.tx.busy ),
    .A2(_1943_),
    .B(_1942_),
    .ZN(_0325_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _4037_ (.A1(\core.tx.bit_index[1] ),
    .A2(_1943_),
    .Z(_1944_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4038_ (.A1(\core.tx.bit_index[1] ),
    .A2(_1943_),
    .B(_0533_),
    .ZN(_1945_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4039_ (.A1(_1944_),
    .A2(_1945_),
    .ZN(_0326_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4040_ (.A1(\core.tx.bit_index[2] ),
    .A2(_1944_),
    .ZN(_1946_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xnor2_1 _4041_ (.A1(\core.tx.bit_index[2] ),
    .A2(_1944_),
    .ZN(_1947_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4042_ (.A1(_0533_),
    .A2(_1947_),
    .ZN(_0327_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _4043_ (.A1(\core.tx.bit_index[3] ),
    .A2(_1946_),
    .Z(_1948_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4044_ (.A1(_0533_),
    .A2(_1948_),
    .ZN(_0328_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4045_ (.A1(\core.phy_tx ),
    .A2(_0541_),
    .ZN(_1949_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _4046_ (.A1(_1984_),
    .A2(_0542_),
    .B(_1949_),
    .C(_0533_),
    .ZN(_0329_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4047_ (.A1(_0551_),
    .A2(_0766_),
    .B(_0403_),
    .ZN(_0330_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand4_1 _4048_ (.A1(\core.bus_wr ),
    .A2(_0489_),
    .A3(_0553_),
    .A4(_0905_),
    .ZN(_1950_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4049_ (.A1(boost),
    .A2(_1950_),
    .ZN(_1951_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4050_ (.A1(_1985_),
    .A2(_1950_),
    .B(_1951_),
    .ZN(_0331_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor4_1 _4051_ (.A1(\core.bus_data[1] ),
    .A2(_0508_),
    .A3(_0519_),
    .A4(_0912_),
    .ZN(_1952_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4052_ (.A1(\core.bus_data[0] ),
    .A2(_1952_),
    .ZN(_1953_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4053_ (.A1(_1998_),
    .A2(_1952_),
    .B(_1953_),
    .ZN(_0332_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__or4_1 _4054_ (.A1(_1991_),
    .A2(_0490_),
    .A3(_0908_),
    .A4(_0910_),
    .Z(_1954_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4055_ (.A1(\core.pattern[0] ),
    .A2(_1954_),
    .ZN(_1955_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4056_ (.A1(_1985_),
    .A2(_1954_),
    .B(_1955_),
    .ZN(_0333_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _4057_ (.I0(net161),
    .I1(\core.pattern[1] ),
    .S(_1954_),
    .Z(_0334_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4058_ (.A1(\core.pattern[2] ),
    .A2(_1954_),
    .ZN(_1956_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4059_ (.A1(_1986_),
    .A2(_1954_),
    .B(_1956_),
    .ZN(_0335_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4060_ (.A1(_0404_),
    .A2(_0932_),
    .B(net13),
    .ZN(_0336_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4061_ (.A1(\core.cs_pipe[1] ),
    .A2(_0526_),
    .ZN(_1957_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _4062_ (.I0(_0530_),
    .I1(_1957_),
    .S(\core.spi_count[0] ),
    .Z(_0337_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__xor2_1 _4063_ (.A1(\core.spi_count[0] ),
    .A2(\core.spi_count[1] ),
    .Z(_1958_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _4064_ (.A1(\core.spi_count[1] ),
    .A2(_1957_),
    .B1(_1958_),
    .B2(_0530_),
    .ZN(_1959_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _4065_ (.I(_1959_),
    .ZN(_0338_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4066_ (.A1(_0527_),
    .A2(_0530_),
    .B(\core.spi_count[2] ),
    .ZN(_1960_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor3_1 _4067_ (.A1(\core.cs_pipe[1] ),
    .A2(_0529_),
    .A3(_1960_),
    .ZN(_0339_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand3_1 _4068_ (.A1(_1993_),
    .A2(\core.spi_count[3] ),
    .A3(_0528_),
    .ZN(_1961_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4069_ (.A1(\core.spi_count[3] ),
    .A2(_0531_),
    .B(_1961_),
    .ZN(_0340_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4070_ (.A1(\core.spi_count[4] ),
    .A2(_1993_),
    .ZN(_1962_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4071_ (.A1(_0532_),
    .A2(_1962_),
    .ZN(_0341_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4072_ (.A1(\core.incoming_address[0] ),
    .A2(_0530_),
    .ZN(_1963_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4073_ (.A1(_0399_),
    .A2(_0530_),
    .B(_1963_),
    .ZN(_0342_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4074_ (.A1(\core.incoming_address[2] ),
    .A2(_0530_),
    .ZN(_1964_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4075_ (.A1(_0399_),
    .A2(_0530_),
    .B(_1964_),
    .ZN(_0343_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4076_ (.A1(\core.incoming_address[2] ),
    .A2(_0530_),
    .ZN(_1965_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4077_ (.A1(_0401_),
    .A2(_0530_),
    .B(_1965_),
    .ZN(_0344_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4078_ (.A1(\core.incoming_address[4] ),
    .A2(_0530_),
    .ZN(_1966_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4079_ (.A1(_0401_),
    .A2(_0530_),
    .B(_1966_),
    .ZN(_0345_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _4080_ (.A1(\core.incoming_address[4] ),
    .A2(_0530_),
    .ZN(_1967_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _4081_ (.A1(_0402_),
    .A2(_0530_),
    .B(_1967_),
    .ZN(_0346_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4082_ (.A1(\core.incoming_address[6] ),
    .A2(_0530_),
    .ZN(_1968_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _4083_ (.A1(_0402_),
    .A2(_0530_),
    .B(_1968_),
    .ZN(_0347_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__mux2_2 _4084_ (.I0(\core.spi_shift[6] ),
    .I1(\core.incoming_address[6] ),
    .S(_0530_),
    .Z(_0348_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _4085_ (.A1(_0479_),
    .A2(_0485_),
    .ZN(_0006_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4086_ (.CLK(delaynet_0_clk),
    .E(_0010_),
    .TE(net66),
    .Q(_2025_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4086__67 (.ZN(net66),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4087_ (.CLK(delaynet_0_clk),
    .E(_0011_),
    .TE(net65),
    .Q(_2026_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4087__66 (.ZN(net65),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4088_ (.CLK(delaynet_1_clk),
    .E(_0012_),
    .TE(net64),
    .Q(_2027_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4088__65 (.ZN(net64),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4089_ (.CLK(delaynet_1_clk),
    .E(_0013_),
    .TE(net63),
    .Q(_2028_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4089__64 (.ZN(net63),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4090_ (.CLK(delaynet_1_clk),
    .E(_0253_),
    .TE(net62),
    .Q(_2029_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4090__63 (.ZN(net62),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4091_ (.CLK(delaynet_0_clk),
    .E(_0014_),
    .TE(net61),
    .Q(_2030_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4091__62 (.ZN(net61),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4092_ (.CLK(delaynet_0_clk),
    .E(net112),
    .TE(net),
    .Q(_2031_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4092__61 (.ZN(net),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4093_ (.CLK(delaynet_0_clk),
    .E(net113),
    .TE(net75),
    .Q(_2032_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4093__76 (.ZN(net75),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4094_ (.CLK(clknet_1_1__leaf_clk),
    .E(_0254_),
    .TE(net74),
    .Q(_2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4094__75 (.ZN(net74),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4095_ (.CLK(delaynet_1_clk),
    .E(_0004_),
    .TE(net73),
    .Q(_2034_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4095__74 (.ZN(net73),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4096_ (.CLK(delaynet_1_clk),
    .E(_0005_),
    .TE(net71),
    .Q(_2035_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4096__72 (.ZN(net71),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4097_ (.CLK(delaynet_1_clk),
    .E(_0006_),
    .TE(net70),
    .Q(_2036_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4097__71 (.ZN(net70),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4098_ (.CLK(delaynet_0_clk),
    .E(_0007_),
    .TE(net69),
    .Q(_2037_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4098__70 (.ZN(net69),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4099_ (.CLK(delaynet_0_clk),
    .E(_0008_),
    .TE(net68),
    .Q(_2038_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4099__69 (.ZN(net68),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 _4100_ (.CLK(delaynet_0_clk),
    .E(_0009_),
    .TE(net72),
    .Q(_2039_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel _4100__73 (.ZN(net72),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4101_ (.D(\core.timeout_seen ),
    .CLK(clknet_4_7_0__2033_),
    .Q(\core.snap_timeouts[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4102_ (.D(\core.checked_bytes[0] ),
    .CLK(clknet_4_13_0__2033_),
    .Q(\core.snap_bytes[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4103_ (.D(\core.checked_bytes[1] ),
    .CLK(clknet_4_11_0__2033_),
    .Q(\core.snap_bytes[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4104_ (.D(\core.checked_bytes[2] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_bytes[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4105_ (.D(\core.checked_bytes[3] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_bytes[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4106_ (.D(\core.checked_bytes[4] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_bytes[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4107_ (.D(\core.checked_bytes[5] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_bytes[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4108_ (.D(\core.checked_bytes[6] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_bytes[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4109_ (.D(\core.checked_bytes[7] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_bytes[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4110_ (.D(\core.checked_bytes[8] ),
    .CLK(clknet_4_12_0__2033_),
    .Q(\core.snap_bytes[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4111_ (.D(\core.checked_bytes[9] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_bytes[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4112_ (.D(\core.checked_bytes[10] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_bytes[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4113_ (.D(\core.checked_bytes[11] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_bytes[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4114_ (.D(\core.checked_bytes[12] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_bytes[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4115_ (.D(\core.checked_bytes[13] ),
    .CLK(clknet_4_13_0__2033_),
    .Q(\core.snap_bytes[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4116_ (.D(\core.checked_bytes[14] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_bytes[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4117_ (.D(\core.checked_bytes[15] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_bytes[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4118_ (.D(\core.checked_bytes[16] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_bytes[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4119_ (.D(\core.checked_bytes[17] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_bytes[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4120_ (.D(\core.checked_bytes[18] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_bytes[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4121_ (.D(\core.checked_bytes[19] ),
    .CLK(clknet_4_3_0__2033_),
    .Q(\core.snap_bytes[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4122_ (.D(\core.checked_bytes[20] ),
    .CLK(clknet_4_11_0__2033_),
    .Q(\core.snap_bytes[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4123_ (.D(\core.checked_bytes[21] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_bytes[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4124_ (.D(\core.checked_bytes[22] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_bytes[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4125_ (.D(\core.checked_bytes[23] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_bytes[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4126_ (.D(\core.checked_bytes[24] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_bytes[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4127_ (.D(\core.checked_bytes[25] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_bytes[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4128_ (.D(\core.checked_bytes[26] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_bytes[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4129_ (.D(\core.checked_bytes[27] ),
    .CLK(clknet_4_7_0__2033_),
    .Q(\core.snap_bytes[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4130_ (.D(\core.checked_bytes[28] ),
    .CLK(clknet_4_11_0__2033_),
    .Q(\core.snap_bytes[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4131_ (.D(\core.checked_bytes[29] ),
    .CLK(clknet_4_12_0__2033_),
    .Q(\core.snap_bytes[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4132_ (.D(\core.checked_bytes[30] ),
    .CLK(clknet_4_12_0__2033_),
    .Q(\core.snap_bytes[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4133_ (.D(\core.checked_bytes[31] ),
    .CLK(clknet_4_11_0__2033_),
    .Q(\core.snap_bytes[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4134_ (.D(\core.error_bytes[0] ),
    .CLK(clknet_4_10_0__2033_),
    .Q(\core.snap_error_bytes[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4135_ (.D(\core.error_bytes[1] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_error_bytes[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4136_ (.D(\core.error_bytes[2] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_error_bytes[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4137_ (.D(\core.error_bytes[3] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bytes[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4138_ (.D(\core.error_bytes[4] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_error_bytes[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4139_ (.D(\core.error_bytes[5] ),
    .CLK(clknet_4_12_0__2033_),
    .Q(\core.snap_error_bytes[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4140_ (.D(\core.error_bytes[6] ),
    .CLK(clknet_4_10_0__2033_),
    .Q(\core.snap_error_bytes[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4141_ (.D(\core.error_bytes[7] ),
    .CLK(clknet_4_10_0__2033_),
    .Q(\core.snap_error_bytes[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4142_ (.D(\core.error_bytes[8] ),
    .CLK(clknet_4_13_0__2033_),
    .Q(\core.snap_error_bytes[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4143_ (.D(\core.error_bytes[9] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_error_bytes[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4144_ (.D(\core.error_bytes[10] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_error_bytes[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4145_ (.D(\core.error_bytes[11] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bytes[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4146_ (.D(\core.error_bytes[12] ),
    .CLK(clknet_4_10_0__2033_),
    .Q(\core.snap_error_bytes[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4147_ (.D(\core.error_bytes[13] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_error_bytes[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4148_ (.D(\core.error_bytes[14] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_error_bytes[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4149_ (.D(\core.error_bytes[15] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_error_bytes[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4150_ (.D(\core.error_bytes[16] ),
    .CLK(clknet_4_13_0__2033_),
    .Q(\core.snap_error_bytes[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4151_ (.D(\core.error_bytes[17] ),
    .CLK(clknet_4_10_0__2033_),
    .Q(\core.snap_error_bytes[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4152_ (.D(\core.error_bytes[18] ),
    .CLK(clknet_4_10_0__2033_),
    .Q(\core.snap_error_bytes[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4153_ (.D(\core.error_bytes[19] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_error_bytes[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4154_ (.D(\core.error_bytes[20] ),
    .CLK(clknet_4_11_0__2033_),
    .Q(\core.snap_error_bytes[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4155_ (.D(\core.error_bytes[21] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_error_bytes[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4156_ (.D(\core.error_bytes[22] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_error_bytes[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4157_ (.D(\core.error_bytes[23] ),
    .CLK(clknet_4_3_0__2033_),
    .Q(\core.snap_error_bytes[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4158_ (.D(\core.error_bytes[24] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_error_bytes[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4159_ (.D(\core.error_bytes[25] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_error_bytes[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4160_ (.D(\core.error_bytes[26] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bytes[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4161_ (.D(\core.error_bytes[27] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bytes[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4162_ (.D(\core.error_bytes[28] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_error_bytes[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4163_ (.D(\core.error_bytes[29] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bytes[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4164_ (.D(\core.error_bytes[30] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bytes[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4165_ (.D(\core.error_bytes[31] ),
    .CLK(clknet_4_13_0__2033_),
    .Q(\core.snap_error_bytes[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4166_ (.D(\core.error_bits[0] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_error_bits[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4167_ (.D(\core.error_bits[1] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_error_bits[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4168_ (.D(\core.error_bits[2] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bits[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4169_ (.D(\core.error_bits[3] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_error_bits[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4170_ (.D(\core.error_bits[4] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_error_bits[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4171_ (.D(\core.error_bits[5] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_error_bits[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4172_ (.D(\core.error_bits[6] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bits[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4173_ (.D(\core.error_bits[7] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_error_bits[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4174_ (.D(\core.error_bits[8] ),
    .CLK(clknet_4_12_0__2033_),
    .Q(\core.snap_error_bits[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4175_ (.D(\core.error_bits[9] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_error_bits[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4176_ (.D(\core.error_bits[10] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_error_bits[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4177_ (.D(\core.error_bits[11] ),
    .CLK(clknet_4_7_0__2033_),
    .Q(\core.snap_error_bits[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4178_ (.D(\core.error_bits[12] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_error_bits[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4179_ (.D(\core.error_bits[13] ),
    .CLK(clknet_4_3_0__2033_),
    .Q(\core.snap_error_bits[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4180_ (.D(\core.error_bits[14] ),
    .CLK(clknet_4_3_0__2033_),
    .Q(\core.snap_error_bits[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4181_ (.D(\core.error_bits[15] ),
    .CLK(clknet_4_3_0__2033_),
    .Q(\core.snap_error_bits[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4182_ (.D(\core.error_bits[16] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_error_bits[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4183_ (.D(\core.error_bits[17] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_error_bits[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4184_ (.D(\core.error_bits[18] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_error_bits[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4185_ (.D(\core.error_bits[19] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_error_bits[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4186_ (.D(\core.error_bits[20] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_error_bits[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4187_ (.D(\core.error_bits[21] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_error_bits[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4188_ (.D(\core.error_bits[22] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_error_bits[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4189_ (.D(\core.error_bits[23] ),
    .CLK(clknet_4_7_0__2033_),
    .Q(\core.snap_error_bits[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4190_ (.D(\core.error_bits[24] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_error_bits[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4191_ (.D(\core.error_bits[25] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_error_bits[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4192_ (.D(\core.error_bits[26] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_error_bits[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4193_ (.D(\core.error_bits[27] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_error_bits[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4194_ (.D(\core.error_bits[28] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_error_bits[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4195_ (.D(\core.error_bits[29] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_error_bits[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4196_ (.D(\core.error_bits[30] ),
    .CLK(clknet_4_3_0__2033_),
    .Q(\core.snap_error_bits[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4197_ (.D(\core.error_bits[31] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_error_bits[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4198_ (.D(\core.framing_errors[0] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_framing[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4199_ (.D(\core.framing_errors[1] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_framing[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4200_ (.D(\core.framing_errors[2] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_framing[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4201_ (.D(\core.framing_errors[3] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_framing[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4202_ (.D(\core.framing_errors[4] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_framing[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4203_ (.D(\core.framing_errors[5] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_framing[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4204_ (.D(\core.framing_errors[6] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_framing[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4205_ (.D(\core.framing_errors[7] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_framing[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4206_ (.D(\core.framing_errors[8] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_framing[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4207_ (.D(\core.framing_errors[9] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_framing[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4208_ (.D(\core.framing_errors[10] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_framing[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4209_ (.D(\core.framing_errors[11] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_framing[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4210_ (.D(\core.framing_errors[12] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_framing[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4211_ (.D(\core.framing_errors[13] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_framing[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4212_ (.D(\core.framing_errors[14] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_framing[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4213_ (.D(\core.framing_errors[15] ),
    .CLK(clknet_4_7_0__2033_),
    .Q(\core.snap_framing[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4214_ (.D(\core.framing_errors[16] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_framing[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4215_ (.D(\core.framing_errors[17] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_framing[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4216_ (.D(\core.framing_errors[18] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_framing[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4217_ (.D(\core.framing_errors[19] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_framing[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4218_ (.D(\core.framing_errors[20] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_framing[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4219_ (.D(\core.framing_errors[21] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_framing[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4220_ (.D(\core.framing_errors[22] ),
    .CLK(clknet_4_2_0__2033_),
    .Q(\core.snap_framing[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4221_ (.D(\core.framing_errors[23] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_framing[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4222_ (.D(\core.framing_errors[24] ),
    .CLK(clknet_4_7_0__2033_),
    .Q(\core.snap_framing[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4223_ (.D(\core.framing_errors[25] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_framing[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4224_ (.D(\core.framing_errors[26] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_framing[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4225_ (.D(\core.framing_errors[27] ),
    .CLK(clknet_4_3_0__2033_),
    .Q(\core.snap_framing[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4226_ (.D(\core.framing_errors[28] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_framing[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4227_ (.D(\core.framing_errors[29] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_framing[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4228_ (.D(\core.framing_errors[30] ),
    .CLK(clknet_4_4_0__2033_),
    .Q(\core.snap_framing[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4229_ (.D(\core.framing_errors[31] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_framing[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4230_ (.D(\core.overruns[0] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_overruns[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4231_ (.D(\core.overruns[1] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_overruns[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4232_ (.D(\core.overruns[2] ),
    .CLK(clknet_4_5_0__2033_),
    .Q(\core.snap_overruns[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4233_ (.D(\core.overruns[3] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4234_ (.D(\core.overruns[4] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_overruns[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4235_ (.D(\core.overruns[5] ),
    .CLK(clknet_4_0_0__2033_),
    .Q(\core.snap_overruns[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4236_ (.D(\core.overruns[6] ),
    .CLK(clknet_4_6_0__2033_),
    .Q(\core.snap_overruns[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4237_ (.D(\core.overruns[7] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_overruns[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4238_ (.D(\core.overruns[8] ),
    .CLK(clknet_4_13_0__2033_),
    .Q(\core.snap_overruns[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4239_ (.D(\core.overruns[9] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4240_ (.D(\core.overruns[10] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4241_ (.D(\core.overruns[11] ),
    .CLK(clknet_4_7_0__2033_),
    .Q(\core.snap_overruns[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4242_ (.D(\core.overruns[12] ),
    .CLK(clknet_4_10_0__2033_),
    .Q(\core.snap_overruns[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4243_ (.D(\core.overruns[13] ),
    .CLK(clknet_4_12_0__2033_),
    .Q(\core.snap_overruns[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4244_ (.D(\core.overruns[14] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_overruns[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4245_ (.D(\core.overruns[15] ),
    .CLK(clknet_4_11_0__2033_),
    .Q(\core.snap_overruns[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4246_ (.D(\core.overruns[16] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4247_ (.D(\core.overruns[17] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4248_ (.D(\core.overruns[18] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4249_ (.D(\core.overruns[19] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4250_ (.D(\core.overruns[20] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_overruns[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4251_ (.D(\core.overruns[21] ),
    .CLK(clknet_4_14_0__2033_),
    .Q(\core.snap_overruns[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4252_ (.D(\core.overruns[22] ),
    .CLK(clknet_4_11_0__2033_),
    .Q(\core.snap_overruns[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4253_ (.D(\core.overruns[23] ),
    .CLK(clknet_4_10_0__2033_),
    .Q(\core.snap_overruns[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4254_ (.D(\core.overruns[24] ),
    .CLK(clknet_4_8_0__2033_),
    .Q(\core.snap_overruns[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4255_ (.D(\core.overruns[25] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4256_ (.D(\core.overruns[26] ),
    .CLK(clknet_4_3_0__2033_),
    .Q(\core.snap_overruns[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4257_ (.D(\core.overruns[27] ),
    .CLK(clknet_4_12_0__2033_),
    .Q(\core.snap_overruns[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4258_ (.D(\core.overruns[28] ),
    .CLK(clknet_4_13_0__2033_),
    .Q(\core.snap_overruns[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4259_ (.D(\core.overruns[29] ),
    .CLK(clknet_4_15_0__2033_),
    .Q(\core.snap_overruns[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4260_ (.D(\core.overruns[30] ),
    .CLK(clknet_4_1_0__2033_),
    .Q(\core.snap_overruns[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _4261_ (.D(\core.overruns[31] ),
    .CLK(clknet_4_9_0__2033_),
    .Q(\core.snap_overruns[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4262_ (.D(_0330_),
    .RN(net45),
    .CLK(clknet_leaf_18_balanced_always_clk),
    .Q(\core.snapshot_valid ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4263_ (.D(_0331_),
    .RN(net46),
    .CLK(clknet_leaf_22_balanced_always_clk),
    .Q(boost),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4264_ (.D(\core.bus_data[0] ),
    .RN(net48),
    .CLK(clknet_1_0__leaf__2032_),
    .Q(\core.baud_div[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4265_ (.D(\core.bus_data[1] ),
    .RN(net48),
    .CLK(clknet_1_1__leaf__2032_),
    .Q(\core.baud_div[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4266_ (.D(net162),
    .RN(net48),
    .CLK(clknet_1_0__leaf__2032_),
    .Q(\core.baud_div[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4267_ (.D(\core.bus_data[3] ),
    .RN(net48),
    .CLK(clknet_1_1__leaf__2032_),
    .Q(\core.baud_div[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4268_ (.D(\core.bus_data[4] ),
    .RN(net49),
    .CLK(clknet_1_0__leaf__2032_),
    .Q(\core.baud_div[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4269_ (.D(\core.bus_data[5] ),
    .RN(net48),
    .CLK(clknet_1_0__leaf__2032_),
    .Q(\core.baud_div[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4270_ (.D(\core.bus_data[6] ),
    .RN(net48),
    .CLK(clknet_1_1__leaf__2032_),
    .Q(\core.baud_div[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4271_ (.D(\core.bus_data[7] ),
    .RN(net48),
    .CLK(clknet_1_1__leaf__2032_),
    .Q(\core.baud_div[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4272_ (.D(\core.bus_data[0] ),
    .SETN(net46),
    .CLK(clknet_1_1__leaf__2031_),
    .Q(\core.baud_div[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4273_ (.D(\core.bus_data[1] ),
    .RN(net45),
    .CLK(clknet_1_1__leaf__2031_),
    .Q(\core.baud_div[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4274_ (.D(net162),
    .RN(net45),
    .CLK(clknet_1_0__leaf__2031_),
    .Q(\core.baud_div[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4275_ (.D(\core.bus_data[3] ),
    .RN(net45),
    .CLK(clknet_1_0__leaf__2031_),
    .Q(\core.baud_div[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4276_ (.D(\core.bus_data[4] ),
    .RN(net45),
    .CLK(clknet_1_0__leaf__2031_),
    .Q(\core.baud_div[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4277_ (.D(\core.bus_data[5] ),
    .RN(net47),
    .CLK(clknet_1_1__leaf__2031_),
    .Q(\core.baud_div[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4278_ (.D(\core.bus_data[6] ),
    .RN(net46),
    .CLK(clknet_1_0__leaf__2031_),
    .Q(\core.baud_div[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4279_ (.D(\core.bus_data[7] ),
    .RN(net47),
    .CLK(clknet_1_1__leaf__2031_),
    .Q(\core.baud_div[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4280_ (.D(_0332_),
    .RN(net44),
    .CLK(clknet_leaf_58_balanced_always_clk),
    .Q(\core.remote_echo ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4281_ (.D(_0333_),
    .RN(net46),
    .CLK(clknet_leaf_22_balanced_always_clk),
    .Q(\core.pattern[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4282_ (.D(_0334_),
    .RN(net46),
    .CLK(clknet_leaf_22_balanced_always_clk),
    .Q(\core.pattern[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4283_ (.D(_0335_),
    .RN(net46),
    .CLK(clknet_leaf_21_balanced_always_clk),
    .Q(\core.pattern[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4284_ (.D(\core.bus_data[0] ),
    .SETN(net57),
    .CLK(clknet_1_0__leaf__2030_),
    .Q(\core.tx_register[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4285_ (.D(\core.bus_data[1] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2030_),
    .Q(\core.tx_register[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4286_ (.D(\core.bus_data[2] ),
    .SETN(net46),
    .CLK(clknet_1_1__leaf__2030_),
    .Q(\core.tx_register[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4287_ (.D(\core.bus_data[3] ),
    .RN(net57),
    .CLK(clknet_1_0__leaf__2030_),
    .Q(\core.tx_register[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4288_ (.D(\core.bus_data[4] ),
    .RN(net46),
    .CLK(clknet_1_0__leaf__2030_),
    .Q(\core.tx_register[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4289_ (.D(\core.bus_data[5] ),
    .SETN(net46),
    .CLK(clknet_1_1__leaf__2030_),
    .Q(\core.tx_register[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4290_ (.D(\core.bus_data[6] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2030_),
    .Q(\core.tx_register[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4291_ (.D(\core.bus_data[7] ),
    .SETN(net57),
    .CLK(clknet_1_0__leaf__2030_),
    .Q(\core.tx_register[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4292_ (.D(\core.rx.data[0] ),
    .RN(net44),
    .CLK(clknet_1_0__leaf__2029_),
    .Q(\core.rx_register[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4293_ (.D(\core.rx.data[1] ),
    .RN(net44),
    .CLK(clknet_1_1__leaf__2029_),
    .Q(\core.rx_register[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4294_ (.D(\core.rx.data[2] ),
    .RN(net44),
    .CLK(clknet_1_0__leaf__2029_),
    .Q(\core.rx_register[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4295_ (.D(net180),
    .RN(net44),
    .CLK(clknet_1_0__leaf__2029_),
    .Q(\core.rx_register[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4296_ (.D(\core.rx.data[4] ),
    .RN(net44),
    .CLK(clknet_1_0__leaf__2029_),
    .Q(\core.rx_register[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4297_ (.D(\core.rx.data[5] ),
    .RN(net44),
    .CLK(clknet_1_1__leaf__2029_),
    .Q(\core.rx_register[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4298_ (.D(\core.rx.data[6] ),
    .RN(net44),
    .CLK(clknet_1_1__leaf__2029_),
    .Q(\core.rx_register[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4299_ (.D(\core.rx.data[7] ),
    .RN(net44),
    .CLK(clknet_1_1__leaf__2029_),
    .Q(\core.rx_register[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4300_ (.D(\core.bus_data[0] ),
    .RN(net57),
    .CLK(clknet_1_0__leaf__2028_),
    .Q(\core.target_count[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4301_ (.D(\core.bus_data[1] ),
    .RN(net57),
    .CLK(clknet_1_0__leaf__2028_),
    .Q(\core.target_count[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4302_ (.D(\core.bus_data[2] ),
    .RN(net57),
    .CLK(clknet_1_1__leaf__2028_),
    .Q(\core.target_count[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4303_ (.D(\core.bus_data[3] ),
    .RN(net57),
    .CLK(clknet_1_0__leaf__2028_),
    .Q(\core.target_count[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4304_ (.D(\core.bus_data[4] ),
    .RN(net57),
    .CLK(clknet_1_0__leaf__2028_),
    .Q(\core.target_count[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4305_ (.D(\core.bus_data[5] ),
    .RN(net57),
    .CLK(clknet_1_1__leaf__2028_),
    .Q(\core.target_count[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4306_ (.D(\core.bus_data[6] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2028_),
    .Q(\core.target_count[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4307_ (.D(\core.bus_data[7] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2028_),
    .Q(\core.target_count[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4308_ (.D(\core.bus_data[0] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2027_),
    .Q(\core.target_count[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4309_ (.D(\core.bus_data[1] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2027_),
    .Q(\core.target_count[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4310_ (.D(\core.bus_data[2] ),
    .RN(net46),
    .CLK(clknet_1_0__leaf__2027_),
    .Q(\core.target_count[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4311_ (.D(\core.bus_data[3] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2027_),
    .Q(\core.target_count[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4312_ (.D(\core.bus_data[4] ),
    .RN(net46),
    .CLK(clknet_1_0__leaf__2027_),
    .Q(\core.target_count[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4313_ (.D(\core.bus_data[5] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2027_),
    .Q(\core.target_count[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4314_ (.D(\core.bus_data[6] ),
    .RN(net57),
    .CLK(clknet_1_0__leaf__2027_),
    .Q(\core.target_count[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4315_ (.D(\core.bus_data[7] ),
    .RN(net46),
    .CLK(clknet_1_0__leaf__2027_),
    .Q(\core.target_count[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4316_ (.D(\core.bus_data[0] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2026_),
    .Q(\core.target_count[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4317_ (.D(\core.bus_data[1] ),
    .RN(net46),
    .CLK(clknet_1_1__leaf__2026_),
    .Q(\core.target_count[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4318_ (.D(net162),
    .RN(net49),
    .CLK(clknet_1_0__leaf__2026_),
    .Q(\core.target_count[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4319_ (.D(\core.bus_data[3] ),
    .RN(net53),
    .CLK(clknet_1_1__leaf__2026_),
    .Q(\core.target_count[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4320_ (.D(\core.bus_data[4] ),
    .RN(net49),
    .CLK(clknet_1_1__leaf__2026_),
    .Q(\core.target_count[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4321_ (.D(\core.bus_data[5] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2026_),
    .Q(\core.target_count[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4322_ (.D(\core.bus_data[6] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2026_),
    .Q(\core.target_count[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4323_ (.D(\core.bus_data[7] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2026_),
    .Q(\core.target_count[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4324_ (.D(\core.bus_data[0] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2025_),
    .Q(\core.target_count[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4325_ (.D(\core.bus_data[1] ),
    .RN(net53),
    .CLK(clknet_1_1__leaf__2025_),
    .Q(\core.target_count[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4326_ (.D(net162),
    .RN(net47),
    .CLK(clknet_1_1__leaf__2025_),
    .Q(\core.target_count[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4327_ (.D(\core.bus_data[3] ),
    .RN(net53),
    .CLK(clknet_1_0__leaf__2025_),
    .Q(\core.target_count[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4328_ (.D(\core.bus_data[4] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2025_),
    .Q(\core.target_count[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4329_ (.D(\core.bus_data[5] ),
    .SETN(net49),
    .CLK(clknet_1_0__leaf__2025_),
    .Q(\core.target_count[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4330_ (.D(\core.bus_data[6] ),
    .RN(net49),
    .CLK(clknet_1_1__leaf__2025_),
    .Q(\core.target_count[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4331_ (.D(\core.bus_data[7] ),
    .RN(net47),
    .CLK(clknet_1_1__leaf__2025_),
    .Q(\core.target_count[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4332_ (.D(_0336_),
    .RN(net42),
    .CLK(clknet_leaf_62_balanced_always_clk),
    .Q(\core.command_error ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4333_ (.D(_0337_),
    .RN(net45),
    .CLK(clknet_leaf_23_balanced_always_clk),
    .Q(\core.spi_count[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4334_ (.D(_0338_),
    .RN(net45),
    .CLK(clknet_leaf_24_balanced_always_clk),
    .Q(\core.spi_count[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4335_ (.D(_0339_),
    .RN(net47),
    .CLK(clknet_leaf_24_balanced_always_clk),
    .Q(\core.spi_count[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4336_ (.D(_0340_),
    .RN(net47),
    .CLK(clknet_leaf_26_balanced_always_clk),
    .Q(\core.spi_count[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4337_ (.D(_0341_),
    .RN(net47),
    .CLK(clknet_leaf_26_balanced_always_clk),
    .Q(\core.spi_count[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4338_ (.D(_0342_),
    .RN(net48),
    .CLK(clknet_leaf_26_balanced_always_clk),
    .Q(\core.incoming_address[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4339_ (.D(_0343_),
    .RN(net48),
    .CLK(clknet_leaf_26_balanced_always_clk),
    .Q(\core.incoming_address[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4340_ (.D(_0344_),
    .RN(net47),
    .CLK(clknet_leaf_25_balanced_always_clk),
    .Q(\core.incoming_address[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4341_ (.D(_0345_),
    .RN(net47),
    .CLK(clknet_leaf_25_balanced_always_clk),
    .Q(\core.incoming_address[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4342_ (.D(_0346_),
    .RN(net45),
    .CLK(clknet_leaf_23_balanced_always_clk),
    .Q(\core.incoming_address[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4343_ (.D(_0347_),
    .RN(net45),
    .CLK(clknet_leaf_24_balanced_always_clk),
    .Q(\core.incoming_address[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4344_ (.D(_0348_),
    .RN(net48),
    .CLK(clknet_leaf_27_balanced_always_clk),
    .Q(\core.spi_shift[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4345_ (.D(_0217_),
    .RN(net45),
    .CLK(clknet_1_0__leaf__2039_),
    .Q(\core.spi_reply[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4346_ (.D(_0218_),
    .RN(net45),
    .CLK(clknet_1_0__leaf__2039_),
    .Q(\core.spi_reply[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4347_ (.D(_0219_),
    .RN(net45),
    .CLK(clknet_1_0__leaf__2039_),
    .Q(\core.spi_reply[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4348_ (.D(_0220_),
    .RN(net45),
    .CLK(clknet_1_0__leaf__2039_),
    .Q(\core.spi_reply[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4349_ (.D(_0221_),
    .RN(net45),
    .CLK(clknet_1_1__leaf__2039_),
    .Q(\core.spi_reply[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4350_ (.D(_0222_),
    .RN(net45),
    .CLK(clknet_1_1__leaf__2039_),
    .Q(\core.spi_reply[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4351_ (.D(_0223_),
    .RN(net45),
    .CLK(clknet_1_1__leaf__2039_),
    .Q(\core.spi_reply[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4352_ (.D(_0224_),
    .RN(net45),
    .CLK(clknet_1_1__leaf__2039_),
    .Q(\core.spi_reply[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4353_ (.D(\core.incoming_address[0] ),
    .RN(net52),
    .CLK(clknet_1_0__leaf__2038_),
    .Q(\core.spi_address[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4354_ (.D(\core.incoming_address[1] ),
    .RN(net49),
    .CLK(clknet_1_0__leaf__2038_),
    .Q(\core.spi_address[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4355_ (.D(\core.incoming_address[2] ),
    .RN(net49),
    .CLK(clknet_1_1__leaf__2038_),
    .Q(\core.spi_address[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4356_ (.D(\core.incoming_address[3] ),
    .RN(net49),
    .CLK(clknet_1_0__leaf__2038_),
    .Q(\core.spi_address[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4357_ (.D(\core.incoming_address[4] ),
    .RN(net49),
    .CLK(clknet_1_1__leaf__2038_),
    .Q(\core.spi_address[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4358_ (.D(\core.incoming_address[5] ),
    .RN(net49),
    .CLK(clknet_1_1__leaf__2038_),
    .Q(\core.spi_address[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4359_ (.D(\core.incoming_address[6] ),
    .RN(net49),
    .CLK(clknet_1_1__leaf__2038_),
    .Q(\core.spi_address[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4360_ (.D(\core.spi_shift[6] ),
    .RN(net49),
    .CLK(clknet_1_0__leaf__2038_),
    .Q(\core.spi_write ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4361_ (.D(net103),
    .RN(net52),
    .CLK(clknet_1_1__leaf__2037_),
    .Q(\core.bus_address[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4362_ (.D(net101),
    .RN(net52),
    .CLK(clknet_1_1__leaf__2037_),
    .Q(\core.bus_address[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4363_ (.D(net106),
    .RN(net52),
    .CLK(clknet_1_1__leaf__2037_),
    .Q(\core.bus_address[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4364_ (.D(net102),
    .RN(net52),
    .CLK(clknet_1_1__leaf__2037_),
    .Q(\core.bus_address[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4365_ (.D(net104),
    .RN(net51),
    .CLK(clknet_1_1__leaf__2037_),
    .Q(\core.bus_address[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4366_ (.D(net105),
    .RN(net51),
    .CLK(clknet_1_1__leaf__2037_),
    .Q(\core.bus_address[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4367_ (.D(net107),
    .RN(net51),
    .CLK(clknet_1_1__leaf__2037_),
    .Q(\core.bus_address[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4368_ (.D(\core.incoming_address[0] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2037_),
    .Q(\core.bus_data[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4369_ (.D(\core.incoming_address[1] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2037_),
    .Q(\core.bus_data[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4370_ (.D(\core.incoming_address[2] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2037_),
    .Q(\core.bus_data[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4371_ (.D(\core.incoming_address[3] ),
    .RN(net49),
    .CLK(clknet_1_0__leaf__2037_),
    .Q(\core.bus_data[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4372_ (.D(\core.incoming_address[4] ),
    .RN(net47),
    .CLK(clknet_1_0__leaf__2037_),
    .Q(\core.bus_data[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4373_ (.D(\core.incoming_address[5] ),
    .RN(net49),
    .CLK(clknet_1_0__leaf__2037_),
    .Q(\core.bus_data[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4374_ (.D(\core.incoming_address[6] ),
    .RN(net49),
    .CLK(clknet_1_0__leaf__2037_),
    .Q(\core.bus_data[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4375_ (.D(\core.spi_shift[6] ),
    .RN(net49),
    .CLK(clknet_1_1__leaf__2037_),
    .Q(\core.bus_data[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4376_ (.D(\core.rx.shift[0] ),
    .RN(net33),
    .CLK(clknet_1_1__leaf__2036_),
    .Q(\core.rx.data[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4377_ (.D(\core.rx.shift[1] ),
    .RN(net29),
    .CLK(clknet_1_1__leaf__2036_),
    .Q(\core.rx.data[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4378_ (.D(\core.rx.shift[2] ),
    .RN(net29),
    .CLK(clknet_1_0__leaf__2036_),
    .Q(\core.rx.data[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4379_ (.D(\core.rx.shift[3] ),
    .RN(net30),
    .CLK(clknet_1_0__leaf__2036_),
    .Q(\core.rx.data[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4380_ (.D(\core.rx.shift[4] ),
    .RN(net30),
    .CLK(clknet_1_0__leaf__2036_),
    .Q(\core.rx.data[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4381_ (.D(\core.rx.shift[5] ),
    .RN(net29),
    .CLK(clknet_1_0__leaf__2036_),
    .Q(\core.rx.data[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4382_ (.D(\core.rx.shift[6] ),
    .RN(net33),
    .CLK(clknet_1_1__leaf__2036_),
    .Q(\core.rx.data[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4383_ (.D(\core.rx.shift[7] ),
    .RN(net33),
    .CLK(clknet_1_1__leaf__2036_),
    .Q(\core.rx.data[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4384_ (.D(_0309_),
    .RN(\core.rx.reset_n ),
    .CLK(clknet_leaf_50_balanced_always_clk),
    .Q(\core.rx.busy ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4385_ (.D(_0310_),
    .RN(\core.rx.reset_n ),
    .CLK(clknet_leaf_51_balanced_always_clk),
    .Q(\core.rx.phase[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4386_ (.D(_0311_),
    .RN(net34),
    .CLK(clknet_leaf_51_balanced_always_clk),
    .Q(\core.rx.phase[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4387_ (.D(_0312_),
    .RN(net34),
    .CLK(clknet_leaf_51_balanced_always_clk),
    .Q(\core.rx.phase[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4388_ (.D(_0313_),
    .RN(net34),
    .CLK(clknet_leaf_51_balanced_always_clk),
    .Q(\core.rx.phase[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4389_ (.D(_0314_),
    .RN(net30),
    .CLK(clknet_leaf_51_balanced_always_clk),
    .Q(\core.rx.bit_index[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4390_ (.D(_0315_),
    .RN(net30),
    .CLK(clknet_leaf_52_balanced_always_clk),
    .Q(\core.rx.bit_index[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4391_ (.D(_0316_),
    .RN(net32),
    .CLK(clknet_leaf_52_balanced_always_clk),
    .Q(\core.rx.bit_index[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4392_ (.D(_0317_),
    .RN(net32),
    .CLK(clknet_leaf_52_balanced_always_clk),
    .Q(\core.rx.bit_index[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4393_ (.D(_0318_),
    .RN(net34),
    .CLK(clknet_leaf_52_balanced_always_clk),
    .Q(\core.rx.ones[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4394_ (.D(_0319_),
    .RN(net34),
    .CLK(clknet_leaf_51_balanced_always_clk),
    .Q(\core.rx.ones[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4395_ (.D(_0257_),
    .RN(net31),
    .CLK(clknet_1_1__leaf__2035_),
    .Q(\core.rx.shift[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4396_ (.D(_0258_),
    .RN(net29),
    .CLK(clknet_1_0__leaf__2035_),
    .Q(\core.rx.shift[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4397_ (.D(_0259_),
    .RN(net29),
    .CLK(clknet_1_1__leaf__2035_),
    .Q(\core.rx.shift[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4398_ (.D(_0260_),
    .RN(net30),
    .CLK(clknet_1_1__leaf__2035_),
    .Q(\core.rx.shift[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4399_ (.D(_0261_),
    .RN(net30),
    .CLK(clknet_1_0__leaf__2035_),
    .Q(\core.rx.shift[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4400_ (.D(_0262_),
    .RN(net29),
    .CLK(clknet_1_0__leaf__2035_),
    .Q(\core.rx.shift[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4401_ (.D(_0263_),
    .RN(net31),
    .CLK(clknet_1_0__leaf__2035_),
    .Q(\core.rx.shift[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4402_ (.D(_0264_),
    .RN(net31),
    .CLK(clknet_1_1__leaf__2035_),
    .Q(\core.rx.shift[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4403_ (.D(_0320_),
    .RN(net43),
    .CLK(clknet_leaf_56_balanced_always_clk),
    .Q(\core.tx.busy ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4404_ (.D(_0321_),
    .RN(net43),
    .CLK(clknet_leaf_54_balanced_always_clk),
    .Q(\core.tx.phase[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4405_ (.D(_0322_),
    .RN(net43),
    .CLK(clknet_leaf_54_balanced_always_clk),
    .Q(\core.tx.phase[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4406_ (.D(_0323_),
    .RN(net43),
    .CLK(clknet_leaf_54_balanced_always_clk),
    .Q(\core.tx.phase[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4407_ (.D(_0324_),
    .RN(net43),
    .CLK(clknet_leaf_65_balanced_always_clk),
    .Q(\core.tx.phase[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4408_ (.D(_0325_),
    .RN(net43),
    .CLK(clknet_leaf_54_balanced_always_clk),
    .Q(\core.tx.bit_index[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4409_ (.D(_0326_),
    .RN(net43),
    .CLK(clknet_leaf_54_balanced_always_clk),
    .Q(\core.tx.bit_index[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4410_ (.D(_0327_),
    .RN(net43),
    .CLK(clknet_leaf_54_balanced_always_clk),
    .Q(\core.tx.bit_index[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4411_ (.D(_0328_),
    .RN(net43),
    .CLK(clknet_leaf_65_balanced_always_clk),
    .Q(\core.tx.bit_index[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4412_ (.D(_0265_),
    .SETN(net43),
    .CLK(clknet_1_1__leaf__2034_),
    .Q(\core.tx.frame[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4413_ (.D(_0266_),
    .SETN(net43),
    .CLK(clknet_1_1__leaf__2034_),
    .Q(\core.tx.frame[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4414_ (.D(_0267_),
    .SETN(net43),
    .CLK(clknet_1_1__leaf__2034_),
    .Q(\core.tx.frame[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4415_ (.D(_0268_),
    .SETN(net43),
    .CLK(clknet_1_1__leaf__2034_),
    .Q(\core.tx.frame[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4416_ (.D(_0269_),
    .SETN(net43),
    .CLK(clknet_1_0__leaf__2034_),
    .Q(\core.tx.frame[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4417_ (.D(_0270_),
    .SETN(net43),
    .CLK(clknet_1_0__leaf__2034_),
    .Q(\core.tx.frame[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4418_ (.D(_0271_),
    .SETN(net43),
    .CLK(clknet_1_0__leaf__2034_),
    .Q(\core.tx.frame[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4419_ (.D(_0272_),
    .SETN(net43),
    .CLK(clknet_1_0__leaf__2034_),
    .Q(\core.tx.frame[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4420_ (.D(net179),
    .SETN(net43),
    .CLK(clknet_leaf_53_balanced_always_clk),
    .Q(\core.phy_tx ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4421_ (.D(_0000_),
    .SETN(net42),
    .CLK(clknet_leaf_62_balanced_always_clk),
    .Q(\core.bist_state[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4422_ (.D(_0001_),
    .RN(net44),
    .CLK(clknet_leaf_59_balanced_always_clk),
    .Q(\core.bist_state[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4423_ (.D(_0002_),
    .RN(net44),
    .CLK(clknet_leaf_58_balanced_always_clk),
    .Q(\core.bist_state[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4424_ (.D(_0003_),
    .RN(net42),
    .CLK(clknet_leaf_57_balanced_always_clk),
    .Q(\core.bist_state[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4425_ (.D(\core.phy_rx ),
    .SETN(net33),
    .CLK(clknet_leaf_53_balanced_always_clk),
    .Q(\core.rx.rx_meta ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4426_ (.D(_0256_),
    .RN(\core.rx.reset_n ),
    .CLK(clknet_leaf_50_balanced_always_clk),
    .Q(\core.rx.valid ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4427_ (.D(_0255_),
    .RN(\core.rx.reset_n ),
    .CLK(clknet_leaf_50_balanced_always_clk),
    .Q(\core.rx.frame_error ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4428_ (.D(\core.rx.rx_meta ),
    .SETN(net32),
    .CLK(clknet_leaf_53_balanced_always_clk),
    .Q(\core.rx.rx_sync ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4429_ (.D(\core.sck_pipe[1] ),
    .RN(net45),
    .CLK(clknet_leaf_24_balanced_always_clk),
    .Q(\core.sck_old ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4430_ (.D(net5),
    .RN(net52),
    .CLK(clknet_leaf_29_balanced_always_clk),
    .Q(\core.mosi_pipe[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4431_ (.D(\core.mosi_pipe[0] ),
    .RN(net51),
    .CLK(clknet_leaf_31_balanced_always_clk),
    .Q(\core.incoming_address[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4432_ (.D(_0226_),
    .RN(net44),
    .CLK(clknet_leaf_57_balanced_always_clk),
    .Q(\core.tx.data[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4433_ (.D(net167),
    .RN(net44),
    .CLK(clknet_leaf_56_balanced_always_clk),
    .Q(\core.tx.data[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4434_ (.D(_0228_),
    .RN(net44),
    .CLK(clknet_leaf_56_balanced_always_clk),
    .Q(\core.tx.data[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4435_ (.D(net171),
    .RN(net42),
    .CLK(clknet_leaf_56_balanced_always_clk),
    .Q(\core.tx.data[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4436_ (.D(_0230_),
    .RN(net44),
    .CLK(clknet_leaf_58_balanced_always_clk),
    .Q(\core.tx.data[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4437_ (.D(_0231_),
    .RN(net43),
    .CLK(clknet_leaf_56_balanced_always_clk),
    .Q(\core.tx.data[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4438_ (.D(net176),
    .RN(net42),
    .CLK(clknet_leaf_57_balanced_always_clk),
    .Q(\core.tx.data[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4439_ (.D(_0233_),
    .RN(net42),
    .CLK(clknet_leaf_55_balanced_always_clk),
    .Q(\core.tx.data[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4440_ (.D(_0033_),
    .RN(net49),
    .CLK(clknet_leaf_34_balanced_always_clk),
    .Q(\core.bus_rd ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4441_ (.D(_0242_),
    .RN(net42),
    .CLK(clknet_leaf_56_balanced_always_clk),
    .Q(\core.tx.start ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4442_ (.D(_0214_),
    .RN(net42),
    .CLK(clknet_leaf_64_balanced_always_clk),
    .Q(\core.sent_bytes[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4443_ (.D(_0215_),
    .RN(net42),
    .CLK(clknet_leaf_64_balanced_always_clk),
    .Q(\core.sent_bytes[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4444_ (.D(_0216_),
    .RN(net42),
    .CLK(clknet_leaf_64_balanced_always_clk),
    .Q(\core.sent_bytes[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4445_ (.D(net4),
    .RN(net51),
    .CLK(clknet_leaf_31_balanced_always_clk),
    .Q(\core.sck_pipe[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4446_ (.D(\core.sck_pipe[0] ),
    .RN(net51),
    .CLK(clknet_leaf_32_balanced_always_clk),
    .Q(\core.sck_pipe[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4447_ (.D(_0206_),
    .SETN(net41),
    .CLK(clknet_leaf_0_balanced_always_clk),
    .Q(\core.rx_sequence[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4448_ (.D(_0207_),
    .RN(net41),
    .CLK(clknet_leaf_63_balanced_always_clk),
    .Q(\core.rx_sequence[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4449_ (.D(_0208_),
    .SETN(net41),
    .CLK(clknet_leaf_63_balanced_always_clk),
    .Q(\core.rx_sequence[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4450_ (.D(_0209_),
    .RN(net41),
    .CLK(clknet_leaf_0_balanced_always_clk),
    .Q(\core.rx_sequence[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4451_ (.D(_0210_),
    .RN(net41),
    .CLK(clknet_leaf_66_balanced_always_clk),
    .Q(\core.rx_sequence[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4452_ (.D(_0211_),
    .SETN(net41),
    .CLK(clknet_leaf_1_balanced_always_clk),
    .Q(\core.rx_sequence[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4453_ (.D(_0212_),
    .RN(net41),
    .CLK(clknet_leaf_0_balanced_always_clk),
    .Q(\core.rx_sequence[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4454_ (.D(_0213_),
    .SETN(net41),
    .CLK(clknet_leaf_0_balanced_always_clk),
    .Q(\core.rx_sequence[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4455_ (.D(_0234_),
    .SETN(net42),
    .CLK(clknet_leaf_55_balanced_always_clk),
    .Q(\core.tx_sequence[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4456_ (.D(_0235_),
    .RN(net42),
    .CLK(clknet_leaf_55_balanced_always_clk),
    .Q(\core.tx_sequence[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4457_ (.D(_0236_),
    .SETN(net42),
    .CLK(clknet_leaf_55_balanced_always_clk),
    .Q(\core.tx_sequence[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4458_ (.D(_0237_),
    .RN(net42),
    .CLK(clknet_leaf_55_balanced_always_clk),
    .Q(\core.tx_sequence[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4459_ (.D(_0238_),
    .RN(net42),
    .CLK(clknet_leaf_65_balanced_always_clk),
    .Q(\core.tx_sequence[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4460_ (.D(_0239_),
    .SETN(net42),
    .CLK(clknet_leaf_65_balanced_always_clk),
    .Q(\core.tx_sequence[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4461_ (.D(_0240_),
    .RN(net42),
    .CLK(clknet_leaf_66_balanced_always_clk),
    .Q(\core.tx_sequence[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4462_ (.D(_0241_),
    .SETN(net42),
    .CLK(clknet_leaf_65_balanced_always_clk),
    .Q(\core.tx_sequence[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4463_ (.D(_0165_),
    .RN(net44),
    .CLK(clknet_leaf_58_balanced_always_clk),
    .Q(\core.gap_ticks[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4464_ (.D(_0166_),
    .RN(net44),
    .CLK(clknet_leaf_49_balanced_always_clk),
    .Q(\core.gap_ticks[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4465_ (.D(_0167_),
    .RN(net44),
    .CLK(clknet_leaf_58_balanced_always_clk),
    .Q(\core.gap_ticks[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4466_ (.D(_0168_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_49_balanced_always_clk),
    .Q(\core.gap_ticks[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4467_ (.D(_0169_),
    .RN(net59),
    .CLK(clknet_leaf_48_balanced_always_clk),
    .Q(\core.gap_ticks[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4468_ (.D(_0170_),
    .RN(net59),
    .CLK(clknet_leaf_45_balanced_always_clk),
    .Q(\core.gap_ticks[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4469_ (.D(net3),
    .SETN(net51),
    .CLK(clknet_leaf_31_balanced_always_clk),
    .Q(\core.cs_pipe[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffsnq_1 _4470_ (.D(\core.cs_pipe[0] ),
    .SETN(net52),
    .CLK(clknet_leaf_31_balanced_always_clk),
    .Q(\core.cs_pipe[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4471_ (.D(_0243_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_48_balanced_always_clk),
    .Q(\core.wait_ticks[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4472_ (.D(_0244_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_49_balanced_always_clk),
    .Q(\core.wait_ticks[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4473_ (.D(_0245_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_50_balanced_always_clk),
    .Q(\core.wait_ticks[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4474_ (.D(_0246_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_47_balanced_always_clk),
    .Q(\core.wait_ticks[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4475_ (.D(_0247_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_47_balanced_always_clk),
    .Q(\core.wait_ticks[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4476_ (.D(_0248_),
    .RN(net60),
    .CLK(clknet_leaf_47_balanced_always_clk),
    .Q(\core.wait_ticks[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4477_ (.D(_0249_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_48_balanced_always_clk),
    .Q(\core.wait_ticks[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4478_ (.D(_0250_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_47_balanced_always_clk),
    .Q(\core.wait_ticks[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4479_ (.D(_0251_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_48_balanced_always_clk),
    .Q(\core.wait_ticks[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4480_ (.D(_0252_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_49_balanced_always_clk),
    .Q(\core.wait_ticks[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4481_ (.D(_0017_),
    .RN(net41),
    .CLK(clknet_leaf_2_balanced_always_clk),
    .Q(\core.bad_actual[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4482_ (.D(_0018_),
    .RN(net41),
    .CLK(clknet_leaf_2_balanced_always_clk),
    .Q(\core.bad_actual[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4483_ (.D(_0019_),
    .RN(net41),
    .CLK(clknet_leaf_2_balanced_always_clk),
    .Q(\core.bad_actual[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4484_ (.D(_0020_),
    .RN(net41),
    .CLK(clknet_leaf_6_balanced_always_clk),
    .Q(\core.bad_actual[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4485_ (.D(_0021_),
    .RN(net41),
    .CLK(clknet_leaf_6_balanced_always_clk),
    .Q(\core.bad_actual[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4486_ (.D(_0022_),
    .RN(net41),
    .CLK(clknet_leaf_1_balanced_always_clk),
    .Q(\core.bad_actual[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4487_ (.D(_0023_),
    .RN(net41),
    .CLK(clknet_leaf_6_balanced_always_clk),
    .Q(\core.bad_actual[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4488_ (.D(_0024_),
    .RN(net41),
    .CLK(clknet_leaf_1_balanced_always_clk),
    .Q(\core.bad_actual[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4489_ (.D(_0273_),
    .RN(net51),
    .CLK(clknet_leaf_30_balanced_always_clk),
    .Q(\core.heartbeat[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4490_ (.D(_0284_),
    .RN(net51),
    .CLK(clknet_leaf_30_balanced_always_clk),
    .Q(\core.heartbeat[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4491_ (.D(_0285_),
    .RN(net51),
    .CLK(clknet_leaf_33_balanced_always_clk),
    .Q(\core.heartbeat[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4492_ (.D(_0286_),
    .RN(net51),
    .CLK(clknet_leaf_33_balanced_always_clk),
    .Q(\core.heartbeat[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4493_ (.D(_0287_),
    .RN(net51),
    .CLK(clknet_leaf_32_balanced_always_clk),
    .Q(\core.heartbeat[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4494_ (.D(_0288_),
    .RN(net51),
    .CLK(clknet_leaf_32_balanced_always_clk),
    .Q(\core.heartbeat[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4495_ (.D(_0289_),
    .RN(net51),
    .CLK(clknet_leaf_32_balanced_always_clk),
    .Q(\core.heartbeat[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4496_ (.D(_0290_),
    .RN(net51),
    .CLK(clknet_leaf_31_balanced_always_clk),
    .Q(\core.heartbeat[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4497_ (.D(_0291_),
    .RN(net51),
    .CLK(clknet_leaf_32_balanced_always_clk),
    .Q(\core.heartbeat[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4498_ (.D(_0292_),
    .RN(net52),
    .CLK(clknet_leaf_30_balanced_always_clk),
    .Q(\core.heartbeat[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4499_ (.D(_0274_),
    .RN(net52),
    .CLK(clknet_leaf_30_balanced_always_clk),
    .Q(\core.heartbeat[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4500_ (.D(_0275_),
    .RN(net52),
    .CLK(clknet_leaf_29_balanced_always_clk),
    .Q(\core.heartbeat[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4501_ (.D(_0276_),
    .RN(net52),
    .CLK(clknet_leaf_29_balanced_always_clk),
    .Q(\core.heartbeat[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4502_ (.D(_0277_),
    .RN(net48),
    .CLK(clknet_leaf_28_balanced_always_clk),
    .Q(\core.heartbeat[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4503_ (.D(_0278_),
    .RN(net48),
    .CLK(clknet_leaf_28_balanced_always_clk),
    .Q(\core.heartbeat[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4504_ (.D(_0279_),
    .RN(net48),
    .CLK(clknet_leaf_29_balanced_always_clk),
    .Q(\core.heartbeat[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4505_ (.D(_0280_),
    .RN(net48),
    .CLK(clknet_leaf_29_balanced_always_clk),
    .Q(\core.heartbeat[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4506_ (.D(_0281_),
    .RN(net48),
    .CLK(clknet_leaf_28_balanced_always_clk),
    .Q(\core.heartbeat[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4507_ (.D(_0282_),
    .RN(net48),
    .CLK(clknet_leaf_26_balanced_always_clk),
    .Q(\core.heartbeat[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4508_ (.D(_0283_),
    .RN(net48),
    .CLK(clknet_leaf_26_balanced_always_clk),
    .Q(\core.heartbeat[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4509_ (.D(_0025_),
    .RN(net41),
    .CLK(clknet_leaf_0_balanced_always_clk),
    .Q(\core.bad_expected[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4510_ (.D(_0026_),
    .RN(net41),
    .CLK(clknet_leaf_2_balanced_always_clk),
    .Q(\core.bad_expected[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4511_ (.D(_0027_),
    .RN(net41),
    .CLK(clknet_leaf_6_balanced_always_clk),
    .Q(\core.bad_expected[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4512_ (.D(_0028_),
    .RN(net42),
    .CLK(clknet_leaf_62_balanced_always_clk),
    .Q(\core.bad_expected[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4513_ (.D(_0029_),
    .RN(net41),
    .CLK(clknet_leaf_63_balanced_always_clk),
    .Q(\core.bad_expected[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4514_ (.D(_0030_),
    .RN(net41),
    .CLK(clknet_leaf_1_balanced_always_clk),
    .Q(\core.bad_expected[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4515_ (.D(_0031_),
    .RN(net41),
    .CLK(clknet_leaf_2_balanced_always_clk),
    .Q(\core.bad_expected[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4516_ (.D(_0032_),
    .RN(net41),
    .CLK(clknet_leaf_1_balanced_always_clk),
    .Q(\core.bad_expected[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4517_ (.D(_0034_),
    .RN(net49),
    .CLK(clknet_leaf_34_balanced_always_clk),
    .Q(\core.bus_wr ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4518_ (.D(_0225_),
    .RN(net59),
    .CLK(clknet_leaf_61_balanced_always_clk),
    .Q(\core.timeout_seen ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4519_ (.D(_0172_),
    .RN(net50),
    .CLK(clknet_leaf_41_balanced_always_clk),
    .Q(\core.overruns[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4520_ (.D(_0183_),
    .RN(net50),
    .CLK(clknet_leaf_40_balanced_always_clk),
    .Q(\core.overruns[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4521_ (.D(_0194_),
    .RN(net50),
    .CLK(clknet_leaf_42_balanced_always_clk),
    .Q(\core.overruns[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4522_ (.D(_0197_),
    .RN(net50),
    .CLK(clknet_leaf_42_balanced_always_clk),
    .Q(\core.overruns[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4523_ (.D(_0198_),
    .RN(net50),
    .CLK(clknet_leaf_21_balanced_always_clk),
    .Q(\core.overruns[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4524_ (.D(_0199_),
    .RN(net50),
    .CLK(clknet_leaf_39_balanced_always_clk),
    .Q(\core.overruns[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4525_ (.D(_0200_),
    .RN(net53),
    .CLK(clknet_leaf_39_balanced_always_clk),
    .Q(\core.overruns[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4526_ (.D(_0201_),
    .RN(net53),
    .CLK(clknet_leaf_39_balanced_always_clk),
    .Q(\core.overruns[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4527_ (.D(_0202_),
    .RN(net50),
    .CLK(clknet_leaf_40_balanced_always_clk),
    .Q(\core.overruns[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4528_ (.D(_0203_),
    .RN(net50),
    .CLK(clknet_leaf_38_balanced_always_clk),
    .Q(\core.overruns[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4529_ (.D(_0173_),
    .RN(net50),
    .CLK(clknet_leaf_40_balanced_always_clk),
    .Q(\core.overruns[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4530_ (.D(_0174_),
    .RN(net53),
    .CLK(clknet_leaf_37_balanced_always_clk),
    .Q(\core.overruns[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4531_ (.D(_0175_),
    .RN(net53),
    .CLK(clknet_leaf_39_balanced_always_clk),
    .Q(\core.overruns[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4532_ (.D(_0176_),
    .RN(net53),
    .CLK(clknet_leaf_34_balanced_always_clk),
    .Q(\core.overruns[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4533_ (.D(_0177_),
    .RN(net53),
    .CLK(clknet_leaf_37_balanced_always_clk),
    .Q(\core.overruns[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4534_ (.D(_0178_),
    .RN(net53),
    .CLK(clknet_leaf_39_balanced_always_clk),
    .Q(\core.overruns[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4535_ (.D(_0179_),
    .RN(net52),
    .CLK(clknet_leaf_34_balanced_always_clk),
    .Q(\core.overruns[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4536_ (.D(_0180_),
    .RN(net52),
    .CLK(clknet_leaf_35_balanced_always_clk),
    .Q(\core.overruns[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4537_ (.D(_0181_),
    .RN(net60),
    .CLK(clknet_leaf_35_balanced_always_clk),
    .Q(\core.overruns[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4538_ (.D(_0182_),
    .RN(net60),
    .CLK(clknet_leaf_35_balanced_always_clk),
    .Q(\core.overruns[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4539_ (.D(_0184_),
    .RN(net60),
    .CLK(clknet_leaf_36_balanced_always_clk),
    .Q(\core.overruns[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4540_ (.D(_0185_),
    .RN(net60),
    .CLK(clknet_leaf_36_balanced_always_clk),
    .Q(\core.overruns[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4541_ (.D(_0186_),
    .RN(net60),
    .CLK(clknet_leaf_35_balanced_always_clk),
    .Q(\core.overruns[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4542_ (.D(_0187_),
    .RN(net60),
    .CLK(clknet_leaf_35_balanced_always_clk),
    .Q(\core.overruns[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4543_ (.D(_0188_),
    .RN(net60),
    .CLK(clknet_leaf_36_balanced_always_clk),
    .Q(\core.overruns[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4544_ (.D(_0189_),
    .RN(net60),
    .CLK(clknet_leaf_35_balanced_always_clk),
    .Q(\core.overruns[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4545_ (.D(_0190_),
    .RN(net60),
    .CLK(clknet_leaf_36_balanced_always_clk),
    .Q(\core.overruns[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4546_ (.D(_0191_),
    .RN(net53),
    .CLK(clknet_leaf_37_balanced_always_clk),
    .Q(\core.overruns[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4547_ (.D(_0192_),
    .RN(net60),
    .CLK(clknet_leaf_37_balanced_always_clk),
    .Q(\core.overruns[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4548_ (.D(_0193_),
    .RN(net53),
    .CLK(clknet_leaf_37_balanced_always_clk),
    .Q(\core.overruns[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4549_ (.D(_0195_),
    .RN(net50),
    .CLK(clknet_leaf_38_balanced_always_clk),
    .Q(\core.overruns[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4550_ (.D(_0196_),
    .RN(net50),
    .CLK(clknet_leaf_40_balanced_always_clk),
    .Q(\core.overruns[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4551_ (.D(net132),
    .RN(net47),
    .CLK(clknet_leaf_25_balanced_always_clk),
    .Q(\core.div_count[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4552_ (.D(_0300_),
    .RN(net47),
    .CLK(clknet_leaf_24_balanced_always_clk),
    .Q(\core.div_count[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4553_ (.D(_0301_),
    .RN(net45),
    .CLK(clknet_leaf_23_balanced_always_clk),
    .Q(\core.div_count[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4554_ (.D(_0302_),
    .RN(net45),
    .CLK(clknet_leaf_23_balanced_always_clk),
    .Q(\core.div_count[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4555_ (.D(net139),
    .RN(net45),
    .CLK(clknet_leaf_23_balanced_always_clk),
    .Q(\core.div_count[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4556_ (.D(_0304_),
    .RN(net47),
    .CLK(clknet_leaf_25_balanced_always_clk),
    .Q(\core.div_count[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4557_ (.D(net144),
    .RN(net47),
    .CLK(clknet_leaf_25_balanced_always_clk),
    .Q(\core.div_count[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4558_ (.D(_0306_),
    .RN(net48),
    .CLK(clknet_leaf_27_balanced_always_clk),
    .Q(\core.div_count[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4559_ (.D(_0307_),
    .RN(net48),
    .CLK(clknet_leaf_28_balanced_always_clk),
    .Q(\core.div_count[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4560_ (.D(_0308_),
    .RN(net48),
    .CLK(clknet_leaf_28_balanced_always_clk),
    .Q(\core.div_count[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4561_ (.D(_0294_),
    .RN(net48),
    .CLK(clknet_leaf_28_balanced_always_clk),
    .Q(\core.div_count[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4562_ (.D(_0295_),
    .RN(net52),
    .CLK(clknet_leaf_27_balanced_always_clk),
    .Q(\core.div_count[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4563_ (.D(net154),
    .RN(net52),
    .CLK(clknet_leaf_27_balanced_always_clk),
    .Q(\core.div_count[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4564_ (.D(_0297_),
    .RN(net52),
    .CLK(clknet_leaf_27_balanced_always_clk),
    .Q(\core.div_count[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4565_ (.D(_0298_),
    .RN(net51),
    .CLK(clknet_leaf_33_balanced_always_clk),
    .Q(\core.div_count[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4566_ (.D(_0299_),
    .RN(net51),
    .CLK(clknet_leaf_33_balanced_always_clk),
    .Q(\core.div_count[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4567_ (.D(_0133_),
    .RN(net54),
    .CLK(clknet_leaf_15_balanced_always_clk),
    .Q(\core.framing_errors[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4568_ (.D(_0144_),
    .RN(net55),
    .CLK(clknet_leaf_14_balanced_always_clk),
    .Q(\core.framing_errors[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4569_ (.D(_0155_),
    .RN(net55),
    .CLK(clknet_leaf_16_balanced_always_clk),
    .Q(\core.framing_errors[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4570_ (.D(_0158_),
    .RN(net56),
    .CLK(clknet_leaf_17_balanced_always_clk),
    .Q(\core.framing_errors[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4571_ (.D(_0159_),
    .RN(net56),
    .CLK(clknet_leaf_17_balanced_always_clk),
    .Q(\core.framing_errors[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4572_ (.D(_0160_),
    .RN(net56),
    .CLK(clknet_leaf_16_balanced_always_clk),
    .Q(\core.framing_errors[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4573_ (.D(_0161_),
    .RN(net54),
    .CLK(clknet_leaf_15_balanced_always_clk),
    .Q(\core.framing_errors[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4574_ (.D(_0162_),
    .RN(net54),
    .CLK(clknet_leaf_15_balanced_always_clk),
    .Q(\core.framing_errors[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4575_ (.D(_0163_),
    .RN(net54),
    .CLK(clknet_leaf_16_balanced_always_clk),
    .Q(\core.framing_errors[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4576_ (.D(_0164_),
    .RN(net54),
    .CLK(clknet_leaf_16_balanced_always_clk),
    .Q(\core.framing_errors[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4577_ (.D(_0134_),
    .RN(net54),
    .CLK(clknet_leaf_17_balanced_always_clk),
    .Q(\core.framing_errors[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4578_ (.D(_0135_),
    .RN(net54),
    .CLK(clknet_leaf_12_balanced_always_clk),
    .Q(\core.framing_errors[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4579_ (.D(_0136_),
    .RN(net54),
    .CLK(clknet_leaf_16_balanced_always_clk),
    .Q(\core.framing_errors[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4580_ (.D(_0137_),
    .RN(net55),
    .CLK(clknet_leaf_14_balanced_always_clk),
    .Q(\core.framing_errors[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4581_ (.D(_0138_),
    .RN(net55),
    .CLK(clknet_leaf_12_balanced_always_clk),
    .Q(\core.framing_errors[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4582_ (.D(_0139_),
    .RN(net56),
    .CLK(clknet_leaf_12_balanced_always_clk),
    .Q(\core.framing_errors[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4583_ (.D(_0140_),
    .RN(net56),
    .CLK(clknet_leaf_12_balanced_always_clk),
    .Q(\core.framing_errors[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4584_ (.D(_0141_),
    .RN(net56),
    .CLK(clknet_leaf_12_balanced_always_clk),
    .Q(\core.framing_errors[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4585_ (.D(_0142_),
    .RN(net56),
    .CLK(clknet_leaf_12_balanced_always_clk),
    .Q(\core.framing_errors[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4586_ (.D(_0143_),
    .RN(net56),
    .CLK(clknet_leaf_11_balanced_always_clk),
    .Q(\core.framing_errors[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4587_ (.D(_0145_),
    .RN(net56),
    .CLK(clknet_leaf_11_balanced_always_clk),
    .Q(\core.framing_errors[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4588_ (.D(_0146_),
    .RN(net56),
    .CLK(clknet_leaf_10_balanced_always_clk),
    .Q(\core.framing_errors[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4589_ (.D(_0147_),
    .RN(net56),
    .CLK(clknet_leaf_10_balanced_always_clk),
    .Q(\core.framing_errors[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4590_ (.D(_0148_),
    .RN(net56),
    .CLK(clknet_leaf_10_balanced_always_clk),
    .Q(\core.framing_errors[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4591_ (.D(_0149_),
    .RN(net55),
    .CLK(clknet_leaf_13_balanced_always_clk),
    .Q(\core.framing_errors[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4592_ (.D(_0150_),
    .RN(net55),
    .CLK(clknet_leaf_13_balanced_always_clk),
    .Q(\core.framing_errors[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4593_ (.D(_0151_),
    .RN(net55),
    .CLK(clknet_leaf_13_balanced_always_clk),
    .Q(\core.framing_errors[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4594_ (.D(_0152_),
    .RN(net55),
    .CLK(clknet_leaf_14_balanced_always_clk),
    .Q(\core.framing_errors[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4595_ (.D(_0153_),
    .RN(net54),
    .CLK(clknet_leaf_13_balanced_always_clk),
    .Q(\core.framing_errors[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4596_ (.D(_0154_),
    .RN(net54),
    .CLK(clknet_leaf_14_balanced_always_clk),
    .Q(\core.framing_errors[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4597_ (.D(_0156_),
    .RN(net54),
    .CLK(clknet_leaf_15_balanced_always_clk),
    .Q(\core.framing_errors[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4598_ (.D(_0157_),
    .RN(net54),
    .CLK(clknet_leaf_15_balanced_always_clk),
    .Q(\core.framing_errors[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4599_ (.D(_0068_),
    .RN(net55),
    .CLK(clknet_leaf_7_balanced_always_clk),
    .Q(\core.error_bits[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4600_ (.D(_0079_),
    .RN(net55),
    .CLK(clknet_leaf_7_balanced_always_clk),
    .Q(\core.error_bits[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4601_ (.D(_0090_),
    .RN(net58),
    .CLK(clknet_leaf_61_balanced_always_clk),
    .Q(\core.error_bits[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4602_ (.D(_0093_),
    .RN(net58),
    .CLK(clknet_leaf_61_balanced_always_clk),
    .Q(\core.error_bits[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4603_ (.D(_0094_),
    .RN(net56),
    .CLK(clknet_leaf_8_balanced_always_clk),
    .Q(\core.error_bits[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4604_ (.D(_0095_),
    .RN(net56),
    .CLK(clknet_leaf_8_balanced_always_clk),
    .Q(\core.error_bits[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4605_ (.D(_0096_),
    .RN(net56),
    .CLK(clknet_leaf_10_balanced_always_clk),
    .Q(\core.error_bits[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4606_ (.D(_0097_),
    .RN(net56),
    .CLK(clknet_leaf_10_balanced_always_clk),
    .Q(\core.error_bits[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4607_ (.D(_0098_),
    .RN(net56),
    .CLK(clknet_leaf_8_balanced_always_clk),
    .Q(\core.error_bits[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4608_ (.D(_0099_),
    .RN(net55),
    .CLK(clknet_leaf_5_balanced_always_clk),
    .Q(\core.error_bits[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4609_ (.D(_0069_),
    .RN(net55),
    .CLK(clknet_leaf_13_balanced_always_clk),
    .Q(\core.error_bits[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4610_ (.D(_0070_),
    .RN(net55),
    .CLK(clknet_leaf_5_balanced_always_clk),
    .Q(\core.error_bits[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4611_ (.D(_0071_),
    .RN(net55),
    .CLK(clknet_leaf_7_balanced_always_clk),
    .Q(\core.error_bits[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4612_ (.D(_0072_),
    .RN(net55),
    .CLK(clknet_leaf_6_balanced_always_clk),
    .Q(\core.error_bits[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4613_ (.D(_0073_),
    .RN(net55),
    .CLK(clknet_leaf_5_balanced_always_clk),
    .Q(\core.error_bits[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4614_ (.D(_0074_),
    .RN(net55),
    .CLK(clknet_leaf_5_balanced_always_clk),
    .Q(\core.error_bits[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4615_ (.D(_0075_),
    .RN(net54),
    .CLK(clknet_leaf_3_balanced_always_clk),
    .Q(\core.error_bits[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4616_ (.D(_0076_),
    .RN(net54),
    .CLK(clknet_leaf_3_balanced_always_clk),
    .Q(\core.error_bits[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4617_ (.D(_0077_),
    .RN(net54),
    .CLK(clknet_leaf_4_balanced_always_clk),
    .Q(\core.error_bits[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4618_ (.D(_0078_),
    .RN(net54),
    .CLK(clknet_leaf_5_balanced_always_clk),
    .Q(\core.error_bits[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4619_ (.D(_0080_),
    .RN(net54),
    .CLK(clknet_leaf_4_balanced_always_clk),
    .Q(\core.error_bits[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4620_ (.D(_0081_),
    .RN(net54),
    .CLK(clknet_leaf_3_balanced_always_clk),
    .Q(\core.error_bits[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4621_ (.D(_0082_),
    .RN(net54),
    .CLK(clknet_leaf_3_balanced_always_clk),
    .Q(\core.error_bits[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4622_ (.D(_0083_),
    .RN(net54),
    .CLK(clknet_leaf_4_balanced_always_clk),
    .Q(\core.error_bits[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4623_ (.D(_0084_),
    .RN(net55),
    .CLK(clknet_leaf_7_balanced_always_clk),
    .Q(\core.error_bits[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4624_ (.D(_0085_),
    .RN(net54),
    .CLK(clknet_leaf_3_balanced_always_clk),
    .Q(\core.error_bits[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4625_ (.D(_0086_),
    .RN(net54),
    .CLK(clknet_leaf_4_balanced_always_clk),
    .Q(\core.error_bits[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4626_ (.D(_0087_),
    .RN(net54),
    .CLK(clknet_leaf_4_balanced_always_clk),
    .Q(\core.error_bits[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4627_ (.D(_0088_),
    .RN(net58),
    .CLK(clknet_leaf_60_balanced_always_clk),
    .Q(\core.error_bits[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4628_ (.D(_0089_),
    .RN(net58),
    .CLK(clknet_leaf_60_balanced_always_clk),
    .Q(\core.error_bits[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4629_ (.D(_0091_),
    .RN(net55),
    .CLK(clknet_leaf_61_balanced_always_clk),
    .Q(\core.error_bits[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4630_ (.D(_0092_),
    .RN(net58),
    .CLK(clknet_leaf_8_balanced_always_clk),
    .Q(\core.error_bits[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4631_ (.D(_0100_),
    .RN(net57),
    .CLK(clknet_leaf_19_balanced_always_clk),
    .Q(\core.error_bytes[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4632_ (.D(_0111_),
    .RN(net58),
    .CLK(clknet_leaf_18_balanced_always_clk),
    .Q(\core.error_bytes[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4633_ (.D(_0122_),
    .RN(net58),
    .CLK(clknet_leaf_18_balanced_always_clk),
    .Q(\core.error_bytes[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4634_ (.D(_0125_),
    .RN(net58),
    .CLK(clknet_leaf_11_balanced_always_clk),
    .Q(\core.error_bytes[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4635_ (.D(_0126_),
    .RN(net58),
    .CLK(clknet_leaf_11_balanced_always_clk),
    .Q(\core.error_bytes[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4636_ (.D(_0127_),
    .RN(net57),
    .CLK(clknet_leaf_19_balanced_always_clk),
    .Q(\core.error_bytes[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4637_ (.D(_0128_),
    .RN(net58),
    .CLK(clknet_leaf_8_balanced_always_clk),
    .Q(\core.error_bytes[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4638_ (.D(_0129_),
    .RN(net57),
    .CLK(clknet_leaf_20_balanced_always_clk),
    .Q(\core.error_bytes[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4639_ (.D(_0130_),
    .RN(net57),
    .CLK(clknet_leaf_43_balanced_always_clk),
    .Q(\core.error_bytes[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4640_ (.D(_0131_),
    .RN(net50),
    .CLK(clknet_leaf_41_balanced_always_clk),
    .Q(\core.error_bytes[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4641_ (.D(_0101_),
    .RN(net50),
    .CLK(clknet_leaf_41_balanced_always_clk),
    .Q(\core.error_bytes[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4642_ (.D(_0102_),
    .RN(net50),
    .CLK(clknet_leaf_42_balanced_always_clk),
    .Q(\core.error_bytes[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4643_ (.D(_0103_),
    .RN(net50),
    .CLK(clknet_leaf_42_balanced_always_clk),
    .Q(\core.error_bytes[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4644_ (.D(_0104_),
    .RN(net50),
    .CLK(clknet_leaf_21_balanced_always_clk),
    .Q(\core.error_bytes[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4645_ (.D(_0105_),
    .RN(net50),
    .CLK(clknet_leaf_21_balanced_always_clk),
    .Q(\core.error_bytes[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4646_ (.D(_0106_),
    .RN(net57),
    .CLK(clknet_leaf_20_balanced_always_clk),
    .Q(\core.error_bytes[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4647_ (.D(_0107_),
    .RN(net57),
    .CLK(clknet_leaf_20_balanced_always_clk),
    .Q(\core.error_bytes[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4648_ (.D(_0108_),
    .RN(net57),
    .CLK(clknet_leaf_19_balanced_always_clk),
    .Q(\core.error_bytes[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4649_ (.D(_0109_),
    .RN(net57),
    .CLK(clknet_leaf_21_balanced_always_clk),
    .Q(\core.error_bytes[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4650_ (.D(_0110_),
    .RN(net50),
    .CLK(clknet_leaf_42_balanced_always_clk),
    .Q(\core.error_bytes[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4651_ (.D(_0112_),
    .RN(net57),
    .CLK(clknet_leaf_19_balanced_always_clk),
    .Q(\core.error_bytes[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4652_ (.D(_0113_),
    .RN(net57),
    .CLK(clknet_leaf_9_balanced_always_clk),
    .Q(\core.error_bytes[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4653_ (.D(_0114_),
    .RN(net57),
    .CLK(clknet_leaf_20_balanced_always_clk),
    .Q(\core.error_bytes[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4654_ (.D(_0115_),
    .RN(net58),
    .CLK(clknet_leaf_20_balanced_always_clk),
    .Q(\core.error_bytes[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4655_ (.D(_0116_),
    .RN(net58),
    .CLK(clknet_leaf_19_balanced_always_clk),
    .Q(\core.error_bytes[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4656_ (.D(_0117_),
    .RN(net58),
    .CLK(clknet_leaf_11_balanced_always_clk),
    .Q(\core.error_bytes[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4657_ (.D(_0118_),
    .RN(net58),
    .CLK(clknet_leaf_9_balanced_always_clk),
    .Q(\core.error_bytes[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4658_ (.D(_0119_),
    .RN(net58),
    .CLK(clknet_leaf_10_balanced_always_clk),
    .Q(\core.error_bytes[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4659_ (.D(_0120_),
    .RN(net58),
    .CLK(clknet_leaf_9_balanced_always_clk),
    .Q(\core.error_bytes[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4660_ (.D(_0121_),
    .RN(net58),
    .CLK(clknet_leaf_9_balanced_always_clk),
    .Q(\core.error_bytes[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4661_ (.D(_0123_),
    .RN(net56),
    .CLK(clknet_leaf_9_balanced_always_clk),
    .Q(\core.error_bytes[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4662_ (.D(_0124_),
    .RN(net56),
    .CLK(clknet_leaf_9_balanced_always_clk),
    .Q(\core.error_bytes[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4663_ (.D(_0035_),
    .RN(net59),
    .CLK(clknet_leaf_45_balanced_always_clk),
    .Q(\core.checked_bytes[0] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4664_ (.D(_0046_),
    .RN(net59),
    .CLK(clknet_leaf_44_balanced_always_clk),
    .Q(\core.checked_bytes[1] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4665_ (.D(_0057_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_45_balanced_always_clk),
    .Q(\core.checked_bytes[2] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4666_ (.D(_0060_),
    .RN(net60),
    .CLK(clknet_leaf_48_balanced_always_clk),
    .Q(\core.checked_bytes[3] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4667_ (.D(_0061_),
    .RN(net60),
    .CLK(clknet_leaf_46_balanced_always_clk),
    .Q(\core.checked_bytes[4] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4668_ (.D(_0062_),
    .RN(net59),
    .CLK(clknet_leaf_44_balanced_always_clk),
    .Q(\core.checked_bytes[5] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4669_ (.D(_0063_),
    .RN(net60),
    .CLK(clknet_leaf_46_balanced_always_clk),
    .Q(\core.checked_bytes[6] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4670_ (.D(_0064_),
    .RN(net60),
    .CLK(clknet_leaf_46_balanced_always_clk),
    .Q(\core.checked_bytes[7] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4671_ (.D(_0065_),
    .RN(net60),
    .CLK(clknet_leaf_46_balanced_always_clk),
    .Q(\core.checked_bytes[8] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4672_ (.D(_0066_),
    .RN(net60),
    .CLK(clknet_leaf_46_balanced_always_clk),
    .Q(\core.checked_bytes[9] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4673_ (.D(_0036_),
    .RN(net60),
    .CLK(clknet_leaf_45_balanced_always_clk),
    .Q(\core.checked_bytes[10] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4674_ (.D(_0037_),
    .RN(net53),
    .CLK(clknet_leaf_46_balanced_always_clk),
    .Q(\core.checked_bytes[11] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4675_ (.D(_0038_),
    .RN(net53),
    .CLK(clknet_leaf_38_balanced_always_clk),
    .Q(\core.checked_bytes[12] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4676_ (.D(_0039_),
    .RN(net53),
    .CLK(clknet_leaf_36_balanced_always_clk),
    .Q(\core.checked_bytes[13] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4677_ (.D(_0040_),
    .RN(net59),
    .CLK(clknet_leaf_44_balanced_always_clk),
    .Q(\core.checked_bytes[14] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4678_ (.D(_0041_),
    .RN(net59),
    .CLK(clknet_leaf_44_balanced_always_clk),
    .Q(\core.checked_bytes[15] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4679_ (.D(_0042_),
    .RN(net50),
    .CLK(clknet_leaf_38_balanced_always_clk),
    .Q(\core.checked_bytes[16] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4680_ (.D(_0043_),
    .RN(net50),
    .CLK(clknet_leaf_38_balanced_always_clk),
    .Q(\core.checked_bytes[17] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4681_ (.D(_0044_),
    .RN(net50),
    .CLK(clknet_leaf_41_balanced_always_clk),
    .Q(\core.checked_bytes[18] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4682_ (.D(_0045_),
    .RN(net50),
    .CLK(clknet_leaf_40_balanced_always_clk),
    .Q(\core.checked_bytes[19] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4683_ (.D(_0047_),
    .RN(net50),
    .CLK(clknet_leaf_41_balanced_always_clk),
    .Q(\core.checked_bytes[20] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4684_ (.D(_0048_),
    .RN(net59),
    .CLK(clknet_leaf_60_balanced_always_clk),
    .Q(\core.checked_bytes[21] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4685_ (.D(_0049_),
    .RN(net57),
    .CLK(clknet_leaf_43_balanced_always_clk),
    .Q(\core.checked_bytes[22] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4686_ (.D(_0050_),
    .RN(net57),
    .CLK(clknet_leaf_43_balanced_always_clk),
    .Q(\core.checked_bytes[23] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4687_ (.D(_0051_),
    .RN(net59),
    .CLK(clknet_leaf_60_balanced_always_clk),
    .Q(\core.checked_bytes[24] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4688_ (.D(_0052_),
    .RN(net59),
    .CLK(clknet_leaf_43_balanced_always_clk),
    .Q(\core.checked_bytes[25] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4689_ (.D(_0053_),
    .RN(net59),
    .CLK(clknet_leaf_60_balanced_always_clk),
    .Q(\core.checked_bytes[26] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4690_ (.D(_0054_),
    .RN(net59),
    .CLK(clknet_leaf_44_balanced_always_clk),
    .Q(\core.checked_bytes[27] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4691_ (.D(_0055_),
    .RN(net59),
    .CLK(clknet_leaf_60_balanced_always_clk),
    .Q(\core.checked_bytes[28] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4692_ (.D(_0056_),
    .RN(net59),
    .CLK(clknet_leaf_59_balanced_always_clk),
    .Q(\core.checked_bytes[29] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4693_ (.D(_0058_),
    .RN(net59),
    .CLK(clknet_leaf_59_balanced_always_clk),
    .Q(\core.checked_bytes[30] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4694_ (.D(_0059_),
    .RN(net59),
    .CLK(clknet_leaf_59_balanced_always_clk),
    .Q(\core.checked_bytes[31] ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4695_ (.D(_0205_),
    .RN(\core.reset_n ),
    .CLK(clknet_leaf_49_balanced_always_clk),
    .Q(\core.rx_ready ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4696_ (.D(_0171_),
    .RN(net42),
    .CLK(clknet_leaf_62_balanced_always_clk),
    .Q(\core.overflow ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4697_ (.D(_0132_),
    .RN(net59),
    .CLK(clknet_leaf_59_balanced_always_clk),
    .Q(\core.fail ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4698_ (.D(_0067_),
    .RN(net42),
    .CLK(clknet_leaf_62_balanced_always_clk),
    .Q(\core.done ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _4699_ (.D(_0204_),
    .RN(net44),
    .CLK(clknet_leaf_57_balanced_always_clk),
    .Q(\core.running ),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4731_ (.I(boost),
    .Z(uio_out[0]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4732_ (.I(\core.phy_tx_en ),
    .Z(uio_out[1]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4733_ (.I(\core.spi_reply[7] ),
    .Z(uo_out[0]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4734_ (.I(\core.phy_rx ),
    .Z(uo_out[1]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4735_ (.I(\core.running ),
    .Z(uo_out[2]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4736_ (.I(\core.passed ),
    .Z(uo_out[3]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4737_ (.I(\core.fail ),
    .Z(uo_out[4]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4738_ (.I(\core.heartbeat[19] ),
    .Z(uo_out[5]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4739_ (.I(\core.phy_tx ),
    .Z(uo_out[6]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 _4740_ (.I(\core.rx.valid ),
    .Z(uo_out[7]),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__icgtp_1 balanced_always_icg (.CLK(clknet_1_0__leaf_clk),
    .E(net88),
    .TE(net67),
    .Q(balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel balanced_always_icg_68 (.ZN(net67),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tieh balanced_always_icg_88 (.Z(net88),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2025_ (.I(_2025_),
    .Z(clknet_0__2025_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2026_ (.I(_2026_),
    .Z(clknet_0__2026_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2027_ (.I(_2027_),
    .Z(clknet_0__2027_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2028_ (.I(_2028_),
    .Z(clknet_0__2028_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2029_ (.I(_2029_),
    .Z(clknet_0__2029_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2030_ (.I(_2030_),
    .Z(clknet_0__2030_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2031_ (.I(_2031_),
    .Z(clknet_0__2031_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2032_ (.I(_2032_),
    .Z(clknet_0__2032_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2033_ (.I(_2033_),
    .Z(clknet_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2034_ (.I(_2034_),
    .Z(clknet_0__2034_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2035_ (.I(_2035_),
    .Z(clknet_0__2035_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2036_ (.I(_2036_),
    .Z(clknet_0__2036_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2037_ (.I(_2037_),
    .Z(clknet_0__2037_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2038_ (.I(_2038_),
    .Z(clknet_0__2038_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0__2039_ (.I(_2039_),
    .Z(clknet_0__2039_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0_balanced_always_clk (.I(balanced_always_clk),
    .Z(clknet_0_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_0_clk (.I(clk),
    .Z(clknet_0_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2025_ (.I(clknet_0__2025_),
    .Z(clknet_1_0__leaf__2025_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2026_ (.I(clknet_0__2026_),
    .Z(clknet_1_0__leaf__2026_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2027_ (.I(clknet_0__2027_),
    .Z(clknet_1_0__leaf__2027_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2028_ (.I(clknet_0__2028_),
    .Z(clknet_1_0__leaf__2028_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2029_ (.I(clknet_0__2029_),
    .Z(clknet_1_0__leaf__2029_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2030_ (.I(clknet_0__2030_),
    .Z(clknet_1_0__leaf__2030_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2031_ (.I(clknet_0__2031_),
    .Z(clknet_1_0__leaf__2031_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2032_ (.I(clknet_0__2032_),
    .Z(clknet_1_0__leaf__2032_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2034_ (.I(clknet_0__2034_),
    .Z(clknet_1_0__leaf__2034_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2035_ (.I(clknet_0__2035_),
    .Z(clknet_1_0__leaf__2035_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2036_ (.I(clknet_0__2036_),
    .Z(clknet_1_0__leaf__2036_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2037_ (.I(clknet_0__2037_),
    .Z(clknet_1_0__leaf__2037_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2038_ (.I(clknet_0__2038_),
    .Z(clknet_1_0__leaf__2038_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f__2039_ (.I(clknet_0__2039_),
    .Z(clknet_1_0__leaf__2039_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_0__f_clk (.I(clknet_0_clk),
    .Z(clknet_1_0__leaf_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2025_ (.I(clknet_0__2025_),
    .Z(clknet_1_1__leaf__2025_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2026_ (.I(clknet_0__2026_),
    .Z(clknet_1_1__leaf__2026_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2027_ (.I(clknet_0__2027_),
    .Z(clknet_1_1__leaf__2027_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2028_ (.I(clknet_0__2028_),
    .Z(clknet_1_1__leaf__2028_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2029_ (.I(clknet_0__2029_),
    .Z(clknet_1_1__leaf__2029_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2030_ (.I(clknet_0__2030_),
    .Z(clknet_1_1__leaf__2030_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2031_ (.I(clknet_0__2031_),
    .Z(clknet_1_1__leaf__2031_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2032_ (.I(clknet_0__2032_),
    .Z(clknet_1_1__leaf__2032_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2034_ (.I(clknet_0__2034_),
    .Z(clknet_1_1__leaf__2034_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2035_ (.I(clknet_0__2035_),
    .Z(clknet_1_1__leaf__2035_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2036_ (.I(clknet_0__2036_),
    .Z(clknet_1_1__leaf__2036_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2037_ (.I(clknet_0__2037_),
    .Z(clknet_1_1__leaf__2037_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2038_ (.I(clknet_0__2038_),
    .Z(clknet_1_1__leaf__2038_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f__2039_ (.I(clknet_0__2039_),
    .Z(clknet_1_1__leaf__2039_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_1_1__f_clk (.I(clknet_0_clk),
    .Z(clknet_1_1__leaf_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_3_0__f_balanced_always_clk (.I(clknet_0_balanced_always_clk),
    .Z(clknet_3_0__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_3_1__f_balanced_always_clk (.I(clknet_0_balanced_always_clk),
    .Z(clknet_3_1__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_3_2__f_balanced_always_clk (.I(clknet_0_balanced_always_clk),
    .Z(clknet_3_2__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_3_3__f_balanced_always_clk (.I(clknet_0_balanced_always_clk),
    .Z(clknet_3_3__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_3_4__f_balanced_always_clk (.I(clknet_0_balanced_always_clk),
    .Z(clknet_3_4__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_3_5__f_balanced_always_clk (.I(clknet_0_balanced_always_clk),
    .Z(clknet_3_5__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_3_6__f_balanced_always_clk (.I(clknet_0_balanced_always_clk),
    .Z(clknet_3_6__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_3_7__f_balanced_always_clk (.I(clknet_0_balanced_always_clk),
    .Z(clknet_3_7__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_0_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_0_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_10_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_10_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_11_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_11_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_12_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_12_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_13_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_13_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_14_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_14_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_15_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_15_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_1_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_1_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_2_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_2_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_3_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_3_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_4_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_4_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_5_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_5_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_6_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_6_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_7_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_7_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_8_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_8_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_4_9_0__2033_ (.I(clknet_0__2033_),
    .Z(clknet_4_9_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_0_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_0_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_10_balanced_always_clk (.I(clknet_3_3__leaf_balanced_always_clk),
    .Z(clknet_leaf_10_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_11_balanced_always_clk (.I(clknet_3_3__leaf_balanced_always_clk),
    .Z(clknet_leaf_11_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_12_balanced_always_clk (.I(clknet_3_3__leaf_balanced_always_clk),
    .Z(clknet_leaf_12_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_13_balanced_always_clk (.I(clknet_3_3__leaf_balanced_always_clk),
    .Z(clknet_leaf_13_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_14_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_14_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_15_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_15_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_16_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_16_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_17_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_17_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_18_balanced_always_clk (.I(clknet_3_3__leaf_balanced_always_clk),
    .Z(clknet_leaf_18_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_19_balanced_always_clk (.I(clknet_3_6__leaf_balanced_always_clk),
    .Z(clknet_leaf_19_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_1_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_1_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_20_balanced_always_clk (.I(clknet_3_4__leaf_balanced_always_clk),
    .Z(clknet_leaf_20_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_21_balanced_always_clk (.I(clknet_3_6__leaf_balanced_always_clk),
    .Z(clknet_leaf_21_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_22_balanced_always_clk (.I(clknet_3_6__leaf_balanced_always_clk),
    .Z(clknet_leaf_22_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_23_balanced_always_clk (.I(clknet_3_6__leaf_balanced_always_clk),
    .Z(clknet_leaf_23_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_24_balanced_always_clk (.I(clknet_3_6__leaf_balanced_always_clk),
    .Z(clknet_leaf_24_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_25_balanced_always_clk (.I(clknet_3_6__leaf_balanced_always_clk),
    .Z(clknet_leaf_25_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_26_balanced_always_clk (.I(clknet_3_6__leaf_balanced_always_clk),
    .Z(clknet_leaf_26_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_27_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_27_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_28_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_28_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_29_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_29_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_2_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_2_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_30_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_30_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_31_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_31_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_32_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_32_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_33_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_33_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_34_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_34_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_35_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_35_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_36_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_36_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_37_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_37_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_38_balanced_always_clk (.I(clknet_3_4__leaf_balanced_always_clk),
    .Z(clknet_leaf_38_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_39_balanced_always_clk (.I(clknet_3_7__leaf_balanced_always_clk),
    .Z(clknet_leaf_39_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_3_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_3_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_40_balanced_always_clk (.I(clknet_3_4__leaf_balanced_always_clk),
    .Z(clknet_leaf_40_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_41_balanced_always_clk (.I(clknet_3_4__leaf_balanced_always_clk),
    .Z(clknet_leaf_41_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_42_balanced_always_clk (.I(clknet_3_6__leaf_balanced_always_clk),
    .Z(clknet_leaf_42_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_43_balanced_always_clk (.I(clknet_3_4__leaf_balanced_always_clk),
    .Z(clknet_leaf_43_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_44_balanced_always_clk (.I(clknet_3_4__leaf_balanced_always_clk),
    .Z(clknet_leaf_44_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_45_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_45_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_46_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_46_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_47_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_47_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_48_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_48_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_49_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_49_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_4_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_4_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_50_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_50_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_51_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_51_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_52_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_52_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_53_balanced_always_clk (.I(clknet_3_5__leaf_balanced_always_clk),
    .Z(clknet_leaf_53_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_54_balanced_always_clk (.I(clknet_3_1__leaf_balanced_always_clk),
    .Z(clknet_leaf_54_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_55_balanced_always_clk (.I(clknet_3_1__leaf_balanced_always_clk),
    .Z(clknet_leaf_55_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_56_balanced_always_clk (.I(clknet_3_1__leaf_balanced_always_clk),
    .Z(clknet_leaf_56_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_57_balanced_always_clk (.I(clknet_3_1__leaf_balanced_always_clk),
    .Z(clknet_leaf_57_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_58_balanced_always_clk (.I(clknet_3_4__leaf_balanced_always_clk),
    .Z(clknet_leaf_58_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_59_balanced_always_clk (.I(clknet_3_4__leaf_balanced_always_clk),
    .Z(clknet_leaf_59_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_5_balanced_always_clk (.I(clknet_3_2__leaf_balanced_always_clk),
    .Z(clknet_leaf_5_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_60_balanced_always_clk (.I(clknet_3_0__leaf_balanced_always_clk),
    .Z(clknet_leaf_60_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_61_balanced_always_clk (.I(clknet_3_0__leaf_balanced_always_clk),
    .Z(clknet_leaf_61_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_62_balanced_always_clk (.I(clknet_3_0__leaf_balanced_always_clk),
    .Z(clknet_leaf_62_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_63_balanced_always_clk (.I(clknet_3_0__leaf_balanced_always_clk),
    .Z(clknet_leaf_63_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_64_balanced_always_clk (.I(clknet_3_1__leaf_balanced_always_clk),
    .Z(clknet_leaf_64_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_65_balanced_always_clk (.I(clknet_3_1__leaf_balanced_always_clk),
    .Z(clknet_leaf_65_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_66_balanced_always_clk (.I(clknet_3_1__leaf_balanced_always_clk),
    .Z(clknet_leaf_66_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_6_balanced_always_clk (.I(clknet_3_3__leaf_balanced_always_clk),
    .Z(clknet_leaf_6_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_7_balanced_always_clk (.I(clknet_3_3__leaf_balanced_always_clk),
    .Z(clknet_leaf_7_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_8_balanced_always_clk (.I(clknet_3_0__leaf_balanced_always_clk),
    .Z(clknet_leaf_8_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkbuf_leaf_9_balanced_always_clk (.I(clknet_3_3__leaf_balanced_always_clk),
    .Z(clknet_leaf_9_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_3 clkload0 (.I(clknet_1_0__leaf_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_4 clkload1 (.I(clknet_3_0__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload10 (.I(clknet_leaf_62_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_2 clkload11 (.I(clknet_leaf_63_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload12 (.I(clknet_leaf_55_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload13 (.I(clknet_leaf_57_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_2 clkload14 (.I(clknet_leaf_64_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload15 (.I(clknet_leaf_65_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_3 clkload16 (.I(clknet_leaf_66_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload17 (.I(clknet_leaf_1_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload18 (.I(clknet_leaf_2_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload19 (.I(clknet_leaf_3_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_4 clkload2 (.I(clknet_3_1__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload20 (.I(clknet_leaf_4_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload21 (.I(clknet_leaf_5_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload22 (.I(clknet_leaf_14_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload23 (.I(clknet_leaf_15_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload24 (.I(clknet_leaf_16_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload25 (.I(clknet_leaf_17_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload26 (.I(clknet_leaf_6_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload27 (.I(clknet_leaf_7_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload28 (.I(clknet_leaf_11_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload29 (.I(clknet_leaf_13_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload3 (.I(clknet_3_2__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_2 clkload30 (.I(clknet_leaf_18_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload31 (.I(clknet_leaf_43_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload32 (.I(clknet_leaf_36_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload33 (.I(clknet_leaf_37_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload34 (.I(clknet_leaf_45_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload35 (.I(clknet_leaf_47_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload36 (.I(clknet_leaf_48_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload37 (.I(clknet_leaf_49_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload38 (.I(clknet_leaf_50_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload39 (.I(clknet_leaf_52_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_3 clkload4 (.I(clknet_3_3__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_2 clkload40 (.I(clknet_leaf_53_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload41 (.I(clknet_leaf_19_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload42 (.I(clknet_leaf_21_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_2 clkload43 (.I(clknet_leaf_22_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload44 (.I(clknet_leaf_23_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload45 (.I(clknet_leaf_24_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload46 (.I(clknet_leaf_25_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload47 (.I(clknet_leaf_42_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload48 (.I(clknet_leaf_27_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload49 (.I(clknet_leaf_29_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_3 clkload5 (.I(clknet_3_4__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload50 (.I(clknet_leaf_30_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload51 (.I(clknet_leaf_31_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload52 (.I(clknet_leaf_32_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload53 (.I(clknet_leaf_33_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload54 (.I(clknet_leaf_34_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload55 (.I(clknet_leaf_39_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload56 (.I(clknet_1_0__leaf__2037_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_3 clkload57 (.I(clknet_4_2_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_4 clkload58 (.I(clknet_4_3_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_4 clkload59 (.I(clknet_4_4_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_3 clkload6 (.I(clknet_3_6__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_4 clkload60 (.I(clknet_4_6_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_8 clkload61 (.I(clknet_4_7_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_3 clkload62 (.I(clknet_4_8_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_4 clkload63 (.I(clknet_4_9_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_4 clkload64 (.I(clknet_4_10_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_8 clkload65 (.I(clknet_4_11_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_8 clkload66 (.I(clknet_4_12_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_8 clkload67 (.I(clknet_4_13_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_4 clkload68 (.I(clknet_4_14_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__inv_2 clkload69 (.I(clknet_4_15_0__2033_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload7 (.I(clknet_3_7__leaf_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload70 (.I(clknet_1_0__leaf__2031_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload71 (.I(clknet_1_1__leaf__2025_),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 clkload8 (.I(clknet_leaf_8_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_2 clkload9 (.I(clknet_leaf_61_balanced_always_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 delaybuf_0_clk (.I(clknet_1_1__leaf_clk),
    .Z(delaynet_0_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 delaybuf_1_clk (.I(clknet_1_0__leaf_clk),
    .Z(delaynet_1_clk),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold100 (.I(\core.spi_write ),
    .Z(net100),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold101 (.I(\core.spi_address[1] ),
    .Z(net101),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold102 (.I(\core.spi_address[3] ),
    .Z(net102),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold103 (.I(\core.spi_address[0] ),
    .Z(net103),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold104 (.I(\core.spi_address[4] ),
    .Z(net104),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold105 (.I(\core.spi_address[5] ),
    .Z(net105),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold106 (.I(\core.spi_address[2] ),
    .Z(net106),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold107 (.I(\core.spi_address[6] ),
    .Z(net107),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold129 (.I(net169),
    .Z(net129),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold130 (.I(net174),
    .Z(net130),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold131 (.I(\core.baud_div[0] ),
    .Z(net131),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold132 (.I(_0293_),
    .Z(net132),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold133 (.I(\core.baud_div[1] ),
    .Z(net133),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold134 (.I(_0432_),
    .Z(net134),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold135 (.I(\core.baud_div[3] ),
    .Z(net135),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold136 (.I(_0437_),
    .Z(net136),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold137 (.I(\core.baud_div[4] ),
    .Z(net137),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold138 (.I(_0439_),
    .Z(net138),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold139 (.I(_0303_),
    .Z(net139),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold140 (.I(\core.baud_div[5] ),
    .Z(net140),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold141 (.I(_0442_),
    .Z(net141),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold142 (.I(\core.baud_div[6] ),
    .Z(net142),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold143 (.I(_0444_),
    .Z(net143),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold144 (.I(_0305_),
    .Z(net144),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold145 (.I(\core.baud_div[7] ),
    .Z(net145),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold146 (.I(_0447_),
    .Z(net146),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold147 (.I(\core.baud_div[8] ),
    .Z(net147),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold148 (.I(\core.baud_div[9] ),
    .Z(net148),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold149 (.I(\core.baud_div[10] ),
    .Z(net149),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold150 (.I(_0454_),
    .Z(net150),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold151 (.I(\core.baud_div[11] ),
    .Z(net151),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold152 (.I(_0456_),
    .Z(net152),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold153 (.I(\core.baud_div[12] ),
    .Z(net153),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold154 (.I(_0296_),
    .Z(net154),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold155 (.I(\core.baud_div[13] ),
    .Z(net155),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold156 (.I(_0460_),
    .Z(net156),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold157 (.I(\core.baud_div[14] ),
    .Z(net157),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold158 (.I(_0462_),
    .Z(net158),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold159 (.I(\core.baud_div[15] ),
    .Z(net159),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold160 (.I(_0464_),
    .Z(net160),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold161 (.I(\core.bus_data[1] ),
    .Z(net161),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold162 (.I(\core.bus_data[2] ),
    .Z(net162),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold163 (.I(\core.tx_register[0] ),
    .Z(net163),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold164 (.I(_1565_),
    .Z(net164),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold165 (.I(\core.tx_register[1] ),
    .Z(net165),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold166 (.I(_1572_),
    .Z(net166),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold167 (.I(_0227_),
    .Z(net167),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold168 (.I(\core.tx_register[2] ),
    .Z(net168),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold169 (.I(\core.tx_register[3] ),
    .Z(net169),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold170 (.I(_0882_),
    .Z(net170),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold171 (.I(_0229_),
    .Z(net171),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold172 (.I(\core.tx_register[4] ),
    .Z(net172),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold173 (.I(\core.tx_register[5] ),
    .Z(net173),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold174 (.I(\core.tx_register[6] ),
    .Z(net174),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold175 (.I(net130),
    .Z(net175),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold176 (.I(_0232_),
    .Z(net176),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold177 (.I(\core.tx_register[7] ),
    .Z(net177),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold178 (.I(\core.tx.frame[1] ),
    .Z(net178),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold179 (.I(_0329_),
    .Z(net179),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 hold180 (.I(\core.rx.data[3] ),
    .Z(net180),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold91 (.I(net178),
    .Z(net91),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold92 (.I(\core.rx.data[6] ),
    .Z(net92),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold93 (.I(\core.rx.data[4] ),
    .Z(net93),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold94 (.I(\core.rx.data[7] ),
    .Z(net94),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold95 (.I(\core.rx.data[5] ),
    .Z(net95),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold96 (.I(\core.rx.data[3] ),
    .Z(net96),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold97 (.I(\core.rx.data[0] ),
    .Z(net97),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold98 (.I(\core.rx.data[2] ),
    .Z(net98),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__dlyc_1 hold99 (.I(\core.rx.data[1] ),
    .Z(net99),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 input1 (.I(ena),
    .Z(net1),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 input2 (.I(rst_n),
    .Z(net2),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 input3 (.I(ui_in[0]),
    .Z(net3),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 input4 (.I(ui_in[1]),
    .Z(net4),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_1 input5 (.I(ui_in[2]),
    .Z(net5),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_12 load_slew10 (.I(_0934_),
    .Z(net10),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew114 (.I(_1654_),
    .Z(net114),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew115 (.I(_0758_),
    .Z(net115),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew116 (.I(_1652_),
    .Z(net116),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew118 (.I(_1646_),
    .Z(net118),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew119 (.I(_1644_),
    .Z(net119),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew123 (.I(_0937_),
    .Z(net123),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew125 (.I(net126),
    .Z(net125),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew126 (.I(_0546_),
    .Z(net126),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew13 (.I(_0933_),
    .Z(net13),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew15 (.I(_0935_),
    .Z(net15),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew16 (.I(_0935_),
    .Z(net16),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew17 (.I(net18),
    .Z(net17),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_4 load_slew18 (.I(_0715_),
    .Z(net18),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 load_slew19 (.I(net23),
    .Z(net19),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 load_slew20 (.I(net22),
    .Z(net20),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 load_slew22 (.I(_0714_),
    .Z(net22),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew23 (.I(_0714_),
    .Z(net23),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew24 (.I(_0589_),
    .Z(net24),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew25 (.I(net26),
    .Z(net25),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew26 (.I(net28),
    .Z(net26),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew27 (.I(net28),
    .Z(net27),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew28 (.I(_0589_),
    .Z(net28),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew29 (.I(net31),
    .Z(net29),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew31 (.I(net32),
    .Z(net31),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew32 (.I(net33),
    .Z(net32),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew33 (.I(net34),
    .Z(net33),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew34 (.I(\core.rx.reset_n ),
    .Z(net34),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew35 (.I(net36),
    .Z(net35),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew38 (.I(_0410_),
    .Z(net38),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew39 (.I(net40),
    .Z(net39),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew40 (.I(_0524_),
    .Z(net40),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew41 (.I(net42),
    .Z(net41),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew43 (.I(net44),
    .Z(net43),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew44 (.I(\core.reset_n ),
    .Z(net44),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew45 (.I(net46),
    .Z(net45),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew47 (.I(net53),
    .Z(net47),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew48 (.I(net49),
    .Z(net48),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew49 (.I(net53),
    .Z(net49),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew50 (.I(net53),
    .Z(net50),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew51 (.I(net52),
    .Z(net51),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew52 (.I(net60),
    .Z(net52),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_12 load_slew53 (.I(net60),
    .Z(net53),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_12 load_slew54 (.I(net55),
    .Z(net54),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew55 (.I(net58),
    .Z(net55),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_12 load_slew56 (.I(net58),
    .Z(net56),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew57 (.I(net59),
    .Z(net57),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew58 (.I(net59),
    .Z(net58),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew59 (.I(\core.reset_n ),
    .Z(net59),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew6 (.I(net7),
    .Z(net6),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 load_slew60 (.I(\core.reset_n ),
    .Z(net60),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_4 load_slew7 (.I(net8),
    .Z(net7),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 load_slew9 (.I(_1000_),
    .Z(net9),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_4 max_cap108 (.I(net109),
    .Z(net108),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_4 max_cap110 (.I(_0901_),
    .Z(net110),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 max_cap122 (.I(_1614_),
    .Z(net122),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 max_cap124 (.I(_0548_),
    .Z(net124),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_4 max_cap127 (.I(_0829_),
    .Z(net127),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180_diff_phy phy (.din(\core.phy_tx ),
    .boost(boost),
    .tx_en(\core.phy_tx_en ),
    .busp(ua[0]),
    .busn(ua[1]),
    .dout(\core.phy_rx ),
    .VDPWR(VDPWR),
    .VGND(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8 (.ZN(net76),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_77 (.ZN(net77),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_78 (.ZN(net78),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_79 (.ZN(net79),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_80 (.ZN(net80),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_81 (.ZN(net81),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_82 (.ZN(net82),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_83 (.ZN(net83),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_84 (.ZN(net84),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_85 (.ZN(net85),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_86 (.ZN(net86),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tiel tt_um_dvirdc_gf180_diff8_87 (.ZN(net87),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tieh tt_um_dvirdc_gf180_diff8_89 (.Z(net89),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__tieh tt_um_dvirdc_gf180_diff8_90 (.Z(net90),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_4 wire109 (.I(_1221_),
    .Z(net109),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 wire11 (.I(_0933_),
    .Z(net11),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire111 (.I(\core.passed ),
    .Z(net111),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire112 (.I(_0015_),
    .Z(net112),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire113 (.I(_0016_),
    .Z(net113),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire117 (.I(_1650_),
    .Z(net117),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 wire12 (.I(net13),
    .Z(net12),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire120 (.I(_1641_),
    .Z(net120),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire121 (.I(_1625_),
    .Z(net121),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_8 wire128 (.I(_1595_),
    .Z(net128),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire14 (.I(net16),
    .Z(net14),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__clkbuf_2 wire21 (.I(_0714_),
    .Z(net21),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire30 (.I(net32),
    .Z(net30),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire36 (.I(net37),
    .Z(net36),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire37 (.I(_0410_),
    .Z(net37),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 wire42 (.I(net44),
    .Z(net42),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_8 wire46 (.I(net47),
    .Z(net46),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 gf180mcu_fd_sc_mcu7t5v0__buf_2 wire8 (.I(_1000_),
    .Z(net8),
    .VDD(VDPWR),
    .VNW(VDPWR),
    .VPW(VGND),
    .VSS(VGND));
 assign uio_oe[0] = net89;
 assign uio_oe[1] = net90;
 assign uio_oe[2] = net76;
 assign uio_oe[3] = net77;
 assign uio_oe[4] = net78;
 assign uio_oe[5] = net79;
 assign uio_oe[6] = net80;
 assign uio_oe[7] = net81;
 assign uio_out[2] = net82;
 assign uio_out[3] = net83;
 assign uio_out[4] = net84;
 assign uio_out[5] = net85;
 assign uio_out[6] = net86;
 assign uio_out[7] = net87;
endmodule

// SPDX-License-Identifier: Apache-2.0
// Analog layout boundary only. This declaration implements no circuit.
`timescale 1ns/1ps
`default_nettype none
(* blackbox *) module gf180_diff_phy(input wire din,boost,tx_en,output wire dout,
 inout wire busp,busn,VDPWR,VGND);
endmodule
`default_nettype wire
