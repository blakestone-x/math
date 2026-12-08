'use strict';
// Small exact combinatorial replay accompanying rare-distance-unramified-eisenstein-F3-17.md.
const assert=require('node:assert/strict');
const sum=a=>a.reduce((x,y)=>x+y,0),choose2=n=>n*(n-1)/2;
const shapes=[[4,4,3,3,3],[4,4,4,3,1,1],[4,4,4,3,2],[4,4,4,4,1]];
const seen=[];
for(let a=0;a<=4;++a)for(let b=0;b<=5;++b)for(let c=0;c<=8;++c)for(let d=0;d<=17;++d)
 if(4*a+3*b+2*c+d===17&&5*a+3*b+c>=18)
  seen.push([...Array(a).fill(4),...Array(b).fill(3),...Array(c).fill(2),...Array(d).fill(1)]);
assert.deepEqual(seen,shapes);
// Penultimate one-color-rook direction with no full line, k=3 overall.
// Conditions: row/column occupancy ≤2, and a doubled cell has rook degree ≤1
// and no neighboring doubled cell.
const row=i=>Math.floor(i/3),col=i=>i%3;
const rook=(i,j)=>i!==j&&(row(i)===row(j)||col(i)===col(j));
let admissible=0,maxSize=0;
for(let z=0;z<3**9;++z){
 const x=Array.from({length:9},(_,i)=>Math.floor(z/3**i)%3);
 if([0,1,2].some(j=>x.filter((v,i)=>v>0&&row(i)===j).length>2||x.filter((v,i)=>v>0&&col(i)===j).length>2))continue;
 if(x.some((v,i)=>v===2&&(x.some((w,j)=>w===2&&rook(i,j))||x.filter((w,j)=>w>0&&rook(i,j)).length>1)))continue;
 ++admissible;maxSize=Math.max(maxSize,sum(x));
}
assert.equal(maxSize,7);
// Third level, three actual colors in one residue. Search every abstract
// graph on the common blocks (no need to impose the stricter rook geometry).
const third=[];
for(const w of shapes){
 const pairs=[];
 for(let i=0;i<w.length;++i)for(let j=0;j<i;++j)pairs.push([i,j]);
 let max=0;
 for(let mask=0;mask<2**pairs.length;++mask){
  const deg=w.map(()=>0),rh=w.map(()=>0);let E=0;
  for(let h=0;h<pairs.length;++h)if((mask>>h)&1){
   const [i,j]=pairs[h];
   deg[i]+=w[j];deg[j]+=w[i];
   rh[i]+=(w[j]===4);rh[j]+=(w[i]===4);
   E+=w[i]*w[j];
  }
  if(w.some((n,i)=>(n===4&&deg[i]>5)||(n===3&&rh[i]>1)))continue;
  max=Math.max(max,E);
 }
 third.push(max);
}
assert.deepEqual(third,[51,51,42,48]);
assert.deepEqual([
 choose2(11)+choose2(6),choose2(13)+choose2(4),choose2(15)+choose2(2),
 choose2(8)+choose2(6)+choose2(3),choose2(7)+choose2(7)+choose2(3)
],[70,84,106,46,45]);
console.log({shapes,admissible,maxSize,third});
