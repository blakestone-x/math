# Sources, scope and reproduction

## Primary comparison, checked 2026-12-14

* David Bevan, Cheyne Homberger and Bridget Eileen Tenner, *Prolific permutations and permuted packings: downsets containing many large patterns*, Journal of Combinatorial Theory, Series A **153** (2018), 98–121. In [arXiv:1608.06931v3, Theorem 2.25](https://arxiv.org/pdf/1608.06931v3#page=11) the criterion is breadth **at least** k+2. [Corollary 4.3](https://arxiv.org/pdf/1608.06931v3#page=17) gives the minimum size; [Question 5.2](https://arxiv.org/pdf/1608.06931v3#page=18) asks for enumeration and characterization for each k. The separate Conjecture 5.1 is for odd k.
* Tyler B. Hughes, *Minimal k-Prolific Permutations for Every Odd k: Exact Uniqueness via Lee-Sphere Tilings*, [edition 5 paper, 2026-12-07 posting](https://mathdiscoveries.org/static/papers/minimal-prolific-permutations/2026-12-07-v5/minimal-prolific-permutations-2026-12-07-v5-paper.pdf), [result page](https://mathdiscoveries.org/results/minimal-prolific-permutations), [companion formalization](https://github.com/mathdiscoveries/minimal-prolific-permutations). This is an AI-assisted, unrefereed preprint. Theorem 1 concerns odd k; §2 develops its boundary and wrapping strategy. Theorem 2 constructs the even strips; Proposition 4 characterizes all torus-separated even minimum plots. Proposition 5 reports exhaustive counts through k=8 (the last row by recorded log). [Conjecture 6 on page 5](https://mathdiscoveries.org/static/papers/minimal-prolific-permutations/2026-12-07-v5/minimal-prolific-permutations-2026-12-07-v5-paper.pdf#page=5) asks whether every even minimum plot is torus-separated after adjoining the origin. Section 5 and the result page identify even k≥10 as open. The preprint's distance 2r and period 2r² correspond to 2t and N here.
* The present automatic-extension proof adapts the odd case's overhang and hole ideas, with opposite half-open conventions, the two-neighbor corner argument and the exact boundary-depth integral. It proves the plot theorem directly, including a consecutive-window proof of the known strip classification, without relying on the preprint's formalization, its enumerations or its odd theorem. Only the translation into prolific permutations uses the two Bevan–Homberger–Tenner results above.

Searches for minimum even-k prolific permutations, torus-separated plots, Hughes Conjecture 6 and optimal two-dimensional maximin Latin hypercubes in the Manhattan metric did not locate an earlier unconditional general even count in the sources checked. This is not an exhaustive priority determination. No formal verification or external peer review is asserted.

## Reproduction

Use Python 3.10+ with assertions enabled, from this directory:

    python3 -IB verify.py > actual.txt
    diff -u replay.txt actual.txt

No network, randomization or third-party library is needed. The proof does not rely on a finite computation.

1. For t=2,3,4 enumerate all linear permutations of length 2t²−1 satisfying the ordinary pair constraint. At each new index check distinctness and every earlier index closer than 2t; more distant indices automatically pass. The candidate mask removes exactly those values failing one of these tests. Compare the entire sets with the formulas, with neither wrapping nor a symmetry condition imposed by the search.
2. Generate both signs and every fixing-zero residue permutation for t=2 through 7. Check cardinality and both-axis cyclic separation by all short forward lags.
3. For t=2 through 6 test every resulting plot and its transpose in sections at all quarter-grid abscissae using integer units of one quarter. Test both integer half-open support counts, the exact corner configurations (including all splits a=1 through t−1), side-row formulas, the hole sets and the cumulative identity at all quarter depths. Bit masks represent interval lengths; isolated endpoints have zero length. This is a diagnostic, not a discretization premise.
4. Check a longer-size negative control: at t=2, length 8 rather than 7, the permutation 14725836 has breadth 4 but is too close to the added origin. Extension beyond minimum size is not asserted.

## Bibliography

```bibtex
@article{BevanHombergerTenner2018,
  author = {Bevan, David and Homberger, Cheyne and Tenner, Bridget Eileen},
  title = {Prolific permutations and permuted packings: Downsets containing many large patterns},
  journal = {Journal of Combinatorial Theory, Series A},
  year = {2018}, volume = {153}, pages = {98--121},
  eprint = {1608.06931}, archivePrefix = {arXiv}
}
@misc{Hughes2026,
  author = {Hughes, Tyler B.},
  title = {Minimal {$k$}-Prolific Permutations for Every Odd {$k$}: Exact Uniqueness via {Lee}-Sphere Tilings},
  year = {2026}, note = {Unrefereed preprint, edition 5},
  url = {https://mathdiscoveries.org/static/papers/minimal-prolific-permutations/2026-12-07-v5/minimal-prolific-permutations-2026-12-07-v5-paper.pdf}
}
```
