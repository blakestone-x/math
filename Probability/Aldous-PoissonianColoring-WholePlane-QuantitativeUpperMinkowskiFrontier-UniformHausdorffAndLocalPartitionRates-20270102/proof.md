# Quantitative frontier and partition convergence in whole-plane Poissonian coloring

2 January 2027. Companion to the 26 December whole-space localization and frontier-transfer results; candidate for independent mathematical reconstruction.

## Abstract and exact novelty scope

For the full-plane Poissonian nearest-older-point coloring of Aldous, with all points present at a positive cutoff receiving different colors, we obtain a deterministic upper box-dimension bound strictly below two for the frontier on every compact window. We also bound the expected local area of the frontier's radius-r neighborhood and of the mismatch between the finite-time Voronoi coloring and the limit coloring, with a positive power saving up to logarithms. The maximal Hausdorff error of the descendant point sets and Voronoi cells, simultaneously over all colors meeting a given compact window, is almost surely O(t^{3/2} exp(-t/2)) at logarithmic time t. The argument combines a spatially uniform ancestor path-length bound from the earlier companion with the quantitative two-point ancestor-coalescence estimate of Aldous, and counts genuinely mixed-color close pairs. The original conjecture of null topological boundaries, seed interiors and qualitative Hausdorff convergence has already been established in our earlier companion by a prior-derived local annular argument; none of that is claimed new here. Basdevant–Blanc–Curien–Singh (2023) prove the strict Hausdorff dimension bounds for the finite cube with two planted colors and credit Preater (2009) for the earlier null-frontier result. This extension concerns the different, countably seeded, whole-plane model and stronger upper Minkowski and convergence-rate statements.

## 1. Model, definitions, and exact statement

Let Xi be the homogeneous Poisson point process on R² × (0,∞) with intensity dx ds, with parent of each point the spatially nearest older point. In Aldous's logarithmic time t=log s, the intensity is exp(t) dx dt. We use this logarithmic time convention below, except when writing a positive physical cutoff a. At cutoff a>0, every point born at s≤a is a seed with its own label. Each later point has the color of its first ancestor born by a. The process and all its ancestral paths are simultaneously well defined by [L], with no finite box truncation.

For a seed p at cutoff a, let C_{a,p} be the closure of all its descendant spatial positions (including the seed). Write S_{a,p}(s) for the finite set of those positions born by physical time s≥a. Write V_{a,p}(s) for the union of the closed Voronoi regions of those same points among all spatial points of Xi born by s. The generating PPP is locally finite at each finite s. By [L,T] the C_{a,p} are compact, locally finite as a family, cover the plane and are the closures of their disjoint monochromatic interiors. Every birth is in the interior of its own color. Let

    F_a = R² \ ∪_p int(C_{a,p})

be the closed frontier. In this locally finite covering every point outside F_a has a uniquely determined color. Furthermore

    F_a = ∪_{p≠q} (C_{a,p} ∩ C_{a,q}).                 (1)

Indeed a point belonging to exactly one closed set has an open neighborhood avoiding all others by local finiteness, hence lies in that set's interior. A point in two closed sets cannot lie in a monochromatic interior, because each is the closure of its monochromatic interior. Thus the two formulations agree. Use an arbitrary measurable deterministic tie ordering on the countable seed set to assign a color on F_a and on the Voronoi edges at finite time. Such tie sets have area zero, by [T] and ordinary PPP diffuseness, so the following area statements are independent of the choice.

Write B_R for the centered plane disk of radius R. Let N_r(E) denote the least number of radius-r disks covering a bounded set E. Define local color mismatch

    D_{a,s}(R) = area{x∈B_R: the finite-time Voronoi color
                               differs from its limiting color}.

Theorem. There is a deterministic constant 0<rho<1/4, depending only on the constants in Aldous's two-point ancestor estimate, such that the following hold.

