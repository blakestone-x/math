"use strict";
const assert=require("node:assert/strict");
// Indices 1..13 lie on the path; 14..21 label t0..t7.
const T=[[2,6,10],[1,3,8],[5,7,12],[9,11,13],[1,4,7],[1,4,8],[1,4,12],[1,4,13]];
const F=[[6,10],[3,8],[5,12],[9,11],[4,7],[1,4],[],[4,13]];
const n=13,z=2,g=Array.from({length:22},()=>[]),deg=new Uint8Array(22);
const edge=(a,b)=>{g[a].push(b);g[b].push(a);};
for(let v=1;v<n;v++)edge(v,v+1);
for(let j=0;j<T.length;j++){
 for(const v of T[j])assert(!T[j].includes(v+1));
 for(const v of F[j]){assert(T[j].includes(v));deg[v]++;deg[14+j]++;edge(v,14+j);}
}
for(let i=1;i<22;i++)assert.equal(deg[i]%2,Number(i<=13&&i!==z));
const bypass=(k,rows)=>rows.map((a,j)=>a.includes(k-1)&&a.includes(k+1)?j:-1).filter(j=>j>=0);
assert.deepEqual([2,6,10].map(k=>bypass(k,T)),[[1],[2],[3]]);
assert.equal(bypass(z,F).length,0);
for(let a=0;a<T.length;a++)for(let b=0;b<T.length;b++)if(a!==b)
 assert(T[a].filter(v=>T[b].includes(v+1)).length<=1);
const keep=[...Array(13)].reduce((m,_,i)=>i+1===z?m:m|(1<<(i+1)),0),lengths=[];
function dfs(v,s,len){
 if(v===n){if((s&keep)===keep)lengths.push(len);return;}
 for(const w of g[v])if(!(s&(1<<w)))dfs(w,s|(1<<w),len+1);
}
dfs(1,2,1);
assert.deepEqual(lengths.sort((a,b)=>a-b),[13,17,17,17,18,18]);
console.log({sourcePath:13,longerPathsInSelector:5,lengths});