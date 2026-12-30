# Bandwidth is in XP parameterized by vertex integrity

An exact deterministic algorithm runs in (n+2)^{2^{O(k²)}} time, up to polynomial encoding overhead, where k is the vertex integrity. It also constructs a witnessing layout. The key is a bounded number of position buckets and sorted-role matching, which reduces the remaining problem to prefix counts.

This answers the XP tractability part of the gap identified by [Gima et al., Algorithmica 2025](https://doi.org/10.1007/s00453-025-01315-x) and provides an upper bound for the Bandwidth special case of [Depian et al., Question 3](https://arxiv.org/abs/2608.30667v1). **FPT and the general Pattern Avoidance question remain open here.**

- [Proof PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and priority record](VERIFICATION.md)
- [Independent small-instance diagnostic](verify.py) and [output](checker.log)

- [Fixed-bucket equivalence in Lean](Lean/SortedRoleTrace/README.md)
