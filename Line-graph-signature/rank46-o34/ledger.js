"use strict";
// This verifies integer shore profiles and feedback budgets only: it never generates a host graph.
const assert=(x,m)=>{if(!x)throw Error(m)};
const tokens=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for(let r=7;r<=18;r++)tokens.push([r,2*r,Math.floor((2*r-2)/3)]);
const F=Array.from({length:35},()=>Array(19).fill(-Infinity));
for(let o=0;o<=34;o++){F[o][0]=0;for(let r=1;r<=18;r++)for(const [x,y,c] of tokens)if(o>=y&&r>=x)F[o][r]=Math.max(F[o][r],F[o-y][r-x]+c);}
function test(d,t,k){
 const N=34-t-2*k,T=3*t+4*k,Q=d-t, budget=9-d/2-k;
 const cand=[];for(let o=1;o<=N;o++)for(let b=t||k?2:0;b<=T;b++)for(let q of Q>4?[0,Q]:Array.from({length:Q+1},(_,j)=>j)){
 let r=(o-b)/2+1-q;if(!Number.isInteger(r)||r<0||!Number.isFinite(F[o][r]))continue;
 if(q&&(r===0||o<[0,10,12,14,15,16,17,19,20][q]))continue;
 if(r+q>0&&(o<6||(b<=5&&o<16-b)))continue;
 if(b<=5&&34-o>b-2&&34-o<16-b)continue;
 if(d===6&&t===0&&k===2&&o===20&&b===2)continue;
 if(o===1&&!k||o===1&&t+k<3||o===2&&t+k<=3)continue;
 if(o<=3&&((!t&&k===3)||(t===1&&(k===1||k===2)&&(d!==6||o!==1))||(t===2&&k===1&&o!==1)))continue; if(!k&&t===3&&!r&&!q&&o<=3)continue; if(!t&&k===2&&r+q===0&&o<=4)continue;
 if(r===1&&!q&&o===6&&t+2*k<6)continue; if(!q&&r===1&&o===7&&(t===1&&k===2||!k&&t<=3))continue; if(t===2&&k===1&&(!r&&!q&&o===4||r+q===1&&o<=8))continue;
 cand.push([o,b,q,r]);}
 let n=0,bad=[];
 function rec(o,b,q,lo,E,c){if(!o){
  if(b||q)return;
  if(k&&t===2&&E.filter(x=>x[0]===1).length>=2)return; if(k&&t===1&&E.filter(x=>x[0]===1).length>=2)return; if(!k&&t===4&&E.filter(x=>x[0]===1).length>=2)return;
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
   if(!q)best=Math.max(best,({15:5,19:6,22:7,26:8,34:10,49:14})[a]||0);
   
   rec(i+1,L-s,closed+best,[...pick,s]);
  }
 }
 rec(0,28-d+t,0,[]);return {ntested,min,leftover};
}

function cap(o,r,q){let f=Math.min(F[o][r],Math.floor((o-1+r)/5));if(q&&r===2&&o<=12)f=Math.min(f,1);if(q&&r===3&&(o<=18||q>=2&&o<=19))f=Math.min(f,2);if(q&&o<5*(q+1)&&r===2&&o<=15)f=Math.min(f,1);if(q&&o<5*(q+1)&&r===3&&o<=21)f=Math.min(f,2);return f;}

const rows=[[0,0,2],[2,0,2],[2,1,1],[2,2,0],[4,0,2],[4,1,1],[4,2,1],[4,3,0],[4,4,0],[6,0,2],[6,1,2],[6,2,1],[6,3,0],[6,4,0],[6,5,0],[6,6,0],[8,1,1],[8,2,1],[8,3,0],[8,4,0],[8,5,0],[8,6,0],[8,7,0]], residue=[], cells=[];
for(const [d,t,k] of rows) {
 const a=test(d,t,k);assert(a.n>0,"empty row");let allocations=0;
 for(const E of a.bad) {
  const z=refine(E,d,t);allocations+=z.ntested;
  if(z.leftover.length)residue.push([d,t,k,E,z.leftover]);
 }
 cells.push([d,t,k,a.n,a.bad.length,allocations]);
}

