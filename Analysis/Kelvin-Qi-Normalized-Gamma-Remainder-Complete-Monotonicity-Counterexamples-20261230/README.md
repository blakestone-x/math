# Counterexamples to Qi's normalized gamma-remainder complete monotonicity conjecture

**Result:** Conjecture 12.1 of [Feng Qi, arXiv:2612.47060v1](https://arxiv.org/abs/2612.47060) is false.

Write $s=2m+2$ and $a=s+k$ in Qi's notation. For **every $m\ge19$** and every integer $k\ge1$ satisfying

$$a\ge(4000\cdot3^s)^2,$$

the negative logarithm $-\log T_{k,m}$ fails to be completely monotone. The limiting profile $-\log h_m(2\pi/x)$ also fails for every $m\ge19$, contrary to the source's numerical suggestion in Remark 12.5.

The proof explicitly constructs a continuous signed inverse Laplace density negative at $8\pi$. The third mode dominates the tail and higher convolution terms, and quantitative gamma perturbation bounds preserve negativity at finite $k$. All inequalities are analytic and exact. The threshold is coarse, not the smallest counterexample.

**Verification:** two independent internal analytic audits passed. No external referee acceptance or Lean certification. The source's gamma-mixture identity, single-mode result and known positive low-order cases are credited and unaffected. This does not address the separate Conjecture 11.8 or its statements in the variable $x^{-2}$.

See `manuscript.tex` for the proof and `VERIFICATION.md` for audit details.

[Compiled manuscript](manuscript.pdf).
