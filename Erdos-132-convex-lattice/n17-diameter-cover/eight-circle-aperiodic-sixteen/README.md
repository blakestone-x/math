# Eight cocircular points: aperiodic angle difference set of size sixteen

**Proposition.** Suppose a planar set determines at most eight distinct positive distances and contains eight points B on a circle. Let A be their normalized angle set in \(\mathbb R/\mathbb Z\). If \(A-A\) is aperiodic and has size sixteen, then the only possible point off the original circle is the center.

This excludes the size-sixteen aperiodic eight-circle branch for [Erdős–Pach #132](https://www.erdosproblems.com/132). The 17-point rarity assumption yields at most eight lengths by the standard diameter bound and pair count. By the prior nine-circle exclusion, a putative counterexample with these eight anchors would need nine points off their circle. The present packet does not exclude aperiodic difference sets of size seventeen.

## 1. Restricting the angle set by the size-sixteen inverse theorem

A periodic set here means one with a nontrivial translation stabilizer. Translate A to contain zero and set \(G=\langle A-A\rangle\), the subgroup it generates in the circle group. Use [Grynkiewicz, Iterated Sumsets and Subsequence Sums, Theorem G](https://arxiv.org/pdf/1709.09285#page=10), including the alternatives continued on [the next page](https://arxiv.org/pdf/1709.09285#page=11), on the pair \((A,-A)\). The sumset size is exactly the sum of the two summand sizes, its stabilizer is trivial, and it generates G by choice. The differences are symmetric under negation and contain zero. Their even size forces the unique nonzero order-two circle element \(\eta=1/2\) to lie in \(A-A\).

We check each alternative of the theorem:

- **(i)** None of the elementary pair types in the conclusion applies. Types I, V, VI, VII require a summand of size at most three, whereas types II and IV have sumset size \(|A|+|-A|-1=15\). Type VIII requires a subgroup \(C_2\oplus C_2\), impossible in the circle group. The elementary type that gives a full coset is periodic.
- **(ii)** The ambient group has order at most eighteen and at least seventeen (order sixteen would make the difference set the whole group). Order seventeen is impossible because it has no involution. Thus \(G\) is the order-eighteen circle subgroup.
- **(iii)** A would lie in an arithmetic progression of length at most nine. The antipodal difference is then a nonzero multiple \(j d\) of the step with \(|j|\le8\). That step must have finite order at most \(2|j|\le16\). If its order is below sixteen it cannot contain all sixteen differences; if its order is sixteen those differences fill a subgroup, contrary to aperiodicity.
- **(iv)** The subgroup H has order two, so \(H=\{0,\eta\}\). From \(|A|=8\) the theorem's parameter \(r_A\) equals 3, as does \(r_B\) for the other summand. This gives the two one-parameter forms
  \[
     A=\{\epsilon\eta\}\ \cup\ (y+H)\ \cup\ (2y+H)\ \cup\ (3y+H)\ \cup\ \{4y\},
        \qquad \epsilon\in\{0,1\},
  \]
  after translation, with the order of \(y+H\) at least 9.
- **(v)** Write h for the subgroup order and r for \(r_A\); the displayed A in that case has size \(rh=8\), with quotient positions \(0,y,\ldots,ry\) distinct and quotient step order at least \(2r+1\) because \(r_A=r_B\). If \(r\ge2\), the last position is a full coset. Subtracting each of the other occupied positions from that full coset fills the difference cosets at \(0,y,\ldots,ry\); reversing differences fills their negatives. These are every possible quotient difference, making \(A-A\) periodic. If \(r=1\), then \(h=8\): A is one singleton beside a coset of size seven. The seven-element coset gives all eight subgroup differences by pigeonhole, and the two opposite cross-difference cosets contribute seven each, for a total of 22 instead of 16.
- **(vi)** The designated sum of the two slices has a unique representation as a sum of occupied quotient positions. Therefore it constitutes the entire one possibly incomplete coset of \(A-A\), since the theorem makes the complement of that slice H-periodic. It must in fact be incomplete, since otherwise \(A-A\) would be periodic. Symmetry under negation forces its quotient position \(\sigma\) to satisfy \(\sigma=-\sigma\). If \(\sigma=0\), the quotient difference has one representation for every occupied quotient element, at least two because H is proper and \(A-A\) generates G. If \(\sigma\ne0\), reversing any representing ordered pair produces a second representation of the same order-two difference. Both contradict uniqueness.

Thus only the finite order-eighteen branch and the two endpoint-family branches survive the inverse theorem.

## 2. Finite branch: eight vertices of a regular eighteen-gon

The sixteen signed differences in the order-eighteen group omit exactly one pair \(\pm m\) with \(1\le m\le8\); neither zero nor the antipodal difference is omitted. In particular the anchors already realize all eight *other* chord lengths of the regular eighteen-gon. Denote their squared values by \(D_m\). There is no new length available.

For each missing chord label m, choose every triple \(i<j<k\) from the full eighteen vertices and every ordered triple \(u,v,w\) from \(D_m\), allowing repetitions. There are \(\binom{18}{3}8^3=417,792\) assignments per label. With \(z_i=\exp(2\pi i\,i/18)\), the squared distance to vertex i is \((x-z_i)(y-\bar z_i)\), where \(x=P_\mathrm{geom}\), \(y=\overline{P_\mathrm{geom}}\). Subtracting the prescribed squared distances gives a nonsingular two-by-two linear system since three distinct circle vertices are noncollinear. Then impose the absolute value of the distance to the first anchor. Every actual candidate also has at least eight old incidences even in the full polygon, since all eight of its incidences to the given anchors must be old.

The checker uses a finite-field prefilter with prime 379 and root 40 of order 18. This substitution defines a ring map on \(\mathbb Z[\zeta_{18}]\). The reduced determinant is checked nonzero at every anchor triple, so the Cramer coordinates reduce correctly, and the old lengths and zero have distinct residues. An absolute-distance failure or fewer than eight old incidences in the modular full polygon cannot reject a real candidate, since equality of an actual distance to an old length is preserved by reduction. Every retained assignment is then reconstructed *exactly* with cyclotomic BigInt arithmetic, and the absolute equality and circle/center identities are tested exactly. The center is handled separately in the conclusion.

| Missing chord label m | Pass absolute modular check | Also ≥8 old modular incidences | Exactly on circle | Exact center | Other off-circle candidates |
|---:|---:|---:|---:|---:|---:|
| 1 | 11,094 | 9,006 | 8,190 | 816 | 0 |
| 2 | 11,346 | 9,006 | 8,190 | 816 | 0 |
| 3 | 9,450 | 8,190 | 8,190 | 0 | 0 |
| 4 | 11,274 | 9,006 | 8,190 | 816 | 0 |
| 5 | 11,274 | 9,006 | 8,190 | 816 | 0 |
| 6 | 11,706 | 9,006 | 8,190 | 816 | 0 |
| 7 | 11,310 | 9,006 | 8,190 | 816 | 0 |
| 8 | 11,166 | 9,006 | 8,190 | 816 | 0 |

These are labeled rows, not distinct points. In fact the checker gives no noncentral off-circle candidate even before asking that the eight anchor vertices form a mask with the assigned chord spectrum. This is strictly a necessary-condition exclusion and requires no vertex-mask enumeration.

## 3. The two endpoint families

Let \(\theta=2\pi y\), \(Y=\exp(i\theta)\). Replacing y by \(y+\eta\) changes none of the displayed anchors (the interior cosets contain both antipodes and the far endpoint is \(4y\)); after reflection choose \(0<\theta<\pi/2\). A quotient step of order at least 9 means \(Y^{2d}\ne1\) for \(1\le d\le8\). In complex notation the eight anchors are
\[
       (-1)^\epsilon,\quad \pm Y,\quad \pm Y^2,\quad \pm Y^3,\quad Y^4.
\]
Their old squared chord lengths are exactly
\[
       4,\quad 2\pm(Y^j+Y^{-j})\ \ (j=1,2,3),\quad
       2-(-1)^\epsilon(Y^4+Y^{-4}).
\]
Indeed quotient differences at positions \(0,\pm y,\pm2y,\pm3y\) contribute full antipodal cosets, and the remaining two opposite residues are the endpoint differences; all nine quotient positions \(0,\pm y,\ldots,\pm4y\) are distinct. Again there is no new distance available.

Assign any of the eight old squared values to each of the first three anchors \((-1)^\epsilon,Y,-Y\); all three are distinct so Cramer's rule applies. Let the anchor coordinate polynomials be \(a_i=Y^4 z_i,\ b_i=Y^4\bar z_i\), and let \(W_u\) be the old squared values scaled by \(Y^4\). Using coordinates \((P/\Delta,Q/\Delta)\), the absolute and further-old conditions are
\[
\begin{split}
 (Y^4P-a_0\Delta)(Y^4Q-b_0\Delta)-Y^4 W_u\Delta^2&=0,\\
 (b_j-b_0)P+(a_j-a_0)Q-(W_u-W_v)\Delta&=0 .
\end{split}
\]
The second equation is imposed for each further anchor j with some old index v. These equations are in integer polynomials in Y. The first three assignments give 512 labeled rows per sign. Use exact gcd through the remaining five anchor constraints, with a branch for each old value. Remove only powers of \(Y\ne0\), factors prescribing \(Y^{2d}=1\) with \(d\le8\), and factors requiring \(\Delta=0,\ PQ=\Delta^2\), or \(P=Q=0\). These respectively are singular denominators, points on the original circle, and the center. The genuine off-circle noncentral phase is never discarded by these removals. A constant gcd cannot have a root.

| Endpoint choice \(\epsilon\) | Initial assignments | Identically singular/on-circle/center | Disallowed after initial constraint | Excluded by further old hits | Residual phases |
|---|---:|---:|---:|---:|---:|
| 0 | 512 | 18 | 69 | 425 | 0 |
| 1 | 512 | 18 | 67 | 427 | 0 |

No generic noncentral off-circle branch survives either. The computation is over exact polynomials, so makes no assumption that an actual angular phase is rational or algebraic.

## Replay

Run erdos132-n17-eight-aperiodic-sixteen-r18.js and erdos132-n17-eight-aperiodic-sixteen-endpoints.js with Node.js 16 or later. Both are package-free; the companion replay text files record the full row counts. This completes the size-sixteen aperiodic case only.
