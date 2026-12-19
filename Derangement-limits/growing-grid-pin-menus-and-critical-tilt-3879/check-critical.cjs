"use strict";
function* words(k,n,C=[]){ if(!n){yield C.slice();return;} for(let a=0;a<k;a++){C.push(a);yield* words(k,n-1,C);C.pop();} }
function assert(q,msg){if(!q)throw Error(msg)}
let shapes=0,coefficients=0,bordered=0;
for(const [k,maxL] of [[2,8],[3,6],[4,5]])for(let ell=1;ell<=maxL;ell++)for(const C of words(k,ell)){
  const D=Array(ell+1).fill(0n); D[ell]=1n;
  let borders=0;
  for(let b=1;b<=ell;b++)if(C.slice(0,b).every((a,i)=>a===C[ell-b+i])){
    D[ell-b]++;D[ell-b+1]-=BigInt(k);borders++;
  }
  if(borders>1)bordered++;
  let state=Array(ell).fill(0n);state[0]=1n;
  let P=[0n];
  for(let t=1;t<=40;t++){
    let next=Array(ell).fill(0n),done=0n;
    for(let s=0;s<ell;s++)for(let a=0;a<k;a++){
      const X=[...C.slice(0,s),a];
      let u=Math.min(ell,X.length);
      while(u>0&&!C.slice(0,u).every((v,i)=>v===X[X.length-u+i]))u--;
      if(u===ell)done+=state[s];else next[u]+=state[s];
    }
    P.push(done);state=next;
    let coeff=0n;for(let j=0;j<=Math.min(ell,t);j++)coeff+=D[j]*P[t-j];
    assert(coeff===(t===ell?1n:0n),JSON.stringify({C,t}));
    coefficients++;
  }
  shapes++;
}
console.log({shapes,bordered,coefficients});
