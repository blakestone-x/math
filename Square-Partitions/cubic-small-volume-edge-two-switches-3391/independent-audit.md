# Independent internal audit: the two small-volume edge switches

**Date:** 2026-12-17 UTC  
**Audited text:** *Two switches along the small-volume edge of the cubic three-torus*  
**SHA-256:** `c3fc07d6deb34d6159977d645f6a8dc672e16dbbdcbfec28ddf43fcc25a52d71`  
**Verdict:** PASS. This is separate internal AI mathematical review, not external peer review, formal verification, or an originality determination.

## Inputs and normalizations

The pinned [tube–slab proof](https://github.com/blakestone-x/math/blob/18b8c91d7aa20c3927e8998bb305bd35645ddfa2/Square-Partitions/cubic-tube-slab-onset-3387/theorem.md) and [slab-lens proof](https://github.com/blakestone-x/math/blob/7a209c53fa87f82d79380a39346fa6d1b8b3869f/Square-Partitions/cubic-three-torus-slab-lens-3382/theorem.md) matched the separately checked texts byte for byte. The [single-volume input](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/build/paper.tex) uses precisely the unit cubic torus, all finite-perimeter sets, and both endpoint tie cases.

[Nardulli–Pratelli, v2, Theorems A and B](https://arxiv.org/pdf/2504.20587v2) apply to the compact smooth Riemannian manifold \(T^3\) with \(N=3,m=2\). The two prescribed chambers are \(A,E\); the exterior is \(B\). Their formula (1.5) gives half the sum of the three perimeters. Their smallness condition concerns **total volume** \(a+v\), not a lower bound on the ratio of the two volumes. Theorem B gives connectedness and Theorem A then gives diameter \(O((a+v)^{1/3})\) for the single component. This justifies lifting even at vanishing area ratio. The three-dimensional Euclidean uniqueness theorem used after lifting is [Hutchings, Morgan, Ritoré and Ros, Theorem 7.1](https://arxiv.org/pdf/math/0406017).

## Checks of the switch argument

* The cap-polynomial identities give \(U(1/\sqrt3)=5\pi/(9\sqrt3)\). The \(y^2\) coefficients in \(F/(\pi h^2)\) and \(B_0(a+v/2)/(\pi h^2)\) are \(11/3\) and \(2\); their difference agrees with \(\sigma(10\pi/(9\sqrt3))^{2/3}/\pi=5/3\). Using \(v^{1/3}\) makes the local inverse regular. The analytic remainder therefore permits the derivative bounds used to exclude a positive discarded tail. The limiting outer radius is strictly less than \(1/2\), uniformly up to the largest allowed positive limiting volume; the two-vanishing-volumes case is controlled separately.
* At a ball limit the two cut costs together add at most twice the trace area. The derivative bound yields \(F(a,v)-F(a',v')\le Cw+\sigma w^{2/3}\), including \(v'=0\) by integration. The removed-union coefficient \((36\pi)^{1/3}-1>\sigma\) then forces no tail at all.
* At a tube limit the earlier weighted planar estimate needs only fixed positive lower and finite upper area bounds. On \([.145,.36]\) the worst second derivative has magnitude \(\sqrt\pi/(2\cdot .145^{3/2})<16.051\). The weakened bulk gain \((2-.51\cdot2.2)\pi^2-16.1/2>.615\) absorbs the mixed term by completing the square. The normalized axial marginal argument for exact volume correction is unaffected.
* On the first switch window \(B_0'(.17)>5.81\), \(G'(.148)<4.61\). The analytic remainder gives \(F_a>5.7\) uniformly for small \(v\). Thus the fixed-volume support of slope at most \(G'+1/4\) propagates strict victory over the standard competitor to the right with a uniform step. At the infimum, strict inequality would propagate to the left by the same two-sided support estimate. Compactness and the positive separation of the limiting tube and ball families give coexistence. Uniform quadratic upper supports at the infimum and to its right give continuity and local semiconcavity after subtraction of a quadratic. Comparing the supports based at the endpoint and at a point just to its right yields the right slope. The limiting derivatives at \(4\pi/81\) are \(6\) and \(9/2\), so their difference is nonzero as required for locating the switch.

## Discrete translation periods

For an embedded standard cluster or small round lens the lifted compact connected support has disjoint lattice translates. A period must map an entire component onto a translate, and boundedness rules out any residual translation. For a sequence with a tube limit, any nonzero transverse coordinate can be multiplied to have circular distance at least \(1/3\) from zero. Such a subsequential limiting shift cannot preserve an embedded disk cross-section. This rules out arbitrarily *small* nonaxial periods as well as fixed ones.

A purely axial period survives the cylindrical cut. Rational order at least two forces at least twice the usual range-variation bound for \(Q\circ e\); irrational periods force constancy in \(L^1\), so the strengthened inequality still holds. Minimizing \(2v'/\sqrt{x}+2|K|x\) gives \(2^{1/3}\sigma(v')^{2/3}\). Both this coefficient and the full discarded-tail coefficient strictly exceed \(\sigma\); one may keep any common smaller coefficient above \(\sigma\) after absorbing \(Cw\), even if \(v'=0\). This contradicts the tube upper comparison.

The conclusion excludes a nonzero translation period, not every symmetry. The precise topology and uniqueness of finite-volume middle minimizers are **not** established by these arguments.
