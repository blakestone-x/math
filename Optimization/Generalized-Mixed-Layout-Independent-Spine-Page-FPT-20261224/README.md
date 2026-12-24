# Independent spine and page prescriptions: mixed layout extension is FPT

**Status:** internally independently audited theorem; priority remains provisional; not externally peer reviewed or Lean-verified.

Answers the generalized independent-prescription question in Depian–Fink–Ganian–Nöllenburg's stack and queue extension papers for combined parameter missing vertices, unassigned edges and number of pages. Arbitrarily many assigned edges may be incident to unplaced vertices. Includes stack/queue and mixed pages; not arbitrary partial orders or parameter without page count. Prior ordinary queue extension credited.

- [Manuscript PDF](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [independent audit 2](AUDIT-2.md)

Run `node local-checker.js` and `node branch-checker.js` to replay finite encoding checks. Check packet integrity with `sha256sum -c SHA256SUMS`. Primary literature and bounded prior searches are detailed in the manuscript and audit notes. No external acceptance is claimed.

PDF typesetting: `paper-layout.tex` differs from the frozen audited `paper.tex` only by splitting the oversized three-formula display into aligned lines. Compile `pdflatex -jobname=paper paper-layout.tex` twice.
