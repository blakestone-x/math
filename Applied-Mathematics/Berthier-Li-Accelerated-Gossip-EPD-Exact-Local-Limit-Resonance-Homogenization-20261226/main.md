# Accelerated gossip and EPD scaling: exact unsmoothed local limit, universal low-frequency theorem, and full coefficient-conjecture counterexamples

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `fb3c8c5e6f56c198f770642e4ec85055dbe760f2ef165fed85fee42f27fa1d2d`. 


Candidate 26 Dec2026. Source Raphaël Berthier and Mufan (Bill) Li, *Acceleration of Gossip Algorithms through the Euler–Poisson–Darboux Equation*, IMA J. Appl. Math.87 (2022)985–1009, DOI10.1093/imamat/hxac029, arXiv:2202.10742v2 (18 July 2025), https://arxiv.org/pdf/2202.10742. Direct primary §3.2 equations (11),(12) state only mass preservation a_n+b_n−c_n=1 and a_n→2, c_n=1−(d+1)/n+o(1/n). §4.2 Remark1 explicitly conjectures unsmoothed squared local limit for the Jacobi iteration, and Remark3 conjectures other recurrences satisfying (12) obey same asymptotic properties and full EPD scaling. Theorem3 already gives weak signed measure convergence, Theorem4 sinc-smoothed local theorem, Corollary1 exact scaled squared norms for Jacobi. We prove Remark1 from those credited results, disprove literal Remark3 even with recurrence orthogonality measure supported on [-1,1], and give a full universal low-frequency Mehler–Heine theorem with precise stability conditions needed to recover full limits. The coefficient asymptotics for orthogonal polynomial endpoint behavior are related to Aptekarev 1993, cited by source; the low-frequency proof here is an elementary discrete integral argument and does not claim priority over all Mehler–Heine literature. Generic signed high-frequency stability is the issue. Direct repository exact ID 2202.10742 returned zero; conventional title/author and exact remarks/conjecture queries found source, thesis and journal, no matching solution/counterexample. Specialist priority provisional. No implementation benchmarks or external acceptance claim.

## 1. Setup and statements

Let d≥1, ω a nonnegative finite-support probability kernel on Z^d, centered and with positive definite covariance Q=Σ_v ω(v) vv^T, exactly source §2. For source Jacobi theorem additionally assume symmetric and aperiodic as in §4.2. The general signed recurrence initialized from x_0=δ_0, x_1=a_0 ω+b_0 δ_0, a_0+b_0=1, is
  x_(n+1)=a_n ω*x_n+b_n x_n−c_n x_(n−1), n≥1,
  a_n+b_n−c_n=1, a_n→2, c_n=1−(d+1)/n+o(1/n).      (1)
a_n,b_n,c_n real; no positivity assumption on b_n in source. We will even provide fixed sign examples with positive a_n,c_n. Let p_0(λ)=1, p_1(λ)=a_0 λ+b_0, p_(n+1)(λ)=(a_n λ+b_n)p_n(λ)−c_n p_(n−1)(λ), so Fourier x̂_n(θ)=p_n(ω̂(θ)). All p_n(1)=1, mass preserved. Finite support of ω implies all x_n supported in [-Rn,Rn]^d for fixed R.

Let f=1_E/|E|, where E=Q^(1/2)B_d(0,1) is the covariance ellipsoid (boundary choice immaterial below), volume |E|=√det Q · |B_d|. Source EPD fundamental solution is u(t,y)=t^(−d) f(y/t), t>0. Results:

(A) The Jacobi algorithm of source (13)–(16) satisfies the full unsmoothed local limit requested in Remark1:
  Σ_v |x_n(v)−u(n,v)|²=o(n^(−d)).                        (2)
We use source Theorem3 + Corollary1, not a new proof of those results.

(B) For every recurrence (1), for all complex κ and t≥0,
  p_(floor(nt))(1−κ/n²) → F(t,κ)
   = Σ_{j≥0} [ (−κ t²/2)^j/(j! (1+d/2)_j) ],            (3)
