"use strict";
const q=16, b=4, n=9;
const modulus=x=>((x%q)+q)%q;
function count(A){
  let f=Array(q).fill(0n);f[0]=1n;
  for(let r=0;r<n;r++){
    const next=Array(q).fill(0n);
    for(let i=0;i<q;i++) for(const a of A)next[(i+a)%q]+=f[i];
    f=next;
  }
  return A.reduce((t,a)=>t+f[a],0n);
}
const I=[0,1,2,3], A=[0,1,2,7];
const intervalOrbit=new Map;
for(let a=0;a<q;a++)for(let u=1;u<q;u+=2){
  const B=I.map(x=>modulus(u*x+a)).sort((x,y)=>x-y);
  intervalOrbit.set(B.join(","),B);
}
for(const B of intervalOrbit.values())if(count(B)!==63680n)throw Error("interval orbit");
if(count(A)!==65024n)throw Error("noninterval witness");
let max=0n, tied=0, checked=0;
for(let t=0;t<b**b;t++){
  const B=Array.from({length:b},(_,i)=>i+b*((t>>>(2*i))&3));
  const v=count(B);checked++;
  if(v>max){max=v;tied=1;} else if(v===max)tied++;
}
console.log({intervalOrbit:intervalOrbit.size,intervalBest:"63680",witness:"65024",checked,globalBest:String(max),tied});
