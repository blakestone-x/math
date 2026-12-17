"use strict";
// Exact finite illustrations only. The theorem is analytic, not based on these tests.
const gcd=(a,b)=>b?gcd(b,a%b):a;
function score(A,n,b){
  const q=b*b; let h=Array(q).fill(0n);h[0]=1n;
  for(let k=0;k<n;k++){
    let next=Array(q).fill(0n);
    for(let j=0;j<q;j++) for(const a of A) next[(j+a)%q]+=h[j];
    h=next;
  }
  return A.reduce((x,a)=>x+h[a],0n);
}
function intervals(b){
  const q=b*b, se=new Map();
  for(let a=0;a<q;a++) for(let u=1;u<q;u++) if(gcd(u,q)===1){
    const ds=Array.from({length:b},(_,j)=>(a+j*u)%q).sort((x,y)=>x-y);
    se.set(ds.join(","),ds);
  }
  return se;
}
function* alphabets(b) {
  for(let j=0;j<b**b;j++) {
    let x=j; const A=[];
    for(let r=0;r<b;r++){A.push(r+b*(x%b));x=Math.floor(x/b);}
    yield A.sort((a,c)=>a-c);
  }
}
function strict(a,b){if(!(a>b))throw Error("strict comparison failed");}
for(const n of [17,49,81]){
  const b=4,ints=intervals(b);
  let bestInt=0n, minNon=null, ni=0,nn=0;
  for(const A of alphabets(b)){
    const s=score(A,n,b);
    if(ints.has(A.join(","))){if(s>bestInt)bestInt=s;ni++;}
    else{if(minNon===null||s<minNon)minNon=s;nn++;}
  }
  if(ni!==64||nn!==192||minNon===null)throw Error("unexpected census");
  strict(minNon,bestInt);
  console.log({base:b,n,intervals:ni,nonintervals:nn,strictCountGap:(minNon-bestInt).toString()});
}
for(const b of [6,8,10]){
  const n=3*b*b+1, A=Array.from({length:b},(_,j)=>j===b-1?2*b-1:j), as=score(A,n,b);
  const I=Array.from({length:b},(_,j)=>j);
  // Multiplication by a unit and all translations preserve the interval score
  // on this progression: after reducing the output alphabet to I, the sum
  // shifts by (n-1)t = 0 modulo q.
  strict(as,score(I,n,b));
  console.log({base:b,n,passedExplicitWitness:true});
}
