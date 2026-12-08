# Symmetric gaps: only affine exceptions or an adjusted-sum rank loss remain

**Theorem (computer-assisted).** Let a planar set with at least 17 points and at most eight distances contain four collinear anchors with consecutive gaps \(a,b,a\). Then the primitive minimal polynomial of \(t=b/a\) has degree at most two, with constant and linear coefficients of absolute value at most 390 and a quadratic coefficient of absolute value at most 97. In particular every rational \(t=u/v\) in lowest terms has \(u,v\le390\).

More specifically, if the set has no five collinear points and \(t\) is outside the [explicit affine exception set \(E\)](symmetric-affine-exception-index.json), then its realized adjusted sum rows have larger rank than their projections to unknown palette colors. This is a necessary structural condition, not a classification of the remaining configurations. Neither the residual rank-loss geometry nor all ratios in \(E\) are settled. Unrestricted Erdős #132 is not settled.

## Why the rank-preserving branches exhaust the excluded cases

Start from the [degree-two theorem](symmetric-four-degree2.md). In the no-five case restrict to a 17-point subset containing the four anchors. Outside \(E\) the [radius-only theorem](symmetric-radius-only-reduction.md) gives an eight-color, full-rank realized palette and a nongeneric realized radius equation, with no rank drop in any nonzero raw variable minor. The independent-sum argument there gives projected sum rank \(r\ge2\). If the full adjusted sum rank equals \(r\), then for \(r=2,3,4\) the radius tuples lie respectively in an adjusted two-space, three-space, or four-space. The entire relevant sum system is generically compatible within that space: rational coefficients expressing a full-row dependency express the same homogeneous equality over \(\mathbf Q(T)\). Thus the corresponding origin projections from the cubic proof apply with equality of the two ranks as a hypothesis, instead of deriving it from cubic irrationality.

The exact [rational three/four-sum replays](symmetric-rational-three-four-sums.md) already reject the rank-preserving rational branches with \(r=3,4\). The three remaining replays are described below. Each takes the full labeled origin profile list to the [exact signed geometry checker](symmetric-cubic-three-sum-fibers.md), not merely a global list of roots.

## Two sums, rational or quadratic

Use the adjusted two-space enumeration and basis selection of the [cubic two-sum origin projection](symmetric-cubic-two-sum-fibers.md). Two independent sums and up to two difference rows give a Cramer denominator of degree at most two, nonzero on the actual external-\(E\) ratio. The existing certified generic specialization decides identical palettes and compatible sum equations exactly, because it preserves both raw variable and augmented minors. In particular if two bases deduplicate to the same symbolic palette, their nonzero denominators do not vanish outside \(E\), so no external-\(E\) origin is lost.

A remaining difference residual has degree at most five. Tally common factor support using the prior pairwise-coprime partition, now retaining degrees one and two too and removing explicitly indexed rational affine roots. This retains every possible nongeneric low-degree ratio outside \(E\). Factor each emitted guard exactly and check every relevant rational or quadratic root. A denominator that vanishes identically modulo the irreducible guard is not an external-\(E\) case.

## Three sums, quadratic

Use the same pencil elimination as the [cubic three-sum origin projection](symmetric-cubic-three-sum-fibers.md). An actual base has \(A_i(t)\ne0\); because \(A_i\) is a nonzero polynomial of degree at most one it cannot have a quadratic zero. All nonzero difference residuals \(A_iB_j-A_jB_i\) have degree at most four, with the \(A_j\equiv0\) cases included. Accumulate exact support for every irreducible quadratic factor not already in \(E\).

The C++ extractor first divides off rational linear factors, using the rational-root theorem and exact division. Any remaining degree-two polynomial is processed directly; a remaining irreducible cubic has no quadratic factor. For a remaining quartic with no linear factor, a quadratic factor would give an integral factorization \((A T^2+B T+C)(D T^2+F T+G)\) by Gauss's lemma. Choose \(A,D>0\) with \(AD\) equal to the leading coefficient, and signed \(C,G\) with \(CG\) equal to the nonzero constant. The cubic and linear coefficients give a two-by-two linear system for \(B,F\). If it is nonsingular, solve it and test the middle coefficient. Otherwise check consistency, substitute into \(BF=p_2-AG-CD\), and solve the resulting integer quadratic by its exact square discriminant. Rechecking the multiplication equations prevents false factor detection. The index-trimming replay checks the exact 210 affine quadratic factors and verifies that none of their roots in either tested side interval is missing from \(E\).

## Four sums, quadratic

Use the [canonical four-space search](symmetric-cubic-four-sum-fibers.md). Four independent sums yield a palette with constant denominator and degree-two numerators, hence difference residuals of degree at most three. Extract a quadratic factor either directly from a quadratic residual or from the quotient after exact division of a cubic by a rational linear factor. A cubic with no rational root is irreducible. In these two extraction procedures a real quadratic candidate is recognized by strictly positive nonsquare integer discriminant; roots on rational test endpoints cannot occur. For each originating palette retest the exact ordering, the radius equations, positive heights and the signed pair-square edge condition before testing for a 13-clique.

## Replay results

| Branch and side | Necessary low-degree factors with roots on that side | Distinct exact root-and-origin tests | Palette order fails | Too few positive-height slots | No 13-clique |
|---|---:|---:|---:|---:|---:|
| Two sums, above 1 | 26 | 3,118 | 2,770 | 23 | 325 |
| Two sums, below 1 | 17 | 2,449 | 2,260 | 36 | 153 |
| Quadratic three sums, above 1 | 3 | 93 | 93 | 0 | 0 |
| Quadratic three sums, below 1 | 1 | 5 | 4 | 0 | 1 |
| Quadratic four sums, above 1 | 146 | 57,409 | 55,347 | 242 | 1,820 |
| Quadratic four sums, below 1 | 58 | 14,603 | 13,423 | 248 | 932 |

No tested fiber survives. The factors and root-and-origin counts are not counts of geometrically realized configurations. Some factors have multiple roots in the tested interval and some repeated origins share the same exact palette and profile slots. The final logs assert the independent counts and require both side summaries.

## Coefficient consequence

The above cases exhaust rank-preserving possibilities outside \(E\). Hence there is an actual nonliftable sum dependency. The [incidence determinant proof](symmetric-four-coefficient-height.md) gives a nonzero pure-sum polynomial vanishing at \(t\), of degree at most two with absolute coefficient envelope \((390,390,97)\) in ascending powers. For a quadratic \(t\) its primitive minimal polynomial divides that polynomial of the same degree, so the same componentwise bounds hold. For rational \(t\), the rational-root theorem gives \(u,v\le390\), including after a possible power of \(T\) is removed. The 28 linear and 210 quadratic primitive factors in \(E\) have coefficient maxima 14 and 16, respectively, so already satisfy the new bounds. If there is a five-point line, the [complete five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) gives the normalized integer squared-distance palette. Thus \(t^2\) is the ratio of two positive integers at most 16, even if that line is not the anchor line. If the anchor line itself has a fifth point, the same result says that the five anchors are equally spaced, and its symmetric four-subsets give only \(t=1\) and \(t=2\).

## Replay

Run `bash check_symmetric_sum_rank_loss.sh` from this directory with Node.js, a C++17 compiler supporting signed 128-bit integers, and Python with SymPy. The script checks the affine-index exclusions and all five rank-preserving projection branches. The exact origin-and-root stages check their expected totals and assert that no fiber survives. The rational three-sum branch asserts both terminal projection summaries and finds no guards to check geometrically.
