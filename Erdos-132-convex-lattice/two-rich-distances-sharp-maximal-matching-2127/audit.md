# Independent internal review: the smallest maximal matching

**Verdict: pass.** Reviewed `theorem.md`, SHA-256 `0b21bbf5fed3bfe342c33d4c7f9a24cef3d1f3c4c7f5a39091d5e6738c44a8bd`, against the separately checked [2125](../two-rich-distance-union-matching-2125/theorem.md) (SHA-256 `8bcb16cab56e1666fff057fc3137fb44f96c21284764f6c9237f69724685a8d5`). This is an internal mathematical check, not formal verification, external peer review or a novelty claim.

### Necessity and geometric separation

The endpoints of any maximal matching cover all edges. The cover inequality from 2125 therefore gives the lower bound, without any exchange assumption for a merely maximal matching.

For the opposite inequality I checked the construction starting from the horizontal positions. Distances of distinct pins are at least $d>\epsilon$ and at most $1.01<2$, so all circle intersections are transverse. A third pin changes a satellite's squared range by at least $d^2(1-3d)>2\epsilon+\epsilon^2$. Hence satellites on different pin pairs cannot coincide. On a fixed pair, the ordered assignment and choice of half-plane distinguish them.

The horizontal error from a cap center is at most $.01+1.5d^2<.011$. The same-type displacement from a defining pin is below $.005+1.5d^2<.006$; for a cross pair it is strictly between $.494$ and $.506$. In particular $1-.506^2>.86^2$ and $(1.000001)^2-.494^2<.87^2$, so the cross-pair heights have absolute error below $.01$ from $\sqrt3/2$. The stated open caps have ample slack. Opposite signs are separated by at least $\sqrt3-.06$, while within one sign the distances except for the $AA$–$BB$ possibility are below $.06+\sqrt{2-\sqrt3}<1$.

### Simultaneous perturbations

The initial $AA$–$BB$ contacts cannot simply be ignored: translated equal assignments may indeed have distance one. The proof removes them. For fixed $t$, transverse circles have locally continuous intersection branches, and finitely many strict inequalities give a product of allowed open arcs about the starting positions. The initially unwanted contacts are not among the conditions imposed on that product.

Fix earlier $B_j$ and any fixed $AA$ satellite $Z$. Since $B_j$ has abscissa greater than $.9$ and $Z$ has abscissa below $.03$, the two prescribed ranges to $B_j,Z$ leave at most two possibilities for a prospective $BB$ satellite $Y$ per assignment. Restricting to its cap forces $Y\ne A_i$. Thus the circles imposing the range to $Y$ and the unit bar about $A_i$ cannot coincide either, leaving at most two forbidden $B_i$ per candidate and radius. The excluded set on each allowed open arc is finite. Later choices cannot change any previous $BB$ pair or any $AA$ satellite. This deals with every possible satellite edge, including those involving the same bar indices in the two defining pairs.

### All large sizes

With $T=2t$, there are $T+8\binom T2=4T^2-3T$ sites before adding panels. Each label has at least $8\binom T2$ edges. Between pieces one may enforce separation strictly greater than the larger label. Two panels occupy fewer than $192T/(j-1)$ sites, eventually at most $3T$, and provide enough edges since $4T^2+20T>4(T+2)^2$ for $T>4$. Hence padding works throughout $4T^2\le n<4(T+2)^2$. All pins are matched by the bars and all remaining satellites are independent. Taking maximal matchings on both panels costs at most $2^j=o(T)$ edges in total and leaves an independent unmatched set, even with unintended edges inside the panels. This establishes maximality, not maximum cardinality, with leading constant $1/4$.
