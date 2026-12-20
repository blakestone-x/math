"use strict";
// All numbers in interval arithmetic below are integers, with fixed denominator Q.
// Dyadic angle-coordinate bounds are exact multiples of 2^-28.
const Q=2n**65n, G=2**28;
const bn=x=>BigInt(x);
const floor=(x,y)=>x>=0n?x/y:-((-x+y-1n)/y), ceil=(x,y)=>-floor(-x,y);
const I=(n,d=1)=>[floor(bn(n)*Q,bn(d)),ceil(bn(n)*Q,bn(d))], Z=I(0),ONE=I(1);
const imin=(a,b)=>a<b?a:b, imax=(a,b)=>a>b?a:b;
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=a=>[-a[1],-a[0]], sub=(a,b)=>add(a,neg(b));
function md(x,n){n=bn(n);return [floor(x[0],n),ceil(x[1],n)];}
function mul(a,b){
 const t=a[0]*b[0],u=a[0]*b[1],v=a[1]*b[0],w=a[1]*b[1];
 return [floor(imin(imin(t,u),imin(v,w)),Q),ceil(imax(imax(t,u),imax(v,w)),Q)];
}
function inv(a){if(a[1]<0n)return neg(inv(neg(a)));if(a[0]<=0n)throw Error("nonpositive interval denominator");return [floor(Q*Q,a[1]),ceil(Q*Q,a[0])];}
const div=(a,b)=>mul(a,inv(b));
const absUp=a=>imax(-a[0],a[1]), absLow=a=>imax(0n,imax(a[0],-a[1]));
const point=x=>[x,x], upper=a=>point(a[1]), absU=a=>point(absUp(a));
function atan(n){
 let x=Z,p=bn(n);
 for(let i=0;i<40;i++){const f=I(1,bn(2*i+1)*p);x=add(x,i%2?neg(f):f);p*=bn(n)*bn(n);}
 return add(x,[0n,I(1,81n*p)[1]]);
}
const Pi=sub(mul(I(16),atan(5)),mul(I(4),atan(239))), D=div(mul(I(2),Pi),I(7));
function sc(x){
 let S=Z,C=Z,s=x,c=ONE,b=mul(x,x);
 for(let k=0;k<26;k++){
  S=add(S,s);C=add(C,c);s=neg(md(mul(s,b),(2*k+2)*(2*k+3)));c=neg(md(mul(c,b),(2*k+1)*(2*k+2)));
 }
 // Pi<22/7, so x<7 and consecutive Taylor term absolute ratios
 // in the two tails are <1. Each pointwise remainder is at most
 // the first omitted absolute term by the alternating-series estimate.
 return [add(S,[-absUp(s),absUp(s)]),add(C,[-absUp(c),absUp(c)])];
}
function cache(f){const m=new Map();return x=>{if(!m.has(x))m.set(x,f(x));return m.get(x);};}
const ang=cache(g=>mul(D,I(g,G)));
const trig=cache(g=>sc(ang(g)));
const cot=cache(g=>{const [s,c]=sc(md(ang(G+g),2));return div(c,s);});
const aa=cache(g=>{
 const [s,c]=trig(g+G),l=sub(Pi,ang(g+G));
 const a=div(add(ONE,c),mul(l,s));
 return [a,mul(a,sub(inv(l),inv(s)))];
});
if(sub(mul(trig(G)[0],trig(G)[1]),md(D,2))[0]<=0n)throw Error("monotonicity guard");
const [jS,jC]=sc(md(mul(D,I(7,5)),2));
const jensen=mul(I(2),div(jC,jS))[1];
const max=Math.max,min=Math.min;
const inp=[0,0,0,0,G,2*G], inq=[0,G,2*G,2*G,2*G,2*G];
function B(l,h){
 for(let i=1;i<6;i++){l[i]=max(l[i],l[i-1]);h[i]=min(h[i],h[i-1]+G);if(l[i]>h[i])return 0}
 for(let i=4;i>=0;i--){l[i]=max(l[i],l[i+1]-G);h[i]=min(h[i],h[i+1]);if(l[i]>h[i])return 0}
 const ul=[],uh=[],cl=[];
 let sum=0n;
 for(let i=0;i<5;i++){
  const a=max(0,l[i+1]-h[i]),b=min(G,h[i+1]-l[i]);
  ul.push(a);uh.push(b);cl.push(cot(b)[0]);
  sum+=mul(I(b,G),cot(b))[1];
 }
 sum=imin(sum,jensen);
 let mn=10n*Q;
 for(let base=0;base<5;base++){
  let can=0n;
  for(let i=0;i<4;i++)for(let j=i+1;j<5;j++){
   if(((i-base+5)%5)%2===((j-base+5)%5)%2)continue;
   let ov=max(0,min(l[i+1]+G,l[j+1])-max(h[i]+G,h[j]));
   can+=mul(I(ov,G),point(imin(cl[i],cl[j])))[0];
  }
  mn=imin(mn,can);
 }
 if(mul(D,sub(md(point(sum),2),point(mn)))[1]<I(99999,100000)[0])return 1;
 const y=l.map((a,i)=>(a+h[i])/2);
 const th=y.map((v,i)=>v+G*i), rad=y.map((v,i)=>upper(ang((h[i]-l[i])/2)));
 const sn=th.map(v=>trig(v)[0]),cs=th.map(v=>trig(v)[1]);
 const av=[],apv=[],xx=[],aw=[];
 let fc=Z,fs=Z;
 for(let i=0;i<5;i++){
  const t=y[i+1]-y[i],low=aa(ul[i]),high=aa(uh[i]),[a,ap]=aa(t);
  av.push(a);apv.push(ap);
  aw.push(point(imax(sub(low[0],a)[1],sub(a,high[0])[1])));
  xx.push(point(imax(sub(high[1],ap)[1],sub(ap,low[1])[1])));
  fc=add(fc,mul(a,sub(cs[i+1],cs[i])));
  fs=add(fs,mul(a,sub(sn[i+1],sn[i])));
 }
 let C=Z,S=Z;
 for(let j=1;j<=4;j++){
  const v=sub(av[j-1],av[j]);
  const d1c=sub(cs[j],cs[j-1]), d2c=sub(cs[j+1],cs[j]), d1s=sub(sn[j],sn[j-1]),d2s=sub(sn[j+1],sn[j]);
  const gc=sub(sub(mul(apv[j-1],d1c),mul(apv[j],d2c)),mul(v,sn[j]));
  const gs=add(sub(mul(apv[j-1],d1s),mul(apv[j],d2s)),mul(v,cs[j]));
  let err=add(aw[j-1],aw[j]);
  err=add(err,mul(add(absU(apv[j-1]),xx[j-1]),add(rad[j],rad[j-1])));
  err=add(err,mul(add(absU(apv[j]),xx[j]),add(rad[j],rad[j+1])));
  err=add(err,mul(absU(v),rad[j]));
  C=add(C,mul(add(add(add(absU(gc),err),mul(xx[j-1],absU(d1c))),mul(xx[j],absU(d2c))),rad[j]));
  S=add(S,mul(add(add(add(absU(gs),err),mul(xx[j-1],absU(d1s))),mul(xx[j],absU(d2s))),rad[j]));
 }
 if(absLow(fc)>C[1]||absLow(fs)>S[1])return 2;
 return -1;
}
function search(){
 const st=[[inp,inq,0]],cnt=[0,0,0],dep=[0,0,0];let nodes=0;
 while(st.length){const [l,h,d]=st.pop(),b=B(l,h);nodes++;if(b>=0){cnt[b]++;dep[b]=max(dep[b],d);continue}
 let w=l.map((a,i)=>h[i]-a),i=w.indexOf(max(...w));if(d>40||w[i]<=1||nodes>1000000)throw Error(JSON.stringify({l,h,d,cnt,nodes}));
 let mid=(l[i]+h[i])/2,p=l.slice(),q=h.slice();p[i]=mid;q[i]=mid;st.push([l.slice(),q,d+1],[p,h.slice(),d+1]);
 }
 return {cnt,dep,nodes};
}
console.log(JSON.stringify(search()));
