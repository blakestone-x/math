// Exact two retained P7 four-selector both-closing plateau modes.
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
function solve(s,mode){
 const x=sq(s),c=rt(sub(one,x));
 if(!c)return 1;
 const si2=km(2,mul(s,c)),co2=sub(one,km(2,x));
 const si4=km(2,mul(si2,co2)),co4=sub(one,km(2,sq(si2)));
 const Bx=mode===0?add(sub(one,km(4,x)),km(8,sq(x))):mul(add(one,km(4,x)),co2);
 const By=mode===0?km(8,mul(mul(s,x),c)):mul(sub(one,km(4,x)),si2);
 const rho=rt(add(sq(Bx),sq(By)));if(!rho||rho[0]<=0)return 0;
 const cb=rat(Bx,rho),sb=rat(By,rho);
 if(sb[0]>=half[1])return 1;
 const st=add(mul(si4,cb),mul(co4,sb)),ct=sub(mul(co4,cb),mul(si4,sb));
 if(ct[1]<=0)return 1;
 const caB=sub(mul(c,cb),mul(s,sb)),sbA=sub(mul(sb,c),mul(cb,s));
 const den=mode===0?sq(km(4,mul(s,caB))):add(sq(st),km(4,mul(x,sq(sbA))));
 const rrD=clip(den,recipD2);if(bad(rrD))return 1;
 const D=clip(rt(rat(one,rrD)),I(Dlo[0],Dhi[1]));if(bad(D))return 1;
 const ll=mul(sq(D),x);if(ll[0]>=S/4)return 1;
 const t=rt(sub(one,clip(ll,I(0,S/4))));if(!t)return 1;
 const q=clip(sub(mul(D,c),t),allowedQ);if(bad(q))return 1;
 const rotA=[co2,si2],rotB=[sub(one,km(2,sq(sb))),km(2,mul(sb,cb))];
 const turns=mode===0?[rotA,rotA,rotB,rotA,rotA]:[rotA,rotB,rotA,rotA,rotA];
 let E=[one,zero],P=[[zero,zero]];
 for(let k=0;k<6;k++){P.push(va(P[k],vmk(k%2?-1:1,vm0(D,E))));if(k<5)E=vm(E,turns[k]);}
 const fact=rat(q,km(2,mul(D,c))),ss=mode===0?[1,2,4,5]:[1,3,4,5];
 for(const j of ss){
   const h=vs(va(P[j-1],P[j+1]),vmk(2,P[j]));
   P.push(va(P[j],vm0(fact,h)));
 }
 const fam=[];
 for(let j=0;j<P.length;j++)for(let k=0;k<j;k++){
   const z=vsq(vs(P[j],P[k]));
   if((j>=7||j-k>1)&&z[0]>S)return 2; // actual nondiameter original chord
   fam.push(z);
 }
 fam.sort((a,b)=>a[1]-b[1]);let label=0,last=-1;
 for(const t of fam)if(t[0]>last){label++;last=t[1];}
 return label>=11?3:0;
}
let residual=0;
for(let mode=0;mode<2;mode++){
 let depth=0,vis=0,cnt=[0,0,0,0],open=[];
 function walk(s,d){
   vis++;depth=Math.max(d,depth);const tag=solve(s,mode);cnt[tag]++;
   if(tag)return;
   if(d>=32||s[1]-s[0]<=1){open.push(s);return;}
   const m=fd(s[0]+s[1],2);walk(I(s[0],m),d+1);walk(I(m,s[1]),d+1);
 }
 walk(I(0,S/2),0);residual+=open.length;
 console.log("mode",mode,"visits",vis,"depth",depth,"split/scale/non-D/labels",JSON.stringify(cnt),"open",open.length);
 if(open.length)console.log(open.slice(0,5).map(z=>z.map(fn)));
}
if(residual)process.exitCode=1;
})();
