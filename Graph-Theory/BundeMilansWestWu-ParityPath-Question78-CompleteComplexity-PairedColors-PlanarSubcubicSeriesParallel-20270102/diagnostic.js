// Exhaustive path diagnostic for Q7.8 mirror/zone and doubled-bit expansion.
const assert=(x,m)=>{if(!x)throw Error(m)};
function build(n,clauses){
  const E=[],adj=[],v=()=>{adj.push([]);return adj.length-1};
  let nc=0;const bit=()=>1n<<BigInt(nc++);
  const add=(a,b,label)=>{E.push([a,b,label]);adj[a].push([b,label]);adj[b].push([a,label])};
  const occ=clauses.map(c=>c.map(()=>bit())),vb=Array(n).fill(0n);
  clauses.forEach((c,j)=>c.forEach((x,l)=>vb[x]|=occ[j][l]));
  const specs=[];
  for(let i=0;i<n;i++)specs.push({n:4,e:[[0,2,0n],[2,1,0n],[0,3,vb[i]],[3,1,0n]]});
  for(let j=0;j<clauses.length;j++)specs.push({n:7,e:[[0,2,occ[j][0]],[2,1,0n],[0,3,0n],[3,5,occ[j][1]],[5,4,0n],[3,6,occ[j][2]],[6,4,0n],[4,1,0n]]});
  for(const sp of specs)sp.e=sp.e.map(([i,j,b])=>[i,j,b,bit()]);
  let sep=v();const start=sep;
  for(let pass=0;pass<2;pass++)for(const sp of specs){
    const z=bit(),vs=Array.from({length:sp.n},v);
    add(sep,vs[0],z);for(const [i,j,b,m] of sp.e)add(vs[i],vs[j],m|(pass===0?b:0n));
    sep=v();add(vs[1],sep,z);
  }
  return {E,adj,nc,start,end:sep};
}
function expand(G,g=3){
  const adj=G.adj.map(()=>[]),E=[];let nc=2*G.nc;
  const v=()=>{adj.push([]);return adj.length-1},bit=()=>1n<<BigInt(nc++);
  const add=(a,b,label)=>{E.push([a,b,label]);adj[a].push([b,label]);adj[b].push([a,label])};
  for(const [a,b,x] of G.E){
    const sig=[];for(let i=0;i<G.nc;i++)if(x&(1n<<BigInt(i)))sig.push(1n<<BigInt(2*i),1n<<BigInt(2*i+1));
    const q=Math.max(sig.length+1,Math.ceil((g-sig.length)/2)),r=Array.from({length:q},bit),seq=[];
    for(let i=0;i<q;i++){seq.push(r[i]);if(i<sig.length)seq.push(sig[i]);}
    seq.push(...r);let u=a;
    for(let j=0;j<seq.length;j++){const w=j===seq.length-1?b:v();add(u,w,seq[j]);u=w;}
  }
  const cnt=new Map();for(const [a,b,x] of E)cnt.set(x,(cnt.get(x)||0)+1);
  assert([...cnt.values()].every(x=>x===2),"multiplicity");
  assert(adj.every(L=>L.length<=3&&new Set(L.map(e=>e[1])).size===L.length),"degree/proper");
  return {adj,E,nc,start:G.start,end:G.end};
}
function enumerate(G){
  let count=0,states=0;const visited=new Uint8Array(G.adj.length);
  for(let a=0;a<G.adj.length;a++){
    visited[a]=1;
    function dfs(u,x){
      states++;
      if(u>a&&x===0n){assert(a===G.start&&u===G.end,"unexpected endpoints");count++;}
      for(const [w,b] of G.adj[u])if(!visited[w]){visited[w]=1;dfs(w,x^b);visited[w]=0;}
    }
    dfs(a,0n);visited[a]=0;
  }
  return {count,states};
}
function sat(n,clauses){let q=0;for(let a=0;a<1<<n;a++)if(clauses.every(c=>c.reduce((s,i)=>s+((a>>i)&1),0)===1))q++;return q}
const tests=[[1,[[0,0,0]]],[2,[[0,0,1]]],[2,[[1,1,0],[0,0,1]]],[3,[[0,1,2]]],[2,[]]];
let cStates=0,eStates=0,expanded=0;
for(const [n,clauses] of tests){
  const G=build(n,clauses),expected=sat(n,clauses),core=enumerate(G);
  assert(core.count===expected,"core count");cStates+=core.states;
  // All paths in every small expanded instance, not only core-to-core paths.
  const H=expand(G),full=enumerate(H);eStates+=full.states;expanded++;
  assert(full.count===expected,"expanded count");
}
console.log(JSON.stringify({status:"PASS",instances:tests.length,expanded,cStates,eStates}));
