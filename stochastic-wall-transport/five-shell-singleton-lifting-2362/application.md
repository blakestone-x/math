# Application to five shells in eight real coordinates

This corollary uses the [singleton lifting theorem](theorem.md) and the prior support exclusions listed below. None of those exclusions is a premise of the general lifting theorem.

**Corollary.** Let $F_m:\mathbb T^3\to\mathbb R^8$ be pointwise orthonormal real fields on the respective shells
$$
                         32,\ 33,\ 441,\ 2466,\ 2467.
$$
If one column is a singleton with fixed plane $A$, then for **each** of the other four columns the projection to the fixed six-space $A^\perp$ has real rank at least four.

*Proof.* First recall the exact statements used to exclude two or more singletons.

* [2335, two-singleton bound](https://github.com/blakestone-x/math/blob/58ad14304f9716c169d412134e6a117be560f26e/stochastic-wall-transport/five-shell-two-singletons-eight-2335/theorem.md) excludes three or more in dimension eight.
* [2340, four-dimensional rigidity](https://github.com/blakestone-x/math/blob/7d4a22c00bd0fcf4616f6e57e5b4e91c5f3e8ed1/stochastic-wall-transport/five-shell-rank-four-rigidity-2340/theorem.md) says an exactly-two set must include 32.
* [2345, common carriers](https://github.com/blakestone-x/math/blob/c2ca1f8a79aa5574a5be4260d399a5f47955b217/stochastic-wall-transport/five-shell-common-carrier-2345/theorem.md) excludes exactly $\{32,441\}$ and $\{32,2466\}$.
* [2350, rectangular 2467](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md) excludes exactly $\{32,33\}$.
* [2353, last two-singleton row](https://github.com/blakestone-x/math/blob/d82f4ff4ebe9ed86672ad9ed96e176e2512a1327/stochastic-wall-transport/five-shell-two-singletons-last-row-2353/theorem.md) excludes exactly $\{32,2467\}$.

Consequently **any** frame with these shells in this ambient dimension has at most one singleton. If some other column had residual rank at most three, either it would already be a singleton or the lifting theorem would produce another frame on the same shells in the same dimension with at least two singletons. Both alternatives are impossible. $\square$

In particular each of the four residual ranks belongs to $\{4,5,6\}$. This is a necessary restriction on the one-singleton stratum. It does not exclude that stratum, say anything further about frames with no singleton, settle existence in dimension eight or increase the unrestricted dimension lower bound.
