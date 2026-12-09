"use strict";
const {createHash}=require("node:crypto");
function run(mode){
 if(mode!=="adjacent"&&mode!=="disjoint")throw Error("choose adjacent or disjoint");

const cube=[];for(let i=0;i<4;i++)for(let j=0;j<4;j++)if(i!==j)cube.push([i,j+4]);
const wag=[];for(let i=0;i<8;i++)wag.push([i,(i+1)%8]);for(let i=0;i<4;i++)wag.push([i,i+4]);
const k33=[];for(let i=0;i<3;i++)for(let j=3;j<6;j++)if(i!==0||j!==3)k33.push([i,j]);
const normalize=([a,b])=>a<b?[a,b]:[b,a];
const sorted=e=>e.map(normalize).sort(([a,b],[c,d])=>a-c||b-d);
const count=n=>{let k=0;for(;n;n&=n-1)k++;return k;};
function permutations(n,f){const go=(a,m)=>{if(a.length===n){f(a);return;}for(let i=0;i<n;i++)if(!(m>>i&1))go(a.concat(i),m|1<<i);};go([],0);}
function comb(n,k,f){
 const go=(a,i)=>{if(a.length===k){f(a);return;}for(let j=i;j<=n-k+a.length;j++)go(a.concat(j),j+1);};go([],0);
}
function cycles(adj,lim){
 const all=[];for(let s=0;s<adj.length;s++){
  const step=a=>{const v=a.at(-1);for(const w of adj[v]){
   if(w===s&&a.length>=3&&a[1]<v)all.push(a);
   if(w>s&&a.length<lim&&!a.includes(w))step(a.concat(w));
  }};step([s]);
 }
 return all;
}
function witness(edges,n,keeps){
 const Adj=new Int32Array(n);
 for(const[u,v]of edges){Adj[u]|=1<<v;Adj[v]|=1<<u;}
 for(const keep of keeps){
  let unseen=keep,bad=false, comps=0;
  while(unseen){
   comps++;
   const bit=unseen&-unseen;let frontier=bit,seen=0,twice=0;
   while(frontier){const x=frontier&-frontier;frontier^=x;if(seen&x)continue;seen|=x;const y=31-Math.clz32(x),nn=Adj[y]&keep;twice+=count(nn);frontier|=nn&~seen;}
   unseen&=~seen;if(twice!==2*(count(seen)-1)){bad=true;break;}
  }
  if(bad)continue;
  let left=keep;const matching=[];
  while(left){
   let leaf=-1,mate=-1;
   for(let v=0;v<n;v++)if(left>>v&1){const nn=Adj[v]&left;if(!nn){leaf=-2;break;}if(!(nn&(nn-1))){leaf=v;mate=31-Math.clz32(nn);break;}}
   if(leaf<0)break;
   matching.push([leaf,mate]);left&=~((1<<leaf)|(1<<mate));
  }
  if(!left)return {keep,matching};
 }
 return null;
}
const summary=[],rows=[];
for(const [name,base,n,k]of [["K33-e",k33,6,7],["cube",cube,8,8],["Wagner",wag,8,8]]){
 const B=sorted(base),lookup=new Map(B.map((e,i)=>[e.join(","),i]));
 const autos=[];permutations(n,p=>{const a=B.map(([u,v])=>lookup.get(normalize([p[u],p[v]]).join(",")));if(a.every(x=>x!==undefined))autos.push(a);});
 const pairs=[];comb(B.length,2,ij=>{const[i,j]=ij;if(B[i].some(v=>B[j].includes(v))!==(mode==="adjacent"))return;
  const mine=i*B.length+j;
  if(autos.some(a=>Math.min(a[i],a[j])*B.length+Math.max(a[i],a[j])<mine))return;
  pairs.push(ij);
 });
 const rec={name,automorphisms:autos.length,orbits:pairs.length,cases:[]};summary.push(rec);
 const N=2*(n+2), keeps=[];comb(N,N-2*k,omit=>{const m=omit.reduce((b,v)=>b|1<<v,0);keeps.push((1<<N)-1-m);});
 for(const pair of pairs){
  const E=sorted(B.flatMap(([u,v],i)=>pair.includes(i)?[[u,n+pair.indexOf(i)],[v,n+pair.indexOf(i)]]:[[u,v]]));
  const adj=Array.from({length:n+2},(_,v)=>E.filter(e=>e.includes(v)).map(e=>e.find(t=>t!==v)));
  const cs=cycles(adj,6);
  const state={pair:pair.map(i=>B[i]),candidates:0,accepted:0,failures:[]};rec.cases.push(state);
  function check(a){
   state.candidates++;
   const turns=P=>P.reduce((s,v,i)=>s|(((adj[v][a[v]]===P.at(i-1))!==(adj[v][a[v]]===P[(i+1)%P.length]))?1<<v:0),0);
   if(cs.some(P=>P.length+count(turns(P))<7))return;
   if(mode==="disjoint"){
    if(a[n]!==0||a[n+1]!==0)return;
    const neighbors=pair.flatMap(i=>B[i]).reduce((m,v)=>m|1<<v,0);
    const possiblyOO=((1<<n)-1)^neighbors;
    if(cs.some(P=>P.length+count(turns(P)&possiblyOO)<6))return;
   }
   state.accepted++;
   const lit=Array.from({length:n+2},(_,v)=>[2*v,2*v+1]).concat(E.map(([u,v])=>[2*u+Number(adj[u][a[u]]===v),2*v+Number(adj[v][a[v]]===u)]));
   const w=witness(lit,N,keeps);
   if(!w){state.failures.push(a);return;}
   let mask=0;
   for(const[u,v]of w.matching){
    if((mask>>u&1)||(mask>>v&1)||!lit.some(([b,c])=>(b===u&&c===v)||(b===v&&c===u)))throw Error("bad edge witness");
    mask|=(1<<u)|(1<<v);
   }
   if(mask!==w.keep||w.matching.length!==k)throw Error("bad endpoint witness");
   rows.push({name,pair,split:a,keep:w.keep,matching:w.matching});
  }
  function go(a){if(a.length===n+2){check(a);return;}for(const j of adj[a.length].length===2?[0,2]:[0,1,2])go(a.concat(j));}go([]);
 }
}
return {summary,rows};

}
module.exports={run};
if(require.main===module){
 const mode=process.argv.includes("--adjacent")?"adjacent":"disjoint";
 const {summary,rows}=run(mode);
 if(summary.some(x=>x.cases.some(y=>y.failures.length)))throw Error("failed expansion");
 const ndjson=rows.map(x=>JSON.stringify(x)).join("\n")+"\n";
 process.stdout.write(process.argv.includes("--rows")?ndjson:JSON.stringify({mode,summary,rows:rows.length,sha256:createHash("sha256").update(ndjson).digest("hex")})+"\n");
}
