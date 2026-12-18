# Redundant decoded evidence pays the nonlinear K8 conditioning debit

Independently audited, December 18, 2026. Primary context [Pohoata–Zakharov](https://arxiv.org/abs/2411.13395); core weighted ordering from [3494, §3](https://github.com/blakestone-x/math/blob/6534e41673c745cbd6bf8b8bc681c57269be3eec/Katz-Tao/simplicial-kakeya-and-graph-exponents-3494/theorem.md). No unrestricted solution, novelty guarantee, or external review claim.

Use the K_n weights with n≥7, anchor and singles 1, pairs c=6/(n−1), and four unit-weight satellite rows per edge. The core variables X,Y_i may have arbitrary finite joint rational law. A fresh variable D_e may be rational or, for an integer core, cyclic-valued modulo an edge-specific positive integer p_e; in the latter case evaluate the satellite row U_{e,F}=D_e+R_F modulo p_e, where R_F=X+∑_{i∈F}Y_i. Let G be the weighted row-entropy sum minus 4H(Y,D)+H(X|Y,D), subtracting the entire last expression.

**Theorem.** Let B=(B_1,…,B_k) be any deterministic function of the vector D. For each edge e let I_e be a set of latent indices whose complete subtuple B_{I_e} is separately recoverable from D_e. For each i let W_i be the sum of weighted **distinct** core face labels occurring as F⊆e for some e with i∈I_e; a face in several such edges counts once. In any fixed ordering of the components put h_i=H(B_i|B_{<i}). Then
\[
G\ \ge\ \sum_i(W_i-4)h_i +4\,\operatorname{TC}(D\mid X,Y,B)
 +\sum_{e,F\subseteq e}\left[I(U_{e,F};R_F)+I(U_{e,F};X,Y\mid R_F,B)\right]
 -3I(X;D\mid Y,B).
\]
In particular, if every positive-entropy latent increment is locally decoded on at least two distinct edges, and D is independent of X conditional on (Y,B), the fixed-weight inequality holds with no affine-support assumption and no independence among core coordinates or among the residual fresh coordinates. The smallest weight union of two distinct edges is 1+3+2c>4. More generally excess weighted redundancy or conditional row information pays any remaining anchor leakage explicitly.

**Proof.** Scale the core weights by 1/4. They are decreasing under inclusion, and the total unscaled hit weight of a set of s core vertices is
s+c[binom(n,2)−binom(n−s,2)]=4s+3s(n−s)/(n−1)≥4s.
The entropy-ordering inequality of 3494 therefore gives, conditionally on each B value and then by the chain rule,
\[
\sum_F w_F H(R_F)\ge4H(Y\mid B)+H(X\mid Y,B)+\sum_F w_F I(R_F;B).
\]
For a satellite, translation by R_F is invertible on the fresh alphabet, including the cyclic case:
\[
H(U_{e,F})=I(U_{e,F};R_F)+H(B_{I_e}\mid R_F)+H(D_e\mid R_F,B_{I_e}).
\]
The last term is at least H(D_e|R_F,B), which equals H(D_e|X,Y,B)+I(U_{e,F};X,Y|R_F,B). Summing its first part across all four faces per edge gives 4H(D|X,Y,B)+4TC(D|X,Y,B).

For each component i, assign each core face in its distinct union to one edge having i∈I_e and F⊆e, in weight w_F≤1. Expansion of I(R_F;B) as a chain supplies I(R_F;B_i|B_{<i}) once for each assigned F. The satellite conditional chain supplies at least H(B_i|R_F,B_{<i}) for its assigned mass: the actual term conditions only on earlier components in I_e and the same R_F, so it is no smaller. No satellite chain term is spent twice, and every unused term is nonnegative. This pair pays exactly h_i, giving total ∑ W_i h_i.

Since B is a function of D, 4H(Y,D)=4H(B)+4H(Y|B)+4H(D|Y,B), and H(X|Y,B)−H(X|Y,D)=I(X;D|Y,B). Subtract this target from the obtained lower bound. The 4H(D|X,Y,B) contribution then leaves exactly −3I(X;D|Y,B), proving the claim.

**Native integer examples.** Choose arbitrary finite-valued dependent integer X,Y and any finite jointly distributed latent labels B. For each e encode a chosen subtuple of the B_i into a residue R_e in {0,…,p_e−1}. Set D_e=R_e+p_e N_e, where the integer quotients can have arbitrary joint law given (Y,B) provided that this conditional law is independent of X. The theorem applies whenever every new latent component is assigned to two distinct edges. It allows different encoding alphabets/moduli across edges, arbitrary nonlinear dependence of B on (X,Y), and correlated residual noise. This is not an affine-hyperplane label construction. For example, let X uniform on {0,…,2N−1}, Y_i independent uniforms on {1,…,N} independent of X, B=X mod 2, and D_e=B+2N_e with independent N_e uniform on {1,…,N}. Both B fibers have full rational affine span; conditioned on each B value the independent coordinate supports each have N points, so any proper affine hyperplane has probability ≤1/N. This bound persists unconditionally and any hyperplane-valued label has information cost at least log₂ N by the support/KL argument. Yet the one-bit redundant label here gives W_1=4n+1 and certifies G≥4n−3. This example does not purport to defeat all compensated high-information certificates.

**Exact quotient reformulation.** Over integer core variables the original full fixed-weight inequality is equivalent to testing all edge-specific cyclic fresh variables and reducing only the satellite rows modulo their own cyclic moduli. In one direction, for any cyclic joint law, lift representatives D_e∈{0,…,p_e−1} via D'_e=D_e+p_e N_e with independent uniform N_e∈{1,…,M} independent of the entire law. Then H(Y,D')=H(Y,D)+m log M and the anchor conditional entropy is unchanged since D' bijectively encodes the residue/quotient vector. For a satellite, its residue remains U_{e,F}; conditioned on the original variables its quotient is a uniform interval of length M shifted by a bounded integer. Its quotient support is contained in at most M+C consecutive integers, hence
H(U'_{e,F})=H(U_{e,F})+\log M+o(1).
The 4m log M cancel; let M→∞. Conversely choose each p_e so large that reduction is injective on the support of that edge's D_e and on each of the four satellite supports separately; then no entropy changes. This is an equivalence, not a proof for arbitrary cyclic laws.

The exact residue-anchor case D_e=−X mod p_e follows by letting the common latent be the prime-power digits of X modulo lcm(p_e): write each prime-power residue in base p; a modulus with exponent a at p decodes its first a base-p digits, and the union recovers all. If each prime power at the maximum exponent in the lcm occurs in at least two edges, all digits are redundantly decoded. If some digits occur only once their per-digit weight is 3+c, and the theorem quantifies their precise deficit in this allocation, rather than asserting failure of K8.


**Comparison to direct recoverability (3615).** [Batch 3615, §1](https://github.com/blakestone-x/math/blob/6a41f2683362c59e95212fb0185aeb198ff85905/Katz-Tao/recoverable-latent-k8-and-sharp-copula-loss-3615/theorem.md) lifts a verified fiber bound via recovery from individually measured rows. Here the useful data can instead be recoverable only from a pair (R_F,U_{e,F}); the unused conditional entropy of U pays for that recovery without claiming U individually reveals B. These distinctions can be exact. Take p_e=2 on all edges, independent even-valued integer Y_i, X a fair bit, and B obtained from X by flipping with probability 1/2−ε for 0<ε small. Take D_e=B for every e. Each satellite U_{e,F}=X+B mod 2 is independent of B, since X is fair and its independent flip is X+B; each core row's information about B is at most I(X;B). Thus as ε decreases, all direct evidence weighted together is at most (4n+1)[1−h_2(1/2−ε)]<4, insufficient to pay the unit latent's 4-bit debit by same-label row information alone, while conditional on B all D are constant and our W=4n+1 has ample slack. This comparison does not exclude other labels or alternate estimates in earlier methods. The quotient lift above transfers the comparison arbitrarily closely to native rational laws.
