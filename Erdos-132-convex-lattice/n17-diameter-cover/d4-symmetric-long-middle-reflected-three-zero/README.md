# No contactless reflected full-palette crossing in the long-middle chamber

**Theorem.** A seventeen-point planar set with at most eight distances cannot have a degree-four diameter center whose short-arc gaps are (a,b,a), 0<a<b and δ=2a+b<π/3, and a **reflected contactless true crossing** revealing all three novel lengths in its two anchor lists. The reflected double-contact full-palette row is covered by the [companion theorem](../d4-symmetric-long-middle-reflected-three-double/README.md), which uses diameter vertex cover at least four. Thus with that cover condition, no reflected full-palette crossing occurs in this long-middle chamber. This does not exclude nonreflected full-palette crossings in other incidence regimes.

## 1. Exact phase and support cover

Regenerate the exact long-middle affine ledger of batch 619 with three novel tags, and keep rows where both endpoints reveal all three tags. A reflected crossing automatically has identical near-to-far lists, so in this full-palette case it is in that filter. The earlier shared-span proof also shows these are all reflected. The exact ledger yields eleven rows: ten zero-contact and one double-contact. Number them 0–10 in that order. Rows 4=(N1,a,N2,N3) and 8=(N1,N2,a+b,N3) are geometrically impossible: with midpoint coordinates A0=(C,−T), P=(h,−1/2), h<C, T<1/2, every later A_j satisfies (P−A0)·(A0−A_j)>0, hence PA_j>A0A_j. Those two rows require equality at A1 or A2. The double-contact row 10 is excluded in the companion.

Put γ=δ/2, β=b/2, C=cos γ, T=sin γ, c=cos β, s=sin β, and take the four anchors at (C,−T),(c,−s),(c,s),(C,T); O=(0,0), P=(h,−1/2), Q=(h,1/2). The physical h satisfies 0<h<C; positivity follows from the lens of the extreme rays, and h>=C together with P exterior below the first ray would force |OP|>1. Each contactless list has precisely one known old incidence, to an anchor (X,Y) with X>=C. Its square S determines
    h=X−sqrt(S−(1/2+Y)²).
The minus branch is forced by h<C<=X. Then evaluate all anchor incidences and the eight measured squares; the three novel values come from their respective slots. Require strict list order, the necessary old order, and ρ=h²+1/4 less than one and equal to a measured **nonunit** square. The unit tag cannot be a radial match because all four unit neighbors of O are already in the star.

Use u=tan(δ/4), v=tan(b/4), with rational sine and cosine formulas. The inequalities are 0<v<u<.27 and 3v−v³>u(1−3v²) (the last is 3β>γ). Also u>1/12: any known old incidence from each endpoint gives 1=PQ<=PA_i+A_iA_j+QA_j<3δ. The initial closed rectangle [1/12,.27]×[0,.27] contains the entire phase domain; reject only certified necessary violations. Each phase split retains both sides of the common boundary.

## 2. Exact extension count from two measured radii

The whole global palette is already known at each candidate phase. For any additional point (x,y), let its squares to P,Q be r_P,r_Q, each one of the eight measured values. Then
    y=(r_P−r_Q)/2,   x=h ± sqrt(r_P−(y+1/2)²).
Consequently there are at most 2·8² reconstruction rules, without any unmeasured-radius variable. A new point lies in −1/2<y<1/2; equality would force P or Q by the opposite diameter disk. Each rule is enclosed outward from a rational phase box, retaining both branches and any tangent branch. Check its squared incidence to O and all four anchors against the eight measured values, and reject any rule lying at squared distance less than the smallest measured square from any reference vertex. This also rejects exact reference aliases. Remaining rule boxes may be grouped into rectangles of squared diameter smaller than the certified minimum measured square. Each such envelope can contain at most one extra point, irrespective of whether multiple rules coincide. Nine envelopes hence give at most sixteen total points. No graph or novel parameters are needed for this sieve. A cell too broad for a proven count is subdivided, not discarded.

## 3. Size gates for coalescing palettes

The loop can also certify a uniform size cap without reconstructing all extensions. In the following, any short length is less than half the least long length. Thus equality and short adjacency form equivalence classes, by the triangle inequality. Distinct classes have long distances between any of their members. For long squared lengths above .51, at most three classes are possible: four planar points have an angle of at least 90 degrees, which would force their diameter to exceed one.

