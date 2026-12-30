# Verification and scope

## Main theorem

For the literal R181 relation in Brakensiek, Guruswami and Putterman, arXiv:2603.21353v1 and CP 2026.8, the upper bound is O(n^(5/2)). This replaces the published O(n³) upper bound. The published Ω(n²) lower bound is unchanged; exact NRD remains unresolved.

## Independent proof reconstructions

Two independent adversarial mathematical reviews of the frozen proof both passed on 30 December 2026, separately checking:

- Original conditional Q excludes precisely weight two, the unique conditional witness 1110, the F3 degree-two polynomial and edge/witness partition.
- The fourth-label triple uniqueness and pairwise disjointness of triples shared by distinct labels.
- Real pair-sum identities, exact unit-vector factorization, bilinear dimensional bound.
- Gram normalization, bounded co-occurrences, the Frobenius estimate and resulting nullity/column-span bound.
- Singleton-triple trimming, active-pair degree, all triple codegrees, two equations per edge.
- Repeated-triple orphan deletion accounting, label-path differences, distinct incidence-to-row accounting, same-label and different-label column codegree bounds.
- Final quadratic inequality, lift and scope.

An independent review also passed the weaker direct R299 conditional-link reduction before the stronger polynomial proof was developed. No external expert review or Lean verification is claimed.

## Reproducible finite diagnostic

Run `python3 verify.py` (standard library only). It checks all 16 truth tuples, exhaustively enumerates 65,535 nonempty subinstances of the complete 2×2×2×2 four-partite hypergraph and independently searches every Boolean assignment for conditional witnesses. It finds 914 conditionally nonredundant instances, tests the two multiplicity classes, and checks trimming at thresholds 1, 2, 3, incidence-to-row counts, codegrees, and every retained pair-identity and unit-vector evaluation exactly. Output: 5,484 trimming/class checks, 25,472 row evaluations, 13,136 unit-vector entries, all pass. Maximum edge count in the diagnostic is 8. This is not the asymptotic proof.

## Literature preflight

Actual source preprint §4.3/5 and conference §4.3/5 still identify R181 as the sole unclassified predicate of the 400. The source's R299 conditional bound is credited separately. The later arXiv:2610.38664v1 (28 October) concerns BCK, BoolBCK and punctured variants, not R181. Dvir–Saraf–Wigderson (2014) is the classical design-rank antecedent. Focused historical and recent exact polynomial-bound searches, the live public World Research State index (14,045 records at check time) and exact source/title searches found no matching result. The linked Arity-4-NRD repository had no issues and its latest observed commit was April 6, a fix to OR certificates. These are provisional priority checks, not a guarantee of novelty.

## Build

Five-page PDF compiled twice with pdflatex, second pass clean, all pages visually reviewed. Manuscript is self-contained except the credited standard source-link lemma in the final comparison section; its main polynomial theorem uses only the explicitly proved Gram rank estimate and elementary linear algebra.
