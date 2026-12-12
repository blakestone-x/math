"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E})",{console:{log(){}}});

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
  const i=known[0], j=known.at(-1), U=plus(ref[i],ref[j]), V=minus(ref[j],ref[i]);
  const uu=sqrt(dot(U,U)), vv=sqrt(dot(V,V));
  if(abs(sub(knownPal[L[i]],knownPal[L[j]]))[0]>times(vv,2)[1])return 0;
  if(uu[0]<=0n||vv[0]<=0n)return 3;
  const uuInv=div(K(1),uu),vvInv=div(K(1),vv);
  const M=vscale(U,uuInv),N=vscale(V,vvInv);
  const t=div(sub(knownPal[L[i]],knownPal[L[j]]),times(vv,2));
  const h=sqrt(sub(knownPal[L[i]],sq(sub(t,dot(ref[i],N)))));
  if(!h)return 0;
  const p=plus(vscale(M,sub(dot(ref[i],M),h)),vscale(N,t));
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
 const qknown=Q0.map((t,i)=>measured[t]?i:-1).filter(i=>i>=0);
 let qs;
 if(qknown.join()==="1,2"){
  // The transfer centers approach one another here. Use the known old
  // inner-anchor radius and the unit circle around P; the anchor lies
  // at an offset at least a from P's first ray, giving a nonzero gap.
  const k=Q0.findIndex(t=>t<5), F=ref[3-k], W=minus(P.p,F), m=ds(P.p,F);
  if(m[0]<=0n)return 3;
  const near=div(sub(add(measured[Q0[k]],m),K(1)),times(m,2)),
        h=sqrt(sub(div(measured[Q0[k]],m),sq(near)));
  if(!h)return 0;
  const H=plus(F,vscale(W,near)), J=vscale([neg(W[1]),W[0]],h);
  qs=[plus(H,J),minus(H,J)].map(X=>{
   const p=[X[0],neg(X[1])],lp=ref.map(A=>ds(p,A));
   if(p[0][1]<=0n||p[1][0]>=0n||area(ref[0],p)[0]>=0n||
      lp.some((r,i)=>r[0]>S||measured[Q0[i]]&&!meets(r,measured[Q0[i]])||i&&r[1]<=lp[i-1][0]))return null;
   return {p,lp};
  }).filter(Boolean);
 }else{
  const Q=rec(Q0,measured);
  if(!Q)return 0;if(Q===3)return 3;
  qs=[Q];
 }
 const pp=P.p;
 function accept(Q){
 const qq=[Q.p[0],neg(Q.p[1])];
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
 const out=qs.map(accept).filter(Boolean);return out.length?out:0;
}

