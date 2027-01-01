"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>b?gcd(b,a%b):a;
function divisors(n){let ds=[1n],x=n;for(let p=2n;p*p<=x;p++)if(x%p===0n){let base=ds.slice(),e=1n;while(x%p===0n){x/=p;e*=p;for(let d of base)ds.push(d*e)}}if(x>1n)ds=ds.concat(ds.map(d=>d*x));return ds.sort((a,b)=>a<b?-1:a>b?1:0)}
function phi(n){let r=n,x=n;for(let p=2n;p*p<=x;p++)if(x%p===0n){while(x%p===0n)x/=p;r=r/p*(p-1n)}if(x>1n)r=r/x*(x-1n);return r}
function add(m,d,v){assert(v>=0n);m.set(d,(m.get(d)||0n)+v)}
function torus(m,N,h,den,e=1n){for(let u of divisors(h))if(u>1n){assert(N%(den*h)===0n);add(m,e*u,N/(den*h)*phi(u))}}
function psl(q,projective){let d=projective?1n:gcd(2n,q-1n),N=q*(q*q-1n)/d,m=new Map([[1n,1n]]);
 let p=2n;while(q%p)p++;add(m,p,q*q-1n);torus(m,N,(q-1n)/d,2n);torus(m,N,(q+1n)/d,2n);return [N,m]}
function sz(f){let q=2n**BigInt(2*f+1),r=2n**BigInt(f+1),N=q*q*(q-1n)*(q*q+1n),m=new Map([[1n,1n]]);
 add(m,2n,(q*q+1n)*(q-1n));add(m,4n,(q*q+1n)*(q*q-q));torus(m,N,q-1n,2n);torus(m,N,q-r+1n,4n);torus(m,N,q+r+1n,4n);return [N,m]}
function ree(f){let q=3n**BigInt(2*f+1),r=3n**BigInt(f+1),N=q**3n*(q**3n+1n)*(q-1n),m=new Map([[1n,1n]]);
 add(m,2n,N/(q*(q*q-1n)));add(m,3n,(q**3n+1n)*(q*q-1n));add(m,6n,N/q);add(m,9n,(q**3n+1n)*(q**3n-q*q));
 let a=(q-1n)/2n,b=(q+1n)/4n,c=q-r+1n,d=q+r+1n;torus(m,N,a,4n);torus(m,N,a,4n,2n);torus(m,N,b,24n);torus(m,N,b,8n,2n);torus(m,N,c,6n);torus(m,N,d,6n);return [N,m]}
function certificate(name,N,m){assert.equal([...m.values()].reduce((a,b)=>a+b,0n),N);let left=[...m].filter(([d,v])=>v>0n),right=divisors(N);
 let n=left.length+right.length+2,S=n-2,T=n-1,g=Array.from({length:n},()=>[]);
 function edge(u,v,c){let a=[v,c,g[v].length],b=[u,0n,g[u].length];g[u].push(a);g[v].push(b)}
 left.forEach(([d,v],i)=>edge(S,i,v));right.forEach((d,j)=>edge(left.length+j,T,phi(d)));
 let compat=0;for(let i=0;i<left.length;i++)for(let j=0;j<right.length;j++)if(right[j]%left[i][0]===0n){edge(i,left.length+j,N);compat++}
 let flow=0n;
 while(true){let lev=Array(n).fill(-1),queue=[S];lev[S]=0;for(let u of queue)for(let [v,c] of g[u])if(c&&lev[v]===-1){lev[v]=lev[u]+1;queue.push(v)}
 if(lev[T]===-1)break;let ptr=Array(n).fill(0);
 function dfs(u,f){if(u===T)return f;for(;ptr[u]<g[u].length;ptr[u]++){let e=g[u][ptr[u]],[v,c,r]=e;if(c>0n&&lev[v]===lev[u]+1){let z=dfs(v,f<c?f:c);if(z){e[1]-=z;g[v][r][1]+=z;return z}}}return 0n}
 let z;while(z=dfs(S,N))flow+=z;
 }assert.equal(flow,N);return {name,N:String(N),actualOrders:left.length,cyclicOrders:right.length,comparabilities:compat,flow:String(flow)}
}
function enumeratePrime(q,projective){let m=new Map(),mod=x=>(x%q+q)%q,inv=x=>{for(let i=1;i<q;i++)if(mod(x*i)===1)return i;throw Error("inverse")},sq=new Set(Array.from({length:q-1},(_,i)=>mod((i+1)**2)));
 function normalize(a){let f=inv(a.find(x=>x!==0));return a.map(x=>mod(x*f))}
 function mult(a,b){return normalize([a[0]*b[0]+a[1]*b[2],a[0]*b[1]+a[1]*b[3],a[2]*b[0]+a[3]*b[2],a[2]*b[1]+a[3]*b[3]].map(mod))}
 for(let a=0;a<q;a++)for(let b=0;b<q;b++)for(let c=0;c<q;c++)for(let d=0;d<q;d++){
 let M=[a,b,c,d],det=mod(a*d-b*c);if(!det||M.find(x=>x)!==1||(!projective&&!sq.has(det)))continue;
 let x=M,k=1;while(x.join(",")!=="1,0,0,1"){x=mult(x,M);k++;assert(k<=q+1)}add(m,BigInt(k),1n)}
 return m}
let report=[],matrixChecks=0;for(let q of [4,5,7,8,9,11,13,16,17,19,23,25,27,31,32,49,64,81])for(let pgl of [false,true]){
 let [N,m]=psl(BigInt(q),pgl);report.push(certificate((pgl?"PGL":"PSL")+"2("+q+")",N,m));
 if([5,7,11,13,17].includes(q)){let actual=enumeratePrime(q,pgl);assert.deepEqual([...actual].sort(),[...m].sort());matrixChecks+=Number(N)}}
for(let f of [1,2,3,4]){let [N,m]=sz(f);report.push(certificate("Sz("+2**(2*f+1)+")",N,m))}
for(let f of [1,2,3]){let [N,m]=ree(f);report.push(certificate("Ree("+3**(2*f+1)+")",N,m))}
console.log(JSON.stringify({matrixChecks,instances:report.length,report},null,2));
