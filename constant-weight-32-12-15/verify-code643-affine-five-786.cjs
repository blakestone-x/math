"use strict";
const assert = require("node:assert/strict");
const fs = require("node:fs");
const crypto = require("node:crypto");
const bytes = fs.readFileSync(process.argv[2]);
assert.equal(crypto.createHash("sha256").update(bytes).digest("hex"),
  "2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522");
const seed = bytes.toString().trim().split(/\s+/).map(s => {
  assert.match(s, /^[0-9a-f]{8}$/i);
  return parseInt(s, 16) >>> 0;
});
function pc(x) {
  x -= (x >>> 1) & 0x55555555;
  x = (x & 0x33333333) + ((x >>> 2) & 0x33333333);
  return Math.imul((x + (x >>> 4)) & 0x0f0f0f0f, 0x01010101) >>> 24;
}
assert.equal(seed.length, 643);
for (let i = 0; i < seed.length; i++) {
  assert.equal(pc(seed[i]), 15);
  for (let j = 0; j < i; j++) assert(pc(seed[i] ^ seed[j]) >= 12);
}
const pivot = new Uint32Array(32), basis = [];
for (const w of seed) {
  let y = (w ^ seed[0]) >>> 0;
  while (y) {
    const p = 31 - Math.clz32(y);
    if (pivot[p]) y = (y ^ pivot[p]) >>> 0;
    else { pivot[p] = y; basis.push(y); break; }
  }
}
assert.equal(basis.length, 20);
const old = new Set(seed), candidates = [], blockers = Array(6).fill(0);
let layer = 0;
let w = seed[0];
for (let m = 0; m < 2 ** basis.length; m++) {
  if (m) w = (w ^ basis[31 - Math.clz32(m & -m)]) >>> 0;
  if (pc(w) !== 15) continue;
  layer++;
  if (old.has(w)) continue;
  const b = [];
  for (let i = 0; i < seed.length; i++) {
    if (pc(w ^ seed[i]) < 12) b.push(i);
    if (b.length > 5) break;
  }
  if (b.length <= 5) {
    candidates.push([w, b]);
    blockers[b.length]++;
  }
}
assert.equal(layer, 285139);
assert.deepEqual(blockers, [0, 6, 171, 978, 4065, 10892]);
candidates.sort((a, b) => a[1].length - b[1].length || a[0] - b[0]);
const pos = Array.from({length: seed.length}, () => []);
for (let i = 0; i < candidates.length; i++) {
  for (const b of candidates[i][1]) pos[b].push(i);
}
function certify(limit, expected) {
  const n = blockers.slice(0, limit + 1).reduce((a,b) => a+b, 0);
  const count = Array(limit+2).fill(0);
  function dfs(list, used, size) {
    for (let q = 0; q < list.length; q++) {
      const [v, b] = candidates[list[q]];
      const u = new Set(used);
      for (const x of b) u.add(x);
      if (u.size > limit) continue;
      count[size+1]++;
      assert(size+1 <= u.size, "strict gain");
      if (size+1 > limit) continue;
      const rest = [];
      for (let r = q+1; r < list.length; r++) {
        const j = list[r], [x, c] = candidates[j];
        if (pc(v ^ x) < 12) continue;
        let extra = 0;
        for (const z of c) if (!u.has(z)) extra++;
        if (extra+u.size <= limit) rest.push(j);
      }
      if (rest.length) dfs(rest, u, size+1);
    }
  }
  for (let i = 0; i < n; i++) {
    const [v, b] = candidates[i], remaining = limit-b.length;
    count[1]++;
    assert(b.length > 0);
    const list = [], overlap = new Map();
    for (let j = i+1; j < n && candidates[j][1].length <= remaining; j++) {
      if (pc(v ^ candidates[j][0]) >= 12) list.push(j);
    }
    for (const r of b) {
      for (const j of pos[r]) {
        if (j >= n) break;
        if (j > i && candidates[j][1].length > remaining) {
          overlap.set(j, (overlap.get(j) || 0)+1);
        }
      }
    }
    for (const [j, common] of overlap) {
      const [x, c] = candidates[j];
      if (c.length-common <= remaining && pc(v ^ x) >= 12) list.push(j);
    }
    dfs(list, new Set(b), 1);
  }
  assert.deepEqual(count.slice(1), expected);
  console.log(JSON.stringify({limit, layer, blockers, count: count.slice(1)}));
}
certify(4, [5220, 22714, 3327, 31, 0]);
certify(5, [16112, 223827, 131232, 6376, 46, 0]);
