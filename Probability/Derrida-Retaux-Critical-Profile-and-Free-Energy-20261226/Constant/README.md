# When the critical oscillation disappears in a discrete Derrida–Retaux model

**Research draft, 26 December 2026.** [Paper](paper.pdf) · [Source](paper.tex) · [Companion on oscillations](../Multiplier/README.md) · [Research handoff](../HANDOFF.md)

**Extension with all moments finite.** [Theorem 4 and its two proofs](#a-single-law-with-every-positive-moment-finite) give one law with all moments finite. [A second paper](../Control/README.md) constructs a law with exactly the same moments and a different leading oscillation.

## What changes at the transition?

A group pools its resources, pays a random cost and passes on the surplus. Each group has an independent geometric number of children. Just above the activation threshold the limiting share retained is exponentially small. An error of one generation in the predicted delay gives an error by a factor of the mean number of children. Even a much smaller error can change the answer to the question of whether the share divided by the leading exponential has a limit.

The companion draft proposes that **every finitely supported cost law produces infinitely many harmonics** at an interior transition, even with geometric offspring of mean two. Here we construct strictly positive costs for which **the quotient has a strictly positive limit**, for any prescribed geometric offspring mean. These examples can have any specified power-law exponent. The result concerns the factor multiplying the leading exponential. It leaves open the behavior of higher corrections in these examples.

## Statement

Let $D$ be geometric on the positive integers with mean $m>1$. With independent terms, set

$$X_{j+1}=\left(\sum_{i=1}^{D}X_{j,i}-Z\right)_+,\qquad F(p)=\lim_{j\to\infty}m^{-j}\mathbb E X_j.$$

Here $X_{j,i}$ have law $X_j$, and $X_0$ is active with probability $p$, otherwise zero. Its conditional positive law is exponential ($d=0$) or geometric on $d,2d,\ldots$ ($d>0$) with mean $s_0$. Set $p_c=\sup\{p:F(p)=0\}$.

For every $m>1,d\ge0,q>0$ there is a single choice of the cost law for these parameters with $\Pr(Z>z)\sim c z^{-q}$ for $c>0$, assigning positive mass to every positive multiple of $d$ or having a strictly positive density for $d=0$. For every $s_0$ giving an interior transition we obtain

$$F(p)=A_0\, m^{-C/\sqrt{p-p_c}}\left(1+O(\sqrt{p-p_c})\right),\qquad A_0,C>0.$$

An open interval of such input means exists. The law stays fixed as $p$ varies. In particular one may require any finite list of finite moments by choosing $q$ above the largest order. This particular construction has an infinite moment of order $q$. The deterministic binary tree is a different problem.

## What makes the construction work?

1. [Invariant graph](embedding.tex). The state consists of the conditional positive mean $s$ and ordinary mean $u$. Choose a flow with speed $W$ vanishing quadratically at $\sigma$, asymptotic to $s\log m$ with a power saving at infinity. Let $H$ be displacement under its unit step $T$. Force the graph $(m-1)u=H(s)$ by choosing the update factor $\omega(T(s))=H(T(s))/H(s)$. The time along the outgoing graph is now both a generation count and a logarithm of the escaping energy up to an additive constant. For nearby inputs the normalized transverse displacement $((m-1)u-H)W/H$ changes by only second order over the entire slow passage. This yields the stated relative error and the constants in the theorem.
2. [Coefficient estimates](coefficients.tex) and [positive comparison](bulk.tex). An arbitrary choice of $W$ need not yield a probability transform. Average its derivative over many dyadic scales and a Pareto tail. For each coefficient separately freeze the speed in logarithmic coordinates at a scale adapted to that coefficient. Positive geometric coefficients dominate a contour estimate of the nonlinear error.
3. [Eliminating zero cost](pole.tex). A small pole of the coordinate map at the endpoint reached by the backward flow produces an exact zero of the generating function at zero. Factor this zero before comparing coefficients.
4. [Lighter tails](all-moments.tex). For $q\ge2$ the crude error estimate can dominate the target coefficients. At infinity, pure inverse powers drop out of the coefficient contour. Logarithms do not. A triangular correction cancels the unwanted logarithmic terms, leaving the prescribed tail. For $0<q<1$ a different construction using fractional powers is in the [alternative proof](alternate/paper.pdf) with [source](alternate/paper.tex).

## What was already known?

* [Alsmeyer, Hu and Mallein](https://arxiv.org/abs/2502.02991v2), Theorems 1.3, 2.6 and 2.12, give leading logarithmic asymptotics for geometric trees. [Li and Zhang](https://arxiv.org/abs/2411.13068v3) study the critical recursion. A term of order one in the logarithm of the energy matters here.
* [Hu, Mallein and Pain](https://arxiv.org/abs/1811.08749v2), Theorem 1.10(i), obtain a constant amplitude in continuous time. Related discrete hierarchical oscillations occur in [Costin and Giacomin](https://arxiv.org/abs/1206.1468) and [Derrida and Giacomin](https://arxiv.org/abs/1303.5971).
* The embedding idea has a long history. See Karlin and McGregor (1968) and the comparison of linearizations in [Kutsenko](https://arxiv.org/abs/2206.13647v2), equations (9)–(12). Here the graph has a neutral fixed point, and a quotient of successive displacements must be a probability transform. The geometric offspring generating function is the same for the examples with and without an oscillation.

These comparisons are provisional. No claim of priority or external validation is made.

## Reproduce the argument

The existence theorem is analytic. Run `latexmk -pdf -halt-on-error paper.tex` here and separately in [alternate](alternate). The [explicit second example](constant.tex) at $m=(16/49)e^{15/7}$ and $d=1$ uses finite interval calculations. Run `bash verify.sh` with Python 3.12.14, python-flint 0.9.0 and FLINT 3.6.0. The script compares the full output to the saved transcripts. Different versions may print enclosures differently.

* [Series calculation](check-constant-finite.py), [justification](constant-finite.tex) and [output](check-constant-finite.txt). The first 2048 coefficients at 384 bits have at least 219 relative bits. Three further runs change the precision or length.
* [Contour calculation](slit.py) and [output](slit.txt). At 80 bits, 662 outer and 242 lip pieces give the estimates used for every index from 1024 on. The manuscript proves the analytic reduction. The calculations use ball arithmetic and trust the implementation.
* Internal reviews cover the [invariant graph and alternative construction](constant-embedding-review.md), [alternative and integrated constructions](constant-all-review.md) and [higher powers](constant-high-review.md). Earlier filenames and proposed changes in these reports refer to drafts. The final higher-power proof uses the residual argument in the last report. These reviews are research-team checks. The paper has no end-to-end Lean verification.

## A single law with every positive moment finite

Theorem 4 in the [expanded manuscript](paper.pdf) goes beyond the power-law family. For any fixed $m,d$ it constructs one cost law with constant amplitude at every interior transition, all positive moments finite and no positive exponential moment. The integer count used to generate the cost can dominate a positive multiple of **any prescribed sequence** $b_n>0$ with $n^A b_n\to0$ for every $A>0$. The cost is $d$ times the count for lattice inputs and a sum of that many independent exponentials for exponential inputs. This lower bound permits changes preserving every nonnegative integer moment in the [paper on identical moments and different amplitudes](../Control/README.md).

There are two proofs of the all-moment step. They share the embedding argument, coefficient estimates and the initial construction.

* [Change of space coordinate](smooth-tail.tex) keeps the vector field fixed. Start with exponent two. At each new scale $N$ change the mixing density beyond $N$ to gain one more power, while imposing finitely many cancellations. A second correction removes the next polynomial in the logarithm of the variable. The positive coefficient of degree $n$ at stage $k$ has size comparable to $n^{-k-1}\min(1,N/n)$ for all sufficiently large $n$, with constants independent of the new cutoff $N$. This uniformity makes it possible to keep all signs and the prescribed lower bound in the limit. See the [analytic audit](smooth-review.md) and [probability audit](smooth-prob-review.md).
* [Change of vector field](primitive/paper.pdf) starts at a nonintegral exponent between one and two. By making corrections directly in the primitive of the field derivative, one can remove the logarithms successively, leaving earlier orders unchanged. Increasing the exponent by less than one at a time controls the effect on every coefficient. See the [source](primitive/allfinite.tex) and [independent review](allfinite-review.md). Build from the primitive subdirectory with the same command as above.

The reviewers of the earlier finite-exponent proof were assessing a different quantifier. Their reports describe what was established at that stage. Neither new proof covers costs with a positive exponential moment.
