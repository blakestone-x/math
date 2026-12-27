# Discrete path Schrödinger cubic gap, all positive compact potentials and all fixed doublets

Candidate, 27 December 2026. Independent audit required. Related to the continuous Kerner–Täufer proof, but distinct actual discrete source and endpoint condition. No public edits or first-priority claims.

Primary source Matthias Hofmann, Joachim Kerner, Maximilian Pechmann (HKP), *On the asymptotic behavior of the spectral gap for discrete Schrödinger operators*, arXiv:2508.16353v2 (9 Jan 2026) https://arxiv.org/pdf/2508.16353v2, published 2026 DOI10.1177/09217134261465640. Their §2 Eq(1)–(3) fixes the standard unweighted combinatorial path Laplacian (degree1 at endpoint), odd number of vertices, fixed nonempty finite set J carrying positive potential strengths. Theorem7 gives cubic upper for all such potentials but cubic lower only for sufficiently small total strength or one centrally supported site J={0}; §4 Remark8(iii), physical p9, explicitly expects the lower bound for every strength. Theorem11 physical p10 proves exact n³ gap limit 8π²/α for a single central site α>0, resolving earlier Kerner–Yatsyna 2025 conjectural numerical result. We credit all of these precisely: this companion establishes the remaining arbitrary support and all-strength lower, exact coefficient and every fixed doublet in the actual HKP endpoint model, not a rediscovery of their central formula. Standard Jacobi transfer recurrences are classical (e.g. Teschl 2000, cited in HKP); related continuous Cauchy transfer is developed in our separate compact KT24 candidate. Current internal repo exact queries source ID and authors zero; direct current primary found no later exact general theorem, priority provisional.

## Theorem

Fix r≥0 integer and a nonnegative sequence v_j supported in {-r,...,r}, with at least one strictly positive entry. For each N>r let n=2N+1 and take the unweighted graph path on vertices {-N,...,N}. Let H_N=L_path+diag(v), where L_path has offdiagonal -1 at edges and diagonal degrees (1 at ends,2 interior). Let ε_0(N)<ε_1(N)<... be its eigenvalues.

At energy E, define centered Cauchy transfer at a vertex
T_j(E)=[[1+(v_j−E)/2,1+(v_j−E)/4],[v_j−E,1+(v_j−E)/2]],
and write the ordered product
M(E)=T_r(E)...T_{-r}(E)=[[a(E),b(E)],[c(E),d(E)]].
At E=0 set a,b,c,d the corresponding entries. They are strictly positive, detM(0)=1. Define
t_±=[−(a+d) ± sqrt((a−d)^2+4)]/(2c),   t_-<t_+<0,
and q_m=(m−1/2)π, m≥1.

For each fixed m,
ε_{2m-2}(N) = 4 q_m²/n² + 16 q_m² (r+1/2+t_-)/n³ + O_m(n^-4),
ε_{2m-1}(N) = 4 q_m²/n² + 16 q_m² (r+1/2+t_+)/n³ + O_m(n^-4).
In particular
lim n³(ε_1−ε_0) = 4π² sqrt((a−d)^2+4)/c > 0,
and every fixed doublet's cubic splitting is (2m−1)² times this coefficient. Hence the exact HKP general all-strength remaining lower-order assertion holds. No claim for varying support/amplitude or a different path boundary convention.

## 1. Centered edge variables eliminate boundary offsets

For an eigenvalue E, interior recurrence is u_{j+1}=(2+v_j−E)u_j−u_{j−1}. The endpoint degree1 convention is exactly equivalent to ghost values u_{-N-1}=u_{-N}, u_{N+1}=u_N, using same second-order recurrence at both endpoints (v vanishes there for N>r). This point is important: this is the actual HKP combinatorial Laplacian, not a Dirichlet or diagonal2-at-end path.

Set A_j=(u_j+u_{j−1})/2, D_j=u_j−u_{j−1}. Then D_{j+1}=D_j+(v_j−E)(A_j+D_j/2), and A_{j+1}=u_j+D_{j+1}/2, giving the displayed T_j(E). Direct multiplication gives detT_j(E)=1. Entries of finite transfer M(E) are polynomials in E and real for real E. At zero, each factor has nonnegative entries, positive diagonal and upper-right entry. At least one factor has positive lower-left entry, ensuring product has positive lower-left entry, while all other entries are positive. Its determinant is one. Therefore the quadratic roots t_±(E) given by the same formula with E-entries remain smooth, finite, distinct and strictly negative for sufficiently small E≥0. Strict positivity of H_N follows directly from graph form sum of edge differences squared plus potential term: a zero-form vector must be constant by connectedness and vanish at a positive potential site. Simplicity follows from recurrence starting at a left endpoint value with ghost equality, determining every coordinate (zero left endpoint value forces zero vector).

