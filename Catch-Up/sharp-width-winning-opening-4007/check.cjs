const assert = require('node:assert/strict');
function openings(a) {
 const full=(1<<a.length)-1,M=new Map();
 function v(R,d) {
  if (!R) return -d;
  const key=R+':'+d;
  if (M.has(key)) return M.get(key);
  let m=-Infinity;
  for (let i=0;i<a.length;i++) if ((R>>i)&1) {
   const z=a[i], S=R^(1<<i);
   m=Math.max(m,z<d?v(S,d-z):-v(S,z-d));
  }
  M.set(key,m); return m;
 }
 return a.map((z,i)=>-v(full^(1<<i),z));
}
function win(a) {
 const v=openings(a);
 assert(v[0]>0 && v.slice(1).every(x=>x<0));
}
let r=9871, boards=0;
const rng=()=>r=(Math.imul(1664525,r)+1013904223)>>>0;
for (let n of [3,5,7,9,11]) for (let i=0;i<60;i++) {
 let x=0;
 const raw=Array.from({length:n},(_,j)=>j===0?0:(x+=1+((rng()>>>13)%11)));
 const W=raw.at(-1), g=raw[1];
 win(raw.map(u=>u+2*W-g)); boards++;
}
for (let w=5;w<=300;w++) {
 const a=2*w-5, v=openings([a,a+1,a+2,a+w-2,a+w]);
 assert.equal(v[0],0);
}
for(let k=1;k<=7;k++) win(Array.from({length:2*k+1},(_,i)=>4*k-1+i));
console.log({thresholdBoards:boards,sharpnessBoards:296,consecutiveBoards:7});
