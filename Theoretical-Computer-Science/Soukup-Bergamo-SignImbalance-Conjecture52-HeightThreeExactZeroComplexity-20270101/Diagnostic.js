"use strict";
const assert=(v,m)=>{if(!v)throw Error(m)};
function close(pre){const p=pre.slice();for(let k=0;k<p.length;k++)for(let j=0;j<p.length;j++)if(p[j]>>k&1)p[j]|=p[k];return p}
function LEs(pre,signed=false){const n=pre.length,N=1<<n,dp=new Float64Array(N);dp[0]=1;for(let mask=0;mask<N;mask++){if(!dp[mask])continue;for(let j=0;j<n;j++)if(!(mask>>j&1)&&(mask&pre[j])===pre[j]){let s=1;if(signed){let x=mask>>(j+1);while(x){x&=x-1;s=-s}}dp[mask|1<<j]+=s*dp[mask]}}assert(Number.isSafeInteger(dp[N-1]),"integer range");return dp[N-1]}
function leaf(pre,p){let q=pre.slice();q[p]|=1<<pre.length;q.push(0);return close(q)}
function R(pre,p0,p1){const n=pre.length,q=Array(2*n+4).fill(0);const lo=x=>4+2*x,hi=x=>5+2*x;q[1]|=1;q[2]|=1;q[3]|=2|4;for(let y=0;y<n;y++){q[hi(y)]|=1|1<<lo(y);for(let x=0;x<n;x++)if(pre[y]>>x&1)q[hi(y)]|=1<<lo(x)}q[hi(p0)]|=2;q[hi(p1)]|=4;return close(q)}
function cover(pre,u,v){if(!(pre[v]>>u&1))return false;for(let z=0;z<pre.length;z++)if((pre[v]>>z&1)&&(pre[z]>>u&1))return false;return true}
function paircount(pre){const n=pre.length;let count=0;function go(rem){if(!rem){count++;return}const u=31-Math.clz32(rem&-rem),z=rem^(1<<u);for(let v=u+1;v<n;v++)if((z>>v&1)&&(cover(pre,u,v)||cover(pre,v,u)))go(z^(1<<v))}go((1<<n)-1);return count}
let tests=0,zero=0,pos=0,neg=0;
for(let n=2;n<=5;n++){const es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);const seen=new Set();for(let mask=0;mask<1<<es.length;mask++){let pre=Array(n).fill(0);for(let k=0;k<es.length;k++)if(mask>>k&1){const [i,j]=es[k];pre[j]|=1<<i}pre=close(pre);const key=pre.join(",");if(seen.has(key))continue;seen.add(key);let max=[];for(let i=0;i<n;i++)if(pre.every(x=>!(x>>i&1)))max.push(i);
for(const p0 of max)for(const p1 of max)if(p0<p1){const a=LEs(leaf(pre,p0)),b=LEs(leaf(pre,p1)),r=R(pre,p0,p1);assert(LEs(r,true)===b-a,"signed identity");assert(paircount(r)===2,"cover pairing count");tests++;if(b===a)zero++;else if(b>a)pos++;else neg++}}}
console.log("PASS signed domino leaf transfers:",tests,"; zero:",zero,"; positive:",pos,"; negative:",neg);
