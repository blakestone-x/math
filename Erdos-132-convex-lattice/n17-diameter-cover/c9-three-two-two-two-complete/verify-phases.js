"use strict";
// Outward one-phase C9 block proof, multiplicities (6,1,1,1).
// Four reflected scarce-novelty rows: exact directed phase cover + finite extension.
const F=10n**27n,Z=[0n,0n],I=[F,F],T=[2n*F,2n*F],H=[F/2n,F/2n];
const flo=(n,d)=>{if(d<0n)return flo(-n,-d);return n>=0n?n/d:-((-n+d-1n)/d);},cei=(n,d)=>-flo(-n,d);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const min=x=>x.reduce((a,b)=>a<b?a:b),max=x=>x.reduce((a,b)=>a>b?a:b),valid=x=>x[0]<=0n&&x[1]>=0n;
const meets=(x,y)=>x[0]<=y[1]&&y[0]<=x[1];
const mul=(a,b)=>{let t=a.flatMap(x=>b.map(y=>x*y));return [flo(min(t),F),cei(max(t),F)];};
const dvi=(a,b)=>{if(valid(b))throw Error("zero denominator");return [min(a.flatMap(x=>b.map(y=>flo(x*F,y)))),max(a.flatMap(x=>b.map(y=>cei(x*F,y))))];};
const dvd=(r,n)=>[flo(r[0],n),cei(r[1],n)];
const sq=x=>{let a=mul(x,x);return valid(x)?[0n,a[1]]:a;};
function isqrt(x){if(x<0n)throw Error("sqrt negative");if(x===0n)return 0n;let z=1n<<BigInt(Math.ceil(x.toString(2).length/2));while(true){let y=(z+x/z)/2n;if(y>=z)return z;z=y;}}
function sqrt(r){let lo=isqrt((r[0]>0n?r[0]:0n)*F),hi=isqrt(r[1]*F);if(hi*hi!==r[1]*F)hi++;return [lo,hi];}
const cache=new Map();
function trig(p){
 if(cache.has(p))return cache.get(p);
 const x=[p,p],x2=sq(x);
 let c=I,s=x,tc=I,ts=x,upper;
 for(let k=1n;k<=14n;k++){
   tc=dvd(mul(tc,x2),(2n*k-1n)*(2n*k));ts=dvd(mul(ts,x2),(2n*k)*(2n*k+1n));
   c=k%2n?sub(c,tc):add(c,tc);s=k%2n?sub(s,ts):add(s,ts);
   if(k===13n)upper=[c[0],s[0]];
 }
 const r=[[upper[0],c[1]],[upper[1],s[1]]];cache.set(p,r);return r;
}
function point(x){
 // All arguments lie in [0,pi], with only one possible sine maximum.
 const p=trig(x[0]),q=trig(x[1]),pi2=dvd(mulN(UC,3),2n);
 const hh=x[0]<=pi2[1]&&pi2[0]<=x[1]?F:max([p[1][1],q[1][1]]);
 return [[q[0][0],p[0][1]],[min([p[1][0],q[1][0]]),hh]];
}

const V=(x,y)=>[sub(x[0],y[0]),sub(x[1],y[1])], norm=x=>add(sq(x[0]),sq(x[1]));
const det=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const S=p=>sub(T,mul(T,p[0]));

const RI=(a,b=1)=>[flo(BigInt(a)*F,BigInt(b)),cei(BigInt(a)*F,BigInt(b))];
const mulN=(x,k)=>[x[0]*BigInt(k),x[1]*BigInt(k)];
const dot=(x,y)=>add(mul(x[0],y[0]),mul(x[1],y[1]));
function arct(q){
 q=BigInt(q);let I=[0n,0n],U=0n;
 for(let k=0n;k<=33n;k++){
   const den=(2n*k+1n)*q**(2n*k+1n);
   const v=[flo(F,den),cei(F,den)];
   I=k%2n?sub(I,v):add(I,v);
   if(k===32n)U=I[1];
 }
 return [I[0],U];
}
const UC=dvd(sub(mulN(arct(5),16),mulN(arct(239),4)),3n);


