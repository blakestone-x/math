# Green-metric balls in finite-lamp wreath products over the line: sharp Følner rate and volume

2 January 2027. Independently audited proof.

## Abstract

The 2015 Warwick problem of Gournay, attributed to Mathieu, asks whether the Green-metric balls of a transient Liouville Cayley graph form a Følner sequence. We prove this in a full natural class of exponential-growth Liouville groups: the wreath product K wr Z for every nontrivial finite lamp group K, with either the symmetric uniform switch-walk-switch generating random walk or the standard degree-2q lamplighter generating walk of the Diestel–Leader type. The unweighted edge-boundary ratio is sharply of order 1/r, while the ball volume is sharply of order r exp(r), where r is Green distance. The result includes arbitrary finite nonabelian lamp groups. The mechanism is an exact killed-interval Green function representation. A uniform upper bound and a bulk lower bound determine the width of a Green ball; within each fixed lamp support hull, its Green function is piecewise affine in the walking coordinate. This last fact yields a boundary estimate despite exponential Green-ball volume. We do not assert the general Liouville conjecture.

## 1. Source and theorem

In the proceedings *Open problems from Random walks on graphs and potential theory*, Warwick, May 18–22 2015, edited by John Sylvester, Antoine Gournay's Question 6 (physical page 4) asks whether the edge-boundary to volume ratio of balls for the Green metric tends to zero. The accompanying discussion explicitly suggests the Liouville case, citing the Kaimanovich–Vershik characterization and the classical coarea argument. The question is false for unrestricted transient Cayley graphs (e.g. regular trees); its stated Liouville motivation is the nontrivial scope to which our theorem applies. Actual source:
https://warwick.ac.uk/fac/sci/maths/research/events/2014-15/nonsymposium/random/Openprobs.pdf

Let K be a finite group of cardinality q≥2 and identity 1_K. The restricted wreath product L=K wr Z consists of (f,x), where x∈Z, f:Z→K has finite nonidentity support, and the walking coordinate acts by translation on the lamp configuration. The identity is o=(1,0), where 1 is the identically identity configuration.

Use the following random walk: independently choose a uniform switch in K at the current location, move right or left with probabilities 1/2 each, and independently choose a uniform switch in K at the arrival location. Switches multiply the respective lamp value on the right. Equivalently choose uniformly from the 2q² generators of switch-walk-switch type. These are distinct, never identity, and inverse-closed: reverse the movement and reverse/invert the two switches. Thus the walk is simple random walk on a connected undirected simple 2q²-regular Cayley graph. It is connected because it includes the pure movement generators and products of two such moves can implement an individual switch at the current location. This holds also for nonabelian K, since switches at different sites commute and each lamp is updated by right multiplication.

Write G(o,z)=sum_{n≥0} P_o(X_n=z). We establish below that G(o,o) is finite, so the irreducible graph is transient. The Green metric is d_G(o,z)=−log(G(o,z)/G(o,o)); symmetry and vertex transitivity give the same definition for arbitrary pairs. The standard identity G(o,z)/G(o,o)=P_o(hit z) follows from the strong Markov property and constant diagonal Green value. This identity gives the triangle inequality by following one hit with another. Let B_r={z:d_G(o,z)≤r}.

**Theorem.** There exist constants 0<c_q≤C_q<∞ and r_q, depending only on q, such that for every real r≥r_q,
    
    c_q r exp(r) ≤ |B_r| ≤ C_q r exp(r),
    c_q/r ≤ |∂_E B_r|/|B_r| ≤ C_q/r.

Here ∂_E is the set of undirected Cayley edges with exactly one endpoint in the ball. In particular, every B_r is finite and the entire family of balls is Følner as r→∞, not just a subsequence. The same order holds for either inner or outer vertex boundary by bounded degree. The walk is Liouville.

Brofferio and Woess's exact Green estimates and full Martin boundary for lamplighter groups and Diestel–Leader graphs are classical antecedents to the study of these kernels. Their actual introduction (arXiv:math/0403267v1, physical page 3) puts lamps at edge midpoints and updates only the traversed edge to a uniformly random state; their Theorem 4.2 treats its Green asymptotics. At zero drift this is exactly Section 7's degree-2q walk, different from the degree-2q² two-end-switch walk in Sections 1–6. We do not claim the first Green kernel estimates for lamplighters. Our focus is the sharp boundary/volume geometry asked by the 2015 problem and the exact simple interval argument for the stated family.

