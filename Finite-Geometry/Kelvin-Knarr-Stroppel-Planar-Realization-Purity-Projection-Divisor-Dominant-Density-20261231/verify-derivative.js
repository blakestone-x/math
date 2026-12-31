// Exact author diagnostic: integer cubic derivative and GF(8)[eps]/eps².
'use strict';
const assert=require('node:assert/strict');
function determinant(p, mul, sub, add, zero) {
 const cross=(a,b)=>[sub(mul(a[1],b[2]),mul(a[2],b[1])),sub(mul(a[2],b[0]),mul(a[0],b[2])),sub(mul(a[0],b[1]),mul(a[1],b[0]))];
 const r=(i,j)=>cross(cross(p[i],p[j+4]),cross(p[j],p[i+4]));
 const L1=cross(r(0,1),r(2,3)),L2=cross(r(0,2),r(1,3)),L3=cross(r(0,3),r(1,2));
 return cross(L1,L2).reduce((s,x,i)=>add(s,mul(x,L3[i])),zero);
}
const D=p=>determinant(p,(a,b)=>a*b,(a,b)=>a-b,(a,b)=>a+b,0n);
const cases=[
 [[[0,0,4],[4,1,-4],[3,-3,-1],[-1,2,-3]],[0,4,-3],0,0,1977562189824n],
 [[[0,-4,-3],[1,-1,4],[0,4,-4],[-1,-4,-4]],[-4,-2,1],0,0,-478131662694400n],
 [[[2,-3,0],[2,3,-2],[-2,-3,3],[1,2,-1]],[-3,-2,-2],0,2,4183042500n],
 [[[0,-4,2],[4,-3,1],[2,-4,-4],[2,2,-1]],[-4,-3,2],0,0,5791813632n]
];
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a; let g=0n;
for(const [aa,cc,i,j,want] of cases){
 const a=aa.map(v=>v.map(BigInt)),c=cc.map(BigInt);
 const p=a.concat(a.map(v=>v.map((x,k)=>c[k]-x)));
 assert.equal(D(p),0n);
 const F=t=>{let q=p.map(v=>v.slice());q[i][j]+=BigInt(t);return D(q)};
 const num=8n*(F(1)-F(-1))-(F(2)-F(-2));assert.equal(num%12n,0n);
 const d=num/12n;assert.equal(d,want);g=gcd(g,d);console.log('integer derivative',String(d));
}
assert.equal(g,4n);
const m=(a,b)=>{let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&8)a^=11}return z};
const mu=(a,b)=>m(a&7,b&7)|((m(a>>3,b&7)^m(a&7,b>>3))<<3);
const xor=(a,b)=>a^b;
const D2=p=>determinant(p,mu,xor,xor,0);
let a=[[6,6,0],[0,6,7],[5,6,6],[5,5,0]],c=[7,6,7],p=a.concat(a.map(v=>v.map((x,k)=>x^c[k])));
assert.equal(D2(p),0);p[0][0]^=8;assert.equal(D2(p),48);
console.log('gcd',String(g),'GF8 derivative',D2(p)>>3,'PASS');