uniformly for t and κ in compact sets (also allows κ_n→κ). This is the source's Mehler–Heine edge scaling, with F(0,κ)=1. In particular for all θ∈R^d,
  x̂_(floor(nt))(θ/n)→ ∫ e^(iθ·y)u(t,y)dy, t>0.
No positivity or aperiodicity needed for this Fourier assertion, only centered finite support and full Q as stated.

(C) The signed weak scaling of source Theorem3 for all t>0 is, under (1), equivalent to sup_n Σ_v |x_n(v)|<∞. Furthermore unsmoothed squared local convergence (2) is equivalent to the exact scaled norm convergence
  n^d Σ_v x_n(v)² → |E|^(−1).                            (4)
Uniform boundedness alone is not asserted to imply (4). These are necessary and sufficient stability/energy criteria, not external spectral conjectures.

(D) Literal Remark3 is false. For every d≥1 and any fixed α∈(0,1), explicit (1) with a_n,c_n>0 on a centered symmetric aperiodic finite-range lazy nearest-neighbor kernel has |p_n(0)|≥exp(c n^(1−α)) for all large n, and hence signed weak and local scaling fail. Strong version: there are such divergent examples with b_n≤0 for all n, for which p_n genuinely form an orthogonal polynomial sequence of a probability measure supported on [-1,1], and exponential-in-n^(1−α) growth holds along a subsequence. Even an O(1/n) bound on |a_n−2| cannot ensure convergence (an arbitrary polynomial-growth variant below). Thus the source's low-frequency heuristic is right, but does not control full signed or squared local limits, even when the recurrence is a genuine compact-support orthogonal polynomial sequence.

## 2. Proof of Remark1 using Hilbert-space norms

Let C_(n,v)=v/n+[0,1/n)^d be the half-open mesh cells (using a centered cell convention yields identical conclusion), and form piecewise constant functions X_n(y)=n^d x_n(v) on C_(n,v). Their support lies in a fixed compact set K slightly larger than [-R,R]^d. Source Corollary1 gives
  ||X_n||²_L2 = n^d Σ_v x_n(v)² → 1/|E|=||f||²_L2.
Source Theorem3 at t=1, ε=1/n gives weak signed measures Σ_v x_n(v) δ_(v/n)⇒f(y)dy. For any continuous test φ on a slightly larger compact, the difference between ∫φ X_n and Σ_v φ(v/n)x_n(v) is bounded by the modulus of continuity of φ at √d/n times Σ_v |x_n(v)|. This sum is uniformly bounded by Cauchy–Schwarz, support O(n^d), and scaled norms just established. Consequently X_n converges distributionally against continuous compact tests to f. It converges weakly in L² as well: all supports fixed compact, norm uniformly bounded, continuous tests dense in L² on that compact, so approximation transfers to every L² test. Weak convergence plus convergence of Hilbert-space norms implies ||X_n−f||_2→0.

Define F_n(y)=f(v/n)=n^d u(n,v) on C_(n,v). The ellipsoid boundary has Lebesgue measure zero, so f(v/n)→f(y) for a.e. y, bounded by 1/|E| with support in fixed compact. DCT gives ||F_n−f||_2→0. Hence ||X_n−F_n||²_2→0; this is exactly n^dΣ_v |x_n(v)−u(n,v)|², proving (2). No delicate Fourier inversion/sinc tail needed; this argument resolves the literal source Jacobi uniform-density setting. For a singular general EPD profile at the boundary, statements about arbitrary point samples require separate care and are not claimed here.

## 3. Universal Mehler–Heine theorem via a discrete Volterra kernel

For n the scaling parameter put λ_n=1−κ_n/n², where complex κ_n→κ (bounded). Let z_j^{(n)}=p_j(λ_n), drop superscript within calculations. From (1) mass preservation,
  z_(j+1)−z_j=c_j(z_j−z_(j−1))−(κ_n/n²)a_j z_j, j≥1,
  z_1−z_0=−(κ_n/n²)a_0, z_0=1.
Define C_(j,ℓ)=Π_(r=j+1)^(ℓ−1)c_r for ℓ≥j+1, empty product1. Iterating difference and summing gives the exact Volterra equation
  z_m=1−(κ_n/n²) Σ_(j=0)^(m−1) a_j z_j K(j,m),
  K(j,m)=Σ_(ℓ=j+1)^m C_(j,ℓ).                           (5)
