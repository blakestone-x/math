// Exact finite diagnostics for common homogenized shared-source multiplication.
// node check.js
"use strict";
const rows=[];
for(const p of [2,3,5,7,11,13,17,19,23,29]){
 let count=0;
 const mod=x=>((x%p)+p)%p;
 const trim=a=>{a=a.map(mod);while(a.length&&a.at(-1)===0)a.pop();return a};
 const eq=(a,b)=>JSON.stringify(trim(a))===JSON.stringify(trim(b));
 const check=(b,t)=>{if(!b)throw Error("p="+p+" "+t);count++;};
 const mul=(a,b)=>{let c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return trim(c)};
 const pow=(a,n)=>{let b=[1];for(let i=0;i<n;i++)b=mul(b,a);return b;};
 const shift=(a,n)=>Array(n).fill(0).concat(a);
 const H=[1,1,1],den=[1,1],Q=mul(H,den),D=8;
 for(const [na,nb,nc]of [[2,2,2],[3,3,2],[2,4,3]])for(let seed=0;seed<16;seed++){
   let P=[],V=[],R=[];
   const corner=(n,alpha,dim)=>({n,alpha,dim,fs:Array.from({length:dim},(_,i)=>shift(pow(H,n),alpha+i))});
   for(let a=0;a<na;a++){P[a]=[];R[a]=[];for(let b=0;b<nb;b++)P[a][b]=corner(1+(3*a+b+seed)%4,(a+b+seed)%2,1+(a+2*b+seed)%3);}
   for(let b=0;b<nb;b++){V[b]=[];for(let c=0;c<nc;c++)V[b][c]=corner(1+(b+3*c+seed)%4,(b+c+seed+1)%2,1+(2*b+c+seed)%3);}
   for(let a=0;a<na;a++)for(let c=0;c<nc;c++){
     const min=Math.min(...P[a].map((X,b)=>X.n+V[b][c].n));
     R[a][c]=corner(min-((a+c+seed)%4===0?1:0),0,7);
   }
   // Check the common rational denominator Q^n/(1+t)^n and homogeneous degrees.
   for(const X of [...P.flat(),...V.flat(),...R.flat()])for(let i=0;i<X.dim;i++){
     check(eq(mul(X.fs[i],pow(den,X.n)),shift(pow(Q,X.n),X.alpha+i)),"common denominator");
     check(X.fs[i].length-1<=D*X.n,"corner degree");
   }
   for(let a=0;a<na;a++)for(let b=0;b<nb;b++)for(let c=0;c<nc;c++){
    const A=P[a][b],B=V[b][c],C=R[a][c],w=A.n+B.n-C.n;
    check(w>=0,"face weight nonnegative");
    for(let i=0;i<A.dim;i++)for(let j=0;j<B.dim;j++){
      let prod=mul(A.fs[i],B.fs[j]),idx=A.alpha+B.alpha+i+j;
      if(w===0){
        check(idx<C.dim&&eq(prod,C.fs[idx]),"active exact product");
        check(D*A.n+D*B.n===D*C.n,"active homogeneous grade");
      }else{
        let h=shift(pow(H,w),idx);
        check(eq(prod,mul(C.fs[0],h)),"zero quotient identity");
        check(h.length-1<=D*w&&D*w>0,"positive homogeneous quotient");
      }
    }
    // At fixed multidegree, coordinate collisions agree with sums of normalized
    // exponents even with a shared source, independent scalar factors and weights.
    let exponentToPoly=new Map(),polyToExponent=new Map();
    for(let i=0;i<A.dim;i++)for(let j=0;j<B.dim;j++)for(let k=0;k<C.dim;k++){
      let e=i+j+k, F=JSON.stringify(mul(mul(A.fs[i],B.fs[j]),C.fs[k]));
      if(exponentToPoly.has(e))check(exponentToPoly.get(e)===F,"same normalized relation");
      if(polyToExponent.has(F))check(polyToExponent.get(F)===e,"no false relation");
      exponentToPoly.set(e,F);polyToExponent.set(F,e);
    }
   }
 }
 rows.push({p,checks:count});
}
console.log(JSON.stringify({rows,total:rows.reduce((a,b)=>a+b.checks,0)}));
