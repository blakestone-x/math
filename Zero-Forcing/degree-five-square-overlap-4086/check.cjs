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
const rows=[[55,444,5,349,415,424,12110,8,[],[290,396,161]],[60,463,6,415,440,444,15230,9,[4565,2659],[239,318,120]],[66,484,6,440,460,465,14140,9,[6533,4540],[317,384,187]],[72,500,7,460,480,483,14985,10,[8641,6233,15143,12358,0,0],[322,372,192]]];
let pairs=0,intervals=0,sharedCases=0;
for(const [pn,mn,last,lo,hi,floor,partnerGuard,cut,transfers,caps] of rows){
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
   let base=zero,credit=zero;
   const fs=(j,mate)=>j===mate?(edges[j]===U?S(one,s):one):failures[j];
   for(let w=0;w<d;w++){let prod=one;const mate=w<h?w^1:-1;
    for(let j=0;j<d;j++)if(j!==w)prod=M(prod,fs(j,mate));
    base=A(base,prod);credit=A(credit,shift.get([d,edges[w],Number(w<h)].join())??zero);
   }
   let F=base;
   for(let l=0;l<d;l++)for(let r=l+1;r<d;r++)if(edges[l]===U||edges[r]===U||!(l<h&&(l^1)===r)){
    let extra=zero;
    for(let w=0;w<d;w++)if(w!==l&&w!==r){
     const mate=w<h?w^1:-1;
     function diff(j){const t=Number(j<h);if(edges[j]===U)return R(caps[j===mate?2:t],1000);
      if(j===mate)return zero;return P(p,edges[j]-2-t);}
     let prod=M(M(p,q),M(diff(l),diff(r)));
     for(let j=0;j<d;j++)if(j!==w&&j!==l&&j!==r)prod=M(prod,fs(j,mate));
     extra=A(extra,prod);
    }
    const f=A(base,extra);if(cmp(f,F)>0n)F=f;sharedCases++;
   }
   const surv=S(S(p,P(p,d+1)),M(M(P(p,d),q),F));
   assert(cmp(A(surv,credit),mu)>0n,JSON.stringify({pn,mn,d,h,edges}));pairs++;
  }
 }
 const unmark=S(one,mark(U));
 for(let t=0;t<2;t++){
  const u=U-2-t;assert(cmp(M(R(u+1,u),p),one)<=0n);
  assert(cmp(M(unmark,M(R(u),M(q,P(p,u-1)))),R(caps[t],1000))<=0n);
 }
 assert(cmp(M(unmark,P(p,U-3)),R(caps[2],1000))<=0n);
 assert(cmp(M(R(4400),P(S(mu,m),2)),M(p,q))>=0n);
 assert(cmp(M(two,R(lo,1000)),ell)>0n && cmp(m,R(hi,1000))>0n);
 assert(cmp(D(ell,S(ell,R(hi,1000))),R(4))<0n);
 for(let j=lo;j<hi;j++){
  const x=R(j,1000),y=R(j+1,1000),x2=S(one,M(two,x)),x1=S(one,x),my=S(m,y),ex=S(ell,x);
  const lb=sum(wlog(x2,x2),wlog(M(R(-2),x1),x1),wlog(N(y),D(y,m)),wlog(N(my),D(my,m)),wlog(x,D(x,ell)),wlog(ex,D(ex,ell)));
  assert(cmp(lb,R(1,50))>0n,"rational log interval "+j);intervals++;
 }
}
const p=R(72,100),mu=R(1,2), L=R(52,100);
for(const r of [R(48,100),R(481,1000)]){
 const m1=S(mu,r), l1=S(L,r);
 const z=sum(wlog(mu,mu),wlog(N(m1),m1),wlog(N(L),L),wlog(l1,l1),wlog(N(r),p));
 assert(cmp(z,zero)>0n);
}
function ceilRoot(a){let s=Math.floor(Math.sqrt(a));while(s*s<a)s++;while((s-1)*(s-1)>=a&&s>0)s--;return s;}
let hits=[0,0];
for(let n=6;n<1100;n++)for(let k=Math.floor(409*n/1000)+1;2*k<=n;k++){
 let hit=0;
 for(const [pn,mn] of rows){
  const M=mn,B=ceilRoot(25*n*pn*(100-pn)),u=M*n-B,L=Math.ceil(pn*n/100);
  if(u>=1000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(u-1000*i)*BigInt(n-i);y*=1000n*BigInt(L-i)*BigInt(n-k-i);}
   if(x>=y){hit=1;break;}
  }
  if(M*n>=1000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(M*n-1000*i);y*=BigInt(10*pn*(n-k-i));}
   if(x>=y){hit=2;break;}
  }
 }
 assert(hit,"finite rooted "+n+","+k);hits[hit-1]++;
}
console.log(JSON.stringify({pairs,sharedCases,intervals,hits}));