# Verification and prior-art status
## Exact theorem
For all n ≥ 5, every automorphism of the fixed-n unlabeled graph subgraph poset fixes each graph with at most n/2 nonisolated vertices, and likewise each graph whose complement satisfies the bound. The proof works with arbitrary isomorphism types, not a finite enumeration. No claim of optimal threshold or full finite rigidity.

## Analytical review
The manuscript pools successive proof mechanisms as dependencies of a single strongest result. The base intrinsic markers, connectedness and disjoint-union recognition were reviewed independently; the positive-label anchor stage (2m+2 support), one-zero stage (2m+1), and final two-zero stage (2m support) each underwent independent analytical review. The base and positive-label stage were reconstructed by a separate reviewer (fresh exact verification lane), including the same-support multiset test. The one-zero stage was checked by the research director and the earlier positive-anchor author (not the author of the zero extension). The final two-zero stage was separately checked by that earlier author and an independent cold reviewer, neither of whom authored the two-zero refinement. Earlier stages are proof dependencies, not additional claimed results.
- Positive anchor: independent checks of every F/A/B family, uniqueness and all embedding directions, including the global upper degree-count tests before uniqueness.
- One zero: independent checks of full-support witnesses at the zero vertex, positive witnesses with one fewer vertex, and equality of degree-label sums.
- Two zeros: independent checks of the alternative-clique exclusion, full-support and one-zero embeddings, all P/Q/Z/D/C witness families, and reconstruction up to a single simultaneous swap.
No Lean compilation or external review has been performed.

## Independent exact diagnostic
The separately authored `checker.js` enumerates all labeled core graphs on m = 3,4,5,6 with both zero vertices nonisolated and excludes complete graphs (positive vertices may be isolated in the core, making the diagnostic slightly broader than pure target cores). It compares the exact P/Q+D/Z/C signature to the canonical bitmask under swapping the two zero labels. Expected counts:
| m | admissible labeled graphs | swap orbits | positive-pair checks |
|---|---:|---:|---:|
|3|4|3|0|
|4|49|31|49|
|5|903|511|2,709|
|6|30,783|16,383|184,698|
No signature collisions beyond the prescribed zero swap. Run with a JavaScript runtime supporting BigInt; see source output format. This checks only the combinatorial reconstruction from signature, not all poset embeddings; all marker characterizations and unrestricted n are covered by the analytical proof, not this finite diagnostic.

## Source/priority
- Wade Hann-Caruthers, [MathOverflow 153208](https://mathoverflow.net/questions/153208/is-the-poset-of-graphs-automorphism-free), 31 Dec 2013, asks full rigidity for n ≥ 5; checked directly. Existing finite computations n = 5 through 8 reported at [IIS-L-26710](https://isitsolved.com/longlist/IIS-L-26710) are prior and are distinct from the present uniform fixed-support theorem.
- R. S. Thinniyam, [Defining Recursive Predicates in Graph Orders](https://arxiv.org/abs/1709.03060), LMCS 14(3:21), 2018, DOI 10.23638/LMCS-14(3:21)2018. Lemma 27's multiples/maxCopies method, and Corollary 10 and Lemma 33 on full-order definability/rigidity, are explicitly credited. The manuscript's finite linear witness scheme is the asserted contribution.
- B. D. Thatte, [Subgraph posets and graph reconstruction](https://arxiv.org/abs/math/0609574), adjacent weighted individual-graph posets, distinct scope.
- Rolling 90-day, older primary, registry and canonical repository overlap checks located no identical finite linear cutoff at review time. This is not a certification of historical priority.


Root replayed the actual checker; exact outputs match the four rows above (31,739 admissible graphs, 16,928 swap orbits, 187,456 pair checks total). Root produced the nine-page PDF in two final pdfLaTeX passes after formatting-only bullet font and equation-line adjustments, without warnings/overflows, and inspected all page renders. This does not change the proof scopes.
