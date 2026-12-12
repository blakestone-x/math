#!/usr/bin/env python3
"""Independent explicit divisor-sum audit for the 163 active q263 complement packets only."""
from hashlib import sha256
import json
import math
import resource
import sys
import time

ANCHORS=[[0,80,22771,"359c74b85cf0720ef73a0ff2c5589a79f5606ba43e8de8ed2aa4051832ec9632","d2e432eeb7d567c92de9eb94caa235cdc6e7ae9c86ea19b2609e13fb99b34ab3",1021,"b29f20b33d0c2f2d2d499d9c57c37539d911d2bca7a5969da5770d321856a2c9"],[80,160,23017,"a5436b9ef3311646b807b6cdf88849024168cc011190b120e1c1b6118dccbca3","65d1ee22a55e1791f7f13194d44ba8c60a117026ff3b29cc20613330df5b50d4",1669,"ef6fa0dcf287ca361584f1bbfce4030f824c06dd4e7ac2bf150db8a7ebc0f3b8"],[160,240,23449,"4fcbcea646bed7c009201a3932db0dc9312a8208d79805e90e142c9a2c9f5875","8d3a50a8a1fa8184e5baf3b374db4837494d0966d929a7ab73e9ad7e7c5185f5",2321,"5d1e6a8d8944a3a084c0ed807c8cf4a0e6f9e11c3572b25d0d8c313f33632748"],[240,320,23681,"4496fa2e75277466ad43bdc0efbd20c3261f90751c948994b6fc02d7220c92ae","8e3e6f0c66b1dc47739acde07c62128c3416d361741279b75a196272d774976e",2957,"9721b51fcfa6655fedc0a19cf4af2d0753873c01d48825418565b48feec5c055"],[320,400,23866,"34b4ea484c7dcb35ea48244e588dbb6a607a37c1632b60f560d254b66952e207","244e030bd389f2c1c0423ec606cf8865a088c0472da7933df79c1c391cf4c465",4235,"3af5d9a29fa39ee653eec7d3d34522003adfbc3f4aee8e5d95c4389748203e66"],[400,480,24008,"6224aa0f6098f890f7b6cc2da6ef18e010ab449083dc0e4007b1c3279c0e8e30","652124f8e14da5df6c0be16c5bf6ec0e5b6b9c26ec7ed5430b0e86a9a69d2db2",4878,"29b9a3b551a6702e7724331a2e019ebe39efa304f9b6541569179b0c757383ac"],[480,560,24075,"72236cd65d5764ee60161ab65b866a04bc420c5fff6c755483c9f66690e19c67","1a3167dd6fc1730eec3ecd8627c98ab1723ad1c2241443b5bff3acbcc81726ba",6148,"330cf198b7ce568b6d45bba49ddb896c3895d2e13083d6d84e1cfc2a044e1369"],[560,640,24095,"43b03c924872c94768a9f1581b4e4bc7cb4385415e29be766601c0c5b25d01f7","dbf71ecc669a8bbdebd1abe09c2044e3feb479e1b15bfa94b30a005196c73a44",8067,"0d663d23759fc79b3d4454b540fed8913b7b8b07f6b40e69142a87846d7b1241"],[640,720,24027,"e61515558b77f4dd18aae593f914b803617f81b9233569f3f97948f8dc21a162","cd6c44c1c82c222f2aa8cd51a71608bb519b92b62901760402a577cef46e0eca",9344,"04f9f4ff69188fa7f3823afb13071df56077d31eef1793a20032e124d5cb1eab"],[720,800,24067,"50cd17927fec360329dcb19f0a5444b6c4d796089aa4bc6b1e447968c1d646f0","e5b9f3d18811b0e48724642116594616269217f8fe1315267e318c586b1b1dee",10624,"719115b1d559f6162aa1529c4bdd5480232bc0bed4367ef4c1d3bf9af480f8ee"],[800,880,24088,"c1b0737ac234732eabda1c3f7efc7ea28634bec9c30259bfde7c29a8a3d410ec","4046da915a7dd0430093dd2243b4cacde53ec44652fffcb53ec69a908669dc13",10642,"82d21e3fdcce67451d404460e91d2a016a3bfbd610fe6381aa4d2275c963c825"],[880,960,23958,"0876e1951a4d2212ca398c37e3221b08b3a96503558ff0865d48b453340188c7","6ea2ce51d662de16f9661afcfaee73dfebb204d27129c6321f2098f6561c678f",9337,"80a324ea1293d46c7c36443d55cabbc4712570d8f17a4ac01c4d8b38e2e89fd9"],[960,1040,23872,"2d669e8bba04e175ef1e4e2c80dce9358d84cf27b4727dbf7ed527e7c7d8266b","798481a318e32567b4f5e6d3b877405a6d4777a0d49777b1d3c50683cc98631d",8048,"00e318a6dc39c0c6b9b41a24574afff60c686cb67342ba35d1b871cc4aab005c"],[1040,1120,23777,"05b6337b0d5956e29c97e4fca12ae87e436109503bd7dd05665cc8824d97b5ee","a2af0683c2b251dcecb6e9c61f2c86544d04413c956f8aba5f386bfcfaf7ec00",8028,"f6e0903d1604f8513270054ef4baf74b6efce76d92914c47b0d87372d29516b8"],[1120,1200,23805,"a52c90a56cd6cd23ddd16287b66a415b6859c5f2f9c61d5dd659877faadd8275","9eda0a9222217b3d97c7a6ffb8b9abda49469168ff4c8ed4b0b5032b46bbeed4",6763,"7fdea2336a7956b53549d1ad3686af9d3828cf5defb743334fcff182728f3be4"],[1200,1280,24007,"21082fc7329162676b4ef539c2bfcd046e275673aeedee95bfb2c5b788f06336","d937431695218ba17b2b27f933b0b23876af1e38619d17726a2a8a927a399b53",6142,"22a52fa83dc055a4a47570dffea872e9f459bc7ec116eefaee9f28ee640b0a95"],[1280,1360,24019,"0b2ddfde5e69da64b931b9f2de5c7204d30a0f616c78d70a5f21ddf6d1dc9144","35674657c2293357897e001cc5f1ffe2d7addab525739855ea97503005dc2479",4871,"e3d09d4d8ba28a4751a1865da943fab74fe7f3def9db558e0d8bb79fa341ef24"],[1360,1440,24158,"8ead4a7ba360b6fe022976c6e06aaa0e67a328aef735f1c10899cedc89f38736","7033ff92fd7b20374d4e4a69471b9547977fa3def68c24a4f2cd5fdba1279738",3613,"87ce85f68707802bcdfc830149d277a2548141f1c05d3b733a30add035a3e560"],[1440,1520,24208,"afb873754bd5059c5557d6b8904c1a9382da76e0da5c9547dfe4629dab3b152c","cea2cc4caa2630d8637558cb0702ed575fee55fad196f18e728c1826e1ac955c",2338,"7e51b26f04a4c7fef49ee225619b334976e1c85f842983a4a09694d05a4d8621"],[1520,1600,24072,"8d5ea6368044c7ce950e37678c91d19274b6926b81cfacc77f850ca485aabdca","8d2fc9761fa5145aeda56c0e3cf39d24b01049848f1778a31315c6de3e02add7",1052,"4ec5f00bd39d150f8975794fa1ef31cfa05f121b7eedb2277e71eefd4a6c29fc"]]
RAW={"1:1":[153102,"78b69f142b04b4f528f75027229e9703d41008f3365d28531df8e3eb446b5aca"],"2:1":[172275,"38832bae245ae8b216ed8224435cb689d67ae7a8b72c589f595e0a0d3936feb5"],"2:2":[109437,"1e5dae7cb91ecb04feb7895a9d77423ac00abb09e726c63433f44c582181dcb1"],"3:1":[174635,"4a4d128f9204e5b21c261448dc8bc0a04fd7770b01a64e992a0f603f7b87c153"],"3:2":[175133,"db992925df1944722b65d60a0db3daa08e4d02035c8a7536e4d0dbc4686f1745"],"3:3":[65871,"4a8e1cf4281c800e26949f33ca8aaabb3b06d571273c2832de8ef30d66dab6cf"],"4:1":[175999,"be3d9850a6f951753afe3e8cd149f16dbeecdc522d2acf101e67b22cc2d376d0"],"4:2":[183028,"62d465e1502233b2e00b2d72ca21cee2a17afdfe4f6120d9677abe6cdcd954d8"],"4:3":[168160,"7441c71cb656dc5479e022685c68774598a0b9b6b19b5d0c58f4661e8e985a0d"],"4:4":[60056,"dd0e3a42db000f4048fdb310b8e5c50c6e0977d291da1bbf63edd5294940ae1a"],"5:1":[161349,"26dd4c3d335c9927e9184761e0df73b6b111f6b8d25f35422453d54e142684d3"],"5:2":[159041,"ad06289906b72b59d9c6fce17113b70ad43110c7bccb98c2178f14578cc847c8"],"5:3":[146950,"d7ca73ac7e889b4645f08b906075bf8a431d5ffd89f004a5275af2ddeac673de"],"5:4":[143678,"c8a4db2b0c619f1469e47be202211576549f12c92def58b794f81f34235cad40"],"5:5":[140134,"a001f993fc253a37f59740978b231ec7730fd16668f235cb03d2fb270f4af70f"],"5:6":[33148,"c204078bb7e371305afa7e190de1591603dcce68c35c6e0159cdd8c5689a8235"],"6:1":[134465,"bcae6c1c040e4514a15136e3345937f3d97db0b8bbfb472568ffb625cf611221"],"6:2":[130783,"ea2101677e9fbda1420887e01b92deb8c819ac4d91d6c5793a22c382588cae4d"],"6:3":[119089,"aba732f1facf4e6930a04148b2f958f3cf36689ebd95581a6a9355bab2e5682f"],"6:4":[108809,"aed7624c45adacfce5164eb0200c8c420eb9a5a2c98604c92ad6d0e30d06fb70"],"6:5":[108515,"795b9286afa216a7ac0ce385ba1429836e10cb45af7776ebabaeb744f4d486b3"],"6:6":[98313,"9891d8fc0a3456b1433c85c69730a09698850cd1c0ddbf74c87639fe9358aa89"],"6:7":[62387,"8ff779f2043f176ebc2eb66fe9ef27e32174a1ec09aa6688ea0159b172481157"],"7:1":[89290,"34e47ce719a8a7f270700c194ed79819da24a45687dee24a94d5610c608a161b"],"7:2":[102662,"377fda334e65780dfab6caebee2e59a7a3e7ae17d450b76519d95848825090fd"],"7:3":[99708,"ca9e3a31ad658756544f93d68597b894a350d8b31f534fb41b30257f432c7e56"],"7:4":[99723,"a65a3466f111d09a524b1e886b22ad1162529c3eed575ebd4dc4164046f00795"],"7:5":[98694,"420e90ff88d16ea612dcbcb0f8018266aa8ce754b05fe9d0dc95d1995797a8e0"],"7:6":[97822,"daf921a3cfc15b95939bc82a94e7442f59f204874fd0a8ba327318aef90bfdb4"],"7:7":[85881,"9f2214505051996b9ec1adf8704d9f24447d544e6474b4cbcfb1bcddcd44ddcf"],"7:8":[84962,"793fa621203bcb11333e659fef8b0d5b623abac51dfc008bc4c65a042b353b8c"],"7:9":[84610,"c27d0306da78fbb04dec62233f2bdf8717f7095175f8f8e56209d189a3faaa14"],"8:1":[83705,"5be906b06dd59c33bd76e4ac4c7bc0a883be3678e51d69eedb7b934e1d4bfe62"],"8:2":[83120,"98e76e700a7932aed4ced6a86fa56cfad84953a0c9a8e379d079b03f168b60c0"],"8:3":[72057,"e12d9843e7e81035851e6c9e1ee0257e578776c1d1c2e18cd2838cd0bbaba9a0"],"8:4":[71225,"1ae6ca5d1d2c1ca3533dd03a7a2046d4ab3e3f74b5b547ea036904791119b3df"],"8:5":[70523,"3a462261477fbf66320bbce8168e672de71f5ce1c1eee94a63157e81cd3ecf58"],"8:6":[69483,"90822a1533e0591884d011306f8760907fffbcf6472332ca0c0dbb4ceb19916d"],"8:7":[69299,"0f4f73c5a0c15c617da424e17948a3152f9d0a3fa9dd89cec0373a1289cb1c12"],"8:8":[68457,"0e8461d1b296ea88778e20c561c0def111ef66e522df4536c971270b4784e9f5"],"8:9":[69049,"53268fcd96dd39ff44611a6e4e273f42ba166f13947359a9413158d011fa302f"],"8:10":[68797,"9e713259b0a161d1ffbd26f22726265b1f423c1a196ee13da90b3d8bdccd2b67"],"8:11":[58420,"0ab862873e8efa5572170b6525a0a08fd7edfa8751658b48df6f3530d5f3f4c8"],"8:12":[19527,"279da23f10ea52fed2017f247f11b77ba71a20f725cd9723e933abc4e50b931e"],"9:1":[57462,"d5e81a3ea7a77988ed07134ae55b842b88902b45f32545591fe908e5acd0e3d6"],"9:2":[56894,"9766cd92fc5766608d110e1065c436e4ad21e0398ef2dfd04304c30482aa84f1"],"9:3":[56180,"a45eecc0b3419db0d3c187ddb69891d198237e816b4601374e74a3cc28df824d"],"9:4":[55894,"ac72a922c36391951dd475d901e912760817b4c80ff8f1ebd5c6ff554f1ce464"],"9:5":[55344,"86cb5bbb2c839a9b77328ea2a45ceadb249924152cba4e43e790aa7e32bcf942"],"9:6":[54899,"6711622a36aa0b2062ca48f834728627b7a24636f60b8c47e46fd04f22117fe9"],"9:7":[54262,"4c0788a1a2d85d1dc6f561cfce3ed87110760aaa91befef0e57ae49e31d08105"],"9:8":[53631,"1d77bea4f23a0459d44382b019f2de45935bd608cba60215f8d82a07adee06d0"],"9:9":[53112,"05309f7bd7696c5218349c666113ebf6de7c31140272970104d71a02a59774ad"],"9:10":[52477,"bdd8c6d1e39d4812cd6266714dd7e770cd0364675e6230f15e08c2046f695a00"],"9:11":[51705,"0d53e8fafb2aad40c1f0b3609843aa2661ad926dd07e0a6eab348abf5139c05a"],"9:12":[51275,"9d7b2fa00798a62db97f0147517fa907790a08d3dcdaa5ace899e3f04be83261"],"9:13":[50756,"aa84ff6d31a400a695a21474f9642d1d95e889887379612889269475f5f629c6"],"9:14":[17030,"e19286b5ce2028fcfe65f13589e032ea1b402efeb19da3a4085a82422b090b77"],"10:1":[49941,"f055e01f1a04daa44e74a1c7d05ceab1c1b8d413b4f7db206cac8abe5096e379"],"10:2":[40804,"58d9e3daadec77cfdf26316cb85c521e9d1bb0de5c8d3440ce4928f8e053da7a"],"10:3":[40423,"db10c8c0c2a81badef6238f4b9778a107121fbbc7575893f8317903a73977778"],"10:4":[39912,"810738b4423318705001fba0882549271dc56d70f404719e234ef375d48d2c94"],"10:5":[39659,"156fb65eec048487f114205abafda7ffdc979e4866ec7d5d5a7eeee6bafab15a"],"10:6":[38951,"eab1382df821f8cbb0bb51c1d11b87c7d3cc7ffbb5b5a5a1c3479ec30673d1d3"],"10:7":[38562,"d9e3167f05c79672e77d6773ab5eb54e81d8093f37764d73d8410f58aa37d4be"],"10:8":[37978,"01781850382040d66c44110475a175184e5bc387b8954a2395255bc18945cd2d"],"10:9":[37665,"2982003d2a7dc8f1499ebb75ceb307ab99e41e0e556236032f132eeccf1fe59b"],"10:10":[37413,"069d19f19cf29e98a202528663283367b19676ce6968ce0e0bb154a71764b405"],"10:11":[36964,"b7d0b0538645d9b7630adb4665491c77e7401da19650bf63892e3a3e6d0952b1"],"10:12":[36449,"621590cad2d8601dcc1ff97a71c7e6fa12eac131a755a198b749a6bc5b6a24e9"],"10:13":[35808,"536ff3ba4d61b09271b45bf9a209e4257fc862ae906112458c379bab1e13083a"],"10:14":[34902,"48cfcda845567ebe4d5096dcd5b28ef0e3c0f7381f6fb08474fd796bd7babd6d"],"10:15":[34781,"ec68006d2477edef77dac15ec13fc6b961bb8d84c1e068805d5a1cf8587e3ae6"],"10:16":[27432,"e26c527e4f732edc35a0bed3d29c0d5e6d57839c04e0544cf050e5e344d44140"],"11:1":[33551,"ca42b9ac0ba916b9b13c9a654b09d1b64e67bfe29b627b50782b6329a6a5b7ec"],"11:2":[33090,"3067a122450a554fcc61ec6cf8419e8f940002fed907b585512a75b4fbda7120"],"11:3":[32715,"0a5d735ede01b9fd814718370d8f72c84df74c699dfc45680f3a5438c6a5dbcf"],"11:4":[31921,"6be958aacbe87dde161e486d9fdfe3651ba18450246da4d7ada0beaf84936f10"],"11:5":[31552,"be4cba870f2b5dd55667b6bb9a1eb1abc2bf6946f872342ed8caa3e5be5a24bd"],"11:6":[30960,"d1035957b0a4a31456c376046f2b11897617ad1fb0d46a3a0bd3e87fd9519041"],"11:7":[30453,"08786eb888a5a326532535be097b09f14640007334ba8779697956d08ac56ca0"],"11:8":[29866,"a3eb135a9616ebb5fa3a4dc7a580eb2d98e21f1c76420400b8083486e013190f"],"11:9":[29548,"3d47be56f832a6b16c12fb21b1796473afa2bde1361018f82c761616cceff3a5"],"11:10":[29020,"06c608c52c7e7eefa5f445c23bb79b41c761441f032e45b329609fa1a940933d"],"11:11":[28297,"96f124442bdbd333b14b02bc4856c2f476fe3094778c837661cefa957a1b3aa3"],"11:12":[27499,"edfb977dbec7f4e66bb6650ceca19e3dcb264d3b4e58380dbdae034ba4638e29"],"11:13":[26831,"5f97a95e9c8f6a0be64f9668bd8a56621ef105305a43ef0559a6df916ef28cf1"],"11:14":[26357,"f1ada2f7f3cb222657ec59f00228a1ca18a0fd2f08c6daf80897ac177bf6bf53"],"11:15":[25683,"1169fee94d90d67e3a1e0afc9e64dcbc0e55dc8d2493962dfd1eafe390b52385"],"11:16":[24808,"e79ce8d894075e213688577ef9329b3fdd21530ac2e53c2408405773297d64a7"],"12:1":[24067,"0ee7d6b216a27b73ea439b8a175f4771a6ebcb976de32fb9ac99c5d43587596f"],"12:2":[23181,"d2631d82e97d7440e589f29d569f7e85b5b8b8c4fb84ee0f7485b25e09800ff6"],"12:3":[27039,"e7307a2b7b0b110ebae1e8deffe771c7fae7d98718e408d9b68f53faf57cb6a0"],"12:4":[26713,"3da5f00e2e636bba5fcac28ebf2661c5225c4c7ba9956db5ff6d7b31227dfebe"],"12:5":[26241,"8c3d2b789dbfaf94e28cc980665f6b631dd9554169f45792c40ba343a0169369"],"12:6":[26111,"555ef3928faf7a8446e9589feec096c76b5d6306751715a7e34a5f6d1f9be94b"],"12:7":[26245,"225ecd3b41fee97c3928844594a2770c4392e632882a82672499181725df9c4d"],"12:8":[25712,"60ed65f7705a36d113641d280394dd7e5aa66f70847d0da80c44a5748d00dad7"],"12:9":[25252,"8d98bb4009b2366bbfcc026e7a846764612f3d0997f031ee01c5c9aff498baf6"],"12:10":[24360,"41ea49a5163c054fadb72a87dd312871b84415dad43b70c4a2585f5d3e71d3c9"],"12:11":[24088,"613bbd441c81a49485b0b06e6de578d7781f1f4d7ddc6d353b695261451188e2"],"12:12":[23816,"8de681ce9584d840b78571e89591e51a621d1d7d3316d6f4787f58529bf7aa04"],"12:13":[23340,"bb651e7f882d3bdff8f776b524d8efd6b18a2c5f63c1decfd5f55ea4ddc28cc0"],"12:14":[15478,"2dd03ae3e832342c28227a984eacd68773b76134ecad9e74b39bfab051f65de3"],"13:1":[26386,"5d63bca3c81fae70705ea82d74a3840eb6deb72c91ac707d95fa4471edff98d4"],"13:2":[26142,"0158dd2926ecbe9014be5cb210e8780468be5792464b20b87efdb1d83b7a169b"],"13:3":[25959,"8f7c0b84318953a09f0012bd20a6cfd6aba836da79bdad6b93a70f1b84f75411"],"13:4":[25959,"2cb785b4702dc8e3f66715147ef383708694a2399b20afb4c6628486474d0880"],"13:5":[25959,"107f1ac5371fe01696f9eae30c30f829798b8fc9432a2780076b684f35eb2459"],"13:6":[25961,"9bd6afe82686759456dfc2a0fee5b11354c22d21de1a03a9ac67929f3dba71c5"],"13:7":[25594,"c9b5c24c52678ee1711b8aa0d3c20ecb579596e27c993b0c4b8e82d11dd79e4f"],"13:8":[25532,"fb37e646dabeb11f1c376ebcba35b056176fa4d6bc4ce54a44f524ef2a26f650"],"13:9":[25532,"22ca9f38db922374ef7231a2cb39481f24f929e272b340b7e33888553d1a2bbb"],"13:10":[25533,"d89b26fd9b7ad8887468ab82a6d45da63bd95eca137af2cbe468537cea9655a7"],"13:11":[25533,"3b306d57c9558432711b620db38d0c2109ccfffd6ae8b3dd129019f4a88fda25"],"13:12":[11051,"c92b093e9e963db615375ae6ebe69962b6e2ae5ee96c7979e7a689655c6e1bdd"],"14:1":[25098,"4fc55991244462f767594cab25589af418a68f38d923fa82ddf1ac1dcdf7ca23"],"14:2":[25098,"4ca92032ec253919faaf06a4b0ff3d88ceb0cb9ce5bf1754856ebdc478d036ed"],"14:3":[25098,"2dec9324f21eed2bd3e84b3ab8a2aa5b29ceecbeb4a13ca9248d920c4f2472e5"],"14:4":[25098,"7426d4890c3a3ad7181530d85facd7438be1dd45acbca9c8f10fe1bf2ff73dbd"],"14:5":[25034,"fcdfe33fbbb53f193c954b28497640de73c56a2d482550ba67d7857e16ec4697"],"14:6":[24650,"e06e12b36fabd38a0733b3bc65250cd19af7fbfbbd082cfb0e7d68231b614350"],"14:7":[24650,"23c770ee317c29e8a4042cf185ed7721214766b5a2e7ef7efeb34a7120554d77"],"14:8":[24650,"760537b5d6a299dce98a2192e6e96b0413988c50514f153ad5798071336562b2"],"14:9":[24650,"34bb81b3e344d147faeb77f026eb9f5c4d53ab2d7cf7b86156e3ab86a8ccbcc6"],"14:10":[24203,"416aa92db641e93ad5496db081a03ebe56b92c0c28d19f2f51cbb929504005dc"],"14:11":[27618,"431d0e9d96e7934fb3ecb8886312164018ca9c908e391481713a942daaaf7ec5"],"14:12":[7128,"4686a301f4c3dfc9cac3ec66d1361245c00b19310f92963d111aa45ba2f2a959"],"15:1":[27617,"65d0a922cce06cdd645b243bdf40c14e12318003279a9ba524374fc378d0f4a5"],"15:2":[27233,"e32fb6b30ccd707d9ed3a9066949aeccfe902dd586d765fea3c1996974f72c6c"],"15:3":[27110,"803374aca9ebd089918fc7b34189962bc0f825008c25d7fbcf4d380a291887e7"],"15:4":[27128,"662c6b26fe6ac1e83aea728965e22587094ba88f07c44e01463f0bb8cd2e2501"],"15:5":[27018,"c5d925bf29b3e73e0a6584401b0d8bd40406af006f638eca53abd000244efa39"],"15:6":[26650,"95602b05131d9af08b8bd47b0286ea9230d51bc6da7a728b24d570fe6f618a3a"],"15:7":[26708,"4b6dd00a84012a77dd0b4db754064201f5cbac9727ea546f540db5c69937865b"],"15:8":[26363,"32a99d3fe8d3de0466edfe0766bb94a68f4a335c48a6d157acc41e5a03c54067"],"15:9":[29696,"e8f9c802ce43a873a7eeab6ef6686531e5603cd545647ed9d2deb40bfd7dda4f"],"15:10":[23188,"ff5896ac584cffdbb71f13240b19f75dad3c4f89cb264939fdd7324e19c83c7c"],"16:1":[29133,"1694676578c79a2365d1e10483e498cec22d59940a138f94d5d0b3b465a3e9e3"],"16:2":[29133,"9614f2ff8822e25995efeee58f9f793f23f9eb3b18af2f05497d6abe9e4e9751"],"16:3":[28737,"9192d2ba3c457a40fd3db2dd228bbe99bfa6e3ffc253c033741f3d81e087b186"],"16:4":[28539,"12641034d7fec140f72b80c6ecc95eadd51d3727dee1656c393066c4f414aa3f"],"16:5":[31215,"9f18e64e77c2d9e3dc2fcef8e6624a3acf4452349d3a867b85829e78f9552ccd"],"16:6":[31017,"d6de7cc8193b33fbf7a54d2640f6240f9e1cbf6fe1f185786071008b8c018a44"],"16:7":[30563,"c05c3078eb3add3e6d6c162105d9ccf026365ecf652a2025de6699ae021ac08c"],"16:8":[30301,"19eb2b1454b2576a423a30a20e5d834dae5b7280b649aae4990a29e5727b997a"],"16:9":[12061,"9ed9ab01f31330d79da081337d976adb05dd6229a28b2e76e18202a4354963b7"],"17:1":[32582,"4cd97609b73833c864db0d0f38e70a283c3290f48383a7069f8087723b26bceb"],"17:2":[31922,"ed41818d4f14e802bd09d9501f59d44a4ef48db9ee51a500382c168adbc02b1f"],"17:3":[31386,"00d2941c56a5044db0fb0d1bc9b7b11e82f6f29e0a6ee1eab96c1ae5e615cd88"],"17:4":[33591,"f8e471c677f92a13080fcc286cbaeb0d6ec2ac8b31dc7d6ef20b51a5b1d2796b"],"17:5":[33122,"6b07b1779b538e839a962c41e77e477faadb7e83e61a82307e081f8fff388050"],"17:6":[35543,"d1d536039c38c50113876ab38a28d87a9504db86057ad12a0e554d2468bdd609"],"17:7":[26874,"2d8008cd1d4842eeb9b67fdc198e146700e9503436e19bd537fb29ae3e2dd626"],"18:1":[36785,"84425d259b1a19413ca984f7594fb22e152dd189027d8be71cc4af4a732a55a8"],"18:2":[38476,"74a5961d8d8891df41e1f4e8f6acee4c2556cb29984edb945a42ab946091009f"],"18:3":[39353,"c1f709ec1608a4fba59da2b6d4628977167073614a49786ca361b1d56a56fdf0"],"18:4":[40094,"42acf960d5634a313a4b506eebc8b1d4535f2b7496ea374857f655f08eb600ee"],"18:5":[40291,"cd1b7f93a419bfc37591c5ae817f9035d5c9c0aabad6bcb3bf48e775d49c394a"],"19:1":[46451,"50a626701168d8374ac24a1d2b54c8644ecfdeab747ab3d0364174075dd71f88"],"19:2":[51176,"a20b28d1a112027491cf68d35a7103a854f0cf043482f0404cd87a3df49960d3"],"19:3":[50740,"54c0576eecce5007866a8c617eb535ca565e97fe0f145d85172b31aa5f85e712"],"20:1":[76101,"6ec02f13ecc46a5358e0461f2760fa0dc7f6ffbaf9c8b22751900eb24a8a1c7a"]}
GATES=("oneZero","oppositeSign","shiftTooSmall","outsideOwner","valuationBit","valuationSlope",
       "notDivisiblePrime","notDivisible","different")
