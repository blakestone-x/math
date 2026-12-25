# Strongly connected oriented Multipacking: W[2]-completeness

**Internally audited full answer to two named 2021 hardness questions; priority provisional.** Directed Multipacking is W[2]-complete even on strongly connected oriented graphs (no directed 2-cycles), on every fixed exact arc subdivision length, and bipartite underlying graphs for every even length. ETH lower bound transfers. Every monotone somewhere-dense class permits strongly connected hard orientations. No DAG, planar, bounded-degree or Broadcast Domination claim.

- [Manuscript](manuscript.md) ([PDF](paper.pdf)); [audited v2](v2-audited.md); [earlier weakly connected v1](v1-weak-connected.md)
- [Two fresh independent audits](audit-one.md) ([second audit](audit-two.md))
- [Exact BFS checker](check.js), run `node check.js`; [checksums](SHA256SUMS)

Primary [Foucaud et al. 2021 §5](https://doi.org/10.1007/s00453-021-00828-5) explicitly asks no-2-cycle and strongly connected hardness; [Das et al. 2026](https://doi.org/10.4230/LIPIcs.ESA.2026.152) general Hitting Set construction prior. V3 only source-title, forced-element wording and direct prior details. No Lean or human peer review.
