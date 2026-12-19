# A strict local minimum of switch delay at one part per million

**19 December 2026 · Proposed computer-assisted result**

[One-page brief](brief.pdf) · [Proof](minimum.md) ([PDF](minimum.pdf)) · [Integer certificate](proof.py) · [Inputs](seed.json) · [Earlier design](../2026-12-19-delay/README.md)

A lossless rational four-port can retain exactly **99.9999%** of the ideal switch power coefficient with **42 determinant poles**, the [minimum count](../2026-12-19-elliptic/README.md). At this specification the new design has normalized peak proper delay

$$
1630.21974336114085<D_*<1630.21974336114087.
$$

Every different nearby normalized transmission profile meeting the same power target with at most 42 poles has a strictly greater peak delay. Competitors may change phases, break reflection symmetry or move real zeros into complex conjugate pairs. The design is unique locally up to constant input and output phases.

| Profile at 42 poles | Loss in parts per million | Peak proper delay |
|---|---:|---:|
| [Maximum power](../2026-12-19-delay/peak.md) | 0.737293 | above 2697.15 |
| [Earlier example](../2026-12-19-delay/finite.md) | 0.995885 | 1635.637585 |
| Local minimum | exactly 1 | 1630.219743 |

The displayed approximations are rounded. The new delay is more than 39.5% below the bound for power maximizers and about 5.42 units below the earlier example. **The global minimum remains open.**

## Why the proof covers nearby asymmetric filters

Each nearby transmission profile determines the poles of both transmission blocks. They fix the trace of the delay matrix. The slope of the transmission probability gives a lower bound on the gap between its eigenvalues. Together these give a phase-independent bound on the peak. Two scalar phases attain that bound at both peaks of the new filter.

The proof aligns the two peaks using a shift and dilation of energy. Once aligned, the penalized lower bound has positive curvature in all 39 remaining directions that keep the polynomial roots real. Each of 40 independent changes that split a double zero into a complex conjugate pair raises the bound to first order in the squared imaginary displacement. A separate estimate controls the delay over the entire real energy axis.

## Sensitivity to the target

Let $p$ be the permitted loss in parts per million. The stationary solution extends to a locally optimal design for every $p$ sufficiently close to one. Along this retuned branch,

$$
D_*'(1)\approx-1305.99969415,\qquad D_*''(1)\approx4308.23734972 .
$$

The [proof](minimum.md) gives rigorous bounds on both derivatives. These are local sensitivities of the optimized delay to the power target. The result gives no numerical radius for this neighborhood and no fabrication tolerance.

## Reproduce

Run the proof from this directory with assertions enabled in standard-library Python 3.11 or later.

~~~sh
python3 -B proof.py
~~~

The [checker](proof.py) and [seed](seed.json) suffice. The exact switch is defined by a unique stationary point near the supplied center. The integer ball calculations certify existence, two global delay peaks, the local minimum and the two sensitivity bounds. The [recorded output](proof.txt) includes rounded diagnostics.

Two optional numerical reconstructions use mpmath 1.3.0.

~~~sh
python3 -B explore.py
python3 -B refine.py
~~~

* [explore.py](explore.py) reads the [earlier witness](../2026-12-19-delay/witness.json) and solves the new stationarity equations by Newton iteration. An optional argument selects another path to that file. The [search log](explore.txt) includes intermediate iterates that exceed the one-ppm limit. Only the converged design is used.
* [refine.py](refine.py) starts from rounded parameters of the new design and uses a fixed approximate inverse. Its [log](refine.txt) also reproduces every entry of the 70-place seed. Neither numerical convergence test is part of the certificate.

Use Pandoc and pdfLaTeX for the PDFs.

~~~sh
pandoc minimum.md --pdf-engine=pdflatex -o minimum.pdf
pdflatex -interaction=nonstopmode -halt-on-error brief.tex
~~~

## Scope

The [switch model](../2026-12-19-delay/delay.md) centers the transmission and sets its standard deviation to $1/\sqrt3$. The delay is the maximum eigenvalue of the Wigner–Smith matrix over all real energies at fixed reference planes. For an energy unit $h_0$, multiply by $\hbar/h_0$ to obtain seconds. The power fraction is for the leading near-Carnot coefficient at fixed order. Actual power tends to zero in that limit. The delay result gives no bounds on reservoir equilibration, finite-efficiency power or hardware losses. AI-assisted research for independent review.
