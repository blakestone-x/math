// Node.js exact integer BFS supporting checks for Multipacking fixed subdivision v3.
// Seed and loops reproduce the reported 125 connected padded instances.
// Not an exhaustive search over arbitrary vertex sets; checks endpoint choices
// and all reverse-containment conditions proved in the manuscript.
let seed=20261225;
function rnd(){seed=(1664525*seed+1013904223)>>>0;return seed/2**32}
let ncheck=0, forward=0,rev=0,center=0;
for(let L=1;L<=5;L++)for(let z=0;z<25;z++){
  let n=3+Math.floor(rnd()*5),m=1+Math.floor(rnd()*6),k=1+Math.floor(rnd()*n);
  let K=Math.max(k+2,2*L+1);while((K-1)%L!==0)K++;
  let p=K-k,F=Array.from({length:m},()=>Array.from({length:n},(_,i)=>i).filter(()=>rnd()<.5));
  for(let j=0;j<p;j++)F.push([n+j]);n+=p;m+=p;
  let t=K-1-L,adj=[],kind=[];
  const id=(k,i)=>{adj.push([]);kind.push([k,i]);return adj.length-1};
  const edge=(a,b)=>{adj[a].push(b);adj[b].push(a)};
  const path=(a,b,len,k,i)=>{for(let j=1;j<len;j++){let c=id(k,i);edge(a,c);a=c}edge(a,b)};
  let S=Array.from({length:m},(_,i)=>id("set",i)),U=Array.from({length:n},(_,i)=>id("tail",i)),E=[];
  for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)path(S[i],S[j],L,"core",-1);
  for(let i=0;i<m;i++)for(let j=0;j<n;j++)if(!F[i].includes(j))path(S[i],U[j],L,"core",-1);
  for(let i=0;i<n;i++){let c=id("tail",i);path(U[i],c,t,"tail",i);E.push(c)}
  function bfs(r){let d=Array(adj.length).fill(Infinity),q=[r];d[r]=0;for(let v of q)for(let w of adj[v])if(!isFinite(d[w])){d[w]=d[v]+1;q.push(w)}return d}
  let DS=S.map(bfs),DE=E.map(bfs);
  if(DS[0].some(x=>!isFinite(x)))throw Error("not connected");
  for(let j=0;j<m;j++)for(let v=0;v<adj.length;v++){
    if(kind[v][0]!=="tail"||!F[j].includes(kind[v][1])){
      if(DS[j][v]>K-1)throw Error("reverse defect");rev++;
    }
  }
  for(let v=0;v<adj.length;v++){
    let a=DE.filter(d=>d[v]<=K-1).length;
    if(kind[v][0]!=="set"&&a>1)throw Error("center defect");
    if(kind[v][0]==="set")for(let i=0;i<n;i++){
      if((DE[i][v]<=K-1)===F[kind[v][1]].includes(i))throw Error("incidence defect");
      center++;
    }
  }
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(DE[i][E[j]]<2*(K-1))throw Error("pair defect");
  // Smaller radii follow from above pair distances; larger radii automatic.
  function rec(start,H){
    if(H.length===K){
      let hits=F.every(A=>A.some(i=>H.includes(i))),good=true;
      for(let v=0;v<adj.length;v++)if(H.every(i=>DE[i][v]<=K-1)){good=false;break}
      if(hits!==good)throw Error("forward defect");
      forward++;return;
    }
    for(let i=start;i<=n-(K-H.length);i++)rec(i+1,[...H,i]);
  }
  rec(0,[]);ncheck++;
}
const actual={ncheck,forward,rev,center};
const expected={ncheck:125,forward:30908,rev:468867,center:10759};
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("count mismatch");
console.log("PASS",actual);
