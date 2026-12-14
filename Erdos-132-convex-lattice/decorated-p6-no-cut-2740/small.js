// Fully marked one-omission P6 with all six junctions, no cut, n=21.
// This exceptional checker does not assume equal seam displacements or common minimum.
"use strict";
const assert = require("node:assert/strict");
(function(){
const S=1<<23, I=(l,r=l)=>[l,r], fn=a=>a/S, one=I(S), zero=I(0);
const safe=x=>{assert(Number.isSafeInteger(x));return x;};
function fd(a,b){safe(a);safe(b);assert(b>0);let q=Math.floor(a/b);while((q+1)*b<=a)q++;while(q*b>a)q--;return safe(q);}
const cd=(a,b)=>-fd(-a,b);
const add=(a,b)=>I(a[0]+b[0],a[1]+b[1]),sub=(a,b)=>I(a[0]-b[1],a[1]-b[0]);
const km=(k,a)=>k>=0?I(k*a[0],k*a[1]):I(k*a[1],k*a[0]),kd=(a,k)=>I(fd(a[0],k),cd(a[1],k));
const down=(a,b)=>{safe(a);safe(b);const z=a*b;if(Number.isSafeInteger(z))return Math.floor(z/S);return safe(Number((BigInt(a)*BigInt(b))>>23n));};
const up=(a,b)=>-down(-a,b);
function mul(a,b){const ls=[down(a[0],b[0]),down(a[0],b[1]),down(a[1],b[0]),down(a[1],b[1])];const us=[up(a[0],b[0]),up(a[0],b[1]),up(a[1],b[0]),up(a[1],b[1])];return I(Math.min(...ls),Math.max(...us));}
function sq(z){if(z[1]<=0)z=I(-z[1],-z[0]);if(z[0]<0)z=I(0,Math.max(z[1],-z[0]));return I(down(z[0],z[0]),up(z[1],z[1]));}
const bad=z=>z[0]>z[1],clip=(a,b)=>I(Math.max(a[0],b[0]),Math.min(a[1],b[1]));
function flrt(a){if(a<=0)return 0;const z=a*S;let t=Math.floor(Math.sqrt(z));if(Number.isSafeInteger(z)){while(t*t>z)t--;while((t+1)*(t+1)<=z)t++;}else{const zz=BigInt(a)*BigInt(S);while(BigInt(t)**2n>zz)t--;while(BigInt(t+1)**2n<=zz)t++;}return t;}
const rt=a=>a[1]<0?null:I(flrt(a[0]),flrt(a[1])+1);
function rat(a,b){if(b[0]<=0)throw "denominator";const inv=I(fd(S*S,b[1]),cd(S*S,b[0]));return mul(a,inv);}
function absv(a){return a[0]>=0?a:a[1]<=0?I(-a[1],-a[0]):I(0,Math.max(-a[0],a[1]));}
const vm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],va=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],vs=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])],vm0=(m,a)=>[mul(m,a[0]),mul(m,a[1])],vmk=(k,a)=>[km(k,a[0]),km(k,a[1])],vsq=(a)=>add(sq(a[0]),sq(a[1]));
const LO=fd(10673*S,10000),HI=cd(12605*S,10000),UP=S/2;
let vt=0,md=0,open=[],os=0;
const ALO=fd(15*S,10000), MLO=fd(149*S,1000);
const safeA=(x,D)=>x?clip(x,[ALO,rat(one,km(2,D))[1]]):I(1,0);
const ac=x=>rt(sub(one,sq(x)));
const ap=(a,b)=>add(mul(a,ac(b)),mul(b,ac(a)));
const am=(a,b)=>sub(mul(a,ac(b)),mul(b,ac(a)));
function ph(a,D){
  a=safeA(a,D);if(bad(a))return I(1,0);
  const D2=sq(D),kk=rat(sub(D2,one),km(8,mul(D2,a))), B=sub(sub(one,sq(a)),km(2,mul(kk,a))),dis=rt(sub(sq(B),km(4,sq(kk))));
  if(!dis)return I(1,0);
  const den=add(B,dis);
  if(den[1]<=0)return I(1,0);
  if(den[0]<=0)return [ALO,rat(one,km(2,D))[1]];
  return safeA(rt(rat(km(2,sq(kk)),den)),D);
}

