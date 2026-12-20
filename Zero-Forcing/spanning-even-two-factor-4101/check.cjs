"use strict";
const assert=require("node:assert/strict"),c=[[2n],[1n]];
for(let n=2;n<=160;n++){let a=[...c[n-1]];for(let i=0;i<c[n-2].length;i++)a[i+1]=(a[i+1]||0n)+c[n-2][i];c.push(a);}
let pairs=0,coefficients=0;
for(let a=4;a<=80;a+=2)for(let b=a;b<=80;b+=2){
 let p=Array((a+b)/2+1).fill(0n);
 for(let i=0;i<c[a].length;i++)for(let j=0;j<c[b].length;j++)p[i+j]+=c[a][i]*c[b][j];
 for(let k=0;k<p.length;k++){assert(p[k]===(c[a+b][k]||0n)+(c[b-a][k-a]||0n));coefficients++;}
 pairs++;
}
console.log({pairs,coefficients});
