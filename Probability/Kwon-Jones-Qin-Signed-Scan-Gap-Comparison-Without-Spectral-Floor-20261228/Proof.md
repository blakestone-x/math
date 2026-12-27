# Random and cyclic scans without local spectral-floor assumptions: sharp one-direction comparison and exact sign-transport criterion

Two independent cold mathematical/source audits passed on the frozen proof; no application performance or hardware claims. Primary source Youngwoo Kwon, Galin Jones and Qian Qin, *Solidarity of spectral gaps for component-wise Markov chains*, latest accessible arXiv:2604.23229v1 https://arxiv.org/html/2604.23229v1, §1 Theorems 1.1,1.3. Their framework assumes uniform conditional contraction ||K_j−P_j||≤λ0<1; spectral gaps are absolute operator norms, deterministic product is one fixed sweep. They prove solidarity under that assumption.

MANDATORY later direct prior: Youngwoo Kwon, *Cost Comparisons for Random and Deterministic Scans in Component-Wise Markov Chains*, arXiv:2610.01121v1 Oct1 2026 https://arxiv.org/html/2610.01121v1, Theorems1.1,1.2, §5.1–5.3, Lemma5.1 and Corollary5.2. This explicitly already proves linear d^-1 gap comparisons under GBC, sharp cost dependence, and PSD reverse without GBC; §5 proof uses only lower spectral floor K_j≥−λ0 I, so the straightforward floor-only formulation below is a prior-derived observation, not a first improved bound. Their Eq.(36)–(37) is identical quadratic-form telescoping for the reverse. Earlier Gao quantum union bound, O'Donnell–Venkateswaran SOSA2022, Anshu–Arad–Vidick 2016 *A simple proof of the detectability lemma and spectral gap amplification* (arXiv1602.01210) establish projection-product comparisons; cited by Kwon. Direct source and broader indexed searches found these prior and no no-floor linear d^-2 comparison or sign-transport criterion for arbitrary reversible common-measure scans. Live exact source ID 2604.23229 repo search returned zero paths. Priority provisional.

Distinct contributions: no spectral-floor assumption whatsoever, a linear lower bound for random-scan gap from any one sweep with optimal dimension order in general reversible Markov operators; exact criterion for arbitrary sweep positivity via transported positive contractions; explicit failure of unrestricted solidarity even for two genuine component-wise updates. This does not claim optimal d-dependence restricted to fixed-coordinate component-wise families (sharpness example more general).

## 1. Setup and universal theorem

Let H be any nonzero Hilbert space, K_1,...,K_d bounded selfadjoint contractions (spectrum in [−1,1]). In Markov application H=L²_0(π), common mean-zero subspace invariant under each reversible kernel. Define R=d^-1 Σ K_i and S=K_d...K_1, gaps η_R=1−||R||, η_S=1−||S||. Then

η_R ≥ η_S/d².                                                   (1)

In particular positive norm-gap of a single deterministic sweep implies positive absolute gap of random scan, without GBC, any local aperiodicity condition, or any uniform floor. Conversely random gap positive need not imply deterministic gap (see §3). The squared dimension loss is sharp up to constants in the general reversible Markov class (§4). For d=1 (1) equality.

Proof: Fix a unit vector f and sign ε∈{−1,+1}. Let T_i=ε K_i, D_i=I−T_i≥0, x_0=f, x_i=T_i x_{i−1}. Then x_d=ε^d S f, so ||x_d||=||Sf||. Put A=Σ⟨f,D_i f⟩ and a_i=||D_i f||. Telescoping around fixed f gives

||x_i−f||=||T_i(x_{i−1}−f)−D_i f|| ≤ ||x_{i−1}−f||+a_i ≤ Σ_{j≤i}a_j.

Since D_i are selfadjoint, using real part if complex,

1−Re⟨f,x_d⟩=Σ Re⟨f,D_i x_{i−1}⟩
≤ A+Σ_i a_i||x_{i−1}−f||
≤ A+Σ_{j<i}a_i a_j
≤ A+(d−1)/2 Σ_i a_i²
≤ dA.

