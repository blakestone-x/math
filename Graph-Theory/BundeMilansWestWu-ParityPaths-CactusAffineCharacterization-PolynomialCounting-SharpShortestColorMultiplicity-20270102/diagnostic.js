// Exact finite diagnostic for cactus parity path counting and shortest threshold.
const assert=(x,m)=>{if(!x)throw Error(m)};
function buildVec(n,clauses){
  const adj=[],E=[],v=()=>{adj.push([]);return adj.length-1};let nc=0;
  const bit=()=>1n<<BigInt(nc++), add=(a,b,label)=>{E.push([a,b,label]);adj[a].push([b,label]);adj[b].push([a,label])};
  const signals=Array.from({length:n},()=>[[],[]]),d=Array(n).fill(0);
  for(const C of clauses){const b=bit();C.forEach((i,j)=>{signals[i][j?1:0].push(b);d[i]++});}
  const specs=signals.map(pair=>pair.map(L=>Array.from({length:Math.max(2,L.length)},(_,j)=>[L[j]||0n,bit()])));
  const expLen=x=>{let k=0;for(;x;x&=x-1n)k++;return 6*k+2};
  let sep=v(),start=sep;const routeEdges=Array.from({length:n},()=>Array.from({length:2},()=>[])),bridges=[];
  for(let pass=0;pass<2;pass++)for(let i=0;i<n;i++){
    const a=v(),b=v(),z=bit();bridges.push(E.length);add(sep,a,z);
    for(let r=0;r<2;r++){let u=a;const ids=[];for(let k=0;k<specs[i][r].length;k++){const w=k===specs[i][r].length-1?b:v();const [sig,mark]=specs[i][r][k];ids.push(E.length);add(u,w,mark|(pass?0n:sig));u=w;}routeEdges[i][r].push(ids);}
    sep=v();bridges.push(E.length);add(b,sep,z);
  }
  const lens=E.map(e=>expLen(e[2]));let base=bridges.reduce((t,j)=>t+lens[j],0);
  for(let i=0;i<n;i++){const L=Math.max(...routeEdges[i].flatMap(A=>A.map(ids=>ids.reduce((t,j)=>t+lens[j],0))));base+=2*L;
    for(let r=0;r<2;r++)for(const ids of routeEdges[i][r]){const need=L+2*d[i]*r-ids.reduce((t,j)=>t+lens[j],0);assert(need>=0&&!(need%2),"padding");lens[ids[0]]+=need;}}
  return {adj,E,nc,start,end:sep,lens,threshold:base+4*clauses.length};
}
function expand(G){
  const adj=G.adj.map(()=>[]);let nc=2*G.nc;
  const v=()=>{adj.push([]);return adj.length-1},bit=()=>1n<<BigInt(nc++),cnt=new Map();
  const add=(a,b,c)=>{adj[a].push([b,c]);adj[b].push([a,c]);cnt.set(c,(cnt.get(c)||0)+1)};
  G.E.forEach(([a,b,x],e)=>{const sig=[];for(let i=0;i<G.nc;i++)if(x&(1n<<BigInt(i)))sig.push(1n<<BigInt(2*i),1n<<BigInt(2*i+1));
    const q=(G.lens[e]-sig.length)/2,r=Array.from({length:q},bit),seq=[];assert(q>=sig.length+1,"private length");
    for(let i=0;i<q;i++){seq.push(r[i]);if(i<sig.length)seq.push(sig[i]);}seq.push(...r);let u=a;
    seq.forEach((c,k)=>{const w=k===seq.length-1?b:v();add(u,w,c);u=w;});
  });
  assert([...cnt.values()].every(x=>x===2||x===3),"max3");assert(adj.every(L=>L.length<=3&&new Set(L.map(e=>e[1])).size===L.length),"proper");
  return {adj,start:G.start,end:G.end,threshold:G.threshold};
}
function brute(G){
 const visited=new Uint8Array(G.adj.length);let all=0,short=0,states=0;
 for(let a=0;a<G.adj.length;a++){visited[a]=1;
   function dfs(u,x,d){states++;if(u>a&&x===0n){assert(a===G.start&&u===G.end,"unexpected endpoints");all++;if(d<=G.threshold)short++;}
      for(const [w,b] of G.adj[u])if(!visited[w]){visited[w]=1;dfs(w,x^b,d+1);visited[w]=0;}}
   dfs(a,0n,0);visited[a]=0;
 }return {all,short,states};
}
function expected(n,clauses){let all=0,short=0;for(let a=0;a<1<<n;a++){const z=clauses.map(c=>c.reduce((s,i)=>s+((a>>i)&1),0));if(z.every(t=>t&1))all++;if(z.every(t=>t===1))short++;}return {all,short};}
const T=[[1,[[0,0,0]]],[2,[[0,0,1]]],[2,[[0,0,1],[1,1,0]]],[3,[[0,1,2]]],[2,[]]];
let states=0;for(const [n,C] of T){const G=expand(buildVec(n,C)),got=brute(G),ex=expected(n,C);assert(got.all===ex.all&&got.short===ex.short,"exact count/bound");states+=got.states;}
console.log(JSON.stringify({status:"PASS",instances:T.length,states}));
