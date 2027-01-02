'use strict';
const assert = require('node:assert/strict');
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const sub=(a,b)=>a.map((x,i)=>x-b[i]);
const plus=(a,b)=>a.map((x,i)=>x+b[i]);
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
const key=u=>u.join(',');
function facets(P){
  let out=new Map();
  for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++)for(let k=j+1;k<P.length;k++){
    let w=cross(sub(P[j],P[i]),sub(P[k],P[i]));
    if(w.every(x=>x<0))w=w.map(x=>-x);
    if(!w.every(x=>x>0))continue;
    const g=w.reduce(gcd);w=w.map(x=>x/g);
    const h=dot(w,P[i]);if(P.every(u=>dot(w,u)>=h))out.set(key(w),[w,h]);
  }
  return [...out.values()].sort((a,b)=>key(a[0]).localeCompare(key(b[0])));
}
function methods(W,pure){
  const inside=(u,n)=>u.every(x=>x>=0)&&W.every(([w,h])=>dot(w,u)>=n*h);
  const survives=(u,n)=>inside(u,n)&&u.every((x,i)=>!inside(u.map((y,j)=>y-+(i===j)),n));
  const nil=(u,n)=>W.every(([w,h])=>dot(w,u)>n*h);
  function labels(n){
    let ans=[];
    for(let x=0;x<=pure[0]*n;x++)for(let y=0;y<=pure[1]*n;y++){
      const z=Math.max(0,...W.map(([w,h])=>Math.ceil((n*h-w[0]*x-w[1]*y)/w[2])));
      const u=[x,y,z];
      if(survives(u,n))ans.push(u);
    }
    return ans;
  }
  return {inside,survives,nil,labels};
}
const P=[[3,0,0],[0,4,0],[0,0,3],[2,1,0]];
const W=facets(P);
assert.deepEqual(W,[[[1,1,1],3],[[9,6,8],24]]);
const f=methods(W,[3,4,3]),A=f.labels(1),B=f.labels(2);
assert.deepEqual(A,[[0,0,3],[0,2,2],[0,3,1],[0,4,0],[1,0,2],[1,2,1],[1,3,0],[2,0,1],[2,1,0],[3,0,0]]);
assert.equal(B.length,28);
let decompositions=B.map(u=>{
  for(let i=0;i<A.length;i++)for(let j=i;j<A.length;j++)if(key(plus(A[i],A[j]))===key(u))return [i,j];
  assert.fail('degree two not complete');
});
assert.deepEqual(decompositions,[[0,0],[0,1],[0,2],[0,3],[1,3],[2,3],[3,3],[0,4],[0,5],[0,6],[3,4],[2,6],[3,6],[0,7],[0,8],[1,8],[2,8],[3,8],[0,9],[4,8],[2,9],[3,9],[4,9],[7,8],[8,8],[7,9],[8,9],[9,9]]);
let nil1=A.map((u,i)=>f.nil(u,1)?i:-1).filter(i=>i>=0);
assert.deepEqual(nil1,[1,2,5,6]);
const target=[1,4,2];assert(f.survives(target,2));assert(f.nil(target,2));
const targetPairs=[];
for(let i=0;i<A.length;i++)for(let j=0;j<A.length;j++)if(key(plus(A[i],A[j]))===key(target))targetPairs.push([i,j]);
assert.deepEqual(targetPairs,[[3,4],[4,3]]);
for(let i of nil1)assert(!f.inside(sub(target,A[i]),1));
const e=W.map(([w,h])=>dot(w,target)-2*h);assert.deepEqual(e,[1,1]);
let seed=0x245d961;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let candidates=0,normalByLowDegree=0,degreeLabels=0,nilLabels=0,divisorChecks=0,sharpDegree2=0,supportChecks=0;
for(let iter=0;iter<240;iter++){
  const pure=[2+rnd(8),2+rnd(8),2+rnd(8)];
  const V=pure.map((a,i)=>[0,0,0].map((_,j)=>i===j?a:0));
  for(let j=0;j<3;j++)V.push(pure.map(a=>rnd(a)));
  if(V.some(u=>u.every(x=>x===0)))continue;
  const W=facets(V);assert(W.length>0);
  const m=methods(W,pure),L=[null,m.labels(1),m.labels(2)];
  candidates++;
  if(L[2].some(u=>!L[1].some(v=>m.inside(sub(u,v),1))))continue;
  normalByLowDegree++;
  const G=[null,L[1].filter(u=>m.nil(u,1)),L[2].filter(u=>m.nil(u,2))];
  for(let n=1;n<=5;n++){
    const Z=n<=2?L[n]:m.labels(n);
    degreeLabels+=Z.length;
    for(let u of Z)if(m.nil(u,n)){
      nilLabels++;
      const support=u.filter(x=>x>0).length;
      let valid=false;
      for(let b=1;b<=Math.min(2,n,support-1);b++)for(let v of G[b]){
        divisorChecks++;
        if(n===b?key(u)===key(v):m.inside(sub(u,v),n-b)){valid=true;break;}
      }
      assert(valid,JSON.stringify({V,u,n,support}));
      supportChecks++;
      if(n===2&&!G[1].some(v=>m.inside(sub(u,v),1)))sharpDegree2++;
    }
  }
}
console.log(JSON.stringify({exactExample:{facetCount:W.length,degreeOneLabels:A.length,degreeTwoLabels:B.length,decompositions,nilDegreeOneIndices:nil1,target,targetPairs,targetExcess:e},diagnostic:{candidates,normalByLowDegree,degreeLabels,nilLabels,divisorChecks,sharpDegree2,supportChecks}},null,2));

