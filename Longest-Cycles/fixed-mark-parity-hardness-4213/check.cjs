'use strict';
const check=b=>{if(!b)throw Error('guard')};
function reduce(F,n){
 const Z=[],V=[],E=[],D=[],C=[];
 const v=z=>{const i=V.length;Z.push(z);V.push([]);return i};
 const edge=(a,b)=>{const i=E.length;E.push([a,b]);V[a].push(i);V[b].push(i);return i};
 const cl=F.map(c=>{const a=v(1),b=v(0);D[a]=D[b]=1;return c.map(()=>edge(a,b))});
 for(let w=1;w<=n;w++){
  const occ=[];F.forEach((c,j)=>c.forEach((x,k)=>{if(Math.abs(x)===w)occ.push([x,cl[j][k]])}));
  const m=Math.max(4,2*Math.ceil(occ.length/2)),p=Array.from({length:m},(_,i)=>v(i%2));
  const X=p.map((x,i)=>edge(x,p[(i+1)%m])),sig=X.map((_,i)=>+(i<occ.length&&occ[i][0]>0));
  p.forEach((x,i)=>D[x]=sig[i]^sig[(i+m-1)%m]);occ.forEach(([,a],i)=>C.push([a,X[i]]));
 }
 const n0=V.length,m0=E.length,abstract=V.map((x,i)=>[x.slice(),D[i]]);
 const B=E.map(([a])=>Z[a]?1:0);
 for(let i=0;i<n0;i++){
  const old=Z[i]?0:(1^(V[i].length%2));
  if(old!==D[i]){
   const t=v(Z[i]);for(let j=0;j<(Z[i]?3:2);j++){edge(i,t);B.push(1)}
  }
 }
 const forbidden=new Set(C.flat()), id=i=>-1-i;
 const T=[...C.map(x=>x.map(id)),...V.map((_,i)=>[i]),...E.map((_,i)=>i).filter(i=>!forbidden.has(i)).map(i=>[id(i)])];
 const H=[];
 for(let i=0;i<=T.length;i++){
   const a=v(0),b=v(0),L=[];for(let j=0;j<4;j++){L.push(id(edge(a,b)));B.push(1)}H.push([a,b,L]);
 }
 const P=T.flatMap((x,i)=>[H[i][2][0],...x]);P.push(H.at(-1)[2][0]);
 for(let i=0;i<H.length;i++){const [a,b]=H[i],f=H[(i+1)%H.length][2];P.push(f[1],a,f[2],b,f[3])}
 check(P.length===E.length+V.length&&new Set(P).size===P.length);
 const C2=[];
 const zz=x=>Z[E[x][0]]&&Z[E[x][1]];
 for(let j=1;j<P.length;j++){
  let a=P[j-1],b=P[j];check(a<0||b<0);
  if(a>=0||b>=0){
    if(b>=0)[a,b]=[b,a];const i=id(b);check(!E[i].includes(a));check(i>=m0&&!zz(i));
  }else{
    const i=id(a),k=id(b);
    if(i<m0&&k<m0)C2.push([i,k]);
    if(zz(i))check(k>=m0&&!zz(k));
    if(zz(k))check(i>=m0&&!zz(i));
  }
 }
 check(JSON.stringify(C)===JSON.stringify(C2));
 check(V.every(x=>x.length>=2&&x.length<=6));
 // Eliminate freely oriented edges directly in the realized core.
 const par=V.map((_,i)=>i);
 const get=i=>{while(par[i]!==i)i=par[i];return i};
 E.slice(m0).forEach(([a,b])=>par[get(a)]=get(b));
 const residual=new Map();
 V.forEach((es,i)=>{
   const r=get(i),x=residual.get(r)||[[],0];
   x[0].push(...es.filter(e=>e<m0));
   x[1]^= (1^Z[i])^es.reduce((acc,e)=>acc^+(E[e][B[e]]===i),0);residual.set(r,x);
 });
 const realized=[...residual.values()];
 return {abstract,realized,C,m0,vertices:P.length};
}
function solve(Q,C,n){
 function rec(x){
   for(;;){
    let changed=false;
    const put=(i,v)=>x[i]>=0?x[i]===v:(x[i]=v,changed=true,true);
    for(const [a,b] of C){if(x[a]===1&&!put(b,0)||x[b]===1&&!put(a,0))return false;}
    for(const [es,b] of Q){
     let p=b,k=-1,c=0;for(const i of es)if(x[i]<0){k=i;c++}else p^=x[i];
     if(c===0&&p||c===1&&!put(k,p))return false;
    }
    if(!changed)break;
   }
   const i=x.indexOf(-1);if(i<0)return true;
   for(const b of [0,1]){const y=x.slice();y[i]=b;if(rec(y))return true}return false;
 }
 return rec(Array(n).fill(-1));
}
function sat(F,n){for(let a=0;a<1<<n;a++)if(F.every(c=>c.some(l=>Boolean(a>>(Math.abs(l)-1)&1)===(l>0))))return true;return false}
let s=51531;const rng=n=>((s=Math.imul(s,1664525)+1013904223|0)>>>8)%n;
let Y=0,N=0,W=0;
function trial(F,n){const t=reduce(F,n),p=sat(F,n);check(solve(t.abstract,t.C,t.m0)===p);check(solve(t.realized,t.C,t.m0)===p);if(p)Y++;else N++;W+=t.vertices;}
for(let mask=0;mask<256;mask++){
 const F=Array.from({length:8},(_,i)=>i).filter(i=>mask>>i&1).map(i=>[1,2,3].map((x,j)=>i>>j&1?x:-x));trial(F,3);
}
for(let i=0;i<240;i++){
 const n=3+rng(5),F=[];
 for(let j=0,m=1+rng(26);j<m;j++){
  const U=Array.from({length:n},(_,k)=>k+1),c=[];
  for(let k=0;k<3;k++){const [v]=U.splice(rng(U.length),1);c.push(rng(2)?v:-v);}
  F.push(c);
 }
 trial(F,n);
}
console.log({satisfiable:Y,unsatisfiable:N,pathVertices:W});
