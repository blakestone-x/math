// Node.js >=16. Exact five-gap census and one-point extension for six
// collinear anchors already realizing eight positive distances.
// Every scalar used in geometry and polynomial arithmetic is BigInt.

function ck(b,m){if(!b)throw Error(m);}
const intgcd=(a,b)=>b?intgcd(b,a%b):a<0n?-a:a;
const lc=(a,b)=>a/intgcd(a,b)*b;
function vPrimitive(A){let g=A.reduce((a,b)=>intgcd(a,b),0n);return g?A.map(x=>x/(A.find(Boolean)<0n?-g:g)):A;}
const FORMS=[];
for(let i=0;i<5;i++)for(let j=i+1;j<=5;j++)FORMS.push(Array.from({length:5},(_,t)=>BigInt(t>=i&&t<j)));
const NM=new Map();
for(let i=0;i<15;i++)for(let j=i+1;j<15;j++){let n=FORMS[i].map((x,t)=>x-FORMS[j][t]);if(!n.some(x=>x>0n)||!n.some(x=>x<0n))continue;n=vPrimitive(n);NM.set(n.join(),n);}
const N=[...NM.values()];
function* choose(k,i=0,A=[]){if(k===0){yield A;return;}for(let t=i;t<=N.length-k;t++)yield* choose(k-1,t+1,[...A,N[t]]);}
function rref(rows){
 const R=rows.map(r=>r.slice()),P=[];
 for(let c=0;c<5;c++){
  const k=P.length;
  const j=R.findIndex((x,i)=>i>=k&&x[c]);
  if(j<0)continue;
  [R[k],R[j]]=[R[j],R[k]];
  R[k]=vPrimitive(R[k]);P.push(c);
  for(let i=0;i<R.length;i++)if(i!==k&&R[i][c]){
   const q=R[i][c],p=R[k][c];
   R[i]=vPrimitive(R[i].map((x,t)=>x*p-R[k][t]*q));
  }
 }
 return {R:R.slice(0,P.length),P};
}
function param(R,P){
 const F=[0,1,2,3,4].filter(i=>!P.includes(i)), scale=R.reduce((a,r,j)=>lc(a,r[P[j]]),1n);
 let A=new Map(F.map((i,j)=>[i,F.map((_,k)=>j===k?scale:0n)]));
 for(let j=0;j<P.length;j++)A.set(P[j],F.map(i=>-R[j][i]*(scale/R[j][P[j]])));
 A=[0,1,2,3,4].map(i=>A.get(i));
 const divisor=A.flat().reduce((g,a)=>intgcd(g,a),0n);
 return A.map(r=>r.map(a=>a/divisor));
}
function lengths(A){
 let M=new Map();
 for(let f of FORMS){
  const len=A[0].map((_,i)=>f.reduce((x,y,j)=>x+y*A[j][i],0n));
  M.set(len.join(),len);
 }
 return [...M.values()];
}
function phase(A){
 if(A[0].length===1)return A.every(([x])=>x>0n)?[]:null;
 let low=[0n,1n],high=[1n,0n]; // [finite numerator, positive denominator], denom 0 is +infinity.
 for(let [a,b] of A){
  if(b===0n){if(a<=0n)return null;continue;}
  if(b>0n){if(-a*low[1]>b*low[0])low=[-a,b];}
  else if(high[1]===0n||a*high[1]<high[0]*(-b))high=[a,-b];
 }
 return high[1]===0n||high[0]*low[1]>low[0]*high[1]?[low,high]:null;
}
function census(rank){
 let subsets=0,indep=0,rows=new Set,p8=0;
 const cases=[];
 for(const S of choose(rank)){
  subsets++;
  const {R,P}=rref(S);
  if(P.length!==rank)continue;
  indep++;
  let key=R.map(r=>r.join()).join(";");
  if(rows.has(key))continue;
  rows.add(key);
  const A=param(R,P),W=lengths(A);
  if(W.length!==8)continue;
  p8++;
  const interval=phase(A);
  if(interval!==null)cases.push({A,W,interval});
 }
 return {rank,subsets,indep,rows:rows.size,p8,cases};
}
const Z=0n,O=1n;
const sq=x=>m(x,x);
const zero=x=>x.every(y=>y===Z);
const trim=a=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
const plus=(a,b,k=O)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,j)=>(a[j]??Z)+(b[j]??Z)*k));
const scale=(a,k)=>trim(a.map(x=>x*k));
function m(a,b){let c=Array(a.length+b.length-1).fill(Z);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c);}
const ig=(a,b)=>{if(a<Z)a=-a;if(b<Z)b=-b;while(b)[a,b]=[b,a%b];return a;};
function primitive(a){
 if(zero(a))return [Z];let g=a.reduce((u,v)=>ig(u,v),Z);if(a.at(-1)<Z)g=-g;
 return a.map(x=>x/g);
}
function gcd(a,b){
 a=primitive(a);b=primitive(b);
 while(!zero(b)){
   if(b.length===1)return [O];
   const B=b.at(-1);
   while(a.length>=b.length&&!zero(a)){
     const d=a.length-b.length,A=a.at(-1);
     a=primitive(scale(a,B).map((v,i)=>v-A*(b[i-d]??Z)));
   }
   [a,b]=[b,a];
 }
 return a;
}
function quot(a,b){
 a=primitive(a);b=primitive(b);
 const B=b.at(-1), q=Array(Math.max(1,a.length-b.length+1)).fill(Z);
 while(a.length>=b.length&&!zero(a)){
  const d=a.length-b.length,A=a.at(-1);
  for(let i=0;i<q.length;i++)q[i]*=B;
  q[d]+=A;
  a=trim(scale(a,B).map((v,i)=>v-A*(b[i-d]??Z)));
 }
 if(!zero(a))throw Error("nonexact division");
 return primitive(q);
}

