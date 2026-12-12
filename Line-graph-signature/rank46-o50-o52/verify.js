'use strict';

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
const {C}=four(32);
const ceil=a=>Math.ceil(5*a/19);
const cmp=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const configs=[
 [72,20,[[15,57],[19,53],[34,38]],[[25,23],[26,21],[27,20],[28,20],[29,20]]],
 [76,21,[[19,57],[38,38]],[[26,25],[27,23],[28,21],[29,21],[30,21]]],
 [79,22,[[3,76],[7,72],[11,68],[15,64],[19,60],[22,57],[26,53],[30,49],[34,45],[38,41]],[[27,26],[28,24],[29,22],[30,22],[31,22],[32,22]]],
];
for(const [a,T,B,F] of configs){
 const bridges=[],cuts=[],forests=[];
 for(let x=1;x<=a-x;x++){const y=a-x;if(ceil(x)+ceil(y)<T)bridges.push([x,y]);}
 for(let x=1;x<=a-1-x;x++){const y=a-1-x;
  if(ceil(x)+ceil(y)<T&&(ceil(x+2)===ceil(x)||ceil(y+2)===ceil(y)))cuts.push([x,y]);}
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const f=n-C[n][3*n-a];
  if(f<T)throw Error([a,n,f]);forests.push([n,f]);
 }
 if(!cmp(B,bridges)||cuts.length||!cmp(F,forests))throw Error([a,bridges,cuts,forests]);
 console.log("factor "+[a,T,JSON.stringify(bridges),JSON.stringify(forests)].join(" "));
}

const literal = new Map([
 [15,5],[19,6],[26,8],[30,9],[34,10],[38,11],[49,14],
 [53,15],[57,16],[68,19],[72,20],[76,21],[79,22],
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
    const virtual=l===1&&a===79?22:l===2&&a===78?22:0;
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),
        l+Math.ceil(5*(a-3*l)/19),strict,virtual);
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
for(const [O,R] of [[50,20],[52,19]])
 for(let d=(O+R)%2;d<=Math.floor(R/3);d+=2)
  for(let t=Math.max(0,d-3);t<=d;t++)console.log(row(O,R,d,t));
