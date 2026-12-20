# How far above the single-line voltage?

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Sharpest upper check](tight.md) · [Three-line design](triple.md)

**Proposed computer-assisted bound.** Let both chemical potentials maximize positive power globally on one fixed two-lead elastic filter, allowing either polarity. Write $w=|\mu_C-\mu_H|/(T_H-T_C)$ and let $w_0$ be the [ideal single-line value](../2026-12-20-optimal-bias/voltage.md) at the same temperatures, with $k_B=1$. Take the supremum over all positive unequal temperatures, spectra and qualifying settings. Then

$$
       3.67090844756\times10^{-8}<\sup(w-w_0)\le3.670914\times10^{-8}.
$$

This gives **0.0000000367091** to six significant digits. The upper bound holds for any fixed nonnegative transmission measure with the exponential integrability in [the theorem](tight.md). Three full intervals and a unique optimum already give the lower bound as a supremum. There is no heat requirement. This is an absolute difference in normalized voltage. It gives no corresponding power gain.

The [infinite-array frontier](../2026-12-20-voltage-array/README.md) explains why one band can cease to maximize power at a required voltage. Here the question is how high the voltage itself can go. The single-line ceiling can fail, but exploiting that failure alone offers almost no voltage benefit.

## Verification

* The [two-line example](pair.md) and [one shifted competitor](ceiling.md) give a first bracket within one percent.
* The [three-line example](triple.md) lets the central line grow just short of a competing power maximum. The two optimized powers differ by about $1.46\times10^{-13}$ in the limiting divided units. The test includes 2,800 curvature boxes for each of three objectives.
* The [two-competitor certificate](tight.md) uses 2,476 single-variable tests, 507 curvature boxes and 3,486 further rectangle tests including subdivision parents. Check the analytic tails and the last strip near the primary line independently.

Run from this directory with Python 3.11+, the adjacent [integer interval library](../2026-12-20-optimal-bias/frontier.py), Pandoc and pdfLaTeX. The checks use only the standard library. The exact maximizing ratio and the exact sharp constant remain open here.

~~~sh
for s in pair ceiling triple tight
do
    python3 -B "$s.py" | diff -u "$s.txt" - || exit 1
done
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted research draft for independent review.
