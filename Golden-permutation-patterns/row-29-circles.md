# Row 29: every circular three-deletion option

From the [verified row 28](row-28.md), consider the 28 possible circular placements of the new value 29. Number an edge by the zero-based slot in the documented row-28 word, taking edge 0 to mean between the last and first values. This analysis does **not** determine the score-maximizing row 29.

The [literal checker](verify_row29_circles.js) compares all \(\binom{29}{3}=3654\) circular three-deletions on each of the 28 circles. It also applies the [future prefix filter](circular-prefix-certificate.md) to every circle, with \(L=29,d=3\). There are exactly 14 circles with no three-deletion collisions and 14 with some. Of the 16 circles of breadth at least five, just two have such collisions:

* **Edge 0, old values \(17\mid9\), breadth 6.** Its two collisions are \(\{1,2,5\}\leftrightarrow\{3,27,29\}\) and \(\{1,2,18\}\leftrightarrow\{16,27,29\}\). These are new pairings, not the literal continuation of the two preceding last-two collisions. The future prefix filter has two surviving pairs, \(\{1,2,5\}\) vs. \(\{3,27\}\), and \(\{1,2,18\}\) vs. \(\{16,27\}\).
* **Edge 11, old values \(3\mid8\), breadth 6.** Its two collisions are \(\{1,2,5\}\leftrightarrow\{3,28,29\}\) and \(\{1,2,18\}\leftrightarrow\{16,28,29\}\). It is the only edge preserving either of the two [last-two collision identities](shift-defect.md). Its future prefix filter has the six corresponding mask pairs: \(\{1,2,5\}\) vs. \(\{3\},\{3,28\},\{3,29\}\), and \(\{1,2,18\}\) vs. \(\{16\},\{16,28\},\{16,29\}\).

Every other edge has **no surviving pairs in the future prefix filter**. Consequently, if a row-29 circle is taken at any edge other than 0 and 11, then in every continuation of that circle (at any size \(n>29\)), circular breadth at least five is equivalent to distinctness of all circular three-deletion patterns. This follows from the general filter and the converse linear breadth argument: a circular distance-at-most-four witness can be given a seam that keeps its short arc, which produces a linear three-deletion collision.

## Full exact circle table

The circular deficit below is the number of deletions counted with multiplicity minus the number of distinct circular three-deletion patterns.

| Edge | Adjacent values | Circular breadth | Circular deficit | Future pairs |
|---:|---:|---:|---:|---:|
| 0 | 17 / 9 | 6 | 2 | 2 |
| 1 | 9 / 22 | 6 | 0 | 0 |
| 2 | 22 / 14 | 5 | 0 | 0 |
| 3 | 14 / 1 | 4 | 1 | 0 |
| 4 | 1 / 27 | 3 | 26 | 0 |
| 5 | 27 / 6 | 3 | 26 | 0 |
| 6 | 6 / 19 | 4 | 1 | 0 |
| 7 | 19 / 11 | 5 | 0 | 0 |
| 8 | 11 / 24 | 6 | 0 | 0 |
| 9 | 24 / 16 | 6 | 0 | 0 |
| 10 | 16 / 3 | 6 | 0 | 0 |
| 11 | 3 / 8 | 6 | 2 | 6 |
| 12 | 8 / 21 | 6 | 0 | 0 |
| 13 | 21 / 13 | 5 | 0 | 0 |
| 14 | 13 / 26 | 4 | 1 | 0 |
| 15 | 26 / 5 | 4 | 1 | 0 |
| 16 | 5 / 18 | 5 | 0 | 0 |
| 17 | 18 / 10 | 6 | 0 | 0 |
| 18 | 10 / 23 | 5 | 0 | 0 |
| 19 | 23 / 2 | 4 | 1 | 0 |
| 20 | 2 / 15 | 3 | 26 | 0 |
| 21 | 15 / 28 | 2 | 351 | 0 |
| 22 | 28 / 7 | 2 | 351 | 0 |
| 23 | 7 / 20 | 3 | 26 | 0 |
| 24 | 20 / 12 | 4 | 1 | 0 |
| 25 | 12 / 25 | 5 | 0 | 0 |
| 26 | 25 / 4 | 5 | 0 | 0 |
| 27 | 4 / 17 | 6 | 0 | 0 |

For each circle the checker groups standardized circular words by starting at their minimum, so no equivalent word depends on the chosen linear seam. The calculations above describe the possible circular outcomes; the score still counts all distinct *linear* patterns at a specific seam.
