// Standalone deterministic finite diagnostic, not a simulation of the asymptotic tail.
const assert = require('node:assert/strict');
let seed=918273;
function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296;}
function cyclic(n){return Array.from({length:n},(_,u)=>Array.from({length:n},(_,v)=>u!==v&&(((v-u+n)%n)<=((n-1)/2))?1:0))}
function scores(A){return A.map(r=>r.reduce((s,v)=>s+v,0))}
function flip(A,u,v){A[u][v]^=1;A[v][u]^=1}
function repair(A,target){
 const n=A.length,d=scores(A),E=Math.max(1,...d.map((v,i)=>Math.abs(v-target[i]))),load=Array(n).fill(0),end=Array(n).fill(0),inc=Array(n).fill(0);let ops=0,maxpath=0;
 assert.equal(target.reduce((s,v)=>s+v,0),n*(n-1)/2);
 while(true){
  const a=d.findIndex((v,i)=>v>target[i]),b=d.findIndex((v,i)=>v<target[i]);
  if(a<0){assert.equal(b,-1);break}
  assert(b>=0);
  const parent=Array(n).fill(-1),q=[a];parent[a]=a;
  for(let qi=0;qi<q.length&&parent[b]<0;qi++)for(let v=0;v<n;v++){
   const u=q[qi];
   if(A[u][v]&&parent[v]<0&&(v===b||load[v]<1000*E)){parent[v]=u;q.push(v)}
  }
  assert(parent[b]>=0);
  const P=[b];while(P.at(-1)!==a)P.push(parent[P.at(-1)]);P.reverse();
  assert(P.length-1<=20);maxpath=Math.max(maxpath,P.length-1);
  for(let i=0;i+1<P.length;i++){
   const u=P[i],v=P[i+1];assert(A[u][v]);flip(A,u,v);inc[u]++;inc[v]++;ops++;
  }
  for(let i=1;i+1<P.length;i++)load[P[i]]++;
  end[a]++;end[b]++;d[a]--;d[b]++;
  assert.deepEqual(scores(A),d);
  assert(d.every((v,i)=>Math.abs(v-target[i])<=E));
 }
 assert.deepEqual(scores(A),target);assert(ops<=10*n*E);
 assert(load.every(v=>v<=1000*E));assert(end.every(v=>v<=E));assert(inc.every(v=>v<=2001*E));
 return [E,ops,maxpath,Math.max(...inc)];
}
let count=0,largest=0;
for(const n of [13,21,31,51,101]){
 for(let rep=0;rep<30;rep++){
  const S=cyclic(n),U=(n-1)/2;
  // Perturb a feasible target as well as the input; use only tests with a dense score interval.
  for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(rnd()<0.02)flip(S,u,v);
  const target=scores(S);assert(target.every(x=>x>=0&&x<n));
  const Q=S.map(x=>[...x]);
  for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(rnd()<(0.01+0.04*rep/29))flip(Q,u,v);
  const R=repair(Q,target);count++;largest=Math.max(largest,R[2]);
 }
}
// Exact rational common-neighbor expectation inequality for small integer parameters:
// p=P/Q, C_X<=U, n-U<=U+1. Test the algebraic second-to-third step in (11).
let inequalities=0;
for(let n=3;n<=40;n++)for(let k=Math.ceil(n/3);k<=(n-1)/2;k++){
 const U=n-1-k;
 for(let t=2;t<=n;t++)for(let P=1;P<=4;P++){
  const Q=20n,p=BigInt(P),q=Q-p,u=BigInt(U),nn=BigInt(n),tt=BigInt(t);
  const lhs=u*q**tt+(nn-u)*p*q**(tt-1n);
  const rhs=u*Q*q**(tt-1n)+p*Q**(tt-1n);
  assert(lhs<=rhs);inequalities++;
 }
}
console.log('PASS degree routing cases='+count+' max path='+largest+'; exact common-neighborhood rational inequalities='+inequalities);
