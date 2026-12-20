# Sharp costs for a weighted step

**Proposed mathematical result.** Approximate the probability of switching on at $x=0$ by a passive rational two-port. Count the distinct resonances by $k$ and total order by determinant degree $d$. On $[-1,1]$ measure the error by

$$
      \int_{-1}^1 |x|^{\nu-1}\big|w(x)-\mathbf1_{x>0}\big|\,dx
                  \le\varepsilon,\qquad \nu>0 .
$$

For the minimum order, [one expression](fixed.md) has relative error tending to zero uniformly over **every** integer budget $k\ge1$. It unifies a fixed number of locations, sparse growth and the crossover to unrestricted order.

[One-page overview](brief.pdf) · [Paper](paper.pdf) · [Fixed counts](fixed.md) · [Bessel constant](bessel.md) · [Unique profile](unique.md) · [Multiple jumps](weighted.md) · [Sparse allocation](allocation.md) · [Large budgets](regimes.md)

## A single transition

Set $L=\log(1/\varepsilon)$. For a gate observed on $[-1,1]$, [the sharp fixed-count derivation](fixed.md) gives
$$
 d_k\sim kL\left(\frac{\varepsilon^{-1/\nu}}{L}
            \frac{b_\nu}{2\cdot16^{k-1}}
            \left(\frac{(k-1)!}{k^{k-1}}\right)^2\right)^{1/(2k)}.
$$
The [Bessel formula](bessel.md) determines $b_\nu$ for each exponent, with $b_2=\pi/\sqrt{12}$. On $[-a,b]$ the equivalent for this same power weight is multiplied by $(2ab/(a+b))^{1/(2k)}$.

With a fixed $k$ and linear weight $\nu=2$ the proposal gives

$$
 d_k\sim k\,c_k L^{1-1/(2k)}\varepsilon^{-1/(4k)} .
$$

| Distinct locations | $c_k$ | Exponent of inverse error | Exponent of $L$ |
|---:|---:|---:|---:|
| 1 | 0.673386844 | 1/4 | 1/2 |
| 2 | 0.290126447 | 1/8 | 3/4 |
| 3 | 0.210690058 | 1/12 | 5/6 |

The sharp result forces equal leading multiplicities, centers approaching the jump faster than the widths, and distinct width scales. The proof maps the two physical endpoints onto a pair of reciprocal pole lists. A complex contour test between each successive pair of scales supplies the constants, including the cost of the unobserved change back to the original probability. For arbitrary weight exponents a positive Bessel quadrature evaluates the remaining bandlimited constant. All designs attaining the fixed-count equivalent converge after rescaling to the same profile. This forces a minimum peak delay, with a gap still open between the upper and lower constants.

## Multiple transitions

A separate proposed result handles finitely many jumps with different local exponents when $k$ grows. One pole may serve every jump. A finite allocation rule handles integer effects even at the square-root threshold. A jump at infinity can be charged separately when the observation weight decays algebraically. Read [the assumptions](weighted.md) and the additional [sparse tail condition](allocation.md) before applying the formula.

These are limiting laws for integrated probability error, with simultaneous upper bounds on peak proper delay. They provide no finite fabrication tolerances or thermodynamic performance guarantee. The compact observation interval matters. A single pure power weight on the whole line would assign infinite error because a bounded rational probability has equal limits at the two infinities.

## Reproduction

Use Python 3 with assertions enabled, NumPy, SciPy, SymPy and mpmath. Pandoc and pdfLaTeX with TikZ rebuild the documents.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B weighted_check.py
python3 -B allocate.py
python3 -B fixed_check.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

Compare the [rational checks](weighted_check.txt), [allocation examples](allocate.txt) and [fixed-count diagnostics](fixed_check.txt). The first starts with exact polynomial identities. The other diagnostics use floating point and last digits may vary. The proofs require no numerical thresholds from the programs.

AI-assisted research drafts for independent review. The single-step result uses classical bandlimited approximation and Bessel identities. No priority claim is made.
