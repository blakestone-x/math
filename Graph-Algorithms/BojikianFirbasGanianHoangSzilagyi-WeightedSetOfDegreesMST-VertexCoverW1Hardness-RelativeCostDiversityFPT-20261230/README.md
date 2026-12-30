# Edge-weighted degree-list spanning trees: vertex-cover hardness and relative-cost tractability

The weighted case of Set of Degrees MST parameterized only by vertex cover is W[1]-hard, answering the open question in Bojikian–Firbas–Ganian–Hoang–Szilágyi, IPEC 2026 §7. The result holds for nonnegative integer weights bounded by graph order, a supplied cover inducing a star, and every outside vertex of input degree two and required tree degree one.

The same variance-cancellation reduction proves W[1]-hardness of minimum-cost generalized bipartite factor with singleton degree-one requirements on the large side, parameterized by the size of the opposite side.

A complementary algorithm is FPT by cover size plus the number of distinct relative outside edge costs, even if absolute baselines and cover-internal weights are arbitrary. It uses homogeneous weighted types, cycle shifting, exact forest minimization, and optimal baseline-to-role assignment.

- [Paper (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Finite diagnostics](verify.py) and [log](verification.log)
