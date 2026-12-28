# A pair-sampling versus distinct-record benchmark for Erdős #604

This is a sharp-grid calibration and negative proof-route result, not an unrestricted pinned-distance theorem. Take P=[m]^2, n=m², L=log(2n). For distinct pair (x,y) let K count points at distance |x−y| from x; records are occupied (x,R) with squared radius R>0, multiplicity k. Set M(u)=Σ_records k^u. Classical sum-of-two-squares arithmetic (prime-power formula [DLMF §27.13](https://dlmf.nist.gov/27.13), [Wirsing](https://doi.org/10.1007/BF01351892)) and geometric comparisons in [ear-lower](ear-lower.md) give, for fixed u≥0,

M(u) ≍ n² L^{2^{u−1}−1}.

Indeed k≤r₂(R), R≤2n; for 1≤R≤n/9 every represented radius has each pin at least r₂(R)/4 and at most r₂(R) targets. Choose the longer available side along each coordinate. The multiplicative function (r₂(R)/4)^u on represented radii has split-prime first coefficient 2^u, inert-prime first coefficient zero, with tame prime-power terms, yielding Σ_{R≤X} ≍ X(log X)^{2^{u−1}−1}. Restricting to short radii gives the same moment comparison for either sign of fixed u. This is the classical moment input, not claimed new.

A uniformly sampled ordered distinct pair has E K^t=M(1+t)/M(1) for t near zero. Log-moment exponent has slope log2 at zero; Markov with small fixed positive and negative t gives log K/log L→log2 in probability. In particular for fixed A>0,

Pr_pair(K≤A√L)≤A^{1/2} L^{1/4} M(1/2)/M(1)=O_A(L^{1/√2−3/4})→0.

Uniformly sampled distinct occupied records instead have E k^t=M(t)/M(0). Positive t proves almost all records have k≤L^{b+ε}, b=(log2)/2≈0.347. Restricting to short radii, moments for either sign prove log k/log L→b; the short records are a positive fraction of all records by the u=0 comparison. For fixed 0<ε<1/2−b the records k≤L^{b+ε} carry (1−o(1)) of records but pair mass O(L^{b+ε−1/2}); short records in band [L^{b−ε},L^{b+ε}] supply Ω(L^{b−ε−1/2}) pair mass. Thus a positive fraction of ordered pairs at fixed square-root-log cutoff is impossible even for the grid. Does not contradict larger-cutoff estimates. The exact reciprocal identity E_pair(1/K)=M(0)/[n(n−1)] explains why distinct-record weighting matters. No general arbitrary planar point-set bound or novel number-theoretic moment assertion.

Independent mathematical audits: [analysis](Grid-Record-Audit-Analysis.md) · [director](Grid-Record-Audit-Director.md). Prior [Zou candidate](https://www.proofforum.org/abs/PF:2026.000053) not externally validated; no first claim.
