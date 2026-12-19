"use strict";
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;}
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
let charts=0,samples=0,fibers=0;
for(const b of [300000,310009,340000,400009]) for(let s=9;s<=13;s++) for(let a=29;a<=36;a++){
 const v=[s,s+1,1],u=[a,-a,1],N=cross(v,u);
 if(N.reduce(gcd)!==1)continue;
 const tvec=[];
 for(let t=1;t<b&&tvec.length<2;t++){
  if(gcd(t,b)!==1)continue;
  const p=N.map(x=>mod(t*x,b));
  if(p[0]*100>=23*b&&p[0]*100<=27*b&&p[1]*100>=47*b&&p[1]*100<=53*b&&p[2]*100>=77*b&&p[2]*100<=83*b)tvec.push(p);
 }
 if(tvec.length)charts++;
 for(const pp of tvec){
  samples++;
  const p=[0,...pp,b], lift=(z)=>{
   const endpoint=-dot(pp,z)/b;if(!Number.isInteger(endpoint))throw Error("nonintegral lift");
   return [-z.reduce((s,x)=>s+x,0)-endpoint,...z,endpoint];
  };
  const V=lift(v);
  if(!(V[0]<0&&V[1]>0&&V[2]>0&&V[4]<0))throw Error("v sign");
  for(let n=-1;n<=1;n++){
   const U=lift(u.map((x,i)=>x+n*v[i]));
   if(!(U[0]<0&&U[1]>0&&U[2]<0&&U[4]>0))continue;
   const H=U.reduce((s,x)=>s+Math.max(x,0),0),W=dot(U.map(x=>Math.max(x,0)),p);
   if(2*H*Math.max(...N.map(Math.abs))>=b)throw Error("determinant budget");
   verify(p,H,W);
   fibers++;
  }
 }
}
console.log({charts,samples,fibers});
