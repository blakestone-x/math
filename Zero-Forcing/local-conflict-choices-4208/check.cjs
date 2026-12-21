'use strict';
const assert=require('node:assert/strict');
function verify(h){
 const t=[0,1,2], pairs=t.flatMap(i=>t.slice(i+1).map(j=>[i,j])), edges=[...pairs,...pairs.map(([i,j])=>[h+i,h+j])];
 const w=i=>i<h?2:1, cl=i=>i<h?[i,h+i%3]:[i];
 let sum=0, best=0, num=0;
 for(let mask=0;mask<64;mask++){
  const excluded=new Set(edges.map((e,i)=>e[mask>>i&1]));
  const E=Array.from({length:h+3},(_,i)=>i).filter(i=>cl(i).every(j=>!excluded.has(j)));
  assert(E.every(i=>cl(i).every(j=>E.includes(j))));
  assert(edges.every(([i,j])=>!E.includes(i)||!E.includes(j)));
  const mass=E.reduce((a,i)=>a+w(i),0);sum+=mass;best=Math.max(best,mass);num++;
 }
 assert.equal(sum,32*h-24);
 let cs=0;
 for(const p of t)for(const q of t){
   const E=Array.from({length:h+3},(_,i)=>i).filter(i=>cl(i).every(j=>j<3?j===p:j>=h?j===h+q:true));
   assert(edges.every(([i,j])=>!E.includes(i)||!E.includes(j)));
   cs+=E.reduce((a,i)=>a+w(i),0);
 }
 assert.equal(cs,6*h-3);
 const n=4*h+7,b=2*h+3,tau=Math.floor(468*n/1000);
 assert((2*h+3)**2<(b-tau)*(2*h+3+4*h*h/3));
 assert(best>=b-tau&&(4*h-3)/8>=b-tau);
 return num+9;
}
let total=0;for(let h=48;h<=600;h+=3)total+=verify(h);
console.log({sizes:185,orientations:total});
