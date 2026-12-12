
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,112:31,113:31,114:31,115:32,116:32,117:32,118:33,119:33,120:33,121:33,104:29,111:31,29:9,40:12,44:13,59:17,74:21,89:25,48:14,85:24};


const rows=[[72,1,1],[72,3,89130],[72,5,1996084],[72,7,23320571],[72,9,155391791],[74,0,1],[74,2,13409],[74,4,784758],[74,6,11352693],[74,8,96236036],[74,10,530328704],[76,1,1],[76,3,140970],[76,5,3503862],[76,7,44124172],[76,9,316596302],[78,0,1],[78,2,16358],[78,4,1245593],[78,6,19796803],[78,8,178174735]];
function check(O,t){
 const R=67-O/2,memo=new Map();
 function visit(left,cut,units,lo,c){
  if(!left)return cut||units?[0,INF]:[1,0];
  if(c>=(t<=1?1:Math.floor(3*t/2)))return [0,INF];
  const key=((((left*32+cut)*32+units)*32+lo)*16+c);
  if(memo.has(key))return memo.get(key);
  let count=0,mn=INF;
  for(let b=lo;b<=cut;b++)for(let o=Math.max(2,b-2);o<=left;o++){
   if((o-b)%2)continue;
   const tree=o===b-2;
   if((t===3||t===5)&&o===b&&(o===6||o===7))continue;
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

for(const [O,t,expected] of rows){
 const [count,score]=check(O,t);
 if(count!==expected||score!==33)throw Error(JSON.stringify([O,t,count,score]));
 
 
 
 console.log("shore",O,67-O/2,t,count,score);
}
