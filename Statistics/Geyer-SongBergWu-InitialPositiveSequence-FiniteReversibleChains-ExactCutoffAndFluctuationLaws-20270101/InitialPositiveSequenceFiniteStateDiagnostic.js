"use strict";
const assert=require("node:assert/strict");
// Exact integer checks for the two-state autocovariance formula at lambda=±1/2.
// F(r) = lambda^r [(r+1)+2/3]. Multiply by 3·2^r.
function exactFScaled(sign,r){return BigInt(sign)**BigInt(r)*BigInt(3*r+5);}
for(const sign of [1,-1])for(let r=0;r<=20;r++){
 // Terms h in [-r,0], each lambda^r. Two geometric tails of ratio 1/4:
 // sum t>=1 4^{-t}=1/3. Check common denominator exactly.
 const interior=BigInt(sign)**BigInt(r)*BigInt(3*(r+1));
 const tails=2n*BigInt(sign)**BigInt(r);
 assert.equal(interior+tails,exactFScaled(sign,r));
}
// Reversible two-state chain: support v=1 and S=(1+lambda)/(1-lambda).
assert.equal((1+.5)/(1-.5),3);
assert.equal((1-.5)/(1+.5),1/3);
let rng=0x7e6511af;
function random(){rng^=rng<<13;rng^=rng>>>17;rng^=rng<<5;return(rng>>>0)/4294967296;}
function ips(n,lambda){
 let x=random()<.5?-1:1;const y=new Int8Array(n);let mean=0;
 for(let t=0;t<n;t++){if(t&&random()>(1+lambda)/2)x=-x;y[t]=x;mean+=x;}mean/=n;
 function gamma(k){let s=0;for(let t=0;t<n-k;t++)s+=(y[t]-mean)*(y[t+k]-mean);return s/n;}
 let total=-gamma(0),j=0;
 for(;2*j+1<n;j++){const pair=gamma(2*j)+gamma(2*j+1);if(pair<=0)break;total+=2*pair;}
 return {j,total};
}
function stats(arr){const mean=arr.reduce((s,x)=>s+x,0)/arr.length;const sd=Math.sqrt(arr.reduce((s,x)=>s+(x-mean)**2,0)/(arr.length-1));return {mean,sd};}
const reports=[];
for(const lambda of [.5,-.5,0])for(const n of [2000,20000]){
 const S=(1+lambda)/(1-lambda),a=lambda===0?null:-Math.log(Math.abs(lambda)),m=a===null?0:Math.floor(Math.log(n)/(4*a));
 const cutoff=[],scaled=[],hist={};
 for(let t=0;t<200;t++){const x=ips(n,lambda);cutoff.push(x.j-m);scaled.push((x.total-S)*Math.sqrt(a===null?n:n/Math.log(n)));hist[x.j-m]=(hist[x.j-m]||0)+1;}
 reports.push({lambda,n,trials:200,cutoffCenter:m,cutoff:stats(cutoff),hist,scaled:stats(scaled),theoryMean:a===null?4/Math.sqrt(Math.PI):0,theorySD:a===null?Math.sqrt(12+16/Math.PI):Math.sqrt(2*S*S/a)});
}
console.log(JSON.stringify({exactChecks:44,status:"PASS",note:"Simulation only; finite n need not match asymptotic moments",reports},null,2));