# Few OR successors in two-machine unit scheduling: W[1]-hardness and ETH-tight parameter dependence

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers Büsing–Draeger–Mathwieser IPEC 2025 §6 for unit-time AND/OR scheduling on two identical machines: W[1]-hard for number of OR-successors for makespan and completion-sum (weighted includes weights 1), deterministic XP makespan, ETH excludes f(q)|I|^{o(q)}. Separate binary-AND reduction uses O(k²) OR jobs. The source blocking-chain devices and classical minimum-union/incident-edge identities (Chlamtáč–Dinitz–Konrad–Kortsarz–Rabanca arXiv:1605.04284; Cai DOI10.1093/comjnl/bxm086) are credited. Only the scheduling reduction is the distinct contribution. Other AND-predecessor parameter remains open.

- [PDF manuscript](paper.pdf) · [final exact LaTeX](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Exact finite checker](checker.js), run with Node.js.

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and paragraph line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex` (explicit additional source credit if noted).
