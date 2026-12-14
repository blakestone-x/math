// Retained P7 two common-minimum selectors, one true omitted mate, all four actual switches, and both actual closing legs and ordinary doubles; non-15 masks only.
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


const masks=[[1,2],[1,3],[1,4],[2,3],[2,4]];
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
function solve(V,ss,sign){
 const bb=[1,2,3,4,5].filter(k=>!ss.includes(k)),ci=bb[2]-1;
 const par=V.map(params);if(par.some(x=>!x))return 1;
 const turn=[1,2,3,4,5].map(k=>ss.includes(k)?0:bb.indexOf(k)+1);
 let E=Unit,J=Unit,P=Unit,Q=[zero,zero];
 for(let k=0;k<5;k++){
   if(turn[k]!==3){E=vm(E,par[turn[k]][1]);J=vm(J,par[turn[k]][0]);}
   if(k<4){const v=vmk(k%2?1:-1,E);if(k<ci)P=va(P,v);else Q=va(Q,v);}
 }
 const HJ=conj(J),Pp=vm(P,HJ),Qp=vm(Q,HJ);
 const A=add(Pp[1],Qp[1]),B=sub(Qp[0],Pp[0]);
 const Bs=km(sign,B),Bb=clip(Bs,I(fd(S,20),Bs[1]));if(bad(Bb))return 1;
 const tg=clip(rat(km(-sign,A),Bb),I(0,S));if(bad(tg))return 1;
 const sc=clip(rat(tg,rt(add(one,sq(tg)))),I(0,S/2));if(bad(sc))return 1;
 par.push(params(sc));if(!par[3])return 0;
 J=vm(J,par[3][0]);if(J[0][1]<=0)return 1;
 E=Unit;const P0=[ [zero,zero] ],EV=[Unit];
 for(let k=0;k<6;k++){
    P0.push(va(P0[k],vmk(k%2?-1:1,E)));
    if(k<5){E=vm(E,par[turn[k]][1]);EV.push(E);}
 }
 const d0=vsq(vs(P0[5],P0[1])),d1=vsq(vs(P0[6],P0[0]));let d2=clip(clip(d0,d1),recipD2);
 if(bad(d2))return 1;

 // There is exactly one actual omitted mate. If it is at fan h+1,
 // true switch k uses that mate precisely for h=k or h=k+1.
 const markD=[];
 for(let k=0;k<4;k++){
   const v=par[turn[k]][0],w=par[turn[k+1]][0];
   const cc=clip(sub(mul(v[0],w[0]),mul(v[1],w[1])),I(S/2,S));
   if(bad(cc))return 1;
   markD.push(clip(vsq(vs(P0[k+3],P0[k])),sub(one,km(8,mul(mul(v[1],w[1]),cc)))));
 }
 let span=null;
 for(let h=0;h<5;h++){
   let u=d2;
   for(let k=0;k<4;k++)if(h!==k&&h!==k+1)u=clip(u,markD[k]);
   if(!bad(u))span=span?I(Math.min(u[0],span[0]),Math.max(u[1],span[1])):u;
 }
 if(!span)return 1;
 d2=span;
 const x=sq(V[0]);
 for(const v of [V[0],V[1],V[2],sc])if(km(4,sq(v))[0]>=d2[1])return 1;
 const t=rt(sub(d2,x));if(!t)return 1;
 const invD=rt(d2);
 const q=clip(sub(par[0][0][0],t),mul(allowedQ,invD));if(bad(q))return 1;
 const q2=sq(q);
 for(const v of [V[0],V[1],V[2],sc])if(km(4,sq(v))[1]<q2[0])return 1;
 const P1=P0.slice(), meta=P0.map((_,j)=>({j}));
 for(const j of ss){
   const norm=vmk(j%2?-1:1,vm0(q,par[0][0]));
   const base=va(P0[j],vm(EV[j-1],norm));
   const compare=radial(P0,j,q,one,par[0][0][0]);
   const Y=[clip(base[0],compare[0]),clip(base[1],compare[1])];if(Y.some(bad))return 1;
   P1.push(Y);meta.push({j,k:j-1,norm});
 }
 const known=new Set([pairKey(0,6),pairKey(1,5)]);
 for(let j=0;j<6;j++)known.add(pairKey(j,j+1));
 for(const [k,j] of ss.entries())for(const y of [j-1,j,j+1])known.add(pairKey(y,7+k));
 const frames=EV.map((_,j)=>{const v=[];v[j]=Unit;for(let k=j+1;k<6;k++)v[k]=vm(v[k-1],par[turn[k-1]][1]);return v;});
 const all=[q2,d2,one];
 for(let j=1;j<P1.length;j++)for(let k=0;k<j;k++){
   if(known.has(pairKey(j,k)))continue;
   const A=meta[j],B=meta[k],c=Math.min(A.j,B.j,A.k??6,B.k??6);
   let v=[zero,zero];
   for(let i=Math.min(A.j,B.j);i<Math.max(A.j,B.j);i++)v=va(v,vmk((A.j>=B.j?1:-1)*(i%2?-1:1),frames[c][i]));
   if(A.norm)v=va(v,vm(frames[c][A.k],A.norm));
   if(B.norm)v=vs(v,vm(frames[c][B.k],B.norm));
   const z=clip(clip(vsq(v),vsq(vs(P1[j],P1[k]))),I(q2[0],d2[1]));
   if(bad(z))return 2;
   all.push(z);
 }
 if(rankCount(all)>=11)return 3;
 const O0=ordinary(P1,0,5,d2),O1=ordinary(P1,1,6,d2);
 if(!O0||!O1)return 0;
 let why=2;
 for(const X of O0)for(const Y of O1){
   const P=P1.concat([X,Y]), fam=all.slice();
   let valid=true;
   for(let j=P1.length;j<P.length&&valid;j++)for(let k=0;k<j;k++){
     const z=clip(vsq(vs(P[j],P[k])),I(q2[0],d2[1]));
     if(bad(z)){valid=false;break;}
     fam.push(z);
   }
   if(!valid)continue;
   if(rankCount(fam)<11)return 0;
   why=3;
 }
 return why;
}
let residual=0;
for(const ss of masks)for(const sign of [-1,1]){
 let depth=0,vis=0,cnt=[0,0,0,0],open=[],nOpen=0;
 function walk(V,d){
   vis++;depth=Math.max(d,depth);const tag=solve(V,ss,sign);cnt[tag]++;
   if(tag)return;
   const ww=V.map(z=>z[1]-z[0]),k=ww.indexOf(Math.max(...ww)),s=V[k];
   if(d>=58||s[1]-s[0]<=1||vis>=2000000){if(open.length<8)open.push(V);nOpen++;return;}
   const m=fd(s[0]+s[1],2),L=V.slice(),R=V.slice();L[k]=I(s[0],m);R[k]=I(m,s[1]);walk(L,d+1);walk(R,d+1);
 }
 walk([I(0,S/2),I(0,S/2),I(0,S/2)],0);residual+=nOpen;
 console.log("mask",ss.join(""),"sign",sign,"visits",vis,"depth",depth,"split/scale/non-D/labels",JSON.stringify(cnt),"open",nOpen);
 if(open.length)console.log(JSON.stringify(open.map(v=>v.map(z=>z.map(fn)))));
}
if(residual)process.exitCode=1;
})();
