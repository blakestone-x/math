# Context, prior art and reproduction

This one-point theorem uses only the facts proved in the text and standard cyclotomic algebra: the automorphism attached to a residue prime to the conductor, integrality of roots of unity and their integer polynomial combinations, and integrality of rational algebraic integers over $\mathbb Z$. In particular the step from $C(H,v)=0$ to a contradiction does not require class field theory, squarefreeness of $h$, a choice of prime over two, or a unique factorization hypothesis.

## Nearby problems

* [X. Wei, G. Li, Y. Cong and F. Gao, *Distance Sets with Diameter Graph Being Cycle*, Taiwanese J. Math. 18 (2014), 1981–1990](https://projecteuclid.org/journals/taiwanese-journal-of-mathematics/volume-18/issue-6/DISTANCE-SETS-WITH-DIAMETER-GRAPH-BEING-CYCLE/10.11650/tjm.18.2014.4030.pdf), especially Conjecture 6 on p. 1989, asks about the regularity of the active vertices when the diameter graph is a cycle. We assume the polygon regular at the outset. We make no claim about establishing the cycle hypothesis here.
* [A. Amit and Claude (Anthropic), *The Largest Planar Seven-Distance Sets*, v3](https://hexagonmath.org/pdf/2610.00534v3), §§5.2–5.3, considers restrictions on extra sites in a small-distance classification and a thirteen-vertex cycle. Our odd-order problem concerns the exact cost of one arbitrary noncentral addition.
* [J. Lee, *Exact Completion of Locally Few-Distance Sets in Odd Regular Polygons*, arXiv:2611.38615v1](https://arxiv.org/abs/2611.38615v1), Theorem 2.1 and Corollary 2.2, concerns subsets **of** an odd regular polygon and completion by vertices on its circle. Our added point is not required to lie on that circle.

The two-match upper bound by cyclotomic doubling also arises in the related cycle-rigidity work. The argument here is self-contained, including the further classification of two coincidences. Literature search 2026-12-14 covered regular-polygon extension questions, new sites in few-distance sets, and coincidences with chord lengths. No claim of priority, external peer review, or formal verification.

## Exact diagnostics

Use standard-library Python 3.10 or later with assertions enabled:

```sh
python3 -B verify.py > check.txt
cmp check.txt replay.txt
```

The first check tests the displayed polynomial factorization in §3 on $5\times9$ integer pairs. Both sides have degree at most four in $H$ and at most eight in $v$ (before cancellations); the grid suffices by the univariate polynomial root bound applied twice. The sampled integer congruences are sanity checks, not a substitute for the ring proof.

For each odd $h$ from 5 to 101 the script also tests the match equations in a finite field. It finds a prime $p\equiv3\bmod 4$, $h\mid p-1$, by trial division, takes a root of exact order $h$, and forms its traces. For each input and old chord index the quadratic in the signed coordinate gives at most two residues, found by the square-root exponent $(p+1)/4$ and checked by squaring. Excluding $0,1,-1$, the script checks equality of the complete multiple-match dictionary with the equilateral construction, including the actual index pairs, not just their count. There is no order comparison or diameter test in that field. These finite instances are supplementary and do not prove a classification over the reals.
