"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E,zero}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E,zero})",{console:{log(){}}});

const SX2=ratI(1,12), LMX=ratI(9,32), VMAX=ratI(1,8);
const PhaseRoot=(contacts)=>[[contacts?S/8n:SX2[0],LMX[1]],[0n,VMAX[1]]];
function d4state(u,v){
 const vc=sq(v);
 if(!pos(sub(mul(u,sub(K(1),times(vc,3))),sub(times(v,3),mul(v,vc)))))return;
 const T=SIN(u),C=COS(u),s=SIN(v),c=COS(v);
 if(T[0]*2n>=S)return;
 return {ref:[[C,neg(T)],[c,neg(s)],[c,s],[C,T]],pal:[times(sq(s),4),times(sub(K(1),add(mul(C,c),mul(T,s))),2),
      times(sub(K(1),sub(mul(C,c),mul(T,s))),2),times(sq(T),4),K(1)],T,C,s,c};
}
function AT(I){
 let ans=K(0), p=I, Q=sq(I);
 for(let i=0;i<8;i++){let v=div(p,K(2*i+1));ans=add(ans,i%2?neg(v):v);p=mul(p,Q);}
 return [ans[0],add(ans,div(p,K(17)))[1]];
}
function d4reduce(row,u,v){
 const z=d4state(u,v);
 if(!z)return 0;
 const {ref,pal}=z;
 const mirror=row.P.filter(t=>t>=5).length===3;
 const P0=mirror?row.Q:row.P,Q0=mirror?row.P:row.Q;
 const bb=AT(v), delta=sub(AT(u),bb), iw=delta[0]>0n?div(times(bb,2),delta):[0n,S];
 const symmetrical=P0.every((t,i)=>t===Q0[i]);
 if(symmetrical&&[1,2,3].some(i=>row.order.indexOf(P0[i])<=row.order.indexOf(i)))return 0;
 const bs=row.Bs.map(([sg,A])=>[mirror?-sg:sg,A]).filter(([sg,range])=>{const a=range.match(/-?\d+\/\d+/g).map(x=>ratI(...x.split("/").map(Number)));return a.length===1?meets(iw,a[0]):(iw[1]>=a[0][0]&&iw[0]<=a[1][1]);});
 if(!bs.length)return 0;
 const rec=(L,knownPal)=>{
  const known=L.map((j,i)=>knownPal[j]?i:-1).filter(j=>j>=0);
  let p;
  if(known.length===2&&known[0]===1&&known[1]===2&&L[1]===1&&L[2]===2){
   // S_g-S_a=4 T s, and the two inner ordinates are +/-s.
   // Cancelling s>0 before enclosure prevents a spurious b=0 singularity.
   const d=sqrt(sub(pal[1],sq(sub(z.T,z.s))));if(!d)return 0;
   p=[sub(z.c,d),neg(z.T)];
  }else{
  const i=known[0], j=known.at(-1), U=plus(ref[i],ref[j]), V=minus(ref[j],ref[i]);
  const uu=sqrt(dot(U,U)), vv=sqrt(dot(V,V));
  if(abs(sub(knownPal[L[i]],knownPal[L[j]]))[0]>times(vv,2)[1])return 0;
  if(uu[0]<=0n||vv[0]<=0n)return 3;
  const uuInv=div(K(1),uu),vvInv=div(K(1),vv);
  const M=vscale(U,uuInv),N=vscale(V,vvInv);
  const t=div(sub(knownPal[L[i]],knownPal[L[j]]),times(vv,2));
  const h=sqrt(sub(knownPal[L[i]],sq(sub(t,dot(ref[i],N)))));
  if(!h)return 0;
  p=plus(vscale(M,sub(dot(ref[i],M),h)),vscale(N,t));
  }
  const lp=ref.map(A=>ds(p,A));
  const rad=ds(p,[K(0),K(0)]);
  if(lp.some((r,k)=>r[0]>S||knownPal[L[k]]&&!meets(r,knownPal[L[k]])))return 0;
  if(rad[0]>=S||p[0][1]<=0n||p[1][0]>=0n)return 0;
  if(area(ref[0],p)[0]>=0n||lp.some((r,i)=>i&&r[1]<=lp[i-1][0]))return 0;
  return {p,lp};
 };
 const P=rec(P0,pal);
 if(!P)return 0;if(P===3)return 3;
 const measured=pal.slice();
 // Both endpoints have two original measured old radii.  Reconstruct both
 // independently before comparing their shared derived novel radius.
 const Q=rec(Q0,measured);
 if(!Q)return 0;if(Q===3)return 3;
 const pp=P.p,qq=[Q.p[0],neg(Q.p[1])];
 if(!meets(ds(pp,qq),K(1)))return 0;
 // Opposite contact rotor: a slot no larger than its chord offset forces
 // the opposite endpoint's near angle above the complementary offset.
 function rotor(D,L){
  for(let i=1;i<=2;i++)if(row.order.indexOf(L[i])<=row.order.indexOf(i)
           &&D.lp[0][1]<=pal[3-i][0])return false;
  return true;
 }
 if(Q0[3]===4&&!rotor(P,P0)||P0[3]===4&&!rotor(Q,Q0))return 0;

 const pr=dot(pp,pp),qr=dot(qq,qq);if(qr[0]>=S)return 0;
 if(!bs.some(([sg,range])=>sg?pos(times(sub(pr,qr),sg)):meets(pr,qr)))return 0;
 const all=pal.slice();
 for(const [L,d] of [[P0,P.lp],[Q0,Q.lp]])for(let i=0;i<4;i++)if(L[i]>=5){
  const j=L[i];if(all[j]&&!meets(all[j],d[i]))return 0;all[j]=all[j]?con(all[j],d[i]):d[i];
 }
 if(row.order.some((t,i)=>i&&all[t][1]<=all[row.order[i-1]][0]))return 0;
 function rad(r,W,L){
  return all.some((a,t)=>{
   if(t===4||!meets(r,a))return false;
   const k=L.indexOf(t);
   return k<0||meets(times(dot(W.p,ref[k]),2),K(1));
  });
 }
 if(!rad(pr,P,P0)||!rad(qr,Q,Q0))return 0;
 return {z,pp,qq,pal:all,pr,qr};
}

