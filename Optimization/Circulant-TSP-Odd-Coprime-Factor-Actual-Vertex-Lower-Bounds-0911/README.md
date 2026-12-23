# Circulant TSP: superpolynomial vertex counts at coprime-factor odd orders

For n = dm, where m is odd, d > m and gcd(d,m) = 1, the number of **actual Hamiltonian tour edge-length polytope vertices** is at least exp((1/log(3 + 2√2) − o(1)) (log m)^2) as m grows, uniformly in d.

This gives superpolynomial growth for distinct comparable odd primes p < q with n = pq. By contrast, the known odd prime-square vertex count is polynomial. Prime-factor multiplicity is therefore not enough to distinguish these families.

A more general corollary applies to odd n with several distinct prime-power factors: let Pmax be the largest full prime-power block. The logarithm of the vertex count is bounded below by (1/(4 log(3 + 2√2)) − o(1)) times (log(n/Pmax))^2 as n/Pmax tends to infinity. In particular, if Pmax ≤ n^(1−ε) for any fixed ε > 0, growth is superpolynomial.

The proof replaces the parity obstruction in the companion even-order theorem with a Chinese-remainder congruence obstruction. A single exceptional connector is forced on a saturated tour face; an exact signed-relation argument then produces uniquely exposed vectors. This is a response to the structural direction in [Gutekunst's 2025 paper, Section 6](https://arxiv.org/html/2506.10758v1), not a claim of TSP computational hardness or a matching upper bound.

[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Internal mathematical audit](audit.md) · [Targeted prior-art comparison](prior-art.md)

See the [arbitrary-order path count and tour lower bound](https://github.com/blakestone-x/math/tree/6b9093b6f48b538edf2617130152fa8ebe258a7a/Optimization/Gutekunst-Circulant-TSP-Arbitrary-Orders-Divisor-Chain-Vertex-Counts-0858) and the companion manuscript, *Superpolynomial Circulant Traveling-Salesman Vertex Counts at Every Even Order*.

The mathematical proof passed independent internal review; external peer review and Lean formalization are not claimed. External priority remains provisional. The result here does not include odd prime-power orders or odd composites with no suitable coprime split.
