# Sharp optimal first-gap asymptotics for a bounded one-dimensional periodic Schrödinger potential

Candidate theorem; independent cold mathematical/source/priority checks required. Exact mathematical spectral optimization only, no fabricated material/device performance.

## 1. Source and result

Kao–Osting, Extremal spectral gaps for periodic Schrödinger operators, ESAIM COCV25 (2019)40, DOI10.1051/cocv/2018029, arXiv1805.04210v1 (only arXiv version), https://arxiv.org/pdf/1805.04210. Theorem2.5 proves every optimal positive first gap is attained by a bang-bang Kronig–Penney potential, one interval at each level, modulo translation. Remark2.7 notes no explicit optimal structure formula at finite contrast; Figure1 and §2.1.1 report numerical uniqueness of barrier width b; Lemma2.9 establishes gap ratio limit 6/5 for each fixed positive well/barrier width, and §2.1.2 says numerics show optimal b→0 as V+→∞. Our theorem proves this shrinking assertion, its exact logarithmic rate and constant, refined optimal gap asymptotics, and eventual uniqueness. The source reduction and fixed-width limit are credited; we do not claim general higher-gap periodicity or all-contrast uniqueness.

Conventional current exact source, title, Kronig–Penney finite-barrier optimization and logarithmic-width searches gave original and general spectral works but no matching asymptotic/uniqueness theorem. Direct arXiv latest only v1; live repo queries exact ID and broad author combination returned no results; exact-ID indexed specialty (clopen/WRS/TrueTuring/aiXiv/certXiv/AIProofWatch) no matching result, not a full registry certification. Priority provisional.

Normalize period X=1 by spatial scaling. Let Q=√(V_+) and choose b∈[0,1] the barrier width, a=1−b the well width. If original period X, Q=X√(V_+) and b is barrier fraction, so Q b=√(V_+) times physical barrier width. Define G(b,Q)=2(β−α)/(β+α), α=upper edge first band, β=lower edge second band. Over all periodic potentials 0≤V≤Q² let G_*(Q) be the optimum. Then as Q→∞ every maximizing potential is, up to translation, the same single well/barrier structure whose width obeys

Q b_*(Q)=3 log Q + C_* + o(1),   C_* = log(8/(3π²)),                  (1)

G_*(Q)=6/5 − (32π²/25)Q^(−3)
             − (32π²/25)Q^(−4)[9 log Q+3C_*−3] + o(Q^(−4)).          (2)

For all sufficiently large Q there is exactly one maximizing width. In particular numerical shrinking and uniqueness at high contrast are rigorously established for the actual globally optimal first gap, not just a local trial branch.

## 2. Exact mixed-boundary quantization

Place the well center at 0 and barrier center at 1/2, interface at a/2. Reflection decomposition of the antiperiodic eigenproblem gives two separated Sturm-Liouville spectra on [0,1/2]: Neumann-Dirichlet (ND, N at well center) and Dirichlet-Neumann (DN). Indeed an even antiperiodic eigenfunction about 0 has value zero at 1/2; an odd one has derivative zero there, and conversely reflected solutions extend antiperiodically. Standard 1D Floquet ordering identifies the first gap edges with the two smallest antiperiodic eigenvalues, as used already in source §2.1. 

For E=k²<Q² put η=√(Q²−k²), q=η b/2. On half well, ND solution cos(kx), on barrier sinh(η(1/2−x)); log-derivative matching gives k tan(ka/2)=η coth q. DN solution sin(kx) and cosh(η(1/2−x)); matching gives k cot(ka/2)=−η tanh q. Thus first roots satisfy respectively

Θ_1(k,b):=ka+2 arctan[(k/η)tanh(η b/2)]=π,
Θ_2(k,b):=ka+2 arctan[(k/η)coth(η b/2)]=2π.                        (3)

