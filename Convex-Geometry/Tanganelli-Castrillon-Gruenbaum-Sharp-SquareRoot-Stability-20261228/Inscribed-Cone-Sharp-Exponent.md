# Sharp inscribed-cone stability for Grünbaum's inequality in every dimension

Candidate theorem requiring independent math and priority review. This distinguishes the **contained** cone problem of Groemer from unrestricted aconicity.

## 1. Source and theorem

H. Groemer, *Stability Theorems for Two Measures of Symmetry*, Discrete Comput. Geom. 24 (2000), 301–311, DOI 10.1007/s004540010037, Theorem 2 and physical p11 Eq(41), direct source https://link.springer.com/content/pdf/10.1007/s004540010037.pdf#page=11 . The indexed direct PDF text explicitly derives a cone contained in K with relative missing volume O(epsilon^(1/(2n²))). Its last paragraph transfers the rotational symmetrized cone by taking a section of K as base and a point on its support hyperplane as tip. This contained requirement is stronger than unrestricted distance. Luca Tanganelli Castrillón, *An improved stability result for Grünbaum's inequality*, JGA35 (2025), Art248, DOI10.1007/s12220-025-02079-0, arXiv2410.12072v3 direct https://arxiv.org/pdf/2410.12072v3 , §1 Theorem1.2 physical p3 improves the unrestricted aconicity exponent to 1/(2n), and §3 physical p9 explicitly contrasts Groemer's contained cone. The scalar comparison profiles and signed first-moment cost are the prior ingredients used here.

Our earlier unrestricted square-root theorem, now public https://github.com/blakestone-x/math/tree/c0fe7bd4a56f8f80878d50b2b6109aab4853d609/Convex-Geometry/Tanganelli-Castrillon-Gruenbaum-Sharp-SquareRoot-Stability-20261228 , gave optimal exponent 1/2 with unrestricted comparison cones, using a virtual apex that may lie outside K. The precise current stronger contained problem has a different sharp exponent and a simpler proof. Search of current repository by contained cone Grünbaum stability returned only the previous unrestricted files/index. Direct conventional searches with Groemer, contained/inscribed cone, Grünbaum stability and sharp exponent located the cited source and general symmetry reviews, no exact result. Priority provisional.

For compact convex body K⊂R^n, n≥2, let H through its centroid, H⁺ designated halfspace, δ=|K∩H⁺|/|K|−(n/(n+1))^n≥0. Define A_in(K)=inf_{C⊂K cone} (|K|−|C|)/|K|, all cones full-dimensional, with arbitrary base hyperplane and apex. Then

**Theorem.** A_in(K)≤C_n δ^{1/max(3,n)} for every n≥2. In fact the upper cone can have base parallel to H and tip on K's outer supporting plane on the H⁺ side. The exponent is optimal even allowing arbitrary orientation of the inscribed cone: for every n there is a family δ→0 with A_in(K)≥c_n δ^{1/max(3,n)}. No dimension-free prefactor or claim about exact optimal constants. The corresponding unrestricted exponent remains 1/2, not contradicted by these obstructions.

## 2. Scalar comparison and exact cost

