'use strict';const assert=require('node:assert/strict');
const c=[[2n],[1n],[1n,2n]], get=(p,i)=>p[i]??0n;
for(let n=3;n<=160;n++)c[n]=Array.from({length:1+Math.floor(n/2)},(_,i)=>get(c[n-1],i)+get(c[n-2],i-1));
let cases=0;
for(let a=3;a<=80;a++)for(let b=a;b+a<=160;b++){
 const p=c[a].slice();if(a%2===1)p[(a+1)/2]=1n;
 for(let j=0;j<c[a+b].length;j++){
  let sum=0n;for(let i=0;i<p.length;i++)sum+=p[i]*get(c[b],j-i);
  assert(sum>=c[a+b][j]);
 }
 cases++;
}
console.log({cases});