## 2. Exact endpoint eigencondition

Write E=2−2cos k with k∈(0,π) for small positive eigenvalues, and l=N−r. The unique left exterior solution satisfying left ghost equality is proportional to
u_j=cos(k(j+N+1/2)),  -N-1≤j≤-r.
It solves the free recurrence and two adjacent ghost values equal, with nonzero value at -N for k∈(0,π). At j=-r, centered edge variables are
(A,D)=(cos(kl)cos(k/2), -2 sin(kl)sin(k/2))=(s,C).
The analogous right exterior solution satisfying right ghost equality is proportional to
u_j=cos(k(N+1/2−j)),  r≤j≤N+1.
Its centered variables at j=r+1 are (s,-C). The boundary formulas allow the values at -r and r by the recurrence at the adjacent free vertex, irrespective of potential at ±r. Thus eigenvalues are precisely
c(E)s²+(a(E)+d(E))sC+b(E)C²=0.                 (1)
The determinant test is necessary and sufficient because both exterior vectors are nonzero and transfer M(E) invertible. No parity or reflection symmetry of v is assumed.

For k small, c(E),b(E)>0; if either C=0 or s=0, (1) strictly positive. Otherwise divide by C² and obtain
t=-cot(kl)/(2tan(k/2)) = t_±(E).              (2)
The discriminant (a+d)²−4bc=(a−d)²+4 strictly positive by determinant one. Both branches are negative; therefore roots only on θ=kl in ((m−1)π,(m−1/2)π), m≥1, not on the intervening positive-t intervals or endpoints.

## 3. First eigenvalues, order and asymptotic coefficient

Fix any M and consider θ in (0,q_M] for large l so that k=θ/l small. On each negative-t interval I_m=((m−1)π,q_m), the function t_l(θ)=−cotθ/(2tan(θ/(2l))) increases strictly from -∞ to 0. Its derivative is at least c_M l: the derivative of −cotθ is csc²θ≥1 and multiplier 1/[2tan(θ/(2l))]≥c_M l; the derivative of multiplier is negative and −cotθ negative on I_m, so second product term is nonnegative. For m=1, the endpoint θ↓0 yields t_l→−∞ as well (indeed ∼−l/θ²). Meanwhile t_±(E(θ)) have derivatives O_M(l^-2) because E=2−2cos(θ/l) and branch smooth near zero. Thus each equation t_l=t_±(E) has exactly one root on I_m, by endpoint signs and strict increase of differences. The more negative branch appears first. No other roots below q_M. Because all H_N eigenvalues strictly positive and all below these fixed small E invertibly parameterized by k, these are indeed the first 2M distinct eigenvalues. This directly counts the low spectrum without a preliminary asymptotic assumption or min-max approximation.

At branch root write θ=q_m+δ, with -π/2<δ<0. Since −cot(q_m+δ)=tanδ, (2) gives exactly
δ=arctan(2tan(k/2) t_±(E)).
As k=O_m(l^-1), E=O_m(l^-2), t_±(E)=t_±+O(k²), and the tangent and arctangent have the usual cubic remainders. Therefore kl=q_m+k t_±+O_m(k³), and
k=q_m/(l−t_±)+O_m(l^-4).
E=2−2cos k=k²+O(k⁴), so
E=q_m²/(l−t_±)²+O_m(l^-4).
Since l=n/2−(r+1/2), expansion yields exactly the two stated eigenvalues. Subtraction gives n³ gap limit per m equal to 16q_m²(t_+−t_-), with root difference sqrt((a−d)²+4)/c. For m=1, q_1=π/2, this is 4π² times the transfer invariant, and ratios for other m are (2m−1)².

If r increases by h by adding zero sites at both ends, the zero-energy extra transfer consists of powers of [[1,1],[0,1]] on each side, so c and a−d unchanged and t_± decrease by h. Both coefficient and r+1/2+t_± invariant. Thus formula intrinsic to fixed potential, no arbitrary support padding ambiguity.

## 4. Exact central prior recovered and genuinely new scope

For J={0}, v_0=α, r=0, M(0)=T_0(0) with a=d=1+α/2, c=α. Then sqrt((a−d)²+4)=2, so n³Γ→8π²/α exactly HKP Theorem11 and not novel. The two roots are -1/2−2/α and -1/2; hence excited leading cubic shift vanishes, also consistent with the exact odd free half-path mode in HKP. The new result extends the exact scale and coefficient to arbitrary finite support (possibly asymmetric, including arbitrarily strong and multiple positive site potentials) and every fixed low doublet. It directly settles the remaining lower estimate conjectured in Remark8(iii) rather than claiming any novelty for earlier single-site theorem or their cubic upper bound. Standard centered transfer recurrence and root quantization are elementary Jacobi tools, credited as such. No physical device interpretation or experimental validation.