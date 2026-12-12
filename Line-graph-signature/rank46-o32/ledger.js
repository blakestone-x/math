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
 for(let o=1;o<=N;o++)for(let b=2;b<=Math.min(B,o+2);b++)for(let l of z>=5?[0,z]:Array.from({length:z+1},(_,j)=>j)){
  let r=(o-b)/2+1-l;if(!Number.isInteger(r)||r<0||!Number.isFinite(F[o][r])) continue;
  if(l&&(r===0||o<[0,10,12,14,16,17,18,19,20][l]))continue;
  if(r+l>0&&(o<6||b<=5&&o<16-b))continue;
  if(o===1&&!k)continue; if(o===1&&t+k<3 || o===2&&t+k<=3)continue;
  if(o<=3&&t===1&&(k===1||k===2))continue;
  if(r===1&&!l&&o===6&&t+2*k<6)continue;
  if(r===1&&!l&&o===7&&t===3&&!k)continue;
  cand.push([o,b,l,r]);
 }
 let n=0,bad=[];
 function rec(rem,bcut,eras,lo,E,cost){
  if(!rem){if(bcut||eras)return;if(t===3&&!k&&E.filter(e=>e[0]===1).length>=2)return;n++;if(cost>budget)bad.push(E);return}
  for(let i=lo;i<cand.length;i++){let [o,b,l,r]=cand[i];if(o>rem)break;if(b<=bcut&&l<=eras)rec(rem-o,bcut-b,eras-l,i,[...E,cand[i]],cost+F[o][r]);}
 }
 rec(N,B,z,0,[],0);return {n,bad};
}



function refine(E,d,t,k){let failed=[],ntested=0;function rec(i,left,sum,P){if(i===E.length){if(!left){ntested++;if(sum<22)failed.push(P);}return}
const [o,b,l,r]=E[i];for(let s=o%2;s<=Math.min(o,left);s+=2){
 if(l&&s<[0,10,12,14,16,17,18,19,20][l])continue;
 let n=(o+s)/2,m=(2*o+s-b)/2-l;
 if(m>Math.min(2*n,Math.floor(n*n/4)))continue;
 let a=4*n-m-1,z=l?1:0,best=Math.max(n-(l&&r===2&&o<=12?Math.min(1,F[o][r]):l&&r===3&&(o<=18||l>=6&&o<=19)?Math.min(2,F[o][r]):l===3&&r===2&&o<=14?1:l===4&&r===4&&o<=17?2:F[o][r]),z+Math.ceil(5*(a-3*z)/19),Math.ceil((a+1)/4),n-Math.floor((o-1+r)/5));
 if(!l)best=Math.max(best,({19:6,22:7,26:8,})[a]||0);
 rec(i+1,left-s,sum+best,[...P,s]);}}
 rec(0,29-d+t,0,[]);return {failed,ntested};}const CASES=[[3,0,2],[3,1,1],[3,2,0],[3,3,0],[5,0,2],[5,1,1],[5,2,0],[5,3,0],[5,4,0],[7,1,1],[7,2,0],[7,3,0],[7,4,0],[7,5,0],[9,3,0],[9,4,0],[9,5,0],[9,6,0]];
const results=[];
for(const [d,t,k] of CASES){const {n,bad}=test(d,t,k);let p=0;for(const E of bad){const {failed,ntested}=refine(E,d,t,k);p+=ntested;if(failed.length)results.push([d,t,E,failed]);}console.log("d,t,k",d,t,k,"profiles",n,"refined",bad.length,"unit allocations",p);}


const expected=[[3,0,[[10,6,0,3],[18,2,3,6]],[[8,18],[10,16]]],[3,0,[[12,4,0,5],[16,4,3,4]],[[10,16],[12,14]]],[5,0,[[3,5,0,0],[25,3,5,7]],[[1,23],[3,21]]],[5,0,[[4,6,0,0],[24,2,5,7]],[[0,24],[2,22],[4,20]]],[5,0,[[10,6,0,3],[18,2,5,4]],[[6,18]]],[5,0,[[28,8,5,6]],[[24]]],[5,1,[[11,5,1,3],[18,2,3,6]],[[11,14]]],[5,1,[[13,3,1,5],[16,4,3,4]],[[11,14]]],[5,2,[[12,4,0,5],[18,2,3,6]],[[8,18],[10,16],[12,14]]],[5,2,[[14,2,0,7],[16,4,3,4]],[[10,16],[12,14]]],[7,1,[[29,7,6,6]],[[23]]],[7,2,[[30,6,5,8]],[[24]]]];assert(JSON.stringify(results)===JSON.stringify(expected),"profile coverage");
for(const [d,t,A] of results){const k=CASES.find(a=>a[0]===d&&a[1]===t)[2];assert(A.reduce((x,[o,b,q,r])=>x+F[o][r],0)===(17-d)/2-k+1,"repair budget");}
for(const x of results)console.log('repair',JSON.stringify(x));
