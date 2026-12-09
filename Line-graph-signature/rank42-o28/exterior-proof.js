"use strict";
const invariant=(x,m)=>{if(!x)throw Error(m);};
function kernels(deg){
  const N=deg.length,d=deg.slice(),edges=[],out=[];
  function row(a){
    if(a===N){out.push(edges.slice());return;}
    function next(b){
      if(b===N){if(!d[a])row(a+1);return;}
      const da=d[a],db=d[b],top=a===b?Math.floor(da/2):Math.min(da,db);
      for(let j=0;j<=top;j++){
        if(a===b)d[a]=da-2*j;else{d[a]=da-j;d[b]=db-j;}
        for(let i=0;i<j;i++)edges.push([a,b]);
        next(b+1);
        edges.length-=j; d[a]=da; d[b]=db;
      }
    }
    next(a);
  }
  row(0);return out;
}
function valid(n,E){
  const A=Array.from({length:n},()=>[]);
  for(const [a,b] of E){
    if(a===b||A[a].includes(b))return false;
    A[a].push(b);A[b].push(a);
  }
  for(let s=0;s<n;s++){
    const d=Array(n).fill(-1),prev=Array(n).fill(-1),Q=[s];d[s]=0;
    for(let j=0;j<Q.length;j++)for(const y of A[Q[j]]){
      const v=Q[j];if(d[y]<0){d[y]=d[v]+1;prev[y]=v;Q.push(y);}
      else if(prev[v]!==y&&prev[y]!==v&&d[v]+d[y]+1<6)return false;
    }
    if(Q.length!==n)return false;
  }
  return true;
}
function expansions(config){
  const {n,degree,p}=config, result=[],KS=kernels(degree);let tries=0;
  for(const K of KS){
    const W=Array(K.length).fill(0);
    function expand(i,left){
      if(i<K.length){for(let x=0;x<=left;x++){W[i]=x;expand(i+1,left-x);}return;}
      if(left)return;
      tries++;
      let z=degree.length;const E=[];
      for(let j=0;j<K.length;j++){
        let [a,b]=K[j];for(let u=0;u<W[j];u++){E.push([a,z]);a=z++;}E.push([a,b]);
      }
      invariant(z===n,'subdivision');
      if(valid(n,E))result.push(E);
    }
    expand(0,p);
  }
  return {kernelRows:KS.length,tries,result};
}
function isoKey(n,E){
  const d=Array(n).fill(0),A=Array(n).fill(0);
  for(const [a,b] of E){d[a]++;d[b]++;A[a]|=1<<b;A[b]|=1<<a;}
  const need=d.slice().sort((a,b)=>a-b),P=[],used=Array(n).fill(false);
  let best=null;
  function rec(){
    const i=P.length;
    if(i===n){let s='';for(let b=1;b<n;b++)for(let a=0;a<b;a++)s+=(A[P[b]]>>P[a])&1;if(best===null||s<best)best=s;return;}
    for(let v=0;v<n;v++)if(!used[v]&&d[v]===need[i]){P.push(v);used[v]=true;rec();used[v]=false;P.pop();}
  }
  rec();return best;
}
function iso(n,E,G){
  const make=E=>{let A=Array(n).fill(0);for(const [x,y] of E){A[x]|=1<<y;A[y]|=1<<x;}return A;};
  const A=make(E),B=make(G),D=X=>X.map(n=>n.toString(2).replace(/0/g,"").length),d=D(A),f=D(B),v=[...Array(n).keys()].sort((x,y)=>d[y]-d[x]),I=[],J=[];
  function rec(k,used){
    if(k===n)return true;const x=v[k];I.push(x);
    for(let y=0;y<n;y++)if(!(used>>y&1)&&d[x]===f[y]&&J.every((z,p)=>(A[x]>>I[p]&1)===(B[y]>>z&1))){
      J.push(y);if(rec(k+1,used|1<<y))return true;J.pop();
    }
    I.pop();return false;
  }
  return rec(0,0);
}
// Independent route: build the ordinary simple adjacency directly, never suppress.
function generate(deg,candidate){
  const n=deg.length,D=deg.slice(),A=Array(n).fill(0),E=[];let nodes=0,count=0;
  function forbids(a,b){
    let seen=1<<a,Q=seen;for(let i=0;i<4 && Q;i++){let W=0;for(let j=0;j<n;j++)if(Q>>j&1)W|=A[j];Q=W&~seen;if(Q>>b&1)return true;seen|=Q;}return false;
  }
  function connected(){
    let all=1,front=1;
    while(front){let next=0;for(let i=0;i<n;i++)if(front>>i&1)next|=A[i];front=next&~all;all|=front;}
    return all===(1<<n)-1;
  }
  function row(a){
    nodes++;if(a===n){if(connected()){candidate(E);count++;}return;}
    if(D[a]>n-a-1)return;
    function choose(b,k){
      if(!k){row(a+1);return;}
      for(let j=b;j<=n-k;j++)if(D[j]&&!forbids(a,j)){
        D[a]--;D[j]--;A[a]|=1<<j;A[j]|=1<<a;E.push([a,j]);
        choose(j+1,k-1);
        E.pop();A[a]^=1<<j;A[j]^=1<<a;D[a]++;D[j]++;
      }
    }
    choose(a+1,D[a]);
  }
  row(0);return [count,nodes];
}

