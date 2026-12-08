'use strict';
// A245212 v2=36 p53 ordinary-positive arithmetic preflight only. No terminal mode.
const A=37n,t=1n<<A,G=36n*t+1n,J=t-1n,p=53n;
const start=Date.now(),crypto=require('node:crypto');
const planQ=[[59,4],[61,4],[67,8],[71,8],[73,8],[79,8],[83,8],[89,16],[97,16],[101,32],[103,32],[107,32],[109,32],[113,64]];
const PIN=[{"q":59,"E0":4,"cap":[3,4],"thirdPrimeMinimum":61,"prefixes":5,"nonempty":5,"columns":75,"slots":1056,"maxRawF":217,"maxR":1093,"maxF":37,"maxD":25,"maxRbits":16,"maxZbits":268,"maxPowerBits":325,"maxPrefixSlots":603,"rowDigest":"a08e9d9c7e6accff4fbe204cad228c6d06ff3c324635f3f3e6d7e56ba274e015","columnDigest":"7ab85d35a4c853f67789ea6de4ad88d478c71747cdd1e986ffc7760bbaef7c4e","suggested":{"u":59,"e":3,"v":53,"minF":3,"sign":1,"par":9,"Fraw":3,"F":3,"R":0,"k":0,"Dcap":17,"rawColumns":1,"rawSlots":15,"columns":1,"slots":4,"peakF":3,"peakD":7,"peakRbits":16,"peakPowerBits":112,"tail":40},"groups":[{"u":53,"sign":-1,"prefixes":1,"nonempty":1,"columns":32,"slots":393,"maxRawF":0,"maxR":1093,"maxF":32,"maxD":16,"maxRbits":11,"maxPowerBits":160},{"u":53,"sign":1,"prefixes":1,"nonempty":1,"columns":5,"slots":41,"maxRawF":6,"maxR":0,"maxF":5,"maxD":9,"maxRbits":15,"maxPowerBits":120},{"u":59,"sign":-1,"prefixes":0,"nonempty":0,"columns":0,"slots":0,"maxRawF":0,"maxR":0,"maxF":0,"maxD":0,"maxRbits":0,"maxPowerBits":0},{"u":59,"sign":1,"prefixes":3,"nonempty":3,"columns":38,"slots":622,"maxRawF":217,"maxR":0,"maxF":37,"maxD":25,"maxRbits":16,"maxPowerBits":325}]},{"q":61,"E0":4,"cap":[3,4],"thirdPrimeMinimum":67,"prefixes":5,"nonempty":5,"columns":83,"slots":1065,"maxRawF":8,"maxR":5334,"maxF":43,"maxD":18,"maxRbits":15,"maxZbits":302,"maxPowerBits":180,"maxPrefixSlots":581,"rowDigest":"cb894998a3b3b52f2a5e765c6c8a15c4b71aceaea679fe9277edbfb50d0c0776","columnDigest":"59e3e74b8e4d2cd12901692b33967696778c126574952bc6bc3bd61cd193dff2","suggested":{"u":61,"e":3,"v":53,"minF":3,"sign":1,"par":14,"Fraw":3,"F":3,"R":0,"k":0,"Dcap":17,"rawColumns":1,"rawSlots":14,"columns":1,"slots":6,"peakF":3,"peakD":8,"peakRbits":12,"peakPowerBits":96,"tail":40},"groups":[{"u":53,"sign":-1,"prefixes":1,"nonempty":1,"columns":31,"slots":391,"maxRawF":0,"maxR":676,"maxF":31,"maxD":18,"maxRbits":10,"maxPowerBits":180},{"u":53,"sign":1,"prefixes":1,"nonempty":1,"columns":7,"slots":61,"maxRawF":8,"maxR":0,"maxF":7,"maxD":10,"maxRbits":15,"maxPowerBits":135},{"u":61,"sign":-1,"prefixes":1,"nonempty":1,"columns":41,"slots":581,"maxRawF":0,"maxR":5334,"maxF":43,"maxD":16,"maxRbits":12,"maxPowerBits":180},{"u":61,"sign":1,"prefixes":2,"nonempty":2,"columns":4,"slots":32,"maxRawF":6,"maxR":0,"maxF":5,"maxD":9,"maxRbits":14,"maxPowerBits":126}]},{"q":67,"E0":8,"cap":[4,5],"thirdPrimeMinimum":71,"prefixes":7,"nonempty":7,"columns":111,"slots":1477,"maxRawF":58,"maxR":1092,"maxF":37,"maxD":24,"maxRbits":19,"maxZbits":289,"maxPowerBits":384,"maxPrefixSlots":604,"rowDigest":"1a442f9a4f02b9cc1ace83435179c9ae07e5f09e364bf00ab6de67ec21a503fa","columnDigest":"1861b90564bbdc021430a55a0a01459159b683a6026147dc6df26b660045826d","suggested":{"u":67,"e":4,"v":53,"minF":4,"sign":1,"par":6,"Fraw":4,"F":4,"R":0,"k":0,"Dcap":19,"rawColumns":1,"rawSlots":18,"columns":1,"slots":3,"peakF":4,"peakD":7,"peakRbits":17,"peakPowerBits":119,"tail":43},"groups":[{"u":53,"sign":-1,"prefixes":1,"nonempty":1,"columns":26,"slots":315,"maxRawF":0,"maxR":337,"maxF":26,"maxD":17,"maxRbits":9,"maxPowerBits":153},{"u":53,"sign":1,"prefixes":2,"nonempty":2,"columns":43,"slots":644,"maxRawF":58,"maxR":0,"maxF":37,"maxD":24,"maxRbits":16,"maxPowerBits":384},{"u":67,"sign":-1,"prefixes":1,"nonempty":1,"columns":32,"slots":443,"maxRawF":0,"maxR":1092,"maxF":35,"maxD":16,"maxRbits":11,"maxPowerBits":160},{"u":67,"sign":1,"prefixes":3,"nonempty":3,"columns":10,"slots":75,"maxRawF":10,"maxR":0,"maxF":10,"maxD":10,"maxRbits":19,"maxPowerBits":152}]},{"q":71,"E0":8,"cap":[5,5],"thirdPrimeMinimum":73,"prefixes":8,"nonempty":8,"columns":121,"slots":1468,"maxRawF":17,"maxR":1675,"maxF":35,"maxD":21,"maxRbits":20,"maxZbits":276,"maxPowerBits":204,"maxPrefixSlots":478,"rowDigest":"fdfcfcfe2f1b28e0db509a9aa02cb6291cbc3a6ea502acb15f37a455894c9047","columnDigest":"f3ed209bc4030e527ee15cc1f4ac18c8fd1321094d9fb4122dd610ab70a70467","suggested":{"u":71,"e":4,"v":53,"minF":5,"sign":1,"par":6,"Fraw":5,"F":5,"R":0,"k":0,"Dcap":20,"rawColumns":1,"rawSlots":19,"columns":1,"slots":7,"peakF":5,"peakD":9,"peakRbits":19,"peakPowerBits":171,"tail":44},"groups":[{"u":53,"sign":-1,"prefixes":2,"nonempty":2,"columns":60,"slots":798,"maxRawF":0,"maxR":1675,"maxF":35,"maxD":21,"maxRbits":11,"maxPowerBits":198},{"u":53,"sign":1,"prefixes":2,"nonempty":2,"columns":17,"slots":150,"maxRawF":13,"maxR":0,"maxF":12,"maxD":11,"maxRbits":18,"maxPowerBits":180},{"u":71,"sign":-1,"prefixes":1,"nonempty":1,"columns":28,"slots":371,"maxRawF":0,"maxR":750,"maxF":32,"maxD":18,"maxRbits":10,"maxPowerBits":180},{"u":71,"sign":1,"prefixes":3,"nonempty":3,"columns":16,"slots":149,"maxRawF":17,"maxR":0,"maxF":16,"maxD":12,"maxRbits":20,"maxPowerBits":204}]},{"q":73,"E0":8,"cap":[5,6],"thirdPrimeMinimum":79,"prefixes":9,"nonempty":8,"columns":135,"slots":1689,"maxRawF":22,"maxR":1012,"maxF":33,"maxD":21,"maxRbits":21,"maxZbits":265,"maxPowerBits":273,"maxPrefixSlots":456,"rowDigest":"2b12b99dd42c77db5c2c1c0f4ea217af7c8252d1a143396db9aeb1124f56cd27","columnDigest":"96d53204de8dcea64d2213936ba494091adbc1139007040602dc0b24cd2ac2a3","suggested":{"u":73,"e":4,"v":53,"minF":5,"sign":1,"par":6,"Fraw":6,"F":6,"R":0,"k":0,"Dcap":21,"rawColumns":2,"rawSlots":39,"columns":1,"slots":10,"peakF":5,"peakD":10,"peakRbits":14,"peakPowerBits":140,"tail":44},"groups":[{"u":53,"sign":-1,"prefixes":2,"nonempty":2,"columns":58,"slots":777,"maxRawF":0,"maxR":1012,"maxF":33,"maxD":21,"maxRbits":10,"maxPowerBits":180},{"u":53,"sign":1,"prefixes":2,"nonempty":2,"columns":27,"slots":284,"maxRawF":21,"maxR":0,"maxF":20,"maxD":14,"maxRbits":21,"maxPowerBits":273},{"u":73,"sign":-1,"prefixes":1,"nonempty":1,"columns":28,"slots":376,"maxRawF":0,"maxR":656,"maxF":32,"maxD":18,"maxRbits":10,"maxPowerBits":180},{"u":73,"sign":1,"prefixes":4,"nonempty":3,"columns":22,"slots":252,"maxRawF":22,"maxR":0,"maxF":21,"maxD":14,"maxRbits":20,"maxPowerBits":266}]},{"q":79,"E0":8,"cap":[6,7],"thirdPrimeMinimum":83,"prefixes":11,"nonempty":11,"columns":197,"slots":2722,"maxRawF":181,"maxR":2320,"maxF":40,"maxD":29,"maxRbits":22,"maxZbits":307,"maxPowerBits":377,"maxPrefixSlots":701,"rowDigest":"851fe8f1848a046163a8a4e3c2068e86d3b4e4a1e1bb08e47e7ec4d6115ecb3c","columnDigest":"0122c9f3da3e5538a774a5da0dc5fef29985616a3f0edb464e465462403efa2a","suggested":{"u":79,"e":6,"v":53,"minF":6,"sign":1,"par":4,"Fraw":6,"F":6,"R":0,"k":0,"Dcap":24,"rawColumns":1,"rawSlots":23,"columns":1,"slots":9,"peakF":6,"peakD":10,"peakRbits":18,"peakPowerBits":180,"tail":51},"groups":[{"u":53,"sign":-1,"prefixes":3,"nonempty":3,"columns":89,"slots":1213,"maxRawF":0,"maxR":2320,"maxF":38,"maxD":20,"maxRbits":12,"maxPowerBits":209},{"u":53,"sign":1,"prefixes":2,"nonempty":2,"columns":31,"slots":353,"maxRawF":22,"maxR":0,"maxF":22,"maxD":15,"maxRbits":22,"maxPowerBits":285},{"u":79,"sign":-1,"prefixes":1,"nonempty":1,"columns":26,"slots":321,"maxRawF":0,"maxR":490,"maxF":31,"maxD":18,"maxRbits":9,"maxPowerBits":162},{"u":79,"sign":1,"prefixes":5,"nonempty":5,"columns":51,"slots":835,"maxRawF":181,"maxR":0,"maxF":40,"maxD":29,"maxRbits":18,"maxPowerBits":377}]},{"q":83,"E0":8,"cap":[7,8],"thirdPrimeMinimum":89,"prefixes":13,"nonempty":13,"columns":254,"slots":3547,"maxRawF":25,"maxR":12050,"maxF":48,"maxD":20,"maxRbits":23,"maxZbits":380,"maxPowerBits":345,"maxPrefixSlots":780,"rowDigest":"dd810869e9d31cdc35e3911ee177c883470b4c7837d19d48999fe5827b92f5e1","columnDigest":"28595ddb3b4308a8c756b6aad6532aaa4115f5a7b52d786610bb04697067d96a","suggested":{"u":83,"e":7,"v":53,"minF":7,"sign":1,"par":9,"Fraw":7,"F":7,"R":0,"k":0,"Dcap":26,"rawColumns":1,"rawSlots":25,"columns":1,"slots":10,"peakF":7,"peakD":11,"peakRbits":17,"peakPowerBits":187,"tail":55},"groups":[{"u":53,"sign":-1,"prefixes":4,"nonempty":4,"columns":130,"slots":1868,"maxRawF":0,"maxR":12050,"maxF":48,"maxD":20,"maxRbits":13,"maxPowerBits":240},{"u":53,"sign":1,"prefixes":2,"nonempty":2,"columns":30,"slots":359,"maxRawF":20,"maxR":0,"maxF":20,"maxD":15,"maxRbits":23,"maxPowerBits":345},{"u":83,"sign":-1,"prefixes":2,"nonempty":2,"columns":62,"slots":931,"maxRawF":0,"maxR":3303,"maxF":44,"maxD":19,"maxRbits":12,"maxPowerBits":209},{"u":83,"sign":1,"prefixes":5,"nonempty":5,"columns":32,"slots":389,"maxRawF":25,"maxR":0,"maxF":25,"maxD":15,"maxRbits":23,"maxPowerBits":299}]},{"q":89,"E0":16,"cap":[10,9],"thirdPrimeMinimum":97,"prefixes":17,"nonempty":17,"columns":358,"slots":5701,"maxRawF":184,"maxR":3824,"maxF":46,"maxD":32,"maxRbits":21,"maxZbits":390,"maxPowerBits":540,"maxPrefixSlots":952,"rowDigest":"3da68b08d8dfa384f0797d2952c01ee3f0d64795060270862873f6373fc1c60e","columnDigest":"01e33c83a974362e0d20218b71371d82988aa9519e3c4f94ebd0de2fd028c85d","suggested":{"u":89,"e":8,"v":53,"minF":10,"sign":1,"par":6,"Fraw":10,"F":10,"R":0,"k":0,"Dcap":30,"rawColumns":1,"rawSlots":29,"columns":1,"slots":8,"peakF":10,"peakD":11,"peakRbits":18,"peakPowerBits":198,"tail":59},"groups":[{"u":53,"sign":-1,"prefixes":5,"nonempty":5,"columns":156,"slots":2266,"maxRawF":0,"maxR":3824,"maxF":44,"maxD":22,"maxRbits":12,"maxPowerBits":240},{"u":53,"sign":1,"prefixes":4,"nonempty":4,"columns":86,"slots":1472,"maxRawF":56,"maxR":0,"maxF":46,"maxD":27,"maxRbits":21,"maxPowerBits":540},{"u":89,"sign":-1,"prefixes":2,"nonempty":2,"columns":50,"slots":734,"maxRawF":0,"maxR":1182,"maxF":38,"maxD":18,"maxRbits":11,"maxPowerBits":180},{"u":89,"sign":1,"prefixes":6,"nonempty":6,"columns":66,"slots":1229,"maxRawF":184,"maxR":0,"maxF":44,"maxD":32,"maxRbits":20,"maxPowerBits":416}]},{"q":97,"E0":16,"cap":[15,12],"thirdPrimeMinimum":101,"prefixes":25,"nonempty":25,"columns":632,"slots":11314,"maxRawF":118,"maxR":13606,"maxF":60,"maxD":38,"maxRbits":28,"maxZbits":460,"maxPowerBits":570,"maxPrefixSlots":1397,"rowDigest":"beb7760164a4f62c90a2c9fdedccfe8db52511e56b47c144e873cb0ccdc3ca26","columnDigest":"2bf23da1e05b676fa84cfbef7ecbdb36417b4d492f09e9b58414ecfbeb6c67c8","suggested":{"u":97,"e":11,"v":53,"minF":15,"sign":1,"par":14,"Fraw":15,"F":15,"R":0,"k":0,"Dcap":39,"rawColumns":1,"rawSlots":38,"columns":1,"slots":14,"peakF":15,"peakD":15,"peakRbits":17,"peakPowerBits":255,"tail":71},"groups":[{"u":53,"sign":-1,"prefixes":8,"nonempty":8,"columns":273,"slots":4353,"maxRawF":0,"maxR":7872,"maxF":53,"maxD":24,"maxRbits":13,"maxPowerBits":288},{"u":53,"sign":1,"prefixes":6,"nonempty":6,"columns":162,"slots":3304,"maxRawF":118,"maxR":0,"maxF":54,"maxD":38,"maxRbits":28,"maxPowerBits":570},{"u":97,"sign":-1,"prefixes":4,"nonempty":4,"columns":114,"slots":1943,"maxRawF":0,"maxR":13606,"maxF":60,"maxD":21,"maxRbits":13,"maxPowerBits":247},{"u":97,"sign":1,"prefixes":7,"nonempty":7,"columns":83,"slots":1714,"maxRawF":69,"maxR":0,"maxF":51,"maxD":30,"maxRbits":22,"maxPowerBits":450}]},{"q":101,"E0":32,"cap":[19,15],"thirdPrimeMinimum":103,"prefixes":32,"nonempty":32,"columns":902,"slots":18051,"maxRawF":112,"maxR":232669,"maxF":82,"maxD":39,"maxRbits":25,"maxZbits":662,"maxPowerBits":624,"maxPrefixSlots":1889,"rowDigest":"12c55b157bd99083656d07040a2c99c55b303e2fb7c5357427efaa98f92d068e","columnDigest":"3cf73213ddc9be1a2679c6d3c50b1f170c6b29e0a0628b613ba5bfb3ee946390","suggested":{"u":101,"e":14,"v":53,"minF":19,"sign":1,"par":4,"Fraw":19,"F":19,"R":0,"k":0,"Dcap":47,"rawColumns":1,"rawSlots":46,"columns":1,"slots":15,"peakF":19,"peakD":17,"peakRbits":18,"peakPowerBits":306,"tail":82},"groups":[{"u":53,"sign":-1,"prefixes":11,"nonempty":11,"columns":439,"slots":7988,"maxRawF":0,"maxR":232669,"maxF":82,"maxD":27,"maxRbits":14,"maxPowerBits":351},{"u":53,"sign":1,"prefixes":7,"nonempty":7,"columns":208,"slots":4760,"maxRawF":82,"maxR":0,"maxF":61,"maxD":39,"maxRbits":23,"maxPowerBits":624},{"u":101,"sign":-1,"prefixes":5,"nonempty":5,"columns":132,"slots":2366,"maxRawF":0,"maxR":14597,"maxF":66,"maxD":22,"maxRbits":13,"maxPowerBits":273},{"u":101,"sign":1,"prefixes":9,"nonempty":9,"columns":123,"slots":2937,"maxRawF":112,"maxR":0,"maxF":55,"maxD":36,"maxRbits":25,"maxPowerBits":552}]},{"q":103,"E0":32,"cap":[21,18],"thirdPrimeMinimum":107,"prefixes":37,"nonempty":36,"columns":1055,"slots":23344,"maxRawF":4989,"maxR":13335,"maxF":66,"maxD":46,"maxRbits":26,"maxZbits":576,"maxPowerBits":728,"maxPrefixSlots":2072,"rowDigest":"b9f0b78b8b8e1bb7c01c91f13fa8f62677cb73d6e1bb5cc8f0e4dae4e43602e9","columnDigest":"a10e6a01b80e483dfda806354f5c0c8ef250e77fa7ae5e3bf496f54ca0cae42d","suggested":{"u":103,"e":17,"v":53,"minF":21,"sign":1,"par":21,"Fraw":21,"F":21,"R":0,"k":0,"Dcap":52,"rawColumns":1,"rawSlots":51,"columns":1,"slots":14,"peakF":21,"peakD":18,"peakRbits":20,"peakPowerBits":360,"tail":93},"groups":[{"u":53,"sign":-1,"prefixes":12,"nonempty":11,"columns":453,"slots":8428,"maxRawF":0,"maxR":13335,"maxF":66,"maxD":28,"maxRbits":14,"maxPowerBits":336},{"u":53,"sign":1,"prefixes":8,"nonempty":8,"columns":299,"slots":7857,"maxRawF":317,"maxR":0,"maxF":66,"maxD":46,"maxRbits":22,"maxPowerBits":690},{"u":103,"sign":-1,"prefixes":5,"nonempty":5,"columns":111,"slots":1942,"maxRawF":0,"maxR":4349,"maxF":58,"maxD":20,"maxRbits":12,"maxPowerBits":240},{"u":103,"sign":1,"prefixes":12,"nonempty":12,"columns":192,"slots":5117,"maxRawF":4989,"maxR":0,"maxF":60,"maxD":43,"maxRbits":26,"maxPowerBits":728}]},{"q":107,"E0":32,"cap":[29,23],"thirdPrimeMinimum":109,"prefixes":50,"nonempty":49,"columns":1724,"slots":44875,"maxRawF":357,"maxR":101972,"maxF":95,"maxD":56,"maxRbits":28,"maxZbits":724,"maxPowerBits":952,"maxPrefixSlots":2923,"rowDigest":"8c8b7361c45a9e4890c456d191e1a9c1d1be7ec0a9077839c84a963fe8177262","columnDigest":"8b144cbea0851abe004025cc49dfbd9fdd8c24683b304054cf49e3fb8b4204e0","suggested":{"u":107,"e":1,"v":53,"minF":29,"sign":-1,"par":9,"Fraw":0,"F":29,"R":271,"k":14,"Dcap":25,"rawColumns":1,"rawSlots":13,"columns":1,"slots":13,"peakF":29,"peakD":13,"peakRbits":9,"peakPowerBits":117,"tail":0},"groups":[{"u":53,"sign":-1,"prefixes":17,"nonempty":16,"columns":770,"slots":16706,"maxRawF":0,"maxR":33349,"maxF":85,"maxD":33,"maxRbits":14,"maxPowerBits":429},{"u":53,"sign":1,"prefixes":11,"nonempty":11,"columns":508,"slots":16045,"maxRawF":357,"maxR":0,"maxF":79,"maxD":56,"maxRbits":28,"maxPowerBits":952},{"u":107,"sign":-1,"prefixes":8,"nonempty":8,"columns":201,"slots":4426,"maxRawF":0,"maxR":101972,"maxF":95,"maxD":26,"maxRbits":14,"maxPowerBits":364},{"u":107,"sign":1,"prefixes":14,"nonempty":14,"columns":245,"slots":7698,"maxRawF":201,"maxR":0,"maxF":73,"maxD":45,"maxRbits":25,"maxPowerBits":748}]},{"q":109,"E0":32,"cap":[35,27],"thirdPrimeMinimum":113,"prefixes":60,"nonempty":58,"columns":2283,"slots":66695,"maxRawF":808,"maxR":115845,"maxF":106,"maxD":64,"maxRbits":28,"maxZbits":892,"maxPowerBits":1081,"maxPrefixSlots":3710,"rowDigest":"0b1825c511449ef710491d479246ea50c0e1437b83c1f2fe2f9612f110989fb3","columnDigest":"06bb4636c7bea229edb64861ad48f6837201008d07752bbb1ff3c19d7226d870","suggested":{"u":109,"e":2,"v":53,"minF":35,"sign":-1,"par":6,"Fraw":0,"F":35,"R":449,"k":16,"Dcap":28,"rawColumns":1,"rawSlots":15,"columns":1,"slots":15,"peakF":35,"peakD":15,"peakRbits":9,"peakPowerBits":135,"tail":0},"groups":[{"u":53,"sign":-1,"prefixes":21,"nonempty":20,"columns":1076,"slots":25695,"maxRawF":0,"maxR":115845,"maxF":106,"maxD":38,"maxRbits":15,"maxPowerBits":494},{"u":53,"sign":1,"prefixes":13,"nonempty":13,"columns":689,"slots":24624,"maxRawF":313,"maxR":0,"maxF":91,"maxD":64,"maxRbits":28,"maxPowerBits":1081},{"u":109,"sign":-1,"prefixes":9,"nonempty":8,"columns":174,"slots":3948,"maxRawF":0,"maxR":16535,"maxF":84,"maxD":26,"maxRbits":13,"maxPowerBits":338},{"u":109,"sign":1,"prefixes":17,"nonempty":17,"columns":344,"slots":12428,"maxRawF":808,"maxR":0,"maxF":80,"maxD":50,"maxRbits":26,"maxPowerBits":754}]},{"q":113,"E0":64,"cap":[55,45],"thirdPrimeMinimum":127,"prefixes":98,"nonempty":91,"columns":5018,"slots":205398,"maxRawF":2325,"maxR":87463,"maxF":138,"maxD":90,"maxRbits":34,"maxZbits":1191,"maxPowerBits":1500,"maxPrefixSlots":7386,"rowDigest":"8c3ab56e36a8fea35af340ddfc6aa6a9661013ca1f78947b01fa1aacf1372ce5","columnDigest":"d95ba498030d86992a22ef1c565ba8e431ea44591c8b4cffe0e8f8d20a968d59","suggested":{"u":113,"e":44,"v":53,"minF":55,"sign":1,"par":6,"Fraw":55,"F":55,"R":0,"k":0,"Dcap":119,"rawColumns":1,"rawSlots":118,"columns":1,"slots":36,"peakF":55,"peakD":37,"peakRbits":25,"peakPowerBits":925,"tail":192},"groups":[{"u":53,"sign":-1,"prefixes":34,"nonempty":33,"columns":2298,"slots":71546,"maxRawF":0,"maxR":87463,"maxF":138,"maxD":50,"maxRbits":15,"maxPowerBits":672},{"u":53,"sign":1,"prefixes":20,"nonempty":20,"columns":1692,"slots":87364,"maxRawF":2325,"maxR":0,"maxF":129,"maxD":90,"maxRbits":29,"maxPowerBits":1500},{"u":113,"sign":-1,"prefixes":15,"nonempty":9,"columns":269,"slots":8043,"maxRawF":0,"maxR":49942,"maxF":120,"maxD":34,"maxRbits":14,"maxPowerBits":476},{"u":113,"sign":1,"prefixes":29,"nonempty":29,"columns":759,"slots":38445,"maxRawF":1499,"maxR":0,"maxF":114,"maxD":65,"maxRbits":34,"maxPowerBits":1184}]}];
const argv=process.argv.slice(2);
const ck=(ok,m)=>{if(!ok)throw Error(m);};
const guard=()=>{ck(Date.now()-start<44000,'wall');ck(process.resourceUsage().maxRSS<=150*1024,'RSS');};
const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b;
const ceil=(a,b)=>(a+b-1n)/b;
function floorSigned(a,b){ck(b>0n,'signed division denominator');return a>=0n?a/b:-ceil(-a,b);}
const bits=x=>{ck(x>0n,'bit length');const h=x.toString(16),lead=parseInt(h[0],16);return BigInt(4*(h.length-1)+32-Math.clz32(lead));};
function n(x){const h=Number(x);ck(Number.isSafeInteger(h)&&BigInt(h)===x,'exact arithmetic counters');return h;}
let powMax=0n,prodMax=0n,bitPassMax=0n;
function pow(v,e){ck(0n<=e&&e<20000n,'strict materialized exponent cap');powMax=max(powMax,e);return v**e;}
function loc(v,e){
 ck(e>=1n&&e+1n<20000n,'local range');
 const X=pow(v,e),U=(e+1n)*X,S=(v*X-1n)/(v-1n);
 powMax=max(powMax,e+1n);
 return [(v*U-S)/(v-1n),S,U];
}
function log(v,x,strict=false){
 let a=1n,k=0n;while(a<x||(strict&&a===x)){
  ck(k+1n<20000n,'log cutoff materialization');a*=v;k++;
 }
 powMax=max(powMax,k);return k;
}
function nu(x){ck(x>0n,'valuation input');let k=0n;while((x&1n)===0n){x>>=1n;k++;}return k;}
function product(H,S,W){
 ck(W>H,'positive prefix gap');
 const l=max(4n,S/(W-H)+1n),h0=nu(H),s0=nu(S),w0=nu(W);
 function allowed(C,D){
  const a=nu(C),b=nu(D),h=h0+a+b+nu(C+1n)+nu(D+1n)-2n,w=w0+a+b;
  if((C&1n)&&(D&1n))return h===s0?w>h:min(h,s0)===w;
  return h===w||min(h,w)>=s0+a+b;
 }
 for(let F=l;F<=4096n;F++)for(let C=2n;C*C<=F;C++)if(F%C===0n&&allowed(C,F/C)){prodMax=max(prodMax,F);return F;}
 throw Error('parity floor search cap');
}

