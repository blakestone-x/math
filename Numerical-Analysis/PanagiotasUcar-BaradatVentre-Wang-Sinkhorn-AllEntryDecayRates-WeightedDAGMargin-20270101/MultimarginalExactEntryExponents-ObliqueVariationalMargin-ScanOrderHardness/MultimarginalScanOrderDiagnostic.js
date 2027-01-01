'use strict';
// Run node MultimarginalScanOrderDiagnostic.js.
// Exact integer KKT and cyclic-run checks; optional floating recurrence check.
function assert(x,msg){if(!x)throw new Error(msg);}
const s=[[1,0,0,0],[0,1,0,0],[1,0,1,0]];
function mat(order){return s.map(x=>s.map(t=>4*order.reduce((z,i,j)=>z+x[i]*(t[i]-t[order[(j+order.length-1)%order.length]]),0)));}
function times(M,num,den){return M.map(r=>r.reduce((q,a,i)=>q+a*num[i],0)/den);}
const f=mat([0,1,2,3]),r=mat([3,2,1,0]);
assert(JSON.stringify(f)===JSON.stringify([[4,0,4],[-4,4,-4],[4,-4,8]]),'forward matrix');
assert(JSON.stringify(r)===JSON.stringify([[4,-4,4],[0,4,-4],[4,-4,8]]),'reverse matrix');
assert(JSON.stringify(times(f,[0,3,2],4))===JSON.stringify([2,1,1]),'forward KKT');
assert(JSON.stringify(times(r,[2,1,0],4))===JSON.stringify([1,1,1]),'reverse KKT');
let checks=0;
function permutations(x){if(x.length===0)return [[]];let out=[];for(let i=0;i<x.length;i++)for(const y of permutations(x.filter((_,j)=>i!==j)))out.push([x[i],...y]);return out;}
for(let d=4;d<=7;d++){
  for(const ord of permutations(Array.from({length:d},(_,i)=>i))){
    for(let u=0;u<d;u++)for(let v=u+1;v<d;v++){
      let t=Array(d).fill(0);t[u]=t[v]=1;
      let runs=ord.reduce((z,i,j)=>z+t[i]*(t[i]-t[ord[(j+d-1)%d]]),0);
      let adjacent=Math.abs(ord.indexOf(u)-ord.indexOf(v));
      adjacent=adjacent===1||adjacent===d-1;
      assert(runs===(adjacent?1:2),'cyclic runs');
      checks++;
    }
  }
}
function simulate(ord,N=1000000){
 const S=[[0,0,0,0],[1,1,1,1],...s],p=Array(5).fill(1);let out=[];
 for(let k=1;k<=N;k++){
  for(const a of ord){
   let sum=[0,0];
   for(let i=0;i<5;i++)sum[S[i][a]]+=p[i];
   for(let i=0;i<5;i++)p[i]*=.5/sum[S[i][a]];
  }
  if([1000,10000,100000,1000000].includes(k))
    out.push({k,scaled:p.slice(2).map(x=>k*x),logExponent:p.slice(2).map(x=>-Math.log(x)/Math.log(k))});
 }
 return out;
}
const forward=simulate([0,1,2,3]),reverse=simulate([3,2,1,0]);
const F=forward[3],R=reverse[3];
assert(F.scaled[0]<1e-6&&Math.abs(F.scaled[1]-.75)<1e-4&&Math.abs(F.scaled[2]-.5)<1e-4,'floating forward');
assert(Math.abs(R.scaled[0]-.5)<.003&&Math.abs(R.scaled[1]-.25)<.025&&R.scaled[2]<.02,'floating reverse');
console.log(JSON.stringify({checks,forwardMatrix:f,reverseMatrix:r,exactForwardExponents:times(f,[0,3,2],4),exactReverseExponents:times(r,[2,1,0],4),exactForwardCoefficients:[0,.75,.5],exactReverseCoefficients:[.5,.25,0],forward,reverse,note:"KKT and cyclic-run identities checked exactly as integer arithmetic. Floating trajectories are only diagnostics."},null,2));
