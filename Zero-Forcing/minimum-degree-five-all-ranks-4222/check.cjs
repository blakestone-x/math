'use strict';
const D=1000000000n,U=1000000000000000n;
const ff=(a,b)=>a/b,cc=(a,b)=>(a+b-1n)/b;
const min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
const mul=(a,b)=>ff(a*b,D),up=(a,b)=>cc(a*b,D);
const r=(a,b=1000n)=>D*a/b;
const B=r(109n,16n),Q=r(91n,100n),target=r(76610n,1000000n);
function series(z){const zp=ff(z*z,U);let p=z,s=0n;for(let i=0n;i<20n;i++){s+=ff(2n*p,2n*i+1n);p=ff(p*zp,U)}return s}
const ln2=series(ff(U,3n));
function F(x){if(!x)return D;let b=U+x*(U/D),a=0n;while(b>=2n*U){b/=2n;a+=ln2;}a+=series(ff((b-U)*U,b+U));return ff(D*D*a,U*x);}
let vis=0,dead=0,safe=[0,0,0],splits=0;
function test(box){
 let [[l,L],[h,H],[p,P],[z,Z]]=box;
 const s=r(468n)-L,d=r(432n)-l,a=max(0n,l-H),aa=max(0n,L-h);
 if(z>H||p>r(532n)-h-max(0n,l-H)||P<s-H)return -2;
 const pl=max(0n,r(532n)-h-p),zup=min(Z,H);
 const es=3n*P+zup+2n*d;
 const elonly=min(3n*pl+H-z+cc(L,2n),r(1596n)-2n*s+cc(L,2n));
 const Lonly=mul(mul(l,Q),F(D+cc(2n*elonly*Q,l)));
 if(Lonly>target)return 0;
 const Sonly=mul(mul(s,B),F(B+cc(2n*es*B,s)));
 if(Sonly>target)return 1;
 if(a>0n){
  const yl=D-cc(r(64n)*D,r(500n)-aa),yu=D-ff(r(64n)*D,r(500n)-a);
  const ex=2n*H+aa,el=3n*pl+H-z+cc(aa,2n);
  const ts=B+cc(2n*es*B+ex*yu,s),tl=yu+cc(ex*B+2n*el*yu,a);
  const U=mul(mul(s,B),F(ts))+mul(mul(a,yl),F(tl));
  if(U>target)return 2;
 }
 return -1;
}
const A=(a)=>{if(!a)throw Error("guard");};
let stack=[[[r(104n),r(400n)],[0n,r(532n)],[0n,r(532n)],[0n,r(532n)]]];
while(stack.length){const b=stack.pop();let t=test(b);vis++;if(t>=0){safe[t]++;continue}if(t===-2){dead++;continue}
  let i=0;for(let j=1;j<b.length;j++)if(b[j][1]-b[j][0]>b[i][1]-b[i][0])i=j;
  const [lo,hi]=b[i];const m=ff(lo+hi,2n);A(lo<m&&m<hi);const L=b.slice(),R=b.slice();L[i]=[lo,m];R[i]=[m,hi];stack.push(L,R);splits++;
}
// Integral bound Phi(117/250) via positive rational Taylor lower for exp.
const C=53981n,Uc=50000n;
A(266n**266n*16n**16n*Uc**500n<32n**32n*250n**250n*C**500n);
const num=76610n,den=1000000n;
A((24n*den**4n+24n*num*den**3n+12n*num**2n*den**2n+4n*num**3n*den+num**4n)*Uc>24n*den**4n*C);
console.log({vis,dead,safe,splits});
