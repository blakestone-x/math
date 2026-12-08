/* Exact generating-tree enumerator for 201-avoiding ascent sequences.
   Run with Node.js: node check.js */
const assert = require("node:assert/strict");

function dp(N) {
  let states = new Map([["0,1,1", 1n]]);
  const v=[1n];
  for(let n=1;n<=N;n++){
    let total=0n, newStates=new Map();
    function add(a,s,h,m){
      const key=[a,s,h].join(",");
      newStates.set(key,(newStates.get(key)??0n)+m);
    }
    for(const [key,m] of states){
      const [a,s,h]=key.split(",").map(Number);
      total+=m;
      for(let i=1;i<=a;i++)add(i,s,0,m);
      add(a,s+(1-h),1,m);
      for(let j=1;j<=s;j++)add(a+j,s+1-j,1,m);
    }
    v.push(total);
    states=newStates;
  }
  return v;
}
function brute(N){
  const v=Array(N+1).fill(0n);
  function run(w,A){
    v[w.length]++;
    if(w.length===N)return;
    next: for(let k=0;k<=A+1;k++){
      for(let i=0;i<w.length;i++)for(let j=i+1;j<w.length;j++)
        if(w[i]>k&&k>w[j]) continue next;
      run([...w,k],A+Number(w[w.length-1]<k));
    }
  }
  v[0]=1n;
  run([0],0);
  return v;
}
const v=dp(105);
assert.deepEqual(v.slice(0,10),brute(9));
for(let n=0n;n<=100n;n++){
  const i=Number(n), n2=n*n;
  const c=[2n*n2+n,6n*n2+45n*n+60n,-(34n*n2+263n*n+480n),
           44n*n2+421n*n+984n,-(20n*n2+235n*n+684n),2n*n2+31n*n+120n];
  assert.equal(c.reduce((acc,co,j)=>acc+co*v[i+j],0n),0n);
}
console.log("a(0)..a(12) = "+v.slice(0,13).join(", "));
console.log("Independent word enumeration matched through n=9. Conjectural recurrence checked for n=0..100.");

