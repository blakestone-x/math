// Exact integer matching factorization and weighted root counts.
// Node.js, no dependencies. Expected: 200 factorization cases (1343 coefficients)
// and 240 Sturm cases (2760 Sturm chain polynomials).
"use strict";
let seed=347;
const rng=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
function mul(P,Q){
 if(!P.length||!Q.length)return[];
 let R=Array(P.length+Q.length-1).fill(0n);
 P.forEach((v,i)=>Q.forEach((w,j)=>R[i+j]+=v*w));
 return R;
}
function match(E){
 let out=[0n];
 function sum(k,v){while(out.length<=k)out.push(0n);out[k]+=v}
 function f(i,S,k,p){
  if(i===E.length){sum(k,p);return;}
  f(i+1,S,k,p);
  let [u,v,c]=E[i],mask=(1<<u)|(1<<v);
  if(!(S&mask))f(i+1,S|mask,k+1,p*BigInt(c));
 }
 f(0,0,0,1n);return out;
}
let cases=0,sumV=0,sumE=0,coeff=0;
for(let z=0;z<200;z++){
 let n=2+rng(5),m=1+rng(7),E=[];
 for(let i=0;i<m;i++){let u=rng(n),v=rng(n-1);if(v>=u)v++;E.push([u,v,1+rng(4)])}
 let A=Array.from({length:n},()=>[0,1,3][rng(3)]),D=Array(n).fill(0),Q=[];
 E.forEach(([u,v,c])=>{D[u]++;D[v]++;Q.push([A[u],A[v]].filter(x=>x))});
 let R=[0n];
 function rec(i,mask,P){
  if(i===m){if(P.length>R.length)R.push(...Array(P.length-R.length).fill(0n));P.forEach((v,j)=>R[j]+=v);return;}
  let [u,v,c]=E[i],P0=P;
  for(let a of Q[i])P0=mul(P0,[1n,BigInt(a)]);
  rec(i+1,mask,P0);
  let edge=(1<<u)|(1<<v);
  if(!(mask&edge))rec(i+1,mask|edge,mul(P,[0n,BigInt(c)]));
 }
 rec(0,0,[1n]);
 let Ep=E.slice(),N=n;
 for(let i=0;i<n;i++)if(D[i]&&A[i])Ep.push([i,N++,A[i]]);
 let S=match(Ep);
 for(let i=0;i<n;i++)if(A[i])for(let j=1;j<D[i];j++)S=mul(S,[1n,BigInt(A[i])]);
 if(S.join()!=R.join())throw Error("factorization");
 cases++;sumV+=n;sumE+=m;coeff+=S.length;
}
console.log({cases,sumV,sumE,coeff});
function trim(P){while(P.length&&P.at(-1)===0n)P.pop();return P}
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a};
function prim(P){trim(P);let d=0n;for(let v of P)d=gcd(d,v);return d?P.map(v=>v/d):P}
function add(P,Q){let R=Array(Math.max(P.length,Q.length)).fill(0n);P.forEach((v,i)=>R[i]+=v);Q.forEach((v,i)=>R[i]+=v);return trim(R)}
const neg=P=>P.map(v=>-v),der=P=>P.slice(1).map((v,i)=>v*BigInt(i+1)),ev=(P,x)=>P.reduceRight((a,v)=>a*x+v,0n);
function rem(P,Q){
 let R=P.slice(),lc=Q.at(-1),A=lc<0n?-lc:lc,s=lc<0n?-1n:1n;
 while(R.length>=Q.length){
  let d=R.length-Q.length,c=R.at(-1);
  R=prim(add(R.map(v=>v*A),[...Array(d).fill(0n),...Q.map(v=>-s*c*v)]));
 }
 return R;
}
function divlin(P,a){
 let R=P.slice(),d=R.length-1,S=Array(d).fill(0n);
 for(let i=d;i>=1;i--){S[i-1]=R[i];R[i-1]+=a*R[i]}
 if(R[0]!==0n)throw Error("not divisible");
 return trim(S);
}
function variations(L,x){
 let vals=L.map(P=>x===null?P.at(-1):ev(P,x)).filter(v=>v!==0n);
 return vals.slice(1).filter((v,i)=>(v<0n)!==(vals[i]<0n)).length;
}
let checks=0,terms=0;
for(let B=1;B<=4;B++)for(let gap=1;gap<=5;gap++){
 let a=BigInt(B+gap),b=BigInt(B),D0=[-(a+1n),1n],
 D1=mul([-a,1n],add(mul([-a,1n],[-b,1n]),[0n,-2n]));
 for(let n=1,nP=D1,pP=D0;n<=12;n++){
  let P=nP.slice(),h=0;
  while(ev(P,a)===0n){P=divlin(P,a);h++}
  if(h!==Math.ceil(n/2))throw Error("multiplicity");
  let st=[prim(P.slice()),prim(der(P))];
  while(st.at(-1).length){let r=neg(rem(st.at(-2),st.at(-1)));if(!r.length)break;st.push(r)}
  let v0=variations(st,0n),vb=variations(st,b),va=variations(st,a),vi=variations(st,null);
  if(v0-vb!==n%2||vb-va!==0||va-vi!==Math.floor(n/2)+1)throw Error("Sturm interval mismatch");
  checks++;terms+=st.length;
  let next=mul([-a,1n],add(mul([-b,1n],nP),mul([0n,0n,-1n],pP)));pP=nP;nP=next;
 }
}
console.log({checks,terms});
