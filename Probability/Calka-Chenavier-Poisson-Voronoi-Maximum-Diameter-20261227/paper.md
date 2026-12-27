# Largest Poisson–Voronoi diameter: exact Gumbel scale and no clustering for the centered-segment tail

Internally audited companion, 2026-12-27. Two independent mathematical/source audits passed on the original mathematically identical version ([A](audit-a.md), [B](audit-b.md)); subsequent attribution-only revision checked. This treats diameter, the second explicit example of Calka–Chenavier's source question, via a different extreme-shape geometry from the companion on intrinsic volumes. No publication or claim of priority yet.

## Source, scope and main result

Calka and Chenavier, Extreme values for characteristic radii of a Poisson–Voronoi tessellation, arXiv:1304.0170, printed p.2, explicitly asks for maximum geometric functionals, naming volume and diameter, with affine normalization to a nondegenerate distribution. Their established extreme characteristic-radii results are prior. Otto, Poisson approximation of Poisson-driven point processes and extreme values in stochastic geometry, Bernoulli 31 (2025), 30–54, arXiv:2005.10116, Theorem 4.1 and Example 4.2(b), already proves quantitative Poisson limits for large intrinsic-volume Voronoi cells at implicit quantiles. His hypothesis (4.7) requires a uniform positive centered inradius/circumradius ratio for shapes sufficiently close to the extremal bodies. This excludes the centered-segment diameter shape, for which that ratio tends to zero. We address actual diameter, not twice nucleus circumradius. In particular, the recently studied maximum circumradius has clustering; the diameter theorem below has no asymptotic clustering.

Fix d≥2. Let Φ be a unit intensity homogeneous Poisson point process in R^d. For x∈Φ let C_x be the Voronoi cell translated by −x, and let C be the Palm typical cell at zero. Put κ=κ_d (unit-ball volume), D(K)=diam K, and
\[
 T(K)=2\kappa (D(K)/2)^d,\qquad F(t)=P(T(C)>t).
\]
Then F is continuous and strictly decreasing for t>0, and
\[
 e^{-t}\le F(t)\le t^{O(1)} e^{-t},\qquad
 {F(t+h)\over F(t)}\longrightarrow e^{-h}\quad(t\to\infty)
\tag{1}
\]
for every real h, locally uniformly in h. The displayed upper bound is for sufficiently large t with constants dependent on d. If b_n solves nF(b_n)=1 then b_n=log n+O(loglog n). No explicit coefficient is claimed for the secondary centering.

For any bounded Borel W⊂R^d of volume one, W_n=n^{1/d}W, the process
\[
 \sum_{x\in\Phi\cap W_n}\delta_{(x/n^{1/d},T(C_x)-b_n)}
\]
converges, in the usual vague topology of locally finite measures on R^d×R (weak point-process convergence), to a PPP with intensity 1_W(u)du e^{-z}dz. Thus the maximum diameter D_n in W_n satisfies
\[
 P\left({D_n-c_n\over s_n}\le z\right)\to e^{-e^{-z}},
 \qquad c_n=2(b_n/(2\kappa))^{1/d},\quad s_n={c_n\over d b_n}.
\tag{2}
\]
Take maximum zero for an empty window. D_n/c_n→1 in probability, in L^p and in pth moment for every finite p>0. There is no assertion of centered-moment convergence. For intensity λ in a fixed unit-volume window multiply T by λ or D by λ^{1/d}, obtaining n=λ via dilation.

## 1. Flower geometry and a polynomial-size void net

Define Q(K)=|\bigcup_{z∈K} B(z,|z|)| using open balls. For compact convex K containing zero its radial flower reach is 2h_K(u) in direction u, since |w−z|<|z| is precisely |w|<2z·u for w in direction u. Thus Q(K)=2^d/d times the spherical integral of h_K^d against surface area measure. This formula extends to lower-dimensional K containing zero; the flower volume is continuous in Hausdorff distance and strictly increasing under strict inclusion among such convex bodies (support functions continuous, nonnegative, and strictly ordered on an open directional patch). The flower excludes all other PPP points of the cell. Throughout, deterministic spheres and the radial flower boundary have zero Lebesgue measure.

