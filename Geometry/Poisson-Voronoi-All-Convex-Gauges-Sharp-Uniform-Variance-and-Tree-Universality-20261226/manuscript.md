# Sharp dimension-uniform typical-cell variance and nearest-neighbor tree universality over all convex gauges

Candidate complete geometric theorem and companion to Lichev–Mitsche marked-star/full-local-limit results. Independent audits required; no priority guarantee. No Euclidean variance priority claim: K. Alishahi and M. Sharifitabar, *Volume degeneracy of the typical cell and the chord length distribution for high-dimensional Poisson–Voronoi tessellations*, Adv. Appl. Probab. 40 (2008), 919–938, DOI 10.1239/aap/1231340158, directly checked Theorem 3.1 and Remark 3.2, already establish the sharp Euclidean order d^(-1/2)(4/(3sqrt(3)))^d for unit intensity. The new candidate is uniform extension to every norm and more generally every convex gauge (including asymmetric), by the classical Rogers–Brascamp–Lieb–Luttinger rearrangement theorem. H. J. Brascamp, E. H. Lieb and J. M. Luttinger, *A general rearrangement inequality for multiple integrals*, J. Funct. Anal. 17 (1974), 227–237, DOI 10.1016/0022-1236(74)90013-5, direct primary paper https://wiki.epfl.ch/edicpublic/documents/Candidacy%20exam/rearrangement.pdf. Conventional searches for high-dimensional typical-cell volume variance for arbitrary Minkowski norms, convex bodies and rearrangement returned Euclidean variance papers and unrelated geometry, no matching extension. Existing research repository source-ID check covered earlier LM and Casse results. No new named problem count and no settled priority.

## Statement

For every dimension d≥1 and every compact convex body K⊂R^d with 0 in its interior, define the (possibly asymmetric) gauge p_K(x)=inf{t>0:x∈tK}. Let Π be a homogeneous Poisson point process of intensity λ>0, and add a point at 0 under Palm. Define the allocation cell C at 0 by requiring p_K(x)≤p_K(x−v) for every v∈Π. Its volume V=|C| satisfies
E V=1/λ,
Var(V)≤ C_0 λ^(−2) d^(−1/2) ρ^d,  ρ=4/(3sqrt(3)),
for an absolute constant C_0 independent of K, d, and λ. The order is sharp uniformly over the class of convex gauges (and over the subfamily of norms), since the Euclidean unit ball has the matching lower bound by the cited 2008 theorem and remark.

Moreover for any measurable A⊂R^d the restricted volume |C∩A| has variance at most Var(V); and for A=rK centered at the Palm point, E|C∩rK|=(1−e^(−λ|rK|))/λ. Thus partial volume degeneration at prescribed homothetic volume is also uniform in arbitrary convex gauges. The partial-variance mechanism and Euclidean results are known (e.g. Alishahi–Sharifitabar follow-up *On variances of partial volumes of the typical cell of a Poisson-Voronoi tessellation and large-dimensional volume degeneracy*, Adv. Appl. Probab. 42 (2010), DOI10.1239/aap/1275055233), not independently claimed as new there.

For any sequence of such gauges K_d (with no symmetry or uniform shape assumption), define the stationary infinite online nearest-neighbor graph by homogeneous unit-intensity space-time PPP points (v,t)∈R^d×(0,1); each vertex (x,u) attaches to the predecessor minimizing p_{K_d}(x−v) among times t<u. Root at an independent Palm point with uniform time. Forget spatial coordinates but preserve time and directed edge marks. Then the full marked root star converges in total variation to the random-recursive star at a dimension-uniform exponential rate, and the marked oriented radius-r balls converge in total variation to those of the random-recursive sin-tree for every fixed r. Precisely, put σ_{d,K}=sqrt(Var(V)) at λ=1. The previously proved coupling bounds apply without change:
root-star TV ≤ σ_{d,K},
radius-r TV ≤ inf_{0<ε<1}[sqrt(2σ_{d,K}/ε)+ε sum_{k<r}(log(1/ε))^k/k!].
In particular the bounds go to zero uniformly over all gauges as d→∞. All positive integer degree moments converge uniformly to the geometric degree law P(D=j)=2^(−j), j≥1. No finite-n uniformity or finite-n local weak convergence theorem for arbitrary gauges is claimed here; in the original Euclidean model Lichev–Mitsche Theorem1.8(i) supplies the finite-d limit as before.

## Proof: void formula for an asymmetric gauge

