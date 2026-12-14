# Sources, distinctions and checks

**Only non-elementary theorem used.** For arbitrary polygon order, §1a uses F. Beukers and C. J. Smyth, [*Cyclotomic points on curves*, §4.1, p.7 of the linked manuscript](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf#page=7). Their theorem applies to complex Laurent polynomials, with bound 22 times the ordinary Euclidean area of the Newton polygon in the finite case and a root-of-unity binomial factor in the infinite case. Here the four extremal coefficients are nonzero because zero radii were removed. We rule out the binomial explicitly. The odd-order proof in §1b instead uses elementary polynomial elimination, linear algebra, and the automorphism of an odd cyclotomic field given by squaring its generating root of unity. Neither proof uses a condition on the actual polygon's angular coverage.

**Related arguments.** Literature check 2026-12-14. This note addresses a family of the [Erdős–Pach problem on rare distances](https://www.erdosproblems.com/132); it does not resolve the general all-orders problem.

* Dwij Mehta's [discussion of the divergence theorem, proof outline step 4](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md) uses the comparison of distance sets for distinct unordered pairs of radii to rule out a circle carrying a positive fraction of the points in a sequence with boundedly many rare lengths.
* [*A power lower bound for the number of rare distances in the plane*, §1, December 11, 2026](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/) gives an incidence-based overlap estimate (1) for general concentric shells in its proof by contradiction. The two sources motivate the use of a reference circle, a different radius, and a count corrected for overlap. No result of either proof is needed here.
* For cyclic directions we separate the actual rotation classes on each circle, with explicit inverse-phase multiplicities. The uniform finite overlap estimates and a second set of types give a linear lower bound in the number of polygon sites under (1) of our theorem, at a square-root rather than a positive-fraction population threshold. This requires regular-polygon containment for the selected vertices; it is not an estimate for a general circle with that many points.

No priority, external refereeing, or formal verification is claimed.

## Supplementary checks

Use standard-library Python 3.10 or later, with assertions enabled:

```sh
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

The [checker](verify.py) is diagnostic, not a premise. It enumerates full-list types for polygon orders 3 through 21, radii 1 through 8 and phases in a common overgroup of size $12h$. Values are compared as exact coefficient vectors modulo the cyclotomic polynomial of that overgroup; zero is retained. The comparisons include distinct radius pairs with equal sums of squares, equal products, and a common endpoint of the range of lengths. A separate fixed-seed set of finite tests groups rotation classes at two references and checks the lower bound on indices with fresh types. The integer inequalities are tested through $u=8192$ for both overlap constants. None of these finite ranges is a restriction of the proof.
