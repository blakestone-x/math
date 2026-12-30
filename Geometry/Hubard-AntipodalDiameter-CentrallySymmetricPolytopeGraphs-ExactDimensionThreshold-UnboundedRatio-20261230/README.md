# Antipodal graph diameters of centrally symmetric polytopes: exact dimension threshold and unbounded ratios

The discrete question raised by Alfredo Hubard in 2014 has a sharp dimension threshold. In dimensions 1–3 the ordinary unweighted vertex-edge graph diameter of a centrally symmetric convex polytope equals its maximum antipodal distance. In dimension 4 an explicit family of integer polytopes has ordinary graph diameter N+2 and maximum antipodal distance 4, for every integer N >= 2. In every fixed dimension d >= 4 a cube product gives diameter N+d-2 and maximum antipodal distance d. The ratio is unbounded even when the dimension is fixed.

A layered convex hull of products of two squares produces the exact graph. The proof uses a strictly concave quadratic support score to forbid edges skipping layers; within a layer the graph is the product of two square graphs.

[Paper (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [2014 question](https://mathoverflow.net/questions/163333/is-the-diameter-of-a-centrally-symmetric-convex-body-realized-by-a-pair-of-antip)

The result is for the literal unweighted discrete metric, not the Euclidean intrinsic surface metric or Euclidean-weighted edges. The three-dimensional intrinsic result of Vîlcu is credited.

[Companion: unbounded ratio for simplicial and simple centrally symmetric polytopes](../Hubard-AntipodalGraphDiameter-UnboundedRatio-SimplicialAndSimple-20261230/README.md)

[Lean formalization](Lean/LayeredGraph/README.md)
