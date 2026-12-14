# Two rare distances at any ramified quadratic metric place

Let $S$ consist of $n\ge5$ distinct points in the real Euclidean plane. A positive realized length is **rare** if at most $n$ unordered pairs have that length. Let $F\subseteq\mathbb R$ be a field containing all ratios of nonzero squared distances. For a noncollinear set, scale one squared length to one and let $\delta$ represent the Gram determinant of two independent site differences, up to squares in $F^\times$.

**Theorem.** Suppose $S$ is noncollinear, $F$ embeds by $\iota$ into a characteristic-zero complete discretely valued field $K$ and
$$
                      L=K(\sqrt{-\iota(\delta)})
$$
is a quadratic **field** extension of ramification index two. Then $S$ determines at least two distinct rare lengths. The residue field may be finite or infinite, of any characteristic. There is no relation required between the residue characteristic and $n$, and equilateral triangles are allowed. Collinear sets have this conclusion without a field hypothesis.

The [earlier local ramification argument][norm] already gives the norm-level calculation and the deepest-level degree bound. Its subsequent steps treat selected residue and metric cases. Here the [forest reduction][forest] and the [whole-matching theorem][matching] let us stop at the deepest level, dispensing with those restrictions for $n\ge5$. This is a synthesis for ramified places; it gives no assertion for arbitrary split or unramified places and does not settle the unrestricted planar problem.

## Proof

On a line, orient pairs from left to right. At each length there are at most $n-1$ pairs, and at least two lengths occur. Now assume noncollinearity.

**Gram coordinates.** After normalization put the chosen pair at $(0,0),(1,0)$. Squared distances and hence inner products of all differences belong to $F$ by polarization. Choose a nonhorizontal site and let $\delta_0$ be its squared vertical coordinate. This is positive and in $F$, being its squared norm minus the square of its horizontal coordinate. Inner products against that site and the horizontal unit vector now give coordinates $(x_i,\sqrt{\delta_0}y_i)$ with $x_i,y_i\in F$. The chosen two basis differences have Gram determinant $\delta_0$; a new independent pair changes it by the square of an invertible basis determinant over $F$. A rescaling of the squared metric by a ratio of squared lengths also changes it by a square. We may therefore take $\delta=\delta_0$.

Put $w_i=\iota(x_i)+\sqrt{-\iota(\delta)}\,\iota(y_i)$. The norm $N=N_{L/K}$ of $w_i-w_j$ is exactly the image of the normalized squared distance. In particular local points are distinct and equal real lengths give equal norms.

**Valuations and residues.** Normalize each valuation to have value group $\mathbb Z$, so $v_L|_{K^\times}=2v_K$. Set $v(0)=+\infty$. Choose a uniformizer $\pi$ of $L$. Since $\pi\notin K$, the pair $1,\pi$ is a basis of $L/K$ and
$$
 v_L(a+b\pi)=\min(2v_K(a),2v_K(b)+1),\qquad a,b\in K,
$$
by the opposite parities of finite terms. Write $\pi^2=A+B\pi$. The same formula gives $v_K(A)=1$, $v_K(B)\ge1$. Thus the conjugate $\bar\pi=B-\pi$ also has valuation one. The displayed minimum applies equally to conjugates, and hence
$$
                      v_K(Nw)=v_L(w)\qquad(w\ne0).                \tag{1}
$$
Indeed $2v_K(Nw)=v_L(w)+v_L(\bar w)$. Every integral $a+b\pi$ has $a,b$ integral in $K$ and reduces to the residue of $a$, as does its conjugate. Thus both fields have the same residue field $k$, on which conjugation acts trivially.

Multiply all $w_i$ by one common power of $\pi$ large enough to make them integral, scaling the squared colors by the same nonzero norm factor. Denote the resulting points by $z_i$. Let
$$
                        J=\max_{i\ne j}v_L(z_i-z_j).
$$
This is finite and nonnegative. Group sites by their residue modulo $\pi^J$. There is a within-group pair, and every such pair has difference valuation exactly $J$. By (1) every real length occurring within a group occurs **only** within groups, with the same $J$ even across different groups.

**One color.** In each group subtract a representative and divide by $\pi^J$, then reduce to $k$. These site digits are distinct within that group by maximality of $J$. For any length at this deepest level let $c=N(z_i-z_j)$ be its common scaled squared color. If digits $u,v$ realize the length, then
$$
                 (u-v)^2=\operatorname{res}\!\left(c/N(\pi)^J\right).
$$
The quotient is a unit by (1), and the equality follows by reducing the norm of $(z_i-z_j)/\pi^J$ using trivial residue conjugation. For each fixed $u$, the displayed equation permits at most two values $v$ in **any** field. Each site therefore has at most two neighbors of this length, all in its own group. Summing degrees over all sites shows the entire real length has at most $n$ pairs.

**Conclusion.** Suppose there were fewer than two rare lengths. By [2199][forest] the entire diameter graph would be a forest, so its positive diameter length would be rare and the sole rare length. All within-group pairs must therefore be diameters by the preceding bound. Conversely every diameter is within a group by (1), since at least one such pair exists. The diameter graph is exactly a disjoint union of cliques. Acyclicity leaves only edges and isolated vertices, excluded by [2072][matching]. This proves the theorem.

## Exact inputs and replay

All three links point to one public revision, with Git blob IDs:

* [Norm-level antecedent][norm]: `c0e1a926208f5a0c2230418c3abb542155b4c363`.
* [2199][forest], cycle exclusion for $n\ge5$: `07d42671dd6bd3822dadc42f81fceb5f7aac324d`.
* [2072][matching], whole diameter matching including isolates: `78337e0a42ee2ac2cb0371460e859f400de7867f`.

Run **python3 -IB verify.py** with Python 3.10+ and compare [replay.txt](replay.txt). The [script](verify.py) checks the valuation and normalized residue identities in integer models $L=\mathbb Q_p(\sqrt p)$ for several primes and the degree bound in small prime and non-prime residue fields. It also exhausts small grouped digit configurations in characteristic three. These checks do not substitute for the proof. No historical priority or external-review claim is made.

[norm]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-grid/rare-distance-local-ramification.md
[forest]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-convex-lattice/pure-diameter-matchings-all-orders-2072/theorem.md
