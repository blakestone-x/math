# Exact complexity frontier for Multipacking

**Internally audited theorem; priority provisional.** Multipacking is W[2]-complete in general, fixed-parameter tractable by solution size on every effectively nowhere-dense graph class (settling the planar FPT clause and directed nowhere-dense question under the effective qualification), and W[2]-complete on promised inputs of every monotone somewhere-dense class. Hardness is preserved under every fixed exact edge subdivision; ETH rules out f(k)n^{o(k)}. No unparameterized planar complexity or treewidth-only FPT claim.

- [Manuscript](manuscript.md) ([PDF](paper.pdf))
- [Exact audited v2](v2-audited.md), [cold audit 1](audit-one.md), [cold audit 2](audit-two.md).
- v3 adds Foucaud et al. 2021 explicit directed open question attribution only; the director checked the three prose-only modifications.
- [SHA256SUMS](SHA256SUMS)

[Das–Islam–Lokshtanov, ESA 2026 §6](https://doi.org/10.4230/LIPIcs.ESA.2026.152); [Foucaud et al., 2021](https://arxiv.org/abs/2003.10570). Their standard reduction and model-checking machinery are credited. No Lean or human peer review.

Supporting exact graph-distance check: `node check.js`.
