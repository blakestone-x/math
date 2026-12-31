# SRA-freeness does not force rectifiability at every roughness below one

## Source and claim

E. Durand Cartagena and J. T. Tyson, Metric spaces with small rough angles and the rectifiability of rough self-contracting curves, arXiv:2504.03362, https://arxiv.org/pdf/2504.03362, Definition4.1, Eq.(4.1), §5 Question5.1 and subsequent paragraph, pp.24–25,38–39. Latest journal version DOI10.1112/jlms.70691 retains the suggestion immediately following Question5.1. Their rough λ-self-contracted curve γ is a map from a compact real interval such that, for every x=γ(t1), y=γ(t2), z=γ(t3), t1≤t2≤t3,

    d(y,z) ≤ d(x,z)+λ d(x,y).

A rough λ-self-expanded curve has the reverse orientation condition d(x,y)≤d(x,z)+λd(y,z); rough self-monotone means either. They define

    λ_0^*(X)=sup { λ_0∈(-1,1] : every bounded rough λ-self-monotone curve in X
                                     with λ<λ_0 is rectifiable },

with convention −1 if the set is empty. Theorem1.3 gives λ_0^*(X)>0 whenever X is SRA(α) free for some 1/2<α<1. After Question5.1, they explicitly state that they know no SRA(α)-free examples with λ_0^*(X)<1 and suggest it could always equal one. The theorem below disproves this suggestion; it does not compute λ_0^*(X) exactly or claim a counterexample with the unmodified Euclidean metric.

Recall SRA(α): for all triples x,y,z, d(x,z)≤max(d(x,y)+αd(y,z), αd(x,y)+d(y,z)); a space is SRA(α) free if the cardinalities of its SRA(α) subsets are uniformly bounded. Source arXiv Corollary2.8 (from Erdős–Füredi Proposition2.7) states R^n is SRA(β) free for every β<1. This is the only imported substantial geometric theorem; explicitly credited.

Theorem. For every α∈(1/2,1) and every L>1 there exists a compact metric topological arc (X,d) with an L-bi-Lipschitz identification onto a planar Euclidean arc, which is SRA(α) free and contains a continuous injective bounded unrectifiable curve that is BOTH rough λ-self-expanded and rough λ-self-contracted for some λ<1. Hence 0<λ_0^*(X)<1. The same construction gives SRA(α) free for any 0≤α<1 by choosing a larger α'∈(1/2,1). An explicit example has α=11/20, λ=24/25, and the modified distance differs from Euclidean distance by at most a factor 6/5.

## 1. An elementary blended diameter metric

Let K be a bounded unrectifiable Euclidean topological arc with bounded turning constant C≥1, i.e. every closed subarc [x,y]_K has Euclidean diameter at most C |x−y|. The classical Koch arc is one such, with explicit C=6 verified in §3. Choose a parametrization by a compact interval, and write x<y for its induced order. Define d(x,y)=|x−y| on K, and

    D(x,y)=diam_d([x,y]_K).

This is a metric. Positivity, symmetry, D(x,x)=0 immediate. For x≤y≤z, the subarc [x,z] is the union of subarcs [x,y],[y,z] meeting at y; the diameter of this union is at most D(x,y)+D(y,z), by the triangle inequality via y for points on opposite subarcs. All other inequalities on this triple follow as each smaller subarc lies in the larger. Thus D is a metric and d≤D≤C d.

For 0<t<1, set

    d_t=(1−t)d+tD.

It is a metric, and

    d ≤ d_t ≤ [1+t(C−1)]d.                                      (1)

In particular (K,d_t) is a compact topological arc, the original continuous parametrization stays continuous and injective, and its length is infinite since all partition sums for d_t dominate those for d.

For ordered x≤y≤z, D(x,y)≤D(x,z) and D(y,z)≤D(x,z). The ordinary Euclidean triangle inequality implies

    d_t(x,y)−d_t(x,z)
      =(1−t)[d(x,y)−d(x,z)] + t[D(x,y)−D(x,z)]
      ≤ (1−t)d(y,z) ≤ (1−t)d_t(y,z),
    d_t(y,z)−d_t(x,z)≤(1−t)d(x,y)≤(1−t)d_t(x,y).

