// All-length exact finite-state certificate for bounded-degree GEL counterexamples.
// No numeric rounding, no randomness, no unbounded search; pattern occupancy only.
"use strict";
// phase, gadget offset from bucket t, endpoints type/index offsets, is-backbone
const E=[
 [0,0,"c",0,"c",1,1],
 [15,2,"c",1,"x",0,0],
 [17,2,"v",0,"y",0,0],
 [21,-2,"c",0,"b",0,0],
 [24,1,"b",0,"c",2,0],
 [26,-4,"x",0,"v",0,0],
 [28,-4,"y",0,"c",1,0],
 [32,-1,"v",0,"b",0,0],
 [33,0,"v",0,"c",3,0]
];
function key(v,i){return v+":"+i}
function ind(x){return +x.split(":")[1]}
function canon(S){return [...S].sort().join(",")}
function sweep(M) {
 let active=new Set(),patterns=new Map(),out=[];
 function introduce(x){if(!active.has(x)){active.add(x);patterns.set(x,new Set([x]));}}
 for(let t=-2;t<=M+3;t++){
  for(const [phase,d,X,dx,Y,dy,backbone] of E){
   let i=t+d;if(i<0||i>(backbone?M+1:M-1))continue;
   const a=key(X,i+dx),b=key(Y,i+dy);
   introduce(a);introduce(b);
   let next=new Map();
   for(const S of patterns.values()){
    if(S.has(a)&&S.has(b))throw Error("token collision M="+M+" t="+t+" phase="+phase);
    const T=new Set(S);
    if(T.has(a)||T.has(b)){T.add(a);T.add(b);}
    next.set(canon(T),T);
   }
   patterns=next;
  }
  const forget=x=>ind(x)<=t-4;
  active=new Set([...active].filter(x=>!forget(x)));
  let next=new Map();
  for(const S of patterns.values()){
   const T=new Set([...S].filter(x=>!forget(x)));
   if(T.size)next.set(canon(T),T);
  }
  patterns=next;
  const norm=x=>key(x.split(":")[0],ind(x)-t);
  const A=[...active].map(norm).sort();
  const P=[...patterns.values()].map(S=>[...S].map(norm).sort().join(",")).sort();
  out.push({t,A,P,state:JSON.stringify([A,P])});
 }
 return out;
}
// The proof requires only M=1..8: for M>=8 all initial buckets through t=4
// are identical, the normalized full-bucket transition from t=4 to t=5
// is fixed, and the normalized final six buckets are identical to M=8.
for(let M=1;M<=7;M++)sweep(M);
const out=sweep(8),find=t=>out.find(s=>s.t===t),a=find(4),b=find(5);
if(a.state!==b.state)throw Error("bulk fixed point not attained");
const ix=new Map(a.A.map((x,i)=>[x,i]));
const masks=a.P.map(s=>s.split(",").reduce((m,x)=>m|(1<<ix.get(x)),0).toString(16)).sort();
const exp=["10010000","1001401","1003e6","1409","20020000","2002342","203343","3343","3e2","3e6","40043a4","401409","43e6","463e6","63e6","8008800","808810","843e6","8810"];
if(JSON.stringify(masks)!==JSON.stringify(exp))throw Error("fixed point masks mismatch");
const expectedA=["b:-1","b:-2","b:-3","b:0","b:1","c:-1","c:-2","c:-3","c:0","c:1","c:2","c:3","v:-1","v:-2","v:-3","v:0","v:1","v:2","x:-1","x:-2","x:-3","x:0","x:1","x:2","y:-1","y:-2","y:-3","y:0","y:1","y:2"];
if(JSON.stringify(a.A)!==JSON.stringify(expectedA))throw Error("fixed point active mismatch");
console.log(JSON.stringify({PASS:true,small_instances:7,certificate_instance:8,fixed_active:a.A.length,fixed_patterns:a.P.length,table:out.map(s=>[s.t,s.A.length,s.P.length])}));
// Independent direct DFS diagnostics for arbitrary sample lengths, with no
// state compression. This section is NOT needed for the inductive certificate.
function direct(M){
 const vtx=new Map(),adj=[];
 function id(x){if(!vtx.has(x)){vtx.set(x,adj.length);adj.push([])}return vtx.get(x)}
 for(let t=-2;t<=M+3;t++)for(const [phase,d,X,dx,Y,dy,backbone]of E){
  const i=t+d;if(i<0||i>(backbone?M+1:M-1))continue;
  const a=id(key(X,i+dx)),b=id(key(Y,i+dy)),l=40*t+phase;
  adj[a].push([b,l]);adj[b].push([a,l]);
 }
 let count=0;
 for(let s=0;s<adj.length;s++){
  const vis=new Uint8Array(adj.length),seen=new Uint8Array(adj.length);
  vis[s]=1;
  function dfs(u,m){
   for(const [v,l]of adj[u])if(l>=m&&!vis[v]){
    if(seen[v])throw Error("direct duplicate M="+M+" s="+s+" v="+v);
    seen[v]=1;vis[v]=1;count++;dfs(v,l);vis[v]=0;
   }
  }
  dfs(s,-Infinity);
 }
 if(adj.length!==5*M+3||adj.reduce((s,A)=>s+A.length,0)!==2*(9*M+2)||Math.max(...adj.map(A=>A.length))>7)throw Error("graph dimensions");
 return count;
}
let total=0;for(let M=1;M<=100;M++)total+=direct(M);
console.log(JSON.stringify({direct_PASS:true,sample_lengths:100,monotone_path_states:total}));
