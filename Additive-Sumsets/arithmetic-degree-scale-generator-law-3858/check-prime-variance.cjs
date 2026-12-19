"use strict";
const assert=require("node:assert/strict");
const L=1000,Q=10n**28n;let H1=[0n],H2=[0n],nTerms=0,lo=0n,hi=0n;
for(let j=1;j<=2*L;j++){const d=BigInt(j);H1[j]=H1[j-1]+Q/d;H2[j]=H2[j-1]+Q/(d*d);}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
for(let A=1;A<=L;A++)for(let B=1;B<=A;B++){if(gcd(A,B)>1)continue;const a=BigInt(A),b=BigInt(B),d=a+b, D=A+B,m=A===B?2n:4n;
for(const [i,j,x] of [[A,D-1,b],[B+1,D-1,a]]) {let T=d*(H2[j]-H2[i-1])-(H1[j]-H1[i-1]), count=BigInt(j-i+1),den=3n*x*x*x*d;lo+=(m*(T-count))/den-1n;hi+=(m*(T+d*count))/den+1n;}
const den=2n*a*a*a*b*b,num=m*(b-1n)*Q;lo+=num/den;hi+=num/den+1n;nTerms++;
}
assert.equal(nTerms,304192);
assert(lo*10000000n>6569339n*Q);
assert(hi*6000000n*1000000n+119n*Q*1000000n<656954n*Q*6000000n);
console.log({lo:lo.toString(),hi:hi.toString(),Q:Q.toString(),nTerms});