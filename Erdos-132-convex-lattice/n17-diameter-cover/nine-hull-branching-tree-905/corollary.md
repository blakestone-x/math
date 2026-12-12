# A branching nine-hull diameter graph must be connected

In a hypothetical 17-point Erdős–Pach #132 counterexample with nine strict hull vertices, any diameter graph with a vertex of degree three is a tree on all nine hull vertices. Equivalently, if it is disconnected, its components are paths.

Indeed [batch 893](https://github.com/blakestone-x/math/blob/5840188bda0560f02763d4d8dd4f4cee90286784/notes/Fathom-proof-batch-2026-12-10-893utc.md) establishes that the nine hull vertices are all diameter-active, the diameter graph is a forest with vertex-cover number at least four, and its maximum degree is at most three. The complete census in that proof has 28 eligible dihedral types, of which 15 have maximum degree three. The included standalone checker regenerates the census and extracts all seven degree-three types with fewer than eight edges. Their exclusions are:

|Complete diameter type|Where excluded|
|---|---|
|04,05,06,16,26,27,38|[Batch 888](https://github.com/blakestone-x/math/blob/ce4374b4f4ece240e6928e85fe394b42f2c1daee/notes/Fathom-proof-batch-2026-12-10-888utc.md)|
|03,04,05,15,26,27,38|[Batch 899](https://github.com/blakestone-x/math/blob/5ae5e0627e93071f1b580c3ca972c5b7017c6f7d/notes/Fathom-proof-batch-2026-12-10-899utc.md)|
|03,04,05,16,17,27,38|[Batch 899](https://github.com/blakestone-x/math/blob/5ae5e0627e93071f1b580c3ca972c5b7017c6f7d/notes/Fathom-proof-batch-2026-12-10-899utc.md)|
|03,04,05,16,26,27,38|[Batch 899](https://github.com/blakestone-x/math/blob/5ae5e0627e93071f1b580c3ca972c5b7017c6f7d/notes/Fathom-proof-batch-2026-12-10-899utc.md)|
|03,04,05,15,16,27,38|[Three case certificates](more-subcubic.md)|
|03,04,14,15,16,27,38|[Three case certificates](more-subcubic.md)|
|03,04,05,16,27,38|[Three case certificates](more-subcubic.md)|

A forest on nine active vertices having eight edges is connected. This leaves the branching eight-edge trees (and the degree-two cases); it is not a full solution of #132. Replay the exact class comparison with `node verify-census-nontrees.cjs`.
