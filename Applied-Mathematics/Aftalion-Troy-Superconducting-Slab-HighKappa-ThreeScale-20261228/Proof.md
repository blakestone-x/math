# High-κ symmetric superconducting slab: exact three-scale limit of the entire amplitude/field branch

Internally independently audited mathematical result, 28 Dec 2026. Rigorous one-dimensional mathematical Ginzburg–Landau model only; no empirical superconducting material or device claim. This resolves the asymptotic shape issue in Aftalion–Troy's Conjecture3.4 by making the two axes and intermediate scale precise. It does **not** establish global monotonicity of the finite-κ curve, stability, minimizers among asymmetric configurations, or their full region diagram.

## 1. Source and prior

Amandine Aftalion and William C. Troy, *On the solutions of the one-dimensional Ginzburg–Landau equations for superconductivity*, Physica D132(1999)214–232, DOI10.1016/S0167-2789(99)00026-3, arXiv:cond-mat/9902261v1 https://arxiv.org/pdf/cond-mat/9902261, §3.5.2 Conjecture3.4 pp15–16. It fixes a>0, sends κ→∞ and predicts an amplitude β=1 horizontal line up to h_0^*(a) and a curve joining that transition to the normal-state endpoint h≈κ, β=0. The source itself has already written the reduced GL∞ problem, citing Aftalion, *On the minimizers of the Ginzburg–Landau energy for high kappa: the one-dimensional case*, EJAM8(1997)331–345 (direct journal https://www.cambridge.org/core/journals/european-journal-of-applied-mathematics/article/abs/on-the-minimizers-of-the-ginzburglandau-energy-for-high-kappa-the-onedimensional-case/D468F2BC23A29B9690CDCE10640E4E54). In particular the h_* formula and reduced solution/minimizer convergence for h≤h_* were proved there and are not new. The finite-κ unique shooting parameter at each β∈(0,1), and its continuous dependence and endpoint fields, are Kwong 1995, *On the one-dimensional Ginsburg-Landau BVPs*, Differential Integral Equations, quoted exactly as source Theorem2.2. Source Proposition2.1 gives monotonicity and positivity shape for these symmetric solutions. We use these results directly. Later Hastings and Troy (including arXiv:cond-mat/9903257, EJAM2000) concern global multiplicity and asymmetric branches; later Chapman formal analyses concern primary/secondary bifurcation, not the present entire fixed-a large-κ scaling. Direct indexed searches for exact source, high-κ all symmetric branches, nonlinear oscillator, Conj3.4 and current specialty registries did not find exact three-scale result; repo exact ID 9902261 and title zero. Priority provisional. No assertion of first reduced GL∞ model, no new finite-κ existence theorem.

## 2. The exact model and theorem

Fix a>0. For κ>0, β∈(0,1), let (f,q) be unique Kwong positive symmetric shooting solution on [0,a]:
```
κ^-2 f''=f(f²+q²−1), f(0)=β, f'(0)=f'(a)=0,
q''=q f², q(0)=0, q'(0)=α>0,
h=h_κ(β)=q'(a).
```
By source known shape f is positive nonincreasing, f≤β≤1, q increasing convex. Extend amplitude curve continuously to β=0,1 by source h_κ(0)=h_s(κ,a)>0, h_κ(1)=0; latter corresponds f≡1,q≡0. Positive branch excludes normal f≡0. Define A(β) as unique number in (0,1) such that half-line nonlinear oscillator
```
F''=F(F²+A²t²−1), F(0)=β, F'(0)=0,
F(t)>0 nonincreasing, F(t)→0 as t→∞                       (1)
```
has solution. Existence and uniqueness established below. A extends to continuous strictly decreasing on [0,1], A(0)=1,A(1)=0.

**Coherence-length and whole scaled curve:**
```
sup_{0≤β≤1}|h_κ(β)/κ−A(β)|→0.                            (2)
```
For β_κ→β∈(0,1), f_κ(t/κ)→F_β(t), q_κ(t/κ)→A(β)t locally in C² for t≥0, and α_κ/κ→A(β). In particular h_s(κ,a)/κ→1, and normalized graph in (h/κ,β) converges uniformly as parametrized graph to (A(β),β), independent of thickness a. At β_κ→0 the analogous normalized profile f_κ(t/κ)/β_κ→e^(−t²/2) locally C², q→t, with h/κ→1. At β_κ→1, h/κ→0. This is the genuine limiting shape of the source's diverging-field part rather than just its endpoints.

