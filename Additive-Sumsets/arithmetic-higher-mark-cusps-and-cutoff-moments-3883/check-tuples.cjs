"use strict";
// Enumerates exact cyclic scalar tuples and checks every order and row residue.
const gcd=(a,b)=>b?gcd(b,a%b):a;
const req=(q,m)=>{if(!q)throw new Error(m)};
function* tuples(b,r,v=[]){if(v.length===r){yield v;return}for(let j=0;j<b;j++)yield* tuples(b,r,[...v,j]);}
function jordan(n,r){let v=n**r;for(let p=2;p<=n;p++)if(n%p===0){v=v/p**r*(p**r-1);while(n%p===0)n/=p;}return v;}
let scalarTuples=0,rowResidues=0;
for(let b=2;b<=22;b++)for(let r=1;r<=3;r++){
 const ct=new Map();
 for(const k of tuples(b,r)){
  const g=k.reduce((d,x)=>gcd(d,x),b),l=b/g,t=k.map(x=>x/g);
  ct.set(l,(ct.get(l)??0)+1);
  const rows=new Set();
  for(let x=0;x<l;x++){rows.add(t.map(y=>y*x%l).join(","));rowResidues++}
  req(rows.size===l,"injectivity");scalarTuples++;
 }
 for(const [l,m] of ct)req(m===jordan(l,r),"exact order count");
 req([...ct.values()].reduce((a,c)=>a+c,0)===b**r,"Jordan divisor total");
}
console.log({scalarTuples,rowResidues});
