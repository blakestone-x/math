"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
function pairs(n){const p=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)p.push([i,j]);return p}
function mat(n,edges){const a=Array.from({length:n},()=>Array(n).fill(false));for(const [u,v]of edges)a[u][v]=a[v][u]=true;return a}
function edges(a){return pairs(a.length).filter(([u,v])=>a[u][v])}
function contract(a,u,v){const b=Array.from({length:a.length-1},()=>Array(a.length-1).fill(false));const f=x=>x===v?u-(u>v):x-(x>v);for(const [x,y]of edges(a)){const r=f(x),s=f(y);if(r!==s)b[r][s]=b[s][r]=true}return b}
function comb(n,k){const ans=[];function go(i,l){if(l.length===k){ans.push(l);return}for(let j=i;j<n;j++)go(j+1,l.concat(j))}go(0,[]);return ans}
const cache=new Map();
function hasMinor(a,type){const n=a.length,need=type===33?6:type===23?5:type;if(n<need)return false;let sig=edges(a).map(x=>x.join(",")).join(";"),key=type+"/"+n+"/"+sig;if(cache.has(key))return cache.get(key);let yes=false;if(type===33||type===23){for(const U of comb(n,type===33?3:2)){const vs=Array.from({length:n},(_,i)=>i).filter(i=>!U.includes(i));for(const V of comb(vs.length,3)){if(U.every(u=>V.every(v=>a[u][vs[v]])))yes=true}}}else{for(const U of comb(n,need)){if(U.every((u,i)=>U.slice(i+1).every(v=>a[u][v])))yes=true}}
if(!yes&&n>need)for(const [u,v]of edges(a)){if(hasMinor(contract(a,u,v),type)){yes=true;break}}cache.set(key,yes);return yes}
function planar(a){return !hasMinor(a,5)&&!hasMinor(a,33)}
function forest(a){const p=Array.from({length:a.length},(_,i)=>i);const find=x=>{while(p[x]!==x)x=p[x];return x};for(const [u,v]of edges(a)){const x=find(u),y=find(v);if(x===y)return false;p[x]=y}return true}
function linear(a){return forest(a)&&a.every(r=>r.filter(Boolean).length<=2)}
function join(a,s){const n=a.length;return mat(n+s,edges(a).concat(pairs(n+s).filter(([u,v])=>v>=n)))}
function cactus(a){for(const [u,v]of edges(a)){let ways=0;function dfs(x,seen){if(x===v){ways++;return}for(let y=0;y<a.length&&ways<2;y++)if(a[x][y]&&!(x===u&&y===v)&&!seen.has(y)){seen.add(y);dfs(y,seen);seen.delete(y)}}dfs(u,new Set([u]));if(ways>1)return false}return true}
function subdiv(a){const es=edges(a),n=a.length;return mat(n+es.length,es.flatMap(([u,v],i)=>[[u,n+i],[n+i,v]]))}
function outer(a){return !hasMinor(a,4)&&!hasMinor(a,23)}
function matching(a){return a.every(r=>r.filter(Boolean).length<=1)}
let cactusChecks=0,outerChecks=0;for(let n=1;n<=5;n++){const p=pairs(n);for(let mask=0;mask<2**p.length;mask++){const a=mat(n,p.filter((_,i)=>mask>>i&1));assert(cactus(join(a,1))===matching(a),"cone cactus");cactusChecks++;if(n<=4){assert(outer(subdiv(a))===cactus(a),"fully subdivided outer");outerChecks++}}}
let joins=0;for(let n=1;n<=5;n++){const p=pairs(n);for(let mask=0;mask<2**p.length;mask++){const a=mat(n,p.filter((_,i)=>mask>>i&1));assert(planar(join(a,2))===linear(a),"double apex");assert(!hasMinor(join(a,1),4)===forest(a),"single apex");joins+=2}}
function pow(x,n){return x**BigInt(n)}
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
let radix=0;
for(let n=1;n<=3;n++){const p=pairs(n);for(let hostmask=0;hostmask<2**p.length;hostmask++){const f=p.filter((_,i)=>hostmask>>i&1),m=f.length;for(const s of [1,2]){const d=pairs(n+s).filter(([u,v])=>v>=n),b=d.length,M=m+b,l=2*Math.ceil((M+2)/2),L=2*Math.ceil((l*m+M+2)/2),W=pow(2n,l)-1n,Z=pow(2n,L)-1n;let count=0n;const target=Array(m+1).fill(0n);for(let dm=0;dm<2**b;dm++)for(let fm=0;fm<2**m;fm++){const a=mat(n+s,f.filter((_,i)=>fm>>i&1).concat(d.filter((_,i)=>dm>>i&1)));if(s===1?hasMinor(a,4):!planar(a))continue;const i=b-pop(dm),j=m-pop(fm);count+=pow(Z,i)*pow(W,j);if(i===0)target[j]++}
let val=count%Z;for(let j=0;j<=m;j++){assert(val%W===target[j],"radix");val/=W}assert(val===0n,"carry");radix++}}}
let leaf=0;for(let n=1;n<=3;n++){const p=pairs(n);for(let h=0;h<2**p.length;h++){const es=p.filter((_,i)=>h>>i&1);let S=0n;const t=3*(n+es.length+2);let span=0n;for(let u=0;u<2**n;u++){const allowed=es.filter(([x,y])=>(u>>x&1)&&(u>>y&1));for(let a=0;a<2**allowed.length;a++){const e=allowed.filter((_,i)=>a>>i&1);if(!forest(mat(n,e)))continue;S+=pow(3n,t*pop(u))*pow(2n,t*(n-pop(u)));if(u===2**n-1)span++}}assert(S/pow(3n,t*n)===span,"leaf floor");leaf++}}
console.log("PASS apex minor equivalences:",joins,"; exact two-radix decoders:",radix,"; leaf-floor identities:",leaf,"; cone cactus:",cactusChecks,"; fully subdivided outerplanar:",outerChecks);
