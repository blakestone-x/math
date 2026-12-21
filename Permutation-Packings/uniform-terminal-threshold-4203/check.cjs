'use strict';
const assert=require('node:assert/strict');
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b];}return a<0n?-a:a;};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);const d=gcd(a,b);return [a/d,b/d];};
const add=(a,b)=>R(a[0]*b[1]+a[1]*b[0],a[1]*b[1]), mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>R(a[0]*b[1],a[1]*b[0]), neg=a=>[-a[0],a[1]];
function arrays(g,a) {
 const d=add(R(g),a),A=[],B=[];
 for(let j=2;j<g;j++)A.push(R(j,g));
 A.push(R(g+1,g));
 for(let j=1;j<g;j++)B.push(div(add(a,R(j)),d));
 return {A,B,d};
}
function T(g,a,max) {
 const {A,B}=arrays(g,a), row=[R(1)];
 for(let n=0;n<max;n++){
  let v=row[n];for(let j=0;j<A.length;j++)v=mul(v,div(add(R(n),A[j]),add(R(n),B[j])));
  row.push(v);
 }
 return row;
}
let prefixes=0,differences=0;
for(let g=4;g<=16;g++)for(const a of [R(2*g,g-3),add(R(2*g,g-3),R(1,7)),R(2*g)]) {
 const {A,B,d}=arrays(g,a);let v=R(0);
 for(let j=0;j<A.length;j++){v=add(v,add(B[j],neg(A[j])));assert(v[0]>=0n);prefixes++;}
 for(const b of [R(-5,7),R(1),R(71),R(1000)]) {
  const r=div(add(b,R(1)),d);
  let row=T(g,a,16).map((v,n)=>mul(v,div(r,add(r,R(n)))));
  while(row.length){for(const x of row){assert(x[0]>=0n);differences++;}
    row=row.slice(1).map((x,j)=>add(row[j],neg(x)));
  }
 }
}
const fail=[];
for(const [g,a,N] of [[2,R(5),1],[3,R(12),1],[4,R(7),266],[5,R(4),7],[6,R(3),3],[7,R(3),31]]){
 const {d}=arrays(g,a),row=T(g,a,N);
 const n=row.findIndex((x,j)=>j>0&&x[0]>x[1]);
 assert(n>0);
 const [u,v]=row[n],r=R((BigInt(n)*v)/(u-v)+1n);
 const b=add(mul(d,r),R(-1)), witness=mul(row[n],div(r,add(r,R(n))));
 assert(witness[0]>witness[1]);fail.push({g,a:a.join('/'),n,b:b.join('/')});
}
console.log({prefixes,differences,fail});