Thus the curve is both rough λ-self-expanded and rough λ-self-contracted with λ=1−t<1. Since λ itself yields an unrectifiable curve, any λ_0>λ is excluded from the defining set of λ_0^*, hence λ_0^*(K,d_t)≤1−t.

## 2. SRA-freeness survives this specific metric interpolation

This argument does not rely on bi-Lipschitz invariance of SRA-freeness, which is not generally true.

Fix α∈[0,1) and suppose F⊂K is SRA(α) with respect to d_t. Define

    β = α + [t/(1−t)](1+α)C.

Take any triple x,y,z in F. By SRA for d_t, one of the two branches is valid. If

    d_t(x,z) ≤ d_t(x,y)+α d_t(y,z),

expand and rearrange:

    (1−t)[d(x,z)−d(x,y)]
     ≤ α(1−t)d(y,z)+t[αD(y,z)+D(x,y)−D(x,z)]
     ≤ α(1−t)d(y,z)+t(1+α)D(y,z)
     ≤ [α(1−t)+t(1+α)C] d(y,z),

where the second step uses the triangle inequality for the METRIC D, namely D(x,y)−D(x,z)≤D(y,z). Divide by 1−t. We obtain d(x,z)≤d(x,y)+βd(y,z). If instead d_t(x,z)≤αd_t(x,y)+d_t(y,z), interchange roles x and z in the derivation to obtain d(x,z)≤βd(x,y)+d(y,z). Consequently F is SRA(β) for the original Euclidean metric. If β<1, source Corollary2.8 gives a bound on |F| depending only on β and dimension 2. Thus (K,d_t) is SRA(α) free whenever α+[t/(1−t)](1+α)C<1.

For any fixed α∈(1/2,1), choose t>0 sufficiently small to meet that strict inequality and also 1+t(C−1)≤L. Combining §1 and §2 and source Theorem1.3 yields 0<λ_0^*(K,d_t)≤1−t<1. For α=11/20 and C=6 choose t=1/25, so
    β = 11/20 + (1/24)(31/20)·6 = 15/16 <1,
    λ=24/25,     1+t(C−1)=6/5.
This gives the explicit numerical instance. As t can be arbitrarily small, examples can be chosen with arbitrarily small metric distortion. This directly refutes the suggested universal value one after Question5.1.

## 3. Direct bounded-turning verification for a classical Koch arc

For completeness here is a self-contained construction and C=6 proof, using the classical four-piece Koch similarity pattern. In R² write
    p0=(0,0), p1=(1/3,0), p2=(1/2,√3/6), p3=(2/3,0), p4=(1,0).
Let S_i (i=1,2,3,4) be the orientation-preserving similarity mapping the ordered segment p0p4 to p_(i−1)p_i; thus all have ratio 1/3 and rotation angles 0, +π/3, −π/3, 0. The attractor K is the standard Koch arc. To justify its properties explicitly, let T be the closed triangle with vertices p0, p4, p2. Each T_i=S_i(T) has base endpoints p_(i−1),p_i and third vertex respectively
    (1/6,√3/18), (1/3,√3/9), (2/3,√3/9), (5/6,√3/18).
These all lie in T by y≤min(x,1−x)/√3, y≥0. Each T_i lies in T by convexity. Their horizontal coordinate ranges are respectively [0,1/3], [1/3,1/2], [1/2,2/3], [2/3,1]. Nonadjacent triangles therefore have mutual distance at least 1/6. Adjacent triangles meet only in the shared base endpoint: at P1 the common horizontal coordinate x=1/3 meets T1 only at p1 and T2 along its vertical side; at P2 the common x=1/2 meets both only at p2; at P3 the common x=2/3 meets T4 only at p3 and T3 along its vertical side. T_i has neither global endpoint except T1 containing p0 and T4 containing p4, in each case only at the endpoint of its base with that horizontal coordinate.

