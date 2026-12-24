# Finite two-visit scheduling: deterministic XP with few duplicate deadlines

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers the XP side of the total-duplicate-copy parameter question in Kanellopoulos et al., ICALP 2026. The generalized ordered inequality matching problem is solvable, and its labeled-target matchings counted exactly, in time n^{O(B+1)} with prefix imbalance B and polynomial bit complexity. The Position Matching reduction supplies B≤b for total duplicate excess b, including per-cluster parameter. Prior Position Matching and mixed one-or-two visit reductions are credited. The separate distinct-deadline parameter, FPT, density conjecture and counting actual schedules are not claimed.

- [PDF manuscript](paper.pdf) · [exact LaTeX](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Exact checker](checker.js), run with Node.js.

The source mixed-visit reduction inserts deadlines in descending order into latest available positions; the resulting singleton spatial order is increasing. This is an attribution/description precision note, not a proof change. Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry/line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
