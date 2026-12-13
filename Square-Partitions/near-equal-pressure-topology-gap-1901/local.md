# Local recovery and the exact pressure dichotomy

This is a separate consequence of the [topology and compactness theorem](theorem.md). It uses also the [strictly stable flower result at equal pressures](https://github.com/blakestone-x/math/blob/d6cdfc1c10cf1f7238c7f8f189e10d4a13d00d7d/Square-Partitions/stable-planar-flowers-noninjective-pressure-coordinates-1792/theorem.md). No stability hypothesis is made about the networks being compared.

**Local recovery theorem.** For fixed $0<\eta<c$ one can take a possibly smaller $\epsilon_\eta>0$ in (1) of the topology theorem so that the following holds. Two networks satisfying those two bounds **each in its own pressure scale**, with the same labelled oriented plane incidences and corresponding area vector, have identical shapes and pressures component by component. The numerical values of the pressures need not be supplied in the comparison. Congruence is up to translations and rotations independently on each component; one may reflect first when comparing opposite orientations. Nothing determines the relative locations of separated components. The statement does not compare different label assignments to the central face or different cyclic orders of the petals.

**Equal-area corollary.** For some absolute $\epsilon_*>0$, if all bounded areas agree and $p_+/p_-\le1+\epsilon_*$ then all bounded pressures agree exactly, and one has the [four-model classification](../equal-area-equal-pressure-classification-1888/theorem.md). No numerical value of $\epsilon_*$ is given.

## 1. Local uniqueness at the model shapes

For a disk the area determines the pressure and circle. At a flower with $0<D<3$ use the [local area-coordinate proof](https://github.com/blakestone-x/math/blob/d6cdfc1c10cf1f7238c7f8f189e10d4a13d00d7d/Square-Partitions/stable-planar-flowers-noninjective-pressure-coordinates-1792/coordinates.md#2-the-area-branch-and-the-pressures), with the parameter there $x=D/3$. Strict positivity of the constrained Hessian at that model yields a unique nearby equilibrium in a rigid-motion slice for each nearby vector of individual areas. This is **not** an invocation of pressure coordinates, which can fail to be injective. The cited argument concerns all nearby equilibria of that labelled embedded graph. Common dilation of a model transports the statement to any scale.

Here is an explicit local calculation for the symmetric double and triple. It also covers the semicircular outer arcs of the triple without assuming a small-arc branch there. Use unit pressure at the model, and for a nearby shape put $R_i=1/p_i$ on its $n=2$ or $3$ faces. Each has one exterior arc. The sites $O_i$ in the [potential formula](geometry.md#4-local-passage-to-straight-contacts) are the centers of those arcs, with
$$
                  h_i(X)=|X-O_i|^2/(2R_i)-R_i/2 .
$$
Every pair meets at an exterior junction. There the unit radial normals have difference of length one. Hence
$$
                   |O_i-O_j|^2=R_i^2-R_iR_j+R_j^2 .
$$
The segment or nondegenerate oriented triangle of sites is thus fixed analytically by the radii up to direct motion. Each exterior junction is its prescribed transverse circle intersection. The interior triple, when present, is the unique nearby solution of $h_1=h_2=h_3$ by independence of the two site differences at the model.

All edges of a nearby equilibrium are therefore determined. The inner arc of each pair is the short signed-curvature continuation of a straight chord; its turn is near zero. The outer arcs are given by their oriented angular intervals, taking the continuous branch at $4\pi/3$ or $\pi$, not selecting a shorter chord-cap by convention. These prescriptions give analytic area functions of the radii near the model. For example one may construct the inner arcs on $h_i=h_j$ by the implicit function theorem on the compact model chord since the normal derivative there is one. They have the required endpoints. This construction suffices even viewed just as an analytic extension of the area functions on realized data. The prescriptions respect simultaneous permutations of the labels by the full symmetries of the model, using reflections for reversed orientations; the area functions are unaffected by reflection. They also commute with common scaling.

The area derivative matrix at all radii one has diagonal $\alpha$ and off-diagonal $\beta$ by symmetry. Its row sum is $2B$ by dilation, where $B$ is the common model area. To see that $\alpha-\beta>0$, vary just $R_i$ with derivative one and keep $O_i=0$ by translation. On an inner contact of $i$ the normal speed outward from $i$ is
$$
   -\partial_R(h_i-h_j)
       =\frac{1+|X|^2}{2}+(O_j-X)\cdot O_j' ,
$$
where the partial derivative holds $X$ fixed, and the denominator $|\nabla h_i-\nabla h_j|$ is one at the model. For the double take $O_j=(1,0)$, $O_j'=(1/2,0)$, giving last term $1/4$. For the triple keep the two other sites at $(a,\pm1/2)$, since their distance stays one. Here $a=\sqrt3/2$, $a'=1/\sqrt3$ at the model by the distance formula. The $X$-coordinate along each of the two straight contacts lies between $0$ and $1/\sqrt3$: their exterior junctions are $(0,\pm1)$ and the central junction is the centroid. The last term is again positive. The exterior arc of $i$ has outward speed one. The area derivative is the sum of integrals of normal speed, by differentiating the oriented area integral with the shared endpoint terms cancelling. It follows that $\alpha$ exceeds the exterior length, namely $4\pi/3$ or $\pi$ respectively. In particular $n\alpha>2B$ by the [model areas](../equal-area-equal-pressure-classification-1888/theorem.md). Hence
$$
              \alpha-\beta=(n\alpha-2B)/(n-1)>0 .
$$
Both eigenvalues of the derivative matrix are nonzero. The inverse function theorem recovers the radii uniquely near the model from the areas, and the preceding geometry recovers the entire equilibrium.

## 2. Uniformity and equality

If the recovery assertion failed for every threshold, there would be pairs of examples with the two pressure ratios tending to one, matching incidences and individual areas, differing on a selected component. Pass to subsequences with a fixed type of that component. After normalizing the networks separately to minimum pressure one, both selected components have nondegenerate limits by [compactness](theorem.md#6-nondegeneracy-and-component-accounting). The limited number of labels on that component allows a common indexing along the subsequence.

To put the two comparisons on the **same** scale, dilate the original networks by the reciprocal square root of their shared physical mean area on the selected component. Relative to the separate normalized pictures, these factors are the reciprocal square roots of the normalized component means. Those means tend to the same positive model mean for this type, irrespective of the flower offset. Thus the rescaled components converge to models of the same scale and with the same individual area vector. For the flower the central area is strictly increasing in $D$ at fixed scale. Consequently the limits agree after choosing direct motions consistent with the labels. For a prescribed oriented type the congruence follows directly from the model constructions. Local uniqueness in §1 now contradicts the alleged difference. This argument selects just one discrepant component even if the number of components diverges.

Finally set $\eta=c/2$ and use the resulting threshold. At equal areas each network has one of the four types componentwise. For the same incidences and equal area choose the corresponding **exact** equal-pressure model, scaled to that area, with separated copies if necessary. It satisfies both bounds. Local recovery gives identical pressures on all faces and the stated congruences. In particular no sequence of non-isobaric equal-area examples in this setting can have global pressure ratio tending to one.
