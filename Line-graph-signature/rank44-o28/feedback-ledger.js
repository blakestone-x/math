"use strict";
// This verifies integer shore profiles and feedback budgets only: it never generates a host graph.
const assert=(x,m)=>{if(!x)throw Error(m)};
const tokens=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for(let r=7;r<=16;r++)tokens.push([r,2*r,Math.floor((2*r-2)/3)]);
const F=Array.from({length:29},()=>Array(19).fill(-Infinity));
for(let o=0;o<=28;o++){F[o][0]=0;for(let r=1;r<=16;r++)for(const [x,y,c] of tokens)if(o>=y&&r>=x)F[o][r]=Math.max(F[o][r],F[o-y][r-x]+c);}
function test(d,t,k,hit=false){
 const N=28-t-2*k,T=3*t+4*k-(hit?2:0),Q=d-t, budget=(15-d)/2-k;
 const cand=[];for(let o=1;o<=N;o++)for(let b=2;b<=T;b++)for(let q of Q<=4?Array.from({length:Q+1},(_,j)=>j):[0,Q]){
 let r=(o-b)/2+1-q;if(!Number.isInteger(r)||r<0||!Number.isFinite(F[o][r]))continue;
 if(q&&(r===0||o<[0,10,12,14,15,16,17,19,20][q]))continue;
 if(r+q>0&&(o<6||(b<=5&&o<16-b)))continue;
 if(!k&&t===3&&!r&&!q&&o<=3)continue; if(o===1&&(!k||t+k<3)||o===2&&t+k<=3)continue; if(hit&&r+q===0&&o<=3)continue;
 if(o<=3&&((!t&&k===3)||(t===1&&k===1&&!hit)))continue; if(!t&&k===2&&r+q===0&&o<=4)continue;
 if(r===1&&!q&&o===6&&t+2*k<6)continue;  if(t===2&&k===1&&(!r&&!q&&o===4||r+q===1&&o<=8))continue;
 cand.push([o,b,q,r]);}
 let n=0,bad=[];
 function rec(o,b,q,lo,E,c){if(!o){
  if(b||q)return;
  if(!k&&t===4&&E.filter(x=>x[0]===1).length>=2)return;
  if(t===3&&!k&&E.some(x=>x[0]===1)&&E.filter(x=>x[0]===x[1]-2).length>=2)return;
  n++;if(c>budget)bad.push(E);return;}
 for(let i=lo;i<cand.length;i++){const [v,delta,z,r]=cand[i];if(v>o)break;if(hit&&(v!==N||delta!==T))continue;if(delta<=b&&z<=q)rec(o-v,b-delta,q-z,i,[...E,cand[i]],c+cap(v,r,z));}}
 rec(N,T,Q,0,[],0);return {d,t,k,n,bad};
}

function cap(o,r,z){let f=Math.min(F[o][r],Math.floor((o-1+r)/5));if(z&&r===2&&o<=12)f=Math.min(f,1);if(z&&r===3&&o<=18)f=Math.min(f,2);return f;}
const rows=[[3,0,1,false],[3,1,0,false],[5,0,2,false],[5,0,1,false],[5,1,1,false],[5,1,1,true],[5,2,0,false],[7,0,2,false],[7,1,0,false],[7,2,0,false],[7,3,0,false],[9,2,0,false],[9,3,0,false],[9,4,0,false]], residue=[];
for(const [d,t,k,hit] of rows){const g=test(d,t,k,hit);assert(g.n>0,"empty necessary row");for(const E of g.bad)residue.push([d,t,k,hit,E]);console.log("d,t,k,hit",d,t,k,Number(hit),"profiles",g.n,"repairs",g.bad.length);}
const expected=[[3,0,1,false,[[26,4,3,9]]],[3,1,0,false,[[27,3,2,11]]],[5,0,2,false,[[24,8,5,4]]],[5,0,1,false,[[26,4,5,7]]],[5,1,1,true,[[25,5,4,7]]],[7,1,0,false,[[27,3,6,7]]],[9,2,0,false,[[26,6,7,4]]]];
assert(JSON.stringify(residue)===JSON.stringify(expected),"unexpected residue "+JSON.stringify(residue));
for(const x of residue)console.log("repair row",JSON.stringify(x));
function bags(o,r,b,i=0,A=[],out=[]){if(!r){if(b<0)out.push(A);return out;}for(let j=i;j<tokens.length;j++){const z=tokens[j];if(z[0]<=r&&z[1]<=o)bags(o-z[1],r-z[0],b-z[2],j,[...A,z],out);}return out;}
const goals=[
 [26,9,5,[[[1,6,1],[1,6,1],[7,14,4]]]],
 [27,11,6,[[[1,6,1],[10,20,6]]]],
 [24,4,3,[[[1,6,1],[1,6,1],[1,6,1],[1,6,1]]]],
 [25,7,4,[[[1,6,1],[1,6,1],[5,12,3]]]],
 [26,7,4,[[[1,6,1],[1,6,1],[5,12,3]],[[1,6,1],[3,10,2],[3,10,2]]]],
 [27,7,4,[[[1,6,1],[1,6,1],[5,12,3]],[[1,6,1],[3,10,2],[3,10,2]]]],
 [26,4,3,[[[1,6,1],[1,6,1],[1,6,1],[1,6,1]]]]
];
for(const [o,r,b,want] of goals){const got=bags(o,r,b);assert(JSON.stringify(got)===JSON.stringify(want),"wrong token bags");console.log("block repair",o,r,b,JSON.stringify(got));}
assert(F[14][6]===3&&F[15][4]===2&&F[11][4]===2&&F[11][2]===1,"wrong local feedback caps");