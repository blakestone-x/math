// Exact finite diagnostics: fixed-surface single-line socle pairing.
"use strict";
const rows=[];
for(const p of [2,3,5,7,11,13,17,19,23]){
 const mod=v=>((v%p)+p)%p;
 const pow=(a,n)=>{let b=1;while(n--)b=mod(a*b);return b};
 const inv=a=>{if(!mod(a))throw Error("zero");return pow(a,p-2)};
 const assert=(c,t)=>{if(!c)throw Error("p="+p+" "+t)};
 const mono=(i,j,c=1)=>mod(c)?{[i+","+j]:mod(c)}:{};
 const add=(...a)=>{let r={};for(const S of a)for(const[k,v]of Object.entries(S))r[k]=mod((r[k]??0)+v);return Object.fromEntries(Object.entries(r).filter(([,v])=>v))};
 const scale=(a,c)=>add(Object.fromEntries(Object.entries(a).map(([k,v])=>[k,mod(v*c)])));
 const mul=(a,b)=>{let r={};for(const [k,v]of Object.entries(a))for(const[l,w]of Object.entries(b)){let[i,j]=k.split(",").map(Number),[h,t]=l.split(",").map(Number),nm=(i+h)+","+(j+t);r[nm]=mod((r[nm]??0)+v*w)}return add(r)};
 const product=a=>a.reduce((x,b)=>mul(x,b),mono(0,0));
 const binom=(a,n)=>product(Array(n).fill(a));
 const eq=(a,b,t)=>assert(Object.keys(add(a,scale(b,-1))).length===0,t);
 const inMQ=(a,D)=>Object.keys(a).every(k=>{let[i,j]=k.split(",").map(Number);return Math.max(i,j)>=D&&i+j>D});
 const comp=(f,D)=>{let [k,c]=Object.entries(f).find(([k])=>Math.max(...k.split(",").map(Number))<D);let[i,j]=k.split(",").map(Number);return mono(D-1-i,D-1-j,inv(c));};
 let D=p;while(D<7)D*=p;let count=0;
 let cases=[];
 for(let a=0;a<p;a++){const B=add(mono(1,0),mono(0,1,-a));cases.push([D,binom(B,3),binom(B,D-3),add(mono(D,0),mono(0,D,-pow(a,D)))]);}
 cases.push([D,mono(0,3),mono(0,D-3),mono(0,D)]);
 if(p>=11){let e=p-1,bs=Array(e).fill(0).map((_,i)=>add(mono(1,0),mono(0,1,-(i+1))));cases.push([e,product(bs.slice(0,3)),product(bs.slice(3)),add(mono(e,0),mono(0,e,-1))]);}
 for(const [n,U,V,L] of cases){
   let G=mono(n-1,n-1),P=comp(V,n),T=comp(U,n);
   eq(mul(U,V),L,"binary factor");count++;
   assert(inMQ(add(mul(P,V),scale(G,-1)),n),"PV mod mQ");count++;
   assert(inMQ(add(mul(U,T),scale(G,-1)),n),"UT mod mQ");count++;
   assert(inMQ(mul(P,T),n),"PT vanishes");count++;
   for(let b0=0;b0<p;b0++){
     let Z=add(V,scale(T,b0));
     assert(inMQ(add(mul(U,Z),scale(L,-1),scale(G,-b0)),n),"tangent base");count++;
     assert(inMQ(add(mul(P,Z),scale(G,-1)),n),"tangent column");count++;
   }
 }
 // Exhaust scalar rank and dimensions, at all D up to 17.
 for(let n=7;n<=17;n++)for(let r=1;r<n;r++)for(let s=1;s<=n-r;s++)for(let d=0;d<=Math.min(r,s);d++){
  let I=Array(r).fill(0).map((_,i)=>i),J=Array(d).fill(0).map((_,i)=>i).concat(Array(s-d).fill(0).map((_,i)=>r+i));
  let U=I.map(i=>mono(i,n-1-i)),V=J.map(j=>mono(n-1-j,j)),G=mono(n-1,n-1);
  assert(new Set(I).size===r&&new Set(J).size===s&&I.filter(i=>J.includes(i)).length===d,"rank indices");count++;
  for(let i=0;i<r;i++)for(let j=0;j<s;j++){let a=mul(U[i],V[j]);if(I[i]===J[j])eq(a,G,"matched G");else assert(inMQ(a,n),"unmatched in mQ");count++;}
 }
 rows.push({p,checks:count});
}
let total=rows.reduce((a,b)=>a+b.checks,0);console.log(JSON.stringify({rows,total}));