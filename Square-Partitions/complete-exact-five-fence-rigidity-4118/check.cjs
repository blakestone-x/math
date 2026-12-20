"use strict";
// All numbers in interval arithmetic below are integers, with fixed denominator Q.
const Q=2n**220n;
const bn=x=>BigInt(x);
const floor=(x,y)=>x>=0n?x/y:-((-x+y-1n)/y), ceil=(x,y)=>-floor(-x,y);
const I=(n,d=1)=>[floor(bn(n)*Q,bn(d)),ceil(bn(n)*Q,bn(d))], Z=I(0),ONE=I(1);
const imin=(a,b)=>a<b?a:b, imax=(a,b)=>a>b?a:b;
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=a=>[-a[1],-a[0]], sub=(a,b)=>add(a,neg(b));
function md(x,n){n=bn(n);return [floor(x[0],n),ceil(x[1],n)];}
function mul(a,b){
 const t=a[0]*b[0],u=a[0]*b[1],v=a[1]*b[0],w=a[1]*b[1];
 return [floor(imin(imin(t,u),imin(v,w)),Q),ceil(imax(imax(t,u),imax(v,w)),Q)];
}
function inv(a){if(a[1]<0n)return neg(inv(neg(a)));if(a[0]<=0n)throw Error("nonpositive interval denominator");return [floor(Q*Q,a[1]),ceil(Q*Q,a[0])];}
const div=(a,b)=>mul(a,inv(b));
const absUp=a=>imax(-a[0],a[1]), absLow=a=>imax(0n,imax(a[0],-a[1]));
const point=x=>[x,x], upper=a=>point(a[1]), absU=a=>point(absUp(a));
function atan(n){
 let x=Z,p=bn(n);
 for(let i=0;i<60;i++){const f=I(1,bn(2*i+1)*p);x=add(x,i%2?neg(f):f);p*=bn(n)*bn(n);}
 return add(x,[0n,I(1,121n*p)[1]]);
}
const Pi=sub(mul(I(16),atan(5)),mul(I(4),atan(239)));
function sc(x){
 let S=Z,C=Z,s=x,c=ONE,b=mul(x,x);
 for(let k=0;k<48;k++){
  S=add(S,s);C=add(C,c);s=neg(md(mul(s,b),(2*k+2)*(2*k+3)));c=neg(md(mul(c,b),(2*k+1)*(2*k+2)));
 }
 // Pi<22/7, so x<7 and consecutive Taylor term absolute ratios
 // in the two tails are <1. Each pointwise remainder is at most
 // the first omitted absolute term by the alternating-series estimate.
 return [add(S,[-absUp(s),absUp(s)]),add(C,[-absUp(c),absUp(c)])];
}
function cache(f){const m=new Map();return x=>{if(!m.has(x))m.set(x,f(x));return m.get(x);};}

