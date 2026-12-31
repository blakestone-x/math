# Quaternion arithmetic and exact low-degree graph-flow classifications

For real number fields with an odd-degree dyadic completion:

- Euclidean spatial dimension at most three: a unit flow exists exactly for Eulerian graphs.
- Euclidean spatial dimension four: with residue order at most 32, a unit flow exists exactly for graphs with a nowhere-zero integer 4-flow, equivalently a rational-coordinate unit flow.
- For graphs of maximum degree at most four, the latter equivalence holds without a residue-size restriction, in particular over all odd-degree real number fields.

The proof uses local quaternion reduction into a finite-field norm-one group and classifies zero-sum triples and quadruples on that conic. Analogous sufficient conditions hold for positive-definite quaternion norm forms at appropriate division completions, including a 3-adic result.

Known rational additive colorings (Fischer, Benda–Perles), the finite-field norm-one projection cutoff (kooshi/hadwiger-nelson), classical conic relations (Zetterberg code literature), and the standard three-even-subgraph construction are credited. The distinct scope is the higher-degree local arithmetic graph-flow criteria and graph-dependent maximum-degree-four reduction. No claim about unrestricted real-coordinate flows or rational five-dimensional sharpness.

Optional finite independent diagnostics can be run with `python verify-finite-conic.py`. The proof itself is analytic.


[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md) · [Exact checker output](checker-output.txt)

**Rational exponent companion:** [Prime thresholds and exact quartic-thirds matching covers](Rational-Exponent-Prime-Thresholds-Quartic-Thirds-Matching-Cover/) gives arithmetic restrictions for rational p, exact spatial threshold for trivalent flow at p=4/3, and a critical cubic matching-cover equivalence.
