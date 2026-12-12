// Node.js >=16. Exact one-point/orbit test for a full regular nonagon.
// BigInt fixed-point intervals are outward rounded; field equalities
// are checked exactly in Q[c]/(c^3-3c+1).
"use strict";
const W=10n**30n;
const dep=n=>[BigInt(n)*W,BigInt(n)*W];
function ck(test,msg){if(!test)throw Error(msg);}
const imin=a=>a.reduce((x,y)=>x<y?x:y),imax=a=>a.reduce((x,y)=>x>y?x:y);
function fd(a,b){ck(b!==0n,"zero divisor");if(b<0n)return fd(-a,-b);let q=a/b;if(a%b<0n)q--;return q;}
const cd=(a,b)=>-fd(-a,b);
const ia=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=a=>[-a[1],-a[0]], is=(a,b)=>ia(a,neg(b));
function im(a,b){const z=a.flatMap(x=>b.map(y=>x*y));return [fd(imin(z),W),cd(imax(z),W)];}
function id(a,b){
 ck(b[0]>0n||b[1]<0n,"interval divisor straddles zero");
 const lo=a.flatMap(x=>b.map(y=>fd(x*W,y))), hi=a.flatMap(x=>b.map(y=>cd(x*W,y)));
 return [imin(lo),imax(hi)];
}
function rootfloor(n){
 ck(n>=0n,"negative square-root endpoint");
 let lo=0n,hi=1n;while(hi*hi<=n)hi*=2n;
 while(hi-lo>1n){const m=(lo+hi)>>1n;if(m*m<=n)lo=m;else hi=m;}
 return lo;
}
function ir(a){
 ck(a[0]>=0n,"square-root interval has negative lower endpoint");
 const x=rootfloor(a[0]*W),y=rootfloor(a[1]*W);
 return [x,y*y===a[1]*W?y:y+1n];
}
const dj=(a,b)=>a[1]<b[0]||b[1]<a[0];
const cv=n=>[BigInt(n),0n,0n], ca=(a,b)=>a.map((c,i)=>c+b[i]), cs=(a,b)=>a.map((c,i)=>c-b[i]);
function cm(a,b){
 let t=Array(5).fill(0n);for(let i=0;i<3;i++)for(let j=0;j<3;j++)t[i+j]+=a[i]*b[j];
 for(let i=4;i>=3;i--){t[i-2]+=3n*t[i];t[i-3]-=t[i];}
 return t.slice(0,3);
}
const zero=a=>a.every(t=>t===0n), eq=(a,b)=>zero(cs(a,b)), sq=a=>cm(a,a);
const c=[0n,1n,0n];
const p=n=>n*n*n-3n*n*W*W+W*W*W;
let L=W,U=2n*W;
ck(p(L)<0n&&p(U)>0n,"c bracketing failed");
while(U-L>1n){const m=(L+U)>>1n;if(p(m)<0n)L=m;else U=m;}
const C=[L,U];
function emb(a){
 let z=dep(0);for(let i=2;i>=0;i--)z=ia(im(z,C),dep(a[i]));
 return z;
}
const S=[cv(2),c];
while(S.length<5)S.push(cs(cm(c,S.at(-1)),S.at(-2)));
const old=S.slice(1).map(s=>cs(cv(2),s)), oldI=old.map(emb), SI=S.map(emb);
function distinctLower(I){
 let end=null,n=0;
 for(const [l,u] of I.slice().sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0))
  if(end===null||l>end){end=u;n++;}
 return n;
}
const novel=I=>I.filter(z=>oldI.every(w=>dj(z,w)));
function qa(s,b,t){return ca(cs(sq(t),cm(s,t)),b);}
function duplicates(a,b){
 // Called only for overlapping root intervals. If polynomial pairs
 // differ, the only possible common root is A/B from subtraction.
 if(eq(a.s,b.s))return eq(a.b,b.b)&&a.sign===b.sign;
 const A=cs(b.b,a.b),B=cs(b.s,a.s),AB=cm(A,B),B2=sq(B);
 for(const p of [a,b]){
  if(!zero(ca(cs(sq(A),cm(p.s,AB)),cm(p.b,B2))))return false;
 }
 const Q=id(emb(A),emb(B));
 for(const p of [a,b]){
  ck(!dj(Q,p.I),"equal algebraic root fails to meet selected interval");
  if(p.other!==null)ck(dj(Q,p.other),"overlap fails to isolate selected root");
 }
 return true;
}
let raw=0,prunedComplex=0,onCircle=0,dup=0;const T=[];
for(const s of S)for(const w of old){
 const b=cs(cv(1),w),D=cs(sq(s),cm(cv(4),b)),J=emb(D);
 if(J[1]<0n){prunedComplex++;continue;}
 ck(zero(D)||J[0]>0n,"discriminant sign unresolved");
 const R=zero(D)?dep(0):ir(J), I=emb(s);
 const lo=id(is(I,R),dep(2)),hi=id(ia(I,R),dep(2));
 ck(zero(D)||dj(lo,hi),"distinct roots not isolated");
 for(const sign of (zero(D)?[1]:[-1,1])){
  raw++;
  const row={s,b,sign,I:sign<0?lo:hi,other:zero(D)?null:sign<0?hi:lo};
  if([-1,0,1].some(j=>zero(qa(s,b,cv(j)))&&!dj(row.I,dep(j)))){onCircle++;continue;}
  const overlaps=T.filter(o=>!dj(o.I,row.I));
  if(overlaps.length){
   ck(overlaps.length===1&&duplicates(overlaps[0],row),"unresolved duplicate");
   dup++;continue;
  }
  const t=row.I,t2=im(t,t);
  row.levels=SI.map(p=>is(ia(dep(1),t2),im(t,p)));
  row.orbit=oldI.map(w=>im(w,t2));
  T.push(row);
 }
}
let minPair=9,minOrbit=9,pairs=0;
for(let i=0;i<T.length;i++){
 const row=T[i];
 minOrbit=Math.min(minOrbit,distinctLower(novel([...row.levels,...row.orbit])));
 for(let j=i+1;j<T.length;j++){
  pairs++;minPair=Math.min(minPair,distinctLower(novel([...row.levels,...T[j].levels])));
 }
}
ck(T.length===29&&pairs===406&&minPair>=5&&minOrbit>=5,"nonagon obstruction not certified");
console.log(JSON.stringify({raw,prunedComplex,onCircle,dup,types:T.length,pairs,minPair,minOrbit}));
