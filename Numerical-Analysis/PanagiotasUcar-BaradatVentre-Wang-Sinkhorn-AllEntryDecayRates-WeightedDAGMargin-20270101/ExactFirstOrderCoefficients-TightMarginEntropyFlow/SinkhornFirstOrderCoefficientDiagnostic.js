'use strict';
// Fixed-input finite diagnostic, supplement to exact analytic fixtures.
// Run: node SinkhornFirstOrderCoefficientDiagnostic.js
function run(edges,N=1000000) {
  const A=Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>i===j?1:0));
  for(const [i,j,w] of edges) A[i][j]=w;
  function col(){for(let j=0;j<4;j++){let s=0;for(let i=0;i<4;i++)s+=A[i][j];for(let i=0;i<4;i++)A[i][j]/=s;}}
  function row(){for(let i=0;i<4;i++){let s=A[i].reduce((a,b)=>a+b,0);for(let j=0;j<4;j++)A[i][j]/=s;}}
  col();const out=[];
  for(let k=1;k<=N;k++){
    row();col();
    if(k===1000||k===10000||k===100000||k===1000000) {
      const x=edges.map(([i,j])=>k*A[i][j]);
      out.push({k,scaled:x,sum:x.reduce((a,b)=>a+b,0)});
    }
  }
  return out;
}
const tightZero=run([[0,2,1],[0,3,1],[1,3,1]]);
const rectangle=run([[0,2,1],[0,3,4],[1,2,9],[1,3,16]]);
const a=tightZero[tightZero.length-1],b=rectangle[rectangle.length-1];
if(!(a.scaled[1]<0.07&&a.scaled[1]>0&&a.sum>0.99&&
     Math.abs(a.scaled[0]-0.5)<0.04&&Math.abs(a.scaled[2]-0.5)<0.04))
  throw new Error('tight-zero fixture trend mismatch');
const exact=[0.2,0.3,0.3,0.2];
if(b.scaled.some((x,i)=>Math.abs(x-exact[i])>0.001)||Math.abs(b.sum-1)>0.00002)
  throw new Error('rectangle entropy-selection fixture mismatch');
console.log(JSON.stringify({tightZero,rectangle,exactTightZero:[0.5,0,0.5],exactRectangle:exact,note:"Floating diagnostic only; exact analytic proof in manuscript."},null,2));
