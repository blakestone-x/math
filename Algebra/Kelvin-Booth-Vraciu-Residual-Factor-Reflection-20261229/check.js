// Node.js exact determinant and residual-factor cross-product audit.
// No dependencies. Expected output: 624 exact checks, all passed.
"use strict";
function binom(t,k) {
  if(k<0) return 0n;
  let a=1n;
  for(let i=0;i<k;i++) a=a*(BigInt(t)-BigInt(i))/BigInt(i+1);
  return a;
}
function det(A) {
  const n=A.length;
  let sign=1n, d=1n;
  for(let k=0;k<n-1;k++){
    let i=k;
    while(i<n&&A[i][k]===0n)i++;
    if(i===n)return 0n;
    if(i!==k){[A[i],A[k]]=[A[k],A[i]];sign=-sign;}
    const p=A[k][k];
    for(let i=k+1;i<n;i++){
      for(let j=k+1;j<n;j++){
        const x=A[i][j]*p-A[i][k]*A[k][j];
        if(x%d)throw Error("Bareiss division not exact");
        A[i][j]=x/d;
      }
      A[i][k]=0n;
    }
    d=p;
  }
  return sign*A[n-1][n-1];
}
function A(K,L,e,t){
  return Array.from({length:2*L},(_,i)=>
    Array.from({length:2*L},(_,j)=>j===2*L-1
      ? ((i<L?L-K+i+1:i+1-K+e)%2===0?1n:-1n)
      : binom(t,i<L?i-j+K:j-i+L-K)));
}
function H(K,L,e,t){
  let a=1n, d=L-K;
  for(let r=0;r<L;r++)
    a*=BigInt(t-r)**BigInt(L-r-Number(r%2!==e));
  for(let r=1;r<K;r++)
    a*=BigInt(t+r)**BigInt(K-r+Math.max(0,d-r));
  for(let r=L;r<2*L;r++)
    a*=BigInt(t+r)**BigInt(Math.min(d-1,r-L,2*L-1-r)+Number(r%2!==e));
  return a;
}
let count=0;
for(let K=1;K<=12;K++)
  for(let L=K+1;L<=2*K;L++)
    for(const t of [L,L+1,L+3,2*L+7])
      for(let e=0;e<2;e++){
        const ep=(e+L-1)%2, tp=-t-L;
        const x=det(A(K,L,e,t)),y=det(A(K,L,ep,tp));
        const Fx=H(K,L,e,t), Fy=H(K,L,ep,tp);
        // Booth--Vraciu (24): leading normalization differs by (-1)^e.
        if(Fx===0n||Fy===0n)throw Error("invalid evaluation");
        if(x*Fy!==(e===ep?1n:-1n)*y*Fx)
          throw Error("identity failed: "+[K,L,e,t].join(","));
        count++;
      }
console.log(count+" exact checks, all passed");

