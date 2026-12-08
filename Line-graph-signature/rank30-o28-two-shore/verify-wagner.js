'use strict';
const assert = require('node:assert/strict');
const G = Array.from({length: 8}, (_, i) => [(i + 7) % 8, (i + 1) % 8, (i + 4) % 8]);
const pop = x => { let n = 0; for (; x; x &= x - 1) ++n; return n; };
const first = x => 31 - Math.clz32(x & -x);
const census = [];
for (let id = 0; id < 3 ** 8; id++) {
  let k = id;
  const single = G.map(neighbors => { const x = neighbors[k % 3]; k = Math.floor(k / 3); return x; });
  const adj = Array(16).fill(0), es = [];
  const link = (a, b) => { assert(a !== b && !(adj[a] & (1 << b))); adj[a] |= 1 << b; adj[b] |= 1 << a; es.push([a,b]); };
  for (let j = 0; j < 8; j++) link(2*j, 2*j+1);
  for (let j = 0; j < 8; j++) for (const l of G[j]) if (j < l) {
    link(2*j + +(single[j] !== l), 2*l + +(single[l] !== j));
  }
  assert(es.length === 20 && adj.every((a, i) => pop(a) === 2+(i%2)));
  // BFS shortest alternate path after deleting each literal expansion edge.
  function shortCycle() {
    for (const [s,t] of es) {
      let left = (1 << 16)-1, wave = 1 << s;
      for (let d = 0; d <= 5 && wave; d++) {
        if (wave & (1 << t)) return true;
        left ^= wave;
        let next = 0;
        for (let x = wave; x; x &= x-1) {
          const i = first(x);
          next |= i === s ? adj[i] & ~(1 << t) : i === t ? adj[i] & ~(1 << s) : adj[i];
        }
        wave = next & left;
      }
    }
    return false;
  }
  if (shortCycle()) continue;
  let row = null;
  for (let mask = 0; mask < 1 << 16; mask++) if (pop(mask) === 12) {
    const p = Array.from({length: 16}, (_, i) => i);
    const find = i => p[i] === i ? i : find(p[i]);
    let forest = true;
    for (const [a,b] of es) if ((mask >>> a & 1) && (mask >>> b & 1)) {
      const i = find(a), j = find(b);
      if (i === j) { forest = false; break; }
      p[i] = j;
    }
    if (!forest) continue;
    let left = mask;
    const M = [];
    while (left) {
      let v = -1;
      for (let x = left; x; x &= x-1) {
        const i = first(x), N = adj[i] & left;
        if (!N) break; // an isolated vertex cannot have a perfect match
        if (!(N & (N-1))) { v = i; break; }
      }
      if (v < 0) break;
      const w = first(adj[v] & left);
      M.push([v, w]); left ^= (1 << v) | (1 << w);
    }
    if (!left) {
      assert(M.length === 6);
      row = [id,mask,M]; break;
    }
  }
  assert(row, 'no six-edge witness for split ' + id);
  census.push(row);
}
assert.equal(census.length,105);
for(const row of census)console.log(JSON.stringify(row));
