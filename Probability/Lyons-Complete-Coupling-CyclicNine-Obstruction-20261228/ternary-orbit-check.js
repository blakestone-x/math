// Exact F_3^2 complete coupling obstruction, all arithmetic integer.
"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
const r=Array.from({length:9},(_,i)=>i);
const mod=x=>(x%3+3)%3, xy=i=>[i%3,Math.floor(i/3)];
const enc=(x,y)=>mod(x)+3*mod(y);
const add=(i,j)=>enc(i%3+j%3,Math.floor(i/3)+Math.floor(j/3));
const sub=(i,j)=>enc(i%3-j%3,Math.floor(i/3)-Math.floor(j/3));
const dot=(i,j)=>mod((i%3)*(j%3)+Math.floor(i/3)*Math.floor(j/3));
const map=([a,b,c,d],i)=>{let [x,y]=xy(i);return enc(a*x+b*y,c*x+d*y)};
function enumerate(p,left,out){
 if(!left.length){out.push(p);return}
 for(let j=0;j<left.length;j++)enumerate([...p,left[j]],left.filter((_,k)=>k!==j),out)
}
const all=[];enumerate([0],r.slice(1),all);
assert(all.length===40320,"all normalized permutations");
const ok=p=>r.every(i=>r.every(j=>i===j||dot(sub(i,j),sub(p[i],p[j]))!==0));
const allowed=all.filter(ok), keys=new Set(allowed.map(p=>p.join(",")));
assert(allowed.length===72,"admissible count");
let mats=[];
for(let a=0;a<3;a++)for(let b=0;b<3;b++)for(let c=0;c<3;c++)for(let d=0;d<3;d++)
 if(mod(a*d-b*c)!==0)mats.push([a,b,c,d]);
assert(mats.length===48,"GL2");
const reps=[[0,1,2,3,4,5,6,7,8],[0,1,2,3,8,7,6,5,4],[0,5,7,3,8,1,6,2,4]];
const seen=new Set(), reports=[];
const mask=X=>X.reduce((a,i)=>a|(1<<i),0);
for(let p of reps){
 let O=new Map();
 for(let A of mats)for(let s of [1,2])for(let t of r)for(let u of r){
  let B=[s*A[0],s*A[2],s*A[1],s*A[3]];
  let q=r.map(i=>add(map(B,p[add(map(A,i),t)]),u));
  O.set(q.join(","),q)
 }
 let c3=0,c4=0;
 for(let [k,q] of O){
  assert(ok(q),"orbit support");
  assert(keys.has(q.map(x=>sub(x,q[0])).join(",")),"normalized membership");
  assert(!seen.has(k),"disjoint orbits");seen.add(k);
  c3+=+(mask(q.slice(0,3))===mask([0,1,2]));
  c4+=+(mask([q[0],q[1],q[3],q[4]])===mask([0,1,3,4]));
 }
 reports.push([O.size,c3,c4])
}
assert(seen.size===648,"orbits cover all");
assert(JSON.stringify(reports)===JSON.stringify([[54,6,2],[486,18,10],[108,12,0]]),"counts");
assert(27*54!==6*729 && 18*729===27*486 && 27*108!==12*729,"rank3 isolates second orbit");
assert(10*6561!==81*486,"rank4 contradiction");
if(typeof console!=="undefined")console.log({normalized:all.length,admissible:allowed.length,reports});