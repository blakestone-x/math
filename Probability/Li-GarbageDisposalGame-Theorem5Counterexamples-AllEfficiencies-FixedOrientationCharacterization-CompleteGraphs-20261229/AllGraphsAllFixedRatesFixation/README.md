# Exact all-graph Fermi competition fixation and garbage limits

**Source questions answered:** Hsin-Lun Li, [arXiv:2610.27842v1](https://arxiv.org/abs/2610.27842v1), §6 asks whether garbage loads individually converge on general connected graphs, whether the maximum load converges to the total, and proposes heterogeneous interaction rates.

For every finite connected graph and every set of positive fixed edge rates, almost surely all contests eventually follow one permanent strictly consistent orientation. The exact finite support of the payoff velocity is the weighted net-degree scores of these orientations, with every such score occurring with positive probability. All garbage coordinates converge for all positive efficiencies. At complete disposal the entire vector becomes stationary in finite time. For strictly positive initial garbage, almost-sure total concentration holds **iff every strict orientation has exactly one sink**. This corrects the source's universal complete-disposal concentration claim and resolves both partial-disposal questions, with a fixed-rate heterogeneous extension.

This adds a boundary-tilt escape argument to the earlier finite-candidate velocity theorem. It excludes all tied-edge velocities using a coupled hypothetical forced-external component and independent macroscopic negative intervals of a centered iid upper walk. No conditioning on a non-stopping fixation event is used.

[PDF](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md)

Every acyclic orientation admits positive integer rates making it strictly consistent; therefore concentration for every positive rate assignment holds exactly on complete graphs (not asserted at fixed unit rates).

No time-varying rate claim or explicit orientation probability distribution; no Lean or external peer-review claim.
