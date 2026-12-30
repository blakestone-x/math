// Exact all-p reliability comparison for n=6,m=10 or 11.
// Upper Boolean Mobius transform of connected-deletion indicator w.
// For each delete-union U, all shock sets supported on U generate (1+q)^adj(U).
function run(m){
const n=6,all=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)all.push([i,j]);
const choose=Array.from({length:16},(_,a)=>{let v=[1];for(let k=1;k<=a;k++)v[k]=v[k-1]*(a-k+1)/k;return v});
function calc(E){
 let d=Array(n).fill(0);for(let [u,v] of E){d[u]++;d[v]++}
 let N=d.reduce((s,x)=>s+x*(x-1)/2,0);
 const M=1<<m,w=new Int32Array(M),adj=new Uint8Array(M),a=Array(m).fill(0);
 for(let i=0;i<m;i++)for(let j=0;j<m;j++)if(i!==j&&E[i].some(v=>E[j].includes(v)))a[i]|=1<<j;
 let pop=new Uint8Array(M);for(let x=1;x<M;x++)pop[x]=pop[x&(x-1)]+1;
 function conn(x){let seen=1,old=0;while(seen!==old){old=seen;for(let i=0;i<m;i++)if(!(x>>i&1)){let [u,v]=E[i];if(seen&(1<<u|1<<v))seen|=1<<u|1<<v}}return seen===63}
 if(!conn(0))return null;
 for(let x=0;x<M;x++){if(x){let b=x&(-x),y=x^b,i=31-Math.clz32(b);adj[x]=adj[y]+pop[y&a[i]]}if(pop[x]<=m-n+1&&conn(x))w[x]=1}
 for(let i=0;i<m;i++)for(let x=0;x<M;x++)if(!(x>>i&1))w[x]-=w[x|1<<i];
 const q=Array(N+1).fill(0);
 for(let x=0;x<M;x++)if(w[x]){if(adj[x]>=16||pop[x]>m-n+1)throw Error("Union bound");for(let j=0;j<=adj[x];j++)q[j]+=w[x]*choose[adj[x]][j]}
 while(q.at(-1)===0)q.pop();if(!q.every(Number.isSafeInteger)||q.some(x=>x<0)||q[0]!==1)throw Error("bad");
 return {q,N,d}
}
const E=all.filter(([i,j])=>i<3&&j>=3);E.push([0,1]);if(m===11)E.push([3,4]);const base=calc(E);let ct=0,connected=0,eq=0,bad=0,types={},equalEdges=[];
function visit(E){ct++;let x=calc(E);if(!x)return;connected++;if(x.N<base.N)throw Error("exponent");let b=base.q.slice();for(let i=base.N;i<x.N;i++){let c=Array(b.length+1).fill(0);for(let j=0;j<b.length;j++){c[j]+=b[j];c[j+1]+=b[j]}b=c}if(x.q.some((v,i)=>v>(b[i]||0)))bad++;if(x.q.length===b.length&&x.q.every((v,i)=>v===b[i])){eq++;equalEdges.push(E)}let key=x.N+":"+x.q.join(",");types[key]=(types[key]||0)+1}
function rec(j,E){if(E.length===m){visit(E);return}for(let k=j;k<=all.length-m+E.length;k++)rec(k+1,[...E,all[k]])}rec(0,[]);
const perm=[];function pr(P,L){if(!L.length){perm.push(P);return}for(let i=0;i<L.length;i++)pr([...P,L[i]],L.filter((_,j)=>j!==i))}pr([],Array.from({length:n},(_,i)=>i));
function edgeKey(F){return F.map(([u,v])=>Math.min(u,v)*n+Math.max(u,v)).sort((a,b)=>a-b).join(",")}
const orbit=new Set(perm.map(p=>edgeKey(E.map(([u,v])=>[p[u],p[v]]))));
if(bad||eq!==orbit.size||equalEdges.some(F=>!orbit.has(edgeKey(F))))throw Error("comparison or equality failure");
return {m,base,ct,connected,eq,bad,types}}
console.log(JSON.stringify([run(10),run(11)]));