# Two independent windings in every filled label pair of a central cubic double bubble

Let \(T^3=\mathbb R^3/\mathbb Z^3\), and minimize the interface area \(P\), counted once, over all three-label finite-perimeter partitions of prescribed positive volumes. A *filled label pair* is the open complement of the closure of the third chamber, using the standard regular representatives: the interfaces between the two chosen labels are filled in. Its winding subgroup is the image of its fundamental group in \(\pi_1(T^3)=\mathbb Z^3\).

**Theorem.** Each filled label pair of every minimizer is connected. If all three volumes are at least \(1/4\), then each filled label pair has a winding subgroup of rank at least two. In particular a whole two-label union, allowing all components of the separate labels, cannot lift to a bounded subset of an ambient rank-zero or rank-one flat cover. This rules out all one-period union topologies in this central volume region, regardless of their precise curvature or symmetry. It neither proves that the individual labels are connected nor classifies the remaining rank-two or rank-three possibilities.

## 1. Connectivity by translation with no cancellation

The usual volume-fixing argument and Taylor's regularity in dimension three apply locally on a flat torus; see [A, §1.1] and [LM, Theorem 1.1]. In these representatives the chambers are open, and each boundary is the closure of its incident reduced interfaces. At a regular point of the third chamber's boundary its open complementary side is locally connected. The same holds at a triple line: after filling the interface between the other labels the local complement of the third sector is an open connected sector of angle \(240^\circ\), up to the straightening diffeomorphism. A tetrahedral point cannot occur for a three-label cluster, since its four sectors are pairwise adjacent and adjacent local sectors must carry distinct labels. Equivalently, even at a tetrahedral point the local complement of the single third-label sector would be connected. Thus each point in the closure of the filled pair \(U\) has a cofinal family of neighborhoods whose intersection with \(U\) is connected. At an interior point this is immediate.

