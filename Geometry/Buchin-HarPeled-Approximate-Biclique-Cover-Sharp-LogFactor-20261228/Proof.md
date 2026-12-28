# Sharp logarithmic ε factor in approximate biclique covers: square-grid lower bound

Candidate for two independent audits. Direct source: Kevin Buchin, Jacobus Conradi, Sariel Har-Peled, Antonia Kalb, Abhiruk Lahiri, Lukas Plätz, Carolin Rehs, Sampson Wong, On Small Pair Decompositions for Point Sets, ESA 2026, DOI10.4230/LIPIcs.ESA.2026.102. Final primary HTML https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.102/LIPIcs.ESA.2026.102.html, §3 Definition12 and Theorem14 (general metrics), Theorem20 (Euclidean), §7 explicit tightness question for both. Full arXiv2601.22728v1 https://arxiv.org/html/2601.22728v1 §8 explicitly asks tightness of Theorems3.3 and3.14. The ordinary Euclidean upper bound is entirely their prior, as is the introduction of ABCs. Final abstract has a different d-factor than detailed Theorem20, which states O(d³ n/ε log(d/ε)); we settle fixed-dimensional ε dependence only, not dimension dependence.

Definition: a pair decomposition/ABC covers all unordered distinct pairs of P by complete bipartite sets X×Y with disjoint nonempty sides. Source Definition6 stability is (dmax−dmin)/(2 dmin)≤ε; hence every edge length of such a biclique lies between r=dmin and R≤(1+2ε)r. The stronger convention dmax≤(1+ε)dmin is also covered by our lower bound. We do not assume small diameter of either side and allow edges covered repeatedly. An SSPD in source also is an ABC in the relevant comparison when requiring both; our lower applies to all ABCs, hence to the stronger class satisfying both, not to arbitrary SSPDs without ABC stability.

## Theorem and scope

There are universal positive constants c,C,ε₀ such that for every 0<ε≤ε₀ and every integer n≥C ε^{-2}, there exists an n-point set in R² for which every 1/ε-ABC has at least

    c (n/ε) log(1/ε)

bicliques. In fact the integer square grid already suffices for n a square. The construction embeds isometrically in any fixed dimension d≥2. Combined with the source Euclidean upper Theorem20, this proves the worst-case order is Θ_d((n/ε) log(1/ε)) in the large-n regime n≥C ε^{-2}, and in particular the logarithmic ε factor cannot be removed even in the plane. The source upper in fixed d and the present lower also settle the joint worst-case dependence for arbitrary metric spaces along polynomially small ε=n^{-a}, any fixed 0<a<1/2, since then log(1/ε)=a log n. No assertion that the general-metric log n factor is needed for fixed ε; that remains open here. No all-joint n below C ε^{-2} or dimension dependence claimed.

The proof combines an exact geometric capacity estimate for an arbitrary stable biclique on the integer lattice, classical Gauss circle discrepancy, and a dyadic-scale edge counting argument. No numerical optimization or heuristic is used.

## 1. Two annulus packing estimates (classical number-theoretic prior)

We use the classical Gauss circle estimate

    # (Z²∩ closed disk of radius t centered at 0) = πt² + O(t^{2/3}), t≥1.

The exponent 2/3 is the classical Voronoi–Sierpiński–van der Corput result, not new and much weaker than the best known bound. For a direct modern source explicitly recalling this bound and its attribution see Gauss circle problem and distribution of lattice points near circles, J. Lond. Math. Soc. DOI10.1112/jlms.12977, https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12977; also the AMS feature https://mathvoices.ams.org/featurecolumn/2026/07/01/another-look-at-circles-and-squares/ (its variable is squared radius, hence exponent 1/3). Only the standard 2/3 bound is needed. Translation by a lattice point leaves it unchanged.

For ε≤1/100 and radius r satisfying

    ε^{-3/4} ≤ r ≤ ε^{-1},                                         (1)

the number of lattice points in any closed annulus centered at a lattice point with inner radius r and outer radius R≤(1+2ε)r is

    O(ε r² + r^{2/3}) = O(ε r²),                                 (2)

because R²−r²≤5εr² and r^{2/3}≤εr² is equivalent to r≥ε^{-3/4}. Closed inner boundary is legitimate by taking the disk counting estimate at radii increasing to r from below (all radii comparable); this includes the points exactly at r. Constants absolute.

