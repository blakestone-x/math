# Five disjoint diameters with three pair-factor types have at most two parameters

Consider five disjoint unit diameter edges with ten distinct endpoints in the plane, every other endpoint distance strictly less than one. Use the common named squared-distance labels and the retained monic pair-factor convention of the [two-type exclusion](../five-disjoint-diameters-two-pair-types/README.md). If the ten pair blocks have at most three factor types, then the endpoint configurations have **dimension at most two up to similarity**. In the N17 branch the at-most-two-type cases are already excluded, so this is a reduction for the exactly-three-type case, not an exclusion of it. No bound on the number of endpoint charts with more factor types is claimed.

## Exact finite direction templates

Each factor type determines a single shorter angle on the projective direction circle and a single squared distance between the corresponding midpoints. The five distinct projective directions therefore use at most three shorter distances. Normalize the projective circumference to one and one direction point to zero. If the exact shorter values are \(0<\alpha_1<\cdots<\alpha_k\le1/2\), the other four directions are four distinct elements of
\[
 \alpha_1,\ldots,\alpha_k,\,1-\alpha_k,\ldots,1-\alpha_1.
\]
There are at most two points at any one given shorter distance from zero, so \(k\ge2\).

Choose the four slots in the displayed monotone list. The \(\alpha_k,1-\alpha_k\) slots may both be chosen only if \(\alpha_k<1/2\). For each of the six remaining pairs with directed gap \(g\), choose a label \(\alpha_j\) and impose either \(g=\alpha_j\) or \(g=1-\alpha_j\). Because \(\alpha_j\le1/2\), either equality gives the correct shorter label; the same half-circle case can occur in both charts without affecting completeness. Keep track of used labels so that all \(k\) labels occur on the ten pairs.

Each branch is an affine rational system in two or three variables in the bounded ordered simplex \(0\le\alpha_1\le\cdots\le\alpha_k\le1/2\). Check exact feasibility of the required strict inequalities by computing the vertices of the closed intersection: add enough simplex facets to reach a full-rank linear system. A strict inequality holds simultaneously with all the others at some point exactly when each strict inequality has a witnessing vertex (take the arithmetic average). The checker uses integer row reduction and rational vertex evaluations and deduplicates equivalent affine states with the same label-use set.

For \(k=2\) the sole surviving cell has angles \((1/5,2/5)\), giving the regular projective pentagon. For \(k=3\) all surviving cells also have full affine rank. Nine cells give \((1/6,1/3,1/2)\), hence a five-subset of the regular projective hexagon, and fifteen give \((1/7,2/7,3/7)\), hence a five-subset of the regular projective heptagon.

## Exact finite midpoint shapes

Write \(x,y,z\) for the three possible squared midpoint distances corresponding to the factor types, allowing coincidences and zero. When there are three projective angles, each is the image of a different factor type. The midpoint distance table is therefore fixed in terms of \(x,y,z\) by the angle class. The five-subset of the projective hexagon is unique up to rotation. The five-subsets of the projective heptagon have three dihedral types, distinguished by the gap of their two omitted vertices. These give four midpoint templates.

When there are two angular classes and three factor types, one angular class is monochromatic in factor type, and the other splits into two nonempty types. Each angular class on the five projective pentagon positions is a five-cycle. Reindex its monochromatic class as the sides; the other is the five diagonals, with arbitrary nonconstant binary assignment of the remaining two types. This gives 30 other templates. There is no need to assume the two assigned midpoint squares differ.

For any of these 34 templates let \(d_{ij}\) be its squared midpoint-distance table, and choose midpoint zero as an origin for the doubled Gram matrix
\[
 G_{ij}=d_{0i}+d_{0j}-d_{ij},\qquad 1\le i,j\le4.
\]
All its \(3\times3\) principal minors vanish. If all three squared distances vanish, the midpoints coincide and the endpoint geometry is determined by the finite direction options. Otherwise at least one of \(x,y,z\) is positive; normalize that variable to one to capture the midpoint **shape**, retaining its actual scale as a free parameter. For each template and each of the three such affine charts, the exact Gröbner basis over \(\mathbb Q\) of the four cubic minors has a pure leading power of each of the two remaining variables. Hence its quotient by the leading ideal is finite-dimensional and there are finitely many candidate ratios. This is a necessary rank check only; extraneous Gram ratios do not enlarge the continuous dimension. The checker verifies all 102 charts, including those allowing zero squared midpoint distances.

A complete feasible midpoint-distance ratio table fixes the midpoint shape up to isometry and scale, including a collinear or coincident configuration. The diameter directions independently have a finite shape list. Once the unit diameter scale is fixed, only the midpoint scale and an overall angle of the midpoint shape relative to the direction frame can vary continuously, for at most two parameters. Given each midpoint and its unit direction, the two endpoints are then determined up to their irrelevant ordering. The fixed-endpoint finite completion argument carries this same bound to the corresponding configurations in the 17-point Erdős–Pach residual.

## Replay

Run the companion Python file with SymPy 1.14. The angular census uses exact integer/rational arithmetic; the second stage checks 34 midpoint tables and 102 exact Gröbner leading-term certificates. No positive-dimensional chart survives the normalized midpoint **ratio** test; the two overall parameters are not solved here.
