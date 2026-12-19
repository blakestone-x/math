"use strict";
// Run node check-local.cjs. All computations below are exact small integers.
const assert=require("node:assert/strict");
const W=[2,3,2,2,-2,-3,1,2,-2];
const D=[-152,57,623,8,-1153,-567,144,-57,567];
const L=[797,1027,-2231,3144,792,-1801];
const lam=[4,4,3,3,4,3];
const coor=[[0,0,1],[0,1,0],[1,-1,0],[1,-1,1],[1,0,0],[1,0,1]];
const nor=[[0,-1,-1],[1,0,1],[0,1,-1],[1,1,-1],[1,1,1],[1,0,-1]];
const ds=[0,0,-1,-1,0,-1];
const E=[[-1,0,1,1,1,0,0,0,0],[3,-1,-4,-2,0,0,-1,1,0],[-2,0,4,1,0,-1,1,0,1]];
const dots=(x,y)=>x.reduce((s,a,i)=>s+a*y[i],0);
const det=m=>m[0]*(m[4]*m[8]-m[5]*m[7])-m[1]*(m[3]*m[8]-m[5]*m[6])+m[2]*(m[3]*m[7]-m[4]*m[6]);
const add=(x,y,a=1)=>x.map((v,i)=>v+a*y[i]);
const adjRow=m=>m.map((_,j)=>det(m.map((x,i)=>x+(i===j?1:0)))-det(m));
const H=W.map((_,i)=>W.map((_,j)=>adjRow(W.map((x,k)=>x+(k===j?1:0)))[i]-adjRow(W)[i]));
const A=nor.map((u,i)=>u.flatMap(t=>coor[i].map(v=>v*t)));
const F=ds.map((a,i)=>[0,a,0].flatMap(t=>coor[i].map(v=>v*t)));
const mul=(w,c)=>[0,1,2].map(i=>dots(w.slice(3*i,3*i+3),c));
function echelon(m){
 m=m.map(v=>v.slice());let k=0;
 for(let j=0;j<m[0].length&&k<m.length;j++){
  const i=m.findIndex((r,i)=>i>=k&&r[j]);
  if(i<0)continue;
  [m[i],m[k]]=[m[k],m[i]];
  for(let l=k+1;l<m.length;l++)if(m[l][j]){
   const x=m[l][j],y=m[k][j];m[l]=m[l].map((v,b)=>y*v-x*m[k][b]);
  }
  k++;
 }return k;
}
assert.equal(det(W),35);assert.equal(echelon(A),6);assert.equal(echelon(E),3);
for(let i=0;i<6;i++){
 const [x,y,z]=mul(W,coor[i]);
 assert.equal(dots(nor[i],[x,y,z]),5);
 assert.equal(2*ds[i],Math.sign(z)-Math.sign(x+y));
 assert(Math.abs(x*y*z*(x+y))>0);
 assert.equal(dots(A[i],D)+240*dots(F[i],W),0);
 for(const v of E)assert.equal(dots(A[i],v),0);
}
const a=adjRow(W);
for(let k=0;k<9;k++){
 assert.equal(a[k],dots(lam,A.map(x=>x[k])));
 assert.equal(dots(H[k],D),dots(L,A.map(x=>x[k]))+240*dots(lam,F.map(x=>x[k])));
}
assert.equal(dots(a,D),2880);
const HH=E.flatMap(v=>E.map(u=>dots(v,H.map(r=>dots(r,u)))));
assert.deepEqual(HH,[6,-15,9,-15,44,-21,9,-21,20]);
assert.equal(HH[0]*HH[4]-HH[1]*HH[3],39);assert.equal(det(HH),240);
let count=0;
for(let i=-1;i<=1;i++)for(let j=-1;j<=1;j++)for(let k=-1;k<=1;k++){
 const c=[i,j,k];if(!c.find(Boolean))continue;
 const [x,y,z]=mul(W,c), n=Math.max(Math.abs(x),Math.abs(y),Math.abs(x+y))+Math.abs(z);
 assert(n>=5);
 if(n===5)count++;
}
assert.equal(count,14);
const [x,y,z]=mul(D,[0,1,1]);
assert.deepEqual([x,y,z],[680,-1720,510]);
assert.equal(x-y+Math.abs(z)+Math.abs(z-1200)+Math.abs(x+y+1200),3760);
console.log("Local certificate PASS: rank, KKT derivatives, positive Hessian and fourteen signed contacts.");
