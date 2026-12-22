# Strongly aperiodic scope corollary (drop literal zero-step condition)

Dec22, Scope extension; independent internal cold audit passed. Main general finite-range theorem as assembled in [full theorem](theorem.md) assumes p0>0 and support gcd1. Replace both by stronger standard aperiodicity condition on differences:
 \[
 \gcd\{j-k:p_j p_k>0\}=1 .
 \]
For integer centered finite support and both signs, this implies support gcd1 and \(|\phi(t)|<1\) for all t∈[-π,π]\{0}; equivalently maximal lattice span is1, no deterministic residue phase. Allows p0=0, e.g. increments −1,+1,+2 with centered probabilities.

Only explicit uses of p0>0 in main proof stack:
1. Uniform local CLT/Fourier characteristic away zero and strongly aperiodic killed short-block point lower. Under difference-gcd1 exactly same modulus gap; in exponential tilt small fixed q, support unchanged positive probabilities, compact uniform gap. KMT requires bounded centered iid only. All heat/flux/overshoot kernel lemmas use these, no zero-step probability numerically.
2. Deterministic invariant-wave adjacent-time TV argument. Previously decompose increments into mixture containing equal Bernoulli(0,j) for each supported j. Without0: for every pair of support values a,b, choose mixture weight η_ab=2 min(p_a,p_b)>0 of uniform on {a,b}, remaining distribution (if equal full mass, trivial residual). Conditional count of such increments Bin(n,η_ab), their sum = count·a+(b−a) Bin(count,1/2); translation by b−a of this distribution has TV ≤C/(√(count+1)), by binomial unimodality/max atom. Other independent residual convolution cannot enlarge distance; average count via binomial lower-tail gives \(||\mu^{*n}(\cdot-(b-a))-\mu^{*n}||_{\rm TV}\le C_{ab}/\sqrt{n+1}\). Since finite supported differences gcd1, choose finite Bezout integer combination equaling any fixed supported step j; triangle telescoping yields shift by j same O(n^-1/2) (constants model dependent). Average over j to compare consecutive-time distributions. Thus fixed-wave d=o(x) proof unchanged.
3. Terminal/microscopic recurrence symbol nonvanishing: only need \(\sum p_j z^{-j}=1\) on unit circle implies all phases1; support gcd1 implied, centered variance double root canceled by Δ. Resolvent inverse unaffected.
4. Ladder strict height1 construction uses support gcd1 and both signs, not p0. Renewal residual chain self-loop from P(J=1)>0 remains. Actual stationary finite-set tagged return uses expected nonnegative count<1 independent p0. Arithmetic phase mod1 increments exact regardless literal zeros. All actual sine positivity, variance, raw cap, adaptive labels, overshoot seam, harmonic and trim estimates use bounded support, nonempty and tilted moments, not occurrence of a zero child.

Hence once audited, main theorem extends unchanged to fixed strongly aperiodic finite integer support without literal zero tilted atom. No claim for difference-gcd>1 periodic law (separate frontier).