T0=time.monotonic()
CAP=20000
sys.set_int_max_str_digits(15000)
def ck(ok,why):
    if not ok:
        raise RuntimeError(why)
def guard():
    ck(time.monotonic()-T0<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=153600,"strict Python time/RSS guard")
def line(x):
    return (json.dumps(x,separators=(",",":"))+"\n").encode()
def sha(x):
    return sha256(x).hexdigest()
def rowsha(xs):
    return sha(b"".join(map(line,xs)))
def prime(v):
    return v>1 and all(v%d for d in range(2,math.isqrt(v)+1))
def zeros():
    return dict.fromkeys(GATES,0)

class Local:
    def __init__(self):
        self.cache={}
    def at(self,v,e):
        # Independent direct accumulation of weighted and unweighted divisor powers.
        ck(0<=e<CAP and v>=2,"strict bound before independent divisor sums")
        a=self.cache.setdefault(v,[(1,1,1,1)])
        while len(a)<=e:
            j=len(a)
            h,s,_,u=a[-1]
            u*=v
            a.append((h+(j+1)*u,s+u,(j+1)*u,u))
        return a[e]

def plan_only(ls,block,packet):
    a,b,c,child=ls
    lo,hi,old_bytes,old_sha,row_sha,model_bytes,model_sha=ANCHORS[block-1]
    owner_bytes,owner_sha=RAW[f"{block}:{packet}"]
    ck(len(a)==old_bytes and sha(a)==old_sha and len(b)==model_bytes and sha(b)==model_sha
       and len(c)==owner_bytes and sha(c)==owner_sha,"whole immutable original/model/owner bytes")
    old,model,exp,out=map(json.loads,ls)
    p=model["packets"][packet-1]
    ck(old["block"]==model["block"]==exp["block"]==block and old["selector"]=="negative263" and
       old["item"]["lo"]==lo and old["item"]["hi"]==hi and old["item"]["rowDigest"]==rowsha(old["rows"])==row_sha
       and model["blockSHA"]==old_sha and p["k"]==exp["packet"]==packet and
       0<=lo<=p["lo"]<p["hi"]<=hi<=1600 and p["skip"]==[] and p["zeroSlots"]==0,"authorized open q263 original scope only")
    entries=[]
    for i in range(p["lo"],p["hi"]):
        bounds=old["rows"][i-lo]
        ck(0<=i<1600 and bounds["V"][:2]==[43,263] and 263<bounds["V"][2]<=16964 and bounds["V"][2]!=14173
           and bounds["slots"]>0 and bounds["windows"]>0,"only open active q263 original rows")
        entries.append(dict(ordinal=i,bounds=bounds))
    ck(rowsha(entries)==exp["rowsSHA"]==p["rowsSHA"] and len(entries)==p["supports"]<=80 and
       0<p["counts"]["slots"]<=55000 and 0<p["counts"]["windows"]<=3000
       and not exp["analyticOnly"] and len(exp["plans"])==len(entries),"bounded complete authenticated packet")
    plans=exp["plans"]
    ck(rowsha(dict(ordinal=x["ordinal"],V=x["V"],owners=x["owners"]) for x in plans)==exp["ownerSHA"]==p["ownerSHA"]
       and rowsha(dict(ordinal=x["ordinal"],V=x["V"],forecasts=x["forecasts"]) for x in plans)
       ==exp["signedForecastSHA"]==p["signedForecastSHA"],"unmodified owner and signed forecasts")
    total_slots=total_windows=empty=0;maxima=[0]*5; arith=[]; contexts=[]
    dy=Local().at(2,36)
    for entry,pp in zip(entries,plans):
        guard()
        ordinal,base=entry["ordinal"],entry["bounds"]
        V,owners,forecasts=pp["V"],pp["owners"],pp["forecasts"]
        ck(pp["ordinal"]==ordinal and V==base["V"] and all(map(prime,V)) and 263<V[2]<=16964
           and len(owners)==len(forecasts)==base["windows"],"ordered independently trial-prime owned coordinates")
        loc=Local(); intervals={}; row_max=[0]*5; n=0;ctx=[]
        for owner,forecast in zip(owners,forecasts):
            guard()
            i,e,j,u,l,h,k,v,last,U,oldPow=owner
            ck(sorted([i,j,k])==[0,1,2] and u==V[j] and v==V[k] and 1<=e<CAP and 1<=l<h<=1479 and 1<=last<U<=base["zMax"],
               "authentic owner integer coordinates")
            h1,s1,u1,_=loc.at(V[i],e);w=v-1
            H,S,W=dy[0]*h1,dy[1]*s1,2*dy[2]*u1
            F=h-1
            z=(2*max(w*S,H*h)).bit_length()+F*u.bit_length()
            th=(max(W*w,2*v*H)*h).bit_length()+F*u.bit_length()
            d=(z-1)//(v.bit_length()-1); y=d*v.bit_length(); ly=(d+1)*v.bit_length()
            res=1+max(ly+z,(w*(d+1)).bit_length()+y+th)
            ck(z==U and oldPow==(z-1)*v.bit_length() and d+1<CAP and d+1<=1479 and [d,y,ly,th,res]==forecast,
               "independent fixed-first-axis signed forecast and strict last bound")
            row_max=list(map(max,zip(row_max,forecast)));maxima=list(map(max,zip(maxima,forecast)))
            intervals.setdefault((i,e,j),[]).append((l,h))
            n+=h-l;ctx.append((H,S,W,z,th,d,y,ly,res))
        ck(all(a0[1]<=b0[0] for seq in intervals.values() for a0,b0 in zip(sorted(seq),sorted(seq)[1:]))
           and n==base["slots"],"half-open independent interval count")
        r=dict(ordinal=ordinal,V=V,windows=len(owners),slots=n,forecastMax=row_max)
        arith.append(r);contexts.append((r,owners,ctx))
        total_slots+=n;total_windows+=len(owners);empty+=int(n==0)
    ck(total_slots==p["counts"]["slots"] and total_windows==p["counts"]["windows"] and empty==p["zeroSlots"]
       and maxima==[p[k] for k in ("maxRetainedD","maxRetainedPowerBits","maxLocalLastPowerBits","maxThetaBits","maxScaledResidualBits")],
       "full candidate-free coverage and signed envelope")
    base_model=dict(block=block,packet=packet,lo=p["lo"],hi=p["hi"],skip=p["skip"],supports=p["supports"],emptySupports=empty,
      windows=total_windows,slots=total_slots,originalSHA=old_sha,modelSHA=model_sha,ownersRawSHA=owner_sha,rowsSHA=p["rowsSHA"],
      ownerSHA=p["ownerSHA"],signedForecastSHA=p["signedForecastSHA"],forecastMax=maxima,arithmeticSHA=rowsha(arith))
    ck(sha(line(out["receipt"]))==out["digest"] and all(out["receipt"][k]==v for k,v in base_model.items()),
       "exact immutable identity of signed/preflight receipt")
    return base_model,arith,contexts,out

