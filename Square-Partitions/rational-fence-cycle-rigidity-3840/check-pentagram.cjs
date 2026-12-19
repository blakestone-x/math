"use strict";
const assert=require('node:assert/strict');
const K=10n**24n;
function floor(n,d){if(d<0n)return floor(-n,-d);return n>=0n?n/d:-((-n+d-1n)/d);}
const ceil=(n,d)=>-floor(-n,d);
const lo=(xs)=>xs.reduce((a,b)=>a<b?a:b), hi=(xs)=>xs.reduce((a,b)=>a>b?a:b);
const I=(a,b=a,d=1)=>[floor(BigInt(a)*K,BigInt(d)),ceil(BigInt(b)*K,BigInt(d))];
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=(a)=>[-a[1],-a[0]], sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>{const X=a.flatMap(x=>b.map(y=>x*y));return [floor(lo(X),K),ceil(hi(X),K)];};
const div=(a,b)=>{assert(!(b[0]<=0n&&b[1]>=0n));return [lo(a.flatMap(x=>b.map(y=>floor(x*K,y)))),hi(a.flatMap(x=>b.map(y=>ceil(x*K,y))))];};
const sq=(a)=>mul(a,a), cube=(a)=>mul(a,sq(a)), sc=(a,k)=>mul(a,I(k));
const arctan=(q,n)=>{let X=I(0); for(let j=0;j<=n;j++){const d=BigInt(2*j+1)*BigInt(q)**BigInt(2*j+1);X=add(X,I(j%2?-1:1,j%2?-1:1,d));}const j=n+1,d=BigInt(2*j+1)*BigInt(q)**BigInt(2*j+1);return add(X,j%2?I(-1,0,d):I(0,1,d));};
const pi=sub(sc(arctan(5,16),16),sc(arctan(239,8),4)); // Machin's identity.
const within=(a,b)=>assert(a[0]>=b[0]&&a[1]<=b[1]);
const z=I(3141592,3141594,10000000);
within(div(pi,I(10)),z);
const s=I(3090169,3090171,10000000),c=I(9510564,9510567,10000000);
const a=I(8090169,8090171,10000000),b=I(5877851,5877854,10000000);
for(const y of [s,a]){const t=y===s?add(sc(y,4),I(1)):sub(sc(y,4),I(1));const Q=sq(t);assert(Q[0]<5n*K&&Q[1]>5n*K);}
const sqrCheck=(x,yQuart)=>{const x0=mul([x[0],x[0]],[x[0],x[0]]),x1=mul([x[1],x[1]],[x[1],x[1]]);assert(x0[1]<yQuart[0]&&x1[0]>yQuart[1]);};
sqrCheck(c,sub(I(1),sq(s)));sqrCheck(b,sub(I(1),sq(a)));
const D=div(s,z), Dp=div(sub(mul(z,c),s),sq(z)), Dpp=div(sub(mul(sub(I(2),sq(z)),s),sc(mul(z,c),2)),cube(z));
const S2=sc(mul(s,c),2), C2=sub(sq(c),sq(s));
const Epp=sub(add(add(div(I(1),sc(cube(z),2)),div(S2,sc(sq(z),2))),div(C2,cube(z))),div(sc(S2,3),sc(sq(sq(z)),4)));
const cot=div(s,c), side=div(a,b);
const Q2=sub(add(div(mul(mul(D,sub(mul(Dpp,sq(b)),mul(D,sq(a)))),cot),I(8)),
 div(add(mul(sq(sub(mul(D,a),mul(Dp,b))),neg(cot)),mul(sq(add(mul(D,a),mul(Dp,b))),side)),I(16))),div(mul(Epp,sq(b)),I(4)));
const closure=add(mul(D,s),mul(Dp,c));
within(Q2,I(660,664,100000));within(closure,I(20533,20536,100000));
console.log('Exact interval signs pass: Q2 in (0.00660,0.00664), closure coefficient in (0.20533,0.20536).');
