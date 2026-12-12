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
 for(let i=0;i<4;i++)if(P0[i]>=5)measured[P0[i]]=P.lp[i];
 // Q's unit far anchor plus either transferred novel radius now determine it.
 // As Q's two shared tags occur in distinct slots, its first known radius is
 // in slot 0 or 1. There is always an outer-gap span to the unit far anchor.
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
 1571:band(17470888n,3715699n,5n),
 1629:band(15283498n,4036292n,5n),
 1636:band(18445369n,5584217n,5n),
 1643:band(15932832n,2664824n,5n)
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
  if(k>=lim)throw Error('uncovered transferred one-contact phase cell: '+JSON.stringify([i,u.map(String),v.map(String)]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [n,d,c,h];
}

const EX1636=[[267611,-388663],[726172,500000]].map(p=>p.map(x=>shrink(ratI(x,1000000),E)));
function poolOne(i,row){
 const w=d4reduce(row,...HC[i]); if(!w||w===3)throw Error("missing complete-palette phase rectangle");
 const {pal,z,pp,qq}=w, ref=[[K(0),K(0)],...z.ref,pp,qq], boxes=i===1636?EX1636:[];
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
 const rows=check(3).out,N=[5,6,7];
 const sel=rows.map((r,i)=>[i,r]).filter(([i,r])=>N.filter(t=>r.P.includes(t)&&r.Q.includes(t)).length===2&&
   Math.min(r.P.filter(t=>t>=5).length,r.Q.filter(t=>t>=5).length)===2&&
   Math.max(r.P.filter(t=>t>=5).length,r.Q.filter(t=>t>=5).length)===3&&+(r.P[3]===4)+ +(r.Q[3]===4)===1);
 if(sel.length!==183)throw Error("wrong one-contact two-plus-three sector size");
 const out=[["two band",certifyTwoBands()]],sums=[0,0,0,0,0];
 for(const [i,r] of sel){
  const [n,d,c,h]=coverOne(i,r,58),v=[i,n,d,c,h];
  if(h){v.push(poolOne(i,r));sums[4]++;}
  out.push(v);sums[0]+=n;sums[1]=Math.max(sums[1],d);sums[2]+=c;sums[3]+=h;
 }
 out.push(["totals",sel.length,...sums]);return out;
}
const expected=[["two band",[28,[4,13,1,0]]],[173,165,10,0,0],[188,301,11,0,0],[232,95,8,0,0],[261,97,8,0,0],[272,65,7,0,0],[288,91,9,0,0],[290,105,9,0,0],[291,155,11,0,0],[300,89,7,0,0],[315,121,9,0,0],[317,179,10,0,0],[318,341,12,0,0],[324,631,13,0,0],[333,89,8,0,0],[334,197,11,0,0],[335,633,12,0,0],[337,837,15,0,0],[459,97,8,0,0],[460,95,8,0,0],[482,255,10,0,0],[483,315,11,0,0],[529,61,7,0,0],[559,59,7,0,0],[571,59,7,0,0],[587,77,7,0,0],[588,97,8,0,0],[589,91,7,0,0],[591,95,8,0,0],[592,149,10,0,0],[602,89,8,0,0],[617,91,7,0,0],[630,131,9,0,0],[632,247,10,0,0],[634,179,10,0,0],[635,341,12,0,0],[640,227,10,0,0],[641,345,12,0,0],[643,683,14,0,0],[651,623,12,0,0],[655,735,14,0,0],[677,63,7,0,0],[691,61,7,0,0],[699,257,11,0,0],[702,609,15,0,0],[705,3683,33,21,0],[717,885,13,0,0],[748,2535,17,0,0],[805,85,8,0,0],[835,95,8,0,0],[859,89,8,0,0],[873,65,7,0,0],[887,147,10,0,0],[888,247,11,0,0],[890,323,12,0,0],[891,333,13,0,0],[892,329,11,0,0],[893,367,13,0,0],[902,209,10,0,0],[929,81,7,0,0],[941,159,10,0,0],[942,155,10,0,0],[943,221,11,0,0],[945,281,12,0,0],[946,493,12,0,0],[947,297,11,0,0],[948,463,12,0,0],[955,347,11,0,0],[971,171,10,0,0],[972,231,11,0,0],[973,267,11,0,0],[974,271,11,0,0],[976,301,12,0,0],[977,559,13,0,0],[978,683,14,0,0],[981,373,11,0,0],[982,321,11,0,0],[984,275,13,0,0],[991,433,13,0,0],[1029,97,8,0,0],[1050,97,8,0,0],[1064,229,11,0,0],[1079,217,10,0,0],[1091,317,11,0,0],[1092,323,12,0,0],[1093,1177,17,0,0],[1094,353,13,0,0],[1095,213,10,0,0],[1098,355,13,0,0],[1110,855,11,0,0],[1132,405,11,0,0],[1147,373,11,0,0],[1157,159,10,0,0],[1159,257,11,0,0],[1160,281,12,0,0],[1161,1125,15,0,0],[1162,445,12,0,0],[1163,373,11,0,0],[1166,481,12,0,0],[1175,535,11,0,0],[1188,899,13,0,0],[1204,979,13,0,0],[1205,183,10,0,0],[1206,597,13,0,0],[1207,221,11,0,0],[1209,269,11,0,0],[1211,1455,17,0,0],[1212,531,13,0,0],[1215,541,13,0,0],[1221,505,12,0,0],[1234,555,13,0,0],[1235,415,13,0,0],[1236,273,11,0,0],[1237,263,11,0,0],[1240,379,13,0,0],[1296,103,8,0,0],[1302,231,11,0,0],[1306,425,11,0,0],[1315,2285,18,0,0],[1317,251,13,0,0],[1318,1055,15,0,0],[1322,407,11,0,0],[1326,399,11,0,0],[1333,1387,16,0,0],[1335,503,15,0,0],[1336,1053,15,0,0],[1342,2071,17,0,0],[1344,301,11,0,0],[1349,977,13,0,0],[1350,597,13,0,0],[1351,1477,17,0,0],[1354,1799,16,0,0],[1356,629,14,0,0],[1357,789,15,0,0],[1362,1495,14,0,0],[1386,799,12,0,0],[1400,785,12,0,0],[1416,839,13,0,0],[1431,221,10,0,0],[1432,373,11,0,0],[1435,1147,14,0,0],[1436,391,12,0,0],[1437,391,12,0,0],[1443,441,11,0,0],[1457,189,10,0,0],[1458,181,10,0,0],[1459,237,11,0,0],[1462,961,13,0,0],[1463,359,11,0,0],[1464,357,11,0,0],[1471,223,9,0,0],[1488,323,11,0,0],[1489,311,11,0,0],[1490,209,9,0,0],[1491,203,9,0,0],[1495,353,12,0,0],[1526,789,13,0,0],[1545,3279,17,0,0],[1558,2001,17,0,0],[1562,449,11,0,0],[1569,595,15,0,0],[1570,3083,18,0,0],[1571,3231,50,0,12,[460,0,[],0]],[1572,1097,14,0,0],[1575,233,9,0,0],[1583,307,13,0,0],[1584,1365,14,0,0],[1585,487,13,0,0],[1586,437,12,0,0],[1589,1405,13,0,0],[1597,2655,17,0,0],[1598,559,11,0,0],[1600,327,12,0,0],[1601,509,13,0,0],[1602,727,17,0,0],[1629,9023,51,0,22,[412,0,[],0]],[1636,9035,50,0,19,[492,12,[6,6],2]],[1639,1859,15,0,0],[1643,9405,50,0,8,[388,0,[],0]],[1647,435,13,0,0],[1648,513,13,0,0],[1652,1933,15,0,0],[1653,375,13,0,0],[1665,1061,23,0,0],["totals",183,127529,51,21,61,4]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
