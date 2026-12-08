'use strict';
// Exact small two-distance Gram-and-mask check for the split F16 q6 proof.
const assert=require('node:assert/strict');
const edges=n=>Array.from({length:n},(_,i)=>Array.from({length:n-i-1},(_,k)=>[i,i+k+1])).flat();
const e4=edges(4),e5=edges(5);
const edgeBit=(E,i,j)=>E.findIndex(([a,b])=>a===Math.min(i,j)&&b===Math.max(i,j));
const maskOf=(E,F)=>E.reduce((m,[i,j],k)=>m|(F(i,j)?1<<k:0),0);
const long=(m,E,i,j)=>i!==j && ((m>>edgeBit(E,i,j))&1)===1;
const adds=(x,y)=>x.map((v,i)=>v+y[i]),scale=(x,k)=>x.map(v=>v*k);
function mul([a,b],[c,d]){return [a*c-b*d,a*d+b*c+3*b*d];} // T^2=3T-1
function detOK(m,kind){
 const sq=(i,j)=>i===j?[0,0]:long(m,e4,i,j)?(kind===3?[3,0]:[0,1]):[1,0];
 const G=[1,2,3].map(i=>[1,2,3].map(j=>adds(adds(sq(0,i),sq(0,j)),scale(sq(i,j),-1))));
 const [a,b,c]=G[0],[d,e,f]=G[1],[g,h,i]=G[2];
 const pos=adds(adds(mul(mul(a,e),i),mul(mul(b,f),g)),mul(mul(c,d),h));
 const neg=adds(adds(mul(mul(c,e),g),mul(mul(b,d),i)),mul(mul(a,f),h));
 return pos[0]===neg[0]&&pos[1]===neg[1];
}
const range=n=>Array.from({length:n},(_,i)=>i);
function permutations(L){return L.length?L.flatMap((x,i)=>permutations(L.filter((_,j)=>i!==j)).map(p=>[x,...p])):[[]];}
const sorted=S=>[...new Set(S)].sort((a,b)=>a-b);
const masks=kind=>range(64).filter(m=>detOK(m,kind));
const relabel=(target,F)=>sorted(permutations(range(target===e4?4:5)).map(p=>maskOf(target,(i,j)=>F(p[i],p[j]))));
const rhombus=relabel(e4,(i,j)=>i+j===3&&i*j===0); // one long diagonal
const centered=relabel(e4,(i,j)=>i<3&&j<3); // equilateral long triangle
const path=relabel(e4,(i,j)=>Math.abs(i-j)===1); // long graph of a subpentagon
assert.deepEqual(masks(3),sorted([...rhombus,...centered]));
assert.deepEqual(masks(5),path);
function five(kind){
 const permitted=new Set(masks(kind));
 return range(1024).filter(m=>range(5).every(j=>{
   const L=range(5).filter(k=>k!==j);
   return permitted.has(maskOf(e4,(i,k)=>long(m,e5,L[i],L[k])));
 }));
}
const longTriangle=relabel(e5,(i,j)=>i<3&&j<3);
const longCycle=relabel(e5,(i,j)=>[1,4].includes(Math.abs(i-j)));
assert.deepEqual(five(3),longTriangle);
assert.deepEqual(five(5),longCycle);
console.log(JSON.stringify({ratioThree:{rhombus,centered,five:five(3)},goldenSquare:{four:path,five:five(5)}}));