Write f=1_K, |K|=v_K, and a(x)=v_K p_K(x)^d. For each x, the potential competitor set closer than the origin is x−p_K(x) int(K). This orientation is important when K is not symmetric: p_K(x−v)<p_K(x) if and only if v lies in this translate of −K. The difference between open and closed bodies is Lebesgue-null. The gauge is continuous (bounded between positive multiples of Euclidean norm) and its sublevel set {a(x)≤u} has volume exactly u for u≥0 by homogeneity. Its level sets have volume zero. In particular for a fixed x, the PPP contains no competitor with exactly p_K(x−v)=p_K(x) almost surely. Fubini gives that the set of ties with the origin has Lebesgue volume zero almost surely. Analogous Campbell/Mecke and diffuse shell arguments give probability zero of any tie among candidate parents at any actual arrival: for fixed query x and two distinct random predecessor locations, their independent diffuse spatial distances have no atoms (condition on one; the matching shell is null), and use countably many bounded boxes and the multivariate Mecke formula. The actual process also has no simultaneous arrival times in any countable union of bounded boxes. A nearest predecessor exists uniquely: for t>0 positive spatial intensity, a finite gauge ball of sufficiently large radius eventually contains a point, and bounded gauge balls contain finitely many points. These facts hold for nonsmooth or nonsymmetric convex bodies as well. No Voronoi convexity assumption is made.

By Poisson void probability and Tonelli,
E V = ∫ exp(−λ a(x)) dx = ∫_0^∞ e^(−λu)du = 1/λ.
After scaling space by λ^(1/d), the new intensity is one, cell volume is multiplied by λ, and all allocation comparisons are unchanged because the gauge is positively homogeneous. It is enough to prove the variance estimate at λ=1.

Put a=a(x), b=a(y) and I=|(x−p_K(x)K)∩(y−p_K(y)K)|. Inclusion–exclusion and the void formula give nonnegative covariance
E[1_C(x)1_C(y)]−E[1_C(x)]E[1_C(y)]
=e^(−a−b)(e^I−1)
≤ I e^(−max(a,b)).
The inequality follows from e^I−1≤I e^I and I≤min(a,b). The second moment is finite: its integrand before subtraction is at most e^(−max(a,b)), whose double integral is 2 by the sublevel-volume identity. Hence the integrated covariance equals Var(V).

Use the layer identity e^(−max(a,b))=∫_0^∞ e^(−u)1{a≤u,b≤u}du. At a,b≤u define L_u=(u/v_K)^(1/d) K; x,y∈L_u. Since dilates of K are nested (convexity and 0∈K),
I ≤ |(x−L_u)∩(y−L_u)|.
Tonelli now gives
Var(V)
≤∫_0^∞ e^(−u) [∫_{L_u}∫_{L_u} |(x−L_u)∩(y−L_u)|dxdy]du.

For any bounded measurable body L of positive volume, define normalized autocorrelation energy
Q(L)=|L|^(−3)∫∫∫ 1_L(x)1_L(y)1_L(x−z)1_L(y−z) dx dy dz
=|L|^(−3)∫ g_L(z)^2 dz,
where g_L(z)=∫1_L(x)1_L(x−z)dx=|L∩(z+L)|.
The triple integral is exactly the integral of the two reflected translated-body intersection above. This holds without symmetry (the expression is an autocorrelation, not a convolution of unreflected indicators). Dilating all three spatial variables shows Q is scale-invariant. Thus
Var(V)≤Q(K)∫_0^∞ e^(−u)u³ du = 6 Q(K).

## Uniform sharp energy upper bound by rearrangement

Apply the classical multiple-integral symmetric decreasing rearrangement inequality to the four functions 1_K on the linear forms x, y, x−z, y−z of three vector variables. The integrand is nonnegative and integrable since K is bounded. Each symmetric decreasing rearrangement is the indicator of the centered Euclidean ball with volume v_K. The Brascamp–Lieb–Luttinger theorem therefore gives Q(K)≤Q(B), where B may be taken to have radius one by scale invariance. The same inequality is historically credited in overlapping scope to Rogers, and no novelty is asserted for the rearrangement itself.

Here g_B(z) depends only on r=|z|. For r≥2 it vanishes, and for 0<r<2 it is twice the volume of the spherical cap with axial coordinate at least r/2 in the unit ball. Writing κ_d=|B|,
g_B(r)/κ_d = (2κ_(d−1)/κ_d)∫_{r/2}^1 (1−s²)^((d−1)/2)ds
≤ (4κ_(d−1)/(r(d+1)κ_d)) (1−r²/4)^((d+1)/2)
≤ C/(r sqrt(d)) (1−r²/4)^((d+1)/2).
The first inequality integrates the derivative of (1−s²)^((d+1)/2) using s≥r/2. The last uses κ_(d−1)/κ_d≤C sqrt(d), e.g. integrate the inverse ratio ∫_{−1}^1(1−s²)^((d−1)/2)ds over |s|≤1/sqrt(d) (with d≥2; d=1 separate). Radial integration for the energy yields, for d≥4,
Q(B)=d∫_0^2 r^(d−1)(g_B(r)/κ_d)²dr
≤ C∫_0^2 r^(d−3)(1−r²/4)^(d+1)dr
≤ C∫_0^2 [r(1−r²/4)]^(d−3)dr.
The last drops a factor (1−r²/4)^4≤1. Set h(r)=log r+log(1−r²/4). Its maximum is attained at r*=2/sqrt(3) and equals log ρ, ρ=4/(3sqrt(3)). Also
h''(r)=−1/r²−(4+r²)/(2(4−r²)²)·4
=−1/r²−2(4+r²)/(4−r²)² ≤ −1/4
on (0,2). Taylor's bound about r* gives h(r)≤log ρ−(r−r*)²/8. Integrating a full Gaussian upper bound,
Q(B)≤ C ρ^(d−3)/sqrt(d−3) ≤ C' ρ^d/sqrt(d),
for all d≥4. For d≤3, the trivial Q(B)≤1 (since g_B≤κ_d and ∫g_B=κ_d²) suffices by enlarging the absolute constant. This proves the claimed sharp order upper bound through Var(V)≤6Q(K). The matching Euclidean lower order is already established in Alishahi–Sharifitabar Remark 3.2; their Thm3.1 gives the same upper in the Euclidean case. The conclusion is sharp uniform order, not that Euclidean balls maximize the exact variance.

