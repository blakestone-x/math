# Diversity on stars and undirected population graphs

**Scope:** internally audited analytical proof; research priority provisional, not external peer review or Lean. Exact star Eq. (9) and threshold hitting-time means/PGFs for BD and DB; sharp weighted BD worst-case order Θ(N⁴) in single updates (continuous time Θ(N³)). The DB quartic result is an explicit known consequence of Oliveira's Corollary 1.1 and standard hitting bounds, not a new discovery. The two lower-order families and standard duality are credited. No directed graph or exact constant claim.

- [Manuscript](manuscript.md) ([PDF](paper.pdf))
- [Exact audited v1](v1-audited.md); [cold audit 1](audit-one.md); [cold audit 2](audit-two.md)
- v2 changes attribution only; director checked exact diff (four prose paragraphs, no proof changes).
- [SHA256 checksums](SHA256SUMS)

Primary: Brewster et al., *Maintaining diversity in structured populations*, [DOI 10.1093/pnasnexus/pgaf252](https://doi.org/10.1093/pnasnexus/pgaf252). Oliveira and Kanade–Mallmann-Trenn–Sauerwald are explicitly credited in §5.

Exact forward-partition checker: run `python check.py` with SymPy installed (not Python -O).