const B2=[267949,1000000].map(m=>[ratI(m-5000,1000000)[0],ratI(m+5000,1000000)[1]]);
function collapseOne(row,w){
 const {pal:f,pp,qq,z}=w;
 if(f[0][1]>=ratI(1,100000000)[0])return 0;
 const mirror=row.P.filter(t=>t>=5).length===3, p=mirror?row.Q:row.P,q=mirror?row.P:row.Q;
 if(p[0]!==5||p[1]!==2||q[3]!==4||f[5][1]>=ratI(1,1000000)[0])return 0;
 // PA0 is the second short length.  The unit triangle with Q bounds its
 // directional effect on A1, using the cross product of two long vectors.
 const sinA2=mul(f[1],sub(K(1),div(f[1],K(4))));
 if(sinA2[0]<=ratI(1,9)[1]||abs(area(minus(qq,z.ref[0]),minus(z.ref[1],z.ref[0])))[1]>=ratI(4,25)[0])return 0;
 if([1,2,6,7].every(j=>inside(f[j],B2[0]))&&inside(f[3],B2[1]))return 1;
 return 0;
}
const HC={
 1543:band(17923907n,4707842n,5n),
 1630:band(15838444n,4613320n,5n),
 1634:band(19664199n,5478229n,5n),
 1640:band(14608049n,2412339n,5n),
 1644:band(15838444n,1896272n,5n)
};
function coverOne(i,row,lim){
 const [U,V]=PhaseRoot(false);
 const todo=[[U,V,0]];let n=0,d=0,h=0; let c=0;
 const target=HC[i];
 while(todo.length){
  const [u,v,k]=todo.pop();n++;d=Math.max(d,k);
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(w!==3){const g=collapseOne(row,w);if(g){c++;continue;}}
  if(target&&inside(u,target[0])&&inside(v,target[1])){h++;continue;}
  if(k>=lim)throw Error('uncovered balanced one-contact phase: '+JSON.stringify([i,u.map(String),v.map(String)]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [n,d,c,h];
}

const EX={
 1630:[[363271,-500000]],
 1634:[[448063,-500000]],
 1644:[[363271,-500000]]
};
function poolOne(i,row){
 const w=d4reduce(row,...HC[i]); if(!w||w===3)throw Error("missing complete-palette phase rectangle");
 const {pal,z,pp,qq}=w, ref=[[K(0),K(0)],...z.ref,pp,qq], boxes=(EX[i]||[]).map(p=>p.map(x=>shrink(ratI(x,1000000),E)));
 let n=0,k=0; const hits=boxes.map(()=>0), low=ratI(1,1000);
 if(pal.some(v=>v[0]<=low[1]))throw Error("measured distance too short for compaction");
 if(boxes.some(B=>B.reduce((a,x)=>a+(x[1]-x[0])**2n,0n)>=S*S/1000n))throw Error("wide candidate box");
 for(let a=1;a<=4;a++)for(let b=a+1;b<=4;b++){
  const l=bis(ref[a],ref[b]);
  for(const x of pal)for(const y of pal)for(const p of lc([l[0],add(l[1],sub(x,y))],ref[a],x)){
   n++;
   if(ref.some(Q=>{const r=ds(p,Q);return r[0]>S||pal.every(z=>!meets(z,r));}))continue;
   const j=boxes.findIndex(B=>p.every((x,i)=>inside(x,B[i])));
   if(j<0)throw Error("unresolved full-palette point "+JSON.stringify(p.map(num)));
   k++; hits[j]++;
  }
 }
 return [n,k,hits,boxes.length];
}

function certifyTwoBands(){
 const bd=[267949n,1000000n].map(x=>[x-5000n,x+5000n]);
 const m=bd.length;
 const mulP=(a,b)=>{const q=a.flatMap(x=>b.map(y=>x*y));return [q.reduce((x,y)=>x<y?x:y),q.reduce((x,y)=>x>y?x:y)];};
 const sqP=a=>{const q=abs(a);return [q[0]**2n,q[1]**2n];};
 const dbl=a=>a.map(x=>2n*x);
 const tri=(a,b,c,d,e,f)=>{
  const [x,y,z]=[a,b,c].map(dbl),u=sub(add(a,b),d),v=sub(add(a,c),e),w=sub(add(b,c),f);
  return sub(sub(sub(add(mulP(mulP(x,y),z),dbl(mulP(mulP(u,v),w))),mulP(x,sqP(w))),mulP(y,sqP(v))),mulP(z,sqP(u)));
 };
 const cube=(n)=>Array.from({length:m**n},(_,i)=>Array.from({length:n},(_,k)=>Math.floor(i/m**k)%m));
 const keep=new Set();
 for(const r of cube(6))if(zero(tri(...r.map(x=>bd[x]))))keep.add(r.join(""));
 const E=Array.from({length:6},()=>Array(6)), tot=[0,0,0,0,0,0,0];
 function dfs(k){
  if(k===6){tot[6]++;return;}
  for(const z of cube(k)){
   let pass=true;
   for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let l=j+1;l<k;l++)
    if(!keep.has([E[i][j],E[i][l],z[i],E[j][l],z[j],z[l]].join("")))pass=false;
   if(!pass)continue;
   for(let i=0;i<k;i++)E[i][k]=z[i];
   tot[k+1]++;
   dfs(k+1);
  }
 }
 for(let a=0;a<m;a++)for(let b=a;b<m;b++)for(let c=b;c<m;c++){
  E[0][1]=a;E[0][2]=b;E[1][2]=c;tot[3]++;dfs(3);
 }
 if(tot[6])throw Error("two-band Gram certificate failed");
 return [keep.size,tot.slice(3)];
}

function receipt(){
 const rows=check(3).out,N=[5,6,7],cut=[0,0,0,0,0],same=[0,0,0],different=[0,0,0],balanced=[0,0,0];
 let drop=0;const sel=[];
 for(const [i,r] of rows.entries()){
  const shared=N.filter(t=>r.P.includes(t)&&r.Q.includes(t)).length;
  const p=r.P.filter(t=>t>=5).length,q=r.Q.filter(t=>t>=5).length, contact=+(r.P[3]===4)+ +(r.Q[3]===4);
  if(!shared)cut[0]++;
  else if(shared===1&&p===2&&q===2){cut[1]++;balanced[contact]++;if(contact===1)sel.push([i,r]);}
  else if(shared===1)cut[2]++;
  else if(shared===2)cut[3]++;
  else {
   cut[4]++;
   const identical=r.P.every((t,j)=>r.Q[j]===t);
   if(!identical)different[contact]++;
   else if([1,2,3].some(j=>r.order.indexOf(r.P[j])<=r.order.indexOf(j)))drop++;
   else same[contact]++;
  }
 }
 if(rows.length!==1668||cut.join()!=="270,646,211,438,103"||balanced.join()!=="297,293,56"||
    same.join()!=="11,0,10"||different.join()!=="20,7,0"||drop!==55||sel.length!==293)throw Error("wrong short-middle partition");
 const out=[["complete primary partition",rows.length,cut,balanced,same,different,drop],["two band",certifyTwoBands()]],sums=[0,0,0,0,0];
 for(const [i,r] of sel){
  const [n,d,c,h]=coverOne(i,r,58),v=[i,n,d,c,h];
  if(h){v.push(poolOne(i,r));sums[4]++;}
  out.push(v);sums[0]+=n;sums[1]=Math.max(sums[1],d);sums[2]+=c;sums[3]+=h;
 }
 out.push(["totals",sel.length,...sums]);return out;
}
const expected=[["complete primary partition",1668,[270,646,211,438,103],[297,293,56],[11,0,10],[20,7,0],55],["two band",[28,[4,13,1,0]]],[158,27,5,0,0],[165,53,7,0,0],[179,71,8,0,0],[182,107,9,0,0],[233,69,7,0,0],[234,71,7,0,0],[236,67,7,0,0],[237,71,7,0,0],[262,71,8,0,0],[263,73,8,0,0],[264,71,8,0,0],[273,49,7,0,0],[274,53,7,0,0],[276,49,7,0,0],[277,55,7,0,0],[301,63,7,0,0],[302,67,7,0,0],[304,65,7,0,0],[305,71,7,0,0],[352,73,7,0,0],[353,87,8,0,0],[355,75,8,0,0],[361,75,8,0,0],[362,85,8,0,0],[368,85,8,0,0],[440,25,5,0,0],[441,25,5,0,0],[449,49,7,0,0],[450,49,7,0,0],[466,49,7,0,0],[470,49,7,0,0],[474,117,9,0,0],[475,109,9,0,0],[528,49,7,0,0],[530,49,7,0,0],[531,53,7,0,0],[533,49,7,0,0],[534,53,7,0,0],[558,49,7,0,0],[560,51,7,0,0],[561,49,7,0,0],[570,49,7,0,0],[572,49,7,0,0],[573,53,7,0,0],[575,49,7,0,0],[576,53,7,0,0],[603,61,8,0,0],[606,139,10,0,0],[616,65,7,0,0],[618,67,7,0,0],[619,69,7,0,0],[621,67,7,0,0],[622,73,7,0,0],[649,749,29,6,0],[650,141,11,0,0],[652,231,10,0,0],[653,325,13,0,0],[676,49,7,0,0],[679,53,7,0,0],[680,59,7,0,0],[682,53,7,0,0],[690,49,7,0,0],[693,51,7,0,0],[694,55,7,0,0],[706,515,11,0,0],[707,413,11,0,0],[709,499,13,0,0],[712,145,11,0,0],[716,297,10,0,0],[722,423,14,0,0],[723,461,14,0,0],[724,371,13,0,0],[725,337,12,0,0],[742,57,7,0,0],[743,149,10,0,0],[744,285,13,0,0],[749,369,14,0,0],[800,57,8,0,0],[801,55,8,0,0],[802,61,8,0,0],[803,59,8,0,0],[806,59,8,0,0],[807,61,8,0,0],[808,57,8,0,0],[809,61,8,0,0],[833,59,8,0,0],[834,65,8,0,0],[836,61,8,0,0],[837,69,8,0,0],[857,59,8,0,0],[858,67,8,0,0],[860,61,8,0,0],[861,69,8,0,0],[870,53,7,0,0],[871,59,7,0,0],[874,55,7,0,0],[875,55,7,0,0],[876,55,7,0,0],[877,59,7,0,0],[900,125,9,0,0],[901,145,9,0,0],[903,147,10,0,0],[904,185,12,0,0],[909,215,13,0,0],[912,147,10,0,0],[913,171,12,0,0],[918,215,13,0,0],[925,63,7,0,0],[926,63,7,0,0],[927,69,7,0,0],[930,69,7,0,0],[931,67,7,0,0],[932,69,7,0,0],[933,73,7,0,0],[953,181,9,0,0],[954,171,9,0,0],[956,217,10,0,0],[957,267,12,0,0],[959,335,11,0,0],[960,193,12,0,0],[962,181,9,0,0],[963,193,10,0,0],[964,283,12,0,0],[966,315,11,0,0],[967,195,12,0,0],[986,303,13,0,0],[987,261,10,0,0],[988,203,12,0,0],[989,249,11,0,0],[990,235,10,0,0],[992,201,12,0,0],[1024,61,8,0,0],[1025,67,8,0,0],[1027,67,8,0,0],[1028,63,8,0,0],[1030,69,8,0,0],[1031,81,8,0,0],[1033,69,8,0,0],[1045,61,8,0,0],[1046,67,8,0,0],[1048,67,8,0,0],[1049,63,8,0,0],[1051,69,8,0,0],[1052,79,8,0,0],[1054,69,8,0,0],[1062,111,9,0,0],[1063,149,10,0,0],[1065,179,12,0,0],[1066,143,9,0,0],[1068,151,9,0,0],[1077,145,9,0,0],[1078,149,10,0,0],[1080,179,12,0,0],[1081,159,9,0,0],[1083,193,11,0,0],[1108,485,11,0,0],[1109,331,11,0,0],[1111,287,13,0,0],[1112,335,10,0,0],[1114,419,12,0,0],[1119,245,13,0,0],[1121,177,13,0,0],[1128,199,9,0,0],[1130,157,9,0,0],[1131,189,10,0,0],[1133,273,12,0,0],[1134,205,9,0,0],[1136,231,10,0,0],[1143,199,9,0,0],[1145,175,9,0,0],[1146,189,10,0,0],[1148,273,12,0,0],[1149,201,9,0,0],[1151,291,11,0,0],[1171,341,11,0,0],[1173,259,11,0,0],[1174,225,11,0,0],[1176,325,12,0,0],[1177,245,9,0,0],[1179,357,11,0,0],[1181,329,11,0,0],[1182,249,12,0,0],[1184,191,11,0,0],[1186,537,14,0,0],[1187,191,10,0,0],[1189,271,13,0,0],[1190,287,11,0,0],[1199,323,13,0,0],[1200,341,13,0,0],[1201,215,11,0,0],[1217,307,11,0,0],[1218,235,10,0,0],[1220,333,11,0,0],[1222,279,12,0,0],[1223,287,10,0,0],[1225,345,12,0,0],[1226,307,11,0,0],[1227,235,10,0,0],[1229,323,10,0,0],[1230,205,12,0,0],[1232,201,11,0,0],[1242,293,11,0,0],[1243,257,11,0,0],[1244,149,9,0,0],[1245,149,9,0,0],[1246,177,11,0,0],[1247,179,11,0,0],[1248,207,12,0,0],[1249,207,12,0,0],[1297,81,8,0,0],[1298,81,8,0,0],[1303,149,10,0,0],[1304,185,11,0,0],[1307,203,10,0,0],[1308,237,13,0,0],[1323,207,10,0,0],[1324,263,11,0,0],[1327,193,10,0,0],[1328,243,11,0,0],[1340,1159,22,0,0],[1341,1053,18,0,0],[1345,155,10,0,0],[1346,223,11,0,0],[1359,351,14,0,0],[1360,397,13,0,0],[1361,383,14,0,0],[1381,363,12,0,0],[1382,165,10,0,0],[1383,387,13,0,0],[1384,275,11,0,0],[1387,411,11,0,0],[1388,247,10,0,0],[1395,449,13,0,0],[1396,275,11,0,0],[1397,443,12,0,0],[1398,317,11,0,0],[1401,423,12,0,0],[1402,367,11,0,0],[1413,275,11,0,0],[1414,317,11,0,0],[1417,329,12,0,0],[1418,367,11,0,0],[1440,233,10,0,0],[1441,231,9,0,0],[1444,265,11,0,0],[1445,293,11,0,0],[1448,265,11,0,0],[1449,233,11,0,0],[1451,271,11,0,0],[1467,171,9,0,0],[1468,169,9,0,0],[1469,135,9,0,0],[1472,173,10,0,0],[1473,173,10,0,0],[1475,171,9,0,0],[1476,165,9,0,0],[1478,173,10,0,0],[1479,217,11,0,0],[1481,165,9,0,0],[1482,165,9,0,0],[1483,217,11,0,0],[1524,337,12,0,0],[1525,293,11,0,0],[1527,427,12,0,0],[1528,273,10,0,0],[1540,573,15,0,0],[1541,501,15,0,0],[1543,1537,47,0,6,[488,0,[],0]],[1544,535,13,0,0],[1546,777,14,0,0],[1556,457,15,0,0],[1557,687,16,0,0],[1559,1519,21,0,0],[1561,227,9,0,0],[1563,209,11,0,0],[1564,215,11,0,0],[1574,131,9,0,0],[1576,155,10,0,0],[1577,145,10,0,0],[1588,383,13,0,0],[1590,431,13,0,0],[1592,699,14,0,0],[1593,503,15,0,0],[1627,733,15,0,0],[1628,803,15,0,0],[1630,1933,47,0,2,[428,6,[6],1]],[1634,2019,47,0,4,[500,6,[6],1]],[1635,891,16,0,0],[1637,709,16,0,0],[1638,507,12,0,0],[1640,1589,48,0,6,[368,0,[],0]],[1642,655,13,0,0],[1644,2189,49,0,5,[404,6,[6],1]],["totals",293,71261,49,6,23,5]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
