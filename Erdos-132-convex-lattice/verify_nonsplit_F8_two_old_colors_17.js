'use strict';
const assert=require('node:assert/strict'),E=Array.from({length:64},(_,i)=>i);
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&64)a^=67;b>>=1;}return z;}
const M=E.map(a=>E.map(b=>mul(a,b)));
for(const a of E)for(const b of E)for(const c of E){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(const a of E.slice(1)){assert.equal(M[a][1],a);assert(M[a].includes(1));}
function power(a,n){let z=1;while(n){if(n&1)z=M[z][a];a=M[a][a];n>>=1;}return z;}
const N=E.map(x=>power(x,9)),F8=E.filter(x=>power(x,8)===x);
assert.equal(F8.length,8);for(const s of F8)assert.equal(N.filter(x=>x===s).length,s===0?1:9);
assert(E.every(x=>F8.includes(N[x])));
const roots=E.filter(x=>(M[x][x]^x^1)===0);assert.equal(roots.length,2);
const [o,p]=roots,F4=[0,1,o,p];assert.equal(o^p,1);assert.equal(M[o][o],p);
assert.deepEqual(E.filter(x=>N[x]===1&&N[x^1]===1),roots);
function census(kind){
 const base=kind===1?F4:[0,1,o],weights=kind===1?[4,4,4,4,1]:kind===2?[4,4,4,4,1]:[4,4,4,3,2];
 const out={kind,boards:0,rootEdges:0,normOneEnough:0,activeEnough:0,capacityFits:0};
 for(const x of E)for(const y of kind===1?[null]:E){
  const P=kind===1?[...base,x]:[...base,x,y];if(new Set(P).size!==P.length)continue;
  out.boards++;
  const A=Array(64).fill(0);
  for(let i=0;i<P.length;i++)for(let j=0;j<i;j++)A[N[P[i]^P[j]]]+=weights[i]*weights[j];
  assert.equal(A[0],0);
  const R=A.reduce((s,x)=>s+x,0);assert.equal(R,kind===3?114:112);out.rootEdges=R;
  if(A[1]<72)continue;out.normOneEnough++;
  if(A.some(x=>x>0&&x<18))continue;out.activeEnough++;
  if(A.reduce((s,x)=>s+Math.floor(x/18),0)<6)continue;
  out.capacityFits++;
 }
 return out;
}
const results=[1,2,3].map(census);
assert.deepEqual(results,[{"kind":1,"boards":60,"rootEdges":112,"normOneEnough":60,"activeEnough":0,"capacityFits":0},{"kind":2,"boards":3660,"rootEdges":112,"normOneEnough":150,"activeEnough":0,"capacityFits":0},{"kind":3,"boards":3660,"rootEdges":114,"normOneEnough":192,"activeEnough":0,"capacityFits":0}]);
console.log(JSON.stringify({roots,results}));
