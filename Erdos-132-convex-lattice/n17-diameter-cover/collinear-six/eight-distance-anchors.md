# Six collinear anchors realizing the entire eight-distance spectrum

**Theorem.** If six collinear points determine eight distinct positive distances, no point outside their line can be added without introducing at least one new distance.

In conjunction with the [separate checks for five, six, and seven anchor distances](five-to-seven-anchor-distances.md), and the seven-collinear bound, this gives a sharp theorem: **any planar set determining at most eight distances and containing six collinear points has at most twelve points.** The example attaining twelve is the row \(0,1,2,3,4,5\) on the horizontal axis together with the six points with \(x\in\{3/2,5/2,7/2\}\) and \(y=\pm\sqrt3/2\). In particular a 17-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) has at most five points on any line, using the planar diameter bound and pair counting to restrict the full set to at most eight distances. This does not resolve the general 17-point case.

## 1. Why only rank-three and rank-four gap spaces matter

Write the six points in increasing order and use their five positive consecutive gaps \(g=(g_1,\ldots,g_5)\). The fifteen positive anchor differences are the dot products \(\ell\cdot g\) with the fifteen nonempty interval indicator vectors \(\ell\in\{0,1\}^5\). A collision is an equality of two such dot products. Let W be the real span of the corresponding normals \(\ell-\ell'\) for **all** actual collisions. Any normal whose nonzero entries have only one sign is impossible for positive g; the remaining normals, up to sign, form a list of 35.

The possibly high Freiman dimension is controlled as follows. In the quotient \(\mathbb R^5/W\) take the six images of 0 and of the five prefix vectors \(e_1+\cdots+e_j\), \(1\le j\le5\). Call this set B. Because g annihilates W, evaluation against g descends to the quotient; two quotient differences can be equal only if their evaluations agree. Conversely, whenever two positive anchor differences agree, their normal belongs to W by definition, so their quotient differences coincide. The same argument applies to negative differences, and positivity separates positive evaluations from negative ones and from zero. Thus B has six elements and \(|B-B|=17\) exactly. Its affine dimension is \(s=5-\dim W\), since the five prefix vectors form a basis of \(\mathbb R^5\).

Apply the Freiman–Heppes–Uhrin difference-set inequality, as cited in [Mudgal, equation (1.3)](https://arxiv.org/pdf/2110.11300#page=2):
\[
        |B-B|\ge(s+1)|B|-s(s+1)/2.
\]
For \(s=3,4,5\) the lower bounds are \(18,20,21\), contradicting 17. Also \(s\ge1\) since \(W\) annihilates a nonzero g. Therefore \(\dim W\) is 3 or 4. This dimension argument applies even to irrational anchor gaps: no transference of the gap values to integers is used.

## 2. Exact gap-space census

The companion checker forms every size-three and size-four subset of the 35 normals, discards dependent rows, and identifies their row spaces by a canonical integer representative of rational reduced row-echelon form. Each actual W must occur, since it has a basis among its collision normals. Both eliminations and arithmetic use BigInt. The pivot representatives are integer rows whose content is one and leading entry is positive: eliminating every pivot from all other rows has the same effect as rational RREF up to these scalar normalizations.

For each row space, parameterize its orthogonal complement by the free coordinates of g. Solving the row equations expresses all remaining gaps as rational linear combinations of the free gaps. Clearing common denominators is just a positive rescaling. In rank four, the normalization of the one free gap to 1 leaves a rational ray. In rank three, normalize the first of two free gaps to 1 and write the other as \(T>0\) before the common rescaling. All resulting gap functions are of degree at most one in T. Their strict positivity is tested by intersecting the rational lower and upper bounds for T. No limiting gap of zero is permitted.

Next group the fifteen interval sums as *polynomials*, constant in the rank-four case. Retain exactly eight distinct interval polynomials. This is complete for the actual W: if any two interval sums coincide at the actual configuration, their normal was already in W, so they agree identically on the parameter space of that W. The opposite implication follows from evaluating at the actual g. The resulting counts are:

| Rank of W | Chosen subsets | Independent | Distinct row spaces | Eight distinct interval polynomials | Positive-gap cases |
|---|---:|---:|---:|---:|---:|
| 3 | 6,545 | 6,473 | 2,147 | 232 | 15 |
| 4 | 52,360 | 48,907 | 2,604 | 514 | 44 |

For some rank-three family there may exist a phase where two of the eight old interval polynomials evaluate to the same length. That phase has fewer than eight anchor lengths and is not in this theorem; the extension check below explicitly removes such phases.

## 3. Exact one-point extension in every space

Translate the left endpoint to \(s_0=0\) and denote the six anchor coordinates by \(s_0,\ldots,s_5\) (polynomials in T of degree at most one). Let \(\mathcal D\) be the eight old squared lengths, obtained by squaring the retained interval polynomials. A prospective off-line point P cannot use any new distance, so in particular its squared distances a,b to the left and right endpoints lie in \(\mathcal D\). Test all 64 ordered choices, including \(a=b\). Set
\[
 v=2s_5,\qquad N=s_5^2+a-b,\qquad H=av^2-N^2.
\]
They force its coordinates \(x=N/v\) and \(y^2=H/v^2\), with \(v>0\) because the gaps are positive. An assignment requires \(H>0\). For an interior anchor \(s_i\), the requirement of an old squared distance is that at least one of the following eight polynomials vanishes:
\[
       H+(N-vs_i)^2-v^2w,\qquad w\in\mathcal D.
\]

The checker discards H with all coefficients nonpositive, since \(T>0\), or a nonpositive constant in rank four. For rank three it branches on the eight values w at each of the four interior anchors, maintaining the polynomial gcd of the equations so far. A nonzero constant gcd closes a branch. In a nonzero gcd it can remove all factors shared with H (height zero), with differences \(w-w'\) of distinct old squared-length polynomials (fewer than eight old lengths), and with T (nonpositive phase). It also rejects a polynomial all of whose nonzero coefficients have the same sign after normalizing its leading coefficient, since it cannot vanish at a positive T. For rank four the equations are constants, so the check is exactly equality of integers at all anchors. The all-zero polynomial branch is never silently discarded: it would remain an unresolved candidate if it survived all four anchors. Fraction-free Euclidean arithmetic preserves gcd up to a nonzero rational factor. The checker uses no finite-prime specialization, approximate roots, or floating-point geometry.

| Rank | First endpoint assignments | Height sign eliminates | Eventually eliminated by interior tests | Profiles surviving |
|---|---:|---:|---:|---:|
| 3 | 960 | 345 | 615 | 0 |
| 4 | 2,816 | 1,392 | 1,424 | 0 |

Every possible P would appear in one of the endpoint choices in the row space associated to its actual line, and every subsequent original constraint would be followed by the polynomial branching. Therefore the zero-residue result proves the theorem.

## Replay and conclusion

Run [`eight.js`](eight.js) with Node.js 16 or later; it uses no packages. The exact counts are frozen in [`eight-replay.txt`](eight-replay.txt).

For the sharp general total bound, if more than six points lie on the line, the earlier seven-collinear result gives at most nine total. Otherwise there are exactly six anchors on the line. There are five to eight anchor lengths. The prior cases give at most six, two, and four outside points in the respective five-, six-, and seven-length cases; the present case gives none. The displayed twelve-point example has exactly the eight squared lengths \(1,3,4,7,9,13,16,25\). For a 17-point counterexample to #132, the diameter has at most 17 occurrences by the [planar diameter bound](https://users.renyi.hu/~p_erdos/1946-03.pdf#page=3), and among 136 pairs at most seven other values can each occur on 18 or more pairs. A counterexample therefore has at most eight distinct lengths and cannot contain the six collinear points addressed here.
