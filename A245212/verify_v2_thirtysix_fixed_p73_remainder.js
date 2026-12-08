'use strict';
// A245212 v2=36: fixed p=73 exact remainder, eleven authenticated disjoint selectors.
// Pilot (73,83,631) and off-selector rows rejected before raw support arithmetic.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!/^73-(?:[1-9]|10|11)$/.test(selector))throw Error('scope is exactly one of the eleven authorized p73 remainder selectors');
const started=Date.now(),crypto=require('node:crypto');
const check=(ok,why)=>{if(!ok)throw Error(why);};
const guard=()=>{check(Date.now()-started<44000,'wall guard');check(process.resourceUsage().maxRSS<=150*1024,'RSS guard');};
const ceil=(a,b)=>(a+b-1n)/b;
const min=(a,b)=>a<b?a:b;
const max=(a,b)=>a>b?a:b;
const num=z=>{const n=Number(z);check(Number.isSafeInteger(n)&&BigInt(n)===z,'arithmetic count conversion');return n;};
const bits=x=>{check(x>0n,'positive bit length');return BigInt(x.toString(2).length);};
let powerMax=0n;
function pow(x,e){
 check(e>=0n&&e<maxExponent,'materialized exponent cap');
 powerMax=max(powerMax,e);
 return x**e;
}
function loc(v,e){
 check(e>=1n,'local exponent');
 const vPower=pow(v,e),U=(e+1n)*vPower,S=(v*vPower-1n)/(v-1n);
 check(e+1n<maxExponent,'inclusive local prime-power cap');
 powerMax=max(powerMax,e+1n);
 return [(v*U-S)/(v-1n),S,U];
}
function vertexGaps(V){
 return [-1,0,1,2].map(i=>{
  let hn=G,sn=J,d=t;
  for(let j=0;j<3;j++){
   const v=V[j];
   if(i===j){hn*=v;sn=0n;d*=v-1n;}
   else{hn*=2n*v+1n;sn*=v+1n;d*=2n*v;}
  }
  return A*d-hn-sn;
 });
}
const fs=require('node:fs');
const META=[{"range":[0,80],"supports":80,"first":[73,79,83],"last":[73,79,557],"counts":[1891,49,3112,26199],"ceilings":[1055,810,8090],"bytes":18295,"inputDigest":"4536f0beca3d1a22821de592348f22ae0902398ec9a5669d2912695ec97b8f97"},{"range":[80,109],"supports":29,"first":[73,79,563],"last":[73,79,739],"counts":[1943,22,2886,53851],"ceilings":[3199,1336,13350],"bytes":6875,"inputDigest":"930a84c0e71cf2d1412e5e0113e957eee06f28b0e23bc8f2fbc080603890aba8"},{"range":[109,122],"supports":13,"first":[73,79,743],"last":[73,79,827],"counts":[1103,1,1702,51207],"ceilings":[4337,1935,19340],"bytes":3095,"inputDigest":"b4a946e2796d85f17ef3a527fea717ea47893d93c700744797cc93119bfe1b77"},{"range":[122,137],"supports":15,"first":[73,79,829],"last":[73,79,937],"counts":[835,0,1168,53892],"ceilings":[4289,1998,19970],"bytes":3556,"inputDigest":"eca521cb0dff981af8b98558b174f75da89aece4dcb29169eb30f1b158727e0d"},{"range":[137,217],"supports":80,"first":[73,79,941],"last":[73,83,353],"counts":[2098,23,2146,36580],"ceilings":[3165,1900,13293],"bytes":18405,"inputDigest":"b0873d4dc4b0c6db1bc399ae889bd0c56d4b3c45f1c24639c36bc4874f40575c"},{"range":[217,246],"supports":29,"first":[73,83,359],"last":[73,83,541],"counts":[1851,20,2827,54380],"ceilings":[4287,1561,15600],"bytes":6791,"inputDigest":"91a34a94168b849380e919e1814ea4ada2cfe5dbdeafc9fad8329111b7163b6c"},{"range":[246,312],"supports":65,"first":[73,83,547],"last":[73,89,337],"counts":[2024,21,2758,54333],"ceilings":[4209,1771,16350],"bytes":14929,"inputDigest":"9f6b4b356c8881b731fc8e6a8e81d1dd27f05d6ea38e0961612693c84ebab750"},{"range":[312,359],"supports":47,"first":[73,89,347],"last":[73,97,263],"counts":[1827,25,2644,51879],"ceilings":[4056,1642,13077],"bytes":10823,"inputDigest":"b4bb74edbbc2ce67f2b010b56e0f7c41bda4a381e6f3568edc5ccbc3887b87cb"},{"range":[359,419],"supports":60,"first":[73,97,269],"last":[73,103,223],"counts":[2135,32,3219,54230],"ceilings":[3863,1538,12879],"bytes":13848,"inputDigest":"8ebc26b524eeca177542044c25f2b7a4667cdd4c3312894b35d5939133f05b1b"},{"range":[419,479],"supports":60,"first":[73,103,227],"last":[73,113,173],"counts":[2250,37,3387,53813],"ceilings":[3896,1477,11808],"bytes":13890,"inputDigest":"3ed2057e3563baf4648c28cd2fd832a3d2a8f1d7a3a164905f9cd68887124c4b"},{"range":[479,509],"supports":30,"first":[73,113,179],"last":[73,139,157],"counts":[1560,13,2202,51339],"ceilings":[3826,1497,11968],"bytes":7030,"inputDigest":"8e9f9daa306f5277c8adf14fe2b07fc5334dabf71d98b5585ad20db1ffa789ae"}];
const meta=META[Number(selector.split("-")[1])-1];
const PIN={"73-1":{"selector":"73-1","range":[0,80],"catalog":{"supports":80,"first":1891,"honly":49,"windows":3112,"slots":26199},"authenticatedInput":"4536f0beca3d1a22821de592348f22ae0902398ec9a5669d2912695ec97b8f97","supportDigest":"5596edcc052c98048bec5205c430941e1be0413ce993a10dd2ef713c04583141","ownerPlanDigest":"0fede9a1cd3a27962fe8b469ed90c193a79fe4ed290b1b482a9a0d82bbb47449","gateDigest":"7de3e59ef9f6777e92549eb346629126b6f6f632a97766f0d1e50ccc6b9df89b","rayDigest":"8a63d8763abc28f09caa4a84ca36451b5ad6e1ef0fa8ee536989611739173ada","windowsDigest":"503168abb5e4b4fc305a4af70eda5941655acdf00e0be4d1eb2eb6e29887bee9","digest":"eb68beead5b583d9758bd97d92d63bfae903a717d0c424eeeec99c9a92f6148a","aggregate":{"entered":26199,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":769,"valuationBit":2069,"notDivisible":23361,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":745,"largestTestExponent":540,"largestTestPowerBits":4250},"powerMax":540,"receiptRowsDigest":"903116c8620208d62e1ae61dd48a2748fbd7320b16c5c78fe2816aaf98deeed2"},"73-2":{"selector":"73-2","range":[80,109],"catalog":{"supports":29,"first":1943,"honly":22,"windows":2886,"slots":53851},"authenticatedInput":"930a84c0e71cf2d1412e5e0113e957eee06f28b0e23bc8f2fbc080603890aba8","supportDigest":"b036661688c0623d0fc9f9f121677b58e7df0df536cf7e80239110428cd10319","ownerPlanDigest":"26ea5637dfbc52699a3a2c37acb00316f8ff19859811a3a6aaafde3744dd24dd","gateDigest":"07980ce528d7a7eb38c3ba1670ce5a42976c2fdbac4cdd496ec4ca21694bdd7b","rayDigest":"698a42ce6b5f707c5ce70456d1a33adb90e47799e0d59aea1236ae1daf20f677","windowsDigest":"8269adf091b550a11355827c192bfec539f75f1bbda7499c1ea14f9773a528f5","digest":"8cc053a01a63dd7c6102c080e1f5d6138c7b7a7c5a8842d8ff3d8049728d4d1e","aggregate":{"entered":53851,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":639,"valuationBit":5042,"notDivisible":48170,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1230,"largestTestExponent":948,"largestTestPowerBits":9012},"powerMax":948,"receiptRowsDigest":"0e0ea90dacdbccdb0a47d2cb2fdd8fcf65ecf6fccd9a3b5820639a94734f1502"},"73-3":{"selector":"73-3","range":[109,122],"catalog":{"supports":13,"first":1103,"honly":1,"windows":1702,"slots":51207},"authenticatedInput":"b4a946e2796d85f17ef3a527fea717ea47893d93c700744797cc93119bfe1b77","supportDigest":"61458722d0943e66a6213e5c3ee7257502b0d5ae211ffa263ede69622560eb5e","ownerPlanDigest":"434544f129e48d92166c398a470ee2b56be1ce36d94ba4a6ad821f6a638f3d29","gateDigest":"644a9f07ee49181f9ed246a6d6012f78bc0dba954fdb1aa36989bddf55c4b037","rayDigest":"0b2638b2f2bf0d9f9baf710283bf3433ae6467532c53dffbc997dbd6301a0874","windowsDigest":"3edd6f67291a886a375d1d4a9cc35ff89ca6b8482edd9a4bb9413178b900a0ce","digest":"6a4e7ec58e6ee5883b1d2d2979df68a826c8ce0e788c3a8680a3f2ccf5355f2c","aggregate":{"entered":51207,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":339,"valuationBit":4805,"notDivisible":46063,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1759,"largestTestExponent":1394,"largestTestPowerBits":13511},"powerMax":1394,"receiptRowsDigest":"62f20c55917aa75b0ab8f223878bc10b2a27b6d0c0760894b01a51f6e081bf15"},"73-4":{"selector":"73-4","range":[122,137],"catalog":{"supports":15,"first":835,"honly":0,"windows":1168,"slots":53892},"authenticatedInput":"eca521cb0dff981af8b98558b174f75da89aece4dcb29169eb30f1b158727e0d","supportDigest":"1ece9a6c1f78ae9346f2fffc9766dff3f56758242a0ac0ead929da50c74ad6ed","ownerPlanDigest":"d4aa9c53f4576eb51737fc672d65663645c4a20ff3746b506b4a6ab69f62b74a","gateDigest":"fc8e043198ba7249398ebc89fc7731ac0b84f0e2f9ed4b2303c8e59e267e2391","rayDigest":"ac050226fe3ca2cc54b7a21bcfcf27850996ce0c03608a7e47e2549cae425e74","windowsDigest":"07140bfdd75c29f6af2811f311e4bcaa44819ab84b095cd8160207a569c42d3e","digest":"4b9cec2eeebaeee36d1a7e29459472c4d04071fd0c580059426c3b3e52e2af09","aggregate":{"entered":53892,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":153,"valuationBit":6995,"notDivisible":46744,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1807,"largestTestExponent":1440,"largestTestPowerBits":11082},"powerMax":1440,"receiptRowsDigest":"1a910a469391c1c93dbf3be3e523e5143d47088555ef9611c641476d08112f58"},"73-5":{"selector":"73-5","range":[137,217],"catalog":{"supports":80,"first":2098,"honly":23,"windows":2146,"slots":36580},"authenticatedInput":"b0873d4dc4b0c6db1bc399ae889bd0c56d4b3c45f1c24639c36bc4874f40575c","supportDigest":"e3e0d060b136fdacd54f7633bb54be26e4f2e248438c59b3655b29f8417269df","ownerPlanDigest":"bf73718191877efc62de28c71a5fc4b031677bf4e11157749a1e00147ea4c10e","gateDigest":"7c4174025dc384aef2063220edb95c04fa4f923b60bae51e6205e1d36bf98169","rayDigest":"8513595d35b54bcb4b8d2ecb69304f47b79da4b8506be176296cde5d9e6dfb9b","windowsDigest":"a47627e33e490c9a4e6cd873c1a5a820d296c7b16a1606b6b351db53e3d87516","digest":"feabe7230b6dbaa9487ffe23328a3b5b72db81c8f81416cbd871fa46c968168b","aggregate":{"entered":36580,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":381,"valuationBit":6643,"notDivisible":29556,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1747,"largestTestExponent":1714,"largestTestPowerBits":10610},"powerMax":1714,"receiptRowsDigest":"dffb03f4d1a8ccb6103f1d631e43cec0044f0b0022098245b41875701fb1effa"},"73-6":{"selector":"73-6","range":[217,246],"catalog":{"supports":29,"first":1851,"honly":20,"windows":2827,"slots":54380},"authenticatedInput":"91a34a94168b849380e919e1814ea4ada2cfe5dbdeafc9fad8329111b7163b6c","supportDigest":"cc65efbd4babe7e3e943f3634cdcf4f645aa3a5ef8c1978215138d87bfe6d207","ownerPlanDigest":"25a17394d058c7554b1be88017e77d018430157cbf913897f48d2d090bebd572","gateDigest":"6da2ec1aae75b770d77c44c4eb5e148ca28fc426868a45616c6d8678088351ff","rayDigest":"088e789f082197276adc1985e52639d8383e626d999a8255bc86c7a8124fed5b","windowsDigest":"0a5225258794ce39495bffd5f4c49437237b37b695a69cf0c3767f5ae5d187c2","digest":"55cd411f74bdcfcd3863ca0a45376499a2b2f1d6acfba255bbc2e8343d893065","aggregate":{"entered":54380,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":538,"valuationBit":4651,"notDivisible":49191,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1445,"largestTestExponent":1018,"largestTestPowerBits":8771},"powerMax":1018,"receiptRowsDigest":"9a8e7f4de8db1fa692ab5e219644be7aef9e20cc4e83b5730a0b41695a13660a"},"73-7":{"selector":"73-7","range":[246,312],"catalog":{"supports":65,"first":2024,"honly":21,"windows":2758,"slots":54333},"authenticatedInput":"9f6b4b356c8881b731fc8e6a8e81d1dd27f05d6ea38e0961612693c84ebab750","supportDigest":"fbc6c8a931dd6d04a6a8dd9b0f4d5c9e5672a2f48f651ea47029e6d56e6c39df","ownerPlanDigest":"2e7c9dfcc27214bd1d856f59064b5165bbde15da8b7705288e8a5050e298739b","gateDigest":"2e9f60a7f6eb70358f259de28e284571c60343d29009192539a22a50b4febc95","rayDigest":"c75b5960a335ac9035927af2e3a4f514a64b0ae7ea388ef840edb8b3835296b6","windowsDigest":"d5177c4a7e37c90277a2845a1af01aa597053757ae9a555c51b2a6b8f4403119","digest":"04cf261b1938192f2f8985ad4c0b7efbbe8e37c0dbc9a898b55de5b0e07a1810","aggregate":{"entered":54333,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":453,"valuationBit":7142,"notDivisible":46738,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1625,"largestTestExponent":1421,"largestTestPowerBits":9896},"powerMax":1421,"receiptRowsDigest":"62982a88163b13838e1845d937f278a9dbffef110ea42757573aecede3a11f77"},"73-8":{"selector":"73-8","range":[312,359],"catalog":{"supports":47,"first":1827,"honly":25,"windows":2644,"slots":51879},"authenticatedInput":"b4bb74edbbc2ce67f2b010b56e0f7c41bda4a381e6f3568edc5ccbc3887b87cb","supportDigest":"3e3450666c600448f4a390d6913f990d14351c5a605596bf7089761ec5269bfe","ownerPlanDigest":"8a3a4a3363c8e1b96917dac134d4f3f390c24bd68c3c4e42473b521dc9e79815","gateDigest":"ffee43118e2eb8b639a443fa5cdd3a85131d618880b4e6bb7c04f7e128fbc57b","rayDigest":"46addf274b0ab5aa8a179e10d4103b2069e695489b0a661f1f3803b63a4abbcd","windowsDigest":"368d087c0a0131b1440b09c4bbd944ee8b74e510980a8539ca531826ec997580","digest":"e1aef0d2ed2e4b4c09d07289b33ff9fe33ccc3d838446c820959c876de65eaa4","aggregate":{"entered":51879,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":414,"valuationBit":5317,"notDivisible":46148,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1510,"largestTestExponent":1385,"largestTestPowerBits":8573},"powerMax":1385,"receiptRowsDigest":"bc12c055414bec564731fde0f0c27b830cef77b90c50ade7387ff7036856edb9"},"73-9":{"selector":"73-9","range":[359,419],"catalog":{"supports":60,"first":2135,"honly":32,"windows":3219,"slots":54230},"authenticatedInput":"8ebc26b524eeca177542044c25f2b7a4667cdd4c3312894b35d5939133f05b1b","supportDigest":"45829d5a5e20fa8eed6072efecb65697c0fcac0e868eeaffe5f2a157e5a0c456","ownerPlanDigest":"42c9fa0e17c7bf279c6906db3458164cb7c9dee8c4e3a9fa3add7ad9fabf6950","gateDigest":"cd3ebfccc6035314c243cbac1f7047520bc00761b9462ea09857c04ff0c4c268","rayDigest":"3fabbe3d172e910937b3647fb19502bc673097cd10aaa985174ec7eae78b8705","windowsDigest":"9b5351371943cee5c8d2e55533d488f6c5f6dea8e7e65ea3c610b5a863b032f6","digest":"5bd71f7dbfe3a7a191205db18c836b87e14abcb3665c6d8dc0be6f87aff3555a","aggregate":{"entered":54230,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":524,"valuationBit":5191,"notDivisible":48515,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1426,"largestTestExponent":1278,"largestTestPowerBits":8435},"powerMax":1278,"receiptRowsDigest":"b8b97e2096ccc0400ae2cfbf7aee69336eb5210dc063e515f72a0a1ef9a16b86"},"73-10":{"selector":"73-10","range":[419,479],"catalog":{"supports":60,"first":2250,"honly":37,"windows":3387,"slots":53813},"authenticatedInput":"3ed2057e3563baf4648c28cd2fd832a3d2a8f1d7a3a164905f9cd68887124c4b","supportDigest":"6f0f504e2f39327c9ac95c57344b42f2b3950fa7bcc459cb7aedc52bc0386d36","ownerPlanDigest":"87bfa85cc36526a7c29331becc36b606837b915dc7692f80b3250e4e88c8e8e7","gateDigest":"0479bc06783a0ac811bd0f4957033544ab134e89e529504e619dfcfc81c468f7","rayDigest":"a6d2a7aa52c7ef49a548a51208a7c9d42db6be967470aed53095048ffc9a13bc","windowsDigest":"1f1b428072f0c69cc182d4eaab3474444b45a540b62d2d93d5896ac2c6464042","digest":"89b2b2b7a5ea42a159ad91468e4b77bfc7f5a6c573e5d1dd21e7a402fc18d8a4","aggregate":{"entered":53813,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":578,"valuationBit":4975,"notDivisible":48260,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1396,"largestTestExponent":1270,"largestTestPowerBits":8562},"powerMax":1270,"receiptRowsDigest":"45b2ba09b42c819d5907bf859f2f4f3a4060df2e859f3cdc256d0dd1bbf4f039"},"73-11":{"selector":"73-11","range":[479,509],"catalog":{"supports":30,"first":1560,"honly":13,"windows":2202,"slots":51339},"authenticatedInput":"8e9f9daa306f5277c8adf14fe2b07fc5334dabf71d98b5585ad20db1ffa789ae","supportDigest":"42b4b3bbc115bf324ea6178937bbd032e67c357bf71d4725a6ffabbdf89c4f7a","ownerPlanDigest":"28cb07f87b3b25f311afeb320de3ec6e25a30adc357d44438ce3a1b26f8f559b","gateDigest":"6ee265ca9513377931f65e9d090afc5a178f71c5512bba20e710877b2cd6bb90","rayDigest":"47b85c2a5e6b900ca37d6fac3fa99894a50742c4b5f6d13186731ee56f849680","windowsDigest":"5f8ea85b06dee5e563bf2b5a5cbcb5560adf4644ec9d3950a12663e2bd603c00","digest":"96fa6acfa12ca0a13177168be8e2bcb559ad3faab96d576fc739fb42f8c74dcb","aggregate":{"entered":51339,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":343,"valuationBit":5209,"notDivisible":45787,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1367,"largestTestExponent":1221,"largestTestPowerBits":8059},"powerMax":1221,"receiptRowsDigest":"305ad9c7901c70431af2313681d10eba27ae4a3b91fa602fc2bf3f44df8e374d"}};
const PILOT_Q=83n,PILOT_R=631n;
const sha=z=>crypto.createHash('sha256').update(z).digest('hex');
function loadBounds(){
 check(meta.bytes<=26000,'authenticated data exceeds fixed input limit');
 const data=Buffer.alloc(meta.bytes+1);
 let seen=0,n;
 while((n=fs.readSync(0,data,seen,data.length-seen,null))>0){
  seen+=n;check(seen<=meta.bytes,'oversize or off-selector input');guard();
 }
 check(seen===meta.bytes&&sha(data.subarray(0,seen))===meta.inputDigest,'input mismatch before any r-specific calculation');
 const input=data.subarray(0,seen).toString('utf8');
 check(input.endsWith('\n'),'canonical NDJSON terminator');
 const rows=input.slice(0,-1).split('\n').map(x=>JSON.parse(x));
 check(rows.length===meta.supports&&rows[0].V.join(',')===meta.first.join(',')&&rows.at(-1).V.join(',')===meta.last.join(','),'authenticated support extent mismatch');
 check(rows.every((r,i)=>r.V.length===3&&r.V.every(Number.isSafeInteger)&&r.V[0]===73&&r.V[1]>73&&r.V[2]>r.V[1]&&(r.V[1]!==83||r.V[2]!==631)&&(i===0||r.V[1]>rows[i-1].V[1]||(r.V[1]===rows[i-1].V[1]&&r.V[2]>rows[i-1].V[2]))),'off-selector, pilot, or order failure before any r-specific calculation');
 check(['first','honly','windows','slots'].every((key,k)=>rows.reduce((n,r)=>n+r[key],0)===meta.counts[k]),'authenticated selector quotas');
 return rows;
}
const isPrime=v=>{if(v<2n)return false;for(let j=2n;j*j<=v;j++)if(v%j===0n)return false;return true;};
function rawRow(Bd){
 const [p,q,r]=Bd.V.map(BigInt);
 check(p===73n&&(q!==PILOT_Q||r!==PILOT_R),'unexpected selector/pilot before raw arithmetic');
 check([p,q,r].every(isPrime),'authenticated triple primality');
 const w=p-1n,v=q-1n,B=A*w,delta=p-A;
 const D=delta*q-B,N=B*v,h=G*p*q,Nstar=A*t*w*v,d=Nstar-h,R=(N-1n)/D;
 check(h<Nstar&&h*q>Nstar*v&&h*r>Nstar*(r-1n)&&D>0n,'exact raw support');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q&&d===D*t-p*q&&d>0n&&(N+1n)*p*q<t*D,'exact nominal conditions');
 const slack=N-D*r;
 check(R<5000n&&r<=R&&slack>0n&&vertexGaps([p,q,r]).every(z=>z>0n),'fixed support/strict small vertices');
 return {V:[p,q,r],D,N,R,slack};
}
function axis(v,N,g,odd=false){
 const m=N/((v-1n)*g);let F=max(1n,m-1n);
 if(m>=2n){
  const bracket=N-(v-1n)*g*m;
  check(bracket>=0n&&(!odd||(bracket&1n)===1n),'axis integer bracket');
  if(bracket>0n&&(m>=bits(N)||pow(v,m)*bracket>=N))F=m;
 }
 return [m,F];
}
function prefixTop(V){
 const [p,,r]=V,w=p-1n,W=V.reduce((x,v)=>x*(v-1n),1n);
 const D1=t*W*(r-1n),D2=D1*(r-1n),D3=t*W*W;
 const K1=ceil(160n*D1,w),K2=ceil(80n*D2*K1,w);
 check(D3*K1*K2>=max(D1,D2*K1),'top constants dominate');
 for(let a=1n;a<=80n;a++)
  if(G*a*a>J*(r-1n)&&pow(p,a+1n)>16n*D3*K1*K2*(a+1n)**3n)return a;
 throw Error('top cut outside uniform v2=36 envelope');
}
function pairCut(Q,H,S,Den){
 const [q,r]=Q,W=(q-1n)*(r-1n),N=H*q*r,D=Den*W,g=N-A*D;
 check(g>0n,'one-axis necessary condition');
 const M1=D*(r-1n),M2=D*W,K=ceil(80n*M1,q-1n);
 check(M2*K>=M1,'pair constants dominate');
 let b=1n+2n*S*(r-1n)/H;
 for(const v of Q){
  const den=g*(v-1n);
  if(N%den===0n)b=max(b,N/den);
 }
 check(b<maxExponent,'symbolic pair starting cap');
 for(;b+1n<maxExponent;b++)if(pow(q,b+1n)>16n*M2*K*(b+1n))return b;
 throw Error('pair cap exceeds materialization guard');
}
function pickCut(W,N,g,floors,base,den){
 let best=W.map(()=>base);
 const width=a=>a.reduce((n,v,i)=>n+max(0n,v-floors[i]),0n);
 let bestSize=width(best);
 const accepts=c=>{
  let left=0n;
  const prod=c.reduce((s,v,i)=>s*W[i]*(v+1n),1n);
  for(let i=0;i<c.length;i++)left+=prod/(W[i]*(c[i]+1n));
  return N*left<=g*prod;
 };
 function offer(c){
  if(width(c)<bestSize){check(accepts(c),'invalid harmonic cut');best=c;bestSize=width(c);}
 }
 function shares(weights,anchor=-1){
  const caps=weights.map((w,i)=>i===anchor?floors[i]:max(1n,ceil(den*N,g*W[i]*w)-1n));
  offer(caps);
 }
 if(W.length===3){
  for(let i=1n;i<den-1n;i++)for(let j=1n;i+j<den;j++)shares([i,j,den-i-j]);
 }else{
  for(let i=1n;i<den;i++)shares([i,den-i]);
  for(const i of [0,1]){
   const k=1-i,area=W[i]*(floors[i]+1n),remain=g*area-N;
   if(remain<=0n)continue;
   const a=floors.slice();
   a[k]=max(1n,ceil(N*area,remain*W[k])-1n);
   offer(a);
  }
 }
 return best;
}

