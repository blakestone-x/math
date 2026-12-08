'use strict';
// Exact centered regular octagon check from the pinned Amit--Claude 9-point catalog.
// Usage: node verify_centered_octagon_catalog_17.js L9.json solutions9.json
const assert=require('node:assert/strict'),fs=require('node:fs');
const [P,S]=process.argv.slice(2).map(p=>JSON.parse(fs.readFileSync(p,'utf8')));
const index=0;
const rows=S.by_pattern[index].solutions;
assert.equal(rows.length,1);
assert.deepEqual(rows[0].f,['2','-4','1']);
assert.deepEqual(rows[0].lengths,[['1','0'],['4','0'],['4','-1'],['0','1'],['2','0']]);
const exponents=[0,4,1,7,5,3,6,2];
// For primitive z=exp(2pi*i/8), t=2+sqrt2.  The squared norms of
// 1-z^h for h=1,2,3,4 are 4-t,2,t,4; N(z^h-0)=1.
const mask=[0,2,4,3,1];
function check(e,m){
 let p=0;
 for(let i=0;i<9;i++)for(let j=i+1;j<9;j++){
  if(i===0){assert.equal(P.patterns[index][p++],0);continue;}
  const k=Math.abs(e[i-1]-e[j-1]);
  assert.equal(P.patterns[index][p++],m[Math.min(k,8-k)]);
 }
 assert.equal(p,36);
}
check(exponents,mask);
// Multiplication of all exponents by 3 exchanges one-step and
// three-step circular distances, verifying the conjugate t=2-sqrt2.
check(exponents.map(k=>3*k%8),[0,3,4,2,1]);
console.log(JSON.stringify({index,exponents,checkedPairsPerConjugate:36,GramClass:'Gaussian'}));
