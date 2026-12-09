// Exhaustive integer arithmetic in the O34 proof (Node.js; no dependencies).
const assert = require("node:assert/strict");
function rows(O, S, B, cuts, drop = 0) {
  const out = [], minimum = {2:14, 3:13, 4:12, 5:11};
  const a = (o,b,s) => o+(3*s+b)/2-1, ceiling = x => Math.ceil(5*x/19);
  for (const [b,d] of cuts) for (let o=minimum[b]; o<=O-minimum[d]; ++o) {
    const p = O-o;
    if ((o-b)%2 || (p-d)%2) continue;
    for (let s=o%2; s<=o; s+=2) {
      const t=S-s;
      if (t<0 || t>p || (t-p)%2) continue;
      for (const side of drop ? [0,1] : [-1]) {
        const u=a(o,b,s)-(side===0?drop:0), v=a(p,d,t)-(side===1?drop:0);
        if (ceiling(u)+ceiling(v)<=B) out.push([o,b,s,p,d,t,side,u,v]);
      }
    }
  }
  return out;
}
const receipts={
  leafPerfect: rows(29,15,14,[[2,5],[3,4]]),
  cleanPerfect: rows(32,16,14,[[2,2]],3),
  defTwo: rows(32,16,15,[[2,4],[3,3]])
};
assert.deepEqual(receipts, {"leafPerfect":[[16,2,2,13,5,13,-1,19,34],[16,2,12,13,5,3,-1,34,19],[13,3,1,16,4,14,-1,15,38],[15,3,15,14,4,0,-1,38,15],[17,3,11,12,4,4,-1,34,19]],"cleanPerfect":[[16,2,2,16,2,14,1,19,34],[16,2,4,16,2,12,0,19,34],[16,2,12,16,2,4,1,34,19],[16,2,14,16,2,2,0,34,19]],"defTwo":[[16,2,2,16,4,14,-1,19,38],[20,2,12,12,4,4,-1,38,19],[15,3,15,17,3,1,-1,38,19],[17,3,1,15,3,15,-1,19,38]]});
console.log(JSON.stringify(receipts, null, 2));
