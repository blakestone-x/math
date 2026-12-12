'use strict';
// Exact exceptional quadratic and Gaussian 9/10-core record checks.
// Usage: node verify_quadratic_rare_distance_catalog_17.js L9.json solutions9.json L10.json solutions.json
const assert=require('node:assert/strict'),fs=require('node:fs');
const [P9,S9,P10,S10]=process.argv.slice(2).map(f=>JSON.parse(fs.readFileSync(f,'utf8')));
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;}
function frac(a,b=1n){assert(b>0n);let g=gcd(a,b);return [a/g,b/g];}
function read(s){let [a,b='1']=s.split('/');return frac(BigInt(a),BigInt(b));}
function add(a,b){return frac(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);}
function neg(a){return [-a[0],a[1]];}
function mul(a,b){return frac(a[0]*b[0],a[1]*b[1]);}
function str(a){return a[1]===1n?String(a[0]):a.join('/');}
const scale=(a,k)=>a.map(x=>mul(x,[BigInt(k),1n]));
const qa=(a,b)=>a.map((x,i)=>add(x,b[i]));
const qm=(a,b,f)=>[
 add(mul(a[0],b[0]),neg(mul(mul(a[1],b[1]),f[0]))),
 add(add(mul(a[0],b[1]),mul(a[1],b[0])),neg(mul(mul(a[1],b[1]),f[1])))
];
function mat(n,p){let z=0;const D=Array.from({length:n},()=>Array(n));for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)D[i][j]=D[j][i]=p[z++];assert.equal(z,p.length);return D;}
const E={
 '9:0':{f:['2','-4','1'],tri:[0,1,3],g:['2','0'],discr:'8',gram:'square over Qsqrt2'},
 '9:49':{f:['16','-12','1'],tri:[0,1,2],g:['4','-1/4'],discr:'80',gram:'pentagonal over Qsqrt5'},
 '9:123':{f:['1','-14','1'],tri:[0,1,3],g:['1','0'],discr:'192',gram:'square over Qsqrt3'},
 '9:143':{f:['1','-18','1'],tri:[0,1,2],g:['11/8','1/8'],discr:'320',gram:'pentagonal over Qsqrt5'},
 '10:19':{f:['1','-18','1'],tri:[0,1,2],g:['11/8','1/8'],discr:'320',gram:'pentagonal over Qsqrt5'},
 '10:63':{f:['5/16','-5/4','1'],tri:[0,1,2],g:['0','1'],discr:'5/16',gram:'pentagonal over Qsqrt5'},
};
const found=[];
const s9=S9.by_pattern.map(x=>x.flexible?[]:x.solutions);
for(const [n,P,S] of [[9,P9,s9],[10,P10,S10]]){
 assert.equal(P.patterns.length,S.length);
 for(let k=0;k<S.length;k++){
  if(Math.max(...P.patterns[k])>=5)continue;
  for(const row of S[k]){
   if(row.f?.length!==3)continue;
   const key=n+':'+k,expected=E[key];
   assert(expected);assert.deepEqual(row.f,expected.f);
   const f=row.f.map(read);assert.deepEqual(f[2],[1n,1n]);
   const disc=add(mul(f[1],f[1]),neg(mul([4n,1n],f[0])));
   assert.equal(str(disc),expected.discr);
   const D=mat(n,P.patterns[k]),L=row.lengths.map(x=>x.map(read));
   const [i,j,l]=expected.tri,a=L[D[i][j]],b=L[D[i][l]],c=L[D[j][l]];
   const x=qa(qa(a,b),scale(c,-1));
   const g=qa(scale(qm(a,b,f),4),scale(qm(x,x,f),-1)).map(str);
   assert.deepEqual(g,expected.g);
   found.push(key);
  }
 }
}
assert.deepEqual(found,Object.keys(E));

const box=[[0,0],[2,0],[0,2],[2,2],[0,1],[1,0],[2,1],[1,2],[1,1]];
const square=[4,8,1,5,2];
const D=mat(9,P9.patterns[84]);
assert.equal(s9[84].length,1);
assert(s9[84][0].f==null);
assert.deepEqual(s9[84][0].lengths.map(x=>mul(read(x),[4n,1n])[0]),square.map(BigInt));
assert(s9[84][0].lengths.every(x=>mul(read(x),[4n,1n])[1]===1n));
for(let i=0;i<9;i++)for(let j=i+1;j<9;j++)
 assert.equal((box[i][0]-box[j][0])**2+(box[i][1]-box[j][1])**2,square[D[i][j]]);
console.log(JSON.stringify({quadraticExceptionalRecords:E,GaussianGrid:{index:84,box,normalizedColors:square}}));
