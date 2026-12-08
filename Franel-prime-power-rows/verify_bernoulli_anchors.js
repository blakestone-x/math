"use strict";
// Exact Bernoulli/anchor coefficient tests, including the irregular pair (37,32).
const mod=(a,z)=>(a%z+z)%z;
function pow(b,e,z){let a=1n;for(b=mod(b,z);e;e>>=1n,b=b*b%z)if(e&1n)a=a*b%z;return a;}
function row(n){const b=[1n];for(let k=1;k<=n;k++)b.push(b.at(-1)*BigInt(n-k+1)/BigInt(k));return b;}
let regular=0;const irregular=[];
for(const p of [5n,7n,11n,13n,17n,19n,23n,29n,31n,37n,41n,43n,47n]){
  const bs=[1n],n=Number(p-2n),b=row(n);
  for(let e=1;e<n;e++){
    const c=row(e+1);
    bs.push(mod(-bs.reduce((a,v,i)=>a+v*c[i],0n)*pow(BigInt(e+1),p-2n,p),p));
  }
  for(let e=2;e<=n-1;e+=2){
    const z=p*p,S=b.reduce((a,v)=>(a+pow(v,BigInt(e),z))%z,0n),A=S/p;
    const B=mod(b.reduce((a,v)=>a+pow(v,BigInt(e),p)*((pow(v,p-1n,z)-1n)/p),0n),p);
    if(S%p||A!==mod((1n-BigInt(e))*bs[e],p)||B!==mod((BigInt(e)-1n)*bs[e]*pow(BigInt(e),p-2n,p),p))throw Error([p,e,A,B,bs[e]]);
    if(bs[e])regular++;else irregular.push([Number(p),e]);
  }
}
if(regular!==141||String(irregular)!=="37,32")throw Error("unexpected coverage");
console.log({regular,irregular});
