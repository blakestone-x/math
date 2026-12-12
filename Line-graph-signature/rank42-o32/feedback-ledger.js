"use strict";
// Small integer overestimate for feedback in each ordinary shore. No graph generation.
const assert=(x,m)=>{if(!x)throw Error(m)};
const token=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3]];
for(let r=6;r<=16;r++)token.push([r,r===6?13:2*r,Math.floor((2*r-2)/3)]);
const F=Array.from({length:33},()=>Array(17).fill(-Infinity));
for(let v=0;v<=32;v++){F[v][0]=0;for(let r=1;r<=16;r++)for(const [x,y,f] of token)if(v>=y&&r>=x)F[v][r]=Math.max(F[v][r],f+F[v-y][r-x]);}
function test(d,t,k){
 const N=32-t-2*k,B=3*t+4*k,z=d-t,budget=(17-d)/2-k;
 const cand=[];
 for(let o=1;o<=N;o++)for(let b=2;b<=Math.min(B,o+2);b++)for(let l of z>=4?[0,z]:Array.from({length:z+1},(_,j)=>j)){
  let r=(o-b)/2+1-l;if(!Number.isInteger(r)||r<0||!Number.isFinite(F[o][r])) continue;
  if(l&&(r===0||o<[0,10,12,14,15,16,17,19][l]))continue;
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



function refine(E,d,t,k){let failed=[],ntested=0;function rec(i,left,sum,P){if(i===E.length){if(!left){ntested++;if(sum<20)failed.push(P);}return}
const [o,b,l,r]=E[i];for(let s=o%2;s<=Math.min(o,left);s+=2){
 if(l&&s<[0,10,12,14,15,16,17,19][l])continue;
 let n=(o+s)/2,m=(2*o+s-b)/2-l;
 if(m>Math.min(2*n,Math.floor(n*n/4)))continue;
 let a=4*n-m-1,z=l?1:0,best=Math.max(n-F[o][r],z+Math.ceil(5*(a-3*z)/19));
 if(!l)best=Math.max(best,({15:5,19:6,22:7,26:8,30:9,38:11,49:14})[a]||0);
 if(z&&(a-3===53||a-3===57))best=Math.max(best,z+(a-3===53?15:16));
 rec(i+1,left-s,sum+best,[...P,s]);}}
 rec(0,25-d+t,0,[]);return {failed,ntested};}
const CASES=[[1,0,2],[1,1,1],[3,0,2],[3,1,1],[3,2,0],[3,3,0],[5,0,2],[5,1,1],[5,2,0],[5,3,0],[5,4,0],[5,5,0],[7,1,1],[7,2,0],[7,3,0],[7,4,0],[7,5,0],[7,6,0],[7,7,0]];
const results=[];
for(const [d,t,k] of CASES){const {n,bad}=test(d,t,k);assert(n>0,"empty necessary row");let p=0;for(const E of bad){const {failed,ntested}=refine(E,d,t,k);p+=ntested;if(failed.length)results.push([d,t,E,failed]);}console.log("d,t,k",d,t,k,"profiles",n,"refined",bad.length,"unit allocations",p);}
const EXPECTED=[[3,0,[[10,6,0,3],[18,2,3,6]],[[4,18],[6,16],[8,14]]],[3,0,[[12,4,0,5],[16,4,3,4]],[[8,14]]],[3,0,[[12,6,2,2],[16,2,1,7]],[[12,10]]],[5,0,[[3,5,0,0],[25,3,5,7]],[[1,19],[3,17]]],[5,0,[[4,6,0,0],[24,2,5,7]],[[0,20],[2,18],[4,16]]],[5,0,[[10,6,0,3],[18,2,5,4]],[[4,16]]],[5,0,[[28,8,5,6]],[[20]]],[5,2,[[12,4,0,5],[18,2,3,6]],[[8,14]]],[7,1,[[11,5,0,4],[18,2,6,3]],[[1,18]]],[7,1,[[29,7,6,6]],[[19]]],[7,2,[[30,6,5,8]],[[20]]]];
assert(JSON.stringify(results)===JSON.stringify(EXPECTED),"unexpected residues "+JSON.stringify(results));
for(const row of results)console.log("residue",JSON.stringify(row));
function enumerate(v,r,min=0,A=[],out=[]){if(!r){out.push(A);return out;}for(let j=min;j<token.length;j++){const U=token[j];if(U[1]<=v&&U[0]<=r)enumerate(v-U[1],r-U[0],j,[...A,U],out);}return out;}
for(const [v,r,w,rings,B] of [[18,6,3,1,[5,12,3]],[16,4,2,1,[3,10,2]],[25,7,4,2,[5,12,3]],[24,7,4,2,[5,12,3]],[28,6,4,3,[3,10,2]],[29,6,4,3,[3,10,2]],[30,8,5,3,[5,12,3]],[12,2,1,2,null],[18,3,2,3,null]]){
 const bad=enumerate(v,r).filter(A=>A.reduce((a,U)=>a+U[2],0)>w);
 const want=[...Array.from({length:rings},()=>[1,6,1]),...(B?[B]:[])];
 assert(bad.length===1&&JSON.stringify(bad[0])===JSON.stringify(want),"block repair");
 if(B)assert(F[B[1]+v-want.reduce((a,U)=>a+U[1],0)][B[0]-1]<=B[2]-1,"no saved deletion");
 console.log("block repair",v,r,w,JSON.stringify(want));}
