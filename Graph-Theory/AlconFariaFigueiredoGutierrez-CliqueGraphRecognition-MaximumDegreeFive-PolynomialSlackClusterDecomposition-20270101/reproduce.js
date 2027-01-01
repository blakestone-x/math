/* Exact finite diagnostic for clique-graph recognition and K4-cluster decomposition.
   Run: node AlconCliqueGraph-ExactAllGraphsSixVertexClusterCriterionCheck.js
   Graphs are labelled, on n=1,...,6 vertices; every possible simple graph is tested.
   The baseline searches all complete-set edge covers with exact triangle-hub test.
   The independent criterion checks maximal triangle private edges and separately
   searches the compressed variable candidate cover for each edge-connected K4 cluster.
   All masks here use at most 15 edge bits and 6 vertex bits. */
"use strict";
function check(n, graph) {
  const edges = [], idx = Array.from({length:n},()=>Array(n).fill(-1));
  for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){
    idx[u][v]=idx[v][u]=edges.length; edges.push([u,v]);
  }
  const cliques=[], triangles=[], K4=[];
  for(let mask=1;mask<(1<<n);mask++){
    let em=0,size=0,ok=true;
    for(let u=0;u<n && ok;u++)if(mask>>u&1){
      size++;
      for(let v=u+1;v<n;v++)if(mask>>v&1){
        const e=idx[u][v];
        if(!(graph>>e&1)){ok=false;break;}
        em|=1<<e;
      }
    }
    if(ok&&size>=2){
      const c={mask,em,size};cliques.push(c);
      if(size===3)triangles.push(c);
      if(size===4)K4.push(c);
    }
  }
  for(const c of cliques)
    c.rel=triangles.map((t,i)=>c.em&t.em?i:-1).filter(i=>i>=0);
  const all=(1<<n)-1;
  // All selected cliques intersect a triangle in >=2 iff their edge masks overlap.
  // Keep the intersection of the vertex masks of every member of each test family.
  function solve(candidates,target,initialH) {
    const opts=Array.from({length:edges.length},()=>[]);
    for(const c of candidates)for(let e=0;e<edges.length;e++)
      if(c.em>>e&1)opts[e].push(c);
    function rec(done,H){
      if((done&target)===target)return true;
      let choices=null;
      for(let e=0;e<edges.length;e++)if((target>>e&1)&&!(done>>e&1)){
        const feasible=opts[e].filter(c=>c.rel.every(i=>H[i]&c.mask));
        if(feasible.length===0)return false;
        if(choices===null||feasible.length<choices.length)choices=feasible;
        if(feasible.length===1)break;
      }
      for(const c of choices){
        const next=H.slice();
        for(const i of c.rel)next[i]&=c.mask;
        if(rec(done|c.em,next))return true;
      }
      return false;
    }
    if(!initialH.every(Boolean))return false;
    return rec(0,initialH);
  }
  const baseline=solve(cliques,graph,triangles.map(()=>all));

  const maximal=c=>!cliques.some(d=>d.size>c.size&&(c.mask&d.mask)===c.mask);
  const fixed=cliques.filter(c=>c.size<=3&&maximal(c));
  const variable=cliques.filter(c=>c.size>=4||c.size===3&&!maximal(c));
  const privateOK=fixed.filter(c=>c.size===3).every(t=>
    edges.some((_,i)=>(t.em>>i&1)&&
      triangles.filter(s=>s.em>>i&1).length===1));
  if(!privateOK)return [baseline,false];

  // Four-clique clusters joined by a common edge.
  const seen=new Set(),clusters=[];
  for(let q=0;q<K4.length;q++)if(!seen.has(q)){
    seen.add(q);const queue=[q];let vm=0,em=0;
    for(let i=0;i<queue.length;i++){
      const u=queue[i];vm|=K4[u].mask;em|=K4[u].em;
      for(let v=0;v<K4.length;v++)if(!seen.has(v)&&K4[u].em&K4[v].em){
        seen.add(v);queue.push(v);
      }
    }
    clusters.push({vm,em});
  }
  for(const D of clusters){
    const active=triangles.map((t,i)=>!maximal(t)&&(t.em&D.em)===t.em?i:-1)
      .filter(i=>i>=0);
    const activeSet=new Set(active);
    const hubs=triangles.map(()=>all);
    for(const i of active){
      const T=triangles[i], F=fixed.filter(c=>c.em&T.em);
      hubs[i]=F.length?F.reduce((a,c)=>a&c.mask,T.mask):D.vm;
    }
    const local=variable.filter(c=>(c.em&D.em)===c.em)
      .map(c=>({...c,rel:c.rel.filter(i=>activeSet.has(i))}));
    if(!solve(local,D.em,hubs))return [baseline,false];
  }
  return [baseline,true];
}
let total=0;
for(let n=1;n<=6;n++){
  const N=1<<(n*(n-1)/2);let yes=0;
  for(let g=0;g<N;g++){
    const [base,cluster]=check(n,g);
    if(base!==cluster)throw Error("FAILED n="+n+" graph="+g+" base="+base+" cluster="+cluster);
    yes+=Number(base);
  }
  total+=N;
  console.log("n="+n+" graphs="+N+" recognized="+yes+" PASS");
}
console.log("TOTAL "+total+" PASS");
