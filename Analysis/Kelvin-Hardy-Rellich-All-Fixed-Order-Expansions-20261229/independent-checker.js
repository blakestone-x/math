"use strict";
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b]}return a}
function F(a,b=1n){a=BigInt(a);b=BigInt(b);if(!a)return [0n,1n];let g=gcd(a,b)*(b<0n?-1n:1n);return[a/g,b/g]}
const add=(x,y)=>F(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),neg=x=>[-x[0],x[1]],mul=(x,y)=>F(x[0]*y[0],x[1]*y[1]),div=(x,y)=>F(x[0]*y[1],x[1]*y[0]);
const zero=()=>F(0),fmt=x=>x[1]==1n?String(x[0]):x.join("/");
function partitions(L){let res=[[]];function gen(n,max,v){if(!n){res.push(v);return}for(let i=Math.min(n,max);i>=1;i--)gen(n-i,i,[...v,i])}for(let i=1;i<=L;i++)gen(i,i,[]);return res}
function canon(a){return a.map(Math.abs).filter(x=>x).sort((x,y)=>y-x).join(",")}
function row(a,N){let v=[...a,...Array(N-a.length).fill(0)],out=new Map;for(let i=0;i<N;i++)for(let d of [-1,1]){v[i]+=d;let key=canon(v);out.set(key,(out.get(key)||0)+1);v[i]-=d}return out}
let rows=0,series=0;
function solve(l,L,D,J){
 let P=partitions(L+l).filter(x=>!D||x.length),keys=P.map(a=>a.join(",")),idx=new Map(keys.map((k,i)=>[k,i])),n=P.length,only=P.map((a,i)=>({i,w:a.reduce((x,y)=>x+y,0),s:a.reduce((x,y)=>x+y*y,0)})).filter(v=>v.w&&v.w<=L),m=only.length;
 let A=P.map(()=>new Map);
 for(let i=0;i<n;i++){let r0=row(P[i],L+l),r1=row(P[i],L+l+1),r2=row(P[i],L+l+2);
 for(let [key,c] of r0){if(!idx.has(key))continue;let d=r1.get(key)-c,b=c-d*(L+l);if(r2.get(key)!=c+2*d)throw Error("row interpolation");A[i].set(idx.get(key),[BigInt(-d),BigInt(-b)]);rows++}A[i].set(i,[2n,0n])}
 // Build B polynomial by direct recursion along path, with λ endpoints only after power.
 let B=only.map(()=>only.map(()=>Array(J+1).fill(0n)));
 for(let i=0;i<m;i++){let vals=new Map([[only[i].i,[1n,...Array(J).fill(0n)]]]);
 for(let q=0;q<l;q++){let nxt=new Map;for(let [a,v] of vals)for(let [b,c] of A[a]){if(!nxt.has(b))nxt.set(b,Array(J+1).fill(0n));let p=nxt.get(b);for(let j=0;j<=J;j++)p[j]+=c[0]*v[j]+(j?c[1]*v[j-1]:0n)}vals=nxt}
 for(let j=0;j<m;j++){let v=vals.get(only[j].i);if(v)B[i][j]=v.map(x=>x*BigInt(only[i].s)**BigInt(l))}
 }
 const z=()=>Array.from({length:J+1},zero),plus=(a,b)=>a.map((x,i)=>add(x,b[i])),minus=(a,b)=>a.map((x,i)=>add(x,neg(b[i]))),prod=(a,b)=>a.map((_,i)=>{let r=zero();for(let j=0;j<=i;j++)r=add(r,mul(a[j],b[i-j]));return r});
 function inv(a){let b=z();b[0]=div(F(1),a[0]);for(let i=1;i<=J;i++){let r=zero();for(let j=1;j<=i;j++)r=add(r,mul(a[j],b[i-j]));b[i]=div(neg(r),a[0])}return b}
 // Independent scalar root via formal Gaussian elimination of nonfirst block and Schur complement.
 let E=z();E[0]=F(2n**BigInt(l));
 function schur(E){let M=B.map((r,i)=>r.map((p,j)=>{let v=p.map(x=>F(x));return i==j?minus(v,E):v}));
 for(let k=m-1;k>=1;k--){let d=inv(M[k][k]);for(let i=0;i<k;i++){let c=prod(M[i][k],d);for(let j=0;j<k;j++)M[i][j]=minus(M[i][j],prod(c,M[k][j]))}}
 return M[0][0]}
 for(let j=1;j<=J;j++){let s=schur(E);E[j]=s[j];let t=schur(E);for(let i=0;i<=j;i++){if(t[i][0])throw Error("root residual "+i);series++}}
 return E.map(fmt)
}
let out={};for(let l=1;l<=3;l++)for(let D of [false,true])for(let L=3;L<=5;L++){let key=[l,D,L].join(",");out[key]=solve(l,L,D,Math.min(L-1,4))}
console.log(JSON.stringify({out,rows,series}));