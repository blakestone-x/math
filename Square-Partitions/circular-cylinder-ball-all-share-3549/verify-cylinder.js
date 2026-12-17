"use strict";
const C=(n,d=1n)=>[BigInt(n),BigInt(d)],add=([a,b],[c,d])=>[a*d+b*c,b*d],sub=([a,b],[c,d])=>[a*d-b*c,b*d],mul=([a,b],[c,d])=>[a*c,b*d],div=([a,b],[c,d])=>[a*d,b*c],pw=([a,b],n)=>[a**BigInt(n),b**BigInt(n)],lt=([a,b],[c,d])=>a*d<c*b;
const P=10000000n,pl=31415926n,pu=31415927n,one=C(1),half=C(2n*P,pl),R=2000n,H=200n;
function guard(z,s){if(!z)throw Error(s)}
function at(m,n){let s=C(0);for(let i=0;i<n;i++){let j=BigInt(2*i+1);s=add(s,C(i%2?-1:1,j*BigInt(m)**j));}return s;}
guard(lt(C(pl,P),sub(mul(C(16),at(5,12)),mul(C(4),at(239,5))))&&lt(sub(mul(C(16),at(5,13)),mul(C(4),at(239,4))),C(pu,P)),"Machin");
guard(64n*256n**2n<39n*331n**2n,"arcsine chord");
const tip=u=>mul(pw(sub(one,u),2),add(C(2),u));
function ball(q0){const q=C(q0,1000),q2=pw(q,2),d=add(one,q2),x=div(sub(one,q2),d),z=div(mul(C(2),q),d),r=div(z,x);return [div(add(tip(x),mul(pw(r,3),tip(z))),C(4)),mul(C(9,2),mul(pw(r,6),pw(sub(one,z),3)))];}
const A0=240n*pl*R**5n, L0=24n*pu*R**4n, V0=1536n*R**6n, S0=128n*R**5n;
const planar=j=>120n*pl*j**2n*R**3n-80n*P*j**3n*R**2n-3n*P*j**5n;
const leng=j=>24n*pu*j*R**3n-24n*P*j**2n*R**2n-P*j**4n;
const solid=j=>512n*j**3n*R**3n-96n*j**4n*R**2n-3n*j**6n;
const surf=j=>128n*j**2n*R**3n-32n*j**3n*R**2n-j**5n;
function least(a,b,fn){while(a<b){const v=(a+b)>>1n;if(fn(v))b=v;else a=v+1n;}return a;}
const [c0,k0]=ball(375),[c1,k1]=ball(700);
guard(lt(mul(C(9),pw(c0,2)),k0),"initial");
guard(lt(pw(half,2),k1),"upper band");
guard(lt(mul(C(1,4),pw(half,3)),k0)&&lt(one,mul(k0,C(16))),"height tails");
let counts=[0,0,0];for(let m=375;m<700;m++){const [_,[kn,kd]]=ball(m),[[cn,cd]]=ball(m+1);
 const s=least(0n,5n*R/4n,j=>planar(j)*cd>=cn*A0);guard(planar(s)*cd>=cn*A0,"planar volume");
 let [en,ed]=C(leng(s),L0);if(lt(half,C(en,ed)))[en,ed]=half;
 for(let h=H/4n;h<4n*H;h++){
  if(kd*H*H<kn*h*h){counts[0]++;continue;}
  if((h+1n)*en**3n*kd<kn*H*ed**3n){counts[1]++;continue;}
  const r=least(0n,5n*R/4n,j=>solid(j)*H*cd>=cn*(h+1n)*V0);
  guard(r*H<=h*R&&solid(r)*H*cd>=cn*(h+1n)*V0&&surf(r)**3n*kd*H*H<kn*h*h*S0**3n,"cell "+m+","+h);counts[2]++;
 }
}
console.log("PASS: "+counts.join(", ")+" cells by plane, disk, and rim sphere.");
