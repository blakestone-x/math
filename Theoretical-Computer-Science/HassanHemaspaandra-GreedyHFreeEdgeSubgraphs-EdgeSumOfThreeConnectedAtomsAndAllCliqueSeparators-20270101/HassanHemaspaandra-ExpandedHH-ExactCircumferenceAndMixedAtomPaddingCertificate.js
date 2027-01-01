// Exact finite tests of new localization and branch-padding cases.
"use strict";
const assert=(b,m)=>{if(!b)throw Error(m)};
const key=(a,b)=>a<b?a+","+b:b+","+a;
const edge=(s)=>s.split(",").map(Number);
const adj=(N,es)=>{const A=Array.from({length:N},()=>new Set());for(const e of es){const[a,b]=typeof e==="string"?edge(e):e;A[a].add(b);A[b].add(a)}return A};
function embeddings(H,G){ // number of injective non-induced embeddings
 const n=H.length,N=G.length,q=Array.from({length:n},(_,i)=>i).sort((a,b)=>H[b].size-H[a].size),P=Array(n).fill(-1),used=Array(N).fill(false);let count=0;
 function dfs(k){if(k===n){count++;return}const i=q[k];for(let v=0;v<N;v++)if(!used[v]&&G[v].size>=H[i].size&&[...H[i]].every(j=>P[j]<0||G[v].has(P[j]))){P[i]=v;used[v]=true;dfs(k+1);used[v]=false;P[i]=-1}}
 dfs(0);return count;
}
// K2,3 port-module test: exhaustive candidate non-induced injective embeddings.
const K23=[[0,2],[0,3],[0,4],[1,2],[1,3],[1,4]],HK=adj(5,K23),port0=[0,2],port1=[1,3];
let moduleChecks=0,orderChecks=0;
for(const B of [{n:4,E:[[0,1],[0,2],[0,3]]},{n:8,E:Array.from({length:8},(_,i)=>[i,(i+1)%8])}]){
 let N=2*B.n,F=[],modules=[];
 for(const[u,v]of B.E){const x=[2*u,2*v,2*u+1,2*v+1,N++],E=K23.map(([a,b])=>key(x[a],x[b]));modules.push(E);F.push(...E.filter(e=>e!==key(2*u,2*u+1)&&e!==key(2*v,2*v+1)))}
 const S=Array.from({length:B.n},(_,i)=>key(2*i,2*i+1)),G=[...F,...S];assert(new Set(G).size===G.length,"simple K23");
 assert(embeddings(HK,adj(N,G))===12*B.E.length,"rogue K23 copy");moduleChecks++;
 const A=adj(B.n,B.E);for(let trial=0;trial<12;trial++){const order=Array.from({length:B.n},(_,i)=>trial%2?B.n-1-i:(i+trial)%B.n),kept=new Set(),I=new Set();for(const e of [...F,...order.map(i=>S[i])])if(!modules.some(M=>M.every(q=>q===e||kept.has(q))))kept.add(e);for(const v of order)if(![...A[v]].some(w=>I.has(w)))I.add(v);assert(order.every(v=>I.has(v)===kept.has(S[v])),"K23 simulation");orderChecks++}
}
// Mixed pattern: root triangle 012; K4 on 0134, K4 on 3456, triangle on 127.
const cl=v=>v.flatMap((x,i)=>v.slice(i+1).map(y=>[x,y]));
const Hedges=[...new Set([...cl([0,1,2]),...cl([0,1,3,4]),...cl([3,4,5,6]),...cl([1,2,7])].map(e=>key(...e)))],H=adj(8,Hedges);
const core=[[0,1],[1,2],[2,3],[0,3],[0,2]];
let N=4,fill=[];
for(const[a,b]of core){const c=N++,d=N++,e=N++,f=N++,g=N++;for(const E of [cl([a,b,c,d]),cl([c,d,e,f]),cl([a,b,g])])for(const[u,v]of E)if(key(u,v)!==key(a,b))fill.push(key(u,v))}
fill=[...new Set(fill)];assert(N===29,"branch count");
let subChecks=0;
for(let mask=0;mask<32;mask++){const es=core.filter((_,i)=>mask>>i&1),A=adj(4,es);let tri=false;for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)for(let c=b+1;c<4;c++)if(A[a].has(b)&&A[b].has(c)&&A[c].has(a))tri=true;
 const has=embeddings(H,adj(N,[...fill,...es.map(e=>key(...e))]))>0;assert(has===tri,"edge-rooted mixed atom padding");subChecks++}
console.log("PASS K2,3 module enumerations",moduleChecks,"ordered signals",orderChecks,"mixed repeated atom padding all subsets",subChecks);
// PASS K2,3 module enumerations 2 ordered signals 24 mixed repeated atom padding all subsets 32
