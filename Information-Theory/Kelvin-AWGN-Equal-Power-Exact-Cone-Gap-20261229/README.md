# Exact Euler–Mascheroni constant gap to Shannon's cone bound

An independently internally audited proof of the equal-power Gaussian coding result at fixed positive SNR and fixed target average error:

`log M_eq*(n, ε, P) = j_n − γ + o(1)` (natural logarithm),

where j_n is the exact Shannon cone quantile and γ is Euler's constant.

This supplies the coding consequence of the [all-scale spherical covering theorem](../../Geometry/Kelvin-All-Scale-Spherical-Cap-Covering-20261229/README.md). Mergen had conjectured the geometric premise and proved a conditional coding implication; Taricco's exact random-spherical Euler-constant achievability is also prior. The manuscript independently derives the equal-power coding reduction and proof with those antecedents credited.

The statement does not assert maximal-power or maximal-error versions, or an independent absolute expansion of the exact cone quantile.

- [Compiled PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)
- [Verification and prior-art scope](verification.md)
- Standard TeX Live: `pdflatex manuscript.tex` twice.
- `python3 verify.py` runs exact rational supplementary integration checks; not a substitute for the analytic proof.
