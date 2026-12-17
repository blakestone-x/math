"use strict";
// Exact finite illustrations. The proof for all sufficiently large n is analytic.
function run(b,kmax){
  const q=b*b, J=Array.from({length:b},(_,k)=>k+1);
  const A=Array.from({length:b},(_,k)=>k===2?b+2:k);
  const Ap=A.map(k=>(k+1)%q);
  const marks=new Set();
  for(const d of [q/2,3*q/2])for(let k=0;k<=kmax;k++)marks.add(1+d+2*k*q);
  const h=[J,A,Ap].map(()=>[1n,...Array(q-1).fill(0n)]);
  const acc=(row,S)=>S.reduce((s,j)=>s+row[j],0n);
  let done=0;
  for(let n=1;n<=Math.max(...marks);n++){
    for(let i=0;i<3;i++){
      const S=[J,A,Ap][i], cur=h[i], next=Array(q).fill(0n);
      for(const d of S)for(let j=0;j<q;j++)next[(j+d)%q]+=cur[j];
      h[i]=next;
    }
    if(!marks.has(n))continue;
    const [a,x,y]=h.map((row,i)=>acc(row,[J,A,Ap][i]));
    if(x<=a&&y<=a)throw Error("no strict witness: base="+b+", n="+n);
    if(b===6&&n===19&&!(y>a&&y>x))throw Error("base 6 n=19 choice");
    if(b===6&&n===55&&!(x>a&&x>y))throw Error("base 6 n=55 choice");
    done++;
  }
  console.log("base "+b+": "+done+" exact strict neutral-residue comparisons");
  return done;
}
const n=[6,8,10,12,14].reduce((s,b)=>s+run(b,2),0);
if(n!==30)throw Error("unexpected example count");
