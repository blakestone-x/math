"use strict";
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b){let c=a%b;a=b;b=c;}return a;}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero");if(b<0n){a=-a;b=-b;}let d=gcd(a,b);return [a/d,b/d];}
const Z=Q(0),O=Q(1);
function add(a,b){return Q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);}
function neg(a){return [-a[0],a[1]];}
function sub(a,b){return add(a,neg(b));}
function mul(a,b){return Q(a[0]*b[0],a[1]*b[1]);}
function div(a,b){return Q(a[0]*b[1],a[1]*b[0]);}
function eq(a,b){return a[0]===b[0]&&a[1]===b[1];}
function poly(n){return Array(n+1).fill(Z);}
function prod(a,b,n){let c=poly(n);for(let i=0;i<a.length&&i<=n;i++)for(let j=0;j<b.length&&i+j<=n;j++)if(a[i][0]&&b[j][0])c[i+j]=add(c[i+j],mul(a[i],b[j]));return c;}
function ppow(a,k,n){let p=poly(n);p[0]=O;while(k){if(k%2)p=prod(p,a,n);k=Math.floor(k/2);if(k)a=prod(a,a,n);}return p;}
function fact(n){let f=1n;for(let i=2;i<=n;i++)f*=BigInt(i);return f;}
function panzer(N){let f=[ [1n],[1n] ];for(let m=2;m<=N;m++){let p=f[m-1],q=f[m-2],r=Array(m+1).fill(0n);for(let k=0;k<p.length;k++){r[k]+=BigInt(m+1+k)*p[k];r[k+1]+=BigInt(m+k)*p[k];}for(let k=0;k<q.length;k++){r[k]+=BigInt(1-m)*q[k];r[k+1]+=BigInt(2-m)*q[k];r[k+2]+=q[k];}f.push(r);}return f;}
function peval(a,t){let r=Z;for(let k=a.length-1;k>=0;k--)r=add(mul(r,t),Q(a[k]));return r;}
function inverseDirect(t,N){let u=poly(N);for(let n=1;n<=N;n++){u[n]=n===1?O:Z;let s=Z;for(let k=2;k<=n;k++){s=add(s,div(ppow(u,k,n)[n],Q(k)));}u[n]=add(u[n],mul(t,s));}return u;}
function oneMinusPower(a,t,N){let out=poly(N),v=O;out[0]=O;for(let k=1;k<=N;k++){v=mul(v,div(sub(Q(k-1),t),Q(k)));let p=ppow(a,k,N);for(let i=0;i<=N;i++)out[i]=add(out[i],mul(v,p[i]));}return out;}
const N=18,F=panzer(N);let cases=0,inverseIdentities=0,roundtrip=0,coeffNonnegative=0;
for(let m=0;m<=N;m++)for(let f of F[m]){if(f<0n)throw Error("negative");coeffNonnegative++;}
for(let a=1;a<=8;a++)for(let b=1;b<=4;b++){
 const t=Q(a,b),U=inverseDirect(t,N+1),P=oneMinusPower(U,t,N+1);
 for(let n=1;n<=N+1;n++){let s=U[n];for(let k=2;k<=n;k++)s=sub(s,mul(t,div(ppow(U,k,n)[n],Q(k))));if(!eq(s,n===1?O:Z))throw Error("inverse mismatch");inverseIdentities++;}
 for(let m=0;m<=N;m++){let actual=neg(mul(div(Q(fact(m+1)),t),P[m+1]));let expected=peval(F[m],t);if(!eq(actual,expected))throw Error(JSON.stringify({a,b,m}));cases++;}
 // Independent exact coefficient extraction by direct Lagrange transform.
 for(let m=0;m<=N;m++){let h=poly(m);for(let k=1;k<=m;k++)h[k]=div(t,Q(k+1));let phi=poly(m);phi[0]=O;for(let i=1;i<=m;i++)for(let j=1;j<=i;j++)phi[i]=add(phi[i],mul(h[j],phi[i-j]));let z=poly(m);if(m)z[1]=O;let pow=oneMinusPower(z,sub(t,O),m);
 let actual=mul(Q(fact(m)),prod(pow,ppow(phi,m+1,m),m)[m]);if(!eq(actual,peval(F[m],t)))throw Error("Lagrange mismatch");roundtrip++;}
}
console.log(JSON.stringify({cases,inverseIdentities,roundtrip,coeffNonnegative}));
