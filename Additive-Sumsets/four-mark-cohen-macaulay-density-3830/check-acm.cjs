"use strict";
// Run: node check-acm.cjs
function run(){
 const gcd=(a,b)=>b?gcd(b,a%b):a;
 let total=0,acm=0,chart=0,verifiedStrict=0,records=0;
 function test(a,b,d) {
  if(gcd(gcd(a,b),d)!==1)return;
  total++;
  const L=Array.from({length:d},()=>[]);
  // An interior path of length >=d repeats a residue and is dominated.
  for(let i=0;i<d;i++)for(let j=0;i+j<d;j++) {
   const ell=a*i+b*j, u=(d-a)*i+(d-b)*j; L[ell%d].push([ell,u]);
  }
  let isACM=true;
  for(const P of L){
   P.sort(([x,y],[u,v])=>x-u||y-v);
   let n=0,best=Infinity;
   for(const [,u] of P)if(u<best){best=u;n++;}
   if(n!==1)isACM=false;
   records+=n;
  }
  if(isACM)acm++;
  function axis(first,second){
   for(let X=1;X<=d;X++){
    const Y=[];
    for(let z=1;z<X;z++)if((first*X-second*z)%d===0)Y.push(z);
    if(Y.length)return Y.length===1?[X,Y[0]]:null;
   }
   return null;
  }
  const f=axis(a,b),g=axis(b,a);
  if(!f||!g)return;
  const [l,y]=f,[h,u]=g;
  if(y>=h||u>=l||l*h-y*u!==d)return;
  chart++;
  const P=a*l-b*y,Q=(d-b)*h-(d-a)*u;
  if(!P||!Q)return; // Charts on zero-cost walls are not asserted strict.
  const criterion=P>0&&Q>0;
  if(criterion!==isACM)throw Error(JSON.stringify({a,b,d,l,y,h,u,P,Q,isACM}));
  verifiedStrict++;
 }
 const sampled=[];
 for(let d=3;d<=44;d++){
  const prev=[total,acm];
  for(let b=2;b<d;b++)for(let a=1;a<b;a++)test(a,b,d);
  if([23,31,37,43,44].includes(d))sampled.push([d,acm-prev[1],total-prev[0]]);
 }
 return {total,acm,chart,verifiedStrict,records,sampled};
}
console.log(run());
