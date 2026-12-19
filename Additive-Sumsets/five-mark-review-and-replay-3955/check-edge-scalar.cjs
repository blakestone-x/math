'use strict';
// Exact fixed-point enclosures for the scalar five-mark edge coefficient.
// All interval endpoints are integers representing multiples of 10^-36.
const S=10n**36n, I=x=>[x*S,x*S];
const ceil=(a,b)=>(a+b-1n)/b;
function add(a,b){return [a[0]+b[0],a[1]+b[1]];}
function sub(a,b){return [a[0]-b[1],a[1]-b[0]];}
function mul(a,b){
  if(a[0]<0n||b[0]<0n)throw Error('nonnegative factors required');
  return [a[0]*b[0]/S,ceil(a[1]*b[1],S)];
}
function div(a,b){
  if(a[0]<0n||b[0]<=0n)throw Error('nonnegative numerator, positive denominator required');
  return [a[0]*S/b[1],ceil(a[1]*S,b[0])];
}
function pow(a,n){let r=I(1n);for(let j=0;j<n;j++)r=mul(r,a);return r;}
function isqrt(x) {
  if(x<0n)throw Error('negative radicand');
  if(x<2n)return x;
  let a=1n<<BigInt(Math.ceil(x.toString(2).length/2));
  for(;;){const b=(a+x/a)/2n;if(b>=a)return a;a=b;}
}
function sqrt(a){return [isqrt(a[0]*S),isqrt(a[1]*S)+1n];}
function rat(a,b){return div(I(a),I(b));}
// The alternating remainder after an even 100 terms is between zero
// and the first omitted positive term; this bounds atan monotonically.
function atan(a) {
  if(a[0]<=0n||a[1]>=S)throw Error('alternating atan needs 0<x<1');
  let z=a, r=I(0n), x2=mul(a,a);
  for(let k=0;k<100;k++){
    const t=div(z,I(BigInt(2*k+1)));
    r=(k%2 ? sub(r,t) : add(r,t));
    z=mul(z,x2);
  }
  return [r[0],r[1]+div(z,I(201n))[1]];
}
const pi=sub(mul(I(16n),atan(rat(1n,5n))),mul(I(4n),atan(rat(1n,239n))));
const angle=div(add(I(4n),sqrt(I(11n))),mul(I(5n),sqrt(I(6n))));
const f=add(rat(1n,2n),div(atan(angle),pi));
let zeta3=I(0n);
const N=20000n;
for(let k=1n;k<=N;k++)zeta3=add(zeta3,rat(1n,k**3n));
zeta3=add(zeta3,[rat(1n,2n*(N+1n)**2n)[0],rat(1n,2n*N**2n)[1]]);
let cost=I(0n);
for(const [g,a,b] of [[12n,46n,30n],[12n,46n,40n],[12n,48n,40n],[12n,48n,30n],[11n,46n,30n],[11n,46n,40n]]) {
  cost=add(cost,rat(125n*250n*250n,g*a*b));
}
const d=rat(7n,25n), mup=rat(4n**3n*3n**3n,25n**6n);
const rootQ=sqrt(rat(1920n,2000n**3n));
const fact=n=>{let y=1n;for(let i=2n;i<=n;i++)y*=i;return y;};
// pi^(3/2)/Gamma(25/2) = pi * 4^12 * 12! / 24!,
// and zeta(2)*zeta(4) = pi^6/540.
const numerator=mul(mul(mul(rat(240n*540n*4n**12n*fact(12n),1000n*fact(24n)),mul(pow(d,7),sqrt(d))),f),cost);
const denominator=mul(mul(pow(pi,5),zeta3),mul(rootQ,mup));
const C=div(numerator,denominator);
const lower=158820398291n*10n**24n, upper=158820398292n*10n**24n;
if(!(lower<=C[0]&&C[0]<=C[1]&&C[1]<=upper))throw Error('coefficient enclosure failed: '+C.join(','));
console.log('Certified scalar enclosure: 0.158820398291 <= C <= 0.158820398292');
