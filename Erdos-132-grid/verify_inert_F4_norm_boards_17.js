'use strict';
// Complete inert dyadic residue-F4 weight scan for the 17-point case.
// Run: node verify_inert_F4_norm_boards_17.js
const assert = require('node:assert/strict');
const n = 17;

function mul(a, b) {
  let z = 0;
  while (b) {
    if (b & 1) z ^= a;
    b >>= 1;
    a <<= 1;
    if (a & 16) a ^= 19; // X^4 = X+1 in F_2[X]/(X^4+X+1).
  }
  return z;
}
function pow(a, k) {
  let z = 1;
  for (let h = 0; h < k; h++) z = mul(z, a);
  return z;
}
// Independently check that the displayed quotient is a field.
for (let a = 1; a < 16; a++) assert.equal(pow(a, 15), 1);
const normValue = Array.from({length: 16}, (_, a) => pow(a, 5));
const labels = [...new Set(normValue.slice(1))].sort((a, b) => a - b);
assert.deepEqual(labels, [1, 6, 7]);
const normIndex = normValue.map(x => labels.indexOf(x));
assert.equal(normIndex[0], -1);
for (let t = 0; t < 3; t++) assert.equal(normIndex.filter(x => x === t).length, 5);

const weight = new Uint8Array(16), edges = [0, 0, 0];
const byDouble = {};
let checked = 0, allAtLeast18 = 0, maxCapacity = 0, bad = 0;
let witness = null;
function visit(i, left, doubles) {
  const unused = 16 - i;
  if (left < 0 || left > 2*unused || doubles > 8 ||
      doubles + Math.min(unused, Math.floor(left/2)) < 4) return;
  if (i === 16) {
    assert.equal(left, 0);
    assert(doubles >= 4 && doubles <= 8);
    checked++;
    if (!byDouble[doubles]) byDouble[doubles] = {boards:0, enoughEdgesInEach:0, maxCapacity:0};
    const rec = byDouble[doubles];
    rec.boards++;
    // Every norm residue is active because the support has at least nine
    // digits, larger than any independent set in a fixed translation matching.
    if (Math.min(...edges) < 18) return;
    assert.equal(edges[0] + edges[1] + edges[2], n*(n-1)/2 - doubles);
    allAtLeast18++; rec.enoughEdgesInEach++;
    const cap = edges.reduce((s, e) => s + Math.floor(e/18), 0);
    rec.maxCapacity = Math.max(rec.maxCapacity, cap);
    if (cap > maxCapacity) {
      maxCapacity = cap;
      witness = {doubles, weight: Array.from(weight), edges: edges.slice()};
    }
    if (cap >= 7) bad++;
    return;
  }
  // Assign current weight 0, 1, or 2. It contributes the corresponding
  // multiple of the previous occupancy of each interacting residue.
  visit(i+1, left, doubles);
  const increment = [0, 0, 0];
  for (let j = 0; j < i; j++) increment[normIndex[i^j]] += weight[j];
  for (let a = 1; a <= 2; a++) {
    for (let r = 0; r < 3; r++) edges[r] += increment[r];
    weight[i] = a;
    visit(i+1, left-a, doubles+Number(a===2));
  }
  weight[i] = 0;
  for (let r = 0; r < 3; r++) edges[r] -= 2*increment[r];
}
visit(0, n, 0);
assert.deepEqual(edges, [0, 0, 0]);
const fact = m => { let z = 1; for (let k = 2; k <= m; k++) z *= k; return z; };
for (let d = 4; d <= 8; d++)
  assert.equal(byDouble[d].boards, fact(16)/(fact(d)*fact(17-2*d)*fact(d-1)));
assert.equal(checked, 4923776);
assert.equal(maxCapacity, 6);
assert.equal(bad, 0);
console.log(JSON.stringify({checked, allAtLeast18, maxCapacity, byDouble, witness, bad}));
