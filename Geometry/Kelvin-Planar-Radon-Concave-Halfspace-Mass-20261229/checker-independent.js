'use strict';
let checks=0,poly=0,binomial=0;
for(let n=4;n<=200;n++){
 const N=BigInt(n),S=1n<<N,C=[1n],F=[1n];for(let j=1;j<=n;j++){let i=BigInt(j);C.push(C[j-1]*(N-i+1n)/i);F.push(F[j-1]+C[j]);}
 const a=k=>{let K=BigInt(k),m=N-2n*K;return [K*S+m*F[k-1]-K*C[k],C[k]*S];};
 for(let k=2;2*k<=n;k++){
  let K=BigInt(k),L=N-K,m=L-K, [x,b]=a(k-1),[y,c]=a(k),[z,d]=a(k+1);
  if(x*c*d+z*b*c<=2n*y*b*d)throw Error("tent convexity");checks++;
  let A=(K-1n)*m*m-(K+1n)*m+2n*K*K,D=4n*K*K+6n*K+(K-1n)*m*m-(K-1n)*m+2n;
  let q=5n*A*(L+1n)-2n*K*D,ex=5n*(K-1n)*m**3n+(3n*K*K-3n*K-10n)*m*m+(7n*K*K-12n*K-5n)*m+2n*K*(K-2n)*(K+1n);
  if(q!==ex||q<0n||D<=0n)throw Error("polynomial bound");poly++;
  if(8n*C[k]>3n*S)throw Error("binomial envelope");binomial++;
  // Exact expanded second difference * C_k, with common denominator K L S
  let rhs=A*S + m*(m*m+3n*N+2n)*F[k-1] - K*(4n*K+m*m+m+2n)*C[k];
  // A_{k-1} etc have denominator C_j S; C_k*Delta * K L S is numerator below
  let lhs=x*(L+1n)*L + z*(K+1n)*K - 2n*y*K*L;
  if(lhs!==rhs)throw Error("difference identity");
 }
}
console.log({strictTentChecks:checks,polynomialIdentities:poly,binomialBounds:binomial,secondDifferenceIdentities:checks});
