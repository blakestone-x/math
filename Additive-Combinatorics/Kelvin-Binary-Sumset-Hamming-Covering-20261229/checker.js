// Exact rational enclosure checks, arbitrary random sumsets, k=3..8, n=1..7.
const scale=10n**30n;
function rootLo(k){let lo=scale/2n,hi=(scale*BigInt(k-1))/BigInt(k); // ρ_k < (k-1)/k (negative polynomial here)
 const f=x=>x**BigInt(k)-2n*x*scale**BigInt(k-1)+scale**BigInt(k);
 if(f(hi)>=0n)throw Error("root bracket");while(hi-lo>1n){let m=(lo+hi)/2n;if(f(m)>0n)lo=m;else hi=m}return lo}
let seed=20261229;function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296}
const pop=x=>{let c=0;while(x){x&=x-1;c++}return c};
function sum(A,B){let C=new Set;for(let a of A)for(let b of B)C.add(a^b);return [...C]}
let fixtures=0,radChecks=0,expChecks=0,nonfull=0,sharp=0;
for(let k=3;k<=8;k++){let lo=rootLo(k);
for(let n=1;n<=7;n++)for(let tr=0;tr<120;tr++){let N=1<<n,P=1n,B=[0],As=[];for(let j=0;j<k;j++){let A=[],p=Math.min(.95,Math.exp(-6*rnd()));for(let x=0;x<N;x++)if(rnd()<p)A.push(x);if(!A.length)A.push(Math.floor(rnd()*N));As.push(A);P*=BigInt(A.length);B=sum(B,A)}
let distances=Array(N).fill(n);for(let x=0;x<N;x++)for(let b of B)distances[x]=Math.min(distances[x],pop(x^b));let R=Math.max(...distances);
if(P*scale**BigInt(k*R)>BigInt(N)**BigInt(k)*lo**BigInt(k*R))throw Error("radius");radChecks++;for(let r=0;r<=n;r++){let M=distances.filter(d=>d<=r).length;if(M<N){nonfull++;if(BigInt(M)**BigInt(k)*lo**BigInt(k*r)<P*scale**BigInt(k*r))throw Error("expansion")}expChecks++}fixtures++
}
 // sharp Hamming ball model: exact radius by direct sumsets for small n, compare general bound only.
 for(let t=1;t<=8;t++){let s=1,n=t+k*s;if(n>10)continue;let N=1<<n,A=[];for(let x=0;x<N;x++)if(pop(x)<=s)A.push(x);let B=[0];for(let j=0;j<k;j++)B=sum(A,B);if(B.some(x=>pop(x)>k*s)||B.length!==Array.from({length:N},(_,x)=>x).filter(x=>pop(x)<=k*s).length)throw Error("ball");sharp++}
}
console.log({fixtures,radChecks,expChecks,nonfull,sharp});
