'use strict';
let states=0, transitions=0, flips=0, sums=0, starChoices=0;
function assert(x){if(!x)throw Error("failed")}
function choose(n,m){let R=[];function f(j,A){if(A.length===m){R.push(A);return}for(let k=j;k<=n-(m-A.length);k++)f(k+1,[...A,k])}f(0,[]);return R}
function stats(P,m){let n=P.length,C=Array.from({length:n},()=>[]);for(let u=m+1;u<n;u++)for(let v of P[u])C[v].push(u);let L=0,A=Array(m+1).fill(0),G=[];for(let u=m+1;u<n;u++)if(C[u].length===0){L++;let S=P[u].filter(v=>v>m&&C[v].length===1);A[S.length]++;for(let v of S)G.push([u,v])}return {L,A,G,C}}
function dag(P,m,rev){let n=P.length,E=Array.from({length:n},()=>Array(n).fill(false));for(let i=0;i<=m;i++)for(let j=i+1;j<=m;j++)E[rev?j:i][rev?i:j]=true;for(let u=m+1;u<n;u++)for(let v of P[u])E[u][v]=true;return E}
function signature(E){let n=E.length, out=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(!E[i][j]&&!E[j][i])for(let k=0;k<n;k++)if(E[i][k]&&E[j][k])out.push([i,j,k].join(","));return out.join(";")}
function acyclic(E){let n=E.length,deg=E.map((r,j)=>E.reduce((a,s)=>a+ +s[j],0)),Q=deg.flatMap((x,j)=>x?[]:[j]);for(let i=0;i<Q.length;i++)for(let j=0;j<n;j++)if(E[Q[i]][j]&&!--deg[j])Q.push(j);return Q.length===n}
function rec(P,m,limit){let n=P.length,S=stats(P,m);states++;
let H=[];for(let [u,v] of S.G)if(!H.some(e=>e[0]===u))H.push([u,v]);assert(H.length===S.A.slice(1).reduce((a,b)=>a+b,0));assert(H.length*m>=S.G.length);
for(let rev of [0,1]){let E=dag(P,m,rev),sig=signature(E);for(let mask=0;mask<1<<H.length;mask++){let F=E.map(r=>r.slice());for(let i=0;i<H.length;i++)if(mask>>i&1){let [u,v]=H[i];assert(F[u][v]);F[u][v]=false;F[v][u]=true}assert(acyclic(F)&&signature(F)===sig);flips++}}
let stars=new Map();for(let [u,v] of S.G){if(!stars.has(u))stars.set(u,[]);stars.get(u).push(v)}
for(let rev of [0,1]){let E=dag(P,m,rev),sig=signature(E),L=[...stars];function f(i,F){if(i===L.length){assert(acyclic(F)&&signature(F)===sig);starChoices++;return}let [u,Vs]=L[i];f(i+1,F);for(let v of Vs){let J=F.map(r=>r.slice());assert(J[u][v]);J[u][v]=false;J[v][u]=true;f(i+1,J)}}f(0,E)}
if(n===limit)return;
for(let B of choose(n,m)){let T=stats([...P,B],m),Z=B.filter(v=>v>m&&!S.C[v].length).length,loss=S.G.filter(([u,v])=>B.includes(u)||B.includes(v)).length;assert(T.L-S.L===1-Z);assert(T.G.length-S.G.length===Z-loss);
let A=S.A.slice();for(let u=m+1;u<n;u++)if(!S.C[u].length){let old=P[u].filter(v=>v>m&&S.C[v].length===1),j=old.length;A[j]--;if(!B.includes(u))A[j-old.filter(v=>B.includes(v)).length]++}A[Z]++;assert(A.every((x,j)=>x===T.A[j]));transitions++;
rec([...P,B],m,limit)}
}
for(let m of [2,3,4])rec(Array.from({length:m+1},()=>[]),m,m===2?7:m===3?7:7);
for(let m=2;m<=8;m++)for(let l0=1;l0<=10;l0++)for(let l1=1;l1<=10;l1++){
// Exact rational polynomial integration for binomial thinning and recurrence.
let gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function R(a,b=1n){a=BigInt(a);b=BigInt(b);let d=gcd(a,b);return [a/d,b/d]}
let plus=(x,y)=>R(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),mul=(x,y)=>R(x[0]*y[0],x[1]*y[1]),pow=(x,n)=>{let y=R(1);for(let i=0;i<n;i++)y=mul(y,x);return y},eq=(x,y)=>x[0]===y[0]&&x[1]===y[1],C=(n,k)=>{let v=1n;for(let i=1;i<=k;i++)v=v*BigInt(n-i+1)/BigInt(i);return v};
let p=R(l0,m*(1+l0)),q=plus(R(1),mul(R(-1),p)),A=Array(m+2).fill(R(0));
for(let j=0;j<=m;j++)for(let k=0;k<=m-j;k++)A[j]=plus(A[j],mul(R((k%2?-1n:1n)*C(m,j)*C(m-j,k),BigInt(1+l0+(j+k)*l1)),pow(p,j+k)));
for(let j=0;j<=m;j++){let b=mul(R(C(m,j)),mul(pow(p,j),pow(q,m-j)));assert(eq(mul(R(1+l0+j*l1),A[j]),plus(b,mul(R((j+1)*l1),A[j+1]))));sums++}
assert(eq(A.reduce(plus,R(0)),R(1,1+l0)));
}
console.log({states,transitions,flips,sums,starChoices});
