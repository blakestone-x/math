# Two nonstar diameter components with a unit cut at weak minima (3061)

Let $S$ consist of $n$ distinct planar points, for $n=23$ or $24$. Normalize the two greatest realized distances to $D>1$ and one, put $p=D^2-1$ and $w=\sqrt{D^2-1/4}-\sqrt3/2$, and write $m$ for the true minimum. Rare lengths are positive realized lengths with multiplicity at most $n$ on unordered original pairs. A cut is an actual unit pair joining two isolates of the original diameter graph.

**Theorem.** Suppose exactly two components of the original diameter graph contain edges and neither is a star. Suppose $m\ge w$ and at least one actual cut exists. There are two rare distances if **any one** of the following holds:

1. Both original jumps are occupied by cuts.
2. $p\le159/1000$.
3. Some original diameter tree has graph diameter at least four.

In item 1 an occupied jump is the actual two-gap incidence of [1960]; no fictitious cut or pruned site is used. In item 3 graph diameter counts edges. In particular the case not decided here within the stated topology is two original double stars, one occupied jump, and $p>159/1000$. No claim is made for a single-edge component, a smaller minimum, or unrestricted order $23$ or $24$.

## 1. Original weak-cut ledger

Suppose fewer than two lengths are rare. By [2199] the original diameter graph is a forest, $D$ is rare, and $d^2>1-p$ for the third-greatest length $d$. Every other length occurs at least $n+1$ times. There are at least two diameter pairs, so twelve realized labels would cost at least $2+11(n+1)>\binom n2$ for $n=23,24$. The at-most-ten case is [2356], since both components have at least two edges. Hence there are exactly eleven actual ranks.

Open the original active order at an actual cut as in [1960] and [2356, §1]. Active vertices form two strictly ordered chains, with same-chain pairs strictly shorter than one. In this lift the diameter cells in a component advance coordinatewise. There are two jumps between the two blocks, one possibly the wrap. Occupying a jump by a cut precludes active crossed-leg unit marks and ordinary double supports at that jump. At a vacancy the only possible cross-block active unit marks are its two crossed legs. The two original blocks may share both jumps, but the same gap rule applies separately, with no active unit at the occupied jump.

The original active-disk intersection has strict interior, witnessed by the midpoint of a cut. By [2356, §2], no $m\ge w$ configuration has a selected seam: the two actual extreme mates at an internal support lie in the same original chain, their separation is less than one, and the only possible selecting displacement is strictly below $w$. Thus all actual noncut doubles have precisely their designated supports at the two sides of a vacant ordinary jump. They are low (strictly below one) to all other sites: there is no third actual support and no unit pair to any isolate from a noncut double.

Let $q$ be the number of occupied jumps, $g$ the number of nontrivial cut components, $J$ the number of actual noncut ordinary doubles, $M$ the number of missing vacancy marks, $K$ missing cut arms, $u$ repeated steps of the same type, $L$ missing actual switched-step marks, and $i$ pins (isolates with no unit partner). The original identity in [2949, equation (1)] or [2356, equation (2)] gives
\[
 \mu(1)-n=J-M+q-K-2-u-i-L-(g-q),\qquad g\ge q.
\]
The 2 counts the two multiedge blocks. No population or palette enters this identity. If $q=2$, then $J=0$ and the right side cannot be positive. If $q=1$, the sole vacancy admits at most two actual doubles. Thus strict unit richness forces $J=2$ and every nonnegative debit in the identity to vanish. In particular both crossed legs at that vacancy are unit and $u=L=0$.

## 2. Transferring the local seven-site test to two components

Write the full-double vacancy as $(W,R)\to(N,S)$ with actual doubles $X$ at $WN$ and $Y$ at $RS$. As in [2356, §4], these six are in the exact full-double positions of [2400, §1]: $W,N,R,S$ are in strict convex cyclic order after reflection, $WR=NS=D$, both crossed legs and the four indicated unit supports are one, and the remaining seven pairs are low. The word may be read in either direction; swap the chain labels to make its last step before the vacancy an advance in the first coordinate. There are at least two single steps in the preceding nonstar block. Since $u=0$, its last two advances are second-coordinate then first-coordinate. Thus the last three original cells are $(Z,T),(Z,R),(W,R)$, and $WT=1$ since $L=0$.

Here are the needed signs and lengths, matching [2400, §2]'s nearest-position argument but checking its two-block interface. The cut-open chains and pivot order put $R,W,T$ in positive cyclic order in the orientation already chosen; $T$ precedes $R$ in the second chain and $S$ follows $R$ across the vacancy. The lengths $TR,TS$ are low in that chain. The length $TN$ cannot be diametral across different components. Nor is it a unit: $T$ is not a terminal endpoint at this vacancy, and the other jump is occupied and has no cross-block active unit marks. The remaining contacts from $T$ to $X,Y$ are low by their exact support lists. So after swapping rows, namely $(W,N,R,S,X,Y)\mapsto(R,S,W,N,Y,X)$, the extra point $T$ has exactly the incidence and positive sign of the Direct test of [2400, §1], including the newly forced unit $WT$ and every additional site low to $X,Y$. The other original diameter incident to $T$ is allowed by that local test.

In an eleven-label failure, the actual rich-distance gap bounds [1319] give the first squared ratio at most $2+\sqrt3<3.733$, and all following low squared ratios up to one at most four. Together with $d^2>1-p$, weak minimum and $n\ge23$, these are exactly the local test's premises when $p\le159/1000$. That test is local and does not require the later three-component premise of the global [2400] theorem. Thus the full vacancy is impossible under condition 2.

## 3. A diameter bound if either tree has diameter at least four

Choose the first and last edges of an original longest path in that tree. The four ends form a two-edge induced matching: apart from the chosen edges, an adjacency between them would be a chord or would shorten the path separation, impossible in a tree with path length at least four. In the other nonstar choose disjoint end edges of an original path of length at least three. Add any actual cut. The five unoriented directions on the projective half-circle are distinct, because every two of the five segments cross in their relative interiors. This uses [1960] for the cut and the diameter property for disjoint diameters.

Use the head-exchange bounds of [2356, §3]. Two gaps touch the cut and cost at least $\chi=\arccos((3-D^2)/(2D))$ apiece (a cut endpoint shows $D\le2$). Among the other three gaps, at most one joins the two chosen edges from the other tree; that gap costs at least $2\tau$ with $\tau=\arccos((1+1/D)/2)$. All other gaps have both exchanged distances at most one (either different trees or the induced matching), and cost at least $2\psi$, $\psi=\arccos(1/D)\ge\tau$. The sum of the five gaps is $\pi$, so
\[
              \chi+2\psi+\tau\le \pi/2.
\]
At the rational $D_0=1.076568$, direct Taylor lower bounds for cosine give $\chi>.54518$, $\psi>.37942$, and $\tau>.26748$. Their weighted sum $1.57150$ is greater than $11/7>\pi/2$. Each angle increases with $D$ on this domain, so $D<D_0$ and $D_0^2-1<159/1000$. This reduces condition 3 to condition 2. The exact checker verifies only these rational comparisons. ∎

This is a transfer using the pinned public geometric and arithmetic inputs, not a claim of priority, external review, formalization, or a whole-order solution.

Exact reproduction: `sha256sum -c 3061.sha256` and `python3 -IB verify.py | diff -u replay.txt -`.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2356]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2356, §1]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2356, §2]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2356, §3]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2356, equation (2)]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2356, §4]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2400]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/theorem.md
[2400, §1]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/theorem.md
[2400, §2]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[2949, equation (1)]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
