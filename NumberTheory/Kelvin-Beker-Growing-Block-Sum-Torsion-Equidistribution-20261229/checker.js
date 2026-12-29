"use strict";
let seed=0x8c01cae7;function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function choose(n,k){let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);return z}
function add(x,y,mod){let z=0,m=1;for(let p of mod){z+=((x%p+y%p)%p)*m;x=Math.floor(x/p);y=Math.floor(y/p);m*=p;}return z}
let fixtures=0,large=0,pair=0,zero=0,torsion=0;
let modlists=[];for(let a=2;a<=20;a++)for(let b=1;b<=5;b++)modlists.push(b===1?[a]:[a,b]);modlists.push([2,2,2],[2,2,2,2],[2,2,2,2,2],[2,2,2,4]);for(let mod of modlists){let N=mod.reduce((a,b)=>a*b,1);if(N<6)continue;
for(let trial=0;trial<25;trial++){let all=Array.from({length:N},(_,i)=>i);for(let i=N-1;i>0;i--){let j=rng(i+1);[all[i],all[j]]=[all[j],all[i]];}
let s=rng(Math.floor(N/4)+1),T=all.slice(s),max=Math.min(9,Math.floor(N/2)-s),M=T.length;let dp=Array.from({length:max+1},()=>Array(N).fill(0n));dp[0][0]=1n;
for(let x of T)for(let k=max;k>=1;k--)for(let y=0;y<N;y++)dp[k][add(y,x,mod)]+=dp[k-1][y];
let fixed=Array(N).fill(0);for(let x=0;x<N;x++)fixed[add(x,x,mod)]++;
for(let k=2;k<=max;k++){let C=choose(M,k);for(let y=0;y<N;y++){let v=dp[k][y],NN=BigInt(N),w=BigInt(s+k-1);
if(k>=3){if(v*NN*(NN-w)>C*NN*NN)throw Error("upper");if(v*NN*BigInt(M-k+2)<C*BigInt(M-k+2-(s+k-1)))throw Error("lower");large++;}
else{let q=BigInt(N-fixed[y]);if(q===0n){if(v!==0n)throw Error("zero");zero++;}else{if(2n*q<NN)throw Error("half");if(2n*v>q||2n*v<q-2n*BigInt(s))throw Error("pair count");if(fixed[y]>0)torsion++;}pair++;}
}}fixtures++;}}
console.log(JSON.stringify({fixtures,large,pair,zero,torsion}));
