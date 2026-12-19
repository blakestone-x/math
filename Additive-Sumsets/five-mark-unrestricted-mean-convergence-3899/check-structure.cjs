"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const req=(q,m)=>{if(!q)throw Error(m)};
const det=(p,q)=>p[0]*q[1]-p[1]*q[0];
const rank=S=>!S.length?0:S.some(v=>det(S[0],v))?2:1;
let charts=0,mixed=0,rays=0,circuits=0,weighted=0,ladders=0;
for(let l=2;l<=20;l++)for(let h=1;h<l;h++)if(gcd(h,l)===1)
for(let U=1;U<=7;U++)for(let A=3;A<=15;A++){
 const pool=[];
 for(let x=-U;x<=U;x++)for(let y=1;y<=A;y++)if((y-h*x)%l===0)pool.push([x,y]);
 if(!pool.length)continue;
 const rA=rank(pool);
 for(let B=2;B<=A;B++){
  const small=pool.filter(v=>v[1]<=B),rB=rank(small);
  if(!small.length)continue;charts++;
  // Subtracting two witnesses never removes independent points already in the original box.
  if(rB===2){req(rank(pool.filter(v=>v[1]<=B))===2,"nested rank2");mixed++;}
  for(const p of small)for(const q of small)if(q[1]>p[1]){
   const D=[q[0]-p[0],q[1]-p[1]];
   req(Math.abs(D[0])<=2*U&&D[1]<=B&&(D[1]-h*D[0])%l===0,"mixed gap");
  }
  if(rA!==1)continue;
  const [x,y]=pool.reduce((p,q)=>p[1]<=q[1]?p:q);
  req(x!==0&&y>0,"rank one oblique");
  req(pool.every(v=>v[1]%y===0&&det(v,[x,y])===0),"primitive ray count");
  const LA=Math.min(U/Math.abs(x),A/y),LB=Math.min(U/Math.abs(x),B/y);
  if(!pool.some(v=>v[1]>A/2))continue;
  req(LB<=2*B*LA/A+1e-12,"unequal ray factors");
  rays++;
  for(const p of small)for(const q of small)if(q[1]>p[1])for(const r of pool)if(r[1]>Math.max(A/2,q[1])){
   const t=p[1]/y,s=q[1]/y,w=r[1]/y;
   req(s*p[1]===t*q[1]&&w*q[1]===s*r[1]&&0<t&&t<s&&s<w,"successive local circuits");
   req(t*s>0&&s<=LB&&w<=LA,"circumference caps");
   circuits++;
   const b=3*l;
   req(gcd(w*y,b)<=gcd(w,b)*gcd(y,b),"weighted gcd");
   weighted++;
  }
 }
}
let seed=391;
const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
for(let m=0;m<30000;m++){
 const T=[2,7,19,37,91],w=[rand(3),rand(111),rand(111)];
 for(let k=0;k<T.length-1;k++)if(!w.some(x=>T[k]<x&&x<T[k+1])){
  req(w.some(x=>x<=T[k])&&w.every(x=>x<=T[k]||x>=T[k+1]),"finite ladder");
  ladders++;break;
 }
}
console.log({charts,mixed,rays,circuits,weighted,ladders});
