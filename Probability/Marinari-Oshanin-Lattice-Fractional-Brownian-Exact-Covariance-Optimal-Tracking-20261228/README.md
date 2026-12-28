# Exact-covariance subdiffusive nearest-neighbor fractional-Brownian coin: all concave variance profiles, and covariance versus typical trajectories

Internally audited theorem, 28 December 2026; two independent cold reviews and director reconstruction passed. Source Enzo Marinari and Gleb Oshanin, *Discrete-space and -time analog of a super-diffusive fractional Brownian motion*, Chaos (2025), DOI10.1063/5.0265735, latest arXiv2506.09921v1 https://arxiv.org/abs/2506.09921 and actual text https://arxiv.org/html/2506.09921v1. Lines33–51 define the desired lattice fair ±1 coin with the same covariance function; Eq3 lines66–68 is standard fBm position covariance; lines146–148 explicitly leave subdiffusive lattice analogue open and emphasize local covariance structure. The paper tests both covariance and trajectory resemblance. These are different requirements. Durieu–Wang (2016) already provides ±1 walks with fBm functional limit H<1/2 (mandatory priority below). Our distinct answer is exact equality of every discrete fBm covariance at finite times with stationary ergodic fair ±1 increments, and general concave-profile extension, plus exact anomalous maximal trajectory law showing why covariance alone is insufficient. The accompanying stationary tracker gives pathwise approximation in a different construction. Do not claim a single coin with both exact finite covariance and fBm scaling, or first generic subdiffusive lattice invariance principle.

## 1. General theorem

Let V:N_0→R be increasing concave (nonnegative nonincreasing increments), V(0)=0,V(1)=1, and V(n+1)−V(n)→0. Then there exists a strictly stationary ergodic sign sequence (ε_j)_{j∈Z} with values ±1, Eε_j=0, time-reversal symmetry and sign-reversal symmetry, such that S_n=∑_{j=1}^n ε_j satisfies, exactly for every nonnegative n,m,
 Var(S_n)=V(n), Cov(S_n,S_m)=[V(n)+V(m)−V(|n−m|)]/2.
 In particular for every H∈(0,1/2), choose V(n)=n^(2H). Then the lattice walk has the exact covariance of standard fractional Brownian motion on every integer pair, and its increments have exact discrete fractional Gaussian-noise covariance
 C_H(k)=½[(k+1)^(2H)+(k−1)^(2H)−2 k^(2H)], k≥1; C_H(0)=1.
 This is the finite-difference version of source Eq3, not literally the derivative Eq4 at k=0. Our walk is not Gaussian, as impossible for nontrivial integer-valued positions.

Write q_k=2V(k)−V(k−1)−V(k+1), k≥1. Concavity makes q_k≥0 and telescoping makes ∑ q_k=1. Set Z=∑ q_k/k∈(0,1], and draw a positive integer K with distribution p_k=q_k/(Zk). Thus E K=1/Z. Construct an iid bi-infinite sequence of blocks of length 2K. A block of length 2k is marked by k independent fair signs η_1,…,η_k, giving increment word
 (η_1,…,η_k,−η_1,…,−η_k).
 Pair position i with i+k; all pairs independent conditionally on lengths, within and across blocks. Use the stationary renewal/palm version on Z: the block containing the reference site is length-biased (probability q_k) and the offset is uniform among its 2k sites, both directions beyond the containing block iid ordinary blocks p. This is exactly stationary because it is the discrete suspension of the bilateral iid marked block shift with roof 2K and normalized counting measure on offset. Shift ergodicity follows from inducing on block starts, where the return map is iid Bernoulli; shift-invariant event restricted there trivial, then trivial on entire suspension. No strong mixing assertion (even lengths can retain a parity phase). Time reversal reverses and negates the ordered η signs in every block, leaving their law unchanged; stationary construction invariant under reversing offsets/blocks. Sign reversal obvious.

