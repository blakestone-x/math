// Non-rigorous, reproducible pseudorandom regression for rightmost-pile counts.
// Run with Node. The rigorous result does not depend on this simulation.
let state = 0x9e3779b9;
function rng() {
  state ^= state << 13;
  state ^= state >>> 17;
  state ^= state << 5;
  return state >>> 0;
}
const n = 10000, reps = 2000;
const hist = Array(12).fill(0);
const permutation = new Int32Array(n), tops = new Int32Array(n), counters = new Int32Array(n);
for (let trial = 0; trial < reps; ++trial) {
  for (let i = 0; i < n; ++i) permutation[i] = i;
  for (let i = n - 1; i > 0; --i) {
    const mod = i + 1;
    const limit = Math.floor(4294967296 / mod) * mod;
    let r;
    do { r = rng(); } while (r >= limit);
    const j = r % mod;
    [permutation[i], permutation[j]] = [permutation[j], permutation[i]];
  }
  let m = 0;
  counters.fill(0);
  for (let i = 0; i < n; ++i) {
    const x = permutation[i];
    let a = 0, b = m;
    while (a < b) {
      const h = (a + b) >>> 1;
      if (tops[h] >= x) b = h;
      else a = h + 1;
    }
    tops[a] = x;
    ++counters[a];
    if (a === m) ++m;
  }
  ++hist[Math.min(11, counters[m - 1])];
}
console.log(JSON.stringify({n,reps,hist}));
// Expected: {"n":10000,"reps":2000,"hist":[0,1183,555,177,62,18,5,0,0,0,0,0]}
