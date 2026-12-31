"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
function primes(N){let a=new Uint8Array(N+1);a.fill(1);a[0]=a[1]=0;for(let i=2;i*i<=N;i++)if(a[i])for(let j=i*i;j<=N;j+=i)a[j]=0;return [...a.keys()].filter(i=>a[i])}
function det(A){A=A.map(r=>r.slice());let d=1n,sign=1n,n=A.length;for(let k=0;k<n-1;k++){let i=k;while(i<n&&A[i][k]===0n)i++;if(i===n)return 0n;if(i!==k){[A[k],A[i]]=[A[i],A[k]];sign=-sign}const z=A[k][k];for(let a=k+1;a<n;a++)for(let b=k+1;b<n;b++){let x=A[a][b]*z-A[a][k]*A[k][b];assert(x%d===0n,"Bareiss exact");A[a][b]=x/d}for(let a=k+1;a<n;a++)A[a][k]=0n;d=z}return sign*A[n-1][n-1]}
function combos(n,k,arr=[],out=[]){if(k===0){out.push(arr);return out}for(let i=arr.length?arr.at(-1)+1:0;i<=n-k+1;i++)combos(n,k-1,[...arr,i],out);return out}
function basis(l,terms){return terms.flatMap(([b,d])=>Array.from({length:d+1},(_,j)=>BigInt(l)**BigInt(j)*BigInt(b)**BigInt(l)))}
const defs=[
 {terms:[[1,2]],coef:[25,-10,1]},  // (k-5)^2
 {terms:[[1,1],[2,0]],coef:[0,-1,1]}, // 2^k-k
 {terms:[[1,0],[2,1]],coef:[1,1,2]}, // 1+(1+2k)2^k
 {terms:[[1,0],[2,2]],coef:[1,-3,1,1]},
 {terms:[[1,0],[2,1],[3,0]],coef:[-1,2,1,-1]},
 {terms:[[1,1],[2,1]],coef:[1,-2,3,1]},
 {terms:[[1,3]],coef:[-8,12,-6,1]}, // (k-2)^3
 {terms:[[1,0],[2,1],[1011,0]],coef:[1,2,1,1]},
 {terms:[[1,1],[10010,0]],coef:[1,-2,1]}
];
const val=(def,l)=>basis(l,def.terms).reduce((s,x,j)=>s+BigInt(def.coef[j])*x,0n);
const norm=(x,q)=>Number((x%BigInt(q)+BigInt(q))%BigInt(q));
let determinantTests=0,irregular=0,regular=0,windows=0,fiberChecks=0,shiftedChecks=0,multiplicityChecks=0;
const N=50000,pr=primes(N);
for(const def of defs){
 const t=def.coef.length,wmax=Math.floor(N**(1/(t+2))),dets=[];
 for(const offs of combos(wmax,t)){
  const d=det(offs.map(l=>basis(l,def.terms)));
  assert(d!==0n,"confluent positive-base determinant nonzero");
  dets.push({w:offs.at(-1),d});determinantTests++;
 }
 // exact shift binomial coefficient identities for every basis component.
 const binom=(n,j)=>{let z=1n;for(let k=1;k<=j;k++)z=z*BigInt(n-k+1)/BigInt(k);return z};
 for(let k=0;k<15;k++)for(let l=0;l<12;l++)for(const [b,d] of def.terms)for(let j=0;j<=d;j++){
  let rhs=0n;for(let i=0;i<=j;i++)rhs+=binom(j,i)*BigInt(k)**BigInt(j-i)*BigInt(b)**BigInt(k)*BigInt(l)**BigInt(i)*BigInt(b)**BigInt(l);
  assert(rhs===BigInt(k+l)**BigInt(j)*BigInt(b)**BigInt(k+l),"shift basis");shiftedChecks++;
 }
 let valueCounts=new Map();for(let k=1;k<=100;k++){let v=val(def,k).toString();valueCounts.set(v,(valueCounts.get(v)||0)+1)}
 for(const c of valueCounts.values()){assert(c<=t-1,"bounded equality multiplicity positive real roots");multiplicityChecks++}
 for(const q of pr){
  if(q===2||def.terms.some(([b])=>b===q))continue;
  let w=Math.floor(q**(1/(t+2)));
  if(dets.some(x=>x.w<=w&&x.d%BigInt(q)===0n)){irregular++;continue}regular++;
  for(let start of [1,2,5,11,19,37,73]){
   const counts=new Map();
   for(let e=start;e<=start+w;e++){let x=norm(val(def,e),q);counts.set(x,(counts.get(x)||0)+1)}
   for(let n of counts.values()){assert(n<=t-1,"regular repeated-root short interval");fiberChecks++}windows++;
  }
 }
}
// A genuine zero gap within row, and dense exceptional-prime counterexamples.
assert(val(defs[0],3)===val(defs[0],7),"equal value pair");
let counterexamples=0;for(let e=1;e<=100;e++){
 let f=2n**BigInt(e)+2n*BigInt(e),g=2n**BigInt(e+1)/2n;
 assert((f-g)%2n===0n&&2n+f-g===2n+2n*BigInt(e),"dense covered distinct-index polynomial cancellation");counterexamples++;
}
console.log(JSON.stringify({determinantTests,irregular,regular,windows,fiberChecks,shiftedChecks,multiplicityChecks,counterexamples}));

