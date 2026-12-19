"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
let cuspSamples=0,cuspFibers=0,degreeFibers=0;
function verify(p,H,W) {
  const candidates=[];
  for(let x3=0;x3<=Math.min(H,Math.floor(W/p[3]));x3++)
  for(let x4=0;x4<=Math.min(H-x3,Math.floor((W-p[3]*x3)/p[4]));x4++)
  for(let x2=0;x2<=Math.min(H-x3-x4,Math.floor((W-p[3]*x3-p[4]*x4)/p[2]));x2++) {
    const r=W-x2*p[2]-x3*p[3]-x4*p[4];
    if(r%p[1])continue;
    const x1=r/p[1],x0=H-x1-x2-x3-x4;
    if(x0>=0)candidates.push([x0,x1,x2,x3,x4]);
  }
  if(candidates.length!==2 || candidates[0].some((x,i)=>x*candidates[1][i]))
    throw Error(JSON.stringify({p,H,W,candidates}));
}
for(const b of [250007,250008,300000,350011,400009])
for(const a of [100,105,111,119,129,139]) {
  const c=1,h=Math.round(a/4+7/8);
  let p1=Math.ceil((b*h-.89*b)/a),p3=b*h-a*p1;
  for(;p3>=.86*b&&gcd(gcd(p1,p3),b)>1;p1++,p3-=a);
  if(p3<.86*b||p1<.24*b||p1>.26*b||8*a*(a+c)>=b)continue;
  const p=[0,p1,b-p1,p3,b];
  cuspSamples++;
  for(let n=Math.ceil(-a/2-a/100);n<=-a/2+a/100;n++) {
    const z=[a+n,n,c], e=-(p1*z[0]+p[2]*z[1]+p3*z[2])/b;
    const u=[-z.reduce((x,y)=>x+y,0)-e,...z,e];
    if(!u.every(Number.isSafeInteger))throw Error("nonintegral lift");
    const H=u.reduce((x,y)=>x+Math.max(0,y),0);
    const W=u.reduce((x,y,i)=>x+p[i]*Math.max(0,y),0);
    verify(p,H,W);
    cuspFibers++;
  }
}
for(let b=5;b<=42;b++)for(let k=2;k<=Math.min(9,b-2);k++)
for(let p3=b-k+1;p3<b;p3++) {
  const p=[0,1,b-k,p3,b];
  for(let U=0;U<=Math.floor((b-k-1)/k);U++) {
    const H=b-k-(k-1)*U;
    verify(p,H,b*U+H-U);
    degreeFibers++;
  }
}
if(cuspSamples!==30||cuspFibers!==65||degreeFibers!==4667)throw Error("fixture count");
console.log({cuspSamples,cuspFibers,degreeFibers});
