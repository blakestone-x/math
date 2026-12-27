# From a list of vectors to sharp graph counts and quantitative pins

**Conditional research draft · 27 December 2026.** The list reduction is elementary. Subsequent steps use [the pin inverse argument](pin-inverse.md), [the all-tree theorem](all-trees.md) or [box iteration](log-doubling.md) as indicated, with their assumptions. These include specified proofs of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the proposed polylogarithmic pin theorem of [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). The graph result uses the repository's dense drawing input as well. These arguments remain subject to independent verification.

Write $P\subset\mathbb R^2$, $n=|P|$, $L=\log(2n)$, $S(P)=\sum_{x\in P}D_x(P)$ with positive distances, and $\kappa=1+\log(|P-P|/n)$. Fix $0<\epsilon<1/2$. Suppose some list of $O(n L^{1/2-\epsilon})$ **vectors** accounts for all but $O(n^2 L^{-\epsilon})$ ordered pairs by their differences. We allow a fixed positive fraction satisfying the condition in its own units. No initial field, grid or denominator restriction is imposed.

## 1. Conclusions

1. For every fixed connected simple graph $G$ with $v$ vertices and $k$ bridges, its distinct edge-length records on labeled injective drawings satisfy
$$
           |\mathcal D_G(P)|\gg n^{v-1} L^{-k/2}.                           \tag{1}
$$
For $k\ge1$, a matching upper bound by a fixed multiple forces a positive fraction in a bounded-parameter arithmetic box, hence with bounded additive doubling. The one-vertex case counts the empty record.
2. For some absolute finite $C$,
$$
                      S(P)\gg \frac{n^2}{\sqrt L\,\kappa^C}.               \tag{2}
$$
If the full difference set has size $O(n L^{1/2-\epsilon})$, this loses at most a fixed power of $\log\log(3n)$ beyond the conjectured order. The constants in these conclusions may depend on the list constants, $\epsilon$, the fixed fraction and, in (1), $G$. Equation (2) also holds with $1+\log(|P+P|/n)$ in place of $\kappa$ by the difference triangle inequality. Even with exceptional pairs one can use $\min(\kappa,1+\log L)$ in (2), by [trimming high-exception pins](degree-range.md) as explained in §6 of that note.

## 2. Repeated translations

Relabel the positive fraction. The vector condition persists in every subset of size at least a fixed positive fraction, with constant changes. Also its $\kappa$ increases by at most an additive constant.

Suppose $S(P)\le C_1 n^2/\sqrt L$ with $C_1$ fixed. Drop the exceptional pairs and the diagonal, and drop all listed vectors with fewer than
$$
                            t=n L^{-1/2+\epsilon/2}
$$
ordered representations in $P^2$. The additional cost is $O(n^2 L^{-\epsilon/2})$. Each remaining vector $d$ supplies at least $t$ different pins at its length, since the target of a translation $x\mapsto x+d$ is unique once $x$ is fixed. Choose just one vector at each surviving length. The pin-length pairs for different lengths are disjoint. Hence the surviving lengths number at most
$$
                            S(P)/t\le C_1 n L^{-\epsilon/2}.
$$
This is the short-list condition of [all bridge trees](all-trees.md), with lengths in place of vectors. The implication needs no assertion about distance multiplicities at individual pins.

## 3. Graph consequence

For $k=0$ use the [bridgeless theorem](../../beyond-bridgeless/dense.pdf). For $k\ge1$ assume an upper bound $C_2 n^{v-1}L^{-k/2}$ for the target count. It suffices to find a fixed positive fraction with pin sum at most a fixed multiple of its conjectured scale. Then §2 and the short-list case of [all bridge trees](all-trees.md) give both conclusions of (1). When the upper bound with $C_2=1$ fails the lower bound already holds.

Use the good roots of [box localization §3](box-local.md) for all components left after deleting bridges, all incoming attachments, and the full set as initial reservoir. Each good root in a component of order $w$ gives $\gg_G n^{w-1}$ distinct records with all other attachments in any prescribed pool of at least $n/4$ points, even avoiding boundedly many vertices. Singletons have one record. The good roots form a set $V_0$ of size at least $0.9n$. For $1\le j\le k$ put
$$
          V_j=\{x\in V_{j-1}:D_x(V_{j-1})\ge Hn/\sqrt L\}
$$
for a sufficiently large fixed $H$. If some step loses at least $n/(4k)$ points, these lost points have the desired pin sum into themselves. Otherwise every pool has size at least $n/2$.

In the latter case root the bridge tree at an arbitrary component, choose an attachment as root vertex and place it in $V_k$. Draw the component with the remaining attachments in $V_k$. From each next attachment in $V_j$ one has at least $H n/(2\sqrt L)$ different bridge lengths to $V_{j-1}$, even after excluding previously used points. Use the chosen endpoint as root of the next component with pool $V_{j-1}$. Every root is good, and every depth is at most $k$. Fix one realization for each partial record and extend it, so distinct choices differ on labeled coordinates. This yields at least $c_G H^k n^{v-1} L^{-k/2}$ records since there are $k+1$ components. Choosing $H$ in terms of $C_2,G$ contradicts the assumed upper bound. This proves the reduction.

## 4. Pin consequence and the degree of the first box

