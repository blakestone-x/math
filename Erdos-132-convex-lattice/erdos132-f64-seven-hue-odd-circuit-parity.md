# The odd palette circuit restricts binary parallelograms

Consider the **seven-active-hue, full-binary-affine-span, all-root** split residue-\(\mathbb F_{64}\) branch on 17 points, with at most eight actual squared colors. Thus there is at most one mixed hue (a hue carrying two actual colors). This note does not assert this parity analysis for eight active hues, a smaller affine span, or a deeper layer.

Let \(R\) denote the seven hues, and \(E=\mathbb F_{64}\). Since seven points affinely span \(E\) over \(\mathbb F_2\), they form an affine basis. The linear map
\[
       (a_r)_{r\in R}\longmapsto\sum_{r\in R} a_r r
\]
has a one-dimensional kernel, spanned by the indicator of a unique nonempty relation \(C\subseteq R\). Its size is odd: a nonzero even relation would be an affine dependence. Since the hues are nonzero, \(|C|\in\{3,5,7\}\).

## Parity at an anchor parallelogram

Let \(T\) be any four distinct digit sites with binary sum zero. Label them as a binary parallelogram; each vertex is incident within \(T\) to one edge of each of the three opposite-pair hues, with repetitions allowed. Let \(\gamma\) be their odd-parity hue set, of size one or three.

For any digit site \(p\), the sum \(\sum_{t\in T}q(p+t)\) is independent of \(p\): polarization cancels the term \(q(p)\) four times and the polar term is against \(\sum T=0\). At a vertex of \(T\) this sum is the sum of \(\gamma\), with the self term zero. At an outsider it is the sum of its four anchor hues, whose odd-parity set \(\nu\) has even size at most four. Their indicators differ by a nonzero kernel element (they have different parity). Therefore for every outsider
\[
                          \nu=\gamma\triangle C .
\]

If \(|\nu|=4\), each of the 13 outsiders sees exactly these four hues, once each. At most one hue is mixed, so there are at most two possible values of the sum of its four actual squared distances to the real anchors. For centroid \(g\) of those four anchors \(a_i\), the sum is
\[
   \sum_{i=1}^4 |p-a_i|^2=4|p-g|^2+\sum_{i=1}^4 |a_i-g|^2 .
\]
Thus the outsiders lie on at most two concentric circles, with a possible zero-radius singleton. One has at least seven points, necessarily on a positive-radius circle.

Consequently, **either there are at least seven concyclic real points, or every binary parallelogram satisfies \(|\gamma\triangle C|\le2\)**. In the #132 counterexample case the first alternative is excluded by the pinned [seven-circle theorem and its eight-circle consequence](https://github.com/blakestone-x/math/blob/dee58f32a599b9917b06b58478c3fa94128c4b78/Erdos-132-grid/seven-circle-complete.md), which give at most six on any circle of a 17-point counterexample.

## Consequences under the at-most-six-on-a-circle premise

- If \(|C|=7\), then \(|\gamma\triangle C|=7-|\gamma|\ge4\), so no binary parallelogram exists.
- If \(|C|=5\), then \(\gamma\) must consist of three distinct hues all lying in \(C\). Their sum is nonzero because \(C\) is the unique nonzero dependency. If all three pairs of opposite actual lengths matched, the four planar anchors would be a rectangle (the centered-vector argument for equal opposite lengths). The Pythagorean identity would force the sum of their three hue values to vanish, after common scaling and reduction. Thus some pair of opposite edges must split the two actual colors of the mixed hue, and that hue must be in \(\gamma\subset C\). In particular when there is no mixed hue in \(C\), no binary parallelogram exists.
- If \(|C|=3\), a singleton \(\gamma\) must be in \(C\), and a three-element \(\gamma\) must meet \(C\) in at least two elements.

Whenever binary parallelograms are excluded, all \(\binom{17}{2}=136\) unordered pair sums are distinct and nonzero: equality between different pairs cannot share an endpoint and would be a four-site binary parallelogram. The binary span of the translated site set therefore has dimension at least eight. These are restrictions on a particular seven-hue affine-basis branch, not an exclusion of that entire branch or of the all-root case.
