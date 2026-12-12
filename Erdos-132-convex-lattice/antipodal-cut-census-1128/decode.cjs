'use strict';
const {active,cap,canon,comp}=require('./census.cjs');
const [h,m]=process.argv.slice(2).map(Number);
const S=new Set();
for(let v=m;v<=Math.min(h,2*m);v++){
 for(const U of active(m,v))for(const G of comp(h-v,v)){
  const A=[0];for(let j=0;j<v-1;j++)A.push(A.at(-1)+1+G[j]);
  const E=U.map(([u,v])=>[A[u],A[v]]);
  if(cap(E,h))S.add(canon(E,h));
 }
}
console.log(JSON.stringify([...S].sort()));
