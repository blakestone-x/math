// Exact finite checks for the binary joint-partition construction.
'use strict';
function assert(x, label) { if (!x) throw new Error(label); }
function tuples(t,k){ let z=[[]]; for(let i=0;i<t;i++) z=z.flatMap(a=>Array.from({length:k},(_,l)=>[...a,l])); return z; }
function check(t,k){
 const b=Math.ceil(Math.log2(k)), grid=tuples(t,k), F=[], families=[];
 for(let i=0;i<t;i++){
  const f=Array.from({length:k},(_,l)=>grid.map(a=>Number(a[i]===l)));
  families.push(f); F.push(...f);
 }
 const bit=(l,p)=>(l>>p)&1;
 let marginalChecks=0;
 for(let i=0;i<t;i++)for(let j=i+1;j<t;j++)for(let p=0;p<b;p++)for(let q=0;q<b;q++){
  const g=Array.from({length:4},(_,h)=>grid.map(a=>Number(bit(a[i],p)===(h>>1)&&bit(a[j],q)===(h&1))));
  F.push(...g); families.push(g);
  for(let a=0;a<grid.length;a++){
   for(let e=0;e<2;e++){
    assert(g[2*e][a]+g[2*e+1][a]===Number(bit(grid[a][i],p)===e),"left marginal");
    assert(g[e][a]+g[2+e][a]===Number(bit(grid[a][j],q)===e),"right marginal");
    marginalChecks+=2;
   }
  }
 }
 for(const f of families)for(let a=0;a<grid.length;a++)assert(f.reduce((x,y)=>x+y[a],0)===1,"partition");
 const N=t*k+4*t*(t-1)/2*b*b;
 assert(F.length===N,"order");
 // Distinct nonbase tuples of size at most 2. Each basis column's
 // pairwise coordinates are the incidence of subtuples of its support.
 const basis=grid.filter(a=>a.filter(l=>l!==k-1).length<=2).sort((a,b)=>a.filter(l=>l!==k-1).length-b.filter(l=>l!==k-1).length);
 const m=1+t*(k-1)+t*(t-1)/2*(k-1)**2;
 assert(basis.length===m,"basis cardinality");
 for(let j=0;j<m;j++)for(let i=j;i<m;i++){
   const contained=basis[i].every((v,h)=>v===k-1||basis[j][h]===v);
   assert(contained===(i===j),"triangular unit coefficient");
 }
 return {t,k,N,m,marginalChecks};
}
const out=[[2,2],[2,5],[3,3],[3,5],[4,4],[5,3]].map(([t,k])=>check(t,k));
let checked=0;
for(let n=2**12;n<=2**25;n*=2){
 const L=Math.ceil(Math.log2(n)),t=Math.floor((n/(L*L))**(1/3)),H=2*t*t*L*L;
 const k=Math.floor((n-H)/t);
 if(t<2||k<2)continue;
 const b=Math.ceil(Math.log2(k)),N=t*k+4*t*(t-1)/2*b*b;
 assert(N<=n,"padding bound");checked++;
}
console.log(JSON.stringify({status:"PASS",cases:out,paddingChecks:checked}));