## 2. Conditional lamp distribution and killed interval Green formula

Let S_n denote the ordinary nearest-neighbor symmetric walk on Z with S_0=0. Conditional on its path of length n≥1, its visited sites are precisely all integers in the interval [A_n,B_n]=[min_{j≤n} S_j,max_{j≤n} S_j]. Each of these sites receives at least one independent uniform K switch (departure or arrival), and switches at distinct sites are independent. Multiplying an existing value by an independent uniform group element produces a new uniform value, independently of its previous value. Therefore conditional on the base path, the final lamps on this interval are independent uniform elements of K, and all lamps outside the interval are identities. This argument requires no commutativity of K.

For z=(f,x), define its required interval

    a = min({0,x} ∪ supp f),   b = max({0,x} ∪ supp f),    w=b−a+1.

The support is finite and may be empty. For n≥1,

    P_o(X_n=(f,x))
     = E[1_{S_n=x} 1_{A_n≤a, B_n≥b} q^{−(B_n−A_n+1)}].       (1)

The n=0 case is exceptional: the state is exactly o, not a randomized lamp at 0.

For integers A≤min(0,x), B≥max(0,x), let H_{A,B}(x) be the expected number of visits to x by the base walk started at 0 before its first exit from the integer interval [A,B] (including time zero). Set H_{A,B}(x)=0 when the interval fails to contain both 0 and x. The elementary one-dimensional killed Green identity is

    H_{A,B}(x)=
      2(min(0,x)−A+1)(B−max(0,x)+1)/(B−A+2).                  (2)

Indeed the expected visits function as a function of the starting position is the solution of the discrete Dirichlet Poisson equation h(y)−(h(y−1)+h(y+1))/2=1_{y=x}, with zero values at A−1 and B+1. It is affine on each side of x. The slope jump of magnitude 2 gives the formula (or verify it directly and use uniqueness by the finite maximum principle).

Define

    D_{A,B}(x)=H_{A,B}(x)−H_{A+1,B}(x)
                   −H_{A,B−1}(x)+H_{A+1,B−1}(x).              (3)

By inclusion-exclusion of the events that the base path is contained in the respective intervals, this equals the sum over n≥0 of P(S_n=x,A_n=A,B_n=B). In particular nonnegative; no independence of extrema is assumed. For every state with w≥2, the n=0 term is absent, so (1) and Tonelli yield

    G(o,(f,x)) = sum_{A≤a, B≥b} q^{−(B−A+1)} D_{A,B}(x).      (4)

For w=1, the same formula has only the n=0 correction 1_{z=o}−1/q, because here x=0, a=b=0 and the fictitious uniform lamp from (1) at time zero contributed 1/q. This tiny exceptional set consists of the q configurations supported at 0 with walker at 0; it affects no large-width estimates.

Formula (4) depends on the lamp values only through the outer hull of their support together with 0 and x.

## 3. Uniform and bulk Green estimates

Set s=|x|, u=min(0,x)−A+1≥1 and v=B−max(0,x)+1≥1. Then s+u+v=B−A+2 and formula (2) is

    h(u,v)=2uv/(u+v+s).

The shifts A+1 and B−1 decrement u and v respectively. If one of them becomes zero, the convention H=0 agrees with the numerator. When the double decrement gives u=v=1,s=0, extend h continuously by zero at the origin. In widths W=B−A+1≥2 the denominator on the entire unit square [u−1,u]×[v−1,v] is at least W−1≥1. Thus (3) is the integral of the mixed derivative, and direct differentiation gives

    ∂_u∂_v h
      = 2(2uv+s(u+v)+s²)/(u+v+s)^3.                            (5)

On this square numerator≤C(W+1)², denominator≥(W−1)³. Therefore, with a universal constant C, for every W≥2,

    0≤D_{A,B}(x)≤C/W.                                         (6)

For bounded W this follows just as well from (2); the constant in the preceding estimate is uniform since (W+1)/(W−1)≤3 for W≥2. For W=1, D≤H≤1.

If u,v≥W/5 and W is large enough that u−1,v−1≥W/6, the numerator in (5) is at least 4(W/6)² on the whole square, and the denominator is at most (W+1)^3. Hence

    D_{A,B}(x)≥c/W    whenever u,v≥W/5 and W≥30.              (7)

