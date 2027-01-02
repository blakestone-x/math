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

// Directed checks; use the exact edge-color expansion routines of the parent diagnostic.
function oriented(G,strong,L=6){
 const adj=G.adj.map(()=>[]),E=G.E.slice();let nc=G.nc;
 for(const [a,b,c] of E)adj[a].push([b,c]);
 if(strong){
  const r=Array.from({length:L},()=>1n<<BigInt(nc++)),r2=r.slice();
  [r2[0],r2[1]]=[r2[1],r2[0]];[r2[L-2],r2[L-1]]=[r2[L-1],r2[L-2]];
  for(const seq of [r,r2]){let u=G.end;for(let j=0;j<L;j++){const w=j===L-1?G.start:adj.push([])-1;adj[u].push([w,seq[j]]);E.push([u,w,seq[j]]);u=w;}}
 }
 const local=adj.map(()=>new Set()),occ=new Map();
 for(const[a,b,c]of E){assert(!local[a].has(c)&&!local[b].has(c),"proper oriented");local[a].add(c);local[b].add(c);occ.set(c,(occ.get(c)||0)+1);}
 assert([...occ.values()].every(x=>x===2),"exact multiplicity2");
 if(strong)for(let a=0;a<adj.length;a++){const seen=new Set([a]),Q=[a];for(let i=0;i<Q.length;i++)for(const [b]of adj[Q[i]])if(!seen.has(b)){seen.add(b);Q.push(b);}assert(seen.size===adj.length,"strong");}
 return {adj,start:G.start,end:G.end};
}
function enumerateDir(D){
 let count=0,states=0;const seen=new Uint8Array(D.adj.length);
 for(let a=0;a<D.adj.length;a++){seen[a]=1;function dfs(u,x,d){states++;if(d&&x===0n){assert(a===D.start&&u===D.end,"unexpected directed endpoints");count++;}for(const [w,c]of D.adj[u])if(!seen[w]){seen[w]=1;dfs(w,x^c,d+1);seen[w]=0;}}dfs(a,0n,0);seen[a]=0;}
 return {count,states};
}
function sat(n,C){let q=0;for(let a=0;a<1<<n;a++)if(C.every(c=>c.reduce((s,i)=>s+((a>>i)&1),0)===1))q++;return q;}
const T=[[1,[[0,0,0]]],[2,[[0,0,1]]],[2,[[0,0,1],[1,1,0]]],[3,[[0,1,2]]],[2,[]]];
let dagStates=0,strongStates=0,returnTests=0,walkChecks=0;
for(const[n,C]of T){const H=expand(build(n,C)),e=sat(n,C),D=oriented(H,false),a=enumerateDir(D);dagStates+=a.states;assert(a.count===e,"DAG count");
 const S=oriented(H,true),b=enumerateDir(S);strongStates+=b.states;assert(b.count===e,"strong count");}
for(let L=6;L<=100;L+=2){const r=Array.from({length:L},(_,i)=>i),s=r.slice();[s[0],s[1]]=[s[1],s[0]];[s[L-2],s[L-1]]=[s[L-1],s[L-2]];
 for(let j=1;j<L;j++)for(const[a,b]of [[r,s],[s,r]]){assert(a.slice(L-j).sort((x,y)=>x-y).join()!==b.slice(0,j).sort((x,y)=>x-y).join(),"return sets");returnTests++;}}
// Compare full parity-vector reachability in strongly connected small digraphs and their underlying graphs.
for(let n=3;n<=7;n++)for(let seed=1;seed<=40;seed++){
 const adj=Array.from({length:n},()=>[]),und=Array.from({length:n},()=>[]);
 function add(a,b,c){adj[a].push([b,c]);und[a].push([b,c]);und[b].push([a,c]);}
 for(let i=0;i<n;i++)add(i,(i+1)%n,1<<((seed+i*i)%4));
 for(let i=0;i<n;i++)for(let j=i+2;j<n;j++)if(!(i===0&&j===n-1)){let R=(seed+i*31+j*j*7)%3;if(R===1)add(i,j,1<<((i+seed*j)%4));if(R===2)add(j,i,1<<((j+seed*i)%4));}
 function reachable(A,start){const seen=new Set([start*16]),Q=[start*16];for(let i=0;i<Q.length;i++){const u=Q[i]>>4,x=Q[i]&15;for(const[v,c]of A[u]){const z=v*16+(x^c);if(!seen.has(z)){seen.add(z);Q.push(z)}}}return seen;}
 for(let a=0;a<n;a++){const S=reachable(adj,a),U=reachable(und,a);assert(S.size===U.size&&[...U].every(x=>S.has(x)),"walk parity reachability");walkChecks++;}
}
console.log(JSON.stringify({status:"PASS",instances:T.length,dagStates,strongStates,returnTests,walkChecks}));
