# Prior art and scope (literature pass: 2026-12-12)

This is a research proof packet, not a claim of publication priority,
formal verification, or external peer review. The exact statement being
tested concerns **arbitrary measurable partitions** of a finite rectangle,
internal Euclidean perimeter, with **three prescribed area labels**.
In particular it is not a rectangular-tiles or straight-cuts problem.

* The square Y and its constant predate this work. Michel Lafond,
  [« Le plus court chemin », Feuille de Vigne 115](https://bibnum.publimath.fr/IDI/IDI10022.pdf#page=26)
  (2010), discusses the arc calculation, Fig. 7, expressly distinguishing
  it from global minimality. Zhao Hui Du's
  [OEIS A307234](https://github.com/oeis/oeisdata/blob/main/seq/A307/A307234.seq)
  records the constant and the claimed square interpretation (OEIS text
  checked at revision 75). See the [square provenance note](../three-equal-areas-minimum-perimeter-1468/prior-art.md)
  for further sources including D447 and Baumann. The rectangular Y
  formula and threshold are elementary *candidate* calculations once
  the square Y is known.
* Existing repository antecedents checked at main
  [358f0ebb](https://github.com/blakestone-x/math/tree/358f0ebb3a367140066c986d73221d21bda84e90/Square-Partitions):
  the three-way square minimum (1468), prescribed areas with two equal
  smaller on the square (1472), square stability (1493), four
  near-square equal areas (1461) and five-way square minimum (1481).
  The proof uses and extends the three-way adaptive field and stability
  argument; the four- and five-label theorems are not dependencies.
* Y. Altshuler and A. Bruckstein,
  [On Short Cuts, or Fencing in Rectangular Strips](https://arxiv.org/abs/1011.5920),
  treat a single free-perimeter enclosure in a rectangle. Our elementary
  finite-graph derivation of (1) is a version of that familiar profile,
  not a new profile claim. A. Braides, S. Conti and A. Garroni,
  [Density of polyhedral partitions](https://arxiv.org/abs/2105.14530),
  Thm. 2.1 and Cors. 2.4–2.5, supply the approximation input.
* Other domains and constraints matter. A. Cañete and M. Ritoré
  [solve the three-chamber disk problem](https://arxiv.org/abs/math/0307207).
  J. Corneli, P. Holt, G. Lee, N. Leger, E. Schoenfeld and B. Steinhurst
  [classify flat torus double bubbles](https://arxiv.org/abs/math/0308262)
  and obtain infinite-cylinder and infinite-strip results. These are
  different boundary conditions. Reflecting a finite 1-by-H rectangle
  across its walls to a 2-by-2H torus would multiply its cut length by
  four. Three strips on the torus have total cut length six, so using
  unrestricted torus optimality alone in this reduction could give at
  most 1.5 on the rectangle.
* The lens geometry is classical. S. Alama, L. Bronsard and S. Vriend
  [prove planar lens minimality](https://arxiv.org/abs/2307.12200);
  M. Bonacini, R. Cristoferi and I. Topaloglu
  [prove planar lens stability](https://arxiv.org/abs/2407.21677);
  P. Benitez [studies the anisotropic setting](https://arxiv.org/abs/2604.03510).
  Here §1 uses a direct length-minus-projection inequality for one
  bounded face inside a band, with a free wall allowed. We make no
  priority claim for that inequality or constant.

Searches included three-part rectangle free-boundary clusters, shortest
fences, perimeter-minimizing thirds, double bubbles, lens and strip
partitions, French minimal-clôture variants, A307234, the aspect ratio
and arXiv, GitHub and mathematical Q&A indexing. No source located in this
pass supplied the full finite-rectangle transition together with the
stated disconnected, prescribed-area, equality and stability conclusions.
That negative search is **not** evidence that an equivalent result cannot
exist. Check non-indexed literature and the newest proof repositories
again before any priority assertion.
