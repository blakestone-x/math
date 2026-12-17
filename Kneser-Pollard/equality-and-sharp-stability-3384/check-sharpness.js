// Run with Node. Diagnostic only; the witness proof is in theorem.md.
function check(h,m,u,l,e,variant){
 const q=m+2,t=m*h+u,N=h*q;
 const A=[],B=[],out=new Set(Array.from({length:l},(_,j)=>(j+variant)%h));
 const del=new Set(Array.from({length:e},(_,j)=>h+((j+3*variant)%h)));
 for(let j=0;j<N;j++){
  if(j>=h||out.has(j))A.push(j);
  if(j>=h&&!del.has(j))B.push(j);
 }
 const r=Array(N).fill(0);
 for(const a of A)for(const b of B)r[((a/h|0)+(b/h|0))%q*h+(a+b)%h]++;
 if(A.length<t||B.length<t||r.some((x,j)=>(x>=t)!==(j<h)))throw Error("top level");
 const D=t*(A.length+B.length-t)-r.reduce((s,x)=>s+Math.min(t,x),0);
 if(D!==(u-l)*(h-e-u))throw Error("refined product");
}
let n=0;
for(let h=2;h<=15;h++) for(let m=0;m<=5;m++)for(let u=1;u<h;u++)
 for(let l=0;l<u;l++)for(let e=0;e<h-u;e++){
  for(let k=0;k<2;k++)check(h,m,u,l,e,k);
  n+=2;
 }
globalThis.console?.log(JSON.stringify({passed:n}));
n;