Let R>0 and t=2κ R^d. If D(K)≥2R and a,b∈K realize this diameter, put r=|a|, s=|b|, ℓ=|a-b|≥2R. The endpoint balls have radii r,s and r+s≥ℓ. Shrinking their radii to \tilde r=rℓ/(r+s), \tilde s=sℓ/(r+s) makes them tangent, so
\[
 Q(K)\ \ge\ |B(a,r)\cup B(b,s)|\ \ge\ \kappa(\tilde r^d+\tilde s^d)
 \ \ge\ 2\kappa(\ell/2)^d\ \ge\ t.
\tag{3}
\]
When r or s is zero interpret the corresponding ball as empty. Since d≥2, strict convexity forces \tilde r=\tilde s at equality. If either radius was strictly shrunk, an outward cap on that ball adds positive volume outside the two shrunk balls. Equality consequently requires ℓ=2R, r=s=R, and the reference origin at the midpoint of ab. The segment [a,b] then has exactly the endpoint-union flower (its support is the maximum of the endpoint linear forms). Strict monotonicity of Q implies equality for K only for that centered segment.

We will repeatedly use the following elementary quantitative void-net bound. For fixed positive K_0 and integer j, consider all unions of at most j balls having centers in B(0,K_0R) and radii in [0,K_0R]. If the Poisson process has no points in any such union of volume ≥v, the probability is at most
\[
 C R^A e^{-v+1}
\tag{4}
\]
for all large R, with A,C depending only on d,j,K_0. More exactly the event is that there exists one empty union of volume ≥v. Indeed round the centers and radii to mesh R^{-d} (Euclidean center error ≤C_d R^{-d}) and shrink each rounded radius by an extra C_d'R^{-d}, flooring at 0, so the resulting ball is contained in the original ball. The volume lost from any ball is O(R^{d-1}R^{-d}) plus smaller zero-radius errors, hence total <1 for large R. Each discretized ball has only polynomially many possibilities by bounded center/radius ranges, and at most j such balls give polynomially many unions. Apply the exact empty-volume law to each and sum. This is valid even if the original balls are random, depend on the PPP or additional forced nuclei, as long as the emptiness refers to the unconditioned base PPP. Balls of radius zero cause no issue.

The radius R_0(C)=max_{z∈C}|z| has an unconditional exponential-in-R^d bound: if R_0(C)>a there is a unit u with au∈C, hence B(au,a) empty. A finite fixed 1/2-net on the sphere gives a contained empty B(av,a/2); thus P(R_0>a)≤C e^{-c a^d}. We may choose an arbitrary large constant K_1 such that P(R_0>K_1 R)≤C exp(−(2κ+1)R^d), with further larger exponent available as needed. This argument proves boundedness a.s.; positive inradius follows from positive nearest-neighbor distance.

The lower bound F(t)≥e^{-t} comes from the empty pair B(±R e,R), a fixed unit e. To obtain strict D>2R use R'>R then R'↓R. For the upper bound discard R_0>K_1R and apply (4) with j=2 to the endpoint pair within B(0,K_1R) and (3). Thus F(t)≤C R^A e^{-t} for large R. These are stronger than the needed logarithmic rate.

## 2. Conditional centered-segment shape and sublinear facet count

