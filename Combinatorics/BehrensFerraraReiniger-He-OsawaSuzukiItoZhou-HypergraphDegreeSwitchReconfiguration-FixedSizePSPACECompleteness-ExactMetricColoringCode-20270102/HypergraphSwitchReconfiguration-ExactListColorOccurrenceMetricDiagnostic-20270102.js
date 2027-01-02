// Exact occurrence-metric and independent truth-solver diagnostic.
// No dependencies; all arithmetic is integer.
'use strict';
const assert=(x,s='assertion')=>{if(!x)throw Error(s);};
let stats={graphs:0,solutions:0,pairs:0,singles:0,multis:0,minMulti:null};
function test(n,edges,lists){
 let V=0,C=[],a=V++,b=V++,z=V++,d=V++,e=V++,f=V++;
 const add=(...v)=>{assert(v.length===3&&new Set(v).size===3);C.push(v);};
 add(a,b,z);add(a,b,d);add(z,d,e);add(a,e,f);
 let X=Array.from({length:n},()=>Array.from({length:4},()=>V++)),deg=Array(n).fill(0);
 for(let [u,v]of edges){deg[u]++;deg[v]++;}
 for(let v=0;v<n;v++){
  assert(deg[v]<=4);
  for(let P of [[0,1,2,3],[0,2,1,3],[0,3,1,2]]){
   let u=V++,w=V++;add(X[v][P[0]],X[v][P[1]],u);add(X[v][P[2]],X[v][P[3]],w);add(u,w,z);
  }
  for(let c=0;c<4;c++)if(!lists[v].includes(c))add(X[v][c],e,z);
 }
 for(let [u,v]of edges)for(let c=0;c<4;c++)add(X[u][c],X[v][c],V++);
 for(let v=0;v<n;v++)if(deg[v]<4)for(let c=0;c<4;c++){
  let q=V++;for(let j=0;j<4-deg[v];j++)add(X[v][c],z,q);
 }
 let weights=Array(V).fill(0);for(let S of C)for(let v of S)weights[v]++;
 assert(weights.every(x=>x>0),'unused var');
 let want=[];
 function color(Y){if(Y.length===n){want.push(Y.join(''));return;}let v=Y.length;for(let c of lists[v])if(edges.every(([u,w])=>u===v?Y[w]!==c:w===v?Y[u]!==c:true))color([...Y,c]);}
 color([]);
 let got=[];
 function solve(x){
  let changed=true;
  while(changed){changed=false;for(let S of C){
   let t=0,U=[];for(let v of S)x[v]>=0?t+=x[v]:U.push(v);
   if(t>1||t+U.length<1)return;
   if(U.length&&(t===1||t+U.length===1)){for(let v of U)x[v]=t===1?0:1;changed=true;}
  }}
  let v=x.indexOf(-1);if(v>=0){let y=x.slice();y[v]=0;solve(y);x[v]=1;solve(x);return;}
  assert(x[z]===0&&x[e]===1,'forced');
  let Y=X.map(A=>A.findIndex(v=>x[v]===1));assert(Y.every((c,v)=>lists[v].includes(c)));assert(edges.every(([u,v])=>Y[u]!==Y[v]));
  got.push({x,Y});
 }
 solve(Array(V).fill(-1));assert(got.map(v=>v.Y.join('')).sort().join(',')===want.sort().join(','),'bijection');
 for(let i=0;i<got.length;i++)for(let j=0;j<i;j++){
  let {x,Y}=got[i],{x:y,Y:Z}=got[j],D=weights.reduce((t,w,v)=>t+(x[v]!==y[v]?w:0),0),H=Y.filter((c,v)=>c!==Z[v]).length;
  let touched=0;for(let S of C){let m=S.filter(v=>x[v]!==y[v]).length;assert(m===0||m===2,'clause differences');if(m)touched++;}
  assert(D===2*touched,'occurrence identity');
  assert(H>0,'no duplicates');if(H===1){assert(D===30,'one recolor');stats.singles++;}else{assert(D>=44,'multi gap');stats.multis++;stats.minMulti=stats.minMulti===null?D:Math.min(stats.minMulti,D);}
  stats.pairs++;
 }
 stats.graphs++;stats.solutions+=got.length;
}
const all=[0,1,2,3];
test(1,[],[all]);
test(2,[[0,1]],[all,[0,2,3]]);
test(5,[[0,1],[0,2],[0,3],[0,4]],Array(5).fill(all));
test(4,[[0,1],[1,2],[2,3],[3,0]],[[0,2],all,[1,2,3],all]);
test(4,[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]],Array(4).fill(all));
test(5,[[0,1],[0,2],[0,3],[0,4],[1,2],[1,3],[1,4],[2,3],[2,4],[3,4]],Array(5).fill(all));
console.log('PASS',JSON.stringify(stats));