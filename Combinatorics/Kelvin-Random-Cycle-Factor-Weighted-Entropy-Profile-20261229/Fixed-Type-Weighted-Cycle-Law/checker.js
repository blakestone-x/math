function factorial(n){let r=1n;for(let i=2;i<=n;i++)r*=BigInt(i);return r}
function fall(n,k){let x=1n;if(n<k)return 0n;for(let i=0;i<k;i++)x*=BigInt(n-i);return x}
function perms(n,cb){let a=Array.from({length:n},(_,i)=>i);function dfs(k){if(k===n){cb(a);return}for(let j=k;j<n;j++){[a[k],a[j]]=[a[j],a[k]];dfs(k+1);[a[k],a[j]]=[a[j],a[k]]}}dfs(0)}
function cycles(p){let seen=Array(p.length).fill(false),cs=[];for(let i=0;i<p.length;i++)if(!seen[i]){let a=[],j=i;while(!seen[j]){seen[j]=true;a.push(j);j=p[j]}cs.push(a)}return cs}
let P=0,T=0,F=0,A=0,tagChecks=0,returnChecks=0,edgeCounts=0;
for(const sz of [[1],[4],[2,2],[2,3],[3,3],[4,4],[1,6],[2,2,2],[2,3,3],[1,2,2,3],[1,1,2,3]]){
 let typ=sz.flatMap((m,i)=>Array(m).fill(i)),n=typ.length,b=sz.length,labels=sz.map((_,i)=>typ.map((t,j)=>t===i?j:-1).filter(j=>j>=0));
 let groups=new Map;
 perms(n,p=>{
  P++;let N=Array(b*b).fill(0);for(let u=0;u<n;u++)N[typ[u]*b+typ[p[u]]]++;
  let key=N.join(","),g=groups.get(key);if(!g){g={count:0,N,anchors:sz.map(()=>new Map),tags:new Map};groups.set(key,g)}g.count++;let cs=cycles(p);
  for(let a=0;a<b;a++){
   let ret=[],lens=[];for(let u of labels[a]){let v=p[u],l=1;while(typ[v]!==a){v=p[v];l++}ret.push(v);lens.push(l)}
   let avoid=cs.filter(c=>c.every(u=>typ[u]!==a)).map(c=>c.join(",")).join("|");
   let sig=lens.join(",")+";"+avoid,map=g.anchors[a].get(sig);if(!map){map=new Map;g.anchors[a].set(sig,map)}
   const k=ret.join(",");map.set(k,(map.get(k)||0)+1);
  }
  // all labeled individual cycles, plus pairs of distinct cycles (small union ≤4)
  for(let a=0;a<cs.length;a++)if(cs[a].length<=4){let x=cs[a].join(",");g.tags.set(x,(g.tags.get(x)||0)+1);for(let j=a+1;j<cs.length;j++)if(cs[a].length+cs[j].length<=4){let k=x+"|"+cs[j].join(",");g.tags.set(k,(g.tags.get(k)||0)+1)}}
 });
 for(let g of groups.values()){
  T++;let num=sz.reduce((p,m)=>p*factorial(m)**2n,1n),den=g.N.reduce((p,m)=>p*factorial(m),1n);if(num!==BigInt(g.count)*den)throw Error("table cardinality");
  for(let a=0;a<b;a++)for(let map of g.anchors[a].values()){let counts=Array.from(map.values());if(BigInt(map.size)!==factorial(sz[a])||counts.some(x=>x!==counts[0]))throw Error("anchor independence");returnChecks++;A+=map.size}
  for(let [k,c] of g.tags){let E=Array(b*b).fill(0),M=Array(b).fill(0);for(let cycle of k.split("|").map(x=>x.split(",").map(Number)))for(let i=0;i<cycle.length;i++){let u=cycle[i],v=cycle[(i+1)%cycle.length];E[typ[u]*b+typ[v]]++;M[typ[u]]++}let nu=E.reduce((p,e,i)=>p*fall(g.N[i],e),1n),de=M.reduce((p,m,i)=>p*fall(sz[i],m)**2n,1n);if(BigInt(c)*de!==BigInt(g.count)*nu)throw Error("tag probability");tagChecks++;edgeCounts+=M.reduce((p,q)=>p+q,0)}
 }
}
console.log({permutations:P,tables:T,anchorSignatures:returnChecks,anchorPermutationCells:A,tagChecks,taggedEdges:edgeCounts});