A separate elementary estimate, using no number theory: any 1-separated point set Z (e.g. a lattice subset after a rotation) in an annulus with radii r,R≤(1+2ε)r, r≤ε^{-1}, and with diameter s≤2R, has

    |Z|≤C(s+1).                                                  (3)

Indeed radial projection onto the radius-r circle moves each point at most R−r≤2. If s≤r/2, fixing one point z₀ gives angular directions within an arc of length O(s/r) (normalized directions differ by at most 2|z−z₀|/r; angular distance bounded by π/2 times chord of unit vectors). Hence the projected arc has length O(s). If s>r/2, the entire circle has length 2πr=O(s). Either way the original points lie in the fixed-width neighborhood of an arc of length O(s), coverable by O(s+1) disks of fixed radius, each containing O(1) 1-separated points by disjoint radius-1/3 disks and planar area. Empty sets irrelevant. In particular any such full annulus contains O(r+1) 1-separated points bounded regardless of lattice arithmetic, and (2) is the sharper full-annulus bound for the actual lattice centers in range (1).

## 2. Stable biclique capacity

Lemma. Let X,Y be disjoint nonempty finite subsets of Z² and all cross distances lie in [r,(1+2ε)r], where (1) holds and ε small as above. Then

    |X| |Y| ≤ C ε r².                                            (4)

There is no assumption on their internal diameters or connectedness.

Proof. Write R=(1+2ε)r. If one side singleton, the other is in the annulus centered at its lattice point and (2) immediately proves (4). Thus suppose both have at least two points. Their diameters are at least one. Let s be the smaller diameter, swap sides so s=diam X.

We first prove s≤1.8r. If diam X>1.8r and diam Y>1.8r, choose diameter endpoints x₁,x₂ of X at separation >1.8r. Every y∈Y is within R of each. Parallelogram identity gives, for midpoint m,

    ||y−m||² + ||x₁−x₂||²/4
        = (||y−x₁||²+||y−x₂||²)/2 ≤ R².

Thus diam Y ≤ 2sqrt(R²−(1.8r)²/4) < 1.8r for ε≤1/100 (R≤1.02r and 2sqrt(1.02²−0.9²)<1). Contradiction. Hence s≤1.8r.

For any y₀∈Y, X lies in a thickness ≤2 annulus centered at y₀ with diameter s, so |X|≤C(s+1)≤2Cs by (3). Likewise crude |Y|≤Cr from its containment in an annulus centered at one x. The sharper bound |X|≤C εr² also holds by (2) because y₀ is an original lattice point.

Rigidly move coordinates for the geometric estimate so the diameter endpoints of X are (−s/2,0),(s/2,0). Rotation/translation need not preserve the lattice for this part; the point set remains 1-separated. Write y=(z,w)∈Y. Its two squared distances to these endpoints differ by 2sz and each lies in [r²,R²], so

    |z|≤(R²−r²)/(2s)≤3 εr²/s =: W.                             (5)

Case I. W≥r/20. Then s≤60 εr, and using the crude packing estimates and s≥1,

    |X| |Y| ≤ C s r ≤ 60C εr².

Case II. W<r/20. Since s≤1.8r, every z under consideration has |z+s/2|≤0.95r. The annulus centered at (−s/2,0) therefore gives

    r²−(z+s/2)² ≤ w² ≤ R²−(z+s/2)²,

where the lower square-root value is ≥sqrt(1−0.95²)r>0.31r. Hence, for either sign of w, the distance in w from the graph

    w=±sqrt(r²−(z+s/2)²)

is ≤ (R²−r²)/(0.31r) ≤ C εr ≤ C. Throughout z∈[−W,W], the slope of either graph is absolutely bounded by 0.95/sqrt(1−0.95²)<4. Thus its arc length is O(W), and Y lies within a fixed-width neighborhood of two such arcs. The same 1-separated packing gives

    |Y|≤C(W+1).

If W≥1, combine this with |X|≤Cs and (5) to get |X||Y|≤CsW≤C εr². If W<1, then |Y|≤C and use the sharper |X|≤C εr² from (2) in the original lattice coordinates. This proves (4).

