"use strict";
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;}
const gcds=a=>a.reduce(gcd,0),norm=a=>a.reduce((s,t)=>s+Math.max(0,t),0),M=h=>h<0?0:(h+1)*(h+2)*(h+3)/6;
function assert(x,m){if(!x)throw Error(m);}
function lines(A,H){const [a,b,c,d]=A.map(x=>x-A[0]);assert(a===0 && b!==0,"A");const out=[];for(let y=-H;y<=H;y++)for(let z=-H;z<=H;z++){const x=-(c*y+d*z)/b;if(!Number.isInteger(x)||Math.abs(x)>H)continue;const w=-x-y-z,U=[w,x,y,z];if(U.find(v=>v!==0)<=0||gcds(U)!==1)continue;let p=norm(U);if(p<=H)out.push([p,U]);}return out.sort((a,b)=>a[0]-b[0]);}
function size(A,h){const S=new Set();for(let i=0;i<=h;i++)for(let j=0;j<=h-i;j++)for(let k=0;k<=h-i-j;k++)S.add((h-i-j-k)*A[0]+i*A[1]+j*A[2]+k*A[3]);return S.size;}
function index(u,v){let a=[];for(let i=1;i<4;i++)for(let j=i+1;j<4;j++)a.push(u[i]*v[j]-u[j]*v[i]);return gcds(a);}
let fixtures=0,active2=0,boundary=0,forbidden=0,constructions=0,rules=0;
for(let c=3;c<=32;c++)for(let a=1;a<c;a++)for(let b=a+1;b<c;b++){if(gcds([a,b,c])!==1)continue;const A=[0,a,b,c],L=lines(A,12);fixtures++;for(let h=2;h<=12;h++){const l=L.filter(z=>z[0]<=h);if(l.length!==2)continue;active2++;const [[p,u],[q,v]]=l;assert(size(A,h)===M(h)-M(h-p)-M(h-q),"defect");assert(index(u,v)===1,"index");assert(p+q>=h+2,"threshold");if(p+q===h+2){boundary++;assert(gcd(p-1,q)===1||gcd(p,q-1)===1,"gcd boundary");}}}
for(let p=2;p<=22;p++)for(let q=2;q<=22;q++)for(let r=1;r<=Math.min(p,q)-1;r++){if(gcd(p,r)!==1||gcd(q,p-r)!==1)continue;let h=p+q-r-1;const A=[0,(p-r)*q,-r*q,(p-r)*(q-1)],L=lines(A,h);constructions++;assert(L.length===2&&L[0][0]===Math.min(p,q)&&L[1][0]===Math.max(p,q),"construct");assert(size(A,h)===M(h)-M(h-p)-M(h-q),"construct count");}
for(let h=2;h<=80;h++)for(let p=2;p<=h;p++)for(let q=p;q<=h;q++){const t=p+q-h-1;if(t<1)continue;let good=0;for(let r=1;r<=t;r++)if(gcd(p,r)===1&&gcd(q,p-r)===1)good++;let z=p*q,s=0,num=1,den=1;for(let l=2;l<=z;l++)if(z%l===0){s++;num*=l-1;den*=l;while(z%l===0)z/=l;}assert(good*den>=t*num-(2**s)*den,"sieve");rules++;}
console.log({fixtures,active2,boundary,constructions,rules});

