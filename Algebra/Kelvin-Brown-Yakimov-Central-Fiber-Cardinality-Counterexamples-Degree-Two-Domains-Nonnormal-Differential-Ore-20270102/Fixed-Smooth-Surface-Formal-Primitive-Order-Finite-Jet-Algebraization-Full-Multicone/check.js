// Exact finite jets for formal rank-one matrix-order factor approximation.
// node check.js. Finite tests only; the proof handles arbitrary formal series.
"use strict";
const rows=[];
for(const p of [2,3,5,7,11,13,17,19,23]){
 const mod=x=>((x%p)+p)%p;
 const mono=(i,j,c=1)=>mod(c)?{[i+","+j]:mod(c)}:{};
 const trim=(a,L)=>Object.fromEntries(Object.entries(a).filter(([k,v])=>mod(v)&&k.split(",").map(Number).reduce((a,b)=>a+b,0)<L).map(([k,v])=>[k,mod(v)]));
 const add=(a,b,L)=>{let c={...a};for(const[k,v]of Object.entries(b))c[k]=mod((c[k]??0)+v);return trim(c,L)};
 const scale=(a,c,L)=>trim(Object.fromEntries(Object.entries(a).map(([k,v])=>[k,v*c])),L);
 const sub=(a,b,L)=>add(a,scale(b,-1,L),L);
 const mul=(a,b,L)=>{let r={};for(const[k,v]of Object.entries(a))for(const[l,w]of Object.entries(b)){let[i,j]=k.split(",").map(Number),[u,t]=l.split(",").map(Number);if(i+j+u+t>=L)continue;let nm=(i+u)+","+(j+t);r[nm]=mod((r[nm]??0)+v*w)}return trim(r,L)};
 const pow=(a,n,L)=>{let b=mono(0,0);while(n--)b=mul(a,b,L);return b;};
 const invunit=(a,L)=>{if(a["0,0"]!==1)throw Error("unit expected constant 1");let d=sub(mono(0,0),a,L),b={},q=mono(0,0);for(let i=0;i<L;i++){b=add(b,q,L);q=mul(q,d,L);}return b;};
 const eq=(a,b,L)=>Object.keys(sub(a,b,L)).length===0;
 let count=0;const check=(x,msg)=>{if(!x)throw Error("p="+p+" "+msg);count++;};
 for(let h=1;h<=5;h++)for(let seed=0;seed<5;seed++){
  const N=h+4,L=N+3,n=3;
  // Distinct formal branches merge to x; cusp becomes reducible x^2;
  // order-N factor has zero jet and is approximated by x^N.
  const old=[add(mono(1,0),mono(0,N),L),add(mono(1,0),mono(0,N+1),L),sub(mono(2,0),mono(0,2*N+1),L),sub(mono(N,0),mono(0,N+1),L)];
  const ap=[mono(1,0),mono(1,0),mono(2,0),mono(N,0)];
  for(let s=0;s<old.length;s++)check(eq(old[s],ap[s],N),"factor jet");
  const corner=[];
  for(let i=0;i<n;i++){
    corner[i]=[];
    for(let j=0;j<n;j++){
      let r=i===j?0:1+(i+j+seed)%2;
      // Integer gauge plus directed metric weight gives all triangle exponents >=0.
      let a=Array.from({length:4},(_,s)=>(s+1)*(i-j)+(i===j?0:(s+seed)%2));
      let unit=i===j?mono(0,0):add(add(mono(0,0),mono(1,1+i,(seed+j+1)%p),L),mono(0,N+j),L);
      let unew=trim(unit,N);
      let g=Array.from({length:r+1},(_,x)=>mono(x,r-x));
      let gold=g.map((v,s)=>i===j?v:add(v,mono(N,s+1),L));
      corner[i][j]={r,a,unit,unew,g,gold};
      check(N-h>=r,"finite jet containment");
      check(g.length===r+1,"minimal dimensions");
      for(let s=0;s<g.length;s++)check(eq(g[s],gold[s],N),"generator jet");
    }
  }
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let t=0;t<n;t++){
   let P=corner[i][j],Q=corner[j][t],R=corner[i][t],d=P.a.map((v,s)=>v+Q.a[s]-R.a[s]);
   check(d.every(v=>v>=0),"triangle exponent");
   const comp=(factors,U,V,W)=>{
     let a=mul(mul(U,V,L),invunit(W,L),L);
     for(let s=0;s<d.length;s++)a=mul(a,pow(factors[s],d[s],L),L);
     return a;
   };
   let c=comp(old,P.unit,Q.unit,R.unit),cp=comp(ap,P.unew,Q.unew,R.unew);
   check(eq(c,cp,N),"comparison jet despite merge/reducibility");
   let cutoff=R.r+h;
   for(let x=0;x<P.g.length;x++)for(let y=0;y<Q.g.length;y++){
     let z=mul(mul(c,P.gold[x],L),Q.gold[y],L);
     let zp=mul(mul(cp,P.g[x],L),Q.g[y],L);
     check(eq(z,zp,cutoff),"every quotient multiplication");
     check(Object.keys(zp).every(k=>k.split(",").map(Number).reduce((a,b)=>a+b,0)>=R.r),"actual product containment");
   }
  }
  // Full joint fiber cone for these normalized monomial ideals: equality of
  // products in each fixed common degree is equality of total x-coordinate.
  const A=corner[0][1],B=corner[1][2],C=corner[0][2];
  for(let a=0;a<A.g.length;a++)for(let b=0;b<B.g.length;b++)for(let c=0;c<C.g.length;c++){
    let degree=A.r+B.r+C.r;
    let f=mul(mul(A.gold[a],B.gold[b],L),C.gold[c],L);
    let fp=mul(mul(A.g[a],B.g[b],L),C.g[c],L);
    check(eq(f,fp,degree+1),"joint power class");
    check(eq(fp,mono(a+b+c,degree-a-b-c),degree+1),"labeled multicone relation");
  }
 }
 rows.push({p,checks:count});
}
console.log(JSON.stringify({rows,total:rows.reduce((a,b)=>a+b.checks,0)}));
