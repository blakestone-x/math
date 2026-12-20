"use strict";
const assert=require("node:assert/strict");
let weights=0,walks=0,thresholds=0;
for(let m=3;m<=51;m+=2){
 const a=(m-1)/2;
 for(let b=4*a+1;b<=4*a+9;b++)for(const E of [b,b+1,b+22,13*b]){
  // Common mass denominator: m b (E−1).
  const D=BigInt(m*b*(E-1)), unit=D/BigInt(m);
  const first=Array.from({length:m},()=>[0n,0n]),second=Array(m).fill(0n);
  const flow=Array(m+1).fill(0n);
  for(let i=1;i<m;i++){
   const sign=i%2===0?-1:1;
   const c=BigInt(i%2===0?a-i/2+1:(i+1)/2);
   const f=Math.min(i,i+sign),j=Math.min(i+sign,i+2*sign);
   first[f][sign<0?1:0]+=2n*BigInt(E)*c;
   second[j]+=2n*BigInt(b)*c;
   flow[i]+=2n*BigInt(E*b)*c;
   flow[i+2*sign]-=2n*BigInt(E*b)*c;
  }
  const base=first.map(([u,v],j)=>unit+(u+v)*BigInt(b)/BigInt(E)-second[j]);
  assert(base.reduce((u,v)=>u+v,0n)===D);
  for(let j=0;j<m;j++){
   assert(2n*first[j][0]<=base[j] && 2n*first[j][1]<=base[j]);
   assert(base[j]-(first[j][0]+first[j][1])*BigInt(b)/BigInt(E)+second[j]===unit);
  }
  for(let i=0;i<=m;i++){
   const q=(base[i-1]||0n)+(base[i]||0n);
   assert(-q+flow[i]===((i===0||i===m)?-D:0n));
  }
  weights++;
 }
 for(let x=0;x<=m;x++)for(let y=0;y<=m;y++){
  let pos=x,L=0,counts=Array(m).fill(0);
  for(const end of (x<=y?[0,m,y]:[m,0,y]))while(pos!==end){
   const nxt=pos+Math.sign(end-pos);counts[Math.min(pos,nxt)]++;pos=nxt;L++;
  }
  assert(L===2*m-Math.abs(x-y)&&L%2===(x+y)%2&&counts.every(c=>c===1||c===2));
  walks++;
 }
 for(let b=2;b<=4*m-4;b++){
  const q=(2*m-1)*(2*b-4)+2;
  assert(q>=b && m*q>(2*m-1)*(2*b-3));
  thresholds++;
 }
}
console.log({weights,walks,thresholds});
