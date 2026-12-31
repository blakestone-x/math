'use strict';
const A=(x,m)=>{if(!x)throw Error(m)};
const pop=x=>{let k=0;for(;x;x&=x-1)k++;return k};
const subset=(u,v)=>(u&v)===u;
const bits=(x,n)=>Array.from({length:n},(_,i)=>i).filter(i=>x&(1<<i));
function* perms(a){if(a.length===0){yield [];return}for(let i=0;i<a.length;i++)for(let b of perms(a.slice(0,i).concat(a.slice(i+1))))yield [a[i],...b]}
let spaces=0,encodings=0,weightedSets=0,partialMaps=0,supportMaps=0,coherencePairs=0,nontrivEmpty=0,duplicates=0,byN={};
for(let n=1;n<=4;n++){
 let full=(1<<n)-1,M=1<<n;
 for(let sys=0;sys<(1<<(M-1));sys++){
  let fam=Array.from({length:M-1},(_,x)=>x).filter(x=>sys&(1<<x));fam.push(full);let F=new Set(fam);
  if(!fam.every(x=>fam.every(y=>F.has(x&y))))continue;
  spaces++;byN[n]=(byN[n]||0)+1;
  let cl=Array.from({length:M},(_,u)=>fam.filter(v=>subset(u,v)).reduce((z,v)=>z&v,full));
  if(cl[0])nontrivEmpty++;
  if(new Set(Array.from({length:n},(_,i)=>cl[1<<i])).size<n)duplicates++;
  let I=[];
  for(let s=n;s>=0;s--){let ds=fam.filter(d=>pop(d)===s);if(!ds.length)continue;let count=d=>I.filter(c=>subset(d,c)).length,t=1+Math.max(...ds.map(count));for(let d of ds){let k=t-count(d);for(let j=0;j<k;j++)I.push(d)}}
  let m=I.length;weightedSets+=m;let an=1;for(let t=1;t<=n;t++)an=1+t*an;A(m<=an,'count bound');
  let X=Array.from({length:n},(_,i)=>I.reduce((u,c,j)=>u|((c&(1<<i))?0n:1n<<BigInt(j)),0n));
  let U=Array.from({length:M},(_,s)=>bits(s,n).reduce((u,i)=>u|X[i],0n));
  for(let s=0;s<M;s++)for(let i=0;i<n;i++){A(((X[i]&U[s])===X[i])===!!(cl[s]&(1<<i)),'closure encoding');encodings++}
  let maps=[];
  for(let D of fam)for(let E of fam){if(pop(D)!==pop(E))continue;let di=bits(D,n),ei=bits(E,n);for(let pe of perms(ei)){
   let f=Array(n).fill(-1);di.forEach((i,j)=>f[i]=pe[j]);let im=s=>bits(s,n).reduce((z,i)=>z|(1<<f[i]),0);
   if(!Array.from({length:M},(_,s)=>s).filter(s=>subset(s,D)).every(s=>im(cl[s])===cl[im(s)]))continue;
   partialMaps++;let map=Array(m).fill(-1);
   for(let T of fam){if(T===D||!subset(T,D))continue;let l=[],r=[];for(let i=0;i<m;i++){if((I[i]&D)===T)l.push(i);if((I[i]&E)===im(T))r.push(i)}A(l.length===r.length,'trace count');l.forEach((i,j)=>map[i]=r[j]);}
   let image=S=>{let z=0n;for(let i=0;i<m;i++)if(S&(1n<<BigInt(i))){A(map[i]>=0,'outside map');z|=1n<<BigInt(map[i])}return z};
   A(image(U[D])===U[E],'U image');
   for(let i of di){A(image(X[i])===X[f[i]],'support image');supportMaps++}
   maps.push({D,E,f,map});
  }}
  let keys=new Map(maps.map(z=>[z.D+';'+z.E+';'+z.f.join(','),z]));
  for(let h of maps)for(let g of maps){if(h.E!==g.D)continue;let f=h.f.map(i=>i<0?-1:g.f[i]),z=keys.get(h.D+';'+g.E+';'+f.join(','));A(z,'composition isomorphism');for(let i=0;i<m;i++)if(h.map[i]>=0)A(z.map[i]===g.map[h.map[i]],'ground coherence');coherencePairs++}
 }
}
console.log(JSON.stringify({spaces,byN,encodings,weightedSets,partialMaps,supportMaps,coherencePairs,nontrivEmpty,duplicates,pass:true}));

