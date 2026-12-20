"use strict";
const assert=require('node:assert/strict');
const text=console.log;
const serialRows="[[200,205,268,238798],[205,210,275,243908],[210,215,281,248238],[215,220,289,253936],[220,225,296,258852],[225,230,303,263702],[230,235,310,268487],[235,240,318,273874],[240,245,325,278516],[245,250,332,283092]]";

const B=(n,k)=>{if(k<0||k>n)return 0n;let r=1n;for(let i=0;i<k;i++)r=r*BigInt(n-i)/BigInt(i+1);return r;};
const L=16, size=L+1, Z=()=>Array(size*size).fill(0n), C=n=>{let z=Z();z[0]=BigInt(n);return z;};
const mono=(i,j,c=1n)=>{let r=Z();r[i*size+j]=c;return r;};
const add=(a,b)=>a.map((x,i)=>x+b[i]), scale=(a,v)=>a.map(x=>x*BigInt(v));
const mul=(a,b)=>{let r=Z();for(let x=0;x<a.length;x++)if(a[x])for(let y=0;y<b.length;y++)if(b[y]){let i=(x/size|0)+(y/size|0),j=x%size+y%size;if(i>L||j>L)throw Error("degree");r[i*size+j]+=a[x]*b[y]}return r;};
const P=mono(1,0),U=mono(0,1),Q=add(C(1),scale(P,-1));
const hp=(a,b)=>{let r=C(1);for(let j=0;j<a;j++)r=mul(r,add(P,scale(U,-j)));for(let j=0;j<b;j++)r=mul(r,add(Q,scale(U,-j)));for(let j=a+b;j<L;j++)r=mul(r,add(C(1),scale(U,-j)));return r;};
const uni=(a,b)=>{let r=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r;};
const pn=Array.from({length:7},(_,i)=>B(6,i)),aa=Array.from({length:7},(_,i)=>B(4,i-2)),bb=[0n,2n,8n,10n,4n,0n,0n],dd=[0n,2n,4n,2n];
const va=pn.map((x,i)=>x-aa[i]),vb=va.map((x,i)=>x-bb[i]);
let a=uni(va,va),b=uni(vb,vb),d=uni(dd,dd),X=a.map((x,i)=>x+b[i]-(d[i]||0n));
let F=scale(add(hp(1,0),scale(hp(4,0),-1)),2);for(let j=0;j<X.length;j++)F=add(F,scale(hp(3+j,13-j),-3n*X[j]));
F=add(F,scale(add(hp(8,3),scale(hp(9,3),-1)),-12));
const d0=hp(0,0),f0=F.map((a,i)=>i%size===0?a:0n);
let R=add(F,scale(mul(d0,f0),-1));
if(R.some((v,i)=>i%size===0&&v)) throw Error("u div");
let V=Z();for(let i=0;i<=L;i++)for(let j=0;j<L;j++)V[i*size+j]=R[i*size+j+1];
const fac=n=>{let r=1n;for(let j=1;j<=n;j++)r*=BigInt(j);return r;};
function box(p0,p1,pden,ulo,uhi,uden){
 let G=Z();for(let i=0;i<=L;i++)for(let j=0;j<L;j++)if(V[i*size+j]){
  let c=V[i*size+j]*BigInt(pden)**BigInt(L-i)*BigInt(uden)**BigInt(L-1-j);
  for(let h=0;h<=i;h++)for(let k=0;k<=j;k++)G[h*size+k]+=c*B(i,h)*BigInt(p0)**BigInt(i-h)*BigInt(p1-p0)**BigInt(h) * B(j,k)*BigInt(ulo)**BigInt(j-k)*BigInt(uhi-ulo)**BigInt(k);
 }
 let bad=0;let mn=undefined;
 for(let i=0;i<=L;i++)for(let j=0;j<L;j++){
  let z=0n;for(let h=0;h<=i;h++)for(let k=0;k<=j;k++) if(G[h*size+k])z+=G[h*size+k]*fac(L-h)*B(i,h)*fac(h)*fac(L-1-k)*B(j,k)*fac(k);
  if(z<0n)bad++;if(mn===undefined||z<mn)mn=z;
 }
 return [bad, mn?.toString().slice(0,10)];
}

{
const gcd=(a,b)=>{if(a<0n)a=-a;for(;b;)[a,b]=[b,a%b];return a;};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return[a/g,b/g];};
const A=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const N=a=>[-a[0],a[1]], S=(a,b)=>A(a,N(b));
const M=(a,b)=>R(a[0]*b[0],a[1]*b[1]), D=(a,b)=>R(a[0]*b[1],a[1]*b[0]);