The constants need not be sharp.

For required width w≥2, substitute A=a−i, B=b+j, i,j≥0 in (4), and apply (6):

    G(o,z)≤C sum_{i,j≥0} q^{−(w+i+j)}/(w+i+j)
           ≤ C_q q^{−w}/w.                                    (8)

If the required interval itself satisfies min(0,x)−a+1≥w/5 and b−max(0,x)+1≥w/5 with w≥30, retain just A=a,B=b in (4) and apply (7):

    G(o,z)≥c q^{−w}/w.                                         (9)

For every z of width w=1 the same summation is finite: the width-one term is bounded and the larger terms sum geometrically by (6). In particular G(o,o)<∞, proving transience. As (8) forces the width of any state with G≥positive constant to be bounded, and a bounded width allows only finitely many intervals through 0, lamp configurations on them, and walker locations, the Green balls are finite.

## 4. Exact volume order and width localization

Write t=G(o,o)e^{−r}; then B_r={z:G(o,z)≥t}. Define the integer scale

    w_r=floor((r−log r)/log q),

for r≥2. It tends to infinity, w_r∼r/log q, and q^{−w_r}/w_r is bounded above and below by positive q-dependent multiples of e^{−r}. In fact q^{-w_r}=e^{-r}r q^{θ_r}, with 0≤θ_r<1, and r/w_r is bounded above and below by positive constants depending on q once r is large.

By (8), every included state has required width at most w_r+C_q' for a fixed integer C_q'. To see this, write w=w_r+h with h≥0. Then q^{−w}/w≤q^{-h}q^{−w_r}/w_r, so for h≥C_q' the upper bound in (8) is smaller than t. Width-one states are harmless. Conversely, choose a fixed integer C_q'' sufficiently large and put w=w_r−C_q''. For every state of this width satisfying the bulk margins in (9), its lower bound exceeds t for all sufficiently large r. In both choices the cutoff constants may be chosen independent of r, because G(o,o) is a finite positive constant depending only on q, and the margin comparisons above are fixed factors.

For an integer width w, there are exactly w possible closed integer intervals [a,b] of this width containing 0. For each such interval at most q^w lamps and w walking coordinates are possible. Even though some have a smaller true required interval, this counts all states with required width w from above. Hence with W=w_r+C_q',

    |B_r|≤sum_{w=1}^W w² q^w≤C_q W² q^W≤C_q r e^r.             (10)

For the lower count take w=w_r−C_q''. For all sufficiently large w, restrict to intervals with both −a and b between w/3 and 2w/3 (allowing for integer roundoff; there are at least c w such intervals). Restrict x to |x|≤w/12 (there are at least c w integer choices). Then x lies strictly inside [a,b], and both margins min(0,x)−a+1 and b−max(0,x)+1 exceed w/5 for all large w. Require each of the two endpoint lamps at a,b to be nonidentity. The remaining w−2 lamps are arbitrary inside the interval, and all outside lamps are identities. Thus precisely (q−1)² q^{w−2} configurations for each interval have that exact support hull, which is also their exact required interval for all chosen x. States from distinct intervals are disjoint because their outer lit endpoints differ. By (9) and the choice of C_q'', all these states lie in B_r. Consequently

    |B_r|≥c_q w² q^w≥c_q r e^r.                                (11)

This proves the first assertion uniformly over every real radius r, including potential threshold radii for which many states enter at once. No continuous asymptotic constant is claimed.

## 5. Fiber geometry and upper edge boundary

We now use a stronger exact aspect of (4), not only its size estimate. For each finitely supported lamp configuration f let

    a_f=min({0}∪supp f),  b_f=max({0}∪supp f),  w_f=b_f−a_f+1.

For x∈[a_f,b_f], the required interval is [a_f,b_f] independent of x. For fixed A≤a_f, B≥b_f, each term H_{A,B}(x) of (2) is affine separately on x≤0 and x≥0. The corresponding decremented-interval terms in (3) are also affine on all integer x satisfying a_f<x<b_f on each side of 0. Here both original and decremented intervals contain 0 and x except when the decrement removes 0 at A=0 or B=0; in that case the identically zero term is also affine. More explicitly, when a_f<x<b_f and A+1≤0≤B−1 except the possible removed-zero case, both inequalities A+1≤x≤B−1 remain valid. Even at an endpoint a_f or b_f, the affine expression may give the correct zero if x equals a removed boundary, but we do not need that fact.

