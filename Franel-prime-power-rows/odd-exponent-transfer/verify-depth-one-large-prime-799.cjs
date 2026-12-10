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
  const r=((e-m)%(p-1)+(p-1))%(p-1),j=r%2;
  const phases=blockLog.map(x=>pow(rho,r*x,l));
  const expected=m===1&&phases.every((x,i)=>x===(i%2&&j?l-1:1));
  const value=phases.reduce((z,w,i)=>(z+w*(Q[j][i]-R[j][i]))%l,0);
  if(expected)assert.equal(value,0);
  return [expected,value===0];
 });
}
let profiles=0,branches=0,standard=0,extra=[],firstPass=0;
for(let a=2;a<=16;a++)for(const p of [7,11,13,17,19,23,29,31,43,61,97,127]){
 if(p<=a)continue;profiles++;
 const aux=[];
 for(let j=1;aux.length<12;j++){const l=j*(p-1)+1;if(l!==p&&prime(l))aux.push(l);}
 for(let m=1;m<=8;m++){
  const z=aux.slice(0,6).map(l=>branchResidues(a,p,1,p,l,m));
  let remain=[];
  for(let e=0;e<p-1;e++){
   assert(z.every(row=>row[e][0]===z[0][e][0]));branches++;
   if(z[0][e][0])standard++;else if(z.every(row=>row[e][1]))remain.push(e);
  }
  firstPass+=remain.length;
  for(const l of aux.slice(6)){
   if(!remain.length)break;
   const zz=branchResidues(a,p,1,p,l,m);
   remain=remain.filter(e=>zz[e][1]);
  }
  for(const e of remain)extra.push([a,p,m,e]);
 }
}
console.log(JSON.stringify({profiles,branches,standard,firstPass,extra}));
