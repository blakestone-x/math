"use strict";
let seed=123456789; function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function mat(a){const d=a.length;return Array.from({length:d},(_,i)=>Array.from({length:d},(_,j)=>i===0?a[j]:BigInt(j===i-1)))}
function mul(A,B){let d=A.length;return A.map(r=>Array.from({length:d},(_,j)=>r.reduce((s,v,k)=>s+v*B[k][j],0n)))}
function tr(A){return A.reduce((s,r,i)=>s+r[i],0n)}
let cases=0, traces=0;
for(let d=2;d<=9;d++)for(let k=1;k<=d;k++)for(let t=0;t<125;t++){
 let a=Array.from({length:k},()=>Array.from({length:d},()=>BigInt(rnd(11)-5)));
 let b=a.map(r=>r.map((v,i)=>i>=k-1?0n:v));
 function prod(x){return x.map(mat).reduce((P,M)=>mul(M,P))}
 let left=tr(prod(a))-tr(prod(b));
 let right=a.reduce((s,r)=>s+r[k-1],0n);
 if(left!==right)throw Error("trace reset");
 cases++;traces+=2;
}
let polys=0,moments=0,pairs=0;
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b){let c=a%b;a=b;b=c}return a}
function F(n,d=1n){if(d<0n){n=-n;d=-d}const g=gcd(n,d);return [n/g,d/g]}
function add(a,b){return F(a[0]*b[1]+a[1]*b[0],a[1]*b[1])}
function mult(a,b){return F(a[0]*b[0],a[1]*b[1])}
function eq(a,b){return a[0]===b[0]&&a[1]===b[1]}
function lag(ns,j){let p=[F(1n)];for(let m=0;m<ns.length;m++)if(m!==j){let q=Array.from({length:p.length+1},()=>F(0n));for(let i=0;i<p.length;i++){q[i]=add(q[i],mult(p[i],F(-ns[m],ns[j]-ns[m])));q[i+1]=add(q[i+1],mult(p[i],F(1n,ns[j]-ns[m])))}p=q}return p}
function ev(p,x){return p.reduceRight((r,c)=>add(mult(r,x),c),F(0n))}
for(let s=3;s<=20;s++){
 let ns=Array.from({length:s},(_,i)=>1n-BigInt(i)), q=ns.map((_,j)=>lag(ns,j));
 let c=q.map(a=>a.reduce((r,v,i)=>add(r,mult(v,F(1n,BigInt(i+1)))),F(0n)));
 for(let j=0;j<s;j++){if(c[j][0]===0n)throw Error("zero integral");for(let m=0;m<s;m++){if(!eq(ev(q[j],F(ns[m])),F(BigInt(j===m))))throw Error("lag");moments++;}polys++;}
 for(let j=1;j<s;j++)for(let l=j+1;l<s;l++){let differs=q[j].some((v,i)=>!eq(mult(v,c[l]),mult(q[l][i],c[j])));if(!differs)throw Error("ratio identity");pairs++}
}
console.log(JSON.stringify({cases,traces,polys,moments,pairs}));