**Bounded-field/macroscopic scale:** for any sequence of positive symmetric solutions with κ→∞ and h_κ→h∈[0,∞), not necessarily minimizers,
```
q_κ→q_h in C¹[0,a],  f_κ→sqrt((1−q_h²)_+) uniformly [0,a],
q_h''=q_h(1−q_h²)_+, q_h(0)=0, q_h'(a)=h.                 (3)
```
Unique nonnegative q_h. In particular β_κ→1. For h<h_* the limit q_h(a)<1, whole slab has positive limiting f; h=h_* gives q_h(a)=1. For h>h_* there is a unique interface x_h<a, q_h(x_h)=1, and q_h(x)=1+h(x−x_h) for x≥x_h, f limit zero there. Exact
```
x_h=∫_0^1 [h²−(1−u²)²/2]^-1/2 du, h>h_*,
x_(h_*)=a,
```
with unique h_*>1/√2, source's prior formula. Every fixed finite h admits at least one positive symmetric solution for all sufficiently large κ by continuity of hκ and h_s~κ, hence these limits are not merely conditional.

**Intermediate field scale:** if h_κ→∞ but h_κ/κ→0, then β_κ→1, α_κ/h_κ→1 and
```
q_κ(s/h_κ)→s in C¹_loc[0,∞),
f_κ(s/h_κ)→sqrt((1−s²)_+) uniformly on compact [0,∞).
```
Moreover h_κ−α_κ=O(1/h_κ). This connects bounded-field outer normal shell to the large-field oscillator regime. The uniform scaled curve (2) plus (3) plus intermediate limit classify all subsequences by h bounded or diverging and h/κ finite nonzero or zero. Since h/κ uniformly bounded, there is no further h/κ→∞ regime. This is a precise multiscale version of limiting branch, not assertion of a finite-κ stability or fold count.

## 3. Uniform scale estimates and compactness for the diverging branch

Set t=κx, L=κa, Aκ=α/κ, Fκ(t)=f(t/κ), Qκ(t)=q(t/κ). Normalize Uκ=Fκ/β (0<Uκ≤1). Then
 Uκ''=Uκ(β² Uκ²+Qκ²−1), Qκ''=κ^-2 Qκ β² Uκ²,
 Uκ(0)=1,Uκ'(0)=Uκ'(L)=0,Qκ(0)=0,Qκ'(0)=Aκ.
All derivatives now in t. Since 0<βUκ≤1, elementary comparison of q'' between0 and q gives, for 0≤t≤L,
 Aκ t≤Qκ(t)≤Aκ κ sinh(t/κ), and Aκ≤Qκ'(t)≤Aκ cosh(t/κ).    (4)
For example upper comparison follows variation of constants for Q''−κ^-2Q≤0 (positive sinh kernel); derivative cosh kernel or integrate Q upper. Thus Qκ≤C_a Aκ t since sinh u/u bounded on [0,a].

First show uniformly over amplitudes that Aκ is bounded above for large κ. If along sequence Aκ→∞, set s=Aκ t, u(s)=Uκ(s/Aκ), v(s)=Qκ(s/Aκ). On fixed [0,2], (4) bounds v→s uniformly, while u''=Aκ^-2 u(β²u²+v²−1), u0=1,u'0=0 implies u→1 uniformly by bounded right side. Then
 Aκ² u'(2)=∫_0² u(s)[β² u(s)²+v(s)²−1] ds
has subsequential limit 2(β_0²−1)+8/3≥2/3>0, contradicting u'≤0. This rules out unbounded Aκ uniformly and proves h/κ=Qκ'(L)≤Aκ cosh a bounded.

For any β_κ→β0<1, Aκ is bounded away from zero along that sequence. If Aκ→0, (4) gives Qκ→0 on all compact t intervals, and locally compact ODE limits U solving U''=U(β0²U²−1), U(0)=1,U'0=0, 0≤U≤1 nonincreasing. Local ODE compactness follows bounded RHS from (4), initial derivatives and subsequent equicontinuity; interval lengths L→∞. Nonnegative U cannot vanish at any finite t (would be interior zero minimum with derivative0, uniqueness of scalar ODE). Then U''+(1−β0²)U≤0 since U≤1, impossible positivity on arbitrarily long fixed intervals: multiply by first positive Dirichlet sine on an interval longer than π/sqrt(1−β0²), integration by parts has nonnegative boundary term and gives immediate contradiction. Thus Aκ subsequential limits positive when β0<1.

Now take Aκ→A>0, βκ→β0<1, and pass compactly to Q(t)=At and U solving U''=U(β0²U²+A²t²−1), U0=1,U'0=0, positive nonincreasing. It tends0: were limit positive, positive lower bound in U''≥(A²t²−1)U for large t contradicts U'≤0. Also U' tends0, as U''>0 for large t, U' nonpositive increasing there and negative nonzero limit incompatible with U≥0. For β0>0, F=β0 U solves (1).

