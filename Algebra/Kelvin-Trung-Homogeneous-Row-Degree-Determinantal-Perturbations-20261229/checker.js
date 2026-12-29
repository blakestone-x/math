'use strict';
// Exact diagnostic for the nonlinear failure examples. Node.js, no dependencies.
const gcd=(a,b)=>b?gcd(b,a%b):a;
const choose=(n,k)=>{let C=1n;for(let j=1;j<=k;j++)C=C*BigInt(n-j+1)/BigInt(j);return C};
let cases=0,checks=0,divChecks=0;
for(let u=1;u<=12;u++)for(let v=1;v<=12;v++)for(let p of [0,2,3,5,7,11])for(let N of [u+1,u+7,u+50]){
  const g=gcd(u,v),A=u/g,B=v/g,r=A+B,M=u+v,terms=[];
  for(let j=1;j<=B;j++){
    const c=choose(B,j);if(p&&c%BigInt(p)===0n)continue;
    const x=M*A+v*j,y=M*(B-j),z=N*j;
    terms.push([x,y,z]);checks++;
    if(x+y!==M*r-u*j||x+y>=M*r||x+y+z!==M*r+(N-u)*j)throw Error("bad term");
  }
  if(!terms.length)throw Error("zero");
  for(let i=1;i<terms.length;i++){
    const t=terms[i],s=terms[i-1];
    if(t[0]+t[1]+t[2]<=s[0]+s[1]+s[2])throw Error("non-increasing degree");
  }
  for(let [x,y] of terms)for(let i=0;i<=r;i++)for(let j=0;j<=r-i;j++){
    let h=r-i-j;divChecks++;
    if(M*i+u*j<=x&&M*h+v*j<=y)throw Error("membership");
  }
  cases++;
}
if(cases!==2592||checks!==8958)throw Error("unexpected totals");
console.log({cases,nonzeroTerms:checks,divisibilityChecks:divChecks});
