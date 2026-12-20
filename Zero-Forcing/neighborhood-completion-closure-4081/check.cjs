"use strict";
const assert=require("node:assert/strict");
function close(A,S,blocked,b=1){for(;;){const old=S;for(let i=0;i<A.length;i++)if((S>>i&1)&&!(blocked>>i&1)){const w=A[i]&~S;let k=0;for(let r=w;r;r&=r-1)k++;if(k<=b)S|=w;}if(old===S)return S;}}
const bits=(n)=>[...Array(n).keys()];
function simplicials(A){let s=0;for(let i=0;i<A.length;i++)if(bits(A.length).every(j=>!(A[i]>>j&1)||!(A[i]&~(A[j]|1<<j))))s|=1<<i;return s;}
function radius(A,x,r){let s=1<<x;while(r--){let t=s;for(let i=0;i<A.length;i++)if(s>>i&1)t|=A[i];s=t;}return s;}
function complete(A,balls){const B=A.slice();for(const ball of balls)for(let i=0;i<A.length;i++)if(ball>>i&1)B[i]|=ball&~(1<<i);return B;}
function test(A,B,blocked){for(let S=0;S<1<<A.length;S++)for(let b=1;b<=3;b++)assert(!(close(B,S,blocked,b)&~close(A,S,blocked,b)));}
let state=13209;const rnd=n=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return (state>>>8)%n;};
let graphs=0,pairs=0,comparisons=0;
for(let n=2;n<=6;n++){const e=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)e.push([i,j]);
for(let m=0;m<1<<e.length;m++){
 if(n===6&&m%19)continue;
 const A=Array(n).fill(0);e.forEach(([i,j],k)=>{if(m>>k&1){A[i]|=1<<j;A[j]|=1<<i;}});
 const mask=simplicials(A),ball=[...new Set(bits(n).flatMap(i=>bits(n).map(r=>radius(A,i,r))))];
 for(const balls of [ball.filter(s=>rnd(3)===0),ball.filter(s=>rnd(2)===0)]){
 const B=complete(A,balls);for(const rr of new Set([0,mask,mask&-mask])){test(A,B,rr);comparisons+=3*(1<<n);pairs++;}
 }
 graphs++;
}}
console.log({graphs,pairs,comparisons});
const A=[2,5,2],B=[6,5,3];assert(close(B,3,2,1)===7 && close(A,3,2,1)===3,"nonsimplicial suppression counterexample");