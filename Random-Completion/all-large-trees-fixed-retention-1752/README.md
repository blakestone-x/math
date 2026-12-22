# Exact random completion of all sufficiently large trees, away from full completion

**Theorem (independently internally audited).** For every fixed $q_0>0$, there is $M(q_0)$ such that for every $m\ge M(q_0)$, every $m$-edge tree $T$, every host graphon $W$ and $0<p<1$ with $q=1-p\ge q_0$, the gain $t(T,p+qW)-t(T,W)$ is at most $\Lambda_m(p)=p^m/(1-q^{m/(m-1)})^{m-1}$. Equality holds exactly for the optimal-degree regular graphons.

* [Review manuscript](review.pdf) ([LaTeX source](review.tex))
* [Integrated proof](Integrated-proof.md), with [rooted-message and spectral lemmas](Rooted-message-and-spectral-lemmas.md) and [hub covariance argument](Hub-covariance-proof.md)
* [Independent audit A](Independent-audit-Thin.md) and [independent audit B](Independent-audit-Move.md); supporting count, variance and scalar proofs and their audits are included in this directory.

This resolves the entire large-tree, fixed-positive-retention regime of Zhao–Wang–Zhou [Conjecture 6.1](https://arxiv.org/html/2612.25514v1#S6). It does not establish the conjecture for every finite tree or uniformly as $q	o0$. Research manuscript for independent external review, not a peer-reviewed publication.
