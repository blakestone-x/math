'use strict';
const fs=require('node:fs');
const assert=require('node:assert/strict');
const {createHash}=require('node:crypto');

const seed8=['1333310','3322223','3100111','1111022','2231133','0220000','0002332','2013201'];
const seed5=['2130000010','1222221111','3111111203','0002102322','3323333330'];
const partial=new Set([1,4,6,9,10,11,12]); // zero-based
assert.equal(partial.size,7);
assert.equal(process.argv.length,3);
const seed6=fs.readFileSync(process.argv[2],'utf8').split(/\r?\n/).filter(l=>/^[0-3]{15}$/.test(l)).sort();
assert.equal(seed6.length,6);
const expected='ce9344d454f22de658d3ee0f38b8a9e612ba34fc591d301565b756538eb00405';
assert.equal(createHash('sha256').update(seed6.join('\n')+'\n').digest('hex'),expected);

function edit(x,y) {
 const d=Array.from({length:y.length+1},(_,j)=>j);
 for(let i=1;i<=x.length;i++) {
  let diagonal=d[0];d[0]=i;
  for(let j=1;j<=y.length;j++) {
   const up=d[j];
   d[j]=Math.min(up+1,d[j-1]+1,diagonal+Number(x[i-1]!==y[j-1]));
   diagonal=up;
  }
 }
 return d[y.length];
}
function alignment(x,y){
 let row=new Uint16Array(y.length+1);
 for(const a of x){
  const out=new Uint16Array(y.length+1);
  for(let j=1;j<=y.length;j++)out[j]=Math.max(row[j],out[j-1],row[j-1]+1+Number(a===y[j-1]));
  row=out;
 }
 return x.length+y.length-row[y.length];
}
function check(w,n,d,exact=true) {
 assert(w.every(x=>x.length===n));
 assert.equal(new Set(w).size,w.length);
 let k=0;
 for(let i=0;i<w.length;i++)for(let j=i+1;j<w.length;j++){
  const u=edit(w[i],w[j]);assert.equal(u,alignment(w[i],w[j]));
  assert(exact?u===d:u>=d);k++;
 }
 return k;
}
const expand=(w,r,part)=>w.map(s=>[...s].map((a,j)=>a.repeat(r+Number(part.has(j)))).join(''));
console.log(JSON.stringify({seed5:check(seed5,10,9),seed6:check(seed6,15,13),seed8:check(seed8,7,6)}));
for(let r=1;r<=8;r++) {
 const n=15*r+7,d=13*r+6,w=expand(seed6,r,partial);
 console.log(JSON.stringify({r,n,d,pairs:check(w,n,d)}));
}
const choose2=x=>x*(x-1)/2;
function minimum(m){
 let best=Infinity;
 for(let a=0;a<=m;a++)for(let b=0;b<=m-a;b++)for(let c=0;c<=m-a-b;c++){
  best=Math.min(best,choose2(a)+choose2(b)+choose2(c)+choose2(m-a-b-c));
 }return best;
}
const thresholds=[[5,1],[6,2],[7,3],[9,6],[10,8],[13,15],[22,50]];
for(const [m,b] of thresholds)assert.equal(minimum(m),b);
const corrections=[[11,10,5],[12,11,5],[13,12,5],[14,13,5],[15,13,7],[12,10,10],[14,11,22],[16,13,13]];
for(const [n,d,m] of corrections)assert(n*minimum(m)>(n-d)*choose2(m));
console.log(JSON.stringify({thresholds,corrections:corrections.map(([n,d,m])=>[n,d,n*minimum(m),(n-d)*choose2(m)])}));
