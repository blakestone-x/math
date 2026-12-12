"use strict";
// Prefix-row enumeration with degree-class symmetry and exact graph isomorphism.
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




const reps=ports16([2,2,...Array(12).fill(3)]);
if(reps.length!==1)throw Error("shore count");
const [E]=reps;
const adj=Array.from({length:14},()=>[]);
E.forEach(([u,v],i)=>{adj[u].push([v,i]);adj[v].push([u,i]);});
const hex=[];
for(let a=0;a<14;a++){
  function rec(path,mask){
    const u=path.at(-1);
    if(path.length===6){
      const e=adj[u].find(([v])=>v===a);
      if(e&&path[1]<u)hex.push(mask|(1<<e[1]));
      return;
    }
    for(const [v,j] of adj[u])if(v>a&&!path.includes(v))rec([...path,v],mask|(1<<j));
  }
  rec([a],0);
}
let triples=0,hits=0;
for(let i=0;i<E.length;i++)for(let j=i+1;j<E.length;j++)for(let k=j+1;k<E.length;k++){
  if(new Set([...E[i],...E[j],...E[k]]).size!==6)continue;
  triples++;
  if(hex.every(m=>m&((1<<i)|(1<<j)|(1<<k))))hits++;
}
if(hex.length!==20||triples!==552||hits!==0)throw Error("shore receipt");
console.log(reps.length,hex.length,triples,hits);
