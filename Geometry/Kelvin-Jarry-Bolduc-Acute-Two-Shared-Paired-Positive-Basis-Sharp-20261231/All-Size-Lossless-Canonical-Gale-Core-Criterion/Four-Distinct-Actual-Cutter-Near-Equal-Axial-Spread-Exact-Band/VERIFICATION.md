# Verification

## Proof status

- Two independent nonauthor mathematical referees separately reconstructed the equal-axial proof and its uniform qualitative neighborhood. Both independently checked the weighted cap, all moment and scalar inequalities, McCormick signs, PSD/perspective supports, dual/phase certificates, exact finite covers, marker stabilizers, and exhaustive recursive new-row disjunction.
- The same two independent referees independently audited the stronger explicit spread band and its uniform positive-gap compactness argument. Both confirmed that the four common LP parameters are copies of the minimum, not of the actual unequal axial minima; all band weakening, retained-row scores, stabilizer permutations, exact dual transport and fallback are valid.
- One independent referee actually reran the unchanged equal program; the other independently reconstructed its proof and exact code logic and inspected the author replay. Both independent referees actually reran the unchanged band program; all terminal results agree with the author. No proof-assistant verification or external peer review is claimed.

## Executed exact-checker results

Python, NumPy, SciPy 1.17.0; environment set to one BLAS thread. The numerical LP solver was used only for proposals. Every accepted lower bound was recomputed from exact Fraction constraints and a rational nonpositive dual vector; no solver status alone was accepted.

| Category | Nodes | Leaves | Ordinary | Geometric | Enhanced | Maximum depth |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 (selected max marker) | 75 | 38 | 20 | 5 | 13 | 15 |
| 4 (cutter max marker) | 81 | 41 | 24 | 4 | 13 | 15 |
| 5 (other max marker) | 37 | 19 | 15 | 4 | 0 | 9 |
| Total | 193 | 98 | 59 | 13 | 26 | 15 |

The unchanged equal checker exited zero, with all three categories and complete binary-tree exhaustion. The unchanged transport checker also exited zero with the above base tree and the following terminal survivor report:

```text
TRANSPORT {
  'delta_survived': ['1/1000000', '1/10000000'],
  'dropped': [
    ('1/1000', 6, 11.973678549057086),
    ('1/10000', 6, 11.997380768614619),
    ('1/100000', 6, 11.999750997905975)
  ],
  'exact_checks': 452
}
```

The three dropped trial bounds are informative only about the attempted certificate, not counterexamples. The decimals shown are diagnostic displays of failed proposals; no accepted certificate uses an unchecked decimal. The 452 transports are committed LP disjuncts, not distinct theorems, and the repeated tree counts overlap across replays.

The original transport program's aggregate PASS refers to successful base-tree exhaustion. Its survivor list is the independent band criterion: the claimed band is certified only when the exact rational value 1/1000000 remains active through all three categories. The public supplied band wrapper now asserts this condition after the three-category run; it makes explicit the terminal check that both independent auditors already observed on the original source. If only a subset of categories is requested, it is not a proof of the complete theorem.

## Source and scope

- Primary problem: Gabriel Jarry–Bolduc, [arXiv:2612.30920v1](https://arxiv.org/abs/2612.30920), Conjecture 2.6. The source's main result concerns positive bases of size 2n−1, not unrestricted deficit four. Earlier structured-class literature and the canonical/weighted Gale reduction are credited in the bibliography.
- The current result is restricted to the normalized extreme-simplex Gale class with four distinct selected axial markers, an additional actual cutter, and spread at most 10^-6. It proves a uniform positive gap with no explicit numerical value. Arbitrary spread, full deficit four, nonsimplex Gale cases and the full conjecture remain outside its conclusion.
- Earlier coincident-marker and uncut-case results are not republished as separate discoveries here. External priority and expert acceptance remain provisional.
Root also actually reran the unchanged equal checker and the band checker with the additional explicit terminal assertion; both exit zero at the stated exact counts, including `BAND_1E_6_PASS`. Seven-page PDF compiled twice, all pages rendered and inspected; SHA-256 `1c225457a98de7709b4c494697d39654f51782303a018ceb40ee79ad7a388d02`.
