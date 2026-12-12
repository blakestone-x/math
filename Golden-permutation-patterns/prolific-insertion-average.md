# Universal insertion-loss average for prolific permutation circles

Fix \(m>k\ge1\) and \(n=m+1\). A linear row is *\(k\)-prolific* if each deletion of \(k\) positions gives a different standardized pattern. Its breadth is the minimum of position distance plus value difference, using circular distance for a circle. By the [Bevan–Homberger–Tenner breadth criterion, Theorem 2.25](https://arxiv.org/abs/1608.06931), a linear row is \(k\)-prolific precisely when its breadth is at least \(k+2\).

**Per-child formula.** Start with any linear \(k\)-prolific parent and insert its new largest label \(n\). For each old label \(v\), put \(d=n-v\) and let \(t\) be its linear distance from the new label. The deficit from \(\binom nk\) distinct \(k\)-deletion patterns is
\[
\sum_{\substack{v\text{ old}\\d+t\le k+1}}
\binom{n-d-t}{k+1-d-t}.
\]
In particular the contributors add, even if one child has several pairs within breadth \(k+1\). The formula needs no upper bound on the number of such pairs.

**Universal total.** For any circular parent of breadth at least \(k+2\), sum the losses over all \(n(n-1)\) linear children made by insertion and cut. The total is
\[
 2n\binom{n}{k-1}-2\binom{n+1}{k-1},
\]
independent of the parent. This extends the [previous exact distribution](https://github.com/blakestone-x/math/blob/4b559540d3ab39c286a81c670f90f2ac847af621/Golden-permutation-patterns/insertion-deficit.md) to the weakest circular breadth hypothesis that makes every cut \(k\)-prolific. The complete distribution need not carry over: multiple contributing pairs can occur, even while the total is unchanged.

## Proof

A \(k\)-prolific parent is also \((k-1)\)-prolific (also immediate from the breadth criterion for \(k>1\); for \(k=1\) there is one zero-deletion choice). Split the child's \(k\)-deletion choices according as they keep or delete \(n\). Each family is internally injective: for keepers, erase the maximum from their standardized patterns and use the parent's \(k\)-prolific property; for deleters, use its \((k-1)\)-prolific property.

For a choice deleting \(n\), write \(A\) for the \(k-1\) old deletions and \(v\) for the largest old survivor. Equality with a pattern retaining \(n\) forces its old deletion set to be \(A\cup\{v\}\), by erasing both survivors' maxima and using \(k\)-prolificity. The two choices collide if and only if all old labels \(>v\) and all positions strictly between \(v\) and \(n\) belong to \(A\). This is because the two maxima must lie in the same gap amongst the common survivors. If \(R\) is that union of forced deletions, then the deficit counted at \(v\) is \(\binom{m-1-|R|}{k-1-|R|}\), zero when \(|R|>k-1\).

We now show the two forced sets can never overlap in a contributing term. If a larger old label \(w>v\) lies between \(v\) and \(n\), choose the first one from \(v\), and let \(s\) be its old linear distance from \(v\). The \(s-1\) preceding old labels are smaller than \(v\), so \(|R|\ge(d-1)+(s-1)=d+s-2\). Since \(v,w\) already had breadth at least \(k+2\) in the parent and \(w-v\le d-1\), we have \(s+d\ge k+3\). Thus \(|R|\ge k+1>k-1\). Otherwise the two forced sets are disjoint, \(|R|=d+t-2\), and substitution gives the formula.

Now fix an old label \(v\), a direction around the circle, and a distance \(t\) with \(1\le t\le k+1-d\). There is one insertion gap for which the directed arc from \(v\) to \(n\) has \(t\) edges. Exactly \(n-t\) of the \(n\) cuts leave that arc intact, giving linear distance \(t\). Every contributing pair in a linear child is counted once in this procedure: the surviving arc between the two labels determines its direction and length. Each linear child also occurs once, since erasing \(n\) recovers the circular gap and the child identifies the cut. The total loss is therefore
\[
\sum_{j=1}^k j(2n-j-1)\binom{n-j-1}{k-j},
\]
where \(j=d+t-1\), summing \(2(n-t)\) over \(t=1,\dots,j\). To evaluate the sum, put \(z=x/(1+x)\) and take the coefficient of \(x^k\) in \((1+x)^{n-1}\sum_{j\ge1}(2nj-j(j+1))z^j\). The two geometric-series derivatives give \(2nx(1+x)^n-2x(1+x)^{n+1}\), as claimed.

## Relevance and limit

This determines all near-full-length scores of every candidate from a circular parent of the stated breadth using only pairs involving the new maximum. It also identifies the exact average loss under rotation and insertion. It does **not** prove that the candidate maximizing the sum of scores across *all* pattern lengths is among the candidates with zero loss; that is the issue in [Left to Solve A371823](https://lefttosolve.com/p/oeis-a371823).

The [literal checker](verify_prolific_insertion_average.js) replays per-child counts and the total on parents including cases with breadth below \(2k\), and detects multiple contributing pairs.

In the checked example \(m=13,k=3\), the parent circle is
\((1,6,11,3,8,13,5,10,2,7,12,4,9)\), with breadth 5. Inserting 14 immediately after 11 produces distinct contributing pairs \((14,11)\) and \((14,13)\), both of breadth 4, for a loss of 2. The checker verified 7,980 children from 25 parents, including 2,880 children of weaker-breadth parents and 180 multiple-violation children.
