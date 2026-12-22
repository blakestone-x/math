# Fixed-budget primitive mergers in generalized Collatz maps

Beale's second question in Section 12 asks when unbounded primitive matched-count mergers become possible at a larger fixed even budget. For every odd multiplier a≥3 and additive constant ±1, the paper gives a complete finite-state criterion: unbounded length occurs exactly when an explicitly reachable carry state has a fixed loop. If lengths are bounded, the graph computes their exact maximum; its path structure also counts patterns by an eventual polynomial. The seven previously exhibited sufficient budgets are proved minimal for unboundedness by exact exhaustion.

[Full paper (PDF)](Beale-Fixed-Budget-Merger-Classification-Review-2018.pdf) · [Cold audit](beale-fixed-budget-merger-finite-state-cold-audit-st-2022.md) · [Reproducible checker](beale-fixed-budget-minimum-checker-thin-2017.js) · [Replay output](checker-output.txt)

Run the checker with Node.js; it exhausts each lower budget and checks the minimal witnesses. This is not a result on the Collatz convergence conjecture or Beale's separate uniform minimal-budget question. Prior work: [Beale, arXiv:2612.31375v1](https://arxiv.org/abs/2612.31375v1). Internal audit is not external peer review.

