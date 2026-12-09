"use strict";
// Exact finite token arithmetic only. No ambient graph or marked-link enumeration.
const tokens = [[1,6,1],[2,6,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],[7,14,4]];
const assert = (yes, message) => { if (!yes) throw Error(message); };
function check(order, rank, target) {
  let rows = 0, max = 0, over = [];
  function rec(v, r, at, cost, selected) {
    if (r === 0) {
      rows++;
      max = Math.max(max, cost);
      if (cost > target) over.push(selected);
      return;
    }
    for (let j = at; j < tokens.length; j++) {
      const [a,b,c] = tokens[j];
      if (a <= r && b <= v) rec(v-b, r-a, j, cost+c, [...selected,a]);
    }
  }
  rec(order, rank, 0, 0, []);
  return {order,rank,target,rows,max,over};
}
const R = [check(23,7,4),check(22,4,3),check(22,5,3)];
assert(R[0].max===4 && R[0].over.length===0,"rank seven");
assert(R[1].max===3 && R[1].over.length===0,"rank four");
assert(R[2].max===4 && JSON.stringify(R[2].over)==="[[1,1,3]]","rank-five repair");
for (const row of R) console.log(JSON.stringify(row));
