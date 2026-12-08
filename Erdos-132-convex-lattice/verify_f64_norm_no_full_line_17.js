'use strict';
function assert(ok, message='assertion failed') { if (!ok) throw new Error(message); }
// The quotient F_2[Z]/(Z^6+Z+1), with binary polynomial coefficients.
function mul(x,y) {
  let r=0;
  while(y) {
    if(y&1) r^=x;
    y>>=1; x<<=1;
    if(x&64) x^=67;
  }
  return r;
}
function pow(x,n) {
  let r=1;
  while(n) {
    if(n&1) r=mul(r,x);
    n>>=1; x=mul(x,x);
  }
  return r;
}
const F=Array.from({length:64},(_,i)=>i);
for(const x of F.slice(1)) assert(mul(x,pow(x,62))===1,'field inverse');
const F4=F.filter(x=>pow(x,4)===x), F8=F.filter(x=>pow(x,8)===x);
assert(F4.length===4 && F8.length===8);
const N=x=>pow(x,9);
const z=F.find(x=>N(x)===1 && pow(x,3)!==1);
assert(z!==undefined && pow(z,3)!==1 && F4.includes(pow(z,3)));
function coordinate_table(v) {
  const b=[v,mul(v,z),mul(v,pow(z,2))], table=Array(64).fill(null);
  for(const i of F4) for(const j of F4) for(const k of F4) {
    const x=mul(i,b[0])^mul(j,b[1])^mul(k,b[2]);
    assert(table[x]===null,'basis');
    table[x]=[i,j,k];
  }
  return table;
}

const L=F4, k=new Set(F8);
const pi=x=>Math.min(...L.map(y=>x^y));
const reps=F.filter(x=>pi(x)===x);
const ind=(v,w)=>!k.has(mul(w,pow(v,62)));
assert(reps.length===16&&reps[0]===0);
let pairChecks=0;
for(const x of reps.slice(1)){
  const B=L.map(b=>x^b);
  for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){
    const w=B[i]^B[j];
    assert(N(w)===1);
    // For the outside w-pair, find a full-line w-pair for which the
    // four-point affine parallelogram has exactly one old repeated hue.
    assert(L.some(p=>{
      const v=p^B[i];
      return N(v)!==1&&N(v^w)!==1&&ind(w,v);
    }));
    pairChecks++;
  }
}
const nonzeroUnitProjection=new Set(F.filter(x=>N(x)===1).map(pi).filter(Boolean));
assert(nonzeroUnitProjection.size===6);
const diagonals=new Map();
for(const a of reps.slice(1)){
  if(nonzeroUnitProjection.has(a))continue;
  const T=L.slice(1).map(x=>pi(mul(x,a))).sort((a,b)=>a-b);
  assert(new Set(T).size===3 && T.every(x=>x&&!nonzeroUnitProjection.has(x)));
  assert((T[0]^T[1]^T[2])===0);
  diagonals.set(T.join(','),T);
}
assert(diagonals.size===3&&new Set([...diagonals.values()].flat()).size===9);
let liftChecks=0;
for(const T of diagonals.values()){
 for(let i=0;i<3;i++)for(let j=i+1;j<3;j++){
   for(const p of L)for(const r of L){
     const v=T[i]^p,w=T[j]^r;
     assert(ind(v,w),'collinear lifts of diagonal quotient pair');
     assert([v,w,v^w].every(x=>N(x)!==1));
     liftChecks++;
   }
 }
}
assert(pairChecks===90&&liftChecks===144);
console.log('90 parallel-pair tests and 144 diagonal quotient lift tests passed');