At any site the conditional law of its increment is fair. At two distinct sites expectation of their product is zero unless paired, when it is -1. For displacement k>0, site0 and site k paired exactly when stationary containing block has half-length k and offset lies in first half, probability q_k/2. Hence E ε_0 ε_k = −q_k/2, E ε_0²=1, and stationarity/reversal gives all lags. The variance of stationary cumulative sums has second differences
 Var(S_{n+1})−2Var(S_n)+Var(S_{n−1})=2E ε_0 ε_n=−q_n.
 Initial values 0,1 are prescribed. Therefore Var(S_n)=V(n) by recurrence, and covariance follows by stationary increments polarization. This is an exact nearest-neighbor construction, not a Gaussian sign discretization or only an asymptotic scaling law.

In fact any even stationary sign covariance with C(0)=1, C(k)≤0 for k≠0 and ∑_{k≥1} (−2 C(k))=1 can be realized by this construction (no extra positivity assumption needed; construction proves positive definiteness). This is the universal class of concave sublinear variance profiles with unit first variance. If the sum is <1, one may add independently scattered unpaired singleton blocks with the remaining site fraction and fair signs, maintaining same construction with appropriate roof law and obtaining all concave profiles with nonnegative terminal variance slope. Explicitly if q_*=1−∑q_k>0 choose mean-block normalization Z'=q_*+∑q_k/(2k) and probability singleton q_*/Z', block2k q_k/(2k Z'), then stationary site fractions are exactly q_*,q_k. This removes even-roof periodicity when q_*>0. The pure fBm case uses no singleton sites.

## 2. Tight fixed-time positions despite diverging exact second moments

In the pure paired-block construction, every complete block has increment sum zero. Thus S_n is the sum of at most two partial block sums (if in same block just one), at most 2K_0+2K_n in absolute value. The half-lengths K_0,K_n of blocks containing the boundary sites both have law q by stationarity, finite a.s. but potentially infinite expectation. Therefore S_n is a tight family without any spatial/time rescaling. For V(n)=n^(2H), S_n/n^H→0 in probability for every fixed macroscopic t>0 (replace n by floor(nt)), and all finite-dimensional distributions of the rescaled path tend to zero. Nevertheless E(S_n/n^H)²=1 exactly at t=1. Non-uniform integrability accounts for all variance. This gives a sharp warning: even exact every-lag covariance and ergodicity do not ensure fBm-like typical displacement. It does not claim all exact-covariance models must behave badly.

## 3. Exact maximal displacement law for this same coin

Set α=2H∈(0,1), β=2−α∈(1,2). Let W be standard Brownian motion on [0,1] and
 M=max(sup_{0≤t≤1}|W_t|, sup_{0≤t≤1}|W_1−W_t|).
 All positive moments finite. For the stationary fBm-covariance renewal coin,
 n^(−1/(2β)) max_{0≤j≤n}|S_j| ⇒ F,
 P(F≤x)=exp(−C_H x^(−2β)), x>0,
 C_H=[α(1−α)/(2β)] E M^(2β).                              (A)
 Consequently the maximum at fBm normalization n^H diverges to infinity in probability, since 1/(2β)−H=(1−α)²/[2(2−α)]>0. Despite every fixed time scaled position tending in probability to zero, the rescaled path is not tight even in supremum norm or Skorokhod J1. Maximal tightness is necessary for J1 path tightness; this is not an assertion about unrelated topologies.

Proof: from second finite differences q_k∼α(1−α) k^{α−2}=α(1−α) k^(−β). Thus ordinary block law p_k=q_k/(Z k) has tail
 P(K>x)∼[α(1−α)/(Zβ)] x^−β,
 and mean block length 2/Z. In a full ordinary block with k fair signs let R_j=∑_{i≤j}η_i, R_0=0. All partial sums in first half are R_j, second half R_k−R_j. Hence maximal absolute displacement from block start is M_k=max_j(|R_j|, |R_k−R_j|). Donsker plus continuous mapping gives M_k/√k⇒M. Uniform tail
 P(M_k/√k>u) ≤ C exp(−c u²)
 follows by |R_k−R_j|≤2 max_i |R_i| and the elementary exponential-martingale maximal inequality for bounded iid signs.

For random ordinary K and its marks, Q=M_K has tail
 P(Q>x)∼[α(1−α)/(Zβ)] E M^(2β) x^(−2β).
 For detail let y=x². The scaled finite measures y^β P(K/y∈dv) converge vaguely on (0,∞) to [α(1−α)/Z] v^(-β−1)dv (direct Riemann sum from p_k). On compact v intervals [a,b] the functions P(M_k/√k>1/√v) tend to P(M>1/√v) uniformly: M distribution continuous since each sup absolute Brownian path and reversed path sup have continuous distributions, and their maximum inherits no atoms; this follows from usual Brownian reflection/exit continuity; uniform convergence of distribution functions when limit continuous. Uniform k→∞ on all k≥a y. Then take limits integrating compact v. Small-v contribution bounded by C y^β∑_{k≤ay} k^(−β−1) exp(−c y/k), tending to zero uniformly as a↓0 (split dyadic ranges k/y). Large-v bounded by C b^−β. Integrate limit via Tonelli:
 ∫_0∞ v^(−β−1) P(M>1/√v)dv = E M^(2β)/β.
 This proves exact tail constant, including random marks dependent on block length.

Mark/length pairs iid across ordinary blocks. The number of whole ordinary blocks in [1,n] divided by n tends a.s. Z/2 by finite-mean renewal SLLN (initial containing block finite a.s.). For deterministic numbers floor((Z/2±ε)n) of ordinary blocks, standard iid extreme limit at scaling n^(1/(2β)) follows from just computed tail. On SLLN event, sandwich random count max between the two deterministic count maxima, which requires no independence of count and rewards. Let ε↓0. This gives exponent and C_H in (A). Initial incomplete block contributes bounded random offset to S_j; divided by scale vanishes a.s. Terminal incomplete block's bound 2K_n has the same tight law scale as K_0, vanishing in probability under growing scale. This justifies transfer from ordinary full-block maxima to full observed path.

## 4. Source/prior status and scope

Durieu and Wang, *From infinite urn schemes to decompositions of self-similar Gaussian processes*, Electronic Journal of Probability21 (2016), DOI10.1214/16-EJP4492, arXiv1508.01506 https://arxiv.org/abs/1508.01506 and direct journal https://projecteuclid.org/journals/electronic-journal-of-probability/volume-21/issue-none/From-infinite-urn-schemes-to-decompositions-of-self-similar-Gaussian/10.1214/16-EJP4492.pdf already gives randomized odd-occupancy ±1 random walks with subdiffusive fBm functional scaling, complementing Hammond–Sheffield superdiffusive random walks. This precedes Marinari–Oshanin by almost a decade. Thus ordinary lattice scaling analogue is prior, not an unresolved universal existence result. Our answer is to exact all-lag covariance, which is stronger as a covariance requirement than asymptotic covariance/scaling but does NOT imply functional limit. The exact stationary renewal matching construction uses standard stationary renewal/Palm, independent marks, and standard marked extremes methodology, none claimed new in themselves. The exact arbitrary concave covariance realization and this explicit covariance/path-law separation with Fréchet constants are the distinct theorem. Companion stationary strong-tracking result addresses the actual trajectory resemblance separately, and no claim of both exact covariance and fBm functional scaling for one law is made.

Current live math repo exact source ID2506.09921 query no hit. Direct latest source and published DOI checked; exact indexed searches source author/ID, stationary Rademacher fGn anti-correlations matching, and WRS/Diderot/EvidencePress/certXiv/AIProofWatch filters found source and classical prior Durieu–Wang, no exact same marked renewal matching covariance theorem. Direct live WRS (13,646 works/13,837 indexed PDFs), Diderot (330 papers), Luminary (802 papers) source ID and exact phrases returned no matching answer; broad fractional Brownian titles were inspected. Priority remains provisional. No empirical claim, no first fBm approximation or first renewal model claim, no external review or accepted-priority claim.
## Companions

- [Stationary optimal strong tracker](Optimal-Stationary-Tracker.md)
- [Same tracker exact asymptotic covariance](Tracker-Power-Law-Covariance.md)