The last step uses D_i²≤2 D_i by spectrum [0,2]. On other hand 1−Re⟨f,x_d⟩≥1−||x_d||≥η_S. Therefore η_S≤dA=d²⟨f,(I−ε R)f⟩. Infimum over unit f gives η_S≤d²(1−ε times corresponding spectral edge); minimize over both signs, giving exactly η_S≤d²(1−||R||). No attainment or finite dimension necessary; any permutation is covered by relabeling the proof.

## 2. Exact sign-transport criterion for arbitrary signed spectra

For each K_i define U_i=sgn(K_i) by Borel functional calculus, choose sign(0)=+1. It is a selfadjoint unitary and commutes with M_i=|K_i|=(K_i²)^(1/2); thus K_i=U_i M_i. Define cumulative sign transports W_0=I and W_i=U_i...U_1, and PSD contractions

Q_i=W_(i−1)^* M_i W_(i−1).

Then exact operator identity holds:

S=W_d Q_d Q_(d−1)...Q_1.

Indeed by induction K_i W_(i−1)=U_i M_i W_(i−1)=W_i Q_i. Therefore ||S||=||Q_d...Q_1||. Let T=d^-1 Σ Q_i, η_T=1−||T||. This T is positive semidefinite but may not be a Markov operator even when K_i are; no Markov claim made. The standard positive-product bounds (proved explicitly below for completeness and credited to prior Kwon/projection inequalities) give

η_T ≥ η_S/[d(2−η_S)],                                          (2)
η_S(2−η_S) ≥ η_T/[2/d+(d−1)] ≥ η_T/d for d≥2.                 (3)

Consequently η_S>0 iff the transported static positive-defect operator

G=Σ W_(i−1)^*(I−|K_i|) W_(i−1)=d(I−T)

has strictly positive spectral infimum. Equivalently Σ W_(i−1)^*(I−K_i²)W_(i−1) has positive spectral infimum, since I−|K_i|≤I−K_i²≤2(I−|K_i|). Thus arbitrary cyclic-scan positivity is exactly a coercivity test on input vectors transported by local spectral signs, not an ordinary average conditional gap. In finite dimension, η_S=0 iff there is a nonzero f with |K_i|W_(i−1)f=W_(i−1)f for every i, i.e. a lossless sign trajectory. In infinite dimension replace exact vectors by unit f_n with all defect quadratic forms tending to zero (infimum zero). These conditions follow directly from positivity of each G summand; they do not assume uniform floor or compactness.

For completeness, and to show the exact constants in (2)–(3), for arbitrary PSD Q_i put y_0=f, y_i=Q_i y_(i−1), ℓ_i=||y_(i−1)||²−||y_i||², L=Σℓ_i; z_i=⟨f,(I−Q_i)f⟩. Spectral calculus gives I−Q_i²≥I−Q_i≥(I−Q_i)². Hence

1−Re⟨f,y_d⟩≤Σ sqrt(z_i ℓ_i)≤sqrt((Σ z_i)L),

while 1−Re⟨f,y_d⟩≥1−sqrt(1−L). If L>0 this yields Σ z_i≥(1−sqrt(1−L))/(1+sqrt(1−L))≥η_S/(2−η_S). Taking infimum proves (2); if η_S=0 it is trivial. For (3),

z_i=||(I−Q_i)^(1/2) f||²
≤2||(I−Q_i)^(1/2)y_(i−1)||²+2||f−y_(i−1)||²
≤2ℓ_i+2(i−1)Σ_{j<i}ℓ_j
≤2ℓ_i+2(i−1)L.

Summing gives dη_T≤Σ z_i≤[2+d(d−1)]L. Infimum of L is 1−||S||²=η_S(2−η_S). This yields the exact denominator and (for d≥2) 2/d+(d−1)≤d. These PSD bounds are direct prior transfer: Kwon §5.1–5.3 already gives the same proof and constants (forward §5.2 with spectral nonnegativity). Novel sign-transport identity supplies the PSD family even when original K_i indefinite.

## 3. Failure of unrestricted original random-to-deterministic solidarity and a repair

