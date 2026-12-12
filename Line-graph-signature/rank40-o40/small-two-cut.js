"use strict";
// Prefix symmetry, girth pruning and exact isomorphism; see README for completeness.
function ports16(T){let n=T.length;
let reps=[],keys=new Map(),adj=Array(n).fill(0),D=Array(n).fill(0);
function invariant(A){let c=[];
for(let v=0;v<n;v++){let mask=1<<v,layer=mask,z=[];while(layer){let d=0;for(let w=0;w<n;w++)if(layer>>w&1)d|=A[w];d&=~mask;z.push(layer.toString(2).replaceAll('0','').length);mask|=d;layer=d}c.push(z.join(''))}return c.sort().join('|')}
function iso(A,B){let a=Array(n).fill(-1),used=0;
function f(k){if(k===n)return true;let v=-1,s=-1;for(let w=0;w<n;w++)if(a[w]<0){let p=0;for(let u=0;u<n;u++)if(a[u]>=0&&(A[w]>>u&1))p++;if(p>s){v=w;s=p}}
for(let w=0;w<n;w++)if(!(used>>w&1)&&Array.from({length:n},(_,u)=>a[u]<0||(A[v]>>u&1)===(B[w]>>a[u]&1)).every(Boolean)){a[v]=w;used|=1<<w;if(f(k+1))return true;used&=~(1<<w);a[v]=-1}return false}
return f(0)}
function rec(v){if(v===n){let sig=invariant(adj),list=keys.get(sig)||[];if(list.some(a=>iso(a,adj)))return;let A=adj.slice();list.push(A);keys.set(sig,list);reps.push(A.flatMap((a,x)=>Array.from({length:n-x-1},(_,i)=>x+i+1).filter(y=>a>>y&1).map(y=>[x,y])));return}
let map=new Map();for(let u=v+1;u<n;u++)if(D[u]<T[u]){let k=adj[u]+(T[u]<<n);if(!map.has(k))map.set(k,[]);map.get(k).push(u)}
let blocks=[...map.values()];
function would(v,u){let reached=1<<v,front=reached;for(let j=0;j<4;j++){let next=0;for(let x=0;x<n;x++)if(front>>x&1)next|=adj[x];if(next>>u&1)return true;front=next&~reached;if(!front)return false;reached|=front}return false}
function fill(i,k){if(!k){rec(v+1);return}if(i>=blocks.length)return;let L=blocks[i];let added=0;for(let j=0;j<=Math.min(k,L.length);j++){if(j){let u=L[j-1];if(would(v,u))break;adj[u]|=1<<v;adj[v]|=1<<u;D[u]++;added++}fill(i+1,k-j)}for(let j=0;j<added;j++){let u=L[j];adj[u]&=~(1<<v);adj[v]&=~(1<<u);D[u]--}}
fill(0,T[v]-D[v])}
rec(0);return reps}




const seeds=ports16([2,2,...Array(14).fill(3)]);
const stats=[];
for(const E of seeds){
 const n=16, adj=Array.from({length:n},()=>[]);
 E.forEach(([u,v],i)=>{adj[u].push([v,i]);adj[v].push([u,i]);});
 const hex=[];
 for(let a=0;a<n;a++){
  function rec(P,M){
   const u=P.at(-1);
   if(P.length===6){
    const e=adj[u].find(([v])=>v===a);
    if(e&&P[1]<u)hex.push(M|(1<<e[1]));
    return;
   }
   for(const [v,j] of adj[u])if(v>a&&!P.includes(v))rec([...P,v],M|(1<<j));
  }
  rec([a],0);
 }
 const endpoints=E.map(([u,v])=>((1<<u)|(1<<v)));
 let tests=0,passes=0;
 const pop=x=>{let c=0;while(x){x&=x-1;c++;}return c;};
 function disjoint(i,V,M,k){
  if(!k){tests++;if(hex.every(m=>pop(m&M)>=3))passes++;return;}
  for(;i<=E.length-k;i++)if(!(V&endpoints[i]))disjoint(i+1,V|endpoints[i],M|(1<<i),k-1);
 }
 disjoint(0,0,0,4);
 stats.push([hex.length,tests,passes]);
}
const expected=[[18,2355,0],[13,2355,0],[16,2355,0],[14,2355,0],[18,2355,0],[16,2354,0],[20,2366,0]];
if(JSON.stringify(stats)!==JSON.stringify(expected))throw Error("motif replay");
for(const s of stats)console.log(s.join(" "));
