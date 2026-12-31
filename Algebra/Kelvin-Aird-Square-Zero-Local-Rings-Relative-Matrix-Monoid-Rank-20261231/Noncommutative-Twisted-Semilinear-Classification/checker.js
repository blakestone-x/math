"use strict";
function mul(a,b){let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&4)a^=7;}return z}
const sq=a=>mul(a,a), mat=x=>Array.from({length:4},(_,i)=>(x>>(2*i))&3), code=a=>a.reduce((s,v,i)=>s+(v<<(2*i)),0);
function mm(A,B){return [mul(A[0],B[0])^mul(A[1],B[2]),mul(A[0],B[1])^mul(A[1],B[3]),mul(A[2],B[0])^mul(A[3],B[2]),mul(A[2],B[1])^mul(A[3],B[3])]}
const add=(a,b)=>a.map((x,i)=>x^b[i]),mv=(A,x)=>[mul(A[0],x[0])^mul(A[1],x[1]),mul(A[2],x[0])^mul(A[3],x[1])],vec=x=>[x&3,x>>2];
const mats=Array.from({length:256},(_,i)=>mat(i)),vs=Array.from({length:16},(_,i)=>vec(i));
const det=A=>mul(A[0],A[3])^mul(A[1],A[2]);
let examples=0,products=0,tests=0;
for(const A of mats){
 if(!A.some(Boolean)||det(A))continue;
 for(const B of mats){
  if(!B.some(Boolean)||det(B)||mm(A,B).some(Boolean))continue;
  if(examples>=12)continue;
  if(!A.includes(2)&&!B.includes(2))continue;
  examples++;
  const K=vs.filter(x=>!mv(B,x).some(Boolean)),U=new Set(vs.map(x=>code(mv(A,x))));
  for(const twist of [0,1]){
   const tau=x=>twist?sq(x):x,TB=B.map(tau),left=mats.map(Y=>mm(A,Y)),right=mats.map(X=>mm(X,TB));
   const actual=new Set;for(const a of left)for(const b of right){actual.add(code(add(a,b)));products++}
   for(const C of mats){
    const expect=K.every(x=>U.has(code(mv(C,x.map(tau)))));
    if(expect!==actual.has(code(C)))throw Error("compression mismatch");
    tests++;
   }
  }
 }
}
console.log({examples,products,tests,pass:true});