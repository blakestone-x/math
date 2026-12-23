# Exact shortest maximum independent-set reconfiguration at vertex integrity

This paper proves an exact fixed-parameter algorithm for shortest token-jumping and token-sliding reconfiguration between **maximum independent sets**, parameterized by vertex integrity. It also proves an exact XP algorithm for arbitrary equal-size independent sets. The unrestricted FPT question remains open. The source question is Marin, arXiv:2612.28312v1, Appendix B. Prior treewidth-four hardness already follows from Abbas et al. (arXiv:2611.20205v1); no priority claim for that consequence is made.

- `paper.pdf`: four-page manuscript, compiled and visually inspected.
- `paper.tex`: exact independently audited TeX, SHA256 949dfd8cb50ac8e1364ca618a0077baf973083cac1ebb791af88dd50a42ec75b.
- `build-layout.tex`: optional layout-only wrapper adding two baselines to text height to avoid an orphaned final bibliography item. Run `pdflatex -jobname=paper build-layout.tex` twice; compiling paper.tex directly also works but yields five pages.
- Two independent internal mathematical audit receipts and prior gate note; not human peer review or Lean formal verification.
- `SHA256SUMS`: checksums of release files.

Priority remains provisional. No external submission or communication was made.
