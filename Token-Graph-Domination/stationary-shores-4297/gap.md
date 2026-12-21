# A quantitative missing-shadow gap of 1/1000 by coupled shore defects

For all sufficiently large n, the missing triple shadow M of every minimum family H of four-sets covering the five-sets of an n-point set has |M|/binom(n,3)<2/9−1/1000. This improves 4286's 1/4000 and works for asymptotically minimum sequences with limsup at least that threshold (contradiction). It does not establish full compatibility. The proof consists of existing structure reductions, a new coupled vertex-incidence inequality, and an [exact three-parameter interval certificate](check-gap.js), run with `node`.

Assume a contrary sequence. Let ε=1/1000. As in 4276/4286, delete O(n²) triples to get cancellative M', and pass to limits y=6|M'|/n³≥2/9−ε and x=2|∂M'|/n². By [Liu](https://arxiv.org/abs/1912.11917) y≤x(1−x), giving x≤2/3+3ε. Select an edge whose three pair-neighborhoods (call them A,B,C) have total size at least 9|M'|/|∂M'|. They are pairwise disjoint and pair-independent in M', so every M' edge entirely within their union is transversal. Each outside vertex has link size at most n²/4 by Mantel. In limiting normalized a≤b≤c, d=a+b+c=1−e≥3y/x≥1−9ε, at least y/6−e/4 of triples in n³-units are transversals. Thus the defect D (limit of the actual present ABC triples in n³-units) satisfies
0 ≤ D ≤ abc−1/27+ε/6+e/4.                 (1)
Crucially retain abc and e on the right rather than independently bounding D. This also gives abc≥1/27−29ε/12>.034, hence a>.2 and c<.5 (if a≤.2, product≤.2·.8²/4=.032; if c≥.5, product≤.5·.5²/4=.03125). Then x_gap=b−a and y_gap=c−b belong to [0,.3). Write them x_g,y_g below, unrelated to the earlier surface densities.

Since H is asymptotically minimum, its limiting normalized incidence on the exterior is 4et, t=t5, by the bounded first variation of 4278, as in [the companion stationarity note](theorem.md). Consequently the normalized four-edge density contained entirely in the three shores is at most (1−4e)t+4e−1+d⁴. At the same time pure shore edges contribute at least tΣ a⁴. The raw defect charging in 4286 gives
F(a,b,c)−Q(a,b,c)D ≤ U(e),
F=6(a²b²+a²c²+b²c²)+4[a³b+(b³+c³)a],
Q=24(ab/c+bc/a+ca/b)+12[(a²+b²)/c+c²/b],
U(e)= (1−4e−d⁴/27)·5/16+4e−1+d⁴.
Indeed omitted forced 2+2 types are charged linearly using 24 Σ ab/c; missing unions of the paired mixed links give loss 12 Σ a²/max(b,c), equal to the displayed expression for a≤b≤c. No asymptotic error remains after taking the subsequential limits. Use Σa⁴≥d⁴/27 and t≤5/16 with positive coefficient in the last inequality. Thus feasible (e,x_g,y_g) must have (1), F−QD≤U(e).

The exact independent interval certificate splits e into 9 intervals and x_g,y_g into 300 intervals of mesh 1/1000. It uses a=(d−2x_g−y_g)/3, b=(d+x_g−y_g)/3, c=(d+x_g+2y_g)/3 to form positive lower and upper endpoints for all coordinates. It bounds abc via
27abc=d³−3d(x_g²+x_g y_g+y_g²)+(2x_g+y_g)(y_g−x_g)(x_g+2y_g).
The negative term is bounded above using lower endpoints; the cubic uses upper positive factors and upper y_g−x_g if its bound is nonnegative, and the lower positive factors otherwise. Boxes with endpoints certifying a<.2 or c>.5, or D upper bound negative, are skipped; those inclusive boundaries may be kept safely. In retained boxes F is bounded below via lower endpoints since its coefficients are nonnegative, Q above via upper numerator and lower denominator. U is decreasing across the e-range (derivative =11/4−(427/108)d³<0), so use the left endpoint. The integer bounds verify F_lower−Q_upper D_upper−U_upper>7/1000 in each of 49,105 feasible boxes. All constants are rational and the mesh covers closed interval endpoints (last e interval includes .009). This contradicts feasibility.

The prior gap 1/4000 is in 4286. Uses 4276/4286's anchor-density and defect charging and 4278's variational first derivative, but not 4286's exterior cut and no imposed balanced-shore posture. Primary background as in 4286: Liu, Sidorenko §2, Benítez-Bobadilla et al. and Suvagiya. No novelty priority or external peer-review claim.
A separate internal audit reconstructed the bounds and replayed all 49,105 rational boxes. No external peer review.
