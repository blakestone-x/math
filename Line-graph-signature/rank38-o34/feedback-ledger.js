"use strict";
// This verifies integer shore profiles and feedback budgets only: it never generates a host graph.
const assert=(x,m)=>{if(!x)throw Error(m)};
const tokens=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for(let r=7;r<=18;r++)tokens.push([r,2*r,Math.floor((2*r-2)/3)]);
const F=Array.from({length:35},()=>Array(19).fill(-Infinity));
for(let o=0;o<=34;o++){F[o][0]=0;for(let r=1;r<=18;r++)for(const [x,y,c] of tokens)if(o>=y&&r>=x)F[o][r]=Math.max(F[o][r],F[o-y][r-x]+c);}
function test(d,t,k){
 const N=34-t-2*k,T=3*t+4*k,Q=d-t, budget=9-d/2-k;
 const cand=[];for(let o=1;o<=N;o++)for(let b=2;b<=T;b++)for(let q of Q?[0,Q]:[0]){
 let r=(o-b)/2+1-q;if(!Number.isInteger(r)||r<0||!Number.isFinite(F[o][r]))continue;
 if(q&&(r===0||o<[0,10,12,14,15,16,17][q]))continue;
 if(r+q>0&&(o<6||(b<=5&&o<16-b)))continue;
 if(o===1&&t+k<3||o===2&&t+k<=3)continue;
 if(o<=3&&((!t&&k===3)||(t===1&&k===2)))continue;
 if(r===1&&!q&&o===6&&t+2*k<6)continue;
 cand.push([o,b,q,r]);}
 let n=0,bad=[];
 function rec(o,b,q,lo,E,c){if(!o){
  if(b||q)return;
  if(!k&&t===4&&E.filter(x=>x[0]===1).length>=2)return;
  if(t===3&&!k&&E.some(x=>x[0]===1)&&E.filter(x=>x[0]===x[1]-2).length>=2)return;
  n++;if(c>budget)bad.push(E);return;}
 for(let i=lo;i<cand.length;i++){const [v,delta,z,r]=cand[i];if(v>o)break;if(delta<=b&&z<=q)rec(o-v,b-delta,q-z,i,[...E,cand[i]],c+F[v][r]);}}
 rec(N,T,Q,0,[],0);return {d,t,k,n,bad};
}
function refine(E,d,t){
 let ntested=0,leftover=[],min=99;
 function rec(i,L,closed,pick){
  if(i===E.length){if(L)return;ntested++;min=Math.min(min,closed);if(closed<18)leftover.push(pick);return}
  const [o,b,q,r]=E[i];
  for(let s=o%2;s<=Math.min(o,L);s+=2){
   if(q&&s<[0,10,12,14,15][q])continue;
   const n=(o+s)/2,m=(2*o+s-b)/2-q;
   if(m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const a=4*n-m-1,z=q===2?2:q?1:0;
   let best=Math.max(n-F[o][r],z+Math.ceil(5*(a-3*z)/19));
   if(!q)best=Math.max(best,({15:5,19:6,22:7,26:8,30:9,38:11,49:14})[a]||0);
   if(z&&(a-3*z===53||a-3*z===57))best=Math.max(best,z+(a-3*z===53?15:16));
   rec(i+1,L-s,closed+best,[...pick,s]);
  }
 }
 rec(0,20-d+t,0,[]);return {ntested,min,leftover};
}
const cases=[[0,0,3],[2,0,3],[2,1,2],[2,2,0],[4,1,2],[4,2,0],[4,3,0],[4,4,0],[6,3,0],[6,4,0],[6,5,0],[6,6,0]];
let unresolved=[];
for(const [d,t,k] of cases){
 const g=test(d,t,k);let p=0;for(const E of g.bad){const rr=refine(E,d,t);p+=rr.ntested;if(rr.leftover.length)unresolved.push([d,t,E,rr.leftover]);}
 console.log("d,t,k:",d,t,k,"ordinary profiles",g.n,"needing refinement",g.bad.length,"unit allocations on these",p);
}
assert(JSON.stringify(unresolved)===JSON.stringify([[2,2,[[32,6,0,14]],[[20]]]]),"unexpected residue");
console.log("sole residue",JSON.stringify(unresolved));
function bags(r,o,start=0,C=0,A=[],out=[]){if(!r){if(C>8)out.push(A);return out;}for(let j=start;j<tokens.length;j++){const z=tokens[j];if(z[0]<=r&&z[1]<=o)bags(r-z[0],o-z[1],j,C+z[2],[...A,z],out)}return out;}
const bad=bags(14,32);assert(JSON.stringify(bad)===JSON.stringify([[[1,6,1],[13,26,8]]]),"unexpected block multiset");
console.log("residual block tokens",JSON.stringify(bad));
