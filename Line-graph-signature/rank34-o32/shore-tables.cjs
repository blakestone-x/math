"use strict";
const assert=require("node:assert/strict");
const min={2:14,3:13,4:12,5:11};
const f=(o,d,s,q=0)=>o+(3*s+d)/2+q-1;
const ce=a=>Math.ceil(5*a/19);
const n=x=>(x.o+x.s)/2, m=x=>(2*x.o+x.s-x.d)/2-x.q;
function shores(o,d,s,q){
 if(o<(min[d]||6)||((o-d)&1)||s<0||s>o||((o-s)&1)||(3*o-d)/2<o)return;
 return {o,d,s,q,a:f(o,d,s,q)};
}
function rows(O,D,S,Q,C,r,tree){
 const out=[];
 for(let d=2;d<=D-2;d++) for(let o=6;o<=O-6;o++) for(let s=0;s<=S;s++) for(let q=0;q<=Q;q++){
  const a=shores(o,d,s,q), b=shores(O-o,D-d,S-s,Q-q);
  if(!a||!b)continue;
  for(const [c0,c1] of r(a,b)){
   const A=a.a-3*c0,B=b.a-3*c1;
   if(ce(A)+ce(B)+tree<C)out.push([a,b,c0,c1,A,B]);
  }
 }
 return out;
}
const stock=(a,b)=>[[0,0]], qBoth=(a,b)=>[[2*a.q,2*b.q]], qOne=(a,b)=>[[a.q,b.q]], one=()=>[[1,0]];
const canon=(xs,choose)=>[...new Set(xs.map(choose).map(x=>x.join(",")))].sort();
const short=x=>[x.o,x.d,x.s], low=(a,b,A,B)=>A<B?a:b;
const out={
 d1t0:canon(rows(30,4,16,1,14,qBoth,0),([a,b])=>a.q?[a.o,a.s]:[b.o,b.s]),
 d1t1TwoF:canon(rows(26,10,16,0,15,stock,0),([a,b,, ,A,B])=>[...short(low(a,b,A,B)),Math.min(A,B)]),
 d1t1TwoFSingle:canon([...[{o:1,d:3,s:1},{o:2,d:4,s:0}].flatMap(t=>rows(26-t.o,10-t.d,16-t.s,0,15,stock,1).map(v=>[t,...v]))],([t,a,b,,,A,B])=>[t.o,...short(low(a,b,A,B)),Math.min(A,B)]),
 d1t1Pointer:canon(rows(29,7,17,0,15,one,0),([a,b,, ,A,B])=>[a.a,n(a)-1,m(a)-1,n(b),m(b),A,B]),
 d3t2:canon(rows(30,6,16,1,15,qOne,0),([a,b,, ,A,B])=>{const l=low(a,b,A,B);return [...short(l),l.q,Math.min(A,B)];}),
 d3t3:canon(rows(29,9,17,0,16,stock,0),([a,b,, ,A,B])=>short(low(a,b,A,B))),
 d3t3Single:canon([{o:1,d:3,s:1},{o:2,d:4,s:0}].flatMap(t=>rows(29-t.o,9-t.d,17-t.s,0,16,stock,1).map(v=>[t,...v])),([t,a,b,,,A,B])=>[t.o,...short(low(a,b,A,B)),Math.min(A,B)])
};
console.log(JSON.stringify(out,null,2));
