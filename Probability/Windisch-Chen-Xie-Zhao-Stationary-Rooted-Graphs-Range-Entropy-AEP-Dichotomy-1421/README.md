# A quenched Shannon theorem and range-entropy dichotomy on stationary random rooted graphs

Blake Stone, December 23, 2026.

[Paper (PDF)](paper.pdf) · [LaTeX source](paper.tex)

This extends the earlier group AEP of Chen–Xie–Zhao to stationary ergodic bounded-degree random rooted graphs (including non-Cayley vertex-transitive graphs). The group theorem and its endpoint-marked Kingman mechanism are explicitly credited as prior.

- The realized quenched range surprisal divided by time converges almost surely and in L1 to a deterministic rate, and the quenched mean entropy has this same limit for almost every graph.
- Recurrent stationary graphs have zero range-entropy rate, without needing uniform recurrence.
- Transient reversible stationary rooted graphs have strictly positive range-entropy rate, without requiring uniform transience. Proof: a stationary two-sided boundary event and the prior BKYY boundary-surprisal estimate.

No positivity assertion is made for arbitrary nonreversible transient stationary graphs. The transitive-graph positivity/zero dichotomy was already established by Windisch; the AEP beyond Cayley graphs and stationary reversible extension are the present contributions.

Two independent internal exact cold audits passed the final source; not externally peer-reviewed or formally Lean-verified. See [prior-work assessment](PRIOR-ART.md), [audit 1](AUDIT-1.md), [audit 2](AUDIT-2.md). Run sha256sum -c SHA256SUMS. The five-page PDF was compiled with pdflatex and visually checked.