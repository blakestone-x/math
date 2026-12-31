# Sharp full-contrast fringe width under optical loss

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Source and proof checks](VERIFICATION.md)

Wildfeuer's [recent paper](https://arxiv.org/abs/2612.49108), Section VI, asks whether the lossy-interferometer bound on full-contrast fringe width can be attained.

At fixed symmetric transmission η, the old Fisher-information constant is strictly too small. The sharper bound is

$$
\liminf_{\bar N\to\infty}\sqrt{\bar N}\,\mathrm{FWHM}
\ge 4\sqrt{(1-\eta)\ln 2/\eta}.
$$

For arbitrary unequal fixed transmissions, the exact asymptotic constant is at least 2√(ln 2)(√((1−ηₐ)/ηₐ) + √((1−ηᵦ)/ηᵦ)). An explicit finite-angle expression is also proved.

The new constant is attained with a noiseless number-label ancilla, fixed total optical photon number and full-contrast detection without postselection. Explicit number-state ensembles and loss-conditioned posterior laws give a Gaussian limiting fringe.

The result is mathematical. The strict two-mode unassisted optimum remains open; auxiliary quantum resources are explicit. Tsang's finite-angle purification and Nair's number-diagonal-signal state construction are credited.

Optional floating-point finite-number diagnostic (not the proof): `python check_fringe.py` with NumPy and SciPy.
