# Random partial sphere coverings in every dimension: Gaussian fluctuations and exact high-dimensional variance
Candidate manuscript, Blake Stone, December 25, 2026. Independent research with substantial AI assistance. Fresh mathematical and priority audits required.

## Abstract
Hoehner and Thäle (2026) prove a central limit theorem for random partial sphere coverings in fixed dimension and in a regime where dimension is at most a small constant times the logarithm of the number of caps. We fill the missing higher-dimensional range: if dimension is at least any fixed positive multiple of that logarithm, the centered covered proportion is asymptotically its degenerate pair interaction, with an explicit saddlepoint variance asymptotic and Gaussian fluctuations. Combining with the earlier low-dimensional method gives a CLT for every sequence of dimensions at least two. The new variance exhibits a critical nonlinear factor when dimension is of logarithmic-square order and reduces to a first-harmonic Gram-matrix fluctuation when dimension grows faster. The total cap area can be any fixed positive intensity. The argument uses exact orthogonal centering, a bivariate spherical tail calculation, and a representation-independent rotational operator estimate.

## 1. Statement and source
Fix α>0. As N→∞ let d=d_N be integers satisfying d≥c log N for some fixed c>0. Put v=α/N for all sufficiently large N, so 0<v<1/2. Write σ for the normalized surface measure on S^{d−1}⊂R^d and choose the unique a=a_{N,d}>0 such that
σ{z: √d ⟨z,x⟩≥a}=v
for a unit vector x. Let C(x) denote this cap and let X_1,...,X_N be independent uniform sphere points. Define
V=σ(∪_{i=1}^N C(X_i)),  τ=a^4/d.
For two unit vectors x,y define the centered overlap kernel
H(x,y)=σ(C(x)∩C(y))−v²,
which is a function H(ρ) of ρ=⟨x,y⟩.

