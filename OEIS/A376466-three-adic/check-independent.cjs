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

const vectors=[3,6,12,21,9,18,36,45,27,54,81,162,243,486];
let strengthened=0, above=0, scaled=0; const values={1:[],2:[]};
for(const N of vectors){
  const p=3,M=N/p,e=vp(N,p),m=3n**BigInt(3*e+1),target=3n**BigInt(3*e-1),bound=N+2*p;
  const t=shiftedRow(N,bound,m),s=shiftedRow(M,Math.floor(bound/p),m);
  let H=0n;
  for(let k=1;k<=bound;k++){
    if(k%p) H=mod(H+inv(BigInt(k),m),m);
    else{
      const f=Math.min(e,vp(k,3));
      assert.equal((t[k]-s[k/3]*(1n-BigInt(N)*H))%(3n**BigInt(2*e+f-1)),0n);
      strengthened++; if(k>N)above++;
    }
  }
  const a=summands(N,t,m),b=summands(M,s,m);
  let unit=0n,diff=0n;
  a.forEach((x,k)=>{
    if(k%3)unit+=x;
    else{assert.equal((x-b[k/3])%target,0n);scaled++;}
    diff+=x-(k%3?0n:b[k/3]);
  });
  assert.equal(unit%target,0n);assert.equal(diff%target,0n);
  const multiplier=N/3**e;
  if(multiplier in values){
    let v=0,r=mod(diff,m);assert(r>0n);
    while(r%3n===0n){v++;r/=3n;}values[multiplier].push(v);
  }
}
assert.deepEqual(values,{1:[2,5,8,11,14],2:[3,6,9,12,15]});
console.log(JSON.stringify({towers:vectors.length,strengthened,above,scaled,values}));
