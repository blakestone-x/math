// Exact integer replay of the 15-vertex K5 twisted C3 witness.
const A=[[2,3,-2,2,-4],[3,4,-1,2,-7],[-2,-1,3,-2,3],[2,2,-2,2,-3],[-4,-7,3,-3,12]].map(r=>r.map(BigInt));
const D=[[17,7,-7,-22,6],[7,2,-2,-8,2],[-7,-2,3,9,-2],[-22,-8,9,29,-7],[6,2,-2,-7,2]].map(r=>r.map(BigInt));
const X=[[1,0],[1,1],[-1,1],[1,-1],[-2,-1]].map(r=>r.map(BigInt));
const F=[[-5,-12],[-2,-4],[2,5],[7,15],[-2,-4]].map(r=>r.map(BigInt));
const I=Array.from({length:5},(_,i)=>Array.from({length:5},(_,j)=>i===j?1n:0n));
const P=I.map((_,i)=>I[(i+4)%5].slice());
const tr=A=>A[0].map((_,j)=>A.map(r=>r[j]));
const mul=(A,B)=>A.map(r=>B[0].map((_,j)=>r.reduce((s,x,i)=>s+x*B[i][j],0n)));
const add=(A,B)=>A.map((r,i)=>r.map((x,j)=>x+B[i][j]));
const sub=(A,B)=>A.map((r,i)=>r.map((x,j)=>x-B[i][j]));
const eq=(A,B)=>A.length===B.length&&A.every((r,i)=>r.length===B[i].length&&r.every((x,j)=>x===B[i][j]));
function assert(x,msg){if(!x)throw new Error(msg)}
assert(eq(mul(A,D),I),"A inverse");
assert(eq(sub(I,mul(D,tr(P))),mul(F,tr(X))),"cross Schur");
const B=add(D,mul(F,tr(F))),C=add(mul(mul(P,D),tr(P)),mul(X,tr(X)));
for(const T of [A,B,C]){assert(eq(T,tr(T)),"not symmetric");assert(T.every((r,i)=>r.every((x,j)=>i===j||x!==0n)),"clique edge missing")}
assert(X[0][0]*X[1][1]-X[0][1]*X[1][0]!==0n,"Schur rank lower");
const K=[...A.map((r,i)=>r.concat(I[i],tr(P)[i])),...B.map((r,i)=>I[i].concat(r,I[i])),...C.map((r,i)=>P[i].concat(I[i],r))];
assert(eq(K,tr(K)),"full symmetry");
// Block index (layer,j), cyclic original label layer−3*j matches P wrap.
function label(i){return (i/5|0)-3*(i%5)}
let edges=0;
for(let i=0;i<15;i++)for(let j=i+1;j<15;j++){
 const d=((label(i)-label(j))%15+15)%15;
 const adj=[1,14,3,12,6,9].includes(d);
 assert((K[i][j]!==0n)===adj,"graph support mismatch "+[i,j]);if(adj)edges++;
}
assert(edges===45,"expected edge count");
console.log(JSON.stringify({status:"PASS",n:15,edges,rank:7,arithmetic:"exact BigInt Schur identities"}));
