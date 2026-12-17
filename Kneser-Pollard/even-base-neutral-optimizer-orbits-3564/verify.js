"use strict";
// Exact finite regression in base six, not the proof of eventual optimality.
const b=6,q=b*b;
const mod=x=>((x%q)+q)%q;
const gcd=(a,b)=>b?gcd(b,a%b):a;
const units=Array.from({length:q},(_,j)=>j).filter(j=>gcd(j,q)===1);
const key=A=>[...A].sort((a,b)=>a-b).join(",");
const orbit=A=>new Set(units.flatMap(u=>Array.from({length:q},(_,t)=>key(A.map(a=>mod(u*(a+t)))))));
const witness=[0,1,3,4,5,8], early=[3,4,5,13,14,30];
const goal=orbit(witness), earlyKeys=orbit(early);
if(goal.size!==432)throw Error("wrong A orbit size");
const seen=new Set(), reps=[];
for(let id=0;id<b**b;id++){
  let m=id;const A=[];
  for(let i=0;i<b;i++){A.push(i+b*(m%b));m=Math.floor(m/b);}
  const k=key(A);
  if(seen.has(k))continue;
  for(const x of orbit(A)){
    if(seen.has(x))throw Error("orbits overlap");
    seen.add(x);
  }
  reps.push({A,k,v:[1n,...Array(q-1).fill(0n)]});
}
if(reps.length!==121||seen.size!==46656)throw Error("orbit census");
const targets=new Set([19,55,91,127,163,199]);
const parity=new Map([[55,0],[91,1],[127,0],[163,1],[199,0]]);
const v1=[1n,...Array(q-1).fill(0n)];
function step(row,A){
  const v=Array(q).fill(0n);
  for(let j=0;j<q;j++)for(const a of A)v[(j+a)%q]+=row[j];
  return v;
}
function score(A,V,r,t){return A.reduce((s,a)=>s+V[mod(a-r*t)],0n);}
let wv=v1;
for(let n=1;n<=199;n++){
  for(const z of reps)z.v=step(z.v,z.A);
  wv=step(wv,witness);
  if(!targets.has(n))continue;
  let best=-1n, winners=[];
  for(const z of reps){
    const x=score(z.A,z.v,n-1,0),y=score(z.A,z.v,n-1,1),s=x>y?x:y;
    if(s>best){best=s;winners=[z.k];}
    else if(s===best)winners.push(z.k);
  }
  if(winners.length!==1||(n===19?!earlyKeys.has(winners[0]):!goal.has(winners[0])))throw Error("unexpected winning orbit at "+n);
  const left=score(witness,wv,n-1,0),right=score(witness,wv,n-1,1);
  if(n>19&&(left===right||(left>right?0:1)!==parity.get(n)))throw Error("unexpected witness parity");
  console.log("n="+n+", winning orbit "+(n===19?"early exception":"A; parity "+parity.get(n)));
}
