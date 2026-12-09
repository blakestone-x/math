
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

const halfAngle=x=>dvd(x,2n);
const F3=(a,b)=>add(sub(sub(RI(3),mulN(point(a)[0],2)),mulN(point(b)[0],2)),mulN(point(add(a,b))[0],2));
// cosine(difference/2) for d interval possibly negative.
function absInt(r){if(valid(r))return [0n,max([-r[0],r[1]])];return r[1]<0n?neg(r):r;}
function G(a,b,c){
 const s=point(halfAngle(b))[1],t=point(halfAngle(absInt(sub(a,c))))[0];
 return add(I,sub(mulN(sq(s),4),mulN(mul(s,t),4)));
}
const pAdd=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])];
const pMul=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))];
function extra(a,b,c,K){
 const negCos=A=>{const p=point(A);return [neg(p[0]),p[1]];};
 const T=[a,b,c].map(negCos),v=[];let p=[Z,Z],e=[I,Z];
 for(let i=0;i<9;i++){v.push(p);p=pAdd(p,e);e=pMul(e,T[i%3]);}
 const D=norm(v[2]),yy=mulN(v[2][1],2);
 if(valid(yy))return null;
 const smallest=min(K.map(z=>z[0]));let count=0;
 for(const i of K)for(const j of K)for(const k of K){
   const X=dvd(sub(add(I,i),j),2n),Y=dvi(sub(sub(add(D,i),k),mulN(mul(X,v[2][0]),2)),yy);
   const W=[X,Y];if(!meets(norm(W),i))continue;
   const Q=v.map(x=>norm(V(W,x)));
   if(Q.every(z=>z[1]>=smallest&&K.some(r=>meets(r,z))))count++;
 }
 return count;
}
const todo=[[[0n,RI(35,100)[1]],[0n,RI(105,100)[1]],0]];
let visits=0,depth=0,C=Array(5).fill(0),maxextras=0;
while(todo.length){
 let [a,b,d]=todo.pop(),c=sub(UC,add(a,b));visits++;depth=Math.max(depth,d);
 if(b[1]<=a[0]||c[1]<=b[0]){C[0]++;continue;}
 c=[max([c[0],b[0]]),min([c[1],UC[1]])];
 if(!valid(sub(G(a,c,b),S(point(c))))){C[1]++;continue;}
 const F=F3(b,c);
 if(!valid(sub(G(b,a,c),F))){C[2]++;continue;}
 if(d>=32){
  const K=[S(point(a)),S(point(b)),S(point(c)),F3(a,b),F3(a,c),F,G(a,b,c),I];
  const n=extra(a,b,c,K);
  if(n!==null&&n<=7){maxextras=Math.max(maxextras,n);C[3]++;continue;}
 }
 if(d>=47||visits>300000)throw Error("unresolved "+String([a,b,c,d]));
 if(a[1]-a[0]>b[1]-b[0]){
  const m=(a[0]+a[1])/2n;todo.push([[a[0],m],b,d+1],[[m,a[1]],b,d+1]);
 }else{
  const m=(b[0]+b[1])/2n;todo.push([a,[b[0],m],d+1],[a,[m,b[1]],d+1]);
 }
}
console.log("periodic distinct C9",visits,depth,C.join(","),"max extra assignments",maxextras);
