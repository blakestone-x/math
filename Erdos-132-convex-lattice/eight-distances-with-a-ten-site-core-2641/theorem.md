# Eight planar distances with a ten-site core: 168 similarity types and nine maximal models

A **core** is a ten-point subset determining at most six positive distances. We classify planar sets of at least sixteen points with at most eight distances **and a core**. No lattice, convexity or prescribed-distance assumption is imposed. The core condition is essential to the scope: this does not settle the unrestricted eight-distance maximum.

## 1. Classification

A label is a squared distance. Normalize the minimum length to one, and put
\[
 \Pi=\{1,3,4,7,9,12,13\},\qquad
 L_0=\Pi,\quad L_1=\Pi\cup\{16\},\quad L_2=\Pi\cup\{19\},\quad L_3=\Pi\cup\{21\}.
\]

**Theorem.** For a finite set \(S\) of at least sixteen distinct Euclidean plane points, the following are equivalent:

1. \(S\) determines at most eight distances and contains a core.
2. Its normalized label set is exactly one of \(L_0,L_1,L_2,L_3\).
3. Up to similarity, \(S\) is a subset of one of the nine maximal models numbered 159 through 167 in [models.json](models.json), using zero-based indices.

The numbers of similarity classes, allowing reflections, are as follows. The first four size columns count **all** sets, not just maximal ones.

| Label set | 16 sites | 17 | 18 | 19 | Maximal by inclusion |
|:---|---:|---:|---:|---:|---:|
| \(L_0\) | 2 | 0 | 0 | 0 | 0 |
| \(L_1\) | 127 | 26 | 5 | 1 | 2 |
| \(L_2\) | 6 | 0 | 0 | 0 | 6 |
| \(L_3\) | 1 | 0 | 0 | 0 | 1 |
| **Total** | **136** | **26** | **5** | **1** | **9** |

There are no larger sets satisfying the hypotheses. The unique largest one is all nineteen triangular-lattice sites in the regular hexagon of side two with lattice sides, equivalently
\[
 \left\{(X/2,\sqrt3Y/2): X,Y\in\mathbb Z,\ X\equiv Y\pmod 2,\ X^2+3Y^2\le16\right\}.
\]
The nine maximal models consist of this set, one eighteen-site set, and seven sixteen-site sets. A set here is maximal if no further site can be added while keeping at most eight distances, with no fixed palette imposed. Its existing core would automatically persist.

**Prior work.** [Bao and Yu, pp. 2–3, Conjecture 2 and Construction 3.1.2][by] give the nineteen-site hexagon and their fixed first-eight-distance triangular-lattice computation; the construction is not new here. [Amit and Claude (Anthropic), v3][ac] classify the relevant ten-point cores and solve the seven-distance problem. We use their exact core catalog and extend their circumcenter and old-distance reconstruction method to the larger budget, including collinear anchors. Our result is a conditional classification, with the nine maximal models and the counts above, not a priority claim or a proof that every large eight-distance set has a core.

## 2. All ways to enlarge the ten-site cores

[Amit and Claude, Propositions 5–6 and Corollary 7][ac] give 228 distance patterns and 282 real solutions after normalizing the label of the distinguished pair to one. These represent 257 similarity types, with repetitions. We use all 282 embeddings; none are discarded as duplicates. The authenticated data have 27 embeddings with five labels and 255 with six. The catalog's completeness is a cited computer-assisted theorem, not proved anew here.

Let \(K\) be an embedded ten-point core, \(A\) its label set, \(m=|A|\) and \(b=8-m\in\{2,3\}\). A candidate \(Y\notin K\) may add at most \(b\) new labels to \(K\).

