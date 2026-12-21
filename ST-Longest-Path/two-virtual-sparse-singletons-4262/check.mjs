/* Node.js, no packages. Enumerate the only exceptional orders in the sparse singleton ST theorem. */
function permutations(A) {
  if (!A.length) return [[]];
  return A.flatMap((x,i) => permutations(A.filter((_,j)=>i!==j)).map(y=>[x,...y]));
}
function degreeSequenceGraphs(n) {
  const es=[], idx=Array.from({length:n},()=>Array(n));
  for(let a=0;a<n;a++)for(let b=a+1;b<n;b++){idx[a][b]=idx[b][a]=es.length;es.push([a,b]);}
  const map=permutations(Array.from({length:n-1},(_,i)=>i+1)).map(p=>[0,...p]).map(p=>es.map(([a,b])=>idx[p[a]][p[b]]));
  const cap=[4,...Array(n-1).fill(3)],seen=new Set(),reps=[];
  function visit(i,M){
    if(i===es.length){
      if(cap.some(x=>x!==0)||seen.has(M))return;
      reps.push(M);
      for(const p of map){let A=0;for(let j=0;j<es.length;j++)if(M>>j&1)A|=1<<p[j];seen.add(A);}
      return;
    }
    const [a,b]=es[i];
    if(cap[a]&&cap[b]){cap[a]--;cap[b]--;visit(i+1,M|1<<i);cap[a]++;cap[b]++;}
    if(es.slice(i+1).filter(e=>e.includes(a)).length>=cap[a]&&es.slice(i+1).filter(e=>e.includes(b)).length>=cap[b])visit(i+1,M);
  }
  visit(0,0);
  return reps.map(M=>Array.from({length:n},(_,a)=>Array.from({length:n},(_,b)=>a!==b&&((M>>idx[a][b])&1)>0)));
}
const expected=[
  [5,1,4,4992,1200,3792,0],
  [7,4,30,859648,283232,472224,104192]
];
for(const [n,Ngraphs,Npaths,Ntrails,Ncross,Ntriangle,Nlonger] of expected){
  const graphs=degreeSequenceGraphs(n);
  let countPaths=0,countTrails=0,countCross=0,countTriangle=0,countLonger=0;
  for(const G of graphs){
    const triangles=[];
    for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)if(G[a][b]&&G[b][c]&&G[a][c])triangles.push([a,b,c]);
    for(let a=0;a<n;a++)for(let v=0;v<n;v++)for(let b=0;b<n;b++){
      if(a===b||!G[a][v]||!G[v][b]||!triangles.every(T=>T.includes(v)&&(T.includes(a)||T.includes(b))))continue;
      ++countPaths;
      const arcs=[],out=Array.from({length:n},()=>[]),id=Array.from({length:n},()=>Array(n).fill(-1));
      for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(G[i][j]&&(i!==a||j!==v)&&(i!==v||j!==b)){
        id[i][j]=arcs.length;out[i].push(arcs.length);arcs.push([i,j]);
      }
      const back=arcs.map(([i,j])=>id[j][i]),digons=[];
      for(let i=0;i<arcs.length;i++)if(back[i]>i)digons.push([i,back[i]]);
      const disjoint=[];
      for(let i=0;i<digons.length;i++)for(let j=i+1;j<digons.length;j++){
        const [u,w]=arcs[digons[i][0]],[x,y]=arcs[digons[j][0]];
        if(u!==x&&u!==y&&w!==x&&w!==y)disjoint.push([...digons[i],...digons[j]]);
      }
      const triples=[];
      for(const [i,j,k] of triangles){
        const xy=[id[i][j],id[j][i]].filter(x=>x>=0),yz=[id[j][k],id[k][j]].filter(x=>x>=0),zx=[id[k][i],id[i][k]].filter(x=>x>=0);
        for(const f of xy)for(const g of yz)for(const h of zx)triples.push([f,g,h]);
      }
      const pos=Array(arcs.length).fill(-1);
      let longer=null;
      function verifyLonger(){
        if(longer===null){
          longer=[];
          for(let set=1;set<1<<arcs.length;set++){
            let bits=set,pick=[],degree=Array(n).fill(0),good=true;
            while(bits){const low=bits&-bits,f=31-Math.clz32(low);bits^=low;pick.push(f);
              const [u,v]=arcs[f];if(++degree[u]>2||++degree[v]>2){good=false;break;}
            }
            if(good&&pick.length>=4&&!degree.includes(1))longer.push(pick);
          }
        }
        for(const t of longer){
          const p=t.slice().sort((a,b)=>pos[a]-pos[b]);
          const g=p.map((e,i)=>[arcs[e][1],arcs[p[(i+1)%p.length]][0]]);
          if(g.some(([x,y])=>x===y))continue;
          let seen=1<<g[0][0];
          for(let j=0;j<p.length;j++)for(const [x,y] of g)if((seen>>x&1)||(seen>>y&1))seen|=1<<x|1<<y;
          if(g.every(([x,y])=>(seen>>x&1)&&(seen>>y&1)))return p.length;
        }
        return false;
      }
      function dfs(i,used,length){
        if(length===arcs.length){
          if(i!==a)throw Error("wrong endpoint");
          ++countTrails;
          for(const [f,F,g,G] of disjoint){
            const left=Math.min(pos[f],pos[F]),right=Math.max(pos[f],pos[F]);
            if((left<pos[g]&&pos[g]<right)!==(left<pos[G]&&pos[G]<right)){++countCross;return;}
          }
          for(const t of triples){
            const [f,g,h]=t.slice().sort((x,y)=>pos[x]-pos[y]);
            if(arcs[f][1]!==arcs[g][0]&&arcs[g][1]!==arcs[h][0]&&arcs[h][1]!==arcs[f][0]){++countTriangle;return;}
          }
          if(verifyLonger()){++countLonger;return;}
          throw Error("no actual splice in an Euler trail "+JSON.stringify({G,a,v,b,pos,arcs}));
        }
        for(const e of out[i])if(!(used>>e&1)){
          pos[e]=length;dfs(arcs[e][1],used|1<<e,length+1);pos[e]=-1;
        }
      }
      dfs(b,0,0);
    }
  }
  const got=[graphs.length,countPaths,countTrails,countCross,countTriangle];
  
  if(String(got.concat(countLonger))!==String([Ngraphs,Npaths,Ntrails,Ncross,Ntriangle,Nlonger]))throw Error('coverage count mismatch '+got);
  console.log(n,...got,countLonger);
}

