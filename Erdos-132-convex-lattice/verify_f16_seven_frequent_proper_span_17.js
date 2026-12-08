'use strict';
const assert=require('node:assert/strict');
const S=Array.from({length:16},(_,i)=>i);
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&16)a^=19;b>>=1;}return z;}
const M=S.map(a=>S.map(b=>mul(a,b)));
const tr=a=>{const b=M[a][a],c=M[b][b],d=M[c][c];return a^b^c^d;};
const ip=(a,b)=>tr(M[a][b]);
const parity=a=>{a^=a>>2;a^=a>>1;return a&1;};
const span=L=>L.reduce((A,x)=>[...A,...A.map(y=>x^y)],[0]);
function basis(L){const B=[];let V=[0];for(const x of L)if(!V.includes(x)){B.push(x);V=span(B);}return B;}
const total={candidateSpaces:0,axisPass:0,matchingFail:0,normGraphs:0,rookGraphs:0};
const memo=new Set();
const Xs=[S,...S.slice(1).map(a=>S.filter(x=>ip(a,x)===0))];
assert.equal(new Set(Xs.map(X=>X.join())).size,16);
assert.deepEqual(Xs.map(X=>X.length),[16,...Array(15).fill(8)]);
for(const X of Xs){
 const B=basis(X),k=B.length,Y=S.filter(y=>B.every(x=>ip(x,y)===0)),BY=basis(Y);
 assert.equal(BY.length,4-k);
 const slots=[];for(let i=0;i<k;i++)for(let j=0;j<i;j++)slots.push([i,j]);
 for(let m=0;m<1<<slots.length;m++){
  const bilinearRows=Array(k).fill(0);
  slots.forEach(([i,j],u)=>{if(m>>u&1){bilinearRows[i]|=1<<j;bilinearRows[j]|=1<<i;}});
  const G=B.map((x,i)=>[x,S.find(y=>B.reduce((a,b,j)=>a|(ip(b,y)<<j),0)===bilinearRows[i])]);
  assert(G.every(([x,y])=>y!==undefined));
  for(const y of BY)G.push([0,y]);
  const W=span(G.map(([x,y])=>x<<4|y)),key=W.slice().sort((a,b)=>a-b).join();
  assert.equal(W.length,16);assert.equal(new Set(W).size,16);assert(!memo.has(key));memo.add(key);
  assert(W.every(w=>ip(w>>4,w&15)===0));
  total.candidateSpaces++;
  if(new Set(W.map(z=>z&15)).size<8)continue;
  total.axisPass++;
  const F=S.map(r=>S.slice(1).filter(i=>M[W[i]>>4][W[i]&15]===r));
  const active=F.slice(1).filter(a=>a.length).sort((a,b)=>a.length-b.length);
  if(active.some(a=>a.length===1)){total.matchingFail++;continue;}
  assert.equal(F[0].length,0);
  if(active.length===3){
   assert.deepEqual(active.map(a=>a.length),[5,5,5]);
   for(const L of active){
    const s=S.slice(1).map(c=>L.reduce((a,b)=>a+(parity(c&b)?-1:1),0));
    assert.deepEqual([...new Set(s)].sort((a,b)=>a-b),[-3,1]);
   }
   total.normGraphs++;continue;
  }
  assert.deepEqual(active.map(a=>a.length),[3,3,3,6]);
  for(const [a,b,c] of active.slice(0,3))assert.equal(a^b^c,0);
  const L=active[3],planes=new Set();
  for(const a of L)for(const b of L)if(L.includes(a^b))planes.add([a,b,a^b].sort((x,y)=>x-y).join());
  assert.equal(planes.size,2);
  assert.equal(new Set([...planes].flatMap(p=>p.split(','))).size,6);
  total.rookGraphs++;
 }
}
assert.deepEqual(total,{candidateSpaces:184,axisPass:133,matchingFail:120,normGraphs:3,rookGraphs:10});
console.log(JSON.stringify(total));