The general asymptotic shape framework of Hug–Schneider (Asymptotic Shapes of Large Cells in Random Tessellations, Theorem 1, https://home.mathematik.uni-freiburg.de/rschnei/Asymp.Shapes.pdf) already treats arbitrary continuous homogeneous increasing size functional; its parameter for the Voronoi typical cell is proportional to this flower volume. Their examples (3), (4), printed pp.10–11, treat diameter of hyperplane zero cells (segments) and nucleus circumradius of Voronoi (segment with endpoint at nucleus), respectively. In our diameter setting (3) identifies the centered segment minimizer, so their general theorem implies the appropriate shape convergence. For completeness a direct finite-void-net proof suffices here.

Conditionally on T>t we have
\[
 Q(C)/t\to1,\qquad
 \inf_{|e|=1}d_H(R^{-1}C,[-e,e])\to0
\tag{5}
\]
in probability. For the first assertion discard R_0>K_1 R as above. On compact normalized configurations K⊂B(0,K_1) containing zero with a,b diameter endpoints and diam≥2, the map Q is continuous. The maximum over z∈K of the volume of the union of its three balls (a,b,z, with radii their norms) is continuous in (K,a,b) by Hausdorff compactness and ball-volume continuity. For each ε>0, on the compact subset Q(K)≥(1+ε)2κ this maximum is at least (1+δ)2κ for some δ>0. Otherwise a convergent subsequence has two endpoint balls minimizing (3), hence K contains [-e,e]; each other point z has its ball contained in their union up to null sets, hence cannot add an open region. Equivalently h_K≤h_segment (if some z violates it, an open directional patch adds positive flower volume). Then Q(K)=2κ, contradiction. Thus Q(C)>(1+ε)t yields an empty union of at most three balls of volume ≥(1+δ)t within deterministic bounds. Net (4), divided by F(t)≥e^{-t}, makes the conditional probability exponentially small. The second assertion follows from compactness and uniqueness of the minimizers (3) on normalized compact sets with diam≥2. This establishes (5), without any claimed quantitative optimal shape rate.

Let N(C) be the number of effective facets. It has an unconditional exponential tail P(N≥m)≤C e^{-c m}: all effective nuclei lie within distance 2R_0; split R_0^d>βm and its complement with β sufficiently small so the Poisson count in B(0,2(βm)^{1/d}) has mean ≤m/4. The radius tail and Poisson Chernoff give the assertion. 

Conditionally on T>t, N/t→0. Indeed on the good shape event of (5), for some e the normalized support h_{R^{-1}C} is within ε of |e·u| uniformly in direction u. Choose a deterministic finite ε-net of possible e and approximate e by an f in this net. Then h is within 2ε of |f·u|. Define deterministic star sets F_f^−,F_f^+ with radial reach respectively 2R(|f·u|−2ε)_+ and 2R(|f·u|+2ε). The inner set (open radial intervals) is devoid of PPP points; every effective nucleus lies in the outer set or its boundary and outside the inner. This follows from each active nucleus w satisfying h_C(w/|w|)=|w|/2. Boundary conventions are null for these finitely many deterministic star sets. By integrating radial powers,
\[
 |F_f^-|\ge(1-C_d\varepsilon)t,\qquad
 |F_f^+\setminus F_f^-|\le C_d\varepsilon t.
\]
The constants are uniform in f and all small ε. The void and annular count are independent. For any η>0 the probability of good shape with N≥ηt is at most the finite net size times
\[
 \exp[-(1-C_d\varepsilon)t]\,
 P(\operatorname{Poi}(C_d\varepsilon t)\ge\eta t).
\]
Divide by F(t)≥e^{-t} and choose ε small enough that the Poisson Chernoff exponent η log(η/(C_d ε))−η+C_d ε exceeds C_d ε. Bad shape vanishes conditionally by (5), proving N/t→0.

For fixed H>0 we also have sup_{t≥t_0(H)} E[e^{2HN/t}|T>t]<∞, since unconditional exponential facet tail divided by F(t) yields
\[
 P(N/t>v|T>t)\le\min(1,C e^{(1-cv)t}).
\]
Integrate the tail for v large, e.g. cv≥2, and t larger than a fixed constant depending on H. This delivers the uniform integrability of the radial tilt.

## 3. Exact fixed-shift tail via the facet integral

For an ordered tuple y=(y_1,...,y_m) of distinct nonzero nuclei define K(y)=∩{z:2z·y_i≤|y_i|²}. Let A_m be the admissible tuples with K(y) bounded and all m inequalities supporting genuine facets. The standard multivariate Mecke facet representation is
\[
 F(t)=\sum_{m\ge d+1}{1\over m!}\int_{A_m}
 1_{\{T(K(y))>t\}}e^{-Q(K(y))}\,dy.
\tag{6}
\]
Every true bounded cell has a finite irredundant facet system, each facet has unique generating nucleus, and points outside its flower do not trim it. Extra nuclei on the flower boundary are null under the remaining PPP integral. Formula (6) follows by summing the ordered active tuple representations and dividing by m!; same with any nonnegative symmetric marked integrand. This is classical, explicitly HRS 2004 Lemma 7 (restricted facet strata) and Shi–Xia arXiv:2607.20680 Proposition 1/Theorem 1 in general configuration coordinates. Our intrinsic-volume companion also derives the identity. Formula and radial scaling technique are prior, not claimed new.

Both T and Q are homogeneous of degree d and A_m is dilation-invariant. Substitution y→(1+h/t)^{1/d} y gives the exact identity, for h≥0,
\[
 {F(t+h)\over F(t)}
 =E[(1+h/t)^N e^{-hQ/t}\mid T>t].
\tag{7}
\]
By (5), N/t→0 and UI from §2, the integrand converges in conditional probability to e^{-h} and is bounded by e^{HN/t} for h∈[0,H]. This proves the ratio in (1) for positive shifts. Negative shifts follow by reciprocating at t+h, and monotonicity in h plus a finite mesh yields locally uniform convergence. Polar coordinates in R^{dm} in (6) show T has no atoms (positive homogeneous score meets each level at a single radial coordinate). For strict decrease use an open set of valid regular-simplex-near tuples with m=d+1 and a positive radial interval for any prescribed positive T interval. F(0)=1 and F(∞)=0, so quantile b_n exists uniquely for n>1, and (1) yields b_n=log n+O(loglog n) and nF(b_n+z)→e^{-z}.

## 4. Two-pair union rigidity at logarithmic volume excess

This lemma is the geometric core of absence of extreme clusters. All constants below may depend on a fixed bound K_2 and d. Let reference centers x=0,y satisfy |y|≤K_2R. Consider pairs of balls
\[
 U=B(a,|a|)\cup B(b,|b|),\qquad
 V=B(c,|c-y|)\cup B(f,|f-y|)
\]
where all centers a,b,c,f lie in B(0,K_2R), all radii ≤K_2'R, and |a-b|,|c-f|≥2R. Suppose
\[
 |U\cup V|\le t+u,\qquad u/R^d\to0,\quad u>0.
\tag{8}
\]
By (3) translated to each reference nucleus, each union has volume ≥t. We prove that for all sufficiently small u/R^d, the allowed y lie in a deterministic cylinder determined by a,b (and u,R); its volume is at most
\[
 C u^{(d+1)/2} R^{-d(d-1)/2}.
\tag{9}
\]
Only a,b,R,u determine the cylinder; no dependence on c,f or on the PPP.

First, by rescaling R=1 and compactness, each pair converges uniformly up to rotations, translations and relabeling to two tangent unit balls with reference nucleus at their midpoint as u/R^d→0. This follows from (3) and its equality case. Furthermore after relabeling the first and second balls match individually in centers and radii up to o(R). To justify matching, if not, extract convergent normalized centers/radii and y in bounded sets. Both limiting pairs have total volume 2κ, and combined volume 2κ, hence their open unions agree up to null sets. For a union of two tangent positive-radius balls in dimension d≥2, the interior of the union's closure consists of the two disjoint open balls: the tangent point has no neighborhood in the union closure (there are transverse directions). Thus equality almost everywhere (which implies equality of closures by nonempty open balls) forces equality of the two open unions and matching of their connected components. This contradicts failure of the normalized o(1) matching. The same argument shows y/R tends uniformly to zero in this regime, but no rate of this fact is assumed.

Second, improve the matching to order \eta=u/R^{d-1}. Since |U|,|V|≥t, (8) gives |U△V|≤2u. We show
\[
 |a-c|+\big||a|-|c-y|\big|\le C\eta,\quad
 |b-f|+\big||b|-|f-y|\big|\le C\eta
\tag{10}
\]
after matching. Write r=|a|, r'=|c-y|, h=c-a, and e=(b-a)/|b-a|. Scale lengths by R and translate a to zero. In this normalization r,r'→1, |b-a|→2 and h=o(1), and f is o(1)-close to b with corresponding radius→1. Use the fixed spherical cap Ω={ω:ω·e<−1/3} and radial shell 0.8≤ρ≤1.2. For small enough normalized error the shell sector is disjoint from both balls centered at b,f; indeed the limiting distance from ρω to 2e is ≥sqrt(4+0.8²+(4/3)0.8)>2, uniformly. Both balls centered at a,c contain a, and both of their ray boundary radii are within the radial shell. The second radius is
\[
 \rho'(\omega)=h\cdot\omega+\sqrt{r'^2-|h|^2+(h\cdot\omega)^2}
\]
in normalized coordinates. Uniform Taylor estimate gives \rho'−r=(r'−r)+h·ω+O(|h|²). The radial integral of the symmetric difference over the cap sector is at least c∫_Ω|\rho'−r| dω. The linear map (α,h)↦α+h·ω on any fixed open cap is injective (no nonzero affine linear function vanishes on an open patch of S^{d-1}, d≥2), so its L^1 norm is bounded below by c(|α|+|h|) in finite dimension. The constant is rotation invariant. Subtract O(|h|²) and absorb for small h. Thus normalized |U△V| is ≥c(|r'-r|+|h|). Restore scale R to obtain (10); identical argument for b,f. This proof does not infer a Lipschitz rate from compactness alone.

