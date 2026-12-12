
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,94:26,95:26};
const rows=[
 [58,2,2657],[58,4,49129],[58,6,547542],[58,8,3409038],
 [60,1,1],[60,3,11483],[60,5,218070],[60,7,1889076],
];
function check(O,t){
 const R=53-O/2,memo=new Map();
 function visit(left,cut,units,lo,c){
  if(!left)return cut||units?[0,INF]:[1,0];
  if(c>=(t<=1?1:Math.floor(3*t/2)))return [0,INF];
  const key=[left,cut,units,lo,c].join(",");
  if(memo.has(key))return memo.get(key);
  let count=0,mn=INF;
  for(let b=lo;b<=cut;b++)for(let o=Math.max(2,b-2);o<=left;o++){
   if((o-b)%2)continue;
   const tree=o===b-2;
   
   if(!tree&&(o<(minCut[b]||6)))continue;
   for(let s=o%2;s<=Math.min(units,o);s+=2){
    const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const f=tree?n:Math.max(Math.ceil((a+1)/4),Math.ceil(5*a/19),strict[a]||0);
    const [n2,v2]=visit(left-o,cut-b,units-s,b,c+1);
    count+=n2;mn=Math.min(mn,f+v2);
   }
  }
  const value=[count,mn];memo.set(key,value);return value;
 }
 return visit(O-t,3*t,R,t?2:0,0);
}
console.log("perfect",58,24,41,70,93,26);
for(const [O,t,expected] of rows){
 const [count,score]=check(O,t);
 if(count!==expected||score!==26)throw Error(JSON.stringify([O,t,count,score]));
 console.log("shore",O,53-O/2,t,count,score);
}