Take uniform independent binary variables (x,y)∈{−1,+1}². K1 deterministically flips x; K2 refreshes y independently uniform (Gibbs update). Both are genuine reversible single-component kernels with common invariant product measure; K1 periodic. On centered basis {x,y,xy}, K1 eigenvalues {−1,+1,−1} and K2 eigenvalues {+1,0,0}. Therefore R has eigenvalues {0,+1/2,−1/2}, η_R=1/2. Either deterministic order has eigenvalues {−1,0,0}, norm1 and η_S=0. Hence the uniform lower-floor hypothesis or a replacement criterion cannot be removed while retaining the reverse direction in complete generality. In this example U1=K1, M1=I; U2=I, M2=K2. Q1=I and Q2=K2 because operators commute; transported defect vanishes on x, giving the exact diagnosis.

A universal repair is replace K_i by lazy K_i'=(I+K_i)/2, which are PSD and reversible component-wise if original is. R'=(I+R)/2, and its absolute gap equals half the right spectral gap of R. If R original absolute gap positive, right gap positive, so PSD bounds imply lazy-sweep norm gap for every fixed order. This is a prior-derived consequence of PSD comparison, not a new theorem of lazification.

For any uniform lower spectral floor K_i≥−(1−δ)I, δ∈(0,1], same direct Kwon proof yields
η_R≥ δ η_S/[d(2−η_S)]
and
η_S(2−η_S)≥δ η_R/[2/d+(2−δ)²(d−1)].
Indeed I−K_i²≥δ(I−K_i), (I−K_i)²≤((2−δ)/δ)(I−K_i²), and ||I−K_i||≤2−δ. Identical reverse Cauchy with L/δ, forward triangle estimate yields denominators. Left end of spectrum R≥−(1−δ)I, so right bound ≤δ also bounds absolute gap. These arguments require floor only, not ||K_i−P_i||; this logical weakening is implicit in Kwon Lemma5.1/proof and not claimed as independent novelty.

## 4. Sharp order of (1) among reversible Markov operators — not necessarily fixed-coordinate blocks

On R² with standard isotropic Gaussian measure π, for every line angle α let R_α be Euclidean reflection across that line and let K_α f(z)=f(R_α z) (orthogonal involution preserving π, hence selfadjoint unitary Markov kernel). Let P be conditional expectation onto the first coordinate (Gibbs refresh of second), an orthogonal Markov projection. For m≥1, set d=2m+2, θ=π/(8m), choose K_1=P, then m alternating pairs K_{+θ},K_{−θ}, and last K_d=P. The composition of pullback reflections acts by rotation of ±4mθ=±π/2 (sign irrelevant, multiplication order follows pullback). Thus the sweep on centered functions is zero: starting by P makes a centered function of x only; net rotation sends it to a centered function of y only; final P integrates y independent of x, giving zero. Hence η_S=1.

The first Gaussian chaos span{x,y} is invariant under all operators. On this subspace P=diag(1,0), reflections are symmetric matrices [[cos2θ,±sin2θ],[±sin2θ,−cos2θ]], so average R diagonal has first eigenvalue

a=(2+2m cos(2θ))/(2m+2)=1−m/(m+1)(1−cos(π/(4m))).

It follows η_R≤1−a~π²/(32m²)~π²/(8d²). Universal bound (1) supplies η_R≥1/d² over the whole centered L², so sharp order d^-2. An arbitrary odd d can be obtained by adding one identity operator; same conclusion through all large d, but even subsequence already suffices. This is a family of reversible Gaussian Markov operators all preserving same measure. The reflections generally move both fixed Euclidean coordinates, so they are not standard fixed-coordinate component updates; no claim of sharp d^-2 within that narrower class.

## 5. Prior and scope

Kwon October 2026 already gives sharp d^-1 comparisons under positive lower floor derivationally, and PSD reverse without local conditional contraction. No first claim for §2's PSD inequalities, §3 floor/lazy bounds or projection comparisons. Distinct no-floor reverse theorem with sharp general dimension order, exact transported-gap criterion for original signed contractions, and explicit literal two-component counterexample. The source measure/model is purely mathematical MCMC. These are one-sweep operator-norm gaps as in the source; a chain can converge via powers even when one-step norm gap vanishes, and no equivalence to total variation mixing or asymptotic variance asserted. No unrestricted nonlinear or nonselfadjoint extension claimed.
