// Actual full-state CP rank over F2, binary 4-mode C4 tensors.
// Independent of scalar and quotient formulas: shortest path in additive
// tensor group with every nonzero decomposable tensor as a generator.
const gens=[];
for(let t=0;t<81;t++){
 let k=t,v=1;
 for(let i=0;i<4;i++){
  const a=k%3+1;k=Math.floor(k/3);let z=0;
  for(let m=0;m<1<<i;m++)if(v>>m&1){if(a&1)z|=1<<m;if(a&2)z|=1<<(m+(1<<i));}
  v=z;
 }
 gens.push(v);
}
const d=new Int8Array(65536);d.fill(-1);d[0]=0;const Q=[0];
for(let i=0;i<Q.length;i++)for(const g of gens){const y=Q[i]^g;if(d[y]<0){d[y]=d[Q[i]]+1;Q.push(y)}}
const allEdges=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)allEdges.push([i,j]);
let tested=0,cycles=0;
for(let mask=0;mask<64;mask++){
 const edges=allEdges.filter((_,i)=>mask>>i&1),deg=[0,0,0,0];
 for(const [i,j]of edges){deg[i]++;deg[j]++}
 if(!deg.every(x=>x===2))continue;
 cycles++;
 for(let a=0;a<16;a++)for(let c=0;c<2;c++){
  let bits=c;
  for(let i=0;i<4;i++)bits|=(a>>i&1)<<(1<<i);
  for(const [i,j] of edges)bits|=1<<((1<<i)+(1<<j));
  if(d[bits]!==4)throw Error('mismatch '+JSON.stringify({mask,a,c,rank:d[bits]}));
  tested++;
 }
}
console.log(JSON.stringify({generators:gens.length,ambientStates:Q.length,labelledCycles:cycles,actualRankComparisons:tested,expectedRank:4,mismatches:0}));
