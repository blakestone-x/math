# Priority audit for binary twofold radius-one coverings

12 December 2026

**Finding.** I located no general even-length bound stronger than Hanyu Yang's ceiling of 3·2^(n+1)/(3n+2) in the sources checked. I also found no matching or larger lower bounds than the six certificates at lengths 10 through 20 in steps of two. This is a negative search result. Comparisons here are restricted to named sources. At length 8 Yang already improves his general formula by one with a separate proof.

## Comparators

The object is a set of distinct binary words meeting every radius-one closed ball at least twice. In graph terms this is double or 2-tuple domination of the hypercube with closed neighborhoods. Ordinary domination, two open-neighborhood hits, two hits required only outside the set, requiring two disjoint constituent coverings, and twofold packing are different problems. The complementary set has packing multiplicity n−1.

* [Hämäläinen, Honkala, Kaikkonen and Litsyn, Bounds for binary multiple covering codes](https://www.academia.edu/78472895/Bounds_for_binary_multiple_covering_codes), Theorem 6, Corollary 2 and p. 260. The excess correction in Theorem 6 vanishes for radius 1 and multiplicity 2. Corollary 2 concerns odd multiplicity. Immediately afterward they refer to additional results by W. Chen and D. Li, bibliography item 2, *Lower bounds for multiple covering codes*, listed as forthcoming. I could not locate that manuscript. Item 30 in the same bibliography has a different title and concerns ordinary covering. This leaves a specific priority uncertainty.
* [Krotov and Potapov, On multifold packings of radius-1 balls in Hamming graphs](https://arxiv.org/pdf/1902.00023), §IV.B p. 8, Theorem 6 gives 2^(n+1)(n+3)/(n(n+4)) for n divisible by four and 2^(n+1)(n+1)/(n(n+2)) for n congruent to two modulo four. Both are strictly below Yang's real-valued bound for even n≥6. Check the table separately since it incorporates stronger individual results. Equations (7), (13)–(14) on pp. 5–6 already use the MacWilliams transform and the antipodal eigenvalue K_n(i)=(-1)^i in a nonnegative quadratic spectral test. The proof there works with a related extended packing. An antipodal Walsh argument by itself has direct precedent.
* [Hanyu Yang, September 2026 paper](https://github.com/SeverinVisionary/oeis-a004045/blob/main/PAPER.md), [author's summary](https://severinvisionary.github.io/oeis-a004045/), [archived DOI](https://doi.org/10.5281/zenodo.22217672). Theorem 1 gives the even-length bound, Proposition 4 extends the parity count to other even multiplicities, §7 discusses the Chen–Li uncertainty, and §8 Theorem 5 obtains 61 at length 8. That proof already combines Delsarte nonnegativity, excess second moments and concentration, followed by an integrality and layer-count argument. Yang reports Lean verification for the length-8 claim and discloses lack of human peer review. I did not rerun the formalization. The proposed contribution concerns the uniform weighted inequality and specific improved values.
* [OEIS A004045](https://oeis.org/A004045) and its [internal record](https://oeis.org/A004045/internal) appeared in indexed excerpts with terms 2,3,4,8,12,20,32. Direct retrieval failed. The indexed update date was September 2026, so these excerpts cannot certify current records.

| Length | KP table | Yang general ceiling | Distance-set certificate |
|---:|---:|---:|---:|
| 8 | 59–64 | 60 (separate result 61) | — |
| 10 | 188–216 | 192 | 195 |
| 12 | 640–704 | 647 | 649 |
| 14 | 2195–2560 | 2235 | 2252 |
| 16 | 7783–8192 | 7865 | 7880 |
| 18 | — | 28087 | 28223 |
| 20 | — | 101476 | 101608 |

Searches included OEIS number, title, authors, Chen and Li's names and exact missing title, notation K(8,1,2), the six proposed values, antipodal moments, sphere excess, multiple and twofold binary coverings, k-tuple and double domination, complementary multifold packings, Hamming graphs and recent arXiv records. Results about ordinary covering improvements and nearby identifying-code or open-packing problems did not supply this bound. Unindexed recent work and the missing preprint preclude an unqualified priority claim.
