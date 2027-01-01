// Exact finite-carry diagnostic for digit-sum residue groups.
// Run: node AutomaticRationalDigitResidueDiagnostic-20270101.js
"use strict";
const digitSum=(n,k)=>{let z=0;while(n){z+=n%k;n=Math.floor(n/k)}return z};
const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b){[a,b]=[b,a%b]}return a};
const isPower=(p,q,k)=>{if(p<q)[p,q]=[q,p];while(p>q&&p%k===0)p/=k;return p===q};
function attained(k,p,q,m){
 const id=(a,b,r)=>(a*q+b)*m+r;
 const decode=i=>{const r=i%m;let z=(i-r)/m;const b=z%q;return [(z-b)/q,b,r]};
 const seen=new Uint8Array(p*q*m), got=new Uint8Array(m), queue=[0];
 seen[0]=1;let maxDepth=0,head=0;const dep=[0];
 while(head<queue.length){
   const [a,b,r]=decode(queue[head]);const d0=dep[head++];
   maxDepth=Math.max(maxDepth,d0);
   got[(r+digitSum(a,k)-digitSum(b,k)+m*(p+q))%m]=1;
   for(let d=0;d<k;d++){
     const x=p*d+a,y=q*d+b;
     const j=id(Math.floor(x/k),Math.floor(y/k),(r+x%k-y%k+m*k)%m);
     if(!seen[j]){seen[j]=1;queue.push(j);dep.push(d0+1)}
   }
 }
 return {got,states:queue.length,maxDepth};
}
let cases=0,states=0,maxDepth=0,nonCoprimeCases=0,compositeCases=0;
for(let k=2;k<=14;k++)for(let p=1;p<=18;p++)for(let q=1;q<=18;q++)for(let m=2;m<=13;m++){
 const a=attained(k,p,q,m),g=isPower(p,q,k)?m:gcd(gcd(m,k-1),p-q);
 for(let r=0;r<m;r++)if(Boolean(a.got[r])!==(r%g===0))throw Error(JSON.stringify({k,p,q,m,r,g}));
 cases++;states+=a.states;maxDepth=Math.max(maxDepth,a.maxDepth);
 if(gcd(p,q)>1)nonCoprimeCases++;
 if(Array.from({length:k-2},(_,i)=>i+2).some(j=>k%j===0))compositeCases++;
}
const report={status:"PASS",cases,reachableCarryStates:states,maxShortestDigitLength:maxDepth,nonCoprimeCases,compositeCases};
console.log(JSON.stringify(report,null,2));