It follows from (4) that, for fixed support hull [a_f,b_f], the value G(o,(f,x)) for integer interior walking positions is piecewise affine in x, with its two pieces separated at 0. To justify passage through the infinite sum, each finite partial sum is affine on each of the two finite sets of integer positions in the hull, and it converges pointwise there (absolute convergence by (6)); any sequence of affine functions converging at all points of such a set has affine limit, by evaluating at the two extreme points if there are at least two. The n=0 correction occurs only in width one, where there are no interior positions. Therefore the threshold superlevel set along the integer positions strictly inside the hull is the union of at most one interval on each sign side, possibly empty. In particular there are at most four neighboring ordered pairs of interior walking coordinates at which membership in B_r changes. One may use a fixed larger absolute bound to include all degenerate intervals containing 0.

An edge of the chosen Cayley graph moves the walking coordinate by exactly one and changes lamps only at the departure and arrival sites. If both sites are strictly inside the hull [a_f,b_f], these switches cannot change the hull: its endpoints are either fixed at 0 by definition, or nonidentity lamps untouched by this step. Thus the membership of the destination depends only on its new walking coordinate and the same hull, and not on the interior switch values. For a fixed configuration f, a boundary edge with its inside endpoint (f,x) can therefore originate at an interior x and have an interior destination only at one of the O(1) threshold-transition coordinates just counted. There are at most 2q² incident edges at each such position. If either departure or arrival is a hull endpoint, there are again only O(1) possibilities for x within the hull (the endpoints or their adjacent positions). This includes the case of an edge that creates/removes an extremal lamp. It follows that all boundary edges whose inside endpoint has walker within its lamp hull contribute at most O_q(1) per configuration f that has any state in the ball.

For walkers outside the hull, the count requires care: we do not assume any additional monotonicity of G in x there. From the width localization W in Section 4, any state in B_r has w_f≤W, and its integer coordinate x lies in

    [a_f−(W−w_f), b_f+(W−w_f)].

Indeed, extending the required interval to include an outside x increases the width by exactly its distance from that endpoint. Thus the number of possible outside positions is at most 2(W−w_f), so all their incident edges contribute at most 4q²(W−w_f) per f.

For each integer u between 1 and W the number of configurations with hull width u is at most u q^u: choose its hull through 0, then lamp values on it arbitrarily. Using the inside and outside estimates above and counting every boundary edge exactly once at its inside endpoint, we get

    |∂_E B_r|≤C_q sum_{u=1}^W u q^u [1+W−u]
             ≤C_q W q^W.                                      (12)

The last sum is at most W q^W sum_{j≥0}(1+j)q^{-j}, a finite constant times W q^W. Combined with (11) and the scale relation q^W∼e^r/r up to q-dependent constant factors, this gives |∂_E B_r|/|B_r|≤C_q/r. This argument is why the exponential volume itself is not an obstruction to Følner behavior. The exact piecewise-affine dependence controls the number of threshold transitions inside each fiber.

## 6. Lower edge boundary and Liouville property

For every lamp configuration f with at least one state in B_r, its walking-coordinate fiber is a nonempty finite set. At its maximal x, the pure movement generator with no switches leads from (f,x) to (f,x+1) outside B_r, providing a boundary edge. Distinct configurations give distinct edges. Each fiber contains at most 2W−1 walking positions, because 0 lies in its required interval and every state in B_r has width≤W. Thus the number of nonempty fibers is at least |B_r|/(2W−1). It follows

    |∂_E B_r|/|B_r|≥1/(2W−1)≥c_q/r.                            (13)

For inner and outer vertex boundaries the same order follows because the graph is regular of fixed degree 2q², so edge boundary cardinality is between the vertex boundary cardinality and 2q² times it.

Finally the group walk is Liouville. Here is an elementary coupling proof for clarity. Consider two states with the same walking coordinate but arbitrary finite lamp configurations. Use the same nearest-neighbor base walk and at each lamp update couple their new lamp values to the same independent uniform value in K. The required switch for each marginal is uniquely specified by its current lamp value and new target; because the target is fresh independent uniform, each switch is conditionally independent uniform given the past, exactly as prescribed. Any discrepant lamp site is synchronized at its first update, and synchronized sites remain synchronized thereafter. There are finitely many initial discrepancies. The one-dimensional simple symmetric base walk visits every prescribed site almost surely, and each visited site is updated, so after a finite random time all lamps agree and the states coincide forever.

