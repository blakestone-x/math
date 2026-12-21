'use strict';const assert=require('node:assert/strict');
const get=(p,i)=>p[i]??0n, P=[ [1n],[1n,1n] ], C=[[2n],[1n],[1n,2n]];
for(let n=2;n<=100;n++)P[n]=Array.from({length:Math.ceil(n/2)+1},(_,i)=>get(P[n-1],i)+get(P[n-2],i-1));
for(let n=3;n<=100;n++)C[n]=Array.from({length:Math.floor(n/2)+1},(_,i)=>get(C[n-1],i)+get(C[n-2],i-1));
let one=0,two=0,walks=0;
for(let a=3;a<=99;a+=2)for(let b=a;b<=100;b++){
 const r=(a-1)/2,target=C[b-a];
 for(let i=0;i<target.length;i++)assert(get(P[b-1],i+r)>=target[i]);one++;
 for(let l=1;l<=b-3;l++){
  const u=b-2-l;
  for(let i=0;i<target.length;i++){let x=0n; for(let j=0;j<P[l].length;j++)x+=P[l][j]*get(P[u],i+r-j); assert(x>=target[i]);}two++;
 }
 for(let s=-a;s<=a;s+=2)if(s%b===0){assert(a===b&&Math.abs(s)===a);walks++}
}
console.log({one,two,closedWalkCases:walks});