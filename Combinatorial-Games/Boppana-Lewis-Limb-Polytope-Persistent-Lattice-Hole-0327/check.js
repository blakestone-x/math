'use strict';
const assert=require('node:assert/strict');
// Explicit edge-side counts, independent of the centroid decomposition.
function make(n,alt){
 let adj=Array.from({length:n},()=>[]),v=n-36;
 function edge(a,b){adj[a].push(b);adj[b].push(a)}
 for(let i=1;i<n-36;i++)edge(i-1,i);
 const L=[],R4=[L,L,L],R6=[R4,L],R9a=[R4,R4],R9b=[R6,L,L];
 function attach(p,t){let u=v++;edge(p,u);for(const sub of t)attach(u,sub)}
 for(let t of [R6,R6,R6])attach(0,t);
 for(let t of alt?[R9a,R9b]:[R6,R6,R6])attach(n-37,t);
 assert.equal(v,n);
 return adj;
}
function sideSize(adj,u,v){let seen=new Set([u,v]),stack=[v];let count=0;while(stack.length){let x=stack.pop();count++;for(let z of adj[x])if(!seen.has(z)){seen.add(z);stack.push(z)}}return count}
function profile(adj,k){let x=Array(k+1).fill(0);for(let u=0;u<adj.length;u++)for(let v of adj[u]){let s=sideSize(adj,u,v);if(s<=k)x[s]++}return x}
let concrete=0,orient=0;
for(let k=18;k<=45;k++)for(let n of [2*k+2,2*k+3,2*k+10,3*k+7]){
 for(let alt of [false,true]){
  const x=profile(make(n,alt),k),y=Array(k+1).fill(0);
  y[1]=24;y[4]=6;y[6]=alt?4:6;y[9]=alt?2:0;
  for(let i=19;i<=k;i++)y[i]=2;
  assert.deepEqual(x,y); concrete++;orient+=2*(n-1);
 }
}
// Independent exhaustive DP for forests of order <=18 with descendant sizes 1,4,6,9.
// dp[t] holds all possible encoded (h4,h6,h9) triples. h1 is t-h4-h6-h9.
const base=37,unit=new Map([[1,0],[4,1],[6,base],[9,base*base]]);
const dp=Array.from({length:19},()=>new Set()),trees=new Map();dp[0].add(0);
for(let t=1;t<=18;t++){
 if(unit.has(t))trees.set(t,[...dp[t-1]].map(x=>x+unit.get(t)));
 for(let [s,A] of trees)for(let a of A)for(let b of dp[t-s])dp[t].add(a+b);
}
const encode=(a,b,c)=>a+base*b+base*base*c;
const S=new Set();for(let a of dp[18])for(let b of dp[18])S.add(a+b);
assert.equal(dp[18].size,42);
assert(S.has(encode(6,4,2)));assert(S.has(encode(6,6,0)));assert(!S.has(encode(6,5,1)));
console.log('PASS explicit tree profiles',concrete,'oriented edge components',orient,
 'order-18 forest profiles',dp[18].size,'unordered sums',S.size);

