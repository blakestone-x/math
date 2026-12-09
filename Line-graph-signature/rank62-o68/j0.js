
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30};



function check(t){
 const O=68,R=27,N=O-t,B=3*t,cmax=t<=1?1:Math.floor(3*t/2);
 const memo=new Map(),parts=Array.from({length:B+1},()=>[]);
 // Same ordered-cut domain as the rank-60 checker; precompute local scores.
 for(let b=2;b<=B;b++) for(let o=Math.max(2,b-2);o<=N;o++){
  if((o-b)%2)continue;
  const tree=o===b-2;
  if(!tree&&o<(minCut[b]||6))continue;
  for(let s=o%2;s<=Math.min(R,o);s+=2){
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
 return visit(N,B,R,2,0);
}

const expected=[[1,1,30],[3,43326,30],[5,974186,30],[7,9815705,30],[9,61132900,30]];
for(const [t,N,T] of expected){
 const [n,w]=check(t);
 if(n!==N||w!==T)throw Error(JSON.stringify([t,n,w]));
 console.log("shore",68,27,t,n,w);
}
