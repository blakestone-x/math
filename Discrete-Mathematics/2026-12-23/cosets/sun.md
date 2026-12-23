# Sun’s disjoint coset conjecture

> **Correction, 23 December 2026.** This screen missed [Ke Xiang’s 4 December report](https://doi.org/10.5281/zenodo.24818450) of a 2,161-coset counterexample to Sun’s general-group conjecture. The list therefore included a problem with a prior reported resolution. A [follow-up](../../2026-12-23-frontiers/cosets/README.md) gives a Lean-verified 73-coset example and a separate informal proof for all $k\le7$. The original single-tuple label below is unchanged.

**PARTIAL** · 2026-12-23 · [Argument](sun_proof.md) · [Finite check](sun_check.py) · [Search and failed approaches](sun_notes.md)

**Source.** [Kourovka Notebook 21, 20.99, p. 177](https://arxiv.org/pdf/1401.0300v52#page=177), Z.-W. Sun.

> Let $a_1G_1,\ldots,a_kG_k$, $k>1$, be finitely many pairwise disjoint left cosets in a group $G$ with $[G:G_i]<\infty$ for all $i=1,\ldots,k$. Then $\gcd([G:G_i],[G:G_j])\ge k$ for some $1\le i<j\le k$.

**Result.** The candidate proof excludes the tuple $(6,6,6,6,6,12,18)$ in every group. Its pairwise gcds are all 6, so a realization would refute the conjecture for seven cosets. The argument cuts the group into six equal slices, checks the possible trace sizes, then uses the parity of the intersection of a set and each of its translates. Other seven-coset tuples remain unresolved here. **Lean file** — none. The proof uses a published theorem plus an exact Python enumeration and passed an [independent adversarial review](sun-audit.md) with a [second enumeration](sun_recheck.py). It has no external peer review.

**Why it matters.** For $G=\mathbb Z$ this is a packing question for arithmetic progressions. The general version tests the extent to which noncommutative groups admit packings impossible in the integers. [Menon](https://arxiv.org/abs/2608.15873) gives a five-term example showing that the reduction to residue classes can fail.

**Independent papers restating the question.**

- [Zhu, 2008](https://arxiv.org/abs/0807.2207), abstract and cases $k=3,4$.
- [Margolis and Schnabel](https://arxiv.org/abs/1803.03569), p. 2, just before Theorem B.
- [Fornal and Y.-C. Sun](https://arxiv.org/abs/2607.24655), p. 2, general statement followed by a bound for integers.

**Prior work.** The December Notebook flags [Lu and Veilleu’s 2026 AI manuscript](https://doi.org/10.5281/zenodo.24892556) for $k=5,6$ as unverified. An [AI-assisted proof through six](https://github.com/zianyan233/sun-disjoint-cosets-k6/blob/84eec6ed2391696d49057358afc625817e523d5f/PROOF.md) explicitly leaves this tuple outside its argument. Neither proof is needed here. That search missed the earlier counterexample report linked above. Priority for this tuple remains uncertain.

**Expert check first.** Check the use of inversion when pairing feasible slice counts. Then check the transition from the uncovered set to a common subgroup, especially when the intersection of the five pivot subgroups has index 18.
