"use strict";
const assert=require("node:assert/strict");
let patterns=0, states=0; const drawCounts=[];
const nmax=Number(process.argv[2]||12);
assert(nmax>=1&&nmax<=12);
for(let n=1;n<=nmax;n++){
  let draws=0;
  for(let bits=0;bits<2**Math.max(0,n-2);bits++){
    const xs=n===1?[1]:[1,2];
    let sum=xs.reduce((a,b)=>a+b,0),last=0;
    for(let j=3;j<=n;j++){
      const jump=Boolean(bits&(1<<(j-3)));
      const x=jump?sum+1:xs[j-2]+xs[j-3];
      if(jump&&j%3===n%3)last=j;
      xs.push(x);sum+=x;
    }
    const all=(1<<n)-1,memo=new Map(),sums=new Int32Array(1<<n);
    for(let mask=1;mask<=all;mask++){
      const k=mask&-mask;
      sums[mask]=sums[mask^k]+xs[31-Math.clz32(k)];
    }
    function V(mask,d){
      if(d>sums[mask])return -1;
      if(!mask)return 0;
      const key=mask*(sum+1)+d;
      if(memo.has(key))return memo.get(key);
      let max=-1;
      for(let m=mask;m;){
        const k=m&-m;m^=k;
        const a=xs[31-Math.clz32(k)];
        const q=a<d?V(mask^k,d-a):-V(mask^k,a-d);
        max=Math.max(max,q);
        if(max===1)break;
      }
      memo.set(key,max);return max;
    }
    const values=xs.map((a,j)=>-V(all^(1<<j),a));
    const max=Math.max(...values);
    assert.equal(max,last>0||n%3!==0?1:0);
    assert.deepEqual(values.flatMap((v,i)=>v===max?[i+1]:[]),last>0?[last]:n%3===0?[1,3]:[n%3]);
    states+=memo.size;patterns++;if(max===0)draws++;
  }
  drawCounts.push(draws);
}
console.log({patterns,states,drawCounts});