(a) Almost surely simultaneously for every a>0 and R<∞,

    upper dim_B(F_a ∩ B_R) ≤ 2−2rho.                  (2)

In particular each closed color boundary satisfies the same local upper box bound. For every fixed a,R and sufficiently small r,

    E area{x∈B_R:dist(x,F_a)≤r}
        ≤ C_{a,R} r^{2rho} (1+log(1/r))^6.           (3)

The identical power and logarithmic bound, with rate parameter r_s=(1+log s)^{3/2}/sqrt(s), gives

    E D_{a,s}(R) ≤ C_{a,R} r_s^{2rho}
                                   (1+log(1/r_s))^6           (4)

for all sufficiently large s. In particular for every eta<rho, for fixed a,R almost surely D_{a,s}(R)=O_omega(s^{-eta}) as s→∞ through all real times. The same almost-sure statement holds for the frontier tube with O_omega(r^{2eta}) and all sufficiently small r.

(b) Almost surely, for every a>0 and R<∞, simultaneously over all colors p for which C_{a,p} meets B_R,

    sup_p max{d_H(S_{a,p}(s),C_{a,p}),
              d_H(V_{a,p}(s),C_{a,p})}
               = O_omega((1+log s)^{3/2}/sqrt(s))      (5)

as s→∞ through real times. There are finitely many such p on each sample, by [L]. The estimate concerns their entire compact closed sets, not merely truncated sets in the observation disk (which could have boundary clipping problems).

The upper exponent in (2) is not claimed sharp or numerically evaluated. We do not claim lower dimension >1 for this full-plane frontier, exact dimension, frontier connectedness, or a uniform bound over all colors in the entire unbounded plane.

## 2. The two precise imported estimates

[L, Theorem (1)] proves that if L_a(R,z) is the supremum of the total length of the parental path down to cutoff a, over all births in B_R(z) (including births at arbitrarily large times), then for a=1, all R≥1 and u≥R,

    P(L_1(R,0)>u) ≤ C (1+R+u)^2 exp(−c u^{2/3}).

It also proves the exact scaling relation

    L_a(R,z)  has the law  a^{-1/2} L_1(sqrt(a) R,0).       (6)

This is a uniform path-length statement about all future births, not only a typical point's current displacement. For use at small observation radii we will set sqrt(a) R=1, so the condition u≥R of the parent never causes a mismatch. The proof in [L] uses only homogeneous PPP and its factorial tuple counts; no cutoff-dependent unknown configuration is conditioned on.

The estimate of Aldous [A, arXiv version Corollary 23, rephrasing Proposition 13] states that for logarithmic times

    s0≤bar_s≤s1≤s2

the probability that two Palm particles present at times s1,s2 at fixed distinct positions x,y have different ancestors at time s0 is at most

    K exp(−rho_A (bar_s−s0))
      whenever ||x−y||≤sqrt(2) exp(−bar_s/2).         (7)

This is the estimate for particles conditioned to be in the PPP's spatial process at the designated times, with their original birth marks distributed by the original intensity over the preceding times; it is precisely the two-point Palm probability in the spatial marked point process. See the definition in the source immediately before the corollary. We use s1=s2=t, s0=0. The Campbell factorial formula for the marked process at time t thus integrates this same probability against exp(2t) dx dy. No conditioning on a randomly selected late nearest point, on survival, or on the uniform-localization event will be used. Replace rho_A by a smaller rho in (0,min{rho_A,1/4}) once and for all; (7) remains valid with the same K since bar_s−s0≥0. The exponent loss permits harmless positivity of the covering exponent.

The source [A] works in the plane, which is why statements (2)–(4) are planar even though the uniform localization method of [L] extends to all fixed dimensions. Theorem (5) independently extends to dimension d with rate O_omega((1+log s)^{1+1/d}s^{-1/d}) by the parent d-dimensional localization estimate and the same net argument; this dimensional extension is noted in §6.