const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','notDivisible','different'];
function rayState(){
 return {hash:crypto.createHash('sha256'),counts:Object.fromEntries(GATES.map(k=>[k,0])),
  entered:0,comparisonOriginal:0,comparisonScaled:0,confirmed:0,largestZ:0,largestTestExponent:0,largestTestPowerBits:0};
}
function terminal(state,i,e,j,f,Q,H,S,Den,Bd,zBound,powerBound,lastFloor){
 guard();
 check(++state.entered<=Bd.slots,'frozen per-support terminal quota');
 const u=Q[j],v=Q[1-j],w=v-1n;
 const [hs,ss,us]=loc(u,f),hh=H*hs,sy=S*ss,dy=Den*us;
 const z=w*sy-hh,theta=A*dy*w-v*hh;
 const ab=z<0n?-z:z;
 const zBits=z?bits(ab):0n;
 check(zBits<=zBound&&zBits<=BigInt(Bd.zMax),'frozen per-window and support terminal coefficient size');
 state.largestZ=Math.max(state.largestZ,num(zBits));
 let B=0n;
 function rec(g,original='',scaled=''){
  if(g!=='witness')state.counts[g]++;
  state.hash.update([i,e,j,u,f,v,z,theta,B,g,original,scaled].join(',')+'\n');
 }
 check(z!==0n||theta!==0n,'both terminal coefficients vanished: unexpected candidate state');
 if(!z||!theta)return rec('oneZero');
 if((z>0n)!==(theta>0n))return rec('oppositeSign');
 B=(v*z)/(w*theta);
 if(B<2n)return rec('shiftTooSmall');
 if(B-1n<lastFloor)return rec('outsideOwner');
 if(B-1n>=zBits)return rec('valuationBit');
 check(B<maxExponent&&B<=zBound&&B<=BigInt(Bd.zMax),'strict last exponent limit');
 const y=pow(v,B-1n),yBits=bits(y);
 check(yBits<=powerBound&&yBits<=BigInt(Bd.powerBits),'frozen per-window and support power size');
 state.largestTestExponent=Math.max(state.largestTestExponent,num(B-1n));
 state.largestTestPowerBits=Math.max(state.largestTestPowerBits,num(yBits));
 if(z%y!==0n)return rec('notDivisible');
 // Direct divisor-function form and independent signed ray residual.
 const [ht,st,ut]=loc(v,B-1n);
 state.comparisonOriginal++;const direct=hh*ht+sy*st-A*dy*ut;
 state.comparisonScaled++;const scaled=(v*y-1n)*z-w*B*y*theta;
 check(w*w*direct===scaled,'direct and scaled terminal forms disagree');
 if(direct===0n){
  state.confirmed++;rec('witness',direct,scaled);
  throw Error('verified witness: '+[Bd.V.join('/'),i,e,u,f,v,B-1n].join(','));
 }
 return rec('different',direct,scaled);
}

