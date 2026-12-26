# How far can one bond delay the first Lee–Yang zero?

Research checkpoint · 26 December 2026 · Proposed proof and sharpness examples

[Paper](delay.pdf) · [Editable LaTeX](delay.tex) · [The five-spin reversal](../asymmetry.md) · [Project](../README.md) · [Exact checks](checks.txt)

A field assigns a phase to every spin configuration. The first
positive zero is the first time those contributions cancel. Adding
one ferromagnetic bond can make this happen **up to about 41.4%
later**, in the sense of a supremum, for positive Lee–Yang weights.
The delay is impossible in the ordinary ferromagnetic pair model.
If the number of new bonds can grow, the factor is unbounded even
when every bond has the same fixed strength.

## Statement

Let $N$ be a strictly positive function of finitely many spins
$\sigma_i\in\{-1,1\}$, invariant under simultaneous sign reversal.
Assume its activity polynomial
$\sum_\sigma N(\sigma)\prod_{i:\sigma_i=+1}z_i$ is nonvanishing
when every $|z_i|<1$. Fix distinct sites $i,j$ and a real nonnegative
nonzero direction $y$. Write $T_N$ for the least positive real
$t$ with $\sum_\sigma N(\sigma)e^{it\langle y,\sigma\rangle}=0$.
For coupling $J>0$ put $h=\tanh J$, $N_h=N(1+h\sigma_i\sigma_j)$,
$c=\mathbb E_N[\sigma_i\sigma_j]$, $T=T_N$ and $T_h=T_{N_h}$.

$$
 \frac{T_h}{T}\le\sqrt{1+hc}<\sqrt2 .
$$

The first inequality is strict for $c>0$. For every fixed $0<h,c<1$
the least possible universal upper bound is exactly $\sqrt{1+hc}$,
even in uniform fields. The construction combines two distinguished
spins with $2k^3+1$ exchangeable spins. Setting $c=h=1-1/k$
approaches the overall supremum $\sqrt2$.

The [criterion](../asymmetry.md) decides which pairs cause a delay.
In the delay case $T_h^2/T^2$ is nondecreasing and concave in $h$.
It can become constant. In §6 an independent triangle takes over
from a five-spin factor at exactly $h=34/169$.

For nonnegative integer directions and $T<\pi/2$ we also have
$\tan T_h\le\sqrt{1+hc}\tan T$. The paper characterizes equality
for $c>0$ and gives a four-spin example attaining it. With every
coordinate positive the inequality is strict for $c>0$.

## Why there is a sharp bound

Insert a product of $2d$ spins whose expectation is positive.
The count of positive zeros up to a given time changes by at most
$d$, counting multiplicities. This is sharp for $d$ independent
pairs. To see the bound, shift all the inserted angles together
through a quarter turn. After regularization, every zero moves
left. The number escaping through the origin is controlled by a
polynomial of degree $d$. A second quarter turn returns to the
original sum. Taking the regularization to zero gives both directions.

For one pair, remove the first ordinary zero and compare every
remaining factor in the two Hadamard products. No factor can
increase the estimate. Keeping just one factor with a strict
inequality proves nonattainment of the angular bound. The equality
case for the tangent bound uses finite polynomials instead.

For several bonds the comparison factors telescope. If
$B=\prod_e(1+h_e\sigma_i\sigma_j)$ with $e=ij$ and $0<h_e<1$, then
$$
 T_{NB}\le T_N\sqrt{\mathbb E_N B}.
$$
For each fixed forest the bound can be approached by a family of
positive weights. Taking larger stars gives unbounded delay. The
signed insertion $N\sigma_i\sigma_j$ by itself can already have
unbounded delay at fixed $c>0$. It is a different operation from
multiplication by a positive bond.

## Checks

Independent internal review checked the product argument, the sharp
family, the forest limit and concavity. The proof includes the
reviewer's top-frequency argument and four-spin equality example.

* [Grouped spin sums](verify_delay.py) recover all polynomial
  coefficients up to 253 spins using the Krawtchouk recurrence.
  Three forest tests check the normalization and a field evaluation.
* [Direct enumeration](verify_rank.py) and rational root isolation
  check 198 zero-count comparisons, the tangent equality and the
  exact double root at the transition to the constant interval.
* [Rational enclosures](verify_limits.py) use the proved quadratic
  formulas, integer square roots and alternating arctangent series.
  These are checks of the formulas at large parameters. They do
  not enumerate the individual states of those systems.

| $k$ | Bond ratio for $h=c=1-1/k$ | Signed insertion ratio for $c=1/2$ |
|---:|---:|---:|
| 10 | [1.254427, 1.254428] | [1.805024, 1.805025] |
| 100 | [1.393716, 1.393717] | [5.441657, 5.441658] |
| 1,000 | [1.412099, 1.412100] | [17.123515, 17.123516] |
| 10,000 | [1.414001, 1.414002] | [54.122580, 54.122581] |

[Delay.lean](Delay.lean) proves a finite product inequality and the
endpoint estimate from explicit order laws and paired-root inequalities.
The zero counts, factorization, sharpness and limits are analytic
proofs outside Lean. Use Python 3.12, SymPy 1.14.0, Lean 4.19.0
and TeX Live.

```sh
sha256sum -c SHA256SUMS
bash verify.sh
pdflatex delay.tex
pdflatex delay.tex
```

## Sources, priority and next question

The quantitative question arose from testing the extension in the
[companion manuscript](../zeros.pdf). We have no source proposing the
false generalization as a conjecture. [Camia, Jiang and Newman](https://arxiv.org/abs/2207.12247)
and their [erratum](https://arxiv.org/abs/2611.09151) treat the ordinary
ferromagnetic setting. See also [Hou, Jiang and Newman](https://arxiv.org/abs/2208.00917)
on motion and [Ruelle](https://arxiv.org/abs/0811.1327) on products.
The covering questions of [Watanabe](https://arxiv.org/abs/2612.02542v1)
remain separate.

We checked arXiv, OpenAlex and DataCite for first zeros, monotonicity,
interlacing, spin insertion, bond changes and motion of zeros.
Important adjacent results include [Nishimori and Griffiths](https://doi.org/10.1063/1.525638)
on associated spin sums, [Ma and Wu](https://doi.org/10.5281/zenodo.25336092)
on the response to changing a bond and [Cao and Xiao](https://doi.org/10.5281/zenodo.25458369)
on linear combinations of ordered zeros. Only abstracts were
available for these last three sources. Some requests were rate
limited. The extent of overlap is uncertain, especially for the
rank comparison. We make no priority claim.

**Next question.** For fixed $h$ and a fixed number of added bonds,
which interaction pattern gives the largest possible ratio? The star
construction grows at least on the scale of the square root of the
number of bonds, while iteration alone gives an exponential upper
bound. Cycles also change the normalization used in §5.
