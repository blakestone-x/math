# The universal size bound for optimal local realizers is false even for irredundant, saturated realizers of dimension three

## Statement and scope

Hodor and Sordyl, *Local dimension of a Boolean lattice*, arXiv:2512.10413v1 (11 December 2025), https://arxiv.org/html/2512.10413v1, §1.4 Conjecture 3 states, as written, that a function of the ordinary dimension bounds the size of **every** local realizer whose frequency is the local dimension. We disprove this universal formulation. The counterexample cannot be dismissed by deleting duplicate, singleton, or redundant partial linear extensions: every order is necessary, every vertex already occurs exactly the optimal number of times, and ordinary and local dimension are both three.

There is an important distinction between that literal universal quantifier and the possible intended existential formulation, in which every poset is merely required to *admit some* optimal-frequency local realizer of bounded size. The latter is not disproved here. Indeed the examples below admit a size-three full realizer. A public December 18, 2026 attempt, https://isitsolved.com/journal/2612.01603/conjecture-3-local-dimension-of-a-boolean-lattice-exact, explicitly studies the existential formulation (minimum number of PLEs at optimal frequency) and gives small-instance evidence, not a resolution; we credit that distinction. The present note diagnoses the literal universal statement in the original primary source, not the existential problem.

## Construction

A partial linear extension (PLE) is a linear extension of a poset restricted to a subset. A local realizer is a family of PLEs covering every comparable pair in its prescribed order and every incomparable pair in both orders. Its frequency is the largest number of PLEs containing any one vertex; local dimension is the minimum possible frequency. Ordinary dimension is the minimum size of a realizer consisting of full linear extensions. A family is inclusion-irredundant if deleting any member destroys the local-realizer property.

For every $m\ge2$ let $S$ be the standard example $S_3$ on elements $a_1,a_2,a_3,b_1,b_2,b_3$, where $a_i<b_j$ exactly when $i\ne j$, with no other distinct comparable pairs. Let $A_m$ be an antichain of $2m$ new elements $x_1,y_1,\ldots,x_m,y_m$. Form the ordinal sum $P_m=S\oplus A_m$, placing every element of $S$ strictly below every element of $A_m$.

For each $i=1,2,3$ define a full linear extension $L_i$ of $S$ by first listing both $a_j$ with $j\ne i$ in index order, then $b_i$, then $a_i$, then both $b_j$ with $j\ne i$ in index order. Every such list respects the comparabilities of $S$. The ordered incomparable pair $b_i<a_i$ occurs in exactly $L_i$: in each other extension $a_i$ is in the early group and $b_i$ in the late group. For any two $a$-vertices, the extension indexed by one puts that vertex later than the other, and the extension indexed by the other reverses this. Likewise for two $b$-vertices, each one's own extension puts it earlier. Thus the three lists realize $S$.

The ordinary dimension of $S$ is three, since a full linear extension cannot reverse two critical pairs $(a_i,b_i),(a_j,b_j)$: if it did, $a_j<b_i<a_i<b_j<a_j$ in that order by the prescribed cross comparisons, a contradiction. Its local dimension is also three. Indeed if a local realizer has frequency at most two, every pair of distinct $a$-vertices, being incomparable, must occur together in two distinct PLEs, with opposite orders. Hence all three $a$-vertices have exactly the same two PLE membership sets. The incomparable critical pair $a_i,b_i$ must occur in both these PLEs, so every $b_i$ also belongs to both. These would be two full linear extensions realizing $S$, impossible. The upper bound follows from the displayed three full extensions.

Ordinary dimension and local dimension are monotone under restriction to an induced subposet, by restricting each original order and deleting repetitions and empty orders if needed. Therefore both are at least three for $P_m$. They are at most three: extend $L_1$ and $L_2$ by mutually opposite full antichain orders, and extend $L_3$ by any full antichain order, always appending the antichain after $S$. This is a full realizer of size three. Consequently
\[
 \dim(P_m)=\operatorname{ldim}(P_m)=3. \tag{1}
\]

Now instead use the following family $\mathcal F_m$:
- $L'_1$ is $L_1$ followed by $x_1,y_1,x_2,y_2,\ldots,x_m,y_m$.
- $L'_2$ is $L_2$ followed by $x_m,y_m,x_{m-1},y_{m-1},\ldots,x_1,y_1$.
- Keep $L_3$ on $S$ alone.
- For each $i=1,\ldots,m$, use the two-vertex PLE $R_i$ with $y_i<x_i$.

All are genuine PLEs: the first two respect the ordinal sum and all $S$ comparisons, and the two-vertex orders are on incomparable pairs. The original $S$ pairs are realized because each of the three original extension restrictions remains. Cross pairs from $S$ to $A_m$ appear in their prescribed order in both $L'_1,L'_2$. Any antichain vertices from distinct index pairs appear in opposite orders in $L'_1,L'_2$, because the pair-block order reverses. The intra-pair order $x_i<y_i$ occurs in both long extensions, and its reverse occurs in $R_i$. These exhaust every possible pair, so the family is a local realizer.

Each vertex of $S$ occurs exactly three times, and each antichain vertex occurs exactly three times (the two long extensions and its own two-vertex PLE). By (1) its frequency is optimal and every vertex is saturated at that optimum. The orders are distinct, none has size one, and each is indispensable: removing the order inherited from $L_i$ removes the unique reverse order $b_i<a_i$; removing $R_i$ removes the unique reverse order $y_i<x_i$. In particular no list can be discarded even if we do not insist on preserving optimal frequency.

Thus at fixed ordinary dimension three we have an inclusion-irredundant, completely saturated optimal-frequency local realizer with
\[
                         |\mathcal F_m|=m+3\longrightarrow\infty.
\]
No function of ordinary dimension bounds every such local realizer. In particular the literal Conjecture 3 fails already under these added restrictions. The construction does not refute a function bounding the minimum possible size of an optimal local realizer: for $P_m$ that minimum is exactly three, by the full realizer built earlier and the local dimension lower bound.

## References and scope

The exact source is Hodor–Sordyl, arXiv:2512.10413v1, §1.4 Conjecture 3 and Theorem 4. Their Theorem 4 concerns a different family and gives a superlinear necessary lower bound for a size function under the proposed conjecture. That theorem is not contradicted. Neither the earlier Boolean-lattice result nor the separate conjectures on asymptotic local dimension of Cartesian powers are challenged by this example. This is a correction to the explicit universal quantifier, strengthened to rule out the natural repair of simply requiring irredundant families. We make no claim against the existential minimum-cardinality formulation. Fresh 07:28 UTC WRS 14,045 and AIRR 5,360 full-record local dimension, local realizer and Hodor–Sordyl aliases returned zero exact related records. Targeted current literature found the cited Dec18 attempt explicitly treating the existential reinterpretation, which remains outside our assertion. Prior, discovery and Director all independently cold HARD on the 7,093-byte mathematical proof, including the dimension-three lower bound, saturated membership counts and unique essential ordered pairs. Frozen after these reviews; scoped current screening, no universal priority claim.
