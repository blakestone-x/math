// Exact finite certificate for binary matroid intersection strict-fractional minimum.
// All numbers are exact JS integers: generator multiset keys at most 4^16-1.
// Run node check_binary_minimum_1922.js.
"use strict";
const n=10, all=(1<<n)-1, pop=new Uint8Array(1<<n);
for(let i=1;i<=all;i++)pop[i]=pop[i>>1]+(i&1);
function ensure(condition,msg){if(!condition)throw Error(msg)}
let types=[], counts=[];
for(let d=0;d<=4;d++){
 const V=1<<d, base=d===4?4:16, weights=Array.from({length:V},(_,i)=>base**i);
 const subMap=new Map(), elems=s=>Array.from({length:V},(_,i)=>i).filter(i=>s>>i&1);
 function sub(s){
   if(subMap.has(s))return;
   let el=elems(s);subMap.set(s,el);
   for(let v=1;v<V;v++)if(!(s>>v&1)){
      let t=s;for(let u of el)t|=1<<(u^v);sub(t)
   }
 }
 sub(1);
 const cond=[];
 for(let [s,el] of subMap){const r=d-Math.log2(el.length);if(r>0)cond.push({el,max:n-(2*r+1)})}
 const maps=[];
 function basis(col,span){
   if(col.length===d){
      const P=new Uint8Array(V);
      for(let i=1;i<V;i++){const bit=i&-i;P[i]=P[i^bit]^col[Math.log2(bit)]}
      maps.push(P);return
   }
   for(let i=1;i<V;i++)if(!(span>>i&1)){
      let ss=span;for(const x of elems(span))ss|=1<<(x^i);
      basis([...col,i],ss)
   }
 }
 basis([],1);
 const seen=new Set(),cnt=new Uint8Array(V);
 let rep=0,good=0,generated=0;
 function consider(key){
   generated++;if(seen.has(key))return;rep++;
   // All basis changes GL(d,2) act as invertible maps on generator columns.
   for(const map of maps){let k=0;for(let i=0;i<V;i++)k+=cnt[i]*weights[map[i]];seen.add(k)}
   // Strict density iff each positive-dimensional relation subspace has support >2r.
   for(const {el,max} of cond){let t=0;for(const u of el)t+=cnt[u];if(t>max)return}
   const col=[];for(let i=0;i<V;i++)for(let j=0;j<cnt[i];j++)col.push(i);
   ensure(col.length===n,"column count");
   const cw=[];
   for(let a=1;a<V;a++){let mask=0;for(let i=0;i<n;i++)if(pop[a&col[i]]&1)mask|=1<<i;cw.push(mask)}
   ensure(new Set(cw).size===cw.length&&!cw.includes(0),"row rank");
   // Independent sets contain no nonzero relation support.
   // A valid bipartition contains none monochromatically.
   const ok=[],count=[0,0,0,0,0,0];
   for(let s=1;s<=all;s+=2){
      let valid=true;for(const c of cw)if(!(c&s)||!(c&(all^s))){valid=false;break}
      if(valid){ok.push(s);count[Math.min(pop[s],n-pop[s])]++}
   }
   good++;types.push({d,col,ok,cw,count})
 }
 function rec(i,left,key){
   if(i===V){if(!left)consider(key);return}
   let max=left;
   // For feasible code, support of full relation space >=2d+1; and
   // for codimension-one subspace >=2(d-1)+1. These cap zero and repeated columns.
   if(d===4)max=Math.min(max,i===0?1:3);
   else if(d>0&&i===0)max=Math.min(max,n-(2*d+1));
   else if(d>1)max=Math.min(max,n-(2*(d-1)+1)-cnt[0]);
   if(max<0)return;
   for(let c=0;c<=max;c++){cnt[i]=c;rec(i+1,left-c,key+c*weights[i])}
 }
 rec(0,n,0);
 ensure(seen.size===generated,"orbit coverage");
 counts.push(good);
 console.log("types",d,generated,rep,good);
}
ensure(counts.join(",")==="1,8,32,79,93","type histogram");
ensure(types.length===213,"types count");
function prepare(t){
 if(t.pre)return t.pre;
 const full=new Uint8Array(1024),groups=Array.from({length:n},()=>[]);
 for(let m of t.ok){
   full[m]=full[all^m]=1;
   for(let v of [m,all^m])if(pop[v]<=5){
      const ids=Array.from({length:n},(_,i)=>i).filter(i=>v>>i&1);
      if(ids.length)groups[ids.at(-1)].push(ids)
   }
 }
 return t.pre={full,groups}
}
let pigeon=0,count=0,totalNodes=0,maxNodes=0,maxpair;
for(let i=0;i<types.length;i++)for(let j=i;j<types.length;j++){
 const M=types[i],N=types[j];
 if(M.ok.length+N.ok.length>512||M.count.some((x,k)=>x+N.count[k]>[1,10,45,120,210,126][k])){pigeon++;continue}
 const a=prepare(M).full,g=prepare(N).groups,assign=new Uint16Array(n);
 let nodes=0;
 function dfs(d,used){
   nodes++;
   if(d===n)return true; // would give a permutation avoiding every common cut
   for(let k=0;k<n;k++){
      const bit=1<<k;
      if(used&bit)continue;
      // Identical generator columns induce target automorphisms; take first unused.
      if(k&&M.col[k]===M.col[k-1]&&!(used&(bit>>1)))continue;
      assign[d]=bit;
      let bad=false;
      for(const ids of g[d]){
         let mask=0;for(const h of ids)mask|=assign[h];
         if(a[mask]){bad=true;break}
      }
      if(!bad&&dfs(d+1,used|bit))return true;
   }
   return false
 }
 ensure(!dfs(0,0),"counterexample types "+i+","+j);
 count++;totalNodes+=nodes;
 if(nodes>maxNodes){maxNodes=nodes;maxpair=[i,j]}
}
ensure(pigeon===21985&&count===806,"pair counts");
console.log("PASS",pigeon,count,totalNodes,maxNodes,maxpair);
