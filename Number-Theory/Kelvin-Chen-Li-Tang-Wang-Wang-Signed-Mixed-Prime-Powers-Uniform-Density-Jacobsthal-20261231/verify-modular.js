"use strict";
// Finite modular diagnostics for signed mixed-base criterion and odd Jacobsthal bridge.
const ok=(v,m)=>{if(!v)throw Error(m)},mod=(x,m)=>(x%m+m)%m;
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a}
function primes(n){let z=[];for(let p=2;p<=n;p++)if(n%p===0){z.push(p);while(n%p===0)n/=p}return z}
const rad=n=>primes(n).reduce((a,b)=>a*b,1);
function powers(a,m){let r=a%m,S=[];while(!S.includes(r)){S.push(r);r=r*a%m}return S}
function support(A,C,m){let S=new Set([0]);for(let i=0;i<A.length;i++){let T=new Set();for(let s of S)for(let c of C[i])for(let x of powers(A[i],m))T.add(mod(s+c*x,m));S=T}return S}
function j(q){let max=0,cur=0;for(let t=0;t<2*q;t++){if(gcd(t,q)>1){cur++;if(cur>max)max=cur}else cur=0}return max+1}
let cases=0, comparisons=0,lifting=0,sharp=0,parity=0;
for(let m=1;m<=100;m++){
 const R=rad(m);
 for(let i=2;i<=8;i++)for(let h=2;h<=8;h++){
  // Primary residue support agrees with reduced full-modulus support.
  const A=[i,h], C=[[-2,-1,1,3],[-3,1,2]];
  const S=support(A,C,m),T=support(A,C,R);
  ok(T.size===new Set([...S].map(x=>x%R)).size,"support reduction "+m);
  for(let y=0;y<m;y++){
   const u=[...S].some(x=>gcd(y-x,m)===1);
   const v=[...T].some(x=>gcd(y-x,R)===1);
   ok(u===v,"gcd equivalence");comparisons++;
  }
  // Each residue modulo R occurs in eventual cycle mod m: repeated sequence
  // may have transient powers modulo m, but not modulo R.
  for(let a of A){
   let seq=[],r=a%m; while(!seq.includes(r)){seq.push(r);r=r*a%m}
   let cyc=seq.slice(seq.indexOf(r));let rem=new Set(cyc.map(x=>x%R));
   for(let x of powers(a,R)){ok(rem.has(x),"eventual residue lift");lifting++}
  } cases++;
 }
}
for(let Q=1;Q<=301;Q+=2)if(rad(Q)===Q){
 const J=j(Q);ok(j(2*Q)===2*J,"odd-even Jacobsthal");
 for(let k=1;k<=8;k++){
  let A=Array.from({length:k},(_,i)=>1+(i+1)*Q);
  let C=A.map(()=>[-1,1]); const S=support(A,C,Q);let any=0;
  for(let y=0;y<Q;y++){
   let found=[...S].every(x=>gcd(y-x,Q)>1);
   let block=Array.from({length:k+1},(_,i)=>y+k-2*i).every(x=>gcd(x,Q)>1);
   ok(found===block,"signed collapsed interval"); if(found)any++;sharp++;
  }
  ok(Boolean(any)===(k+1<J),"existence iff Jacobsthal"); 
  let M=2*Q;let U=support(A,C,M);
  for(let y=0;y<M;y++)if(mod(y-A.reduce((a,b)=>a+b,0),2)===1){
   ok([...U].every(x=>gcd(y-x,M)>1)===[...S].every(x=>gcd(y-x,Q)>1),"parity bridge");parity++;
  }
 }
}
console.log({cases,comparisons,lifting,sharp,parity});