function remove(a,f){
 let g;
 while(a.length>1&&(g=gcd(a,f)).length>1)a=quot(a,g);
 return a;
}
function allowPositive(a){
 if(zero(a))return a;
 // Drop Y=0 and use only the necessary Descartes-sign condition:
 // nonzero same-sign coefficients cannot vanish for Y>0.
 a=a.slice(a.findIndex(v=>v!==Z));
 return a.length>1&&!a.every(v=>v>=Z)?a:[O];
}

function analyze({A,W},rank){
 const S=[[Z]];
 for(const g of A)S.push(plus(S.at(-1),g));
 W=W.map(r=>sq(r));
 const D=scale(S.at(-1),2n), D2=sq(D), bad=[];
 for(let i=0;i<W.length;i++)for(let j=i+1;j<W.length;j++)bad.push(plus(W[i],W[j],-O));
 let tested=0,pruned=0,unit=0,generic=0,unresolved=0;
 const R=new Map,G=new Set,memo=new Map;
 function strip(g,H){
  const k=g.join();
  if(!memo.has(k)){
   let c=g;
   for(const b of bad)c=remove(c,b);
   memo.set(k,c);
  }
  return allowPositive(remove(memo.get(k),H));
 }
 for(const a of W)for(const b of W){
  tested++;
  const X=plus(sq(S.at(-1)),plus(a,b,-O)),H=plus(m(a,D2),sq(X),-O);
  if(H.every(h=>h<=0n)){pruned++;continue;}
  let U=[[Z]];
  for(let i=1;i<=4;i++){
   const w=plus(H,sq(plus(X,m(D,S[i]),-O))),V=new Map();
   for(const cur of U)for(const old of W){
    const f=primitive(plus(w,m(old,D2),-O));
    let g=gcd(cur,f);
    if(zero(g)){V.set("0",g);continue;}
    if(rank===3)g=strip(g,H);
    if(g.length>1)V.set(g.join(),g);
   }
   U=[...V.values()];
   if(!U.length)break;
  }
  if(!U.length){unit++;continue;}
  const key=[X,D,H].map(a=>a.join()).join(";");
  for(const g of U){
   if(zero(g)){generic++;G.add(key);continue;}
   unresolved++;
   const id=g.join();
   if(!R.has(id))R.set(id,{g,L:new Set()});
   R.get(id).L.add(key);
  }
 }
 let maxUpper=G.size;
 const rows=[...R.values()];
 function dfs(shared,i,L){
  maxUpper=Math.max(maxUpper,L.size);
  for(let j=i;j<rows.length;j++){
   const {g,L:M}=rows[j],p=shared?allowPositive(gcd(shared,g)):g;
   if(p.length>1)dfs(p,j+1,new Set([...L,...M]));
  }
 }
 dfs(null,0,G);
 return {tested,pruned,unit,generic,unresolved,genericProfiles:G.size,rows:rows.length,maxUpper};
}

const totals=[];
for(const rank of [3,4]){
 const R=census(rank);
 const summary={rank,subsets:R.subsets,independent:R.indep,spaces:R.rows,eight:R.p8,positive:R.cases.length,
                endpointAssignments:0,nonpositiveHeight:0,interiorEliminated:0,generic:0,residual:0,maxUpper:0};
 for(const C of R.cases){
  const a=analyze(C,rank);
  ck(a.maxUpper===0&&a.generic===0&&a.unresolved===0,"an off-line profile survived");
  summary.endpointAssignments+=a.tested;
  summary.nonpositiveHeight+=a.pruned;
  summary.interiorEliminated+=a.unit;
  summary.generic+=a.generic;
  summary.residual+=a.unresolved;
 }
 const row=Object.values(summary).join();
 ck(row===({
  3:"3,6545,6473,2147,232,15,960,345,615,0,0,0",
  4:"4,52360,48907,2604,514,44,2816,1392,1424,0,0,0"
 })[rank],"coverage counts changed: "+row);
 totals.push(summary);
}
ck(N.length===35,"wrong number of normals");
console.log(JSON.stringify({normals:N.length}));
for(const row of totals)console.log(JSON.stringify(row));
