'use strict';
const assert = require('node:assert/strict');
const n = 9, all = (1 << n) - 1;
function pop(s) { let c = 0; for (; s; s &= s - 1) c++; return c; }
const U = [[0,4],[0,5],[1,6],[2,7],[3,8]];
const P = [[0,3],[0,6],[1,5],[1,7],[2,6],[2,8],[3,7],[4,8]];
const bits = e => e.reduce((a,i) => a | (1 << i),0);
const UM = U.map(bits), PM = P.map(bits);
const table = [];
for (let k = 0; k <= 8; k++) {
  const row = {masks:0,choices:0,raw:0};
  for (let dm = 0; dm < 1 << P.length; dm++) {
    if (pop(dm) + 8 + k < 18) continue;
    const F = UM.concat(PM.filter((_,i) => dm >> i & 1));
    const independent = [];
    for (let x = 1; x <= all; x++) {
      if (pop(x) > 1 && F.every(e => (x & e) !== e)) independent.push([x,pop(x)]);
    }
    let qualifies = false;
    for (let ds = 0; ds <= all; ds++) {
      if (pop(ds) !== k) continue;
      const D = [];
      for (let i = 0; i < n; i++) if (ds >> i & 1) D.push(bits([i,(i+1)%n]));
      function rec(start,p) {
        if (p.length === 8) {
          if (p.reduce((a,b) => a|b,0) !== all) return;
          row.raw++;
          if (independent.some(([x,c]) => c + p.filter(q => !(q & x)).length >= 9)) return;
          row.choices++;
          qualifies = true;
          return;
        }
        for (let a = start; a < n; a++) rec(a,p.concat(1 << a));
      }
      rec(0,D);
    }
    if (qualifies) row.masks++;
  }
  table.push(row);
}
assert.deepEqual(table.map(r=>[r.masks,r.choices,r.raw]),[
 [0,0,0],[0,0,0],[0,0,252],[9,32,15876],[37,1229,163170],
 [93,10539,410130],[163,27365,287532],[219,20526,55188],[247,2223,2223]
]);
console.log(JSON.stringify(table));
