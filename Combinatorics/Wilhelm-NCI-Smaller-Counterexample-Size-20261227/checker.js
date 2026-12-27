// Pure exact BigInt certificate for Wilhelm NCI improvement, p53, w11.
function binom(n,k) {
  if(k<0 || k>n) return 0n;
  k=Math.min(k,n-k);
  let r=1n;
  for(let i=1;i<=k;i++) r=r*BigInt(n-i+1)/BigInt(i);
  return r;
}
const p=53,w=11,N=p*p,L=p*(p+1);
const B=binom(p,w);
if(B!==76223753060n) throw Error("denominator");
function q(k) { return k<=1 ? [1n,1n] : [B-binom(p-k,w),B]; }
function mult(x,y,e) {
  let [a,b]=y;
  if(e<0) { [a,b]=[b,a]; e=-e; }
  return [x[0]*a**BigInt(e),x[1]*b**BigInt(e)];
}
let checks=0,minBitGap=Infinity;
for(const r of [3,4]) {
  const K=r*(r-1);
  for(let s=0;s<=p;s++){
    const E=s-1,P=s*(s-1);
    const e1=r*((r+1)*E-P),e2=(r-1)*(P-r*E);
    const rhs=mult(mult([1n,1n],q(r),e1),q(r+1),e2);
    const lhs=mult([1n,1n],q(s),K);
    if(lhs[0]*rhs[1]>lhs[1]*rhs[0])
      throw Error("trace "+r+" "+s);
    checks++;
  }
}
for(let n=98;n<=194;n++) {
  const r=n<=126?3:4,K=r*(r-1);
  const E=n*(p+1)-L,P=n*(n-1);
  const e1=r*((r+1)*E-P),e2=(r-1)*(P-r*E);
  const lhs=mult(mult([(100n*binom(N,n))**BigInt(K),1n],
                       q(r),e1),q(r+1),e2);
  if(lhs[0]>=lhs[1]) throw Error("size "+n);
  minBitGap=Math.min(minBitGap,
    lhs[1].toString(2).length-lhs[0].toString(2).length);
  checks++;
}
if(checks!==205 || minBitGap!==11) throw Error("audit counters");
const vertices=2+N+L*(1+3+46),standard=2+N+L*(1+52);
if(vertices!==145911 || standard!==154497) throw Error("vertex counters");
console.log({checks,minBitGap,vertices,standard});
