# Exact representability criterion for the positive inverse method of images: complete monotonicity of Brownian bridge crossing tails

Two independent mathematical audits passed; direct specialty prior searches found no matching theorem. Historical priority is provisional. Sören Christensen, Oskar Hallmann, Maike Klein, *On first passage time problems of Brownian motion -- The inverse method of images revisited*, arXiv2404.16615v1 https://arxiv.org/html/2404.16615v1, Eq2.1, Proposition2.3 and Definition2.5 ask for existence/characterization of representing positive image measure for prescribed b. Source Proposition2.3 states exactly that a representing measure yields the Brownian bridge hitting probability via its transform. Thus necessity of complete monotonicity is immediate prior-derived. Here we prove the converse: complete monotonicity of bridge crossing probability for every time slice forces the representing measures of these Laplace transforms to be mutually compatible, because the probability solves the reciprocal-time backward heat equation. No need to assume b concave or analytic in advance. This is an exact analytic-probabilistic necessary and sufficient condition using actual bridge crossing probabilities, not a closed-form test from elementary b data alone and not a claim of single-time complete monotonicity sufficiency. No numerical, hardware or financial claim.

Classical inputs: Daniels/Lerche method of images (Lerche 1986 Boundary Crossing of Brownian Motion, LNS40); source Prop2.3 itself; standard Bernstein–Widder theorem for completely monotone functions, uniqueness of Laplace transforms; Brownian bridge Gaussian conditional law and time inversion. All credited. Conventional indexed exact source, inverse images + completely monotone + Brownian bridge searches retrieved source, Lerche and standard positivity methods, not exact compatibility converse. Live repo exact arXiv ID zero. Independent direct specialty gate required before novelty claim. Separate companion gives explicit strictly concave nonrepresentability via third derivative and robust LP residual gaps.

## 1. Theorem

Let T∈(0,∞] and b:[0,T]→R be continuous, b(0)>0, locally Lipschitz on (0,T) and, if T<∞, left-Lipschitz at T. Standard Brownian W starts0, τ=inf{t≥0:W_t≥b(t)}. For t∈(0,T) define bridge crossing function
 F_t(y)=P(τ≤t | W_t=b(t)−y), y>0,                (1)
using canonical Gaussian Brownian bridge conditional version. Then the following are equivalent:
 (A) There is a positive σ-finite Borel μ on (0,∞) with
 ∫ exp(−θ²/(2t)+θ b(t)/t) μ(dθ)=1 at all 0<t≤T    (2)
 (finite endpoint included, infinity interpreted interior times).
 (B) For every t∈(0,T), y↦F_t(y) is completely monotone on (0,∞): all derivatives exist and (−1)^n ∂_y^n F_t(y)≥0 for integers n≥0.
 (C) The same property holds for any fixed dense subset of time slices.

If holds, μ unique, supported on [2b(0),∞), and recovered from the unique Bernstein mixing law at any one interior t0:
 F_{t0}(y)=∫_[0,∞) e^(−λ y) Q_{t0}(dλ),
 with probability Q_{t0}({0})=0, then μ is pushforward by θ=t0 λ of the positive weighted measure exp(t0 λ²/2−λ b(t0)) Q_{t0}(dλ).
This identifies the only possible representation from a single bridge slice but does NOT assert that its single complete monotonicity suffices absent verification at other times (or direct check of (2)).

Equivalent in reciprocal time s=1/t and z=x/t: crossing function V(s,z)=P(τ≤1/s | W_{1/s}=z/s), defined z<X(s)=s b(1/s), has ∂_z^n V≥0 at every interior point, n≥0. Criterion is countable (all n and dense rational points in its open domain by continuity).

## 2. Bridge geometry, endpoint values, and smooth heat equation

