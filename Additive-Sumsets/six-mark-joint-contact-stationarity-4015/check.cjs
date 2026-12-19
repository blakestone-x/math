const assert = require('node:assert/strict');
const B=[[28993,3087,-4423,-4242],[-3087,25906,4242,-181],[-79,-4345,29289,-3318],[4345,4266,3318,32607]];
const E=[[-23,1,-92,-75],[-1,-24,75,-17],[0,-79,0,0],[79,79,0,0]];
const contacts=[[[0,1,1,3],[0,1,1,1]],[[0,4,0,-1],[1,1,-1,-1]],[[1,-3,-2,0],[0,-1,-1,-1]],[[1,-2,-1,3],[0,-1,0,1]],[[1,-1,3,-4],[1,0,0,-1]],[[1,0,4,-1],[1,1,1,0]],[[1,1,-2,-1],[1,1,-1,-1]],[[1,2,-1,2],[1,1,0,1]],[[2,-3,2,-1],[0,-1,1,0]],[[2,-1,-3,2],[1,0,-1,0]],[[2,1,2,-2],[1,1,1,0]],[[3,-2,0,-2],[1,0,0,-1]],[[3,-1,1,1],[1,0,1,1]],[[4,-4,-1,1],[0,-1,0,1]],[[4,0,-1,0],[1,0,-1,0]]];
function mv(M,x){return M.map(r=>r.reduce((s,t,i)=>s+t*x[i],0));}
function apply(r,x){return r.reduce((s,t,i)=>s+t*x[i],0);}
function hex(x,y){return Math.max(Math.abs(x),Math.abs(y),Math.abs(x+y));}
function gauge(x){return hex(x[0],x[1])+hex(x[2],x[3]);}
for(const [x,f] of contacts) {
 const v=mv(B,x), d=mv(E,x);
 assert.equal(gauge(x),5);
 assert.equal(apply(f,x),5);
 assert.equal(gauge(v),150000);
 assert.equal(apply(f,v),150000);
 assert.equal(apply(f,d),0);
}
function det(M) {
 if(M.length===1) return BigInt(M[0][0]);
 return M[0].reduce((s,v,j)=>s+BigInt((j%2===0?1:-1)*v)*det(M.slice(1).map(r=>r.filter((_,k)=>k!==j))),0n);
}
let deriv=0n;
for(let i=0;i<4;i++) deriv+=det(B.map((r,j)=>i===j?E[j]:r));
assert.equal(det(B),767090011230233488n);
assert.equal(deriv,-42000716242144n);
console.log('Verified 15 active contacts, determinant and negative directional derivative.');
