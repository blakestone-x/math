'use strict';
const assert=require('node:assert/strict');
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a;}
function R(a,b=1n){a=BigInt(a); b=BigInt(b);const g=gcd(a,b);return [a/g,b/g];}
const plus=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]), neg=a=>[-a[0],a[1]], mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]);
let F=[1n];for(let n=1;n<=196;n++)F.push(F[n-1]*BigInt(n));
const bin=(n,k)=>F[n]/F[k]/F[n-k], beta=(a,b)=>R(F[a]*F[b],F[a+b+1]);
function derivative(n,h){let N=4*n+2,v=R(0);
for(let r=1;r<N;r+=2){let integral=R(0);for(let j=0;j<h.length;j++)integral=plus(integral,mul(h[j],beta(r+j,N-r)));
v=plus(v,mul(integral,R((r%4===1?3n:-1n)*bin(N,r),2n*BigInt(N))));}return v;}
function contour(n,h){let N=4*n+2,v=R(0),re=1n,im=0n;
for(let j=0;j<h.length;j++){const m=j+1;[re,im]=[re-im,re+im];const pow=1n<<BigInt(m);
let cur=mul(R(2n*im,pow),beta(N-1,m));
for(let k=1;k<=m;k+=2)cur=plus(cur,R(bin(m,k),2n*pow*BigInt(N+k)));
v=plus(v,mul(h[j],mul(cur,R(1,m))));}return v;}
function shape(m){const h=Array.from({length:2*m+1},()=>R(0));
for(let j=0;j<=m;j++)h[m+j]=mul(R((-1n)**BigInt(j)*bin(m,j)),R(F[2*m+1],F[m]*F[m]));
return h;}
let checks=0;
for(let m=0;m<=40;m++)for(let n=0;n<=20;n++){const h=shape(m);assert.deepEqual(contour(n,h),derivative(n,h));checks++;}
const h=shape(30);h[0]=plus(h[0],R(1,100));
assert.deepEqual(plus(derivative(1,h),neg(derivative(2,h))),R(-61343768,123210462375));
console.log(checks+' contour/real-variation checks and explicit witness passed');