Some finitely many initial c_r can be arbitrary real, including zero/negative. For large r c_r>0, log c_r=−(d+1)/r+o(1/r). Choose q∈(1,d+1). Then for all j<ℓ, using harmonic sum and absorbing finitely many initial factors into a fixed constant,
  |C_(j,ℓ)|≤C ((j+1)/ℓ)^q,
  Σ_(ℓ=j+1)^∞ |C_(j,ℓ)|≤C'(j+1).                      (6)
This remains true if a product vanishes. In particular coefficients a_j uniformly bounded, and for m≤nT,
  |z_m|≤1+(C/n²)Σ_(j<m)(j+1)|z_j|.
Discrete Gronwall follows directly by comparing with the product Π_(j<m)(1+C(j+1)/n²) ≤exp(C_T), so sup_{m≤nT}|z_m| uniformly bounded. The iterated first difference bound
  |z_m−z_(m−1)|≤(C/n²)Σ_(j<m)|C_(j,m)|≤C_T(m/n²)
uses (6), hence piecewise linear interpolation z^(n)(t) at t=m/n is uniformly equicontinuous and bounded on [0,T], including at0. Uniform compactness by Arzelà–Ascoli.

For j/n∈[η,T], ℓ/n between j/n and T, η>0 fixed, the product asymptotic
  C_(j,ℓ)= ( (j/n)/(ℓ/n) )^(d+1) +o(1)                 (7)
holds uniformly as n→∞. The harmonic log approximation is uniform away from0, and the sum of the o(1/r) remainders is bounded by their uniform relative supremum on r≥ηn times O(log(T/η)), tending zero. Empty/single-step endpoints also obey the estimate. Therefore for j≥ηn, m≤nT,
  K(j,m)/n → ∫_(j/n)^(m/n) ((j/n)/r)^(d+1)dr
uniformly by Riemann approximation on compact away from0; a_j→2 uniformly there. Along any uniformly convergent subsequence with limit g(t), equation (5) becomes on [η,T] inner j≥ηn the corresponding Riemann integral. Omitted j<ηn contribution bounded by C n^(−2)Σ_(j<ηn)(j+1)=O(η²) using (6). In the limit the same small-s contribution bounded O(η²), because ∫_s^t(s/r)^(d+1)dr≤s/d. Let η→0. This yields
  g(t)=1−2κ∫_0^t g(s) ∫_s^t(s/r)^(d+1)dr ds.            (8)
Uniqueness among continuous functions on [0,T] follows from the integral bound ≤s/d and ordinary Gronwall (difference of two solutions bounded by constant∫_0^t s |difference(s)| ds, with zero inhomogeneity). Hence every subsequence has the same limit. Interpolation and floor values differ uniformly O(1/n). From (8) differentiating for t>0,
  g'(t)=−2κ t^(−d−1) ∫_0^t s^(d+1)g(s) ds,
  g''(t)+(d+1)/t · g'(t)+2κg(t)=0,
with g(0)=1 and g'(t)=O(t) as t↓0. The entire power series in (3) solves this ODE and initial condition: second-order coefficient factor 2j(2j+d)=4j(j+d/2), so the recurrence is exactly a_j=−κ a_(j−1)/(2j(j+d/2)). It also solves (8) by termwise integration, and uniqueness identifies g=F. Compact-uniform dependence on κ follows by the same proof with arbitrary convergent sequence κ_n on a compact and continuous dependence of this entire series, ruling out any subsequence violating uniformity. This recovers Mehler–Heine asymptotics p_n(cos(z/n)) for complex z by κ_n=n²(1−cos(z/n))→z²/2. No assumption of orthogonality is used.

For centered finite-support ω, ω̂(θ/n)=1−θ^T Q θ/(2n²)+O(n^(−3)) for fixed θ, complex if nonsymmetric. Substitution gives F(t,θ^TQθ/2). This is Fourier transform of uniform ellipsoid density u(t,y): for uniform unit ball B_d, rotational symmetry and slicing (or beta integral of even coordinate moments) gives
  E exp(i r X_1)=Σ_{j≥0} (−r²/4)^j/[j!(1+d/2)_j].
