# Independent audit: global triangle comparison in the physical plane

**PASS on the standalone layer theorem and selection lemma, 2026-12-13 UTC.** This does not itself improve a rare-distance exponent or establish any external transfer theorem.

    0e68aa372ce813f279409b931998d5a635a1e7b8e66d557911858aeb4c1f702d  theorem.md
    60f98c96eda957db690466e244186329c12696d9829269290124cbb68a4e15df  verify.py
    ddda0f2128489e5a15bfdf3beda5ab10478a678559b47f4c9711b136a82666be  replay.txt

The unmodified python3 -IB verify.py reproduced the replay SHA exactly. The arguments below were checked separately from the diagnostics.

## Local selection and real loci

An invertible homogeneous quadratic matrix has rank three, whereas a product of linear forms has symmetric matrix of rank at most two, including over the complex numbers. Thus different proper conics have at most four common sites. The affine parametrizations in the proof give the same conclusion without needing a transversality assumption. In particular any five points lying on a proper conic determine it, so there are finitely many overfull conics. For total membership I of k such conics, ∑d²=I+2∑ pairwise overlaps ≤ I+4k(k−1), and k≤I/L₀. If I>0, then I≤t/(1−4t/L₀²)≤25t/23, stronger than used. The triple losses are at most (s/10)² I and t(t−1)s/10, respectively. For t≥10 the distinct ordered total is at least .72t³, leaving at least .60t³ after these conservative deductions. At small s the assumptions can be vacuous, not a defect.

For each pair of shapes the two squared-distance differences are affine coordinates because both anchor triangles are noncollinear. Their identification gives a single invertible map y=Lx+t, unchanged in the first coordinates up to postcomposing by an isometry of the second realization. If I−LᵀL were zero, the two difference identities would give equality of the ordered Gram matrices. Thus different shapes give a genuine quadratic. A full-rank affine quadratic part allows completing squares; an indefinite centered zero level gives two crossing lines, a definite zero level a singleton. A rank-one part gives a parabola if a nonzero kernel-direction linear term remains, and parallel lines, a repeated line or emptiness otherwise. Empty nonsingular equations are not needed as curves. This accounts for every real case.

## Line contributions

On a whole component line the affine test map takes the unit direction to a unit direction. After an isometry fixes one image point and identifies the directions, the line is fixed pointwise. The distance polynomial of an anchor along that line determines its parallel projection and the absolute height. So the eight individual flip choices give at most four ordered shapes after simultaneous reflection, one original. Repeated factors and on-line anchors add no choices; any collinear flip is simply ineligible. At least two indices are flipped alike, so some **corresponding ordered side position** retains its positive length. I checked the same argument in 1740 comparisons §2.

For a fixed side position and length, a t-site part contributes O(t^{4/3}) ordered endpoint pairs by the point/equal-circle estimate, and therefore O(t^{7/3}) placements. This follows directly from 1703 §6 (20): joining consecutive incident points gives ≥I−b edges of multiplicity at most two, O(b²) crossings, then the elementary crossing estimate gives O((pb)^{2/3}+p+b). Both conditions hold for distinct equal-radius circles and also for distinct lines. Summing t·t^{4/3} over **disjoint** parts gives O(ms^{4/3}). All R placements of each relevant shape share the fixed ordered side position and length; one is not dividing a single oriented subclass by R. Summing over the three positions, intersecting with the bound b, then taking at most two components per equation gives O(b₀) lines per first placement. Each distinct line supports at most three different nonoriginal shapes as above. The point–line estimate gives exactly (2).

## Confocal multiplicity and aggregation

I reconstructed 1769 (theorem SHA d34ed4acbeb0db0b795a6c1a516d2ca0a3a6858ecfae43215b301d59cbeb05a1). With a fixed polynomial C=xᵀDx−2bᵀx+c and F=λC, coefficient comparison gives M=I−λD=LᵀL positive definite and Lᵀ(q−t)=p−λb at each anchor. Substituting the constant term yields
$$
 C(p)+\lambda(Dp-b)^TM^{-1}(Dp-b)=0.
$$
The derivative in λ on the positive-definite interval is ||M^{-1}(Dp−b)||². If Dp=b and C(p)=0, (p,1) is in the kernel of the homogeneous matrix, impossible. Hence the first point fixes at most one parameter. The dual homogeneous matrix factors as H(I+λJᵀM^{-1}JH), J=[I 0], with determinant det H/det M. Its quadratic matrix DM^{-1} is nonzero even for rank-one D. The dual contains the contributing anchors, so is a nonempty proper conic covered by the local hypothesis. At each first point the unique part supplies ≤(L₀−1)(L₀−2) ordered choices of remaining anchors. Each determines the opposing ordered Gram matrix (edge products in M^{-1}), hence at most one shape. One also has the direct cap M in the theorem's original notation. This justifies the stated H bound without requiring global occupancy control or an orientation count.

The total conic weight is ≤Mb since weights count first-placement/opposing-shape pairs, not two placements, and the number of represented shapes is ≤M/R. Distinct real proper conics have no common irreducible component. [Sharir–Zahl Theorem 1.3](https://arxiv.org/pdf/1604.07877v1#page=5) and [Definition 3.1 with precise bound (3)](https://arxiv.org/pdf/1604.07877v1#page=13) allow the full projective family of degree at most two, dimension five and constant complexity. The nonlinear exponents are 2s/(5s−4)=10/21 and (5s−6)/(5s−4)+ε=19/21+ε at family dimension s=5. For thresholds b_j, ∑b_j≤Mb; Hölder gives H^{1/3}(Mb)^{2/3} and H^{2/21}(Mb)^{19/21} respectively, using b_j^ε≤(Mb)^ε first. The linear costs mH+Mb are absorbed by M(m+b).

Finally each first test determines its single record; every compatible opposing shape contributes at most D_* **layer incidences** at that record. The same-shape case costs ≤mMD_* including identical pairs, and empty/point loci cost ≤MbD_*. Summing with line and weighted-conic costs yields (1) for ordered pairs, with no missing orientation, diagonal or test-site coincidence.

## Additional exact checks

My separate audit.py SHA 74909550a6d463f84c2e973efcee2a3e4bf89e516dafb0a9f750c788e14d271e makes families of rational confocals, checking original-coordinate polynomial equality on six unisolvent test points and enumerating the first-anchor multiplicity in 1769 for unrestricted opposing shapes. With nine sites per part it attains the first-anchor cap on 2,016 circle, 1,512 hyperbola and 2,016 parabola placement/shape comparisons. These are tests of the multiplicity lemma, not claims of sharpness for the whole layer inequality. Independently grouping all ordered noncollinear triples of a 5×5 grid by their distance polynomials on four mirrors gave 5,772 / 7,272 / 612 / 2,208 groups supporting 0 / 1 / 2 / 3 other shapes; all distinct pairs of shapes in each group retained a corresponding side. The finite checks supplement the proof only.
