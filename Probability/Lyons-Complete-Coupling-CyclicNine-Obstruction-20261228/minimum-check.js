// Exact complete Fourier-DPP coupling certificate for n=1,...,8.
// Integer polynomials modulo cyclotomic polynomials; no floating arithmetic.
"use strict";
const assert = (x,m) => {if(!x) throw Error(m)};
const cases = {
  1:{d:1,phi:[-1,1],r:[[0]],w:[[1]]},
  2:{d:1,phi:[1,1],r:[[0,1]],w:[[1]]},
  3:{d:1,phi:[1,1,1],r:[[0,1,2]],w:[[1]]},
  4:{d:1,phi:[1,0,1],r:[[0,1,3,2]],w:[[1]]},
  5:{d:5,phi:[1,1,1,1,1],r:[[0,1,2,3,4],[0,2,4,1,3]],w:[[3,0,1,1],[2,0,-1,-1]]},
  6:{d:8,phi:[1,-1,1],r:[[0,1,4,5,2,3],[0,1,5,3,4,2],[0,2,4,1,5,3]],w:[[2],[1],[5]]},
  7:{d:1,phi:[1,1,1,1,1,1,1],r:[[0,1,2,3,6,5,4],[0,1,4,6,2,5,3],[0,2,5,1,3,6,4]],w:[[2,0,0,1,1],[-3,0,1,-2,-2,1],[2,0,-1,1,1,-1]]},
  8:{d:4,phi:[1,0,0,0,1],r:[[0,1,2,6,7,4,5,3],[0,1,3,7,5,2,6,4],[0,1,3,7,5,6,2,4],[0,2,5,7,3,1,6,4]],w:[[3,-2,0,2],[-4,4,0,-4],[3,-2,0,2],[2]]}
};
function gcd(a,b){return b?gcd(b,a%b):a}
function lcm(a,b){return a/gcd(a,b)*b}
function perm(a){if(!a.length)return [[]];let s=[];for(let i=0;i<a.length;i++)for(let q of perm(a.filter((_,j)=>j!==i)))s.push([a[i],...q]);return s}
function mod(x,n){return ((x%n)+n)%n}
function orbit(p,n){
 let O=new Map();
 for(let a=0;a<n;a++)if(gcd(a,n)===1)for(let b of [a,mod(-a,n)])for(let t=0;t<n;t++)for(let s=0;s<n;s++){
  let q=p.map((_,i)=>mod(b*p[mod(a*i+t,n)]+s,n));O.set(q.join(","),q)
 }
 return [...O.values()]
}
function reduce(P,phi){
 P=P.slice();let d=phi.length-1;
 while(P.length>d){let i=P.length-1,c=P[i];for(let j=0;j<d;j++)P[i-d+j]-=c*phi[j];P.pop()}
 return P
}
function determinantNorm(J,X,n,perms){
 let A=Array(n).fill(0);
 for(let q of perms){
  let e=0,sgn=1;
  for(let j=0;j<J.length;j++){
   e+=J[q[j]]*X[j];
   for(let i=0;i<j;i++)if(q[i]>q[j])sgn=-sgn
  }
  A[mod(e,n)]+=sgn;
 }
 let B=Array(n).fill(0);
 for(let i=0;i<n;i++)for(let j=0;j<n;j++) B[mod(i-j,n)]+=A[i]*A[j];
 return B
}
function check(n,c){
 let O=c.r.map(p=>orbit(p,n)),L=O.reduce((a,q)=>lcm(a,c.d*q.length),1),count=0;
 let sum=Array(n).fill(0);sum[0]=-c.d;
 for(let w of c.w)w.forEach((x,i)=>sum[i]+=x);
 assert(reduce(sum,c.phi).every(x=>x===0),"weights sum");
 for(let k=0;k<=Math.floor(n/2);k++){
  let sets=[];
  for(let mask=0;mask<(1<<n);mask++){
   let J=Array.from({length:n},(_,j)=>j).filter(j=>(mask>>j)&1);
   if(J.length===k)sets.push(J)
  }
  let perms=perm(Array.from({length:k},(_,i)=>i));
  for(let J of sets){
   let buckets=O.map(Q=>{
    let N=new Map();
    for(let p of Q){let mask=J.reduce((a,j)=>a|(1<<p[j]),0);N.set(mask,(N.get(mask)||0)+1)}
    return N
   });
   for(let X of sets){
    let mask=X.reduce((a,j)=>a|(1<<j),0),A=Array(n).fill(0);
    for(let i=0;i<O.length;i++){
     let m=(buckets[i].get(mask)||0)*L/(c.d*O[i].length);
     assert(Number.isSafeInteger(m),"integral m");
     c.w[i].forEach((x,j)=>A[j]+=m*x)
    }
    let B=determinantNorm(J,X,n,perms);
    A=A.map((x,i)=>x*n**k-B[i]*L);
    assert(A.every(Number.isSafeInteger),"safe integer");
    assert(reduce(A,c.phi).every(x=>x===0),"minor mismatch n="+n+" J="+J+" X="+X);
    count++
   }
  }
 }
 return {n,orbitSizes:O.map(Q=>Q.length),count,L}
}
const reports=Object.entries(cases).map(([n,c])=>check(+n,c));
if(typeof console!=="undefined")console.log(reports);
