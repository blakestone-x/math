'use strict';
const assert=require('node:assert/strict');
const add=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n));
const mul=(a,b)=>{const c=Array(a.length+b.length-1).fill(0n); for(let j=0;j<a.length;j++)for(let k=0;k<b.length;k++)c[j+k]+=a[j]*b[k];return c};
const es=(xs)=>xs.reduce((p,x)=>mul(p,[1n,x]),[1n]);
function powers(e,N){
  const p=[4n];
  for(let n=1;n<=N;n++){
    let v=0n;
    for(let j=1;j<=Math.min(n-1,4);j++)v+=(j%2?1n:-1n)*e[j]*p[n-j];
    if(n<=4)v+=(n%2?1n:-1n)*BigInt(n)*e[n];
    p.push(v);
  }
  return p;
}
function newton(d,P){
 const c=[1n];
 for(let k=1;k<=d;k++){
   let t=0n; for(let j=1;j<=k;j++)t-=c[k-j]*P(j);
   assert.equal(t%BigInt(k),0n); c.push(t/BigInt(k));
 }
 return c;
}
const parts=[[4,0,0,0],[3,1,0,0],[2,2,0,0],[2,1,1,0],[1,1,1,1]];
function denominator(e){
 const [,v,e2,e3,e4]=e;
 const a=-e2,b=2n*e3,c=-3n*e4;
 const p=powers([1n,0n,a,b,c],48);
 const q=powers([1n,b,a*c,0n,c**3n],12);
 const half=(t)=>{assert.equal(t%2n,0n);return t/2n};
 return [
 newton(4,k=>p[4*k]),
 newton(12,k=>p[3*k]*p[k]-p[4*k]),
 newton(6,k=>half(p[2*k]**2n-p[4*k])),
 newton(12,k=>p[k]*q[k]-4n*c**BigInt(k)),
 [1n,-c]];
}
function spectralPoly(roots,part){
 const arr=[];
 for(let a=0;a<5;a++)for(let b=0;b<5;b++)for(let c=0;c<5;c++)for(let d=0;d<5;d++){
  const ex=[a,b,c,d]; if(ex.slice().sort((a,b)=>b-a).join()!==part.join()) continue;
  arr.push(-ex.reduce((p,x,i)=>p*roots[i]**BigInt(x),1n));
 }
 return es(arr);
}
let factors=0, tails=0, words=0;
for(let i=-4;i<=4;i++)for(let j=-3;j<=3;j++){
 const roots=[BigInt(i),BigInt(j),5n,BigInt(-i-j-5)];
 const [,s1,a,b,c]=es(roots); assert.equal(s1,0n);
 const ds=denominator([1n,8n,-36n*a,216n*b/2n,-1296n*c/3n]);
 const scaled=roots.map(x=>6n*x);
 for(let u=0;u<5;u++){assert.deepEqual(ds[u],spectralPoly(scaled,parts[u]));factors++;}
}
for(let s=-12;s<=12;s++){
 const x=[BigInt(s),BigInt(s%4-2),2n,1n], e=es(x);
 const D=denominator(e).reduce(mul,[1n]);
 const row=[1n]; let last=x.slice();
 for(let n=1;n<=100;n++){
   const total=last.reduce((x,y)=>x+y,0n);
   row.push(total); last=last.map((v,i)=>(total-v)*x[i]);
 }
 const rowCheck=mul([1n,0n,-e[2],-2n*e[3],-3n*e[4]],row);
 // Cross-check separate Smirnov numerator/denominator on each width.
 assert.deepEqual(rowCheck.slice(0,5),e);
 for(let n=5;n<=100;n++){assert.equal(rowCheck[n],0n);words++;}
 const num=mul(D,row.map(v=>v**4n)); assert.equal(D.length,36);
 assert.equal(81n*num[35],175n*(-3n*e[4])**35n);
 for(let n=36;n<=100;n++){assert.equal(num[n],0n);tails++;}
}
console.log(JSON.stringify({factor_comparisons:factors,one_row_identity_checks:words,four_row_tail_checks:tails, top_numerator_checks:25}));
