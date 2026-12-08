"use strict";
const mod=(x,M)=>(x%M+M)%M;
function pow(a,n,M){let v=1n;for(a=mod(a,M);n>0;n>>=1,a=a*a%M)if(n&1)v=v*a%M;return v;}
function row(n){const b=[1n];for(let j=1;j<=n;j++)b.push(b[j-1]*BigInt(n-j+1)/BigInt(j));return b;}
function norm(a,level,r,M,b) {
  const N=BigInt(a)*3n**BigInt(level), modN=M*N;
  let T=0n;
  for(let j=0;j<b.length;j++){const t=pow(b[j],r,modN);T=mod(T+((j*r)&1?-t:t),modN);}
  const top=mod((1n-BigInt(r)*N)*T,modN);
  if(top%N!==0n&&a===1)throw Error("unexpected normalization");
  // Division only by the power of 3. Compare a times the normalized levels.
  const P=3n**BigInt(level);
  if(top%P)throw Error("nonintegral normalized level");
  return top/P%M;
}
let checks=0,sharp=0,leading=0,allLeading=0;
for(const a of [1,2,4,5,7,8,10,11,13])for(let q=1;q<=(a===1?6:3);q++){
 const high=row(a*3**q-1),low=row(a*3**(q-1)-1),M=3n**BigInt(3*q);
 for(let r=1;r<=55;r++){
  {
   const m=3n,A=BigInt(a),R=BigInt(r),C=-BigInt(r*(r*r-1)/3),b0=row(a-1), invA=a%3===1?1n:2n;
   const wt=b0.map((v,j)=>pow(j%2?-v:v,r,m)),sum=wt.reduce((a,b)=>a+b,0n);
   let moment=0n;
   for(let j=1;j<a;j++){
    const J=BigInt(j), k=(J*invA-2n)*(wt[j-1]-wt[j])-2n*R*(wt[j-1]+wt[j]);
    moment+=J*(J-A)*k;
   }
   const e=mod(2n*(C*A*A*sum+A*R*2n*moment),3n);
   const d=mod(norm(a,q,r,M,high)-norm(a,q-1,r,M,low),M);
   if(d%(M/3n)||d/(M/3n)!==mod(A*e,3n))throw Error(JSON.stringify({a,r,q,e:e.toString(),d:d.toString()}));
   allLeading++;
  }
  if(a===1){
   const d=mod(norm(a,q,r,M,high)-norm(a,q-1,r,M,low),M);
   const expected=mod(-BigInt(r*(r*r-1)/6),3n);
   if(d%(M/3n)||d/(M/3n)!==expected)throw Error("bad leading residue");
   leading++;
  }
  if(!(r%9===0||(r%2===1&&r%9===1)||(a===1&&[1,8].includes(r%9))))continue;
  if(norm(a,q,r,M,high)!==norm(a,q-1,r,M,low))throw Error(JSON.stringify({a,q,r}));
  checks++;
 }
 if(a===1){
  const diff=mod(norm(a,q,2,M,high)-norm(a,q-1,2,M,low),M);
  if(!diff||diff%(M/3n))throw Error("sharp failure did not reproduce");
  sharp++;
 }
}
console.log({ternaryChecks:checks,sharpFailures:sharp,leadingResidues:leading,allLeading});
