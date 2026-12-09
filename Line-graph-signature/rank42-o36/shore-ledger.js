"use strict";
// Integer ordinary shore enumeration only. No seed, marking or candidate matching.
const OUT=-Infinity, limit=36;
const inv=(x,msg)=>{if(!x)throw Error(msg);};
const minCutOrder=[0,0,14,13,12,11];
const minReached=[0,10,12,14,15,16];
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
  [1,0,3,3],[1,1,2,3],[3,0,3,3],[3,1,2,3],[3,2,1,2],[3,3,0,1],
  [5,1,2,3],[5,2,2,0],[5,3,0,1],[5,4,0,1],[5,5,0,1],
  [7,3,0,1],[7,4,0,1],[7,5,0,1],[7,6,0,1],[7,7,0,1]
];
function ledger(d,t,k,tiny){
  const ordinary=36-t-2*k, budget=3*t+4*k, lost=d-t, units=23-lost;
  const need=k?(59-d)/2-20-k:20;
  const parts=[];
  for(let o=1;o<=ordinary;o++)for(let b=2;b<=Math.min(budget,o+2);b++){
    const rank=1+(o-b)/2;
    if(!Number.isInteger(rank))continue;
    if(!rank && o<=tiny)continue;
    if(rank && o<(minCutOrder[b]??6))continue;
    for(let l=0;l<=lost;l++){
      if(l>0 && lost>=3 && l!==lost)continue;
      let r=rank-l;
      if(r<0||!Number.isFinite(split[o][r]))continue;
      if(l>0 && (!r || o<minReached[l]))continue;
      if(!l && r===1 && o<=7 && t+2*k<=5)continue;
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
      if(d===5&&t===2&&singles>1)continue;
      if(p.b<=b&&p.l<=l&&p.u<=u)
        rec(o-p.o,b-p.b,l-p.l,u-p.u,j,singles,cost+p.score,[...A,p.row]);
    }
  }
  rec(ordinary,budget,lost,k?0:units,0,0,0,[]);
  bad.sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b)));
  return {d,t,k,count,bad};
}
const expectedBad={
  "3,0":[[[12,4,0,5],[18,8,3,3]],[[6,6,0,1],[24,6,3,7]],[[12,10,0,2],[18,2,3,6]]],
  "5,1":[[[12,4,0,5],[19,7,4,3]],[[13,5,0,5],[18,6,4,3]]],
  "5,2":[[[6,6,0,1],[6,6,0,1],[18,2,3,6]]]
};
const ordered=x=>x.map(a=>JSON.stringify(a)).sort();
const expectedCounts=[56,30,40,67,51,165,32,139,178,532,945,68,239,841,2420,3278];
for(const [i,row] of scopes.entries()){
  const ans=ledger(...row);
  inv(ans.count===expectedCounts[i] && JSON.stringify(ordered(ans.bad))===JSON.stringify(ordered(expectedBad[[ans.d,ans.t]]??[])),"residual "+JSON.stringify(ans));
  console.log(JSON.stringify(ans));
}
const tokens=[[1,6,1],[2,6,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],[7,14,4]];
function blockDeficits(o,r,cap){
  const out=[];
  function rec(o,r,k,remain,S){
    if(!r){if(remain<0)out.push(S);return;}
    for(let i=k;i<tokens.length;i++){
      const [a,b,c]=tokens[i];
      if(a<=r&&b<=o)rec(o-b,r-a,i,remain-c,[...S,a]);
    }
  }
  rec(o,r,0,cap,[]);return out;
}
for(const[o,r,t,pin]of [[18,6,3,[[1,5]]],[24,7,4,[[1,1,5]]],[12,4,2,[]]]){
  const over=blockDeficits(o,r,t);
  inv(JSON.stringify(over)===JSON.stringify(pin),"token residuals");
  console.log(JSON.stringify({o,r,t,over}));
}
