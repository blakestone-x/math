# Ten distances, no isolated diameter edge, and the weak minimum gap

Let $n\ge21$ distinct planar sites have diameter $D$ and second-largest distinct distance normalized to one. Suppose **no component of the diameter graph is a single edge**. Isolated vertices are allowed. Let $m$ be the shortest distance and $\mu(t)$ the number of unordered pairs at distance $t$. Assume
$$
                 m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2.
$$

A **cut** is a unit pair between diameter isolates. A realized distance is **rare** if its multiplicity is at most $n$.

**No-cut theorem.** If there are no cuts and at most ten distinct positive distances occur, there are two different rare distances.

**Arbitrary-cut corollary.** The same conclusion holds with any number of cuts, and the ten-distance restriction may instead be replaced by
$$
                  \binom n2-\mu(D)<10(n+1).
$$
In particular, at orders 21 and 22 no restriction on the number of distances or cuts is needed. The weak minimum bound and exclusion of single-edge components still apply.

There is no hull condition. We prove the no-cut theorem first, without using a cut-specific ledger.

## 1. Reduction

Assume no cuts, at most ten distinct distances and fewer than two rare distances. By [2199](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md) the diameter graph is a forest. Hence the diameter is rare and all nondiameter distances occur at least $n+1$ times.

Write $h$ for the number of nontrivial components.

* For $h=1$, graph diameter at most four (in edges) is covered by [2244](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md), part 2; graph diameter at least five by [2265](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md), with the given minimum bound.
* For $h=2$ without cuts, the residual case of [2342](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/ten-label-two-component-diameter-forest-reduction-2342/theorem.md) requires a bare path with at least four edges together with a single edge. That single-edge component is excluded by hypothesis.

It remains to handle $h\ge3$ without cuts. We give a direct unit-count bound in this case.

## 2. A deficit formula with no cuts

Call distances below one low. Each next distance after a rich one is less than twice it by [1319](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md). Prepending successive halves as needed, the low distances therefore fit
$$
 0<\lambda_1<\cdots<\lambda_8<\lambda_9=1,\qquad
             \lambda_{r+1}\le2\lambda_r\quad(1\le r\le8). \tag{1}
$$
If there are no low distances one could simply take the eight successive halvings of one. Only containment matters; $m$ is unchanged.

Choose one diameter per component. Their directions are distinct modulo $\pi$ by strict crossing. For consecutive directions at projective angle $\theta$, orient the segments to make that angle. The sum of their vectors is unchanged by swapping heads, and both swapped lengths are at most one since their ends lie in different components. Thus $2D\cos(\theta/2)\le2$. The gaps sum to $\pi$, so $D\le\sec(\pi/(2h))\le2/\sqrt3$.

Use the original lifted diameter list and active-unit mark rule of [1964](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md) §§1–3. Its active-pair bound holds even with fewer than two inactive sites. There are $a$ active sites (diameter endpoints). In one half-period each component forms a block of diameter cells; consecutive cells advance either one coordinate by one or both by one (a jump). At the half-period seam the two advances exchange. The $h$ jumps separate the blocks. The other $a-2h$ steps are single; every block has at least one. Write $u$ for repeats of the same single-step type. There are $a-3h-u$ changes between unlike successive singles, each with one candidate active unit at the original corner. Let $k$ be the difference between this count and the actual number of internal active unit pairs, a nonnegative slack. At jump $J:(W,R)\to(N,S)$ there are two crossed-leg slots $WS,NR$; let $b_J$ count the missing ones. These cross-component pairs belong only to this jump since $h\ge3$. Hence the number of active unit pairs is
$$
                    e=a-h-u-k-\sum_J b_J.
$$
No realizability of all slots at once is assumed.

The disk intersection $K$ of the closed unit disks centered at all actives has interior: the center of the axis-parallel bounding box of the actives lies within $D/\sqrt2<1$ of all of them. By [2255](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 every diameter isolate has zero, one or two active supports (unit contacts). A double support selects one transition of successive positive arcs. The arcs are connected, occur in cyclic order of their centers by the reversed exposing normals, and there are at least three, so at most one double can select each gap. The visible centers are the actives after suppressing strict intermediate mates in diameter fans. These leaves correspond precisely to repeated single steps, so this changes neither side of any jump. All other transitions are seams between two diameter mates of a common pivot.

For such mates take a diameter of a different component. It crosses both spokes and therefore does not cross the mates' chord. If that chord had length at least one, the diagonals of the four sites would sum to more than $D+1$ although each is cross-component, impossible. Thus the span $x$ is below one. The farther intersection of the two unit circles has distance greater than one from the pivot. The other is at pivot distance
$$
      \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w,
$$
by strict increase up to $x=1$. Neither can be a diameter isolate, even at $m=w$.

Let $j_J$ count actual double selections on the two ordinary sides $WN,RS$ of jump $J$, and $i$ the isolates without supports. Since there are no cuts, counting units on the original sites gives
$$
\begin{aligned}
 \mu(1)&=e+(n-a-i)+\sum_J j_J,\\
 n-\mu(1)&=u+k+i+\sum_J(1-j_J+b_J).                      \tag{2}
\end{aligned}
$$

## 3. Each jump pays its own debit

The final local statement of [2342](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/ten-label-two-component-diameter-forest-reduction-2342/theorem.md) applies with $h\ge3$, no cuts, $n\ge21$, (1), the weak minimum bound and the scale just proved. Both blocks at every jump have at least two edges. Thus the case $j_J=2,\ b_J=0$ is impossible.

For clarity, in the original list put the preceding single step in the first coordinate by interchanging the two coordinates if needed. The consecutive entries are $(Z,R),(W,R),(N,S)$, with cyclically ordered $W,N,R,S,Z$ up to reflection, even if $Z$ is subsequently suppressed. The two blocks meet only at this jump, so $WN,RS,ZN,ZS$ cannot be marked at another jump and are not its crossed legs. They are low, as is the sibling chord $WZ$. With both legs marked, the three diameters $RZ,WR,NS$ and two units $WS,NR$ are exactly the five-site input of [2341](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md). Actual doubles at $WN$ and $RS$ are distinct; each sees every site except its own two supports and itself at low distance by the no-cut assumption and absence of triple contacts. This supplies the two selected sites and any fourteen further sites of that local obstruction. These contacts are measured in the original set; passing to the local 21-site test needs no inherited multiplicity.

Consequently every summand in (2) is nonnegative, giving $\mu(1)\le n-u-k-i\le n$. This contradicts richness of the unit distance and proves the no-cut theorem. In fact the unit bound in §§2–3 holds for any no-cut forest as there, with $h\ge3$, every nontrivial component multiedge and all lows in (1): richness was used only to supply that palette. $\square$

## 4. Combining the two cut regimes

If the conclusion of the corollary fails, [2199](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md) again gives a forest, so the diameter is rare. Thus the numerical condition, if used, permits at most nine nondiameter distances because each occurs at least $n+1$ times. In particular at orders 21 and 22 the condition is automatic here: there is a nontrivial component and it cannot be a single edge, so $\mu(D)\ge2$ and respectively $210-2<220$ or $231-2<230$.

We now have at most ten distances in every case of the corollary. With no cut the preceding theorem applies. With at least one cut the original set satisfies [2356](https://github.com/blakestone-x/math/blob/0f87bc6f6106e7c7bc53ef07d9bddf3655eba1bf/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md): $n\ge21$, every nontrivial diameter tree has at least two edges, $m\ge w$, and there are at most ten distances. Its conclusion gives the same contradiction. $\square$