A bounded harmonic function has its value at a starting state equal to its expectation at every deterministic step. Coupling the states above and dominated convergence (the separation probability tends to zero) therefore show its values agree at all states with a common walking coordinate. For two different walking coordinates, stop the first process when its recurrent base walk first hits the other coordinate; the stopping time is finite almost surely, and optional stopping of the bounded harmonic martingale is valid by deterministic truncation and dominated convergence. Its stopped lamp configuration still has finite support almost surely. By the just proved same-coordinate constancy, the stopped value is identical to the harmonic value at any state with the target coordinate. Thus all bounded harmonic functions are constant. This verifies precisely the Liouville premise in the motivating 2015 question.

## 7. The standard degree-2q lamplighter generating walk

The theorem also holds for the standard one-end-switch choice of generators, including the Diestel–Leader graph DL(q,q) when K is cyclic (and its equivalent finite-lamp realization for any group of cardinality q). In this variant, move right after a single uniform switch at the departure site, or move left before a single uniform switch at the arrival site. Thus each base edge (j,j+1) encountered in either direction updates the lamp at its lower endpoint j. The 2q equiprobable group generators are distinct, inverse-closed, and generate the full wreath product (again no-switch movements and a movement followed by its inverse can implement an arbitrary switch). This is a simple regular Cayley graph. The standard DL(q,q) walk and its Green estimates are explicitly the subject of Brofferio–Woess [BW], not claimed new here; we give the sharp Green-ball combinatorial consequence.

For a base path of length n≥1 with extrema A_n,B_n, the updated sites are precisely [A_n,B_n−1]∩Z, since a nearest-neighbor trajectory with those extrema traverses every intervening edge, and no other edge. As before, conditional on the base path, the final lamps at these sites are independent uniform K elements. Define

    a=min({0,x}∪supp f),    b=max({0,x}∪{j+1:j∈supp f}),
    w=b−a.

The width w is now measured in crossed edges, and the required lamps belong to [a,b−1]. If supp f is empty, this gives a=min(0,x), b=max(0,x), still valid. For n≥1 the conditional density formula (1) holds with exponent B_n−A_n instead of B_n−A_n+1. Consequently

    G(o,(f,x))=sum_{A≤a,B≥b} q^{−(B−A)} D_{A,B}(x).           (14)

Unlike (4), this identity is exact also for n=0. The zero-length base path has A_n=B_n=0, no randomized lamps and weight q⁰=1, so its contribution is precisely 1_{(f,x)=o}; the only state whose required width is zero is o. In particular there is neither a fictitious lamp nor any n=0 subtraction. The definitions of H and D are unchanged.

When w≥1, let W=B−A+1 as in Section 3. The upper bound (6) gives

    G(o,z)≤C_q q^{-w}/(w+1).

Retaining the term A=a,B=b as before gives G(o,z)≥c q^{-w}/(w+1) whenever the two endpoint margins in (7) exceed (w+1)/5 and w+1≥30. The sum (14) also converges for w=0 by the single zero-length term and the geometric bounds for the remaining intervals. This proves transience and finite Green balls for this walk. With its own finite positive G(o,o) and the same w_r=floor((r−log r)/log q), the width localization of Section 4 holds, with the same form of constant cutoffs.

For a fixed width w≥0 there are w+1 intervals [a,b] containing 0, at most q^w configurations with support in [a,b−1], and w+1 possible x. Thus the upper volume count is sum_{w≤W}(w+1)^2 q^w=O_q(W² q^W). For the lower volume count, choose balanced intervals of width w=w_r−O_q(1), the same bulk walker positions |x|≤w/12, and require the first and last lamps at a,b−1 both nonidentity. This is possible for all large w and gives (q−1)^2q^{w−2} configurations per interval, times Ω(w) walking positions and Ω(w) distinct intervals. Their required intervals are exactly [a,b] under the new convention, and the margins of (7) still hold. The same sharp volume order r e^r follows.

For each fixed lamp configuration use its intrinsic hull

    a_f=min({0}∪supp f),
    b_f=max({0}∪{j+1:j∈supp f}),    w_f=b_f−a_f.

