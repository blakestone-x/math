// Finite arithmetic examples for the prime-residue and higher-power tests.
// Run: node check.js. The mathematical proofs do not depend on this script.
function powmod(x,e,m){let a=1n;for(;e;e>>=1n){if(e&1n)a=a*x%m;x=x*x%m;}return a;}
function prime(p){if(p<2n)return false;for(let d=2n;d*d<=p;d++)if(p%d===0n)return false;return true;}
function edges(qs){
  if(qs.some(q=>!prime(q)||q%4n!==1n))throw Error("invalid prime list");
  let e=[];for(let i=0;i<qs.length;i++)for(let j=i+1;j<qs.length;j++)if(powmod(qs[j],(qs[i]-1n)/2n,qs[i])===qs[i]-1n)e.push([i,j]);
  return JSON.stringify(e);
}
if(edges([5n,13n,17n])!=="[[0,1],[0,2]]"||edges([5n,13n,37n])!=="[[0,1],[0,2],[1,2]]")throw Error("quadratic example mismatch");
const p=13n,q=157n,n=2n*(p*q)**2n+1n;
if(!prime(p)||!prime(q)||p%12n!==1n||q%12n!==1n||q%p!==1n||powmod(p,(q-1n)/3n,q)!==144n||n!==8331363n)throw Error("cubic example mismatch");
console.log("PASS: Legendre path 2211; Legendre triangle 4811; cubic directed pair 8331363.");