## 3. Uniform small-scale localization and coverage on a fixed window

For integer logarithmic t≥2 define

    ell_t=A t^{3/2} exp(−t/2),

where A is a fixed sufficiently large constant chosen below. We can and do take it large enough for all the tail bounds, independent of R, and consider only large t so ell_t<1/10. Cover B_{R+4} by ≤C_R exp(t) disks of radius exp(−t/2), for example by a sufficiently fine deterministic square grid. For any one disk, the scaled inequality (6) with physical cutoff a=exp(t) gives

    P(L_{exp(t)}(exp(−t/2),z)>ell_t)
       ≤ C(2+A t^{3/2})² exp(−c A^{2/3} t).

A union bound over the disks shows that, with probability at least 1−C_R exp(−m t) for any prescribed m>0 after choosing A large enough, every point born at any time with spatial position in B_{R+4} has its time-t ancestor at path length at most ell_t (a point already present at time t is its own time-t ancestor). This statement is simultaneous over all future births in that deterministic region. It includes all intermediate points of the ancestor path, by the total length bound, but only the endpoint will be needed below.

Also, a deterministic grid covering B_{R+4} with sites at distance at most ell_t/4 from every point has O_R(1+ell_t^{-2}) sites. If every site disk of radius ell_t/4 contains at least one point present at time t, then every spatial location in B_{R+4} is within ell_t/2 of a time-t point. Each empty disk has probability

    exp(−exp(t) pi ell_t²/16)=exp(−pi A² t³/16).

Thus the failure probability of coverage is superexponentially small in t after the grid count. Let Good_t be the intersection of both localization and coverage events. Take m≥4. We have

    P(Good_t^c) ≤ C_R exp(−m t).                      (8)

By Borel–Cantelli, for each integer R these events hold at every sufficiently large integer t almost surely, simultaneously over R by countable intersection. The ancestor length bound is decreasing with increasing cutoff and coverage improves as more points appear. Hence both conclusions hold with ell_floor(t) for every real t≥2 when Good_floor(t) holds, and this is ≤C ell_t. The spatial regions in this argument are deterministic; later a compact random set will be contained in one of them by countable exhaustion, not by using (8) conditionally on a future configuration.

## 4. Counting mixed pairs and the local frontier

First use cutoff a=1 (logarithmic time zero). Fix integer R≥1. Let H_t be the number of unordered distinct pairs of time-t points in B_{R+3} at distance ≤8 ell_t whose cutoff-1 colors differ. The factorial moment identity and (7) give

    E H_t ≤ C_R exp(2t) ell_t² exp(−rho bar_s_t),

where bar_s_t=t−3log t−C_A, with C_A chosen sufficiently large that 8ell_t≤sqrt(2)exp(−bar_s_t/2). This lies in [0,t] for sufficiently large t. In particular

    E H_t ≤ C_R t^{3+3rho} exp((1−rho)t).             (9)

The integrations count all possible pairs in the fixed region and distance cutoff, not pairs conditional on Good_t. All constants involving A can be absorbed.

Partition the plane into half-open grid squares of side ell_t. Call a square marked if its distance to either member of some counted mixed pair is ≤4ell_t. A single pair marks at most an absolute constant number of grid squares (area or coordinate count of two bounded-radius neighborhoods). On Good_t, if x∈F_1∩B_{R+1}, by (1) there are distinct colors p,q with x∈C_{1,p}∩C_{1,q}. Choose for each a descendant position arbitrarily close to x (say at distance <ell_t/10). They lie in B_{R+2}. If born after time t, replace them by their time-t ancestors; otherwise retain them. By Good_t each replacement is within ell_t of its original position, and each retains its cutoff-1 color because the time-t ancestor lies on the same lineage before the time-zero cutoff. Hence the two resulting time-t points are distinct, of different colors, in B_{R+3}, at distance <3ell_t from each other, and within 2ell_t of x. They are a counted pair. Thus every point of the frontier in B_{R+1}, and every point of B_R within ell_t of it, lies in a marked square (taking the harmless additional square diameter into account, or equivalently measuring distance from the square itself). If the frontier is empty in that enlarged region the assertion is immediate.

