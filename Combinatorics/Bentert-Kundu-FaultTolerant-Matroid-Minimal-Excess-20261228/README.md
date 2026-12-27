# Fault-tolerant matroid spanning: hardness at the minimum possible excess

**Status:** internally independently audited strengthening of earlier general transversal/gammoid hardness. Kundu–Nandi–Saurabh Thm8 and the prior Set Cover reduction are credited. External priority provisional; not a first general answer.

One selected-element failure and exactly one excess ground element above rank already give NP-completeness even for incidence-transversal matroids of simple loopless connected graphs (bicircular matroids) with every column degree two, all weights one. An elementary universal-column transformation extends to all fixed failure budgets at literal minimum excess in general transversal matroids and one-layer gammoids. No degree-two extension for k>1; no approximation claim.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Original source](https://arxiv.org/abs/2506.22010) · [Later general prior](https://arxiv.org/abs/2611.16333)

[Truncated partition FPT companion](Truncated-Partition-Failure-Budget-FPT.md), [Audit A](Truncated-FPT-Audit-A.md), [Audit B](Truncated-FPT-Audit-B.md): exact O(2^k poly(n,k)) algorithm for arbitrary capacities and safe/vulnerable weighted items, failure-budget parameter only. Not an answer for unbounded k.

## Full variable-k weighted truncated partition question: strong NP-completeness

[Hardness theorem](Truncated-Partition-Strong-NP-Completeness.md) · [Audit A](Truncated-Hardness-Audit-A.md) · [Audit B](Truncated-Hardness-Audit-B.md). Exact Vertex Cover encoding via polynomial Sidon capacities, failure budget 2L and rank threshold, strong NP-complete even costs {0,1}. All elements vulnerable. Unit capacities and ordinary partitions remain prior polynomial, and the k-only FPT companion remains compatible. No unweighted-cardinality hardness claim.
