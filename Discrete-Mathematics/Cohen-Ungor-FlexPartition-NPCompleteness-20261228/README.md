# Weak NP-completeness of flex-PARTITION for positive integer lists

**Status:** independently internally audited; priority provisional. Cohen–Üngör FWCG2025 Q1 / proceedings §3 asks complexity of flex-PARTITION, requiring a balanced partition after every single deletion. We prove weak NP-completeness for binary-encoded positive integer indexed lists even with all entries odd, permitting repeated indexed values. The literal distinct numeric-value set variant is now proved separately below. Exact signed binary buffer, PARTITION reduction and pseudopolynomial decision algorithm. [Proof](Proof.md) · [audit A](Audit-A.md) · [audit B](Audit-B.md) · [exact smoke checker](check.js), `node check.js`.

## Literal distinct-set companion

[Proof](Distinct-Set.md) · [audit A](Distinct-Set-Audit-A.md) · [audit B](Distinct-Set-Audit-B.md) · [exact checker](distinct-set-check.js). Strengthens the reduction to sets of pairwise distinct positive odd integers via deletion-robust four-term binary blocks, superincreasing tagged hard input, and two distinct anchors. This answers the literal set convention as well as the original indexed-list variant; one named problem, not two solutions. Both mathematically audited. Exact finite regression checker `node distinct-set-check.js`.