It follows on Good_t that

    N_{ell_t}(F_1∩B_R) ≤ C H_t,
    area{x∈B_R:dist(x,F_1)≤ell_t} ≤ C ell_t² H_t.

The first bound uses one radius-ell_t disk per marked square, since a square's circumradius is ell_t/sqrt(2). For the second, when dist≤ell_t, a closest frontier point exists if frontier is nonempty and lies in B_{R+1}; closedness handles the equality. On Good_t^c the local area is at most pi R². Therefore (8),(9) yield

    E area{x∈B_R:dist(x,F_1)≤ell_t}
      ≤ C_R t^{6+3rho} exp(−rho t)+ C_R exp(−m t)
      ≤ C_R ell_t^{2rho} t^6.                       (10)

In the last step ell_t^{2rho}=A^{2rho} t^{3rho}exp(−rho t); the fast error is negligible. Consecutive ell_t have ratio tending to exp(−1/2), positive and strictly less than one. For any sufficiently small r choose consecutive integer t with ell_{t+1}≤r≤ell_t, then ell_t≤C r, t≤C(1+log(1/r)), and the tube is monotone in radius. This gives (3) for a=1 at every small r.

For any eta<rho choose eta' strictly between eta and rho. Markov and (9) show that P(H_t>exp((1−eta')t)) is summable, because it is bounded by C_R t^{3+3rho} exp(−(rho−eta')t). Together with (8), eventually almost surely

    N_{ell_t}(F_1∩B_R) ≤ C exp((1−eta')t),
    area{x∈B_R:dist(x,F_1)≤ell_t}
           ≤ C t^3 exp(−eta't).

Absorb the polynomial factors and interpolate successive scales to obtain, for all sufficiently small r,

    N_r(F_1∩B_R) = O_omega(r^{-2+2eta}),
    area{x∈B_R:dist(x,F_1)≤r} = O_omega(r^{2eta}).   (11)

The covering bound for non-mesh radii uses the smaller radius ell_{t+1}≤r, with ell_{t+1}≥c r, so it is valid for N_r. Let eta increase to rho through a countable sequence and use countable exhaustion in R. By the definition of upper box dimension we obtain (2) at cutoff 1, not merely a Hausdorff cover over a subsequence of arbitrary scales.

## 5. The whole local Voronoi partition converges at a quantitative rate

Fix the same cutoff 1. On Good_t and for any real u≥t, every spatial x∈B_R has a nearest point present at logarithmic time u at distance ≤ell_t by time-t coverage. If that nearest point was born after time t, its time-t ancestor is within ell_t by localization (its position lies in B_{R+1}); otherwise use the point itself. Thus the finite-time Voronoi color at time u is the color of a time-t point within 2ell_t of x, even if the indicated nearest point varies with u. Independently, by (1) and the covering property of the limits, the limiting representative color at x corresponds to a closed descendant set containing x. That set has descendant positions arbitrarily close to x; replacing one of them by its time-t ancestor as in §4 gives another time-t point within 2ell_t of x with the limit color.

If these two colors disagree, the two time-t points are distinct and form a counted mixed pair, and x lies in a marked square. This conclusion holds simultaneously for every u≥t, without any discretization of the future time or dependence assumptions. Ties, if assigned to a corresponding incident color, also obey the argument; in any case area statements are unaffected by null ties. Consequently on Good_t,

    sup_{u≥t} D_{1,exp(u)}(R) ≤ C ell_t² H_t.         (12)

The sup in this display may alternatively be treated as a pathwise bound, avoiding any measurability question about the sup: all D separately satisfy the common measurable right side. Equations (8)–(10) now imply (4) for s=exp(u), t=floor(u), using the comparability of ell_t to r_s and log(1/r_s) to t. The same almost-sure argument leading to (11) gives D_{1,s}(R)=O_omega(s^{-eta}) for eta<rho for all real s, because the bound in (12) covers every intermediate time. This is a joint local mismatch statement for the entire partition, not just one arbitrarily chosen color or a subsequential weak convergence.

## 6. Uniform Hausdorff convergence for all local colors

Work on the probability-one event of §3 for every integer R and of the earlier localization/frontier companions. Fix any cutoff a>0 and compact observation disk B_R. By [L], only finitely many compact color sets C_{a,p} meet B_R, and hence their entire union is contained in some integer-radius disk B_J on this sample. All descendants of those colors lie in B_J. Use the pathwise localization at time t on B_{J+4}, for all sufficiently large t with exp(t)≥a. For any such color p and any later descendant, its time-t ancestor is within ell_t and has color p. The same is true with zero displacement for every descendant born by time t. Taking spatial closures proves

    sup_{p:C_{a,p} meets B_R} d_H(S_{a,p}(exp(t)),C_{a,p})≤ell_t.

All finite-time colored subsets here are nonempty and finite because they contain their seed and lie in B_J. Real noninteger times follow by monotonicity of the increasing point sets and ell_floor(t) comparability.

Also each Voronoi cell of a point in B_J is contained in B_{J+1} for all sufficiently large t. To verify this, every y on the sphere ∂B_{J+1} has a time-t point within ell_t<1/2 by coverage; its distance to a generating point in B_J is at least 1, so no such generating point's cell reaches that sphere. Each closed Voronoi cell is convex and contains its generating point, since it is an intersection of closed half-planes; any point outside B_{J+1} would give a segment crossing the sphere, contradiction. This works also at all later times by monotone coverage.

At any x in the finite-time Voronoi union of the indicated color, the generating color point is one of its nearest PPP points, so by coverage on B_{J+1} their spatial distance is ≤ell_floor(t). That generating point is itself in C_{a,p}. Conversely S_{a,p}(s)⊂V_{a,p}(s) because every point belongs to its own Voronoi cell. Combining with the preceding Hausdorff bound proves (5). We did not condition the localization theorem on the random J: the event holds for every deterministic integer J and then applies pathwise. Nor do we claim uniformity over all colors somewhere in the unbounded plane.

The identical argument works in every fixed dimension d using the parent localization estimate C(1+R+u)^d exp(−c u^{d/(d+1)}) with u=A t^{1+1/d}. A cover of B_R by O_R(exp(t)) scaled unit d-balls has the same exponentially small failure bound for A large; the occupancy grids and Voronoi convexity remain valid. This gives the dimension-d uniform local Hausdorff rate O_omega((1+log s)^{1+1/d} s^{-1/d}), without asserting the planar two-point estimate (7) in other dimensions.

## 7. Cutoff scaling and final scope

For every deterministic a>0, the map (x,s)↦(sqrt(a)x,s/a) preserves the homogeneous space-time PPP law, takes cutoff a to cutoff 1, and scales times and lengths accordingly. Consequently (3),(4), as expectation bounds at each fixed deterministic a and R, follow with constants C_{a,R}; the rates are unchanged up to cutoff-dependent fixed constants. For the almost-sure local bound (2),(11), take the probability-one event simultaneously for every integer physical cutoff a=m. If 0<a≤m, each color at a is a union of colors at m, according to their time-a ancestors. This follows from the parental genealogy; the closure of a union of these closed color sets is locally already closed, because the entire family at m is locally finite. Thus a point having a monochromatic neighborhood at m also has one at a, giving F_a⊂F_m. The bound (2) and local frontier tube estimates then hold for every a simultaneously, with no appeal to a countable set of random cutoff times. The Hausdorff statement §6 is also already pathwise simultaneous in a. The mismatch almost-sure statement can likewise be made simultaneous: for a≤m and s≥m, at every x off the null frontier/tie sets, both the finite and limiting cutoff-a colors are obtained by grouping the corresponding cutoff-m colors. Thus the disagreement set for a is contained, up to the null boundary sets, in the disagreement set for m. This proves the claimed uniform-in-time rate (for any fixed compact and cutoff, with random constants) on the countable probability-one event for integers m and rational exponents eta<rho. No uniform expectation over arbitrary random a is asserted.

## References and verification scope

[A] David Aldous, *Random partitions of the plane via Poissonian coloring and a self-similar process of coalescing planar partitions*, Annals of Probability 46 (2018), 2000–2037, DOI 10.1214/17-AOP1218. Actual author manuscript https://arxiv.org/html/1701.00131v1, Corollary 23 (quantitative two-point estimate rephrased from Proposition 13) is used directly; see its displayed inequality in §4.1. Published author PDF https://www.stat.berkeley.edu/~aldous/Papers/AOP1218.pdf. The source's pair-coalescence exponent and Palm probability are prior work, not rederived.

[L] B. Stone, *Poissonian coloring on the entire Euclidean space: simultaneous spatial localization, bounded colors and local finiteness*, 26 December 2026, immutable own prior https://github.com/blakestone-x/math/blob/a75e76a30d0e6b139e09c49f46ffb17bd4ca2498/Probability/Aldous-Poissonian-Coloring-WholeSpace-LocalFiniteness-20261226/paper.md . The explicit uniform ancestor total-length estimate (1), exact scaling and compact locally finite closed color supports are imported, and not claimed new.

[T] B. Stone, *Whole-space Poissonian coloring: prior-derived annular transfer, null frontier, seed interiors and almost-sure convergence*, 26 December 2026, immutable own prior https://github.com/blakestone-x/math/blob/a75e76a30d0e6b139e09c49f46ffb17bd4ca2498/Probability/Aldous-Poissonian-Coloring-WholeSpace-LocalFiniteness-20261226/frontier-transfer/paper.md . The exact whole-space Conjecture 3, seed interiors, Hausdorff dimension <2 and qualitative convergence are already established there by transferring a prior annular defense. The prior explicitly disclaims a Hausdorff convergence rate or simultaneous uniform-in-color convergence. No first resolution of that conjecture is claimed here.

[BBCS] A.-L. Basdevant, G. Blanc, N. Curien, A. Singh, *Fractal properties of the frontier in Poissonian coloring*, ALEA 20 (2023), 1565–1586, https://arxiv.org/html/2302.07254v2 . Their actual Theorem 1.1 proves d−1<dim_H F<d for the bounded [0,1]^d cube with two planted seeds, and §2 gives monochromatic-ball and frontier dimension upper estimates. They explicitly credit J. Preater, *A species of voter model driven by immigration*, Statist. Probab. Lett. 79 (2009), 2131–2137, Theorem 2 for null frontier in that same bounded model. No first discovery of these qualitative results is claimed.

The current contribution is the quantitative tube and mismatch estimates, upper box dimension and uniform Hausdorff rate for the locally finite infinitely seeded whole-space process, obtained by combining two explicitly credited estimates. Independent mathematical reconstructions by two readers verified the proof, conditional on the explicitly cited parent estimates and Corollary 23. A current exact-scope search on January 2, 2027 (two normalized title/abstract queries over 5,393 AIRR records and 14,045 WRS titles, plus independent direct and Hexagon-specific searches) found no exact matching whole-plane rates. The closest actual He papers WRS-P009137, WRS-P009151 and WRS-P006680 address respectively the nearest-neighbor-tree cap-overlap correction, adjacency-only root confidence on the torus, and V-variable random-fractal dimension comparison. None gives the theorem here. This screening is not a global priority claim, and the exact qualitative Conjecture 3 is explicitly credited to [T].