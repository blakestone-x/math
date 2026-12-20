# Two moving probes near Carnot

[Plain-language brief](brief.pdf) · [Paper](paper.pdf) · [Mode counts](moving-modes.md) · [Proof without uniform bounds](strict.md)

**Proposed analytic results.** At fixed lead temperatures $T_H>T_C>0$, supply each external lead and each of two floating reservoirs with one channel. Hold the scattering rule fixed during a run. The temperatures and potentials of the reservoirs may fluctuate. Average the heat and power under a compact invariant probability of the instantaneous inventory equations, including a periodic orbit. Require positive mean hot heat and a ratio of means at least $(1-\delta)$ times Carnot.

Write $K_*\delta^2$ for the leading direct one-channel power as $\delta\to0$. With $\Delta=T_H-T_C$ the constant is

$$
 K_*=\frac98\frac{T_H}{T_C}\Delta^2 \max_{v>0} v^3\frac{e^v}{(1+e^v)^2}.
$$

The [general cut bound](../2026-12-20-moving-cut/README.md) gives a multiplier of four. Here is what fixed scattering changes.

* **Common bounds.** If all states stay in a common compact set at positive temperature and transmitting energies stay bounded, the sharp leading multiplier is **three**, the steady value. This holds even with directional scattering. The bounds must be large enough for attainment in the limit. The upper bound also allows [spectral tails](weighted.md), for example monotone outer tails or rational amplitudes of bounded numerator degree with bounded real parts of poles. The direct tails are free.
* **Arbitrary channel counts.** Give the leads $h\ge m$ channels in either order and the probes $a\le b$. Under the same hypotheses the [sharp multiplier](moving-modes.md) is $\max\{m+\min(h,a)+\min(h,b),\min(h+a,m+b)\}$. For unit leads and $a=b=N$ it is $1+\max(2,N)$.
* **No common bounds.** With one mode per terminal and reciprocal scattering the limiting upper multiplier is [strictly less than four](strict.md). There is no numerical gap in this proof. If the five spectra involving probes [shrink toward the lead crossing](local.md), three is an upper bound for every shrinking rate and achievable for a suitable rate.

## Proof and checks

The [steady theorem](../2026-12-19-directional-law/law.md) supplies the constructions. The problem is to rule out gains from correlations of the currents and moving states. [Concentration](concentration.md) handles a reservoir whose fluctuations vanish. When both keep fluctuating, the fixed energies that carry significant current are severely constrained. The [compact proof](compact.md) uses invariance at successive rates and eliminates fast variables. Neither density needs to be bounded relative to the other. An independent argument for the unrestricted reciprocal gap starts with the requirements for nearly saturating four links at once.

[Exact checks](blocks.py) enumerate 20 simple directed cycles and test the positive symmetric parts of the grounded moment matrices and successive Schur complements. Of 676 examples 496 are asymmetric. All [27,716 tests](blocks.txt) passed. These finite checks target an algebraic step of the proof. To challenge the limiting argument, look for a fast particle variable that invalidates a slow energy balance, or spectral weight escaping beyond the common energy range.

Use Python 3.11+, Pandoc and pdfLaTeX in this directory. Keep the sibling folders for source links.

~~~sh
python3 -B blocks.py | diff -u blocks.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The main open question here is whether the multiplier is always at most three with no common bounds. The results concern an ideal instantaneous transport law. They leave room for a [finite-efficiency improvement over steady operation of the same device](../2026-12-20-one-percent/README.md).

AI-assisted research draft for independent review.
