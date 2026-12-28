# Complete phase-growth classification of a two-frequency renewal oscillator for arbitrary positive waiting-time laws

Two independent mathematical/source audits passed; direct specialized priority searches found no exact matching support classification. Historical priority and external review remain provisional. No physical apparatus, engineering or scalar-output assertion.

## 1. Source, credit and scope

Aquino–Bologna, arXiv:2511.15939v4, https://arxiv.org/pdf/2511.15939, Eq. (7) and Eq. (25), DOI 10.1016/j.chaos.2025.117670. The transformed linear oscillator has two positive frequencies. The authors obtain the exact moment resolvent for density laws, report positive poles for examples, and discuss deterministic periodic stability bands. We credit those results. The broad measure-valued extension to completely arbitrary atomic/arithmetic supports is not assumed in their density analysis. Our companion is a complete support-level classification for phase growth, not a claim that their example distributions are wrong.

Classical Furstenberg positivity of iid SL(2,R) products, quadratic-cone Perron theory, Floquet classification, renewal inversion and ergodic Markov chains are essential prior tools. Loparo–Feng (SIAM J Appl Math 53, 1993, DOI 10.1137/0153017) establishes random harmonic oscillator telegraphic positivity, and Ogura–Martin arXiv:1403.6764 Theorem 7 gives a regenerative stability criterion under bounded regeneration lengths. Random layered media/polymer exceptional resonances are related precedents; no first claim for general matrix-product group classification. Our internal full-support/finite-accumulation and absolutely-continuous prefactor companions are preceding dependencies, not new claims here. This note closes the entire remaining arbitrary-support phase-law classification. Exact repository query 2511.15939 returned zero as checked; independent Prior worker reports live WRS (13,749 records) and Diderot (330 records) exact source/author and broad oscillator aliases no matching result. This is provisional, not a guarantee of novelty.

## 2. Definitions and theorem

