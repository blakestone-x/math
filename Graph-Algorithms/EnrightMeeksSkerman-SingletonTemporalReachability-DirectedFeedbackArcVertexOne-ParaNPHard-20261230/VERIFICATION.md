# Verification and source record

- Exact frozen main proof: 10,673 bytes, `EnrightMeeksSkerman-SingletonReachabilityTemporalOrdering-DirectedFeedbackArcVertexOne-ParaNPHard-OrientedVertexCover-20261230.md`.
- Additive-one gap and diagnostic normal form: 2,262 bytes, `EnrightMeeksSkerman-SingletonReachabilityTemporalOrdering-DirectedFeedbackArcVertexOne-ExactAdditiveOneGap-20261230.md`.
- Independently reconstructed by coordinator and prior-art lane: forced pre/post classes from saturated vertices, the one-unit slack at the anchor and clause vertices, the Vertex Cover extraction, reverse-topological gap ordering, all additional reachable vertices, and exact feedback numbers. The additive-one gap follows from the same order with the empty chosen set.

## Primary source and priority scope

Enright, Meeks and Skerman, [arXiv:1802.05905v4](https://arxiv.org/html/1802.05905v4), Theorem 3 and the following paragraph (HTML lines 326–336) explicitly gives the singleton DAG optimum and leaves directed feedback vertex or edge set size for future work. Section 4 (line 611) repeats the bounded-feedback-vertex question. Published version JCSS 115 (2021) 169–186, [DOI](https://doi.org/10.1016/j.jcss.2020.08.001). The original general singleton hardness, degree saturation technique, and reverse topological ordering for DAGs are credited.

Direct current/historical searches, repository source checks and live WRS snapshot (14,045 entries) found no exact prior directed singleton feedback-arc-one result. Earlier own results on the undirected tree question and treewidth plus reachability bound, and list-ordering variants, are distinct and not claimed here. This is a scoped search rather than a guarantee against all unknown work.

## Reproducible finite diagnostic

Run `python verify.py` (Python 3, no third-party packages). The script independently computes exact temporal reachability by reverse-time bitset unions. It checks every threshold and canonical cover choice for every labeled simple graph on 1–4 vertices; 360 threshold instances, 5,404 canonical orders. It also enumerates all 15,424 base-arc gap assignments across 8 tiny threshold instances. The latter is exhaustive because reversing the topological tail order within each gap and moving private padding arcs into the pre gap cannot introduce a newly reachable pair: base paths have at most one arc per gap, and any reachable private sink then has only a direct temporal path. Every test matched the exact (K) versus (K+1) prediction. See `verification.log`.

The mathematical proof is independent of the finite diagnostic. The final PDF compiled twice without reference/layout warnings, and all four pages were rendered and visually inspected.
