// Exact finite supplementary check of the CRT projection and active-subset identities.
// Uses centered rational local delta weights, not sine transcendental evaluation.
"use strict";
const assert=require('node:assert/strict');
const Dlist=[2,3,6,10,15,30];
function gcd(a,b){while(b){let c=a%b;a=b;b=c}return a}
const lcm=(a,b)=>a/gcd(a,b)*b;
function primes(n){let out=[];for(let p=2;p<=n;p++)if(n%p===0){out.push(p);while(n%p===0)n/=p;}return out}
function weightedNum(period,m,ps,shifted=false,active=false){
 let z=0n,m2=m*m;
 for(let r=0;r<period;r++){
  let w=1n;
  for(let p of ps){
   let delta=r%(p*p)===(shifted?p-1:0)?BigInt(p*p):0n;
   w*=active?delta-1n:delta;
   if(w===0n)break;
  }
  z+=w*BigInt(2*(r%m2)-m2);
 }
 return z;
}
let projection=0,activeTerms=0,residues=0;
for(let D of Dlist)for(let m=1;m<=18;m++){
 let d=gcd(D,m),t=m/d,L=lcm(D*D,m*m),P=primes(D),pd=primes(d);
 // Averages direct and conditional with a shifted exact nonnegative CRT weight.
 let direct=weightedNum(L,m,P,true);
 let small=weightedNum(d*d,d,pd,true);
 // direct/(2*m²*L) = small/(2*d²*d²*t²)
 assert.equal(direct*BigInt(d*d),small*BigInt(L));
 projection++;residues+=L+d*d;
 // Active-subset projection: compare a direct centered-factor mean at d²
 // with the same mean at a² times (a/d)^2.
 for(let mask=0;mask<(1<<pd.length);mask++){
  let ps=pd.filter((_,i)=>(mask>>i)&1),a=ps.reduce((t,p)=>t*p,1);
  let x=weightedNum(d*d,d,ps,true,true),z=weightedNum(a*a,a,ps,true,true);
  assert.equal(x*BigInt(a*a),z*BigInt(d*d));
  activeTerms++;residues+=d*d+a*a;
 }
}
console.log(JSON.stringify({projection,activeTerms,residues,failures:0}));
