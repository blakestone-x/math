# Exact stationary supremum representation and full strong-sink crossover

Two independent cold mathematical/source audits. For complete-graph activated random walks with the source's self-loops, exact time reversal yields a stationary Ehrenfest-minus-Poisson supremum law. The entire q√n→∞ fast-sink Gaussian regime follows without a polynomial margin; at q√n→σv the exact critical limit is the non-Gaussian OU-minus-linear-drift supremum, with all moments. Source Proposition 5, §6.2 existing urn/Poissonization and OU scaling, and prior weak-sink Gumbel result credited. This parent proof concerns strong sinks. The weak-sink regimes are handled in the separately audited companions below. No other-graph theorem asserted. [Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md)

## All sink regimes in the source model

| Sink rate | Stationary count limit | Exact proof scope |
| --- | --- | --- |
| q√n→∞ | Gaussian, centered at np and scaled by σ√n | Parent proof, all moments |
| q√n→σv, v∈(0,∞) | Supremum of stationary OU minus linear drift, non-Gaussian | Parent proof, all moments |
| q√n→0, log(1/q)=o(n) | Gumbel with an exact binomial center and scale | [Full subexponential regime](Subexponential-Weak-Sink-Gumbel/README.md), all moments |
| Positive exponential rate | Inverse binomial relative-entropy density, phase-dependent discrete lattice fluctuations and near-full two-point transitions | [Exponential weak sinks](Exponential-Weak-Sink/README.md), interior centered all moments; top regime as stated |

All three proofs have independent internal mathematical/source audits. The previously published source Gumbel window, density-p result, urn representation and OU scaling are credited. This is a classification of stationary count scale regimes in the specified self-loop complete-graph model, not a general activated-random-walk lattice theorem or external peer review.
