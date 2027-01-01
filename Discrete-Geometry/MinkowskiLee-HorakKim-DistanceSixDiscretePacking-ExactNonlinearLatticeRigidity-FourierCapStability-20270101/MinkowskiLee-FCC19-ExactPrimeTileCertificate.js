// Exact finite-field witness for the 19-point FCC tile.
"use strict";
const assert=require("node:assert/strict");
const p=19;
const mod=x=>((x%p)+p)%p;
const dot=(a,b)=>mod(a.reduce((s,x,i)=>s+x*b[i],0));
const det=(a,b,c)=>mod((a[1]*b[2]-a[2]*b[1])*c[0]+(a[2]*b[0]-a[0]*b[2])*c[1]+(a[0]*b[1]-a[1]*b[0])*c[2]);
const V=[];
let ball=0,intersection=0,diameter=0;
const A=[];
for(let x=-3;x<=3;x++)for(let y=-3;y<=3;y++)for(let z=-3;z<=3;z++){
  const n=Math.abs(x)+Math.abs(y)+Math.abs(z),m=Math.abs(x-1)+Math.abs(y)+Math.abs(z);
  if(n===0 || n===2)V.push([x,y,z]);
  if(n<=2)ball++;
  if(n<=2&&m<=2)intersection++;
  if(n<=2||m<=2)A.push([x,y,z]);
}
for(const a of A)for(const b of A)diameter=Math.max(diameter,a.reduce((s,x,i)=>s+Math.abs(x-b[i]),0));
assert.equal(V.length,19);assert.equal(ball,25);assert.equal(intersection,12);assert.equal(A.length,38);assert.equal(diameter,5);
const directions=[];
for(let a=0;a<p;a++)for(let b=0;b<p;b++)directions.push([1,a,b]);
for(let b=0;b<p;b++)directions.push([0,1,b]);
directions.push([0,0,1]);
assert.equal(directions.length,p*p+p+1);
const admissible=directions.filter(a=>new Set(V.map(v=>dot(a,v))).size===p);
assert.deepEqual(admissible,[[1,7,8],[1,7,11],[1,8,7],[1,8,12],[1,11,7],[1,11,12],[1,12,8],[1,12,11]]);
let triples=0;
const determinantHistogram=Array(p).fill(0);
for(let i=0;i<admissible.length;i++)for(let j=i+1;j<admissible.length;j++)for(let k=j+1;k<admissible.length;k++){
  const d=det(admissible[i],admissible[j],admissible[k]);
  assert.notEqual(d,0);
  triples++;determinantHistogram[d]++;
}
assert.equal(triples,56);
assert((8-2)*(8-3)/2<p-1);
console.log(JSON.stringify({result:"PASS",ball,intersection,doubleSphere:A.length,diameter,V:V.length,projectiveDirections:directions.length,admissible,triples,determinantHistogram},null,2));
