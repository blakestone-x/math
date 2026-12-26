// Author finite control: independent subset enumeration, partition refinement,
// B-refinement and monotone circuit reduction. Source HNA ordinary-node metric.
let seed=20261226;
const rng=n=>((seed=(Math.imul(1664525,seed)+1013904223)>>>0)%n);
function adjacency(n,hs,disable=new Set(),reverse=false){
 const N=n+hs.length,A=Array.from({length:N},()=>[]);
 function arc(u,v){if(reverse)[u,v]=[v,u];A[u].push(v)}
 for(let j=0;j<hs.length;j++)if(!disable.has(j)){
  for(let u of hs[j].t)arc(u,n+j);
  for(let v of hs[j].h)arc(n+j,v);
 }
 return A;
}
function reaches(A,u,mask){
 const seen=new Set([u]),Q=[u];
 for(let i=0;i<Q.length;i++)for(let v of A[Q[i]])if((mask===undefined||(mask>>v&1))&&!seen.has(v)){seen.add(v);Q.push(v)}
 return seen;
}
function SCC(A){
 const rr=A.map((_,i)=>reaches(A,i)),ans=A.map((_,i)=>i);
 for(let i=0;i<A.length;i++)for(let j=0;j<i;j++)if(rr[i].has(j)&&rr[j].has(i)){ans[i]=ans[j];break}
 return ans;
}
function refine(n,hs){
 let disabled=new Set();
 while(true){
  let c=SCC(adjacency(n,hs,disabled)),changed=false;
  for(let j=0;j<hs.length;j++)if(!disabled.has(j)&&hs[j].t.some(v=>c[v]!==c[n+j])){
   disabled.add(j);changed=true;
  }
  if(!changed)return c;
 }
}
function brute(n,hs,reverse=false){
 let A=adjacency(n,hs,new Set(),reverse),N=A.length,c=A.map((_,i)=>i);
 function uf(i){return c[i]===i?i:(c[i]=uf(c[i]))}
 for(let mask=1;mask<(1<<N);mask++){
  let vs=[];for(let v=0;v<N;v++)if(mask>>v&1)vs.push(v);
  if(vs.length===1)continue;
  let ok=vs.every(v=>v<n||hs[v-n].t.every(i=>mask>>i&1));
  if(ok)for(let v of vs)if(reaches(A,v,mask).size!==vs.length){ok=false;break}
  if(ok)for(let i of vs)c[uf(i)]=uf(vs[0]);
 }
 return c.map((_,i)=>uf(i));
}
function compare(a,b){for(let i=0;i<a.length;i++)for(let j=0;j<i;j++)if((a[i]===a[j])!==(b[i]===b[j]))throw Error("partition mismatch")}
function B(n,hs,s){
 let seen=new Set([s]),again=true;
 while(again){again=false;for(let {t,h} of hs)if(t.every(u=>seen.has(u)))for(let v of h)if(!seen.has(v)){seen.add(v);again=true}}
 return seen;
}
let graphs=0,pairs=0,strict=0,tests=0,circuitTests=0,trueCases=0;
for(let it=0;it<1000;it++){
 let n=2+rng(3),m=1+rng(5),hs=[];
 for(let j=0;j<m;j++){
  let t=[],h=[];
  for(let i=0;i<n;i++){if(rng(3)===0)t.push(i);if(rng(3)===0)h.push(i)}
  if(it%2){if(!t.length)t.push(rng(n));if(!h.length)h.push(rng(n))}
  hs.push({t,h});
 }
 let a=refine(n,hs),b=brute(n,hs),r=brute(n,hs,true);
 compare(a,b);compare(a,r);
 if(hs.every(e=>e.t.length&&e.h.length)){
  let rr=Array.from({length:n},(_,i)=>B(n,hs,i));
  for(let i=0;i<n;i++)for(let j=0;j<i;j++){
   pairs++;
   let both=rr[i].has(j)&&rr[j].has(i);
   if(both&&a[i]!==a[j])throw Error("B containment");
   if(!both&&a[i]===a[j])strict++;
  }
 }
 graphs++;
}
for(let it=0;it<1000;it++){
 let g=2+rng(12),k=1+rng(g-1),val=[],hs=[];
 const root=0,add=(t,h)=>hs.push({t,h:[h]});
 for(let i=1;i<=g;i++){
  add([i],root);
  if(i<=k){val[i]=rng(2)===0;if(val[i])add([root],i)}
  else{
   let a=1+rng(i-1),b=1+rng(i-1);
   if(rng(2)===0){val[i]=val[a]&&val[b];add([...new Set([a,b])],i)}
   else{val[i]=val[a]||val[b];add([a],i);add([b],i)}
  }
 }
 let o=1+rng(g);
 for(let j=1;j<=g+1;j++){let d=g+j;add([o],d);add([d],root)}
 let n=2*g+2,c=refine(n,hs),counts={};
 for(let i=0;i<n;i++)counts[c[i]]=(counts[c[i]]||0)+1;
 let biggest=Math.max(...Object.values(counts));
 for(let i=1;i<=g;i++)if((c[i]===c[root])!==val[i])throw Error("gate truth");
 for(let i=g+1;i<n;i++)if((c[i]===c[root])!==val[o])throw Error("dummy truth");
 if((biggest>=g+2)!==val[o])throw Error("largest truth");
 circuitTests++;if(val[o])trueCases++;
}
text({graphs,pairs,strict,circuitTests,trueCases});
