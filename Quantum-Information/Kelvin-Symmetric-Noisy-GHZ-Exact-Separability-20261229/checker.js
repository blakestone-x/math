"use strict";
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function F(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero");if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return[a/g,b/g];}
const plus=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>F(-a[0],a[1]),minus=(a,b)=>plus(a,neg(b)),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]),zero=a=>a[0]===0n,eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],pow=(a,n)=>F(a[0]**BigInt(n),a[1]**BigInt(n));
function assert(x,s){if(!x)throw Error(s);}
function solve(A,b){let M=A.map((row,i)=>[...row,b[i]]);for(let j=0;j<b.length;j++){let p=M.findIndex((a,i)=>i>=j&&!zero(a[j]));assert(p>=0,"singular");[M[j],M[p]]=[M[p],M[j]];let q=M[j][j];M[j]=M[j].map(x=>div(x,q));for(let i=0;i<M.length;i++)if(i!==j){q=M[i][j];M[i]=M[i].map((x,k)=>minus(x,mul(q,M[j][k])));}}return M.map(a=>a.at(-1));}
function polyMul(a,b){let c=Array.from({length:a.length+b.length-1},()=>F(0));for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=plus(c[i+j],mul(a[i],b[j]));return c;}
function moment(m,t,k){let a=F(2*m+2);for(let j=1;j<=k;j++)a=mul(a,F(j*j,(2*j)*(2*j+1)));return k? a:plus(a,t);}
let fixtures=0,orth=0,mom=0,pivots=0;
for(let m=1;m<=20;m++)for(let u=0;u<=12;u++){let t=F(u,7),r=Math.floor(m/2),od=m%2,mu=k=>moment(m,t,k),W=k=>minus(mul(F(1,4),mu(k+od)),mu(k+od+1));let A=Array.from({length:r},(_,i)=>Array.from({length:r},(_,j)=>W(i+j))),b=Array.from({length:r},(_,i)=>neg(W(i+r)));let p=[...solve(A,b),F(1)],q=polyMul(p,od?[F(0),F(-1,4),F(1)]:[F(-1,4),F(1)]);
for(let j=0;j<r;j++){let z=p.reduce((s,a,i)=>plus(s,mul(a,W(i+j))),F(0));assert(zero(z),"orth");orth++;}
const n=q.length-1;let Q=Array.from({length:n},(_,i)=>F(i===0?1:0));
for(let k=0;k<=m;k++){const v=Q.reduce((s,a,i)=>plus(s,mul(a,mu(i))),F(0));assert(eq(v,mu(k)),"residue moment");mom++;let high=Q[n-1];Q=[F(0),...Q.slice(0,-1)].map((a,i)=>minus(a,mul(high,q[i])));}
fixtures++;}
let checks=0;
for(let u=0;u<=100;u++){let t=F(u,100),L=F(1,4),m=2,x=div(minus(mul(L,moment(m,t,1)),moment(m,t,2)),minus(mul(L,moment(m,t,0)),moment(m,t,1))),w=div(minus(mul(L,moment(m,t,0)),moment(m,t,1)),minus(L,x)),v=minus(moment(m,t,0),w);assert(eq(x,div(F(1,5),plus(F(2),t))),"N5 node");assert(eq(w,div(mul(F(5),pow(plus(F(2),t),2)),plus(F(6),mul(F(5),t)))),"N5 w");assert(eq(v,div(mul(F(16),plus(F(1),t)),plus(F(6),mul(F(5),t)))),"N5 L");for(let k=0;k<=2;k++)assert(eq(plus(mul(w,pow(x,k)),mul(v,pow(L,k))),moment(m,t,k)),"moment N5");checks+=6;}
for(let u=0;u<=100;u++){let t=F(u,100),xs=[F(0),F(1,7),F(1,4)],w=solve(Array.from({length:3},(_,k)=>xs.map(x=>pow(x,k))),Array.from({length:3},(_,k)=>moment(3,t,k)));assert(eq(w[0],plus(F(4,5),t))&&eq(w[1],F(196,45))&&eq(w[2],F(128,45)),"N7 w");for(let k=0;k<=3;k++)assert(eq(w.reduce((s,a,i)=>plus(s,mul(a,pow(xs[i],k))),F(0)),moment(3,t,k)),"N7 moment");checks+=7;}
function g(t){const L=minus(plus(mul(F(5),pow(t,2)),mul(F(5),t)),F(1));assert(L[0]>0n,"branch");return minus(mul(mul(F(125),plus(F(2),t)),pow(L,2)),F(4))[0];}
assert(g(F(188609,1000000))<0n&&g(F(188610,1000000))>0n,"N5 bracket");
console.log({fixtures,orth,mom,special:checks,bracket:2});

