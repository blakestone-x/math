'use strict';
// Exact extraction from the immutable Amit–Claude g7-v3 data at
// c2b14bc8c617fbcb1ef8eea993b1185acc4d5642.
// Usage:
// node verify_eisenstein_split_catalog_17.js L9.json solutions9.json L10.json solutions.json
const assert=require('node:assert/strict'), fs=require('node:fs');
const read=p=>JSON.parse(fs.readFileSync(p,'utf8'));
const [P9,S9,P10,S10]=process.argv.slice(2).map(read);
assert.equal(P9.n,9);assert.equal(P10.n,10);
assert.equal(P9.patterns.length,635);assert.equal(P10.patterns.length,228);
assert.equal(S9.by_pattern.length,635);assert.equal(S10.length,228);

function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function frac(s){const [a,b='1']=s.split('/').map(x=>x);return [BigInt(a),BigInt(b)];}
function squarefree(x){
 assert(x>0n);for(let p=2n;p*p<=x;++p)while(x%(p*p)===0n)x/=p*p;return x;
}
function integralPolynomial(p){
 const q=p.map(frac),d=q.reduce((a,[,b])=>a*b/gcd(a,b),1n);
 let c=q.map(([a,b])=>a*(d/b)),g=c.reduce(gcd,0n);
 return c.map(x=>x/g);
}
function evalMod2(poly,x){return poly.reduceRight((a,b)=>(a*x+b)&1n,0n);}
function modPoly2(p,q){
 let c=p.slice();while(c.length>=q.length){
   let z=c.length-q.length;if(c.at(-1))for(let i=0;i<q.length;++i)c[i+z]^=q[i];
   while(c.length&&c.at(-1)===0n)c.pop();
 }
 return c;
}
function field(s){
 if(!s.f)return 'Q';
 assert(s.lengths.some(a=>Array.isArray(a)&&a[0]==='0'&&a[1]==='1'&&a.slice(2).every(x=>x==='0')));
 const p=integralPolynomial(s.f),deg=p.length-1;
 if(deg===2){const [a,b,c]=p;return 'Qsqrt'+squarefree(b*b-4n*a*c);}
 assert(deg===3||deg===5);
 const p2=p.map(x=>x&1n);assert.equal(p2.at(-1),1n);
 assert.notEqual(evalMod2(p2,0n),0n);assert.notEqual(evalMod2(p2,1n),0n);
 if(deg===5)assert(modPoly2(p2,[1n,1n,1n]).length>0);
 // A reducible cubic/quintic has a factor of degree ≤1/≤2.
 return 'degree'+deg;
}
function matrix(n,p){
 let D=Array.from({length:n},()=>Array(n).fill(-1)),k=0;
 for(let i=0;i<n;++i)for(let j=i+1;j<n;++j)D[i][j]=D[j][i]=p[k++];
 assert.equal(k,p.length);return D;
}
function rationalClass(n,p,s){
 const Q=s.lengths.map(frac);assert(Q.every(([a,b])=>a>0n&&b>0n));
 const idx=Q.reduce((m,[a,b],i)=>a*Q[m][1]<Q[m][0]*b?i:m,0),[u,v]=Q[idx];
 const L=Q.map(([a,b])=>{assert.equal((a*v)%(b*u),0n);return a*v/(b*u);});
 const D=matrix(n,p),classes=new Set;
 for(let i=0;i<n;++i)for(let j=0;j<i;++j)for(let k=0;k<j;++k){
  let a=L[D[i][j]],b=L[D[i][k]],c=L[D[j][k]],disc=4n*a*b-(a+b-c)**2n;
  assert(disc>=0n);if(disc>0n)classes.add(String(squarefree(disc)));
 }
 assert.equal(classes.size,1);
 return L.slice().sort((a,b)=>a<b?-1:a>b?1:0).join('.')+'|'+[...classes][0];
}
function census(n,P,S){
 const fields={},spectra={},flex=[];
 for(let i=0;i<P.length;++i){
   if(Math.max(...P[i])+1>5)continue;
   if(S[i]?.flexible){flex.push(i);continue;}
   for(let s of S[i]){
      assert.equal(s.lengths.length,Math.max(...P[i])+1);
      const f=field(s);fields[f]=(fields[f]||0)+1;
      if(f==='Q'){const g=rationalClass(n,P[i],s);spectra[g]=(spectra[g]||0)+1;}
   }
 }
 return {fields,spectra,flex};
}
const N9=P9.patterns,N10=P10.patterns;
const C9=census(9,N9,S9.by_pattern.map(a=>a.flexible?a:a.solutions));
const C10=census(10,N10,S10);
assert.deepEqual(C9,{
 fields:{Qsqrt2:1,Q:49,Qsqrt5:2,degree3:2,Qsqrt3:1,degree5:1},
 spectra:{'1.3.4.7.12|3':2,'1.3.4.7.9|3':41,'1.3.4.7|3':2,'1.2.4.5.8|1':1,'1.3.4.7.13|3':3},
 flex:[124]
});
assert.deepEqual(C10,{
 fields:{Q:15,Qsqrt5:2,degree3:1,degree5:1},
 spectra:{'1.3.4.7.9|3':15},flex:[]
});
console.log({C9,C10});

