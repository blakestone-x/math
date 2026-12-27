# Exact finite minimax characterization of deletion-robust graph detection by partial stochastic dominance

27 December 2026. Prior-derived structural companion to the full polynomially separated sublogarithmic gap and near-linear biclique transition. No new theorem claimed about classical order couplings or optimal transport. Mathematical and external-priority review required.

## 1. Source and statement

Dor Elimelech and Wasim Huleihel, *Robust Detection of Planted Subgraphs in Semi-Random Models*, IEEE TIT72(9) (2026), 6976–6992, DOI10.1109/TIT.2026.3705301; exact accessible arXiv:2508.02158v2 §2 Eqs(1)–(6), https://arxiv.org/pdf/2508.02158v2. Their Proposition 1, p18 Eq(50), lower bounds robust minimax risk by full-template containment probability under the null. We give an exact finite characterization in the arbitrary planted-shape model, using a classical partial-dominance duality. It holds for every n, every deterministic or random planted shape law and all p,q∈[0,1] (where the distributions are defined), with their unbounded randomized deletion adversaries. No claim of computational efficiency polynomial in n.

Let Q denote pre-adversarial null distribution on labeled simple graphs on [n], and let P denote the distribution of just the protected retained planted edges with every non-planted edge deleted. Under the source model Q=G(n,q), and P is uniform labeled planted template Γ with independent p-thinning, no background. Let H∼P,G∼Q. Write H≤G for edge containment on the common labeled vertex set, U increasing if H∈U,H≤G implies G∈U. Then
$$
 R^*
 =1-\max_{U\text{ increasing}}\bigl(P(U)-Q(U)\bigr)
 =\max_{\pi\in\operatorname{Cpl}(P,Q)}
       \pi\{H\le G\}.                                         \tag{1}
$$
An optimal deterministic increasing test exists. A least-favorable randomized adversarial pair exists, with the alternative simply deleting all background; the optimal risk equals one minus their total variation distance. Randomizing the detector does not improve the minimax risk. One may restrict to unlabeled graph types for invariant P,Q without changing the value.

The second equality is a classical finite version of partial stochastic dominance (quantitative Strassen), not new probability theory. Explicit prior: Takashi Kamihigashi and John Stachurski, *Partial Stochastic Dominance via Optimal Transport*, Operations Research Letters48 (2020),584–586, DOI10.1016/j.orl.2020.07.003, author PDF https://johnstachurski.net/pdfs/partial_sd.pdf and arXiv:2409.19876, Eq(2) introduces the optimal ordered-coupling probability. A much older exact upper-set formulation is Rüschendorf, *Fréchet Bounds and Their Applications*, Theorem 5(a) Eq(17), reproduced from Strassen/Kellerer. Ordinary monotone coupling theorem is Strassen (1965). We supply a complete finite proof for this application, without requiring any topological or regular-measure assumptions.

## 2. Reduction to increasing tests

For an arbitrary deterministic rejection set A in the finite graph space, define its upward closure
$$
 \uparrow A=\{G:\exists H\in A,\ H\le G\}.
$$
The worst-case null rejection probability is exactly Q(↑A): a deletion adversary can produce rejection iff the pre-adversarial graph contains at least one graph in A, and when one exists it may choose a deterministic witness. The adversarial alternative can always output its protected graph with no background, so its worst-case acceptance probability is at least P(A^c).

Replacing A by U=↑A leaves worst-case null rejection unchanged, since ↑U=U. For the increasing set U the worst-case alternative acceptance equals P(U^c): every allowed alternative contains its protected output, so if the latter is already in U no alternative deletion output can escape U, and the minimal protected output is always feasible. Hence
$$
 R(A)\ge Q(\uparrow A)+P(A^c)
       \ge Q(U)+P(U^c)=R(U).
$$
The independent supremum over the two adversaries splits the two error terms, so these identities directly hold for the source risk. Minimizing over increasing U gives first formula (1). The finite space guarantees existence of a maximizing U. No monotone likelihood ratio assumption is needed.

This argument works equally if the alternative is allowed to add edges within the planted template, since all permissible outputs still contain the original protected retained graph and the minimal deletion-only output remains allowed.

## 3. Exact finite order-coupling duality

For any coupling (H,G) and increasing U, the event H∈U,G∉U implies H≰G. Therefore P(U)-Q(U)≤Pr(H≰G), giving one side of (1).

For completeness, use a finite directed capacitated flow network, with a source s, one left vertex for each possible H, one right vertex for each possible G, and sink t. From s to left H use capacity P(H); from right G to t use capacity Q(G). Connect a left H to right G by an arc of capacity 2 iff H≤G. The cut sending all left/right nodes to the sink has capacity1, so a minimum cut never crosses a capacity2 arc. For left set B on the source side, the right source-side set must contain ↑B. The cheapest such cut is therefore
$$
 (1-P(B))+Q(\uparrow B).
