'use strict';
const Q=10n**22n,R=256,B=1024,ITERS=120;
function isqrt(n){let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));for(;;){const y=(x+n/x)/2n;if(y>=x)return x;x=y;}}
const rt=isqrt(2n*Q*Q);if(!(rt*rt<2n*Q*Q&&2n*Q*Q<(rt+1n)**2n))throw Error('sqrt2');
const cd=(a,b)=>(a+b-1n)/b, rl=3n*Q-2n*(rt+1n),ru=3n*Q-2n*rt;
const sl=Q-cd(Q*Q,rt),su=Q-Q*Q/(rt+1n),pl=2n*Q-rt-1n,pu=2n*Q-rt;
const flo=[Q,rl],fhi=[Q,ru],max=B+2*R-2;
let pL=rl,pU=ru,pp=1n,prev=0n,cur=1n;
for(let n=2;n<=max;n++){
 pL*=rl;pU*=ru;pp*=Q;
 let num=3n*BigInt(2*n-3)*cur-BigInt(n-3)*prev; if(n>=3&&num%BigInt(n)!==0n)throw Error('coefficient'); const next=n===2?1n:num/BigInt(n); [prev,cur]=[cur,next];
 flo.push(2n*next*pL/pp); fhi.push(cd(2n*next*pU,pp));
}
const vl=[],vu=[],tail=cd(Q,8n*BigInt(B)**2n);
for(let k=0;k<=2*R-2;k++){
 let l=0n,u=0n;for(let j=0;j<=B;j++){l+=flo[j]*flo[j+k];u+=fhi[j]*fhi[j+k];}
 if(k===0){l-=Q*Q;u-=Q*Q;}vl.push(l/Q);vu.push(cd(u,Q)+tail);
}
function psi(x,s,upper){let a=s*x*((2n*Q-s)*Q-(Q-s)*x),b=(Q-s)*((Q-s)*Q+s*x);return upper?cd(a,b):a/b;}
if(4n*255n*3132n**2n<=100000n**2n)throw Error('exterior bound');
const ext=cd(Q*3132n,100000n);
const ml=[],mu=[],ls=[],us=[],hL=[],hU=[];
for(let i=0;i<R;i++){
 let l=[],u=[],r=Q;for(let j=0;j<R;j++){
  let x=vl[Math.abs(i-j)],y=vu[Math.abs(i-j)];
  if(j>0){x+=vl[i+j];y+=vu[i+j];}l.push(x);u.push(y);r-=x;
 }
 if(r<=0n)throw Error('row probability');
 ls.push(pl*(vl[i]+(i===0?Q:0n)));
 us.push(pu*(vu[i]+(i===0?Q:0n))+r*psi(ext,su,true));
 ml.push(l);mu.push(u);hL.push(0n);hU.push(Q);
}
for(let t=0;t<ITERS;t++){
 const ap=hL.map(x=>psi(x,sl,false)),bp=hU.map(x=>psi(x,su,true));
 for(let i=0;i<R;i++){
  let a=ls[i],b=us[i],l=ml[i],u=mu[i];
  for(let j=0;j<R;j++){a+=l[j]*ap[j];b+=u[j]*bp[j];}
  const l0=a/Q,u0=cd(b,Q);hL[i]=l0>Q?Q:l0;hU[i]=u0>Q?Q:u0;
 }
}
if(!(hL[0]>7423n*Q/10000n&&hU[0]<7522n*Q/10000n)) throw Error('precision target failed '+hL[0]+','+hU[0]);
console.log('Certified via fixed point integer bounds:',hL[0].toString(),hU[0].toString(),'over',Q.toString());

const aLo=Q-cd(su*(Q-hL[0]),Q),aHi=Q-sl*(Q-hU[0])/Q;
if(!(aLo*aLo>85478n*Q*Q/100000n&&aHi*aHi<86001n*Q*Q/100000n))throw Error('ancestry target');
console.log('Limiting negative-root mass belongs to (0.85478, 0.86001).');
