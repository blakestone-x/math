# Stack Layout Extension is fixed-parameter tractable in extension size and page count

**Status:** internally independently audited theorem; prior-art search provisional; not externally peer reviewed or Lean-verified.

This answers the specific parameterized complexity question in Depian, Fink, Ganian and Nöllenburg, [Stack Layout Extension](https://arxiv.org/abs/2409.02833), Section 9, p. 30: given a partial stack layout of a subgraph, can a layout extension be decided in fixed-parameter time in the total number of missing vertices and edges plus the number of pages? The proof provides a constructive algorithm for unrestricted missing-edge patterns. It does not settle extension size alone, independent partial spine/page data, or mixed stacks and queues.

- [Manuscript (PDF)](paper.pdf) and [exact LaTeX source](paper.tex)
- [Independent mathematical audit 1](AUDIT-1.md) and [audit 2](AUDIT-2.md)
- [Finite checker](checker.js) and [replay](REPLAY.md)

Reproduce the finite encoding checks with Node.js: `node checker.js`. Check integrity with `sha256sum -c SHA256SUMS`. The exact source was reviewed independently by two workers; the finite tests corroborate the local encodings but are not a substitute for the mathematical proof. The cited primary paper, prior algorithmic work and bounded-expansion model checking are credited in the manuscript. Searches of the World Research State and AI Proof Watch indexes and conventional literature (24 December 2026) found no exact earlier answer; that is not proof of priority.

No external acceptance or formal proof is claimed.
