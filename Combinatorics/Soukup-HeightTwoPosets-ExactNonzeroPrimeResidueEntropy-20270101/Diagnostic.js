"use strict";
const assert=(v,m)=>{if(!v)throw Error(m)};
let seed=123456789;function rand(){seed=(1664525*seed+1013904223)>>>0;return seed>>>31}
function pow(a,b,p){let z=1;while(b-- >0)z=z*a%p;return z}
function fac(a,p){let z=1;for(let i=1;i<=a;i++)z=z*i%p;return z}
function mod(x,p){return (x%p+p)%p}
function inv(x,p){return pow(x,p-2,p)}
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
function count(nlow,neigh,p){const k=neigh.length,N=1<<k,masks=new Uint32Array(N),size=new Uint8Array(N),memo=new Int16Array(N);memo.fill(-1);memo[0]=1;
for(let S=1;S<N;S++){const bit=S&-S,i=31-Math.clz32(bit),T=S^bit;masks[S]=masks[T]|neigh[i];size[S]=pop(S)+pop(masks[S])}
function f(S){if(memo[S]>=0)return memo[S];let z=0,b=S;while(b){const bit=b&-b;b^=bit;const T=S^bit;let fac=1;for(let i=size[T]+1;i<size[S];i++)fac=fac*i%p;if(fac)z=(z+fac*f(T))%p}memo[S]=z;return z}assert(pop(masks[N-1])===nlow,"all lower attached");return f(N-1)}
function fixture(p,N,r,target){let spec=[],base=mod(pow(p-1,N,p)*fac(r,p),p);if(p===3&&target!==base)spec=[{l:1,u:2,kind:"star"},{l:1,u:2,kind:"star"}];if(p>=5){const wanted=mod(target*inv(mod(pow(p-1,N-1,p)*fac(r,p),p),p),p);let a=-1,b=-1;for(let i=0;i<=p-3;i++)for(let j=0;j<=p-3-i;j++)if((inv(i+1,p)+inv(j+1,p))%p===wanted){a=i;b=j}assert(a>=0,"residue gadget");spec=[{l:2,u:p-2,kind:"special",a,b}]}
const A=Math.floor((N-spec.length)/2),B=N-spec.length-A;assert(A>=1&&B>=1,"ordinary groups");const G=Array.from({length:A},()=>({l:p-1,u:1,kind:"star"})).concat(spec,Array.from({length:B},()=>({l:1,u:p-1,kind:"star"})));let nl=0,nu=0;for(const g of G){g.lo=Array.from({length:g.l},()=>nl++);g.up=Array.from({length:g.u},()=>nu++)}assert(nl<31&&nu<24,"mask size");const neigh=Array(nu).fill(0);function edge(i,j){neigh[j]|=1<<i}function all(x,y){for(const i of x.lo)for(const j of y.up)edge(i,j)}
for(const g of G){if(g.kind==="star")all(g,g);else for(let j=0;j<g.u;j++){if(j<g.a)edge(g.lo[0],g.up[j]);else if(j<g.a+g.b)edge(g.lo[1],g.up[j]);else{edge(g.lo[0],g.up[j]);edge(g.lo[1],g.up[j])}}}
const ordinary=i=>i<A||i>=A+spec.length;for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)if(ordinary(i)&&ordinary(j))for(const u of G[i].lo)for(const v of G[j].up)if(rand())edge(u,v);
for(let i=0;i<A-1;i++)all(G[i],G[i+1]);for(let i=A+spec.length;i<N-1;i++)all(G[i],G[i+1]);for(let j=A;j<N;j++)all(G[A-1],G[j]);for(let i=A;i<A+spec.length;i++)all(G[i],G[A+spec.length]);
return mod(count(nl,neigh,p)*fac(r,p),p)}
let tests=0;for(const p of [2,3,5,7,11])for(let N=3;N<=4;N++)for(let r=0;r<p;r+=Math.max(1,p-1))for(let a=1;a<p;a++){if(p===3&&N===3&&a!==mod(pow(2,N,p)*fac(r,p),p))continue;if(p===11&&N===4)continue;assert(fixture(p,N,r,a)===a,"mod p fixture p="+p+",N="+N+",r="+r+",target="+a);tests++}
let cap=0;for(const p of [3,5,7])for(let N=1;N<=5;N++){let n=(p-1)**N;for(let m=0;m<n;m++){let x=m,a=[];for(let i=0;i<N;i++){a.push(1+x%(p-1));x=Math.floor(x/(p-1))}let E=0,I=0,d=p-2,X=a.reduce((s,z)=>s+z-1,0),S=a.reduce((s,z)=>s+(z-1)*(p-1-z),0);for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){E+=a[i]*(p-a[j]);I+=(p-1-a[i])*(a[j]-1)}const rhs=d*(p-1)*N*(N-1)/2+(p-1)*(X*(d*N-X)-S)-p*I;assert(d*E===rhs,"capacity exact");assert(E<=(p-1)*N*(N-1)/2+(p-1)*(p-2)*Math.floor(N*N/4),"capacity maximum");cap++}}
console.log("PASS exact modular linear-extension fixtures:",tests,"; exact capacity identities:",cap);
