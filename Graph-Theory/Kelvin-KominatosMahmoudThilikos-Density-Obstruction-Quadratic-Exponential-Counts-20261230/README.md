# Quadratic exponential growth of minor-minimal density obstructions below two

At the thresholds a_j = 2−1/j, both the strict and non-strict minor-minimal graph density obstruction families grow as exp(Θ(j²)). The K4-minor-free members and the maximum-order members have logarithmic count 2j² log λ₂ + O(j log j), where λ₂ is the classical unlabelled 2-tree growth constant.

This resolves the growth-order question in [Kominatos–Mahmoud–Thilikos, arXiv:2612.45977v1](https://arxiv.org/abs/2612.45977), Section 7, which gave an upper bound exp(O(j² log j)). The proof combines their structural characterizations with classical unlabelled fixed-minor-free enumeration and 2-tree asymptotics. It does not determine the leading constant of the unrestricted family or classify K4-containing blocks.

- manuscript.tex: standalone proof, source references and exact limitations.
- VERIFICATION.md: independent internal analytic audits and prior-art record.

Build using pdflatex manuscript.tex twice. No computational or Lean proof claimed; external review remains pending.


[Compiled manuscript](manuscript.pdf).