Third, attain a sharp midpoint-height bound for the first pair. Put ℓ=|a-b|, r=|a|,s=|b| as before. The same outward half-shell argument gives that the volume difference between the original pair and the tangent shrunk pair of (3) is at least
\[
 c R^{d-1}[(r-\tilde r)+(s-\tilde s)]
 =c R^{d-1}(r+s-\ell).
\]
Indeed for normalized parameters near the equality shape, the outer half-shell of each original ball facing away from the other center is disjoint from the other entire ball, and this half-shell volume is ≥c R^{d-1} times the (small) radial decrement; the two pieces are disjoint. In particular r+s−ℓ≤Cη. Convexity gives ℓ−2R≤Cη and (\tilde r−\tilde s)^2≤C u R^{2-d}: the latter follows from Taylor's lower second derivative cR^{d-2} of the power d at arguments comparable to R. We do not need its optimal constant. Consequently r,s~R and the height of x=0 above the infinite line through a,b satisfies
\[
 H_x^2=\frac{[(r+s)^2-\ell^2][\ell^2-(r-s)^2]}{4\ell^2}
 \le C R\eta=C uR^{2-d}.
\tag{11}
\]
The algebra is Heron's formula also valid for a degenerate triangle, and \ell≥2R>0. The orthogonal projection of x onto that line lies near the midpoint in normalized units (its coordinate from a is p_x=(r²−s²+ℓ²)/(2ℓ)~R).

