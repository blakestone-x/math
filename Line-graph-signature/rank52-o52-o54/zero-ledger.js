"use strict";

function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(31).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<31;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(54);

const lit={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,82:23,83:23,86:24,87:24};
const mins={2:14,3:13,4:12,5:11};
function cell(O,t){
 const R=51-O/2,memo=new Map(), rows=Array.from({length:3*t+1},()=>[]);
 for(let b=2;b<=3*t;b++)for(let o=Math.max(2,b-2);o<=O-t;o++){
  if((o-b)%2)continue;
  const tree=o===b-2,r=1+(o-b)/2;
  if(tree&&(t===2&&o<=2||t===3&&o<=3))continue;
  if(!tree&&(o<(mins[b]||6)||t===3&&o<=8||[4,5].includes(t)&&o<=7))continue;
  if(mins[b]&&O-o>b-2&&O-o<mins[b])continue;
  for(let s=o%2;s<=Math.min(o,R);s+=2){
   const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4))||B[o][r]<0)continue;
   const f=tree?n:Math.max(n-Math.min(B[o][r],Math.floor((o-1+r)/5)),Math.ceil((a+1)/4),Math.ceil(5*a/19),lit[a]||0);
   if(!Number.isFinite(f))throw Error([O,t,o,b,s,n,m,r]);
   rows[b].push([o,b,s,f]);
  }
 }
 function evalp(Orem,Brem,Srem,lo){
  if(!Orem)return !Brem&&!Srem?[1,0]:[0,Infinity];
  if(Brem<lo||Srem>Orem)return [0,Infinity];
  const key=[Orem,Brem,Srem,lo].join(), prev=memo.get(key);if(prev)return prev;
  let count=0,min=Infinity;
  for(let b=lo;b<=Brem;b++)for(const [o,,s,f] of rows[b]){
   if(o>Orem)break;if(s>Srem)continue;
   const [c,a]=evalp(Orem-o,Brem-b,Srem-s,b);count+=c;min=Math.min(min,a+f);
  }
  const z=[count,min];memo.set(key,z);return z;
 }
 const bad=[];
 function find(Orem,Brem,Srem,lo,parts,score){
  if(score+evalp(Orem,Brem,Srem,lo)[1]>=25)return;
  if(!Orem){bad.push([parts,score]);return;}
  for(let b=lo;b<=Brem;b++)for(const [o,,s,f] of rows[b]){
   if(o>Orem)break;if(s>Srem)continue;
   find(Orem-o,Brem-b,Srem-s,b,[...parts,[o,b,s]],score+f);
  }
 }
 const [count,min]=evalp(O-t,3*t,R,2);find(O-t,3*t,R,2,[],0);
 return [O,t,count,bad];
}

const rows=[[52,1],[52,3],[52,5],[52,7],[54,2],[54,4],[54,6],[54,8]],expected=[[52,1,1,[[[[51,3,25]],24]]],[52,3,3740,[[[[49,9,25]],24]]],[52,5,49766,[[[[39,7,25],[8,8,0]],24]]],[52,7,387480,[]],[54,2,1528,[[[[52,6,24]],24]]],[54,4,24611,[[[[42,4,24],[8,8,0]],24],[[[50,12,24]],24]]],[54,6,254985,[]],[54,8,1436039,[]]];
const got=rows.map(row=>cell(...row));
if(JSON.stringify(got)!==JSON.stringify(expected))throw Error(JSON.stringify(got));
for(const row of got) {
 for(const [,best] of row[3])if(best!==24)throw Error("not exactly one quotient pair short");
 console.log("ordinary",JSON.stringify(row));
}
