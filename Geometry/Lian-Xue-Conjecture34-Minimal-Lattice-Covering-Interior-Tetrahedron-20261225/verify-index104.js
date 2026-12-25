#!/usr/bin/env node
"use strict";
// Exact integer certificate for the index-104 minimal covering body.
// Standard-library only. No floating point search, hull library, or solver.
const assert = require("node:assert/strict");
const mod = (x,m) => ((x%m)+m)%m;
const r = ([x,y,z]) => mod(x+32*y+57*z,104);
const plus = (p,q) => p.map((x,i)=>x+q[i]);
const minus = (p,q) => p.map((x,i)=>x-q[i]);
const sum = p=>p.reduce((s,x)=>s+x,0);
const bits = Array.from({length:8},(_,i)=>[i&1,(i>>1)&1,(i>>2)&1]);
// H at scaled integer coordinates with denominator den.
function inH(p, den=1, strict=false) {
  const inRange=(v,lo,hi)=>strict ? lo*den<v && v<hi*den : lo*den<=v && v<=hi*den;
  return p.every(x=>inRange(x,0,9)) &&
    [[0,1],[0,2],[1,2]].every(([i,j])=>inRange(p[i]+p[j],1,10)) &&
    inRange(sum(p),2,11);
}
let seen = new Set(), total = 0;
const expectedRows = [
  [33,58,89],[11,17,34,42,59,65,90],
  [12,18,35,43,49,60,66,68,74,91,97,99],
  [2,13,19,21,25,27,36,44,50,52,61,67,69,75,81,92,98,100],
  [3,5,9,14,20,22,26,28,37,45,51,53,57,62,70,76,78,82,84,93,101],
  [4,6,10,15,23,29,31,38,41,46,54,63,71,77,79,83,85,94,102],
  [7,16,24,30,32,39,47,55,64,72,73,80,86,88,95,103]
];
for(let s=2;s<=8;s++){
  let row=[],count=0;
  for(let i=0;i<=s;i++)for(let j=0;j<=s-i;j++){
    const q=[i,j,s-i-j];
    if(q.filter(x=>x>0).length<2)continue;
    assert(bits.every(f=>inH(plus(q,f))));
    count++;total++;
    const residue=r(q);
    if(!seen.has(residue)){seen.add(residue);row.push(residue);}
  }
  assert.equal(count,[3,7,12,18,25,33,42][s-2]);
  assert.deepEqual(row.sort((a,b)=>a-b),expectedRows[s-2]);
}
assert.equal(total,140);
assert.equal(seen.size,96);
const missing=[...Array(104).keys()].filter(x=>!seen.has(x));
assert.deepEqual(missing,[0,1,8,40,48,56,87,96]);
// A unit cube intersected with a subset-sum halfspace at an integer level
// is the convex hull of precisely its binary vertices satisfying the cut.
// Thus these integer vertex tests certify whole closed regions.
const pairs=[
  [0,[0,1,2],2,[5,1,3],[0,0,0]],
  [1,[1,2],1,[0,8,1],[1,0,0]],
  [8,[0,1,2],2,[3,1,5],[8,0,0]],
  [40,[0,1],1,[8,1,0],[0,0,8]],
  [48,[0,1,2],2,[6,1,2],[0,8,0]],
  [56,[0,1,2],2,[4,1,4],[0,5,0]],
  [87,[0,1,2],2,[3,2,4],[0,0,7]],
  [96,[0,1,2],2,[7,1,1],[0,3,0]]
];
for(const [res,idx,k,qlo,qhi] of pairs){
  assert.equal(r(qlo),res);assert.equal(r(qhi),res);
  for(const f of bits) {
    const s=idx.reduce((a,i)=>a+f[i],0);
    if(s<=k)assert(inH(plus(qlo,f)));
    if(s>=k)assert(inH(plus(qhi,f)));
  }
  seen.add(res);
}
assert.equal(seen.size,104);
// Forced tetrahedra: there are exactly 165 possible alternatives
// q' >=0 integer with sum <= 8, as established in the text.
const roots=[[0,0,0],[8,0,0],[0,8,0],[0,0,8]];
const rs=roots.map(r), found=rs.map(()=>[]);
let n=0;
for(let i=0;i<=8;i++)for(let j=0;j<=8-i;j++)for(let k=0;k<=8-i-j;k++){
  const p=[i,j,k];n++;
  const idx=rs.indexOf(r(p));
  if(idx>=0)found[idx].push(p);
}
assert.equal(n,165);assert.deepEqual(rs,[0,8,48,40]);
assert.deepEqual(found,roots.map(q=>[q]));
for(const q of roots)for(const f of bits.filter(f=>sum(f)>=2))assert(inH(plus(q,f)));
// Entire lattice tetrahedron in strict interior after translation by (1/4,...).
const pts=[[2,1,7],[0,2,1],[1,7,0],[7,0,2]];
const det=(a,b,c)=>a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);
assert(pts.every(p=>r(p)===17));
const ds=pts.slice(1).map(p=>minus(p,pts[0]));
assert(ds.every(p=>r(p)===0));
assert.equal(Math.abs(det(...ds)),208);
assert(pts.every(p=>inH(p.map(x=>4*x+1),4,true)));
console.log("PASS: 140 full cubes, 96 residues, 8 exact complementary cube cuts, all 104 covered; 165 integer triples yield unique four forced roots; interior lattice tetrahedron determinant 208.");