Finally (10) and the equalities of radii from second nucleus give
\[
 \big||y-a|-r\big|\le C\eta,\qquad
 \big||y-b|-s\big|\le C\eta.
\tag{12}
\]
The difference-of-squared-distances formula implies the projection coordinate p_y from a satisfies |p_y−p_x|≤Cη, because each squared distance changes by O(Rη), divided by 2ℓ. The transverse height squared |y-a|²−p_y² is at most H_x²+C Rη≤C uR^{2-d}. Thus y belongs to a cylinder with longitudinal interval [p_x−Cη,p_x+Cη] and transverse radius C sqrt(u R^{2-d}) about the line ab. Its volume is at most Cη(u R^{2-d})^{(d-1)/2}, exactly (9). This bound includes d=2, where the transverse radius can grow like sqrt(log R) but longitudinal thickness shrinks like log R/R. In particular if u=C_0 log R, volume tends to zero for every d≥2. All estimates are uniform in bounded normalized parameters, and invariance under translations gives the cylinder translated to a general reference x.

## 5. Pair anti-clustering by pre-insertion Mecke, not by conditioning on a selected void

Now take t=b_n+z_0 for fixed real lower mark threshold z_0. Put R=(t/(2κ))^{1/d}, R→∞. Recall n F(t)→e^{-z_0} and n e^{-t}≤nF(t)=O(1). Call an exceedance good if t<T≤2t. By expected count and tail estimate, bad overshoots have expectation n F(2t)≤n (2t)^{O(1)}e^{-2t}→0. Good cells have nucleus radius ≤diam≤2·2^{1/d}R. Fix L=K_3 R with K_3>2·2^{1/d}. The exact good indicator and its score are determined by PPP in radius 2L around the nucleus: intersect nearby halfspaces, test local radius <L and score inequalities, reject otherwise. For if true radius <L, outside nuclei do not trim the open radius-L ball; any larger local point would produce a segment from 0 with a point outside the true cell but inside radius L. Conversely local cell inside radius L cannot be trimmed by any outside nucleus. Our bound gives strict radius <L for every good cell.

We claim the expected ordered count of pairs of distinct good nuclei within distance C L, for any fixed C, tends to zero. Use double Palm with forced nuclei x=0,y, base PPP Ψ independent of forced points; by translation invariance the expectation is ≤
\[
 n \int_{|y|\le C L}P(\text{both good in }\Psi\cup\{0,y\})\,dy.
\tag{13}
\]
Before inserting y let C^0=Vor(0,Ψ∪{0}). On the event in (13), C^0 contains the post-insertion first cell and therefore T(C^0)>t. Discard R_0(C^0)>K_1 R with K_1 sufficiently large: contribution ≤n O(R^d) P(R_0(C^0)>K_1R)≤n O(R^d)e^{-(2κ+1)R^d}=o(1). This is an unconditional bound, unaffected by y.