It follows that the closures of distinct components of \(U\) do not meet. They are also finitely many: cover \(\overline U\) by finitely many of the just-described neighborhoods, and each meets at most one component. If \(U\) were disconnected, take one component \(U_0\) and its nonempty remainder \(U_1\). The closures are compact and positively separated; each of their boundaries is the support of the corresponding perimeter measure by the local sector model. Move both chosen labels carried by \(U_0\) using the same torus translation, leave those in \(U_1\) unchanged, and remake the third chamber as the complement. Use a continuous translation path from the identity to one sending an interior point of \(U_0\) to an interior point of \(U_1\). At the first contact time the translated \(U_0'\) and \(U_1\) have disjoint interiors and intersecting closures. The two material volumes are unchanged. BV subadditivity for the disjoint unions gives an upper bound by their respective summed old perimeters, both for the two material labels and for their filled union. At the original positive separation those bounds were equalities. Since total perimeter is half the sum of the two material perimeters and the filled-union perimeter, minimality forces equality in each of the three bounds.

In particular at first contact,
\[
   |D\chi_{U_0'\cup U_1}|=|D\chi_{U_0'}|+|D\chi_{U_1}|
\]
as measures: the vector derivatives add, the total variations satisfy measure subadditivity, and their total masses agree. Thus each point on either old boundary is still in the filled-union boundary support. The regular open representative of the new filled union is exactly \(U_0'\sqcup U_1\): it agrees with that union almost everywhere; points outside the two closures cannot enter; and points in the old boundaries cannot enter its interior because they are still in the perimeter support. Interior points of either old component are included since their small balls contain no complement up to null sets and the regular third-chamber representative has no such points in its closure. The new cluster is minimizing. At the contact point the closure of its filled union therefore meets two distinct components, contradicting the same local sector property. This proves connectivity. It is a statement about filled pairs, not their separate labels.

## 2. A one-period cover costs too much

A connected filled pair has embedded compact closure with local boundary wedges as in §1, hence a compact manifold with boundary topologically; loops of the closure push into its interior by a collar. If its winding subgroup is \(K\le\mathbb Z^3\), its closure lifts to \(\mathbb R^3/K\) by the covering-space lifting criterion. The lift is an embedding because its projection is the original inclusion, is compact, and preserves volume and perimeter. For rank zero this is a bounded Euclidean set. For rank one, a generator \(g\in\mathbb Z^3\setminus\{0\}\) has length \(\ell=|g|\), and the cover is \(S^1_\ell\times\mathbb R^2\) with \(\ell=1\) or \(\ell\ge\sqrt2\); no primitivity assumption is needed.

The following elementary bound holds for any bounded finite-perimeter set \(U\) of volume \(V\in[1/2,1]\) in either of those rank-one covers, and also in \(\mathbb R^3\):
\[
                              P_U\ge2\sqrt{\pi V}.               \tag{1}
\]
To see it, let \(f(t)\) be the area of the \(\mathbb R^2\) sections for the circle coordinate \(t\). The integrated horizontal component of the boundary measure is at least \(2\sqrt{\pi}\int\sqrt f\), by planar isoperimetry and BV slicing; its integrated vertical component is at least \(|Df|(S^1_\ell)\).

For \(\ell=1\), use \(a^2=\operatorname{ess\,inf} f\), \(b^2=\operatorname{ess\,sup} f\), and choose \(\theta\in[0,1]\) so \(V=(1-\theta)a^2+\theta b^2\). If \(a=b\), horizontal slicing proves (1). Otherwise the chord of the square root gives \(\int\sqrt f\ge L=(1-\theta)a+\theta b\), while \(|Df|(S^1)\ge2(b^2-a^2)\). The Euclidean norm inequality for the integrals of the two projected components implies
\[
 \frac{P_U^2}{4}\ \ge\ \pi L^2+(b^2-a^2)^2
    =\pi V+(b-a)^2[(a+b)^2-\pi\theta(1-\theta)] .
\]
Writing \(q=b/(a+b)\in[1/2,1]\), the convex quadratic \((1-\theta)(1-q)^2+\theta q^2\) is at most \(\max(1/4,\theta)\) on this interval, by its endpoints. Thus \(V\le (a+b)^2\max(1/4,\theta)\). Since \(\theta(1-\theta)\max(1/4,\theta)\le4/27\) and \(V\ge1/2>4\pi/27\), the bracket is positive. This proves (1).

For \(\ell\ge\sqrt2\), write \(m=\operatorname{ess\,inf} f\). If \(P_U\le2\sqrt{\pi V}\), the horizontal lower bound gives \(m\le V/\ell^2\le V/2\). Cut at regular coordinates with \(f(t)\downarrow m\), unroll the circle and extend by zero to \(\mathbb R^3\). The two added cut traces cost \(2f(t)\); hence Euclidean isoperimetry gives
\[
                (36\pi)^{1/3} V^{2/3}\le P_U+2m
                               \le 2\sqrt{\pi V}+V .
\]
This is false on the stated range. Dividing by \(\sqrt V\) and putting \(x=V^{1/6}\in(.89,1]\), one has \((36\pi)^{1/3}x-x^3>4.8x-x^3\ge4.8(.89)-(.89)^3>2\sqrt\pi\); the cubic on the right increases on this interval. Thus (1) holds also for the oblique cover, strictly in this case. The same Euclidean inequality itself proves (1) when the winding is zero.

## 3. Apply the three scalar inequalities

If each chamber volume is at least \(1/4\), it is at most \(1/2\). The exact cubic scalar profile [O, Theorem 1.1] gives perimeter at least \(2\sqrt{\pi/4}=\sqrt\pi\) for either of the two material labels inside a chosen filled pair. Their filled pair has volume at least \(1/2\), and if its winding has rank at most one then (1) gives perimeter at least \(2\sqrt{\pi/2}\). Since its perimeter is that of the third chamber, the total obeys
\[
         P\ge\tfrac12(\sqrt\pi+\sqrt\pi+2\sqrt{\pi/2})
                       =(1+1/\sqrt2)\sqrt\pi>3 .
\]
For the last inequality one may use \(\pi>25/8\) and \(\sqrt2>7/5\) in the square of the equivalent expression \((2+\sqrt2)\sqrt\pi/2\). But three parallel coordinate slabs always cost \(3\). This excludes every rank-zero and rank-one filled pair for a minimizer, as asserted.

[A]: M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf), §1.1, and Conjecture 3.2 for the distinct individual-label connectivity problem.
[LM]: G. P. Leonardi and F. Maggi, [Improved convergence theorems for bubble clusters. II. The three-dimensional case](https://arxiv.org/pdf/1505.06709), Theorem 1.1 and the local straightening charts.
[O]: OpenAI, [The Isoperimetric Conjecture for the Cubic Flat Three-Torus](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/build/paper.tex), Theorem 1.1.

The use of a first contact argument is classical; a brief literature screen on December 17, 2026 found the original individual-label connectedness question and older translation arguments in planar tilings, not an assertion of historical priority for this reduction. No claim is made that the winding conclusion decides the central cubic minimum.
