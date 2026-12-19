# Sum rules for the poles that determine switch delay

**19 December 2026 · Proposed analytic identities and conditional integer enclosures**

[Paper](paper.pdf) · [Exact products and uniqueness](products.md) · [Peak corrections](peaks.md) · [Sum rules and recovery](spectral.md)

For each [power-optimal profile](../2026-12-19-elliptic/README.md), any nonconstant diagonal all-pass phase added to the [canonical realization](../2026-12-19-delay/README.md) strictly increases the largest proper delay at every finite energy. The two channel delays also satisfy an exact product relation. Their peaks are displaced slightly from the limiting transmission edges. The paper gives the first corrections to their heights and locations and derives identities for the limiting resonances.

Let $Y_1<Y_2<\dots$ be the scaled heights of the [edge poles](../2026-12-19-geometry/poles.md). In these coordinates
$$
 \sum_j \frac1{Y_j}=\frac12,\qquad
 \sum_j \frac1{Y_j^2}=\frac14-\frac1{\pi^2},\qquad
 \sum_{\substack{i\ {\rm odd}\\j\ {\rm even}}}\frac1{Y_i+Y_j}=\frac18.
$$
Every ordinary inverse moment of positive integer order is a rational polynomial in $1/\pi^2$. The odd signed moments follow a separate recurrence. Inverting the moments by positivity gives short enclosures for individual heights without solving their defining integral equations. The [first four heights](height_check.txt) are each enclosed to width $10^{-36}$ using moments through order 141. This computation is conditional on the analytic moment identities.

## Replay

Run with Python 3.11+ and assertions enabled. The first script only needs the standard library. The remaining diagnostics use SymPy, NumPy, SciPy, mpmath and the sibling cubic and geometry data. The paper builder needs Pandoc and pdfLaTeX.

~~~sh
python3 -B height_check.py
python3 -B moments.py
python3 -B spectral_check.py
python3 -B delay_check.py
python3 -B paper.py
~~~

[Polynomial table](moments.txt) · [480 limiting poles](spectral_check.txt) · [Finite orders 2–20](delay_check.txt). The numerical comparisons can challenge the recurrences and the peak expansions. They do not prove the all-order results. A useful next test is to recover the finite-order pole displacements from a moment expansion before passing to the edge limit. AI-assisted research draft for independent review.
