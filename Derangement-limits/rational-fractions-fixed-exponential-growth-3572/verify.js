// Finite regression for full branches. Run: node verify.js
// The theorem and rate do not depend on this bounded check.
"use strict";
const assert = (ok, message) => { if (!ok) throw new Error(message); };
const letters = [[1], [2,1], [3,2,1], [2,3,1]];
const max = 11;
const D = [[[]]];
for (let n = 1; n <= max; n++) {
  D[n] = [];
  for (const L of letters) if (L.length <= n) {
    for (const prev of D[n-L.length]) {
      D[n].push([...prev, ...L.map(v => v+prev.length)]);
    }
  }
  assert(new Set(D[n].map(x => x.join(","))).size === D[n].length, "unique words");
}
function* compositions(n,k) {
  if (k === 1) { if (n >= 1) yield [n]; return; }
  for (let i = 1; i <= n-k+1; i++) {
    for (const tail of compositions(n-i,k-1)) yield [i,...tail];
  }
}
function* choose(lens, i=0) {
  if (i === lens.length) { yield []; return; }
  for (const head of D[lens[i]]) for (const tail of choose(lens,i+1)) yield [head,...tail];
}
function inflate(top,blocks) {
  return blocks.flatMap((perm,i) => {
    const shift = blocks.reduce((s,b,j)=>s+(top[j]<top[i] ? b.length : 0),0);
    return perm.map(v=>v+shift);
  });
}
const roots=[[2,4,1,5,3], [1,3,5,2,4]];
for (let n=5; n<=max; n++) {
  const all = new Set(), rows=[];
  const lengthCases = Array.from(compositions(n,5));
  const total = lengthCases.reduce((acc,lens)=>acc+lens.reduce((a,l)=>a*D[l].length,1),0);
  for (const root of roots) {
    let count=0, derangements=0;
    for (const lens of lengthCases) for (const blocks of choose(lens)) {
      const perm=inflate(root,blocks);
      const tag=perm.join(",");
      assert(!all.has(tag), "within-branch or across-branch collision at n="+n);
      all.add(tag);
      count++;
      if (perm.every((v,i)=>v!==i+1)) derangements++;
    }
    assert(count===total, "bad convolution count");
    rows.push({count,derangements});
  }
  if (n === 10) assert(rows[0].count===5217 && rows[0].derangements===3370 && rows[1].derangements===603,"n=10");
  if (n === 11) assert(rows[0].count===18105 && rows[0].derangements===11641 && rows[1].derangements===2100,"n=11");
  console.log(n, JSON.stringify(rows));
}
