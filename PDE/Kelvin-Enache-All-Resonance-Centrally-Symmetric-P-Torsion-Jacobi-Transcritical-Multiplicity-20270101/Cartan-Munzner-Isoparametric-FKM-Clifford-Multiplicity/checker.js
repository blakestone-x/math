// Exact FKM identities and equal-multiplicity first-mode coefficient diagnostics.
'use strict';
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t;}return a}
class Q{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error('zero divisor');if(b<0n){a=-a;b=-b}let d=gcd(a,b);this.a=a/d;this.b=b/d}add(x){return new Q(this.a*x.b+x.a*this.b,this.b*x.b)}sub(x){return new Q(this.a*x.b-x.a*this.b,this.b*x.b)}mul(x){return new Q(this.a*x.a,this.b*x.b)}div(x){return new Q(this.a*x.b,this.b*x.a)}}
const q=n=>new Q(n);
function merge(P,k,c){if(c===0n)return;const v=(P.get(k)||0n)+c;if(v===0n)P.delete(k);else P.set(k,v)}
function plus(A,B,z=1n){const P=new Map(A);for(const[k,c]of B)merge(P,k,z*c);return P}
function times(A,B,n){const P=new Map;for(const[k,c]of A){let a=k.split(',').map(Number);for(const[l,d]of B){let b=l.split(',').map(Number);const key=a.map((x,i)=>x+b[i]).join(',');merge(P,key,c*d)}}return P}
function diff(P,i){const Q=new Map;for(const[k,c]of P){let a=k.split(',').map(Number);if(a[i]){const m=a[i]--;merge(Q,a.join(','),c*BigInt(m))}}return Q}
function mon(n,indices,c=1n){const e=Array(n).fill(0);for(const i of indices)e[i]++;return new Map([[e.join(','),c]])}
let gradientTerms=0,laplacianTerms=0,polynomialCases=0,coefficientCases=0;
for(let l=3;l<=8;l++){const n=2*l;let r2=new Map,A=new Map,B=new Map;
 for(let i=0;i<n;i++){r2=plus(r2,mon(n,[i,i]));A=plus(A,mon(n,[i,i],i<l?1n:-1n))}
 for(let i=0;i<l;i++)B=plus(B,mon(n,[i,i+l],2n));
 let F=plus(plus(times(r2,r2,n),times(A,A,n),-2n),times(B,B,n),-2n),G=new Map,L=new Map;
 for(let i=0;i<n;i++){let D=diff(F,i);G=plus(G,times(D,D,n));L=plus(L,diff(D,i))}
 let targetG=times(times(r2,r2,n),r2,n),targetL=plus(new Map,r2,8n*BigInt(l-3)); // m2-m1=l-3
 gradientTerms+=targetG.size;laplacianTerms+=targetL.size;
 if(plus(G,targetG,-16n).size||plus(L,targetL,-1n).size)throw Error('FKM identity');
 polynomialCases++;
}
for(let g of [3,4,6])for(let t=1;t<=30;t++){
 const n=g*t+2,lambda=g*g*(t+1),lambda2=2*g*g*(t+2),p=q(lambda).div(q(n)),c=p.sub(q(2)).div(q(2).mul(p).mul(p));
 const J=q(1).div(q(t+2)),M0=J.mul(J),M2=q(2*(t+1)).div(q(t+4)).mul(M0);
 const e=q(g**4-lambda*g*g).add(q(lambda*lambda).mul(c).mul(q(lambda2*g*g)).div(q(lambda+2*g*g)));
 const kappa=c.mul(q(2*lambda*lambda).mul(M0).add(e.mul(M2))).div(q(n).mul(J));
 if(kappa.a<=0n)throw Error('supercritical coefficient');
 coefficientCases++;
}
console.log(JSON.stringify({polynomialCases,gradientTerms,laplacianTerms,coefficientCases,status:"PASS"}));
