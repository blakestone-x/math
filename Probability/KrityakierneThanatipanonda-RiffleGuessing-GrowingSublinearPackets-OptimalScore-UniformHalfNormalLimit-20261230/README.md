# Uniform optimal score limits for growing sublinear riffle packet counts

For k(n) GSR riffles, m=2^k→∞ and m=o(n), every optimal no-feedback guessing score divided by √(n/m) converges to (|G₁|+|G₂|)/√2, with independent standard normals. The mean converges to 2/√π on that scale, giving Wasserstein-1 convergence. This covers all growing sublinear packet counts, including arbitrarily close below the logarithmic-shuffle boundary as long as n/m→∞.

The proof controls a large overlapping mixture by uniform local Bernstein and Fourier peak bounds, localizes every true maximizing label within one count of the endpoint binomial mode on trimmed positions, and transfers triangular endpoint factorial moments via an omitted-score L¹ bound.

The exact fixed-k law is prior He WRS-P006014-v1, Dec 10, 2026, expressly credited; the adjacent biased two-packet result He WRS-P009724 is also credited. No fixed-k novelty, exact tie rule, m/n positive limit, or higher-moment convergence for actual optimal scores is claimed.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)


[Critical linear packet-count companion](../KrityakierneThanatipanonda-RiffleGuessing-CriticalLinearPackets-ExactOptimalProfile-PoissonEdgeScoreLimit-20261230/README.md): exact finite edge-label score law and all moments for n/m tending to a positive finite constant.


[Superlinear packet-count companion](../KrityakierneThanatipanonda-RiffleGuessing-SuperlinearPackets-UniformMarginalExpansion-BinomialScoreAllMoments-20261230/README.md): uniform first-order marginal expansion and Binomial(2,1/2) optimum-score convergence when m/n→∞.


[All optimal score moments and global endpoint localization](AllOptimalMoments/README.md). [Unified growing-riffle regime summary](AllOptimalMoments/REGIMES.md) links complete sublinear, critical and superlinear score laws with all positive integer moments.
