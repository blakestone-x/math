"use strict";
// Small integer overestimate for feedback in each ordinary shore. No graph generation.
const assert=(x,m)=>{if(!x)throw Error(m)};
const token=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3]];
for(let r=6;r<=16;r++)token.push([r,r===6?13:2*r,Math.floor((2*r-2)/3)]);
const F=Array.from({length:33},()=>Array(17).fill(-Infinity));
for(let v=0;v<=32;v++){F[v][0]=0;for(let r=1;r<=16;r++)for(const [x,y,f] of token)if(v>=y&&r>=x)F[v][r]=Math.max(F[v][r],f+F[v-y][r-x]);}
const cases=[[1,0,2],[1,1,1],[3,0,2],[3,1,1],[3,2,0],[3,3,0],[5,1,2],[5,2,0],[5,3,0],[5,4,0],[5,5,0],[7,3,0],[7,4,0],[7,5,0],[7,6,0],[7,7,0]];
function test(d,t,k){
 const N=32-t-2*k,B=3*t+4*k,z=d-t,budget=(17-d)/2-k;
 const cand=[];
 for(let o=1;o<=N;o++)for(let b=2;b<=Math.min(B,o+2);b++)for(let l=0;l<=z;l++){
  let r=(o-b)/2+1-l;if(!Number.isInteger(r)||r<0||!Number.isFinite(F[o][r])) continue;
  if(l&&(r===0||o<[0,10,12,14,15,16,18,19][l]))continue;
  if(r+l>0&&(o<6||b<=5&&o<16-b))continue;
  if(o===1&&t+k<3 || o===2&&t+k<=3)continue;
  if(o<=3&&t===1&&(k===1||k===2))continue;
  if(r===1&&!l&&o===6&&t+2*k<6)continue;
  cand.push([o,b,l,r]);
 }
 let n=0,bad=[];
 function rec(rem,bcut,eras,lo,E,cost){
  if(!rem){if(bcut||eras)return;if(t===3&&!k&&E.filter(e=>e[0]===1).length>=2)return;n++;if(cost>budget)bad.push(E);return}
  for(let i=lo;i<cand.length;i++){let [o,b,l,r]=cand[i];if(o>rem)break;if(b<=bcut&&l<=eras)rec(rem-o,bcut-b,eras-l,i,[...E,cand[i]],cost+F[o][r]);}
 }
 rec(N,B,z,0,[],0);return {n,bad};
}

const expected={"3,0":[[[10,6,0,3],[18,2,3,6]],[[12,4,0,5],[16,4,3,4]],[[12,6,2,2],[16,2,1,7]],[[14,2,0,7],[14,6,3,2]]],"5,2":[[[12,4,0,5],[18,2,3,6]],[[14,2,0,7],[16,4,3,4]]],"7,3":[[[1,3,0,0],[12,4,0,5],[16,2,4,4]]]};
for(const [d,t,k] of cases){
 let {n,bad}=test(d,t,k);assert(n,"no candidate rows");assert(JSON.stringify(bad)===JSON.stringify(expected[[d,t]]||[]),JSON.stringify([d,t,bad]));console.log(d,t,k,n,JSON.stringify(bad));
}
function tokens(v,r,i=0,A=[],out=[]){if(!r){out.push(A);return out;}for(let j=i;j<token.length;j++){let z=token[j];if(r>=z[0]&&v>=z[1])tokens(v-z[1],r-z[0],j,[...A,z],out);}return out;}
for(const [v,r,target,other] of [[18,6,3,5],[16,4,2,3],[12,2,1,1],[14,2,1,1]]){
 const bad=tokens(v,r).filter(A=>A.reduce((a,z)=>a+z[2],0)>target);
 assert(bad.length===1&&bad[0].length===2&&bad[0][0][0]===1&&bad[0][1][0]===other,"cyclic block profile");
 console.log("repair",v,r,JSON.stringify(bad[0]));
}
