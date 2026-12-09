
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,112:31,113:31,114:31};


// Kernel feedback caps for simple triangle-free subcubic graphs.
function four(max){
 const C=Array.from({length:max+1},()=>Array(30).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<25;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
 if(o>=min){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);}
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}

const {C}=four(50);
const c=a=>Math.ceil(5*a/19);
function possible(a){for(let n=1;2*n<=a+1;n++){
 const m=4*n-a-1;
 if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
}return false;}
const factorRows=[
 [112,[[11,100]],[37,35,33,31,31,31,31,31]],
 [113,[],[37,36,34,32,31,31,31,31]],
 [114,[],[37,35,33,32,32,31,31,31]],
];
for(const [a,cutExpected,subExpected] of factorRows){
 const bridges=[],cuts=[],sub=[];
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||mode&&x===3)continue;
  const sx=Math.max(c(x),strict[x]||0),sy=Math.max(c(y),strict[y]||0);
  if(sx+sy>=31)continue;
  if(mode&&c(x)+c(y)===30&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cuts:bridges).push([x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++)sub.push(n-C[n][3*n-a]);
 if(bridges.length||JSON.stringify(cuts)!==JSON.stringify(cutExpected)||
    JSON.stringify(sub)!==JSON.stringify(subExpected)||sub.some(f=>f<31))
  throw Error(JSON.stringify([a,bridges,cuts,sub]));
 console.log("factor",a,31,JSON.stringify(bridges),JSON.stringify(cuts),sub.join(","));
}

const rows=[
 [72,1,1],[72,3,76300],[72,5,1810888],[72,7,19938241],[72,9,133748812],
 [74,0,1],[74,2,11817],[74,4,643819],[74,6,9222339],[74,8,78051849],
];
function check(O,t){
 const R=63-O/2,memo=new Map();
 function visit(left,cut,units,lo,c){
  if(!left)return cut||units?[0,INF]:[1,0];
  if(c>=(t<=1?1:Math.floor(3*t/2)))return [0,INF];
  const key=((((left*32+cut)*32+units)*32+lo)*16+c);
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

for(const [O,t,expected] of rows){
 const [count,score]=check(O,t);
 if(count!==expected||score!==31)throw Error(JSON.stringify([O,t,count,score]));
 
 
 
 console.log("shore",O,63-O/2,t,count,score);
}
