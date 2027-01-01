"use strict";
const A=[180n,75n,50n,30n,30n],B=[150n,90n,60n,36n,1n],H=180n,c=30n,rep=300n;
const sum=a=>a.reduce((s,x)=>s+x,0n),pos=x=>x>0n?x:0n,abs=x=>x<0n?-x:x;
const assert=(c,m)=>{if(!c)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):a;
let points=new Map([["0/1",[0n,1n]]]);
for(let d of [...A,...B])for(let k=1n;k<d;k++){let g=gcd(k,d),u=k/g,v=d/g;points.set(u+"/"+v,[u,v])}
let min=1000000n,zero=0;for(let [u,v] of points.values()){let f=sum(A.map(a=>a*u/v))-sum(B.map(b=>b*u/v));assert(f>=0n,"source floor");if(f<min)min=f;if(f===0n)zero++}
let slope=sum(A)-sum(B),J0=sum(A.map(a=>pos(a-c)))-sum(B.map(b=>pos(b-c)));assert(slope===28n&&J0===-1n,"source slope/stoploss");
let N=rep*BigInt(A.length)+1n,eta=-rep*J0-(H-c),K=N*(N-1n)/2n,t=2n*K*H/eta+1n,L=(4n*N*(t+N)+eta-1n)/eta+1n;
assert(t*(H-1n)>=2n*K*H,"floor budget");
assert(t*eta>2n*K*H,"stoploss budget");
assert(L>t+N&&L*eta>=4n*N*(t+N),"offset scale");
assert(N+t-1n===2703301n,"rank");
// Exact compact construction integrity: each base value group can be listed in N=1501 items,
// no need to list the common core or quadratic distance multiset.
let a=[],b=[];for(let r=0n;r<rep;r++){a.push(...A);b.push(...B)}a.push(H);b.push(1n);
let x=a.map((v,i)=>L*v+t+BigInt(i+1)),y=b.map((v,i)=>L*v-BigInt(i+1));
assert(new Set(x.map(String)).size===Number(N)&&new Set(y.map(String)).size===Number(N),"exterior uniqueness");
assert(x.every(v=>v>=t)&&y.every(v=>v>=t),"core disjoint");
let offsetChecks=0,pairChecks=0;for(let i=0;i<x.length;i++){
 for(let j of [0n,t-1n]){assert(x[i]-j>=L*a[i]&&y[i]-j<=L*b[i]&&y[i]-j>0n,"cross order");assert(abs(x[i]-j-L*a[i])<=t+N&&abs(y[i]-j-L*b[i])<=t+N,"offset bound");offsetChecks++}
 for(let j=0;j<i;j++){assert(abs(x[i]-x[j])<L*H&&abs(y[i]-y[j])<L*H,"exterior pair diameter");pairChecks++}
}
console.log(JSON.stringify({sourceBreakpoints:points.size,sourceZeroBreakpoints:zero,minFloorGap:String(min),sourceSlope:String(slope),sourceStopLoss:String(J0),externalCount:String(N),bufferedDeficit:String(eta),coreSize:String(t),rank:String(N+t-1n),scale:String(L),offsetChecks,pairChecks,status:"PASS"}));
