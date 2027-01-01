// Exact integer certificate for Goldman Problem 4. Run: node goldman.js
const result=(function(){

const Q=10n**18n, M=65536, N=32, NX=256;
const up=(a,b)=>(a+b-1n)/b;
const PI_LO=3141592653589793238n, PI_HI=3141592653589793239n;

const gcd=(a,b)=>{if(a<0n)a=-a;while(b){let r=a%b;a=b;b=r}return a};
function frac(a,b){if(b<=0n)throw Error("denominator");const g=gcd(a,b);return [a/g,b/g]}
const add=(a,b)=>frac(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>[-a[0],a[1]];
const smul=(a,s)=>frac(a[0]*s,a[1]);
const sub=(a,b)=>add(a,neg(b));
const le=(a,b)=>a[0]*b[1]<=b[0]*a[1];
function atanBounds(d){let u=[0n,1n];for(let n=0n;n<=18n;n++)u=add(u,frac(n%2n?-1n:1n,(2n*n+1n)*d**(2n*n+1n)));return [sub(u,frac(1n,39n*d**39n)),u]}
const [aL,aH]=atanBounds(5n),[bL,bH]=atanBounds(239n);
if(!le([PI_LO,Q],sub(smul(aL,16n),smul(bH,4n)))||!le(sub(smul(aH,16n),smul(bL,4n)),[PI_HI,Q]))throw Error("Machin enclosure");

// Certified exp(-a/Q) upper bound, using a lower Taylor sum for exp(a/2^k).
function expU(a){let k=0;while(a>Q){a/=2n;k++}
  let z=Q,s=Q;for(let n=1;n<=18;n++){z=z*a/(Q*BigInt(n));s+=z}
  let e=up(Q*Q,s);while(k--)e=up(e*e,Q);return e>Q?Q:e}
const cc=new Map();
function cosSq(k){if(cc.has(k))return cc.get(k);
 const a=PI_LO*BigInt(k)/BigInt(M), b=up(PI_HI*BigInt(k),BigInt(M));
 const x=a*a/Q,y=up(b*b,Q);let l=Q,u=Q,sl=Q,su=Q;
 for(let n=1;n<=12;n++){const d=Q*BigInt((2*n-1)*2*n);l=l*x/d;u=up(u*y,d);
 if(n%2){sl-=u;su-=l}else{sl+=l;su+=u}}
 sl-=up(u*y,Q*25n*26n);sl=sl<0n?0n:sl;su=su>Q?Q:su;
 const out=[sl*sl/Q,up(su*su,Q)];cc.set(k,out);return out}
function angle(a,b){if(a===0)return [M/2,M/2];if(a===b)return [0,0];
 let lo=0,hi=M/2;while(hi-lo>1){const k=(lo+hi)>>1;if(cosSq(k)[0]*BigInt(b)>=BigInt(a)*Q)lo=k;else hi=k}const L=lo;
 lo=0;hi=M/2;while(hi-lo>1){const k=(lo+hi)>>1;if(cosSq(k)[1]*BigInt(b)<=BigInt(a)*Q)hi=k;else lo=k}
 return [L,hi]}
const arr=[];for(let j=0;j<N;j++){const row=[];for(let k=0;k<N;k++){const g=[];
 for(let l=1;l<=N;l++){const b=angle(l,N)[0],a=angle(j*l,N*N)[1];g.push(BigInt(Math.min(2*b,Math.max(0,k*M/N+b-a))))}row.push(g)}arr.push(row)}
function holeDerivativeU(x){ // x scaled, M0=20
 let loTerm=Q,hiTerm=Q,loSum=Q,hiSum=Q,prod=Q,ds=0n;
 const ee=expU(x);
 for(let n=0;n<=20;n++){
  if(n){loTerm=loTerm*x/(Q*BigInt(n));hiTerm=up(hiTerm*x,Q*BigInt(n));loSum+=loTerm;hiSum+=hiTerm}
  let q=up(ee*hiSum,Q);if(q>Q)q=Q;prod=up(prod*q,Q);
  ds+=up(hiTerm*Q,loSum);
 }
 const first=up(hiTerm*x,Q*21n);
 ds+=up(first*22n*Q,22n*Q-x); // geometric remainder bound
 return up(prod*ds,Q);
}
let U=0n;
for(let i=0;i<NX;i++){const x=Q*BigInt(i)/64n;const h=holeDerivativeU(x);let sum=0n;
 for(let j=0;j<N;j++){const y=x*BigInt(j)/BigInt(N),weights=[];
  for(let l=0;l<N;l++){const a=4n*y*BigInt(l)/BigInt(N);weights.push(2n*y*(Q-expU(a))/(Q*BigInt(N)))}
  for(let k=0;k<N;k++){let z=0n;for(let l=0;l<N;l++)z+=weights[l]*arr[j][k][l];let I=z/BigInt(M);sum+=expU(I)}
 }
 const mean=up(sum,BigInt(N*N)); // exact outer radial weight ((i+1)^2-i^2)/64^2
 U+=up(up(h*mean,Q)*BigInt(2*i+1),4096n);
}
const Tail=up(5200n*expU(12n*Q),9n); // 2*(4+4/9)*65=5200/9
const Total=U+Tail;
const LowerMu=Q/2n-up(Q*Q,PI_LO);
const LowerPois=Q+LowerMu+LowerMu*LowerMu/(2n*Q);
return {U:U.toString(),Tail:Tail.toString(),Total:Total.toString(),LowerPois:LowerPois.toString(),pass:Total<119n*Q/100n&&LowerPois>119n*Q/100n,angleCache:cc.size};

})();
console.log(JSON.stringify(result,null,2));
if(!result.pass)process.exit(1);
