# Sharp composition laws for uniform polynomial approximation

**27 December 2026 · proposed proofs for independent evaluation**

**Which functions preserve an approximation rate?** [Theorem 22](profile-preserve.tex) classifies continuous functions g taking a decreasing doubling input rate a into another such rate b in every filtered unital C*-algebra. Ordinary bandwidth on square summable sequences already detects the answer. On every compact interval, control the operator modulus at $a_m$ and the scalar difference of order r at the mean $(a_0+\cdots+a_{m-1})/m$ by $O(b_m)$, with r larger than one and the two dilation exponents. At the common rate $1/(m+1)$ this requires both local operator Lipschitzness and $\omega_2(g,h)=O(h/\log(e/h))$ locally. [Sufficiency](profile-sufficiency.tex) · [A continuously differentiable real example with sharp double-logarithmic loss for matrices](profile-separation.tex)

**Small off-diagonal part.** [Theorems 19](universal-sparse.tex) and [20](universal-prescribed.tex) retain the exact limiting test at the rate $1/(m+1)$ with the singular values of the off-diagonal part bounded by any prescribed positive sequence from the third term on. Its trace norm has unattained infimum one. [Finite rank](universal-obstruction.tex) cannot suffice even modulo an error approximable to order $o(1/m)$. [Compactness](compact.tex) precludes uniform recovery of the entire modulus at fixed bandwidth.

**One matrix, all continuous functions.** [Theorem 18](universal-band.tex) constructs a single selfadjoint contraction A whose best approximation error by matrices of bandwidth m is $1/(m+1)$. For every continuous function g on $[-1,1]$, the limit of $(m+1)E_m(g(A))$ is exactly the operator Lipschitz seminorm of g, including infinite values. At every m the error also recovers the full operator modulus of g at $1/(m+1)$ up to absolute factors.

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Reviews](reviews) · [Exact tests](verify.py) · [Lean scope](formal/README.md) · [Continuation](HANDOFF.md) · [Origin of the problem](../real-reduction.tex)

## The question

Suppose we can approximate an input by simple expressions. After applying a second function, how complex does the output become? A sequence of errors falling like the reciprocal of the degree can acquire an extra logarithm after taking the absolute value. This can already occur for a polynomial in the average of a finite string of signs. If the pieces of the input are nonnegative and their sum is bounded, the largest possible loss falls to the square root of a logarithm. Allowing the pieces to change sign restores the full logarithm even with the same bound on the sum of their absolute values.

## Three sharp laws

Let $V_k$ be nested real spaces of bounded functions on any set, $V_0$ the constants and $V_j V_k\subset V_{j+k}$. Write $E_k(f)$ for uniform distance to $V_k$. For nonincreasing error bounds $E_k(f)\le a_k$ and a nondecreasing subadditive modulus $\omega$ vanishing and continuous at zero, the worst error $E_m(g(f))$ has order $\omega(h)$ with absolute factors.

| Condition | Scale h | Argument |
| --- | --- | --- |
| Ordinary outer modulus on the line | $\sum_{k=0}^{m-1}a_k/m$ | [Theorem 3](profile.tex), [symmetric examples](symmetric-profile.tex) |
| Outer modulus in the arccosine coordinate, with inner range in $[-1,1]$ and $a_0\le1$ | $\sqrt{\sum_{k=0}^{m-1}(k+1)a_k}/m$ | [Theorem 9](composition-endpoint.tex), [prescribed outer function](composition-angular-fixed.tex) |
| Replace error constraints by a decomposition $f=\sum_l c_l Y_l$ with $0\le Y_l\in V_{d_l}$, positive integer degrees, $\sum_lY_l\le1$, and $\lvert c_l\rvert\le a_{d_l}$ | $\sqrt{\sum_{k=1}^{m} k a_k^2}/m$ | [Theorem 14](composition-positive.tex), [all dyadic pointwise budgets](composition-lp.tex) |

The upper bounds hold in every such filtration. Matching lower bounds hold already on an interval and on symmetric Boolean cubes. In the first two rows the same inner example for each profile and degree works for all moduli with outer functions $\omega(|x|)$ and $\omega(\arccos x)$ respectively. In the third row the cusp is centered at the value of the example at zero.

For inner errors at most $m^{-s}$, $m\ge1$, and a degree-n outer polynomial bounded by one on $[-1,1]$, the worst degree needed for error $1/3$ has the following orders.

| Range of f | Below critical s | Critical s | Above |
| --- | --- | --- | --- |
| $[-1/2,1/2]$ | $n^{1/s}$ for $s<1$ | $n\log(n+1)$ for $s=1$ | $n$ |
| $[-1,1]$ | $n^{2/s}$ for $s<2$ | $n\sqrt{\log(n+1)}$ for $s=2$ | $n$ |

Theorem 2 and Corollary 11 in the [paper](paper.pdf) determine all orders for an outer function of approximation order t. [Proposition 6](univariate-fixed.tex) gives one pair per regime attaining the rate at every degree.

## Functional calculus

For a unital multiplicative filtration of a complex C*-algebra closed under adjoints, $E_k$ uses operator norm. Write $\Omega_{g,\mathfrak A}(t)$ for the supremum of $\|g(S)-g(T)\|$ over selfadjoint elements in that algebra within distance t. [Theorem 7](operator.tex) bounds the error of $g(A)$ by an absolute constant times this modulus at $W_m(A)=\sum_{k<m}E_k(A)/m$. The [converse in any nonscalar algebra](intrinsic.tex) loses a factor of at most six when varying the filtration. For ordinary bandwidth on finite matrices, any single bandwidth m already detects the universal operator modulus. Thus an inequality $E_m(g(A))\le C_g W_m(A)$ for all finite selfadjoint matrices characterizes operator Lipschitz functions.

[Theorem 13](commutator.tex) keeps the modulus of the given algebra and uses an improved scale. Represent the filtration on a Hilbert space with levels 0 through m+1 so that elements of $V_k$ have block bandwidth k. Divide the largest norm of the commutator of A with the level number operator by m. This scale can improve on the mean error by a logarithmic factor. A second commutator plays a corresponding role at the endpoints. [Proposition 16](composition-positive.tex) applies these estimates to noncommuting positive inputs.

## Verification and limits

Classical Jackson and inverse estimates imply the scalar upper bound on an interval. Ordinary bandwidth admits a direct unitary orbit proof with the universal modulus. The contributions under evaluation concern arbitrary filtrations, matching lower bounds, the algebra-specific modulus, improved scales and converses. See [bibliography and comparison](prior.tex), [comparison with primary literature](reviews/functional-prior.md), [operator review](reviews/operator-review.md), [composition review](reviews/composition-review.md), [commutators](reviews/commutator-audit.md) and [positive inputs](reviews/positive-audit.md). Originality is provisional and these are internal reviews.

Run `latexmk -pdf -halt-on-error paper.tex` and `python3 -B verify.py | diff -u checks.txt -`. The [transcript](checks.txt) covers 11,430 nonzero finite profiles, full Walsh spectra in four examples and noncommuting block tests at four widths. [Lean](formal/README.md) checks a dimension-free parity obstruction, including tests against arbitrary sums of functions each missing a bit. The analytic estimates and construction of the examples are paper proofs.