Choose a measurable diameter-realizing pair a,b of C^0; e.g. among its finitely many vertices choose lexicographically the first diameter pair after deterministic ordering. It is a function of Ψ alone. Its two balls B(a,|a|), B(b,|b|) are empty of Ψ. For the good cell at y in Ψ∪{0,y}, choose any diameter-realizing endpoints c,f in absolute coordinates, with balls centered at c,f of radii |c-y|,|f-y|. These too are empty of Ψ. They need not be independent, and no use of such independence is made. All four centers/radii lie in deterministic balls/intervals of size O(R) because of the radius cutoffs and bound \|y\|≤CL. Both pairs have separation ≥2R.

Take u=C_0 log R. The contribution of pairs for which the union of the four balls has volume >t+u is ≤n O(R^d) C R^A e^{-t-u+1}=o(1) by the uniform deterministic void-net estimate (4) with four balls and C_0>A+d+1. This does not need a fixed orientation or a conditional tail ratio, only the raw exact empty-volume lower bound F(t)≥e^{-t}. 

For the remaining pairs union volume ≤t+u. Lemma §4 implies that y belongs to the deterministic cylinder (9) based on a,b of C^0, whose volume is at most
\[
 \varepsilon_R=C(\log R)^{(d+1)/2}R^{-d(d-1)/2}\to0.
\]
Crucially C^0 and its chosen pair are defined on the base Ψ before y is inserted. For every fixed Ψ with T(C^0)>t and radius bounded, all y producing such a remaining event must lie in that same cylinder, regardless of how the post-insertion cell and second diameter pair vary. If the required first-pair near-minimality fails there is no remaining event (define cylinder empty there). By Fubini and integration over y, this part of (13) is ≤n P(T(C^0)>t) ε_R=O(ε_R). No conditionally independent PPP around a selected flower is asserted. This proves the pair count vanishes. The pre-insertion comparison is essential to avoid overcounting all possible endpoint orientations at polynomial-net cost on the near-minimal branch.

## 6. Marked extremal process and maximum

Partition space into half-open cubes of side L, keeping those meeting W_n. Their number is O(n/L^d+1), by bounded W. Each cube's good exceedance functional uses only PPP in its 2L expanded neighborhood. Join cubes whose expanded neighborhoods meet; this is a dependency graph of bounded degree and exact independence from all nonneighbors. The maximum per-cube expected count ≤L^d F(t)=O(log n/n), and total expected count O(1) by stationarity. The expected count of distinct good pairs within the same or adjoining dependency cubes is o(1) from §5 (distance at most a fixed multiple of L).

For any continuous nonnegative compactly supported g on R^d×R, choose z_0 below its mark support. For each cube B separately let U_B be an independent auxiliary uniform random variable and produce a Bernoulli success with conditional probability
\[
 1-\exp[-\sum_{\text{good }x\in B\cap W_n}g(x/n^{1/d},T(C_x)-b_n)].
\]
Conditional on the PPP their joint zero probability is exactly the marked Laplace functional. These indicators have the same dependency graph. Their total expectation differs from the expectation of \sum_x(1-e^{-g}) over good points by o(1) using the inequality 0≤\sum_i a_i−(1−\prod_i(1−a_i))≤\sum_{i<j}a_i a_j for a_i∈[0,1] and same-cube pair count. Replace good points by all marks above z_0 with expected error o(1) by discarded overshoots. Campbell–Mecke and nF(b_n+z)→e^{-z} give the total mean limit
\[
 \int_Wdu\int_\mathbb R(1-e^{-g(u,z)})e^{-z}dz.
\]
To justify the marginal integral, the mark measures nP(T(C)-b_n∈dz) converge vaguely by convergence of survival differences on bounded intervals to the continuous exponential intensity. The function of z after integrating u over W is continuous compactly supported by dominated convergence, even for bounded Borel W.

