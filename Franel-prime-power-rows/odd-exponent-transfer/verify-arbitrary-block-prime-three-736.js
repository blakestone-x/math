"use strict";
// Direct coefficientwise comparison: p-adic logs of the literal signed binomial
// units, not values of the candidate polynomial on F_3 (which miss z^4-z^2).
function assert(c,s){if(!c)throw Error(s);}
function mod(x,m){return (x%m+m)%m;}
function pow(x,k,m){let y=1n;x=mod(x,m);while(k){if(k&1n)y=y*x%m;x=x*x%m;k>>=1n;}return y;}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let d=a/b;[a,b]=[b,a-d*b];[s,t]=[t,s-d*t];}assert(a===1n,"nonunit");return mod(s,m);}
function row(n){let t=[1n];for(let j=1;j<=n;j++)t.push(t[j-1]*BigInt(n+1-j)/BigInt(j));return t;}
function log3(u,M,t){
 const y=u-1n;assert(y%3n===0n,"principal");let s=0n,yp=1n;
 for(let j=1;j<=2*t+4;j++){
  let d=BigInt(j),v=1n;while(d%3n===0n){d/=3n;v*=3n;}
  yp*=y;assert(yp%v===0n,"log denominator");s+=BigInt(j%2?1:-1)*mod(yp/v,M)*inv(d,M);
 }
 return mod(s,M);
}
let blocks=0,checks=0,heavy=0,deep=0,full=0,divisible=0;
for(let q=1;q<=5;q++){
 const P=3**q,U=P/3,H=3n**BigInt(3*q-1),K=3n*H,t=3*q+8,M=3n**BigInt(t);
 for(const aa of [1,2,4,5,7,8,10,13,14,17,20]){
  if(aa*P>3400)continue;
  const a=BigInt(aa),top=row(aa-1),ch=row(aa*P-1),pa=row(aa*U-1),R=pow(2n,a*BigInt(P-U),M);
  for(let b=0;b<aa;b++){
   let g=top[b],pv=1n;while(g%3n===0n){g/=3n;pv*=3n;}
   const den=inv(g,M);
   const logs=(arr,start,len,fact)=>Array.from({length:len},(_,j)=>{
    let x=arr[start+j];assert(x%pv===0n,"scale");x=mod(x/pv%M*den*fact*BigInt(j%2?-1:1),M);
    return log3(x,M,t);
   });
   const lc=logs(ch,b*P,P,1n),lp=logs(pa,b*U,U,R);
   const b0=BigInt(b),L=mod(a*b0*(b0+1n)-b0+1n,3n);
   let fac=1n;
   for(let j=0;j<=10;j++){
    if(j)fac*=BigInt(j);
    let unit=fac,three=1n;while(unit%3n===0n){unit/=3n;three*=3n;}
    const J=BigInt(j),num=(ss)=>ss.reduce((s,x,i)=>s+BigInt(i%2?-1:1)*pow(x,J,M),0n);
    let v=num(lc)-num(lp);assert(v%three===0n,"factorial");
    const got=mod(v/three*inv(unit,K),K);
    const pred=j===1?L:j===(q===1?2:4)?2n:0n;
    assert(got===H*pred,"block mismatch "+[q,aa,b,j]+" got="+got+" expected="+H*pred);
    checks++;
   }
   blocks++;if(q>=3)deep++;if(pv>1n)heavy++;
  }
 }
 for(const aa of [1,2,3,4,5,6,7,8,9,10,12,15,18,21,27,30,54,81]){
  if(aa*P>3400)continue;
  let A=aa,h=0;while(A%3===0){h++;A/=3;}
  const HH=3n**BigInt(3*(q+h)-1), MM=3n*HH,ch=row(aa*P-1),pa=row(aa*U-1);
  for(const rr of [1,3,5,7,9,11]){
   const r=BigInt(rr),s=arr=>arr.reduce((v,x)=>(v+pow(x,r,MM))%MM,0n);
   const got=mod(s(ch)-pow(2n,BigInt(aa*(P-U))*r,MM)*s(pa),MM);
   const pred=mod(pow(2n,BigInt(A-1),3n)*r*(1n-r),3n);
   assert(got===HH*pred,"full mismatch "+[q,aa,rr]);
   full++;if(h)divisible++;
  }
 }
}
console.log("PASS "+JSON.stringify({blocks,checks,heavy,deep,full,divisible}));