Let a,b>0 be unequal. Dwell times are iid with arbitrary probability μ on (0,∞), finite almost surely, with no moment requirement. Start in frequency a and alternate continuously in phase state X=(u,u'). For c>0 write

E_c(t)=[[cos(ct),sin(ct)/c],[-c sin(ct),cos(ct)]], H_c=diag(c²,1), D_c=diag(c,1).

A cycle is M(v,w)=E_b(w)E_a(v), with duration S=v+w and independent v,w~μ. At successive cycles write Y_n=M_n…M_1 x, R_n=Σ S_j and C(t)=max{n:R_n≤t}. All these matrices and intermediate partial-cycle matrices and inverses have a uniform operator bound, independent of durations. Hence ||X(t)|| and ||Y_{C(t)}|| are uniformly comparable. R_n→∞ almost surely. All assertions hold for any fixed nonzero real or complex x, subject to the explicit exceptional line in the deterministic projective case. Complex norms use real and imaginary parts.

Choose t0 in supp μ (relative to (0,∞)), set P=M(t0,t0), and define Δ_c={c(t−t'):t,t'∈supp μ} modulo π. Say c is active if Δ_c contains a nonzero class. Say Δ_c is quarter-only if Δ_c⊂{0,π/2} modulo π.

The following cases are exhaustive and disjoint.

A. Neither a nor b active. Every completed cycle equals ±P. The trace criterion is exact:
* If |tr P|<2 or P=±I, both quenched and annealed phase norm remain bounded uniformly above and below (relative to fixed x).
* If |tr P|=2 but P≠±I, the real eigenline and its complexification remain bounded uniformly above and below. Every other x has phase norm comparable to 1+C(t), with constants allowed to depend on x. The physical-time logarithmic quenched rate and logarithmic annealed squared-norm rate are zero.
* If |tr P|>2, let ρ=ρ(P)>1. On the stable eigenline (including its complexification) phase norm is comparable to ρ^{-C(t)}; for every other x it is comparable to ρ^{C(t)}. The physical-time quenched logarithmic rate is respectively −log ρ/E S or +log ρ/E S, where an infinite mean gives zero. For a nonstable x there is a unique s>0 satisfying ρ² E e^{-sS}=1, and E||X(t)||² is comparable to e^{st}. For stable x, the physical-time logarithmic squared-moment rate is −θ*, where θ*=sup{θ≥0:ρ^{-2} E e^{θS}<1}. This allows θ*=0, including heavy-tailed laws.

B. At least one active, and every phase ct of the other frequency is a multiple of π for all t∈supp μ. More precisely there exists d∈{a,b} with d supp μ⊂π Z. This is exactly the compact-group case among all supports with at least one active frequency. Phase norm remains uniformly bounded above and below, both exponents zero.

C. At least one active, not B, with the following explicit criterion. The generated group is noncompact and preserves a two-element set of distinct projective lines if and only if all active differences are quarter-only AND one of these holds:
* Both a,b active: a t0 and b t0 are each integer multiples of π/2.
* Exactly one c active: in c's Euclidean rotation coordinates Q=D_c P D_c^{-1} is symmetric or has trace zero.
Here the condition is independent of the chosen support reference t0, because it is equivalent to a group property. In this case for every fixed nonzero x, log||X(t)||=o(C(t)) almost surely.

D. All remaining supports: the group is noncompact and strongly irreducible, and the classical Furstenberg exponent λ>0 satisfies log||X(t)||=λ C(t)+o(C(t)) almost surely for every fixed nonzero x. Thus the physical-time quenched exponent is λ/E S, zero if mean infinite.

For BOTH C and D define K_z(H)=E[e^{-zS} M H M^T] on real Sym(2), z≥0. There is a unique s>0 with r(K_s)=1, and

c e^{st}||x||² ≤ E||X(t)||² ≤ C e^{st}||x||², all t≥0,

with constants depending only on frequencies and law. In C the quenched exponent per cycle is zero despite positive annealed physical-time rate, for every law. In D with finite mean there is a STRICT inequality s E S>2λ (even bounded purely atomic supports). In D with infinite mean the quenched physical rate is zero but the annealed one is positive. In D with tail of S regularly varying −α, 0<α<1, the usual inverse stable renewal limit gives log||X(t)||/(1/P(S>t))⇒λ I_α(1) with inverse stable clock of Laplace exponent Γ(1−α)q^α, as in the preceding companion.

No claim of a fixed exponential prefactor for arbitrary arithmetic laws, nor of lower bounds on the instantaneous scalar |u|, which may vanish at fixed times. As a consistency check, a=b would give a single bounded rotation family, outside the unequal-frequency theorem.

## 3. Exact group classification

Let G denote the closed group generated by the matrix support. By independent dwells and continuity, M(v,w) belongs to that support for every pair v,w in supp μ. Conversely all matrix support lies in the closure of those pair outputs. The identities

M(v,w)M(v,w')^{-1}=E_b(w−w'),    M(v,w)^{-1}M(v',w)=E_a(v'−v)

show that each phase difference rotation belongs to G. Conversely every M(v,w) is E_b(w−t0) P E_a(v−t0), so these differences and P generate exactly the same closed group.

If both differences are trivial, E_c(t)=±E_c(t0) for all dwell support, proving A. Assume at least one active henceforth. A nontrivial elliptic rotation fixes no real projective line, so G has no invariant singleton.

### 3.1 Compactness

A compact matrix group preserves a positive definite quadratic form H by Haar averaging. A nontrivial phase difference rotation for c forces H proportional to H_c: conjugate by D_c to the ordinary plane, where a symmetric matrix invariant under rotation angle different from 0 mod π is scalar. If both are active, H_a and H_b are not proportional; compactness impossible.

If exactly one c is active, H∝H_c. Invariance of P and of E_c(t0) then forces E_d(t0) to preserve H_c for the other frequency d (cancel the remaining factor whether it occurs on the left or right). In D_c coordinates, E_d(t0) has entries cos θ, (c/d)sin θ, −(d/c)sin θ, cos θ; the norm of the first column equals one iff sin θ=0 since d≠c. Thus d t0 multiple π. As d differences are all multiples of π, every d dwell phase is such. Conversely if all d phases multiples of π, each E_d(t)=±I at completed dwell and all completed cycles lie in the compact E_c rotation group up to signs. Intermediate partial-cycle boundedness gives uniform phase bounds. This is precisely B.

### 3.2 Finite invariant set

If a noncompact G permutes a finite set of at least three projective lines, its action has finite image in a permutation group. Any matrix fixing three distinct real lines is scalar (in basis of first two diagonal, the third not coordinate requires diagonal entries equal), hence ±I in SL2. Thus G itself finite, contradiction. Consequently the only possible finite invariant set has two lines. A nontrivial difference rotation must swap the lines, and its square fixes them. Since it is conjugate to a Euclidean rotation, its square fixes lines iff original angle is π/2 modulo π. Therefore all differences must be quarter-only.

For both active, G contains ±J_a, ±J_b where J_c=E_c(π/(2c)). Their product is a diagonal hyperbolic matrix with distinct eigenvalue magnitudes. Any invariant pair for G must be its coordinate eigenlines: its square fixes each candidate line and has exactly these two eiglines. Thus P must be diagonal or anti-diagonal in ordinary coordinates. Write α=a t0, β=b t0. The two off-diagonal entries vanish iff cos β sin α=sin β cos α=0, because the linear system has nonzero determinant for different frequencies. The diagonal entries vanish iff cos β cos α=sin β sin α=0, again by nonzero determinant. Either condition forces α and β multiples of π/2. Conversely such P and all quarter differences are monomial matrices, preserving the coordinate pair.

For only c active, an invariant pair swapped by J_c must be orthogonal after applying D_c, as ordinary quarter turns exchange perpendicular lines. A real matrix Q preserves some orthogonal unordered pair iff Q is symmetric or trace zero: necessity because its orthonormal-basis representation is either diagonal or anti-diagonal; symmetry is basis independent. Sufficiency for symmetric is the real spectral theorem. For trace zero, the symmetric part has trace zero, so there is a unit vector v with v^T Qv=0 (zero symmetric part is trivial, otherwise use opposite-sign eigenvalues and continuity). For orthogonal v_perp, its diagonal entry also zero by trace, yielding an anti-diagonal representation. The quarter-only difference rotations preserve every orthogonal pair as an unordered pair; hence all group generators preserve the constructed pair. This proves C is exact. Its complement after A,B is strongly irreducible by the preceding finite-set argument, proving classification D.

## 4. Quenched laws

In A, all completed products are ±P^n. Standard real SL2 trace classification gives uniform bounds for elliptic or scalar P; Jordan form yields linear n growth for every vector outside the parabolic eigline. Hyperbolic stable vectors scale exactly by absolute eigenvalue ρ^{-n}; all other vectors scale comparably to ρ^n because their nonzero unstable component dominates. The comparability constants may depend on x; finite initial indices are absorbed since P is invertible.

In B uniform bounds have already been proved.

In C choose a fixed real basis spanning its invariant pair. Every cycle acts by a monomial matrix of determinant one in this basis. The magnitudes of its two possible input-line multipliers are reciprocal. Since at least one active quarter difference swaps lines, the matrix support contains both a preserving and a swapping element (if all pairs had the same permutation, comparing two support elements would give preserving only, contrary to the difference generator). For the actual probability law these events each have positive probability: inside the monomial group, the two types are separated neighborhoods of any invertible support element. Thus the successive line occupied by a fixed basis input is an ergodic symmetric two-state Markov chain, stationary law uniform. Given the current line, the conditional expected log multiplier has values m and −m. All single-step logarithmic magnitudes are bounded, by the original uniform matrix and inverse bounds after fixed basis conjugation. The strong law for bounded martingale differences and the ergodic occupation fractions yield zero mean log growth per step for either initial line. On the simultaneous probability-one event for the two basis vectors, every fixed vector (indeed every vector) has log norm/n→0: its nonzero components stay on distinct lines, and norms in this fixed basis are equivalent to Euclidean norm. Complex coordinates cause no change.

In D the ordinary Furstenberg iid theorem for noncompact strongly irreducible SL2 support gives λ>0 and log||Y_n||/n→λ almost surely for every fixed nonzero real input. The complex version follows by applying to each nonzero real/imaginary component separately. Uniform single-step log condition-number bounds also give convergence of expected logarithms divided by n. In all cases transfer to time by bounded partial-cycle distortion and C(t)/t→1/E S (zero for infinite mean). Parabolic log(1+C)/t→0 since C/t bounded eventually. The regularly varying D result follows by conventional inverse renewal convergence and Slutsky; no independent product-clock assumption.

## 5. Noncompact active cases: unique positive annealed root and all-time bound

For any nonzero real x, the vectors M(v,w)x over support pairs span the plane. In fact vary the active dwell only and fix the other, obtaining two independent outputs because a difference rotation of angle not multiple π fixes no line (for active a cancel the fixed b factor; for active b compare the two outputs directly). By continuity and support, a squared projection which is nonzero for a selected pair contributes strictly positively to expectation. Thus K_z takes every nonzero PSD H to a positive definite matrix, for all z≥0, and its dual does too by positivity pairing. Cone PF yields positive definite left and right eigenmatrices at r(K_z). Continuity follows dominated convergence, r→0 as z→∞ since S>0. Strict monotonicity follows by pairing the positive left eigenmatrix of K_z with the positive right eigenmatrix of K_z' for z<z', because K_z−K_z' is likewise strongly positive.

At z=0 let R>0 be the right eigenmatrix. Concavity of logdet gives

logdet(r R) = logdet(E[M R M^T]) ≥ E logdet(M R M^T)=logdet R.

Hence r≥1. Equality at r=1 forces M R M^T constant almost surely by strict concavity of logdet on positive definite matrices (all matrices here and their inverses are bounded); that constant is R. By continuity this holds on the full support, so G conjugate into rotations is compact, contradiction. Therefore r(K_0)>1 even in the zero-Lyapunov imprimitive case C. Unique s>0 follows.

For completeness the unrestricted-time argument from the preceding full-support companion is reproduced. Let L>0 satisfy K_s^*(L)=L, write V(x)=x^T Lx, and constants m,M>0 bound V(M_j x)/V(x) below/above uniformly. Define the new conditional next-pair law at each epoch by density

G(x,v,w)=e^{-s(v+w)} V(M(v,w)x)/V(x)

relative to the original iid pair law. Its integral is one by the PF identity. Under the resulting probability Q, completed n-pair densities telescope to e^{-sR_n} V(Y_n)/V(x0). The conditional next duration has tail at most M e^{-sh}, and conditional probability of duration ≥δ is at least p=m E[e^{-sS};S≥δ]>0 for some δ>0. This yields nonexplosion and a uniform expected bound A on the number of epochs in any half-open interval of length one: after its first epoch, k>1/δ long durations suffice to leave, and expected number of trials for each conditional success is at most 1/p by iterated conditional failure probability. Include initial epoch if needed.

At each fixed t under the original measure, using last completed epoch and bounded partial cycle,

E V(X(t)) ≍ Σ_n E_P[1_{R_n≤t} V(Y_n) P(S>t−R_n)]
= V(x0)e^{st} Σ_n E_Q[1_{R_n≤t}e^{-s(t−R_n)} P(S>t−R_n)].

The sum is at most A Σ_{j≥0}e^{-sj} by age bands, with endpoint convention absorbed by at most two adjacent bands. It is at least M^{-1}, because at an epoch Q(S_{n+1}>h|F_n)≤M e^{-sh}P(S>h); summing over all actual last tilted epochs yields one. All sums nonnegative, no optional stopping. Hence uniform two-sided squared-norm growth. For complex states the same bound follows from summing the bounds for real/imaginary components (same s and constants).

## 6. Strict rate separation

In C zero quenched growth and s>0 suffice. In D suppose E S<∞ and take a Furstenberg stationary probability ν on real projective space. It is nonatomic: otherwise the largest atom mass exists and the finite set of atoms of that mass is preserved by every matrix in support, by stationarity (conditional preimage mass bounded by maximum, equality under the integral forces every preimage maximum; extend by continuity and closed finite set). This contradicts strong irreducibility. Furstenberg's formula using V rather than Euclidean norm gives

2λ = ∫ log(V(Mx)/V(x)) dν([x]) dμ(v)dμ(w).

Changing norm introduces a projective bounded coboundary with stationary integral zero. For each projective x, E G=1, so Jensen gives E log G≤0, integrable since E S finite. It follows s E S≥2λ. If equality held, strict Jensen forces G=1 almost surely in dwell pairs for ν-almost every line. For each such line continuity then forces equality for every support pair. Fix any support pair, of positive duration S. The homogeneous quadratic form x^T(M^T L M−e^{sS} L)x vanishes on ν-almost every projective line. A nonzero binary quadratic has at most two real projective zeros, impossible by non-atomicity. Hence M^T L M=e^{sS} L. Determinants and det M=1 yield e^{2sS}=1, contradiction. Thus strict, without any full-support, density or unboundedness requirement. This also shows why imposing only positivity of a spectral pole misses the zero-cycle-exponent imprimitive case.

## 7. Pure projective deterministic case: all physical squared-moment rates

Write f_r(t)=E[r^{C(t)}]. Hyperbolic growth uses r=ρ²>1. Unique positive s solves r E e^{-s S}=1 by continuity and strict monotonicity 1→0. Tilt iid durations by density r e^{-sS}; the same renewal proof as Section 5, taking multiplier constant r, gives c e^{st}≤f_r(t)≤C e^{st}. The squared-norm expectation for any nonstable x is comparable to it.

For stable x set 0<r=ρ^{-2}<1. Then f_r(t) nonincreasing, positive, and satisfies f_r(t+u)≥r f_r(t) f_r(u). Indeed the first epoch strictly after t may or may not occur before t+u, but the number of additional completions is at most one plus the number possible in time u using the iid durations strictly after that first epoch. This latter sequence is independent of the history through the first epoch, by the stopping-index property, and thus independent of C(t). Since r<1 the inequality reverses the count bound as stated. Accordingly −log(r f_r(t)) is nonnegative subadditive and bounded on every compact time interval. Its ratio to t converges to finite nonnegative κ by the continuous-time subadditive argument (fix a block length, divide t into blocks plus bounded remainder; lower bound by infimum). Also for θ>0, Tonelli and the epoch partition give

∫_0^∞ e^{θt} f_r(t)dt
 = Σ_{n≥0} r^n E∫_{R_n}^{R_{n+1}}e^{θt}dt
 = ((E e^{θS}−1)/θ) Σ_{n≥0}(r E e^{θS})^n,

with divergence when the duration exponential moment is infinite (already n=0), otherwise the formula holds in extended positive numbers. Thus the integral finite precisely when r E e^{θS}<1. Because a logarithmic rate κ exists, its positive exponential integrability boundary equals κ: all θ<κ integrate, all θ>κ diverge, regardless of behavior at equality. This proves κ=θ* and logarithmic expectation rate −θ*, including zero and atoms at the threshold. θ* finite because S positive almost surely.

In the nontrivial parabolic case, E(1+C(t))² is subexponential. For any η>0, P(C(t)≥n)≤e^{ηt}(E e^{-η S})^n by exponential Markov inequality; summing with the polynomial tail identity gives E(1+C(t))²≤C_η e^{ηt}. The matching lower is one. Hence log-rate zero. All bounded cases have uniform positive lower along fixed x by inverse bounds. If desired, generic deterministic hyperbolic finite-mean gap is strict unless duration S is deterministic, by strict Jensen in the scalar root identity, but this is not needed for the classification.

## 8. Checks and limits

1. Dense or finitely accumulating dwell support gives both complete rotation difference groups; D agrees with earlier theorem and strict gap (now no full support needed).
2. Commensurate common resonant periods yield both differences inactive and P=±I; all paths bounded, including infinite mean.
3. A genuine C example: a=1,b=3, support {π/2,π}. Both active, both quarter-only. P at π is scalar; group contains both distinct-frequency quarter turns, hence noncompact but zero cycle exponent. Nevertheless r(K_0)>1 and the annealed physical rate is strictly positive. This exactly exhibits growth in moments without exponential growth in number of switches.
4. Exactly one active compact example: a=1,b=2, same support {π/2,π}; b phases multiples π, so bounded. 
5. Deterministic μ=δ_t gives A and recovers source periodic Floquet regimes, including stable initial eigenline behavior.

The manuscript does not assert a universal scalar second-moment rate, uniform nonarithmetic prefactor, zero-frequency oscillator, dependent waits, alternating different dwell distributions, nonlinear stability or physical acceleration. Current publication status is candidate pending two independent mathematical audits and scoped priority verification.


[Energy audit](Audit-Arbitrary-Support-Energy.md) · [Geometry audit](Audit-Arbitrary-Support-Geometry.md).
