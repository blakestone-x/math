# Independent verification — 29 December 2026

**Referee 1:** Independently proved facial-reduction lower bound even for non-coordinate reductions, width-gate reset estimates, supported prefix and all nonmonotone cases. 3,905 exact feasible parameter/curve cases, 3,516 reset curves, 249,423 symbolic residual comparisons. PASS.

**Referee 2:** Independently reconstructed exact constraints (nonleaders are not required to be perpendicular to q), arbitrary non-coordinate reduction and two exponents. Actual integer-scaled rational curve evaluations at t=1/2 and 1/3 tested 4,095 profiles/widths, 8,190 feasible curves, 4,606 reset curves, 306,628 exact residual/equality checks. PASS.

**Root:** Shipped symbolic checker rerun: 5,460 feasible curves, 2,303 reset curves, 4,779 width-gate incidences, 185,174 residual identities, 30,948 coordinate certificates. Four-page LaTeX compiled and inspected.

The result extends Ding's prior one-transition example and credits Sturm/Sremac–Woerdeman–Wolkowicz foundational work. No LICQ requirement or general convergence promise, no external review or Lean formalization asserted.