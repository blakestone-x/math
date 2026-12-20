const assert=require("node:assert/strict");
function go(n,nb,Z) {
 const S=Array.from({length:n},(_,i)=>i), N=n+nb.length, adj=Array.from({length:N},()=>[]), sel=Array.from({length:N},()=>[]);
 const wanted=Array.from({length:N},(_,i)=>i<n&&!Z.includes(i+1));let seen=new Set();
 function e(a,b,arr){arr[a].push(b);arr[b].push(a);}
 nb.forEach((ls,j)=>ls.forEach(x=>e(x-1,n+j,adj)));
 function join(v,p){assert(!seen.has(v));seen.add(v);let odd=+wanted[v];for(const w of adj[v])if(w!==p){let z=join(w,v);odd^=z;if(z)e(v,w,sel);}return odd;}
 for(let v=0;v<N;v++)if(!seen.has(v))assert.equal(join(v,-1),0);
 for(let i=0;i<n-1;i++)e(i,i+1,sel);
 let count=0;
 function dfs(v,used,card){
  if(v===n-1){if(S.every(w=>!wanted[w]||used&(1n<<BigInt(w))))count++;return;}
  if(card===n)return;
  for(const w of sel[v]){const bit=1n<<BigInt(w);if(!(used&bit))dfs(w,used|bit,card+1);}
 }
 dfs(0,1n,1);return count;
}
const A=[[2,5,8],[1,3,10,13],[4,6,11,14],[7,9,12,15]];
assert.equal(go(15,A,[5,10,13]),3);
const B=A.concat([[4,19,25],[16,18,21,23],[17,20,22,24]]);
assert.deepEqual([2,5,8].map(z=>go(25,B,[z])),[2,2,2]);
assert.equal(go(25,B,[5,11,19]),1);
console.log("Relaxed versus minimal selector fixture counts verified.");
