"use strict";
const assert=(x,s)=>{if(!x)throw Error(s);};
const add=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n));
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;}
function B(n,k){n=BigInt(n);if(k<0||n<BigInt(k))return 0n;let q=1n;for(let j=1;j<=k;j++)q=q*(n-BigInt(j-1))/BigInt(j);return q;}
function product(P,Q){const f=mul(P.f,Q.f),s=mul(P.s,Q.s),e=mul(P.e,Q.e),v=P.f[0],w=Q.f[0],a=add(P.t.map(x=>x*w),Q.t.map(x=>x*v));a[0]=v*w;return {f,s,e,t:a};}
function pyramid(P){const d=P.f.length,N=P.f[0],f=add(P.f,[1n,...P.f]),t=add(P.t,[1n,...P.t]),s=add(P.s,[1n,...P.t]),e=P.e.slice();const ex=Number(N)-d;if(ex<0)throw Error('ex');while(e.length<=ex)e.push(0n);e[ex]++;return {f,s,e,t};}
const pt={f:[1n],s:[1n],e:[1n],t:[1n]};
const seg=pyramid(pt),tri=pyramid(seg),tet=pyramid(tri),sq=product(seg,seg),cube=product(sq,seg),sp=pyramid(sq),cp=pyramid(cube),oct={f:[6n,12n,8n,1n],s:[6n,12n,8n,0n],t:[6n,12n,8n,0n],e:[0n,6n]},pent={f:[5n,5n,1n],s:[5n,5n,1n],t:[5n,5n,0n],e:[5n]};
let fixtures=0,cases=0,strict=0;
function check(P){fixtures++;const d=P.f.length-1,N=P.f[0],E=P.e.reduce((s,n,j)=>s+n*BigInt(j),0n);assert(P.e.reduce((s,x)=>s+x,0n)===N,'hist');let L=(BigInt(d)*N-E)/(2n*N);if(L<0n)L=0n;for(let k=1;k<=d;k++){cases++;const lower=N*B(L,k),bad=P.e.reduce((s,n,j)=>s+2n*BigInt(j)*n*B(d+j-1,k-1),0n);assert(P.f[k]>=lower,'lower');assert(P.f[k]-(P.s[k]||0n)<=bad,'bad');if(lower>bad){strict++;assert((P.s[k]||0n)>0n,'exist');}}}
const factors=[seg,tri,tet,sq,cube,sp,cp,oct,pent,pyramid(pent),pyramid(sp),pyramid(oct)];
for(let i=0;i<factors.length;i++)for(let j=i;j<factors.length;j++)for(let z=0;z<=16;z++){let P=product(factors[i],factors[j]);for(let k=0;k<z;k++)P=product(P,seg);check(P);}
console.log({fixtures,cases,strict});

let thresholdChecks=0;for(let r=2;r<=30;r++)for(let e=1;e<=100;e++){let R=BigInt(r),E=BigInt(e);let d=(2n**(R+1n)*R+2n*R-1n)*E+2n*R*R-2n*R+1n;let m=(d-E)/2n;assert(B(m,r)>2n*E*B(d+E-1n,r-1),'sharp sufficient threshold');thresholdChecks++;}console.log({thresholdChecks});

