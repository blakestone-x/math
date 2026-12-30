# Counting cliques with random edges in bounded-arboricity graphs

We answer the $k$-clique query-complexity question in Section 6 of [Bishnu, Chanda and Mishra, APPROX/RANDOM 2026](https://doi.org/10.4230/LIPIcs.APPROX-RANDOM.2026.55), under the stated edge-count input used by their Algorithm 1.

For every fixed $k\ge3$, with $m$ known and a supplied arboricity bound $a$, the number $T$ of $k$-cliques has a randomized multiplicative approximation using $\widetilde O_{k,\epsilon}(\min\{m,ma^{k-2}/\max(1,T)\})$ expected and high-probability queries. The method replaces the first two sampling levels of the earlier Eden–Ron–Seshadhri procedure with uniform random oriented edges and a resampling martingale. Their active-prefix classifier is retained and explicitly credited. Without knowledge of $m$, even hidden disjoint unions of fixed-size cliques give an $\Omega(\sqrt m)$ query lower bound; the birthday mechanism clarifies the source model's edge-count assumption.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Reproducible exact arithmetic diagnostic](verify.py)
- [Verification](VERIFICATION.md)
