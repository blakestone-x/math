'use strict';
console.log(JSON.stringify((()=>{
const E=[];for(let u=0;u<6;u++)for(let v=u+1;v<6;v++)E.push([u,v]);
const pop=new Uint8Array(1<<15);for(let i=1;i<pop.length;i++)pop[i]=pop[i>>1]+(i&1);
function perm(a){return a.length?a.flatMap((v,i)=>perm(a.filter((_,j)=>i!==j)).map(x=>[v,...x])):[[]]}
const maps=perm([0,1,2,3,4,5]).map(p=>E.map(([u,v])=>1<<E.findIndex(([a,b])=>a===Math.min(p[u],p[v])&&b===Math.max(p[u],p[v]))));
const incident=E.map(([u,v])=>E.reduce((mask,[a,b],j)=>mask|(u===a||u===b||v===a||v===b?1<<j:0),0));
const bin=Array.from({length:16},(_,n)=>Array.from({length:16},(_,k)=>{if(k>n)return 0;let x=1;for(let i=1;i<=k;i++)x=x*(n-i+1)/i;return x}));
function connected(mask){let a=1;for(let k=0;k<6;k++)for(let i=0;i<15;i++)if(mask>>i&1){let [u,v]=E[i],b=1<<u|1<<v;if(a&b)a|=b}return a===63}
function canonical(mask){let best=1<<15;for(let map of maps){let x=0;for(let i=0;i<15;i++)if(mask>>i&1)x|=map[i];best=Math.min(best,x)}return best}
function a(mask){let t=0;for(let i=0;i<15;i++)if(mask>>i&1)t+=pop[mask&incident[i]]-1;return t/2}
function polynomial(mask,m){let Q=Array(16).fill(0),good=0;for(let d=mask;;d=(d-1)&mask){if(pop[d]<=m-5&&connected(mask^d)){good++;for(let s=d;;s=(s-1)&d){let sign=(pop[d]-pop[s])%2?-1:1,k=a(s);for(let j=0;j<=k;j++)Q[j]+=sign*bin[k][j];if(!s)break}}if(!d)break}return {N:a(mask),Q,good}}
function expand(q,k){q=q.slice();while(k--){let r=Array(q.length+1).fill(0);for(let i=0;i<q.length;i++){r[i]+=q[i];r[i+1]+=q[i]}q=r}return q}
let out=[];for(let m of [10,11]){let mp=new Map(),lab=0,conn=0;for(let g=0;g<1<<15;g++)if(pop[g]===m){lab++;if(!connected(g))continue;conn++;let k=canonical(g);mp.set(k,(mp.get(k)||0)+1)}let rows=[...mp].map(([mask,labels])=>({mask,labels,...polynomial(mask,m)}));let targetQ=m===10?[1,24,225,779,894,492,156,30,3]:[1,30,400,2698,7911,11020,8920,4696,1711,448,86,12,1],N=m===10?24:30;let target=rows.find(r=>r.N===N&&r.Q.every((v,i)=>v===(targetQ[i]||0)));if(!target)throw Error('missing winner');let eq=0,viol=0;for(let r of rows){let P=expand(targetQ,r.N-N);if(r.Q.some((v,i)=>v>(P[i]||0)))viol++;if(P.every((v,i)=>v===(r.Q[i]||0))&&r.Q.every((v,i)=>v===(P[i]||0)))eq+=r.labels}if(viol||eq!==(m===10?60:90))throw Error('failure');out.push({m,lab,conn,iso:rows.length,eq,viol,goodMasks:rows.reduce((s,r)=>s+r.good,0),target})}
return out;
})(),null,2));