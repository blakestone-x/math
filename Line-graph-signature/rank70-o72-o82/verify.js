
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,112:31,113:31,114:31,115:32,116:32,117:32,118:33,119:33,120:33,121:34,122:34,123:34,124:34,125:34,66:19,70:20,96:27,100:28,107:30,55:16,77:22,81:23,88:25,104:29,111:31,29:9,40:12,44:13,59:17,74:21,89:25,48:14,85:24};



function check(O,t){
 const R=69-O/2, L=O-t, D=3*t,cmax=t<=1?1:Math.floor(D/2),lo0=t?2:0, memo=new Map();
 const P=Array.from({length:D+1},()=>[]);
 for(let b=lo0;b<=D;b++)for(let o=Math.max(2,b-2);o<=L;o++){
  if((o-b)%2)continue;
  const tree=o===b-2;
  if((t===3||t===5)&&o===b&&(o===6||o===7))continue;
  if(tree&&t<=3&&o<=3)continue;
  if(!tree&&(o<(minCut[b]||6)||t===3&&o<=8||(t===4||t===5)&&o<=7))continue;
  for(let s=o%2;s<=Math.min(R,o);s+=2){
   const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const f=tree?n:Math.max(Math.ceil((a+1)/4),Math.ceil(5*a/19),strict[a]||0);
   P[b].push([o,s,f,a]);
  }
 }
 function visit(l,d,s,lo,c){
  if(!l)return d||s?[0,INF]:[1,0];
  if(c>=cmax||s>l||d<lo)return [0,INF];
  const key=((((l*64+d)*64+s)*64+lo)*32+c);
  if(memo.has(key))return memo.get(key);
  let count=0, min=INF;
  for(let b=lo;b<=d;b++){
   const dt=d-b;if(dt&&dt<b)continue;
   for(const [o,u,f] of P[b]){
    if(o>l)break;
    if(u>s||s-u>l-o||o===l&&(dt||u!==s)||o<l&&!dt)continue;
    const [n,fn]=visit(l-o,dt,s-u,b,c+1);count+=n;min=Math.min(min,f+fn);
   }
  }
  const v=[count,min];memo.set(key,v);return v;
 }

 return visit(L,D,R,lo0,0);
}
const rows=[[72,33,1,1],[72,33,3,91980],[72,33,5,2074188],[72,33,7,24107033],[72,33,9,159182574],[72,33,11,695863417],[74,32,0,1],[74,32,2,13939],[74,32,4,813788],[74,32,6,12079028],[74,32,8,101953251],[74,32,10,558725503],[76,31,1,1],[76,31,3,151795],[76,31,5,3822664],[76,31,7,48175101],[76,31,9,344969311],[78,30,0,1],[78,30,2,17413],[78,30,4,1355293],[78,30,6,22127480],[78,30,8,199438475],[78,30,10,1181127762],[80,29,1,1],[80,29,3,223295],[80,29,5,6507562],[80,29,7,86355446],[80,29,9,659422186],[82,28,0,1],[82,28,2,20500],[82,28,4,2110818],[82,28,6,36863133],[82,28,8,350549700]];
for(const [O,R,t,expected] of rows){
 const [n,m]=check(O,t);
 if(R!==69-O/2||n!==expected||m!==34)throw Error(JSON.stringify([O,R,t,n,m]));
 console.log("shore",O,R,t,n,m);
}