For (2) we can assume $S(P)\le n^2/\sqrt L$. Apply §2 and [pin inverse](pin-inverse.md) with box exponent $1/1000$. The large-pin alternative suffices. The other gives a positive fraction in a Price box of parameter $T\le 2L^{1/1000}$ and degree $d=O((\log L)^2)$. Relabel again. Log sizes are comparable throughout. We explain the bound
$$
                               d\ll(2+\kappa)^7.                           \tag{3}
$$
If $\kappa$ exceeds a sufficiently small positive power of $L$, (2) with an increased absolute exponent follows already from Zou. Otherwise Price (5.3) gives a proper progression of rank $r\ll(2+\kappa)^7$ and size $\ge n\exp(-O((2+\kappa)^7))$ inside $2(P-P)$. Its largest symmetric width $M$ satisfies $\log M\ge L/(2r)$ for large $n$. Let $\beta\ne0$ be the step there. In the box with fractional ideal $\mathfrak a$, there is an integer $q\le e^{4T}$ with $q\beta\in\mathfrak a$, since $\beta\in 2(P-P)$. Hence $|N\beta|\ge e^{-4dT} N\mathfrak a$. But $M\beta\in2(P-P)$ too, so
$$
                 M^d |N\beta|\le 4^d\prod_\sigma R_\sigma
                                       \le 4^d n e^T N\mathfrak a.
$$
This proves (3) since $dT=o(L)$. The degree estimate uses the same box for the step and the endpoint. It does not require the two to have equal clearing denominators.

Use the [degree range check](degree-range.md) for [log doubling](log-doubling.md). It permits the one-step argument and terminal localization uniformly for $d\le T^{c_*}$ with an absolute $c_*>0$. Thus the stopping threshold there can be taken to be $C_*(2+\kappa)^{C_*}$ by (3), increasing the constant for all restrictions of relative size at least $1/2$. Field degrees never increase. Equivalently, first prove the assertion with a loss polynomial in $2+d+\kappa$ and then use (3). In the trivial large-$\kappa$ case take the positive power of $L$ small enough that the polynomial threshold in the other case is below $L^{1/300}$. If the initial parameter is smaller than this threshold, enlarge it and use terminal localization immediately. The iteration and the sum of the point losses are those of [log doubling §6](log-doubling.md). This gives (2).

## 5. A sharp pin consequence over an imaginary quadratic field

Suppose the points lie up to direct similarity in an imaginary quadratic field $F$. In addition to the vector-list hypothesis assume the [one-sided residue bound (2)](cluster-lemma.md) with the ideal generated by their differences in $F$. Then we obtain
$$
                              S(P)\gg n^2/\sqrt L.                          \tag{5}
$$
There is no bound on the original denominators or on the magnitudes of coordinates. The same conclusion holds when the vector-list hypothesis is replaced by the short-list condition on lengths itself. This argument does not need the variable-degree extension in §4.

To prove it take the initial box of §4. If the subset obtained is collinear the conclusion already follows. Otherwise the field $K$ of that box contains $F$, because a nonreal ratio of two differences belongs to both fields and generates $F$. We claim $K=F$. In the embedding space the points lie in a translate of a real subspace of dimension at most two. Indeed subtract a reference point and divide by any fixed nonzero difference. The results lie in $F$ and hence in the rational span of a basis of two elements. Multiplication back by the difference acts linearly on embeddings.

Take the most frequent denominator $q\le e^T$, clear this slice and divide each archimedean coordinate by $q R_\sigma$. There are at least $ne^{-T}$ such points in a ball of radius $\sqrt d$. Distinct points have separation at least $(ne^{T+dT})^{-1/d}$ by the ideal norm bound. Planar packing therefore gives
$$
               ne^{-T}\ll d n^{2/d}\exp(2T/d+2T).
$$
For $d\ge4$ this is impossible since $T=o(L)$ and $d=O((\log L)^2)$. Since $2\mid d$, we have $K=F$. The similarity multiplier is then a field scalar, by evaluating it on one difference. Passing to a fraction can only shrink the ideal generated by the differences, hence can only decrease the unnormalized counts of distinct ordered pairs meeting each congruence. The off-diagonal probabilities increase by at most a fixed factor. Apply [the cluster result](cluster-lemma.md) to obtain (5).

There is also a version for a larger difference set when the field coordinates have controlled height. Suppose the same local condition holds, and with $\mathfrak b$ generated by the differences, all nonzero $v\in P-P$ have $N((v)\mathfrak b^{-1})\le n^B$ for fixed $B$. It suffices that $\kappa\le L^\chi$ for the absolute $\chi>0$ of [finite degree §2](finite-degree.md). For a reference difference $v_0\ne0$, the lattice $\mathfrak b/v_0$ contains $\mathcal O_F$ with index $q=N((v_0)\mathfrak b^{-1})\le n^B$. Consequently $qv/v_0$ is integral for every difference $v$, with both conjugate magnitudes at most $n^{3B/2}$ by the norm bounds. Translate and rescale accordingly. The proof of [finite degree §§2–5](finite-degree.md) in degree two now gives either a collinear positive fraction, a pin count above the desired scale, or a positive fraction in a box over $F$ with parameter $O(L^{20\cdot 10^{-5}})$. A descent to a proper subfield is collinear. Apply the cluster result as above. This proves (5) in this range as well.