const H1568=band(20325834n,3578818n,5n);
const B1568=[465448,500000].map(x=>shrink(ratI(x,1000000),E));
function checkPool1568(row){
 const W=d4reduce(row,...H1568);
 if(!W||W===3)throw Error("missing nominal one-plus-three rectangle");
 const out=[];const low=ratI(1,1000);
 if(B1568.reduce((s,a)=>s+(a[1]-a[0])**2n,0n)>=S*S/1000n)throw Error("wide candidate box");
 for(const w of W){
  const {pal,z,pp,qq}=w, ref=[[K(0),K(0)],...z.ref,pp,qq];
  if(pal.some(v=>v[0]<=low[1]))throw Error("tiny measured square in compact box");
  let n=0,k=0;
  for(let i=1;i<=4;i++)for(let j=i+1;j<=4;j++){
   const l=bis(ref[i],ref[j]);
   for(const a of pal)for(const b of pal)for(const p of lc([l[0],add(l[1],sub(a,b))],ref[i],a)){
    n++;
    if(ref.some(R=>{const r=ds(p,R);return r[0]>S||pal.every(v=>!meets(v,r));}))continue;
    if(!p.every((x,i)=>inside(x,B1568[i])))throw Error("uncovered extra point "+JSON.stringify(p.map(num)));
    k++;
   }
  }
  out.push([n,k]);
 }
 return [out,1];
}
function cover13(i,row){
 const [U,V]=PhaseRoot(false);
 const todo=[[U,V,0]];
 let n=0,d=0,h=0,dual=0;
 while(todo.length){
  const [u,v,k]=todo.pop();n++;d=Math.max(d,k);
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(w!==3&&w.length>1)dual++;
  if(i===1568&&inside(u,H1568[0])&&inside(v,H1568[1])){h++;continue;}
  if(k>=56)throw Error("uncovered one-plus-three one-contact cell "+JSON.stringify([i,u.map(String),v.map(String),w===3]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [n,d,h,dual];
}

function receipt(){
 const rows=check(3).out,N=[5,6,7];
 const sel=rows.map((r,i)=>[i,r]).filter(([i,r])=>N.filter(t=>r.P.includes(t)&&r.Q.includes(t)).length===1&&
   Math.min(r.P.filter(t=>t>=5).length,r.Q.filter(t=>t>=5).length)===1&&
   Math.max(r.P.filter(t=>t>=5).length,r.Q.filter(t=>t>=5).length)===3&&+(r.P[3]===4)+ +(r.Q[3]===4)===1);
 if(sel.length!==90)throw Error("wrong one-contact one-plus-three sector size");
 const out=[],sums=[0,0,0,0];let M=0;
 for(const [i,r] of sel){
  const a=cover13(i,r),v=[i,...a];
  if(a[2]){v.push(checkPool1568(r));M++;}
  out.push(v);sums[0]+=a[0];sums[1]=Math.max(sums[1],a[1]);sums[2]+=a[2];sums[3]+=a[3];
 }
 out.push(["totals",sel.length,...sums,M]);return out;
}
const expected=[[88,187,9,0,0],[174,135,9,0,0],[189,249,10,0,0],[248,65,7,0,0],[289,107,9,0,0],[292,117,9,0,0],[316,177,9,0,0],[319,263,11,0,0],[323,367,13,0,0],[325,445,13,0,0],[331,249,11,0,0],[332,53,7,0,0],[336,827,15,0,0],[461,91,7,0,0],[484,249,10,0,0],[546,59,7,0,0],[590,91,7,0,0],[593,109,7,0,0],[597,53,7,0,0],[633,177,9,0,0],[636,263,11,0,0],[642,367,13,0,0],[644,445,13,0,0],[647,251,11,0,0],[654,859,15,0,0],[665,61,7,0,0],[700,301,12,0,42],[701,259,11,0,0],[715,359,11,0,0],[719,607,13,0,0],[721,859,15,0,0],[747,471,14,0,42],[822,63,7,0,0],[847,53,7,0,0],[889,249,11,0,0],[894,243,11,0,0],[944,225,11,0,0],[949,273,10,0,0],[975,367,13,0,0],[979,445,13,0,0],[983,543,11,0,0],[985,253,11,0,0],[1009,65,7,0,0],[1090,275,11,0,0],[1096,307,11,0,0],[1097,301,11,0,0],[1158,225,11,0,0],[1164,403,11,0,0],[1165,273,10,0,0],[1193,615,13,0,0],[1208,197,11,0,0],[1213,299,12,0,42],[1214,259,11,0,0],[1238,291,10,0,0],[1239,565,11,0,0],[1241,391,11,0,0],[1288,67,7,0,0],[1316,559,15,0,0],[1334,551,13,0,0],[1338,365,13,0,0],[1353,451,14,0,42],[1358,1307,15,0,37],[1408,489,11,0,0],[1424,533,11,0,0],[1433,621,11,0,0],[1434,229,10,0,0],[1454,471,11,0,0],[1455,363,12,0,0],[1456,165,10,0,0],[1460,455,11,0,0],[1461,171,9,0,0],[1485,267,11,0,0],[1486,335,11,0,0],[1487,597,13,0,0],[1492,199,9,0,0],[1493,285,11,0,0],[1494,421,11,0,0],[1534,513,11,0,0],[1550,333,11,0,0],[1568,2715,49,11,0,[[[484,6]],1]],[1580,693,14,0,0],[1581,753,17,0,0],[1582,695,15,0,0],[1595,513,12,0,0],[1596,1307,15,0,37],[1599,413,11,0,0],[1623,515,11,0,0],[1646,621,14,0,0],[1650,945,15,0,0],[1651,661,12,0,0],["totals",90,35930,49,11,242,1]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
