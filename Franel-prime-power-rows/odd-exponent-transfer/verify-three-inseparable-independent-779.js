"use strict";
const mod=(a,m)=>(a%m+m)%m;
function inv(a,m){let b=m,u=1n,v=0n;a=mod(a,m);while(b){const q=a/b;[a,b]=[b,a-q*b];[u,v]=[v,u-q*v];}if(a!==1n)throw Error("nonunit");return mod(u,m);}
function power(x,e,m){let z=1n;while(e){if(e%2)z=z*x%m;x=x*x%m;e=Math.floor(e/2);}return z;}

// Independent checker using full exact binomial coefficients, not the modular
// skipped-denominator product from the scan.
function binom(n,k){
 let b=1n;
 for(let j=1;j<=k;j++) b=b*BigInt(n-j+1)/BigInt(j);
 return b;
}
function witness(q,a,i,t,u,expected){
 const M=3n**BigInt(3*q+5),S=3n**BigInt(3*q-1),P=3**q;
 const exps=[t,t+3,t+3*u,t+3*u+9];
 let top=binom(a-1,i), v=1n;
 while(top%3n===0n){top/=3n;v*=3n;}
 const inverse=inv(top,M);
 function row(p){
  let b=1n, answers=exps.map(()=>0n);
  for(let j=0;j<(i+1)*p;j++){
   if(j!==0)b=b*BigInt(a*p-j)/BigInt(j);
   if(j<i*p)continue;
   if(b%v!==0n)throw Error("normalizer 3-adic loss");
   const principal=mod((j-i)%2 ? -(b/v)*inverse : (b/v)*inverse,M);
   if(principal%3n!==1n)throw Error("not principal");
   for(let k=0;k<exps.length;k++)answers[k]+=BigInt((j-i*p)%2?-1:1)*power(principal,exps[k],M);
  }
  return answers;
 }
 const D=row(P), E=row(P/3), R=power(2n,a*(P-P/3),M);
 const ans=D.map((x,h)=>{
  const y=mod(x-E[h]*power(R,exps[h],M),M);
  if(y%S)throw Error("scale");
  return Number(y/S);
 });
 if(JSON.stringify(ans)!==JSON.stringify(expected))throw Error("witness");
 console.log([q,a,i].join(",")+": "+ans.join(" "));
}
witness(3,2,0,1,0,[0,54,0,0]);
witness(3,29,0,1,2,[459,270,648,162]);
witness(3,56,0,1,1,[189,486,486,486]);
witness(4,61,8,2,1,[459,0,0,486]);
witness(5,61,25,2,2,[594,378,243,0]);
