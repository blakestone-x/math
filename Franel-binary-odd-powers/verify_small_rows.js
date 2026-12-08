"use strict";
// Reproduce the small-row moments and crossover residues; no dependencies.
function powmod(b,e,z) {
  let a=1n;
  for(b%=z;e;e>>=1n,b=b*b%z) if(e&1n) a=a*b%z;
  return a;
}
function inv(a,z){for(let x=1n;x<z;x+=2n) if(a*x%z===1n)return x;throw Error("not invertible");}
const z=65536n;
const v2=x=>x===0n?null:(x&-x).toString(2).length-1;
const expect={3:[48256n,45568n,22528n,0n],4:[44032n,28672n,0n,0n]};
for (const [q,c,root] of [[3,1,253n],[4,6,3069n]]) {
  const n=(1<<q)-1,b=[1n];
  for(let k=1;k<=n;k++) b.push(b.at(-1)*BigInt(n-k+1)/BigInt(k));
  function logarithm(b){
    const x=b*b-1n;
    let res=0n;
    for(let j=1n;j<=5n;j++){
      const g=j&-j;
      res+=(j%2n===1n?1n:-1n)*(x**j/g)*inv(j/g,z);
    }
    return (res%z+z)%z;
  }
  const L=b.map(logarithm);
  const moments=[1n,2n,3n,4n].map(j=>b.reduce((s,bk,k)=>(s+bk*powmod(L[k],j,z))%z,0n));
  if(moments.some((x,j)=>x!==expect[q][j])) throw Error("moment check q="+q);
  function sum(m,u,p) {
    const mod=1n<<BigInt(p),r=1n+(u<<BigInt(m));
    return b.reduce((s,bk)=>(s+powmod(bk,r,mod))%mod,0n);
  }
  if(sum(c,root,n+12)!==0n || sum(c,root^2048n,n+12)!==(1n<<BigInt(n+11))) throw Error("root residue q="+q);
  for(let m=1;m<=10;m++) for(const u of [1n,3n,7n,11n,17n,31n]){
    const v=m===c?n+v2(u-root):Math.min(n,3*q+m-3);
    if(v2(sum(m,u,v+1))!==v) throw Error("valuation check q="+q+" m="+m+" u="+u);
  }
  console.log({q, moments:moments.map(Number),c,rootMod4096:Number(root)});
}
console.log("Eight moments, two root residues, and 120 valuations passed.");