Define the level-m polygonal map γ_m:[0,1]→T by recursively replacing each ordered segment by its four scaled ordered child segments, with each level-m segment assigned a consecutive parameter interval of length 4^-m and linearly traversed. For every such interval I, all later curves on I lie in the associated level-m triangle T_I, similarity copy of T of diameter 3^-m. Hence γ_m converges uniformly to continuous γ and images of consecutive cylinder intervals lie in their associated triangles. The endpoints of these intervals map to the corresponding ordered vertices at every later stage. Injectivity follows from the first stage at which two distinct parameter points cannot lie in a common closed cylinder interval: if their child intervals in the common parent are nonadjacent, the corresponding child triangles are disjoint. If adjacent, the triangles meet only at the common vertex; that vertex is in only the final child of the left piece and the first child of the right piece of every further subdivision. Its unique preimage in the parent is therefore their shared parameter endpoint, precluding equality for distinct parameters. At t=0 or 1 the same nested endpoint argument applies. A maximal common parent exists for distinct parameter points because closed cylinder lengths tend to zero; choose such parent with both included, and child intervals containing each, which necessarily differ. Compact domain and Hausdorff target make γ a homeomorphism onto its image K. Length is infinite since the partition by 4^m consecutive level-m intervals has endpoint chord lengths exactly 3^-m and sum (4/3)^m→∞.

Endpoint bound: for any x≠p0 in K, follow repeated first-child intervals containing its parameter. For some m≥0 its parameter lies in the parent first-child cylinder of length 4^-m but not in its first child (closed endpoint ties may be chosen by taking the maximal such m). Within that parent, x is in the union of child 2,3,4, whose horizontal coordinate in the root normalization is at least 1/3. Thus |x−p0|≥3^-m/3 and the entire subarc from p0 to x lies in the parent triangle of diameter 3^-m. Hence diam[p0,x]_K≤3|p0−x|. Similarly the right endpoint bound diam[x,p4]_K≤3|x−p4| follows from the final-child cylinders and the coordinate ranges with symmetry. Under every similarity copy of K these endpoint bounds are unchanged.

Now any x≠y have parameters s<t. Scale their maximal common cylinder to the root. If their distinct child triangles are nonadjacent, distance≥1/6 while the containing T has diameter one, so the subarc diameter≤6|x−y|. If adjacent, let q be their common endpoint. The wedges from q to the two triangles are separated by angle at least π/3. Directly, at p1 the left triangle's wedge consists of directions [150°,180°], the right wedge [60°,90°]; at p2 they are [210°,240°] and [300°,330°]; at p3 the reflection of p1. For a=|x−q|, b=|y−q|, the angle bound yields
    |x−y|² ≥ a²+b²−ab ≥ (a+b)²/4.
(The cases a=0 or b=0 also satisfy this.) The two subarcs to q have diameters at most 3a and 3b by the scaled endpoint bound. Their union's diameter is at most 3(a+b)≤6|x−y|. Scaling back proves K has bounded turning constant C=6. All ingredients of the example are therefore explicit.

## 4. Scope and prior

This complements the exact Heisenberg α=0 result for a different source question. We disprove the specific universality suggestion following Question5.1, not calculate its exact threshold for the Euclidean plane or all spaces. The metric is not the unmodified Euclidean metric, and no claim of bi-Lipschitz invariance of SRA-freeness is used. The underlying Koch arc, bounded turning and Euclidean SRA-free theorem are classical. New mechanism is the particular metric interpolation and SRA transfer inequality, which together produce compact continuous examples with 0<λ_0^*<1.

Own exact source ID2504.03362 was zero before this project (companion Q5.2 tracked separately); raw WRS/AIRR source and SRA terms initially zero. Targeted current/historical searches for Koch arc diameter metric, rough self-monotone/SRA-free counterexample and author's conjectural suggestion yielded only the original question and known approximate/self-contracted work. Independent priority and cold reconstruction requested.
