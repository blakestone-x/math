"use strict";
// Companion to verify_five_anchor_palettes.js. Rational polynomial calculations only.
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);// Low-to-high integer coefficient arrays; [] is the zero polynomial.
const safe=x=>{
  if(!Number.isSafeInteger(x))throw Error('integer overflow');
  return x
},safeMul=(x,y)=>safe(x*y),safeAdd=(x,y)=>safe(x+y);
const pnorm=a=>{
  if(!a.every(Number.isSafeInteger))throw Error("polynomial overflow");
  while(a.length&&a.at(-1)===0)a.pop();
  return a
},mul=(a,b)=>{
  let c=Array(a.length+b.length).fill(0);
  a.forEach((x,i)=>b.forEach((y,j)=>c[i+j]=safeAdd(c[i+j],safeMul(x,y))));
  return pnorm(c)
},sca=(a,n)=>pnorm(a.map(x=>x*n)),add=(a,b)=>pnorm(Array.from({
  length:Math.max(a.length,b.length)
},(_,i)=>(a[i]||0)+(b[i]||0))),sub=(a,b)=>add(a,sca(b,-1)),sq=a=>mul(a,a),eqp=(a,b)=>a.join(",")===b.join(",");
function nprim(a){
  let a0=pnorm(a);
  if(!a0.length)return [];
  let q=a0.reduce(gcd,0)*(a0.at(-1)>0?1:-1);
  return a0.map(y=>y/q)
}
function divs(k){
  let o=[];
  for(let i=1;i*i<=k;i++)if(k%i===0){
    o.push(i);
    if(i*i!==k)o.push(k/i)
  }
  return o
}
let cache=new Map();
// Rational-root factorization suffices because the collision polynomials have degree at most three.
function fac(f){
  f=nprim(f);
  if(f.length<=1)return [];
  if(f.length>4)throw Error('degree exceeded three');
  let k=f.join();
  if(cache.has(k))return cache.get(k);
  let R;
  if(f[0]===0){
    R=[[0,1],...fac(f.slice(1))];
  }else if(f.length===2){
    R=[f]
  }else{
    outer:for(let v of divs(f.at(-1)))for(let a of divs(Math.abs(f[0])))for(let u of [a,-a]){
      if(gcd(u,v)!==1)continue;
      let k=0;
      for(let i=0;i<f.length;i++)k=safeAdd(k,safeMul(safeMul(f[i],u**i),v**(f.length-1-i)));
      if(k)continue;
      let rem=[...f],quot=[];
      for(let j=f.length-1;j>=1;j--){
        let z=rem[j]/v;
        if(!Number.isInteger(z))throw Error("inexact division");
        quot[j-1]=z;
        rem[j-1]+=u*z;
      }
      if(rem[0])throw Error("rem");
      R=[[-u,v],...fac(quot)];
      break outer;
    }
    if(!R)R=[f]
  }
  cache.set(k,R);
  return R
}
function divisible(P,Q){
  P=pnorm(P);
  while(P.length>=Q.length){
    let d=P.length-Q.length;
    P=nprim(sub(sca(P,Q.at(-1)),[...Array(d).fill(0),...sca(Q,P.at(-1))]));
  }
  return !P.length
}
// Treat the free positive gap coordinates as (t,1). All comparisons below are polynomial identities.
function specs(){let A=[[],[1],[2],[3],[0,1]], genericCount=0;let dm=new Map();
  for(let i=0;i<5;i++)for(let j=0;j<i;j++){
    let v=sq(sub(A[i],A[j]));
    dm.set(v.join(","),v)
  }
  let S=[...dm.values()],u=8-S.length,byQ=new Map(),lineDeg=new Map();
  for(let i=0;i<S.length;i++)for(let j=0;j<i;j++)for(let F of fac(sub(S[i],S[j])))if(F.length===2)lineDeg.set(F.join(),F);
  for(let i=0;i<5;i++)for(let j=i+1;j<5;j++){
    if(u===0&&(i!==0||j!==1))continue;
    let a=A[i],b=A[j],D=sca(sub(b,a),2);
    for(let r of S)for(let s of S){
      let N=add(sub(r,s),sub(sq(b),sq(a))),H=sub(mul(r,sq(D)),sq(sub(N,mul(D,a))));
      if(!H.length){genericCount++;continue;}
      let Avals=A.map(c=>add(mul(D,r),mul(sub(c,a),sub(mul(add(c,a),D),sca(N,2))))),old=S.map(x=>mul(x,D)),extra=[...new Map(Avals.filter(t=>!old.some(w=>eqp(w,t))).map(p=>[p.join(),p])).values()].slice(0,u+1);
      if(extra.length<=u)throw Error('unexpected generic off-line point');
      let qs=new Map();
      for(let k=0;k<extra.length;k++)for(let P of [...old,...extra.slice(0,k)])for(let Q of fac(sub(extra[k],P)))qs.set(Q.join(),Q);
      for(let [key,Q] of qs){
        if(lineDeg.has(key)||divisible(D,Q)||divisible(H,Q))continue;
        
        
        let E=[];
        for(let P of Avals){
          if(old.some(w=>divisible(sub(w,P),Q))||E.some(w=>divisible(sub(w,P),Q)))continue;
          E.push(P);
          if(E.length>u)break;
        }
        if(E.length>u)continue;
        let list=byQ.get(key)||[];
        let same=list.find(v=>divisible(sub(mul(N,v.D),mul(v.N,D)),Q)&&divisible(sub(mul(H,sq(v.D)),mul(v.H,sq(D))),Q));
        if(!same)list.push({
          N,D,H,E,weight:divisible(H,Q)?1:2
        });
        byQ.set(key,list);
      }
    }
  }
  let rmax=0,high=[];
  for(let [key,list] of byQ){
    let Q=key.split(",").map(Number),groups=[];
    if(!u)groups=[list];
    else{
      let F=list.filter(v=>!v.E.length);
      groups=[F,...list.filter(x=>x.E.length).map(v=>[...F,...list.filter(x=>x.E.length&&divisible(sub(mul(x.E[0],v.D),mul(v.E[0],x.D)),Q))])]
    }
    let total=5+Math.max(...groups.map(g=>g.reduce((a,b)=>a+b.weight,0)));
    rmax=Math.max(rmax,total);
    if(total>=15)high.push([key,total]);
  }
  return {rmax,high,ns:byQ.size,lineDeg:[...lineDeg.keys()],genericCount};}
const r=specs();if(r.rmax!==7||r.ns!==76||r.lineDeg.length!==13)throw Error("certificate mismatch");
const norm=a=>{const d=a.reduce(gcd,0);return a.map(x=>x/d)};
const canonical=a=>[a.join(),a.map(x=>a.at(-1)-x).reverse().join()].sort()[0];
let actual=new Set();
for(let key of r.lineDeg){
 let [a,b]=key.split(",").map(Number),v=[0,b,2*b,3*b,-a].sort((x,y)=>x-y);
 if(new Set(v).size<5)continue;
 actual.add(canonical(norm(v.map(x=>x-v[0]))));
}
const expected=[[0,1,2,3,4],[0,3,4,5,6],[0,2,3,4,5],[0,1,2,4,6],[0,2,3,4,6]];
if(actual.size!==expected.length||!expected.every(A=>actual.has(canonical(A))))throw Error("exceptional rays");
console.log("AP4 + fifth point t: 13 line coincidences, 5 distinct rational patterns up to reflection.");
console.log("Off these coincidences: no generic off-line point; 76 remaining factors, upper bound 7 with exactly five anchors on the line.");