* If any one of its distances to \(K\) occurs at least three times, \(Y\) is the circumcenter of three sites of \(K\). Such a triple is noncollinear, being three different points on a positive-radius circle. Try every noncollinear triple.
* Otherwise at least \(10-2b\) of its ten incident labels belong to \(A\), counted with multiplicity. For each possible subset of \(10-2b\) old targets containing a noncollinear triple, choose one such triple. Enumerate the \(|A|^3\) ordered label assignments to it. It is enough to process each triple once. If \(U,V,W\) are these targets and \(a,b',c\) their assigned labels, solve
\[
 2\langle Y,V-U\rangle=|V|^2-|U|^2+a-b',\qquad
 2\langle Y,W-U\rangle=|W|^2-|U|^2+a-c.
\]
The two linear equations have a unique solution, including when the circles are tangent. The circumcenter calculation is the same with equal input labels. If the original circle equations were inconsistent the linear solve could overgenerate; every generated point is checked against all sites by its actual distances. Such overgeneration is harmless.
* The remaining collinear subsets are treated below. In every branch reject points already in \(K\), merge equal points and retain just those adding at most \(b\) labels. Thus all distances actually used by a new site are positive, and the procedure loses no feasible site.

**One-sided acceleration.** Before the old-triple solve we can reject an impossible assignment by a small finite-field test. Write \(x,y,z\) for the labels \(UV,UW,VW\) respectively and \(a,b',c\) for the proposed incident labels. With
\[
 s=a+b'-x,\quad t=a+c-y,\quad u=b'+c-z
\]
we need
\[
 4ab'c+stu-au^2-b't^2-cs^2=0.
\]
This is half the determinant of twice the Gram matrix of the three vectors from the new site. Only a **nonzero** residue rejects. The core field is rational or given as \(\mathbb Q[\theta]\) with monic minimal polynomial \(f\). The verifier finds a prime by trial division and, when necessary, a root of \(f\) modulo it, using only primes at which the coefficients of \(f\) and of the old labels have invertible denominators. Substitution gives a ring map on the subring generated by \(\theta\) and these localized coefficients: the relation \(f=0\) is respected and the monic polynomial permits division without new denominators. Thus a nonzero image certifies nonvanishing even if the reduction is not injective. All surviving solves, label comparisons, candidate merging and extension steps take place in the original exact field, not modulo the prime.

**The collinear fallback.** For \(b=2\) the ten-site data have no collinear six-site subset; the checker explicitly rejects any such unhandled case. For \(b=3\) there are collinear four-site subsets. Fix one \(U,V,W,X\); if more old targets are available and contain a noncollinear triple the preceding argument already applies. Under the no-triple-repetition assumption, if the old targets are exactly these four, the six remaining sites must form three equal-distance pairs as seen from \(Y\).

Write \(L=|V-U|^2\). For every choice of old labels \(a,b'\) at \(U,V\), the orthogonal projection and squared height are
\[
 s=\frac{L+a-b'}{2L},\qquad P=U+s(V-U),\qquad H=a-s^2 L.
\]
Check \(|P-W|^2+H,|P-X|^2+H\) are old. Write \(Y=P+tN\) using a nonzero normal to the line. In the catalog's oblique basis, with Gram entries \(A_0,B_0\) on the diagonal and \(C_0\) off diagonal and \(V-U=(d_x,d_y)\), take
\[
 N=(C_0d_x+B_0d_y,-A_0d_x-C_0d_y).
\]
The checker tests nonzero norm and perpendicularity. If \(H=0\) try \(P\). Otherwise, for each possible pair \(I,J\) among the six remaining sites try
\[
   2t\langle N,J-I\rangle=|P-J|^2-|P-I|^2,\qquad t^2|N|^2=H.
\]
When the first equation has nonzero coefficient it determines \(t\) exactly and the second checks it. In particular there is no real solution at negative height squared. If no actual equal-distance pair gives a nonzero coefficient, at least three pairs must have both sides identically zero in the linear equation. We trigger a fallback whenever there are at least three such pairs, without requiring them to be disjoint. In all triggering trials the checker verifies \(H/|N|^2\) is exactly \(1/81\) or \(1/9\); both roots are tried. The two constants are verified case results, not an assumption about other core catalogs.

The old-target step covers **every** four-subset when \(b=3\), and the verifier checks there is no collinear five-subset in these cores. Thus more than four old targets always include a noncollinear triple and are covered without the pairing argument. The fallback encounters 15 embeddings with 31 collinear four-subsets in total and two fully parallel trials.

## 3. The four palettes and the transfer past sixteen sites

For each candidate record its set of new labels to \(K\). Grow a subset in increasing candidate-index order, tracking all labels used so far. On adding a site, include both its labels to \(K\) and its labels to previously chosen sites. Stop a branch if it would use more than eight labels or too few candidates remain to reach six additions. All these obstructions persist, and every six-subset has exactly one increasing listing. On reaching six additions, normalize the resulting **entire** palette by its least squared distance. In particular the original core unit need not be a minimum in the extension.

The complete extension replay gives the following. The candidate column sums over embeddings. The final four columns count an embedding together with an unordered six-subset of its candidates, not similarity classes.

| Core labels | Embeddings | Candidates | \(L_0\) | \(L_1\) | \(L_2\) | \(L_3\) |
|:---|---:|---:|---:|---:|---:|---:|
| 5 | 27 | 342 | 124 | 5146 | 515 | 17 |
| 6 | 255 | 3541 | 702 | 24796 | 2230 | 145 |

All 33,675 extension incidences have one of the four normalized palettes. An algebraic solution with several real embeddings can be processed once for the field operations: exact equalities, inequalities of the form \(a\ne b\), and all rational expressions with nonzero denominator are preserved by each embedding. The checker counts every real embedding and uses its own exact sign comparisons for ordering and normalization.

Now suppose a larger set has a core \(K\) and at most eight labels. For **each** realized label outside the core's labels select both endpoints of one witnessing pair. This adds at most \(2(8-m)\le6\) sites to the ten core sites, even if we never save an endpoint. Pad this subset arbitrarily to sixteen sites inside the set. It still contains the **entire same core**, realizes every label and therefore has the same minimum as the whole set. Its normalized palette is the complete normalized palette. Thus two labels outside \(\Pi\) cannot hide in different extensions: both would be present together in the witness subset. This proves \(1\Rightarrow2\).

## 4. Exhaustion from a unit pair

Conversely we can now forget how the core was chosen, and enumerate **every** realization with normalized label set \(L=L_i\). Fix a unit pair at \((0,0),(1,0)\). For each other point, let \(a,b\in L\) be its two labels to this pair. The point is
\[
 (X/2,\ \pm\sqrt h/2),\qquad X=1+a-b,\qquad h=4a-X^2.
\]
Discard \(h<0\); \(h=0\) gives a single collinear position. For \(h>0\) write \(h=dY^2\) with positive integer \(Y\) and squarefree \(d\); include both signs of \(Y\). If two noncollinear-to-the-pair positions have different squarefree parts, their squared distance contains a nonzero irrational term from the product of the two radicals, impossible since every label is integral. Hence a set is entirely on one board with a single fixed \(d\), allowing all collinear positions on each board. The line alone has fewer than sixteen positions.

Only the \(d=3\) board reaches sixteen positions in each row. Encode a site by \((X,Y)\), meaning coordinates \((X/2,\sqrt3Y/2)\). Two board positions are compatible exactly when
\[
       (X-X')^2+3(Y-Y')^2\in4L .
\]
Start with the fixed pair and all remaining board positions. Choose a next position in increasing order and intersect the remaining larger indices with its compatible neighbors. Output every clique once it reaches sixteen, **and continue growing it**. Only stop for lack of compatible positions or insufficient remaining count to reach sixteen. Filter outputs by exact equality of the realized label set with \(L\). The board sizes include both fixed sites; the following counts are of subsets of each coordinate board containing those sites, before congruence reduction.

| Label set | Board size | 16 sites | 17 | 18 | 19 |
|:---|---:|---:|---:|---:|---:|
| \(L_0\) | 46 | 88 | 0 | 0 | 0 |
| \(L_1\) | 52 | 12484 | 2320 | 264 | 14 |
| \(L_2\) | 56 | 578 | 0 | 0 | 0 |
| \(L_3\) | 50 | 58 | 0 | 0 | 0 |

The search checks that **no** clique of size twenty is reached, even before the exact-label filter.

**Similarity and witnesses.** All surviving coordinates have \(X\equiv Y\pmod2\). Since the minimum is fixed to one, only isometries remain. A unit vector on this lattice has encoded coordinates \((\pm2,0)\) or \((\pm1,\pm1)\). Thus any isometry between two sets sends the horizontal unit vector to one of six directions, and its linear part is among the twelve generated by
\[
 (X,Y)\longmapsto ((X-3Y)/2,(X+Y)/2),\qquad (X,Y)\longmapsto(X,-Y).
\]
Conversely these are genuine lattice isometries. For each of the twelve transforms translate the lexicographically first point to the origin and sort the points; keep the least resulting tuple. This identifies exactly the similarity classes, independently of which unit pair was initially chosen. The verifier obtains the counts in §1 and matches the size-nineteen key to the displayed hexagon.

Every one of the 168 representatives has a checked ten-site core, giving \(2\Rightarrow1\). To find a witness choose \(|L|-6\) labels to avoid and look for a vertex cover of all pairs with those labels, of size at most \(|S|-10\). For each uncovered edge branch on deleting either endpoint. This is exhaustive, but only a positive witness is needed: for each model the verifier checks the ten retained indices directly.

**Maximality.** For each representative larger than sixteen, delete each site in turn. Every deletion still has minimum one and its key occurs in the catalog. Record an extension link from the deletion key to the parent key. These links exhaust the possible one-site superclasses, since any extension keeps the given core and so was classified above, and any isometry of a deletion transports the extra point. A larger extension would allow a one-site extension. The counts by number of different parent classes are:

| Size | 0 | 1 | 2 | 3 |
|:---|---:|---:|---:|---:|
| 16 | 7 | 12 | 47 | 70 |
| 17 | 0 | 13 | 13 | 0 |
| 18 | 1 | 4 | 0 | 0 |
| 19 | 1 | 0 | 0 | 0 |

There are no other counts. Ascending these links reaches a maximal model; conversely deleting down to any subset of size at least sixteen stays in the catalog by the deletion check. This proves the equivalence with 3 and finishes the classification.

## 5. A consequence for rare distances

A partition of \(n\) distinct planar sites is separating if it has at least two nonempty parts, some part is nonsingleton, and no length occurs both inside parts and across them. A rare length is realized on at least one and at most \(n\) unordered pairs in the full set.

**Corollary.** Suppose a part of a separating partition contains sixteen sites with a core among them.

* If the entire partition has at most eight internal lengths and the chosen sixteen sites realize all eight, there are **at least three** distinct rare lengths.
* If the largest part has at most seventeen sites, there are **at least two** distinct rare lengths, with no internal-label hypothesis.

First consider at most eight internal lengths. Normalize all parts using the chosen subset's minimum. The classification gives one of the \(L_i\) for the subset. If the full internal palette is also one of the \(L_i\), both 9 and 12 give graphs of maximum degree two in every part: a site with three neighbors at squared radius \(R\) would force the determinant in §2 to vanish with \(a=b'=c=R\) and \(x,y,z\in L_i\), but the checker finds no zero over \(2(84+3\cdot120)=888\) tests. This gives two rare lengths by summing over parts and using separation. Both occur in the chosen subset and are below the length with label 13, so the usual [planar diameter bound][forest] supplies a third, distinct length. This proves the first claim.

If the subset uses only \(\Pi\), another part could contribute a different eighth label, even below one. In this case [2633, Theorem 1][prior] guarantees at least one of the two degree bounds with a common choice across parts. That length and the diameter are rare. We do not infer simultaneous degree bounds for an arbitrary extra label.

Finally if the largest part has at most seventeen sites, at most \(8n\) internal pairs exist. No eight internal lengths can each exceed \(n\) pairs, since separation gives their entire multiplicities internally. Nine or more internal lengths therefore give two rare lengths without invoking any classification. This proves the second claim. A potential failure for largest part sixteen or seventeen must consequently have at least seven distances on every ten-site subset of each part of size at least sixteen. This last possibility is not excluded here; neither the full separating-partition problem nor unrestricted Erdős–Pach #132 is resolved.

## Reproduction

[verify.py](verify.py) requires Python 3.10 or later, assertions enabled. The full replay also requires SymPy for the pinned primary code. Obtain the original unmodified [L10.json][patterns], [solutions.json][solutions] and [fewdist.py][fewdist] at [the pinned upstream commit][commit]. The checker validates all three SHA-256 hashes before loading them. The upstream module supplies exact field arithmetic, sign tests, placement and the linear solver; our checker performs candidate generation, the collinear fallback, six-site extension and classification.

* Full check, including the essential ten-core extension: **`python3 -IB verify.py L10.json solutions.json fewdist.py`**. Compare all of [replay.txt](replay.txt).
* Local check only: **`python3 -IB verify.py`**. This reproduces the last seven lines, covering the Gram tests and the fixed-palette classification but **not** the reduction to four palettes.
* To regenerate the model data use **`python3 -IB verify.py --models`** and compare the output with [models.json](models.json). The file is an array; each entry records the normalized squared labels, the ordered list of encoded points, ten core indices into that list, and indices of one-site extensions in the array. All indices are zero based. The checker computes this data without reading the file and reports its SHA-256 digest.

The prior-art and dependency review is dated 2026-12-14. The core source is [The Largest Planar Seven-Distance Sets, v3][ac], by Alon Amit and Claude (Anthropic); see also [2626][previous] for an earlier use of the catalog in a different budget. The construction and restricted maximum comparison is with Li-Ren Bao and Wei-Hsuan Yu, [Constructions of Large m-Distance Sets on Triangular Lattice][by]. These checks do not establish priority or external peer review.

[ac]: https://hexagonmath.org/pdf/2610.00534v3
[by]: https://arxiv.org/pdf/2509.00880v1
[commit]: https://github.com/alonamit1729/planar-distance-sets/commit/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json
[solutions]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json
[fewdist]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fewdist.py
[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/c7d49ac6ceb2817ca58672429f891bc51d53d77a/Erdos-132-convex-lattice/one-extra-label-two-radius-certificates-2633/theorem.md
[previous]: https://github.com/blakestone-x/math/blob/6ca44cf4af64fac2ecc2b074767f1508a7121b51/Erdos-132-convex-lattice/all-order-separating-twelve-fifteen-2626/theorem.md
