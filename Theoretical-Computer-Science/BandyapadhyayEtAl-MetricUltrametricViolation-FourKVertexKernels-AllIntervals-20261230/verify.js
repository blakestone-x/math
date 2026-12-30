"use strict";
const assert=require("assert");
let seed=7123984;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let stats={metric:0,ultrametric:0,mandatory:0,feasible:0,impossible:0,restrictedSupports:0,rankTransfers:0,improvedBoundEquality:0,strictBudgetRejects:0};
function solve(n,D,A,B,ultra){
  const pairs=[],id=Array.from({length:n},()=>Array(n).fill(-1));
  for(let a=0;a<n;a++)for(let b=a+1;b<n;b++){id[a][b]=id[b][a]=pairs.length;pairs.push([a,b]);}
  const m=pairs.length,J=new Set();for(let e=0;e<m;e++)if(D[e]<A[e]||D[e]>B[e])J.add(e);
  const opt=pairs.map((_,i)=>i).filter(e=>!J.has(e));
  const all=[...Array(n).keys()];
  const bit=(e,S)=>S.has(e)||J.has(e);
  function bounds(e,S){return bit(e,S)?[A[e],B[e]]:[D[e],D[e]]}
  function good(V,S, mode=ultra, ranks=null){
    const h=V.length, d=Array.from({length:h},()=>Array(h).fill(0));
    for(let a=0;a<h;a++)for(let b=a+1;b<h;b++){
      const e=id[V[a]][V[b]],u=bounds(e,S)[1];d[a][b]=d[b][a]=ranks?ranks.get(u):u;
    }
    for(let c=0;c<h;c++)for(let a=0;a<h;a++)for(let b=0;b<h;b++)
      d[a][b]=Math.min(d[a][b],mode?Math.max(d[a][c],d[c][b]):d[a][c]+d[c][b]);
    for(let a=0;a<h;a++)for(let b=a+1;b<h;b++){
      const v=bounds(id[V[a]][V[b]],S)[0];if(d[a][b]<(ranks?ranks.get(v):v))return false;
    }
    return true;
  }
  function supports(E, fn){for(let mask=0;mask<2**E.length;mask++){const S=new Set();for(let i=0;i<E.length;i++)if(mask&(1<<i))S.add(E[i]);fn(S);}}
  const empty=new Set();
  const triangles=[];
  for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)
    if(!good([a,b,c],empty))triangles.push([a,b,c]);
  const F=new Set(), U=new Set();
  for(const e of J)for(const v of pairs[e])U.add(v);
  let p=0, allForced=false;
  for(const [a,b,c] of triangles){
    const E=[id[a][b],id[a][c],id[b][c]].filter(e=>!J.has(e));
    if(!E.length){allForced=true;break}
    if(E.every(e=>!F.has(e))){p++;for(const e of E)F.add(e);U.add(a);U.add(b);U.add(c)}
  }
  let global=Infinity;
  supports(opt,S=>{if(S.size+J.size<global&&good(all,S))global=S.size+J.size});
  stats[ultra?"ultrametric":"metric"]++;
  if(J.size)stats.mandatory++;
  if(global===Infinity)stats.impossible++;else stats.feasible++;
  if(allForced){assert.equal(global,Infinity);return}
  const badSet=new Set(),H=new Map();
  for(const z of all.filter(v=>!U.has(v))){
    const E=[];let bad=false;
    for(const f of F){
      const [a,b]=pairs[f];
      if(good([a,b,z],empty))continue;
      if(!good([a,b,z],new Set([f]))){bad=true;break}
      E.push(f);
    }
    if(bad)badSet.add(z);else H.set(z,E);
  }
  const M=new Map();
  function aug(z,seen){for(const f of H.get(z)){if(seen.has(f))continue;seen.add(f);if(!M.has(f)||aug(M.get(f),seen)){M.set(f,z);return true;}}return false}
  for(const z of H.keys())aug(z,new Set());
  const matchW=new Set(M.values()),R=[...H.keys()].filter(z=>!matchW.has(z)),Y=[...new Set([...U,...badSet,...matchW])];
  const reachW=new Set(R),reachF=new Set();
  for(let i=0;i<R.length;i++){const z=R[i];for(const f of H.get(z)){if(M.get(f)===z||reachF.has(f))continue;reachF.add(f);assert(M.has(f));const w=M.get(f);if(!reachW.has(w)){reachW.add(w);R.push(w)}}}
  assert([...reachW].every(z=>H.get(z).every(f=>reachF.has(f))));
  if(global<Infinity){
    assert(p+J.size<=global);
    assert(M.size+badSet.size+J.size<=global);
    assert(Y.length<=4*global-2*J.size);
    if(Y.length===4*global-2*J.size)stats.improvedBoundEquality++;
  }
  const vals=[...new Set([...D,...A,...B])].sort((x,y)=>x-y);
  const rank=new Map(vals.map((v,i)=>[v,(n+1)**i]));
  const YS=new Set(Y);
  const L=opt.filter(e=>pairs[e].every(v=>YS.has(v)));
  let restricted=Infinity;
  supports(L,S=>{
    if(ultra){assert.equal(good(Y,S),good(Y,S,false,rank));stats.rankTransfers++}
    if(!good(Y,S))return;
    stats.restrictedSupports++;
    restricted=Math.min(restricted,S.size+J.size);
    const T=new Set([...S].filter(e=>pairs[e].every(v=>!reachW.has(v))));
    for(const f of reachF)T.add(f);
    assert(T.size<=S.size);assert(good(all,T));
  });
  assert.equal(global,restricted);
  for(let k=0;k<=m;k++)if(J.size+p>k||J.size+M.size+badSet.size>k){assert(global>k);stats.strictBudgetRejects++}
}
for(let n=2;n<=4;n++){
  const m=n*(n-1)/2;
  for(let t=0;t<3**m;t++){
    let u=t;const D=[];for(let e=0;e<m;e++){D.push(1+u%3);u=Math.floor(u/3)}
    for(const ultra of [false,true])solve(n,D,Array(m).fill(0),Array(m).fill(3),ultra);
  }
}
for(let i=0;i<500;i++){
  const n=3+rnd(4),m=n*(n-1)/2,D=[],A=[],B=[];
  for(let e=0;e<m;e++){const a=rnd(5),b=rnd(5);A.push(Math.min(a,b));B.push(Math.max(a,b));D.push(rnd(5));}
  for(const ultra of [false,true])solve(n,D,A,B,ultra);
}
for(let i=0;i<100;i++){
  const n=5,m=10,D=[],A=[],B=[];
  for(let e=0;e<m;e++){const d=1+rnd(4);D.push(d);A.push(rnd(d+1));B.push(d+rnd(5-d));}
  for(const ultra of [false,true])solve(n,D,A,B,ultra);
}
console.log(JSON.stringify(stats,null,2));console.log("PASS: induced optimum, support lifting, simultaneous packing, forced endpoints, and interval rank transfer.");
