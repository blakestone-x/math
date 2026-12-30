# Joint marked Poisson limits at the second Pareto threshold

Ilienko and Jin (arXiv:2603.18698v1, Section 1, Theorem 2.3) determined the second critical dimension and limiting expectations of points dominating exactly r≥2 others, but left distributional Poisson and projected point-process limits open. This paper proves the joint marked law in both the Poisson cube and iid uniform sample models.

At d=e log s−(1/2)log log s+c+o(1), both orientations have independent Poisson degree counts, with mean
e^(1/2−c) Γ(r+1−e)/(√(2π) r!).
The full process includes rescaled comparable box volume, projected coordinates, and exact degree. It yields a high-probability directed star-forest description, explicit matching probability, and a compound-Poisson difference law for the two Pareto fronts. The off-window result is stated for at-least-r counts.

The prior critical window and means are credited to Ilienko–Jin, and the 1995 high-dimensional order thresholds and later full-count fluctuation diagram are distinguished. The new proof uses conditional Gamma–Dirichlet simplex geometry to control rare center-box intersections; it does not assume independent degrees or rely on a numerical experiment.

Build: pdflatex manuscript.tex twice. No claim for the r=1 limit at this window or general nonproduct coordinates. Continuous product marginals can be transformed to uniform coordinates.

[Manuscript](manuscript.pdf) · [Editable source](manuscript.tex) · [Verification](VERIFICATION.md)

**Audited follow-ons:** [Exact-r below-window divergence and normalized projected LLN](Below-Window-Exact-Degree-Projected-LLN/README.md) and [Gaussian independence of rare degree hubs](Gaussian-Hub-Independence/README.md). The latter uses the previously established marginal Gaussian CLT and proves joint independence, not a new marginal central limit theorem.
