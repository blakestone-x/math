"use strict";
// This verifies integer shore profiles and feedback budgets only: it never generates a host graph.
const assert=(x,m)=>{if(!x)throw Error(m)};
const tokens=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for(let r=7;r<=20;r++)tokens.push([r,2*r,Math.floor((2*r-2)/3)]);
const F=Array.from({length:39},()=>Array(19).fill(-Infinity));
for(let o=0;o<=38;o++){F[o][0]=0;for(let r=1;r<=20;r++)for(const [x,y,c] of tokens)if(o>=y&&r>=x)F[o][r]=Math.max(F[o][r],F[o-y][r-x]+c);}
function test(d,t,k){
 const N=38-t-2*k,T=3*t+4*k,Q=d-t, budget=10-d/2-k;
 const cand=[];for(let o=1;o<=N;o++)for(let b=2;b<=T;b++)for(let q of Q===2?[0,1,2]:Q?[0,Q]:[0]){
 let r=(o-b)/2+1-q;if(!Number.isInteger(r)||r<0||!Number.isFinite(F[o][r]))continue;
 if(q&&(r===0||o<[0,10,12,14,15,16,17,19,20][q]))continue;
 if(r+q>0&&(o<6||(b<=5&&o<16-b)))continue;
 if(!k&&t===3&&!r&&!q&&o<=3)continue; if(o===1&&(!k||t===2&&k===1&&d!==2)||o===1&&t+k<3||o===2&&t+k<=3)continue;
 if(o<=3&&((!t&&k===3&&(d!==0||o!==1))||(t===1&&(k===1||k===2))))continue; if(!t&&k===2&&r+q===0&&o<=4)continue;
 if(r===1&&!q&&o===6&&t+2*k<6)continue; if(!q&&r===1&&o===7&&(t===1&&k===2||!k&&t<=3))continue; if(t===2&&k===1&&(!r&&!q&&o===4||r+q===1&&o<=8))continue;
 cand.push([o,b,q,r]);}
 let n=0,bad=[];
 function rec(o,b,q,lo,E,c){if(!o){
  if(b||q)return;
  if(!t&&k===3&&d===0&&E.filter(x=>x[0]===1).length>=2)return; if(d===2&&t===2&&k===1&&E.filter(x=>x[0]===1).length>=2)return; if(!k&&t===4&&E.filter(x=>x[0]===1).length>=2)return;
  if(t===3&&!k&&E.some(x=>x[0]===1)&&E.filter(x=>x[0]===x[1]-2).length>=2)return;
  n++;if(c>budget)bad.push(E);return;}
 for(let i=lo;i<cand.length;i++){const [v,delta,z,r]=cand[i];if(v>o)break;if(delta<=b&&z<=q)rec(o-v,b-delta,q-z,i,[...E,cand[i]],c+cap(v,r,z));}}
 rec(N,T,Q,0,[],0);return {d,t,k,n,bad};
}
function refine(E,d,t){
 let ntested=0,leftover=[],min=99;
 function rec(i,L,closed,pick){
  if(i===E.length){if(L)return;ntested++;min=Math.min(min,closed);if(closed<22)leftover.push(pick);return}
  const [o,b,q,r]=E[i];
  for(let s=o%2;s<=Math.min(o,L);s+=2){
   if(q&&s<[0,10,12,14,15,16,17,19,20][q])continue;
   const n=(o+s)/2,m=(2*o+s-b)/2-q;
   if(m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const a=4*n-m-1,z=q?1:0;
   let best=Math.max(n-cap(o,r,q),Math.ceil((a+1)/4),z+Math.ceil(5*(a-3*z)/19));
   if(!q)best=Math.max(best,({19:6,22:7,26:8,34:10,49:14})[a]||0);
   
   rec(i+1,L-s,closed+best,[...pick,s]);
  }
 }
 rec(0,26-d+t,0,[]);return {ntested,min,leftover};
}




function cap(o,r,z){let f=Math.min(F[o][r],Math.floor((o-1+r)/5));if(z&&r===2&&o<=12)f=Math.min(f,1);if(z&&r===3&&(o<=18||z>=2&&o<=19))f=Math.min(f,2);return f;}



const rows=[[0,0,3],[2,0,3],[2,1,2],[2,2,1],[4,0,3],[4,1,2],[4,2,1],[4,3,0],[4,4,0],[6,1,2],[6,2,1],[6,3,0],[6,4,0],[6,5,0],[6,6,0],[8,3,0],[8,4,0],[8,5,0],[8,6,0],[8,7,0],[8,8,0]], residue=[];
for(const [d,t,k] of rows){
 const g=test(d,t,k);let p=0;assert(g.n>0,"empty row");
 for(const E of g.bad){const {ntested,leftover}=refine(E,d,t);p+=ntested;if(leftover.length)residue.push([d,t,k,E,leftover]);}
 console.log("d,t,k",d,t,k,"ordinary profiles",g.n,"refined",g.bad.length,"unit allocations",p);
}
const expected=[[0,0,3,[[1,3,0,0],[6,6,0,1],[25,3,0,12]],[[1,2,23],[1,4,21],[1,6,19]]],[0,0,3,[[1,3,0,0],[7,7,0,1],[24,2,0,12]],[[1,1,24],[1,3,22],[1,5,20],[1,7,18]]],[0,0,3,[[1,3,0,0],[10,6,0,3],[21,3,0,10]],[[1,4,21],[1,6,19],[1,8,17],[1,10,15]]],[0,0,3,[[6,6,0,1],[12,4,0,5],[14,2,0,7]],[[2,10,14],[2,12,12],[4,8,14],[4,10,12],[4,12,10],[6,8,12],[6,10,10]]],[0,0,3,[[6,6,0,1],[26,6,0,11]],[[2,24],[4,22],[6,20]]],[2,0,3,[[6,6,0,1],[12,4,0,5],[14,2,2,5]],[[2,8,14],[2,10,12],[4,8,12]]],[2,0,3,[[6,6,0,1],[12,4,2,3],[14,2,0,7]],[[2,12,10]]],[2,0,3,[[6,6,0,1],[13,3,1,5],[13,3,1,5]],[[2,11,11]]],[2,0,3,[[6,6,0,1],[26,6,2,9]],[[2,22],[4,20],[6,18]]],[2,0,3,[[12,10,0,2],[20,2,2,8]],[[6,18],[8,16],[10,14],[12,12]]],[2,2,1,[[1,3,0,0],[12,4,0,5],[21,3,0,10]],[[1,8,17],[1,10,15],[1,12,13]]],[2,2,1,[[1,3,0,0],[33,7,0,14]],[[1,25]]],[4,0,3,[[6,6,0,1],[26,6,4,7]],[[2,20],[4,18],[6,16]]],[4,0,3,[[7,7,0,1],[25,5,4,7]],[[1,21],[3,19],[5,17],[7,15]]],[4,0,3,[[8,8,0,1],[24,4,4,7]],[[0,22],[2,20],[4,18],[6,16]]],[4,0,3,[[10,6,0,3],[22,6,4,5]],[[2,20],[4,18],[6,16]]],[4,0,3,[[12,10,0,2],[20,2,4,6]],[[6,16]]],[4,0,3,[[16,2,4,4],[16,10,0,4]],[[16,6]]],[4,2,1,[[13,7,2,2],[21,3,0,10]],[[13,11]]],[6,1,2,[[8,8,0,1],[25,3,5,7]],[[0,21],[2,19],[4,17]]],[6,1,2,[[9,9,0,1],[24,2,5,7]],[[1,20],[3,18],[5,16]]],[6,1,2,[[10,6,0,3],[23,5,5,5]],[[2,19],[4,17]]],[6,1,2,[[11,7,0,3],[22,4,5,5]],[[1,20],[3,18],[5,16]]],[6,2,1,[[10,6,0,3],[24,4,4,7]],[[2,20],[4,18],[6,16]]],[6,2,1,[[16,2,4,4],[18,8,0,6]],[[16,6]]],[8,3,0,[[10,6,0,3],[25,3,5,7]],[[2,19],[4,17]]],[8,3,0,[[11,7,0,3],[24,2,5,7]],[[1,20],[3,18],[5,16]]]];
assert(JSON.stringify(residue)===JSON.stringify(expected),"unexpected residue");
for(const x of residue){const [d,t,k,E]=x;
 assert(E.reduce((a,[o,b,q,r])=>a+cap(o,r,q),0)===11-d/2-k,"not a one-deletion repair");
 console.log("repair row",JSON.stringify(x));
}
function bags(o,r,c,i=0,A=[],out=[]){if(!r){if(c<0)out.push(A);return out;}for(let j=i;j<tokens.length;j++){const z=tokens[j];if(z[0]<=r&&z[1]<=o)bags(o-z[1],r-z[0],c-z[2],j,[...A,z],out);}return out;}
const goals=[
 [20,8,4,[[[1,6,1],[7,14,4]]]],
 [24,7,4,[[[1,6,1],[1,6,1],[5,12,3]]]],
 [25,7,4,[[[1,6,1],[1,6,1],[5,12,3]]]],
 [22,5,3,[[[1,6,1],[1,6,1],[3,10,2]]]],
 [23,5,3,[[[1,6,1],[1,6,1],[3,10,2]]]],
 [16,4,2,[[[1,6,1],[3,10,2]]]],
 [20,6,3,[[[1,6,1],[5,12,3]],[[3,10,2],[3,10,2]]]],
 [33,14,8,[[[1,6,1],[13,26,8]]]]
];
for(const [o,r,c,want] of goals){const got=bags(o,r,c);assert(JSON.stringify(got)===JSON.stringify(want),"wrong token bag");console.log("block repair",o,r,c,JSON.stringify(got));}
assert(F[14][6]===3&&F[14][4]===2&&F[11][4]===2&&F[11][2]===1,"wrong exchange caps");
