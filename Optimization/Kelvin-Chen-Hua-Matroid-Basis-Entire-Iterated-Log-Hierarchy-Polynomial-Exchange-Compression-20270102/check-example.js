// Exact diagnostic of the prefix-vector graphic-matroid example.
// Node.js, no dependencies. All matrix-free values are integer counts.
let totalBases = 0, totalChecks = 0;
for (let k = 1; k <= 9; k++) {
  // Each ternary digit labels the omitted edge in one triangle.
  // Digit 0 omits the third edge; 1 and 2 include it.
  let remaining = [];
  for (let label = 1; label < 3 ** k; label++) {
    let t = label, deficit = Array(k).fill(0);
    for (let i = 0; i < k; i++) {
      const digit = t % 3;
      t = (t - digit) / 3;
      if (digit) for (let j = 0; j <= i; j++) deficit[j]++;
    }
    remaining.push(deficit);
  }
  totalBases += 3 ** k;
  for (let j = 0; j < k; j++) {
    // Predicted w_j=e_j is feasible; a surviving vector projects to e_j,
    // certifying the lower bound ||w||>=1 on any feasible margin vector.
    if (remaining.some(v => v[j] < 1)) throw Error("margin");
    totalChecks += remaining.length;
    const active = remaining.filter(v => v[j] === 1);
    // Nonnegative vectors with a later positive component cannot occur
    // with positive coefficient in a representation of e_j.
    const retained = active.filter(v => v.slice(j+1).every(x => x === 0));
    const next = active.filter(v => v.slice(j+1).some(x => x !== 0));
    if (active.length !== 2*(k-j) || retained.length !== 2 ||
        next.length !== 2*(k-j-1)) throw Error("classification");
    remaining = next;
  }
  if (remaining.length !== 0) throw Error("termination");
}
if (totalBases !== 29523 || totalChecks !== 29754) throw Error("counts");
console.log({totalBases, totalChecks, status: "PASS"});

