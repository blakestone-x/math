'use strict';
const a=require('node:assert/strict');
function bin(n,k) { if (k<0||n<k) return 0n; let b=1n; for(let v=1;v<=k;v++) b=b*BigInt(n-v+1)/BigInt(v); return b; }
function power(x,j){return BigInt(x)**BigInt(j);}
const pairs=[[0,0],[5,0],[1,1],[1,-1],[4,-4],[8,-3],[2,-4],[1,2],[3,4],[-2,7],[-1,-5],[0,2]];
let direct=0,symmetric=0,endpoint=0;
for(const [p,q] of pairs) {
  const ns=15,ms=15,L=4*ns+2*ms+2;
  const D=Array.from({length:L},()=>Array(ns+1).fill(0n));
  D[1][0]=1n; D[3][0]=BigInt(p);
  for(let u=4;u<L;u++) for(let n=0;n<=ns;n++) D[u][n]=BigInt(p+q)*D[u-2][n]-BigInt(p*q)*D[u-4][n]+(n>0?D[u-4][n-1]:0n);
  for(let n=0;n<=ns;n++) for(let m=0;m<=ms;m++){
    let orig=0n;
    for(let j=0;j<=m;j++) { const k=m-j; orig+=power(p,j)*power(q,k)*bin(n+j,j)*bin(n+k-1,k); }
    if(n===0) orig=power(p,m); // (0)_0=1, others vanish.
    a.equal(orig,D[4*n+2*m+1][n]); direct++;
    if(q<0&&p>=-q){
      let form=0n;
      for(let j=0;j<=m;j++){
        const ell=m-j,R=Math.floor(ell/2);
        let inner=0n;
        for(let r=0;r<=R;r++){
          const br=bin(j+ell-2*r,j), next=r===R?0n:bin(j+ell-2*r-2,j);
          a(br>=next); inner+=(br-next)*bin(n+r,r);
        }
        form+=power(p+q,j)*power(-q,ell)*bin(n+j,j)*inner;
      }
      a.equal(form,orig); a(form>=0n); symmetric++;
    }
  }
  if(q>p&&p>=0){
    for(let m=1;m<=35;m++){
      let c=0n; // 2^m m! times [x^m] sqrt((1-qx)/(1-px)).
      for(let j=0;j<=m;j++){
        const k=m-j; let x=1n,y=1n;
        for(let z=0;z<j;z++) x*=BigInt(1+2*z);
        for(let z=0;z<k;z++) y*=BigInt(-1+2*z);
        c+=bin(m,j)*power(p,j)*power(q,k)*x*y;
      }
      a(c<0n); endpoint++;
    }
  }
}
console.log({direct,symmetric,endpoint});