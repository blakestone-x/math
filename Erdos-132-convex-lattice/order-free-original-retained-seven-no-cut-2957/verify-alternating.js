// Bare retained P7 alternating true unit-switch plateaus with two ordinary doubles.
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
function mul(a,b){
 const [l,r]=a,[p,q]=b;
 if(l>=0){
   if(p>=0)return I(down(l,p),up(r,q));
   if(q<=0)return I(down(r,p),up(l,q));
   return I(down(r,p),up(r,q));
 }
 if(r<=0){
   if(p>=0)return I(down(l,q),up(r,p));
   if(q<=0)return I(down(r,q),up(l,p));
   return I(down(l,q),up(l,p));
 }
 if(p>=0)return I(down(l,q),up(r,q));
 if(q<=0)return I(down(r,p),up(l,p));
 return I(Math.min(down(l,q),down(r,p)),Math.max(up(l,p),up(r,q)));
}
function sq(z){if(z[1]<=0)z=I(-z[1],-z[0]);if(z[0]<0)z=I(0,Math.max(z[1],-z[0]));return I(down(z[0],z[0]),up(z[1],z[1]));}
const bad=z=>z[0]>z[1],clip=(a,b)=>I(Math.max(a[0],b[0]),Math.min(a[1],b[1]));
function flrt(a){if(a<=0)return 0;const z=a*S;let t=Math.floor(Math.sqrt(z));if(Number.isSafeInteger(z)){while(t*t>z)t--;while((t+1)*(t+1)<=z)t++;}else{const zz=BigInt(a)*BigInt(S);while(BigInt(t)**2n>zz)t--;while(BigInt(t+1)**2n<=zz)t++;}return t;}
const rt=a=>a[1]<0?null:I(flrt(a[0]),flrt(a[1])+1);
function rat(a,b){if(b[0]<=0)throw "denominator";const inv=I(fd(S*S,b[1]),cd(S*S,b[0]));return mul(a,inv);}
function absv(a){return a[0]>=0?a:a[1]<=0?I(-a[1],-a[0]):I(0,Math.max(-a[0],a[1]));}
const vm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],va=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],vs=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])],vm0=(m,a)=>[mul(m,a[0]),mul(m,a[1])],vmk=(k,a)=>[km(k,a[0]),km(k,a[1])],vsq=(a)=>add(sq(a[0]),sq(a[1]));

assert.equal(process.argv.length,2,"no arguments");
const Dlo=I(fd(16*S,15),cd(16*S,15)),Dhi=I(fd(1194*S,1000),cd(1194*S,1000));
const recipD2=I(fd(1000*1000*S,1194*1194),cd(225*S,256));
const allowedQ=I(fd(S,13),cd(219*S,1000)),half=I(S/2);
const cm=(a,b)=>Number(a[0]>b[1]||b[0]>a[1]); // strictly disjoint


const Unit=[one,zero], conj=x=>[x[0],km(-1,x[1])], HALF=I(S/2);
function params(s){
 const c=rt(sub(one,sq(s)));if(!c)return null;
 return [[c,s],[sub(one,km(2,sq(s))),km(2,mul(s,c))]];
}
function radial(P,j,q,D,c){
 const d=vs(va(P[j-1],P[j+1]),vmk(2,P[j]));return va(P[j],vm0(rat(q,km(2,mul(D,c))),d));
}
function ordinary(P,j,k,D2scale){
 const d=vs(P[k],P[j]),d2=vsq(d);
 if(d2[0]>D2scale[1])return [];
 if(d2[0]<=0)return null;
 const r=rt(sub(rat(D2scale,d2),I(S/4)));if(!r)return [];
 const mid=vm0(HALF,va(P[j],P[k])),v=vm0(r,[km(-1,d[1]),d[0]]);
 return [va(mid,v),vs(mid,v)];
}

const pairKey=(i,j)=>Math.min(i,j)+":"+Math.max(i,j);
function rankCount(pool){
 const A=pool.slice().sort((a,b)=>a[1]-b[1]);let n=0,last=-1;
 for(const t of A)if(t[0]>last){n++;last=t[1];}return n;
}

