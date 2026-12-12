'use strict';
const assert = require('node:assert/strict');
const vp = (n,p) => { let e=0; while(n && n%p===0) {n/=p; e++;} return e; };
const mod = (a,m) => (a%m+m)%m;
function inv(a,m) {
  let [r,s,t,u]=[m,a,0n,1n];
  while(s) {const q=r/s; [r,s,t,u]=[s,r-q*s,u,t-q*u];}
  assert.equal(r,1n);
  return mod(t,m);
}
function binomialRow(n,limit,m) {
  let b=1n; const row=[b];
  for(let j=1;j<=limit;j++){
    b=b*BigInt(n-j+1)/BigInt(j);
    row.push(mod(b,m));
  }
  return row;
}
function risingRow(n,limit,m){
  let b=1n; const row=[b];
  for(let j=1;j<=limit;j++){
    b=b*BigInt(n+j)/BigInt(j);
    row.push(b%m);
  }
  return row;
}
// Newton-basis formula from A108625, not the signed or positive
// convolution used in the proof.
function shiftedRow(N,max,m){
  const a=binomialRow(N-1,N-1,m), b=risingRow(N-1,N-1,m);
  const w=a.map((x,j)=>x*b[j]%m), values=[];
  for(let k=0;k<=max;k++){
    const row=binomialRow(k,Math.min(k,N-1),m);
    values.push(row.reduce((z,x,j)=>(z+x*w[j])%m,0n));
  }
  return values;
}
function summands(N,T,m){
  const a=binomialRow(N,N,m),b=risingRow(N,N,m);
  return a.map((x,k)=>mod(((N+k)%2?-1n:1n)*x*b[k]**2n*T[k],m));
}

let local=0,interior=0,unit=0,endpoint=0;
const records=[];
for(let e=1;e<=6;e++){
 const N=3**e, M=N/3, P=3n**BigInt(3*e-1), m=3n*P;
 const t=shiftedRow(N,N,m), lower=shiftedRow(M,M,m);
 const a=summands(N,t,m), b=summands(M,lower,m);
 const da=binomialRow(N-1,N-1,m),db=risingRow(N,N-1,m);
 const D=k=>mod((k%2?-1n:1n)*da[k]*db[k]**2n*t[k],m);
 const L=3n**BigInt(2*e);
 for(let q=0;q<M;q++){
  assert.equal(mod(D(3*q+2)-D(3*q),3n*L),L);
  local++;
 }
 let u=0n,total=0n;
 for(let k=0;k<=N;k++){
  if(k%3)u=mod(u+a[k],m);
  else {
   const z=mod(a[k]-b[k/3],m);
   if(k>0&&k<N){assert.equal(z,P);interior++;}
   else {assert.equal(z,0n);if(k===N)endpoint++;}
   total+=z;
  }
 }
 assert.equal(u,(e===1?1n:2n)*P);unit++;
 assert.equal(mod(total+u,m),P);
 records.push([e,Number(mod(total+u,m)/P)]);
}
console.log(JSON.stringify({local,interior,unit,endpoint,records}));