The use of the smaller diameter prevents a near-tangent annulus intersection from having a long cap that would spoil the capacity estimate; the Gauss annulus count is essential only for singleton/constant-size opposite side and the W<1 case. No bound on internal spans better than the actual cross-distance geometry is assumed.

## 3. Multiscale pair count and lower bound

Let P_N={1,...,N}²⊂Z², with n=N² and N≥10 ε^{-1}. For radii b between 10 and N/10, the number of unordered grid pairs of distance in [b,2b] is ≥c₀ n b² with absolute c₀>0. To see this explicitly choose at least a constant fraction of grid vertices p whose two coordinates lie between 1+2b and N−2b. For each such p use positive first-coordinate displacements (i,j) with b≤i≤1.25b, 0≤j≤0.5b, integer; there are ≥c b² choices for b≥10. Their endpoints are within P_N, their length lies in [b,sqrt(1.25²+0.5²)b]⊂[b,2b], and unordered pairs are counted once by requiring positive first displacement.

Choose a separated sequence of scales

    b_j = 2 ε^{-3/4} · 4^j,   j=0,...,J−1,
    b_j ≤ (1/2) ε^{-1}.

For all sufficiently small ε, J≥c₁ log(1/ε) since the scale range ratio is (1/4)ε^{-1/4}. Increase absolute ε₀ restriction if needed so b_j≥10 and bands nonempty. Each selected band lies in [10,N/10] by N≥10 ε^{-1} (indeed 2b_j≤ε^{-1}≤N/10).

Any ε-stable ABC biclique covering an edge in band [b_j,2b_j] has minimum edge length r between b_j/(1+2ε) and 2b_j. Thus r satisfies (1), since b_j≥2 ε^{-3/4} and 2b_j≤ε^{-1}. Its total number of cross edges is bounded by (4),

    |X||Y|≤C ε r²≤4C ε b_j².

To cover at least c₀ n b_j² grid pairs in that band, any decomposition must use at least c₂ n/ε bicliques meeting it; overlap cannot help this capacity count. A single biclique cannot meet two selected bands because the next starts at 4 b_j and the previous ends at 2 b_j, giving a length ratio ≥2 >1+2ε. Therefore the sets of bicliques counted for the distinct bands are disjoint. Sum over J bands:

    #ABC ≥ c₂ (n/ε) J ≥ c (n/ε) log(1/ε).

This is the desired lower bound on n=N². For arbitrary integer n≥C ε^{-2}, take N=floor sqrt n large enough (adjust C), and add n−N² distinct arbitrary points in the plane. Restrict any resulting ABC to the grid by intersecting each side and discarding empty pairs; its stability remains no worse and it covers all grid pairs. Hence the same lower bound with N²≥n/4 holds. For every fixed d≥2, embed the grid in the initial coordinate plane; distances identical, so lower persists. Source Theorem20 provides upper O_d((n/ε) log(1/ε)), giving the matching worst-case fixed-dimensional order in the specified large-n regime.

## 4. Scope, priorities, and next steps

This resolves necessity of the log(1/ε) factor asked in the source's Euclidean ABC bound, even on a uniform planar grid. Because ε=n^{-a} (fixed 0<a<1/2) satisfies the regime and log(1/ε)=a log n, the general-metric O((n/ε) log n) upper is also sharp as a joint bound along those sequences. It does NOT establish sharpness in general metrics when ε is fixed or all relations between n and ε, and it does not settle dependence on d. For d=1 existing ordinary WSPD size O(n/ε) gives a better upper; simple evenly spaced line points show order Ω(min(n²,n/ε)) by integer distance bands of length <1 and fixed-distance biclique capacity at most two, but no new 1D theorem claimed here. The planar lower is for ABC stability, independent of the extra SSPD property, so it applies to the joint ABC/SSPD constructions that source gives. No statement about arbitrary SSPD without ABC stability.

Conventional direct source/title/ABC lower-bound and internal repo exact-source searches found original source, no exact matching lower theorem. Direct WRS/Diderot gate requested. Classical Gauss circle estimate is expressly prior; only the two-annulus capacity and scale sum provide the proposed distinct contribution. Independent audits should focus especially on using the smaller diameter (s≤1.8r), closed annuli with actual lattice centers despite geometric rotation, the W≥r/20 vs W<r/20 distinction, finite band disjointness and the n≥C ε^-2 regime. No publication or first priority claim until verification.