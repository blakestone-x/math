// Exact standalone Node/Javascript BigInt checker for subdivided icosahedron edge densities.
"use strict";
const F=[[0,1,2],[0,1,6],[0,2,8],[0,4,6],[0,4,8],[1,2,7],[1,5,6],[1,5,7],[2,3,7],[2,3,8],[3,7,9],[3,8,10],[3,9,10],[4,6,11],[4,8,10],[4,10,11],[5,6,11],[5,7,9],[5,9,11],[9,10,11]];
function graph(R,F){let ids=new Map(),E=new Set();function id(f,i,j,k){let key=f.map((v,l)=>[v,[i,j,k][l]]).filter(x=>x[1]).sort((x,y)=>x[0]-y[0]).map(x=>x.join(":")).join(",");if(!ids.has(key))ids.set(key,ids.size);return ids.get(key)}for(let f of F){for(let i=0;i<=R;i++)for(let j=0;j<=R-i;j++){let k=R-i-j,a=id(f,i,j,k);for(let [di,dj,dk] of [[-1,1,0],[-1,0,1],[0,-1,1]])if(i+di>=0&&j+dj>=0&&k+dk>=0){let b=id(f,i+di,j+dj,k+dk);E.add([Math.min(a,b),Math.max(a,b)].join(","))}}}return {n:ids.size,E:[...E].map(k=>k.split(",").map(Number)),labels:[...ids.keys()]}}function det(n,E,merge=null){let map=Array.from({length:n},(_,i)=>i);if(merge){let [a,b]=merge;map[b]=a;let s=[...new Set(map)];map=map.map(i=>s.indexOf(i));n--}let m=n-1,A=Array.from({length:m},()=>Array(m).fill(0n));for(let [u,v] of E){u=map[u];v=map[v];if(u===v)continue;if(u<m)A[u][u]++;if(v<m)A[v][v]++;if(u<m&&v<m){A[u][v]--;A[v][u]--}}let p=1n;for(let k=0;k<m-1;k++){let d=A[k][k];if(d===0n)throw Error("zero pivot");for(let i=k+1;i<m;i++)for(let j=k+1;j<m;j++){let z=A[i][j]*d-A[i][k]*A[k][j];if(z%p!==0n)throw Error("nonexact");A[i][j]=z/p}p=d}return A[m-1][m-1]}function gcd(a,b){return b?gcd(b,a%b):a}
function less(a,b){return a[0]*b[1]<b[0]*a[1]}
function ratio(x,D){let h=gcd(x,D);return [x/h,D/h]}
function repr(a){return a[0].toString()+"/"+a[1].toString()}
let g2=graph(2,F),d2=det(g2.n,g2.E),counts=new Map(),mx=[0n,1n];
if(g2.n!==42||g2.E.length!==120)throw Error("frequency2 size");
for(let e of g2.E){let v=ratio(det(g2.n,g2.E,e),d2);if(less(mx,v))mx=v;let s=repr(v);counts.set(s,(counts.get(s)||0)+1)}
if(repr(mx)!=="10823/30800"||counts.get("10823/30800")!==60||counts.get("30671/92400")!==60)throw Error("frequency2 result");
console.log("frequency2",g2.n,g2.E.length,d2.toString(),[...counts]);
const R=4,G=graph(R,F),D=det(G.n,G.E),f=F[0],perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]],reps=new Map();
function lab(a){return f.map((v,l)=>[v,a[l]]).filter(x=>x[1]).sort((x,y)=>x[0]-y[0]).map(x=>x.join(":")).join(",")}
for(let i=0;i<=R;i++)for(let j=0;j<=R-i;j++){let a=[i,j,R-i-j];for(let d of [[-1,1,0],[-1,0,1],[0,-1,1]]){let b=a.map((v,k)=>v+d[k]);if(b.some(x=>x<0))continue;let canonical=perms.map(p=>[p.map(k=>a[k]).join(","),p.map(k=>b[k]).join(",")].sort().join(";")).sort()[0];if(!reps.has(canonical))reps.set(canonical,[G.labels.indexOf(lab(a)),G.labels.indexOf(lab(b))])}}
if(G.n!==162||G.E.length!==480||reps.size!==6)throw Error("frequency4 size/orbit count");
mx=[0n,1n];for(let [key,e] of reps){e.sort((a,b)=>a-b);if(!G.E.some(f=>f[0]===e[0]&&f[1]===e[1]))throw Error("invalid edge");let v=ratio(det(G.n,G.E,e),D);console.log(key,repr(v));if(less(mx,v))mx=v}
if(repr(mx)!=="10127843725209450613879/28880124694797086370240")throw Error("frequency4 max");
console.log("frequency4",G.n,G.E.length,D.toString(),repr(mx));