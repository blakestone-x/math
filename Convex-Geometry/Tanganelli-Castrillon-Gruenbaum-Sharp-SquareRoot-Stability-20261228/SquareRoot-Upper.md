# Square-root stability for Grünbaum's inequality in every dimension

Candidate research theorem, awaiting independent mathematical and priority review. All constants below depend only on dimension unless otherwise specified.

## 1. Source and statement

Luca Tanganelli Castrillón, *An improved stability result for Grünbaum's inequality*, J. Geom. Anal. 35(9) (2025), Art. 248, DOI https://doi.org/10.1007/s12220-025-02079-0 ; arXiv latest v3, 18 April 2025, https://arxiv.org/abs/2410.12072 and https://arxiv.org/pdf/2410.12072v3 . Theorem 1.2 (physical p2) improves Groemer's 2000 aconicity exponent 1/(2n²) to 1/(2n). The exact source proof §§2–3 constructs a scalar comparison cone with model apex b' and incurs a further fractional power by moving its apex to the actual supporting slice b. We credit all its scalar comparison identities and signs, and derive stronger estimates and a different geometric reconstruction. This strengthened manuscript supersedes the preceding near-square-root virtual-apex note (16112 bytes, SHA256 662023bfd465ee9ab17e94fc5835e40b5a6e607ad0cbb15f0c9eaf1d51a585ae), whose logarithmic loss is removed by the new union argument. The source does not explicitly conjecture a sharp exponent; our result is a general quantitative improvement, not resolution of an explicitly numbered conjecture.

Let K be any compact convex body of positive volume in R^n, n≥2, and H any hyperplane through its volume centroid. Write H⁺ for either designated closed halfspace, q_n=(n/(n+1))^n, δ=|K∩H⁺|/|K|−q_n≥0, and A(K)=inf_C |K△C|/|K| over full-dimensional cones C=conv(v,B), B compact convex lying in a hyperplane not containing v. 

**Theorem:** A(K)≤C_n sqrt(δ) for every n≥2. A separate elementary argument below yields A(K)≤C_n δ^(1/n), matching the main theorem when n=2. All geometry and constants are dimension-dependent; no dimension-free prefactor or optimal-exponent claim. The main cone has base parallel to H; its apex may lie outside K. The proof uses the ordinary Brunn–Minkowski theorem for compact sets and the convex-body quantitative Brunn–Minkowski theorem of Figalli–Maggi–Pratelli, *A refined Brunn-Minkowski inequality for convex sets*, Ann. IHP AN 26 (2009), 2511–2519, Theorem 1 p2512, https://numdam.org/item/10.1016/j.anihpc.2009.07.004.pdf ; precise relative-size factor below. Classical John ellipsoid affine normalization used.

Prior gate: exact source current arXiv v3 and journal metadata inspected; exact repository query 2410.12072 returned zero before proof. Searches for aconicity/sharp Grünbaum stability/2026 square-root and indexed AI registries returned source and related general BM results, no exact improved statement. Broad current repository name check to be repeated before release. No priority guarantee from negative searches.

## 2. Scalar comparison, source signs, uniform normalization

Affine invariance allows us to put the John ellipsoid into the Euclidean unit ball, rotate so H is horizontal, translate centroid to zero, and rescale isotropically to |K|=1. Then K is contained in a centered ball of radius bounded by C_n (the centroid originally lies inside K), hence all sections are bounded in diameter and absolute location. We use coordinates (x,y) in R × R^q, q=n−1, and H⁺={x≥0}. Let [a,b] be the projection of K, a<0<b, K_x={y:(x,y)∈K}, g(x)=|K_x|^(1/q). Extend g by 0 outside [a,b]. The function is concave on [a,b] by BM, continuous there (including endpoints by convexity and Hausdorff upper semicontinuity), uniformly bounded. The two half masses t and 1−t each at least q_n by Grünbaum; thus b and −a bounded below, since section volumes uniformly bounded. Concavity implies one of the two half profiles g(x)≤g(0) throughout (if some positive x and negative x both had larger values, concavity at zero contradicted), so g(0)^q≥q_n/(b−a), uniformly bounded below. All these bounds depend only on n.

