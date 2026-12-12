'use strict';

// Exact Eulerian-square edge certificates at dyadic approximations to exp(-(n+1)g'(j)).
// The approximations select dyadic radii; every dominance test thereafter is BigInt-exact.
function squareRow(n) {
  const rows=[[1n],[0n,1n]];
  for(let i=2;i<=n;i++){
    const row=Array(i+1).fill(0n), old=rows[i-1];
    for(let k=1;k<=i;k++) row[k]=BigInt(k)*(old[k]||0n)+BigInt(i-k+1)*old[k-1];
    rows.push(row);
  }
  const b=Array(n+1).fill(0n);
  for(let k=1;k<=n;k++) for(let i=k;i<=n;i++) b[k]+=rows[n][i]*rows[i][k];
  return b;
}
function dyadicRadius(n,j){
  const slope=j===1?.5:1/(j-1)-1/(j*Math.log(j));
  const u=(n+1)*slope, q=Math.floor(-u/Math.LN2), mantissa=Math.exp(-u-q*Math.LN2);
  return { M:BigInt(Math.floor(mantissa*2**32)), d:BigInt(32-q), u };
}
function verify(n){
  const b=squareRow(n), J=Math.floor(.4*Math.sqrt(n));
  let prev=null;
  for(let j=1;j<=J;j++){
    const {M,d,u}=dyadicRadius(n,j);
    if(prev&&(M<<prev.d)<=(prev.M<<d)) throw Error('radii not increasing');
    prev={M,d};
    let other=0n, main=0n, power=1n;
    for(let k=1;k<=n;k++){
      power*=M;
      const term=(b[k]*power)<<(d*BigInt(n-k));
      if(k===j) main=term; else other+=term;
    }
    if(main<=other)throw Error('strict monomial dominance failed: n='+n+' j='+j);
    if(j===J && u>=3*Math.sqrt(n))throw Error('terminal radius did not reach the two-pole window');
  }
  return J;
}
const sizes=[300,384,512,768], count=sizes.reduce((c,n)=>c+verify(n),0);
console.log(count+' exact edge-disk Rouché certificates at degrees '+sizes.join(', ')+'.');