* **Saturated row 0.** When just the two squares S_a,N1² are short (<.01) and all remaining squares exceed .51, there are at most three classes. Each is a two-distance planar set of at most five points, by the exact planar two-distance certificate in the previous [same-anchor packet](../diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries). Thus at most fifteen points.
* **Virtual pentagon.** Only S_a is short (<.01) and all the other squares lie in [.372,.392] or [.990,1.010]. There are at most five classes by the exact two-band doubled-Gram check (25 local quadruple assignments, prefix counts 4,7,9,0 at orders 3,4,5,6). Each short class is equilateral, size at most three.
* **Aperture cap in row 5.** Only N1 is short (<.01 squared); the long bands are [.11961,.12161], [.46691,.46891], [.999,1.001]. The exact three-band Gram check reports 121 quadruple assignments, prefix counts 10,35,30,0. Again there are at most five equilateral classes and fifteen points total.
* **Virtual heptagon.** Only S_a is short (<10^-4 squared), S_b,S_(a+b),S_δ,N1² lie in [.193,.203], N2²,N3² lie in [.638,.648], and the third long band [.995,1.005] contains only the measured unit. A high-band link between class representatives makes every cross distance between those classes unit: changing both endpoints costs at most 2ell_a<.02, less than all interband gaps in lengths. A class incident to a unit-band link has size at most two, since a point equidistant at unit from three vertices of a tiny equilateral triangle would have to be its circumcenter at much smaller radius. Also two such adjacent classes cannot both have two points: two common intersections of unit circles centered at a short pair are separated by 2sqrt(1−S_a/4)>1. Hence the doubled classes form an independent set of the graph of high-band links. If a representative graph has n vertices, z isolated in its high-link graph, and independence number α among the nonisolated vertices, the total size is at most n+2z+α. The exact directed graph check gives 165 local quadruple assignments, prefix counts 10,37,72,96,96,0 at orders 3–8, and maximum augmented cap 15. Smaller graphs of orders one or two trivially give at most six. Therefore this guard, too, allows at most fifteen points.

All local graph checks use the interval determinant of the doubled Gram matrix described in the prior boundary packets. For six or eight ordered representatives the extension enumerates every possible label on edges incident to the new vertex and checks every newly completed quadruple. The first triangular labels can be sorted because its vertex permutations realize all edge permutations. These are tests of interval labels, not assertions that any retained graph is realized.

## 4. Saturated row 9: scaled short-class proof

Here the contactless list is (N1,N2,δ,N3). The cap requires T>.49 and a<.03 (checked by tan(a/2)<.015), the three squares S_a,N1²,N2² short (<.01), and all the others, including ρ, above .51. The possibilities for ρ are accordingly S_b,S_(a+b),D=S_δ, or N3². The code proves at most five points in every short class over the entire cap, including arbitrary approach to saturation.

Write η=1/2−T∈(0,.01), w=C−h, x=ell_a, L=x/η and λ=w/η. Since PA3<1, w²<2η−η², and h>.724. With q=γ−a/2 define
    K_f=cos q+2h sin q,    K=cos q−2h sin q.
The complementary identities give
    N1²=w²+η²,    N3²=N1²+2T,
    N3²−D=x K_f=η[2+η(λ²−3)],
    N2²−N1²=x K.
In the cap K_f>1.55 because cos q>.866, sin q>.475, h>.724. Therefore x<(4/1.55)η<2.7η by N3²<1, and a<2x<5.2η. Also
    D−ρ=(2C−w)w−5η+5η².
As ρ>=S_b, this is at most D−S_b<=4a<20.8η; since 2C−w>1.59, it follows that λ<17. These bounds justify the initial exact normalized boxes L∈[0,2.7], λ∈[0,17], with no division by a tiny geometric length in the computation.

Recover an updated L from (2+η(λ²−3))/K_f, using sin(a/2)=η L/2 and the positive cosine. The four possible radius equalities give corresponding exact normalized updates
    2C λ = 3−2η                                      if ρ=N3²,
          = 5+η(λ²−5)                                if ρ=D,
          = 5+η(λ²−5)+2L sin(δ−a/2)                  if ρ=S_(a+b),
          = 5+η(λ²−5)+4L cos(a/2) sin(δ−a)           if ρ=S_b.
These follow by subtraction of the squared-chord identities (and the first by subtracting N3²). Eight outward replacement iterations, each an inclusion, give exact intervals in each positive branch; the endpoint η=0 is permitted in the normalized bounds. Finally
    N1²/x² = (λ²+1)/L²,
    N2²/x² = N1²/x² + [ (2C+2λ T) cos(a/2) + (T+2h C)L/2 ]/L.
The finite verifier subdivides the **entire** normalized interval [0,.01], testing each of the four enclosing squared palettes (1,N1²/x²,N2²/x²) by the six-point doubled-Gram check. All 127 directed eta cells close at maximum depth six. Thus each short class has at most five points; the long squared lower bound .51 gives at most three classes and at most fifteen points.

## 5. Replay and conclusion

Run the standalone Node verifier with no arguments. It regenerates the exact profile cohort, removes rows 4 and 8 analytically as stated, and tests the remaining eight zero-contact profiles with the above integer-directed bounds. The aperture, ratio and Gram certificates are computed by the same script. Every subdivision is a union of closed children, and an unresolved depth or work limit throws. Neither a numerical solution of the phases nor an ambient point-set search enters the proof. This closes the contactless reflected case only; the separate companion closes double contact.
