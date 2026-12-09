
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,111:31,112:31,113:31,114:31};



function check(O,t){
 const R=63-O/2,N=O-t,B=3*t,cmax=t<=1?1:Math.floor(3*t/2);
 const memo=new Map(),parts=Array.from({length:B+1},()=>[]);
 // Same ordered-cut domain as the rank-60 checker; precompute local scores.
 for(let b=t?2:0;b<=B;b++) for(let o=Math.max(2,b-2);o<=N;o++){
  if((o-b)%2)continue;
  const tree=o===b-2;
  if(!tree&&o<(minCut[b]||6))continue;
  if(t===3&&tree&&o<=3)continue;
  if(!tree&&(t===3&&o<=8||(t===4||t===5)&&o<=7))continue;
  for(let s=o%2;s<=Math.min(R,o);s+=2){
   if(b===2&&o===24&&s>14)continue;
   const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const f=tree?n:Math.max(Math.ceil((a+1)/4),Math.ceil(5*a/19),strict[a]||0);
   parts[b].push([o,s,f]);
  }
 }
 function visit(o,b,u,lo,c){
  if(!o)return b||u?[0,INF]:[1,0];
  if(c>=cmax||b<lo||u>o||b>o+2*(cmax-c))return [0,INF];
  const key=((((o*32+b)*32+u)*32+lo)*16+c);
  if(memo.has(key))return memo.get(key);
  let count=0,minimum=INF;
  for(let j=lo;j<=b;j++)for(const [v,s,f] of parts[j]){
   if(v>o)break;
   if(s>u||u-s>o-v||o>v&&b-j<j||b-j>o-v+2*(cmax-c-1))continue;
   const [n,p]=visit(o-v,b-j,u-s,j,c+1);
   count+=n;minimum=Math.min(minimum,f+p);
  }
  const result=[count,minimum];memo.set(key,result);return result;
 }
 return visit(N,B,R,t?2:0,0);
}


const rows=[[68,29,1,1,31],[68,29,3,44900,31],[68,29,5,966639,31],[68,29,7,10413773,31],[68,29,9,64791500,31],[70,28,0,1,31],[70,28,2,8860,31],[70,28,4,385689,31],[70,28,6,5252607,31],[70,28,8,41859718,31]];
for(const [O,R,t,expected,target] of rows){
 const [n,w]=check(O,t);
 if(R!==63-O/2||n!==expected||w!==target)throw Error(JSON.stringify([O,R,t,n,w]));
 console.log("shore",O,R,t,n,w);
}
