'use strict';
let splits=0, leaves=0, span=0;
let rng=91827; const rand=n=>{rng=(Math.imul(1664525,rng)+1013904223)>>>0;return rng%n;};
function assert(b){if(!b)throw Error('check failed');}
function total(x){return x.reduce((s,v)=>s+v,0);}
function runs(rs){return rs.reduce((z,r,i)=>z+(i===0||r!==rs[i-1]+1?1:0),0);}
function explore(A,P,level){
 const m=P.length;if(m<2||level===0){leaves++;return;}
 const q=rand(m+1);
 let Q=P.slice(0,q),S=P.slice(q),w=rand(Math.min(q,m-q,3)+1);
 for(let i=0;i<w;i++){
  const a=q-1-i,b=i;
  [Q[a],S[b]]=[S[b],Q[a]];
 }
 Q.sort((a,b)=>a-b);S.sort((a,b)=>a-b);
 const deficit=total(Q.map(j=>A[j]))-total(P.slice(0,q).map(j=>A[j]));
 const H=P.at(-1)-P[0]+1-m;
 for(const C of [Q,S]){
  if(C.length){
   const low=C[0], high=C.at(-1);
   assert(high-low+1-C.length<=H+2*deficit);
   const actual=A[high]-A[low]+1-C.length;
   const inheritedTrue=A[high]-A[low]-(high-low);
   assert(actual<=H+2*deficit+inheritedTrue);
   span+=actual;
  }
  assert(runs(C)<=runs(P)+2*deficit);
  explore(A,C,level-1);
 }
 assert(Q.length===q&&S.length===m-q);
 assert(total(Q)+total(S)===total(P));splits++;
}
for(let i=0;i<4000;i++){
 const n=3+rand(94),A=Array.from({length:n},(_,j)=>j+1).filter(()=>rand(11)>=2);
 if(A.length>1) explore(A,A.map((_,i)=>i),1+rand(5));
}
console.log({splits,leaves,span});
