"use strict";
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a<0n?-a:a}
function q(a,b=1n){a=BigInt(a);b=BigInt(b);let g=gcd(a,b);return [a/g,b/g]}
const A=(x,y)=>q(x[0]*y[1]+x[1]*y[0],x[1]*y[1]),M=(x,y)=>q(x[0]*y[0],x[1]*y[1]),D=(x,y)=>q(x[0]*y[1],x[1]*y[0]),N=x=>[-x[0],x[1]],S=(x,y)=>A(x,N(y)),P=(x,n)=>q(x[0]**BigInt(n),x[1]**BigInt(n)),lt=(x,y)=>x[0]*y[1]<y[0]*x[1];
const assert=x=>{if(!x)throw Error("certificate failed")};
let fac=[1n];for(let i=1;i<=51;i++)fac.push(fac[i-1]*BigInt(i));
function integral(x,n){let s=q(0);for(let i=0;i<=n;i++)s=A(s,M(P(x,2*i+1),q(i%2?-1:1,fac[i]*BigInt(2*i+1))));return s}
function exp(x,n){let s=q(0);for(let i=0;i<=n;i++)s=A(s,D(P(x,i),q(fac[i])));return s}
function atan(x,n){let s=q(0);for(let i=0;i<=n;i++)s=A(s,M(P(x,2*i+1),q(i%2?-1:1,2*i+1)));return s}
function arg(c,z){return [M(q(1,2),M(c,z)),M(q(1,2),M(c,A(z,D(q(2),z))))]}
let piLo=q(314159265358979323846n,100000000000000000000n),piHi=q(314159265358979323847n,100000000000000000000n);
let machLo=S(M(q(16),atan(q(1,5),25)),M(q(4),atan(q(1,239),26))),machHi=S(M(q(16),atan(q(1,5),26)),M(q(4),atan(q(1,239),25)));
assert(lt(piLo,machLo)&&lt(machHi,piHi));
let c=q(515414,1000000),z=q(82717562,100000000);let [x,y]=arg(c,z);
assert(lt(M(q(4),P(A(integral(x,26),integral(y,26)),2)),piLo));
c=q(515416,1000000);let l=q(82717375,100000000),h=q(82717379,100000000);
function pair(z){let u=D(q(1),P(z,2)),v=M(P(c,2),A(q(1),u)),rhs=S(M(q(2),u),q(1)),lo=exp(v,40),hi=A(lo,M(q(42,41),D(P(v,41),q(fac[41]))));assert(lt(v,q(1)));return [rhs,lo,hi]}
let [rhs,lo,hi]=pair(l);assert(lt(hi,rhs));[rhs,lo,hi]=pair(h);assert(lt(rhs,lo));x=arg(c,l)[0];y=arg(c,h)[1];assert(lt(piHi,M(q(4),P(A(integral(x,25),integral(y,25)),2))));
console.log("PASS: four rational signs, independently certified pi enclosure");
