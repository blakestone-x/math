// Exact finite checker: Byrne-Dawid directed structural Markov restricted support.
"use strict";
const n=4,N=1<<n,edges=[];
function check(x,m){if(!x)throw Error(m);}
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
function t(P,subset=N-1){
  const out=Array(N).fill(0);out[0]=1;
  for(let v=0;v<n;v++)if(subset>>v&1){
    let a=P[v]&subset;out[a|1<<v]++;out[a]--;
  } return out;
}
function key(P,subset=N-1){return t(P,subset).join(",");}
function acyclic(P){
  let S=0;for(let k=0;k<n;k++)for(let i=0;i<n;i++)
    if(!(S>>i&1)&&!(P[i]&~S))S|=1<<i;
  return S===N-1;
}
function ancestral(P,A){return !P.some((p,i)=>(A>>i&1)&&(p&~A));}
function remainder(P,A){return P.map((p,i)=>A>>i&1?A&((1<<i)-1):p);}
const classes=new Map();let ndags=0;
for(let z=0;z<3**edges.length;z++){
  let y=z,P=Array(n).fill(0);
  for(const [i,j] of edges){const q=y%3;y=Math.floor(y/3);
    if(q===1)P[j]|=1<<i;if(q===2)P[i]|=1<<j;}
  if(!acyclic(P))continue;ndags++;
  const k=key(P);
  if(!classes.has(k))classes.set(k,{P:[],ev:new Map()});
  const c=classes.get(k);c.P.push(P);
  for(let A=0;A<N;A++){
    if(!ancestral(P,A))continue;
    const Q=remainder(P,A);check(acyclic(Q),"cyclic remainder");
    const a=key(P,A),b=key(Q);
    if(c.ev.has(A))check(c.ev.get(A).join(";")===a+";"+b,"remainder invariance");
    c.ev.set(A,[a,b]);
  }
}
check(ndags===543,"DAG count");check(classes.size===185,"MEC count");
const P=[[6,0,0,0],[6,0,0,1],[0,13,0,0],[0,13,0,1]];
const F=P.map(p=>classes.get(key(p))),w=[1,2,1,1];
check(new Set(F).size===4,"distinct four classes");
check(F.map(c=>c.P.length).join(",")==="1,1,1,2","class multiplicities");
const table=[];
for(let A=0;A<N;A++){
  const I=F.map((c,i)=>c.ev.has(A)?i:-1).filter(i=>i>=0);
  const aa=new Set(I.map(i=>F[i].ev.get(A)[0]));
  const bb=new Set(I.map(i=>F[i].ev.get(A)[1]));
  const pairs=new Set(I.map(i=>F[i].ev.get(A).join(";")));
  check(pairs.size===I.length,"injective pair");
  check(pairs.size===aa.size*bb.size,"non-Cartesian event");
  check(!I.length||Math.min(aa.size,bb.size)===1,"nontrivial array");
  table.push([I.length,aa.size,bb.size]);
}
const expected=[[4,1,4],[2,1,2],[2,1,2],[0,0,0],[4,1,4],[2,1,2],[2,1,2],[2,1,2],[3,1,3],[2,2,1],[1,1,1],[0,0,0],[3,1,3],[2,2,1],[1,1,1],[4,4,1]];
check(JSON.stringify(table)===JSON.stringify(expected),"table");
const T=P.map(p=>t(p));
for(let k=0;k<N;k++)check(T[1][k]-T[0][k]===T[3][k]-T[2][k],"parallelogram");
const c=(row,S)=>row.reduce((sum,v,i)=>sum+((i&S)===S?v:0),0);
check(T.map(r=>c(r,0)).join(",")==="1,1,1,1","constant");
check(T.map(r=>c(r,9)).join(",")==="0,1,0,1","edge03");
check(T.map(r=>c(r,6)).join(",")==="0,0,1,1","edge12");
check(w[1]*w[2]!==w[0]*w[3],"weights must violate product");
console.log(JSON.stringify({DAGs:ndags,classes:classes.size,multiplicities:F.map(c=>c.P.length),table,product:[w[1]*w[2],w[0]*w[3]],pass:true}));