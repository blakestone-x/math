"use strict";

// This is an overcount of integer component allocations. There is no host graph,
// path layout or mark assignment generation. Ties in boundary may be ordered.
const literal={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,
 38:11,41:12,45:13,49:14,53:15,56:16,57:16,60:17,64:18,67:19,
 68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24};
const minimumOrdinary={2:14,3:13,4:12,5:11};
const expected=[
 [50,24,0,1,23],[50,24,2,760,24],[50,24,4,18259,24],
 [50,24,6,169046,24],[50,24,8,902731,24],[52,23,1,1,24],
 [52,23,3,5023,24],[52,23,5,82238,24],[52,23,7,624392,24],
];
function row(O,R,t){
 const cmax=t<=1?1:Math.floor(3*t/2), memo=new Map();
 function visit(o,b,s,c,lower){
  if(o===0)return b===0&&s===0?[1,0]:[0,Infinity];
  if(c>=cmax)return [0,Infinity];
  const key=[o,b,s,c,lower].join();
  if(memo.has(key))return memo.get(key);
  let count=0, minimum=Infinity;
  for(let cut=lower;cut<=b;cut++){
   for(let order=Math.max(1,cut-2);order<=o;order++){
    if((order-cut)%2)continue;
    const tree=order===cut-2;
    if(!tree&&order<(minimumOrdinary[cut]||6))continue;
    for(let units=order%2;units<=Math.min(s,order);units+=2){
     if(units>(3*order+cut)/2)continue;
     const n=(order+units)/2,m=(2*order+units-cut)/2,a=4*n-m-1;
     if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
     const score=Math.max(tree?n:0,Math.ceil((a+1)/4),
                       Math.ceil(5*a/19),literal[a]||0);
     const [cnt,tail]=visit(o-order,b-cut,s-units,c+1,cut);
     count+=cnt;
     minimum=Math.min(minimum,score+tail);
    }
   }
  }
  const ans=[count,minimum];
  memo.set(key,ans);
  return ans;
 }
 return [O,R,t,...visit(O-t,3*t,R,0,t?2:0)];
}
const observed=[];
for(const [O,R] of [[50,24],[52,23]])
 for(let t=(O+R)%2;t<=Math.floor(R/3);t+=2)observed.push(row(O,R,t));
if(JSON.stringify(observed)!==JSON.stringify(expected))throw Error(JSON.stringify(observed));
for(const [O,R,t,count,min] of observed)
 console.log(O,R,t,count,min,O===50&&t===0?"analytic repair in manuscript":"pass");
