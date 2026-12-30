
function assert(a,s){if(!a)throw Error(s)}
let seed=97021;function rnd(){seed=(Math.imul(seed,1664525)+1013904223)|0;return(seed>>>0)/4294967296}
function tri(adj,colors){let p=[0,1,2].map(c=>colors.flatMap((x,i)=>x===c?[i]:[])),out=[];for(let a of p[0])for(let b of p[1])if(adj[a].has(b))for(let c of p[2])if(adj[a].has(c)&&adj[b].has(c))out.push([a,b,c]);return out}
function factor(N,C){let e=Array.from({length:N},()=>[]),m=C.map(c=>c.reduce((s,x)=>s|(1n<<BigInt(x)),0n));for(let j=0;j<C.length;j++)for(let x of C[j])e[x].push(m[j]);let memo=new Set();function f(s){if(s===0n)return true;if(memo.has(s))return false;let opts=null;for(let i=0;i<N;i++)if(s&(1n<<BigInt(i))){let z=e[i].filter(a=>(s&a)===a);if(!z.length)return false;if(!opts||z.length<opts.length)opts=z;if(z.length===1)break}for(let a of opts)if(f(s^a))return true;memo.add(s);return false}return f((1n<<BigInt(N))-1n)}
function build(colors,T){
let n=colors.length,dsu=Array.from({length:n},(_,i)=>i),find=x=>dsu[x]===x?x:dsu[x]=find(dsu[x]),join=(a,b)=>dsu[find(a)]=find(b);
let occ=Array.from({length:n},()=>[]);for(let e=0;e<T.length;e++){let c=T[e];for(let v of c)occ[v].push(e);join(c[0],c[1]);join(c[1],c[2])}if(occ.some(a=>!a.length))return null;
let A=[],col=[],V=(c)=>{col.push(c);A.push(new Set());return col.length-1},E=(a,b)=>{assert(col[a]!==col[b],"color");A[a].add(b);A[b].add(a)};
let leaf=new Map(),expected=[],groupsByComp=new Map(),sparesByComp=new Map();
function group(v){let a=[V(colors[v]),V((colors[v]+1)%3)];E(...a);return a}
for(let v=0;v<n;v++){
let d=occ[v].length,g=Array.from({length:d},()=>group(v)),edges=[];
if(d===2)edges=[[0,1]];
if(d>=3){let q=g.push(group(v))-1;edges=[[0,q],[1,q],[2,q]];for(let j=3;j<d;j++){let [a,b]=edges.pop(),h=g.push(group(v))-1;edges.push([a,h],[h,b],[h,j])}}
let comp=find(v);if(!groupsByComp.has(comp))groupsByComp.set(comp,[]);groupsByComp.get(comp).push(...g);
if(edges.length&&!sparesByComp.has(comp)){let [a,b]=edges.pop(),h=g.push(group(v))-1,q=g.push(group(v))-1;edges.push([a,h],[h,q],[q,b]);sparesByComp.set(comp,[g[h],g[q]])}
for(let j=0;j<d;j++)leaf.set(v+","+occ[v][j],g[j]);for(let [i,j] of edges){let w=V((colors[v]+2)%3);for(let x of g[i])E(w,x);for(let x of g[j])E(w,x);expected.push([...g[i],w],[...g[j],w])}
}
for(let e=0;e<T.length;e++)for(let l=0;l<2;l++){let a=T[e].map(v=>leaf.get(v+","+e)[l]);for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)E(a[i],a[j]);expected.push(a)}
let comps=[...groupsByComp.keys()];for(let c of comps)if(!sparesByComp.has(c))sparesByComp.set(c,groupsByComp.get(c).slice(0,2));
for(let i=1;i<comps.length;i++){let a=sparesByComp.get(comps[i-1]).pop(),b=sparesByComp.get(comps[i]).pop();let v=a[0],w=b.find(q=>col[q]!==col[v]);assert(w!==undefined&&A[v].size<=3&&A[w].size<=3,"spare");E(v,w)}
assert(Math.max(...A.map(x=>x.size))<=4,"degree");assert([0,1,2].every(c=>col.filter(x=>x===c).length===col.length/3),"balance");
let seen=new Set([0]),q=[0];for(let i=0;i<q.length;i++)for(let j of A[q[i]])if(!seen.has(j)){seen.add(j);q.push(j)}assert(seen.size===A.length,"connected");
let actual=tri(A,col),canon=x=>x.slice().sort((a,b)=>a-b).join(),set=new Set(expected.map(canon));assert(actual.length===expected.length&&actual.every(x=>set.has(canon(x))),"cliques");
return {A,col,actual,bridges:comps.length-1}
}
let out={fixtures:0,covered:0,uncovered:0,yes:0,bridges:0,cliques:0,vertices:0};
for(let m=1;m<=4;m++)for(let z=0;z<60;z++){
let color=Array.from({length:3*m},(_,i)=>Math.floor(i/m)),G=color.map(()=>new Set());let p=0.3+0.65*rnd();for(let i=0;i<G.length;i++)for(let j=0;j<i;j++)if(color[i]!==color[j]&&rnd()<p){G[i].add(j);G[j].add(i)}
let T=tri(G,color),ans=factor(color.length,T),H=build(color,T);out.fixtures++;
if(!H){assert(!ans,"uncovered");out.uncovered++;continue}
out.covered++;out.yes+=+ans;out.bridges+=H.bridges;out.cliques+=H.actual.length;out.vertices+=H.A.length;assert(factor(H.col.length,H.actual)===ans,"factor changed")
}
// deterministic disconnected instances: m disjoint triangles
for(let m=2;m<=16;m++){let color=Array.from({length:3*m},(_,i)=>i%3),T=Array.from({length:m},(_,j)=>[3*j,3*j+1,3*j+2]),H=build(color,T);assert(factor(H.col.length,H.actual),"disconnected yes");out.fixtures++;out.covered++;out.yes++;out.bridges+=H.bridges;out.cliques+=H.actual.length;out.vertices+=H.A.length}
for(let m=2;m<=8;m++){let color=Array.from({length:6*m},(_,i)=>i%3),T=[];for(let j=0;j<m;j++)for(let a=0;a<2;a++)for(let b=0;b<2;b++)for(let c=0;c<2;c++)T.push([6*j+3*a,6*j+3*b+1,6*j+3*c+2]);let H=build(color,T);assert(factor(H.col.length,H.actual),"multiple branched yes");out.fixtures++;out.covered++;out.yes++;out.bridges+=H.bridges;out.cliques+=H.actual.length;out.vertices+=H.A.length}
console.log(out)
