let pairs=0,eligible=0,originalRange=0,sharpS1=0,exactEqual=0;
for(let n=3;n<=2000;n++)for(let s=1;s<=n-2;s++){
  const q=s+2,k=n-s;if(q>n)continue;
  const a=Math.floor(n/q),r=n%q,S=(q-r)*a*a+r*(a+1)*(a+1);
  const lhs=S*(s+1),rhs=n*k;
  if((lhs<rhs)!==(n>=s*q+2))throw Error("threshold "+[n,s,S,lhs,rhs]);
  if(n>=q*q&&!(lhs<rhs))throw Error("original");
  if(n===s*q+1&&lhs!==rhs)throw Error("equality");
  if(n>=q*q)originalRange++;
  if(s===1&&n>=5)sharpS1++;
  if(lhs<rhs)eligible++;if(lhs===rhs)exactEqual++;pairs++;
}
console.log(JSON.stringify({pairs,eligible,originalRange,sharpS1,exactEqual}));

