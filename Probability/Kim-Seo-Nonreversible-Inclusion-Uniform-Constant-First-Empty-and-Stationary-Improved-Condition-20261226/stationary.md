# Improved stationary condensation criterion for arbitrary positive nonreversible inclusion rates

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `652e383398f8a05ba69b22cd074628e1e528d368619339ba08fd57d0e615a081`. No external review or settled priority.

Internally audited companion to the first-empty constant-time theorem (exact SHA256 67d98b2f3c574219d15ec96aa33d2c9adc7d7769ad807332ab328d0fb2085af8), December 26, 2026. Independent internal mathematical reviews passed.

## 1. Source and theorem

S. Kim and I. Seo, *Condensation and metastable behavior of non-reversible inclusion processes*, CMP382 (2021) 1343–1401, DOI10.1007/s00220-021-04016-y, arXiv:2007.05202. In the source's fixed finite set S with strictly positive distinct-pair rates (UP), generator Eq(2.1) is
\[
L_N=L_N^{(0)}+d_N L_N^{(1)}
\]
where the two jump rates i→j are η_iη_j r(i,j) and η_i r(i,j), respectively. Their Theorem3.15 proves μ_N(E_N)→1 under \(d_N N^{|S|+2}(\log N)^{|S|-3}\to0\), with \(E_N=\{\eta:\exists i,\eta_i=N\}\) and μ_N the unique stationary law for d_N>0. Their Remark3.16 conjectures the optimal condition \(d_N\log N\to0\).

**Theorem.** For every fixed S, |S|≥2, and strictly positive distinct-pair rates r, there exist c,C>0 depending only on S,r such that for all \(N\ge2\) and \(0<d_N N\le c\),
\[
1-\mu_N(E_N)\le C d_N(1+\log N).
\]
In particular full pure-state condensation holds whenever \(d_N N\to0\) (and even whenever \(\limsup d_N N<c\)). This improves the source's polynomial condition for arbitrary positive nonreversible rates, with quantitative off-condensate mass. It still does NOT prove their full \(d_N\log N\to0\) conjecture when \(d_N N\) grows. The source's existing consequences conditional on condensation (e.g. Theorems3.10,3.12,3.13 under their respective additional assumptions) may now be used in this larger sufficient regime, but we claim no new dynamical limit beyond that.

## 2. Uniform absorption in the zero-immigration chain

At d_N=0, a jump can only move between already occupied sites. Supports never increase. The set E_N of pure states is absorbing. For any support subset R of size≥2, all distinct-pair rates on the induced set R are still strictly positive. Apply the companion's constant-time first-empty theorem to the d_N=0 chain on that induced site set until its support first shrinks. Its uniform expected time is bounded by some finite C_R, independent of N and initial positive R occupancy. There are only finitely many subsets R, and at most |S|−1 support reductions before a pure state. The strong Markov property and conditional expectations therefore give
\[
h_N(\eta):=E_\eta^{(0)}\tau_{E_N}\le (|S|-1)\max_{R:\,|R|\ge2}C_R=:C_0
\]
for all η,N. On E_N, h_N=0. By the elementary finite-state first-step equation (or stopped Dynkin formula) it satisfies
\[
L_N^{(0)}h_N=-1_{H_N\setminus E_N}.
\tag{1}
\]
Indeed at any nonpure state its positive total rate gives holding expectation plus average successor h_N; at pure states the generator vanishes. No transition of the positive-d chain is used in defining h_N.

## 3. Sharper expected absorption from a one-mutant configuration

Suppose a pure state at i sends one particle to j≠i, yielding occupation N−1 at i and one at j. Under d=0 these two sites stay the only possible occupied ones until absorption. With k particles at j, the count jumps to k+1 at rate \(k(N-k)r(i,j)\), and to k−1 at rate \(k(N-k)r(j,i)\). Its embedded walk on {0,…,N} has fixed probabilities p=r(i,j)/(r(i,j)+r(j,i)), q=1−p, absorbed at 0 or N. Mean holding at k is \(1/[k(N-k)(r(i,j)+r(j,i))]\). Let G_N(1,k) be its expected visits to k before absorption, starting at1. Then
\[
h_N((N-1)e_i+e_j)
=\sum_{k=1}^{N-1}\frac{G_N(1,k)}{k(N-k)(r(i,j)+r(j,i))}.
\tag{2}
\]
Tonelli and conditional holding expectation justify the sum.

