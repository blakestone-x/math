// Retained P7 normal four-selector geometry, no closing mark assumed.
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



const Unit=[one,zero], masks=[[1,2,4,5],[1,3,4,5]];
const pairKey=(i,j)=>Math.min(i,j)+":"+Math.max(i,j);
function params(s){
 const c=rt(sub(one,sq(s)));if(!c)return null;
 return [[c,s],[sub(one,km(2,sq(s))),km(2,mul(s,c))]];
}
function solve(V,mode){
 const D2=V[0],s=V[1],z=V[2],A=params(s),B=params(z);
 if(!A||!B)return 1;
 const c=A[0][0],cb=B[0][0],si2=A[1][1],co2=A[1][0],
       si4=km(2,mul(si2,co2)),co4=sub(one,km(2,sq(si2)));
 const st=add(mul(si4,cb),mul(co4,z)),ct=sub(mul(co4,cb),mul(si4,z));
 if(ct[1]<=0)return 1;
 const caB=sub(mul(c,cb),mul(s,z)),sbA=sub(mul(z,c),mul(cb,s)),
       cbA=add(mul(cb,c),mul(z,s));
 const ur=mode===0?zero:km(2,mul(s,sbA));
 const ui=mode===0?km(4,mul(s,caB)):km(2,sub(add(mul(si2,cb),mul(co2,z)),mul(s,cbA)));
 const den0=add(sq(ur),sq(ui)),den1=add(sq(ur),sq(sub(ui,km(2,st))));
 if(den0[0]>D2[1]||den1[0]>D2[1])return 1;
 let d2=clip(D2,I(Math.max(den0[0],den1[0]),S));if(bad(d2))return 1;
 const s2=sq(s),z2=sq(z);
 if(km(4,s2)[0]>=d2[1]||km(4,z2)[0]>=d2[1])return 1;
 const t=rt(sub(d2,s2));if(!t)return 1;
 const invD=rt(d2),q=clip(sub(c,t),mul(allowedQ,invD));if(bad(q))return 1;
 const q2=sq(q);if(km(4,s2)[1]<q2[0]||km(4,z2)[1]<q2[0])return 1;
 const turns=mode===0?[A[1],A[1],B[1],A[1],A[1]]:[A[1],B[1],A[1],A[1],A[1]];
 let E=Unit,P=[[zero,zero]],EV=[Unit],meta=Array.from({length:7},(_,j)=>({j}));
 for(let k=0;k<6;k++){P.push(va(P[k],vmk(k%2?-1:1,E)));if(k<5){E=vm(E,turns[k]);EV.push(E);}}
 for(const j of masks[mode]){
   const norm=vmk(j%2?-1:1,vm0(q,A[0])),tight=va(P[j],vm(EV[j-1],norm));
   const vec=vs(va(P[j-1],P[j+1]),vmk(2,P[j])),broad=va(P[j],vm0(rat(q,km(2,c)),vec));
   const Y=[clip(tight[0],broad[0]),clip(tight[1],broad[1])];if(Y.some(bad))return 1;
   P.push(Y);meta.push({j,k:j-1,norm});
 }
 const known=new Set();
 for(let j=0;j<6;j++)known.add(pairKey(j,j+1));
 for(const [k,j] of masks[mode].entries())for(const z of [j-1,j,j+1])known.add(pairKey(z,7+k));
 const frames=EV.map((_,j)=>{const v=[];v[j]=Unit;for(let k=j+1;k<6;k++)v[k]=vm(v[k-1],turns[k-1]);return v;});
 const all=[q2,d2,one];
 for(let j=1;j<P.length;j++)for(let k=0;k<j;k++){
   if(known.has(pairKey(j,k)))continue;
   const A=meta[j],B=meta[k],c=Math.min(A.j,B.j,A.k??6,B.k??6);
   let v=[zero,zero];
   for(let i=Math.min(A.j,B.j);i<Math.max(A.j,B.j);i++)v=va(v,vmk((A.j>=B.j?1:-1)*(i%2?-1:1),frames[c][i]));
   if(A.norm)v=va(v,vm(frames[c][A.k],A.norm));
   if(B.norm)v=vs(v,vm(frames[c][B.k],B.norm));
   const z=clip(clip(vsq(v),vsq(vs(P[j],P[k]))),I(q2[0],d2[1]));
   if(bad(z))return 2;
   all.push(z);
 }
 all.sort((a,b)=>a[1]-b[1]);let count=0,last=-1;
 for(const x of all)if(x[0]>last){count++;last=x[1];}
 return count>=11?3:0;
}
let residual=0;
for(let mode=0;mode<2;mode++){
 let depth=0,vis=0,cnt=[0,0,0,0],open=[],nOpen=0;
 function walk(V,d){
   vis++;depth=Math.max(d,depth);const tag=solve(V,mode);cnt[tag]++;
   if(tag)return;
   const ww=V.map((z,j)=>(z[1]-z[0])*(j===0?1.35:1)),k=ww.indexOf(Math.max(...ww)),s=V[k];
   if(d>=57||s[1]-s[0]<=1||vis>=2300000){if(open.length<8)open.push(V);nOpen++;return;}
   const m=fd(s[0]+s[1],2),L=V.slice(),R=V.slice();L[k]=I(s[0],m);R[k]=I(m,s[1]);walk(L,d+1);walk(R,d+1);
 }
 walk([recipD2,I(0,S/2),I(0,S/2)],0);residual+=nOpen;
 console.log("mode",mode,"visits",vis,"depth",depth,"split/scale/non-D/labels",JSON.stringify(cnt),"open",nOpen);
 if(open.length)console.log(JSON.stringify(open.map(v=>v.map(z=>z.map(fn)))));
}
if(residual)process.exitCode=1;
})();