$$
By max-flow/min-cut the largest supported partial coupling mass equals
$$
 1-\max_B \bigl(P(B)-Q(\uparrow B)\bigr)
 =1-\max_{U\text{ increasing}}\bigl(P(U)-Q(U)\bigr).
$$
The equality follows because U=↑B gives P(U)≥P(B), and B=U gives equality in the other direction. A maximum flow supplies a nonnegative mass on ordered pairs with row totals≤P, column totals≤Q. The unmatched row and column total masses are equal; if positive, couple these residual normalized distributions arbitrarily and multiply by that remaining mass. This extends the partial coupling to a full coupling. The ordered mass of the resulting coupling cannot exceed the original optimum, since restricting any full coupling to the ordered pairs is a valid partial flow. Thus equality holds and a maximizing coupling exists. Capacities real do not affect the finite max-flow/min-cut theorem.

## 4. Least-favorable distributions and randomized tests

Choose a maximizing (H,G) coupling. Let O=H when H≤G and O=empty graph otherwise. Always O≤G, so the conditional distribution of O given G is an admissible randomized null adversary. The H marginal is the output of the fixed allowed alternative deleting all background. The outputs differ only on the event H≰G, of probability 1−R*. Consequently their marginal laws Q_O and P have TV≤1−R*. Any test, including randomized ones, has sum of errors on this fixed pair at least 1−TV≥R*. The already constructed increasing deterministic minimax test attains R* in the full adversarial model, so in particular cannot have error sum on this pair exceeding R*. Hence 1−TV=R*, the pair is least favorable, and randomized detectors do not lower the risk. This is an exact finite saddle, not merely a lower bound or an asymptotic interchange of infimum and supremum.

More generally the same argument works on any finite partial order with a least element, if null outputs can be any elements below its pre-adversarial state, and alternative outputs all lie above a measurable minimal state which is itself always attainable. The exact graph setting is the Boolean edge-lattice example.

## 5. Symmetry reduction and exact p=1 containment

If P and Q are invariant under a common finite group of order-preserving bijections, e.g. all simultaneous vertex relabelings, their coupling can be averaged under simultaneous action with unchanged ordered success probability. More specifically for the unlabeled graph quotient, let [H]≤[G] mean that some representatives satisfy edge containment; equivalently some relabeling embeds H as a non-induced spanning-vertex edge subgraph of G (isolated ambient vertices included). This is a partial order on isomorphism classes: transitive by aligning representatives, and if both embeddings possible edge counts equal, implying isomorphism. For any coupling of graph types, lift a successful ordered type-pair by choosing fixed comparable representatives then relabel both by a common independent uniform permutation; lift a nonordered type-pair by arbitrary representatives and the same uniform relabeling. The two lifted marginals are invariant and have their original type distributions, so equal P,Q. Ordered success probability is exactly that of the type coupling. Conversely projecting any labeled coupling can only increase ordered success, since every actual containment gives comparable types. Hence max ordered mass agrees between labeled and unlabeled spaces. Applying the flow theorem to types gives an optimal invariant increasing test. This is a finite exact reduction, not a polynomial-time algorithm in n.

For p=1, the protected graph is itself an entire uniformly labeled planted copy of Γ. An ordered coupling can succeed only when G contains Γ. Conversely on containment choose uniformly among Γ copies in G, and on noncontainment choose independent uniform copy in K_n. Under invariant null G(n,q), conditional uniformity of the successful copy follows by relabel invariance, so the chosen graph has exactly the correct P distribution. Thus
$$
 R^*={\mathbb P}_{G(n,q)}\{G\text{ contains }\Gamma\},\qquad (p=1). \tag{2}
$$
The increasing exact containment test attains it with zero type-II error under all alternative adversaries. This is a useful equality version of the source's Proposition1 at the noiseless endpoint (which source discusses in its examples/footnote, despite its main fixed model p<1). For 0<p<1, the ordered coupling compares the *random thinned* graph rather than the deterministic template and can be strictly stronger than full-template containment; the pattern matching argument in the accompanying biclique theorem exploits precisely this distinction.

## 6. Attribution and limitations

Direct source §2 and Proposition1 verified; conventional exact searches for source title plus Strassen/order coupling and monotone test did not find an explicit full finite minimax identity, but priority remains provisional. Source Appendix E itself uses relabel symmetry coupling for the full-template lower bound, fully credited, not the optimizing partial-dominance formulation. Prior order-coupling duality and partial stochastic dominance credited above. This note is an application of those known mathematical principles to the actual source's adversarial model, not a new standard duality theorem. It complements rather than separately counts the earlier source-gap resolution. No publication, new general complexity claim, or external acceptance.