"use strict";
const assert=require("node:assert/strict");
function trial(vals,deficit) {
  const m=vals.length,full=(1<<m)-1,sums=new Int32Array(full+1);
  for(let mask=1;mask<=full;mask++){
    const b=mask&-mask;
    sums[mask]=sums[mask^b]+vals[31-Math.clz32(b)];
  }
  const memo=new Map(), stride=sums[full]+1;
  function value(mask,d){
    if(!mask)return d?-1:0;
    if(d>sums[mask])return -1;
    const key=mask*stride+d;
    if(memo.has(key))return memo.get(key);
    let best=-1;
    for(let live=mask;live;live&=live-1){
      const b=live&-live,a=vals[31-Math.clz32(b)],r=mask^b;
      const v=a<d?value(r,d-a):-value(r,a-d);
      best=Math.max(best,v);
      if(best===1)break;
    }
    memo.set(key,best);
    return best;
  }
  return value(full,deficit);
}
let wins=0,losses=0;
for(let s=2;s<=4;s++)for(let p=s+1;p<=6;p++)
for(let m=s+p+1;m<=12;m++)
for(const k of [1,2,4]) {
  const W=m-1,h=(p+1)*W+k+1,L=h+k+(s+p)*W+1;
  const vals=Array.from({length:m},(_,i)=>L+i).concat(p*L);
  const expected=(m-p+s)%2?-1:1;
  for(const d of [s*L-h-k,s*L-h+k]){
    assert.equal(trial(vals,d),expected,[p,s,W,h,L,d].join(","));
    if(expected===1)wins++;else losses++;
  }
}
console.log(JSON.stringify({wins,losses}));
