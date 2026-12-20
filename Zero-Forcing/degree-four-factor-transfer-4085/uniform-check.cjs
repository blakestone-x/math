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
const rows=[[833,978,166,162088],[978,1159,195,188856],[1159,1368,231,220454],[1368,1576,273,254318],[1576,1750,281,260329],[1750,1912,285,263277],[1912,2067,291,267623],[2067,2215,293,269051],[2215,2355,299,273273],[2355,2486,311,281427],[2486,2605,318,285996],[2605,2711,328,292277],[2711,2802,335,296493],[2802,2879,346,302809],[2879,2941,350,305009],[2941,2990,356,308211],[2990,3028,361,310786],[3028,3057,366,313276],[3057,3079,371,315679],[3079,3095,372,316149],[3095,3100,372,316149]];
const N0=750;let windows=0;
for(let j=0;j<rows.length;j++){
 const [lo,hi,lp,mm]=rows[j];
 if(j)assert(lo===rows[j-1][1]);
 const x=j?R(lo,10000):R(1,12), y=R(hi,10000),L=R(lp,1000),m=R(mm,1000000), t0=S(L,R(1,N0));
 const a=t=>M(P(t,4),S(R(4),M(R(3),t)));
 assert(cmp(M(P(L,3),S(R(16),M(R(15),L))),one)<0n);
 assert(cmp(L,R(4*(N0-4),7*N0-24))<0n);
 assert(cmp(S(t0,a(t0)),m)>0n);
 assert(cmp(M(two,x),L)>0n && cmp(m,y)>0n);
 const x2=S(one,M(two,x)),x1=S(one,x),my=S(m,y),ex=S(L,x),y1=S(one,y),y2=S(one,M(two,y));
 const lb=sum(wlog(x2,x2),wlog(M(R(-2),x1),x1),wlog(N(y),D(y,m)),wlog(N(my),D(my,m)),wlog(x,D(x,L)),wlog(ex,D(ex,L)));
 assert(cmp(lb,zero)>0n);
 assert(cmp(sum(M(R(N0),lb),wlog(N(one),D(L,S(L,y))),wlog(N(two),y1),wlog(one,y2)),zero)>0n,"window "+j);windows++;
}
const B=[];for(let n=0;n<N0;n++){B[n]=[1n];for(let k=1;k<=n;k++)B[n][k]=(B[n-1]?.[k]||0n)+B[n-1][k-1];}
const C=(n,k)=>k>=0&&n>=k?B[n][k]:0n;
const out=[];for(const rooted of [false,true]){ let init=0,markov=0,jensen=0;
for(let n=5;n<N0;n++)for(let k=1;100*k<=31*n;k++){
 const path=C(n-k-(rooted?0:1),k),all=C(n,k),den=5n*C(n,5);
 if(all-4n*BigInt(n-(rooted?1:0))*C(n-5,k-4)>=path){init++;continue;}
 let ok=false;
 for(let l=k;l<n;l++){
  const num=4n*C(l,4)*BigInt(n-l)+5n*C(l,5),T=BigInt(l-k+1)*den;
  if((T-BigInt(n)*num)*all>=T*C(l,k)*path){markov++;ok=true;break;}
  const t=BigInt(l)*den-BigInt(n)*num; if(t<BigInt(k-1)*den)continue;
  let u=1n,v=1n;for(let i=0;i<k;i++){u*=(t-BigInt(i)*den)*BigInt(n-i);v*=den*BigInt(l-i)*BigInt(n-k-(rooted?0:1)-i);}
  if(u>=v){jensen++;ok=true;break;}
 }
 assert(ok,"finite "+n+","+k);
}
out.push({rooted,init,markov,jensen});}
console.log(JSON.stringify({windows,out}));