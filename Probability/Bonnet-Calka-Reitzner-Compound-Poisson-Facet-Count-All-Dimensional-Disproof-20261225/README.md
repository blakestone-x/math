# Bonnet–Calka–Reitzner compound Poisson facet-count conjecture: all-dimensional counterexamples

**Status:** Candidate theorem; independent internal reviews passed. External review and research priority remain unconfirmed. Not Lean-verified.

Candidate negative answer in every d≥2, also under shifted interpretation; sparse isotropic perturbations of axis grids refute lower minimal atom. Every well-spread even-dimensional law ruled out by known n log n tail exponent; no universal odd-dimensional exclusion. Exact earlier tail theorem credited.

- [Manuscript PDF](paper.pdf)
- [Exact reviewed LaTeX](paper.tex)
- [Audit 1](AUDIT-1.md) · [Audit 2](AUDIT-2.md)
- [SHA-256 manifest](SHA256SUMS)

The PDF is a typography-only build from paper-layout.tex.

## Classical planar check

For the isotropic planar *typical cell* (not the area-biased Crofton cell), Miles's classical result gives P(F=3)=2−π²/6≈0.355066 and E F=4; see [Hilhorst–Calka (2008), §1.2](https://arxiv.org/pdf/0802.1869#page=3). A positive-jump compound Poisson law shifted by 3 would have rate at most E(F−3)=1, hence P(F=3)≥e⁻¹≈0.367879, contradicting those classical data. This immediate isotropic planar implication is not claimed as a new result. The paper's dimension-uniform directional perturbation counterexamples and even-dimensional tail argument are separate.
