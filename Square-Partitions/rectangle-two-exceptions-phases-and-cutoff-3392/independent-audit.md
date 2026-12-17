# Independent audit: two exceptional areas, phase boundaries and ordinary cutoff

**2026-12-17 · PASS for the stated scope.** Internal mathematical and reproducibility review, not external peer review, a formal certificate of all analysis, or a priority assessment.

## Frozen artifacts (SHA-256)

* `theorem.md`: `37552b175fb52fd2cef464d1985d30f023497a0cf6cbc28760e65b20637b7e42`
* `verify-phases.js`: `aa61ef2fae1db1745f85ebef88337931a0f6af55af8e88720fff3489a76887e0`
* `phases.svg`: `ee88f1ef9b7d1c97390356764f3c5bfcf7dfde2ce78c6c47edfed9637c2887b1`

I fetched the four commit-pinned dependencies in the manuscript and checked the inputs used here. The large-area result 3388 matches the previously audited theorem byte for byte. In particular its bounds for active charts are strict for both weighted pressures; they are not inferred from a plot. The 3079 inverse has precisely the excluded endpoint used for the witness segments, and permits continuation to equality on the full chart at the fixed totals used here. The wall regularity and trace-good cut conventions needed at equality are those of 2673 and 3359.

## Independent checks

1. **Active sets.** In each coordinate the derivative of the paired score minus the independent score has the required strictly negative sign below the cap threshold and strictly positive sign above it, at every active point. Combined with relative closedness and local continuation at active points, this forces full sections, not just a local crossing. The diagonal short-chart interval includes both roots. The first tie at fixed larger coordinate \(h\), and the last tie at fixed smaller coordinate \(h\), follow without extrapolating a short branch through a vanished chart.

2. **Ratios.** Substituting the chart directly, the segment terms in \(H-ap_a-bp_b\) leave
   \[
    x\cos\delta+y\cos v_++z\cos v_- -2x(\sin v_++\sin v_-).
   \]
   This equals the stated \(Q<1\). Hence even the increasing upper boundary has strictly decreasing ratio \(V(a)/a\). The lower and decreasing upper boundaries have the same ratio monotonicity directly. This gives one interval for every ratio below \(R_0\), including the diagonal; one point at \(R_0\); and none above. At the second triple point the two independent types coexist with the paired type.

3. **Global peak.** For \(s=\sin\delta\), the pressure first terms give \(\sqrt3 Xs-s\cos\delta/2\); the two circular terms supply \(\delta-s\cos\delta/2\). The remaining term is \(-M(\delta)(2X^2+s^2/2)\). Using \(\delta-s\cos\delta=2s^2M(\delta)\) gives exactly the asserted strict pressure order off the diagonal. This makes increasing imbalance at fixed root sum a strict improvement in the paired interior, including the one-sided move from equality. In the independent interior moving towards \((h,h)\) increases the deficit. I checked both outer bounds, the decreasing root sum on the lower tie, the fixed-total upper estimate on the full chart and both numerical majorants on the upper tie. On its last delicate piece \(t>.19\) follows by contradiction using the *small*-\(t\) estimate only; the two denominator bounds and the high-\(t\) sine bound give \(\sqrt b\,p_b<\alpha/4\). Thus the peak is attained only at \((a_0,h)\) in this ordered wedge.

4. **BV alternative.** Projecting the horizontal derivative and the absolute vertical derivative together is legitimate: replacing the vertical component by its magnitude preserves the Euclidean mass of the polar vector, and projection can only decrease the total variation. The horizontal component projects to \(Df\) by exhausting the open vertical interval with cutoffs independent of \(x\). Almost every occupied nonfull section has at least one vertical jump. The reflected subgraph argument counts jump and Cantor variation with factor two, and planar isoperimetry for area \(2v\) gives precisely \(\sqrt{2\pi v}\). No connectedness, graph boundary hypothesis or equality classification for that inequality is needed.

5. **Endpoint and classification.** Traces contribute exactly two in the perimeter sum. A failure of the pure-section conclusion forces equality at every estimate, hence the first triple point, and forces every other ordinary label to have charged perimeter two and positive-measure pure sections. Horizontal slices then spend the entire perimeter, leaving zero vertical derivative; each such label really is one full strip. Since \(r\ge2\), at least one strip exists. An interior edge of their union separating it from the rest cannot be interrupted by a regular triple with two collinear rays. Finitely many edges and isolated wall contacts give a positive-width collar of the opposite color, contradicting its lack of pure sections. The insertion and subsequent exact deletion use only homogeneous slabs. All listed placements fit after deletion: ordinary widths exceed the two cap offsets, exceptional strips see at most one cap, and the three-wall tip overruns the half-pair area by less than one third. The resulting cutoff is sufficient, not proved necessary.

## Reproduction

A fresh Node execution of the exact verifier returned `PASS: 42 exact rational guards`. I inspected the rational operations, enclosure directions, alternating trigonometric bounds, four witness signs and comparisons after moving to the \(h\)-lines.

A separate numerical root solve at 65 decimal digits of working precision returned
\[
 a_0\simeq0.02077807180924037,\quad b_1\simeq0.69189555242808586,
 \quad q_0\simeq0.49132012304710261,\quad
 \tau\simeq0.98782315848734697 .
\]
I also parsed the illustration and inverted the chart independently at its 271 distinct sampled transition vertices. The maximum absolute score discrepancy was below \(0.000016\), consistent with rounding. These numerical checks are diagnostics only, not replacements for the analytic arguments or rational brackets.
