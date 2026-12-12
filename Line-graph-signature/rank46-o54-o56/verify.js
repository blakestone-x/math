'use strict';

const literal = new Map([
 [15,5],[19,6],[30,9],[34,10],[38,11],[49,14],
 [53,15],[57,16],[68,19],[72,20],[76,21],
]);
const minCyclicOrder = [6,6,14,13,12,11];
const minReachedOrder = [0,10,12,14];

function row(O,R,d,t){
 const j=d-t, cmax=t<=1?1:Math.floor(3*t/2), memo=new Map();
 function rec(o,b,s,q,c,lower){
  if(o===0)return b===0&&s===0&&q===0?[1,0]:[0,Infinity];
  if(c>=cmax)return [0,Infinity];
  const key=[o,b,s,q,c,lower].join();
  if(memo.has(key))return memo.get(key);
  let count=0, minimum=Infinity;
  for(let B=lower;B<=b;B++)for(let v=Math.max(1,B-2);v<=o;v++){
   if((v-B)%2)continue;
   const tree=v===B-2;
   if(tree&&t===2&&v<=2)continue;
   if(!tree&&v<(minCyclicOrder[B]||6))continue;
   for(const l of q?[0,q]:[0])for(let u=v%2;u<=Math.min(s,v);u+=2){
    if(u<minReachedOrder[l]||(l&&tree)||u+l>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-l,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const strict=l===0?(literal.get(a)||0):0;
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),
        l+Math.ceil(5*(a-3*l)/19),strict);
    const [nextCount,nextMin]=rec(o-v,b-B,s-u,q-l,c+1,B);
    count+=nextCount;
    minimum=Math.min(minimum,f+nextMin);
   }
  }
  const result=[count,minimum];
  memo.set(key,result);
  return result;
 }
 const [count,minimum]=rec(O-t,3*t,R-j,j,0,t?2:0);
 if(!count||minimum<22)throw Error(JSON.stringify([O,R,d,t,count,minimum]));
 return [O,R,d,t,count,minimum].join(' ');
}
for(const [O,R] of [[54,18],[56,17]])
 for(let d=(O+R)%2;d<=Math.floor(R/3);d+=2)
  for(let t=Math.max(0,d-3);t<=d;t++)console.log(row(O,R,d,t));
