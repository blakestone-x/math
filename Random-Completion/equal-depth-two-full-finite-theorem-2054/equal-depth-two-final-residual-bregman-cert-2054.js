// Exact certificate for all 28 residual equal-depth-two source pairs.
// Node.js: run this file; optional command-line start and end pair indices.
const Q=1n<<42n,ceil=(a,b)=>(a+b-1n)/b,mL=(a,b)=>a*b/Q,mU=(a,b)=>ceil(a*b,Q),dL=(a,b)=>a*Q/b,dU=(a,b)=>ceil(a*Q,b),min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b,flS=(a,b)=>a>=0n?a/b:-ceil(-a,b),ceS=(a,b)=>a>=0n?ceil(a,b):-((-a)/b);
function pow(x,n,m){let r=Q;while(n){if(n%2)r=m(r,x);n>>=1;if(n)x=m(x,x)}return r}
const pL=(x,n)=>pow(x,n,mL),pU=(x,n)=>pow(x,n,mU);
function bin(test,lo=0n,hi=Q+1n){while(hi-lo>1n){let x=(lo+hi)>>1n;if(test(x))lo=x;else hi=x}return lo}
function sqrtU(x){if(!x)return 0n;const n=x*Q;let y=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let z=(y+n/y)>>1n;if(z>=y)return y*y===n?y:y+1n;y=z}}
function choose(n,k){let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
function lambda(q,m){let a=q===Q?Q:bin(x=>pL(x,m-1)<q)+1n,S=Q,ak=Q;for(let k=1;k<m-1;k++){ak=mL(ak,a);S+=ak}return pL(dL(S,S+pU(a,m-1)),m-1)}
function sumPow(x,n,mul){let r=Q,term=Q;for(let k=1;k<=n;k++){term=mul(term,x);r+=term}return r}
function Hpoint(q,d,n,upper){let mul=upper?mU:mL,pow=upper?pU:pL,p=Q-q,u=Q-d,out=0n;for(let k=2;k<=n;k++)out+=choose(n,k)*mul(mul(mul(pow(d,n-k),pow(u,k)),q),sumPow(p,k-2,mul));return min(Q,out)}
function Fbound(ql,qh,dl,dh,l,upper){let mul=upper?mU:mL,q=upper?ql:qh,d=upper?dh:dl,z=Q-(upper?mL:mU)(q,Q-d),sum=Q,dk=Q;for(let k=1;k<l;k++){dk=mul(dk,d);sum=mul(sum,z)+dk}return mul(upper?Q-dl:Q-dh,sum)}
function Psum(B,t,J,upper){let mul=upper?mU:mL,sum=Q,tk=Q;for(let k=1;k<J;k++){tk=mul(tk,t);sum=mul(sum,B)+tk}return sum}
function rootPol(q,r,J,l,upper){let mul=upper?mU:mL,pow=upper?pU:pL,rl=pow(r,l),t=pow(r,l+1);let S=mul(Q-r,rl)+Fbound(q,q,r,r,l,upper),B=min(Q,t+mul(Q-q,S));return {S,B,t}}
function gainU(ql,rl,rh,J,l){let pol=rootPol(ql,rh,J,l,true),S=mU(Q-rl,pU(rh,l))+Fbound(ql,ql,rl,rh,l,true);return mU(S,Psum(pol.B,pol.t,J,true))}
function coeffBounds(ql,qh,Ml,Mh,l){
 const Pl=Q-qh,Ph=Q-ql,aL=[],aH=[];
 for(let k=0;k<l;k++){let c=choose(l,k);aL.push(c*mL(pL(Pl,l-1-k),pL(ql,k)));aH.push(c*mU(pU(Ph,l-1-k),pU(qh,k)))}
 const bL=sumPow(ql,l-1,mL),bH=sumPow(qh,l-1,mU),HL=[],FL=[],FH=[];
 for(let i=0;i<l;i++){
 let hh=mL(bL,pL(Ml,l-1-i))/BigInt(l*(l+1)),fpL=0n,fpH=0n;
 for(let k=0;k<=l-2;k++){let c=l-1-Math.max(k,i);if(c<=0||!aL[k])continue;let ep=k-1-i,MP=ep>=0?pL(Ml,ep):dL(Q,pU(Mh,-ep));
 hh+=mL(aL[k],MP)*BigInt(c)/BigInt(l*(1+Math.max(k,i)))}
 HL.push(BigInt((l+1)*(i+1))*mL(ql,hh));
 for(let k=i+1;k<l;k++){fpL+=mL(aL[k],pL(Ml,k-1-i));fpH+=mU(aH[k],pU(Mh,k-1-i))}
 FL.push(fpL-mU(bH,pU(Mh,l-1-i)));FH.push(fpH-mL(bL,pL(Ml,l-1-i)));
 }
 return {HL,FL,FH}
}
function evalPosLow(c,d){let v=0n;for(let i=c.length-1;i>=0;i--)v=mL(v,d)+c[i];return v}
function evalSignedBounds(FL,FH,dl,dh){let a=0n,b=0n;for(let i=FL.length-1;i>=0;i--){a=flS(a*(a>=0n?dl:dh),Q)+FL[i];b=ceS(b*(b>=0n?dh:dl),Q)+FH[i]}return [a,b]}
let counts={outer:0,inner:0,high:0,ratio:0,nonviable:0,hard:0,bregman:0,rMempty:0},maxDepth=0,maxD=0,fail=[],pass=[];
function runPair(J,l,depthLimit=50,boxLimit=2000000){
 let L=l+1,m=J*L,alpha=ceil(Q,BigInt(l)),beta=ceil(BigInt(l)*Q,BigInt(L)),C0=ceil(BigInt(l)*Q,BigInt(2*L*J))+ceil(BigInt((J-1)*l*l)*Q,BigInt(J*(l*l-1))),cacheLam=new Map(),cacheRoot=new Map(),base=counts.outer,innerBase=counts.inner;
 function safe(q,r){let t=pL(r,L);if(t<Q/2n)return false;let w=Q-t,x=BigInt(J)*mU(q,w),k=dU(w,mL(t,t)),logFac=Q+ceil(w,2n)+ceil(dU(pU(w,2),t),3n),kl=mU(w,pU(logFac,2)),sr=sqrtU(alpha+mU(beta,kl))+sqrtU(k),V=ceil(mU(beta,mU(sr,sr))*BigInt(J-1),BigInt(J));return mU(x,V+mU(C0,kl))<Q}
 function lowerM(r){let v=cacheRoot.get(r);if(v===undefined){let t=pL(r,L);v=bin(x=>pU(x,l)<=t);cacheRoot.set(r,v)}return v}
 function bregman(ql,qh,rl,rh,Ml,Mh,HsU,cL,fU){if(!ql||!Ml)return false;
  let muL=pL(Ml,l),muH=pU(Mh,l);if(!muL||!mL(muL,muL))return false;
  let gap=max(0n,HsU-cL),v1=mU(muH,Q-muL),v2=ceil(dU(gap,ql)*BigInt(2*l),BigInt(l-1)),vz=min(v1,v2);
  let delta=min(Q-muL,Q-Ml+ceil(dU(mU(Mh,vz),mL(muL,muL))*BigInt(l-1),BigInt(l)));
  let cb=Q-HsU-mU(qh,min(delta,fU));if(cb<=0n)return false;
  let su=Q-cL,LA=BigInt(J-1)*mU(pU(qh,2),pU(su,J-2)),RA=2n*pL(cb,J-1),f2=pU(fU,2);
  const {HL,FL,FH}=coeffBounds(ql,qh,Ml,Mh,l);
  function test(dl,dh){counts.inner++;let h=evalPosLow(HL,dl),[a,b]=evalSignedBounds(FL,FH,dl,dh),f=max(a<0n?-a:a,b<0n?-b:b),num=4n*f2+ceil(4n*mU(min(delta,Q-dl),pU(f,2)),3n);return mU(LA,num)<mL(RA,h)}
  for(let k=0n;k<=4n;k++)if(!test(k*Q/4n,k*Q/4n))return false;
  let stack=[[0n,Q,0]];while(stack.length){let [dl,dh,d]=stack.pop();maxD=Math.max(maxD,d);if(test(dl,dh))continue;if(d>=11||dl+1n>=dh)return false;let mid=(dl+dh)>>1n;stack.push([dl,mid,d+1],[mid,dh,d+1])}
  return true
 }
 let stack=[[0n,Q,0n,Q,0n,Q,0]];
 while(stack.length){let [ql,qh,rl,rh,Ml,Mh,depth]=stack.pop();counts.outer++;maxDepth=Math.max(maxDepth,depth);
 if(10n*qh<=Q&&27n*BigInt(J)*qh<=Q){counts.high++;continue}
 if(safe(qh,rl)){counts.ratio++;continue}
 let lam=cacheLam.get(qh);if(lam===undefined){lam=lambda(qh,m);cacheLam.set(qh,lam)}
 if(gainU(ql,rl,rh,J,l)<lam){counts.nonviable++;continue}
 Ml=max(Ml,lowerM(rl));Mh=min(Mh,rh);if(Ml>Mh){counts.rMempty++;continue}
 let HsU=Hpoint(qh,rl,L,true),cL=Hpoint(ql,Mh,l,false);
 if(cL>=HsU){counts.hard++;continue}
 let tL=pL(rl,L),tH=pU(rh,L),fU=min(Q-pL(Ml,l),Fbound(ql,qh,Ml,Mh,l,true)),sU=Q-cL;
 let tc=min(tH,sU),Su=sU-tL;if(Su<0n){counts.nonviable++;continue}
 let Bu=min(Q,mU(ql,tc)+mU(Q-ql,sU)),G=mU(Su,Psum(Bu,tc,J,true));
 if(G<lam){counts.nonviable++;continue}
 if(bregman(ql,qh,rl,rh,Ml,Mh,HsU,cL,fU)){counts.bregman++;continue}
 if(depth>=depthLimit||counts.outer-base>boxLimit)return {J,l,pass:false,depth,outer:counts.outer-base,inner:counts.inner-innerBase,box:[ql,qh,rl,rh,Ml,Mh].map(String)};
 let qw=qh-ql,rw=rh-rl,Mw=Mh-Ml;
 if(qw>=BigInt(L)*rw&&qw>=BigInt(l)*Mw){let mid=(ql+qh)>>1n;if(mid===ql)return {J,l,pass:false,error:"q precision"};stack.push([ql,mid,rl,rh,Ml,Mh,depth+1],[mid,qh,rl,rh,Ml,Mh,depth+1])}
 else if(BigInt(L)*rw>=BigInt(l)*Mw){let mid=(rl+rh)>>1n;if(mid===rl)return {J,l,pass:false,error:"r precision"};stack.push([ql,qh,rl,mid,Ml,Mh,depth+1],[ql,qh,mid,rh,Ml,Mh,depth+1])}
 else {let mid=(Ml+Mh)>>1n;if(mid===Ml)return {J,l,pass:false,error:"M precision"};stack.push([ql,qh,rl,rh,Ml,mid,depth+1],[ql,qh,rl,rh,mid,Mh,depth+1])}
 }
 return {J,l,pass:true,outer:counts.outer-base,inner:counts.inner-innerBase}
}
let pairs=[];for(let J=4;J<=13;J++){let lmax=J<=9?J-2:J===10?5:2;for(let l=2;l<=lmax;l++)pairs.push([J,l])}
function run(start=0,end=pairs.length,progress=()=>{}){for(let [J,l] of pairs.slice(start,end)){let v=runPair(J,l);if(v.pass)pass.push(v);else fail.push(v);progress(v)}return {Q:Q.toString(),start,end,counts,maxDepth,maxD,pass,fail}}
if(typeof process!=="undefined"&&process.argv){const start=process.argv[2]===undefined?0:Number(process.argv[2]),end=process.argv[3]===undefined?pairs.length:Number(process.argv[3]);console.log(JSON.stringify(run(start,end,v=>console.error(JSON.stringify(v))),null,2))}

