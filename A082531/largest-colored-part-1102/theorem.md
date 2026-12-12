# A082531: largest colored part, a log-log shift, and a Poisson law

This extends the specific model in [batch 1101](https://github.com/blakestone-x/math/blob/cd0fafd14c353affb2e5cf404b77f6ed24524d23/A082531/eta-compositions-1101/theorem.md). An object of total weight N=n+1 for A082531(n) comprises two counters of weights 1 and 4 and an ordered word of positive parts. Let H(z)=1/((1−z)(1−z⁴)), let G(z)=(E(−z)−1)/z from the Euler product, and let W=1−GH, so size m has W_m nonnegative colors. Largest part below refers only to the word, not the two counters. Counts are for a uniform random object in this model, not a model-independent statistic of the scalar sequence.

**Theorem.** The color multiplicities satisfy W_m=m/4+O(√m). Let ρ be the positive solution W(ρ)=1, μ=ρW′(ρ), κ=−log ρ, and c=ρ/[4(1−ρ)]. Write
b_N = [log N + log log N + log(c/(μκ))]/κ.
In a uniform weight-N object, let X_(N,L) count word parts strictly greater than integer L. If L=L(N)→∞ and N(c/μ)Lρ^L→λ<∞, then X_(N,L) converges in law to Poisson(λ). In particular along a subsequence with {b_N}→θ,
Pr(max word part ≤ floor(b_N)+j) → exp(−ρ^(j−θ))
for every fixed integer j. There is a log-log shift and a lattice phase, not a continuous Gumbel limit. Numerically ρ≈0.67933437 and μ≈8.74543652; exact definitions are used in the proof.

## Color asymptotic

In the pentagonal-prefix notation of batch 1101, put u_k=k(3k−1)/2−1 and v_k=k(3k+1)/2−1. The two successive intervals from u_k to u_(k+1) have lengths k and 2k+1. On the four pairs of intervals for k=t,t+1,t+2,t+3, t≡1 mod 4, the cumulative sums s_m are respectively (1,0), (−1,−2), (−3,−2), (−1,0). The sum of s_m over the full block is −12t−26 and its length is 12t+22. On a fixed residue modulo 4, each of the eight intervals contributes a quarter of its full sum plus O(1), so the block sum on that residue is minus one quarter of its length plus O(1). There are O(√m) completed blocks before m and the final partial block has length O(√m). Consequently the progressions of s_i up to m have sum −m/4+O(√m), uniformly in the chosen residue. Since W_m is the negative of the progression sum of residue m mod 4 for m>0, the estimate follows.

The tilted tail T_L=∑_(m>L) W_m ρ^m satisfies T_L=c Lρ^L(1+O(L^(-1/2))), by summing mρ^m and the square-root error. In particular ρ and W′(ρ) from batch 1101 are enough to determine the log-log centering.

## Marked pole and probability limit

Let R_L(z)=∑_(m>L) W_m z^m. The marked generating function is
H(z)/[1−W(z)+(1−u)R_L(z)].
Its Nth coefficient divided by the coefficient at u=1 is the pgf of X_(N,L). Choose a fixed circle |z|=R with ρ<R<1 enclosing no other zero of 1−W (available by the strict dominant-pole result of batch 1101), avoiding the circle's zeros. Uniformly for u∈[0,1], R_L and its derivative go to zero on this disk, or on a slightly larger fixed disk within 1. Rouché yields one simple zero ρ_L(u) in the disk and convergence to ρ. It is real by uniqueness and conjugation, and positive for large L. On the real interval, the mean value theorem gives ρ_L(u)−ρ=(1−u)T_L/(W′(ρ)+o(1)), uniformly in u; the error is proportional to (1−u)T_L, including u=1.

The pole contributes A_L(u)ρ_L(u)^(−N), where A_L(u)=H(ρ_L(u))/[ρ_L(u)(W′(ρ_L(u))−(1−u)R′_L(ρ_L(u)))] tends uniformly to H(ρ)/μ. After subtracting the pole, the analytic remainder has bounded modulus on |z|=R uniformly, by the positive lower bound for the original denominator there and the root's fixed separation from the circle. Thus its coefficients are O(R^(−N)) uniformly. Taking the ratio gives pgf limit exp((u−1)λ) for u∈[0,1] whenever NT_L/μ→λ. The pgf continuity theorem gives Poisson convergence. For the maximum use u=0 and L=floor(b_N)+j; then N(c/μ)Lρ^L tends to ρ^(j−θ). Empty word can have maximum zero; it does not affect these large cutoffs.


## Verification and context

Run `python3 verify.py` for direct literal-product checks, exact prefix-block identities and independent marked-composition counts. These finite checks are not inputs to the asymptotic proof. Related general large-part laws are classical; see [Flajolet and Sedgewick](https://algo.inria.fr/flajolet/Publications/FlSe03.pdf#page=89) and [Bender and Gao](https://doi.org/10.1017/S0963548314000315). The contribution here is the color asymptotic, constants and lattice phase for this A082531 model, not another closure of the sequence's original conjecture.