function plan(row,Bd){
 check(row.V[0]===73n&&(row.V[1]!==PILOT_Q||row.V[2]!==PILOT_R),'physical pilot omission');
 const jobs=[],ownerHash=crypto.createHash('sha256');
 const {V,N:N0,D:D0,R,slack}=row;
 const W=V.map(v=>v-1n),N=G*V.reduce((x,v)=>x*v,1n),g=t*slack+V.reduce((x,v)=>x*v,1n);
 check(g===N-A*t*W.reduce((x,v)=>x*v,1n),'native and symbolic gap');
 const axes=V.map(v=>axis(v,N,g,true)),F=axes.map(x=>x[1]),T=prefixTop(V);
 const caps=pickCut(W,N,g,F,T,12n);
 let first=0n,honly=0n,windows=0n,slots=0n,zMax=0n,powerBits=0n,pairMax=0n,secondMax=0n;
 for(let i=0;i<3;i++){
  const ji=[0,1,2].filter(j=>j!==i),Q=ji.map(j=>V[j]);
  const minSecond=ji.map(j=>j<i?max(F[j],caps[j]):F[j]);
  for(let e=F[i];e<caps[i];e++){
   guard();first++;
   check(first<=BigInt(Bd.first),'frozen per-support first quota');
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   const [h0,s0,u0]=loc(Q[0],minSecond[0]),[h1,s1,u1]=loc(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;check(honly<=BigInt(Bd.honly),'frozen H-only quota');continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   check(pairMax<=BigInt(Bd.pairMax),'frozen pair cap');
   const pairFloors=Q.map((v,j)=>H*[h0,h1][j]>S*[s0,s1][j]*ww[1-j]?max(minSecond[j],axis(v,N2,gap)[1]):minSecond[j]);
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    const powerBound=(upper-1n)*bits(Q[k]);
    check(upper-1n<maxExponent&&windows<=BigInt(Bd.windows)&&slots<=BigInt(Bd.slots)&&upper<=BigInt(Bd.zMax)&&powerBound<=BigInt(Bd.powerBits)&&pairCaps[j]<=BigInt(Bd.secondMax),'frozen window/slot/bit/exponent quota');
    const lastFloor=k<j?max(pairFloors[k],pairCaps[k]):pairFloors[k];
    const owner=[i,e,ji[j],Q[j],pairFloors[j],pairCaps[j],ji[k],Q[k],lastFloor,upper,powerBound].join(',');
    ownerHash.update(owner+'\n');
    jobs.push({owner,i,e,j,Q,H,S,Den,lo:pairFloors[j],hi:pairCaps[j],upper,powerBound,lastFloor});
   }
  }
 }
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd),'frozen exact plan row discrepancy');
 check(jobs.length===Bd.windows,'all owned windows reproduced');
 return {Bd,jobs,ownerDigest:ownerHash.digest('hex')};
}
function run(plan){
 const {Bd,jobs,ownerDigest}=plan,state=rayState(),windowHash=crypto.createHash('sha256');
 for(const job of jobs){
  const {owner,i,e,j,Q,H,S,Den,lo,hi,upper,powerBound,lastFloor}=job;
  const before=GATES.map(g=>state.counts[g]),oldEntered=state.entered;
  for(let f=lo;f<hi;f++)terminal(state,i,e,j,f,Q,H,S,Den,Bd,upper,powerBound,lastFloor);
  const delta=GATES.map((g,a)=>state.counts[g]-before[a]);
  check(state.entered-oldEntered===num(hi-lo)&&delta.reduce((a,b)=>a+b,0)===num(hi-lo),'exact owner window accounting');
  windowHash.update(owner+','+delta.join(',')+'\n');
 }
 check(state.entered===Bd.slots&&GATES.reduce((n,k)=>n+state.counts[k],0)===state.entered&&state.comparisonOriginal===state.counts.different&&state.comparisonScaled===state.comparisonOriginal,'exact terminal gate accounting');
 const {hash,...stats}=state;
 return {V:Bd.V,boundsDigest:sha(JSON.stringify(Bd)+'\n'),ownerDigest,rayDigest:hash.digest('hex'),windowDigest:windowHash.digest('hex'),stats};
}