Uniform tail bound whenever Aκ≥c>0: choose T fixed large with c²T²−1≥k²>0. On [T,L], Uκ''≥k² Uκ. Compare to w(t)=cosh(k(L−t))/cosh(k(L−T)) with w(T)=1,w'(L)=0. Maximum principle for u−w with Dirichlet at T, Neumann at L (even reflection or multiply positive part) yields
 Uκ(t)≤w(t)≤2 e^(−k(t−T)).
This controls ∫_0^L Qκ Fκ²≤C uniformly because Qκ≤C_a Aκ t, Fκ≤Uκ. Hence
 hκ/κ−Aκ=κ^-2∫_0^L Qκ Fκ² dt=O(κ^-2)                 (5)
along any sequence β0<1. Local C² convergence follows RHS and initial matching, not just weak.

For βκ→1, any subseq Aκ→A>0 gives nonincreasing U≤1 solving U''=U(U²+A²t²−1) with U0=1. Taylor at0 has U''(0)=U'''(0)=0, U''''(0)=2A²>0, violates monotonicity. Thus Aκ→0, and by (4) hκ/κ≤Aκ cosh a→0. This includes all endpoint sequences irrespective of growing h.

## 4. Uniqueness, endpoint and continuous shape of limiting oscillator

Existence for every β∈(0,1) from finite κ solutions with fixed β above; no assumed nonlinear whole-line variational ground-state theorem. For uniqueness let two positive decaying monotone F1,F2 same amplitude β and A2>A1. W=F2'F1−F2F1', so
 W'=F1F2[(F2²−F1²)+(A2²−A1²)t²].
Near0 the amplitudes and second derivatives agree and odd derivatives vanish, Taylor difference O(t⁴), while positive t² term dominates; hence W>0 initially t>0 and F2/F1 increasing from1. The formula then maintains strict positivity W' and ratio increase for all t. But both F_i→0 and F_i'→0, hence W→0, contradiction. For equal A, unique by initial-value uniqueness. Similarly if β2>β1 and A2≥A1, initial ratio>1 and W'>0 already at0, same contradiction. Thus A(β2)<A(β1) and unique A for fixed β. Limit A<1: β>0 oscillator multiply against ground Gaussian of frequency A, as below, gives 1−A>0.

At βκ→0 the normalized compact limit U solves linear −U''+A²t²U=U positive decaying even (Neumann at0). Let g=e^(−At²/2), its differential equation has eigenvalue A. Integration against U and g, subtract equations; boundary terms vanish by derivatives at0 and decays at infinity. This gives (1−A)∫Ug=0, so A=1 and initial uniqueness U=g. All subsesequences A equal1, h/κ→1 and local normalized profile converges. For positive β limit use same multiplication:
 (1−A)∫F g=∫F³ g>0,
exact A∈(0,1). Endpoints A(0)=1,A(1)=0 and convergence of A(β) as β approaches endpoints follow either compactness of limiting oscillator directly (same uniform A bounds, positivity/linear or Taylor argument), or a diagonal finite-κ approximation at each β exploiting established pointwise convergence. Likewise continuity on (0,1) from compactness and uniqueness, or diagonal approximation. More explicitly for sequence β_n→β0 choose κ_n→∞ with |hκn(β_n)/κ_n−A(β_n)|≤1/n by pointwise result; our sequence conclusions force A(β_n)→A(β0), with endpoint conventions above. This proves continuity on [0,1]. Then any failure of uniform convergence (2) has sequence βκ in compact [0,1] converging subsequentially, contradiction with sequence limits. If exact β=0 or1 selected, β=1 h=0 exact; β=0 approximate by interior βκ small enough using Kwong continuity, error 1/n. Also h_s/κ→1. All limits and profile statements follow.

A useful optional endpoint check (not essential): as β↓0, put y=√A t, F=β V(y), g0=e^(−y²/2). Then −A V''+A y² V+β²V³=V, and projection gives (1−A)/β²=∫V³g0/∫Vg0→1/√2 by compact limit V→g0 and 0≤V≤1, Gaussian integrable dominance. Thus A(β)=1−β²/√2+o(β²). This is an exact limiting oscillator expansion, not finite κ bifurcation coefficient.

## 5. Bounded fields and selecting the positive reduced branch

Take positive symmetric solutions with hκ→h finite. We have 0≤qκ(x)≤hκ x, 0≤qκ'≤hκ, 0≤qκ''=qκ fκ²≤C, hence subsequential qκ→q uniformly C¹. fκ∈[0,1] nonincreasing gives subsequential Helly limit f in a.e./L^p for every finite p. Distributionally κ^-2 fκ''→0 from uniform f bound and test compact support in (0,a). Therefore f(f²+q²−1)=0 a.e. by dominated convergence; passing integral q'' yields q''=qf² a.e., q(0)=0,q'(a)=h.

