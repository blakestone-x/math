"use strict";
// Standalone outward fixed-point certificate for the sole asymmetric two-contact m=1 row.
const F=10n**15n, Z=[0n,0n], I=[F,F], TWO=[2n*F,2n*F];
const flo=(n,d)=>n>=0n?n/d:-((-n+d-1n)/d), cei=(n,d)=>-flo(-n,d);
const adj=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=a=>[-a[1],-a[0]], sub=(a,b)=>adj(a,neg(b));
const min=x=>x.reduce((a,b)=>a<b?a:b),max=x=>x.reduce((a,b)=>a>b?a:b);
const mul=(a,b)=>{let t=a.flatMap(x=>b.map(y=>x*y));return [flo(min(t),F),cei(max(t),F)];};
const div=(r,n)=>[flo(r[0],n),cei(r[1],n)];
const sq=x=>{let a=mul(x,x);return x[0]<=0n&&x[1]>=0n?[0n,a[1]]:a;};
const valid=x=>x[0]<=0n&&x[1]>=0n;
const cache=new Map();
function trig(p){
 if(cache.has(p))return cache.get(p);
 const x=[p,p],x2=sq(x);
 let c=I,s=x,tc=I,ts=x,upper;
 for(let k=1n;k<=11n;k++){
   tc=div(mul(tc,x2),(2n*k-1n)*(2n*k));
   ts=div(mul(ts,x2),(2n*k)*(2n*k+1n));
   c=k%2n?sub(c,tc):adj(c,tc);s=k%2n?sub(s,ts):adj(s,ts);
   if(k===10n)upper=[c[1],s[1]];
 }
 const r=[[c[0],upper[0]],[s[0],upper[1]]];
 cache.set(p,r);return r;
}
function point(x){
 const p=trig(x[0]),q=trig(x[1]);
 return [[q[0][0],p[0][1]],[p[1][0],q[1][1]]];
}
const X=[I,Z];
const V=(x,y)=>[sub(x[0],y[0]),sub(x[1],y[1])];
const norm=x=>adj(sq(x[0]),sq(x[1]));
const scale=(x,t)=>[mul(x[0],t),mul(x[1],t)];
const det=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const S=p=>sub(TWO,mul(TWO,p[0]));
function run(){
 let list=[[[3n*F/16n,35n*F/100n],[3n*F/16n,7n*F/10n],0]],visited=0,depth=0,count=Array(6).fill(0);
 while(list.length){
  let [a,b,l]=list.pop();visited++;depth=Math.max(depth,l);
  let c=adj(a,b),d=adj(a,c);
  if(b[1]<=a[0]||b[0]>=2n*a[1]||d[1]<=3n*F/4n||21n*d[0]>=22n*F){count[0]++;continue;}
  const A=point(a),B=point(b),C=point(c),D=point(d);
  if(2n*(point(div(d,2n))[1][1]+point(div(a,2n))[1][1])<F){count[1]++;continue;}
  const u=V(A,X),v=V(D,X),den=mul(TWO,det(u,v)),ds=sq(den),O=scale(X,den);
  const sa=S(A),sb=S(B),sc=S(C),sd=S(D);
  const solve=(r,t)=>[sub(mul(r,v[1]),mul(t,u[1])),sub(mul(u[0],t),mul(v[0],r))];
  const P=solve(sub(sa,sb),sub(sa,I)), Q=solve(sub(I,sd),sub(I,sc));
  if(!valid(sub(norm(V(P,O)),mul(sa,ds)))){count[2]++;continue;}
  if(!valid(sub(norm(V(Q,O)),ds))){count[3]++;continue;}
  if(!valid(sub(norm(V(P,Q)),ds))){count[4]++;continue;}
  const Y=scale(C,den);
  if(!valid(sub(norm(V(P,Y)),norm(V(Q,Y))))){count[5]++;continue;}
  if(l===50||visited>200000)throw Error("unclosed interval "+[a,b,l]);
  if(a[1]-a[0]>b[1]-b[0]){
   let s=(a[0]+a[1])/2n;list.push([[a[0],s],b,l+1],[[s,a[1]],b,l+1]);
  }else{
   let s=(b[0]+b[1])/2n;list.push([a,[b[0],s],l+1],[a,[s,b[1]],l+1]);
  }
 }
 console.log("asymmetric one-novel double-contact: visited/depth",visited,depth);
 console.log("closed leaves: domain, triangle, P old, Q old, unit, same novel:",count.join(","));
}
run();

function runSym(){
 const cap=22n*F/21n+1n, half=[F/2n,F/2n], clip=x=>[x[0],x[1]<cap?x[1]:cap];
 let list=[[[0n,35n*F/100n],[0n,105n*F/100n],0]],visited=0,depth=0,count=Array(3).fill(0);
 while(list.length){
   let [a,b,l]=list.pop();visited++;depth=Math.max(depth,l);
   let c=adj(a,b),d=adj(a,c);
   if(b[1]<=a[0]||d[1]<=F/2n||21n*d[0]>=22n*F){count[0]++;continue;}
   c=clip(c);d=clip(d);
   const ph=point(div(d,2n)),bh=point(div(b,2n));
   const X3=adj(half,ph[1]),X2=adj(half,bh[1]);
   const sc=S(point(c)),sd=S(point(d));
   if(!valid(sub(adj(sc,mul(TWO,ph[1])),I))){count[1]++;continue;}
   const L=sub(bh[0],ph[0]),L2=sq(L),H2=sub(I,sq(X3));
   const rhs=sub(sub(sub(sd,sq(X2)),H2),L2);
   if(rhs[1]<0n||!valid(sub(sq(rhs),mul(TWO,mul(TWO,mul(H2,L2)))))){count[2]++;continue;}
   if(l===50||visited>200000)throw Error("unclosed symmetric interval "+[a,b,l]);
   if(a[1]-a[0]>b[1]-b[0]){
     let t=(a[0]+a[1])/2n;list.push([[a[0],t],b,l+1],[[t,a[1]],b,l+1]);
   }else{
     let t=(b[0]+b[1])/2n;list.push([a,[b[0],t],l+1],[a,[t,b[1]],l+1]);
   }
 }
 console.log("symmetric (C,N,D,U): visited/depth",visited,depth);
 console.log("closed leaves: domain, reflection near, reflection inner:",count.join(","));
}
runSym();
