"use strict";
const assert = require("node:assert/strict");
const A=[[0,1,2,4],[-4,2,-1,-4],[0,-1,-3,-1],[1,2,2,1]];
const u=[0,0,1,1], w=[9,-5,-4,3], y=[-1,-2,2,1];
const dot=(a,b)=>a.reduce((v,x,i)=>v+x*b[i],0);
const mv=(a,b)=>a.map(r=>dot(r,b));
const row=(a,b)=>a.map((_,i)=>dot(a,b.map(r=>r[i])));
const omit=(a,i,j)=>a.filter((r,k)=>k!==i).map(r=>r.filter((v,l)=>l!==j));
const det=a=>a.length===1?a[0][0]:a[0].reduce((s,x,j)=>s+(-1)**j*x*det(omit(a,0,j)),0);
const adj=a=>a.map((r,i)=>r.map((v,j)=>(-1)**(i+j)*det(omit(a,j,i))));
const H=(a,b)=>Math.max(Math.abs(a),Math.abs(b),Math.abs(a+b));
const N=x=>H(x[0],x[1])+H(x[2],x[3]);
assert.equal(det(A),79);
assert(row([1,24,4,17],A).every(x=>x%79===0));
assert.deepEqual(row(y,A),w);
const Y=[y]; for(let i=0;i<3;i++)Y.push(row(Y.at(-1),A));
assert.equal(det(Y),-1);
const aa=adj(A);
const Hex=[[1,0],[0,1],[-1,1],[-1,0],[0,-1],[1,-1]];
const adjMax=Math.max(...Hex.flatMap(v=>[...mv(aa,[...v,0,0]),...mv(aa,[0,0,...v])]).map(Math.abs));
assert.equal(adjMax,40);
const poly=[[1,0,2,-51,79],[-9,23,-45,79,0],[5,9,-116,158,0],[5,41,-30,-209,79],[-2,63,-82,-130,79]];
for(let m=0;m<=4;m++){
  const M=A.map((r,i)=>r.map((v,j)=>m*v+Number(i===j)));
  const b=det(M),p=row(w,adj(M)).map((x,i)=>b*u[i]-x);
  assert.deepEqual([b,...p],poly.map(cs=>cs.reduceRight((s,x)=>s*m+x,0)));
}
let veto=0, flip=0; const pairs=[];
for(let a=-5;a<=5;a++)for(let b=-5;b<=5;b++)for(let c=-5;c<=5;c++)for(let d=-5;d<=5;d++){
  const x=[a,b,c,d], n=N(x);
  if(n===0||n>5||x.find(v=>v!==0)<0)continue;
  const member=dot(x,[1,24,4,17])%79===0;
  if(n<5){veto++;assert(!member);continue;}
  if(!member)continue;
  const z=mv(aa,x).map(a=>a/79);
  assert(z.every(Number.isInteger));
  const v=[...x,-c-d,-a-b];
  const err=[...z,dot([9,-5,-5,2],z),dot([-10,4,4,-3],z)];
  for(let i=0;i<6;i++)if(v[i]!==0&&err[i]*v[i]<0)flip=Math.max(flip,-err[i]/v[i]);
  const offset=v.reduce((s,x,i)=>s+(x===0?Math.abs(err[i]):Math.sign(x)*err[i]),0)/2;
  pairs.push({x,z,offset});
}
assert.equal(veto,330);
assert.equal(flip,9);
assert.deepEqual(pairs.map(p=>p.offset),[2,-9,0,-5,1,-1,-11,1,-8,-5,-2,-3,0,3,-7]);
assert.deepEqual(pairs.find(p=>p.offset===-11).z,[-1,-1,1,0]);
console.log("PASS: determinants, polynomial identities, 330 exclusions, 15 exact contact offsets.");