These equations track no internal zeros on the half interval; ND higher roots replace π by odd multiples and DN by even multiples of π. Both phase functions are strictly increasing in k∈(0,Q). For Θ_1, tanh(η b/2)/η decreases in η>0 (differentiate or use tanh s−s sech²s>0), η decreases in k, so arctan argument increases; Θ_2 similarly since coth decreases in η and division by η also decreases. At k→Q, Θ_2→Qa+π, so if Qa>π it has a unique root k_2<Q. Θ_1 limit at least Qa>π, so unique k_1<Q. At k_1, ka<π hence Θ_2<ka+π<2π, giving k_1<k_2. At k_2, Θ_1≤Θ_2=2π<3π, excluding any second ND root below it. Thus for Qa>π, α=k_1² and β=k_2², both below barrier.

The cases a=0,b=0 give constant potentials and gap zero. All widths considered below have a,b>0. Set

D(b,Q)=log(2 k_1/k_2),      G=2[(2e^(−D))²−1]/[(2e^(−D))²+1].

In the below-barrier regime maximizing G is exactly minimizing D. As D→0, G=6/5−(32/25)D+O(D²). 

## 3. Global localization: all optimizers eventually have a→1 and Qb large

We first obtain a comparison with the isolated-well quantization

Θ_0(k)=ka+2 arcsin(k/Q),       Θ_0(I_n)=nπ, n=1,2.                 (4)

For Qa>π both roots I_n exist below Q. Since tanh<1<coth and arctan(k/η)=arcsin(k/Q), (3) gives k_1≥I_1, k_2≤I_2. In fact strict inequalities for 0<b<1. Therefore

D ≥ D_0:=log(2 I_1/I_2)>0.

Strict positivity follows since Θ_0(k)/k strictly increases, so I_2<2I_1 (if 2I_1≥Q it follows immediately; otherwise compare at 2I_1). Introduce R=Qa. The scaled roots x_n=I_n/Q solve R x_n+2 arcsin x_n=nπ. As R→∞ let L_0=R+2. Uniform for n=1,2,
x_n=nπ/L_0−(nπ)^3/(3 L_0^4)+O(L_0^(−6)).
This follows Taylor arcsin x=x+x³/6+O(x⁵), root x_n≤nπ/L_0, and mean-value lower derivative L_0. More explicitly substitute leading x and one correction in the equation, residual O(L_0^−5), divide by ≥L_0. Thus

D_0(R)=π²/(R+2)^3+O((R+2)^−5).                                   (5)

Choose trial b=3log Q/Q for Q large (a→1). In (3), at k in a fixed compact neighborhood of nπ, the tanh/coth factor differs from1 by O(Q^−3), since η=Q+O(Q^−1) and ηb=3logQ+o(1). The phase difference from Θ_0 is O(Q^−4); derivative of Θ_0≥a bounded away from0, so k_n−I_n=O(Q^−4). Roots indeed in those neighborhoods by phase convergence on compact k. Therefore trial D=π²Q^−3(1+o(1)), gap→6/5, and is positive. By source Theorem2.5, any global maximizer, positive gap, is the stated bang-bang structure and thus a width optimizer.

We must rule out global maximizers outside below-barrier regime. If Qa≤π, no ND or DN eigenvalue ≤Q²/3. To see this, any positive k≤Q/√3 gives
Θ_1≤π/√3+2 arcsin(1/√3)<π
(the strict numerical inequality has elementary proof: arcsin(1/√3)<π/5 since sin²(π/5)=(5−√5)/8>1/3; then 1/√3+2/5<1). The latter sin comparison is (5−√5)/8>1/3 iff 7>3√5, true; 1/√3<3/5 by 25<27. Also Θ_2<π/√3+π<2π. Every eigenvalue below Q is a mixed-boundary matching root with phase equal at least π or 2π, respectively, so these bounds exclude all eigenvalues ≤Q²/3 (zero eigenvalue impossible antiperiodically). On the full barrier interval length b≥1−π/Q, take its first two Dirichlet eigenfunctions extended by zero to the cell, admissible antiperiodic form functions (translate cell to cut at well center). Min-max gives β≤Q²+(2π/b)². Hence β/α≤3+o(1), bounded strictly below trial β/α→4. Such widths cannot maximize for large Q.

