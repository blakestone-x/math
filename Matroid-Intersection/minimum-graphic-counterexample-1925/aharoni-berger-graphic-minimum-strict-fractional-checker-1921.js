// Exact common two-coloring checker for two graphic matroids with <=10 labels and fractional chromatic number <2.
'use strict';
const A=[[0,3],[0,4],[0,5],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5],[6,7]];
const B=[[0,1],[1,2],[2,0],[3,4],[4,5],[5,3],[0,3],[1,4],[2,5],[6,7]];
function forest(edges,mask){
  const p=[0,1,2,3,4,5,6,7];
  function f(i){while(p[i]!==i)i=p[i];return i;}
  for(let i=0;i<10;i++)if(mask>>i&1){
    const x=f(edges[i][0]),y=f(edges[i][1]);
    if(x===y)return false;p[x]=y;
  }
  return true;
}
const good=[A,B].map(e=>Array.from({length:1024},(_,mask)=>forest(e,mask)&&forest(e,1023^mask)));
const colors=good.map(g=>g.flatMap((v,m)=>v&&!(m&1)?[m]:[]));
function assert(x){if(!x)throw Error('Counterexample or incorrect count');}
assert(colors[0].length===144&&colors[1].length===132);
const counts=[0,0];
function mat(rem,pairs){
  if(!rem.length){
    for(let j=0;j<2;j++){
      counts[j]++;
      assert(colors[j].some(m=>pairs.every(([x,y])=>((m>>x)^(m>>y))&1)));
    }
    return;
  }
  for(let i=1;i<rem.length;i++)mat(rem.slice(1,i).concat(rem.slice(i+1)),pairs.concat([[rem[0],rem[i]]]));
}
mat([...Array(10).keys()],[]);
assert(counts.every(c=>c===945));
const pp=[...Array(10).keys()];
const ct=[0,0,0];
function rec(i){
  if(i===10){
    for(let z=0;z<3;z++){
      const x=z===2?1:0,y=z===0?0:1;ct[z]++;
      let ok=false;
      for(const m of colors[x]){
        let mm=0;
        for(let k=0;k<10;k++)if((m>>k)&1)mm|=1<<pp[k];
        if(good[y][mm]){ok=true;break}
      }
      assert(ok);
    }
    return;
  }
  for(let j=i;j<10;j++){[pp[i],pp[j]]=[pp[j],pp[i]];rec(i+1);[pp[i],pp[j]]=[pp[j],pp[i]];}
}
rec(0);
assert(ct.every(c=>c===3628800));
console.log({status:'PASS',normalizedColorCounts:colors.map(c=>c.length),perfectMatchings:counts,corePairRelabelings:ct});