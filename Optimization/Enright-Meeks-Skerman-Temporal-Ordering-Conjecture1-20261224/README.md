# A local-order solution to Enright–Meeks–Skerman Conjecture 1

**Status:** exact source passed two independent internal mathematical audits and supplementary finite witness checks. Priority remains provisional; no external peer review or Lean verification.

This answers the Singleton Min-Max Reachability Temporal Ordering FPT conjecture of Enright–Meeks–Skerman (JCSS 2021), parameterized by treewidth plus reachability threshold k. A local comparison structure admits an exact bounded-treewidth MSO description of realizability and reachability, with constructive ordering. The extension includes directed simple graphs without an indegree bound, and the stated simple mixed graphs. Classical Courcelle and source antecedents are credited. The unrestricted complexity on trees and general non-singleton variants are not addressed.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [replay](REPLAY.md) | [checksums](SHA256SUMS)

Build with `pdflatex -jobname=paper -interaction=nonstopmode -halt-on-error build-wrapper.tex` twice. The wrapper changes only layout, not the audited mathematical source.