const MIN=fd(S,256),QM=fd(S,13), QH=cd(292*S,1000);
const key=(i,j)=>Math.min(i,j)+":"+Math.max(i,j);
function chart(D,a,b,sp){
 a=safeA(a,D);b=safeA(b,D);if(bad(a)||bad(b))return 1;
 let c=ph(b,D),d=I(0);
 if(bad(c))return 1;
 if(sp===0){
   const den=sub(one,km(2,add(sq(b),sq(c))));
   const N=clip(km(2,sub(mul(c,ac(c)),mul(b,ac(b)))),[0,S]);
   if(bad(N))return 1;
   if(den[0]>0){const W=rt(add(sq(N),sq(den)));if(!W||W[0]<=0)return 0;a=safeA(rat(N,W),D);if(bad(a))return 1;}
 }else{
   if(a[1]<=b[0])return 1;
   a=clip(a,[b[0],UP]);b=clip(b,[ALO,a[1]]);
   if(bad(a)||bad(b))return 1;
   c=ph(b,D);d=ph(a,D);if(bad(c)||bad(d))return 1;
   const db=safeA(ap(d,b),D);if(bad(db))return 1;
   const f=sub(am(ap(a,d),c),km(2,mul(am(a,b),ac(ap(db,c)))));
   if(f[0]>0||f[1]<0)return 1;
 }
 const raw=sp===0?[a,b,c,b,c]:[a,d,b,c,b];
 if(raw.some(bad))return 1;
 const ret=sp===0?[safeA(ap(a,b),D),c,b,c]:[a,safeA(ap(d,b),D),c,b];
 if(ret.some(bad))return 1;
 const D2=sq(D), p=sub(D2,one), q=[];
 const rz=x=>[sub(one,km(2,sq(x))),km(2,mul(x,ac(x)))];
 for(const t of ret){
   const r=rt(sub(one,mul(D2,sq(t))));if(!r)return 1;
   const z=clip(sub(mul(D,ac(t)),r),[QM,QH]);if(bad(z))return 1;q.push(z);
 }
 // Even without cuts, the two ordinary legs are at most one.
 let vec=[one,zero],P=[[zero,zero]],leaf;
 for(let i=0;i<5;i++){
   P.push(va(P[i],vmk(i%2?-1:1,vm0(D,vec))));
   if(i===sp)leaf=va(P[i+1],vmk(i%2?1:-1,vm0(D,vm(vec,rz(raw[sp])))));
   if(i<4)vec=vm(vec,rz(ret[i]));
 }
 const cp=rat(one,D), end=sub(one,km(2,sq(cp)));
 if(vec[0][1]<end[0]||vec[1][1]<0)return 1;
 P.push(leaf);
 const C=[];for(let i=0;i<5;i++){C.push(i%2?[i+1,i]:[i,i+1]);if(i===sp)C.push(i%2?[i+1,6]:[6,i+1]);}
 const dia=new Set(C.map(x=>key(...x))), units=new Set(["0:4","1:5"]);
 for(let i=0;i<4;i++){
  const A=C[i],B=C[i+1],H=C[i+2];
  if(A[0]!==B[0]&&B[1]!==H[1])units.add(key(A[0],H[1]));
  if(A[1]!==B[1]&&B[0]!==H[0])units.add(key(A[1],H[0]));
 }
 assert.equal(units.size,5);
 for(const k of units){
   const [i,j]=k.split(":").map(Number),z=vsq(vs(P[i],P[j]));
   if(z[0]>S||z[1]<S)return 2;
 }
 const anchors=[];
 for(let i=1;i<=4;i++){
  const dir=vs(va(P[i-1],P[i+1]),vmk(2,P[i]));
  const h=mul(D,ac(ret[i-1])),u=rat(q[i-1],km(2,h));
  anchors.push({X:va(P[i],vm0(u,dir)),sup:[i-1,i+1],pivot:i,q:q[i-1]});
 }
 const other=[];
 for(const [i,j] of [[0,5],[1,4]]){
  const dir=vs(P[j],P[i]),sqz=clip(vsq(dir),[sq(I(MIN))[0],S]);if(bad(sqz))return 2;
  // The two unit-circle intersections; both signs explicitly covered.
  const ny=rt(sub(rat(one,sqz),I(S/4)));if(!ny)return 2;
  const M=va(P[i],vm0(I(S/2),dir)),V=vm0(ny,[km(-1,dir[1]),dir[0]]);
  other.push([{X:va(M,V),sup:[i,j]},{X:vs(M,V),sup:[i,j]}]);
 }
 for(const A of other[0])for(const B of other[1]){
  const spec=anchors.concat([A,B]), Q=P.concat(spec.map(a=>a.X)), lows=q.map(sq);
  let good=true;
  for(let i=0;i<Q.length&&good;i++)for(let j=0;j<i;j++){
   if(dia.has(key(i,j))||units.has(key(i,j)))continue;
   if(i>=7&&(spec[i-7].sup.includes(j)||spec[i-7].pivot===j))continue;
   const z=vsq(vs(Q[i],Q[j]));if(z[0]>=S||z[1]<sq(I(MIN))[0]){good=false;break;}
   lows.push(clip(z,[sq(I(MIN))[0],S]));
  }
  if(!good)continue;
  lows.sort((a,b)=>a[1]-b[1]||b[0]-a[0]);let prev=-1,count=0;
  for(const z of lows)if(z[0]>prev){prev=z[1];count++;}
  if(count<=8)return 0;
 }
 return 3;
}
const cap=1000000;
for(let p=0;p<2;p++){
 let n=0,max=0,blocked=0,stat=[0,0,0,0],samples=[];
 function f(D,a,b,d){
  n++;max=Math.max(max,d);const c=chart(D,a,b,p);stat[c]++;if(c)return;
  const w=[(D[1]-D[0])*2,p===0?0:a[1]-a[0],b[1]-b[0]],k=w.indexOf(Math.max(...w));
  if(n>=cap||d>=80||w[k]<=1){blocked++;if(samples.length<4)samples.push([D.map(fn),a.map(fn),b.map(fn)]);return;}
  const V=[D,a,b],I0=V[k],m=fd(I0[0]+I0[1],2),L=V.slice(),R=V.slice();L[k]=I(I0[0],m);R[k]=I(m,I0[1]);
  f(...L,d+1);f(...R,d+1);
 }
 f(I(LO,HI),I(ALO,UP),I(ALO,UP),0);
 console.log(JSON.stringify({p,n,max,blocked,stat,samples}));
 assert.equal(n,stat.reduce((a,b)=>a+b,0));
 assert.equal(n,2*(stat[0]-blocked)+1);
 assert.equal(blocked,0);
}
})();
