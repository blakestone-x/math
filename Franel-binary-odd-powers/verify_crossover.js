"use strict";
// Exact modular finite checks for the proof in crossover.md; no dependencies.
function powmod(b,e,z) {
  let a=1n;
  for (b%=z;e;e>>=1n,b=b*b%z) if(e&1n) a=a*b%z;
  return a;
}
const v2=x=>x===0n ? null : (x&-x).toString(2).length-1;
let checks=0;
for(let q=5;q<=10;q++) {
  const n=(1<<q)-1,c=n-3*q+3,row=[1n];
  for(let k=1;k<=n;k++) row.push(row.at(-1)*BigInt(n-k+1)/BigInt(k));
  function sum(m,u,p) {
    const z=1n<<BigInt(p),r=1n+(BigInt(u)<<BigInt(m));
    return row.reduce((a,b)=>(a+powmod(b,r,z))%z,0n);
  }
  for(const m of new Set([1,2,3*q-5,c-1,c+1,c+9])) for(const u of [1,3,7]) {
    const v=Math.min(n,3*q+m-3);
    if(v2(sum(m,u,v+1))!==v) throw Error("off crossover: "+[q,m,u,v]);
    checks++;
  }
  let root=0n;
  for(let j=1;j<=12;j++) if(sum(c,root,n+j)!==0n) root+=1n<<BigInt(j-1);
  if(sum(c,root,n+12)!==0n) throw Error("root lift: "+q);
  for(const u of [1,3,5,7,17,53]) {
    const v=v2(BigInt(u)-root);
    if(v===null||v>=12||v2(sum(c,u,n+v+1))!==n+v) throw Error("crossover: "+[q,u,v]);
    checks++;
  }
  console.log({q,c,rootMod4096:Number(root),exampleValuation:v2(sum(c,1,n+12))});
}
if(checks!==144) throw Error("unexpected check count: "+checks);
console.log(checks+" exact modular checks passed");
