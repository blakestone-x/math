"use strict";
const assert=require("node:assert/strict");
function row(n){const x=[1n];for(let j=0;j<n;j++)x.push(x[j]*BigInt(n-j)/BigInt(j+1));return x;}
const residual=[];
for(let U=5;U<30;U+=2){
 const b=row(4*U-1), c=b[U-1], x=b[2*U-1];
 const m=BigInt(U<=7?3:2);
 assert(8n*BigInt(U*(2*U+1)**2)*c**m<x**m);
 if(U>7)continue;
 function w(T){return row(4*T-1).reduce((z,x,j)=>z+BigInt(j<T?3:-1)*x*x,0n);}
 const P=U*U, d=w(P)-(w(U)<<BigInt(8*(P-U)));
 assert(d>0n);residual.push(String(d));
}
let phaseChecks=0;
for(const p of [5,7,11,13,17,19])for(let q=1,P=p;q<=2;q++,P*=p){
 const U=P/p,R=row(4*P-1),S=row(4*U-1);
 for(let m=1n;m<=8n;m++)for(let s=0;s<=1;s++){
  const F=(T,r,i)=>r.slice(i*T,(i+1)*T).reduce((z,x,j)=>z+BigInt(s&&j%2?-1:1)*x**m,0n);
  const d=4n*BigInt(P-U)*m;
  const A=F(P,R,0)-(F(U,S,0)<<d), B=F(P,R,1)-(F(U,S,1)<<d);
  assert(A<0n);
  assert.equal(A+B===0n,m===1n&&s===0);
  assert(A-B!==0n);phaseChecks+=2;
 }
}
console.log(JSON.stringify({residual,phaseChecks}));
