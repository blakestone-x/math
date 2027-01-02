// Exact finite test of mixed-degree P/N graph realizations.
// Each checked signal has private supports; every other vertex is internal.
const assert=require('node:assert/strict');
function construct(p,q,t,neg){
 let n=t,E=[];let v=()=>n++,arc=(a,b)=>E.push([a,b]);
 function H(source){
  let A=Array.from({length:q},v),B=Array.from({length:p},v);
  for(let a of A)for(let b of B)arc(a,b);return source?A[0]:B[0]
 }
 function sink(){
  if(p>=2)return H(false);
  let u=v();for(let i=0;i<q;i++)arc(v(),u);return u
 }
 function source(){
  if(p>=2)return H(true);
  let u=v(),a=v();for(let i=0;i<q-1;i++)arc(v(),u);
  arc(u,a);arc(a,sink());return a
 }
 for(let x=0;x<t;x++){
  for(let j=0;j<q;j++)arc(source(),x);
  for(let j=0;j<p;j++)arc(x,sink());
 }
 if(p>=2){
  if(!neg){let c=v();for(let j=0;j<q-1;j++)arc(source(),c);
    for(let x=0;x<t;x++)arc(x,c)
  }else{let c=v(),d=v();arc(c,d);for(let j=0;j<q-1;j++)arc(source(),d);
    for(let j=0;j<p-2;j++)arc(c,sink());for(let x=0;x<t;x++)arc(c,x)}
 }else{
  if(!neg){let c=v();for(let j=0;j<q-1;j++)arc(v(),c);
   for(let x=0;x<t;x++)arc(c,x)
  }else{let c=v(),d=v();for(let j=0;j<q-1;j++)arc(v(),d);arc(d,c);
   for(let x=0;x<t;x++)arc(c,x)}
 }
 let G=Array.from({length:n},()=>[]),O=Array.from({length:n},()=>[]);
 for(let [a,b] of E){O[a].push(b);G[a].push(b);G[b].push(a)}
 return{G,O}
}
function solve(G,O,p,q,mask,t){
 const n=G.length,a=Array(n).fill(-1);for(let i=0;i<t;i++)a[i]=mask>>i&1;
 function possible(i,c){
  let opp=0;for(let j of (c?O[i]:G[i]))if(a[j]!==c)opp++;
  return opp>=(c?p:q)
 }
 function go(a0){const old=a.slice();for(let i=0;i<n;i++)a[i]=a0[i];
  let change=true;while(change){change=false;for(let i=0;i<n;i++){
   if(a[i]>=0){if(!possible(i,a[i])){for(let j=0;j<n;j++)a[j]=old[j];return false}}
   else{let f=possible(i,0),g=possible(i,1);
    if(!f&&!g){for(let j=0;j<n;j++)a[j]=old[j];return false}
    if(f!==g){a[i]=g?1:0;change=true}
   }
  }}
  let k=a.indexOf(-1);if(k<0){for(let j=0;j<n;j++)a[j]=old[j];return true}
  let b=a.slice();b[k]=0;if(go(b)){for(let j=0;j<n;j++)a[j]=old[j];return true}
  b[k]=1;let ok=go(b);for(let j=0;j<n;j++)a[j]=old[j];return ok
 }
 return go(a.slice())
}
let checks=0;
for(let p=1;p<=4;p++)for(let q=1;q<=4;q++)if(p+q>2)
 for(let t=1;t<=3;t++)for(let neg of [false,true]){
  const{G,O}=construct(p,q,t,neg);
  assert(G.every((xs,i)=>!xs.includes(i)&&new Set(xs).size===xs.length));
  let mark=Array(G.length).fill(-1),long=Array(G.length).fill(-1),vis=Array(G.length).fill(false);
  function height(i){if(long[i]>=0)return long[i];assert(!vis[i]);vis[i]=true;
    long[i]=O[i].reduce((m,j)=>Math.max(m,1+height(j)),0);vis[i]=false;return long[i]}
  assert(Math.max(...G.map((_,i)=>height(i)))<=(p===1?4:2));
  for(let i=0;i<G.length;i++)if(mark[i]<0){mark[i]=0;let Q=[i];for(let j of Q)for(let k of G[j]){if(mark[k]<0){mark[k]=1-mark[j];Q.push(k)}assert.notEqual(mark[k],mark[j])}}
  for(let mask=0;mask<2**t;mask++){assert.equal(solve(G,O,p,q,mask,t),neg?mask!==2**t-1:mask!==0);checks++}
 }
console.log('PASS '+checks+' exact pinned assignments, parameters 1..4, arity 1..3, positive/negative clauses; full bipartite DAG and directed path length bound.');
