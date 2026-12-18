'use strict';
const Q=2**26,Qb=BigInt(Q),D=10n**18n,LOW=384,B=1024,OUT=2**19,POS=2**15,IT=1250;
const cd=(a,b)=>(a+b-1n)/b;
function sq(n){let x=1n<<BigInt(Math.ceil(n.toString(2).length/2)); for(;;){const y=(x+n/x)/2n;if(y>=x)return x;x=y;}}
const rt=sq(2n*D*D),rhoL=3n*D-2n*(rt+1n),rhoU=3n*D-2n*rt;
if(!(rt*rt<2n*D*D&&(rt+1n)**2n>2n*D*D))throw Error('sqrt2 enclosure');
function at(p){let l=0n,u=0n;for(let j=0;j<30;j++){
 const z=BigInt(2*j+1)*p**BigInt(2*j+1),a=D/z,b=cd(D,z);
 if(j%2){l-=b;u-=a;}else{l+=a;u+=b;}
}
const e=cd(D,61n*p**61n);return[l-e,u+e];}
const a0=at(5n),a1=at(239n),piL=16n*a0[0]-4n*a1[1],piU=16n*a0[1]-4n*a1[0],mL=D*D-rhoU**2n,mU=D*D-rhoL**2n;
// c0 sqrt(pi) = sqrt(1-rho^2)/sqrt(2*pi) is in (.3930,.3931).
if(!(3930n**2n*2n*piU*D<10000n**2n*mL&&3931n**2n*2n*piL*D>10000n**2n*mU))throw Error('Gaussian constants');
if(!(25n*D*D<26n*mL))throw Error('alpha bound');
// c0 beta = sqrt(1-rho^2)(1+rho)/(4pi) < .093.
if(!(1000000n*mU*(D+rhoU)**2n<(372n*piL)**2n*D*D))throw Error('beta bound');
const sl=D-cd(D*D,rt),su=D-D*D/(rt+1n);
const p0l=2n*D-(rt+1n),p0u=2n*D-rt;
const fL=[D,rhoL],fU=[D,rhoU];
let pwl=rhoL,pwu=rhoU,dp=1n,v0=0n,v1=1n;
for(let n=2;n<=B+LOW;n++){
  pwl*=rhoL;pwu*=rhoU;dp*=D;
  const z=3n*BigInt(2*n-3)*v1-BigInt(n-3)*v0;if(n>=3&&z%BigInt(n)!==0n)throw Error('Schroeder integer');
  const a=n===2?1n:z/BigInt(n);[v0,v1]=[v1,a];
  fL.push(2n*a*pwl/dp);fU.push(cd(2n*a*pwu,dp));
}
const lowV=[],tail=cd(D,8n*BigInt(B)**2n);
for(let k=0;k<=LOW;k++){
 let l=0n,u=0n;for(let j=0;j<=B;j++){l+=fL[j]*fL[j+k];u+=fU[j]*fU[j+k];}
 if(k===0){l-=D*D;u-=D*D;}lowV.push([l/D,cd(u,D)+tail]);
}
const lowT=[[0n,0n],[ (D-lowV[0][1])/2n, cd(D-lowV[0][0],2n)]];
for(let m=2;m<=LOW;m++){const p=lowT.at(-1);lowT.push([p[0]-lowV[m-1][1],p[1]-lowV[m-1][0]]);}
const cache=new Map();
function sv(m){
 const hit=cache.get(m);if(hit)return hit;
 const n=BigInt(m-1),r=sq(n*D*D),s=sq((2n*n-1n)*D*D/2n);
 const Tu=cd(3931n*D*D,10000n*s);
 const Tl=3930n*D*D/(10000n*(r+1n))-cd(204412n*D*D*2n,1000000n*(2n*n+1n)*s)-cd(93n*D,1000n*n);
 const Vu=cd(3931n*D*D,10000n*(2n*n+1n)*s);
 const Vl=3930n*D*D/(10000n*(2n*n+1n)*(r+1n))-cd(306618n*D*D*4n,1000000n*(2n*n+1n)*(2n*n+3n)*s)-cd(93n*D,1000n*n*(n+1n));
 const z=[[Tl>0n?Tl:0n,Tu],[Vl>0n?Vl:0n,Vu]];cache.set(m,z);return z;
}
const T=m=>m<=LOW?lowT[m]:sv(m)[0], V=m=>m<=LOW?lowV[m]:sv(m)[1];
function plus(a,b){return [a[0]+b[0],a[1]+b[1]];}
function mass(a,b){
 if(a>b)return [0n,0n];
 if(b<0)return mass(-b,-a);
 if(a<=0)return plus(lowV[0],plus(mass(1,-a),mass(1,b)));
 const p=T(a),q=T(b+1),N=BigInt(b-a+1),v=V(a),w=V(b),l=p[0]-q[1],u=p[1]-q[0];
 return [l>w[0]*N?l:w[0]*N,u<v[1]*N?u:v[1]*N];
}
const blocks=[];
for(let a=0;a<OUT;){let width=a<22?1:Math.max(1,Math.floor(a/44));let b=Math.min(OUT-1,a+width-1);if(a<POS&&b>=POS)b=POS-1;if(a===POS)b=POS;blocks.push([a,b]);a=b+1;}
const n=blocks.length,target=blocks.findIndex(([a,b])=>a===POS&&b===POS);if(target<0)throw Error('missing target');
const L=[],U=[],LS=[],US=[],ex=[];
const lq=x=>Number(x>0n?x*Qb/D:0n),uq=x=>Number(cd(x*Qb,D));
const etaL=lowV[1][0]-lowV[0][1],etaU=lowV[1][1]-lowV[0][0],EL=lq(etaL),EU=uq(etaU);if(etaL<=0n||EU>=Q/2)throw Error('eta bound');
for(let i=0;i<n;i++){
 const [a,b]=blocks[i],l=new Int32Array(n),u=new Int32Array(n);
 for(let j=0;j<n;j++){
  const [c,d]=blocks[j];
  const low=mass(-d-b,d-b),high=mass(-d-a,d-a);
  l[j]=lq(low[0]+(b<=d?etaL:0n));u[j]=uq(high[1]+(a<=d?etaU:0n));
 }
 const exitHi=Math.min(Q,uq(plus(T(OUT-a),T(OUT+a))[1]));
 L.push(l);U.push(u);ex.push(exitHi);
 LS.push(lq(p0l*(V(b)[0]+(b===0?D:0n))/D));
 US.push(uq(cd(p0u*(V(a)[1]+(a===0?D:0n)),D)));
}
function psi(x,s,upper){
 const y=BigInt(x),a=s*y*((2n*D-s)*Qb-(D-s)*y),b=(D-s)*((D-s)*Qb+s*y);
 return Number(upper?cd(a,b):a/b);
}
const outside=uq(cd(D*D,2n*sq(BigInt(OUT-1)*D*D))), exPhi=psi(outside,su,true);
let lo=blocks.map(()=>0),hi=blocks.map(([a,b])=>a>=2?Math.min(Q,uq(cd(D*D,2n*sq(BigInt(a-1)*D*D)))):Q);
function inv(rhs,low){let a=0,b=Math.min(Q, rhs),K=low?EU:EL;for(let t=0;t<6;t++){a=Math.max(0,Math.min(Q, rhs-Math.ceil(K*psi(b,su,true)/Q)));b=Math.max(0,Math.min(Q,rhs-Math.floor(K*psi(a,sl,false)/Q)));}return low?a:b;}
for(let t=0;t<IT;t++){
 const pl=lo.map(x=>psi(x,sl,false)),pu=hi.map(x=>psi(x,su,true)),ph=Math.min(exPhi,pu.at(-1));
 const dl=pl.map((v,i)=>v-(pl[i+1]??0)),du=pu.map((v,i)=>v-(pu[i+1]??ph));
 for(let i=0;i<n;i++){
   const l=L[i],u=U[i];let v0=LS[i]*Q,v1=US[i]*Q+(Q+EU)*ph;
   for(let j=0;j<n;j++){v0+=l[j]*dl[j];v1+=u[j]*du[j];}
   if(Math.max(Math.abs(v0),Math.abs(v1))>Number.MAX_SAFE_INTEGER)throw Error('integer overflow');
   lo[i]=Math.max(lo[i],inv(Math.floor(v0/Q),true));hi[i]=Math.min(hi[i],inv(Math.ceil(v1/Q),false));
   if(lo[i]>hi[i])throw Error('empty state interval');
 }
 for(let j=n-2;j>=0;j--)lo[j]=Math.max(lo[j],lo[j+1]);
 for(let j=1;j<n;j++)hi[j]=Math.min(hi[j],hi[j-1]);
}
const kapL=2n*rt-2n*D,kapU=2n*(rt+1n)-2n*D;
if(!(121n**2n*mU*piU<2n*kapL**2n*BigInt(POS)*D&&122n**2n*mL*piL>2n*kapU**2n*BigInt(POS)*D))throw Error('U scale');
if(!(lo[target]*121*10000>59*Q&&hi[target]*122*1000<264*Q))throw Error('target failed');
console.log({n,OUT,POS,IT,lo:lo[target],hi:hi[target],den:Q,U:'(0.0059,0.264)'});
