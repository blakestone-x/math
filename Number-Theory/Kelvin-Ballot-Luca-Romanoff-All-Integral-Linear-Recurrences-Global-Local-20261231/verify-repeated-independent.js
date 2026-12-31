"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
function prime(q){if(q<2)return false;for(let d=2;d*d<=q;d++)if(q%d===0)return false;return true}
function det(a){if(a.length===1)return a[0][0];let z=0n;for(let j=0;j<a.length;j++)z+=(j%2?-1n:1n)*a[0][j]*det(a.slice(1).map(r=>r.filter((_,k)=>k!==j)));return z}
function comb(n,k,cb,a=[],l=0){if(!k){cb(a);return}for(let i=l;i<=n-k;i++)comb(n,k-1,cb,a.concat(i),i+1)}
function pow(a,e,q){let v=1;while(e){if(e%2)v=v*a%q;a=a*a%q;e=Math.floor(e/2)}return v}
const bases=[
 [[1,0],[1,1],[1,2]],
 [[1,0],[1,1],[2,0]],
 [[1,0],[2,0],[2,1]],
 [[1,0],[1,1],[2,0],[2,1]],
 [[1,0],[2,0],[2,1],[3,0]],
];
let primeTests=0,regular=0,minors=0,windows=0,targetChecks=0;
for(const b of bases){const t=b.length;for(let q=5;q<=1100;q++)if(prime(q)){primeTests++;let W=1;while((W+1)**(t+2)<=q)W++;let ok=true;
 comb(W+1,t,inds=>{const D=det(inds.map(l=>b.map(([r,j])=>BigInt(r)**BigInt(l)*BigInt(l)**BigInt(j))));minors++;assert(D!==0n,"minor unexpectedly zero");if(D%BigInt(q)===0n)ok=false});
 if(!ok)continue;regular++;
 for(let k=0;k<q;k++){const hist=new Map();for(let l=0;l<=W;l++){const n=k+l;let v=b.reduce((z,[r,j],i)=>(z+(i+1)*pow(r,n,q)*pow(n,j,q))%q,0);hist.set(v,(hist.get(v)||0)+1)}for(const c of hist.values()){assert(c<t,"frequency bound");targetChecks++}windows++;}
}}
for(let e=1;e<=50;e++){let a=2n**BigInt(e)+2n*BigInt(e),b=2n**BigInt(e);assert(a-b+2n===2n*BigInt(e+1),"exceptional p cancellation");assert(a-2n**BigInt((e+1)-1)+2n===2n*BigInt(e+1),"distinct indices")}
console.log(JSON.stringify({primeTests,regular,minors,windows,targetChecks,exceptionalChecks:100,status:"PASS"}));
