# Planar weighted Steklov positive baseline: exact small-cap one-pole/two-pole symmetry transition at total excess mass 2π

Internally audited companion, no external or empirical claim. Source Kao–Mohammadi positive-boundary-density model arXiv:2509.22398v2 https://arxiv.org/html/2509.22398v2 and DOI10.1007/s00245-026-10438-8. Prior Sun arXiv:2612.11040v2 proves equal antipodal arcs in planar ZERO lower-bound model; explicitly credited, not contradicted. Prior Denis S. Grebenkov DOI10.1137/24M1689697 and Grebenkov–Ward DOI10.1017/S0956792525100284 credited for small-patch operator mechanism. Parent exact13582B weighted Steklov structural classification gives at most two antipodal caps, exact10758B small dense cap asymmetry treats vanishing total excess mass bA→0, exact5762B finite contrast crossover treats all such vanishing-mass regimes. This note treats NONVANISHING excess mass and gives a qualitatively new optimal-split threshold. Direct current search for weighted Steklov positive background small patch symmetry breaking found source, Sun and Grebenkov–Ward but no matching threshold; earlier current direct Diderot and live repo exact sources no match. Priority provisional; no new Sun ordinal result or original named conjecture claimed. For comparison of specific cap densities no structural parent dependency, for exhaustive optimizer classification parent geometry essential.

## 1. Theorem

On unit planar disk, boundary circle has arclength measure, omega=2π. Fix lower density 1, admissible upper density 1+b(A), total boundary mass gamma=omega+b(A) A, 0<A<omega. Let E_{A,a} be union of two arcs centered at opposite poles of arclength a and A−a, 0≤a≤A; empty arc allowed. Set rho=1+b1_E. Suppose A↓0 and b=b(A)>0 with bA→M∈(0,∞], and define kappa=M/(omega+M), interpreted 1 for M=∞. Write theta=a/A, p=theta(1−theta). Uniformly for all theta∈[0,1], the first weighted positive Steklov reciprocal obeys
 lambda_1(rho)^{-1}/[b A log(1/A)/pi] = L_kappa(theta)+o(1),          (1)
where
 L_kappa(theta)=[1−kappa+2kappa p + sqrt((1−kappa+2kappa p)^2−4(1−kappa)p)]/2.
In particular the optimum over arc splits has normalized reciprocal tending
 max{omega/(omega+M), 1/2}.                                         (2)
For M<omega, the limiting profile has its only maximizing splits theta=0,1; for M>omega (including M=∞), its unique maximizing split theta=1/2; for M=omega it is identically 1/2. For any sequence of exact global minimizers among all admissible measurable densities, the parent theorem gives an antipodal arc split, and (1)–(2) imply:
- 0<M<2π: the high-density mass fraction in its larger arc tends to1 (asymptotically one-sided).
- 2π<M≤∞: the arc mass fractions each tend to1/2 (asymptotically symmetric).
- M=2π: no subleading selection claim; leading value flat.
The strict single-cap vs equal-cap comparison reverses across this threshold for sufficiently small A along each fixed limiting regime. No claim that exact finite-A optimizer has one cap or precisely equal caps. For M=∞ the limiting optimizer is consistent with Sun's zero-background planar result but our baseline remains positive and is never set to zero. For any other fixed lower bound alpha>0, scale all densities by alpha: transition excess mass is alpha times circle area, i.e. b_actual A=2π alpha. Scaling the physical disk radius not needed here.

## 2. Exact variational compression of weighted mean

Let Lambda ordinary DtN, J=Lambda^{-1} on mean-zero L²(S¹), zero on constants. For u unweighted mean zero, weighted variance is
 V_rho(u)=||u||²+b||P_Eu||²−(b²/gamma)|<1_E,u>|².
Define Q_E=I−(b/gamma)1_E⊗1_E on L²(E), with normalized constant e_E=1_E/sqrt A, so Q_E=I−kappa_A e_E⊗e_E, kappa_A=b A/(omega+bA)→kappa. This is positive contraction even as kappa_A→1. On energy coordinates u=J^{1/2}v, E(u)=||v||²; thus reciprocal eigenvalue equals
 ||J+b S_E^* Q_E S_E||,
 S_E=P_E J^{1/2}: mean-zero full L²→L²(E).
This is a sum of positive compact operators, and ||J||=1. Hence
 b ||Q_E^{1/2}T_E Q_E^{1/2}|| ≤ lambda_1(rho)^{-1}
 ≤1+b ||Q_E^{1/2}T_E Q_E^{1/2}||,                                  (3)
