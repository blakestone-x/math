'use strict';
const assert=require('node:assert/strict');
function ch(n,k){let c=1n;for(let j=1;j<=k;j++)c=c*BigInt(n+1-j)/BigInt(j);return c;}
let checks=0;
for(const [p,q] of [[0n,0n],[9n,1n],[3n,-1n],[7n,-3n],[1n,-2n],[4n,4n],[13n,2n]]){
  const ds=Array.from({length:115},()=>Array(21).fill(0n));ds[1][0]=1n;ds[3][0]=p;
  for(let i=4;i<ds.length;i++)
    for(let n=0;n<=20;n++)
      ds[i][n]=(p+q)*ds[i-2][n]-p*q*ds[i-4][n]+(n===0?0n:ds[i-4][n-1]);
  for(let n=0;n<=20;n++)for(let ell=0;ell<=15;ell++){
    let sum=0n;
    for(let j=0;j<=ell;j++){
      const k=ell-j;
      sum+=(p-q)**BigInt(j)*q**BigInt(k)*ch(n+j,j)*ch(2*n+j+k,k);
    }
    assert.equal(ds[4*n+2*ell+1][n],sum); checks++;
  }
}
console.log({checks});
