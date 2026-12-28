# Optimal square-root exponent for Minimum Sum Vertex Cover on minor-free graphs

**Theorem.** For every fixed H, exact Minimum Sum Vertex Cover and an optimal vertex ordering on all n-vertex H-minor-free graphs can be found in deterministic time and space 2^{O_H(√n)}, without degree restrictions. In particular the planar exponent matches the ETH lower bound of Biniaz et al., ISAAC 2026 Thm18 and removes the logarithmic gap in their earlier upper bound. The general tree P versus NP-hard question remains open.

[Full histogram algorithm and independent weighted planar separator approach](planar-proof.md) · [All fixed-minor-free extension](minor-free-proof.md) · [Independent mathematical audits](audit.md)

The key compression is the global histogram of orientation loads, counted by integer partitions, with degree-weighted bag states. The source orientation formulation and Cardinal–Fiorini–Joret, classical cost-weighted separators of Aleksandrov et al., and the new Marx–Pilipczuk–Węgrzycki weighted-treewidth result (including its degree-log CDS application) are all mandatory prior and credited. No new weighted-treewidth result, no P-vs-NP resolution for trees, no uniform ETH lower for every minor-free class. Priority provisional; internal cold audits not external peer review.
