# Limiting fixed-point forest: recurrence and unique end

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers Johnson–Schilling–Slivken Question 6.4 (2017): the limiting fixed-point tree has exactly one end almost surely, branching number one and null recurrent simple random walk. Two proof mechanisms, one via uniform-root mass transport and one via direct Poisson exploration; the latter extends to finite common diffuse intensity, jointly independent finite planted atoms and ancestry marks, including stated Ewens/Mallows abstract limits. Prior depth laws, Regan–Slivken common-intensity descendant trees/moments and He's Q6.3/6.5 are credited. No claim of novel local limit or depth law.

- [PDF manuscript](paper.pdf) · [final LaTeX source](paper.tex) · [exact frozen originally audited source](frozen-audited.tex)
- [Independent original audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Final attribution and independence delta](FINAL-DELTA.md) · [independent delta audit 1](DELTA-AUDIT-1.md) · [delta audit 2](DELTA-AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF source `paper-layout.tex` adds only geometry and line break settings; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
