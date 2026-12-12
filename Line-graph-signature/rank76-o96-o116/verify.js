'use strict';
// Rank-76 zero-excess integer shore ledger. No ambient census.
const ceil=a=>Math.ceil(5*a/19);
const lit={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,113:31,114:31,116:32,117:32,120:33,121:33,124:34,125:34,128:35,129:35,132:36,133:36,136:37};
function row(O,R,d,t){
 const j=d-t,cmax=t<=1?1:Math.min(Math.floor(3*t/2),Math.floor((O+17*t)/26)),memo=new Map();
 const h=(O+R-d)/2;
 if(j)throw Error('only j0 rows belong here');
 if(h+t>=70)return [O,R,d,t,'AMT'].join(' ');
 if(5*(h+75+t-cmax)>36*19)return [O,R,d,t,'Shi-Xu'].join(' ');
 function* next(o,b,s,c,lower){
  if(c>=cmax)return;
  for(let B=lower;B<=b;B++)for(let v=Math.max(1,B-2);v<=o;v++){
   if((v-B)%2)continue;
   const tree=v===B-2;
   if(tree&&(t===2&&v<=2||t===3&&(v===2||v===3)))continue;
   if(tree&&v===1)continue;
   if(!tree&&v<({2:14,3:13,4:12,5:11}[B]||6))continue;
   for(let u=v%2;u<=Math.min(s,v);u+=2){
    if(t===3&&!tree&&v<=8||t===4&&!tree&&v<=7)continue;
    if(u>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const small=lit[a]||0;
    
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),Math.ceil(5*a/19),small);
    yield [[o-v,b-B,s-u,c+1,B],f];
   }
  }
 }
 function visit(...S){
  const [o,b,s,c,lower]=S;
  if(o===0)return b===0&&s===0?[1,0]:[0,Infinity];
  if(c>=cmax||s>o||t&&b<lower)return [0,Infinity];
  const key=S.join();
  if(memo.has(key))return memo.get(key);
  let count=0,minimum=Infinity;
  for(const [Q,f] of next(...S)){const [a,b]=visit(...Q);count+=a;minimum=Math.min(minimum,b+f);}
  const x=[count,minimum];memo.set(key,x);return x;
 }
 const start=[O-t,3*t,R,0,t?2:0], [count,minimum]=visit(...start);
 if(!count||minimum<37)throw Error([O,R,d,t,count,minimum]);
 return [O,R,d,t,count,minimum].join(' ');
}
for(let O=96;O<=116;O+=2){const R=75-O/2;for(let d=R%2;d<=Math.floor(R/3);d+=2)console.log(row(O,R,d,d));}