Now suppose a sequence of maximizers has π<Qa≤K for a fixed K. Then D≥D_0(R) and D_0 has positive minimum over R∈[π,K], by continuous scaled roots (at R=π use I_2/Q=1). Strict positivity at R=π follows x_1>1/2 since π/2+2 arcsin(1/2)=5π/6<π. Contradiction with trial D→0. Thus every maximizing sequence has Qa→∞, and (5) combined with D≤trial yields

π²(1+o(1))/(Qa+2)^3 ≤ π²(1+o(1))/Q³,
so a→1, b→0. In particular k_n→nπ for optimizers: I_n→nπ and k_1≥I_1, k_2≤I_2, together with k_2/k_1→2 force both limits. They stay bounded above and away from zero.

Write δ=1/Q and u=exp(−Qb), L=a+2δ. We establish u=O(δ²) uniformly along maximizing sequences. For k_1 in compact positive range, difference Θ_0(k_1)−Θ_1(k_1,b)=2[arctan(k_1/η_1)−arctan((k_1/η_1)tanh(η_1 b/2))]≥c δ exp(−η_1 b)≥c δ u. Indeed arctan derivative bounded below over small arguments, k_1/η_1≥cδ, 1−tanh(s/2)=2e^−s/(1+e^−s)≥e^−s. As Θ_0(I_1)=π=Θ_1(k_1), Θ_0' bounded above over compact k, so k_1−I_1≥cδu. Then D−D_0≥log(k_1/I_1)≥cδu and D≤Cδ³ gives u≤Cδ². Thus Qb≥2log Q−O(1) and every optimizer is in the interior differentiable high-contrast branch with a→1 and exponential barrier tails small. This global localization is necessary: analysis only at trial b is not enough.

## 4. Uniform expansion of the exact stationary equation

All estimates in this section uniform for k in a fixed compact positive range, b=o(1), and u≤Cδ²; for derivatives, b stays in (0,1), take partial derivatives at fixed k. Let s_1=−1 and s_2=+1. The exact phases admit

Θ_n(k,b)=k L + (k³/3)δ³ + s_n 4 k δ u + R_n,                       (6)
R_n, ∂_k R_n, ∂²_k R_n = O(δ⁵ + δ³ u + δ² b u + δ u²),
∂_b R_n, ∂_k∂_b R_n = O(δ² u + δ b u + u²),
∂²_b R_n = O(δ u + b u + Q u²).                                     (7)

Here derivatives estimates for terms δ⁵ use its isolated-phase Taylor remainder independent of b. To verify (6)–(7), use the exact isolated phase 2 arcsin(kδ)=2kδ+(k³/3)δ³+O(δ⁵), with first two k derivatives same bound. Let p=k/η=kδ+O(δ³), w=exp(−η b)=u[1+O(δ b)]. The derivative bounds on p−kδ up to order2 in k are O(δ³); w−u and two k derivatives (of difference) O(δ b u) since η−Q=Oδ, η_k,η_kk=Oδ. For b derivatives, w_b=−ηw, u_b=−Qu, so (w−u)_b=O((δ+b)u); second b derivative O((1+Qb)u). Mixed k,b difference obeys same first b bound. For either sign the arctan argument equals p(1+s_n 2w+O(w²)), with the O(w²) term analytic in w and derivatives bounded after factoring w², because tanh=(1−w)/(1+w), coth=(1+w)/(1−w). Arctan Taylor about p then yields 2 arctan[...]−2 arctan p=s_n 4 p w/(1+p²)+O(p w²). Remainder has smooth analytic power series on compact small p,w, first two k derivatives controlled by p derivative Oδ, w derivative O(δbu), and b derivatives by η=O(Q), hence yields O(δ u²), O(u²), O(Q u²) respectively. Substituting p/(1+p²)=kδ+Oδ³ and w=u+O(δ b u) gives precisely (7), including mixed derivative. This supplies differentiated control, not just undifferentiated root expansions.

At maximizing width, k_n'=−Θ_{n,b}/Θ_{n,k}, since simple roots. By (6)–(7),

