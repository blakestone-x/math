'use strict';
// Exact v2=36 q269 negative-near remainder, 67 pinned active packets only.
const fs=require('node:fs'),crypto=require('node:crypto');
const ANCHORS=[[0,80,22704,"0acef919ec3346091fd6829d08f87aaaf336450df191b4c63a38b1be327da5af","42aed2c533672aa0839e5c47a7ba1bdc345d14d5a1e64d64fc19aca9199329ff",1021,"617c5affbc421306c68e732dabe2b6b02d8dc6dcb5f94d1fe2c4b072d567a1e8"],[80,160,23000,"d9be8715eccb1a3e69a8444d3ae718202840ed3fac95b9e080c0408cd2d27521","ed6fe3f24e5cff173decf4f63f0b63157a57273796603161d984f9bbc9ab13d5",1672,"06a729fd80fe5a88ed8d562281ca4b8283327ce070556f57ae2c328c5e4b0762"],[160,240,23455,"c4606ca00d3dfb9a357262335f6c988154fd8d1cd8976db973d012b928397b50","232fe525f1fba53c2d0b6ab923cc99eb7f89788d5078a2accba2d1c02bdc7fc7",2323,"0336a3f674579a046ce7cc1e40020ad39ec31269ed74d74454aaee3450510442"],[240,320,23783,"b783e5801606900d93bd24e0f0f03c72f7f47639befe62e8c559201ff39d1b0d","5949491f1397755037a89b351ae96af8273c1abe68747a9b0297c579f056e67a",4235,"1c56a4fdcf62bd825c6bbaf8fd128a89d8f12785e4d66d4bb195a1192315b35b"],[320,400,23956,"4b37c369a9562e8266d7e80a9e31c318e64a3ee82d92fdb3d6af4262446542d4","3c155ab0b978897c6fa2928f1f7dbe11b0cdae74ed61200c32c6578d3662e130",5514,"f5d707d4ba7e8cb681f9c9955698d130ccdfe4ae078fd3ea8e28ac30cd514d33"],[400,480,23974,"f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d","9b1c85f4909040cbf4df2ad587bec607025a846ea89dbc01e12a7dbd224a4bdc",8700,"cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744"],[480,560,23904,"0facfa00cc6b9f75a72dd65c49b687332711c603c99821c82e11a348f183785e","cbd908aea36fd3ca9bd50d6c3462fe416023bd0c41eda343ae1c11590c85ec23",10620,"0b813b59629d30396d04f98a41e6552eb42762aec503813935c969c7548293c9"],[560,640,23770,"faca9cb7739e96c9d548a2f65434506eead89ef076c7973dada9ed0692fa5eea","6766ddb7007eb4ec14e99b55d2bdf3d1836dde92040590895330ba4d2a54645a",7395,"81577ce973a894f6745c7fde1b19ea0850ba64c2679dabfafcf763ed4b8b7616"],[640,720,23690,"1439b4ad73486247e552dd68b563057c8a43e219f2fd0fbff89739512c803ff2","f7b044f50acd1aa7492fa0a34a6bdab6428330daaad23911d2e12dda653037f4",4838,"67d2b094f964389837fac747822786dd112f70d964734199517f4484f3352f61"],[720,800,23534,"cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf","10ef8d942231b6ec5d17a37fd9d026d98cdebe5d998d36738e32b4d36d5595af",1052,"cd23e105c4fe54a5c57f24df80846939ad4da5670fd7c523fd563066b3dd382a"]];
const RAW={"1:1":[160689,"237b2f01097f6d33d181ce4b5e3d85bc97d032fbfecc928342de92ef564a5700"],"2:1":[173470,"8038f58aab8ad5412a65512581ee0f5ddf4bc51a28855b57dc3afe57fbcb66ba"],"2:2":[139452,"c7b369ad5bdced2cbc70de65cc46e58aaaf7bcc038d4a796792b4c6607870a5f"],"3:1":[177627,"e1aa7ff92346e9f66bc365d4451be17cf99caf825b6d3447f9841fd47013b117"],"3:2":[175993,"3c31eeed732ae6d5bdfdb6454adff9b6b191cbf1832ae867d02ebc9066d278a8"],"3:3":[138624,"e2f30979c00cbd8e5e1ea03a8336aefc81cf9679bf038786c60f31f54fb7e8af"],"4:1":[164378,"29b9b8b63489a84ba58267ff709afe4271b0b28f9edd58ded8fde7d58500a3cd"],"4:2":[154490,"69fba78681521c6950e8bb528c8ec842e52b3ded17097353e0a5c4a48d19d615"],"4:3":[148179,"87094a40ec92afcc7bbc6f590a6a59d0cbf502b2e4416b7340147eda594c3412"],"4:4":[136789,"3a493d5355a84ee66bfe8c383cbf31029edb49c8bea1494fd5e799228113cc2e"],"4:5":[130456,"19202d308850f0b10124c0718c19bb15396760705dda468bec86b2dc353b6f98"],"4:6":[28443,"38deb92adfb65234a7d853cb91fcf5dae3c7d42b2795a2f3f3b621880098fb31"],"5:1":[119644,"4909e85d01bf7a00311025551a7b87fdee9d0f5a7c211b449ba3442991d0fdb6"],"5:2":[106808,"f50a661b24e94e58cde880b0c6ee6edb0e2f3a30a1cac2ff1d823289454f6546"],"5:3":[96472,"692cd53da3d86520ff9ba6747e7ed6385f10aaa32ef2933135053ec15a64846c"],"5:4":[87018,"564bcbda5c9d9c68700a6ee80099b870cae00649eb01e59cdf6075e544579ecf"],"5:5":[100505,"fc92dbc3732f8469b5c5bc05f595cec55f3611649a1c5bb02b0f61809599357e"],"5:6":[96849,"80197a7924415265e535ac30794ec9f173095d77f7aea770bb88f3262aaec430"],"5:7":[94266,"8b956f1af0f362959c55fc3f9185d8e6c3e9b49dc2cbcaa0650ddebd2182d507"],"5:8":[61976,"c62d6f5dfa1a349f97821a20afe087ccd7095d9eafd2a3a91f4bb4d78800ec5b"],"6:1":[80929,"a7b2a2f1d998ce340f2fc65be258cb58b64cb7863cd29261e97a706dedee6baf"],"6:2":[70962,"fc15d500a3cb277bb9014f98e48a3b2ff022b119fbf73b2910f59fd312dbc5a0"],"6:3":[69682,"45b804b938a00d5dfb2102b32e41a3cfd29cce928625e43c0d9d6ad701435f70"],"6:4":[68250,"81cf88753787bf0b8c873500825f501f0c6fa90a860744a0da268bc54bd0a928"],"6:5":[66930,"e6b5e1dcf60b3213a3066049efb7082b4cf03a9c665052e17152a1ef37f623af"],"6:6":[65550,"ffe3885ebfc61214d8a855e50aa3ac4ea458c3611a9f0f15cc2a5beab49dccf5"],"6:7":[55416,"175ca4d0111379e631de512749829914337fbad82a3a9cb71635e0cdbe04a0ef"],"6:8":[54456,"3ebf97b77fe8d9a7ceee8c97ba0a8694217825ad3aedd101f6dca7fe12d97887"],"6:9":[53395,"c91d16a28b837952fbb22d04474f38cccf7b235d767b601b9ae7bd98bef87200"],"6:10":[52088,"680f6dd463f78cb1ac29446b457d1a14c00a52559120e32a22c4b0f0faaecb4d"],"6:11":[50881,"72028fdfa8f6e5b5b0d5403588b81f4b7ac2b5a0300142ab61ffa7dac062e252"],"6:12":[49460,"c6809ec99c1cd6f76b27372438495dab320ef6284f5b32137d16948eafc63e1c"],"7:1":[47981,"3ba114d417c80498fb9ffd1e2ed360fcb760eedc8c1de53b6ab2e7a6baee7ef9"],"7:2":[39199,"1e95b0d0381460cc0e48b0f436ec2d2aff9f6622f2563dd8cc4709654156e528"],"7:3":[37801,"577de750b9cd33182329342d8ee1e8b863dd5edd24eb7f97762bac52a12786e3"],"7:4":[36903,"f7931534c45d9182157baa71205547565e42c72b2b220f41089f34b66063c140"],"7:5":[35739,"d90d79cab0eb350a557ba0813a185aa5deb54329e8d24f5cfa5aa902a2bfe9a0"],"7:6":[34581,"d7a84666ecab54b9e8d61210ad4cc4fa6b3d5abef8d115ed88cf42e7b0338972"],"7:7":[33478,"6fa4e89117d5c5c0e4d70e36040c66ed6bb08f25c67588f48f9cb5f2cf2e3fc4"],"7:8":[31983,"2ba2c3c018efeac85fe0ae5f0c505d40df7c9c01dd8f7f6e8a9ccef7e09cfe73"],"7:9":[30740,"c59bd94f28a1459ae3ccd7b6c261c0fbafe959491008ba24df6ea95ab85ee77b"],"7:10":[29898,"9c445794a1abb3ccaecff2e76de3e728a44dcf63a58ff3c6bd6093729bfa2c30"],"7:11":[28474,"b89fe37a962763ca6549291800207bfd4f9c2bc28ce7421d6fe98aecb029b5ea"],"7:12":[26849,"7ecba7b37815c62e204d0b977708c12fc4c7794a6742fc0a57a179dd1fc1e952"],"7:13":[24801,"8d5a7c8758ac21dca671bff9459188215523893a42ac3ce0e1fa9a17da2cf950"],"7:14":[28340,"e45bf9580f9daee2b1ccfd9b36cb1c9990b949c34ee7cf5c7f79b6c7c342b20a"],"7:15":[26579,"4effe8dca9a25d6372cd15fa4c3c5f30812ff0bfeefb4977d12d03657e96ea8a"],"7:16":[8699,"f51c74a97975704dd53634f0a47e5081b0341466d413f0f012864d437b953c84"],"8:1":[25162,"46f34c428dca4074acc32f8d4964c04ffae29881cc9a3c3b4dab09a345683d32"],"8:2":[23986,"d28be41f6564ecabae32104ff34c61e0087b6b346f2ff9b76459d23829053e06"],"8:3":[27039,"ebca520404ba0241337ecc7b23e978ae81b19b1f22b5176a44d4c549fc1bc021"],"8:4":[25369,"4988933765c07257f3b0da691bb9e8d17bb526557d710434c0897693ce99f96d"],"8:5":[27970,"5c9d7654f96ffa314577e8f7dfe75ff97dfd5a97c6fb30c9b68a1c06e9e6109d"],"8:6":[27412,"c2117bc697bbfcdb03d8616d90ac16e1cc1270834c2261879b34b86bd8df7b1c"],"8:7":[27040,"5f34f78379250b20cc04c0209416ad0b14112785387549246b5302cf80e91c07"],"8:8":[27376,"b3970aba85cb55621b497bc948d760ce015867b8b56ca4dfba3450c282af9e01"],"8:9":[26992,"068db932d21b754efeb4e6e32b7966fcce49bf35c0e7d21e3b83e03e65776b80"],"8:10":[29570,"1274a78410731e72c614a0f22c2145ca764f1c632ecac8390c71185e1d1c8c19"],"8:11":[16391,"877ea8c6bd143d3ba8347be3f6073ac0bb8d7e4e02ba9252078e62b72c80be24"],"9:1":[28537,"084a72b2d1c1bc5137d06fc05c8bd703b7fc0b0d30b5cbe45f5064aacb002430"],"9:2":[30723,"5138fff62ed9ec40ff2a100d00e326d8392c1b3209ce1a701904b812323f1760"],"9:3":[32922,"e925c9f08fe4284edf78d7f8b9bb0df07c044e12747f11645b922f810f02c4da"],"9:4":[34274,"30d1d8f67113918b69e7486cded9ea0a636548c92dd852fd6dedd99bcd67b324"],"9:5":[34630,"ebbdfd76294f1e7038b3184e0996162aeab5715f8d99a18de3e3538404f61e6c"],"9:6":[38751,"f993e47981ae2aee3ebc382604d9f83a098492017e8cb3a5ce658d576f0b2c1a"],"9:7":[20393,"68a7ee12046b8bf93028d4363550d69f466a12798d42b779fa93405946e7a63d"],"10:1":[57180,"d366f25782b2ca3f28d9470ca0c4fa123dcd1c038a2d3e1665e54c4060daa85d"]};
const a=process.argv.slice(2),mode=a[0],block=Number(a[1]),packet=Number(a[2]),
 start=Date.now(),CAP=20000n,A=37n,t=1n<<A,G=36n*t+1n,J=t-1n;