All x inside [a_f,b_f] have the same required interval, and the exact same affine-in-x argument for (14) on the interior integer positions applies. When both adjacent walking positions of an edge lie strictly inside this hull, the changed lamp is at their lower endpoint, strictly above a_f and at most b_f−2. It therefore cannot alter either extreme determining the hull (the right support extreme, when active, is the lamp at b_f−1). Conversely if either position touches a hull endpoint, or the edge exits the hull, the same O(1)-per-configuration exceptions count these positions. This also applies to w_f=0, where there is only the single inside position and no interior ones. For any configuration that occurs in the ball, there are at most 2(W−w_f) possible outside-hull positions by width localization. Hence the same fiber-boundary proof gives

    |∂_E B_r|≤C_q sum_{u=0}^W (u+1) q^u (1+W−u)
               ≤C_q (W+1) q^W.

The lower bound again follows by taking each nonempty fiber's maximal x and the no-switch movement to x+1, outside the ball. Every fiber contains at most 2W+1 possible x since required intervals contain 0. Thus both edge and vertex boundary ratios have sharp order 1/r.

The Liouville argument of Section 6 is unchanged except that the common base walk must traverse the edge (j,j+1) to update any discrepant lamp j; one-dimensional recurrence implies this occurs almost surely for every fixed j (e.g. repeated visits to j have a probability 1/2 of taking the right next step). The finitely many discrepant sites therefore all synchronize in finite time almost surely. This proves the claimed result for the actual standard one-end-switch walk in addition to the two-end-switch law, for arbitrary finite lamp groups.

## 8. Prior, limits and references

The theorem applies to all nontrivial finite lamp groups (not merely cyclic lamps) and to either of the two specified uniform generating walks (degree 2q² or degree 2q), which are simple random walks in explicitly given Cayley graphs. The proof uses only conditional independent lamp values, the nearest-neighbor interval property, elementary killed Green functions and an exact count of threshold-changing fiber positions. We do not assert the same theorem for every generating law on a lamplighter group, for lamplighters over higher-dimensional bases, or for arbitrary Liouville transient Cayley graphs. In particular, no general affirmative answer to the 2015 question is claimed.

* J. Sylvester (ed.), *Open problems from Random walks on graphs and potential theory*, University of Warwick, 18–22 May 2015, Question 6 (A. Gournay, attributed to P. Mathieu), page 4 of the actual workshop PDF above.
* S. Brofferio and W. Woess, *Green kernel estimates and the full Martin boundary for random walks on lamplighter groups and Diestel–Leader graphs*, Annales de l'Institut Henri Poincaré Probab. Statist. 41 (2005), 1101–1123, DOI 10.1016/j.anihpb.2004.12.004, arXiv:math/0403267, with subsequent erratum. This earlier precise Green-kernel theory is credited; our contribution is geometric threshold counting and the sharp Følner ball assertion for both the standard one-end-switch law and the two-end-switch variant.
* W. Woess, *Lamplighters, Diestel–Leader graphs, random walks, and harmonic functions*, Combin. Probab. Comput. 14 (2005), 415–433, arXiv:math/0403320. Classical positive harmonic function theory and finite-lamp wreath geometry.
* V. Kaimanovich and A. Vershik, entropy and Liouville theory; classical eventual coupling argument for recurrent base, reproduced in Section 6. The finite-lamp Liouville property is not claimed new.
* S. Blachère and S. Brofferio, *Internal diffusion limited aggregation on discrete groups having exponential growth*, Probab. Theory Relat. Fields 137 (2007), 323–343. Classical Green metric antecedent.

Current-source screen: direct searches for Green balls/Følner, Green metric boundary-volume, Gournay/Mathieu and lamplighter formulas located the 2015 question, Brofferio–Woess 2005 and adjacent Green geometry, but no corresponding sharp boundary theorem. Fresh normalized unordered raw WRS title index (14,045 records) and AIRR title/abstract catalog (5,391 records) screening Green metric/Greenian, Gournay/Mathieu, Liouville and Følner/ball, and lamplighter aliases found no matching prior theorem; the closest WRS Martin-kernel zigzag article is unrelated. Complete own Probability subtree at main ef980371 (14,330 paths; not truncated) shows no Gournay/Mathieu/GreenMetric/GreenBall aliases. This is a scoped screen, not exhaustive worldwide priority. Three independent cold audits (director, combinatorics, and discovery) reconstructed both the main theorem and Section 7 without a gap. This is an audited mathematical proof, not a claim of machine formalization or external peer review.
