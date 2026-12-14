// Bare retained P7: saturated four true switches and two true closing marks.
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


function radial(P,j,q,D,c){const d=vs(va(P[j-1],P[j+1]),vmk(2,P[j]));return va(P[j],vm0(rat(q,km(2,mul(D,c))),d));}

const Unit=[one,zero],HALF=I(S/2),z=[zero,zero];
const range=I(fd(500*S,597),cd(15*S,16));
function ordinary(P,j,k,d){
 const v=vs(P[k],P[j]),s=vsq(v);
 if(s[0]>d[1])return [];
 if(s[0]<=0)return null;
 const a=rt(sub(rat(d,s),I(S/4)));if(!a)return [];
 const m=vm0(HALF,va(P[j],P[k])),o=vm0(a,[km(-1,v[1]),v[0]]);
 return [va(m,o),vs(m,o)];
}
function rankCount(pool){
 const A=pool.slice().sort((a,b)=>a[1]-b[1]);let n=0,last=-1;
 for(const t of A)if(t[0]>last){n++;last=t[1];}return n;
}
function solve(s,count){
const d=sq(s),sc=rat(sub(one,d),km(2,s)),cc=rt(sub(one,sq(sc))),ct=rt(sub(one,d));
if(!cc||!ct)return 1;
const c2=[sub(one,km(2,sq(sc))),km(2,mul(cc,sc))],negc=[cc,km(-1,sc)];
const a2=vm([ct,s],vm(negc,vm(negc,negc))),ca2=clip(a2[0],I(S/2,S)),sa2=clip(a2[1],I(0,S));
if(bad(ca2)||bad(sa2))return 1;
const sa=rt(kd(sub(one,ca2),2)),ca=rt(kd(add(one,ca2),2));
if(!sa||!ca)return 1;
if(sa[1]<=sc[0]||km(4,sq(sa))[0]>=d[1])return 1;
if(bad(clip(km(4,mul(sa,sub(mul(ca,cc),mul(sa,sc)))),s)))return 1;
const q1=rt(sub(d,sq(sa)));if(!q1)return 1;
const q=clip(sub(ca,q1),mul(allowedQ,s));if(bad(q))return 1;
const q2=sq(q);
const P=[z],turn=[c2,a2,c2,a2,c2];
let E=Unit;
for(let k=0;k<6;k++){
 P.push(va(P[k],vmk(k%2?-1:1,E)));
 if(k<5)E=vm(E,turn[k]);
}
const units=[[0,6],[1,5],...[0,1,2,3].map(k=>[k,k+3])];
for(const [j,k] of units)if(bad(clip(vsq(vs(P[j],P[k])),d)))return 1;

const selected=count===1?[2]:[2,4];
const pool=[q2,d,one],key=(j,k)=>10*j+k,known=new Set(units.map(([j,k])=>key(j,k)));
for(let k=0;k<6;k++)known.add(key(k,k+1));
for(const j of selected){
 for(const k of [j-1,j,j+1])known.add(key(k,P.length));
 P.push(radial(P,j,q,one,ca));
}
for(let k=1;k<P.length;k++)for(let j=0;j<k;j++){
 if(known.has(key(j,k)))continue;
 const t=clip(vsq(vs(P[j],P[k])),I(q2[0],d[1]));if(bad(t))return 2;pool.push(t);
}
if(rankCount(pool)>=11)return 3;
if(count===2)return 0;
const a0=ordinary(P,0,5,d),a1=ordinary(P,1,6,d);
if(!a0||!a1)return 0;
for(const X of a0)for(const Y of a1){
 const Q=P.concat([X,Y]),L=pool.slice();let valid=true;
 for(let k=P.length;k<Q.length&&valid;k++)for(let j=0;j<k;j++){
  const t=clip(vsq(vs(Q[j],Q[k])),I(q2[0],d[1]));if(bad(t)){valid=false;break;}L.push(t);
 }
 if(valid&&rankCount(L)<11)return 0;
}
return 3;
}
let rest=0;
for(const count of [1,2]){
 let visits=0,dep=0,open=0,stats=[0,0,0,0];
 function walk(s,k){
  visits++;dep=Math.max(dep,k);const t=solve(s,count);stats[t]++;
  if(t)return;
  if(k>=34||visits>=1000000||s[1]-s[0]<=1){open++;return;}
  const m=fd(s[0]+s[1],2);walk(I(s[0],m),k+1);walk(I(m,s[1]),k+1);
 }
 walk(range,0);rest+=open;console.log("saturated selectors",count,"visits",visits,"depth",dep,"open",open,stats);
}
if(rest)process.exitCode=1;
})();
