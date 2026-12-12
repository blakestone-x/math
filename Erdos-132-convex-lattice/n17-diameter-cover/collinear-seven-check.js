#!/usr/bin/env node
"use strict";

// Audit the real-line reduction for at most eight planar distances.
// Arithmetic for the geometry is exact BigInt. Only subset masks and
// the finite loop/count variables use small Numbers.

function check(condition, message) {
  if (!condition) throw new Error(message);
}

function* choose(first, end, left, values = []) {
  if (left === 0) { yield values; return; }
  for (let i = first; i <= end - left; i++)
    yield* choose(i + 1, end, left - 1, [...values, i]);
}

function* pairs(A) {
  for (let i = 0; i < A.length; i++)
    for (let j = i + 1; j < A.length; j++)
      yield [A[i], A[j]];
}

const sq = n => n * n;
function gcd(a, b) {
  if (a < 0n) a = -a;
  if (b < 0n) b = -b;
  while (b !== 0n) [a, b] = [b, a % b];
  return a;
}
function fraction(n, d) {
  const g = gcd(n, d);
  return (n / g) + "/" + (d / g);
}
const numeric = (a, b) => a === b ? 0 : a < b ? -1 : 1;

function census(k) {
  let all = 0, valid = 0, assigned = 0, positive = 0, survivors = 0;
  const distinct = new Set();
  for (let m = k; m <= 18 - k; m++) {
    for (const inside of choose(1, m - 1, k - 2)) {
      const S = [0, ...inside, m - 1].map(BigInt);
      const old = new Set(Array.from(pairs(S), ([i, j]) => sq(j - i)));
      all++;
      if (old.size > 8) continue;
      valid++;
      const q = 8 - old.size;
      check(k - 2 * q >= 3, "missing pair of old incidences");
      for (const [i, j] of pairs(S)) {
        const d = 2n * (j - i);
        const d2 = sq(d);
        const oldScaled = new Set(Array.from(old, w => d2 * w));
        for (const a of old) for (const b of old) {
          assigned++;
          // Use displacement from the first anchor: u=d(x-i), H=d^2 y^2.
          const u = sq(j - i) + a - b;
          const H = d2 * a - sq(u);
          if (H <= 0n) continue;
          positive++;
          const dist = s => H + sq(u + d * (i - s));
          check(dist(i) === d2 * a && dist(j) === d2 * b, "bad anchor reconstruction");
          const novel = new Set(S.map(dist).filter(w => !oldScaled.has(w)));
          if (novel.size > q) continue;
          survivors++;
          const key = S.join(",") + ";" + fraction(i*d + u, d) + ";" +
                fraction(H, d2) + ";" +
                Array.from(novel).sort(numeric).map(w => fraction(w, d2)).join(",");
          distinct.add(key);
        }
      }
    }
  }
  return {k, all, valid, assigned, positive, survivors, distinct: [...distinct].sort()};
}

const baseline = [
  [7, 210, 38, 48279, 21316, 9],
  [8, 36, 9, 15708, 6885, 0],
  [9, 1, 1, 2304, 1002, 0]
];
const expected = [
  "0,1,2,3,4,5,6;3/1;16/1;17/1,20/1",
  "0,1,2,3,4,5,6;5/2;15/4;6/1,10/1",
  "0,1,2,3,4,5,6;7/2;15/4;6/1,10/1"
];
for (const k of [7, 8, 9]) {
  const row = census(k);
  const vector = [row.k, row.all, row.valid, row.assigned, row.positive, row.survivors];
  check(vector.join(",") === baseline[k - 7].join(","), "row count changed: " + vector.join(","));
  check(row.distinct.join("|") === (k === 7 ? expected.join("|") : ""), "candidate set changed");
  console.log(JSON.stringify(row));
}

// Audit packing the survivors, with every squared distance multiplied by 4.
const C = [[6n,64n,1], [5n,15n,2], [7n,15n,2]];
const groups = [[68n,80n], [24n,40n]];
const anchors = Array.from({length:7}, (_, i) => BigInt(2*i));
const old4 = new Set(Array.from(pairs(anchors), ([x,z]) => sq(x-z)));
for (const [X, Y2, g] of C) {
  const newly = [...new Set(anchors.map(x => sq(X-x)+Y2).filter(w => !old4.has(w)))].sort(numeric);
  check(newly.join(",") === groups[g-1].join(","), "wrong novel lengths");
}
const R = C.flatMap(([X,Y2,g]) => [[X,Y2,g,1], [X,Y2,g,-1]]);
let max = 0, attaining = 0;
for (let mask = 0; mask < 1 << R.length; mask++) {
  const U = R.filter((_, i) => (mask & (1 << i)) !== 0);
  const used = new Set(U.map(([, ,g]) => g));
  if (used.size > 1) continue;  // Four distinct novel anchor distances.
  const allowed = new Set([...old4, ...[...used].flatMap(g => groups[g-1])]);
  const ok = Array.from(pairs(U), ([p,q]) => {
    check(p[1] === q[1], "unexpected mixed vertical magnitudes");
    const w = sq(p[0] - q[0]) + (p[3] === q[3] ? 0n : 4n*p[1]);
    return allowed.has(w);
  }).every(Boolean);
  if (!ok) continue;
  if (U.length > max) { max = U.length; attaining = 0; }
  if (U.length === max) attaining++;
}
check(max === 2 && attaining === 4, "packing audit changed");
console.log(JSON.stringify({maxOffLine: max, labeledExtremizers: attaining}));
