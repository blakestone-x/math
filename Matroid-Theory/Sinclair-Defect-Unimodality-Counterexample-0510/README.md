# Counterexample to Sinclair's defect-unimodality conjecture

**Result:** a rank-nine simple sparse paving matroid on 6,869 elements has radial Hilbert defect δ₂ ≥ 6,849, δ₃ ≤ 6,766 and δ₄ ≥ 6,867. This is a strict valley, disproving the revised Conjecture C in [Sinclair, arXiv:2608.18519v2](https://arxiv.org/abs/2608.18519v2), not the separate log-concavity Conjecture B or merely the withdrawn front-loading conjecture.

The proof is analytical: sparse paving reduction, inclusion-matrix rank, and elementary integer bounds. No giant matrix was enumerated. This is AI-assisted mathematical research with a separate internal claim-first proof reconstruction and audit. Not externally peer reviewed or Lean-formalized. Novelty is provisional.

- [Manuscript PDF](Sinclair-Defect-Unimodality-Counterexample.pdf)
- [LaTeX manuscript](Sinclair-Defect-Unimodality-Counterexample.tex)
- [Independent internal audit](INDEPENDENT-AUDIT.md)
- [Prior-art check](PRIOR-ART.md)
- `python3 check_bounds.py` checks the explicit finite numerical inequalities and incidence size hypotheses. It is not a standalone proof of the rank reduction.

To compile in a standard LaTeX environment, run `pdflatex Sinclair-Defect-Unimodality-Counterexample.tex` twice.