Arratia–Goldstein–Gordon's locally dependent Bernoulli Poisson approximation gives the zero probability minus the exponential of negative total mean tending to zero: its first error sum is bounded by constant times maximum single expectation times total expectation, its second by the adjacent-cube distinct good pair count, and its third is zero by independence from all nonneighbors. Thus Laplace functionals converge to those of the claimed PPP; discarded points vanish in probability on compact mark supports. For maximum CDF repeat exactly with success the indicator of any good exceedance above a fixed z, rather than the auxiliary test: aggregate expectation e^{-z}+o(1), same errors, and overshoots discarded with probability o(1). This avoids any appeal to vague convergence for sets with no upper mark bound. It follows that T_max−b_n converges to standard Gumbel and T_max/b_n→1. Taylor expansion of D=2(T/(2κ))^{1/d} at b_n gives (2).

Finally union bound via Campbell–Mecke gives P(T_max>v b_n)≤nF(v b_n), which for sufficiently large n,v≥4 is bounded by n exp(−v b_n/2), since F(s)≤s^{O(1)}e^{-s}. Taking b_n≥0.9 log n gives a tail uniformly exponentially decreasing in v≥4 for n≥n_0>1. Integrating tails yields uniform integrability of every fixed positive power, hence convergence of raw normalized moments and L^p distances to one for T_max/b_n and its 1/d power D_n/c_n. No centered moments are implied.

## 7. Priority and claim boundaries

* Calka–Chenavier arXiv:1304.0170 original PDF p.2 lines 62–101 explicitly asks maximum volume or diameter and affine normalization, noting marginal tail and clusters as barriers. Chenavier thesis also gives exponential radius/diameter moment control, and general extreme-value framework arXiv:1310.5675 is prior. We do not re-claim these.
* Hug–Schneider Asymptotic Shapes of Large Cells in Random Tessellations, Theorem 1 and general size-functional axioms pp.3–5, already provides the general extremal-shape conditioning theorem including Voronoi parameter functional. Their printed pp.10–11 examples cover diameter for the Poisson hyperplane zero cell and nucleus-centered circumradius for Voronoi, not this specific centered diameter extreme process. The centered-segment flower minimization (3) fits their method; no novelty claim for general conditional shape methodology. HRS 2004 Lemmas 7/9, Shi–Xia arXiv:2607.20680 Proposition 1/Theorem 1 and classical Cowan–Quine–Zuyev 2003 complementary theorem ideas are credited for facet integral and dilation. 
* d’Errico–Calka–Enriquez arXiv:2511.11189 concerns the large nucleus circumradius and maximum circumradius clusters/extremal index; the diameter score differs (two long arms with a centered limiting segment instead of one-sided). Irlbeck–Müller high-dimensional typical diameter arXiv:2506.02607 treats d→∞, not fixed-d growing observation window.
* Otto arXiv:2005.10116, direct PDF physical pp.12–13 Theorem 4.1 and Example 4.2(b), is prior for quantile-level extreme locations in the round-shape class; it specifically requires (4.7), a strictly positive lower bound on the inradius/circumradius ratio in a deviation neighborhood of the extremizers. For diameter our extremizers are centered segments: e.g. positive-thickness neighborhoods approaching such segments have shape deviation tending to zero but inradius/radius tending to zero. Thus his geometric hypothesis cannot hold for a continuous Hausdorff-compatible deviation from the diameter minimizers. Our thin-cylinder argument addresses precisely the formerly excluded degenerate-shape situation, with affine scale in addition. No novelty asserted for general Poisson approximation tools.
* The related intrinsic-volume Gumbel companion establishes a round-centered flower and simple pair void separation; the present proof shares exact radial tilt and final Poisson blocks but adds genuinely different centered-segment geometry and pre-insertion cylinder bound §4–5. These are necessary because diameter cells need not contain a large centered ball.
* Conventional targeted current searches for maximum Poisson–Voronoi diameter with Gumbel/tail/cluster index, segment shape and specialist indexed archive queries returned chiefly original radii work, related hyperplane shape general theorem and high-dimensional typical diameter. No exact maximum diameter result found. Current repo exact-source arXiv:1304.0170 shows earlier min-volume/Hausdorff-related results, Shi–Xia 2607.20680 existing lower-tail packet, and related high-d typical-diameter results; no distinct exact fixed-d global maximum diameter Gumbel located. Priority provisional and requires independent current direct screening.
* No claim of explicit loglog coefficient, centered moments, jointly marked all-k/diameter dependence, boundary-intersecting rather than nucleus-window extremes, or general non-Poisson tessellation. d=1 excluded explicitly.
