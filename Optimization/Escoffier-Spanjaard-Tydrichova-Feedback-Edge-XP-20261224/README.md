# Recognizing single-peaked profiles on graphs with bounded feedback edge number is in XP

**Status:** exact final source passed two independent internal mathematical audits and exact supplementary finite checks. Priority remains provisional; no human peer review or Lean verification.

Escoffier–Spanjaard–Tydrichová (2024) §4 asks for XP or FPT recognition on connected graphs with at most m−1+k edges. A deterministic constructive algorithm runs in m^{O(k+1)} poly(r) for m alternatives and r strict rankings. Guarded leaf removal preserves the edge budget, a 2k mark bound controls exceptions, and a bounded monotone-path skeleton is solved by dynamic programming. This answers the XP question; FPT and arbitrary-hypergraph support recognition are not claimed.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [checksums](SHA256SUMS)

Run `node check-leaf.js` and `node check-dp.js` to reproduce the supplementary exact finite checks, compare `REPLAY-leaf.json` and `REPLAY-dp.json`. The mathematical proof does not depend on these checks. Compile PDF using `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in an initialized TeX environment.
