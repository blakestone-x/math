"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>{if(a<0n)a=-a;for(;b;)[a,b]=[b,a%b];return a;};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return[a/g,b/g];};
const A=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const N=a=>[-a[0],a[1]], S=(a,b)=>A(a,N(b));
const M=(a,b)=>R(a[0]*b[0],a[1]*b[1]), D=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
const P=(a,j)=>R(a[0]**BigInt(j),a[1]**BigInt(j));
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
const L=R(107,200),m=R(2047,5000),t0=S(L,R(1,150)),q=S(one,L);
const a=t=>M(P(t,5),S(R(5),M(R(4),t)));
assert(cmp(M(P(L,4),S(R(25),M(R(24),L))),one)<0n);
assert(cmp(L,R(5*(150-5),9*150-40))<0n);
assert(cmp(S(t0,a(t0)),m)>0n);
assert(cmp(D(L,S(L,R(409,1000))),R(5))<0n);
let intervals=0;
for(let j=349;j<409;j++){
 const x=R(j,1000),y=R(j+1,1000),x2=S(one,M(two,x)),x1=S(one,x),my=S(m,y),ex=S(L,x);
 const lb=sum(wlog(x2,x2),wlog(M(R(-2),x1),x1),wlog(N(y),D(y,m)),wlog(N(my),D(my,m)),wlog(x,D(x,L)),wlog(ex,D(ex,L)));
 assert(cmp(lb,R(19,1000))>0n,"interval "+j);intervals++;
}
const B=[];for(let n=0;n<150;n++){B[n]=[1n];for(let k=1;k<=n;k++)B[n][k]=(B[n-1]?.[k]||0n)+B[n-1][k-1];}
const C=(n,k)=>k>=0&&n>=k?B[n][k]:0n;
let finite=0;
for(let n=6;n<150;n++)for(let k=Math.ceil(349*n/1000);1000*k<=409*n;k++){
 let ok=false;const den=6n*C(n,6);
 for(let l=k;l<n;l++){
  const num=5n*C(l,5)*BigInt(n-l)+6n*C(l,6),s=BigInt(l)*den-BigInt(n)*num;
  if(s<BigInt(k-1)*den)continue;
  let x=1n,y=1n;for(let i=0;i<k;i++){x*=(s-BigInt(i)*den)*BigInt(n-i);y*=den*BigInt(l-i)*BigInt(n-k-1-i);}
  if(x>=y){ok=true;break;}
 }
 assert(ok,"finite "+n+","+k);finite++;
}
console.log(JSON.stringify({intervals,finite}));