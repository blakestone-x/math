// Exact finite checker for small graphic matroid pairs in fractional regimes [2,3), [3,4).
'use strict';
function assert(x,msg='assertion failed'){if(!x)throw Error(msg)}
const masks=Array.from({length:1024},(_,i)=>i),pop=masks.map(m=>m.toString(2).replaceAll('0','').length);
function perms(a){if(!a.length)return [[]];return a.flatMap((v,i)=>perms(a.slice(0,i).concat(a.slice(i+1))).map(x=>[v,...x]));}
function completePairs(n){const ps=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)ps.push([i,j]);return ps;}
function fiveVertexFourReg(){
 const pairs=completePairs(5),ps=perms([0,1,2,3,4]),idx=(a,b)=>pairs.findIndex(([i,j])=>i===Math.min(a,b)&&j===Math.max(a,b));
 const types=new Set(),g=Array(10).fill(0),deg=Array(5).fill(0);
 function rec(k){
   if(k===10){
     if(deg.every(x=>x===4))types.add(ps.map(p=>pairs.map(([i,j])=>g[idx(p[i],p[j])]).join('')).sort()[0]);
     return;
   }
   const [i,j]=pairs[k];
   for(let z=0;z<=2;z++)if(deg[i]+z<=4&&deg[j]+z<=4){g[k]=z;deg[i]+=z;deg[j]+=z;rec(k+1);deg[i]-=z;deg[j]-=z;}
 }
 rec(0);
 const ts=[...types].sort();
 assert(ts.join(',')==='0022202200,0022211110,0112121110,1111111111','4-core types');
 return ts.map(s=>pairs.flatMap((e,i)=>Array(+s[i]).fill(e)));
}
const opposite=[[[0,1],[2,3]],[[0,2],[1,3]],[[0,3],[1,2]]];
function fourVertexRegular(abc){return opposite.flatMap((pair,i)=>pair.flatMap(e=>Array(abc[i]).fill(e)))}
const types4=[[2,2,0],[2,1,1]].map(abc=>fourVertexRegular(abc).concat([[4,5],[4,5]])).concat(fiveVertexFourReg());
const types5=[[3,2,0],[3,1,1],[2,2,1]].map(fourVertexRegular);
function forest(edges,mask){
 const p=Array.from({length:1+Math.max(...edges.flat())},(_,i)=>i);
 function f(i){while(p[i]!==i)i=p[i];return i}
 for(let i=0;i<10;i++)if(mask>>i&1){const x=f(edges[i][0]),y=f(edges[i][1]);if(x===y)return false;p[x]=y}
 return true;
}
function automorphisms(edges){
 const n=1+Math.max(...edges.flat()),adj=Array.from({length:n},()=>Array(n).fill(0)),rs=[];
 for(const [a,b] of edges){adj[a][b]++;adj[b][a]++}
 for(const p of perms([...Array(n).keys()])){
   if(!adj.every((r,i)=>r.every((z,j)=>z===adj[p[i]][p[j]])))continue;
   const opts=edges.map(([a,b])=>edges.flatMap(([x,y],i)=>(x===p[a]&&y===p[b])||(x===p[b]&&y===p[a])?[i]:[]));
   function rec(i,used,q){if(i===10){rs.push(q.slice());return}for(const j of opts[i])if(!(used>>j&1)){q[i]=j;rec(i+1,used|1<<j,q)}}
   rec(0,0,[]);
 }
 return [...new Map(rs.map(a=>[a.join(','),a])).values()];
}
function run(types,k,shapes,expectedSizes,expectedAuts,expectedPartitionCounts){
 const good=types.map(e=>masks.map(m=>forest(e,m)));
 const valid=good.map(f=>{
   const vv=[];
   function rec(rem,gs){
      if(gs.length===k){if(rem===0)vv.push(gs.slice());return}
      if(rem===0)return;
      const low=rem&-rem;
      for(let m=rem;m;m=(m-1)&rem)if((m&low)&&f[m])rec(rem^m,[...gs,m]);
   }
   rec(1023,[]);return vv;
 });
 const auts=types.map(automorphisms);
 assert(valid.map(v=>v.length).join(',')===expectedSizes.join(','),'forest partition counts');
 assert(auts.map(v=>v.length).join(',')===expectedAuts.join(','),'automorphism counts');
 const pairCounts=[];
 for(let i=0;i<types.length;i++)for(let j=i;j<types.length;j++){
   let x=i,y=j;if(auts[x].length>auts[y].length){x=j;y=i}
   const p=Array(10);let n=0;
   function rec(t,unused,gs){
     if(t===10){
       n++;let ok=false;
       for(const parts of valid[x]){
         let gg=true;
         for(let m of parts){
           let mm=0;
           while(m){const bit=m&-m;mm|=1<<p[31-Math.clz32(bit)];m^=bit}
           if(!good[y][mm]){gg=false;break}
         }
         if(gg){ok=true;break}
       }
       assert(ok,'core relabeling '+x+','+y+': '+p);return;
     }
     // One representative of each orbit under the pointwise stabilizer
     // of the already chosen image labels. The group preserves unused.
     let rem=unused;
     while(rem){
       const bit=rem&-rem,a=31-Math.clz32(bit);
       let orb=0;for(const g of gs)orb|=1<<g[a];
       rem&=~orb;p[t]=a;
       rec(t+1,unused^bit,gs.filter(g=>g[a]===a));
     }
   }
   rec(0,1023,auts[y]);
   assert(n*auts[y].length===3628800,'orbit count');
   pairCounts.push(n);
 }
 const shapeCounts=[];
 for(const shape of shapes){
   let count=0;
   function rec(i,rem,groups){
     if(i===shape.length){
       assert(rem===0);count++;
       for(let j=0;j<types.length;j++)
         assert(valid[j].some(parts=>parts.every(p=>groups.every(g=>pop[p&g]<=1))),
           'core versus partition '+j+': '+groups);
       return;
     }
     for(let g=rem;g;g=(g-1)&rem)if(pop[g]===shape[i]&&(i===0||shape[i]!==shape[i-1]||g<groups[i-1]))
       rec(i+1,rem^g,[...groups,g]);
   }
   rec(0,1023,[]);shapeCounts.push(count);
 }
 assert(shapeCounts.join(',')===expectedPartitionCounts.join(','),'grouping counts');
 console.log({k,status:'PASS',forestCounts:valid.map(v=>v.length),automorphismCounts:auts.map(v=>v.length),corePairOrbits:pairCounts,groupPartitionCounts:shapeCounts});
}
run(types4,3,[[3,3,3,1],[3,3,2,2],[2,2,2,2,2]],[576,672,800,992,1132,1620],[256,64,320,32,16,120],[2800,6300,945]);
run(types5,4,[[4,4,2],[4,3,3]],[1656,1764,2704],[576,288,128],[1575,2100]);