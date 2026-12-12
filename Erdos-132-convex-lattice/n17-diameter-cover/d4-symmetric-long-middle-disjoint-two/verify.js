"use strict";
// Standalone outward fixed-point certificate for disjoint two-novel rows.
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

// Closed rational boxes cover the exact domain; no approximate roots are used.
function run(k){
 let list=[[[3n*F/16n,35n*F/100n],[3n*F/16n,7n*F/10n],0]],visited=0,depth=0,count=Array(6).fill(0);
 while(list.length){
  let [a,b,l]=list.pop();visited++;depth=Math.max(depth,l);
  let c=adj(a,b),d=adj(a,c);
  if(b[1]<=a[0]||b[0]>=2n*a[1]||d[1]<=3n*F/4n||21n*d[0]>=22n*F){count[0]++;continue;}
  const A=point(a),B=point(b),C=point(c),D=point(d);
  if(2n*(point(div(d,2n))[1][1]+point(div(a,2n))[1][1])<F){count[1]++;continue;}
  const u=V(A,X),v=V(D,X),w=V(C,X),den=mul(TWO,det(u,v)),en=k===3?mul(TWO,det(u,w)):den,ds=sq(den),es=sq(en),O=scale(X,den),U=scale(X,en);
  const sa=S(A),sb=S(B),sc=S(C),sd=S(D);
  const solve=(r,t,v)=>[sub(mul(r,v[1]),mul(t,u[1])),sub(mul(u[0],t),mul(v[0],r))];
  const P=solve(sub(sa,sb),sub(sa,I),v);
  const Q=solve(sub(I,sd),sub(I,k===1?sb:sc),k===3?w:v);
  if(!valid(sub(norm(V(P,O)),mul(sa,ds)))){count[2]++;continue;}
  if(!valid(sub(norm(V(Q,U)),es))){count[3]++;continue;}
  let f=ds,g=den,PP=P,QQ=Q;
  if(k===3){g=mul(den,en);f=sq(g);PP=scale(P,en);QQ=scale(Q,den);}
  if(!valid(sub(norm(V(PP,QQ)),f))){count[4]++;continue;}
  const L=norm(V(PP,scale(C,g))),R=norm(V(QQ,scale(k===3?D:C,g)));
  if(k===0 ? L[0]>=R[1] : R[0]>=L[1]){count[5]++;continue;}
  if(l>=42||visited>200000)throw Error("unclosed interval "+[k,a,b,l]);
  if(a[1]-a[0]>b[1]-b[0]){
   let s=(a[0]+a[1])/2n;list.push([[a[0],s],b,l+1],[[s,a[1]],b,l+1]);
  }else{
   let s=(b[0]+b[1])/2n;list.push([a,[b[0],s],l+1],[a,[s,b[1]],l+1]);
  }
 }
 console.log("disjoint row",k,"visited/depth",visited,depth);
 console.log("closed leaves: domain, triangle, P old, Q old, unit, novel order:",count.slice(0,6).join(","));
}
for(let k of [0,1,2,3])run(k);