check(10n*G<361n*t&&361n*73n**3n<400n*72n**3n&&73n**3n<2n*72n**3n,'fresh A37 coefficient bounds');
const expected=loadBounds();
const plans=expected.map(Bd=>plan(rawRow(Bd),Bd));
const ownerPlanDigest=sha(plans.map(x=>JSON.stringify([x.Bd.V,x.ownerDigest])+'\n').join(''));
check(ownerPlanDigest===PIN[selector].ownerPlanDigest,'immutable owner-plan mismatch before any terminal evaluation');
const receipts=plans.map(run);
const [first,honly,windows,slots]=meta.counts;
const catalog={supports:meta.supports,first,honly,windows,slots};
const sums=Object.fromEntries(GATES.map(k=>[k,receipts.reduce((n,r)=>n+r.stats.counts[k],0)]));
const aggregate={entered:receipts.reduce((n,r)=>n+r.stats.entered,0),gates:sums};
for(const k of ['comparisonOriginal','comparisonScaled','confirmed'])aggregate[k]=receipts.reduce((n,r)=>n+r.stats[k],0);
for(const k of ['largestZ','largestTestExponent','largestTestPowerBits'])aggregate[k]=Math.max(...receipts.map(r=>r.stats[k]));
check(aggregate.entered===slots&&GATES.reduce((n,k)=>n+sums[k],0)===slots&&aggregate.confirmed===0,'selector receipt arithmetic');
const supportDigest=sha(receipts.map(r=>r.V.join(',')+'\n').join(''));
const gateDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.stats])+'\n').join(''));
const rayDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.rayDigest])+'\n').join(''));
const windowsDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.windowDigest])+'\n').join(''));
const digest=sha(receipts.map(r=>JSON.stringify(r)+'\n').join(''));
const rows=receipts.map(r=>[r.V,r.boundsDigest,r.ownerDigest,r.rayDigest,r.windowDigest,r.stats.entered,GATES.map(k=>r.stats.counts[k]),r.stats.comparisonOriginal,r.stats.comparisonScaled,r.stats.confirmed,r.stats.largestZ,r.stats.largestTestExponent,r.stats.largestTestPowerBits]);
const receiptRowsDigest=sha(rows.map(r=>JSON.stringify(r)+'\n').join(''));
const out={selector,range:meta.range,catalog,authenticatedInput:meta.inputDigest,supportDigest,ownerPlanDigest,gateDigest,rayDigest,windowsDigest,digest,aggregate,powerMax:num(powerMax),receiptRowsDigest,rows};
const {rows:printedRows,...verified}=out;
check(JSON.stringify(verified)===JSON.stringify(PIN[selector]),'immutable full terminal receipt discrepancy');
guard();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
