"use strict";
// Exact modular checks for aligned blocks and for full rows, with no dependencies.
function mod(a,z){return (a%z+z)%z;}
function pow(b,e,z){
  let a=1n;
  for(b=mod(b,z);e;e>>=1n,b=b*b%z)if(e&1n)a=a*b%z;
  return a;
}
function inv(a,z){
  let x=0n,y=1n,b=z;
  for(a=mod(a,z);a;){const q=b/a;[x,y]=[y,x-q*y];[b,a]=[a,b%a];}
  if(b!==1n)throw Error("nonunit");
  return mod(x,z);
}
function row(n){
  const b=[1n];
  for(let k=1;k<=n;k++) b.push(b.at(-1)*BigInt(n-k+1)/BigInt(k));
  return b;
}
function powerSum(b,r,z){return b.reduce((s,u)=>(s+pow(u,r,z))%z,0n);}
let full=0,rootCount=0,blocks=0,cancel=0;
for(const p of [3n,5n,7n,11n])for(const q of [1n,2n]){
  const P=p**q,M=P*p**3n;
  for(let a=1n;a<p;a++){
    const b=row(Number(a*P-1n)),small=row(Number(a-1n));
    for(let e=0n;e<p-1n;e+=2n){
      const C=powerSum(small,e,p);
      for(const t of [0n,1n,2n]){
        const s=e+(p-1n),d=(p-1n)*p**t,z=P*p**(t+1n);
        if(mod(powerSum(b,s+d,z)-powerSum(b,s,z)+a*C*P*d,z)!==0n)throw Error("slope");
        full++;
      }
      if(C===0n){
        for(let t=0n;t<p;t++)if(powerSum(b,e+(p-1n)*t,P*p)!==0n)throw Error("cancellation");
        cancel++;continue;
      }
      function exponent(x,pt){return x+pt*mod(e-x,p-1n);}
      let rho=0n,pt=1n;
      for(let digit=0;digit<3;digit++){
        const next=pt*p,matches=[];
        for(let k=0n;k<p;k++){
          const x=rho+k*pt;
          if(powerSum(b,exponent(x,next),P*next)===0n)matches.push(x);
        }
        if(matches.length!==1)throw Error("root lift");
        rho=matches[0];pt=next;
      }
      if(mod(a*rho,p)!==1n)throw Error("root residue");
      rootCount++;
    }
  }
  for(const a of [2n,p+1n])for(let j=0n;j<a;j++){
    const U=[1n];
    for(let i=1n;i<P;i++){
      let den=j*P+i,g=1n;
      while(den%p===0n){den/=p;g*=p;}
      U.push(mod(U.at(-1)*(1n-(a*P/g)*inv(den,M)),M));
    }
    for(const d of [1n,p,p*p]){
      const s=2n,z=P*d*p;
      if(mod(powerSum(U,s+d,z)-powerSum(U,s,z)+a*P*d,z)!==0n)throw Error("block slope");
      blocks++;
    }
  }
}
console.log({fullRowSlopeChecks:full,rootLiftsToThreeDigits:rootCount,cancelledBranches:cancel,blockSlopeChecks:blocks});
