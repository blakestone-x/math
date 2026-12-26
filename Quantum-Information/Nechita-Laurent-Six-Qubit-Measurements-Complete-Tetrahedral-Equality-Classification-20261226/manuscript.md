# Uniqueness of the most incompatible sextuple of dichotomic qubit measurements

Research manuscript, 2026-12-26. Independent internal mathematical audits passed; priority remains provisional.

## Source and exact open question

Ion Nechita and Monique Laurent, *Most incompatible dichotomic qubit measurements: four and six settings via the cut polytope and the elliptope*, arXiv:2612.36545v1, first submitted 22 December 2026, https://arxiv.org/pdf/2612.36545v1 . Their Theorem B establishes the six-setting compatibility constant gamma(2,6)=sqrt(10)/6 and exhibits the six edge directions of a regular tetrahedron as an optimal sextuple. This value and existence are entirely prior work and are not claimed here. Remark 5.6 (printed p.18) explicitly leaves open the classification of equality in Theorem 5.3; §6 (p.19) asks whether every maximally incompatible sextuple of lines is congruent to the tetrahedral edge directions. We answer both formulations affirmatively by classifying equality in the underlying geometric inequality.

## Theorem

Let u_1,...,u_6 be unit vectors in R³, and suppose
$$M=\max_{\varepsilon\in\{\pm1\}^6}\left\|\sum_i\varepsilon_i u_i\right\|\le\sqrt{10}.$$
Then, up to a common orthogonal transformation, permutation and independent sign changes, the six vectors are exactly the six unit vectors in the directions
$$ (1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(0,1,1),(0,1,-1). $$
Conversely these directions satisfy the inequality. Thus all nonzero equality configurations of Theorem 5.3 in the cited source are obtained from its (5.11) by scaling, orthogonal transformation, permutation and sign changes, and every maximally incompatible sextuple of dichotomic qubit measurements is, up to unitary conjugacy, permutation and output relabeling, precisely the sharp sextuple along the six edge directions of the regular tetrahedron.

## 1. The exact prior reduction and exposed cut face

We use two exact facts from Nechita–Laurent and explicitly credit them.

(a) Theorem 5.3, equality in (5.9), and its equality conditions (i),(ii) and (5.10) imply that any six unit vectors with M≤sqrt(10) satisfy M=sqrt(10) and
$$\sum_i u_i u_i^T=2I_3.$$
Indeed all lengths are 1 and condition (ii) is exactly the present hypothesis. Thus the 6×6 Gram matrix U=(u_i·u_j) has U²=2U, diagonal 1, trace 6 and trace(U²)=12. The reduction from optimal quantum measurements to such equality configurations is the source's Lemmas 2.5, 2.7, Corollary 2.8 and §6, which also ensure the optimal vectors are nonzero and the measurements are sharp. No new derivation of the value gamma(2,6) is needed.

(b) Theorem 3.4(b) and Lemma 5.2 of the same source give the exact cut polytope description for six labels:
$$\mathrm{CUT}_6=\mathrm{conv}\{\varepsilon\varepsilon^T : \varepsilon\in\{\pm1\}^6\},$$
inside the affine space of symmetric matrices of diagonal 1. Its facet inequalities are b^T X b≥1 where b is any signed permutation of
(1,1,-1,0,0,0), (1,1,1,-1,-1,0), (2,1,1,-1,-1,-1).
These are the triangle, pentagonal and last hypermetric types, of respective squared norm 3,5,9. This list is the known cut-polytope classification, not a new result; see the source's original cut-polytope references.

Define C=(I_6+2U)/3. Since U is PSD,
$$b^T Cb=\frac{\|b\|^2+2\|\sum_i b_i u_i\|^2}{3}.$$
It follows that C∈CUT_6 (the source's Lemma 5.2). Moreover,
$$\langle U,C\rangle=(\mathrm{tr}U+2\mathrm{tr}U^2)/3=(6+24)/3=10.$$
For every sign vector ε, the defining hypothesis gives <U,εε^T>=||Σ_i ε_i u_i||²≤10. This functional is genuinely nonconstant on CUT_6: its uniform sign average is tr(U)=6, whereas its value at C is 10. Therefore C lies in a proper exposed face and in particular lies on the relative boundary of CUT_6. At least one of the facet inequalities must be tight at C.

For pentagonal and last hypermetric types, norm² is at least 5, so b^T Cb>1. Consequently the only possible active facets are triangles, precisely the triples with sign coefficients satisfying
$$\sum_i b_i u_i=0,\qquad b_i\in\{-1,0,1\},\quad |\mathrm{supp}(b)|=3.$$
There is at least one such triple.

We will use the following elementary face fact. Let a finite polytope be given by its complete facet inequalities in its affine hull; at a point C the intersection of all its active facets is the minimal face containing C, and C is relatively interior there. Equivalently, if a vertex V satisfies all facets active at C, then every linear functional attaining its global maximum at C also attains it at V. For a direct proof of the latter assertion, consider D=C+t(C−V) for sufficiently small t>0. All active inequalities remain equalities; the finitely many other inequalities have strict slack at C and so remain satisfied for small t. Thus D is feasible. Since C=(D+tV)/(1+t) and both D,V have functional value at most the maximum, equality at C forces equality at V. Applying this with the functional <U,·> proves:

**Face consequence.** If ε satisfies (Σ_i b_i ε_i)²=1 for every triangle with Σ_i b_i u_i=0, then
$$\left\|\sum_i\varepsilon_i u_i\right\|^2=10.$$
All facet types not active at C are irrelevant to this implication.

## 2. Orient a zero triangle and analyze the other three vectors

By permutations and sign changes we may assume the active triple has u_1+u_2+u_3=0. As these are unit, their pairwise inner products are −1/2; the span P is a plane and the three axes are separated by 60°. In particular
$$\sum_{i=1}^3 u_i u_i^T=\frac32\Pi_P,$$
where Π_P is orthogonal projection. For example, in an orthonormal basis of P the three oriented vectors are (1,0),(-1/2,sqrt3/2),(-1/2,-sqrt3/2), so direct matrix addition proves this identity.

Write the remaining vectors as v_j=u_{3+j}, j=1,2,3. By (a),
$$\sum_{j=1}^3 v_j v_j^T=\frac12\Pi_P+2\Pi_{P^\perp}.$$
This is positive definite, so the three v_j are linearly independent. Fix a unit normal n to P. Write v_j=p_j+z_j n with p_j∈P and z_j=v_j·n. The above formula gives Σ z_j²=2. Each z_j²≤1. If some z_j were zero, the remaining two would have z²=1 each and thus be pure normals, leaving at most one planar rank-one term p_j p_j^T, contrary to the planar part (1/2)Π_P of rank two. Hence every z_j is nonzero. By independently reversing signs of the v_j, orient all z_j>0. This retains the full hypothesis and cut-face argument (either rerun it for the reoriented U or use the sign-switch symmetry of CUT_6).

We now characterize the possible active triangles enough for the proof:
- A triangle entirely among the first three is the single relation u_1+u_2+u_3=0, up to its overall sign, because those vectors span a plane with one-dimensional kernel.
- No triangle contains two u_i and one v_j, since the latter has nonzero normal component.
- No triangle consists of all three v_j, since those vectors are independent.
- A remaining possible triangle contains one u_i and two distinct v_j,v_k. Taking its scalar product with n shows that the coefficients of v_j,v_k must be opposite, because both z_j,z_k are strictly positive. (It also shows z_j=z_k if such a relation exists; we do not yet need that.)

Take any signs ε for which the three v_j signs are +1 and the three u_i signs are not all equal. The all-u relation has signed coefficient sum ±1, and any mixed active triangle has signed coefficient sum ±1 because the two outer coefficients cancel. Therefore (Σ b_i ε_i)²=1 for every active triangle, regardless of which mixed relations actually exist.

By the face consequence, all six such sign patterns attain squared norm 10. Since u_1+u_2+u_3=0, the six nonconstant sign sums of these vectors are exactly ±2u_i, i=1,2,3. With S=v_1+v_2+v_3 we obtain
$$\|S+2u_i\|^2=\|S-2u_i\|^2=10\quad (i=1,2,3).$$
Subtraction gives S·u_i=0 for all i, hence S∈P^⊥, and addition gives ||S||²=6. In particular Σp_j=0 and (Σz_j)²=6. But Cauchy–Schwarz gives (Σz_j)²≤3Σz_j²=6, so equality forces
$$z_1=z_2=z_3=\sqrt{2/3},\qquad \|p_1\|=\|p_2\|=\|p_3\|=1/\sqrt3.$$
Together with Σp_j=0 this means that the three planar projections are oriented equally spaced by 120°.

## 3. Determine their absolute orientation: midpoint rigidity

Fix j. Choose the v_j sign negative and the other two positive. Their signed sum is
$$S_j=S-2v_j=\sqrt{2/3}\,n-2p_j,$$
whose squared norm equals 2/3+4/3=2. All six choices of nonconstant signs of the first triple remain legal sign vectors in the original hypothesis (they need not be in the exposed face now). Thus for each i
$$\|S_j\pm2u_i\|^2=6\mp8\langle u_i,p_j\rangle\le 10.$$
Both signs imply
$$|\langle u_i,p_j\rangle|\le1/2\qquad\text{for every }i,j.$$

The three unoriented lines Ru_i split the planar projective circle (angle modulo π) into three equal arcs of 60°. Any nonzero p∈P has angular distance at most 30° to a nearest such line. For ||p||=1/sqrt3, its absolute dot product with the closest u_i is therefore at least (1/sqrt3)cos(30°)=1/2. The bound for p_j can hold only if its distance to the nearest axis is exactly 30°, i.e. its line is the midpoint of one of those three arcs. Since the three p_j are oriented 120° apart and nonzero, their unoriented lines are distinct and must be precisely the three midpoint axes. The orientations summing to zero can differ only by simultaneous reversal of all three: for three lines with distinct axes 60° apart, the nullspace of their oriented vectors is one-dimensional, and the equal positive lengths fix the signs up to overall sign. Equivalently the six unit midpoint vectors form a regular hexagon and the only equally spaced triples are its two alternating sets.

Thus the first triangle determines the entire unoriented sextuple up to a common orthogonal transformation. The simultaneous reversal of the p_j is obtained by the rotation by π about n; it sends the oriented u_i to −u_i, preserving their lines.

To identify the unique configuration, take n=(1,1,1)/sqrt3, and choose
$$u_1=(1,-1,0)/\sqrt2,\quad
u_2=(0,1,-1)/\sqrt2,\quad
u_3=(-1,0,1)/\sqrt2.$$
The three positive-normal vectors
$$(1,1,0)/\sqrt2,\quad (1,0,1)/\sqrt2,\quad(0,1,1)/\sqrt2$$
each have normal component sqrt(2/3); their planar projections have norm 1/sqrt3, sum zero, and all absolute dot products with the chosen u_i at most 1/2 (direct coordinate check). They therefore are exactly one of the midpoint configurations just established. The complete six lines are the six face diagonals of the cube, equivalently the six edge directions of a regular tetrahedron. Existence (including the signed-sum bound) is the source's Proposition 5.4; it can also be checked by grouping the ± pairs: in the unnormalized six vectors (e_i±e_j), for each coordinate pair the signed contribution is ±2e_i or ±2e_j, so the three pairs contribute to coordinates with multiplicity pattern at worst (2,1,0), never (3,0,0), giving squared norm at most 4(4+1)=20, and exactly 20 for some signs. Division by sqrt2 gives 10. This closes the theorem without numerical assumptions.

## 4. Quantum interpretation and scope

The source's Lemmas 2.5 and 2.7 and Corollary 2.8, as summarized explicitly in §6, identify most incompatible g-tuples with the sharp measurements along unit lines corresponding to maximizers of their geometric optimization (2.5), whose vectors are nonzero. Theorem 5.3 reduces g=6 maximizers to equal-length vectors whose normalized directions satisfy this manuscript's hypothesis. The geometric uniqueness just proved therefore answers the question in Remark 5.6 and §6 for the entire class of dichotomic qubit measurements in the source's white-noise model, not merely a projective subset. A common proper rotation of the Bloch sphere is implemented by unitary conjugation, and an improper orthogonal map can be replaced by its negative, which is proper, together with global output relabeling. Individual vector sign changes correspond to swapping the binary output labels of the measurement. Scaling is relevant only to the auxiliary unnormalized geometric optimizer, not the sharp quantum measurements themselves.

The value gamma(2,6)=sqrt(10)/6 and the existence of a maximizer are Nechita–Laurent's results, as is their complete solution and uniqueness of g=4. The present proof is exclusively their remaining g=6 equality-classification answer. Their other explicit open question g=5 remains open here. No quantum hardware or experimental validation is claimed.

## Prior check and verification status

Primary source exact arXiv version 1 from December 22, 2026; full PDF Theorem 5.3, Remark 5.6, §6, Proposition 5.4 checked on December 26, 2026. Conventional title/author and exact phrase queries for Nechita–Laurent tetrahedron sextuple uniqueness yielded this source and mirrors, not a separate answer. The previous N=4 idea was immediately stopped because this exact source had already solved both the value and uniqueness of N=4. This note does not assert first priority: current external archive coverage and external expert review remain provisional. The underlying known CUT_6 classification and contraction are fully credited, and the new argument begins with the precise exposed face of the already known optimal contraction. No numerical search is used.
