# Verification record

- The primary partition/corner theorem and exact degree-index exceptions were independently reconstructed from the frozen 14,078-byte proof by two separate agents (director and proof lane), both hard-pass.
- The 6,514-byte local/global theorem and arithmetic index reduction were independently reconstructed by the same distinct reviewers, both hard-pass.
- The 3,475-byte divisor-square addendum was separately independently reconstructed by the director and proof lane, both hard-pass.
- Primary source: Mishra–Singh arXiv:2612.46523v1, source theorem and lemma numbering checked directly. Yu arXiv:1109.3851 §3 and Theorem 9 explicitly describe separable conjugacy; the source characteristic-polynomial theorem is credited. Britnell–Wildon split matrices and local/global Brauer theory are credited.
- Current priority check: direct WRS index (14,045 entries) had no matching source/title/topic; own repository exact source search at 6793d8c7d56d430ff3dcdf065e33fe49b6871f90 returned only Kelvin backlog item 44, a prospective research direction, not a result. Historical focused searches returned separable Yu and split matrix results, no matching arbitrary inseparable classification or exact index rule. Provisional priority, not external peer review.
- The manuscript is a prose mathematical proof; no Lean verification claimed.
- Build: two pdflatex runs, no warning or overfull lines, six pages rendered and visually inspected. Reproduce with `pdflatex -halt-on-error -interaction=nonstopmode paper.tex` twice.
- SHA256 paper.tex `e9057d0b5219155290e8734c051784c187b6e62247f112f2c4fb50395b9fe40e`, paper.pdf `fab489f8903d672237ae7364a6667aa61b05871324addb024773c8f8e1ff4b1e`.
