# Mixed stack–queue layouts at bounded vertex integrity and labelled ordered patterns

**Status:** exact revised source passed two independent internal mathematical audits. The final revision clarifies that the bounded induced-instance reduction runs in FPT time and is not itself polynomial-time kernelization. Priority remains provisional; no Lean or external peer review.

Recognizing and constructing mixed layouts is FPT by vertex integrity and number of stack/queue pages. The same Ramsey comparison argument handles edge-specific allowed-page lists and finite collections of bounded-size ordered induced labelled forbidden patterns. The prior vertex-cover solution of Liu–Li–Huang, explicit mixed-layout extension anticipation in Depian et al. (2025), and unlabelled pattern-avoidance result of Depian et al. (2026) are credited. No new Ramsey method or result for the treewidth/treedepth parameter is claimed.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [audit 1 final](AUDIT-1.md) | [audit 2 original mathematical review](AUDIT-2.md) | [audit 2 exact revision receipt](AUDIT-2-REVISION.md) | [checksums](SHA256SUMS)

Build with `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in an initialized TeX environment.
