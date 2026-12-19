"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const mod=(a,b)=>(a%b+b)%b;
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
let chart=0,relation=0,orders=0,positive=0,axis=0,span=0;
function ok(x,what){if(!x)throw Error(what);}
for(let b=5;b<=42;b+=2)for(let p=1;p<b-2;p++)for(let q=p+1;q<b-1;q++)for(let r=q+1;r<b;r++){
 const P=[0,p,q,r,b];if(gcd(gcd(gcd(p,q),r),b)!==1)continue;
 for(let i=0;i<5;i++)for(let j=i+1;j<5;j++){
  const A=[i,j];let piv;
  if(i>0&&j<4)piv=[0,4];
  else if(i===0&&j===4)piv=[1,3];
  else if(i===0)piv=[[1,2,3].find(x=>x!==j),4];
  else piv=[0,[1,2,3].find(x=>x!==i)];
  const [v,w]=piv,n=P[w]-P[v],J=[0,1,2,3,4].filter(x=>x!==v&&x!==w);
  const C=J.map(x=>P[x]-P[v]),Ai=A.map(x=>J.indexOf(x));chart++;
  ok(Ai.every(x=>x>=0)&&gcd(C.reduce(gcd),n)===1,"primitive chart");
  for(let h=0;h<4;h++){
   const z=[h-2,1-h,h%2-1],Z=z.map(x=>x*n);
   if(h&1)for(let k=0;k<3;k++)Z[k]+=C[(k+1)%3]-C[(k+2)%3];
   const u=Array(5);for(let k=0;k<3;k++)u[J[k]]=Z[k];
   u[w]=-dot(C,Z)/n;u[v]=-Z.reduce((a,b)=>a+b,0)-u[w];
   ok(u.every(Number.isInteger)&&u.reduce((a,b)=>a+b,0)===0&&dot(P,u)===0,"exact lift");relation++;
  }
  for(let l=1;l<=n;l++)if(n%l===0){
   const N=C.map(c=>mod(c,l)),D=gcd(l,b),g=n/l;
   if(i===0&&j===4)ok(mod(N[Ai[1]]-N[Ai[0]]-b,l)===0,"endpoint coefficient difference");
   else if(i===0)ok(mod(N[Ai[0]]+b,l)===0,"fixed negative endpoint");
   else if(j===4)ok(mod(N[Ai[1]]-b,l)===0,"fixed positive endpoint");
   else {ok(n===b,"true endpoints gap");continue;}
   const F=i===0&&j===4?N[Ai[1]]-N[Ai[0]]:N[Ai[i===0?0:1]],T=i===0&&j!==4?-b:b;
   let count=0;for(let h=0;h<l;h++)if(gcd(h,l)===1&&mod(h*F-T,l)===0)count++;
   ok(count<=D&&count>0,"unit multiplier bound");orders++;
   const primitive=N.reduce(gcd);if(primitive===0)continue;
   const a=N.map(x=>x/primitive),k=[0,1,2].find(x=>!Ai.includes(x)),t=Math.abs(a[k]);
   const c=[0,0,0];
   if(t===0)c[k]=g;
   else {c[Ai[0]]=g*t;c[Ai[1]]=g*t;c[k]=-(a[Ai[0]]*c[Ai[0]]+a[Ai[1]]*c[Ai[1]])/a[k];}
   ok(c.every(Number.isInteger)&&dot(a,c)===0&&mod(dot(C,c),n)===0&&Ai.every(x=>c[x]>=0),"positive plane direction");positive++;
  }
  const s=piv[0]===1&&piv[1]===3?n:0;
  if(s&&p>=b/5&&r<=4*b/5)for(let H=1;H<=b;H++){
   let low=Math.ceil(p*H/b),high=Math.floor(r*H/b);
   if(low<=high){ok(b*low-p*H>=0&&b*high-p*H<=s*H&&high-low<=s,"span");span++;}
  }
 }
 for(let l=1;l<=b;l++)if(b%l===0){
  const Cs=P.slice(1,4),a=Cs.map(x=>mod(x,l)),g=b/l;
  if(a.every(x=>x===0))continue;
  let v=cross(a,Cs),w=cross(a,Cs.map(x=>b-x));
  v=v.map(x=>x/l);w=w.map(x=>x/l);
  const c=v.some(x=>x!==0)?v:w;
  ok(c.every(Number.isInteger)&&dot(a,c)===0&&mod(dot(Cs,c),b)===0,"endpoint axis direction");axis++;
 }
}
console.log({chart,relation,orders,positive,axis,span});
