// Exact integer diagnostics for cyclic orbit interactions and bipartite potentials.
"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):a;
const mod=(a,n)=>((a%n)+n)%n;
const arr=n=>Array(n).fill(0);
function assert(ok,msg){if(!ok)throw Error(msg);}
let pairChecks=0, orbitChecks=0, generatorChecks=0, graphChecks=0, failedCycles=0;
for(let e1=1;e1<=12;e1++)for(let e2=1;e2<=12;e2++){
 for(let g=1;g<=Math.min(e1,e2);g++)if(e1%g===0&&e2%g===0){
  const ell=e1*e2/g;
  for(let s1=0;s1<g;s1++)if(gcd(s1,g)===1)
  for(let s2=0;s2<g;s2++)if(gcd(s2,g)===1){
   const labels=Array.from({length:g},()=>[]);
   for(let a=0;a<e1;a++)for(let b=0;b<e2;b++)labels[mod(s2*b-s1*a,g)].push([a,b]);
   assert(labels.every(z=>z.length===ell),"orbit size");
   pairChecks+=e1*e2;
   for(let r=0;r<g;r++){
    for(let ea of [-1,1])for(let eb of [-1,1]){
     const row=arr(g),col=arr(g),pt=arr(g);
     const label=(a,b)=>mod(s2*b-s1*a,g);
     for(let [a,b] of labels[r]){
      row[label(a,b)]++;row[label(a+ea,b)]--;
      col[label(a,b)]++;col[label(a,b+eb)]--;
      pt[label(a,b)]++;pt[label(a+ea,b)]--;pt[label(a,b+eb)]--;pt[label(a+ea,b+eb)]++;
     }
     const A=mod(-ea*s1,g),B=mod(eb*s2,g);
     const x=arr(g),y=arr(g),p=arr(g);
     x[r]++;x[mod(r+A,g)]--;y[r]++;y[mod(r+B,g)]--;
     p[r]++;p[mod(r+A,g)]--;p[mod(r+B,g)]--;p[mod(r+A+B,g)]++;
     for(let j=0;j<g;j++)assert(row[j]===ell*x[j]&&col[j]===ell*y[j]&&pt[j]===ell*p[j],"arithmetic translation");
     assert(mod(p.reduce((z,v,j)=>z+j*v,0),g)===0,"point moment zero");
     orbitChecks++;
     if(g>1){
      const k=Array.from({length:g},(_,i)=>i).find(i=>mod(A*i,g)===1);
      const l=Array.from({length:g},(_,i)=>i).find(i=>mod(B*i,g)===1);
      const z=arr(g);
      for(let i=0;i<k;i++)for(let j=0;j<l;j++)for(let q=0;q<g;q++)z[mod(q+i*A+j*B,g)]+=p[q];
      const target=arr(g);target[r]++;target[mod(r+1,g)]-=2;target[mod(r+2,g)]++;
      assert(z.every((v,q)=>v===target[q]),"augmentation square identity");
      generatorChecks++;
     }
    }
   }
  }
 }
}
// All labelings on a 3-edge tree and 4-edge square.
for(let g=1;g<=9;g++)
for(let a=0;a<g;a++)for(let b=0;b<g;b++)for(let c=0;c<g;c++)for(let d=0;d<g;d++){
 const rp=0,cq=a,cr=b,rs=mod(c-a,g);
 assert(mod(rp+cq,g)===a&&mod(rp+cr,g)===b&&mod(rs+cq,g)===c,"tree reconstruction");
 const good=mod(a-b-c+d,g)===0;
 assert((mod(rs+cr,g)===d)===good,"fundamental cycle");
 graphChecks++;
 if(!good)failedCycles++;
}
console.log({pairChecks,orbitChecks,generatorChecks,graphChecks,failedCycles});