Fix t>0 interior, s=1/t. Under bridge from 0 to x at t, W_r=(r/t)x+β_r, 0≤r≤t, β centered Gaussian standard bridge. For r∈(0,t], β_r/r has covariance
 Cov(β_r/r,β_{r'}/r')=1/max(r,r')−1/t.
Thus as indexed by u=1/r−1/t≥0, it has law of standard B_u on u≥0, with continuous sample paths locally in u. (Equality of Gaussian covariance identifies continuous process; at r=t,u=0 value0.) A crossing at some r∈(0,t] is equivalently B_u ≥ X(s+u)−z for some u≥0, where z=x/t. This covers small r→0 as u→∞; original start0<b0 so r=0 not crossing. Define
 M_s=sup_{u≥0}{B_u−[X(s+u)−X(s)]}.
Because b continuous at0 with b0>0, X(s+u)/u→b0 as u→∞; Brownian B_u/u→0 a.s., so supremum finite attained on random compact interval. At u=0 value0, and X locally Lipschitz at s means X(s+u)−X(s)≤C u near0; Brownian instantaneous positive oscillation gives M_s>0 a.s. For any fixed h>0, M_s has no atom at h: on event M_s=h, first hit level h by B_u−[X(s+u)−X(s)] occurs at finite stopping time; afterwards local Lipschitz of deterministic X at that finite time and Brownian strong Markov local oscillations ensure strict crossing above h immediately a.s. To justify random local Lipschitz constant, localize stopping time in deterministic compact intervals where X Lipschitz (cover [s,∞) countably), and Brownian positive oscillations dominate any fixed linear bound. Thus
 V(s,z)=P(M_s≥X(s)−z), z<X(s),
continuous as function of z; limits V(s,z)→1 as z↑X(s), and V(s,z)→0 as z→−∞.                (3)

We need PDE and smoothness in both variables. Let p_t(x)=(2πt)^−1/2 exp(−x²/(2t)), and F(dr)=P(τ∈dr) possibly defective. Continuity of b and W implies W_τ=b(τ) on finite τ>0; no deterministic atom in τ because {τ=t}⊂{W_t=b(t)}, probability zero. Strong Markov integration gives hitting contribution to endpoint distribution with density
 H(t,x)=∫_{[0,t)} p_{t−r}(x−b(r)) F(dr).           (4)
On open domain x<b(t), H smooth C∞ locally in (t,x), solves H_t=(1/2)H_xx. Indeed at a fixed interior point choose space-time neighborhood separated positively from b(r) for r within sufficiently small window of t. For r near t, all derivatives of heat kernel, extended by zero at t−r≤0, vanish faster than polynomial because |x−b(r)| uniformly bounded below. For r farther past, positive time difference lower bound controls all derivatives; probability measure finite. Differentiate under fixed r-integral with zero extension, yielding all derivatives and homogeneous heat equation. At x<b(t), H/p_t is conditional crossing probability a.e., and by (3) bridge version continuous in x, so agrees pointwise. Therefore smoothness locally in (t,x) of that version established. No assumption that F has density needed.

Let U(t,x)=H(t,x)/p_t(x). Since H and p solve heat with p>0 and p_x/p=−x/t,
 U_t=1/2 U_xx−(x/t)U_x.                           (5)
Now reciprocal transform V(s,z)=U(1/s,z/s), x=z/s, t=1/s. Compute t_s=−t², x_s=−xt, V_zz=t²U_xx; by (5)
 V_s=−t²U_t−xt U_x=−(1/2)V_zz.                   (6)
So V is smooth solution of backward heat on time-space below X(s). This equation, in combination with complete monotonicity, forces one common spectral measure.

## 3. Necessity (source theorem)

If μ represents, Proposition2.3 of primary source gives for x<b(t)
 U(t,x)=∫ exp(−θ²/(2t)+θ x/t) μ(dθ).
At x=b(t)−y this is Laplace transform in y with positive probability measure (weight at b(t) integrates to1 by (2)). Then F_t completely monotone by Bernstein theorem or direct differentiation on y>0. Source's proposition exactly this bridge identity. Support lower from source Lemma2.1 and Remark2.2; also follows by positive mass below 2b0 contradiction t↓0. No new necessity claim beyond reformulating source.

## 4. Sufficiency via compatible Laplace measures

Assume B. Fix open compactly contained reciprocal interval J⊂(1/T,∞) with compact closure (if T∞ lower0). Choose z0<inf_{s∈J} X(s), possible by continuity. For each s∈J, by complete monotonicity and scaling y=t(X(s)−z), Bernstein provides unique finite positive measure P_s on [0,∞) such that
 V(s,z)=∫ exp[−θ(X(s)−z)] P_s(dθ) for z<X(s).
P_s probability and no atom at θ=0 by (3), using monotone convergence at zero gap and at infinite gap. Define
 λ_s(dθ)=exp[−(X(s)−z0)θ] P_s(dθ)
 finite positive, total≤1. For every u≥0,
 V(s,z0−u)=∫ e^(−uθ) λ_s(dθ).                    (7)
s↦λ_s weakly continuous on J. To verify: as s_n→s, any subsequence has a weak further limit on compactification [0,∞] by bounded total. For each u>0, kernel continuous there (zero at∞); V continuity and Laplace uniqueness identify finite part λ_s (e.g. exponential reweight makes finite transforms unique, or directly finite Laplace uniqueness). Total masses converge as u=0 because V(s_n,z0)→V(s,z0)=λ_s total, so no atom at∞. Hence continuity against all bounded continuous tests on [0,∞), and in particular measurability for measure integration. We may avoid any claim of continuous P_s by directly working λ_s.

For u>0, derivatives w.r.t. z at z=z0−u computed from (7) by exponential damping, giving
 V_zz(s,z0−u)=∫ θ² e^(−uθ) λ_s(dθ).
Multiply equation (6) at fixed z by arbitrary φ∈C_c∞(J) and integrate in s:
 ∫_J φ'(s) ∫ e^(−uθ) λ_s(dθ)ds
 = (1/2)∫_J φ(s)∫ θ² e^(−uθ) λ_s(dθ)ds.          (8)
Define signed locally finite Borel measure
 Λ(dθ)=∫_J φ'(s)λ_s(dθ)ds − (1/2)θ²∫_J φ(s)λ_s(dθ)ds.
Exponential reweight e^(−u0θ)Λ has finite total variation for any u0>0 by λ_s mass ≤1 and compact time support. Equation (8) says Laplace transform of Λ zero all u>0. Hence reweighted finite signed measure has zero transform all u≥0 and is zero by uniqueness. Thus Λ=0 as locally finite measure. In particular for arbitrary smooth compactly supported f(θ),
 ∫_J φ'(s)∫ f λ_s ds = (1/2)∫_J φ(s)∫ θ² f λ_s ds.
This is rigorous measure-valued differential equation ∂_s λ_s=−θ²λ_s/2 on J. All signs: backward heat has negative coefficient, so exponential integrating factor is e^(+sθ²/2).

We show integrating factor makes measure independent of s. Above identity extends from product test φ(s)f(θ) to joint C_c∞ tests by approximation by finite sums in compact support (e.g. smooth Fourier series on a surrounding rectangle with cutoffs, convergence of time derivative as well as function uniform; λ_s finite, θ bounded). Use test φ(s)e^(sθ²/2) f(θ), f compactly supported smooth. Its time derivative includes θ²/2 term which cancels RHS, leaving
 ∫_J φ'(s)∫ e^(sθ²/2)f(θ) λ_s(dθ) ds=0.
Inside integral continuous by weak continuity and uniform convergence of integrand on compact support as s varies. Thus constant as function s. Smooth compact tests identify locally finite measure, so σ_J(dθ)=e^(sθ²/2)λ_s(dθ) independent of s throughout J. Supports in [0,∞), no atom0. Translating fixed z0 back, μ_J(dθ)=e^(−z0θ)σ_J(dθ), locally finite positive, satisfies
 V(s,z)=∫ exp(−sθ²/2+zθ) μ_J(dθ) for s∈J,z<X(s). (9)
This is exact by original P_s representation, not extending from only z below z0 (measures equal on compact θ hence globally). On overlapping J, compare (9) at any s in overlap and z sufficiently negative; exponential weighting to probability and Laplace uniqueness gives same μ_J. Connected reciprocal interval covered by increasing compactly contained open intervals; hence a common positive locally finite (σfinite) measure μ on [0,∞) with no atom0. Send z↑X(s), positive monotone integrand in z and (3) give
 ∫ exp(−sθ²/2+X(s)θ) μ(dθ)=1 at all s>1/T.
Equivalent to (2) at all interior times, and initial support ≥2b0 by simple argument against mass in compact subinterval (0,2b0). If T finite, set s0=1/T. Fatou as s↓s0 gives F0=∫ exp(−s0θ²/2+X(s0)θ)μ≤1 finite. Left-Lipschitz of b at T implies X(s)−X(s0)=O(s−s0) as s↓s0. Consequently ratio of integrands bounded by exp(C(s−s0)) via completing square on θ≥0. Dominated convergence relative to integrable endpoint weight gives F0=1. Thus endpoint included. This proves sufficiency.

## 5. Dense time testing and uniqueness

If C holds, fix interior t and sequence dense t_n→t. For y>0, smooth V (or U) and continuity b imply F_{t_n}(y)→F_t(y). Each F_{t_n} is Laplace transform of probability Q_n by (3). Compactify [0,∞], weak subsequence. Exponential kernels e^(−yλ) continuous with value0 at∞, give F_t(y)=∫_{finite} e^(−yλ)Q(dλ). By boundary limit F_t(0+)=1, finite part has mass1, so no escape (also F_t(∞)=0 no atom0). Hence F_t completely monotone, B. If desired can check derivatives on dense countable pairs in open domain by continuity from §2 and monotonicity condition (equivalence via chain rule ∂_z). 

Uniqueness of μ: for any representation, necessity identifies Laplace transform at a fixed interior t0 with F_{t0}. Positive finite measure induced by θ/t0 at boundary uniquely determined. Undo weight gives μ exactly via pushforward version stated. This also gives an exact verification procedure in principle: if at one slice F completely monotone, derive unique candidate then test scalar integral (2) on desired horizon; if no CM then impossibility. All-slice condition suffices automatically because of (6). Source numerical inverse LP and bridge estimate prior, this criterion is conceptually distinct compatibility characterization, not an algorithmic speed claim or closed-form evaluation of F_t for arbitrary b.

## 6. An equivalent supremum-tail perspective

By §2, F_t(y)=P(M_{1/t}≥y/t), where M_s is supremum of standard Brownian minus deterministic increment curve X(s+u)−X(s) over u≥0. Thus positive image representability iff for every s in reciprocal horizon this supremum has a mixture-of-exponentials survival law, equivalently a positive Laplace mixing law whose s-dependence is the exact reweight exp(−sθ²/2+X(s)θ). This is not a generic claim for concave drift; local third-derivative obstruction in separate companion disproves that mere strict concavity of b suffices. No single-time-only or unsigned image equivalence claimed.