const cmp=(a,b)=>a[0]*b[1]-b[0]*a[1];
const zero=R(0),one=R(1),two=R(2),grid=10n**24n;
function atanhScaled(x){
 const [a,b]=D(S(x,one),A(x,one));let u=a,v=b,lo=0n;const n=70;
 for(let j=0;j<n;j++){lo+=2n*grid*u/(v*BigInt(2*j+1));u*=a*a;v*=b*b;}
 assert(2n*grid*u*b*b<v*BigInt(2*n+1)*(b*b-a*a));
 return [lo,lo+BigInt(n)+1n];
}
const log2=atanhScaled(two),logCache=new Map();
function log(x){
 const key=x.join("/");if(logCache.has(key))return logCache.get(key);
 assert(cmp(x,zero)>0n);let z=x,j=0;
 while(cmp(z,one)<0n){z=M(z,two);j--;}
 while(cmp(z,two)>0n){z=D(z,two);j++;}
 const [l,h]=atanhScaled(z),k=BigInt(j);
 const out=j<0?[R(l+k*log2[1],grid),R(h+k*log2[0],grid)]:[R(l+k*log2[0],grid),R(h+k*log2[1],grid)];
 logCache.set(key,out);return out;
}
const wlog=(w,x)=>M(w,log(x)[cmp(w,zero)<0n?1:0]);
const sum=(...a)=>a.reduce(A,zero);

function concaveAndEndpoints(){
const rows=JSON.parse(serialRows);
const ratp=(x,d=1000)=>R(x,d);
let logarithms=0;
const logAbs=(f,x)=>wlog(f,x);
for(let [al,ar,pp,mm] of rows){
 let a=ratp(al),b=ratp(ar),p=ratp(pp),m=ratp(mm,1000000),L=A(p,R(1,1200));
 assert(cmp(S(m,b),zero)>0n);
 assert(cmp(sum(D(one,S(L,b)),N(D(one,S(m,a))),D(two,M(S(one,b),S(one,M(two,b))))),zero)<0n);
 let em=zero;for(let i=0;i<=16;i++)em=A(em,M(R(F[i*size],2),R(p[0]**BigInt(i),p[1]**BigInt(i))));
 assert(cmp(em,m)>=0n);
 for(let r of [a,b]){
  let u=S(one,M(two,r)),v=S(one,r),mr=S(m,r),lr=S(L,r);
  const lb=sum(wlog(u,u),wlog(M(R(-2),v),v),wlog(m,m),wlog(N(mr),mr),wlog(N(L),L),wlog(lr,lr));
  assert(cmp(lb,R(1,4000))>0n);logarithms++;
 }
}
return logarithms;
}
text({largeEndpoints:concaveAndEndpoints()});
}
{
 let coeff=Array.from({length:L},(_,i)=>F[(i+1)*size]*BigInt(i+1));
 let scaled=Array(L).fill(0n);
 for(let i=0;i<L;i++)for(let j=0;j<=i;j++)scaled[j]+=coeff[i]*B(i,j)*25n**BigInt(i-j)*11n**BigInt(j)*100n**BigInt(L-1-i);
 for(let j=0;j<L;j++){
  let b=0n;
  for(let i=0;i<=j;i++)b+=scaled[i]*B(j,i)*fac(i)*fac(L-1-i);
  assert(b>0n);
 }
 assert(box(25,36,100,0,1,16)[0]===0);
 text({derivativeBernstein:16, correctionBernstein:272});
}

const fg=(n,k)=>{let r=1n;for(let j=0;j<k;j++)r*=BigInt(n-j);return r;};
const gcd=(a,b)=>{if(a<0n)a=-a;for(;b;)[a,b]=[b,a%b];return a;};
const rows=JSON.parse(serialRows);let checks=0,bad=[],adapt=0;
function fsample(n,p0){
 let l=Math.ceil(n*p0/1000), nn=2n*fg(n,16);
 let R=2n*fg(l,1)*fg(n-1,15)-2n*fg(l,4)*fg(n-4,12);
 for(let j=0;j<X.length;j++)if(X[j])R-=3n*X[j]*fg(l,3+j)*fg(n-l,13-j);
 R-=12n*(fg(l,8)*fg(n-l,3)*fg(n-11,5)-fg(l,9)*fg(n-l,3)*fg(n-12,4));
 let nm=BigInt(n)*R, d=gcd(nm,nn);
 return [l,nm/d,nn/d];
}
function fexact(n,k,data){
 let [l,nm,den]=data; if(l<k||nm<BigInt(k-1)*den)return false;
 let a=1n,b=1n,dt=den;
 for(let i=0;i<k;i++){
  a*=(nm-BigInt(i)*dt)*BigInt(n-i);
  b*=dt*BigInt(l-i)*BigInt(n-k-i);
 }
 return a>=b;
}
for(let n=16;n<1200;n++){
 const ps=rows.map(t=>t[2]);
 let data=new Map(ps.map(p=>[p,fsample(n,p)]));
 for(let k=Math.floor(n/5)+2;k<=Math.floor(n/4);k++){
  const near=rows.find(t=>t[0]*n<=1000*k&&t[1]*n>=1000*k)[2];
  let ok=fexact(n,k,data.get(near));
  if(!ok)throw Error('finite rank '+[n,k]);
  if(!ok)bad.push([n,k]);checks++;
 }
}
assert(checks===34810);text({checks});
