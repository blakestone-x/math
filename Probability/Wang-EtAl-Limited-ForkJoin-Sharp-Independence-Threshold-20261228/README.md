# Sharp independence threshold for limited fork–join queues

**Status:** independently internally audited; original priority provisional. Source: [Wang et al., Queueing Systems 91 (2019), §5.4](https://www.cs.cmu.edu/~harchol/Papers/QUESTA19.pdf). For stationary workloads and fixed lattice service, total variation against the independent product vanishes exactly when the number of tagged queues is little-o of the cube root of the system size. The critical-window limit is explicit, and above the threshold TV approaches one. For absolutely continuous positive service (with a possible atom at zero), TV still vanishes at the cube-root scale. Thus the lattice transition is not a universal service-law threshold. Universal finite-second-moment stationary edit bound included; no maximum job-delay or real datacenter performance claim.

[Main theorem](Lattice-Threshold.md) · [independent audit](Lattice-Audit.md) · [continuous-service companion](Continuous-Service-Companion.md) · [companion audit](Continuous-Audit.md).

## Exact exponential-service threshold

[Proof](Exponential-Threshold.md) · [audit A](Exponential-Audit-A.md) · [audit B](Exponential-Audit-B.md). For iid exponential services, joint stationary workload (and queue count) TV vanishes iff k=o(√n), with nonvanishing at the critical scale and TV→1 above it. A critical idle count Gaussian variance shift is proved, not an exact critical TV formula. The service law changes the threshold; no maximum-job-delay failure claim.
