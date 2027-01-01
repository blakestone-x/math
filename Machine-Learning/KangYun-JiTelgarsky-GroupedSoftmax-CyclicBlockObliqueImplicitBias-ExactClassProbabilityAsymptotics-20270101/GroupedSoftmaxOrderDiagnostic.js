'use strict';
// node GroupedSoftmaxOrderDiagnostic.js
const assert=(x,m)=>{if(!x)throw Error(m)};
const a=[1,1,-1,-1,0,0];
const V=[[1,1,0,0,-1,-1],[0,0,1,1,-1,-1],[1,0,-1,0,0,0],[1,0,0,0,-1,0],[0,-2,0,2,0,0],[0,0,0,2,0,-2]];
const dot=(u,v)=>u.reduce((s,x,i)=>s+x*v[i],0);
function cert(z,den,lam,rev){
 const b=z.map((n,i)=>2*n+a[i]*z.reduce((s,x,j)=>s+((rev?j>i:j<i)?a[j]*x:0),0));
 const g=z.map((n,i)=>2*lam.reduce((s,l,j)=>s+l*V[j][i],0));
 const diff=b.map((x,i)=>x-g[i]);
 const marg=V.map(v=>dot(v,z));
 assert(dot(a,z)===0,'K plane');
 assert(diff.every((x,i)=>x===a[i]*diff[0]),'projected stationary equality');
 assert(marg.every(x=>x>=den)&&lam.every((l,i)=>l>=0&&(!l||marg[i]===den)),'KKT complementarity');
 return {z,den,lam,projectedResidualNumerators:diff,marginNumerators:marg,margins:marg.map(x=>x/den),total:lam.reduce((a,b)=>a+b,0)/den};
}
const forwardCert=cert([12,-6,-4,10,-5,-5],16,[5,0,12,0,0,0],false);
const reverseCert=cert([34,-14,-18,38,-18,-14],52,[14,0,37,4,0,0],true);
const data=[{z:[1,1],y:0},{z:[1,1],y:1},{z:[1,0],y:0},{z:[0,2],y:1}];
function run(ord,N=100000){let x=Array(6).fill(0),out=[];
 function probs(z){
  let logits=[0,1,2].map(c=>x[2*c]*z[0]+x[2*c+1]*z[1]),M=Math.max(...logits),p=logits.map(t=>Math.exp(t-M)),sum=p.reduce((a,b)=>a+b,0);
  return {logits,p:p.map(v=>v/sum)};
 }
 for(let k=1;k<=N;k++){
  for(const a of ord){let c=Math.floor(a/2),j=a%2,grad=0;for(const {z,y} of data){let {p}=probs(z);grad+=z[j]*((c===y?1:0)-p[c]);}x[a]+=grad;}
  if(k===1000||k===10000||k===100000){let q=[],mar=[],risk=0;for(let i=0;i<data.length;i++){let {z,y}=data[i],{p,logits}=probs(z);risk-=Math.log(p[y]);for(let c=0;c<3;c++)if(c!==y&&!(i<2&&c<2)){q.push(k*p[c]);mar.push(logits[y]-logits[c]);}}out.push({k,q,mar,risk:k*(risk-2*Math.log(2))});}
 }return out;
}
const forward=run([0,1,2,3,4,5]),reverse=run([5,4,3,2,1,0]);
assert(Math.abs(forward[2].risk-forwardCert.total)<.03&&Math.abs(reverse[2].risk-reverseCert.total)<.03,'finite risk diagnostic');
console.log(JSON.stringify({forwardCert,reverseCert,forward,reverse,note:"Exact integer KKT certificates establish the exponents. Floating iterations are slow-converging diagnostics, not proof."},null,2));
