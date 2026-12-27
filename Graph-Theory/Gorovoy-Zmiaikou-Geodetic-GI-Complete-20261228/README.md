# Geodetic graph isomorphism is GI-complete

**Status:** internally independently audited exact complexity classification of Gorovoy–Zmiaikou's published Open Problem 2. Priority provisional; no assertion that general GI is outside P.

The question whether isomorphism of graphs with unique shortest paths can be decided in polynomial time is equivalent to the same question for unrestricted graph isomorphism. An explicit encoding uses the classical odd complete-graph subdivision, decorated with private leaves on marked edges. It preserves every individual isomorphism and automorphism group. Hardness persists for triangle-free twin-free 2-degenerate graphs of diameter at most seven, and for arbitrarily large fixed girth. A separate variant handles arbitrarily large fixed minimum degree.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Source](https://arxiv.org/abs/2111.09987)

[Two-connected diameter-five companion](Two-Connected-Diameter-Five.md) strengthens the faithful reduction to a single block without leaves or articulation vertices, and to arbitrarily large fixed girth via classical odd subdivision. [Audit A](Two-Connected-Audit-A.md) · [Audit B](Two-Connected-Audit-B.md).

[Actual Lean length-three fully faithful graph encoding](Formal-DecoratedGI/), 39 independent replay declarations. Unique geodesic proof remains prose.
