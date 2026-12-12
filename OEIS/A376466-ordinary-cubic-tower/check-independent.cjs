'use strict';
const assert = require('node:assert/strict');
const vectors = [[5,5],[5,10],[5,25],[5,50],[5,75],[5,125],[5,250],[5,625],
  [7,7],[7,14],[7,49],[7,98],[7,343],[11,11],[11,121],[13,13],
  [3,3],[3,9],[3,27]];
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
let scaledRow=0, scaledAbove=0, scaledSummand=0, unitShells=0, ordinaryTowers=0, uniform=0, atThree=0;
for(const [p,N] of vectors){
  const e=vp(N,p), M=N/p, P=BigInt(p), m=P**BigInt(3*e), bound=N+2*p;
  const t=shiftedRow(N,bound,m), lower=shiftedRow(M,Math.floor(bound/p),m);
  let H=0n;
  for(let k=0;k<=bound;k++){
    if(k%p) H=mod(H+inv(BigInt(k),m),m);
    const err=t[k]-lower[Math.floor(k/p)]*(1n-BigInt(N)*H);
    assert.equal(err%(P**BigInt(2*e)),0n, `uniform ${p} ${N} ${k}`);
    uniform++; if(p===3) atThree++;
    if(p>=5 && k>0 && k%p===0){
      const f=Math.min(e,vp(k,p));
      assert.equal(err%(P**BigInt(2*e+f)),0n,`scaled row ${p} ${N} ${k}`);
      scaledRow++; if(k>N) scaledAbove++;
    }
  }
  if(p===3) continue;
  const a=summands(N,t,m), b=summands(M,lower,m);
  let unit=0n;
  a.forEach((term,k)=>{
    if(k%p) unit=mod(unit+term,m);
    else {assert.equal(term,b[k/p], `scaled term ${p} ${N} ${k}`); scaledSummand++;}
  });
  assert.equal(unit,0n); unitShells++;
  assert.equal(mod(a.reduce((x,y)=>x+y,0n)-b.reduce((x,y)=>x+y,0n),m),0n);
  ordinaryTowers++;
}
console.log(JSON.stringify({ uniform, atThree, scaledRow, scaledAbove, scaledSummand, unitShells, ordinaryTowers }));
