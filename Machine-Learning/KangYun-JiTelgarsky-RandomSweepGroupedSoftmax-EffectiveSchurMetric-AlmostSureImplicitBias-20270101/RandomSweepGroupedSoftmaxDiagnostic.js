"use strict";
const assert = require("node:assert/strict");
const Mf4=[[4,0,0],[-2,4,0],[-1,-2,4]], Mr4=Mf4[0].map((_,i)=>Mf4.map(r=>r[i]));
const M8=Mf4.map((r,i)=>r.map((x,j)=>x+Mr4[i][j]));
const s=M8.map(r=>r.reduce((a,b)=>a+b,0));
const total=s.reduce((a,b)=>a+b,0);
assert.equal(total,14);
const N112=M8.map((r,i)=>r.map((x,j)=>14*x-s[i]*s[j]));
const V=[[1,-1,0],[2,0,-2]];
const bilinear=(v,A,w)=>v.reduce((t,x,i)=>t+x*A[i].reduce((u,y,j)=>u+y*w[j],0),0);
const A112=V.map(v=>V.map(w=>bilinear(v,N112,w)));
assert.deepEqual(A112,[[279,252],[252,1008]]);
const lam72=[28,1];
assert.deepEqual(A112.map(r=>r.reduce((t,x,i)=>t+x*lam72[i],0)),[8064,8064]);
const g36=[15,-14,-1];
const b432=A=>A.reduce((t,r)=>t+r.reduce((u,x,j)=>u+x*g36[j],0),0);
assert.equal(b432(Mf4),-17);assert.equal(b432(Mr4),31);
assert.equal(Mf4.flat().reduce((a,b)=>a+b,0),7);
assert.equal(Mr4.flat().reduce((a,b)=>a+b,0),7);
const features=[[1,1,1],[-1,-1,-1],...V];
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const sigmoidNeg=z=>z>=0?Math.exp(-z)/(1+Math.exp(-z)):1/(1+Math.exp(z));
const softplusNeg=z=>Math.max(0,-z)+Math.log1p(Math.exp(-Math.abs(z)));
let state=0x51c0ffee;
function next(){state^=state<<13;state^=state>>>17;state^=state<<5;return(state>>>0)&1;}
const x=[0,0,0], checkpoints=new Set([1000,10000,100000,200000]), result=[];
let mean=0, min=Infinity,max=-Infinity, n=0;
for(let k=1;k<=200000;k++){
 const order=next()?[0,1,2]:[2,1,0];
 for(const a of order){let d=0;for(const v of features)d+=v[a]*sigmoidNeg(dot(v,x));x[a]+=d;}
 const active=k*x.reduce((s,z)=>s+z,0)/3;
 if(k>=100001){mean+=active;min=Math.min(min,active);max=Math.max(max,active);n++;}
 if(checkpoints.has(k)) result.push({k,scaledEscaping:V.map(v=>k*sigmoidNeg(dot(v,x))),scaledRisk:k*(features.reduce((s,v)=>s+softplusNeg(dot(v,x)),0)-2*Math.log(2)),marginOverLog:V.map(v=>dot(v,x)/Math.log(k)),active});
}
console.log(JSON.stringify({exact:{M8,N112,A112,lambda72:lam72,activeContraction:"1/8",forcing432:[b432(Mf4),b432(Mr4)],risk:"29/72",invariantMean:"1/54"},finiteSweepDiagnostic:{checkpoints:result,empiricalActive:{n,mean:mean/n,min,max}}},null,2));
