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
const rows=[[55,445,5,349,415,424,12110,8,[]],[60,464,6,415,440,444,15230,9,[4736,2710]],[66,485,6,440,460,465,14140,9,[6814,4345]],[72,502,7,460,480,483,14649,10,[9002,6105,15707,12476,0,0]]];
let pairs=0,intervals=0;
for(const [pn,mn,last,lo,hi,floor,partnerGuard,cut,transfers] of rows){
 const p=R(pn,100),mu=R(mn,1000),m=R(floor,1000),ell=A(p,R(1,150)),q=S(one,p);
 const a=d=>M(P(p,d),S(R(d),M(R(d-1),p)));
 const U=last+1, s=R(partnerGuard,100000);
 assert(cmp(S(p,a(U)),mu)>0n);
 const mark=d=>S(one,D(mu,S(p,a(d))));
 for(let e=U;e<cut;e++)assert(cmp(A(mark(e),M(S(one,mark(e)),P(p,e-2))),s)>0n);
 assert(cmp(mark(cut),s)>0n);
 const shift=new Map();let z=0;
 for(let d=5;d<=last;d++)for(let e=d+1;e<=last;e++)for(let t=0;t<=1;t++){
  const v=R(transfers[z++],1000000);shift.set([d,e,t].join(),v);shift.set([e,d,t].join(),N(v));
 }
 function* choices(types,k,start=0,base=[]){
  if(!k){yield base;return;}for(let j=start;j<types.length;j++)yield* choices(types,k-1,j,base.concat(types[j]));
 }
 const single=Array.from({length:U-4},(_,j)=>[j+5]), pair=single.flatMap(([d],i)=>single.slice(i).map(([e])=>[d,e]));
 for(let d=5;d<=last;d++)for(let h=0;h<=d;h+=2){
  for(const J of choices(pair,h/2))for(const K of choices(single,d-h)){
   const edges=J.concat(K), failures=edges.map((e,i)=>e===U?D(mu,p):S(one,P(p,e-1-Number(i<h))));
   let F=zero,credit=zero;
   for(let w=0;w<d;w++){
    let prod=one;const mate=w<h?w^1:-1;
    for(let j=0;j<d;j++)if(j!==w)prod=M(prod,j===mate?(edges[j]===U?S(one,s):one):failures[j]);
    F=A(F,prod);credit=A(credit,shift.get([d,edges[w],Number(w<h)].join())??zero);
   }
   const surv=S(S(p,P(p,d+1)),M(M(P(p,d),q),F));
   assert(cmp(A(surv,credit),mu)>0n,JSON.stringify({pn,mn,d,h,edges}));pairs++;
  }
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
const p=R(72,100),mu=R(502,1000);
for(const r of [R(12,25),R(1,2)])assert(cmp(M(mu,S(mu,r)),M(P(p,2),M(S(one,r),S(one,M(two,r)))))>0n);
for(const r of [R(12,25),R(1,2)]) assert(cmp(M(mu,S(mu,r)),M(P(p,2),M(S(one,r),A(S(one,M(two,r)),R(1,1100)))))>0n);
function ceilRoot(a){let s=Math.floor(Math.sqrt(a));while(s*s<a)s++;while((s-1)*(s-1)>=a&&s>0)s--;return s;}
let finite=0,coupling=0,bernoulli=0;
for(let n=6;n<150;n++)for(let k=Math.ceil(349*n/1000);2*k<n;k++){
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

let rootFinite=0,rootCoupling=0,rootBernoulli=0;
for(let n=6;n<1100;n++)for(let k=Math.floor(409*n/1000)+1;2*k<=n;k++){
 let hit=0;
 for(const [pn,mn] of rows){
  const B=ceilRoot(25*n*pn*(100-pn)),u=mn*n-B,L=Math.ceil(pn*n/100);
  if(u>=1000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(u-1000*i)*BigInt(n-i);y*=1000n*BigInt(L-i)*BigInt(n-k-i);}
   if(x>=y){hit=1;break;}
  }
  if(mn*n>=1000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(mn*n-1000*i);y*=BigInt(10*pn*(n-k-i));}
   if(x>=y){hit=2;break;}
  }
 }
 assert(hit,"finite rooted "+n+","+k);rootFinite++;if(hit===1)rootCoupling++;else rootBernoulli++;
}
console.log(JSON.stringify({pairs,intervals,finite,coupling,bernoulli,pairedEndpoints:4,rootFinite,rootCoupling,rootBernoulli}));