const select=argv[0],mode=argv[1]||'summary',isQ=planQ.some(p=>String(p[0])===select);
ck((argv.length===1&&(select==='all'||isQ))||(isQ&&mode==='rows'&&argv.length===2)||(isQ&&mode==='columns'&&argv.length===4&&argv.slice(2).every(s=>/^(?:0|[1-9][0-9]{0,3})$/.test(s))),'only all, one ordinary q, or q rows / q columns lo hi');
const results=[],selectedRows=[],selectedColumns=[];
function nextPrime(v){
 for(let r=v+2n;r<=v+32n;r+=2n){
  let ok=true;for(let s=3n;s*s<=r;s+=2n)if(r%s===0n){ok=false;break;}
  if(ok)return r;
 }
 throw Error('ordered minimal third-prime baseline');
}
for(const [q0,Epin] of planQ){
 if(select!=='all'&&select!==String(q0))continue;
 const q=BigInt(q0),rMin=nextPrime(q),rMinBits=bits(rMin);
 let maxZbits=0n;
 function doubleSign(b,c){
  const [hp,,up]=loc(p,b),[hq,,uq]=loc(q,c);
  return G*hp*hq>A*t*up*uq;
 }
 ck(G*p*q>A*t*(p-1n)*(q-1n),'exact positive mixed support');
 let E=1n;while(E<=64n&&!doubleSign(E,E))E*=2n;
 ck(E===BigInt(Epin),'exact first doubled cutoff, ordinary class');
 let bCap=0n,cCap=0n;
 for(let sum=2n;sum<=2n*E&&!bCap;sum++){
  for(let b=1n;b<sum;b++){
   const c=sum-b;if(!doubleSign(b,c))continue;
   const gap=x=>x<0n?-x:x;
   if(!bCap||gap(b-c)<gap(bCap-cCap)){bCap=b;cCap=c;}
  }
 }
 ck(bCap>0n&&cCap>0n&&doubleSign(bCap,cCap)&&max(bCap,cCap)<rMin,'thin disjoint minimum cap with r nondivisibility');
 const outRows=[],columnHash=crypto.createHash('sha256');
 for(const [u,v,minF,eCap] of [[p,q,1n,bCap],[q,p,bCap,cCap]])for(let e=1n;e<eCap;e++){
 guard();
 const [hu,su,uu]=loc(u,e),H=G*hu,S=J*su,W=A*t*uu,M=H+S,w=v-1n;
 const numer=H*v,target=W*w,g=numer-target;
 ck(A<rMin&&u<rMin&&v<rMin&&e+1n<rMin&&G>J&&hu>e*su,'uniform nondivisibility and both-fixed Z hypotheses');
 ck(g!==0n,'mixed gap');const par=product(H,S,W);
 let Fraw=0n,F=0n,R=0n,k=0n,Dcap=0n,rawColumns=0n,rawSlots=0n,columns=0n,slots=0n,peakF=0n,peakD=0n,peakRbits=0n,peakPowerBits=0n,tail=0n;
 const account=(f,hi)=>{
  ck(f<20000n&&hi<20000n,'prospective per-prefix resource guard');
  let lo=max(2n,ceil(par,f+1n));if(hi<lo)return;
  rawColumns++;rawSlots+=hi-lo+1n;
  const [hv,sv,uv]=loc(v,f),P=H*hv,Q=S*sv,eta=W*uv-P;
  if(eta<=0n)return;
  lo=max(lo,Q/eta+1n);
  function halfspace(a,b){
   if(a===0n){if(b>0n)hi=lo-1n;}
   else if(a>0n)lo=max(lo,-floorSigned(-b,a));
   else hi=min(hi,floorSigned(-b,-a));
  }
  // Affine endpoints only. No last base is computed.
  halfspace(P-(rMin-1n)*eta,P-rMin*Q+1n);
  if(R)halfspace(R*eta-P,(R+1n)*Q-P);
  if(hi<lo)return;
  // Tighten via endpoint powers of two, not recovery of any last base.
  const gmin=lo*eta-Q;ck(gmin>0n,'positive last gap lower endpoint');
  function logFloor(D){
   const g=D*eta-Q,N=(D-1n)*P+Q;
   ck(g>0n&&N>(rMin-1n)*g,'exact affine endpoint');
   const k=bits(N)-bits(g);
   ck(k>=1n&&k<20000n,'endpoint comparison size');
   return N<(g<<k)?k-1n:k;
  }
  let rbits=0n, passes=0n;
  for(;;){
   if(hi<lo)return;
   passes++;ck(passes<=10000n,'finite decreasing bit-cut passes');
   const a0=logFloor(lo),b0=logFloor(hi),L=max(rMinBits-1n,min(a0,b0));
   rbits=max(a0,b0)+2n;
   if(R)rbits=min(rbits,bits(R));
   ck(rbits>L,'coherent power-of-two envelope');
   const Zhi=max(bits(P),rbits+bits(Q)),dCap=(Zhi-1n)/L;
   if(dCap+1n>=hi)break;
   hi=dCap+1n;
  }
  const d=hi-1n;maxZbits=max(maxZbits,max(bits(P),rbits+bits(Q)));bitPassMax=max(bitPassMax,passes);
  columns++;slots+=hi-lo+1n;peakF=max(peakF,f);peakD=max(peakD,d);
  peakRbits=max(peakRbits,rbits);peakPowerBits=max(peakPowerBits,rbits*d);
  ck(slots<=2000000n,'prospective per-prefix slot quota');
  const owner=[u,e,v,f,lo,hi,rbits,rbits*d].join(',')+'\n';
  columnHash.update(owner);
  if(isQ&&mode==='columns')selectedColumns.push(owner);
 };
 if(g>0n){
  Fraw=numer/(w*g)-1n;
  ck(Fraw>=0n&&Fraw<=1000000n&&H>S*w,'positive tail proof hypotheses');
  // Whole positive plane bounds C=f+1 and D=d+1, before the v-tail cut.
  const Cp=Fraw+1n,Dp=Fraw+2n+log(v,2n*M*(Fraw+1n)),Er=Dp*H+S*w;
  const Np=(Dp-1n)*H*v*w*Cp+S*v*w,Rp=2n*(Np+1n)+1n;
  const Z0=8n*(H*v*v*Cp+S*w*v*Rp);
  const cut=max(2n*Er,max(8n*Er*Rp*Rp,8n*Er*Z0));
  tail=log(v,cut,true)-1n;F=min(Fraw,tail);
  ck(F<20000n,'positive tail cap');
  for(let f=minF;f<=F;f++){
   // Per-column bound on d itself via the mutual prime-ray divisibility.
   const Dhi=f+2n+log(v,2n*M*(f+1n));Dcap=max(Dcap,Dhi);
   account(f,Dhi);
  }
 }else{
  // S and H carry the same t*U normalization, so this is nu*v <= 2*gamma.
  ck(S*v*w<=2n*numer,'negative late branch forbidden by low sigma slope');
  R=1n+numer/(-g);ck(R<=1000000000n,'bounded last base envelope');
  if(R>=rMin){
   const K=3n+bits(2n*M*(v+R+1n))+bits(R);
   let power=v;k=1n;
   while(power<=M*R*R*((K+1n)*(k+1n)+2n*R+1n)){
    ck(k+1n<20000n,'logarithmic min cutoff');power*=v;k++;
   }
   powMax=max(powMax,k);
   F=log(v,2n*M*(v+k+1n)*pow(R,k-1n));
   Dcap=1n+k-1n+log(v,2n*M*(R+k+1n));
   ck(F>=k-1n&&Dcap>=k&&F<20000n&&Dcap<20000n,'bounded logarithmic axes');
   for(let f=minF;f<=F;f++)account(f,f<k?Dcap:k);
  }
 }
 outRows.push(Object.fromEntries(Object.entries({u,e,v,minF,sign:g>0n?1:-1,par,Fraw,F,R,k,Dcap,rawColumns,rawSlots,columns,slots,peakF,peakD,peakRbits,peakPowerBits,tail}).map(([key,value])=>[key,typeof value==='bigint'?n(value):value])));
}
 const totals=k=>outRows.reduce((a,b)=>a+b[k],0),mx=k=>Math.max(...outRows.map(r=>r[k]));
 const groups=[Number(p),Number(q)].flatMap(u=>[-1,1].map(sign=>{
  const rows=outRows.filter(r=>r.u===u&&r.sign===sign),sum=k=>rows.reduce((a,r)=>a+r[k],0),mx=(k)=>Math.max(0,...rows.map(r=>r[k]));
  return {u,sign,prefixes:rows.length,nonempty:rows.filter(r=>r.slots>0).length,columns:sum('columns'),slots:sum('slots'),maxRawF:mx('Fraw'),maxR:mx('R'),maxF:mx('peakF'),maxD:mx('peakD'),maxRbits:mx('peakRbits'),maxPowerBits:mx('peakPowerBits')};
 }));
 const rowDigest=crypto.createHash('sha256').update(outRows.map(r=>JSON.stringify(r)+'\n').join('')).digest('hex');
 ck(outRows.length===n(bCap+cCap-2n),'disjoint exact prefix sum');
 if(isQ&&mode==='rows')selectedRows.push(...outRows);
 const suggested=outRows.filter(x=>x.slots).sort((a,b)=>a.slots-b.slots||a.u-b.u||a.e-b.e)[0];
 const candidateFree={q:q0,E0:n(E),cap:[n(bCap),n(cCap)],thirdPrimeMinimum:n(rMin),prefixes:outRows.length,
  nonempty:outRows.filter(r=>r.slots>0).length,columns:totals('columns'),slots:totals('slots'),
  maxRawF:mx('Fraw'),maxR:mx('R'),maxF:mx('peakF'),maxD:mx('peakD'),maxRbits:mx('peakRbits'),maxZbits:n(maxZbits),
  maxPowerBits:mx('peakPowerBits'),maxPrefixSlots:mx('slots'),rowDigest,columnDigest:columnHash.digest('hex'),suggested,groups};
 results.push(candidateFree);
}
const out={selector:select,leadPrime:53,ordinaryPairs:results.length,prefixes:results.reduce((a,r)=>a+r.prefixes,0),windows:results.reduce((a,r)=>a+r.columns,0),
 slots:results.reduce((a,r)=>a+r.slots,0),maxActualExponent:n(powMax),maximumParityFloor:n(prodMax),
 maximumBitClipPasses:n(bitPassMax),terminalTests:0,results};
ck(JSON.stringify(results)===JSON.stringify(PIN.filter(a=>select==='all'||select===String(a.q))),'frozen ordinary profiles');
guard();
if(mode==='rows')process.stdout.write(selectedRows.map(x=>JSON.stringify(x)+'\n').join(''));
else if(mode==='columns'){
 const [lo,hi]=argv.slice(2).map(Number);
 ck(0<=lo&&lo<hi&&hi<=selectedColumns.length&&hi-lo<=500,'exact half-open column fragment of at most 500 owners');
 process.stdout.write(selectedColumns.slice(lo,hi).join(''));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
