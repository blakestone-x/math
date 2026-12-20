"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>{if(a<0n)a=-a;for(;b;)[a,b]=[b,a%b];return a;};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return[a/g,b/g];};
const A=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const N=a=>[-a[0],a[1]], S=(a,b)=>A(a,N(b));
const M=(a,b)=>R(a[0]*b[0],a[1]*b[1]), D=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
const P=(a,j)=>R(a[0]**BigInt(j),a[1]**BigInt(j));
const cmp=(a,b)=>a[0]*b[1]-b[0]*a[1];
const zero=R(0),one=R(1),two=R(2),grid=10n**24n;
function atanhScaled(x){
 const [a,b]=D(S(x,one),A(x,one));let u=a,v=b,lo=0n;const n=70;
 for(let j=0;j<n;j++){lo+=2n*grid*u/(v*BigInt(2*j+1));u*=a*a;v*=b*b;}
 assert(2n*grid*u*b*b<v*BigInt(2*n+1)*(b*b-a*a));
 return [lo,lo+BigInt(n)+1n];
}
const log2=atanhScaled(two),logCache=new Map();
function log(x){
 const key=x.join("/");if(logCache.has(key))return logCache.get(key);
 assert(cmp(x,zero)>0n);let z=x,j=0;
 while(cmp(z,one)<0n){z=M(z,two);j--;}
 while(cmp(z,two)>0n){z=D(z,two);j++;}
 const [l,h]=atanhScaled(z),k=BigInt(j);
 const out=j<0?[R(l+k*log2[1],grid),R(h+k*log2[0],grid)]:[R(l+k*log2[0],grid),R(h+k*log2[1],grid)];
 logCache.set(key,out);return out;
}
const wlog=(w,x)=>M(w,log(x)[cmp(w,zero)<0n?1:0]);
const sum=(...a)=>a.reduce(A,zero);
const rows=[[55,445,5,349,415,424],[60,464,6,415,440,444],[66,485,6,440,460,465],[72,503,7,460,480,484]];
let pairs=0,intervals=0;
for(const [pn,mn,last,lo,hi,floor] of rows){
 const p=R(pn,100),mu=R(mn,1000),m=R(floor,1000),ell=A(p,R(1,150)),q=S(one,p);
 const a=d=>M(P(p,d),S(R(d),M(R(d-1),p)));
 assert(cmp(S(p,a(last+1)),mu)>0n);
 function f(d,e){
  if(d>last)return D(mu,R(d));
  const fail=e>last?D(mu,p):S(one,P(p,e-1));
  return S(D(S(p,P(p,d+1)),R(d)),M(M(q,P(p,d)),P(fail,d-1)));
 }
 for(let d=5;d<=last;d++)for(let e=d;e<=last+1;e++){
  assert(cmp(A(f(d,e),f(e,d)),M(mu,A(R(1,d),R(1,e))))>0n);pairs++;
 }
 assert(cmp(M(R(600),P(S(mu,m),2)),M(p,q))>=0n);
 assert(cmp(M(two,R(lo,1000)),ell)>0n && cmp(m,R(hi,1000))>0n);
 assert(cmp(D(ell,S(ell,R(hi,1000))),R(4))<0n);
 for(let j=lo;j<hi;j++){
  const x=R(j,1000),y=R(j+1,1000),x2=S(one,M(two,x)),x1=S(one,x),my=S(m,y),ex=S(ell,x);
  const lb=sum(wlog(x2,x2),wlog(M(R(-2),x1),x1),wlog(N(y),D(y,m)),wlog(N(my),D(my,m)),wlog(x,D(x,ell)),wlog(ex,D(ex,ell)));
  assert(cmp(lb,R(1,50))>0n,"rational log interval "+j);intervals++;
 }
}
const p=R(72,100),mu=R(503,1000);
for(const r of [R(12,25),R(1,2)])assert(cmp(M(mu,S(mu,r)),M(P(p,2),M(S(one,r),S(one,M(two,r)))))>0n);
function ceilRoot(a){let s=Math.floor(Math.sqrt(a));while(s*s<a)s++;while((s-1)*(s-1)>=a&&s>0)s--;return s;}
let finite=0,coupling=0,bernoulli=0;
for(let n=26;n<150;n++)for(let k=Math.ceil(349*n/1000);2*k<n;k++){
 let hit=0;
 for(const [pn,mn] of rows){
  const B=ceilRoot(25*n*pn*(100-pn)),u=mn*n-B,L=Math.ceil(pn*n/100);
  if(u>=1000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(u-1000*i)*BigInt(n-i);y*=1000n*BigInt(L-i)*BigInt(n-k-1-i);}
   if(x>=y){hit=1;break;}
  }
  if(mn*n>=1000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(mn*n-1000*i);y*=BigInt(10*pn*(n-k-1-i));}
   if(x>=y){hit=2;break;}
  }
 }
 assert(hit,"finite order "+n+","+k);finite++;if(hit===1)coupling++;else bernoulli++;
}
console.log(JSON.stringify({pairs,intervals,finite,coupling,bernoulli,pairedEndpoints:2}));