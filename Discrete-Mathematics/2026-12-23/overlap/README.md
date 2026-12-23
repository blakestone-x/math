# Erdős 36 · Minimum overlap

**LEAN-VERIFIED** · For $1\le n\le96$ and 19 further indices through 121,
$$M(n)\in\{a_n,a_n+1\},\qquad a_n=\left\lceil\frac{38058n}{100000}\right\rceil.$$

The six omissions are 97, 105, 110, 115, 118 and 120. The limiting constant is still open.

| [White, §1](https://arxiv.org/pdf/2201.05704#page=1) | [Band.lean](Band.lean) |
| --- | --- |
| “Estimate the size of the function” $M(n)=\min_{A\cup B=[2n]}\max_{-2n<k<2n} M_k$ | <code>theorem continuous_upper (n : ℕ) (hn : 1 ≤ n) (hm : n ≤ 96) : M n ≤ cap n</code> |
| “where the minimum is taken over all partitions of $[2n]$ into equal-sized sets.” | <code>def cap (n : ℕ) := (38058*n + 99999)/100000 + 1</code> |

The imported [definition of M](https://github.com/hhmm-umr/erdos-36-lower-bound/blob/f6e6945ff01d8a3170f05c0c16c5d9737f861df8/Erdos36LowerBound/Defs.lean) agrees with the formal conjecture on partitions, signed differences and cardinalities. It takes the supremum over all integers. Outside White's interval the count is zero. The upper estimate holds on the stated finite interval. The theorem <code>upper</code> also includes the nonconsecutive orders.

**LEAN-VERIFIED** · [TwoSided.lean](TwoSided.lean) combines the witnesses with [the existing lower bound](https://github.com/hhmm-umr/erdos-36-lower-bound/tree/f6e6945ff01d8a3170f05c0c16c5d9737f861df8), rebuilt from source. Its authors receive credit for the lower estimate. For example $M(89)$ is 34 or 35. Determining which value holds requires more work.

| [White, §1](https://arxiv.org/pdf/2201.05704#page=1) | [TwoSided.lean](TwoSided.lean) |
| --- | --- |
| “Estimate the size of the function” $M(n)$ as defined above. | <code>theorem continuous_band (n : ℕ) (hn : 1 ≤ n) (hm : n ≤ 96) :<br>M n = roundedLower n ∨ M n = roundedLower n + 1</code> |
| Equal-sized partition and signed differences | <code>def roundedLower (n : ℕ) := (38058*n + 99999)/100000</code> |

The theorem <code>band</code> covers all 115 indices. Both theorems call the same definition of $M$ as the upper bound. Neither makes an assertion about the six gaps.

**Evidence.** [115 words](w.txt) · [direct count](verify_band.py) · [Lean mask comparison](check_masks.py) · [search and prior work](band-notes.md). The kernel checks cardinalities via bit masks and proves their connection to the original product of sets. A Python replay counted every ordered pair. At 21 orders the witnesses beat the upper estimates generated from the cited tables by extension, shortening and dilation. For example $M(89)\le35$ versus 37 from that calculation. These comparisons depend on the selected sources and operations. They do not establish 21 world records.

**Statement.** Partition $\{1,\ldots,2n\}=A\sqcup B$ with $|A|=|B|=n$. Let
$$M(n)=\min_{A,B}\max_{k\in\mathbb{Z}}|\{(a,b)\in A\times B:a-b=k\}|.$$
Estimate $M(n)$ and determine $\lim_{n\to\infty}M(n)/n$. See [Erdős 36](https://www.erdosproblems.com/36), [White, §1](https://arxiv.org/abs/2201.05704) for the original finite formulation, and the [archived formulation](https://github.com/google-deepmind/formal-conjectures/blob/a5c40c8cba6193737f9b491e4fb057f2c302e553/FormalConjectures/ErdosProblems/36.lean) for the limit.

**Why it matters.** This asks how evenly two complementary sets can spread their differences. It links finite binary partitions to analytic extremal problems via step functions and has become a test case for computer-assisted bounds.

**Independent papers.** [L. Moser (1959)](https://doi.org/10.4064/aa-5-2-117-119), [J. K. Haugland (2016)](https://arxiv.org/abs/1609.08000), and [E. P. White (2022)](https://arxiv.org/abs/2201.05704) address the same extremal quantity.

**Resolution and novelty check, 2026-12-23.** The [community index](https://github.com/teorth/erdosproblems/blob/704768c7cd0dac1ad057a8eeb6a6b1bd4b196a0f/data/problems.yaml#L661-L678) lists this as open and notes two forum proof claims. Direct access to the forum returned HTTP 403. Searching arXiv for `"minimum overlap problem"` and checking the [2026 AI results table](https://teorth.github.io/optimizationproblems/constants/1b.html) located improved bounds with a gap. [The cited finite lower bound](https://github.com/hhmm-umr/erdos-36-lower-bound/tree/f6e6945ff01d8a3170f05c0c16c5d9737f861df8) gives $M(n)\ge0.380580n$. [OEIS A393584](https://oeis.org/A393584) records earlier witnesses. Searching GitHub for `erdos36` also found [S. S. Lo, December 2026](https://github.com/saliou33/erdos36-exact-values/tree/372722de3a000fc06c9329083728fe3015562db3). **FAILED** · Our first search rediscovered the existing values for $n=51,58,71$. They carry no novelty claim.

**Expert check first.** Count signed differences in both directions, with no cyclic wrap. A finite equality need not improve the asymptotic constant.