k_n'/k_n =
[1+s_n 4u−R_{n,b}/k_n]/[L+k_n²δ³+s_n4δu+R_{n,k}].

Here Θ_{n,k}→1, so k_n' uniformly bounded. Expanding denominator and using u=Oδ², b→0, gives

k_n'/k_n = 1/L + s_n 4u/L − k_n²δ³/L² + o(δ³+u).                 (8)

For clarity omitted term −s_n4δu/L² is o(u); all products uδ³,uδu, squares (δ³+δu)^2 are o(δ³+u); R_b=o(u) and R_k=o(δ³+u) by (7). Thus derivative of D=log(2k_1/k_2) is

D' = −8u/L + (k_2²−k_1²)δ³/L² + o(δ³+u)
    = −8u/L + 3π² δ³/L⁴ + o(δ³+u),                                 (9)

using k_n L→nπ. Every optimizer is interior and stationary. Since L→1, (9) at D'=0 first implies u=O(δ³) (absorb o(u)), and then u/δ³→3π²/8; taking logarithm proves (1). This holds along every maximizing sequence, so uniform over all possible maximizing widths.

## 5. Exact refined gap and eventual uniqueness

At optimizers, u~(3π²/8)δ³ and b=δ(3 log Q+C_*+o(1)), hence R_n=o(δ⁴) by (7). Compare (3)/(6) with isolated root I_n of (4) by mean value (or perturb root in Θ_0):
k_n−I_n = −s_n 4 I_n δ u/L + o(δ⁴),
log(k_n/I_n)=−s_n4δu/L+o(δ⁴).
Indeed Θ_0(k_n)−Θ_0(I_n)=−s_n4k_nδu+O(δ³u+δ²bu+δu²), Θ_0'=L+Oδ³ uniformly, k_n/I_n→1. Then

D=D_0+8δu/L+o(δ⁴)
 = π²δ³/L³+3π²δ⁴+o(δ⁴).

By (1),
L=1−δ(3logQ+C_*−2+o(1)),
so L^−3=1+3δ(3logQ+C_*−2)+o(δ) since δ² log² Q=oδ. Thus
D=π²δ³+π²δ⁴[9logQ+3C_*−3]+o(δ⁴).
Taylor G=6/5−(32/25)D+O(D²) gives (2).

To prove eventual uniqueness, let window I_Q be widths with |Qb−3logQ−C_*|≤1. All global maximizers belong to its interior for sufficiently large Q by (1). Uniformly in this window a→1, u comparable δ³, k_n→nπ, and (6)–(8) hold. Differentiate the exact displayed k_n'/k_n quotient, not the little-o in (8). Denote numerator N=1+s_n4u−R_b/k_n and denominator H=L+k_n²δ³+s_n4δu+R_k (R evaluated at k_n,b). We have N=1+s_n4u+o(u), H=L+O(δ³+δu), k_n'=O(1), and from (7)
N'=−s_n4Q u + O(R_bb+R_bk k_n'+R_b k_n'/k_n) = −s_n4Q u+o(Q u),
H'=−1+2k_n k_n'δ³−s_n4u+R_kk k_n'+R_kb = −1+O(δ³+u),
where R_bb=O(δu+bu+Q u²)=o(Q u) in the window. Therefore
(k_n'/k_n)'=−s_n4Q u/L+1/L²+o(Q u)+O(δ³+u).
Subtract n2 from n1: D''=8Q u/L+o(Q u)+O(δ³+u)>0 for sufficiently large Q, since Q u~δ² throughout the window and δ³+u=o(δ²). Consequently D strictly convex there and has at most one stationary point. At least one maximizer exists by source theorem; all lie in this window, hence exactly one maximizing width. Translation remains the only location degeneracy of one-barrier potential. We make no claim of uniqueness for moderate Q or of equal spacing for arbitrary m>1.

This calculation identifies a logarithmically thin optimal barrier, balancing exponentially small tunneling against polynomial finite-depth energy corrections. Source fixed-width limit is recovered but does not determine the optimizer. No hardware or experimental implication asserted.