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
const rows=[[55,4450,5,349,415,424],[60,4640,5,415,440,444],[66,4850,5,440,460,465],[72,5020,5,460,480,483]];
let intervals=0;
for(const [pn,mn,last,lo,hi,floor] of rows){
 const p=R(pn,100),mu=R(mn,10000),m=R(floor,1000),ell=A(p,R(1,150)),q=S(one,p);
 assert(cmp(M(R(600),P(S(mu,m),2)),M(p,q))>=0n);
 assert(cmp(M(two,R(lo,1000)),ell)>0n && cmp(m,R(hi,1000))>0n);
 assert(cmp(D(ell,S(ell,R(hi,1000))),R(4))<0n);
 for(let j=lo;j<hi;j++){
  const x=R(j,1000),y=R(j+1,1000),x2=S(one,M(two,x)),x1=S(one,x),my=S(m,y),ex=S(ell,x);
  const lb=sum(wlog(x2,x2),wlog(M(R(-2),x1),x1),wlog(N(y),D(y,m)),wlog(N(my),D(my,m)),wlog(x,D(x,ell)),wlog(ex,D(ex,ell)));
  assert(cmp(lb,R(1,50))>0n,"rational log interval "+j);intervals++;
 }
}
const muHigh=R(502,1000),pHigh=R(72,100);
for(const r of [R(12,25),R(1,2)])assert(cmp(M(muHigh,S(muHigh,r)),M(P(pHigh,2),M(S(one,r),A(S(one,M(two,r)),R(1,1100)))))>0n);
const Nmax=600,Ca=[[1n]];for(let n=1;n<Nmax;n++){const a=Ca[n]=[1n];for(let k=1;k<=n;k++)a[k]=(Ca[n-1][k]??0n)+Ca[n-1][k-1];}
const C=(n,k)=>n>=0&&k>=0&&k<=n?Ca[n][k]:0n;
let initial=0,deletion=0,coupling=0,bernoulli=0;
for(let n=6;n<Nmax;n++)for(let k=1;1000*k<=409*n;k++){
 const path=C(n-k,k),all=C(n,k),den=6n*C(n,6);
 if(all-5n*BigInt(n-1)*C(n-6,k-5)>=path){initial++;continue;}
 let ok=false;for(let l=k;l<n;l++){const num=5n*C(l,5)*BigInt(n-l)+6n*C(l,6),T=BigInt(l-k+1)*den;
 if((T-BigInt(n)*num)*all>=T*C(l,k)*path){deletion++;ok=true;break;}}
 assert(ok,"finite low "+n+","+k);
}
function ceilRoot(a){let s=Math.floor(Math.sqrt(a));while(s*s<a)s++;while((s-1)*(s-1)>=a&&s>0)s--;return s;}
for(let n=6;n<1100;n++)for(let k=Math.floor(409*n/1000)+1;2*k<=n;k++){
 let hit=0;
 for(const [pn,mn] of rows){
  const B=ceilRoot(2500*n*pn*(100-pn)),u=mn*n-B,L=Math.ceil(pn*n/100);
  if(u>=10000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(u-10000*i)*BigInt(n-i);y*=10000n*BigInt(L-i)*BigInt(n-k-i);}
   if(x>=y){hit=1;break;}
  }
  if(mn*n>=10000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(mn*n-10000*i);y*=BigInt(100*pn*(n-k-i));}
   if(x>=y){hit=2;break;}
  }
 }
 assert(hit,"finite high "+n+","+k);if(hit===1)coupling++;else bernoulli++;
}
console.log(JSON.stringify({intervals,initial,deletion,coupling,bernoulli}));