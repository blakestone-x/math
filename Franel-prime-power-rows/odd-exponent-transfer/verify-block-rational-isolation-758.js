"use strict";
const ck=(x,s)=>{if(!x)throw Error(s);};
function isPrime(n){for(let i=2;i*i<=n;i++)if(n%i===0)return false;return n>=2;}
const vfac=(n,p)=>{let s=0;while(n){n=Math.floor(n/p);s+=n;}return s;};
let blocks=0,entries=0,cases=0,missing=0;
for(const p of [5,7,11,13,17,19,23,29,31])
for(let q=1;q<=3;q++){
 const P=p**q,U=P/p;
 for(let a=3;a<p;a++){
  let l=Math.floor(a*P/(a+1))+1;while(l<P&&!isPrime(l))l++;
  if(l>=P||l*l<=a*P-1){missing++;continue;}
  ck(l>a*U-1&&l>a-1&&(p-1)%l!==0,"prime range");cases++;
  const d=P-l;
  for(let b=0;b<a;b++){
   let alt=0;
   for(let k=0;k<P;k++){
    const t=b*P+k,n=a*P-1,v=vfac(n,l)-vfac(t,l)-vfac(n-t,l);
    const expected=Number(k>=(a-b)*d&&k<l-b*d);
    ck(v===expected,"wrong interval");
    if(v)alt+=k%2?-1:1;
    entries++;
   }
   ck(alt===1,"unexpected interval sign");blocks++;
  }
 }
}
console.log(JSON.stringify({cases,blocks,entries,missing}));
