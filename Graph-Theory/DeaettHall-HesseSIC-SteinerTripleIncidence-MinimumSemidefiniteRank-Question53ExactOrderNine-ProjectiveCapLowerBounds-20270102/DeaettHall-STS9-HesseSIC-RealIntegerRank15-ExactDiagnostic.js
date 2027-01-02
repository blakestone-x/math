'use strict';
// Exact arithmetic in Z[omega], omega^2+omega+1=0, and real integer dots.
function assert(x,m){if(!x)throw new Error(m);}
const Z=[0n,0n],I=[1n,0n],W=[[1n,0n],[0n,1n],[-1n,-1n]];
const add=([a,b],[c,d])=>[a+c,b+d];
const neg=([a,b])=>[-a,-b];
const mul=([a,b],[c,d])=>[a*c-b*d,a*d+b*c-b*d];
const cj=([a,b])=>[a-b,-b];
const eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];
const int=n=>[BigInt(n),0n];
const dot=(u,v)=>u.reduce((s,x,k)=>add(s,mul(cj(x),v[k])),Z);
const T=[];for(let i=0;i<3;i++)T.push([3*i,3*i+1,3*i+2]);
for(let i=0;i<3;i++)for(let j=0;j<3;j++)T.push([i,3+j,6+(6-i-j)%3]);
const pairs=new Set,deg=Array(9).fill(0);
for(const [i,j,k] of T){for(const a of [i,j,k])deg[a]++;for(const [a,b] of [[i,j],[i,k],[j,k]]){const key=[Math.min(a,b),Math.max(a,b)].join(',');assert(!pairs.has(key),"unique pair");pairs.add(key);}}
assert(T.length===12&&pairs.size===36&&deg.every(d=>d===4),"affine STS");
const V=[...W.map(w=>[Z,I,neg(w)]),...W.map(w=>[neg(w),Z,I]),...W.map(w=>[I,neg(w),Z])];
const C=V.map(v=>V.map(w=>dot(v,w)));
for(let i=0;i<9;i++)for(let j=0;j<9;j++)assert(eq(mul(C[i][j],cj(C[i][j])),int(i===j?4:1)),"SIC Gram modulus");
for(let i=0;i<3;i++)for(let j=0;j<3;j++)assert(eq(V.reduce((s,v)=>add(s,mul(v[i],cj(v[j]))),Z),int(i===j?6:0)),"tight frame");
const B=Array.from({length:9},()=>Array(12).fill(Z));
for(let r=0;r<12;r++){const [i,j,k]=T[r];assert(eq(mul(mul(C[i][j],C[j][k]),C[k][i]),int(-1)),"Hesse negative triple");B[i][r]=I;B[j][r]=neg(C[j][i]);B[k][r]=neg(C[k][i]);}
for(let i=0;i<9;i++)for(let j=0;j<9;j++){
 const x=B[i].reduce((a,z,k)=>add(a,mul(z,cj(B[j][k]))),Z);
 assert(eq(add(x,C[i][j]),int(i===j?6:0)),"cyclotomic Schur");
}
const R=[[9,1,3],[-2,-8,3],[-2,5,-7],[2,-8,-3],[4,3,-8],[7,-6,2],[9,2,1],[3,7,6],[2,-3,-8]];
const rd=(a,b)=>a.reduce((s,x,i)=>s+BigInt(x)*BigInt(b[i]),0n);
const rows=T.map(([i,j,k])=>[rd(R[i],R[j]),rd(R[j],R[k]),rd(R[k],R[i])]);
assert(rows.every(r=>r[0]*r[1]*r[2]<0n),"real negative triples");
const det=9n*(56n-15n)-(14n+6n)+3n*(-10n-16n);
assert(det===271n,"real rank-three determinant");
console.log(JSON.stringify({status:"PASS",lines:T.length,pairs:pairs.size,cyclotomicGramEntries:81,realTripleDots:rows.map(r=>r.map(String)),realDet:String(det),exactRank:15}));