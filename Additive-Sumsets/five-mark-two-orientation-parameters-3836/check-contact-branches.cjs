'use strict';
const assert=require('node:assert/strict');
const W=[[2,3,2],[2,-2,-3],[1,2,-2]];
const dot=(a,b)=>a.reduce((s,v,i)=>s+v*b[i],0);
const image=(v)=>W.map(r=>dot(r,v));
const det=(a,b,c)=>a[0]*(b[1]*c[2]-b[2]*c[1])+a[1]*(b[2]*c[0]-b[0]*c[2])+a[2]*(b[0]*c[1]-b[1]*c[0]);
const shear2=([x,y,z])=>[2*x+y,2*y,2*z];
const cols=[[0,0,-1],[1,0,0],[0,1,0]].map(image).map(shear2);
assert.equal(Math.abs(det(...cols)),280); // divide by 10^3: 7/25.
assert.deepEqual(cols.map(v=>v[1]),[6,4,-4]);
const at=(v)=>cols[0].map((_,i)=>v.reduce((t,w,j)=>t+w*cols[j][i],0));
function gauge200([x,y,z],j){
  const v=Math.abs(y);
  const separate=50*v+Math.max(100*Math.abs(x),(50-j)*v)+Math.max(100*Math.abs(z),j*v);
  const expanded=Math.max(100*v,100*Math.abs(x)+(50+j)*v,100*Math.abs(z)+(100-j)*v,100*(Math.abs(x)+Math.abs(z))+50*v);
  assert.equal(separate,expanded);
  return expanded;
}
for(const v of [[1,0,0],[0,1,0],[0,0,1],[1,-1,0],[1,0,-1],[0,1,-1]])assert.equal(gauge200(at(v),0),1000);
assert.deepEqual([[-1,1,1],[1,-1,1],[1,1,-1]].map(v=>gauge200(at(v),0)),[1600,1000,1600]);
let grid=0,triples=0;
for(let j=0;j<=25;j++){
 for(let x=-13;x<=13;x++)for(let y=-13;y<=13;y++)for(let z=-13;z<=13;z++){gauge200([x,y,z],j);grid++;}
 const vertices=[[100,0,0],[-100,0,0],[0,0,100],[0,0,-100]];
 for(const x of [-1,1])for(const y of [-1,1])for(const z of [-1,1])vertices.push([x*(50-j),y*100,z*j]);
 for(const v of vertices)assert.equal(gauge200(v,j),10000);
 let max=0;
 for(const a of vertices)for(const b of vertices)for(const c of vertices){max=Math.max(max,Math.abs(det(a,b,c)));triples++;}
 assert.equal(max,1000000);
}
console.log({grid,triples,endpoint:'7/25'});
