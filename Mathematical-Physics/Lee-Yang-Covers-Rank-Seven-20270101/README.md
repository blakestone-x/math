# A three-edge comparison for the first Lee–Yang zero

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

[Read the eleven-page paper](manuscript/review.pdf) · [LaTeX and figure source](manuscript/README.md)

**Proposed theorem.** Let $G$ be a finite connected loopless multigraph with a positive ferromagnetic coupling on each edge. Let $H\to G$ be a finite cover with the same couplings on corresponding edges. For every nonzero nonnegative direction $\lambda$, the first imaginary-field zero satisfies

$$
t_H(\pi^\ast\lambda)<t_G(\lambda)
$$

for every nontrivial cover if **either** of the following holds.

* The cycle rank $|E|-|V|+1$ is at most **seven**.
* There are seven vertices and at least one has degree at most three, counting parallel edges. The cycle rank in this clause is unrestricted.

Trivial covers give equality by factorization. In particular, the first clause applies to all connected cubic graphs on twelve vertices, including multiple edges. There is no bound on the sheet number and no discretization of the interaction strengths or the field direction.

[Proof](proof.md) · [Graph certificate](certificate.md) · [Exact algebra](algebra.py) · [First enumeration](check.py) · [Independent enumeration](audit.cpp) · [Replay results](checks.txt)

## What changes at rank seven

[Watanabe, version 2 of 29 December 2026](https://arxiv.org/abs/2612.02542v2), Theorem F, already covers cycle rank at most six, order at most six and $K_{3,n}$. This supersedes the small open examples in the first version. Our argument uses his interior magnetization comparison through rank five and his first-boundary optimization. It builds on the [earlier work in this repository](../Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/README.md) on rooted observations, spin products and covers.

Deleting one edge of a rank-seven graph can leave a rank-six graph. A theorem comparing the first zeros on that smaller graph does not automatically compare its magnetizations inside the first region. We make two changes.

1. At a hypothetical maximizing pair of first zeros, consider a marked cubic vertex and sum the three-variable partition functions obtained by deleting one lift at a time. The value and three edge derivatives recover the constant and singleton coefficients. A signed pin inequality then excludes **every marked neighbour** of that vertex.
2. For the remaining possible supports we need the interior comparison only after a specified deletion and with an explicitly restricted set of field coordinates. First contact and star elimination reduce the test to a finite calculation with graphs and vertex sets.

Two separate programs reject all possibilities. The first uses 45,356 graph records with some repeated isomorphism classes. The second starts from cubic graphs and contracts edges, giving 23,821 isomorphism classes on seven to twelve vertices. It checks 220,745 choices of support after the three-edge restriction, without quotienting the supports by symmetry. These counts concern the finite obstruction in the proof. They do not count independent open problems.

## Scope and review

This is a computer-assisted mathematical argument submitted here for review. The graph tests and symbolic identities have been replayed. The analytic implications use the cited preprint and are outside Lean. In particular, the unrestricted [Left to Solve conjecture](https://lefttosolve.com/p/lee-yang-first-zero-covering-conjecture) and its stronger pressure test remain open in this work.

An earlier approach tried to compare second derivatives in an angle-shifting direction independently on each edge. Numerical tests gave both signs for the difference. The proof here only uses first derivatives at the extremum and an exact calculation on three added spins. A natural next question is whether one can obtain a four-edge version. Starting in degree four the value and the incident derivatives leave an undetermined coefficient of degree four.
