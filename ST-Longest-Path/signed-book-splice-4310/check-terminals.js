"use strict";
const assert = require("node:assert/strict");
const terminal = ["L","M","R","I","O"];
function partners(w, orient) {
  const results = new Set();
  for (let mask=0;mask<4;mask++) {
    const used=[0,0], arcs=[];
    for (const edge of w) {
      const occ=used[edge]++;
      if (occ!==((mask>>edge)&1)) continue;
      const reverse=((orient>>edge)&1)^occ;
      arcs.push(reverse?[edge+1,edge]:[edge,edge+1]);
    }
    const [[ta,ha],[tb,hb]]=arcs;
    if (ha===1 && tb===1) continue;
    const gap=[[ta,3],[ha,tb],[hb,4]];
    let here=0,previous=-1;
    while (here<2) {
      const e=gap.find(row=>row.includes(here)&&!row.includes(previous));
      assert.ok(e);
      [previous,here]=[here,e[0]===here?e[1]:e[0]];
    }
    results.add(terminal[here]);
  }
  return [...results].sort().join("");
}
const output=[[0,1,0,1],[1,0,1,0]].map(w=>[0,1,2,3].map(o=>partners(w,o)));
assert.deepEqual(output,[["IOR","IR","I","IOR"],["IOR","OR","O","IOR"]]);
console.log(output);
