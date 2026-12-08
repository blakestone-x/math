'use strict';
const assert=require('node:assert/strict');
function mul(a,b){let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=19;}return z;}
const X=Array.from({length:16},(_,i)=>i);
const T=X.map(x=>X.map(y=>mul(x,y)));
for(const a of X)for(const b of X)for(const c of X){
 assert.equal(T[a][b],T[b][a]);
 assert.equal(T[T[a][b]][c],T[a][T[b][c]]);
 assert.equal(T[a][b^c],T[a][b]^T[a][c]);
}
for(const a of X.slice(1)){assert.equal(T[a][1],a);assert(T[a].includes(1));}
function norm(x){const sq=T[x][x];return T[x][T[sq][sq]];}
assert.deepEqual([...new Set(X.map(norm))].sort((a,b)=>a-b),[0,1,6,7]);
for(const r of [1,6,7]){
 const M=X.map(a=>X.map(b=>+(norm(a^b)===r)));
 for(const a of X){assert.equal(M[a].reduce((u,v)=>u+v),5);
  for(const b of X)assert.equal(X.reduce((s,c)=>s+M[a][c]*M[c][b],0),3*(a===b)-2*M[a][b]+2);}
}
console.log('Verified all three norm graphs: 16 vertices, valency 5, common-neighbor counts 0 and 2.');
