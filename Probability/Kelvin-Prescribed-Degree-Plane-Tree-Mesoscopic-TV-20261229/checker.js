"use strict";
let total=0, fixtures=0, checks=0, fails=0;
function fact(n){let z=1n;for(let i=2;i<=n;i++)z*=BigInt(i);return z}
function fall(n,a){let z=1n;for(let j=0;j<a;j++)z*=BigInt(n-j);return z}
for(let N=2;N<=9;N++){let groups=new Map();
function rec(a,left,sum){let i=a.length;if(i===N){if(left!==0)return;total++;let deg=Array(N).fill(0);for(let d of a)deg[d]++;let gkey=deg.join(",");let g=groups.get(gkey);if(!g){g={deg,n:0,balls:new Map()};groups.set(gkey,g)}g.n++;let depth=[],stack=[];for(let j=0;j<N;j++){while(stack.length && stack.at(-1).left===0)stack.pop();let dep=stack.length;if(stack.length)stack.at(-1).left--;depth.push(dep);stack.push({left:a[j]})}
for(let r=1;r<=N;r++){let prefix=a.map((d,j)=>depth[j]<r?String(d):depth[j]===r?"*":null).filter(x=>x!==null).join(",");let key=r+"|"+prefix;g.balls.set(key,(g.balls.get(key)??0)+1)}return;}
for(let d=0;d<=N-1-sum;d++){let nl=left-1+d;if(i===N-1?nl===0:nl>0)rec([...a,d],nl,sum+d)}}
rec([],1,0);fixtures+=groups.size;for(let g of groups.values()){if(BigInt(g.n)*g.deg.reduce((z,n)=>z*fact(n),1n)!==fact(N-1))fails++;for(let [key,num] of g.balls){let ds=key.split("|")[1].split(","),k=ds.filter(x=>x==="*").length;let m=ds.length-k;if(!k)continue;let counts=Array(N).fill(0);for(let x of ds)if(x!=="*")counts[Number(x)]++;let p=BigInt(k)*counts.reduce((z,c,i)=>z*fall(g.deg[i],c),1n),q=fall(N-1,m);if(BigInt(num)*q!==BigInt(g.n)*p)fails++;checks++}}}
if(fails)throw Error("prefix mismatch");
console.log(JSON.stringify({total,fixtures,checks,fails}));

