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
const N0=600;
const rows=[[310,350,44,370],[350,400,53,418],[400,425,57,436],[425,450,64,459],[450,460,69,466]];
function mu(p){const a=P(p,3),b=M(R(3),M(P(p,2),M(S(one,p),P(S(one,a),2))));
const F=A(P(S(one,a),3),P(S(S(one,a),b),3));
return S(S(p,P(p,5)),M(R(2),M(P(p,4),M(S(one,p),F))));}
let intervals=0;
for(const [lo,hi,pn,mn] of rows){
 const p=R(pn,100),m=R(mn,1000),L=A(p,R(1,N0));const gap=S(mu(p),m);assert(cmp(gap,zero)>0n && cmp(M(R(4*N0),P(gap,2)),M(p,S(one,p)))>0n);
 assert(cmp(M(two,R(lo,1000)),L)>0n && cmp(m,R(hi,1000))>0n);
 for(let j=lo;j<hi;j++){
  const x=R(j,1000),y=R(j+1,1000),x2=S(one,M(two,x)),x1=S(one,x),my=S(m,y),ex=S(L,x),y1=S(one,y),y2=S(one,M(two,y));
  const lb=sum(wlog(x2,x2),wlog(M(R(-2),x1),x1),wlog(N(y),D(y,m)),wlog(N(my),D(my,m)),wlog(x,D(x,L)),wlog(ex,D(ex,L)));
  assert(cmp(lb,zero)>0n);assert(cmp(sum(M(R(N0),lb),wlog(N(one),D(L,S(L,y))),wlog(N(two),y1),wlog(one,y2)),zero)>0n,"asymptotic "+j);intervals++;
 }
}
const u=R(27,40),q=S(one,u),g=A(M(R(2),P(q,4)),M(R(4),M(u,P(q,3))));
assert(cmp(u,g)>0n && cmp(D(A(u,g),two),R(395,1000))<0n);
const Pas=[];for(let n=0;n<N0;n++){Pas[n]=[1n];for(let k=1;k<=n;k++)Pas[n][k]=(Pas[n-1]?.[k]||0n)+Pas[n-1][k-1];}
const C=(n,k)=>k>=0&&n>=k?Pas[n][k]:0n;
const P0=Array.from({length:13},(_,i)=>C(12,i)),G0=Array.from({length:13},(_,i)=>C(9,i-3)),G1=Array(13).fill(0n);
const conv=(a,b)=>{let r=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r;};
const oneBad=conv(conv([1n,3n,3n],[1n,3n,3n]),[1n,3n,3n,1n]);oneBad.forEach((y,i)=>G1[i+2]=3n*y);
const cube=a=>conv(conv(a,a),a);
const ff=cube(P0.map((x,i)=>x-G0[i])),gg=cube(P0.map((x,i)=>x-G0[i]-G1[i]));
const loss=ff.map((x,i)=>2n*(x+gg[i]));
let finite=0,adaptive=0;
for(let n=53;n<N0;n++){
 const cache=new Map();function bound(ell){if(cache.has(ell))return cache.get(ell);
  const den=C(n,ell),mean=BigInt(n)*(C(n-1,ell-1)-C(n-5,ell-5)-loss.reduce((q,x,j)=>q+x*C(n-41,ell-4-j),0n));
  const res=[mean,den];cache.set(ell,res);return res;
 }
 function pass(k,l){if(l<k||l>=n)return false;const [m,den]=bound(l);if(m<BigInt(k-1)*den)return false;
  let x=1n,y=1n;for(let i=0;i<k;i++){x*=(m-BigInt(i)*den)*BigInt(n-i);y*=den*BigInt(l-i)*BigInt(n-k-i);}return x>=y;
 }
 for(let k=Math.floor(31*n/100)+1;100*k<=46*n;k++){
  let ok=false;for(const [,,p] of rows)if(pass(k,Math.ceil(p*n/100))){ok=true;break;}
  if(!ok){for(let l=k;l<n;l++)if(pass(k,l)){adaptive++;ok=true;break;}}
  assert(ok,"finite "+n+","+k);finite++;
 }
}
console.log(JSON.stringify({intervals,finite,adaptive}));