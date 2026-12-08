"use strict";
const mod=(x,z)=>(x%z+z)%z;
function pow(b,e,z){let a=1n;for(b=mod(b,z);e;e>>=1n,b=b*b%z)if(e&1n)a=a*b%z;return a;}
function inv(a,z,p){return pow(a,z-z/p-1n,z);}
function rowMod(p,P,a,z){
  const b=[1n];
  for(let k=1n;k<a*P;k++){
    let d=k,h=a*P-k;while(d%p===0n){d/=p;h/=p;}
    b.push(mod(b.at(-1)*h*inv(d,z,p),z));
  }
  return b;
}
let cases=0;
for(const [p,a,e,c,A,B,C] of [[7n,5n,2n,6n,1n,1n,4n],[11n,7n,2n,5n,10n,3n,3n],[13n,9n,2n,12n,5n,1n,7n]])for(let q=1n;q<=3n;q++){
  const P=p**q,z=p**(q+4n),b=rowMod(p,P,a,z);
  for(let u=0n;u<p;u++){
    const r=e+(p-1n)*(c+p*u),f=b.reduce((s,x)=>(s+pow(x,r,z))%z,0n);
    if(f!==p**(q+3n)*mod(A*u*u+B*u+C,p))throw Error([p,q,u,f]);
    cases++;
  }
}
console.log(cases+" exact second-level residues passed.");

