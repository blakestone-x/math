'use strict';
// Exact sqrt(3) index-123 geometry for the split residue-F4 proof.
// Usage: node verify_sqrt3_nine_core_split_17.js L9.json solutions9.json
const assert=require('node:assert/strict'),fs=require('node:fs');
const [P,S]=process.argv.slice(2).map(f=>JSON.parse(fs.readFileSync(f,'utf8')));
const idx=123,row=S.by_pattern[idx].solutions[0];
assert.equal(S.by_pattern[idx].solutions.length,1);
assert.deepEqual(row.f,['1','-14','1']);
assert.deepEqual(row.lengths,[['1','0'],['1/2','1/2'],['1/4','1/4'],['0','1']]);
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;}
function q(a,b=0,d=1){[a,b,d]=[a,b,d].map(BigInt);assert(d!==0n);if(d<0n)[a,b,d]=[-a,-b,-d];const g=gcd(gcd(a,b),d);return [a/g,b/g,d/g];}
const a=(x,y)=>q(x[0]*y[2]+y[0]*x[2],x[1]*y[2]+y[1]*x[2],x[2]*y[2]);
const n=x=>q(-x[0],-x[1],x[2]), u=(x,y)=>a(x,n(y));
const m=(x,y)=>q(x[0]*y[0]+3n*x[1]*y[1],x[0]*y[1]+x[1]*y[0],x[2]*y[2]);
const inv=x=>q(x[0]*x[2],-x[1]*x[2],x[0]**2n-3n*x[1]**2n);
const div=(x,y)=>m(x,inv(y)),dbl=x=>a(x,x),zero=x=>x[0]===0n&&x[1]===0n;
const dist=(x,y)=>a(m(u(x[0],y[0]),u(x[0],y[0])),m(u(x[1],y[1]),u(x[1],y[1])));
const norm=x=>a(m(x[0],x[0]),m(x[1],x[1]));
function sign(x){
 const b=x[0],c=x[1],sg=t=>t>0n?1:t<0n?-1:0;
 return !b?sg(c):!c||sg(b)===sg(c)?sg(b):sg(b)*sg(b*b-3n*c*c);
}
const coord=[
 [[0],[0]], [[1],[0]], [[-1,-1],[0]], [[0,-1,2],[1,0,2]],
 [[0,-1,2],[-1,0,2]], [[1,0,2],[2,1,2]], [[1,0,2],[-2,-1,2]],
 [[-1,-1,2],[-1,-1,2]], [[-1,-1,2],[1,1,2]]
].map(x=>x.map(t=>q(...t)));
const palette=[q(1),q(4,2),q(2,1),q(7,4)], old=new Set(palette.map(String));
let p=0;for(let i=0;i<9;i++)for(let j=i+1;j<9;j++)
 assert.deepEqual(dist(coord[i],coord[j]),palette[P.patterns[idx][p++]]);
const max=palette[3];
const cats=[new Set(),new Set(),new Set()]; let trials=0;
for(let i=0;i<9;i++)for(let j=i+1;j<9;j++)for(let k=j+1;k<9;k++){
 const [A,B,C]=[coord[i],coord[j],coord[k]];
 const a1=dbl(u(B[0],A[0])),b1=dbl(u(B[1],A[1]));
 const a2=dbl(u(C[0],A[0])),b2=dbl(u(C[1],A[1]));
 const c1=u(norm(B),norm(A)),c2=u(norm(C),norm(A));
 const D=u(m(a1,b2),m(a2,b1));if(zero(D))continue;trials++;
 const W=[div(u(m(c1,b2),m(c2,b1)),D),div(u(m(a1,c2),m(a2,c1)),D)];
 if(coord.some(x=>String(W)===String(x)))continue;
 const R=coord.map(x=>dist(x,W));
 if(new Set(R.map(String)).size>4)continue;
 cats[0].add(String(W));
 if(R.some(x=>old.has(String(x))))continue;
 cats[1].add(String(W));
 if(R.some(x=>sign(u(x,max))>=0))continue;
 cats[2].add(String(W));
}
// Integral coefficients a+b*i+c*omega+d*i*omega, omega=(1+i*sqrt(3))/2.
const basis=[
 [0,0,0,0],[1,0,0,0],[-1,-1,0,2],[0,0,0,1],[0,-1,0,1],
 [0,1,1,0],[1,-1,-1,0],[0,-1,-1,1],[-1,0,1,1]
];
assert.deepEqual(basis.map(([a,b,c,d])=>[q(2*a+c,-d,2),q(2*b+d,c,2)]),coord);
for(let alpha of [2,3]){
 const digits=basis.map(([a,b,c,d])=>((a+b)&1)^(((c+d)&1)?alpha:0));
 assert.deepEqual([0,1,2,3].map(d=>digits.filter(x=>x===d).length).sort(),[2,2,2,3]);
}
assert.equal(trials,81);
assert.deepEqual(cats.map(x=>x.size),[4,4,4]);
console.log(JSON.stringify({idx,trials,circumcentres:cats.map(x=>x.size),valid:[...cats[2]]}));
