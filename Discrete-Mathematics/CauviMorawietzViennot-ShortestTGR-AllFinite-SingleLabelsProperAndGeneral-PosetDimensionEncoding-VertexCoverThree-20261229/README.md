# Shortest temporal graph realization at vertex cover three

Two concluding questions of Cauvi, Morawietz and Viennot ([arXiv:2510.01702v1 §6](https://arxiv.org/html/2510.01702v1#S6)) have a negative answer unless P=NP. Nonperiodic shortest temporal graph realization is NP-complete in strict and non-strict models, even on complete bipartite underlying graphs with a side of size three and all distance entries in {0,1,2,4}, for single labels, each fixed larger label cap, or no cap, with or without proper labeling. The exact matrix encoding reduces ordinary poset dimension and interval dimension, respectively, for the one-label and multiple-label models. The source's unrestricted hardness and Yannakakis's classical dimension hardness are credited. No periodic variant claim.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- `node verify.js` reproduces the deterministic forward-realization sample checks.

AI-assisted independent research; the audits are not external peer review or Lean formalization.


[Lean 4 generic forward compiler](lean/README.md) verifies the exact all-finite matrix under ranked interval premises; reverse extraction and NP-hardness remain prose.