const Z1=I(1,2),U=mul(I(2,5),Pi),P2=md(Pi,2),sq=x=>mul(x,x);
const val=x=>Number(x[0]+x[1])/Number(2n*Q);
const abs=x=>imax(-x[0],x[1]);
const cap=(x,n,d)=>abs(x)<I(n,d)[0];
const lo=(x,n,d)=>x[0]>I(n,d)[1], hi=(x,n,d)=>x[1]<I(n,d)[0];
const disk=(x,r)=>add(x,[-r[1],r[1]]);
const one24=I(1,24);
function sinc0(x,xSC){
 // The removable quotients needed by F are handled by their Taylor series
 // when the argument is close to zero; the remainder terms decrease.
 if(!cap(x,1,20)){
  const [s,c]=xSC||sc(x),a=div(s,x);
  return [a,div(sub(c,a),x)];
 }
 let h=ONE, dh=Z, b=sq(x),p=ONE,q=neg(md(x,3));
 for(let k=1;k<=30;k++){
  p=neg(md(mul(p,b),(2*k)*(2*k+1))); h=add(h,p);
  dh=add(dh,q); q=neg(md(mul(q,b),(2*k)*(2*k+3)));
 }
 p=neg(md(mul(p,b),62*63));
 return [disk(h,point(abs(p))),disk(dh,point(abs(q)))];
}
const oneSix=I(1,6);
function gone(x,xSC){
 if(!cap(x,1,20)){
  const [s,c]=xSC||sc(x),a=div(sub(ONE,c),x);return [a,div(sub(s,a),x)];
 }
 let h=Z,dh=Z,b=sq(x),p=md(x,2),q=Z1;
 for(let k=1;k<=30;k++){
  h=add(h,p);dh=add(dh,q);
  p=neg(md(mul(p,b),(2*k+1)*(2*k+2)));
  q=neg(md(mul(q,b),(2*k-1)*(2*k+2)));
 }
 return [disk(h,point(abs(p))),disk(dh,point(abs(q)))];
}
function fc(r,s,der=false){
 const x=sub(Pi,r),c=sub(add(r,s),P2),b=md(sub(Pi,s),2),d=add(r,md(s,2));
 const [g,gd]=gone(x),[hc,hcp]=sinc0(c),[hb,hbp]=sinc0(b),[sd,cd]=sc(d);
 const f=add(sub(g,md(hc,2)),mul(hb,cd));
 if(!der)return f;
 return [f,sub(sub(neg(gd),md(hcp,2)),mul(hb,sd)),neg(md(add(add(hcp,mul(hbp,cd)),mul(hb,sd)),2))];
}
function checkBranches(){
 // Global uniqueness on the allowed triangular domain. Every cell side is 1/24.
 // |F_rr| and |F_rs| are both <2 on the real plane.
 for(let i=0;i<76;i++)for(let j=0;j<31;j++){
  const r=I(2*i+1,48),s=I(2*j+1,48);
  if(sub(add(r,s),md(Pi,2))[1]<I(-1,24)[0]||sub(add(r,s),Pi)[0]>I(1,24)[1])continue;
  if(!hi(fc(r,s,true)[1],-1,12))throw Error("global F_r guard at "+i+","+j);
 }
 // F=0 lies within r in [1.71-.37s,1.74-.37s] for all s in [0,1.26].
 for(let j=0;j<646;j++){
  const s=I(2*j+1,1024),r0=sub(I(171,100),mul(I(37,100),s)),r1=add(r0,I(3,100));
  // Along either anchor the derivative of F has absolute value <4.
  if(!lo(fc(r0,s),4,1024)||!hi(fc(r1,s),-4,1024))throw Error("root bracket guard at "+j);
 }
 for(let j=0;j<162;j++){
  const s=I(2*j+1,256),r=sub(I(1725,1000),mul(I(37,100),s));
  const [,fr,fs]=fc(r,s,true);
  // From cell center to any branch point: |delta r|+|delta s| <= .015+1.37/256.
  // Each derivative error is at most twice this, less than .041.
  if(!lo(fr,-909,1000)||!hi(fr,-691,1000)||!cap(fs,339,1000))throw Error("branch gradient at "+j+" "+[val(fr),val(fs)]);
 }
 const [,fr,fs]=fc(U,U,true);
 if(!hi(fr,-78,100)||!cap(fs,33,100))throw Error("near equal gradient guard");
}
function td(u,der=true){
 const w=sub(Pi,u),[s,c]=sc(w),[zsin,zcos]=sc(md(w,2)),ws=sq(w),hsinc=div(zsin,md(w,2));
 const aa=div(sub(ONE,c),ws),dd=div(sub(w,s),mul(ws,w)),zz=div(aa,dd);
 const hs=div(s,w),bb=div(mul(I(2),sub(zcos,hsinc)),ws),hh=div(bb,hsinc);
 const t=[sub(ONE,zz),div(hs,dd),mul(zz,hh),sub(zz,ONE)];
 if(!der)return [t,s,mul(w,aa)];
 const ap=div(sub(hs,mul(I(2),aa)),w),dp=div(sub(aa,mul(I(3),dd)),w);
 const zp=div(sub(ap,mul(zz,dp)),dd),sp=div(sub(c,hs),w),mp=div(sub(zcos,hsinc),w);
 const bp=div(sub(neg(add(zsin,mul(I(2),mp))),mul(mul(I(2),bb),w)),ws);
 const hp=div(sub(bp,mul(hh,mp)),hsinc);
 return [t,[zp,neg(div(sub(sp,mul(t[1],dp)),dd)),neg(add(mul(zp,hh),mul(zz,hp))),neg(zp)]];
}
function mat(a,b){return [add(mul(a[0],b[0]),mul(a[1],b[2])),add(mul(a[0],b[1]),mul(a[1],b[3])),add(mul(a[2],b[0]),mul(a[3],b[2])),add(mul(a[2],b[1]),mul(a[3],b[3]))];}
function mv(a,b){return [add(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[2],b[0]),mul(a[3],b[1]))];}
function trace(a){return add(a[0],a[3]);}
function jstar(r,s){
 const [A,Ap]=td(r),[B,Bp]=td(s),[C,ts,tA]=td(mul(I(2),sub(Pi,add(r,s))),false);
 const v=mv(B,[ts,tA]),w=mv(A,v),X=trace([B,C,B,Ap,A].reduce(mat)),Y=trace([C,Bp,B].reduce(mat));
 return mul(I(2),add(mul(sub(v[0],w[0]),X),mul(sub(ts,v[0]),Y)));
}
function approxF(r,s){
 const p=Math.PI,a=p-r,b=(p-s)/2,c=r+s-p/2,d=r+s/2;
 const sinc=x=>Math.abs(x)<1e-8?1:Math.sin(x)/x;
 return (1-Math.cos(a))/a-.5*sinc(c)+sinc(b)*Math.cos(d);
}
function root(s){
 const sp=val(s);
 let l=1.7-.37*sp,h=1.75-.37*sp;
 for(let j=0;j<48;j++){const m=(l+h)/2;if(approxF(m,sp)>0)l=m;else h=m;}
 const x=I(Math.round((l+h)*5e13),1e14);
 let R=disk(x,I(1,100000000));
 if(!lo(fc(point(R[0]),s),0,1)||!hi(fc(point(R[1]),s),0,1))throw Error("not bracketed "+sp);
 for(let j=0;j<4;j++){
  const r=point((R[0]+R[1])/2n),[f,d]=fc(r,s,true), fg=disk(d,point(2n*(R[1]-R[0]))), g=sub(r,div(f,fg));
  R=[imax(R[0],g[0]),imin(R[1],g[1])];
  if(R[0]>R[1])throw Error("Newton shrank to empty");
 }
 return R;
}
function normalized(s){
 const r=root(s),d=sub(U,s),d2=sq(d),d5=mul(d,mul(d2,d2));
 return neg(div(jstar(r,s),d5));
}

const N=56;
const cosTable=Array.from({length:4*N},(_,m)=>{
 if(m>=2*N)m-=4*N;
 return sc(mul(Pi,I(m,2*N)))[1];
});
function cheb(j){
 const center=I(2*j+1,400), h=I(1,400), vv=[];
 for(let i=0;i<N;i++)vv.push(normalized(add(center,mul(h,cosTable[2*i+1]))));
 let a0=md(vv.reduce(add,Z),N),acc=0n;
 for(let k=1;k<N;k++){
  const ak=md(vv.reduce((A,f,i)=>add(A,mul(f,cosTable[((2*i+1)*k)%(4*N)])),Z),N/2);
  acc+=abs(ak);
 }
 const lower=a0[0]-acc-I(10n**26n,4n**bn(N))[1];
 if(lower<=I(18,1000)[1])throw Error("Cheby sign guard at "+j);
 return lower;
}
function checker(first=0,last=252){
 checkBranches();
 let best=Q;
 for(let j=first;j<last;j++)best=imin(best,cheb(j));
 console.log({first,last,N,minimumLower:Number(best)/Number(Q)});
}
checker();
