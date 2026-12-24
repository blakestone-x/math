# Dicke universal perfect-matching colourability under the constant-weight promise

**Status:** exact source passed two independent internal mathematical audits and independent finite replays. The polynomial recognition argument relies on the explicitly credited recent factor-criticality theorem of Lu–Nan–Yuan; an additional independent review of that antecedent is included. Priority remains provisional, not human peer review or Lean verification.

This gives an exact structural and polynomial-time answer to the promised FORALL-PMVC question of Gajjala–Ray–Thilikos for node-induced edge weights, including matching-covered graphs with at most one brick in their tight-cut decomposition. The criterion is a binary-potential or all-bichromatic dichotomy, with factor-criticality/normal-neighbor conditions or directed vertex connectivity. No simple graph in this class realizes a nontrivial Dicke color family. The unrestricted promised multibrick problem remains open.

[Paper (PDF)](paper.pdf) | [audited LaTeX](paper.tex) | [prior art](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [antecedent audit](LNY-antecedent-audit.md) | [checksums](SHA256SUMS)

Run `node check.js` for the supplementary seeded exact replay, compare with `REPLAY.json`. Build PDF with `pdflatex -jobname=paper -interaction=nonstopmode -halt-on-error build-wrapper.tex` twice; the layout wrapper does not alter the audited theorem source.
