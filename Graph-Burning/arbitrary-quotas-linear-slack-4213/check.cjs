'use strict';
const A=b=>{if(!b)throw Error('assert')};
const tri=x=>x*(x+1n)/2n;
function pop(x){let q=0;for(;x;x&=x-1)q++;return q;}
function sums(a){return Array.from({length:1<<a.length},(_,s)=>a.reduce((t,x,i)=>t+(s>>i&1?x:0n),0n));}
function guard(n,h,q,s){
 const c=q.length,C=BigInt(c),nn=1<<c,all=nn-1,ell=2048n*C**3n,R=2n*ell*(C-1n),W=n/(64n*C*C),m=n-BigInt(h.length);
 const f=(r,holes)=>{if(!r)return 0n;let z=r;for(let x of holes){if(x<=z)z++;else break;}return z;};
 const pre=(r,holes)=>{const z=f(r,holes);return tri(z)-holes.filter(x=>x<=z).reduce((a,b)=>a+b,0n);};
 const Q=sums(q),S=sums(s),anchor=q.indexOf(q.reduce((a,b)=>a>b?a:b)),v=1<<anchor;
 A(Q[all]===m&&S[all]===pre(m,h));
 const d=Q.map((q,j)=>S[j]-pre(q,h));A(d.every((x,j)=>j===0||j===all||x>=R*n));
 const near=d.map(x=>32n*C*C*x<=n*n);
 const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b;
 let K=0n,J=m,cross=0;
 for(let i=0;i<nn;i++)if(near[i])if(i&v)J=min(J,Q[i]);else K=max(K,Q[i]);
 for(let i=0;i<nn;i++)if(near[i])for(let j=0;j<i;j++)if(near[j]&&(i&j)&&(i&~j)&&(j&~i))cross++;
 A(8n*C*(J-K)>=3n*n&&W>0n);
 const lo=f(K+1n,h),hi=lo+W-1n;
 A(hi<=f(J,h));
 const inH=h.filter(x=>x>=lo&&x<=hi);
 const guardsCount=2n*ell*(C-1n),mid2=lo+hi;
 const extH=h.filter(x=>x<lo||x>hi);
 const winSum=tri(hi)-tri(lo-1n)-inH.reduce((a,b)=>a+b,0n);
 const winN=W-BigInt(inH.length);
 const sumsByGuard=Array(c).fill(0n),countsByGuard=Array(c).fill(0n);
 // A compressed central placement that avoids the fixture holes.
 let g=mid2/2n-guardsCount/2n;
 for(let i=0;i<c;i++)if(i!==anchor){const z=g+2n*ell-1n;A(g>=lo&&z<=hi&&!inH.some(x=>g<=x&&x<=z));A(4n*(mid2-2n*g)<=W&&4n*(2n*z-mid2)<=W);countsByGuard[i]=2n*ell;sumsByGuard[i]=tri(z)-tri(g-1n);g=z+1n;}
 countsByGuard[anchor]=winN-guardsCount;
 sumsByGuard[anchor]=winSum-sumsByGuard.reduce((a,b)=>a+b,0n);
 const extPre=r=>{if(!r)return 0n;const p=lo-1n-BigInt(extH.filter(x=>x<lo).length); if(r<=p)return pre(r,h);return pre(r+winN,h)-winSum;};
 const xq=sums(countsByGuard),xs=sums(sumsByGuard);
 for(let j=0;j<nn;j++){A(xq[j]<=Q[j]);A(S[j]-xs[j]>=extPre(Q[j]-xq[j]));}
 return [cross,K,J,W,lo,extH.length];
}
let count=0,cross=0;
for(let t=0;t<30;t++){
 const c=5n,ell=2048n*c**3n,R=2n*ell*(c-1n),Q=8n*R,n=300000000000n+100000000n*BigInt(t),holes=[2n, n-2n];
 if(t%2)holes.push(3n*Q+30n,3n*Q+41n);
 holes.sort((a,b)=>a<b?-1:1);
 const m=n-BigInt(holes.length),z=Q*n/4n,remain=tri(n)-holes.reduce((a,b)=>a+b,0n)-3n*z;
 const p=(m-3n*Q)/2n;
 const r=guard(n,holes,[Q,Q,Q,p,p],[z,z,z,remain/2n,remain-remain/2n]);A(r[0]>0);cross+=r[0];count++;
}
let state=22125,groups=0,comparisons=0;
const rng=n=>((state=Math.imul(state,1664525)+1013904223)>>>8)%n;
for(let t=0;t<350;t++){
 const c=2+rng(5),n=12+rng(32),pool=Array.from({length:n},(_,i)=>i+1).filter(_=>rng(10)>1).map(BigInt),q=Array(c).fill(0n),s=Array(c).fill(0n);
 for(const x of pool){const i=rng(c);q[i]++;s[i]+=x;}
 const Q=sums(q),S=sums(s),L=[0n];for(const x of pool)L.push(L.at(-1)+x);
 const d=Q.map((q,i)=>S[i]-L[Number(q)]);A(d.every(x=>x>=0n));
 const anchor=1<<q.indexOf(q.reduce((a,b)=>a>b?a:b));const near=x=>32n*BigInt(c*c)*x<=BigInt(pool.length)**2n;
 for(let u=0;u<d.length;u++){groups++;for(let v=0;v<d.length;v++){
   A(d[u]+d[v]-d[u&v]-d[u|v]>=Q[u&~v]*Q[v&~u]);comparisons++;
   if(!(u&anchor)&&(v&anchor)&&near(d[u])&&near(d[v]))A(8n*BigInt(c)*(Q[v]-Q[u])>=3n*BigInt(pool.length));
 }}
}
console.log({count,cross,groups,comparisons});