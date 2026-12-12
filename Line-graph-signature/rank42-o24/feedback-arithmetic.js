"use strict";
// Only integer token profiles; no ordinary seeds, decorations, or graph search.
const tokens = [[1,6,1],[2,6,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for (let r=7; r<=8; r++) tokens.push([r,2*r,Math.floor((2*r-2)/3)]);
const expected = [
  [24,8,4,[[1,2,5],[1,7],[3,5]]],
  [23,5,3,[[1,1,3]]],
  [18,6,3,[[1,5]]],
  [17,6,3,[]],
  [14,4,2,[]],
  [12,2,1,[[1,1]]],
  [11,2,1,[]]
];
function profiles(order,rank,limit){
  let count=0, max=0, over=[];
  function rec(v,r,start,cost,P){
    if(r===0){
      count++;
      max=Math.max(max,cost);
      if(cost>limit)over.push(P);
      return;
    }
    for(let j=start;j<tokens.length;j++){
      const [a,b,c]=tokens[j];
      if(a<=r && b<=v)rec(v-b,r-a,j,cost+c,[...P,a]);
    }
  }
  rec(order,rank,0,0,[]);
  return {order,rank,limit,count,max,over};
}
for(let i=0;i<expected.length;i++){
  const [o,r,b,pin]=expected[i];
  const row=profiles(o,r,b);
  if(row.count!==[8,5,4,2,2,2,1][i]||JSON.stringify(row.over)!==JSON.stringify(pin))throw Error(JSON.stringify(row));
  console.log(JSON.stringify(row));
}
