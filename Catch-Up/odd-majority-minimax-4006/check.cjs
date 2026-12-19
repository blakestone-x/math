const assert = require('node:assert/strict');
function board(a, pair) {
  const full = (1 << a.length) - 1;
  const vals = mask => {
    const out = [];
    for (let i = 0; i < a.length; i++) if (mask & (1 << i)) out.push(i);
    return out;
  };
  const root = new Map(), dense = new Map();
  function v(mask, d) {
    if (mask === 0) return -d;
    const key = mask + ':' + d;
    if (root.has(key)) return root.get(key);
    let best = -Infinity;
    for (const i of vals(mask)) {
      const x = a[i], left = mask ^ (1 << i);
      best = Math.max(best, x < d ? v(left, d - x) : -v(left, x - d));
    }
    root.set(key, best);
    return best;
  }
  function f(mask, d) {
    const I = vals(mask);
    if (I.length === 1) return a[I[0]] - d;
    const key = mask + ':' + d;
    if (dense.has(key)) return dense.get(key);
    let best = -Infinity;
    for (const i of I) if (a[i] <= a[I[0]] + d) {
      let worst = Infinity;
      for (const j of I) if (j !== i)
        worst = Math.min(worst, f(mask ^ (1 << i) ^ (1 << j), d + a[j] - a[i]));
      best = Math.max(best, worst);
    }
    dense.set(key, best);
    return best;
  }
  const opens = vals(full).map(i => -v(full ^ (1 << i), a[i]));
  if (pair) assert.equal(f(full, 0), opens[0]);
  return opens;
}
let trials = 0, seed = 91801;
function rnd() { seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0; return seed; }
function win(orig) {
  const x = board(orig, true);
  assert(x[0] > 0 && x.slice(1).every(t => t < 0));
  const u = 1 + (rnd() % 4), b = orig.map(t => t + u);
  assert.equal(board(b, true)[0], x[0] + u);
  trials++;
}
for (let k = 0; k <= 5; k++) for (let r = 0; r < 60; r++) {
  const orig = Array.from({ length: 2 * k + 1 }, () => 0);
  let z = 0;
  for (let i = 0; i < orig.length; i++) orig[i] = z += 1 + (rnd() % 11);
  const sum = x => x.reduce((s,t) => s + t, 0);
  const shift = Math.max(0, 1 + sum(orig.slice(k + 1)) - sum(orig.slice(0,k + 1)));
  win(orig.map(t => t + shift));
}
let weakBoards = 0;
for (let k = 2; k <= 4; k++) for (let r = 0; r < 40; r++) {
  const a = [];
  let z = 0;
  for (let i = 0; i < 2*k+1; i++) {
    const gap = i === 1 ? 12 : 1 + (rnd() % 11);
    a.push(z += gap);
  }
  const sum = x => x.reduce((s,t) => s + t, 0);
  const shift = sum(a.slice(k+1)) - sum(a.slice(0,k+1));
  if (a[0] + shift <= 0) continue;
  const x = board(a.map(t => t + shift), false);
  assert(x[0] > 0 && x.slice(1).every(t => t < 0));
  weakBoards++;
}
const boundary = [];
for (let k = 1; k <= 7; k++) {
  const a = Array.from({ length: 2 * k + 1 }, (_, i) => k * k + i);
  const x = board(a, false);
  assert(k === 1 ? x.join(',') === '0,-2,0' : x.slice(1).every(t => t < 0));
  assert(k === 1 ? x[0] === 0 : x[0] > 0);
  boundary.push(x[0]);
}
assert.equal(board([5, 6, 7, 8, 10], false).join(','), '0,-4,-2,0,-4');
console.log({strictBoards: trials, strictShiftReplays: trials, weakBoards, boundary});