Use the same scalar comparison as source Definition 2.8 and Propositions 2.9, 2.11:
b'=nt/g(0)^q, a'=b'−(n(b')^q/g(0)^q)^(1/n), c(x)=g(0)(b'−x)/b' on [a',b'], zero outside. Its total mass ∫c^q=1, positive mass t, negative mass 1−t, c(0)=g(0). Thus b'/(b'−a')=t^(1/n) and a'<0. Uniform bounds c,C on b', −a', b'−a' follow since g(0)^q bounded above/below, t∈[q_n,1−q_n], n fixed. In particular c(x) bounded on entire support and bounded below at any fixed positive fractional distance from b'.

For clarity reprove the source crossing signs. If b'<b then g−c is concave on [0,b'] with value zero at 0 and strictly positive at b' (interior section), hence positive on (0,b']; this contradicts equal positive mass. Therefore b≤b'. If g<c throughout (0,b) positive masses again contradict, unless g=c identically there and b=b'. Concavity gives g−c≥0 on [0,v], ≤0 on [v,b] for some v∈[0,b], and c^q−g^q≥0 on [b,b']. If there exists a positive z with g(z)≥c(z), for any x<0 in K the concave secant between x,z implies g(x)≤ the affine continuation c_lin(x). (Such a z exists by the positive equal mass, including the identically equal case.) If a'<a, then c^q≥g^q on [a,0] and c^q>0 in [a',a), contradicting equal negative mass. Thus a≤a'. On [a',0], g≤c. These arguments also cover the degenerate exact equality profile: one can take v=b and all positive differences zero.

Write h=c^q−g^q. On negative side h≤0 on [a,a') and h≥0 on [a',0]; on positive side h≤0 on [0,v], h≥0 on [v,b']. Both half-integrals of h zero. The centroid of scalar cone density c^q is a'+(b'−a')/(n+1)=(b'−a')(t^(1/n)−n/(n+1)), whereas ∫xg^q=0. Hence
D_- := ∫_{−∞}^0 |x−a'| |h(x)| dx,
D_+ := ∫_0^∞ |x−v| |h(x)| dx,
are nonnegative and sum to (b'−a')(t^(1/n)−q_n^(1/n))≤Cδ.
This is exactly source signed first-moment identity (its Eq3.2–3.3), written as costs. Since |h| bounded and support bounded, standard splitting at distance √δ from each crossing gives ∫|h|≤C√δ; in particular ∫_{a}^{a'}g^q≤C√δ. For δ=0 the profile is identical and known equality classification gives A=0; henceforth δ>0, δ≤1. For δ bounded away from zero any cone of arbitrarily small volume gives A≤1, so only small δ is relevant.

## 3. Strong positive-side estimate and central profile control

We strengthen ∫_0^∞ |h|≤Cδ. If v≥b/2, f=g−c is nonnegative concave on [0,v]. Its integral on [0,v/2] is at least one fifth of its integral on [0,v]: indeed for any x∈[v/2,v], f(x/2)≥f(x)/2, giving ∫_{v/4}^{v/2}f≥(1/4)∫_{v/2}^v f, so first-half fraction at least 1/5, which suffices. On [0,v], −h=g^q−c^q≤C f, and on [0,v/2] we have c(x)≥g(0)/2, whence −h≥c_0 f with c_0>0. Thus a fixed fraction (dimension dependent) of the total negative h mass on [0,v] lies at distance at least v/2≥b/4 from the sign crossing. The cost bound forces ∫_0^v |h|≤Cδ, and positive mass equals it.

If v<b/2, on [v,b] the function f=c−g is convex and nonnegative, f(v)=0, hence nondecreasing. If v=0, c(0)=g(0) likewise. On [v,3b/4], h≤C f(3b/4). On [3b/4,7b/8], c≥g(0)/8, h≥c_0 f(3b/4). The former interval has length at most b, the latter b/8. Therefore near positive mass ≤ C far positive mass, where all x≥3b/4 have x−v≥b/4; beyond b through b' the same distance bound holds. Again ∫_v^∞|h|≤Cδ and equal negative mass. This also covers an empty sign component. We have proved
(3.1) ∫_0^∞ |h|≤Cδ,
(3.2) ∫_b^{b'}c^q = t((b'−b)/b')^n≤Cδ.
In particular b'−b≤Cδ^(1/n).

Now prove the uniform scalar estimate
(3.3) sup_{a'/2≤x≤b/2}|g(x)−c(x)|≤Cδ.
On [a',0], f=c−g is convex, nonnegative and f(0)=0, so nonincreasing. For x≥a'/2, f(x)≤f(a'/2). On the fixed-fraction interval [3a'/4,a'/2] the comparison c≥g(0), h≥c_0 f(a'/2), and x−a'≥−a'/4≥c_0. Thus D_-≤Cδ gives the bound. On positive side where g<c, the function c−g is nondecreasing after v, so whenever x≤3b/4 in this part its value is bounded by f(3b/4) provided v≤3b/4. On [3b/4,7b/8] we have c≥g(0)/8 and |h|≥c_0 f(3b/4); (3.1) bounds this by Cδ. Consequently (g−c)(3b/4)≥−Cδ whether this point is before or after v. For any x∈[0,b/2] with g(x)−c(x)=M>0, concavity on [x,3b/4] gives g−c≥(3/4)M−Cδ/4 on its first quarter; this interval has length at least b/16, and c bounded below there. If M≤Cδ done, otherwise (3.1) forces M≤Cδ. The negative value case already handled. This proves (3.3).

As a quick independent improvement with no quantitative BM, construct the source cone through a tip S∈K at x=b and the section K_0 at x=0, extended to base x=a'. Its sections have root volume s(x)=g(0)(b−x)/b on [a',b]. By convexity, its positive part lies inside K, and K sections on [a',0] lie inside its sections (segment from x to S crosses K0). Thus symmetric difference equals ∫|g^q−s^q| exactly. Since b,b' bounded below and all x in bounded interval, c^q and s^q differ by at most C(b'−b) on common support, with additional missing tail ≤C(b'−b). Therefore ∫|g^q−s^q|≤∫|h|+C(b'−b)≤C(√δ+δ^(1/n))≤Cδ^(1/n) for n≥2, proving the elementary assertion. This also bypasses a typographical b' in source Proposition3.4 segment formula: its tip S has coordinate b, so correct segment weight uses b.

## 4. Near-homothetic central anchors

For q≥2 use FMP Theorem1: for convex bodies E,F, their relative asymmetry A(E,F)=inf_v |E△(v+λF)|/|E| where λ=(|E|/|F|)^(1/q), satisfies
A(E,F)^2≤ C_q max(|E|/|F|,|F|/|E|)^(1/q) [|E+F|^(1/q)/(|E|^(1/q)+|F|^(1/q))−1].
This is its precise relative size factor. We apply it only to two central sections whose volume roots are uniformly bounded above and below, not to arbitrarily small tip sections. For q=1 intervals are exactly homothetic, with A=0. Boundary/open set conventions do not affect volume.

Write L=a'/2<0, R=b/2>0, I=[L,R], A=K_L, B=K_R. By (3.3), g and c uniformly bounded below on I, and |g−c|≤Cδ there. The midpoint K_((L+R)/2) contains (A+B)/2, so its volume root together with affine c yields BM deficit for A,B at most Cδ. FMP gives a homothetic copy B* of A with |B*|=|B| and |B△B*|≤C√δ. Optimal translation is attained: overlap continuous in translation, zero far away, positive somewhere by nonempty interiors. Choose maximum overlap, hence bounded absolute position and diameter of B*, as A,B bounded and scaling ratio bounded. Denote by m(E) the volume centroid of an interior convex set E.

For x=(1−θ)L+θ R, θ∈[0,1], let M*=(1−θ)A+θ B*. Actual K_x contains (1−θ)A+θ B. In particular its intersection with M* contains (1−θ)A+θ(B∩B*). Its volume root by ordinary BM at least (1−θ)g(L)+ θ|B∩B*|^(1/q). The volume root lost from M*, whose root is r_x=(1−θ)g(L)+θg(R), is ≤C√δ because B and B* have uniformly positive volumes and differ by O√δ. (At θ=0 interpret the zero term as singleton, and at θ=1 as the intersection.) Hence |M*\K_x|≤C√δ. Also |g(x)−r_x|≤Cδ by (3.3) and affine c, so ||K_x|−|M*||≤Cδ. Therefore |K_x△M*|≤C√δ uniformly in θ. All sets bounded in location and diameter, volumes bounded below.

The centers of the homothetic M* are an affine function ℓ(x) of x, exactly (1−θ)m(A)+θm(B*). All these shapes are dilates of a fixed normalized A centered at their centroids. In particular the x=0 section N=M*_0 is homothetic to each and |N△K0|≤C√δ with root r_0 differing from g(0) by Oδ. Their centroid difference |m(N)−m(K0)|≤C√δ by subtraction of normalized first moments (bounded sets and lower bound volume). Let N°=(N−m(N))/r_0 and K0°=(K0−m(K0))/g(0), unit volume shapes. Then |N°△K0°|≤C√δ: first compare unshifted N,K0 using their overlap, then translate and scale. A translation by u changes volume of a bounded convex body by at most C|u|, directly by interval fibers parallel to the shift; scaling about its own centroid gives nested sets and exact volume difference. All scale factors bounded above/below. This proves normalized shapes close with a centered alignment, not just up to arbitrary translations.

Correct the affine centerline to ℓ̃(x)=ℓ(x)+m(K0)−ℓ(0), so ℓ̃(0)=m(K0) and |ℓ̃−ℓ|≤C√δ. Define reference cone C on [a',b'] by slices
C_x=ℓ̃(x)+c(x) K0°.
Outside this interval C has empty slices. Since both center and root scale affine, with c(b')=0, and c(a')>0, this is the convex hull of apex (b',ℓ̃(b')) and base at a' given by its slice; base parallel to H. Its volume 1. By construction C_0=K0 **exactly**.

For all x∈I, C_x and M* are close: write M*=ℓ(x)+r_x N°. Replace N° by K0° with symmetric difference r_x^q O√δ; replace r_x by c(x) at fixed center with nested homothetic volume difference Oδ; translate to ℓ̃(x) at cost O√δ. All scale factors bounded on I. Thus |C_x△K_x|≤C√δ at both L,R, and indeed all I. In particular
(4.1) |K_L∩C_L|^(1/q)≥c(L)−C√δ,  |K_R∩C_R|^(1/q)≥c(R)−C√δ.
Here positive lower volume bounds and small δ justify Lipschitz of root. Anchors are fixed away from the endpoints uniformly in δ once K normalized, and each distance from 0 is bounded below dimensionally. This is all the quantitative BM used.

## 5. Opposite-anchor union inequality: exact square-root exponent

The following elementary observation avoids the logarithmic loss of slice-by-slice shape recovery. Suppose A,A*,B,B* are compact sets in R^q, A*,B* convex homothetic (positive scale), and 0<θ<1. If θA+(1−θ)B⊂S and θA*+(1−θ)B*=S, then
θ(A∪A*)+(1−θ)(B∩B*) ⊂ S.
Indeed distribute Minkowski sum over the union, and each part is contained in one of the two assumed sums. Consequently ordinary Brunn–Minkowski (not restricted to convex sets) gives
θ|A∪A*|^(1/q)+(1−θ)|B∩B*|^(1/q)≤ |S|^(1/q),
provided both terms nonempty; our anchor intersections have positive volume by (4.1). The sets are compact so all sums measurable. This inequality controls the **outside** volume of A relative to A* purely from missing volume of the opposite anchor B in B*, without any near-apex relative-size loss and even without a lower bound on |A|.

Apply it to our cone and K at x∈[a',0), with opposite anchor R>0. Set θ=R/(R−x), 1−θ=−x/(R−x) so θx+(1−θ)R=0. Convexity gives θK_x+(1−θ)K_R⊂K0. Exact homothetic slices of cone yield θC_x+(1−θ)C_R=C0=K0. Therefore union inequality and (4.1) give
θ|K_x∪C_x|^(1/q)+(1−θ)(c(R)−C√δ)≤g(0)=θ c(x)+(1−θ)c(R).
Since θ bounded below by dimension constant (R bounded below and −x bounded above), this implies |K_x∪C_x|^(1/q)≤c(x)+C√δ. Roots bounded above, so
(5.1) |K_x\C_x|=|K_x∪C_x|−c(x)^q≤C√δ,
uniformly for x∈[a',0). If x is endpoint a' with degenerate K slice this remains true; isolated endpoints irrelevant.

For x∈(0,b], use L<0 opposite anchor and θ=−L/(x−L) in (0,1). The same reasoning gives θK_x+(1−θ)K_L⊂K0, exact analogous cone sum, and because θ bounded below, (5.1) uniformly on (0,b]. No division by g(x) or c(x) anywhere in this step. At x=0 equality. This is the essential new union-BM argument and differs from the source's construction forcing the tip into K. It also improves our preceding near-square-root proof by using the same two good anchors for all slices, not quantitative BM separately at each x.

For any measurable A,B, |A△B|=2|A\B|+|B|−|A| ≤2|A\B|+||B|−|A||. On [a',b] use (5.1) to obtain |K_x△C_x|≤C√δ+|h(x)|. Interval length bounded, and source scalar cost already gave ∫|h|≤C√δ. On [a,a') only the actual body contributes, and on (b,b'] only the reference cone contributes; their total volumes together bounded by ∫_{outside}|h|≤C√δ (in fact the upper tail Oδ). Fubini gives |K△C|≤C_n√δ. Return by affine invariance to original |K|, giving A(K)≤C_n√δ in all dimensions n≥2.

This removes the logarithm as well as the earlier dimension-dependent exponent loss. The conceptual mechanism is exact convex union inclusion between two bodies that share the center slice and a near-homothetic opposite anchor. No assertion of optimal square-root exponent or universal dimension-independent prefactor; a lower-bound family would require separate argument. No formalization, external acceptance, or priority settlement claimed.
