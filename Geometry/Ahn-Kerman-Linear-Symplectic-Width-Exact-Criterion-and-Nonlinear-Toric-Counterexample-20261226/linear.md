# Global minimal mean width under linear symplectic maps: an exact moment characterization, unique position and quantitative gap

**Review status:** Independently checked by separate internal mathematical audit(s); original frozen source SHA256 `f6ed7b4f7f3542b9760bcdeca73d65d843a0c8afce936121be8fd4ae5103876c`. No external peer review or settled priority. Prior credited explicitly: DannyExperiments, [global symplectic mean width](https://github.com/DannyExperiments/global-symplectic-mean-width), DOI 10.5281/zenodo.24574098, covers the J-invariant toric subclass; no first claim for that subclass.

Source: Jonghyeon Ahn and Ely Kerman, On the symplectic capacity and mean width of convex bodies, arXiv:2602.07220v1 (6 February 2026), https://arxiv.org/pdf/2602.07220, Problem 3.1, PDF p5, Eq(10). The problem asks which convex bodies K in R^(2n) satisfy M_Sp(K)=M(K), with M_Sp infimum over linear Sp(2n) and M ordinary width. Earlier same authors, Symplectic variations of convex bodies and the mean width, arXiv:2311.02870, https://arxiv.org/pdf/2311.02870, Problem 1.2, pp3–4, Theorems 1.9 and 1.10, explicitly presents the full characterization as open beyond dimension two. Ahn–Kerman 2026 Theorem 3.3 credits Green in dimension two; Theorem 3.6 and Proposition 3.7 recall prior local toric and Lagrangian bidisk minima; Theorem 3.10 provides a sufficient product-ball local criterion and Remark 3.11 mentions the existence of a refined local condition without developing it. Ordinary determinant-one minimum mean width theory is attributed to Giannopoulos–Milman, expressly cited in their 2023 Thm1.10 as a sufficient isotropic moment criterion for the subgroup; see also primary preprint https://www.esi.ac.at/preprints/esi688.pdf (Thm3.1). Those prior results and techniques are credited. Direct ordinary indexed title/author/problem and symplectic geodesic-convexity searches on 26 December 2026 found the original papers and general width literature, not the full higher-dimensional exact criterion below. Repository note search Ahn was empty; indexed direct aiXiv title/phrase search no hit. Full priority remains provisional, dissertation overlap not exhaustively certified. The general statement has passed the accompanying internal mathematical audits; it has not been externally reviewed.

## Theorem
Let d=2n, n≥1, standard Euclidean R^d with standard orthogonal complex structure J (J^T=−J, J²=−I), and let K be any compact convex body with nonempty interior (no boundary smoothness, symmetry, or centering hypothesis). Let σ be probability spherical surface measure, h_K its homogeneous support function, and define D=(K−K)/2, h=h_D=(h_K(u)+h_K(−u))/2. Define the real symmetric support-weighted moment matrix
A(K)=∫_(S^(d−1)) h_K(u) uu^T dσ(u)=∫ h(u) uu^T dσ(u).
The equality follows by antipodal symmetry. Then the following are equivalent:
(i) M(PK)≥M(K) for every linear P in Sp(d).
(ii) the identity is a local minimum for P↦M(PK).
(iii) all first derivatives at the identity along linear symplectic one-parameter groups vanish.
(iv) A(K)J=JA(K).
In symplectic coordinates (x,y), (iv) means A_xx=A_yy and A_xy skew-symmetric; equivalently the complex quadratic second harmonic ∫ h_K(z) zz^T dσ(z)=0, where z=x+iy. In particular every toric or unitary image of toric body is globally optimal, with no smoothness requirement.

For arbitrary K, the minimum is attained. There is a unique minimizing positive symmetric symplectic map T; every minimizer is Q T with Q in U(n)=Sp(d)∩O(d). At any minimizing K, for every P=Q exp(S) with Q in U(n) and S symmetric with SJ+JS=0, one has
 M(PK)−M(K) ≥ [c(r,R,d)/E||G||] ||S||_F²,
where r,R>0 satisfy r B_d⊂D⊂R B_d, G~N(0,I_d), and
 c(r,R,d) = (r/2) P(|Z|≥1) P(||G_{d−1}||≤r/(2R)) >0
with independent standard normal scalar Z and (d−1)-vector G_(d−1). In particular uniqueness and strict gap away from the orthogonal symplectic group are quantitative. The bound is not asserted sharp. No nonlinear symplectic optimization claim (Problem 3.2 or Conj3.8) follows.

## 1. Gaussian reduction and symplectic polar coordinates
Support function h_{PK}(u)=h_K(P^T u). Ordinary M(K)=∫(h_K(u)+h_K(−u))dσ(u)=2∫h_D. By homogeneity and independent direction and radius of standard Gaussian G,
 M(PK)=2 E h(P^T G)/E||G||.
The body D is full-dimensional and contains the origin in its interior: if x+rB⊂K, then any z∈rB is half the difference of x+z and x−z. It is symmetric and compact, so h between r||·|| and R||·|| for some r,R>0.

Every P∈Sp(d) has unique usual polar P=Q T with T=(P^TP)^(1/2) positive symmetric, Q orthogonal, and both symplectic. To verify, P^T P is symplectic because PJP^T=J and P^TJP=J imply (P^TP)J(P^TP)=J. For any positive symmetric B satisfying BJB=J, BJ=JB^−1; functional calculus yields B^a J=J B^−a (e.g. pair eigenspaces via J), so T=B^(1/2) symplectic. Q=PT^−1 is symplectic and orthogonal, hence commutes with J, the real realization of a unitary matrix. Write S=log T; functional calculus similarly yields SJ=−JS. Conversely S symmetric and anti-commuting with J gives exp(tS) J exp(tS)=J for all real t. Its spectrum is ±-paired: if Sv=λv then S(Jv)=−λ Jv. In particular tr S=0. Since width orthogonally invariant, M(PK)=M(exp(S)K).

## 2. Gaussian convexity under coordinate scalings
For any orthogonal U let
 F_U(a)=E h(U diag(a_1,...,a_d)G), a∈R^d.
The expectation exists for every a by bound R||·||. F_U is convex in a since h convex and its argument linear in a, and even in each individual coordinate by independence and symmetric Gaussian coordinates. A one-dimensional even convex function is nondecreasing on [0,∞): for 0≤x≤y, x is a convex combination of y and −y. Hence F_U is coordinatewise nondecreasing in the positive orthant.

For λ_i real, t↦F_U(e^(tλ_1),...,e^(tλ_d)) is convex, since each coordinate exponential obeys the convexity inequality and F_U is coordinatewise nondecreasing then jointly convex. If S=U diag(λ_i)U^T is symmetric, use rotation invariance of G to identify this with E h(exp(tS)G). This shows geodesic-ray convexity for every symmetric S, in particular all legitimate symplectic directions.

F_U is differentiable throughout (0,∞)^d even for nonsmooth h. Indeed for positive a the random vector diag(a)G has independent Gaussian density
 p_a(v)=(2π)^(-d/2) ∏a_i^−1 exp(−Σ_i v_i²/(2a_i²)).
Near any positive a, the derivatives of p_a are bounded by C(1+||v||²)e^(−c||v||²); h(Uv)≤R||v|| gives an integrable dominating function. Thus F_U is C¹ there.

At the all-ones vector 1, set b_i=∂_i F_U(1). Convexity gives
 b_i ≥ F_U(1)−F_U(1−e_i).
We give a uniform lower bound for the latter. Decompose U G = v+Z u_i with u_i the ith column, v orthogonal to u_i, standard normal in the (d−1)-dimensional complement, independent of Z. By sign symmetry,
 F_U(1)−F_U(1−e_i)=E[(h(v+Zu_i)+h(v−Zu_i))/2−h(v)].
The bracket is nonnegative by convexity. On event |Z|≥1 and ||v||≤r/(2R), h(v±Zu_i)≥r||v±Zu_i||≥r and h(v)≤R||v||≤r/2. The bracket is at least r/2 on this event, which has independent probability used in c(r,R,d). Hence b_i≥c for every i and every U. Strict convexity along every nonconstant symmetric ray follows either from strict coordinate growth (same conditional argument at any positive a) or from the strict coordinate exponential and positivity of supporting derivative at the intermediate positive point. We will use the simpler explicit tangent inequality at 1.

## 3. First variation and exact matrix criterion
For a real symmetric S, let W(t)=E h(exp(tS)G). The transformed Gaussian density is exp(−t tr S) (2π)^(-d/2) exp(−(1/2) x^T exp(−2tS)x). Differentiation at zero justified exactly as above (for fixed S in compact t-neighborhood), giving
 W'(0)=E[h(G)(G^T S G−tr S)].
In symplectic symmetric directions tr S=0, so with G=||G||U_sph, independent radius and direction, W'(0)=E||G||³ tr(A(K)S). For arbitrary infinitesimal symplectic generator X (X^T J+JX=0), symmetric part S=(X+X^T)/2 is symmetric Hamiltonian and skew part is infinitesimal orthogonal; this follows from X^T=J X J and its transpose, and the derivative along the skew part vanishes by rotation. Alternatively density derivative for exp(tX)^T G uses X+X^T directly, yielding identical expression. Thus all first variations vanish iff tr(A S)=0 for all symmetric anti-J S.

On the vector space of symmetric matrices, the linear map A↦J A J^T is an orthogonal self-adjoint involution for Frobenius inner product; its +1 eigenspace consists of symmetric commute-J matrices and −1 eigenspace consists of symmetric anti-J matrices. Consequently vanishing of tr(A S) on the latter iff A=J A J^T iff AJ=JA. In block coordinates J=(0 −I; I 0), direct multiplication yields A_xx=A_yy, A_xy=−A_xy^T. Also by z=x+iy, zz^T=xx^T−yy^T+i(xy^T+yx^T); its weighted integral is zero exactly under those two block identities. This is explicit and directly computable using only degree-two spherical moments of the support function.

If I local minimum, differentiable t↦M(exp(tS)K) has W'(0)=0 for each S; hence (ii)⇒(iv). The same calculation proves equivalence (iii)↔(iv), and global minimum implies local minimum.

## 4. Global sufficiency, quantitative gap and uniqueness
Assume (iv), fix arbitrary P=Q exp(S), and orthogonally diagonalize S=U diag(λ)U^T. Then W(t)=F_U(exp(tλ_i)), chain rule gives Σ_i b_i λ_i=W'(0)=0. By the supporting hyperplane inequality for the convex F_U at 1,
 W(1)−W(0) ≥ Σ_i b_i(e^(λ_i)−1)
 =Σ_i b_i(e^(λ_i)−1−λ_i)≥c Σ_i(e^(λ_i)−1−λ_i).
Each summand nonnegative by exp x≥1+x. Using the ±-paired spectrum, the final sum is Σ_{λ_i>0}(e^(λ_i)+e^(−λ_i)−2) ≥Σ_{λ_i>0} λ_i²=||S||_F²/2 (the cosh Taylor inequality or twice integration of cosh≥1). Multiplying by 2/E||G|| proves the displayed global quantitative bound. In particular (iv) implies global optimality, and equality forces S=0, namely P∈U(n). No smoothness assumption or second variation of the support function was needed.

For existence on arbitrary K, continuous objective in S follows from h Lipschitz (as support of compact D) and Gaussian domination on bounded S. Moreover E h(exp S G)≥r E||exp S G||≥r e^(λ_max) E|Z|. By anti-J spectral pairing λ_max=||S||_op, and ||S||_F≤√d ||S||_op. Thus objective coercive on the closed finite-dimensional linear space of symmetric anti-J S, compact sublevel, attains a minimum S*. Set T=exp S*. Every minimizer has polar form Q exp(S), and T itself is one. For any other minimizer P_2, let K_*=TK. It is already minimal because every symplectic image of K_* is a symplectic image of K. Then P_2 T^−1 maps K_* to another minimum, so equality characterization forces P_2 T^−1∈U(n). Thus P_2=QT; uniqueness of polar positive factor gives unique T. Width invariance under translations is already built into D.

## 5. Consequences and exact product classification
In dimension two A commuting with J forces scalar identity, and the two spherical equations reduce exactly to integrals of h_K(θ)cos2θ and h_K(θ)sin2θ vanishing. This recovers Green, not a new planar result. Giannopoulos–Milman ordinary SL criterion requires that A be scalar in arbitrary d; that is sufficient here, but not necessary for d≥4.

If K is toric, h is invariant under independent rotations in each complex coordinate plane. Integrating against σ makes A a direct sum of scalar identity blocks on these planes, since independent π flips kill cross-plane entries and quarter-turns equalize each plane diagonal and kill its symmetric internal offdiagonal. Such A commutes with J. Unitary conjugation preserves criterion, so 2023 and 2026 local toric results become global (and isolated on symmetric positive symplectic slice even without strict convexity or smoothness). The same reasoning covers Lagrangian bidisk, whose known equality follows also from the product criterion below. A literal isolated minimum in all Sp is impossible since width is invariant under orthogonal symplectic maps; throughout the unique position is stated modulo this natural degeneracy, as is the positive-symmetric slice of source proofs.

For the product P(rho,I,J) in Ahn–Kerman 2026 Theorem3.10, partition 2n real coordinate axes into nonempty orthogonal coordinate blocks B_l of dimensions m_l, take K=∏_l rho_l B_2^(m_l) with rho_l>0. Then K is optimal under all linear symplectic maps **if and only if**, for each conjugate pair (x_j,y_j), the blocks containing those two coordinates, say l and l', satisfy
 rho_l Eχ_(m_l)/m_l = rho_l' Eχ_(m_l')/m_l',
