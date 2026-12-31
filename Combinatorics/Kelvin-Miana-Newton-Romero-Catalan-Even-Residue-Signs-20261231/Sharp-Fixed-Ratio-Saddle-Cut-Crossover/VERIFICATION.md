# Verification: fixed-ratio crossover
December 31, 2026. Two fresh independent mathematical PASS audits of the complete fixed-ratio crossover, including monodromy continuation, outer complex saddle, first real-cut Laplace saddle, later-cut error, unique root, separate relative asymptotics and critical window. External peer review and priority not established.

## Exact arithmetic
```sh
node kelvin-miana-catalan-fixed-ratio-crossover-558-559-exact-rational-checker-20261231.js
```
Actual author unchanged final V8 execution PASS both rational endpoint comparisons:
- A−B > 0 at 279/50 = 5.58.
- A−B < 0 at 559/100 = 5.59.
Both independent reviewers replayed the exact rational bracket. The checker encloses v,u via Taylor sums (40 terms, alternating next-term remainder for trigonometric, positive geometric tail for hyperbolic), and root monotonicity. It compares exp(A−B) after raising to the denominator of c, using exact rational arithmetic and integer comparisons only. No float acceptance. Numeric estimates c*≈5.584182959, D≈2.15767, K≈1.74886 and d*≈−0.25906 are illustrative and not certified by this checker.

## Prior and repository
Original Miana–Newton–Romero [arXiv:2612.48243v1](https://arxiv.org/abs/2612.48243v1), Theorem3.5, Corollary3.6 and concluding explicitly open signs. Earlier companion immutable publication [0816d496…](https://github.com/blakestone-x/math/tree/0816d496e43777027084cb603da0f0358f2a4395/Combinatorics/Kelvin-Miana-Newton-Romero-Catalan-Even-Residue-Signs-20261231), independently internally audited, exact publication path pinned. Source prior factorial and residue normalization fully credited; DLMF 15.6.1, 15.8.1, 15.8.10, 15.10.1 classical, standard saddle/Laplace tools credited. Exact main at selection 8215fc795adf16cec00b17a22a3de589e8ff3e81 with relevant root/Algebra/Analysis/Combinatorics/Linear-Algebra/Number-Theory/Orthogonal-Polynomials tree checks no same crossover. Fresh rolling90 and older targeted Catalan moment signs and source searches no exact matching result. Registry coverage incomplete; checked again before publication.

## Scope
Asymptotic ratios s/J→c∈(1,∞), not a finite-index universal threshold. At c=c* the two term relative estimates apply separately. Even s sign positive; odd s sign decided by the order-one critical-window offset except its precise cancellation limit. No claim at d→d*. Earlier companion covers near-diagonal, far-pole and fixed-pole regimes. No assertion that G_J is entire. Finite exact bracket establishes only root enclosure; mathematical asymptotics independently proved.

Exact independent cold receipt: independent analytic review. Exact fresh independent receipt: independent analytic review. Both completed full proof audits and exact unchanged rational checker replay of both certified endpoint signs; no finite-index or exact cancellation sign claim.

### Eventual single-switch addendum verification
A nonauthor cold review independently reconstructed the extended-ratio compactification, critical-offset subsequence, no-zero source valuation, and parity-step argument. FULL analytical PASS against immutable base `0816d496e43777027084cb603da0f0358f2a4395` and crossover `65ff304d8e2de69bd2d24a4b292dfd714a41285f`; the source arXiv:2612.48243v1 Corollary 3.3(ii) gives exact finite v₂, hence nonvanishing, and positive scaling for the second family. Independently replayed `verify_single_switch.js` (node command), 16,110 exact integer residue-sign diagnostics for 2≤J≤s≤180; 0 zero, 0 nonpositive even entries, 0 odd reswitches. Finite check is diagnostic only; theorem is analytic. Originality not claimed separately and external review remains pending.

