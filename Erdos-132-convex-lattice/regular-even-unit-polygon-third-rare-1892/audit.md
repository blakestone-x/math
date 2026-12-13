# Fresh mathematical audit of the regular-even third-rank theorem

**PASS** on theorem.md SHA-256 c341f782a6fc734114768db0c9e75eb25cfba5a2ac5cbeefba31f566cafeb222. Internal review only, not a priority or formal-verification claim. I used a new fixed-site calculation and literal rank checks. No assumptions on the extra sites beyond those in the theorem are needed.

## Global rank and inequalities

For a ray at angular deviation ψ∈[0,θ] from the antipode of a nearest opposite support, the farthest active distance squared at radial coordinate w is R²+w²+2Rw cos ψ. It increases strictly with w≥0 and reaches a given value at larger w for larger ψ. At zero the distance is R<1. Thus all inactive points lie at radius ≤r, with equality precisely at the angular midpoints. The quadratic r²+r+R²=1 gives R/2<r<1/2 uniformly, including k=4. Their mutual distances are below one and all are strictly inside the active polygon, since its inradius is 1/2. This excludes hidden extra unit ties. The active unit count is k, and the full inequality N>n really is t<j. In particular j≥1, so the positive subunit junction-to-active chord L is present.

The two mixed angles π−θ and π−3θ give exactly the claimed squared L. Since c²≥1/2, L²>2c²−1≥(2c²−1)²/c²=T², even when T is just the k=4 zero sentinel. Substitution of the quadratic gives (2rc)²−L²=2(2c²−1)(1−2r), equality only for the square. Squaring 2r cos 2θ gives at most cos 2θ. Thus no subunit active pair can occur at the actual third distinct rank, and a junction pair there must be opposite or one step off opposite.

## One fixed single, including the adverse coefficient

The next active chord after the support uses the angular deviation 2θ−ψ, a two-way tie only at ψ=0. Differentiating the support equation gives w′/w=R sin ψ/(w+R cos ψ)≤tan ψ<cot(θ−ψ). This proves strict increase of the squared next chord d(ψ) from M. The inequalities M>L and M>R follow from R(1−R)<1−R≤r and 1+R−4R sin²θ≥1−R>0, respectively. Also M²−c²=(2R−1)²(1−c²)>0, hence M>2rc. For k=4, M²=2−√2>4−2√3=y². For k≥6, (1/2−r)(3/2+r)=tan²θ/4 gives y²−M²=tan²θ(1/(3/2+r)−2(1−c))>0. Thus equality never occurs.

Fix X, not just its radius. A maximum over K is attained. It cannot be interior and a local maximum on an open circular arc would have distance 1+|X−P|>1 from X, with P the center of that arc. Since diam(K)≤2r<1 the maximum occurs at a junction. Angle −θ is optimal by nearest direction to the antipode of X. In comparing this junction to the next active chord, write u=w cos ψ and v=w sin ψ. The squared advantage is

    R²−r²+2u[c(1−r)−R]+2v(1−r)sinθ.

The last term is nonnegative. If the u coefficient is negative, the identity (u+R)²+v²=1 gives u≤1−R, in the needed direction. Subtracting 2(1−c)(R²−r²) from the resulting lower bound gives

    (2c−1)(1−r+R²−r²)−2R+2R²
      = (2c−1)2R²−2R+2R² = 0.

Thus the advantage is strictly positive in both coefficient cases. This excludes *every* inactive pair involving X at the actual third rank: d(ψ) is a realized subunit length. A pair involving an interior site of K is also excluded, by the strict convex combination bound against its own greatest active distance, again realized and subunit.

## Case exhaustiveness

Each noncentral interior site contributes at most two mixed ties by intersection of different circles. No central exception occurs unless the actual third length equals R. With singles present the rank is ≥M>max(R,L,2rc), so no junction mixed tie. At equality M, opposite junctions cannot tie and at most k support-axis singles give a second contribution. This case costs at most s+k+2t. Strictly above M there is no double contribution by a single and the bound is s+2t+j/2. Both are strictly below n since t<j≤k. Without singles and with opposites present, y>R,L gives the second bound with s=0.

Otherwise j≤k/2. For k≥6, L>R excludes the center. Above L each selected junction has at most two eligible junction neighbors, hence ≤j+2t in total. At L there are no junction ties and ≤2(j+t) mixed pairs, using j+t<k. For k=4 there are j≤2 and t≤1. At t=0 at most two per junction plus at most one junction pair give 2j+1<n. At t=1 the interior site's greatest active distance is ≥R>L, including at the origin, so only its own at most four mixed pairs contribute. All cases in fact give a strict bound <n, though ≤n suffices for the statement.

## Diagnostics

Run python3 -B exact.py with assertions, Python 3.10+ and SymPy (tested 1.14). Six polynomial/rational identities are checked modulo r²+r+R²−1. Literal distances for the square and regular hexagon use the exact fields Q(√2,√3) and Q(√3,√11). Intervals from integer square roots strictly separate every unequal length in each full configuration. The rank test then counts all subsets satisfying t<j drawn from all junctions, all axial singles, a nonaxial single, the center and two other interior sites. It computes the actual three largest distinct lengths from all pairs, not an assumed third rank. It passes 2,048 square and 48,896 hexagon cases; both have minimum slack one. These tests do not substitute for the unrestricted geometric proof.
