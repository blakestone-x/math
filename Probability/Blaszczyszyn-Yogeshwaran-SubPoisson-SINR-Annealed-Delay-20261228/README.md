# Sub-Poisson geometry does not ensure finite annealed communication delay

**Internally audited theorem candidates.** In the exact space–time SINR model, even a strongly directionally-convex sub-Poisson perturbed lattice can have infinite typical-node mean exit delay and exponentially activated mean source-destination delay. More surprisingly, bounded replication can give every individual node uniformly geometric local exit tails while fixed distinct nearest-node endpoints still have infinite annealed expected routing delay. The proof identifies the exact role of empty cells and singleton occupancy. No conclusion about almost-sure quenched asymptotic speed, physical communication hardware or deployment.

- [Bernoulli perturbed-lattice theorem](Proof.md), [audit A](Audit-A.md), [audit B](Audit-B.md)
- [Bounded cell occupancy dichotomy](Bounded-Replication.md), [audit A](Bounded-Audit-A.md), [audit B](Bounded-Audit-B.md)
- [Fixed distinct nearest-endpoint dichotomy](Nearest-Node.md), [audit A](Nearest-Audit-A.md), [audit B](Nearest-Audit-B.md)

Addresses the annealed interpretation of Błaszczyszyn–Yogeshwaran §6.3.2 (2014); the perturbed lattice construction, prior Poisson isolation mechanism and Rayleigh interference formula are explicitly credited. Direct prior searches, including Project Diderot, found no exact overlap; originality remains provisional. Each packet independently mathematically audited, not peer reviewed or fully formalized. The epsilon notation in bounded replication is explicitly (exp(−M))/2; dependency locators have been replaced with public labels.
