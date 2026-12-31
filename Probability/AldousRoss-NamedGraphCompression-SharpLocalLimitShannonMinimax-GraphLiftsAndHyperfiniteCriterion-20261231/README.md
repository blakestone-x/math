# Sharp universal Shannon compression for sparse named graphs

This paper develops a sharp answer to the local-limit compression problem raised in Aldous–Ross, *Entropy of some models of sparse random graphs with vertex-names*, §6 (2014; arXiv:1301.0337).

For every realizable bounded-degree local weak limit supported on finite components and infinite trees, write (a) for its finite-component root probability, (kappa=mathbb E[|C|^{-1}; |C|<infty]), and (d_infty=mathbb E[deg(o);|C|=infty]). The ordinary Shannon entropy of a uniformly relabeled deterministic shape has leading coefficient (1-kappa) on the (nlog_2 n) scale. Its sharp universal minimax excess coefficient over all sequences tending to this limit is
[
R=d_infty/2-(1-a).
]
The proof uses arbitrary finite graph lifts for the lower bound and an adaptive enumerative code for the upper bound. This coefficient equals the asymptotic cost of deleting edges to obtain bounded-size components in the stated support class. An upper bound for arbitrary bounded-degree graphs also implies first-order universality for hyperfinite sequences.

The paper additionally gives connected regular graph sources with indistinguishable local balls, even at mesoscopic radii, but different leading Shannon entropies; a precise local-star entropy inequality; and sharp finite minimax codes for dependent exchangeable edge-feature count distributions.

**Files:** [manuscript.pdf](manuscript.pdf), [manuscript.tex](manuscript.tex), [verification](VERIFICATION.md).

Scope: ordinary source Shannon entropy and prefix-code redundancy, not the distinct Bordenave–Caputo entropy of a local weak limit. The exact redundancy coefficient is not asserted for arbitrary cyclic infinite components. Coding constructions are information-theoretic, not runtime guarantees.
