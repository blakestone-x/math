# The optimal distribution of resonances

**Proposed sharp law.** Let $L=\log(1/\varepsilon)$ at allowed absolute power loss $\varepsilon$. If the distinct pole budget $k$ grows like $\lambda L$, $\lambda>0$, the minimum determinant degree of a rational inner four-port satisfies

$$
                 d_k\sim C(\lambda)L^2 .
$$

The curve $C$ is strictly convex and decreasing. The proof also determines how all asymptotically optimal designs allocate their resonances. Each of twelve transitions receives one twelfth of the locations and of the order to leading accuracy. Their density as a function of log distance is forced, even if all states and phases can vary.

[One-page explanation](brief.pdf) · [Paper](paper.pdf) · [Design curve](endpoints.txt) · [Rational enclosures](bracket.txt)

Use the [global directional optimum](../2026-12-19-directional-maximum/README.md) at temperatures 2 and 1, one mode per terminal, two separately equilibrating Fermi probes, $k_B=h=1$, heat $1.520925068455\ldots$ exactly or as a cap and ideal power $0.37428424456118\ldots$. Count determinant poles with multiplicity for degree, and once per distinct center and width for $k$. The proposed upper construction realizes exact heat and both particle and energy balances. It also has the best peak delay order $O(\varepsilon^{-1/2})$.

| Distinct locations divided by $L$ | Lower bound on limiting degree divided by $L^2$ | Upper bound |
|---:|---:|---:|
| 1 | 2.235760718 | 2.235761341 |
| 2 | 0.995192357 | 0.995192458 |
| 6 | 0.696215388 | 0.696215406 |

All finite positive ratios here cost more than $6/\pi^2$. With unrestricted locations the leading coefficient is $3/\pi^2$. These are asymptotic statements. The table does not certify the order needed at a particular tolerance.

## The mathematical connection

[The circle theorem](lattice.md) is independent of transport. For the periodization of $f(x)=\log\coth(|x|/2)$, maximize the minimum potential from a fixed number of sites sharing a fixed positive total mass. Equal weights and equal spacing give the unique optimum up to rotation and labels. [Hardin, Kendall and Saff, Theorem 1](https://arxiv.org/abs/1208.5261) covers the equal-weight setting for a wider class of kernels. Varying the masses is essential here because the filter designer can choose multiplicities. A conformal map and an energy comparison establish the weighted result for this particular kernel.

* [The main proof](transition.md) turns the [derivative bound](../2026-12-19-repeated-poles/semicircle.md) into local circle problems and solves the resulting allocation across scales.
* [Constructing the filter](periodic.md) converts continuous weights into even integer multiplicities, realizes each step by spectral factorization and restores all five moments.
* [Evaluating the curve](endpoints.md) includes a one-dimensional formula, a derivative identity and higher-order expansions in both limits of $\lambda$.
* [The sparser case](sparse.md) proves $d_k\sim k L \exp(3L/k)/(4e)$ when $\sqrt L\ll k\ll L$. The proof addresses a moving budget directly.
* [Independent checks](arithmetic.md) give the three rational enclosures above and numerical tests of the circle theorem. The [larger budget law](../2026-12-19-repeated-poles/README.md) applies for $k/L\to\infty$.

## Replay

Python 3.11 or later with assertions enabled and the standard library suffices for the checks. Use Pandoc and pdfLaTeX with TikZ to rebuild the documents.

~~~sh
python3 -B circle.py
python3 -B endpoints.py
python3 -B bracket.py
python3 -B paper.py
pdflatex brief.tex
~~~

The [circle diagnostics](circle.txt) test 201 elliptic periods and 1,980 weighted configurations with equal-lattice controls. The [floating evaluations](endpoints.txt) check two quadrature orders. The [integer verification](bracket.txt) uses proposals from that floating calculation, with separate proofs of both bounds. The analytic proofs require no fitted constants. Audit the capacity comparison for stars of unequal angles, the removal of exceptional radii and the budget near the narrowest pole. The next problem is the sharp transition when $k$ is comparable to $\sqrt L$.

AI-assisted research for independent review. No claim of priority or bench validation.
