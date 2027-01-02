const mod=(x,n)=>((x%n)+n)%n;
function d11(i,j){const z=mod(i-j,11);return Math.min(z,11-z)}
function edge1(i,j){return d11(i,j)>=3}
function edge2(i,j){const a=i%11,b=j%11;return a===b?edge1(Math.floor(i/11),Math.floor(j/11)):edge1(a,b)}
function assert(x,m){if(!x)throw new Error(m)}
const W0=[0,1,2,4],F0=[[3,0],[0,4],[4,1],[5,2]];
function simulate(n,W,F,edge){
 const white=new Set(W);
 for(const [u,v] of F){
  assert(!white.has(u)&&white.has(v),"incorrect colors");
  const N=[...white].filter(w=>edge(u,w));
  assert(N.length===1&&N[0]===v,"not legal force "+[u,v]);
  white.delete(v);
 }
 assert(white.size===0,"unfinished");
}
simulate(11,W0,F0,edge1);
const fort=[9,10,1,2],fortDegrees=[];
for(const i of [0,3,4,5,6,7,8]){
 const d=fort.filter(j=>edge1(i,j)).length;assert(d!==1,"fort failure");
 fortDegrees.push(d);
}
assert(JSON.stringify(fortDegrees)===JSON.stringify([0,2,3,4,4,3,2]),"fort counts");
for(const i of [0,1,2]){
 const heavies=[0,1,2].filter(j=>j!==i),singles=Array.from({length:11},(_,j)=>j).filter(j=>![0,1,2].includes(j)&&!edge1(i,j));
 const sources=Array.from({length:11},(_,j)=>j).filter(j=>heavies.every(k=>!edge1(j,k)));
 for(const j of sources){
  const d=singles.filter(k=>edge1(j,k)).length;
  assert(j===i?d===0:(heavies.includes(j)?d>=1:d>=2),"deadlock source table");
 }
}
const W=[...W0.map(j=>11*j),...W0.map(j=>1+11*j),...W0.map(j=>2+11*j),9];
const F=[...F0.map(([u,v])=>[11*u,11*v]),[3,9],...F0.map(([u,v])=>[1+11*u,1+11*v]),...F0.map(([u,v])=>[2+11*u,2+11*v])];
simulate(121,W,F,edge2);
console.log(JSON.stringify({status:"PASS",baseWhite:W0.length,fortDegrees,deadlockCases:3,witnessWhite:W.length,forces:F.length,vertices:121}));
