# Series compression and universal contraction hosts for skew-zero-forcing matroids

[Complete manuscript (PDF)](paper.pdf) · [Editable TeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.js)

For a prescribed finite matroid, compress the dual parallel classes and track only which classes have multiplicity at least two. A single compressed graph must agree with matroid closure on every deletion test, retaining rows disjoint from the blocked classes even when their own index is blocked. This is an exact criterion, not a heuristic.

- All nonsingleton series multiplicities are interchangeable; surplus series contractions preserve realizability.
- Recognition is fixed-parameter tractable in the corank over any fixed finite field.
- Fully expanded classes are realizable exactly when a symmetric Boolean neighborhood family consists of cyclic sets and contains every circuit.
- Every finite representable matroid is a contraction of a representable skew-zero-forcing host. Projective completion over a finite field preserves corank, gives a one-round closure realization, and an alternating-form variant permits a loopless host with corank at most one larger.

Earlier Hall–Pfeil–Taylor series-neighborhood and circuit-row results, He graph-specific matching and standard dot-product constructions, and the primal projective/affine classification are explicitly credited. No arbitrary-matroid or minor-closure claim. The construction is an elementary, useful transfer of projective-functional machinery. External review and priority remain provisional.