// Pattern 124, after scaling the catalogue's unit edge by s+sqrt(-3).
// Each point has lattice coordinates a(s)+b(s)*omega. Each affine
// polynomial is stored as [constant, linear coefficient].
const pts=[
 [[0,0],[0,0]], [[1,1],[-2,0]], [[-4,0],[5,1]],
 [[-1,1],[2,0]], [[-2,0],[1,1]], [[3,1],[0,0]],
 [[-2,0],[-2,0]], [[0,0],[3,1]], [[-4,0],[2,0]]
];
const sub=(a,b)=>[a[0]-b[0],a[1]-b[1]];
const mul=(a,b)=>[a[0]*b[0],a[0]*b[1]+a[1]*b[0],a[1]*b[1]];
const add=(a,b)=>a.map((x,i)=>x+b[i]);
const L=[[3,0,1],[21,6,1],[9,6,1],[12,0,0],[39,12,1]];
let pos=0;
for(let i=0;i<9;++i)for(let j=i+1;j<9;++j){
 const a=sub(pts[i][0],pts[j][0]),b=sub(pts[i][1],pts[j][1]);
 // Canonical integer coefficients: JavaScript distinguishes -0 from 0 in deepEqual.
 assert.deepEqual(add(add(mul(a,a),mul(a,b)),mul(b,b)).map(x=>x===0?0:x),L[N9[124][pos++]]);
}
const mult=[[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]];
const hist=X=>[0,1,2,3].map(d=>X.filter(x=>x===d).length).filter(Boolean).sort((a,b)=>b-a);
const projections=[];
for(let w of [2,3]){
 let split=pts.map(([a,b])=>(a[1]&1)^mult[w][b[1]&1]); // v(s)<0: divide by s.
 assert.deepEqual(hist(split),[3,3,3]);
 const unit=[];
 for(let t of [0,2,3]){ // integral s with residue not 1
  split=pts.map(([a,b])=>(a[0]&1)^mult[a[1]&1][t]^mult[w][(b[0]&1)^mult[b[1]&1][t]]);
  assert.deepEqual(hist(split),[3,3,3]);unit.push(hist(split));
 }
 const close=[];
 for(let t=0;t<4;++t){ // s=1+2T and reduce the quotient coordinates modulo 2
   split=pts.map(([a,b])=>{
     assert.equal((a[0]+a[1])&1,0);assert.equal((b[0]+b[1])&1,0);
     const a2=((a[0]+a[1])/2&1)^mult[a[1]&1][t];
     const b2=((b[0]+b[1])/2&1)^mult[b[1]&1][t];
     return a2^mult[w][b2];
   });
   assert.deepEqual(hist(split),t===0?[3,3,3]:[3,2,2,2]);close.push(hist(split));
 }
 projections.push({w,unit,close});
}
console.log({projections});
