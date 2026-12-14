# Two rare distances in every planar set of at least ten million points (2731)

**Theorem.** Every set of $n\ge 10^7$ distinct points in the Euclidean plane determines two distinct positive distances each realized by at most $n$ unordered pairs.

Call a realized positive distance **rare** if it occurs on at most $n$ unordered pairs of the original set. Call a site **supported** if it is an endpoint of a pair at either the largest or the second-largest realized distance.

**Proof.** Suppose a counterexample exists. The planar diameter bound (recalled in the starting-circle theorem below) says the diameter occurs on at most $n$ unordered pairs, so every smaller realized distance occurs on at least $n+1$ pairs. There is a second-largest distance: an equidistant planar set has at most three points. It consequently occurs on more than $n$ unordered pairs. If $L$ is the number of distinct positive distances, then
$$
 (L-1)(n+1)+1\ \le\ \binom n2 .
$$
Rearranging gives $L(n+1)\le n(n+1)/2$, or $L\le n/2$.

Apply **2728** to this original point set. Its starting-circle theorem gives a positive-radius circle containing more than $0.013n$ supported sites. Batch **2727** requires only $0.0113n$ supported sites on one such circle, with exactly the same definition of support and with multiplicities still counted on the original, untrimmed set. Both theorems apply at $n=10^7$ itself. Therefore 2727 gives two distinct rare distances, the desired contradiction. $\square$

## Exact inputs

- [2728: the starting-circle theorem](https://github.com/blakestone-x/math/blob/d019f216e70a42478e449460eea8127833918531/Erdos-132-convex-lattice/weighted-bisector-seed-2728/theorem.md), SHA-256 d948f298826ef97708f9a51ec72545d76a1db469f1536e63c73b615f09a19fa1. Its statement is $n\ge10^7,\ L\le n/2$, and a rich second-largest distance imply more than $0.013n$ supported sites on one circle. It does not use 2727.
- [2727: the conditional terminal theorem](https://github.com/blakestone-x/math/blob/23551a1d25951bd7847e44215a9f0f5da6d573d2/Erdos-132-convex-lattice/supported-circle-terminal-2727/theorem.md), SHA-256 90c4af1dfc9dfedc7972b426245b942fa5b58b91b35380e6ffe7340bcca2623c. Its statement is $n\ge10^7$ and one circle with at least $0.0113n$ supported sites imply two rare distances. It makes no initial-circle assertion.

The pinned proof packets contain source manifests and reproducible exact rational checks. Both input proofs received two independent internal mathematical reviews; this does not assert formal verification or external peer review. The cutoff improves the earlier $10^8$ in [2710](https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md). Neither cutoff is claimed sharp, and [Erdős–Pach #132](https://www.erdosproblems.com/132) at all orders is not settled.