const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','valuationSlope','notDivisiblePrime','notDivisible','different'];
let phase={kind:'initial'},powerMax=0n;
function fail(code,why,detail){const e=Error(why);e.code=code;e.detail=detail;throw e;}
function check(ok,why){if(!ok)fail('invariant',why);}
function guard(){if(Date.now()-start>=44000||process.resourceUsage().maxRSS>153600)fail('resourceGuard','strict clock or RSS guard');}
const Jline=x=>JSON.stringify(x)+'\n';
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const rowHash=x=>hash(x.map(Jline).join(''));
const max=(a,b)=>a>b?a:b,abs=a=>a<0n?-a:a;
function bits(x){check(x>=0n,'nonnegative bit length required');return x===0n?0n:BigInt(x.toString(2).length);}
function num(x){const n=Number(x);check(Number.isSafeInteger(n)&&BigInt(n)===x,'exact safe conversion');return n;}
function same(a,b){return JSON.stringify(a)===JSON.stringify(b);}
function zeros(){return Object.fromEntries(GATES.map(g=>[g,0]));}
function local(v,e){
 check(v>=43n&&e>=1n&&e+1n<CAP&&e+1n<=1112n,'guard before every actual prime power');
 powerMax=max(powerMax,e+1n);
 const y=v**e,w=v-1n,U=(e+1n)*y,S=(v*y-1n)/w;
 return [(v*U-S)/w,S,U,y];
}
function inputs(){
 check(a.length===3&&(mode==='preflight'||mode==='exact')&&/^(?:[1-9]|10)$/.test(a[1])&&/^[1-9][0-9]?$/.test(a[2])&&
  !(block===6&&packet===13)&&Object.hasOwn(RAW,block+':'+packet),'only one authorized nonempty q269 complement packet');
 const [lo,hi,oldBytes,oldSHA,oldRows,modelBytes,modelSHA]=ANCHORS[block-1], [ownerBytes,ownerRawSHA]=RAW[block+':'+packet];
 const limit=oldBytes+modelBytes+ownerBytes;
 const buf=Buffer.alloc(limit+1);let used=0,sz;
 while((sz=fs.readSync(0,buf,used,buf.length-used,null))>0){
  used+=sz;check(used<=limit,'bounded raw input bytes');guard();
 }
 check(used===limit,'exact three pinned immutable input lengths');
 const old=buf.subarray(0,oldBytes),model=buf.subarray(oldBytes,oldBytes+modelBytes),owners=buf.subarray(oldBytes+modelBytes,used);
 check(hash(old)===oldSHA&&hash(model)===modelSHA&&hash(owners)===ownerRawSHA,'whole immutable input bytes before parsing');
 return {old:JSON.parse(old),model:JSON.parse(model),owners:JSON.parse(owners),lo,hi,oldSHA,oldRows,modelSHA,ownerRawSHA};
}
function planOnly(){
 phase={kind:'ownerPreflight'};
 const x=inputs(),{old,model,owners,lo,hi,oldSHA,oldRows,modelSHA,ownerRawSHA}=x;
 const p=model.packets[packet-1];
 check(old.selector==='negative269'&&old.block===block&&old.item.lo===lo&&old.item.hi===hi&&old.item.rowDigest===oldRows&&
  rowHash(old.rows)===oldRows&&model.block===block&&model.blockSHA===oldSHA&&p&&p.k===packet&&
  p.lo>=lo&&p.hi<=hi&&p.hi>p.lo&&!(p.lo<=479&&479<p.hi)&&p.counts.slots>0&&p.counts.slots<=55000&&
  p.counts.windows>0&&p.counts.windows<=3000&&p.supports<=80&&
  same(p.skip,p.lo<=766&&766<p.hi?[766]:[]),'only the frozen active original anchor scope');
 const entries=[];
 for(let i=p.lo;i<p.hi;i++){
  const b=old.rows[i-lo];
  if(i===766){check(same(b.V,[43,269,6329])&&b.slots===1,'physical prior ordinal omission');continue;}
  check(i!==479&&i<800&&b.V[0]===43&&b.V[1]===269&&b.V[2]!==3877&&b.V[2]!==6329,'retained exact q269 rows only');
  entries.push({ordinal:i,bounds:b});
 }
 check(rowHash(entries)===p.rowsSHA&&entries.length===p.supports&&owners.block===block&&owners.packet===packet&&
  !owners.analyticOnly&&owners.rowsSHA===p.rowsSHA&&owners.ownerSHA===p.ownerSHA&&owners.signedForecastSHA===p.signedForecastSHA&&
  owners.plans.length===entries.length,'full original packet and owner registration');
 check(rowHash(owners.plans.map(({ordinal,V,owners})=>({ordinal,V,owners})))===p.ownerSHA&&
  rowHash(owners.plans.map(({ordinal,V,forecasts})=>({ordinal,V,forecasts})))===p.signedForecastSHA,'complete owner/forecast row digests');
 const plans=[],arithmetic=[];let slots=0,windows=0,emptySupports=0;const allMax=[0,0,0,0,0];
 for(const [index,entry] of entries.entries()){
  const {ordinal,bounds:b}=entry,pl=owners.plans[index],{V,owners:ows,forecasts}=pl;
  phase={kind:'ownerPreflight',ordinal};
  check(ordinal===pl.ordinal&&same(V,b.V)&&ows.length===b.windows&&forecasts.length===ows.length,'exact owned coordinates and extent');
  const out=[],prefix=new Map(),by=new Map(),forecastMax=[0,0,0,0,0];let n=0;
  for(const [k0,owner] of ows.entries()){
   guard();
   const [i,e,j,u,lo,hi,k,v,last,Zub,oldPower]=owner;
   check(owner.length===11&&owner.every(Number.isSafeInteger)&&[i,j,k].slice().sort().join(',')==='0,1,2'&&
    u===V[j]&&v===V[k]&&1<=e&&1<=lo&&lo<hi&&hi<=1112&&1<=last&&last<Zub&&Zub<=b.zMax&&oldPower<=b.powerBits,'guarded owner ranges');
   const key=[i,e,j].join(','),end=by.get(key);
   check(end===undefined||end<=lo,'disjoint half-open interval');by.set(key,hi);
   const fk=[i,e].join(',');
   if(!prefix.has(fk)){
    const [h,s,U]=local(BigInt(V[i]),BigInt(e));prefix.set(fk,[G*h,J*s,A*t*U]);
   }
   const [H,S,W]=prefix.get(fk),vb=BigInt(v),ub=BigInt(u),w=vb-1n,F=BigInt(hi)-1n;
   const z=bits(2n*max(w*S,H*(F+1n)))+F*bits(ub),th=bits(max(W*w,2n*vb*H)*(F+1n))+F*bits(ub);
   const d=(z-1n)/(bits(vb)-1n),y=d*bits(vb),ly=(d+1n)*bits(vb),res=1n+max(ly+z,bits(w*(d+1n))+y+th);
   const f=[d,y,ly,th,res].map(num);
   check(z===BigInt(Zub)&&(z-1n)*bits(vb)===BigInt(oldPower)&&d+1n<CAP&&same(f,forecasts[k0]),'all fixed signed bound forecasts rebuilt before terminal');
   f.forEach((v,i)=>{forecastMax[i]=Math.max(forecastMax[i],v);allMax[i]=Math.max(allMax[i],v);});
   n+=hi-lo;out.push({owner,H,S,W,w,vb,ub,z,th,d,y,ly,res});
  }
  check(n===b.slots,'authenticated per-support window widths');
  const modelRow={ordinal,V,windows:out.length,slots:n,forecastMax};
  arithmetic.push(modelRow);plans.push({out,modelRow});slots+=n;windows+=out.length;emptySupports+=+(n===0);
 }
 check(slots===p.counts.slots&&windows===p.counts.windows&&emptySupports===p.zeroSlots&&
  same(allMax,[p.maxRetainedD,p.maxRetainedPowerBits,p.maxLocalLastPowerBits,p.maxThetaBits,p.maxScaledResidualBits]),'complete packet owner/slot/signed commitments');
 return {plans,model:{block,packet,lo:p.lo,hi:p.hi,skip:p.skip,supports:p.supports,emptySupports,windows,slots,
  originalSHA:oldSHA,modelSHA,ownersRawSHA:ownerRawSHA,rowsSHA:p.rowsSHA,ownerSHA:p.ownerSHA,signedForecastSHA:p.signedForecastSHA,
  forecastMax:allMax,arithmeticSHA:rowHash(arithmetic)},arithmetic};
}
function exactSupport(out,receipt){
 const stat={counts:zeros(),entered:0,comparisonOriginal:0,comparisonScaled:0,confirmed:0,largestZ:0,largestTheta:0,
   largestTestExponent:0,largestTestPowerBits:0,largestLocalLastPowerBits:0,largestScaledResidual:0};
 const rays=crypto.createHash('sha256'),windows=crypto.createHash('sha256'),residualRows=[];
 for(const [ix,rec] of out.entries()){
  const {owner,H,S,W,w,vb,ub,z,th,d:capD,y:capY,ly:capLY,res:capR}=rec;
  const [i,e,j,u,lo,hi,k,v,last]=owner,windowGates=zeros();
  for(let f=lo;f<hi;f++){
   phase={kind:'terminal',ordinal:receipt.ordinal,owner:ix,f};guard();
   check(++stat.entered<=receipt.slots,'pinned aggregate slot limit');
   const [h2,s2,U2]=local(ub,BigInt(f)),P=H*h2,Q=S*s2,WW=W*U2;
   const Z=w*Q-P,Theta=w*WW-vb*P,zb=bits(abs(Z)),thb=bits(abs(Theta));
   if(zb>z||thb>th||(Z===0n&&Theta===0n)) fail('signedCoefficients','guarded coefficients or both-zero invariant',{
     ordinal:receipt.ordinal,V:receipt.V,ix,i,e,j,u,f,v,Z:String(Z),Theta:String(Theta),ZBound:num(z),thetaBound:num(th)});

   stat.largestZ=Math.max(stat.largestZ,num(zb));stat.largestTheta=Math.max(stat.largestTheta,num(thb));
   let B=0n,direct='',scaled='',gate;
   if(Z===0n||Theta===0n)gate='oneZero';
   else if((Z>0n)!==(Theta>0n))gate='oppositeSign';
   else{
    B=vb*Z/(w*Theta);
    const d=B-1n;
    if(B<2n)gate='shiftTooSmall';
    else if(d<BigInt(last))gate='outsideOwner';
    else if(d>=zb)gate='valuationBit';
    else if((bits(vb)-1n)*d>=zb)gate='valuationSlope';
    else if(Z%vb!==0n)gate='notDivisiblePrime';
    else{
     check(d<=capD&&d+1n<CAP,'strict last exponent before materialization');
     powerMax=max(powerMax,d);
     const Y=vb**d,Yb=bits(Y);
     check(Yb<=capY,'guarded last power bits');
     stat.largestTestExponent=Math.max(stat.largestTestExponent,num(d));
     stat.largestTestPowerBits=Math.max(stat.largestTestPowerBits,num(Yb));
     if(Z%Y!==0n)gate='notDivisible';
     else{
      const [h3,s3,U3,Y3]=local(vb,d);
      const lbits=bits(vb*Y3);
      check(Y===Y3&&lbits<=capLY,'guarded inclusive local last power bits');
      stat.largestLocalLastPowerBits=Math.max(stat.largestLocalLastPowerBits,num(lbits));
      const R=P*h3+Q*s3-WW*U3,U=(vb*Y-1n)*Z-w*B*Y*Theta;
      direct=String(R);scaled=String(U);
      const full=[receipt.ordinal,receipt.V,ix,i,e,j,u,f,v,num(d),direct,scaled];
      const exponentVector=[0,0,0];exponentVector[i]=e;exponentVector[j]=f;exponentVector[k]=num(d);
      if(w*w*R!==U||bits(abs(U))>capR)fail('signedResidualDisagreement','dual signed residual or bit guard',{
        row:full,exponentVector,original:direct,scaled,scaledBound:num(capR)});

      stat.comparisonOriginal++;stat.comparisonScaled++;
      stat.largestScaledResidual=Math.max(stat.largestScaledResidual,num(bits(abs(U))));
      residualRows.push(full);
      if(R===0n)fail('verifiedEquality','both original and scaled zero; stop',{
        row:full,exponentVector,original:direct,scaled});

      gate='different';
     }
    }
   }
   check(Object.hasOwn(stat.counts,gate),'complete terminal gate partition');
   stat.counts[gate]++;windowGates[gate]++;
   rays.update([ix,i,e,j,u,f,v,Z,Theta,B,gate,direct,scaled].join(',')+'\n');
  }
  check(Object.values(windowGates).reduce((a,b)=>a+b,0)===hi-lo,'per-owner full interval accounting');
  windows.update(Jline({owner,gates:windowGates}));
 }
 check(stat.entered===receipt.slots&&Object.values(stat.counts).reduce((a,b)=>a+b,0)===stat.entered&&
  stat.comparisonOriginal===stat.comparisonScaled&&stat.comparisonOriginal===stat.counts.different&&stat.counts.different===residualRows.length,
  'full terminal auditable gate count');
 return {stat,raySHA:rays.digest('hex'),windowGateSHA:windows.digest('hex'),residualRows};
}

