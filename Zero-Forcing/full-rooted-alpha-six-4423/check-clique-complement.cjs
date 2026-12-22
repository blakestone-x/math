// Exact order-type guard for two outside adjacent vertices with two core neighbors each.
// All gap coordinates >=4 obey the path recurrence, so only 0..3 are scanned.
const assert = require('node:assert/strict');
const add=(a,b,f=1n,k=0)=>{const c=Array(Math.max(a.length,b.length+k)).fill(0n);a.forEach((x,i)=>c[i]+=x);b.forEach((x,i)=>c[i+k]+=f*x);while(c.length>1&&c.at(-1)===0n)c.pop();return c;};
const mul=(a,b)=>{const c=Array(a.length+b.length-1).fill(0n);a.forEach((x,i)=>b.forEach((y,j)=>c[i+j]+=x*y));return c;};
const p=[[1n],[1n,1n]];
for(let n=2;n<=24;n++)p.push(add(p[n-1],p[n-2],1n,1));
function omit(n,S){const a=[...new Set(S)].filter(x=>0<=x&&x<n).sort((x,y)=>x-y);let ans=[1n],prev=-1;for(let v of a){ans=mul(ans,p[v-prev-1]);prev=v;}return mul(ans,p[n-prev-1]);}
function bad(n,U){const [i,j]=U.slice().sort((a,b)=>a-b);if(j===i+1)return [0n];return add([0n],omit(n,[i-1,i,i+1,j-1,j,j+1]),1n,2);}
let profiles=0,coefficients=0,minMargin=null,counts={};
for(let r=2;r<=4;r++){const pairs=[];for(let i=0;i<r;i++)for(let j=i+1;j<r;j++)pairs.push([i,j]);for(let A of pairs)for(let B of pairs){if(new Set([...A,...B]).size!==r)continue;
 const g=Array(r+1).fill(0);
 function rec(h){if(h<g.length){for(let v=0;v<=3;v++){g[h]=v;rec(h+1);}return;}
 let n=g[0],v=[];for(let i=0;i<r;i++){v.push(n);n+=1+g[i+1];}
 const U=A.map(i=>v[i]),V=B.map(i=>v[i]);let f=p[n];
 f=add(f,add(p[n],bad(n,U),-1n),1n,1);f=add(f,add(p[n],bad(n,V),-1n),1n,1);f=add(f,omit(n,[...U,...V]),1n,2);
 for(let k=0;k<p[n+2].length;k++){const margin=(f[k]||0n)-p[n+2][k];assert(margin>=0n,JSON.stringify({r,g,A,B,n,k}));coefficients++;if(minMargin===null||margin<minMargin)minMargin=margin;}
 profiles++;counts[r]=(counts[r]||0)+1;
 }rec(0);
}}
console.log(JSON.stringify({profiles,counts,coefficients,minMargin:String(minMargin)}));