const ROSTER=[{S:[2,4],odd:false,closing:true},{S:[1,3],odd:true,closing:true},{S:[1,5],odd:true,closing:true},{S:[1,3,5],odd:true,closing:false}];
function solve(V,row){
 const [a,b]=V,aa=params(a),bb=params(b);if(!aa||!bb)return 1;
 const ca=aa[0][0],cb=bb[0][0],ct=clip(sub(mul(ca,cb),mul(a,b)),I(S/2,S));
 if(bad(ct)||(row.odd?a[1]<=b[0]:b[1]<=a[0]))return 1;
 let d=clip(sub(one,km(8,mul(mul(a,b),ct))),recipD2);if(bad(d))return 1;
 const T=vm(vm(vm(aa[0],aa[0]),aa[0]),vm(bb[0],bb[0]));if(T[0][1]<=0)return 1;
 const P=[[zero,zero]],ev=[Unit],rot=[aa[1],bb[1],aa[1],bb[1],aa[1]];
 for(let k=0;k<6;k++){
   P.push(va(P[k],vmk(k%2?-1:1,ev[k])));
   if(k<5)ev.push(vm(ev[k],rot[k]));
 }
 const close=[vsq(vs(P[0],P[6])),vsq(vs(P[1],P[5]))];
 d=clip(d,I(Math.max(close[0][0],close[1][0]),S));if(bad(d))return 1;
 if(row.closing){
   const ints=close.map(x=>clip(x,d)).filter(x=>!bad(x));if(!ints.length)return 1;
   d=I(Math.min(...ints.map(x=>x[0])),Math.max(...ints.map(x=>x[1])));
 }
 if(km(4,sq(a))[0]>=d[1]||km(4,sq(b))[0]>=d[1])return 1;
 const half=row.odd?aa[0]:bb[0],s0=row.odd?a:b;
 const r=rt(sub(d,sq(s0)));if(!r)return 1;
 const q=clip(sub(half[0],r),mul(allowedQ,rt(d)));if(bad(q))return 1;
 const q2=sq(q),pool=[q2,d,one],marked=new Set();
 for(let j=0;j<6;j++)marked.add(pairKey(j,j+1));
 for(let j=0;j<4;j++)marked.add(pairKey(j,j+3));
 for(const j of row.S){
   const u=va(P[j],vm(ev[j-1],vmk(j%2?-1:1,vm0(q,half))));
   const v=radial(P,j,q,one,half[0]),Y=[clip(u[0],v[0]),clip(u[1],v[1])];if(Y.some(bad))return 1;
   for(const t of [j-1,j,j+1])marked.add(pairKey(t,P.length));
   P.push(Y);
 }
 for(let j=1;j<P.length;j++)for(let k=0;k<j;k++){
   if(marked.has(pairKey(j,k)))continue;
   const x=clip(vsq(vs(P[j],P[k])),I(q2[0],d[1]));if(bad(x))return 2;pool.push(x);
 }
 if(rankCount(pool)>=11)return 3;
 const Xs=ordinary(P,0,5,d),Ys=ordinary(P,1,6,d);if(!Xs||!Ys)return 0;
 for(const X of Xs)for(const Y of Ys){
  const Q=P.concat([X,Y]),L=pool.slice();let valid=true;
  for(let j=P.length;j<Q.length&&valid;j++)for(let k=0;k<j;k++){
    const x=clip(vsq(vs(Q[j],Q[k])),I(q2[0],d[1]));if(bad(x)){valid=false;break;}L.push(x);
  }
  if(valid&&rankCount(L)<11)return 0;
 }
 return 3;
}
let all=0;
for(const row of ROSTER){
 let visits=0,deep=0,open=0,stats=[0,0,0,0],boxes=[];
 function walk(V,dep){
   visits++;deep=Math.max(deep,dep);const tag=solve(V,row);stats[tag]++;
   if(tag)return;
   const k=V[0][1]-V[0][0]>=V[1][1]-V[1][0]?0:1,s=V[k];
   if(dep>=50||s[1]-s[0]<=1||visits>=2000000){open++;if(boxes.length<8)boxes.push(V);return;}
   const m=fd(s[0]+s[1],2),L=V.slice(),R=V.slice();L[k]=I(s[0],m);R[k]=I(m,s[1]);walk(L,dep+1);walk(R,dep+1);
 }
 walk([I(0,S/2),I(0,S/2)],0);all+=open;
 console.log(row.S.join(""),"visits",visits,"depth",deep,"open",open,stats);
 if(open)console.log(JSON.stringify(boxes.map(V=>V.map(z=>z.map(fn)))));
}
if(all)process.exitCode=1;
})();
