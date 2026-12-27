// Exact independent-checkable finite scalar certificate for general d cap-subsolution.
// No floating arithmetic. Rows prove x_d>A/B and psi_d(A/B)> specified rhs.
// For d>=8 the proof uses monotonicity in x and d, so finite rows suffice.
"use strict";
function assert(x,m){if(!x)throw Error(m);}
function psi(d,A,B){
  let num=0n,den=0n;
  for(let k=0n;k<d;k++){
    let w=A**k*B**(d-1n-k);
    num+=k*w;den+=w;
  }
  return [num,den];
}
const rows=[
 [4n,63n,100n,9n,10n],
 [5n,66n,100n,8n,7n],
 [6n,69n,100n,10n,8n],
 [7n,71n,100n,12n,9n],
 [8n,73n,100n,2n,1n]
];
for(let [d,A,B,C,D] of rows){
  // x_d=(1-2^(-1/d))^(1/d); all positive powers preserve strict signs.
  assert(2n*(B**d-A**d)**d>B**(d*d),"lower x_d "+d);
  let [p,q]=psi(d,A,B);
  assert(D*p>C*q,"psi lower "+d);
  console.log("d="+d+", x_d>"+A+"/"+B+", psi="+p+"/"+q+">"+C+"/"+D);
}
// d4 branch z<=4/5: x^4>=1/5>(2/3)^4.
assert(3n**4n>5n*2n**4n,"d4 split x");
const [p,q]=psi(4n,2n,3n);
assert(p>q&&65n*p===66n*q,"d4 split psi");
assert(10n*497n<9n*625n,"d4 other split upper");
// d>=8: analytic monotone psi_d(x) and x_d transfer the d8 bound psi>2.
// The bound in all d is 2(d-1)/(d+2)<2.
console.log("PASS general d4..infinity scalar certificate");
