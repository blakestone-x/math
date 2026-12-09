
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
function point(x){const p=trig(x[0]),q=trig(x[1]);return [[q[0][0],p[0][1]],[p[1][0],q[1][1]]];}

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
const read=require("node:fs").readFileSync;
const [meta,leaves,pairlabels,pattern]=JSON.parse(read(0,"utf8"));
assert.deepEqual(meta,[[0,3],[1,5,4,2,6],[[4,0,2],[5,1,3],[6,2,3]],[[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1],[1,0,1,0],[0,1,0,1],[0,0,1,1]],[1,2,3,2]]);
assert.equal(pattern.length,13);
const THREE=RI(3);
const cut=(r,a,b)=>[max([r[0],a]),min([r[1],b])];
const e=x=>mulN(point(dvd(x,2n))[1],2);
const AC=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])];
const cm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))];
function pass(X){
 const [a,b,c]=X,d=dvd(sub(THREE,add(add(a,mulN(b,2)),mulN(c,3))),2n);
 const A=[a,b,c,d,add(a,c),add(b,d),add(c,d)];
 if(A[0][1]<=0n||A[6][0]>=F||A.slice(1).some((x,i)=>x[1]<=A[i][0]))return 0;
 const A1=A.map(x=>cut(x,0n,F));if(A1.some(x=>x[0]>x[1]))return 0;
 const R=A1.map(x=>mul(x,UC)),Q=R.map(e),sqQ=Q.map(sq),C=R.map(x=>point(x)[0]);
 for(const [i,j,k] of pattern){
  // F(i,j)=S_k, equivalently 2*cos(k)-1=2*chord(i)*chord(j)*cos((i+j)/2).
  const w=sub(mulN(C[k],2),I);
  const t=mulN(mul(mul(Q[i],Q[j]),point(dvd(add(R[i],R[j]),2n))[0]),2);
  if(!meets(w,t))return 1;
 }
 return null;
}
const todo=[[[[0n,H[1]],[0n,H[1]],[0n,H[1]]],0]],C=Array(2).fill(0);let visits=0,depth=0;
while(todo.length){
 const [X,d]=todo.pop();visits++;depth=Math.max(depth,d);
 const k=pass(X);if(k!==null){C[k]++;continue;}
 if(d>=40||visits>100000)throw Error("unresolved angular box "+[d,X]);
 const j=[0,1,2].reduce((i,j)=>X[i][1]-X[i][0]>=X[j][1]-X[j][0]?i:j),m=(X[j][0]+X[j][1])/2n;
 const a=X.slice(),b=X.slice();a[j]=[X[j][0],m];b[j]=[m,X[j][1]];
 todo.push([a,d+1],[b,d+1]);
}
assert.deepEqual([visits,depth,C],[747,18,[77,297]]);
console.log("sole rank-two angular profile:",visits,"visits;",depth,"max depth;",C[0],"order exclusions;",C[1],"F exclusions; PASS");
