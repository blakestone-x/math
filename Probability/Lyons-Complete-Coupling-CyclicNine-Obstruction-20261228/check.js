// Exhaustive integer corroboration, not needed for the analytic proof.
// Output translation leaves all differences unchanged, so normalize pi(0)=0.
"use strict";
const assert = require("node:assert/strict");
let hist = {}, tot = 0;
function go(p,left) {
  if (!left.length) {
    for(let i=0;i<9;i++) for(let j=i+1;j<9;j++)
      if((i-j)%3===0 && (p[i]-p[j])%3===0) return;
    let s=0;
    for(let i=0;i<9;i++) for(let j=i+1;j<9;j++) {
      let u=((i-j)*(p[i]-p[j])%9+9)%9;
      s+=({1:1,8:1,2:2,7:2,4:0,5:0})[u]||0;
    }
    assert(s>=12);
    hist[s]=(hist[s]||0)+1;
    tot++;
    return;
  }
  for(let i=0;i<left.length;i++) go([...p,left[i]],[...left.slice(0,i),...left.slice(i+1)]);
}
go([0],[1,2,3,4,5,6,7,8]);
assert.equal(tot,5184);
assert.deepEqual(hist,{12:486,15:1188,18:2106,21:864,24:378,27:108,30:54});
console.log("PASS", {hist,tot});