The partial volume bound follows directly by integrating the nonnegative covariance over A×A⊂R^d×R^d; and its mean over rK follows by restricting the a-sublevel integral to [0,|rK|]. These arguments are the gauge versions of known Euclidean partial-variance results.

## Transfer to online trees in arbitrary gauges

For each vertex v born before u, the actual child arrival at x at time u tests precisely the strict-past competitor region x−p_K(x−v)K, except that v is excluded from other predecessor points. This indicator is predictable because the past PPP in any bounded region is locally finite and the strict-past count is left-continuous; birth-marked vertex location is adapted once born. The null ties just proved justify unique parent assignments and partition of allocation regions up to volume zero almost surely (apply Campbell at fixed time to all present vertices). Thus the rate of its child process is its cell volume W_v(u). The unit Palm cell's scaling follows exactly as before: under Palm of time strictly below u, the other spatial predecessors have intensity u and W_v(u) has the law V/u. Consequently E W_v(u)=1/u and E|W_v(u)−1/u|≤σ_{d,K}/u. Root's predecessor time is uniform on (0,t) given earlier spatial positions; the nearest choice depends only on those positions and gauge, not their earlier time marks.

For the full marked root star, use the same predictable thinning and independent supplemental Poisson process with rates as in the previous root-star proof. It requires only these scaling expectations, diffuse simple child times, and conditional compensator identities, all checked here. The mismatch integrated rate given birth time t is ≤σ_{d,K}log(1/t), hence joint marked star TV≤σ_{d,K} after integrating t. The degree law and parent-mark interpretation are unchanged. The k-th factorial moment bound for child count likewise applies: the exclusion cylinders now are (x_i−p_K(x_i)K)×[0,u_i), with volume u_i a(x_i); the union contains the largest cylinder. Integrating exp(−max_i u_i a_i) by the sublevel-volume identities gives k! log(1/t)^k and hence unconditional bound (k!)², independent of K,d. This proves uniform integrability for every positive integer degree moment; the total variation convergence gives the moment limits uniformly.

For the full finite-radius local theorem, the cut-forest argument likewise uses only translation covariance, unique older parent, predictable current cell intensity, Palm scaling and deviation estimate, and finite-volume PPP stationarity. All hold for the present gauge family. To be explicit, at fixed ε, each vertex has at most one finite ancestor path ending at a seed of time≤ε after cutting the seeds' outgoing edges. Mass transport of f(v,u)=|W_v(u)−1/u| bounds the expected discrepancy rate per Palm seed by σ_{d,K}/ε; transporting f=1 bounds expected size by u/ε. This proves finite seed cluster and permits the same countably labeled comparison Yule clocks. On match, the virtual and actual marked components are identical. Size-biasing from seed Palm to ordinary Palm gives common matched mass ≥1−sqrt(2σ_{d,K}/ε), as the virtual geometric size has second moment ≤2/ε². Discard roots of depth<r, whose comparison mass is ε sum_{k<r} log(1/ε)^k/k!, and extend the comparison cut Yule tree to its known sin-tree law. No use is made of Euclidean convexity of the actual Voronoi cell, and no assertion that all roots possess a finite seed ancestor is needed. The possible missing mass is already included in the comparison deficiency. Absence of finite cycles follows from the strict age orientation just as before. This establishes exactly the displayed finite-radius bound for all convex gauges, uniformly via the variance theorem.

## Scope

The theorem holds even if K_d changes arbitrarily with d and is not centrally symmetric. Rescaling or any fixed invertible linear change of coordinates within d does not change the dimension-uniform constants. We use homogeneous spatial Poisson intensity, iid uniform continuous arrival marks and translation-invariant gauge allocation; arbitrary nonhomogeneous metrics, ties with atoms, nonnested distance sublevel shapes, and finite-n dimension growing with n are not asserted. Original Euclidean variance, partial variance, and random-recursive sin-tree are established prior results. The candidate distinct contribution is the sharp norm-independent order by autocorrelation rearrangement and its universal marked local tree consequence.
