"use strict";
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;}
function eg(a,b){if(b===0)return [Math.abs(a),Math.sign(a),0];const [g,s,t]=eg(b,a%b);return [g,t,s-Math.trunc(a/b)*t];}
const cross=(v,u)=>[v[1]*u[2]-v[2]*u[1],v[2]*u[0]-v[0]*u[2],v[0]*u[1]-v[1]*u[0]];
const dot=(v,u)=>v.reduce((s,x,i)=>s+x*u[i],0);
const mod=(x,b)=>((x%b)+b)%b;
function verify(p,H,W) {
 const out=[];
 for(let x3=0;x3<=Math.min(H,Math.floor(W/p[3]));x3++)
 for(let x4=0;x4<=Math.min(H-x3,Math.floor((W-p[3]*x3)/p[4]));x4++)
 for(let x2=0;x2<=Math.min(H-x3-x4,Math.floor((W-p[3]*x3-p[4]*x4)/p[2]));x2++) {
  const r=W-x2*p[2]-x3*p[3]-x4*p[4];
  if(r%p[1])continue;
  const x1=r/p[1],x0=H-x1-x2-x3-x4;
  if(x0>=0)out.push([x0,x1,x2,x3,x4]);
 }
 if(out.length!==2||out[0].some((x,i)=>x*out[1][i]))throw Error(JSON.stringify({p,H,W,out}));
}
const v=[5,6,1],u0=[12,-12,1],N=cross(v,u0);
const [g,s,t]=eg(N[0],N[1]), [g2,s2,t2]=eg(g,N[2]);
if(g2!==1)throw Error("nonprimitive cross");
const z=[s*s2,t*s2,t2], mid=cross(z,v);
if(dot(N,z)!==1||dot(mid,u0)!==1||dot(mid,v)!==0)throw Error("bad dual");
let fibers=0,samples=0;
for(const b of [12000000,12600000])for(const h of [1,2,3,4,5,6,10,12]){
 if(b%h)continue;
 const M=b/h;
 let x=199+13*h,p=null;
 for(let i=0;i<400000;i++){
  x=(48271*x)%2147483647;
  const rr=x%b;
  if(gcd(rr,M)!==1)continue;
  const trial=N.map((q,j)=>mod(M*mid[j]+rr*q,b));
  if(trial[0]*100>=23*b&&trial[0]*100<=27*b&&trial[1]*100>=47*b&&trial[1]*100<=53*b&&trial[2]*100>=77*b&&trial[2]*100<=83*b){p=trial;break;}
 }
 if(!p)throw Error("no chart fixture");
 if(p.reduce(gcd,b)!==1||mod(dot(u0,p),b)!==M%b)throw Error("primitive/exact order");
 const a=u0.map((y,j)=>h*y-Math.round(h*dot(u0,v)/dot(v,v))*v[j]);
 const lift=x=>{
  const e=-dot(x,p)/b;if(!Number.isInteger(e))throw Error("nonintegral lift");
  return [-x.reduce((s,y)=>s+y,0)-e,...x,e];
 };
 const V=lift(v);
 if(!(V[0]<0&&V[1]>0&&V[2]>0&&V[4]<0))throw Error("bad short signs");
 samples++;
 for(let n=-1;n<=1;n++){
  const A=lift(a.map((y,j)=>y+n*v[j]));
  if(!(A[0]<0&&A[1]>0&&A[2]<0&&A[4]>0))continue;
  const positive=A.map(y=>Math.max(0,y));
  const H=positive.reduce((s,y)=>s+y,0), W=dot(positive,[0,...p,b]);
  if(2*H*h*Math.max(...N.map(Math.abs))>=b)throw Error("determinant guard");
  verify([0,...p,b],H,W);fibers++;
 }
}
const max=4000,phi=Array.from({length:max+1},(_,i)=>i);
for(let p=2;p<=max;p++)if(phi[p]===p)for(let j=p;j<=max;j+=p)phi[j]-=phi[j]/p;
let divisorTerms=0;
for(let b=1;b<=max;b++){
 let sum=0n;for(let h=1;h<=b;h++)if(b%h===0){sum+=BigInt(phi[h]*phi[b/h]*(b/h));divisorTerms++;}
 let fit=BigInt(b)**2n;
 for(let p=2;p<=b;p++)if(phi[p]===p-1&&b%p===0)fit=fit/BigInt(p*p)*BigInt(p*p-1);
 if(sum!==fit)throw Error("lossless convolution "+b);
}
console.log({samples,fibers,moduli:max,divisorTerms});
