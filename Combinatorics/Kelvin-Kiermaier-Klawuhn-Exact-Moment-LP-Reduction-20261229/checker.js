'use strict';
const assert=x=>{if(!x)throw Error('bad')};
const gcd=(a,b)=>b===0n?(a<0n?-a:a):gcd(b,a%b);
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);assert(b!==0n);if(b<0){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const z=Q(0),one=Q(1),add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),sub=(a,b)=>Q(a[0]*b[1]-b[0]*a[1],a[1]*b[1]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],le=(a,b)=>a[0]*b[1]<=b[0]*a[1],inv=a=>Q(a[1],a[0]);
const str=a=>a.join('/');function C(n,k){if(k<0||k>n)return 0n;let a=1n;for(let j=1;j<=k;j++)a=a*BigInt(n-j+1)/BigInt(j);return a}
function qb(s,r,q){if(r>s)return 0n;if(q===1)return C(s,r);let a=1n,b=1n;for(let j=0;j<r;j++){a*=BigInt(q)**BigInt(s-j)-1n;b*=BigInt(q)**BigInt(r-j)-1n}assert(a%b===0n);return a/b}
let fixtures=0,vertices=0,weightChecks=0,upperMoments=0,formulaChecks=0;
function fixture(S,m,t,q,W){
 const n=S.length-1,t0=Math.min(t,n),X=S.map(s=>q===1?BigInt(s):BigInt(q)**BigInt(s)),tot=W.reduce((s,x)=>s+x,0n);
 const mean=f=>W.reduce((a,w,i)=>add(a,mul(Q(w,tot),f(i))),z);
 let best=null,roots=null;
 function rec(sel,j){if(sel.length===t0){let den=sel.reduce((a,k)=>a*(X[n]-X[k]),1n),P=i=>Q(sel.reduce((a,k)=>a*(X[i]-X[k]),1n),den);
 if(X.some((_,i)=>!le(z,P(i))))return;
 vertices++;let v=mean(P);if(best===null||le(v,best)){best=v;roots=sel.slice()}return}
 for(let k=j;k<n;k++)rec([...sel,k],k+1)
 }rec([],0);
 const I=[...roots,n],mass=I.map(k=>mean(i=>I.filter(j=>j!==k).reduce((a,j)=>mul(a,Q(X[i]-X[j],X[k]-X[j])),one)));
 assert(mass.every(x=>le(z,x)));assert(eq(mass[mass.length-1],best));weightChecks+=mass.length;
 for(let r=0;r<=m;r++){let v=I.reduce((a,k,j)=>add(a,mul(mass[j],Q(qb(S[k],r,q)))),z),v0=mean(i=>Q(qb(S[i],r,q)));assert(r<=t?eq(v,v0):le(v0,v));upperMoments++}
 fixtures++;return inv(best)
}
let seed=123456789;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let i=0;i<200;i++){let m=2+rand(9),q=[1,2,3,5][rand(4)],S=Array.from({length:m},(_,s)=>s).filter(()=>rand(3)>0);S.push(m);let t=rand(m+1),W=S.map(()=>BigInt(1+rand(100)));fixture(S,m,t,q,W)}
for(let m=2;m<=12;m++)for(let q=2;q<=5;q++){let S=Array.from({length:m+1},(_,x)=>x),W=S.map(s=>C(m,s)*BigInt(q-1)**BigInt(m-s)),N=fixture(S,m,2,1,W),a=Math.floor((m-1)/q),mu=Q(m,q),var_=Q(m*(q-1),q*q),v=add(var_,mul(sub(mu,Q(a)),sub(mu,Q(a+1)))),formula=mul(Q((m-a)*(m-a-1)),inv(v));assert(eq(N,formula));formulaChecks++}
let h=fixture(Array.from({length:8},(_,x)=>x),7,4,1,Array.from({length:8},(_,s)=>C(7,s)));assert(eq(h,Q(36)));
let j=fixture(Array.from({length:10},(_,x)=>x),9,6,1,Array.from({length:10},(_,s)=>C(9,s)*C(10,9-s)));assert(eq(j,Q(2261,2)));
console.log(JSON.stringify({fixtures,vertices,weightChecks,upperMoments,formulaChecks,sourceHamming:str(h),sourceJohnson:str(j)}));
