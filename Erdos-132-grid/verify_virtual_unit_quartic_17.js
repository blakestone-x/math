'use strict';
// Exact local coefficient checks for the quartic virtual-unit example.
const assert=require('node:assert/strict');
const f=[-49n,1n,-4n,-4n,1n]; // coefficients from constant to quartic
const mod=(x,p)=>((x%p)+p)%p;
const evalF=(p,x)=>p.reduceRight((a,b)=>a*x+b,0n);
function multiply(a,b){
 const c=Array(a.length+b.length-1).fill(0n);
 for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];
 return c;
}
function shift(a,b) {
 let h=Array(a.length).fill(0n),q=[1n];
 for(let i=0;i<a.length;i++){
  for(let j=0;j<q.length;j++)h[j]+=a[i]*q[j];
  q=multiply(q,[b,1n]);
 }
 return h;
}
const mod2=f.map(x=>mod(x,2n));
assert.deepEqual(mod2,[1n,1n,0n,0n,1n]);
assert.equal(mod(evalF(f,0n),2n),1n);
assert.equal(mod(evalF(f,1n),2n),1n);
let rem=mod2.slice();const g=[1n,1n,1n];
for(let k=4;k>=2;k--)if(rem[k])for(let l=0;l<=2;l++)rem[k-2+l]^=g[l];
assert.deepEqual(rem,[1n,0n,0n,0n,0n]); // only irreducible quadratic over F2
const shift1=shift(f,1n);
assert.deepEqual(shift1,[-55n,-15n,-10n,0n,1n]);
assert(shift1.slice(0,4).every(x=>mod(x,5n)===0n));
assert.notEqual(mod(shift1[0],25n),0n);
assert([1n,2n,3n,4n].every(x=>mod(x**4n,5n)===1n));
const mod7=f.map(x=>mod(x,7n));
assert.deepEqual(mod7,[0n,1n,3n,3n,1n]); // T*(T+1)^3, unique simple root 0 at issue
assert.equal(mod(f[1],7n),1n);
const hensel=[];
for(let a=0n;a<343n;a+=7n)if(mod(evalF(f,a),343n)===0n)hensel.push(a);
assert.deepEqual(hensel,[49n]);
assert.equal(f[0],-49n);
assert(evalF(f,0n)<0n&&evalF(f,6n)>0n);
const str=x=>x.map(String);
console.log(JSON.stringify({polynomial:str(f),mod2:str(mod2),mod2QuadraticRemainder:str(rem),shiftAt5:str(shift1),mod7:str(mod7),rootModulo343:String(hensel[0]),norm:'-49',realSignature:[2,1]}));