where T_E=S_E S_E^*=P_E J P_E on L²(E), by equality of squared operator norms of Q_E^{1/2}S_E and its adjoint. Because b A log(1/A)→∞ for all M considered, the additive 1 is uniformly negligible at the displayed scale. Importantly, unlike vanishing total mass, Q_E cannot now be replaced by identity.

## 3. Uniform rank-two logarithmic limit

On the circle J(θ,φ)=−pi^{-1}log(2|sin((θ−φ)/2)|. For a single arc C of arclength s∈(0,A], coordinate θ=s z, z∈[−1/2,1/2], isometric L² pullback yields kernel
 (s/pi)log(1/s)+(s/pi)log(1/|z−w|)+O(s³).
The second kernel has bounded norm after dividing by s, by uniform integrability in one dimension and Schur bound; the last uniformly bounded because sin ratio near identity. The constant kernel corresponds exactly to orthogonal projection P_C onto normalized constant 1_C/sqrt s. Consequently
 ||T_C−(s/pi)log(1/s)P_C|| ≤ C s                                    (4)
uniform for all sufficiently small s. The two antipodal cap cross kernels are uniformly bounded off diagonal, so cross-block norm ≤C sqrt(a(A−a))≤C A. Write ell_A=(A/pi)log(1/A). For nonempty arcs let e_1,e_2 be their L²-normalized constants, and suppress each missing arc vector at endpoints or introduce a formal orthogonal dummy with zero coefficient. Since s=theta A and
 s log(1/s)=A theta log(1/A)+A theta log(1/theta),
and 0≤theta log(1/theta)≤1/e, equations (4) and the cross bound give
 T_E/ell_A=theta e_1⊗e_1+(1−theta)e_2⊗e_2 + O_norm(1/log(1/A))        (5)
uniform over the entire closed split interval. All errors independent of b. The normalized total constant e_E=√theta e_1+√(1−theta)e_2 exactly, suppressing zero components, so Q_E preserves this span and acts as identity on its orthogonal complement. Multiplying (5) by Q_E^{1/2} both sides thus has the same error bound (norm≤1). On the two-dimensional span, put D=diag(theta,1−theta), v=(√theta,√(1−theta)). Its nonzero eigenvalues are equal to those of
 D^{1/2}(I−kappa_A vv^T)D^{1/2} = D−kappa_A w w^T,
 w=(theta,1−theta)^T.
Indeed these two positive matrices are X X^T and X^T X for X=Q_E^{1/2}D^{1/2}; works also zero coefficient/empty arc, with dummy zero eigenvalue. Norm error after replacing kappa_A by kappa at most |kappa_A−kappa| ||w||² ≤|kappa_A−kappa| uniformly. Trace of resulting matrix is 1−kappa+2kappa p, determinant (1−kappa)p by rank-one determinant or direct expansion, including endpoints by continuity. Its top eigenvalue equals L_kappa(theta). Using (3) now proves (1) uniformly, even M=∞ and one arc asymptotically vanishing.

## 4. Exact leading phase and optimizer transfer

Write T(p)=1−kappa+2kappa p, f_p(x)=x²−T(p)x+(1−kappa)p. For 0<kappa<1/2, at x=1−kappa,
 f_p(1−kappa)=(1−kappa)(1−2kappa)p≥0,
strict for p>0. Also 1−kappa≥T(p)/2 (since p≤1/4 and kappa<1/2). A monic quadratic with real roots has f_p≥0 to the right of their midpoint iff x lies at or above its larger root. Thus L≤1−kappa, strict for p>0; endpoints p=0 attain equality. For 1/2<kappa≤1, evaluate
 f_p(1/2)=(2kappa−1)(1/4−p)≥0,
strict for p<1/4. Since 1/2≥T(p)/2, same argument gives L≤1/2, equality just at p=1/4 (theta=1/2). For kappa=1/2 roots are exactly 1/2 and p, so constant L=1/2. This proves (2) and uniqueness of maximizing split or endpoint pair as stated. The phase boundary kappa=1/2 is exactly M=omega=2π. Continuity and compactness over theta, uniform convergence (1), and exact cap shape from parent yield all global optimizer cluster statements. At critical equality the uniform leading limit cannot distinguish any split. No finite-A symmetry theorem is inferred.

Additional credit: this finite-rank local limit uses the classical logarithmic boundary Green singularity, not a first observation of mixed small patch leading growth. The novel feature is the retained macroscopic weighted-mean rank-one projection and exact sharp symmetry-breaking crossover with positive baseline at excess mass equal to the original baseline mass. Independent cold mathematical and source audits passed.


Independent cold mathematical audits passed on the three regimes, including the uniform split and limiting constants; publication priority and external review remain provisional.