const expectedCells=[[0,0,2,11,0,0],[2,0,2,29,3,9],[2,1,1,17,0,0],[2,2,0,7,1,1],[4,0,2,34,12,14],[4,1,1,28,6,13],[4,2,1,64,0,0],[4,3,0,29,0,0],[4,4,0,45,0,0],[6,0,2,6,3,3],[6,1,2,22,3,4],[6,2,1,73,4,3],[6,3,0,46,0,0],[6,4,0,102,0,0],[6,5,0,147,0,0],[6,6,0,190,0,0],[8,1,1,3,2,2],[8,2,1,15,3,3],[8,3,0,15,0,0],[8,4,0,104,0,0],[8,5,0,167,0,0],[8,6,0,260,0,0],[8,7,0,302,0,0]];
const expected=[[2,0,2,[[10,6,0,3],[20,2,2,8]],[[6,20],[8,18],[10,16]]],[2,0,2,[[12,4,0,5],[18,4,2,6]],[[8,18],[10,16],[12,14]]],[2,0,2,[[14,2,0,7],[16,6,2,4]],[[10,16],[12,14],[14,12]]],[2,2,0,[[32,6,0,14]],[[28]]],[4,0,2,[[10,6,0,3],[20,2,4,6]],[[4,20],[6,18],[8,16]]],[4,0,2,[[12,4,0,5],[18,4,4,4]],[[8,16]]],[4,0,2,[[12,4,2,3],[18,4,2,6]],[[12,12]]],[4,0,2,[[12,6,1,3],[18,2,3,6]],[[10,14]]],[4,0,2,[[13,5,0,5],[17,3,4,4]],[[7,17],[9,15]]],[4,0,2,[[14,2,2,5],[16,6,2,4]],[[12,12]]],[4,0,2,[[14,4,1,5],[16,4,3,4]],[[10,14]]],[4,0,2,[[14,6,0,5],[16,2,4,4]],[[8,16]]],[4,0,2,[[30,8,4,8]],[[24]]],[4,1,1,[[11,5,1,3],[20,2,2,8]],[[11,14]]],[4,1,1,[[12,4,0,5],[19,3,3,6]],[[8,17],[10,15]]],[4,1,1,[[13,3,1,5],[18,4,2,6]],[[11,14],[13,12]]],[4,1,1,[[13,5,0,5],[18,2,3,6]],[[7,18],[9,16],[11,14]]],[4,1,1,[[14,2,0,7],[17,5,3,4]],[[10,15]]],[4,1,1,[[15,3,0,7],[16,4,3,4]],[[9,16],[11,14]]],[6,0,2,[[30,8,6,6]],[[22]]],[6,1,2,[[1,3,0,0],[10,6,0,3],[18,2,5,4]],[[1,4,18],[1,6,16]]],[6,1,2,[[1,3,0,0],[28,8,5,6]],[[1,22]]],[6,2,1,[[1,3,0,0],[12,4,0,5],[17,3,4,4]],[[1,8,15]]],[6,2,1,[[1,3,0,0],[13,5,0,5],[16,2,4,4]],[[1,7,16]]],[8,1,1,[[31,7,7,6]],[[21]]],[8,2,1,[[1,3,0,0],[29,7,6,6]],[[1,21]]],[8,2,1,[[30,10,6,5]],[[22]]]];
assert(JSON.stringify(cells)===JSON.stringify(expectedCells),"unexpected counts");
assert(JSON.stringify(residue)===JSON.stringify(expected),"unexpected residue");
for(const row of cells)console.log("d,t,k,profiles,unit-refined,allocations",JSON.stringify(row));
for(const x of residue) {
 const [d,t,k,E]=x;
 assert(E.reduce((a,[o,b,q,r])=>a+cap(o,r,q),0)===10-d/2-k,"not a one-deletion repair");
 console.log("repair row",JSON.stringify(x));
}
function bags(o,r,c,i=0,A=[],out=[]){if(!r){if(c<0)out.push(A);return out;}for(let j=i;j<tokens.length;j++){const z=tokens[j];if(z[0]<=r&&z[1]<=o)bags(o-z[1],r-z[0],c-z[2],j,[...A,z],out);}return out;}

const goals=[[20,8,4,[[[1,6,1],[7,14,4]]]],[18,6,3,[[[1,6,1],[5,12,3]]]],[16,4,2,[[[1,6,1],[3,10,2]]]],[20,6,3,[[[1,6,1],[5,12,3]],[[3,10,2],[3,10,2]]]],[18,4,2,[[[1,6,1],[1,6,1],[2,6,1]],[[1,6,1],[3,10,2]]]],[17,4,2,[[[1,6,1],[3,10,2]]]],[30,8,5,[[[1,6,1],[1,6,1],[1,6,1],[5,12,3]]]],[19,6,3,[[[1,6,1],[5,12,3]]]],[30,6,4,[[[1,6,1],[1,6,1],[1,6,1],[1,6,1],[2,6,1]],[[1,6,1],[1,6,1],[1,6,1],[3,10,2]]]],[28,6,4,[[[1,6,1],[1,6,1],[1,6,1],[3,10,2]]]],[29,6,4,[[[1,6,1],[1,6,1],[1,6,1],[3,10,2]]]],[31,6,4,[[[1,6,1],[1,6,1],[1,6,1],[1,6,1],[2,6,1]],[[1,6,1],[1,6,1],[1,6,1],[3,10,2]]]],[30,5,4,[[[1,6,1],[1,6,1],[1,6,1],[1,6,1],[1,6,1]]]],[32,14,8,[[[1,6,1],[13,26,8]]]]];
for(const [o,r,c,want] of goals) {
 const got=bags(o,r,c);
 assert(JSON.stringify(got)===JSON.stringify(want),"unexpected token bag");
 console.log("token repair",o,r,c,JSON.stringify(got));
}
assert(F[14][6]===3&&F[14][4]===2&&F[11][4]===2&&F[11][2]===1,"wrong exchange caps");
