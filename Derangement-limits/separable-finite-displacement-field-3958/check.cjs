"use strict";
const N=8;
const levels=Array.from({length:N+1},()=>[]);
levels[1].push([]);
for (let n=2;n<=N;n++){
  function extend(rem,cur){
    if(!rem){if(cur.length>=2) levels[n].push(cur.slice());return;}
    for(let k=1;k<=Math.min(rem,n-1);k++)
      for(const t of levels[k]){cur.push([k,t]);extend(rem-k,cur);cur.pop();}
  }
  extend(n,[]);
}
function ds(t,plus){
 if(!t.length)return [0];
 let out=[],left=0;
 const n=t.reduce((z,[k])=>z+k,0);
 for(const [k,b] of t){const off=plus?0:n-k-2*left;out.push(...ds(b,!plus).map(v=>v+off));left+=k;}
 return out;
}
const targets=[[-4,1],[-3,0,2],[-2,2],[0],[1,2,4]];
let rows=0, overlaps=0, decompositions=0;
for(let n=2;n<=N;n++)for(const t of levels[n]){
 let left=0;
 const children=t.map(([k,b])=>{const r=ds(b,true).map(v=>v+n-k-2*left);left+=k;return [left,r];});
 const direct=ds(t,false);
 if(direct.some((v,i)=>v!==children.flatMap(z=>z[1])[i]))throw Error('displacement recursion');
 for(let i=0;i<children.length-1;i++){
   const cut=n-2*children[i][0];
   if(children.slice(0,i+1).some(a=>a[1].some(v=>v<cut+1)))throw Error('left cut separation');
   if(children.slice(i+1).some(a=>a[1].some(v=>v>cut-1)))throw Error('right cut separation');
   decompositions++;
 }
 for(const S of targets)for(let x=-10;x<=10;x++){
  const hit=v=>S.includes(v+x);
  const m=children.filter(a=>a[1].some(hit)).length;
  if((m>0)!==direct.some(hit)||Math.max(0,m-1)!==m-Number(direct.some(hit)))throw Error('union loss');
  if(m>=2){
    if(!children.slice(0,-1).some(a=>S[0]-x<=n-2*a[0]&&n-2*a[0]<=S.at(-1)-x))throw Error('missing cut');
    overlaps++;
  }
  rows++;
 }
}
let fullSupportFixtures=0;
const coords=[-3,-2,-1,1,2,3];
for(let mask=0; mask<1<<coords.length; mask++){
 const A=[0], B=[];
 coords.forEach((d,i)=>((mask>>i)&1?B:A).push(d));
 const id=n=>n===1?[]:Array.from({length:n},()=>[1,[]]);
 const M=4;
 const result=new Set();
 for(const b of B){
   const [m,n]=b>0?[M,b]:[-b,M];
   const t=[[m,id(m)],[n,id(n)]];
   for(const d of ds(t,false))result.add(d);
 }
 if(A.some(d=>result.has(d))||B.some(d=>!result.has(d)))throw Error('support witness');
 fullSupportFixtures++;
}
console.log(JSON.stringify({N,counts:levels.slice(1).map(a=>a.length),decompositions,rows,overlaps,fullSupportFixtures}));
