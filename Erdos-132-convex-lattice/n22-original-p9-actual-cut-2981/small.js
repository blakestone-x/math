// Bare P9, six actual selected seams, all six original marks, actual cut.
// No common minimum or equal seam shifts is assumed.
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
const LO=fd(10673*S,10000),HI=cd(109*S,100),UP=S/2;
let vt=0,md=0,open=[],os=0;
const ALO=fd(32*S,1000), MLO=fd(149*S,1000);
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

function check(D,x,omit){
 x=safeA(x,D);if(bad(x))return 1;
 const y=ph(x,D);if(bad(y))return 1;
 const raw=[x,y,x,y,x,y,x],D2=sq(D);
 const q=[], ro=[];
 for(const x of raw){
  const c=ac(x),h=rt(sub(one,mul(D2,sq(x))));if(!h)return 1;
  const u=clip(sub(mul(D,c),h),[fd(S,13),cd(103*S,1000)]);
  if(bad(u))return 1;q.push(u);ro.push([sub(one,km(2,sq(x))),km(2,mul(x,c))]);
 }
 let vec=[one,zero],P=[[zero,zero]];
 for(let i=0;i<8;i++){
  P.push(va(P[i],vmk(i%2?-1:1,vm0(D,vec))));
  if(i<7)vec=vm(vec,ro[i]);
 }
 const cg=rat(sub(I(3*S),D2),km(2,D)),lim=sub(one,km(2,sq(cg)));
 if(vec[0][1]<lim[0]||vec[1][1]<0)return 1;
 const lo=[],sel=[];
 for(let i=1;i<=7;i++)if(i!==omit){
  sel.push(i);
  const v=vs(va(P[i-1],P[i+1]),vmk(2,P[i])),r=rat(q[i-1],km(2,mul(D,ac(raw[i-1]))));
  P.push(va(P[i],vm0(r,v)));lo.push(sq(q[i-1]));
 }
 for(let i=0;i<P.length;i++)for(let j=0;j<i;j++){
  if(i<9&&(i-j===1||i-j===3))continue;
  if(i>=9){const t=sel[i-9];if(j===t-1||j===t||j===t+1)continue;}
  const L=vsq(vs(P[i],P[j]));if(L[0]>=S||L[1]<=0)return 2;
  lo.push(clip(L,[1,S]));
 }
 lo.sort((a,b)=>a[1]-b[1]||b[0]-a[0]);let prev=-1,n=0;
 for(const x of lo)if(x[0]>prev){prev=x[1];n++;if(n>8)return 3;}
 return 0;
}
for(const omit of [1,2,3,4]){
let stat=[0,0,0,0],dep=0,opens=[],n=0;
function rec(D,x,d){
 n++;dep=Math.max(dep,d);const r=check(D,x,omit);stat[r]++;if(r)return;
 const w=D[1]-D[0],z=x[1]-x[0];
 if(n>=500000||d>=80||(w<=1&&z<=1)){if(opens.length<5)opens.push([D.map(fn),x.map(fn),d]);return;}
 const useX=z>1&&(w<=1||z>2*w),v=useX?x:D,t=fd(v[0]+v[1],2);
 if(useX){rec(D,I(v[0],t),d+1);rec(D,I(t,v[1]),d+1);}
 else{rec(I(v[0],t),x,d+1);rec(I(t,v[1]),x,d+1);}
}
rec(I(LO,HI),I(ALO,UP),0);
console.log(JSON.stringify({omit,n,dep,stat,opens}));
assert.equal(n,2*stat[0]+1);
assert.equal(opens.length,0);
}
})();
