# Context, exact inputs and reproduction

**Theorem input.** [2662, *Adding one point to an odd regular polygon: the sharp number of distances*](https://github.com/blakestone-x/math/blob/e1fcd47f7632026654abe26b417c91c038499f00/Erdos-132-convex-lattice/odd-regular-polygon-one-extra-site-2662/theorem.md), SHA-256 `5b663f9fe62746ab1674d0738f35e184b9985ae472efb9ad4e9f18caa4612a7e`. Sections 2–3 give (4), the signed one-point match count and double-match classification. Section 4 gives the fixed-diameter filter in the sharp examples. We apply the match count to full lists, before deleting any vertices, even when some members of the old polygon are missing. The only other background facts are elementary geometry, polynomial interpolation and cyclotomic algebra (Galois action on roots of unity, degree via Euler's totient, algebraic integrality).

**Distinctions.** [Jeonghwan Lee, *Exact Completion of Locally Few-Distance Sets in Odd Regular Polygons*, Theorem 2.1 and Corollary 2.2](https://arxiv.org/pdf/2611.38615v1#page=2) treat subsets of an odd regular polygon, with local pinned-distance information. Here new points can be anywhere in the plane and the budget is a global bound on distinct lengths. Our equality test uses a subgroup argument after proving the signed-radius and three-list results. The [Erdős–Pach problem](https://www.erdosproblems.com/132) concerns arbitrary planar sets. The corollary applies under an explicit geometric hypothesis, not in general.

Literature check 2026-12-14 included extensions of regular polygons, planar few-distance sets, odd polygon completion, and rare-distance variants. No priority, external peer review, or formal verification is claimed.

**Reproduction.** The proof is analytic with explicit identities. The supplementary [checker](verify.py) uses only the standard library of Python 3.10 or later:

```sh
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

* The checker verifies (6) after clearing denominators and the two associated polynomial identities. In (6), the common denominator for the left side is $w^4(w+2)^4(w^2-2)^2$; the numerators have degree at most 12, so 13 nonsingular integer inputs suffice. The remainder identity for $H$ and the cubic substitution require still fewer.
* For $0\le t\le25$, the checker finds split prime reductions for the two sharp orders $h=3(2t+7),9(2t+7)$. It verifies the order of the reducing root by all its powers and counts the distinct squared labels, the old and spoke overlaps, the unique inner overlap and the extra center cost. Extra collisions can occur modulo a prime. These examples are diagnostics, not a substitute for the all-order construction or any assertion about signs of real lengths.
* It exhausts deletions of up to $m-6$ vertices for odd $13\le h\le21$, checking the old difference set and the lost spoke bound for every possible rotation index.
