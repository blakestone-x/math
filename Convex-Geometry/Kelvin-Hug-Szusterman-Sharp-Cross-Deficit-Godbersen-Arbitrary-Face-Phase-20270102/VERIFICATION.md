# Verification record

## Mathematical scope

The manuscript proves two theorems: a sharp contraction-refinement comparison between higher-order Godbersen deficits, and the exact leading phase of deficits on arbitrary-face truncated simplices. Its proof uses the primary-source mixed-volume monotonicity, refinement inequality and relative first variation. Both independent internal referees returned full mathematical PASS before package preparation; this is not an external peer review, Lean formalization, or priority certificate.

The key proof checks are:
- Positive reduced profiles and valid suppression of full slots.
- Two independent kinds of refinement: singleton splits and arbitrary splits of smaller parts, the latter obtained by drawing from two distinct original classes.
- Exact normalization of four mixed-volume evaluations and the vanishing of any overfilled slot.
- Positivity of the relative-loss denominator and control of all intermediate forms after freezing arguments.
- Beta-tail coefficient, assignment determinant of absolute value one, positive leading phase, and strict separation of numerator and denominator loss orders.
- Exact sharpness ratio for every admissible pair, including (l=r), with (m=l).
- All degenerate limits explicitly scoped: (l=1) is prior, (m=1) is prior, and (m=n) is excluded because it would give a homothetic simplex.

## Exact finite diagnostic

Run:

```sh
python3 check.py
```

Expected output:
```text
{'profiles': 128, 'phases': 923, 'assignments': 14293, 'marginal_checks': 923, 'max_degree': 90}
```

These are all 128 unordered positive integer partitions with at least two parts in dimensions 2 through 10, all 923 permissible face-profile combinations, and 14,293 feasible assignment types. The diagnostic expands the beta polynomials using exact integers or rational arithmetic, compares the first nonzero coefficient of the appropriately normalized numerator/denominator difference, and independently checks the marginal hypergeometric coefficient and simplified phase formulas. It does not verify the global mixed-volume comparison or substitute finite computation for the general proof. The parallel BigInt JavaScript implementation produced exactly these counts; root executed the Python reproduction in the staged environment with exactly the expected counts. The manuscript compiled twice without unresolved references or overfull boxes; root visually inspected all eight pages.

## Canonical nonduplication gate

Before selecting the target, the actual main tree at prefix dc2fc5d7 was traversed recursively across Analysis, Combinatorics, Convex-Geometry, Discrete-Geometry, Geometry, Mathematical-Physics and Metric-Geometry; all relevant subtree responses were untruncated. Pinned README, index and archive files (including source-ID and author searches) contained no Hug–Szusterman 2612.50926 entry.

Final latest-main gate at 2027-01-02 04:14 UTC, commit `12e2cb942e5b46b5172dbbcfffd8f627e39f631d`: direct recursive tree checks were untruncated for Analysis (4,266 entries), Convex-Geometry (171), Discrete-Geometry (376), Geometry (7,483) and Metric-Geometry (225). Only three distinct prior three-body Godbersen equality/rigidity project paths appeared, all Artstein-Avidan–Chor–Ostrover related. No matching author or 2612.50926 source path appeared. The prepublication canonical-head check should be repeated if main advances.

## Primary sources and prior-art gate

- Hug and Szusterman, arXiv:2612.50926v1 (31 December 2026), directly consulted full HTML, including Theorem 5; Lemma 5 Eq. (23); Theorem 6 Eq. (19); mixed-volume subspace normalization Eq. (21); Appendix A's dimension-uniform δ_1²≤δ_2; and Appendix B's known (m=1) vertex coefficient. All (l=1) exponents and their stronger constants are prior.
- Kotrbatý, arXiv:2502.02149v1, Section 4 Eq. (11), directly consulted for the anti-blocking coordinate-cover decomposition and mixed-volume factorization. That decomposition is prior; the beta specialization and arbitrary-face phase are the new contribution here.
- Recent Hug–Szusterman mixed two-/three-body stability, arXiv:2612.49390, is distinct; no claim about distinct bodies in different slots.
- Existing Godbersen inequality/equality theorems (including Kotrbatý–Mouamine and the separate equality papers) are not reproduced as novelty.

Targeted rolling 90-day and older-literature searches for Godbersen cross-deficit comparison, face truncation and higher-order anti-blocking asymptotics located these adjacent results but no exact matching `l≥2` sharp cross-deficit exponent or `m≥2` phase coefficient. This is a search record, not proof of absolute priority.

