"use strict";
// Independent exact integer modular replay of the block, transfer and root claims.
const mod=(a,z)=>(a%z+z)%z;
function pow(b,e,z){let a=1n;for(b=mod(b,z);e;e>>=1n,b=b*b%z)if(e&1n)a=a*b%z;return a;}
function row(n){const b=[1n];for(let k=1;k<=n;k++)b.push(b.at(-1)*BigInt(n-k+1)/BigInt(k));return b;}
const powerSum=(b,r,z)=>b.reduce((s,v)=>(s+pow(v,r,z))%z,0n);
let blockCases=0,transferCases=0,cancellingBranches=0,residues=0,simpleLifts=0,repeatedResidues=0;
for(const p of [3n,5n,7n,11n])for(const q of [1n,2n,3n]){
  const P=p**q,z=P*p*p,phi=z-z/p;
  for(const a of [1n,2n,p+1n,p+2n,3n*p+1n])for(let j=0n;j<a;j++){
    const U=[1n];
    for(let i=1n;i<P;i++){
      let d=j*P+i,g=1n;
      while(d%p===0n){d/=p;g*=p;}
      U.push(mod(U.at(-1)*(1n-(a*P/g)*pow(d,phi-1n,z)),z));
    }
    for(const r of [0n,1n,2n,3n,p+1n,p*p+1n]){
      if(powerSum(U,r,z)!==mod(P*(1n-a*r)*(1n+a*r*P),z))throw Error("block congruence");
      blockCases++;
    }
  }
}
for(const p of [3n,5n,7n,11n,13n])for(const q of (p<=7n?[1n,2n,3n]:[1n,2n]))for(let a=1n;a<p;a++){
  const P=p**q,z=P*p*p,b=row(Number(a*P-1n)),small=row(Number(a-1n));
  for(let r=0n;r<2n*p;r+=2n){
    if(powerSum(b,r,z)!==mod(P*(1n-a*r)*(1n+a*r*P)*powerSum(small,r,p*p),z))throw Error("full transfer");
    transferCases++;
  }
}
const examples=[];
for(const p of [5n,7n,11n,13n])for(const q of [1n,2n])for(let a=1n;a<p;a++){
  const small=row(Number(a-1n)),P=p**q,big=row(Number(a*P-1n));
  for(let e=0n;e<p-1n;e+=2n){
    const C=powerSum(small,e,p*p);
    if(C%p)continue;
    cancellingBranches++;
    const A=C/p,B=mod(small.reduce((s,j)=>s+pow(j,e,p)*((pow(j,p-1n,p*p)-1n)/p),0n),p);
    for(let t=0n;t<p;t++){
      const f=mod((1n-a*e+a*t)*(A+B*t),p),z=P*p*p,F=powerSum(big,e+(p-1n)*t,z);
      if(F!==P*p*f)throw Error("quadratic residue");
      residues++;
      if(f!==0n)continue;
      const derivative=mod(a*(A+B*t)+B*(1n-a*e+a*t),p);
      if(derivative===0n){repeatedResidues++;continue;}
      simpleLifts++;
      let root=t,pt=p;
      for(let i=0;i<2;i++){
        const next=pt*p,arr=[];
        for(let j=0n;j<p;j++){const x=root+pt*j;if(powerSum(big,e+(p-1n)*x,P*p*next)===0n)arr.push(x);}
        if(arr.length!==1)throw Error("simple lift");
        root=arr[0];pt=next;
      }
      if(p===5n&&a===4n)examples.push([Number(q),Number(e),Number(t),Number(root)]);
    }
  }
}
console.log({blockCases,transferCases,cancellingBranches,residues,simpleLifts,repeatedResidues,examples});

