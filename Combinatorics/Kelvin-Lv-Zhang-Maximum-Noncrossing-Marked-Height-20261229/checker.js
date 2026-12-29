'use strict';
const N=11, counts=Array.from({length:N+1},()=>Array(N+1).fill(0n));
let fixtures=0, arcs=0;
function check(word,n){fixtures++;let opens=[],closes=[];for(let i=0;i<2*n;i++)(word[i]===1?opens:closes).push(i);arcs+=n;let len=[],ways=[];for(let i=0;i<n;i++){let l=1,w=1n;for(let j=0;j<i;j++)if(closes[j]<opens[i]){if(len[j]+1>l){l=len[j]+1;w=ways[j]}else if(len[j]+1===l)w+=ways[j]}len.push(l);ways.push(w)}let h=Math.max(0,...len),v=n?0n:1n;for(let i=0;i<n;i++)if(len[i]===h)v+=ways[i];counts[n][h]+=v;}
function gen(n,word=[],a=0,b=0){if(b===n){check(word,n);return}if(a<n)gen(n,word.concat(1),a+1,b);if(b<a)gen(n,word.concat(-1),a,b+1);}
for(let n=0;n<=N;n++)gen(n);
function mult(a,b){let c=Array(N+1).fill(0n);for(let i=0;i<=N;i++)for(let j=0;i+j<=N;j++)c[i+j]+=(a[i]||0n)*(b[j]||0n);return c}
function div(a,b){if(b[0]!==1n)throw Error('constant');let c=Array(N+1).fill(0n);for(let i=0;i<=N;i++){c[i]=a[i]||0n;for(let j=1;j<=i;j++)c[i]-=(b[j]||0n)*c[i-j]}return c}
let f=[ [1n],[1n] ];for(let m=2;m<=N+1;m++){f.push(Array.from({length:N+1},(_,i)=>(f[m-1][i]||0n)-(i?(f[m-2][i-1]||0n):0n)))}
let comparisons=0;
for(let h=1;h<=N;h++){let g=[1n];for(let r=0;r<h;r++){g=mult(g,f[r]);g=mult(g,f[h-r]);g=div(g,f[h+1]);}g=div(g,f[h+1]);for(let n=h;n<=N;n++){if(g[n-h]!==counts[n][h])throw Error('mismatch '+n+' '+h+' '+g[n-h]+' '+counts[n][h]);comparisons++;}}
console.log(JSON.stringify({fixtures,arcs,comparisons,totals:counts.map(row=>row.reduce((a,b)=>a+b,0n).toString())}));
