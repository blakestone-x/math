# Aperiodic eight-circle residual: at most one angular phase

This is a structural reduction for \(|A|=8,\ |A-A|=17\) in the circle group. It does not exclude the configuration or solve the remaining eight-circle case. It uses no search over circle subsets.

Translate one angle to zero, write the eight angles \(\alpha_0=0,\alpha_1,\ldots,\alpha_7\), and set \(e_0=0\) with \(e_1,\ldots,e_7\) the basis of \(\mathbb Z^7\). Let L be the integer span of **every** collision normal
\[
             e_i-e_j-e_k+e_\ell
      \quad\text{for which}\quad
             \alpha_i-\alpha_j=\alpha_k-\alpha_\ell\pmod1.
\]
In \(\Gamma=\mathbb Z^7/L\) let \(A'\) be the images of the e vectors. Evaluation in the actual angles is a group map, so no false identifications of differences can hold in \(\Gamma\). Conversely all true difference identifications hold by construction. Thus \(A'\) has eight distinct elements, \(A'-A'\) has exactly seventeen elements, and the differences generate \(\Gamma\).

Project \(\Gamma\) to its torsion-free quotient, and let B be the projected occupied set, \(m=|B|\). Write \(n_b\) for the occupied fiber size and \(M=\max_b n_b\). The affine dimension d of B is the free rank of \(\Gamma\). We show \(d\le1\).

For \(k=1,\ldots,M\) put \(B_k=\{b\in B:n_b\ge k\}\). A quotient difference in \(B_k-B\) represents at least k distinct original differences, by fixing one lift of its second endpoint and ranging over the first fiber. Consequently
\[
       |A'-A'|\ \ge\ \sum_{k=1}^M |B_k-B|.
\]
If \(d\ge2\), first project generically onto a plane, preserving distinct differences of B and the affine independence of some triple. The [Freiman–Heppes–Uhrin difference bound, as stated in Mudgal (1.3)](https://arxiv.org/pdf/2110.11300#page=2) gives \(|B-B|\ge3m-3\) for \(3\le m\le8\). For the remaining summands use the elementary torsion-free bound \(|B_k-B|\ge |B_k|+m-1\), obtained by projecting onto a generic real line and walking the ordered sums from minimum to maximum. Since \(\sum_k|B_k|=8\), the lower bound is
\[
          2m+5+(M-1)(m-1).
\]
For \(m\ge4\) it is already at least eighteen except the case \(m=4,M=2\). That case has all four fibers of size two, so both level sets equal B and the bound is \(2|B-B|\ge18\) anyway. If \(m=3\), then d≥2 makes the three quotient points affinely independent and their six nonzero ordered differences distinct. Writing their fiber sizes as \(n_1\ge n_2\ge n_3\), the zero quotient difference contributes at least \(n_1\) and each nonzero quotient difference contributes at least the larger endpoint fiber size. Therefore \(|A'-A'|\ge5n_1+2n_2\ge21\) since the sizes sum to eight. In all cases the contradiction proves \(d\le1\).

The reduction has a uniform explicit size bound. Since seventeen is odd, the symmetric circle difference set contains no nonzero involution. Therefore no nonzero collision normal identifies a nonzero difference with its own negative. Each collision row above has squared Euclidean norm at most six: the only possible larger squared norm would be the doubled root \(2(e_i-e_j)\), which would identify an antipodal pair. Hadamard's inequality and Smith normal form now bound the torsion order of \(\Gamma\), which is the gcd of the nonzero maximal minors of its integer row matrix. If its free rank is one, the row rank is six and the torsion order is at most \(6^3=216\). If the free rank is zero, the row rank is seven. Use the unnormalized matrix of any seven independent collision rows in eight coordinates, retaining the zeroth coordinate. Its columns sum to zero, so its eight maximal minors have the same absolute value \(D\); deleting column zero gives a maximal minor of the reduced seven-coordinate presentation. Cauchy–Binet and Hadamard give \(8D^2\le6^7\). Thus the torsion order in rank zero is at most \(\lfloor\sqrt{6^7/8}\rfloor=187\). In rank one the primitive free angular coefficients can be obtained by signed maximal minors of any six independent rows and divided by the coordinate gcd, so they too have absolute values at most 216.

Hence in rank zero all eight angles lie in a finite cyclic subgroup of order at most 187 after rotation. In rank one their angles are integer multiples, with coefficients of absolute value at most 216, of one free angular phase plus a rational torsion grid whose order divides an integer at most 216. This is a finite-dimensional reduction of the size-seventeen residual. No feasible signatures or phases are enumerated here, and additional work is required to turn it into a geometric obstruction.


## An additional rank-one subcase: injective projection of the anchors

Suppose the projection to the free rank-one quotient is injective on the eight anchors, so B has eight integer positions. Then the actual angles A themselves lie in an angular progression of at most ten terms, with at most two missing terms.

Indeed the symmetric integer difference set \(B-B\) has size 15 or 17 by the elementary lower bound and the upper bound from the projection. Its zero fiber consists of zero alone, by injectivity on the anchors. If \(|B-B|=15\), the two-set integer \(3k-4\) theorem [as stated in Grynkiewicz, Theorem A](https://arxiv.org/pdf/1911.12858#page=2) puts B in an eight-term progression, hence B fills it. Symmetry of the fibers of \(A'-A'\) and the total size seventeen would then force exactly one opposite pair of nonzero quotient differences to have two lifts and every other fiber to have one. If the unit-step fiber had one lift, all successive gaps in \(A'\) would be equal and there would be no extra lift at any quotient position. If the unit-step fiber is the exceptional one, the two-step and three-step gaps both have single lifts. Writing the successive unit-step lifts as \(g_i\), the first condition makes \(g_i+g_{i+1}\) constant; the second makes \(g_i+g_{i+1}+g_{i+2}\) constant. Comparing consecutive values and using the first condition shows that all \(g_i\) are equal, again a contradiction. Thus \(|B-B|=17\) and **every** difference fiber has size one.

The same integer theorem puts B into a progression of at most ten terms. Trim its endpoints to occupied positions. There are at most two missing terms. A consecutive occupied run of at least three terms exists (eight occupied terms in at most three runs); if a three-step gap occurs then both holes lie together and there is a run of at least four terms. Hence each gap length 1, 2, or 3 that occurs between consecutive occupied positions can also be realized within a single occupied run. The single-lift property makes its lift in \(A'\) exactly the corresponding multiple of the actual lift of a one-step gap. Thus all eight lifts, and therefore the angles, are in the same angular progression with the same missing positions. This identifies a finite list of one-phase signatures for the injective-projection subcase; no off-circle geometry is checked here.
