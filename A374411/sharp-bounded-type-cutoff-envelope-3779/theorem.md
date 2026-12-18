# A sharp deletion-cutoff envelope for bounded-type rotations

For irrational \(\theta\) order the labels \(1,\ldots,n\) around a circle by \(\{j\theta\}\). Standardize a retained set by its increasing numerical ranks and take its circular pattern up to rotation (not reversal). Let \(R_\theta(k)\) be the least \(N\ge k+2\) such that for every \(n\ge N\), two retained sets of size \(n-k\) have the same circular pattern only if they are integer translates. For the golden slope this is the cutoff for the binomial count in [A374411](https://oeis.org/A374411), as in [3771](https://github.com/blakestone-x/math/blob/9806cdde3f6d965687c03e6759ce8eb7d0950e71/A374411/rotation-deletion-rigidity-3771/theorem.md).

**Theorem.** For every irrational \(\theta\) of bounded continued-fraction type,
\[
 R_\theta(k)=M_\theta(k)+O_\theta(k),\qquad
 M_\theta(k)=\max_{1\le d\le k}\frac{k-d}{\|d\theta\|}
          =\max_{\substack{q\le k\\q\ \mathrm{a\ convergent\ denominator}}}
                \frac{k-q}{\|q\theta\|},
\]
as \(k\to\infty\). The error constant is not claimed uniform over slopes. Thus one-swap collisions are asymptotically extremal at the leading scale even when arbitrary collisions are allowed. This does not classify the collision shapes or give an exact cutoff at each \(k\).

For \(\theta=(3-\sqrt5)/2\), \(\phi=(1+\sqrt5)/2\), and the Fibonacci denominators \(F_j\),
\[
 R_\theta(k)=\sqrt5\max_{F_j\le k}F_j(k-F_j)+O(k).
\]
In particular the exact lower and upper normalized limits are
\[
 \liminf_k \frac{R_\theta(k)}{k^2}
 =\frac{\sqrt5\phi}{(1+\phi)^2}, \qquad
 \limsup_k \frac{R_\theta(k)}{k^2}
 =\frac{\sqrt5}{4}.
\]

## Inputs and the lower bound

Write \(\delta(h)=\min_{1\le j\le h}\|j\theta\|\). The unimodular best-approximation argument of [3777](https://github.com/blakestone-x/math/blob/44efce726a55924d701debd14f3a90b117c78db5/A374411/sharp-rotation-deletion-scale-3777/theorem.md) attains this minimum at the last convergent denominator \(q\le h\). Indeed bounded type also gives \(\|j\theta\|\ge c_\theta/j\) for all \(j\ge1\): when \(q\le j<Q\) for successive denominators, \(\delta(j)\ge1/(q+Q)\) by the convergent determinant and \(Q=O_\theta(q)\). Best approximation implies that taking a maximum over all \(d\) or just convergent denominators in \(M_\theta(k)\) is equivalent.

For bounded type the ambient \([n]\) orbit has count \(n|I|+O_\theta(\log(n+2))\) on every circle interval \(I\). At each convergent length \(q\), compare its orbit block to a translated regular \(q\)-grid with pointwise displacement \(<1/q\); only \(O(1)\) points can cross the endpoints of any interval. Chop off the largest convergent block repeatedly. The ratio of neighboring denominators is bounded, so each step removes at least a fixed positive fraction of the remainder. The proof uses only \(O_\theta(\log(n+2))\) blocks. Open and closed intervals differ by at most two labels.

Use also the absolute bounded-remainder estimate of [3778](https://github.com/blakestone-x/math/blob/ae46191d307994d4eb6c29da5a78e31c50c2beac/A374411/cutoff-irrationality-exponent-3778/theorem.md): a half-open circle arc of length \(\|q\theta\|\) for a convergent denominator \(q\) contains \(n\|q\theta\|+O(1)\) ambient points, with absolute error less than 2 in the orientation where \(q\theta\) has positive small error. For any open arc of that length, the error is bounded absolutely as well. Orientation is immaterial for the latter statement.

The largest denominator \(q\le k/2\) is of order \(k\), and \(\delta_q=\|q\theta\|<1/q\), so \(M_\theta(k)\gg_\theta k^2\). A maximizing denominator tends to infinity: finitely many fixed denominators contribute only \(O_\theta(k)\). With that maximizer, the swap \(2\leftrightarrow q+2\) and the bound in 3778 give a collision at \(n=\lfloor(k-q-1)/\delta_q\rfloor\), provided it is at least \(k+2\). This holds for all sufficiently large \(k\), since \(1/\delta_q=O_\theta(k)\), making the proposed \(n=M_\theta(k)-O_\theta(k)\). Hence \(R_\theta(k)\ge M_\theta(k)-O_\theta(k)\).

## Upper bound for arbitrary collisions

We may restrict to \(c k^2\le n\le C k^2\) with positive constants depending only on \(\theta\). Choose \(c\) smaller than a lower constant for \(M_\theta(k)/k^2\), so smaller \(n\) cannot threaten the desired upper bound on the last collision. The upper \(C\) comes from the finite convergent upper bound in 3777. All estimates in the rest of the proof are uniform in this \(n\)-range.

Take a nontranslation collision. Pair labels by numeric ranks as \(a_i,b_i\) for \(1\le i\le n-k\), and write \(d_i=b_i-a_i\). The sequences \(a_i-i\) and \(b_i-i\) are nondecreasing with values in \([0,k]\). Consequently
\[
 D=\max_i d_i-\min_i d_i\le k,\qquad \sum_i |d_{i+1}-d_i|\le2k.
\]
Nontranslation means \(D>0\). Because the circular patterns agree, the numeric ranks occur in the same oriented circular order in both sets. For consecutive ranks \(i,j\) in this circular order write \(g_A(i,j),g_B(i,j)\) for their positive clockwise gap lengths. Their difference satisfies
\[
 g_B(i,j)-g_A(i,j)\equiv(d_j-d_i)\theta\pmod1.
\]
Call this circular edge changed if \(d_i\ne d_j\), equivalently if its gap lengths differ.

1. **Only a bounded number of changed circular edges.** Every gap has at most \(k\) ambient points in its interior, all deleted from its set. The interval estimate implies that all gaps are \(O_\theta(1/k)\). On a changed edge, the larger gap has length at least \(\delta(k)\ge c_\theta/k\), as its difference from the smaller gap has absolute value at least \(\delta(k)\). It thus contains at least \(n c_\theta/k-O_\theta(\log(n+2))\gg_\theta k\) deleted points. For each of the two subsets its own gap interiors are disjoint. Charging a changed edge to the subset with the larger gap proves there are \(O_\theta(1)\) such edges.

2. **Only a bounded number of jumps in numeric rank.** For any pair of indices \(i,j\), traverse the common circular order from one to the other. The congruences telescope. Since only \(O_\theta(1)\) edges are changed and every gap length is \(O_\theta(1/k)\),
\[
 \|(d_i-d_j)\theta\|\le O_\theta(1/k).
\]
Bad approximability implies that each nonzero \(|d_i-d_j|\) is \(\gg_\theta k\). When the ranks are read in *numeric* order, the total variation bound \(2k\) therefore permits only \(O_\theta(1)\) nonzero consecutive jumps.

3. **A single subset pays both deletion costs.** Choose indices attaining the minimum and maximum of \(d\). If the minimum occurs earlier than the maximum, positive numeric jumps between these indices have sum at least \(D\); if the maximum is earlier, use negative jumps instead, summing magnitudes. A positive jump is at most the number of consecutive deleted numeric labels strictly between the corresponding adjacent \(b_i,b_{i+1}\), since
\[
 d_{i+1}-d_i=
 (b_{i+1}-b_i-1)-(a_{i+1}-a_i-1).
\]
Negative jumps give the same statement for \(A\). Hence one subset has at least \(D\) deletions in a union of \(O_\theta(1)\) disjoint numeric intervals, each of length at most \(k\).

The differences \(g_B-g_A\) sum to zero around the circle and are not all zero. Hence the very same subset also has a gap longer than the matching gap in the other subset. Their length difference has magnitude at least \(\delta(D)\); since the smaller gap is positive, an arc of length exactly \(\delta(D)\) fits strictly inside the larger one. Its interior deleted labels number at least \(n\delta(D)-O(1)\) by the convergent bounded-remainder estimate. The intersection of these angular deletions with the preceding numeric intervals has size \(O_\theta(1)\): within each numeric interval of length at most \(k\), all orbit points have pairwise circle distances at least \(\delta(k)\gg_\theta 1/k\), whereas the containing gap has length \(O_\theta(1/k)\). There are only \(O_\theta(1)\) intervals to count. Thus
\[
 k\ge D+n\delta(D)-O_\theta(1).
\]
Take the last convergent denominator \(q\le D\), for which \(\delta(D)=\|q\theta\|\). It follows that
\[
 n\le\frac{k-q}{\|q\theta\|}+\frac{O_\theta(1)}{\delta(D)}
 \le M_\theta(k)+O_\theta(k),
\]
using \(\delta(D)\gg_\theta1/k\). This proves the upper bound on every collision in the relevant range and hence on \(R_\theta(k)\), allowing for the final integer step.

## Golden constants

For the golden slope, \(1/\|F_j\theta\|=\phi^j=\sqrt5 F_j+O(1/F_j)\) for all sufficiently large Fibonacci denominators. Substitution incurs at most \(O(k)\) in the maximum, including the finitely many initial denominators. The concave function \(x(k-x)\) is maximized over the Fibonacci denominators by one of the consecutive denominators \(a\le k/2\le b\) bracketing \(k/2\), once \(k\) is large. On \(2a\le k\le2b\), the normalized product \(a(k-a)/k^2\) decreases, and \(b(k-b)/k^2\) increases. The maximum of these two has minimum \(ab/(a+b)^2\) at the integer \(k=a+b\). Since \(b/a\to\phi\), this gives the exact lower limit. For \(k=2F_j\) the value \(1/4\) is attained, and the parabola bound gives the exact upper limit. The limits differ, so the normalized cutoff does not converge. In fact its set of subsequential limits is the full closed interval between them: in each consecutive Fibonacci block, normalized values sample the two continuous monotone branches on a mesh of size tending to zero, and the error after dividing by k² is O(1/k).

## Why bounded type is needed

For a large convergent pair q,Q with Q≥q+2, at k=q and n=Q the short swap arc has no interior ambient label by the separation of Q consecutive points. The swap costs exactly q deletions, so Rθ(q)>Q. This illustrates why the subtraction k−q in the bounded-type envelope is not a general uniform estimate when the next denominator can be much larger than q².

## Attribution and scope

The deletion question is specific to circular rank patterns. Ambient rotation orders and their Farey structure are classical; see [Bockting-Conrad, Kashina, Petersen and Tenner, *Sós Permutations*](https://arxiv.org/abs/2007.01132). The discrepancy inputs are the elementary convergent-grid estimate and the convergent bounded-remainder estimate of 3778, with classical context in [Grepstad and Lev](https://arxiv.org/abs/1404.0165). A targeted December 18, 2026 check did not locate the deletion-cutoff envelope in those sources. No broader priority claim, external peer review, exact finite threshold, or assertion about the separate greedy two-deletion conjecture.

Independent internal reconstruction checked the two different orders used in the argument, the budget charge to the same subset, the control of overlaps by rank separation, and the rounding to the final collision. No computation is an assumption.