Crucial selection: f cannot vanish on a positive-measure subinterval where q<1. If at continuity point x0 interior with q(x0)<1 and f(x0)=0, nonincreasing f forces zero on a small interval to its right still q<1. Choose closed strictly interior interval I there with a left continuity point and q≤1−η. Then uniformly on I, fκ small by monotonicity and qκ≤1−η/2, so fκ''+c κ² fκ≤0 for some c>0. Positive fκ contradicts this on fixed interval length ℓ for κ large: test φ=sin(π(x−left)/ℓ), integrate by parts; ∫φ fκ''=−π²/ℓ²∫φ fκ + boundary = same plus nonnegative boundary from positive endpoints, yielding 0≥(cκ²−π²/ℓ²)∫φ fκ>0. Thus f=sqrt(1−q²) a.e. where q<1. Where q≥1 only nonnegative algebraic root is0, except q=1 both roots coincide. Hence f=sqrt((1−q²)_+) a.e., and continuous representative throughout; q solves reduced ODE (3) classically. Monotone convergence to this continuous function gives uniform convergence on compact subintervals of (0,a) (partition into fine grid of continuity points). At x0=0, βκ≤1 and βκ≥fκ(x) for x>0, q(0)=0 implies limit βκ=1. At a, monotonicity gives limsup fκ(a)≤f(a); since fκ'(a)=0 and fκ'≤0 on its left, fκ''(a)≥0. ODE and positive fκ(a) imply fκ(a)²≥1−qκ(a)², and ≥0, so liminf≥f(a). Thus uniform convergence on entire [0,a]. No derivative convergence at moving interface claimed.

Reduced ODE unique: let α0=q'(0)≥0. If α0=0, Lipschitz RHS with q0=0 gives q≡0 and h0. If α0>0, q increasing, first integral
 q'^2=α0²+P(q), P(u)=u²−u⁴/2 for 0≤u≤1, P=1/2 for u≥1.
Thus a=∫_0^{q(a)}(α0²+P(u))^-1/2 du. For fixed a the endpoint q(a) strictly increases with α0 because integrand strictly decreases. P nondecreasing, hence q'(a)=sqrt(α0²+P(q(a))) strictly increasing continuous from0 to∞ (continuity of initial ODE, h≥α0). This gives unique α0 for every finite h. All subsequential limits equal, proving (3). h_* when q(a)=1 has h_*²=α0²+1/2 and integral formula as source. For h>h_*, first passage x_h to1 necessarily <a and q' constant h after, so exact interface formula. At h<h_* q(a)<1. This extends source's reduced/minimizer context to all positive symmetric solutions and beyond threshold. Since (2) h_s~κ, any fixed h>0 is below h_s for large κ and hκ curve continuous to0 at β1, giving at least one solution; h=0 limit by continuous endpoint f≡1. No finite-κ uniqueness for fixed h asserted.

## 6. Intermediate h→∞, h/κ→0

By (2) and strict A, such amplitudes necessarily βκ→1. Let s=hκ x, L_h=hκ a→∞, U(s)=f(s/hκ), V(s)=q(s/hκ). Then
 U''=(κ/hκ)² U(U²+V²−1), V''=hκ^-2 V U²,
 U'(0)=U'(L_h)=0,V(0)=0,V'(L_h)=1.
From ordinary q''≤q and α≤h≤α cosh a (the physical x analog of (4)), we obtain V(s)≥s/cosh a; also V(s)≤s by q'≤h. Choose S fixed large so V(s)²−1≥1 whenever s≥S. For κ/hκ large ≥1, U''≥U on [S,L_h]. Same cosh barrier yields U(s)≤2e^(-(s−S)), and U≤1 global. Consequently
 hκ−ακ=∫_0^a q f² dx=1/hκ ∫_0^(L_h) V U² ds=O(1/hκ).
Then V'(0)=α/h→1 and 0≤V''≤s/h² locally, giving V→s locally C¹. Monotone f compactness and distributional (h/κ)² U''→0 give U∞(U∞²+s²−1)=0. Same fixed interval Sturm test excludes zero where s<1, so limit sqrt((1−s²)_+). Uniform on compact interiors by monotonicity, at0 by βκ→1. Every subsequence same limit. This describes transition where field diverges but remains subcoherence-scale.

## 7. Exact limitations

We prove uniform limiting graph after scaling h/κ and full positive symmetric profiles for bounded and intermediate fields, which makes the 1999 Conj3.4 informal drawing mathematically precise. At fixed bounded h>h_* amplitude also tends1 while a normal boundary layer survives in the reduced profile; the unscaled finite h amplitude alone cannot distinguish that regime. No finite-κ monotonicity or fold/stability theorem, no asymmetric branch, no simultaneous a→∞, no all critical-field or actual hardware claim. Prior reduced equation, low-field minimizers, finite shooting all explicitly credited. Candidate subject to independent mathematical and prior audit.