All affine normalizations preserve δ and A_in; choose John ellipsoid normalization, centroid 0, |K|=1, H={x=0}, K in bounded ball with dimension-only bound. Denote [a,b] projection on x-axis, g(x)=|K_x|^(1/q), q=n−1. Extend g by zero elsewhere. Both half masses≥q_n by Grünbaum, so b and −a bounded below since g bounded above. At least one half has g(x)≤g(0) throughout by concavity; thus g(0) bounded below. Put t=∫_0^b g^q, b'=nt/g(0)^q, a'=b'−(nb'^q/g(0)^q)^(1/n), c(x)=g(0)(b'−x)/b' on [a',b'], 0 elsewhere. Model volume=1, positive mass=t, g(0)=c(0), and b',−a',b'−a' bounded above and below. This is source Definition2.8/Propositions2.9,2.11. For clarity the sign argument: g−c concave on overlapping support, zero at 0. If b>b', positive mass strictly larger by concavity on [0,b'], impossible, so b≤b'. Equal positive masses and concavity yield crossing v∈[0,b], g−c≥0 on [0,v], ≤0 on [v,b]. If profiles agree identically choose v=b. At some positive x, g≥c, possibly equality; then the negative side lies below affine continuation of c by concavity. Equal negative masses thus force a≤a'. With h=c^q−g^q, signs are negative on [a,a'], positive on [a',0], negative on [0,v], positive on [v,b'], and each half-integral is zero. Source first-moment comparison Eq(3.2–3.3) now reads

D_- = ∫_{−∞}^0 |x−a'| |h| dx, D_+ = ∫_0^∞ |x−v| |h| dx,
D_- + D_+ = (b'−a')(t^{1/n}−n/(n+1)) ≤ C_n δ.

The normalized centroid of model cone is (b'−a')(t^{1/n}−n/(n+1)); actual centroid zero. Each signed cost nonnegative, confirming this identity. Also ∫|h|≤C sqrtδ by splitting at distance sqrtδ from the crossing on each half (bounded density). We need two stronger one-sided scalar estimates, already part of the unrestricted manuscript but repeated below.

First ∫_0^∞|h|≤Cδ. If v≥b/2, f=g−c is nonnegative concave on [0,v], f(0)=0 and f(x/2)≥f(x)/2. At least 1/5 of its integral is on [0,v/2], where c≥g(0)/2. Since g,c bounded, −h≤C f throughout and −h≥c_n f on the first half. Thus a constant fraction of −h mass lies at distance ≥v/2≥b/4 from crossing, and D_+ bounds it by Cδ. If v<b/2, f=c−g is convex nonnegative nondecreasing on [v,b], f(v)=0. On [v,3b/4], h≤C f(3b/4), whereas on [3b/4,7b/8] c≥g(0)/8 and h≥c_n f(3b/4). Thus near mass is bounded by constant times far mass at distance ≥b/4, and D_+ bounds latter including beyond b. Equal positive/negative mass gives full estimate. Empty sign mass is trivial. Since ∫_b^{b'}c^q = t((b'−b)/b')^n, we deduce
0≤b'−b≤Cδ^{1/n}.

Second, for every 0<s≤−a'/2, on [a',0] f=c−g is convex, nonnegative and nonincreasing to f(0)=0. Thus on [a'+s/2,a'+s], f≥f(a'+s), c≥g(0), h=c^q−g^q≥c_n f. The signed cost D_- therefore gives
0≤c(a'+s)−g(a'+s)≤Cδ/s².
This local bound near model base is the key contained-cone estimate. No shape stability or quantitative BM required.

## 3. Inscribed cone upper bound

For δ=0 classical equality gives K itself a cone oriented as claimed. For δ sufficiently small positive, set s=δ^{1/3}, satisfying 0<s≤−a'/2 by uniform bounds. Set x0=a'+s. Choose arbitrary tip S∈K_b and let C=conv((x0,K_x0),S), contained in K by convexity. Its base section has positive (n−1)-volume since c(x0) uniformly bounded below and g(x0) differs by at most Cδ/s²=Cδ^{1/3}; also x0<0<b. Exact volume formula
n|C|=(b−x0)g(x0)^q,
whereas n|model cone|=(b'−a')c(a')^q=n. All lengths and roots bounded uniformly, c(a')−c(x0)≤Cs, and b'−b≤Cδ^{1/n}. Thus
0≤1−|C|≤C[s + δ/s² + δ^{1/n}]≤C[δ^{1/3}+δ^{1/n}].
For δ not sufficiently small, take an arbitrarily small full-dimensional cone inside K with parallel base and tip on supporting plane (choose any interior section as base); A_in≤1 and increase C_n. Affine normalization undo gives assertion. This directly improves Groemer contained exponent and is independent of the unrestricted virtual-apex reconstruction.

## 4. Sharpness in n≥3: tip truncation, all orientations

Let B denote unit ball R^{n−1}, T={(x,y):0≤x≤1, |y|≤1−x}, V0=|B|/n. Truncate tip:
T_ε=T∩{x≤1−ε}, 0<ε<1/10.
Removed cap volume V0 ε^n. Original centroid c0=1/(n+1) along x; symmetry preserves y centroid0. Removing that cap shifts x centroid by O(ε^n) (by first moment bounded by cap mass, normalize by V0(1−ε^n)). Take H⁺={x≥centroid}. Original half volume fraction q_n; changing H by O(ε^n) changes its volume in T by O(ε^n) since sections bounded, and deleting cap likewise. Therefore 0<δ(T_ε)≤C_n ε^n, with positivity by equality characterization or non-conical shape. It tends to zero.

We prove **every** inscribed cone C⊂T_ε has |C|≤V0(1−ε) for sufficiently small ε. It is enough to consider cones with volume≥V0(1−2ε). These converge uniformly in Hausdorff distance to T as ε→0: otherwise select sequence ε_j→0 of such cones, Blaschke extract a limit within T; volume continuity gives volume V0 and containment, hence limit=T. For each cone C_j=conv(p_j,F_j), choose subsequences p_j→p and bases F_j→F (Blaschke compactness of nonempty compact convex subsets in fixed compact T). Their supporting hyperplanes converge after selecting unit normal and bounded offset; thus F lies in a hyperplane, and Hausdorff continuity of convex hull gives T=conv(p,F). Full dimension forces dim F=n−1 and p outside base plane. In particular F is an (n−1)-face of T.

For n≥3 T has precisely one (n−1)-face, its disk at x=0. Indeed a linear functional ux+v·y with v≠0 achieves for fixed x unique y=(1−x)v/|v|, and its maximum over x is the maximum of affine ux+|v|(1−x), hence exposed face a point or line segment, dimension≤1<n−1. For v=0 the faces are base or tip. Every (n−1)-face is exposed (supporting hyperplane). Consequently F={0}×B, p=(1,0). This proves uniform convergence of p to tip, F to base, and its plane to x=0 for all large-volume cones, by subsequence contradiction.

For small ε each base plane is graph x=l(y), and its projected base D⊂B converges to B. A convex set D close to B in Hausdorff metric contains (say) (1/2)B, by the support functions and separation theorem, while p_y→0. Thus p_y∈D and l(p_y)≥0 since base contained in T_ε and x≥0. Also p_x−l(p_y)>0 by limiting positions. Euclidean base area times perpendicular height equals |D|[p_x−l(p_y)]: the slope factor sqrt(1+|∇l|²) cancels. Hence
n|C|=|D|[p_x−l(p_y)]≤|B|p_x≤|B|(1−ε),
as claimed. Smaller-volume cones trivially satisfy same bound. Therefore
A_in(T_ε)≥[(1−ε^n)−(1−ε)]/(1−ε^n)≥c ε≥c' δ(T_ε)^{1/n}.
Indeed horizontal base disk of T and tip (1−ε,0) attains this maximum for small ε. This lower holds for arbitrary cone orientation, not merely base parallel to H. For n≥3 exponent upper 1/max(3,n)=1/n matches.

## 5. Sharpness in n=2: doubly clipped base corners

The planar obstruction is different: exponent 1/3, worse than tip truncation's 1/2. Let T={(x,y):0≤x≤1, |y|≤1−x}, area1, and remove both small corners at base by clipping |y|≤1−ε. The pentagon T_ε has vertices (0,±(1−ε)), (ε,±(1−ε)), (1,0), total area V_ε=1−ε². Removed two right triangles have each area ε²/2 and x centroid ε/3, total original x-moment removed ε³/3. Thus centroid
c_ε=(1−ε³)/(3(1−ε²)).
For ε small, c_ε>ε, so the half-plane x≥c_ε is unaffected by clipping, area (1−c_ε)². With q_2=4/9, expansion exact to leading order gives
δ_ε=(1−c_ε)²/(1−ε²)−4/9=(4/9)ε³+O(ε⁴).
In particular δ_ε>0 small. Any planar cone is a triangle. A maximum-area triangle inscribed in a convex polygon has vertices chosen among polygon vertices: holding two vertices fixed, unsigned determinant area is absolute affine in the third and attains its maximum at an extreme point; repeat all three (positive area maintained). In this pentagon if triangle omits tip (1,0), it lies in rectangle [0,ε]×[−(1−ε),1−ε], and maximum area ε(1−ε) by vertex enumeration. With tip and two other corners, if opposite y signs its area is (1−ε)(2−x1−x2)/2≤1−ε; if same y signs area ε(1−ε)/2. Maximum exactly1−ε (original clipped base plus tip). Thus
A_in(T_ε)=(ε−ε²)/(1−ε²)=ε/(1+ε)≥c δ_ε^(1/3).
This proves sharpness in the plane even arbitrary triangle orientation.

The two distinct obstructions explain why unrestricted square-root aconicity cannot in general be improved to a contained cone at the same rate, even in dimension two. The new contained theorem has no dependency on quantitative BM and uses only source scalar comparisons plus exact volume constructions. No external acceptance or formal verification claimed.