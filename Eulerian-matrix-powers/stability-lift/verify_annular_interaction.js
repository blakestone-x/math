// Exact fixed-point upper bound on the positive core terms.
// Usage: node verify_annular_interaction.js
"use strict";
const check=(b,m)=>{if(!b)throw Error(m)};
const abs=a=>a<0n?-a:a;
const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;};
function rat(n,d=1n){n=BigInt(n);d=BigInt(d);check(d>0n,"rational denominator");let g=gcd(n,d);return [n/g,d/g];}
const add=(a,b)=>rat(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const mul=(a,b)=>rat(a[0]*b[0],a[1]*b[1]);
const ceil=(a,b)=>(a+b-1n)/b;
const P=180n, S=1n<<P, M=1n<<16n;
function expUpper(z){
  const [num,den]=z;
  check(num<=0n,"positive upper exponent");
  const blocks=(-num)/(40n*den), rem=num+40n*den*blocks;
  // e^z <= (1-z/M)^(-M); every fixed-point rounding is outward.
  let u=ceil(S*M*den,M*den-rem);
  for(let i=0;i<16;i++)u=ceil(u*u,S);
  return ceil(u,1n<<(56n*blocks)); // ln(2)<7/10 gives e^(-40)<2^(-56).
}
function L(j){
  if(j<=0)return rat(-j*(j-1),2);
  let a=rat(0);
  for(let t=1;t<j;t++)a=add(a,rat(-400*t,21*(21+2*t)));
  return a;
}
let q=[0n,0n,0n,0n], counts=[0,0,0,0];
for(let j=-24;j<=24;j++)for(let h=-24;h<=24;h++){
  if(!j||!h)continue;
  const mixed=j*h<0, even=((j+h)&1)===0;
  if(mixed!==even)continue; // discard terms with negative signed contribution
  const ab=Math.abs(j*h), k=(j<0?2:0)+(h<0?1:0);
  let z=rat(Math.abs(j-1)+Math.abs(h-1),3);
  z=add(z,mul(rat(11,4),L(j)));
  z=add(z,mul(j>0&&h<0?rat(429,160):rat(11,4),L(h))); // (11/4)*(39/40)
  if(mixed)z=add(z,rat(ab,10));
  q[k]+=ceil(11n*BigInt(ab)*expUpper(z),10n);
  counts[k]++;
}
let total=q.reduce((a,b)=>a+b,0n);
check(1000n*total<955n*S,"positive-core bound");
const shown=q.map(x=>String(ceil(x*1000000n,S)));
console.log("positive-cell counts ++,+-,-+,--:",counts.join(","));
console.log("upward six-place subtotals (millionths):",shown.join(","));
console.log("upward six-place total (millionths):",String(ceil(total*1000000n,S)));
console.log("strict upper bound: 955/1000 of the negative (1,1) cell");
// Exact comparisons for the elementary tail/perturbation constants in the proof.
const less=(a,b)=>a[0]*b[1]<a[1]*b[0];
const ex=z=>rat(expUpper(z),S);
const n=1121n, v0=rat(5699,100);
check(less(mul(rat(72n*(n+1n)*335n,16),ex(mul(rat(-46,125),v0))),rat(133,100000)),"Eulerian near-window error");
check(less(mul(rat(21n*n*n),ex(mul(rat(-69,500),rat(n)))),rat(1,10000000)),"Eulerian far-window error");
check(less(ex(rat(-69,20)),rat(1,30)),"Gaussian geometric tail ratio");
check(less(ex(rat(-1587,40)),rat(6,1000000000000000000n)),"Gaussian tail start");
check(less(mul(rat(4n*n**5n),ex(mul(rat(-27,200),rat(n)))),rat(1,100000000000n)),"finite weighted far tail");
check(less(mul(rat(4n*(n+4n)*(3n*n)**4n),ex(mul(rat(-279,1000),rat(n)))),rat(1,100000000000n)),"separable weighted far tails");
console.log("six exact auxiliary tail/perturbation comparisons passed");