Define h=a²/d∈(0,1), L_h=−(1/2)log(1−h), and for integers k≥2 set
G_h(r)=(1/2)log(1−2h/(1+r))−log(1−h),
F_{k,h}(r)=k G_h(r)+(1/2)log(1−r²),  2h−1<r<1,
r_k(h)=[−(1+(k−2)h)+√((1+(k−2)h)^2+4kh)]/2,
f_k(h)=F_{k,h}(r_k(h)),
M_k(h)= (1−h)^k(1+r_k(h))^{2k}(1−r_k(h)^2)^{−(k+3)/2}/√(−F''_{k,h}(r_k(h)).
These are explicit elementary functions, with f_k(0)=0 and M_k(0)=1 by continuous extension.

**Theorem.** For d≥c log N, the threshold satisfies dh→∞, h is bounded away from 1 and log N∼dL_h. The exact mean and sharp variance asymptotic are
EV=1−(1−v)^N,
Var(V) ∼ e^{−2α} binom(N,2) v^4 [M_2(h) exp(d f_2(h))−1].              (1a)
The bracket in (1a) is positive for all sufficiently large N. The centered coverage has the L² approximation
V−EV=−(1−v)^{N−2} Σ_{i<j} H(X_i,X_j)+o_{L²}(√Var(V)),                  (2)
and (V−EV)/√Var(V) converges in law to the standard normal. Here the L² remainder means its root mean square divided by √Var(V) tends to zero.

In the subrange d≥c' (log N)^2, for any fixed c'>0, a∼√(2 log N), τ=a^4/d is bounded, and the variance simplifies to
Var(V) ∼ e^{−2α} binom(N,2) v^4 [exp(4(log N)^2/d)−1].                 (1)
In particular, if d/(log N)^2→β∈(0,∞), the variance is asymptotic to
α^4 e^{−2α}(e^{4/β}−1)/(2N²).
If d/(log N)^2→∞, it is asymptotic to
2 α^4 e^{−2α}(log N)^2/(N²d).
In the latter case the stronger first-harmonic approximation holds:
V−EV=−(1−v)^{N−2} φ(a)^2 Σ_{i<j}⟨X_i,X_j⟩+o_{L²}(√Var(V)),           (3)
where φ is the standard normal density. Equivalently, the leading random quantity here is minus a constant times (||Σ_i X_i||²−N)/2.

The original random-covering model, mean, crude dimensional variance bounds, and dimension-free concentration were studied by Hoehner–Kur, Discrete Comput. Geom. 65 (2021), 730–763, DOI 10.1007/s00454-020-00174-3, arXiv:1801.00167, §4/Theorem4.1. Hoehner–Thäle, *Central Limit Theorem for Random Partial Sphere Coverings in High Dimensions*, arXiv:2604.07711v1 (April 2026), Theorem1 and Remark2, establish a quantitative standardized CLT for α=1 when d≤c_1 log N for a sufficiently small constant c_1, including fixed d. The present theorem addresses all d≥c log N and gives actual variance asymptotics in this higher-dimensional range. Section 7 records the all-d CLT corollary, using their established low-dimensional method (for α=1 directly; general fixed intensity by the same bound and a rounding transfer). Hoehner–Kur's later deterministic antipodal partial-covering paper arXiv:2501.10607 concerns a different extremal question. We do not settle their earlier Question4.3 on one-sided exponential concentration or Conjecture4.2 on deterministic extremal coverings.

## 2. Exact orthogonal decomposition
For each i and direction z set Y_i(z)=1_{C(X_i)}(z)−v. Then E Y_i(z)=0 and for every X_i, ∫Y_i(z)dσ(z)=0. Fubini gives the stated mean and the exact algebraic expansion
V−EV=Σ_{k=2}^N (−1)^{k+1}(1−v)^{N−k} Σ_{|I|=k} ∫ ∏_{i∈I}Y_i(z)dσ(z).    (4)
The k=1 term is identically zero, not just mean-zero. For subsets I≠J, the corresponding integrals are orthogonal in L² of the sampled centers: conditioning on a center with index in their symmetric difference annihilates one centered factor. The k=2 integral is exactly H(X_i,X_j). For any fixed subset of size k, its squared norm is
∫∫ [E Y_1(z)Y_1(w)]^k dσ(z)dσ(w)=E H(ρ)^k,                           (5)
where now ρ is the inner product of independent uniform sphere points. The sign of H can vary, but (5) is necessarily nonnegative for each integer k by this identity. Symmetry of the cap condition gives the same overlap kernel whether the random direction is a center or a tested point. Therefore the exact variance is
Var(V)=Σ_{k=2}^N binom(N,k)(1−v)^{2(N−k)} E H(ρ)^k.                    (6)
This is a standard centered product/Hoeffding decomposition written explicitly for this model. The main issue is the overlap asymptotic in the high-dimensional small-probability tail, not the finite expansion.

## 3. Elementary probability estimates for the logarithmic-square subrange
In Sections 3 and 4.1–4.2 we first prove the simplified result in the subrange d≥c'(log N)^2 for any fixed c'>0. Section 4.3 then proves the additional saddlepoint estimate for all d≥c log N, and merges the two. Statements in these initial sections involving bounded τ are restricted to the indicated subrange.
We record necessary estimates with proofs in order to control the moving dimension and cap threshold. Constants below can depend on fixed α and c, but not on N,d. In intermediate estimates a≥0 and d sufficiently large.

The first standardized coordinate s=√d Z_1 of a uniform sphere point has density
f_d(s)=Γ(d/2)/(√(πd) Γ((d−1)/2)) · (1−s²/d)_+^{(d−3)/2}.
It follows by integrating the spherical cross-section (or normalizing the independent Gaussian representation). The joint density of two standardized coordinates in directions with inner product ρ∈(−1,1) is
f_{d,ρ}(s,t)=(d−2)/(2π d √(1−ρ²)) · (1−Q/d)_+^{(d−4)/2},
Q=(s²−2ρst+t²)/(1−ρ²).                                                (7)
Indeed the first two orthogonal coordinates have density constant (d−2)/(2πd) on the disk after rescaling, and the change of variables to the two projected coordinates has determinant √(1−ρ²).

Stirling's formula shows that the marginal normalizing constant divided by 1/√(2π) is 1+O(1/d). For d≥8 the marginal is bounded by C exp(−s²/4) on its support, so the cap equation v=α/N implies a²=O(log N): e.g. the tail integral is at most C exp(−a²/8) for a≥0. Also a→∞, because f_d→φ on each compact interval and v→0. Thus d≥c(log N)^2 implies a^4/d=O(1).

We use the following two density-comparison bounds. Write φ_ρ for centered bivariate normal density with covariance matrix having off-diagonal ρ. With a universal constant C and all d≥8,
|f_d(s)−φ(s)|≤ C d^{−1}(1+s^4) exp(2s²/d) φ(s),                       (8)
|f_{d,ρ}(s,t)−φ_ρ(s,t)|≤ C d^{−1}(1+Q²) exp(2Q/d) φ_ρ(s,t).             (9)
To check (9), divide (7) by φ_ρ; the ratio is (1−2/d) times exp[Q/2+(d−4)log(1−Q/d)/2] on Q<d. The upper exponent bound is 2Q/d, since log(1−x)≤−x. For Q≤d/2 use |log(1−x)+x|≤x², obtaining an exponent absolute bound C(Q+Q²)/d; the difference of exponentials is at most the exponent difference times the larger exponential of exponent and zero. For Q>d/2 (including outside support) the right-hand coefficient C(1+Q²)/d is at least 1, so the same upper bound follows from nonnegative ratio≤exp(2Q/d). The prefactor 1−2/d changes this by O(1/d). For (8) the identical argument uses the marginal exponent (d−3)/2 and Stirling prefactor, with upper exponent 3s²/(2d)≤2s²/d. These pointwise bounds are uniform.

Put w=barΦ(a), with Φ the standard normal CDF. Elementary truncated Gaussian moment bounds, for a≥0 and any fixed integer r≥0, give
∫_a^∞ (1+s)^r exp(−s²/(2b))ds ≤ C_r(1+a)^r w exp(C_r (b−1)a²)         (10)
for 1≤b≤4. For clarity, substituting s=√b u and using Mills' upper and lower inequalities shows weighted tail ≤C_r(1+a)^r barΦ(a/√b); and the latter tail divided by w is ≤C exp((1−1/b)a²/2). These Mills bounds follow by integration by parts and, for the lower bound, integrating over [a,a+1/(1+a)]. Thus (10) holds uniformly.

Integrating (8) and (10) yields
|v−w|≤C d^{−1}(1+a)^4 exp(C a²/d)w.                                    (11)
In fact v/w is bounded above and below by positive constants under our hypotheses even when a^4/d is not small. The upper follows from (11). For the lower, integrate over s∈[a,a+1/a] (for large N), where the log of the density ratio to φ is uniformly bounded below by −C(1+a)^4/d−C/d using the same expansion; a^4/d bounded, and the interval contains a fixed positive fraction of the Gaussian tail. Therefore v and w are comparable. Since v=α/N, Gaussian Mills inequalities imply a∼√(2log N), in particular a→∞. If τ→0, (11) implies v/w→1.

Uniform for |ρ|≤1/2, Q is comparable to s²+t². The integrand exp(2Q/d)φ_ρ is bounded by C exp(−(s²+t²)/(2b)) with b=(1+|ρ|)/(1−4/d)∈[1,4] for sufficiently large d: Q≥(s²+t²)/(1+|ρ|). Also 1+Q²≤C(1+s^4+t^4). Applying (10) in both coordinates to (9), and using v≈w and a²/d→0, gives
|σ(C(x)∩C(y))−P_ρ(S≥a,T≥a)|≤C v² (1+a)^4 d^{−1} exp(C(1+a²)|ρ|),       (12)
where (S,T) is the correlated standard normal pair.

For the Gaussian pair, differentiation under its density verifies ∂_ρ φ_ρ(s,t)=∂_s∂_t φ_ρ(s,t); integrate over [a,∞)^2, boundary at infinity zero, to obtain
∂_ρ P_ρ(S≥a,T≥a)=φ_ρ(a,a)=φ(a)^2 (1−ρ²)^{−1/2} exp(a²ρ/(1+ρ)).
The derivative of this expression with respect to ρ has magnitude at most C φ(a)^2(1+a²) exp(C a²|ρ|) for |ρ|≤1/2. Taylor's formula and φ(a)≤C(1+a)w imply
|P_ρ(S≥a,T≥a)−w²−φ(a)^2ρ|≤C v² (1+a)^4 ρ² exp(C(1+a²)|ρ|).             (13)
Together with |v²−w²|≤C v²(1+a)^4/d from (11), this yields
|H(ρ)−φ(a)^2ρ|≤C v² (1+a)^4 (ρ²+d^{-1}) exp(C(1+a²)|ρ|), |ρ|≤1/2.       (14)
No relative bound is asserted at large angles or on a tiny overlap. For use in the logarithmic-square regime, a simpler bound is also useful:
|H(ρ)|≤C v² exp(C(1+a²)|ρ|), |ρ|≤1/2.                                  (15)
To see (15) directly without the polynomial Taylor factor, bound f_{d,ρ}≤ exp(2Q/d)φ_ρ and use (10) with r=0 in both coordinates and comparability w≈v.

Finally ρ has the unscaled first-coordinate distribution. If U=√d ρ then the marginal bound above gives P(|U|>t)≤C exp(−c_2 t²) for all t≥0, with absolute positive c_2. Thus for every fixed r,A≥0,
E[|ρ|^r exp(A(1+a²)|ρ|)]≤ C_{r,A,c} d^{−r/2},                         (16)
because (1+a²)/√d is bounded and every fixed exponential moment of a subGaussian |U| is bounded, also after multiplication by |U|^r. Moreover P(|ρ|>1/2)≤C exp(−c_2 d/4). Since d≥c log² N, such terms times any fixed powers of N and d tend to zero. The normal representation or the marginal density formula also gives U→Z~N(0,1) in law. By symmetry Eρ=0, Eρ²=1/d; no approximate moment is needed.

## 4. The overlap at and above critical dimension
We prove
E H(ρ)^2 ∼ v^4(e^τ−1),                                                 (17)
E|H(ρ)|^r = O((E H(ρ)^2)^{r/2}), r=3,4,                                (18)
as N→∞ on the entire stated range. In this bounded-τ subrange, the constants in (18) may depend on c',α. For τ→0 we also prove
E|H(ρ)−φ(a)^2ρ|²=o(v^4 a^4/d).                                         (19)

### 4.1. Above logarithmic-square scale: τ→0
Apply (14) and (16). The square error on |ρ|≤1/2 is at most C v^4(1+a)^8/d², which is o(v^4 a^4/d) since a→∞ and τ→0. Outside this event |H|≤v and φ(a)^2|ρ|≤C v²(1+a)^2, so the squared error is bounded by C v² exp(−c_2 d/4), also negligible compared with v^4 a^4/d. This proves (19). By Mills and (11), φ(a)∼av. As Eρ²=1/d, the squared norm of the leading linear term is φ(a)^4/d∼v^4 τ. Cauchy–Schwarz and (19) yield (17), since exp(τ)−1∼τ. For r=3,4, repeat the same argument with rth powers: (14),(16) and the triangle inequality give
E|H|^r ≤C v^{2r}[(1+a)^{2r}d^{−r/2}+(1+a)^{4r}d^{−r}]+C v^r exp(−c_2 d/4)
=O(v^{2r}τ^{r/2}).
This proves (18) in the τ→0 case.

### 4.2. Critical scale: τ→τ_0∈(0,∞)
We need a multiplicative tail estimate, not the nonvanishing error bound (12). Let r be a deterministic sequence in a fixed compact interval and set ρ=r/√d. We show uniformly in such r that
v/w=exp(−τ/4)+o(1),
σ(C(x)∩C(y))/w²=exp(a²ρ−τ)+o(1).                                     (20)
Here x,y any unit directions with inner product ρ. To prove the marginal assertion, divide f_d(s) by φ(s); its log for s in support equals O(1/d)+s²/2+(d−3)log(1−s²/d)/2. Under a standard normal law conditioned on s≥a, the overshoot s−a=O_P(1/a) by the Gaussian tail ratio; for fixed M, P(s>a+M/a | s≥a)≤C exp(−M/2) for all large a. Then s²=a²+O_P(1). The Taylor expansion of the logarithm gives on this event
s²/2+(d−3)log(1−s²/d)/2=−s^4/(4d)+O(s²/d+s^6/d²)=−τ/4+o_P(1).
The density ratio is nonnegative with value zero outside support; the complement of the typical event has vanishing probability. The upper bound f_d/φ≤C exp(2s²/d) gives bounded second moment under the Gaussian-conditioned law by the elementary change-of-variance tail comparison (10). Thus the ratio is uniformly integrable; expectation yields the marginal relation.

For the joint assertion, divide (7) by φ(s)φ(t). On its support the log ratio is
log[(1−2/d)/√(1−ρ²)]+(s²+t²−Q)/2 −Q²/(4d)+O(Q/d+Q³/d²)               (21)
whenever Q/d≤1/2, by third-order log expansion. Under two independent standard normal variables conditioned on s,t≥a, both squares equal a²+O_P(1), and st=a²+O_P(1). Since ρ=O(d^{-1/2}), Q=s²+t²−2ρst+O(ρ²(s²+t²)), so (s²+t²−Q)/2=a²ρ+o_P(1) uniformly for bounded r. Also Q=2a²+O_P(1)+O(a²|ρ|)=2a²+O_P(1), using a²/√d bounded, hence Q²/(4d)=τ+o_P(1). Remaining errors vanish since a²/d→0 and a^6/d²→0. Formula (21) therefore converges in probability, uniformly for bounded r, to a²ρ−τ in the sense of difference tending to zero. Uniform integrability follows just as above: the full density ratio is bounded by C exp(C(|ρ|+1/d)(s²+t²)), everywhere, using Q≥(s²+t²)/(1+|ρ|) and log(1−Q/d)≤−Q/d. Under the two Gaussian-conditioned variables the square of this bound has uniformly bounded mean by (10), since |ρ|=O(1/√d) and a²/√d bounded. This proves the joint relation in (20). Uniformity can alternatively be formalized by the subsequence criterion on bounded r; all estimates used depend only on its compact bound.

It follows from (20) that for ρ=r/√d with r in any fixed compact interval,
H(ρ)/v²=exp(a²ρ−τ/2)−1+o(1).                                          (22)
For random ρ, U=√d ρ→Z standard normal and a²/√d→√τ_0. Tightness of U and compact uniformity in (22) prove convergence in distribution of H(ρ)/v² to exp(√τ_0 Z−τ_0/2)−1. The convergence holds with convergence of every fixed positive absolute moment: by (15),(16), on |ρ|≤1/2 all fixed moments of H/v² are uniformly bounded, and on the complement they are at most v^{-r} times an exponentially small probability, tending to zero. Uniform integrability follows by taking a larger moment. The limiting random variable has mean zero and second moment exp(τ_0)−1 (standard normal exponential moments). Thus (17)–(18) follow for every sequence with τ→τ_0>0.

Within the bounded-τ subrange, every subsequence has a further convergent subsequence of τ, with limit either zero or positive. The preceding two cases therefore prove (17) and (18) for these sequences. For the uniform O claim in (18), otherwise choose a subsequence with ratios tending to infinity and apply the same two-case argument, contradiction. The ratio between e^τ−1 and exp(4(log N)^2/d)−1 tends to one, because a^4/(4(log N)^2)→1 and both exponents bounded; when they vanish use their first-order equivalent, and otherwise continuity. This will give the displayed normalization in (1).

### 4.3. Uniform saddlepoint estimate in the full range d≥c log N
We now work throughout the full range. The unscaled threshold u=a/√d=√h is positive. By the first-coordinate density before rescaling and Stirling, the cap proportion v is at most C√d(1−h)^{(d−3)/2}. Therefore −log(1−h)≤2/c+o(1) from v=α/N and d≥c log N, so h≤h_max<1 eventually, with h_max depending only on c. The standardized threshold a→∞ as before by convergence of the coordinate density on fixed compacts, hence dh=a²→∞.

We first establish the uniform cap asymptotic
v ∼ (1−h)^{(d−1)/2}/√(2π d h).                                        (25)
Indeed integrate the density c_d(1−s²)^{(d−3)/2} for s≥u, where c_d∼√(d/(2π)). Set s=u+w x with w=(1−h)/(du), x≥0. Then
(1−s²)/(1−h)=1−2x/d−(1−h)x²/(d²h).
On the support its power (d−3)/2 is bounded above by exp(−(1−3/d)x)≤exp(−x/2), and for fixed x it tends to exp(−x) uniformly as dh→∞. Outside the support the positive-part power is zero; each bounded x eventually lies in the support since dh→∞. Dominated convergence for this rescaling (or the compact-subsequence criterion for uniformity) gives the integral factor ∼1 after extracting c_d w (1−h)^{(d−3)/2}, proving (25). Taking logarithms gives log N=dL_h+O(1+log(dh)) because h is bounded away from 1, and L_h≥h/2, dh→∞. Thus log N∼dL_h. In particular if h→0 then dh∼2 log N. If τ=dh² is bounded, h→0 and d≥c'(log N)^2 for some fixed c'>0, so this case is covered by Sections3–4.2. For unbounded τ we proceed differently.

For two unit directions with inner product r, denote p_2(r)=σ(C(x)∩C(y)), R(r)=p_2(r)/v². In unscaled coordinates the joint density is (d−2)/(2π√(1−r²)) (1−Q)_+^{(d−4)/2}, with Q the positive definite quadratic form in (7) but now of unscaled coordinates. For Q minimized on s,t≥u, both coordinates take value u: writing s=u+x,t=u+y with x,y≥0 gives
Q=2h/(1+r)+2u(x+y)/(1+r)+(x²−2rxy+y²)/(1−r²).
The last summand is nonnegative. If r≤2h−1 the joint probability is zero (the boundary equality has zero measure). Otherwise put B=1−2h/(1+r)>0. Use the change of variables x=w z, y=w z' with w=B(1+r)/(du). The power in the joint density becomes
B^{(d−4)/2} [1−2(z+z')/d−w²(z²−2rzz'+z'^2)/(B(1−r²))]_+^{(d−4)/2}.
After removing the B power, the bracket power is bounded by exp(−(1−4/d)(z+z'))≤exp(−(z+z')/2) on its support, and zero outside. Hence globally for d≥8,
p_2(r) ≤ C (1+r)^2 B^{d/2}/(d h √(1−r²)),  2h−1<r<1.              (26)
If r stays inside a compact subinterval of (−1,1) and B is bounded below by a positive constant, then for each fixed nonnegative z,z' the bracket power tends uniformly to exp(−z−z'), because the quadratic term times d is O(1/(dh))→0. Dominated convergence with the global integrable bound yields
p_2(r) ∼ (1+r)^2 B^{d/2}/(2π d h √(1−r²)),                              (27)
uniformly over such parameters. The prefactor arises from (d−2)/(2π√(1−r²)) times w² B^{(d−4)/2}, with ratio (d−2)/d→1. These are threshold-corner estimates; they do not approximate the spherical probabilities by normal probabilities.

From (25), (26) and (27) one obtains
R(r) ≤ C (1−h)(1+r)^2 (1−r²)^{−1/2} exp(dG_h(r)),                        (28)
with asymptotic equality (without C) uniformly in the compact interior regime just described. The exact density of the inner product r of independent uniform centers is c_d(1−r²)^{(d−3)/2}, where c_d∼√(d/(2π)). Consequently for any fixed k∈{2,3,4},
E R(ρ)^k ∼ M_k(h) exp(d f_k(h)).                                        (29)
We give a uniform justification of the saddlepoint, including tails. On the interval (2h−1,1),
G'_h(r)=h/[(1+r)(1+r−2h)],
F'_{k,h}(r)=kG'_h(r)−r/(1−r²).
The first term is decreasing (strictly when h>0) and the second derivative of (1/2)log(1−r²) is −(1+r²)/(1−r²)^2≤−1. Thus F''≤−1 and there is a unique maximum, interior since derivative tends positively and negatively at the two boundaries. For h=0 the maximum is 0 in (−1,1). At positive h the maximum is positive in r, since derivative at zero is positive when zero in domain, and otherwise the domain is positive. Multiplying the derivative equation by positive denominators shows r²+(1+(k−2)h)r−kh=0, so the unique solution is precisely r_k(h). The positive root is continuous on h∈[0,h_max] and is separated uniformly from each boundary r=1 and r=2h−1, and from −1. These statements follow by the explicit formula, interior strict inequality for each h and compactness. Hence a fixed neighborhood of the maximizing points satisfies all conditions of (27), and all derivatives of F there up to order three are uniformly bounded, with F''≤−1.

Inside this neighborhood the integrand for E R^k, after (28) with asymptotic equality and c_d, is
(1+o(1))√(d/(2π)) A_k(h,r) exp(dF_{k,h}(r)),
A_k(h,r)=(1−h)^k(1+r)^{2k}(1−r²)^{−(k+3)/2}.
The amplitude is smooth, bounded above/below by positive constants in the neighborhood. Rescale r=r_k+z/√d: Taylor around the stationary point gives d(F−f_k)=F''(r_k)z²/2+O(|z|³/√d) for each bounded z, uniformly. Concavity gives d(F−f_k)≤−z²/2, an integrable Gaussian bound. Dominated convergence uniformly then yields amplitude A_k(h,r_k)/√(−F''(r_k)) times exp(d f_k), with relative error tending to zero. The remaining tails are negligible even near the singular endpoints: choose a fixed integer D≥k+3. Since G_h(r)≤−(1/2)log(1−h) is uniformly bounded above, A_k(h,r)exp(D F_{k,h}(r)) is bounded by C(1−r²)^{(D−k−3)/2}≤C. Equation (28) and the density imply the entire integrand there ≤ C√d exp((d−D)F_{k,h}(r)). Outside the fixed neighborhood concavity gives F≤f_k−δ²/2 for some uniform δ>0; f_k is bounded uniformly above and below (indeed nonnegative, as shown next). Integrating over an interval of length 2 gives exponentially small error relative to exp(d f_k). This proves (29) with its exact prefactor.

At r=h, which always lies in the domain for h<1, G_h(h)=−(1/2)log(1−h²)>0 and (1/2)log(1−h²)=−G_h(h). Therefore f_k(h)≥(k−1)G_h(h)>0. At h=0, the elementary formula gives r_k(h)=kh+O(h²), and Taylor at zero yields
f_k(h)=[k(k−1)/2]h²+O(h³),  M_k(h)=1+O(h).                       (30)
For verification, G_h(r)=hr−h²/2+O(h³) when r=O(h), while (1/2)log(1−r²)=−r²/2+O(r⁴). Substitution gives the first expansion. The prefactor formula is smooth and equals one at h=0, giving the second.

Now define S(h,d)=M_2(h) exp(d f_2(h))−1, the bracket in (1a). We claim uniformly in the full range
s_N²:=E H² ∼ v^4 S(h,d),  S(h,d)>0 eventually.               (31)
Here and below asymptotic statements over sequences allow arbitrary oscillation of dimension. Since ∫p_2(x,y)dσ(y)=v², E R=1 and E H²=v^4(E R²−1). If τ=dh²→∞, f_2≥−(1/2)log(1−h²)≥h²/2 and M_2 is bounded below, so (29) gives (31) and S→∞. If τ tends to a bounded positive limit, h→0, (30) implies S∼ exp(τ)−1, and Section4.2 proves (31). If τ→0, (30) gives d f_2∼dh²=τ and M_2−1=O(h)=o(τ) because dh→∞, so S∼τ>0; Section4.1 again gives (31). By subsequences these cases prove (31) and eventual positivity under the full assumptions. They also prove the passage to the simplified variance formula (1) in the logarithmic-square subrange.

Finally, we check the weaker moment requirements needed in the wider dimension range, since the bounded-ratio bound (18) need not hold when τ→∞. We claim
N E|H|³/s_N²→0, E H⁴/(N²s_N^4)→0.                              (32)
When τ bounded these follow from (18), s_N=O(v²), N large. For τ→∞, (29),(31), positive bounded prefactors, and H=v²(R−1) yield
N E|H|³/s_N²≤ C N v² exp(d(f_3−f_2)),
E H⁴/(N²s_N^4)≤ C N^{−2} exp(d(f_4−2f_2)).                            (33)
To bound these ratios, note that for each h>0 and r<1 in the domain, G_h(r)<L_h (strict), since B<1−h. In particular G_h(r_k(h))/L_h≤1−ε_k for some ε_k>0 uniformly on 0<h≤h_max: the ratio is continuous, strictly below one on the compact positive range, and extends at h=0 with value zero from (30) and G_h(r_k)=O(h²), L_h∼h/2. By comparing maxima at the same r,
f_3−f_2≤G_h(r_3)≤(1−ε_3)L_h,
f_4−2f_2≤2G_h(r_4)−f_2≤2(1−ε_4)L_h
(the last uses f_2≥0). Since dL_h∼log N and Nv²=α²/N, the bounds (33) are N^{−ε_3+o(1)} and N^{−2ε_4+o(1)} up to fixed constants, both tending to zero. Subsequence reasoning again proves (32) in general.

## 5. Higher-order terms are negligible
Set s_N²=EH(ρ)²>0 for large N by (31). Since |H|≤v, N|H|≤α. For large N, using absolute values and the elementary exponential power-series bound,
Σ_{k=3}^N binom(N,k)(1−v)^{2(N−k)} E H^k
≤ E Σ_{k=3}^N (N|H|)^k/k! ≤ C_α N³ E|H|³.
Compared with binom(N,2) s_N² this ratio tends to zero by (32). Also (1−v)^{2(N−2)}→e^{−2α}. The exact variance (6) and (31) now prove (1a), including its simplification (1). Orthogonality in (4) shows the squared L² error in retaining only k=2 is exactly the discarded variance, proving (2). In the regime τ→0, replace H by φ(a)^2ρ: both kernels have zero conditional mean with either endpoint integrated out (the first by Fubini and constant cap area, the second by sphere symmetry). Their difference remains degenerate, so for distinct pairs the errors are mutually orthogonal even when pairs share one endpoint. The L² error squared of the sum is binom(N,2) times the single-pair error in (19); comparing with (17) proves (3).

## 6. Gaussian limit for the pair term
This section proves a CLT for the degenerate pair sum without assuming asymptotic linearity of the kernel. All integrations are with the normalized sphere measure in the dimension at hand. Denote
S_N=Σ_{1≤i<j≤N}H(X_i,X_j), K_2(x,y)=∫H(x,z)H(y,z)dσ(z).
The kernel H is real symmetric, bounded and rotation invariant, and its integral in either variable is zero. The integral operator T_H is Hilbert–Schmidt on L²(σ). By the classical spherical harmonic decomposition/Funk–Hecke formula it acts by one real scalar λ_l on each space of spherical harmonics of degree l. The constants (l=0) have eigenvalue zero by degeneracy. In dimension d≥3 the multiplicities are
D_l=binom(d+l−1,l)−binom(d+l−3,l−2)
=(2l+d−2)(l+d−3)!/[l!(d−2)!]≥d, l≥1,
with the second binomial interpreted as zero for l=1. The inequality follows directly from the product formula, or by observing that D_1=d and D_l is nondecreasing for d≥3. The Funk–Hecke assertion applies to bounded measurable zonal kernels (polynomials first, then L² approximation); no positive definiteness assumption is needed. Hilbert–Schmidt norm identities give
s_N²=∫∫H²dσdσ=Σ_{l≥1}D_l λ_l²,
∫∫K_2²dσdσ=Σ_{l≥1}D_l λ_l^4≤s_N^4/d.                                 (23)
Indeed each λ_l²≤s_N²/d, then sum. K_2 too has zero integral in either endpoint by Fubini.

Let F_j be the sigma-field generated by X_1,...,X_j, and D_j'=Σ_{i<j}H(X_i,X_j), j=2,...,N. This is a martingale difference array by degeneracy. Its variance scale B_N²=binom(N,2)s_N² is exact, since distinct pair terms are orthogonal. The conditional quadratic variation is
Σ_j E[(D_j')²|F_{j−1}]
=B_N²+2Σ_{1≤i<k≤N−1}(N−k)K_2(X_i,X_k).                               (24)
The diagonal term for each pair is s_N² independently of X_i because ∫H(x,z)²dσ(z) is constant by rotational transitivity. Off-diagonal quantities in (24) are mutually orthogonal for distinct unordered pairs, by degeneracy of K_2. Using (23), their weighted sum has variance ≤C N^4 s_N^4/d. Dividing by B_N^4=Θ(N^4 s_N^4), this tends to zero as d→∞. Thus normalized conditional quadratic variation tends to one in L².

For fourth moments, condition on X_j: then H(X_i,X_j), i<j, are independent centered, identically distributed variables whose moments are deterministic by rotational transitivity. Their second moment is s_N² and fourth moment m_{4,N}=EH^4. Therefore
E[(D_j')^4]=(j−1)m_{4,N}+3(j−1)(j−2)s_N^4.
Summing over j and invoking (32), we get
Σ_j E[(D_j'/B_N)^4] ≤ C [m_{4,N}/(N²s_N^4)+1/N]→0.
So the Lindeberg condition holds in expectation, hence also its conditional version in probability by Markov's inequality. The martingale central limit theorem yields S_N/B_N→N(0,1) (e.g. Hall–Heyde, *Martingale Limit Theory and Its Application* (1980), Chapter3). The conditional variance condition and Lindeberg are exactly the hypotheses of its standard triangular-array formulation, with terminal sum one. Combine with the L² approximation (2), (1a) and normal symmetry to conclude the claimed CLT for V. The equivalence to the squared norm in (3) is the elementary identity ||ΣX_i||²=N+2Σ_{i<j}⟨X_i,X_j⟩.

## 7. All-dimensional central limit theorem
For completeness, the present theorem plus the Hoehner–Thäle method proves convergence in law to standard normal for every dimension sequence d(N)≥2 and every fixed α>0 (no restriction on relative growth). For α=1, this follows immediately by splitting into d≥c_0 log N (our theorem) and d≤c_0 log N (their Theorem1 with sufficiently small c_0>0). We verify the routine fixed-intensity adjustment in the small-dimensional range, to keep the overall assertion precise.

Use Hoehner–Kur Theorem4.1 for m=ceil(α M) independent caps of area 1/M, variance at least e^{−C_1α} c_1^{d−1}/M when M≥C^d, with absolute c_1∈(0,1), C>1. Let M=ceil(N/α), m=ceil(αM). Couple the first min(N,m) centers with our original centers, using nested caps of the two deterministic areas. Since |m−N|=O_α(1), |1/M−α/N|=O_α(N^{-2}), the two covered proportions differ deterministically by O_α(N^{-1}), by adding missing caps and bounding the measure of each concentric-cap symmetric difference. Thus their centered L² norms differ by O_α(N^{-1}). For d≤c_0 log N, with c_0 small enough, M≥C^d for large N and this norm error is negligible compared with the lower standard deviation c_1^{(d−1)/2} M^{-1/2}. It follows that the original variance is at least c_α c_1^d/N.

We next apply the same symmetric-function Berry–Esseen inequality as Hoehner–Thäle Proposition5 (from Shao–Zhang 2025), with their recombination notation. Replacing one center changes covered volume by at most v=α/N. A nonzero second replacement difference involving i,j requires intersection between one of the at most two caps for i and one of the at most two caps for j, as in their Lemma7: if all cross intersections empty, the two coverage changes add independently on disjoint supports, even with a fixed background union. If θ is the cap angular radius (less than π/2), this requires centers at distance at most 2θ for some pair of versions of the two centers. To allow even recombinations chosen from the samples rather than fixed beforehand, take the union over all nine pairs among the three independent copies available at each index. A fixed version-pair has probability p_N, the area of the cap of radius 2θ. Using the polar angle integral of sin^{d−2} t, substitution t=2s and sin(2s)≤2 sin(s) give p_N≤2^{d−1}v. For two nonzero second differences involving indices (1,2) and (1,3), condition on all versions of center 1. All versions of centers 2 and 3 remain independent, and each of the at most 81 choices of two fixed-version intersection events has probability p_N². The suprema over recombinations in their Proposition5 therefore satisfy δ_1≤9p_N v^4 and δ_2≤81p_N² v^4, and the first-difference fourth moment is at most v^4. The Berry–Esseen upper bound is consequently at most
12√N/Var(V) [√(9N p_N v^4)+N√(81p_N² v^4)+v²]
≤ C_α (2/c_1)^d /√N.
Choose c_0 small enough that this tends to zero, in addition to the preceding requirements (e.g. any positive c_0 below 1/(2log(2/c_1)) and 1/(2log C)). This proves the desired small-dimensional CLT, including fixed dimensions. It is the credited Hoehner–Thäle method with the explicit fixed-intensity adjustment, not a new independent low-dimensional CLT mechanism. For any sequence of dimensions, the two ranges partition N and the convergence holds in both, proving the all-dimensional corollary. The sharp variance formula (1a) is asserted only in the higher-dimensional range; no exact fixed-d variance claimed here.

## 8. Scope and prior art
The exact critical variance factor e^{4(log N)^2/d}−1 depends on the quadratic radial correction for spherical projections; independent Gaussian-coordinate heuristics without this correction give incorrect pair centering. In the faster-dimensional regime the first harmonic alone suffices; at the critical regime all harmonics of the pair overlap can contribute, and the rotational multiplicity argument (23) avoids estimating them individually. This gives a simple transferable way of proving Gaussianity of rotationally invariant degenerate U-statistics when the kernel fourth moment is suitably bounded.

Primary sources verified Dec25 2026:
- S. Hoehner and G. Kur, *A Concentration Inequality for Random Polytopes, Dirichlet–Voronoi Tiling Numbers and the Geometric Balls and Bins Problem*, Discrete Comput. Geom.65 (2021), 730–763, DOI10.1007/s00454-020-00174-3, https://arxiv.org/abs/1801.00167 (v7), §4/Theorem4.1. Credits mean/variance framework and earlier questions.
- S. Hoehner and C. Thäle, *Central Limit Theorem for Random Partial Sphere Coverings in High Dimensions*, https://arxiv.org/html/2604.07711v1 (April2026), Theorem1 and Remark2, bound requiring d≤a small positive multiple of log N. Their local replacement-difference and Berry–Esseen proof is distinct, and not claimed here. Their Remark3 describes partial formal verification of their result; our result is not formally verified.
- S. Hoehner and G. Kur, *On the Optimality of Random Partial Sphere Coverings in High Dimensions*, https://arxiv.org/abs/2501.10607, latest abstract restricted antipodal deterministic configurations with log N=o(√d). Related but not a fluctuation theorem.
- A.J. Stam, *Limit theorems for uniform distributions on spheres in high-dimensional Euclidean spaces*, J. Appl. Probab.19 (1982), 221–228, classical Gaussian approximation of sphere coordinates and inner products. We prove the needed moving-tail comparisons rather than use fixed-coordinate weak approximation at rare probabilities.
- P. Hall and C.C. Heyde, *Martingale Limit Theory and Its Application*, Academic Press (1980), Chapter3, standard martingale CLT.
- Classical spherical harmonic decomposition, dimension formula and Funk–Hecke theorem; see e.g. C. Müller, *Spherical Harmonics*, Springer Lecture Notes in Mathematics 17 (1966). No novelty claimed for these facts or for orthogonal centered product decomposition.

Indexed exact-title/author and high-dimensional variance/Hoeffding-chaos queries returned the original Hoehner–Kur and Hoehner–Thäle papers and unrelated random geometric graph results, but no exact matching logarithmic-square variance/CLT or full logarithmic-and-higher saddlepoint variance. Direct independent WRS screening Dec25: exact source IDs 2604.07711 and adjacent 2501.10607 both zero works; title `high dimensional partial sphere covering central limit` zero; fulltext `Hoehner Thale sphere covering pair chaos` zero pages among 12,635 indexed PDF versions. Direct LTS screening of both exact arXiv IDs (2604.07711: 77 fuzzy records; 2501.10607: 57 fuzzy records) found neither exact title nor ID, and broad author/title searches found no matching result in returned records. Registry coverage is not exhaustive. Priority remains provisional. The present theorem establishes exact variance above any positive logarithmic dimension multiple and a CLT in all dimensions when combined with the original low-dimensional method. It does not assert exact variance for d=o(log N), a full deterministic optimality theorem, a dimension-sensitive large-deviation inequality, formal verification, or external expert acceptance.
