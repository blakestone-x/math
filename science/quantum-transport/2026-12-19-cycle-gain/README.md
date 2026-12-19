# When directional routing first helps

**Proposed sharp asymptotics and uniqueness.** With one mode at each of two leads and two floating probes, the first additional power from directional scattering is proportional to $q^{15/8}$ at small heat $q$. The coefficient is strictly positive for every fixed $T_H>T_C>0$. The same formula holds for heat equality and a cap. This gain vanishes even as a fraction of power.

[One-page explanation](brief.pdf) · [Paper](paper.pdf) · [Leading law and common first loss](../2026-12-19-directional-law/README.md) · [Comparison at finite heat](../2026-12-19-directional-maximum/README.md)

At efficiency at least $(1-\delta)$ times Carnot, the optimal powers satisfy

$$
\frac{P_s(\delta)}{K_*\delta^2}=
3-\mathcal C\sqrt\delta+
4s\left(\frac{\mathcal C}{12}\right)^{3/2}\delta^{3/4}
+O(\delta).
$$

Here $s=0$ for reciprocal and $s=1$ for directional, $\mathcal C=8.91686369318\ldots$ and the coefficient of the gain is $2.56216039712\ldots$. The [scale and previous correction](../2026-12-19-second-order/second-order.md) come from the six-swap solution of Blake Stone's switch question. Power and temperature use $h_{\rm Planck}=k_B=1$. The full-line scattering matrix is measurable and unitary. The bias and positive-temperature probe states are free, with zero net particle and energy currents separately at each probe. The power excludes the cost of creating directionality.

## Results and checks

* [A single intervention](small.md) already gives a strict improvement at sufficiently small heat. Keep the reciprocal optimal states fixed, introduce one directed cycle in an arbitrarily short interval, and move five other boundaries.
* [The sharp increment](third.md) requires both contacts between consecutive productive bands. A reciprocal switch loses a quadratic amount when two preferred bands overlap. A directed cycle reduces this to cubic order. Optimizing the overlap determines the exponent and coefficient.
* [How much directionality](cycle-cost.md) uses the integrated maximum difference between forward and reverse probabilities. With fraction $r$ of the asymptotically required amount, $0\le r\le1$, the retained fraction of the first gain is $(3r-r^3)/2$. Half the budget buys $11/16$ of this term. The measure ignores phases and carries no assumption on energy cost.
* [Selecting the optimum](branch.md) proves uniqueness of the directional probabilities almost everywhere and of the states up to particle-hole reflection and probe labels, for all sufficiently small deficits or heats. The optimal parameters have convergent series in $\delta^{1/4}$ or $q^{1/8}$. The fourth coefficient separates two candidate branches. Its difference simplifies to $4h/f_+$ in the paper's scaled variable. Scattering phases remain free.
* The [reciprocal optimum](reciprocal.md) is also unique with the same qualifications. Both switches between consecutive productive bands occur inside a positive overlap of the two priced rewards. Subtracting the two powers gives a temperature-independent next term of about $-0.7281623326\,\delta$ in the normalized advantage.

The theory uses the earlier [current projection](../2026-12-19-current-projection/README.md), the distinct directional projection and rigidity results linked above. It neither quantifies the smallness threshold nor establishes a finite-hardware gain. One open question is whether strict gain holds throughout the intervening heat range for a fixed temperature pair. An independent audit should check the overlap penalty against all doubly stochastic arrays, the price normalization at a maximum, and the signed crossing and moment corrections of the fourth-order argument.

## Replay

Keep the sibling projects in place. Use Python 3.11 or later with assertions enabled, and mpmath for the numerical checks.

~~~sh
(cd ../2026-12-19-second-order && python3 -B second_check.py)
python3 -B branch_check.py
python3 -B third_check.py
python3 -B cubic.py
python3 -B compare.py
python3 -B quartic.py
python3 -B reciprocal.py
~~~

The [rational check](branch_check.txt) encloses the split at $h=1$ in $(2.58413860,2.58413861)$. It uses interval arithmetic and convexity. The other five checks are numerical. The [fixed-current replay](third_check.txt) integrates permutation rows with antiderivatives after a quadrature solve. An [efficiency replay](cubic.txt) instead adjusts the states and windows at a prescribed deficit. The [difference](compare.txt) and [absolute coefficients](quartic.txt) are both tested at three temperature ratios, with a separate [reciprocal replay](reciprocal.txt). These computations do not certify a bound on the asymptotic remainder.

To rebuild the documents use Pandoc, pdfLaTeX and TikZ.

~~~sh
python3 -B paper.py
pdflatex brief.tex
~~~

AI-assisted research proposal for independent review.