function main(){
 const {plans,model,arithmetic}=planOnly();let receipt={...model};
 if(mode==='preflight') Object.assign(receipt,{terminalTests:0,arithmetic});
 else{
  const totals=zeros(),perSupport=[],residualRows=[];let entered=0;
  for(const {out,modelRow} of plans){
   const {stat,raySHA,windowGateSHA,residualRows:rs}=exactSupport(out,modelRow);
   for(const g of GATES)totals[g]+=stat.counts[g];
   entered+=stat.entered;
   check(entered<=model.slots,'immutable packet total while advancing');
   residualRows.push(...rs);
   perSupport.push({...modelRow,stat,raySHA,windowGateSHA});
  }
  check(entered===model.slots&&entered===Object.values(totals).reduce((a,b)=>a+b,0)&&totals.different===residualRows.length,'complete exact packet counts');
  Object.assign(receipt,{entered,gates:totals,signedRows:residualRows.length,residualRows,perSupportSHA:rowHash(perSupport),perSupport});
 }
 phase={kind:'result'};guard();
 fs.writeFileSync(1,Jline({mode,receipt,digest:hash(Jline(receipt)),powerMax:num(powerMax)}));
 fs.writeFileSync(2,Jline({mode,block,packet,elapsedMs:Date.now()-start,rssKiB:process.resourceUsage().maxRSS}));
}
try{main();}
catch(e){
 fs.writeFileSync(2,Jline({kind:'stopped',mode,block,packet,phase,reason:e.code??'malformed',error:String(e.message??e),detail:e.detail??null}));
 process.exitCode=1;
}
