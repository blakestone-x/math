"use strict";
const ok=(x,m)=>{if(!x)throw Error(m)},mod=(x,q)=>(x%q+q)%q;
function prime(q){if(q<2)return false;for(let p=2;p*p<=q;p++)if(q%p===0)return false;return true}
function seq(P,Q,n,q){let U=[0,1],V=[2%q,P%q];for(let i=2;i<=n;i++){U.push(mod(P*U[i-1]-Q*U[i-2],q));V.push(mod(P*V[i-1]-Q*V[i-2],q));}return [U,V]}
function period(P,Q,q,A,B){let x=A%q,y=B%q,n=0,s=[];do{s.push(x);[x,y]=[y,mod(P*y-Q*x,q)];n++;ok(n<=q*q,"period bound")}while(x!==A%q||y!==B%q);return s}
let systems=0,pairs=0,hits=0,zeroRanks=0,fibers=0;
for(let Q of [-1,1])for(let P=Q===-1?1:3;P<=8;P++)for(let q=3;q<=101;q++)if(prime(q)&&mod(P*P-4*Q,q)!==0){
 let [U,V]=seq(P,Q,240,q);systems++;
 for(let s of [U,V])for(let n=1;n<=60;n++)for(let m=1;m<n;m++)if((n-m)%2===0){pairs++;if(s[n]===s[m]){ok(U[2*(n-m)]*U[2*(n+m)]%q===0,"Binet factor modular "+[P,Q,q,n,m]);hits++}}
 let A=period(P,Q,q,0,1),B=period(P,Q,q,2,P);
 for(let s of [A,B])for(let parity=0;parity<2;parity++){
  let T=s.length;s.length%2===1&&(T*=2);
  let count=new Array(q).fill(0);for(let n=parity;n<T;n+=2)count[s[n%s.length]]++;
  for(let c of count){ok(c<=2,"two fibers same index parity "+[P,Q,q,s.length,parity,c]);fibers++}
 }
 let pi=A.length,rank=1;while(A[2*rank%pi]!==0)rank++;
 for(let k=1;k<=2*pi;k++){ok((A[2*k%pi]===0)===(k%rank===0),"even index rank zero");zeroRanks++}
}
let orderChecks=0,laurentSystems=0,laurentFibers=0,largeRow=0;
for(let Q of [-1,1])for(let P=Q===-1?1:3;P<=8;P++)for(let q=3;q<=101;q++)if(prime(q)&&mod(P*P-4*Q,q)!==0){
 // choose a root of characteristic polynomial in F_q if split,
 // otherwise use alpha in F_q[x]/(x²-P x+Q).
 let root=-1;for(let x=0;x<q;x++)if(mod(x*x-P*x+Q,q)===0){root=x;break}
 let lam=0;
 if(root>=0){let x=1;do{x=x*root%q;lam++;ok(lam<=q-1,"split order")}while(x!==1)}
 else{let x=1,y=0;do{[x,y]=[mod(-Q*y,q),mod(x+P*y,q)];lam++;ok(lam<=2*(q+1),"nonsplit order")}while(x!==1||y!==0)}
 ok(lam<=2*(q+1),"uniform order");
 orderChecks++;
 let E=lam%2?2*lam:lam, [U,V]=seq(P,Q,E+1,q);
 // polynomials U,V, U+2V, U²+V, U³+UV, (U+V)^4; use crude
 // exponents in [-d,d], hence root-count bound 2d when nonconstant.
 let Fs=[[(u,v)=>u,1],[(u,v)=>v,1],[(u,v)=>u+2*v,1],[(u,v)=>u*u+v,2],[(u,v)=>u**3+u*v,3],[(u,v)=>(u+v)**4,4]];
 for(let [f,d] of Fs)for(let par=0;par<2;par++){
  let C=new Array(q).fill(0);for(let n=par;n<E;n+=2)C[mod(f(U[n],V[n]),q)]++;
  // Explicitly exclude constant Laurent reductions; finite check can
  // also see constant function on small cyclic groups where its degree
  // already dominates period. If one nonzero value only, skip.
  if(C.filter(v=>v>0).length>1){for(let z of C){ok(z<=2*d,"Laurent fiber "+[P,Q,q,lam,par,d,z]);laurentFibers++}laurentSystems++}
 }
 // For every tested nonzero same-parity fiber, absolute integer count
 // through L is bounded by 2*d*(floor(L/lam)+1), checked for all residues.
 for(let L of [10,50,100,301]){
  let [u,v]=seq(P,Q,L,q);for(let par=0;par<2;par++){
   let C=new Array(q).fill(0);for(let n=par;n<L;n+=2)C[u[n]]++;
   for(let z of C){ok(z<=2*(Math.floor(L/lam)+1),"row count");largeRow++}
  }
 }
}
console.log({systems,pairs,hits,zeroRanks,fibers,orderChecks,laurentSystems,laurentFibers,largeRow})
