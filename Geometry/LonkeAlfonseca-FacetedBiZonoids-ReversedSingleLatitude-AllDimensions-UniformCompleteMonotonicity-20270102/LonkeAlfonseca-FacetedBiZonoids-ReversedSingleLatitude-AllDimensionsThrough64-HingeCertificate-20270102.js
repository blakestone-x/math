/* Exact BigInt certificate for the even-dimensional reversed single-latitude bi-zonoid.
   Run node this-file.js. No floating point is used in polynomial arithmetic.
   m=30, ambient dimension 2m+4=64.  */
"use strict";
function trim(a) {
  while (a.length > 1 && a[a.length - 1] === 0n) a.pop();
  return a;
}
function add(a,b) {
  const c=Array(Math.max(a.length,b.length)).fill(0n);
  a.forEach((x,i)=>c[i]+=x); b.forEach((x,i)=>c[i]+=x);
  return trim(c);
}
function scale(a,s) { return trim(a.map(x=>x*s)); }
function mul(a,b) {
  const c=Array(a.length+b.length-1).fill(0n);
  for(let i=0;i<a.length;i++) for(let j=0;j<b.length;j++) c[i+j]+=a[i]*b[j];
  return trim(c);
}
function der(a) { return a.length===1?[0n]:a.slice(1).map((x,i)=>x*BigInt(i+1)); }
function fact(n) { let a=1n; for(let i=2;i<=n;i++) a*=BigInt(i); return a; }
function choose(n,k) { return fact(n)/(fact(k)*fact(n-k)); }
function certify(m) {
  const den=fact(2*m+1);
  const P=Array.from({length:m+1},(_,k)=>
    choose(m,k)*4n**BigInt(k)*fact(k)**2n*(den/fact(2*k+1)));
  const Q=add([den],mul([0n,2n*BigInt(m+1)],P));
  const R=der(mul([0n,1n,1n],mul(P,P)));
  let A=Array.from({length:m+1},(_,k)=>choose(m,k));
  let a=3n,b=0n;
  const receipts=[];
  for(let k=0;k<=m+1;k++) {
    const expected=m+1+k*(3*m+1);
    if(A.length!==expected || A.some(x=>x<=0n)) throw Error("certificate failed at derivative "+k);
    receipts.push([k,A.length]);
    if(k===m+1) break;
    const Qp=der(Q),Rp=der(R);
    A=add(mul(A,add(scale(mul(Qp,R),a),scale(mul(Q,Rp),b))),
          scale(mul(der(A),mul(Q,R)),-1n));
    a++; b+=2n;
  }
  return receipts;
}
console.log(JSON.stringify({m:30,dimension:64,allCoefficientsPositive:certify(30)}));