// Literal pinned witnesses; port incidences are listed in owner order, with repetitions.
const specimens = [
  {"id":"0-0","n":10,"k":3,"E":[[0,4],[4,1],[0,5],[5,2],[0,6],[6,3],[1,7],[7,2],[1,8],[8,3],[2,9],[9,3]],"chosen":[0,3,9],"omit":0},
  {"id":"0-1","n":10,"k":3,"E":[[0,4],[4,5],[5,1],[0,6],[6,2],[0,3],[1,2],[1,7],[7,3],[2,8],[8,9],[9,3]],"chosen":[0,6,8],"omit":0},
  {"id":"1-0","n":9,"k":2,"E":[[0,2],[2,3],[3,4],[4,1],[0,5],[5,6],[6,7],[7,1],[0,8],[8,1]],"chosen":[0,3],"omit":0},
  {"id":"1-1","n":9,"k":2,"E":[[0,2],[2,3],[3,4],[4,1],[0,5],[5,6],[6,1],[0,7],[7,8],[8,1]],"chosen":[0,3],"omit":0},
  {"id":"2-0","n":9,"k":2,"E":[[0,1],[1,4],[4,2],[1,3],[2,5],[5,6],[6,3],[2,7],[7,8],[8,3]],"chosen":[0,4],"omit":0}
];
function auditWitness({id,n,k,E,chosen,omit}){
  invariant(chosen.length===k,"match count");
  const used=new Set(),degree=Array(n).fill(0),C=[];
  for(const [a,b] of E){degree[a]++;degree[b]++;}
  for(const j of chosen){
    invariant(Number.isInteger(j)&&j>=0&&j<E.length,"selected edge id");
    for(const v of E[j]){invariant(!used.has(v),"overlap");used.add(v);}
  }
  for(let i=0;i<n;i++)for(let j=degree[i];j<3;j++)C.push(i);
  invariant(Number.isInteger(omit)&&omit>=0&&omit<C.length,"one valid omitted port");
  const A=Array.from({length:n+1},()=>[]),join=(a,b)=>{A[a].push(b);A[b].push(a);};
  for(const [a,b] of E)if(used.has(a)&&used.has(b))join(a,b);
  for(let i=0;i<C.length;i++)if(i!==omit&&used.has(C[i]))join(C[i],n);
  used.add(n); // Contracted interior tree; duplicate ports remain separate edges.
  const seen=new Set();
  for(const a of used)if(!seen.has(a)){
    const Q=[a];let degsum=0;seen.add(a);
    for(let j=0;j<Q.length;j++){
      for(const b of A[Q[j]])if(!seen.has(b)){seen.add(b);Q.push(b);}
      degsum+=A[Q[j]].length;
    }
    invariant(degsum===2*(Q.length-1),"literal induced endpoint multigraph has a cycle");
  }
  return {id,chosen,omit,owner:C[omit]};
}
const configurations=[
  {n:10,degree:[3,3,3,3],p:6,kernelRows:47,expansions:21714,girthRows:7,nodes:85455,labels:[720,4320]},
  {n:9,degree:[3,3],p:7,kernelRows:2,expansions:72,girthRows:6,nodes:47609,labels:[2520,2520]},
  {n:9,degree:[1,3,3,3],p:5,kernelRows:18,expansions:2268,girthRows:6,nodes:7625,labels:[360]}
];
for(let i=0;i<configurations.length;i++){
  const c=configurations[i],{n}=c, S=specimens.filter(x=>x.id.startsWith(i+"-"));
  const keys=S.map(x=>isoKey(n,x.E)).sort();
  const X=expansions(c), actual=[...new Set(X.result.map(E=>isoKey(n,E)))].sort();
  invariant(new Set(keys).size===S.length&&JSON.stringify(keys)===JSON.stringify(actual),"kernel fixture set");
  invariant(X.kernelRows===c.kernelRows&&X.tries===c.expansions&&X.result.length===c.girthRows,"kernel census");
  const d=[...c.degree,...Array(c.p).fill(2)].sort((a,b)=>b-a), counts=Array(S.length).fill(0);
  const [labels,nodes]=generate(d,E=>{
    const hits=S.map((s,j)=>iso(n,E,s.E)?j:-1).filter(j=>j>=0);
    invariant(hits.length===1,"direct ordinary graph has no unique fixture");
    counts[hits[0]]++;
  });
  invariant(nodes===c.nodes&&JSON.stringify(counts)===JSON.stringify(c.labels),"direct census");
  const witnesses=S.map(s=>{invariant(valid(n,s.E),"fixture graph validity");return auditWitness(s);});
  console.log(JSON.stringify({n,degree:c.degree,p:c.p,kernelRows:X.kernelRows,
    expansions:X.tries,girthRows:X.result.length,iso:S.length,nodes,labels,counts,witnesses}));
}
