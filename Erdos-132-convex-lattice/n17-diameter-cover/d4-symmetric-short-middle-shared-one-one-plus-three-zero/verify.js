"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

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
function cover13(i,row){
 const [U,V]=PhaseRoot(false);
 const todo=[[U,V,0]];
 let n=0,d=0,dual=0;
 while(todo.length){
  const [u,v,k]=todo.pop();n++;d=Math.max(d,k);
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(w!==3&&w.length>1)dual++;
  if(k>=44)throw Error("uncovered one-plus-three one-contact cell "+JSON.stringify([i,u.map(String),v.map(String),w===3]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [n,d,dual];
}

function receipt(){
 const rows=check(3).out,N=[5,6,7],all=rows.map((r,i)=>[i,r]).filter(([i,r])=>
   N.filter(t=>r.P.includes(t)&&r.Q.includes(t)).length===1&&
   Math.min(r.P.filter(t=>t>=5).length,r.Q.filter(t=>t>=5).length)===1&&
   Math.max(r.P.filter(t=>t>=5).length,r.Q.filter(t=>t>=5).length)===3);
 const group=[0,0,0];
 for(const [i,r] of all)group[+(r.P[3]===4)+ +(r.Q[3]===4)]++;
 if(group.join()!=="107,90,14")throw Error("wrong one-plus-three contact partition");
 const sel=all.filter(([i,r])=>r.P[3]!==4&&r.Q[3]!==4);
 let n=0,d=0,c=0;
 const out=[["all one-plus-three by contact count",group]];
 for(const [i,r] of sel){
  const e=cover13(i,r);out.push([i,...e]);n+=e[0];d=Math.max(d,e[1]);c+=e[2];
 }
 out.push(["totals",sel.length,n,d,c]);return out;
}
const expected=[["all one-plus-three by contact count",[107,90,14]],[3,35,5,0],[5,47,6,0],[6,75,8,0],[9,43,6,0],[11,57,6,0],[12,91,8,0],[23,51,6,0],[25,95,8,2],[27,51,6,0],[35,43,6,0],[37,57,6,0],[38,67,7,0],[41,53,6,0],[43,75,7,0],[56,51,6,0],[60,95,8,2],[62,73,7,0],[67,77,7,0],[86,95,8,2],[87,381,11,0],[94,79,7,8],[95,31,5,0],[116,69,7,0],[118,77,7,0],[133,79,7,15],[134,37,5,0],[149,79,7,0],[169,79,7,17],[172,263,9,0],[187,491,11,0],[208,37,5,0],[239,85,8,0],[240,65,7,0],[241,61,7,0],[281,77,7,23],[285,179,9,0],[312,207,9,0],[321,85,7,7],[322,231,9,0],[327,71,7,0],[373,43,5,0],[374,21,5,0],[394,31,5,0],[397,39,5,0],[398,69,7,0],[410,45,5,0],[412,29,5,0],[424,45,5,0],[425,37,5,0],[431,81,7,0],[458,181,9,0],[481,491,11,0],[497,73,7,0],[498,37,5,0],[501,29,5,0],[511,53,6,0],[512,41,5,0],[539,73,7,0],[540,59,7,0],[541,59,7,0],[585,181,9,0],[594,85,7,7],[595,71,7,0],[628,207,9,0],[639,233,9,0],[660,85,7,0],[661,59,7,0],[735,85,7,0],[765,83,7,0],[767,43,6,0],[771,53,6,0],[773,53,6,0],[774,37,5,0],[811,79,7,0],[814,83,7,0],[817,61,7,0],[818,63,7,0],[842,85,7,7],[843,71,7,0],[883,181,9,0],[937,149,9,0],[968,233,9,0],[1001,79,7,0],[1002,83,7,0],[1005,85,7,0],[1006,63,7,0],[1086,177,9,0],[1153,149,9,0],[1191,383,9,0],[1195,157,7,0],[1282,79,7,0],[1283,83,7,0],[1285,85,7,0],[1286,83,7,0],[1311,869,13,0],[1337,703,13,93],[1403,475,11,0],[1405,235,9,0],[1419,253,9,0],[1421,383,9,0],[1426,125,7,0],[1529,1113,14,0],[1530,475,11,0],[1532,727,11,0],[1548,703,13,93],[1621,343,11,0],[1622,1329,13,0],["totals",107,17049,14,276]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
