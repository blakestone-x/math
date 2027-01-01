// Exact finite diagnostics for Jacobi moments and block covariance.
// Standalone Node.js. No packages. Not proof of all orders.
'use strict';
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a}
class Q{
  constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error('zero denominator');if(b<0n){a=-a;b=-b}const g=gcd(a,b);this.a=a/g;this.b=b/g;}
  add(x){return new Q(this.a*x.b+x.a*this.b,this.b*x.b)}
  sub(x){return new Q(this.a*x.b-x.a*this.b,this.b*x.b)}
  mul(x){return new Q(this.a*x.a,this.b*x.b)}
  div(x){return new Q(this.a*x.b,this.b*x.a)}
  eq(x){return this.a===x.a&&this.b===x.b}
  sign(){return this.a>0n?1:this.a<0n?-1:0}
}
const z=new Q(0),one=new Q(1);
const nQ=n=>new Q(n);
function binom(x,k){let t=one;for(let i=0;i<k;i++)t=t.mul(x.sub(nQ(i))).div(nQ(i+1));return t}
function plus(a,b){let c=Array.from({length:Math.max(a.length,b.length)},()=>z);for(let i=0;i<a.length;i++)c[i]=c[i].add(a[i]);for(let i=0;i<b.length;i++)c[i]=c[i].add(b[i]);return c}
function scale(a,c){return a.map(x=>x.mul(c))}
function mul(a,b){const c=Array.from({length:a.length+b.length-1},()=>z);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=c[i+j].add(a[i].mul(b[j]));return c}
function pow(a,k){let t=[one];for(let i=0;i<k;i++)t=mul(t,a);return t}
function jacobi(m,alpha,beta){
  // P_m(2u-1)=sum_{i=0}^m binom(m+a,i)binom(m+b,m-i)(u-1)^{m-i}u^i.
  let p=[z];for(let i=0;i<=m;i++){
    const coef=binom(alpha.add(nQ(m)),i).mul(binom(beta.add(nQ(m)),m-i));
    p=plus(p,scale(mul(pow([new Q(-1),one],m-i),pow([z,one],i)),coef));
  }return p;
}
function moments(a,b,k){const A=new Q(a,2),N=new Q(a+b,2);let out=[one];for(let i=0;i<k;i++)out.push(out[i].mul(A.add(nQ(i))).div(N.add(nQ(i))));return out}
function integ(p,M){return p.reduce((s,x,i)=>s.add(x.mul(M[i])),z)}
let cases=0,pos=0,zero=0,momentChecks=0,orthChecks=0,distinctChecks=0;
for(let n=3;n<=18;n++)for(let m=2;m<=10;m++){
  let seen=new Set;
  for(let a=1;a<=Math.floor(n/2);a++){
    const b=n-a,alpha=new Q(b-2,2),beta=new Q(a-2,2),P=jacobi(m,alpha,beta),P2=mul(P,P),P3=mul(P2,P),M=moments(a,b,3*m+1);
    const norm=integ(P2,M),cube=integ(P3,M),mean=integ(mul(P2,[new Q(-1),new Q(2)]),M).div(norm);
    if(norm.sign()!==1)throw Error('nonpositive norm');
    if(a<b||m%2===0){if(cube.sign()!==1)throw Error('positive cubic moment failed');pos++}
    else {if(cube.sign()!==0)throw Error('parity failed');zero++}
    const d=alpha.add(beta).add(nQ(2*m));
    const expect=beta.mul(beta).sub(alpha.mul(alpha)).div(d.mul(d.add(nQ(2))));
    if(!mean.eq(expect))throw Error('recurrence moment failed');
    const etaA=one.add(mean).div(nQ(2*a)),etaB=one.sub(mean).div(nQ(2*b));
    if(etaA.eq(etaB)!==(a===b))throw Error('covariance multiplicities failed');
    if(!etaA.mul(nQ(a)).add(etaB.mul(nQ(b))).eq(one))throw Error('trace failed');
    const key=etaA.eq(etaB)?'balanced':a+':'+b;
    if(seen.has(key))throw Error('distinct invariant failed');seen.add(key);distinctChecks++;
    for(let j=0;j<m;j++){const test=integ(mul(P,pow([z,one],j)),M);if(test.sign()!==0)throw Error('orthogonality failed');orthChecks++}
    cases++;momentChecks++;
  }
}
console.log(JSON.stringify({cases,positiveCubicMoments:pos,zeroCubicMoments:zero,recurrenceChecks:momentChecks,orthogonalityChecks:orthChecks,covarianceChecks:distinctChecks,status:"PASS"}));
