# Exact hardness transfers to continuous single-machine resource allocation and speed scaling

**Status:** exact source passed two independent internal mathematical audits. These are credited corollaries of the audited Bansal–Dürr concave-power hardness result, not independent new hardness mechanisms or external peer review. Priority remains provisional.

For each fixed positive rational exponent k, the all-jobs-available-at-zero Shabtay–Kaspi continuous resource-budget model is NP-hard. For each fixed rational power alpha > 1, continuous speed scaling is NP-hard for both weighted completion time with an energy budget (Megow–Verschae) and weighted completion time plus energy (Dürr–Jeż–Vásquez). All inputs can be positive integers, and the thresholds are binary rational; exact allocation identities and the previous reduction are credited. Approximation schemes remain compatible with exact hardness. No strong-hardness, NP-membership, arbitrary real exponent, or general release-date claim.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [independent audit 1](AUDIT-1.md) | [independent audit 2](AUDIT-2.md) | [checksums](SHA256SUMS)

Build with `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in a configured TeX environment. Verify `sha256sum -c SHA256SUMS`.
