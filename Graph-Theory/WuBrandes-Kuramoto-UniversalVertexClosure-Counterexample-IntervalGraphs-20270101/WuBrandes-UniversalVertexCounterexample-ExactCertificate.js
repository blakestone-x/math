
"use strict";
const S=10n**24n;
function floorDiv(a,b){if(b<=0n)throw Error('bad denom');let q=a/b;return a<0n&&a%b!==0n?q-1n:q}
function ceilDiv(a,b){return -floorDiv(-a,b)}
const c=(n,d=1n)=>[floorDiv(BigInt(n)*S,BigInt(d)),ceilDiv(BigInt(n)*S,BigInt(d))];
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]];
const sub=(a,b)=>[a[0]-b[1],a[1]-b[0]];
const neg=a=>[-a[1],-a[0]];
function mul(a,b){let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]].sort((x,y)=>x<y?-1:x>y?1:0);return [floorDiv(p[0],S),ceilDiv(p[3],S)]}
function div(a,b){if(b[0]<=0n)throw Error("division nonpositive");let v=[a[0]*S,a[1]*S],l=[],h=[];for(let x of v)for(let y of b){l.push(floorDiv(x,y));h.push(ceilDiv(x,y))}return [l.reduce((a,b)=>a<b?a:b),h.reduce((a,b)=>a>b?a:b)]}
function isqrt(n){if(n<0n)throw Error("sqrt negative");let lo=0n,hi=1n;while(hi*hi<=n)hi*=2n;while(hi-lo>1n){let m=(hi+lo)/2n;if(m*m<=n)lo=m;else hi=m}return lo}
function sqrt(a){if(a[0]<0n)throw Error("sqrt negative");let l=isqrt(a[0]*S),h=isqrt(a[1]*S);if(h*h<a[1]*S)h++;return [l,h]}
const one=c(1),zero=c(0)
function sc(x,sin){let z=sin?x:one, sum=z, x2=mul(x,x), m=sin?1:0;while(m+2<=60){z=neg(div(mul(z,x2),c((m+1)*(m+2))));sum=add(sum,z);m+=2} // Taylor tolerance: 6^61/61! < 10^-24; or for odd trunc degree59 use 6^60/60!
const N=m+1;let f=1n;for(let i=2;i<=N;i++)f*=BigInt(i);let er=ceilDiv(6n**BigInt(N)*S,f);if(x[0]<-6n*S||x[1]>6n*S)throw Error("Taylor domain");return [sum[0]-er,sum[1]+er]}
function expand(a,r){return [a[0]-r[1],a[1]+r[1]]}
function str(a){return [Number(a[0])/Number(S),Number(a[1])/Number(S)]}
const C=[576315851404n,944660521043n,1542243699502n,2490747426322n,3792437880858n,4740941607677n,5338524786137n,5706869455775n].map(n=>c(n,10n**12n));
const r=c(1,100000),lam=c(1,1000);
function evalF(box){let ss=C.map(y=>expand(sc(y,true),box?r:zero)),co=C.map(y=>expand(sc(y,false),box?r:zero)),a=co.map(v=>div(v,c(4))),g=ss.map(v=>div(v,c(4))),b=[];
for(let i=0;i<7;i++){let d=sub(C[i+1],C[i]), s=expand(sc(d,true),box?mul(c(2),r):zero), q=expand(sc(d,false),box?mul(c(2),r):zero);b.push(q);a[i]=add(a[i],q);a[i+1]=add(a[i+1],q);g[i]=sub(g[i],s);g[i+1]=add(g[i+1],s)}
for(let i of [0,7]){let R=sqrt(add(c(17),mul(c(8),co[i]))),R3=mul(mul(R,R),R);g[i]=add(g[i],div(mul(c(2),ss[i]),R));a[i]=add(a[i],add(div(mul(c(2),co[i]),R),div(mul(c(8),mul(ss[i],ss[i])),R3)))}
return {a,b,g}}
const G=evalF(false).g, F=evalF(true), piv=[];
for(let i=0;i<8;i++){let p=sub(F.a[i],lam);if(i)p=sub(p,div(mul(F.b[i-1],F.b[i-1]),piv[i-1]));if(p[0]<=0n)throw Error('LDL failed');piv.push(p)}
if(G.some(x=>x[0]<-c(1,10000000000n)[1]||x[1]>c(1,10000000000n)[1]))throw Error('gradient failed')
if(F.b.some(x=>x[0]<=0n))throw Error('negative edge cosine')
const enc=a=>a.map(x=>x.toString());
const result={scale:S.toString(),N:49,center:C.map(enc),gradient:G.map(enc),shiftedPivots:piv.map(enc),edgeCosines:F.b.map(enc),lambda:enc(lam),radius:enc(r),pass:true};
console.log(JSON.stringify(result,null,2));
