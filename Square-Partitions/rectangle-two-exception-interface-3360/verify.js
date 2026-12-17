// Run with: node verify.js
const F=(n,d=1)=>[BigInt(n),BigInt(d)];
const add=([a,b],[c,d])=>[a*d+c*b,b*d];
const neg=([a,b])=>[-a,b], sub=(a,b)=>add(a,neg(b));
const mul=([a,b],[c,d])=>[a*c,b*d], sq=a=>mul(a,a);
const lt=([a,b],[c,d])=>a*d<c*b;
function atanBracket(q,n){
  let a=F(0);
  for(let j=0;j<n;j++)a=add(a,F((-1)**j,BigInt(2*j+1)*BigInt(q)**BigInt(2*j+1)));
  const b=add(a,F((-1)**n,BigInt(2*n+1)*BigInt(q)**BigInt(2*n+1)));
  return lt(a,b)?[a,b]:[b,a];
}
const [a,b]=atanBracket(5,9),[c,d]=atanBracket(239,4);
// Machin identity: pi = 16 atan(1/5) - 4 atan(1/239).
const pl=sub(mul(F(16),a),mul(F(4),d)), ph=sub(mul(F(16),b),mul(F(4),c));
const sl=F(173205,100000), sh=F(173206,100000);
const kl=sub(mul(F(4,3),pl),sh), kh=sub(mul(F(4,3),ph),sl);
const du=sub(add(mul(F(1,3),ph),mul(F(1,2),sh)),F(1,5));
const ub=F(26,125), lo=F(24,125), v=F(2,5);
const checks=[
  lt(sq(sl),F(3)),lt(F(3),sq(sh)),
  lt(mul(ph,v),F(2)),lt(mul(kh,v),F(1)),lt(mul(kh,ub),F(1)),
  lt(kh,mul(F(16),lo)),lt(mul(F(1,2),ph),mul(F(16),lo)),
  lt(mul(F(4),ub),kl),
  lt(sq(F(15673,10000)),kl),lt(sq(F(12533,10000)),mul(F(1,2),pl)),
  lt(sq(F(6324,10000)),v),lt(du,F(17133,10000)),
  lt(F(7,50),mul(F(2),sub(mul(F(28206,10000),F(6324,10000)),F(17133,10000))))
];
if(!checks.every(Boolean))throw Error("Failed guard: "+checks.findIndex(x=>!x));
globalThis.console?.log("PASS: "+checks.length+" exact rational guards");
checks.length;
