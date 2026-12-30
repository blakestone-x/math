# Signed B exclusion under a single reflection

A computer-assisted conditional exclusion for the eight-vertex C surface-area problem. At a full global maximizer invariant under the graph reflection (47)(56), signed B outer height u_B≤0 is impossible. This removes an entire asymmetric signed regime; it does **not** force reflection or prove the unrestricted eight-site maximum.

The five-dimensional A-patch certificate uses an exact circle-order reduction, global deletion cuts, an additive seven-edge angle budget, four boundary-edge caps and two complete-star stationarity equations. Actual Node v24.24.0 terminal: 485,099 nodes, 159,147 infeasible leaves and 83,403 strict-score leaves, minimum certified deficit .02047049325793252 > .020470490984. Signed B contributes a separate ≥.01462528, contradicting the prior total deficit budget.

- [Proof](manuscript.tex) / [PDF](manuscript.pdf)
- [Standalone checker](checker.js)
- [Verification and dependencies](VERIFICATION.md)

Run `node checker.js 2000000` with Node v24.24.0. Exact source SHA256 75187e8cf1b462e8e31775c15dd22a085de4f652610a100eccad6fa15019f21e. Root and fresh independent analytic PASS; fresh actual complete replay exactly matched author. Root replay also completed with identical terminal counts (initial staged file had only an additional trailing LF). External expert review and priority remain provisional.