const assert=require("node:assert/strict");
const data=JSON.parse(require("node:fs").readFileSync(0,"utf8"));
assert.equal(data.length,338);
const ONE=[I,Z],ZERO=[Z,Z];
const ca=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],cv=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])];
const cm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))];
const clip=(a,b)=>[max([a[0],b[0]]),min([a[1],b[1]])];
function build(w){
 const F=[],T=[],fi=[],gi=[],ff=new Map(),gg=new Map();
 for(let i=0;i<9;i++){
  const a=w[i],b=w[(i+1)%9],c=w[(i+2)%9],X=[Math.min(a,b),Math.max(a,b)],Y=[Math.min(a,c),b,Math.max(a,c)];
  if(!ff.has(String(X))){ff.set(String(X),F.length);F.push(X);}
  if(!gg.has(String(Y))){gg.set(String(Y),T.length);T.push(Y);}
  fi.push(ff.get(String(X)));gi.push(gg.get(String(Y)));
 }
 return {F,T,fi,gi};
}
const ee=x=>mulN(point(dvd(x,2n))[1],2);
const TH=RI(3);
function row(k){
 const [w,old,lab]=data[k],M=build(w),counts=[0,0,0,0];
 for(const x of w)counts[x]++;
 const P=counts.slice(0,3).map((_,i)=>counts.slice(i).reduce((a,b)=>a+b,0));
 const todo=[[[[0n,dvd(TH,BigInt(P[0]))[1]],[0n,dvd(TH,BigInt(P[1]))[1]],[0n,dvd(TH,BigInt(P[2]))[1]]],0]];
 const C=Array(4).fill(0);let visits=0,depth=0;
 while(todo.length){
  let [A,d]=todo.pop();visits++;depth=Math.max(depth,d);
  const v=dvd(sub(TH,A.map((x,i)=>mulN(x,counts[i])).reduce(add,Z)),BigInt(counts[3]));
  const T=A.concat([v]);
  if(T[0][1]<=0n||v[0]>=F||T.slice(1).some((x,i)=>x[1]<=T[i][0])){C[0]++;continue;}
  let R=T.map(x=>clip(x,[0n,F]));if(R.some(x=>x[0]>x[1])){C[0]++;continue;}
  R=R.map(x=>mul(x,UC));
  const D=R.map(ee),S=D.map(sq),K=Array(7).fill(null),P=[];
  old.forEach((x,i)=>{K[x]=S[i];});
  let e=ONE,q=ZERO;
  for(const i of w){
   P.push(q);q=ca(q,e);const z=point(R[i]);e=cm(e,[neg(z[0]),z[1]]);
  }
  if(!q.every(valid)){C[1]++;continue;}
  const B=M.F.map(([a,b])=>sub(I,mulN(mul(mul(D[a],D[b]),point(dvd(add(R[a],R[b]),2n))[0]),2)));
  B.push(...M.T.map(([a,b,c])=>add(add(S[a],S[c]),mulN(mul(mul(D[a],D[c]),point(add(R[b],dvd(add(R[a],R[c]),2n)))[0]),2))));
  let ok=true;for(let i=0;i<B.length;i++){
   const j=lab[i];let z=clip(B[i],[0n,F]);if(K[j])z=clip(K[j],z);
   if(z[0]>z[1]){ok=false;break;}K[j]=z;
  }
  if(!ok){C[2]++;continue;}
  if(K.some((x,i)=>x&&K.slice(i+1).some(y=>y&&x[0]>=y[1]))){C[3]++;continue;}
  if(d>=30||visits>=500000)throw Error("unresolved angular profile "+[k,w.join(""),d,A]);
  const j=[0,1,2].reduce((i,j)=>A[i][1]-A[i][0]>=A[j][1]-A[j][0]?i:j),m=(A[j][0]+A[j][1])/2n;
  const a=A.slice(),b=A.slice();a[j]=[A[j][0],m];b[j]=[m,A[j][1]];
  todo.push([a,d+1],[b,d+1]);
 }
 return [visits,depth,C];
}
const total=[0,0,[0,0,0,0]];
for(let i=0;i<data.length;i++){
 const [v,d,C]=row(i);
 total[0]+=v;total[1]=Math.max(total[1],d);
 C.forEach((c,j)=>total[2][j]+=c);
}
assert.deepEqual(total,[24246,19,[1301,2,10713,276]]);
console.log("all 338 core profiles excluded;",total[0],"boxes; max depth",total[1],"; terminal cuts order/closure/labels/palette-order",...total[2]);