def audit_support(V,ordinal,owners,ctx):
    loc=Local();counts=zeros()
    stat=dict(counts=counts,entered=0,comparisonOriginal=0,comparisonScaled=0,confirmed=0,largestZ=0,largestTheta=0,
              largestTestExponent=0,largestTestPowerBits=0,largestLocalLastPowerBits=0,largestScaledResidual=0)
    rays,windows=sha256(),sha256()
    residuals=[]
    for ix,(owner,c) in enumerate(zip(owners,ctx)):
        i,e,j,u,lo,hi,k,v,last,U,oldPow=owner
        H,S,W,z,th,capD,capY,capLY,capR=c
        wg=zeros();w=v-1
        for f in range(lo,hi):
            guard()
            h2,s2,U2,_=loc.at(u,f)
            P,Q,WW=H*h2,S*s2,W*U2
            Z,Theta=w*Q-P,w*WW-v*P
            zb,thb=abs(Z).bit_length(),abs(Theta).bit_length()
            ck((Z or Theta) and zb<=z and thb<=th,"exact independent signed coefficient size")
            stat["largestZ"]=max(stat["largestZ"],zb);stat["largestTheta"]=max(stat["largestTheta"],thb)
            B=0;direct=scaled=""
            if not Z or not Theta:
                gate="oneZero"
            elif (Z>0)!=(Theta>0):
                gate="oppositeSign"
            else:
                B,_=divmod(v*abs(Z),w*abs(Theta));d=B-1
                if B<2:
                    gate="shiftTooSmall"
                elif d<last:
                    gate="outsideOwner"
                elif d>=zb:
                    gate="valuationBit"
                elif (v.bit_length()-1)*d>=zb:
                    gate="valuationSlope"
                elif Z%v:
                    gate="notDivisiblePrime"
                else:
                    ck(0<d<=capD and d+1<CAP and d+1<=1479,"bounded independent last exponent")
                    q=abs(Z);valuation=0
                    while valuation<d:
                        n0,rem=divmod(q,v)
                        if rem:
                            break
                        q=n0;valuation+=1
                    # v^d for the receipt's physical size; divisibility classification uses explicit repeated division.
                    h3,s3,U3,Y=loc.at(v,d)
                    yb=Y.bit_length()
                    ck(yb<=capY and ((valuation==d)==(Z%Y==0)),"last-power bit size and independent exact valuation")
                    stat["largestTestExponent"]=max(stat["largestTestExponent"],d)
                    stat["largestTestPowerBits"]=max(stat["largestTestPowerBits"],yb)
                    if valuation<d:
                        gate="notDivisible"
                    else:
                        lb=(v*Y).bit_length()
                        ck(lb<=capLY,"inclusive independent local last power size")
                        stat["largestLocalLastPowerBits"]=max(stat["largestLocalLastPowerBits"],lb)
                        R=P*h3+Q*s3-WW*U3
                        S0=(v*Y-1)*Z-w*B*Y*Theta
                        r0=[ordinal,V,ix,i,e,j,u,f,v,d,str(R),str(S0)]
                        ck(w*w*R==S0 and abs(S0).bit_length()<=capR and R!=0,
                           "dual signed residual disagreement or exact equality: "+repr(r0))
                        direct,scaled=str(R),str(S0)
                        residuals.append(r0)
                        stat["comparisonOriginal"]+=1;stat["comparisonScaled"]+=1
                        stat["largestScaledResidual"]=max(stat["largestScaledResidual"],abs(S0).bit_length())
                        gate="different"
            stat["entered"]+=1;counts[gate]+=1;wg[gate]+=1
            rays.update((",".join(map(str,[ix,i,e,j,u,f,v,Z,Theta,B,gate,direct,scaled]))+"\n").encode())
        ck(sum(wg.values())==hi-lo,"all owner slots exact")
        windows.update(line(dict(owner=owner,gates=wg)))
    ck(stat["entered"]==sum(counts.values()),"independent support slot gate accounting")
    return stat,rays.hexdigest(),windows.hexdigest(),residuals


