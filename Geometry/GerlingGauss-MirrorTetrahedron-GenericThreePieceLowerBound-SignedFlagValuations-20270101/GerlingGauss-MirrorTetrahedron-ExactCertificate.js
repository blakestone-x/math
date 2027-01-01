// Exact integer certificate for the normal-plane obstruction of Section 4.
// Run: node GerlingGauss-MirrorTetrahedron-ExactCertificate.js
"use strict";
const assert = require("node:assert/strict");
const p=[[0n,0n,0n],[7n,6n,6n],[5n,3n,3n],[8n,2n,6n]];
const N=[[12n,3n,-11n],[12n,-6n,-14n],[-24n,-6n,34n],[0n,9n,-9n]];
const q=[[7249465n,1812366n,-6645343n],[6188527n,-3094264n,-7219949n],[-5707818n,-1426954n,8086075n],[0n,7071068n,-7071068n]];
const M=10000000n;
const sub=(a,b)=>a.map((x,k)=>x-b[k]);
const add=(a,b)=>a.map((x,k)=>x+b[k]);
const sc=(a,t)=>a.map(x=>x*t);
const dot=(a,b)=>a.reduce((s,x,k)=>s+x*b[k],0n);
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
const abs=x=>x<0n?-x:x;
const norm2=a=>dot(a,a);
const determinant=(a,b,c)=>dot(cross(a,b),c);
assert(determinant(sub(p[1],p[0]),sub(p[2],p[0]),sub(p[3],p[0]))!==0n);
for(let i=0;i<4;i++){
  const [a,b,c]=p.filter((_,j)=>j!==i);
  let v=cross(sub(b,a),sub(c,a));
  if(dot(v,sub(p[i],a))>0n)v=sc(v,-1n);
  assert.deepEqual(v,N[i]);
  const A=norm2(v);
  for(let j=0;j<3;j++){
    const x=v[j],u=q[i][j];
    if(x===0n){assert(u===0n);continue;}
    assert(x*u>0n && abs(u)>=1n);
    assert((abs(u)-1n)**2n*A<=M*M*x*x);
    assert(M*M*x*x<=(abs(u)+1n)**2n*A);
  }
}
const pairs=[[0,1],[2,3],[0,2],[0,3],[1,2],[1,3]];
assert.deepEqual(N.map(norm2),[274n,376n,1768n,162n]);
assert.deepEqual(pairs.map(([i,j])=>norm2(sub(p[i],p[j]))),[121n,19n,43n,104n,22n,17n]);
const C=pairs.map(([i,j])=>[cross(q[i],q[j]),sc(add(q[i],q[j]),M),sc(sub(q[i],q[j]),M)]);
const third=[3,4,4,2,5,5,3,4,2];
const rows=[];
for(let a=0;a<3;a++)for(let b=0;b<3;b++){
  const r=third[a*3+b];
  const d=C[r].map(c=>determinant(C[0][a],C[1][b],c));
  for(const x of d)assert(100n*abs(x)>M**6n);
  rows.push([a,b,r,...d.map(x=>String(1000000n*x/(M**6n)))]);
}
// Exact determinant error bound: 810/M < 1/100.
assert(81000n<M);
const angleTriples=[[0,1,2],[1,0,2],[2,0,1],[3,0,1]];
const discriminants=angleTriples.map(([i,j,k])=>dot(N[i],N[j])**2n*norm2(N[k])-dot(N[i],N[k])**2n*norm2(N[j]));
assert.deepEqual(discriminants,[-35251200n,-6604416n,28646784n,4548960n]);
assert(discriminants.every(x=>x!==0n));
console.log(JSON.stringify({result:"PASS",equalAngleFaceDiscriminants:discriminants.map(String),optionalAlternativePlaneRegression:rows},null,2));
