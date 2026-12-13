# Independent referee report: antidiagonal rigidity (1933)

**Scope.** I reviewed the exact text of **theorem.md**, SHA-256
**6252d4776ee5c93f4ee5e5faf6ee4f50af63de49ed89e257c54a345e91d5ce10**.
No other input is needed for these three claims. The review concerns the mathematical implications as stated, not priority or the embedding of arbitrary distance tables into this setting.

## 1. Hankel equalities on a 4 by 7 panel: PASS

I recovered the affine map by treating the row increments as covectors. In (1) the constant term at $X_i$ is $|X_{i+1}|^2-|X_i|^2$; subtracting consecutive constraints removes $|Y_j|^2-|Y_{j+1}|^2$ and gives (2), with the **negative** second difference on the right. The map from the first two covectors to the next two is invertible, since each successive triple of $X$ is noncollinear. In fact, in matrix notation with row vectors $u_i^{\mathsf T}$ the linear part is $[u_0;u_1]^{-1}[u_1;u_2]$. The affine formula is valid on all starting $Y_j$, and evaluation at $Y_0,Y_1,Y_2$ extends the covector recurrence to every available $i$. Consequently $X_{i+1}-A^{\mathsf T}X_i$ is constant. Substitution cancels both mixed terms, giving (3) with the signs shown.

At the minimum size there are six zeros of $Q$ and hence five common zeros with $Q\circ f$. Five evaluations at these sites are independent even on degenerate conic loci: products of complementary pairing lines give five diagonal separators. The polynomials are both nonzero if $H\ne0$ by invertibility, so the scalar relation is necessary. I checked the orthogonal reduction including rank one:

* Scalar nonzero $H$ gives a circle, not a point, since the real zero set contains distinct points. An onto affine similarity preserving a circle has scale one.
* For distinct eigenvalues the orthogonal factor sends the two eigendirections to the coordinate axes. In the diagonal case with $H\ne0$ one singular value is one. The linear term along that direction cannot vanish (two parallel lines contain at most four of the five sites); it would transform by its sign, incompatible with a positive scalar other than one. In the swapped case subtraction gives $(\lambda+1)(u-v)=0$, and substitution gives $uv=1$, with either sign of $A^2=\pm I$ possible. The affine square then generates either a repeated site or three collinear sites among indices $0,2,4$.
* For $H=0$, the remaining affine equation forces $c=-A^{\mathsf T}b$. All orientation-reversing cases square to translations, as do the excluded direct isometries. The surviving map and its inverse indeed give (1). Swapping roles replaces the map by its inverse.

## 2. Failure budget, shared rotation and window counts: PASS

Every monotone path contains $p+q-1$ distinct entries. A chain of failures with both indices strictly increasing admits a through-path using one off-diagonal corner per failed square. The other corner contributes one new value in a disjoint open rank interval, so the maximum length of such a chain is at most $S$. For starts in the specified residue classes the three- and six-index blocks have disjoint interiors **and disjoint square-index sets** in each strictly increasing coordinate. Summing the diagonal bound gives the fraction of bad pairs at most $6S/(q-6)+3S/(p-3)<1/2$, also valid at $S=0$.

The pairwise success fraction is the dot product of the two label distributions, excluding unlabeled windows. It is bounded by each list's largest label fraction. A strict majority in the first cannot have fraction at most one half in the second: the displayed two-bin inequality still holds with unlabeled mass. More than $3S$ wrong four-window starts would give $S+1$ at spacing three, and more than $6S$ correct seven-window starts give $S+1$ at spacing six. The latter are available first on the majority side and then, on transposing, because the loss in the other seven-windows is at most four times $3S$. Overlap gives the asserted site and three-window counts. The strict bounds ensure a nonempty good family even at zero surplus.

## 3. Radii at every site: PASS

For two successive rows the inner rank interval has $q+S-1$ positions. Each row has $q$ entries and can place at most one outside the inner interval. Thus each misses at most $S$ positions, and at least $q+S-3-6S$ triples are consecutive in both. The two start-column maps are separately injective; removing the two exceptional column-triple families leaves at least $q-11S-3>q/2$ starts on each side. The complex distance difference is an affine function of the unit phase. Its vanishing on three distinct phases forces both coefficients to vanish, even if some translated coordinates are zero. Unequal adjacent radii would force every retained pair of column starts into two disjoint radius classes of cardinality greater than $q/2$ each. This is impossible. The transposed proof uses the inverse rotation and the same bounds. The result concerns **all** radii, not necessarily every consecutive angle.

## Independent diagnostics

Run **python3 -IB independent.py** and compare **independent.out**. The script uses only the standard library. It tests 55,232 rational matrices against the proportionality alternatives, 38 exact translated nontrivial rotation panels, every weakly monotone slack array in four small rectangles (322,410 arrays total), and 110 longer monotone cuts near the two threshold regimes. The path and rank tests use actual globally compressed ranks and a longest-chain dynamic program. These are diagnostics, not a finite substitute for the proofs. This is an internal mathematical audit, not external or formal verification.