def main():
    ck(len(sys.argv)==4 and sys.argv[1] in ("preflight","audit"),"explicit isolated complement packet and audit mode")
    mode=sys.argv[1];block=int(sys.argv[2]);packet=int(sys.argv[3])
    ck(1<=block<=20 and f"{block}:{packet}" in RAW,"only 163 registered q263 active packets in original blocks 1 through 20")
    raw=sys.stdin.buffer.read(2400001)
    ls=raw.splitlines(keepends=True)
    ck(len(raw)<=2400000 and len(ls)==4,"bounded three frozen input records and one primary receipt")
    model,arith,contexts,out=plan_only(ls,block,packet)
    r=out["receipt"]
    if mode=="preflight":
        ck(out["mode"]=="preflight" and out["powerMax"]<=1479 and r==dict(model,terminalTests=0,arithmetic=arith),
           "only candidate-free verified primary receipt")
        result=dict(block=block,packet=packet,supports=model["supports"],windows=model["windows"],slots=model["slots"],
                    ownerSHA=model["ownerSHA"],forecastsSHA=model["signedForecastSHA"],arithmeticSHA=model["arithmeticSHA"],
                    primaryReceiptSHA=out["digest"],terminalTests=0)
    else:
        ck(out["mode"]=="exact" and 0<out["powerMax"]<=1479,"complete bounded primary exact receipt")
        per_support=[];residual_rows=[];totals=zeros();entered=0
        for a0,owners,ctx in contexts:
            stat,ray,win,rs=audit_support(a0["V"],a0["ordinal"],owners,ctx)
            ck(stat["entered"]==a0["slots"],"independent complete original support")
            per_support.append(dict(a0,stat=stat,raySHA=ray,windowGateSHA=win));residual_rows.extend(rs)
            for key in GATES:
                totals[key]+=stat["counts"][key]
            entered+=stat["entered"]
        ck(entered==model["slots"] and entered==sum(totals.values()) and totals["different"]==len(residual_rows)
           and r==dict(model,entered=entered,gates=totals,signedRows=len(residual_rows),residualRows=residual_rows,
                       perSupportSHA=rowsha(per_support),perSupport=per_support),"full independent signed rays, windows and residuals")
        result=dict(block=block,packet=packet,supports=model["supports"],windows=model["windows"],slots=entered,gates=totals,
                    signedRows=len(residual_rows),residualSHA=rowsha(residual_rows),perSupportSHA=rowsha(per_support),
                    exactReceiptSHA=out["digest"],ownerSHA=model["ownerSHA"])
    guard();sys.stdout.buffer.write(line(result))
if __name__=="__main__":
    try:
        main()
    except Exception as e:
        sys.stderr.buffer.write(line(dict(kind="auditStopped",argv=sys.argv[1:],message=str(e))))
        sys.exit(1)
