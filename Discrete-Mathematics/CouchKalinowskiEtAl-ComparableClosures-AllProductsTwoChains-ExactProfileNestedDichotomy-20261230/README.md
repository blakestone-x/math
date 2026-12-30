# Comparable closures on products of two chains

[Manuscript PDF](manuscript.pdf) | [LaTeX source](manuscript.tex) | [Verification](VERIFICATION.md) | [Exhaustive checker](verify.js)

For every finite nonempty product of two chains, the paper gives the exact minimum comparable-closure size for every set size. It classifies the grids admitting nested optimal prefixes: precisely those with the shorter factor of size at most two or factor sizes differing by at most one. In these cases the explicit order also has the intersection and closure-prefix properties of Couch et al. Theorem 1.2.

This is a complete **two-factor** result, strengthening the earlier negative instances of Question 6.5. It is not a first negative answer to that question, and does not classify products of three or more chains.

* Primary source: [Couch et al., arXiv:2612.41817v1](https://arxiv.org/abs/2612.41817), Theorem 1.2 and Question 6.5.
* Earlier own result: [immutable commit c1f8bfbe4](https://github.com/blakestone-x/math/tree/c1f8bfbe4b4fba7214586721f83f2ef365ffcb49/Discrete-Mathematics/Couch-Kalinowski-EtAl-Comparable-Closure-Products-Of-Chains-20261229).
* Mathematical proof: two independent internal hard reviews. Finite diagnostic: exhaustive checker, 26 grids. No full Lean formalization or external peer review claimed.
* Reproduction: `node verify.js`; run LaTeX twice.

