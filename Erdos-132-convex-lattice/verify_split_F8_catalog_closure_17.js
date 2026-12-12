'use strict';
// Additional exact shape/provenance replay for the split residue-F8 closure.
// Replays alongside the earlier exact census and quadratic/cubic Gram checkers.
const assert=require('node:assert/strict'),fs=require('node:fs'),crypto=require('node:crypto');
const blobs=[
 '1af9e30a2612fa9bbd7264b56d7a6e232ee03d31','5ce4dbc4d289fea9be3faa707068c88035da2a5d',
 'b49a49d183e5d6a8187af99674c472ea651765d8','1846a0723a220a7f1db69ff42a62055ca57402cb'
];
const files=process.argv.slice(2);assert.equal(files.length,4);
const [P9,S9,P10,S10]=files.map((f,i)=>{
 const s=fs.readFileSync(f,'utf8');
 const id=crypto.createHash('sha1').update('blob '+Buffer.byteLength(s,'utf8')+'\0').update(s,'utf8').digest('hex');
 assert.equal(id,blobs[i]);return JSON.parse(s);
});
assert.equal(P9.patterns.length,635);assert.equal(P10.patterns.length,228);
function matrix(n,L){const A=Array.from({length:n},()=>Array(n).fill(-1));let j=0;
 for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)A[a][b]=A[b][a]=L[j++];
 assert.equal(j,L.length);return A;
}
const oct=S9.by_pattern[0].solutions;assert.equal(oct.length,1);
assert.deepEqual(oct[0],{f:['2','-4','1'],lengths:[['1','0'],['4','0'],['4','-1'],['0','1'],['2','0']]});
const O=matrix(9,P9.patterns[0]);assert(O[0].slice(1).every(v=>v===0));
const cycles=[];
for(const [short,long] of [[2,3],[3,2]]){
 const next=O.map(row=>row.map((r,j)=>r===short?j:0).filter(j=>j!==0));
 assert.deepEqual(next.map(L=>L.length),[0,2,2,2,2,2,2,2,2]);
 const cycle=[1,next[1][0]];
 while(cycle.length<8){const prev=cycle.at(-2),z=next[cycle.at(-1)].find(w=>w!==prev);
  assert(!cycle.includes(z));cycle.push(z);}
 assert(next[cycle.at(-1)].includes(1));
 const chord=[null,short,4,long,1];
 for(let i=0;i<8;i++)for(let j=0;j<i;j++){const d=i-j;assert.equal(O[cycle[i]][cycle[j]],chord[Math.min(d,8-d)]);}
 cycles.push(cycle);
}
const grid=S9.by_pattern[84].solutions;assert.equal(grid.length,1);
assert.deepEqual(grid[0],{f:null,lengths:['1','2','1/4','5/4','1/2']});
const G=matrix(9,P9.patterns[84]),coords=[[0,0],[2,0],[0,2],[2,2],[0,1],[1,0],[2,1],[1,2],[1,1]],gaps=[4,8,1,5,2];
for(let i=0;i<9;i++)for(let j=0;j<i;j++)assert.equal((coords[i][0]-coords[j][0])**2+(coords[i][1]-coords[j][1])**2,gaps[G[i][j]]);
assert.equal(coords.filter(([x,y])=>(x+y)%2===0).length,5);
assert.equal(coords.filter(([x,y])=>(x+y)%2===1).length,4);
function pmod(A,B){
 let r=A.slice();while(r.length>=B.length){
  const n=r.length-B.length;
  if(r.at(-1))for(let j=0;j<B.length;j++)r[n+j]^=B[j];
  while(r.length&&r.at(-1)===0)r.pop();
 }return r;
}
const Q=[];
for(const [points,index,P,S,poly,rem] of [
 [9,286,P9.patterns,S9.by_pattern.map(x=>x.solutions),[-1,12,-40,41,-14,1],[1,1]],
 [10,139,P10.patterns,S10,[-1,14,-41,40,-12,1],[1]]
]){
 assert.equal(Math.max(...P[index])+1,5);assert.equal(S[index].length,1);
 const s=S[index][0];assert.deepEqual(s.f,poly.map(String));
 const u=['0','1','0','0','0'];assert(s.lengths.some(x=>x.length===u.length&&x.every((x,j)=>x===u[j])));
 const r=poly.map(x=>x&1);assert.equal(r.at(-1),1);assert.equal(r[0],1);assert.equal(r.reduce((a,b)=>a^b),1);
 assert.deepEqual(pmod(r,[1,1,1]),rem);
 Q.push({points,index,polynomial:poly,mod2:r,quadraticRemainder:rem});
}
assert.deepEqual(S9.by_pattern[124],{flexible:true});
const F=[[1,1,3,6,7,45],[1,1,4,6,6,40],[1,2,2,5,8,44],[1,2,2,6,7,46],
         [1,2,3,5,7,41],[1,2,3,6,6,42],[0,0,2,7,8,56],[0,1,1,6,9,55],[0,1,1,7,8,57]];
const capNine=[];
for(const [dr,t,C,A,B,R] of F){
 const axes=[[C,A],[C,B],...(t?[[A,t],[B,t]]:[])];const totals=axes.map(x=>x[0]+x[1]);
 if(Math.max(...totals)>9)continue;assert.equal(Math.max(...totals),9);
 const splits=axes.filter((_,i)=>totals[i]===9).map(x=>x.slice().sort((a,b)=>a-b));
 assert.equal(splits.length,2);capNine.push({dr,t,C,A,B,splits});
}
assert.deepEqual(capNine,[
 {dr:1,t:2,C:2,A:6,B:7,splits:[[2,7],[2,7]]},
 {dr:1,t:2,C:3,A:6,B:6,splits:[[3,6],[3,6]]},
 {dr:0,t:1,C:1,A:7,B:8,splits:[[1,8],[1,8]]}
]);
console.log(JSON.stringify({blobs,octagonPattern:0,octagonCycles:cycles,gridPattern:84,quinticRecords:Q,capNine}));
