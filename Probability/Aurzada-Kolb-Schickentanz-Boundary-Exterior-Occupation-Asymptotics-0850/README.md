# Sharp limited-occupation asymptotics for Brownian motion on or outside an interval

**Status:** Candidate answer to the published boundary conjecture and fixed-exterior-start asymptotic question of Aurzada, Kolb and Schickentanz, Bernoulli 31 (2025), 1428–1450. Independent internal mathematical audit passed; not externally peer-reviewed or Lean-formalized. Priority provisional.

For each fixed occupation budget s>0 and exterior distance d=|y|−1≥0, the manuscript gives a sharp equivalent for P_y(Γ_T≤s) as T→∞. In particular at the boundary it proves the conjectured ratio to the central start: (π s/(2T))^(1/3). At d>0 the ratio to boundary start is asymptotic to exp(−d(π²T/(4s))^(1/3)+d−d²/(6s)).

The proof uses the authors' exact boundary Laplace transform, a smoothed complex saddle inversion, and monotonicity of the raw occupation probability. The exterior calculation uses the first entrance distribution. No conditional path-limit result or parameter-uniformity claim is made.

- [Paper (PDF)](paper.pdf)
- [TeX source](paper.tex)
- [Internal mathematical audit](COLD-AUDIT.md)
- [Prior-art search and limitations](PRIOR-ART.md)
- [Citation-only revision](REVISION.md)
- [Checksums](SHA256SUMS)

Source: [arXiv:2308.04866v2](https://arxiv.org/abs/2308.04866), [DOI:10.3150/24-BEJ1776](https://doi.org/10.3150/24-BEJ1776).

Rebuild with pdflatex -interaction=nonstopmode -halt-on-error paper.tex (twice); verify using sha256sum -c SHA256SUMS.
