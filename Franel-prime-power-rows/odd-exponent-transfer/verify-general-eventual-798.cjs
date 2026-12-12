"use strict";
const assert=require("node:assert/strict");
const prime=n=>{if(n<2)return false;for(let j=2;j*j<=n;j++)if(n%j===0)return false;return true;};
const pow=(x,m,p)=>{let z=1;for(;m;m>>=1,x=x*x%p)if(m&1)z=z*x%p;return z;};
function logs(p){
 for(let g=2;g<p;g++){
  const seq=new Map();let x=1;
  do{seq.set(x,seq.size);x=x*g%p;}while(x!==1);
  if(seq.size===p-1)return {g,seq};
 }
 throw Error("no generator");
}
function branchResidues(a,p,U,P,l,m){
 const rho=pow(logs(l).g,(l-1)/(p-1),l), log=logs(p).seq;
 const blockLog=[];let B=1;
 for(let i=0;i<a;i++){blockLog.push(log.get(B%p));B=B*(a-1-i)/(i+1);}
 const f=[1];for(let j=1;j<l;j++)f.push(f[j-1]*j%l);
 const inv=f.map(x=>pow(x,l-2,l));
 function lucas(n,k){
  let z=1;
  while(n){const a=n%l,b=k%l;if(b>a)return 0;z=z*f[a]%l*inv[b]%l*inv[a-b]%l;n=Math.floor(n/l);k=Math.floor(k/l);}
  return z;
 }
 function blocks(T){
  const F=Array.from({length:2},()=>Array(a).fill(0)),N=a*T-1,norm=pow(pow(2,N*m,l),l-2,l);
  for(let j=0;j<=N;j++){
   const i=Math.floor(j/T),v=pow(lucas(N,j),m,l),k=j%T;
   F[0][i]=(F[0][i]+v)%l;
   F[1][i]=(F[1][i]+(k%2?-v:v))%l;
  }
  return F.map(z=>z.map(x=>x*norm%l));
 }
 const Q=blocks(P),R=blocks(U);
 return Array.from({length:p-1},(_,e)=>{
  const r=(e+3*(p-1)-m)%(p-1),j=r%2;
  const phases=blockLog.map(x=>pow(rho,r*x,l));
  const expected=phases.every((x,i)=>x===(i%2&&j?l-1:1));
  const value=phases.reduce((z,w,i)=>(z+w*(Q[j][i]-R[j][i]))%l,0);
  return value===0;
 });
}
let cases=0,unexcluded=[];
for(let a=2;a<=12;a++)for(const p of [7,11,13,17,19,23,29,31]){
 if(p<=a)continue;
 const aux=[];
 for(let j=1;aux.length<6;j++){const l=j*(p-1)+1;if(l!==p&&prime(l))aux.push(l);}
 for(let U=p;U<=400;U*=p)for(let m=2;m<=6;m++){
  const z=aux.map(l=>branchResidues(a,p,U,p*U,l,m));
  for(let e=0;e<p-1;e++){
   cases++;
   if(z.every(row=>row[e]))unexcluded.push([a,p,U,m,e]);
  }
 }
}
const after=unexcluded.filter(([a,p,U,m,e])=>{
 const aux=[];
 for(let j=1;aux.length<12;j++){const l=j*(p-1)+1;if(l!==p&&prime(l))aux.push(l);}
 return aux.slice(6).every(l=>branchResidues(a,p,U,p*U,l,m)[e]);
});
console.log(JSON.stringify({cases,firstPassUnexcluded:unexcluded.length,after}));
