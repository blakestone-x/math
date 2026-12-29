"use strict";
// Deterministic Pruefer skeletons, each edge subdivided with k+1..k+4 internal vertices.
let checked=0,forces=0;let seed=123456789;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let q=0;q<100;q++){
 let n=5+rnd(20),k=1+rnd(5),pr=Array.from({length:n-2},()=>rnd(n)),deg=Array(n).fill(1);for(const v of pr)deg[v]++;let core=[];
 for(const v of pr){let u=deg.indexOf(1);core.push([u,v]);deg[u]--;deg[v]--}
 core.push(deg.map((d,i)=>d===1?i:-1).filter(i=>i>=0));let A=Array.from({length:n},()=>[]);function E(u,v){A[u].push(v);A[v].push(u)}
 for(const [u,v]of core){let last=u,len=k+1+rnd(4);for(let j=0;j<len;j++){let w=A.length;A.push([]);E(last,w);last=w}E(last,v)}
 let N=A.length,B=A.map((a,i)=>a.length>=3?i:-1).filter(i=>i>=0),leaf=A.map((a,i)=>a.length===1?i:-1).filter(i=>i>=0);if(B.length<2)continue;
 let root=leaf[0],parent=Array(N).fill(-1),order=[root];for(let z=0;z<order.length;z++){let v=order[z];for(let w of A[v])if(w!==parent[v]){parent[w]=v;order.push(w)}}
 let H=A.map((_,u)=>{let seen=new Set([u]),fr=[u];for(let d=0;d<k;d++){let next=[];for(let v of fr)for(let w of A[v])if(!seen.has(w)){seen.add(w);next.push(w)}fr=next}seen.delete(u);return [...seen]});
 let black=new Set();for(let l of leaf)if(l!==root){let u=l;for(let j=0;j<k;j++){black.add(u);u=parent[u]}}
 if(black.size!==k*(leaf.length-1))throw Error("seed size");
 function force(u,v){let W=H[u].filter(w=>!black.has(w));if(!black.has(u)||W.length!==1||W[0]!==v)throw Error(`invalid ${q} ${k} ${u} ${v}`);black.add(v);forces++}
 for(let l of leaf)if(l!==root){let path=[l],u=l;while(A[parent[u]].length===2){u=parent[u];path.push(u)}for(let j=k;j<path.length;j++)force(path[j-k],path[j])}
 for(let v of order.reverse())if(A[v].length>=3){let u=A[v].find(w=>w!==parent[v]),child=[u];while(child.length<k){u=A[u].find(w=>w!==parent[u]&&w!==v);child.push(u)}
  force(child[k-1],v);let w=parent[v],path=[w];while(parent[w]!==-1&&A[parent[w]].length<3){w=parent[w];path.push(w)}
  for(let j=1;j<k;j++)force(child[k-j-1],path[j-1]);force(v,path[k-1]);for(let j=k;j<path.length;j++)force(path[j-k],path[j])
 }
 if(black.size!==N)throw Error("not all");checked++;
}
console.log(JSON.stringify({checked,forces}))