where χ_m is Euclidean norm of a standard m-dimensional Gaussian; Eχ_m=√2 Γ((m+1)/2)/Γ(m/2).
Indeed h(v)=Σ rho_l ||projection_l v||. In standard coordinate Gaussian F(a), separable by blocks. For coordinate i in block l, differentiating at 1 yields b_i=rho_l E[G_i²/||G_(m_l)||]=rho_l Eχ_m/m by within-block symmetry and summation. Justification: norm derivative at positive a almost surely, bounded by |G_i| on line of positive a; finite gaussian moment. For diagonal symplectic S, independent λ_{x_j}=−λ_{y_j}, stationarity iff b_x=b_y for every pair. For general anti-J S all off-diagonal contributions vanish by Gaussian sign symmetry, as h coordinatewise sign invariant; thus these equations suffice. Equivalently A is diagonal due to sign symmetry and its paired diagonals match exactly iff the b's do: from density formula b_i=E[h(G)(G_i²−1)], differences equal E||G||³(A_ii−A_jj). Explicit χ expectation is the standard chi density integral. This completes source Remark3.11 with a direct formula (its equal-dimension/equal-radius condition is sufficient but unnecessary) and upgrades local to global.

Examples of strict distinction from ordinary SL optimality: anisotropic polydisk of unequal radii, K=∏ r_j B_2, n≥2. It satisfies symplectic criterion independently of radii, yet ordinary SL moment criterion requires equality across planes, so unequal radii generally are not ordinary SL-optimal. More importantly, the theorem characterizes all full-dimensional convex bodies, including translations and arbitrary nonsmooth bodies.

Scope: linear Sp only, no claims about general symplectomorphisms, symplectic capacity conjectures, accepted solution status, or numerical sharpness of gap. Novel priority is not assumed; known Green/Giannopoulos–Milman and source local techniques are fully credited.
