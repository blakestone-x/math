# A stable bubble with an empty chamber bounded by strictly concave arcs

**Counterexamples to Conjectures 7.5, 7.6 and 7.11 in Wichiramala's 2002 thesis.**  
17 December 2026. Corollary of [the accompanying necklace theorem][N], Theorem A and §§3–4 (SHA-256 `9a4baf5fd6f2fa3700875b5fb51b01c3d4339359a9b1022a101d260a449ce910`).

[N]: https://github.com/blakestone-x/math/blob/f2e1c5d960e49fd70a6a91a85b1d61ea7e22465f/Square-Partitions/unequal-bubble-necklaces-quartic-stability-3512/theorem.md

## The statements being tested

W. Wichiramala, *The Planar Triple Bubble Problem* (University of Illinois at Urbana-Champaign, 2002), [§7.4.1, printed p. 91, PDF p. 98][W7], Conjecture 7.5:

> A bubble with an empty chamber is unstable.

Conjecture 7.6 asks for instability under the additional condition of a nonhexagonal empty chamber with a concave edge. The terms here matter:

* In [§§2.1–2.2, pp. 3–4][W2] an empty chamber is a bounded component of the exterior, label 0. Faces keep their labels in a variation. A bubble is a regular cluster: circular or straight edges, no edge between two copies of the same label, triple meetings at $120^\circ$, and consistent pressures with $p_0=0$. It need not be globally minimizing.
* By [Definition 2.15 and Remark 2.16, p. 6][Wk], with a face on the left, a right turn has negative curvature. See also the convexity convention [before Proposition 3.3, p. 10][Wc].
* [Immediately after Remark 4.10, p. 18][Wu], instability requires a smooth area-preserving variation with **negative second variation**. A zero mode is not such a variation.

## Construction and proof

For any integer $N\ge7$ put $\alpha=\pi/N$, $R=1/(2\sin\alpha)>1$. At angles $2i\alpha$, $i=0,\ldots,N-1$, place centers on the circle about the origin of radius $R$. Each petal is the open unit disk at its center clipped to the open angular sector of half-angle $\alpha$ about its own center ray. Give the petals distinct labels $1,\ldots,N$.

On a ray offset $\theta$ from that center ray, $|\theta|\le\alpha$, the two boundary radii are
$$
 R\cos\theta\ \pm\sqrt{1-R^2\sin^2\theta}.
$$
They are positive, distinct and agree with the neighboring construction on the shared ray. Hence the two loops are simple disjoint polar graphs and the radial walls have length $\sqrt3$. Each wall line is at distance $1/2$ from the two adjacent centers, giving triple angles $120^\circ$. The exposed inner and outer arcs of each petal have respective lengths $\pi/3-2\alpha$ and $\pi/3+2\alpha$, both positive. Each petal has area $\pi/3+\sqrt3/2$ (subtract two disjoint unit-circle caps of height $1/2$). Its pressure is 1; give the central face and the unbounded face **both** label 0 and pressure 0. Every edge separates different labels. This is a regular $N$-bubble. Its bounded exterior component has $N$ edges, each of signed curvature $-1$ from the component's side, bowing into that component.

Temporarily distinguish the central face by a separate label, **without fixing its area**. This is exactly the planar petal-only problem in [Theorem A][N], not the problem with an additional central constraint. Any smooth variation in the thesis sense preserves the graph type and face labels, so its bounded exterior component can be tracked and similarly distinguished for small times. This changes no edge, length or prescribed petal area. The resulting labeled partitions converge in measure to the reference as time tends to zero. Theorem A therefore makes the length locally minimal along every such petal-area-preserving variation. Equivalently, §§3–4 show directly that the Hessian is nonnegative with only the petal constraints imposed. Thus no negative second variation exists. Already $N=7$ contradicts both statements.

The distinction between a regular bubble and a global minimizer is essential. For instance at $N=7$ one can instead arrange seven regular hexagons, each of area $a=\pi/3+\sqrt3/2$, as one hexagon surrounded by six. Their 12 contacts give total length $30\sqrt{2a/(3\sqrt3)}<14a$, the latter the ring's length. For the strict inequality one may square and use $\pi>3.14$, $\sqrt3>1.73$. This observation concerns the empty-center example, not a fixed positive central area.

## Nondiscreteness at fixed areas

The same example also contradicts the literal [Conjecture 7.11, printed p. 92, PDF p. 99](https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=99) on discreteness of regular bubbles with given areas. Keep both complementary faces labeled 0. By [§2 of the necklace theorem][N], flexing the polygon of disk centers with all links fixed at 1 gives a smooth family of dimension $N-3$ modulo translations and rotations. The two disjoint caps removed from each disk keep their areas, so all $N$ prescribed areas stay fixed. All edges remain positive and vary continuously, hence the graphs converge in Hausdorff distance as the polygon approaches the regular one. Their supporting circles recover the centers; allowing reflections and permutations introduces only finite identifications. Thus even after rigid motions there are distinct regular bubbles arbitrarily close to this one, without any small fragments. This is a consequence of the classical linkage, not a new flex construction. It does not answer Conjectures 7.9–7.10 about minimizers.

## Prior work and scope

The regular zero-pressure flower and its floppy motions are classical. See [Cox–Vaz–Weaire, §2][CVW], [Brakke–Morgan, §6][BM], and [Morgan, p. 2][M]. Brakke–Morgan explicitly count zero modes with the central constraint released; counting these does not exclude other, negative modes. Stability with the central area held fixed does not by itself prove this corollary, since the empty face has no area constraint. A 17 December 2026 search on the conjecture wording, empty chambers, pressure, flowers and necklaces did not identify an explicit earlier adjudication of the two empty-chamber statements. No priority claim is made. Nothing here contradicts the planar triple-bubble theorem or settles the global connectedness conjecture.

[W7]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=98
[W2]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=10
[Wk]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=13
[Wc]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=17
[Wu]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=25
[CVW]: https://users.aber.ac.uk/sxc/WORK/epje02152.pdf#page=2
[BM]: https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=6
[M]: https://arxiv.org/pdf/1605.07423#page=2
