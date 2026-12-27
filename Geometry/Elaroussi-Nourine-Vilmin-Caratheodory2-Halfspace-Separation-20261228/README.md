# Halfspace separation in Carathéodory-two convex geometries

**Status:** independently internally audited; external priority provisional. NP-complete for explicit depth-one binary implication finite convex geometries with exactly Carathéodory two, anti-exchange, join-hull commutativity and singleton seeds. This rules out unrestricted abstract C2 tractability in ENV Open Problem 34. No graph-specific hardness or claim to settle its natural graph example. [Proof](Proof.md) · [audit A](Audit-A.md) · [audit B](Audit-B.md).

## Named graph example: triangle-path halfspace separation is polynomial

[Full theorem and algorithm](Triangle-Path.md) · [audit A](Triangle-Path-Audit-A.md) · [audit B](Triangle-Path-Audit-B.md). Every nontrivial complementary triangle-path halfspace in a connected graph has a matching cut and clique endpoints. A crossing edge uniquely determines the partition, so arbitrary seeded separation is polynomial (quadratic edge scan), number of cuts at most n−1, and signature quotient is partial cube. This resolves the expressly suggested graph example positively for tractability, but not all graph C2 convexities.

## Lean-checked actual abstract hardness reduction

[Actual depth-one hull, C2, anti-exchange/JHC and singleton SAT iff](Formal-Binary-Halfspace/README.md) checked 51 declarations on fresh kernel replay. Complexity classes and graph interpretation remain prose.

## Exact square-cactus quotient and separation axioms

[Proof](Square-Cactus-Quotient.md) · [audit A](Square-Cactus-Audit-A.md) · [audit B](Square-Cactus-Audit-B.md). Every connected triangle-path signature quotient is a square cactus; exact cut count b+2s and S2=S3=S4 iff original connected graph is a square cactus. Classical median/geodesic separation credited.

## Directed path convexities: a contrasting hardness example

[Proof](Directed-DAG.md) · [audit A](Directed-Audit-A.md) · [audit B](Directed-Audit-B.md). NP-complete seeded halfspace separation for six directed path notions on depth-two connected underlying bipartite DAGs, exact Carathéodory two. Directed only; no undirected negative example.

## Actual triangle-path characterization/search Lean proof

[43 declarations](Formal-Triangle-Halfspace/README.md) fresh kernel replay passed, actual matching-clique characterization and edge-determined residual seeded search, finite count and tree witness. Quotient theorem and complexity remain prose.
