# Sharp operator moduli of continuity from separated binary spectra

**28 December 2026** · [Harmonic extension and Cauchy representations](Harmonic/README.md). Proposed negative answers to [Aleksandrov–Peller §3.8](https://arxiv.org/pdf/1611.01593v1#page=70) and [§3.9](https://arxiv.org/pdf/1611.01593v1#page=72). A real operator Lipschitz function on the circle can have a continuously differentiable harmonic extension that fails operator Lipschitzness on a radius. The paper gives sharp perturbation rates in every Schatten norm, an analytic obstruction to the measure representation on the circle and line, and three strict separations after closure. [Manuscript](Harmonic/paper.pdf) · [Review reports](Harmonic/reviews/README.md) · [Eleven supporting Lean results](Harmonic/formal/README.md) · [Handoff](Harmonic/HANDOFF.md)

**28 December 2026** · [Operator and trace class Lipschitz functions on the plane](Entropy/Plane/README.md). Proposed answers to [Aleksandrov–Peller §4](https://arxiv.org/pdf/2402.09843v1#page=7). One compactly supported real $C^1$ function is uniformly Lipschitz in every Schatten norm $1\le p\le2$ but fails the operator norm estimate on every disk about zero. Includes the sharp reverse inclusion, an exact two-symbol characterization, finite tests in Gohberg–Krein ideals and a local criterion for compact normals. [Manuscript](Entropy/Plane/paper.pdf) · [Internal reviews](Entropy/Plane/reviews/README.md) · [Fifteen supporting Lean results](Entropy/Plane/formal/README.md) · [Handoff](Entropy/Plane/HANDOFF.md)

[Sharp operator perturbation bounds on every compact Euclidean spectrum](Entropy/Plane/README.md). One Lipschitz function works at every scale and rank budget $N\ge2$ on every prescribed commuting selfadjoint tuple with that spectrum. The proposed sharp order is $h(1+\log\min\{N,P(E,h)\})$ in each fixed dimension. Includes ordinary perturbations of normal operators and sharp Schatten commutator ratios for $p\ge2$.

**28 December 2026** · [Quantum information and disturbance](Quantum/README.md) · [Sharp scalar compressions for three Hermitian matrices](Quantum/Variance/README.md) · [Research handoff](Quantum/HANDOFF.md)

**27 December 2026 · proposed solutions for specialist evaluation**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Internal reviews](reviews) · [Formal verification and limits](formal/README.md) · [Run the exact checks](verify.py) · [Research handoff](HANDOFF.md)

## Companion papers

* [Sharp entropy on every compact real spectrum](Entropy/README.md) gives a single increasing bi-Lipschitz function for each compact set. The paper also examines Farforovskaya’s 1994 signed block conjecture and gives an exact corrected formula. [PDF](Entropy/paper.pdf)

* [Higher differences at specified dimension and scale](Joint/README.md) gives a sharp two-parameter formula in every order. In an intermediate range it improves both separate estimates by an unbounded factor. [PDF](Joint/paper.pdf)
* [Planar Cauchy commutators](Trace/README.md) gives a single rank-one test for holomorphicity, sharp rearrangement bounds, the singular-value asymptotic and a torus extension. [PDF](Trace/paper.pdf)
* [Differential constraints and the weak trace ideal](Trace/Constraints/README.md) proposes a general explanation for the two distinct logarithmic exponents in the planar theorem. A third case has an estimate by total variation without any logarithmic factor. [PDF](Trace/Constraints/paper.pdf)

## What the problem means

A Lipschitz rule moves two numbers apart by at most a fixed multiple of their original distance. For a symmetric matrix one can apply the rule to each eigenvalue and keep the eigenvectors. Two nearby matrices can have different eigenvectors. How much larger can the change become?

For matrices of size $N$ at distance at most $h$ in operator norm, with spectra in $[-1,1]$, the answer for scalar Lipschitz constant one is, up to absolute factors,

$$h\big(1+\log\min(N,1/h)\big),\qquad 0<h\le1.$$

The proposed proof gives **one real function** witnessing this for all sizes and distances. This matters even in arbitrarily large dimension. Aleksandrov and Peller obtained the logarithm as an upper bound and a square root of the logarithm as a lower bound at prescribed distance. They asked in [§9 of their 2011 paper](https://arxiv.org/abs/1104.3553v1) whether one could lower the logarithmic power. Their sharp result for the dependence on dimension alone permits perturbations much smaller than those required here.

## A short way into the proof

Read [the binary test](tree.tex) first. Use numbers with base 32 digits zero or one. At those numbers take half their value after changing the signs of the even digits. Extend linearly in each gap, joining to zero at $1/2$. Two numbers first differing at digit $j$ have separation comparable to $32^{-j}$. The slope between the two numbers has a sign determined by the parity of $j$.

Successive averages on the binary tree have orthogonal increments. Their alternating sum has norm one. In each row its entries split into groups indexed by the first differing digit. Each group has total absolute weight at least one half. Multiplying the entries by the corresponding slopes aligns the signs and the constant vector sees the sum of all levels. A skew-adjoint matrix then turns this test into two matrices related by a rotation. Because separation decays only exponentially in depth, order $\log(1/h)$ levels still work at distance $h$. A lower estimate based only on selected Fourier coefficients of a bounded derivative is limited by the square sum of those coefficients.

## Results and comparisons

Write $\Omega_{f,I,N}(h)$ for the supremum of $\|f(S)-f(T)\|$ for selfadjoint $N$ by $N$ matrices with spectra in $I$ and $\|S-T\|\le h$. Dropping subscripts removes restrictions. A modulus $\omega$ is nondecreasing, subadditive and continuous at zero with $\omega(0)=0$.

* **Theorems 1 and 2.** For $\omega$ constant beyond one the sharp joint order is
  $$\omega(h)+h\int_h^{\min(1,Nh)}\omega(t)\frac{dt}{t^2}.$$
  One real function supported in $[-1/2,1/2]$ with scalar modulus at most $\omega$ realizes this order on $[-1,1]$. For arbitrary $\omega$ on the line, one smooth real function realizes $\omega_*(h)=h\int_h^\infty\omega(t)t^{-2}\,dt$ at every positive scale, allowing infinity. Its tests can move to infinity. Thus $\omega_*=O(\omega)$ is necessary and sufficient for every member of the scalar class to preserve the modulus up to a function-dependent factor. See [the upper estimates in §§7 and 11](https://arxiv.org/abs/0907.3049v2), [the construction](higher.tex) and [the dimension and global arguments](first.tex).
* **Theorem 5 and Corollary 6.** Under the order-$p$ hypotheses of [the theorem](higher.tex), the integral $h^p\int_h^\infty\omega(t)t^{-p-1}\,dt$ gives the sharp order for $p$th operator differences. Constants here may depend on $p$. For scalar Hölder exponent $\alpha$ the first-order constant grows as $(1-\alpha)^{-1}$.
* **Theorem 7 and Corollary 8.** If $f$ is zero on the negative ray and nonnegative concave on the positive ray, the exact order is $h\sup_{x\ge h}(f(x)/x)\log(2+\log(x/h))$. In particular the $x/\log\log x$ tail asked about after Theorem 8.12 of the [2011 paper](https://arxiv.org/abs/1104.3553v1) has finite operator modulus for any continuous interpolation on the remaining compact interval. [Proof](concave.tex) · [Two-ray criterion and linear interval extension](gluing.tex).
* **Theorems 11 and 14.** For unitaries, analytic functions continuous on the closed disk already attain the joint order in Theorem 1. Requiring a continuous derivative bounded by one with modulus at most $\eta$ gives sharp order $h(1+\int_{\max(h,1/N)}^1\min(1,\eta(t))\,dt/t)$. In particular the Dini condition is necessary and sufficient for every function in that class to be operator Lipschitz. [Interpolation](analytic.tex) · [Continuous derivatives and prescribed lower rates](dini.tex).
* **Theorem 16 and Corollary 17.** For normal $S,T$ and a contraction $X$, control of $\|SX-XT\|\le h$ alone gives $\|f(S)X-Xf(T)\|\le C\omega_*(h)$. The proof addresses the questions following (1.7) and (1.8) in [the 2012 paper](https://arxiv.org/abs/1108.4637). The difference from earlier estimates controlling both the original and the adjoint perturbations is discussed in [Nazarov and Peller §8](https://arxiv.org/abs/1308.5147v1). [Two proofs and domain issues](normal.tex).

* **Theorem 18 and Corollary 19.** A single trace-norm bound on $SX-XT$ of size h gives $s_j(f(S)X-Xf(T))\le C\omega(h/j)$ by the established Caspers–Sukochev–Zanin weak theorem and Lipschitz approximation. The resulting estimates in every Schatten–Lorentz space of first index above one are sharp for each given modulus. One symbol works for all exponents and perturbation sizes, with one rank-one perturbation for each h. This is sharpness of the quasi-norms. We do not claim the same perturbation attains the pointwise bound at all j. [Proof](ap-lorentz.tex) · [Audit](reviews/ap-endpoint-audit.md)

## Verification and uncertainties

The statements above are mathematical arguments under review. The [formal proof](formal/README.md) establishes the full Lipschitz lower bound in real coordinates with constant $1/4096$, in every dimension and at every scale in Theorem 1. The interpretation by spectral calculus and the upper bounds are on paper. The [exact calculations](checks.txt) test weighted row estimates through depth seven and mixed difference identities through order six. They do not justify passage to all depths or orders. The manuscript gives proofs for those passages. [Source comparison](scope.tex) · [Priority search](reviews/ap-priority-cmb.md) · [Analytic and normal operator audit](reviews/ap-analytic-cmb.md) · [Second normal operator audit](reviews/ap-normal-audit.md).

The reports are independent internal agent checks. No outside review or priority certification has occurred. Coverage of older non-English publications and later work under alternative terminology is incomplete. We make no priority claim for the interval extension. Sharp numerical constants remain separate questions. The higher-order size dependence is treated in the higher differences manuscript.

Run from this directory with LaTeX, Python 3 and SymPy installed.

```sh
set -o pipefail
latexmk -pdf -halt-on-error -outdir=/tmp/operator-moduli paper.tex
python3 -B verify.py | diff -u checks.txt -
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
```
