"use strict";
const abs=x=>x<0n?-x:x;function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a}
function F(a,b=1n){a=BigInt(a);b=BigInt(b);if(!a)return [0n,1n];let g=gcd(a,b)*(b<0n?-1n:1n);return[a/g,b/g]}
const add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]==b[0]&&a[1]==b[1];
function B(n,k){if(k<0||k>n)return 0n;let b=1n;for(let j=1;j<=k;j++)b=b*BigInt(n-j+1)/BigInt(j);return b}
function pw(a,n){let b=F(1);for(let j=0;j<n;j++)b=mul(b,a);return b}
function W(k,m){let a=k-m;return div(add(F(m),add(F(2*a*(a-1),m+1),F(2*a*(m+k),m))),F(m+2))}
let rows=0,identities=0,recurrences=0,maxRatio=0;
for(let n=20;n<=500;n++)for(let c=0;c<=Math.floor(n/20);c++){
let k=n-c,b=n-2*c,kap=0n,osc=F(0);
for(let j=0;j<=c;j++){let m=b+j,f=W(k,m),g=add(F(1),add(F(k*k,m),add(F(2*k*(k+1),m+1),F(-(3*k*k+6*k+2),m+2))));if(!eq(f,g))throw Error("partial fractions");identities++;
 let z=B(c,j)*B(n-c,c-j)*(j%2?-1n:1n);kap+=z;osc=add(osc,mul(F(z),f))}
if(kap<=0||osc[0]<=0)throw Error("parity");let er=sub(div(osc,F(kap)),F(1));let bound=F(40*(c+1),n);if(abs(er[0])*bound[1]>bound[0]*er[1])throw Error("relative bound");maxRatio=Math.max(maxRatio,Number(abs(er[0]))/Number(er[1])*n/(c+1));rows++;
}
for(let alpha=1;alpha<=30;alpha++)for(let c=1;c<=10;c++)for(let x of [F(-2,3),F(0),F(3,4)]){
 // compare monic characteristic recurrence with direct Jacobi binomial expansion
 let d0=F(1),d1=F(0);
 for(let j=0;j<c;j++){let A=F(-alpha*alpha,(2*j+alpha)*(2*j+alpha+2)),next=mul(sub(x,A),d0);if(j){let Bs=F(4*j*j*(j+alpha)*(j+alpha),(2*j+alpha)**2*((2*j+alpha)**2-1));next=sub(next,mul(Bs,d1))}d1=d0;d0=next}
 let val=F(0);for(let j=0;j<=c;j++)val=add(val,mul(F(B(c+alpha,c-j)*B(c,j),2n**BigInt(c)),mul(pw(sub(x,F(1)),j),pw(add(x,F(1)),c-j))));
 let lead=F(B(2*c+alpha,c),2n**BigInt(c));if(!eq(d0,div(val,lead)))throw Error("Jacobi recurrence");recurrences++;
}
console.log(JSON.stringify({rows,identities,recurrences,maxRatio}));