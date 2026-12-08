"use strict";
// Exact validation of deletion-loss and breadth distributions; no dependencies.
const comb=(n,k)=>{if(k<0||n<k)return 0;let x=1;for(let j=1;j<=k;j++)x=x*(n-j+1)/j;return Math.round(x)};
function bd(a,c=false){let b=10000;for(let i=0;i<a.length;i++)for(let j=0;j<i;j++)b=Math.min(b,Math.abs(a[i]-a[j])+(c?Math.min(i-j,a.length-i+j):i-j));return b;}
function deficit(a,g,k){const m=a.length;let total=0;for(let v=m-k+1;v<=m;v++){const i=a.indexOf(v);let z=0;for(let j=0;j<m;j++)if(a[j]>v||(i<g?i<j&&j<g:g<=j&&j<i))z++;total+=comb(m-1-z,k-1-z);}return total;}
const parents=[[2,[16,3,8,21,13,5,18,10,2,15,7,20,12,4,17,9,14,1,6,19,11]],[3,[5,18,10,23,2,15,7,20,12,4,17,9,22,14,1,6,19,11,24,16,3,8,21,13]],[4,Array.from({length:34},(_,i)=>i*13%34+1)],[5,Array.from({length:55},(_,i)=>i*21%55+1)]];
const out=[];
for(const [k,p] of parents){const m=p.length,n=m+1,counts=Array(k+3).fill(0),b0=bd(p,true);if(b0<2*k)throw Error("parent breadth");
  let sum=0;
  for(let r=0;r<m;r++){const a=p.slice(r).concat(p.slice(0,r));for(let g=0;g<=m;g++){
    const child=a.slice(0,g).concat([n],a.slice(g)),b=bd(child),x=deficit(a,g,k),v=b<=k+1?comb(n-b,k+1-b):0;
    if(x!==v)throw Error("loss: "+[m,k,r,g,b,x,v]);sum+=x;counts[Math.min(b,k+2)]++;
  }}
  for(let b=2;b<=k+1;b++)if(counts[b]!== (b-1)*(2*n-b))throw Error("distribution: "+[m,k,b,counts[b]]);
  if(sum!==2*n*comb(n,k-1)-2*comb(n+1,k-1))throw Error("sum: "+[m,k,sum]);
  out.push({m,k,parentBreadth:b0,children:m*n,loss:sum});
}
function literal(a,k){const seen=new Set();function f(i,D){if(D.length===k){const p=a.filter((_,j)=>!D.includes(j)),s=[...p].sort((x,y)=>x-y);seen.add(p.map(x=>s.indexOf(x)).join(","));return;}for(let j=i;j<=a.length-k+D.length;j++)f(j+1,[...D,j]);}f(0,[]);return seen.size;}
for(const a of [[5,18,10,23,2,15,7,20,12,4,17,9,22,14,1,6,19,11,24,16,3,8,21,13],[5,18,10,23,2,15,7,20,12,25,4,17,9,22,14,1,6,19,11,24,16,3,8,21,13]])if(literal(a,4)!==comb(a.length,4))throw Error("four deletions");
console.log(JSON.stringify(out));console.log("Both winning rows distinguish every four-deletion set.");