For completeness E X_1^(2j)=(1/2)_j/(1+d/2)_j, by integrating density proportional to (1−x²)^((d−1)/2), and (1/2)_j=(2j)!/(4^j j!). Put r=t√(θ^T Qθ) and obtain (3). These facts establish universal Fourier convergence under source coefficient assumptions even for our unstable examples below.

## 4. Exact criteria for signed weak and squared local limits

Weak signed measures are interpreted against bounded continuous tests (or continuous tests on common compact support). Necessity of TV uniform boundedness follows by uniform boundedness principle applied to the bounded linear functionals on C(K) at t=1, where K is a compact containing all scaled supports. Their operator norms are total variation Σ_v |x_n(v)|, since distinct lattice atoms and real masses. Conversely with this bound, Fourier convergence just proved yields weak convergence at t=1: finite linear combinations of characters exp(iθ·x) are dense in C(K) by complex Stone–Weierstrass (closed under conjugation and separate points), so approximation uniform in measures by TV bound. Any ε→0 and fixed t>0 gives m=floor(t/ε), εm→t. Scaled positions ε v arise by dilation of v/m by εm; continuous test comparison is uniform on compact, total variation bound same. Hence weak convergence to uniform t-ellipsoid u(t,y) for all t, and the converse from t=1. No probability-law Lévy theorem for arbitrary unbounded signed variations is used.

If (4) holds, finite support and Cauchy–Schwarz imply uniform TV, hence weak convergence by preceding paragraph. Then the identical piecewise-cell Hilbert argument in §2 proves (2). Conversely, if (2) holds, triangle inequality for the scaled ℓ² norms and Riemann integrability of f² imply (4). Thus the exact scaled energy criterion characterizes unsmoothed local convergence under (1). These equivalences specify the missing global stability/energy condition; coefficient behavior controls edge-frequency law but cannot by itself supply the condition.

## 5. Explicit resonant counterexamples with rapidly growing Fourier mode

Take for every d≥1 the lazy nearest-neighbor kernel
  ω(0)=1/3, ω(±e_i)=1/(3d).
It is centered, symmetric, full Q=(2/(3d))Id, irreducible and aperiodic (positive self-loop). Its Fourier symbol is 1/3+(2/(3d))Σ_i cosθ_i, so at θ_*=(2π/3,...,2π/3) it equals0. This mode is also present on finite periodic lattices with side length multiple3; no finite graph performance claim besides the divergence mode.

Fix c_n=1−(d+1)/(n+d+2)>0 and a_n=1+c_n−b_n. For simple explicit example choose β_n=(1/2)n^(−α), 0<α<1, b_n=(−1)^n β_n, a_0=b_0=1/2. Then a_n>0 and (1) exact, because c_n has required first-order asymptotic and b_n→0. Put s_n=(1,1,−1,−1,...) periodic, so s_(n+1)=−s_(n−1) and s_n/s_(n+1)=(−1)^n. At λ=0, p_(n+1)=b_n p_n−c_n p_(n−1). Write y_n=s_n p_n(0). Then
  y_(n+1)=β_n y_n+c_n y_(n−1), y_0=1,y_1=1/2.            (9)
