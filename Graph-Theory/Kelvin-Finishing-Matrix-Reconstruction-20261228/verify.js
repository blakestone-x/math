// Exact finishing-matrix cut-row reconstruction regression fixtures.
// Run: node verify.js   (Node 18+; no dependencies or input files.)
"use strict";
const F=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denominator");
 if(b<0n){a=-a;b=-b}let x=a<0n?-a:a,y=b;while(y){let r=x%y;x=y;y=r}return [a/x,b/x]};
const z=F(0),o=F(1),add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),
 sub=(a,b)=>F(a[0]*b[1]-b[0]*a[1],a[1]*b[1]),
 mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]),
 cmp=(a,b)=>{let v=a[0]*b[1]-b[0]*a[1];return v<0n?-1:v>0n?1:0},
 sum=a=>a.reduce(add,z),assert=(b,msg)=>{if(!b)throw Error(msg)};
const ix=n=>Array.from({length:n},(_,i)=>i);
const mat=(r,c,f)=>ix(r).map(i=>ix(c).map(j=>f(i,j)));
const eye=n=>mat(n,n,(i,j)=>i===j?o:z);
const pick=(A,R,C)=>R.map(i=>C.map(j=>A[i][j]));
const prod=(A,B)=>mat(A.length,B[0].length,(i,j)=>sum(ix(B.length).map(k=>mul(A[i][k],B[k][j]))));
const diff=(A,B)=>mat(A.length,A[0].length,(i,j)=>sub(A[i][j],B[i][j]));
// Gauss-Jordan: solve A X = B (B can have several right-hand columns).
function solve(A,B){
 const n=A.length,m=B[0].length,C=A.map((r,i)=>r.concat(B[i]));
 for(let k=0;k<n;k++){
  let p=k;while(p<n&&C[p][k][0]===0n)p++;assert(p<n,"singular system");
  [C[k],C[p]]=[C[p],C[k]];const d=C[k][k];C[k]=C[k].map(x=>div(x,d));
  for(let i=0;i<n;i++)if(i!==k){const a=C[i][k];if(a[0])C[i]=C[i].map((x,j)=>sub(x,mul(a,C[k][j])))}
 }
 return C.map(r=>r.slice(n,n+m));
}
const inv=A=>solve(A,eye(A.length));
function weighted(n,edges){
 const w=mat(n,n,()=>0n);
 edges.forEach(([u,v],i)=>{
  assert(u!==v&&w[u][v]===0n&&w[v][u]===0n,"invalid edge");
  w[u][v]=BigInt(2+(5*i+3*u)%11);
  w[v][u]=BigInt(1+(7*i+2*v)%13);
 });
 return w.map(r=>{const t=r.reduce((a,b)=>a+b,0n);return r.map(a=>F(a,t))});
}
function connected(K,removed){
 const V=ix(K.length).filter(i=>!removed.includes(i)); if(V.length<2)return true;
 const seen=new Set([V[0]]),todo=[V[0]];
 while(todo.length){let i=todo.pop();for(let j of V)if(K[i][j][0]>0n&&!seen.has(j)){seen.add(j);todo.push(j)}}
 return seen.size===V.length;
}
// Independent forward-event recursion, solved backwards in visited-set size.
// For fixed final target y, a state is (visited subset S excluding y, current x in S).
// Success is precisely first entering y with S=V minus y. Revisits use the same mask.
function finishing(K){
 const n=K.length,V=ix(n),P=mat(n,n,()=>z);let systems=0;
 for(let y of V){
  const full=((1<<n)-1)^(1<<y),dp=new Map();
  for(let s=full;s>=1;s--)if((s&~full)===0){
   const U=V.filter(i=>s&(1<<i)), A=diff(eye(U.length),pick(K,U,U));
   const b=U.map(x=>[sum(V.filter(j=>!(s&(1<<j))).map(j=>
     j===y?(s===full?K[x][j]:z):mul(K[x][j],dp.get(s|(1<<j))[j])))]);
   const sol=solve(A,b),row=Array(n).fill(z);
   U.forEach((u,k)=>row[u]=sol[k][0]);dp.set(s,row);systems++;
  }
  for(let x of V)if(x!==y)P[x][y]=dp.get(1<<x)[x];
 }
 return {P,systems};
}
// Reconstruction uses P alone (K is not an argument).
function reconstruct(P){
 const V=ix(P.length),B=V.filter(y=>V.some(x=>P[x][y][0]!==0n)),
 I=V.filter(x=>!B.includes(x)), H=prod(pick(P,V,B),inv(pick(P,B,B)));
 if(!I.length)return {B,I,H,rows:[]};
 const h=I.map(x=>I.map(y=>{
  let ratios=ix(B.length).filter(j=>cmp(H[y][j],z)>0).map(j=>div(H[x][j],H[y][j]));
  assert(ratios.length,"no positive boundary exit");return ratios.reduce((a,b)=>cmp(a,b)<0?a:b);
 }));
 const A=inv(h), Q=mat(I.length,I.length,(i,j)=>sub(i===j?o:z,div(A[i][j],A[i][i]))),
 R=prod(diff(eye(I.length),Q),pick(H,I,ix(B.length)));
 const rows=I.map((_,i)=>V.map(y=>I.includes(y)?Q[i][I.indexOf(y)]:R[i][B.indexOf(y)]));
 return {B,I,H,rows,h};
}
function verify(name,n,edges,expectedCuts){
 const K=weighted(n,edges), {P,systems}=finishing(K), V=ix(n),res=reconstruct(P);
 const I=V.filter(x=>!connected(K,[x]));
 assert(String(I)===String(expectedCuts),"fixture cuts");assert(String(I)===String(res.I),"cut classification");
 assert(P.every((r,i)=>cmp(sum(r),o)===0&&r.every(x=>cmp(x,z)>=0)&&cmp(r[i],z)===0),"probabilities");
 const M=diff(P,prod(K,P));let signs=0;
 for(let x of V)for(let y of V)if(x!==y){const pos=!I.includes(x)&&!I.includes(y)&&connected(K,[x,y]);
  assert(cmp(M[x][y],z)===(pos?1:0),"pair support");signs++;}
 assert(I.every(x=>M[x].every(v=>cmp(v,z)===0)),"cut harmonic rows");
 // Independent boundary-hitting solution, not constructed from P.
 const Q0=pick(K,I,I),R0=pick(K,I,res.B);
 const H0=solve(diff(eye(I.length),Q0),R0);
 assert(I.every((x,i)=>H0[i].every((v,j)=>cmp(v,res.H[x][j])===0)),"boundary hitting");
 assert(I.every((x,i)=>V.every(y=>cmp(K[x][y],res.rows[i][y])===0)),"cut transition reconstruction");
 let zeros=0;for(let i of ix(I.length))for(let j of ix(I.length))if(res.h[i][j][0]===0n)zeros++;
 console.log(name+": n="+n+" cuts="+I.join(",")+" systems="+systems+" pair_signs="+signs+
  " recovered_entries="+(n*I.length)+" zero_cut_hitting="+zeros+" PASS");
 return {systems,entries:n*I.length,signs};
}
const cases=[
 ["star",5,[[0,1],[0,2],[0,3],[0,4]],[0]],
 ["cycle-separated-cuts",6,[[0,1],[1,2],[2,3],[3,0],[0,4],[2,5]],[0,2]],
 ["two-triangles-multicut-chain",7,[[0,1],[1,2],[2,0],[2,3],[3,4],[4,5],[5,6],[6,4]],[2,3,4]]
];
const results=cases.map(args=>verify(...args));
console.log("TOTAL fixtures="+results.length+" systems="+results.reduce((a,b)=>a+b.systems,0)+
 " pair_signs="+results.reduce((a,b)=>a+b.signs,0)+" recovered_entries="+results.reduce((a,b)=>a+b.entries,0)+" PASS");
