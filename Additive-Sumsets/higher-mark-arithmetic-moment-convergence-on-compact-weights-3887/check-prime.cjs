"use strict";
// Checks the exact congruence/circuit step, not the moment asymptotic.
const req=(x,m)=>{if(!x)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const mod=(a,b)=>(a%b+b)%b;
const primes=[11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,79,83,89,97];
let seed=177091,tests=0,zero=0,mixed=0;
const rnd=n=>{seed=(1664525*Math.imul(seed,1)+1013904223)>>>0;return seed%n;};
for(const b of primes)for(let d=3;d<=Math.min(8,b-1);d++)for(let rep=0;rep<250;rep++){
 let vals=new Set();while(vals.size<d) vals.add(1+rnd(b-1));
 const h=1+rnd(b-1);
 let pairs=[...vals].map(a=>[mod(h*a,b),a>b/2?a-b:a]).sort((x,y)=>x[0]-y[0]);
 pairs=[[0,0],...pairs,[b,0]];const k=d+2;
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let l=j+1;l<k;l++){
   const [p,a]=pairs[i],[q,c]=pairs[j],[r,f]=pairs[l];const det=(q-p)*(f-a)-(r-p)*(c-a);
   req(det%b===0,"divisibility");tests++;
   if(det)continue;zero++;
   const raw=[c-f,f-a,a-c],g=raw.reduce(gcd,0);req(g>0,"nonzero circuit");
   const u=raw.map(x=>x/g);req(u.every(x=>x!==0),"no missing singleton");
   req(u[0]+u[1]+u[2]===0&&u[0]*p+u[1]*q+u[2]*r===0&&u[0]*a+u[1]*c+u[2]*f===0,"short circuit");
   for(let singleton=0;singleton<3;singleton++){
      const sign=u[singleton]>0?1:-1;
      const ep=u.map((x,t)=>t===singleton?0:1+Math.abs(x));
      const v=ep.map((x,t)=>x+sign*u[t]);req(v.every(x=>x>0),"mixed sign bridge");mixed++;
   }
 }
}
console.log({tests,collinear:zero,mixed});