If p≠q, after any visit to k the probability of not returning before absorption is at least |p−q|: couple the embedded walk to the infinite nearest-neighbor walk on Z, whose probability of never returning after its first step equals |p−q| by the ordinary gambler's ruin computation (the finite interval can only kill sooner). Thus even started at k the expected visits are at most |p−q|^{-1}, and from 1 no larger, by the strong Markov property. Equation (2) is then at most C_{ij} Σ_{k=1}^{N-1}[k(N-k)]^{-1}=2C_{ij} H_{N-1}/N.

If p=q=1/2, the probability from1 to hit k before0 is 1/k, and the probability starting at k to exit the interval before another visit to k is (1/2)(1/k+1/(N-k)): condition on first step toward either endpoint and apply fair gambler's ruin on the corresponding interval. Therefore expected visits starting at1 are
\[
G_N(1,k)=(1/k)\{(1/2)(1/k+1/(N-k))\}^{-1}=2(N-k)/N.
\]
Substituting in (2) also yields \(C_{ij}H_{N-1}/N\).

Because S is fixed, maximize finitely many constants C_{ij}, including exactly fair pairs separately, to get
\[
\sup_{i\ne j}h_N((N-1)e_i+e_j)\le C_1(1+\log N)/N.
\tag{3}
\]
For N=2 this computation includes the lone interior count. No lower bound on asymmetry across a family of changing rate matrices is asserted.

## 4. Stationary perturbation identity

For d_N>0, μ_N is the given unique invariant probability of the irreducible finite chain. From (1),
\[
0=E_{\mu_N}[L_Nh_N]
=-\mu_N(H_N\setminus E_N)+d_N E_{\mu_N}[L_N^{(1)}h_N].
\]
As h_N≥0 bounded by C_0, every nonpure jump difference h_N(η')−h_N(η)≤C_0 and the total linear movement rate is \(\sum_{i\ne j}\eta_i r(i,j)\le(s-1)r_{\max} N\). Consequently on nonpure states \(L_N^{(1)}h_N\le C_2 N\). On a pure state at i, the only linear jumps are to a one-mutant configuration (N−1 at i, 1 at j) at rate N r(i,j), and h_N of the pure state is zero. By (3), uniformly on E_N,
\[
L_N^{(1)}h_N\le C_3(1+\log N).
\]
Write \(a_N=\mu_N(H_N\setminus E_N)\). Combining gives
\[
a_N\le d_N C_3(1+\log N)(1-a_N)+d_N C_2 N a_N
\le d_N C_3(1+\log N)+ d_N C_2 N a_N.
\]
For \(d_N N\le1/(2C_2)\) (with trivial interpretation if C_2=0), absorb the last term to get \(a_N\le2 C_3 d_N(1+\log N)\). This proves the theorem. No approximation to stationary measure or reversible formula is used, and the test function is the exact zero-immigration absorption expectation, not a coupling assumed to hold under positive immigration.

## 5. Source and priority scope

Direct source arXiv2007.05202 Eq(2.1) and Definition2.3 of pure-state condensation confirmed PDF index6–7; Theorem3.15 / Remark3.16 PDF index19. The zero-immigration expected hitting equation and biased/fair gambler's ruin are standard; the meaningful improvement follows from the new uniform first-empty Lyapunov bound in the preceding candidate. Conventional direct searches and live repo source gate from that candidate did not locate this stronger stationary condition; specialist priority remains provisional. No full optimal criterion, no changing site set or vanishing r_min, and no new metastable rate formula are claimed. No external publication or contact.