All y>0. For large n, β_n≫1/n, c_n+β_n≥1+β_n/2. If m_n=min(y_(n−1),y_n), then y_(n+1)≥(1+β_n/2)m_n, and y_(n+2)≥(1+β_(n+1)/2)m_n (using y_(n+1)≥m_n). Thus min of next pair grows by factor≥1+c n^(−α) every two steps. Product lower exp(c' n^(1−α)) by summing n^(−α); finite start factor absorbed. Hence |p_n(0)|≥exp(c'' n^(1−α)) for all sufficiently large n. For a polynomial-growth variant choose β_n=A/n from some sufficiently large n onward, earlier positive β≤1/2, with A>d+1. Then c_n+β_n≥1+(A−d−1)/(2n) eventually, same paired argument gives |p_n(0)|≥C n^q for q growing unboundedly with A, while |a_n−2|=O(1/n) and a_n positive (choose prefix until n>A).

Because support of x_n is at most (2n+1)^d lattice sites, Fourier at θ_* gives
  Σ_v|x_n(v)|≥|p_n(0)|,
  Σ_v x_n(v)²≥ |p_n(0)|²/(2n+1)^d.                     (10)
Both explode in stretched-exponential variant; the normalized energy also diverges for polynomial variant q>0. Thus no signed weak limit or local theorem. Indeed stretched-exponential variant cannot even converge as distributions on R^d: choose smooth compactly supported χ identically1 on fixed scaled supports, test functions φ_n(y)=χ(y)e^(i n θ_*·y). Pairing with scaled measure yields p_n(0), while all finite-order derivatives of φ_n grow at most polynomial in n. Any distributionally convergent sequence is equicontinuous on the Fréchet space of test functions supported in the chosen fixed compact, by the uniform boundedness principle, giving a common finite derivative seminorm bound, contradiction. The signed weak failure already suffices for source Remark3.

## 6. Stronger fixed-sign compact-support orthogonal polynomial counterexample

The literal counterexample above permits alternating signs of b_n. We next construct b_n≤0 for every n, with all a_n,c_n positive, and show the polynomial family is orthogonal for a probability measure supported on [-1,1]. This addresses a possible implicit reading of source Remark3 as restricted to genuine compact-spectrum orthogonal recurrences. Negating every b_n (while retaining the mass-preserving a_n) in the next construction also gives b_n≥0 example, using the positive-sign version of phases, but then we do not need to claim the support property for that alternative.

Keep c_n as in §5. Write b_n=−β_n, β_n≥0, a_n=1+c_n+β_n. Set b_0=−1/2,a_0=3/2, and for finitely many initial n set β_n=0. With s_n as before define y_n=(−1)^n s_n p_n(0). Then
  y_(n+1)=(−1)^n β_n y_n+c_n y_(n−1),
  y_0=1,y_1=1/2.                                          (11)
Indeed multiplying by (−1)^n reverses the sign of b coefficient after the first phase transformation. Before chosen large starting index both parities of y positive since c_n>0 and β_n=0. Index pairs (E_m,O_m)=(y_(2m),y_(2m+1)), m≥M. Exact pair transition uses steps n=2m+1 and 2m+2:
  E_(m+1)=c_(2m+1) E_m−β_(2m+1) O_m,
  O_(m+1)=β_(2m+2) E_(m+1)+c_(2m+2) O_m.              (12)
Take δ_m=(m+1)^(−α). Partition m=M,M+1,... into successive finite blocks by cutting at the first cumulative δ sum≥H=3 in each block. Divergence of Σδ ensures no terminal infinite block, overshoot≤δ at block start→0. A block starting at m has length O(m^α): for L=ceil(C m^α) with constant C>H+1, the sum over its first L indices tends at least C as m→∞, because L=o(m). Hence Σ over block |1−c_(2m+1)|+|1−c_(2m+2)|=O(m^(α−1))→0.

On first, third, ... blocks set β_(2m+1)=0,β_(2m+2)=δ_m, giving lower shear when c=1:
  L(δ)=[[1,0],[δ,1]].
On second, fourth, ... blocks set β_(2m+1)=δ_m,β_(2m+2)=0, giving upper shear when c=1:
  U(δ)=[[1,−δ],[0,1]].
Exact pair matrices in (12) differ from these by O(|1−c_o|+|1−c_e|) in any fixed matrix norm, uniformly δ≤1. Their block products converge to L(H) and U(H) respectively: products of unperturbed same shears sum δ exactly; perturbation error from telescoping products bounded by constant times total c-errors, since each pair norm≤1+C δ+C(error), products across the block bounded by exp(CΣδ+CΣerror)=O(1). As start M→∞ the error is uniformly small for all later blocks. The combined two-block transition consequently tends
  A=U(3)L(3)=[[-8,−3],[3,1]].
This matrix robustly expands a fixed cone of ratios O/E∈[−1/2,−1/4]: for r in that compact interval, E'/E=−8−3r has magnitude≥6.5; O'/E'= (3+r)/(−8−3r) lies strictly inside [−1/2,−1/4] (e.g. crude interval [−2.75/6.5,−2.5/7.25] suffices). Hence for all sufficiently close matrices, this cone invariant and |E'|≥5|E|, by continuity compactly. It also sends every positive initial ratio r≥0 into the interior of that cone uniformly: (3+r)/(−8−3r) lies between −3/8 and −1/3, and for perturbed matrices close enough, the denominator entries remain negative, numerator positive, so ratios between the two similarly bounded coefficient ratios. Thus choose M sufficiently large to ensure every combined block matrix enjoys both properties. The first starting pair E_M,O_M positive by prefix, so after first combined block it enters the invariant cone with E nonzero. Every subsequent combined block expands |E| by≥5.

The number of complete blocks before pair index m is of order m^(1−α), because Σ_{r≤m}δ_r∼m^(1−α)/(1−α) and each block sum between3 and3+1, including at most one incomplete block. Therefore at combined block endpoints m_j, |E_(m_j)|≥exp(c m_j^(1−α)), equivalently |p_(2m_j)(0)| same stretched-exponential subsequence. As β_n→0, a_n→2 and c_n exact source order, so (1) holds. All a_n,c_n positive and all b_n≤0 as desired. If instead take positive b_n=β_n, a_n=1+c_n−β_n and positive initial b_0=1/2, the original transformation y=s_n p_n(0) gives precisely (11), so same growth with nonnegative b, preserving admissibility for sufficiently large start (and β≤1). The negative case is used for the next orthogonality property.

To verify genuine compact-spectrum orthogonality in the b≤0 case, rewrite the recurrence as
  λ p_n=(1/a_n)p_(n+1)−(b_n/a_n)p_n+(c_n/a_n)p_(n−1).
For n=0 set last term absent. The three coefficients are nonnegative and sum1 by a_n=1+c_n−b_n (and a_0=1−b_0). Thus define a birth–death Markov operator P on nonnegative integers with these row entries at n. Positive nearest-neighbor transition rates imply reversible positive measure π_0=1, π_(n+1)=π_n P(n,n+1)/P(n+1,n). It is σ-finite, need not be summable. Detailed balance and row sums give invariance; Jensen and Tonelli imply ||Pz||_ℓ2(π)≤||z||_ℓ2(π), and detailed balance gives bounded self-adjointness. Hence spectrum lies in [-1,1]. Its spectral measure at δ_0 (norm1) is a probability law supported on [-1,1]. In fact p_n(P)δ_0=δ_n/π_n: n=0 obvious; n=1 follows directly from p_1=a_0P+b_0I, cancel diagonal and detailed balance, and induction follows recurrence and detailed balance for neighbors (at n±1 coefficient from Pδ_n/π_n equals corresponding reverse rate divided by π_(n±1), exactly canceled at n−1 or giving correct δ_(n+1)). Therefore spectral theorem yields
  ∫ p_m(λ) p_n(λ) dμ(λ) = <δ_m/π_m,δ_n/π_n>_π = 1_{m=n}/π_n.
This is an actual orthogonal polynomial sequence, with strictly positive recurrence leading coefficients, compact support within source spectral interval. Thus implicit use of Favard/orthogonality alone cannot rescue the universal full signed scaling claim. It does not contradict any theorem requiring stronger asymptotic regularity or particular measures. Apply (10) along expanding subsequence to disprove weak/local convergence and even distributional convergence by the same argument.

## Scope and prior

Remark1 affirmative, Remark3 false as literally quantified by (12) alone; endpoint Fourier/Mehler–Heine part remains valid universally. Source Theorem3, Corollary1, Jacobi recurrence, and Aptekarev related endpoint theorem are explicitly prior. A uniformly bounded total variation sequence is exactly the condition restoring weak signed scaling, and the exact scaled energy limit restores unsmoothed L². No claim all algorithms already satisfying separate finite-graph convergence assumptions fail; our exhibited resonance explains why the coefficient conditions alone cannot guarantee that convergence either. We do not address full arbitrary-graph EPD homogenization or asynchronous setting in this manuscript. No external priority claim or publication.
