"use strict";
// Integer ordinary shore enumeration only. No seed, marking or candidate matching.
const OUT=-Infinity, limit=36;
const inv=(x,msg)=>{if(!x)throw Error(msg);};
const minCutOrder=[0,0,14,13,12,11];
const minReached=[0,10,12,14,15,16,18,19,20,21];
const split=Array.from({length:limit+1},()=>Array(20).fill(OUT));
const block=split.map(a=>a.slice());
for(let v=0;v<=limit;v++){
  split[v][0]=block[v][0]=0;
  for(let r=1;r<20;r++){
    let b=v-2*(r-1), m=([0,6,8,10,11,12][r]??12);
    if(b>=2 && v>=m && v>=(minCutOrder[b]??0)){
      const simple=(r<=2?1:r<=5?[2,2,3][r-3]:Math.floor((2*r-2)/3));
      block[v][r]=Math.max(simple,r>=3?1+split[v-6][r-2]:OUT);
    }
    if(v)block[v][r]=Math.max(block[v][r],block[v-1][r]);
    let M=block[v][r];
    for(let w=6;w<=v-6;w++)for(let j=1;j<r;j++)
      M=Math.max(M,block[w][j]+split[v-w][r-j]);
    split[v][r]=M;
  }
}
function cap(o,r){return Math.min(split[o][r],Math.floor((o-1+r)/5));}
const scopes=[
 [3,0,3,3],[3,1,2,-3],[3,2,1,-2],[3,3,0,1],
 [5,0,3,3],[5,1,2,3],[5,2,1,2],[5,3,0,1],[5,4,0,1],[5,5,0,1],
 [7,1,2,3],[7,2,1,2],[7,3,0,1],[7,4,0,1],[7,5,0,1],[7,6,0,1],[7,7,0,1],
 [9,4,0,1],[9,5,0,1],[9,6,0,1],[9,7,0,1],[9,8,0,1],[9,9,0,1]
];
function ledger(d,t,k,tiny,net=0){
  const ordinary=36-t-2*k, budget=3*t+4*k-2*net, lost=d-t, units=27-lost;
  const need=k?(63-d)/2-22-k:22;
  const parts=[];
  for(let o=1;o<=ordinary;o++)for(let b=2;b<=Math.min(budget,o+2);b++){
    const rank=1+(o-b)/2;
    if(!Number.isInteger(rank))continue;
    if(!rank && o<=Math.abs(tiny) && (tiny>0||o>1))continue;
    if(rank && o<(minCutOrder[b]??6))continue;
    for(let l=0;l<=lost;l++){
      if(l>0 && lost>=4 && l!==lost)continue;
      let r=rank-l;
      if(r<0||!Number.isFinite(split[o][r]))continue;
      if(l>0 && (!r || o<minReached[l]))continue;
      if(!l && r===1 && (o<=7 && t+2*k<=5|| d===5&&t===2&&net===1&&o===6))continue;
      const f=cap(o,r);
      if(k){
        parts.push({o,b,l,u:0,score:f,row:[o,b,l,r]});
      }else{
        for(let u=o%2;u<=Math.min(units,o);u+=2){
          if(l && u<minReached[l] || u+l>(3*o+b)/2)continue;
          const n=(o+u)/2,m=(2*o+u-b)/2-l;
          if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
          const a=4*n-m-1,c=l>0?1:0;
          const score=Math.max(n-f,Math.ceil((a+1)/4),c+Math.ceil(5*(a-3*c)/19));
          parts.push({o,b,l,u,score,row:[o,b,l,r,u]});
        }
      }
    }
  }
  let count=0, bad=[];
  function rec(o,b,l,u,start,n1,cost,A){
    if(!o){
      if(b||l||u)return;
      count++;
      if(k?cost>need:cost<need)bad.push(A);
      return;
    }
    if(!k && A.length===t)return;
    for(let j=start;j<parts.length;j++){
      const p=parts[j];if(p.o>o)break;
      let singles=n1+(p.o===1?1:0);
      if((d===5&&t===2||d===3&&t===2||(d===1||d===3)&&t===1)&&singles>1)continue;
      if(p.b<=b&&p.l<=l&&p.u<=u)
        rec(o-p.o,b-p.b,l-p.l,u-p.u,j,singles,cost+p.score,[...A,p.row]);
    }
  }
  rec(ordinary,budget,lost,k?0:units,0,0,0,[]);
  bad.sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b)));
  return {d,t,k,net,count,bad};
}
const expected={"3,0":[[[12,10,0,2],[18,2,3,6]],[[12,4,0,5],[18,8,3,3]],[[12,6,2,2],[18,6,1,6]],[[12,8,1,2],[18,4,2,6]],[[6,6,0,1],[24,6,3,7]]],"3,1":[[[1,3,0,0],[10,6,0,3],[20,2,2,8]],[[1,3,0,0],[12,4,0,5],[18,4,2,6]],[[1,3,0,0],[12,6,2,2],[18,2,0,9]],[[1,3,0,0],[14,2,0,7],[16,6,2,4]],[[1,3,0,0],[4,6,0,0],[26,2,2,11]]],"3,2":[[[1,3,0,0],[3,5,0,0],[28,2,1,13]]],"5,0":[[[10,6,0,3],[20,6,5,3]],[[11,7,0,3],[19,5,5,3]],[[12,10,0,2],[18,2,5,4]],[[12,8,0,3],[18,4,5,3]],[[30,12,5,5]],[[6,6,0,1],[24,6,5,5]],[[7,7,0,1],[23,5,5,5]],[[8,8,0,1],[22,4,5,5]]],"5,1":[[[12,4,0,5],[19,7,4,3]],[[13,5,0,5],[18,6,4,3]]],"5,2":[[[12,6,2,2],[20,4,1,8]],[[12,8,1,2],[20,2,2,8]],[[14,2,0,7],[18,8,3,3]]],"5,3":[[[12,6,2,2,12],[21,3,0,10,13]]],"7,1":[[[10,6,0,3],[21,5,6,3]],[[11,7,0,3],[20,4,6,3]],[[12,8,0,3],[19,3,6,3]],[[13,9,0,3],[18,2,6,3]],[[31,11,6,5]],[[8,8,0,1],[23,3,6,5]],[[9,9,0,1],[22,2,6,5]]],"7,2":[[[10,6,0,3],[22,4,5,5]],[[12,4,0,5],[20,6,5,3]],[[13,5,0,5],[19,5,5,3]],[[14,6,0,5],[18,4,5,3]],[[8,8,0,1],[24,2,5,7]]],"7,3":[[[14,2,0,7,8],[19,7,4,3,15]],[[15,3,0,7,7],[18,6,4,3,16]],[[2,4,0,0,0],[14,2,0,7,8],[17,3,4,4,15]],[[2,4,0,0,0],[15,3,0,7,7],[16,2,4,4,16]]],"9,4":[[[2,4,0,0,0],[12,4,0,5,4],[18,4,5,3,18]],[[2,4,0,0,0],[12,4,0,5,6],[18,4,5,3,16]],[[2,4,0,0,2],[12,4,0,5,4],[18,4,5,3,16]]]};
const counts=[77,98,69,115,28,32,79,218,468,536,20,29,89,394,986,1652,1114,150,369,1223,1992,1486,488];
for(const [i,row] of scopes.entries()){
 const r=ledger(...row);
 inv(r.count===counts[i]&&JSON.stringify(r.bad)===JSON.stringify(expected[[r.d,r.t]]??[]),JSON.stringify(r));
 console.log(JSON.stringify(r));
}

const token=[[1,6,1],[2,6,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for(let r=7;r<=11;r++)token.push([r,2*r,Math.floor((2*r-2)/3)]);
const T=[
 [18,6,3,[[1,5]]],[24,7,4,[[1,1,5]]],[20,8,4,[[1,7]]],[26,11,6,[[1,10]]],
 [16,4,2,[[1,3]]],[17,4,2,[[1,3]]],[18,4,2,[[1,1,2],[1,3]]],
 [22,5,3,[[1,1,3]]],[23,5,3,[[1,1,3]]],[24,5,3,[[1,1,1,2],[1,1,3]]],
 [30,5,4,[[1,1,1,1,1]]],[31,5,4,[[1,1,1,1,1]]]
];
for(const [o,r,b,pin]of T){
 const over=[];
 function f(v,q,k,i,A){
   if(!q){if(k<0)over.push(A);return;}
   for(let j=i;j<token.length;j++){
     const [a,c,d]=token[j];if(a<=q&&c<=v)f(v-c,q-a,k-d,j,[...A,a]);
   }
 }
 f(o,r,b,0,[]);
 inv(JSON.stringify(over)===JSON.stringify(pin),"rank token excess");
 console.log(JSON.stringify({o,r,b,over}));
}
