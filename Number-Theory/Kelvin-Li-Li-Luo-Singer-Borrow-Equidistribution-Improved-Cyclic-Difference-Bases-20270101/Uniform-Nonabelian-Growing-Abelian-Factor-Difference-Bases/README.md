# Uniform optimal difference bases in nonabelian extensions

**Source-relative theorem.** Let finite groups $G_n$ have normal abelian subgroups $W_n$ and abelian quotients $Q_n$, with both orders tending to infinity and $|Q_n[2]|/|Q_n|\to0$. The minimum size of a set $A\subseteq G_n$ with at least $g$ ordered representations $xy^{-1}=z$ of every $z\in G_n$ is
$
\eta_g(G_n)=(1+o(1))\sqrt{g|G_n|}
$
uniformly for $1\le g\le |G_n|$. The proof also gives the same conclusion for any fixed-length subnormal tower whose abelian factor orders all grow, provided the top quotient has asymptotically negligible involution fraction.

This addresses [Li–Li–Luo Question 6.5](https://arxiv.org/html/2612.50646v1) (odd-order groups) for a substantial nonabelian class, including growing-kernel/growing-quotient metabelian extensions, Heisenberg groups over growing odd finite fields, and odd extraspecial groups whose abelian quotient order grows. It does **not** settle the full question for arbitrary odd-order groups.

## Mechanism and prior

- Exact multiplicative lift through arbitrary quotient sections: $(t(u)a)(t(v)b)^{-1}=t(u)ab^{-1}t(v)^{-1}$. No commutativity, centrality, homomorphic section, or splitting needed for this identity.
- Fixed external difference systems in kernel and quotient lift through arbitrary extensions. Source external systems for abelian groups are established by Lemma 4.1.
- Use a growing cyclic quotient to colour and repair an interval, or a fixed large elementary abelian quotient to colour and repair a subgroup. The repairs can use nonabelian subgroups via the classical Kozma–Lev bound. No kernel/quotient balance condition.
- Independent **left** translations preserve cross-products. The source Section 5 collision control and large-multiplicity concentration extend to multiplicative differences by using inverse targets and the permutation $x\mapsto z^{-1}x$. These probabilistic methods are source prior, not new estimates.
- Earlier same-source [Singer-borrow companion](https://github.com/blakestone-x/math/tree/5165e9260670c03fd3ca97e6aebaf737ab37448a/Number-Theory/Kelvin-Li-Li-Luo-Singer-Borrow-Equidistribution-Improved-Cyclic-Difference-Bases-20270101) resolves a distinct cyclic borrow question, not this nonabelian result.

[Nine-page paper](paper.pdf) · [Editable LaTeX](paper.tex). Run `node checker.js` to reproduce finite transfer identities; the checker does not prove the asymptotic theorem. VERIFICATION.md records the mathematical reviews and exact primary/priority checks. No external peer review or formal-proof certification claimed.
