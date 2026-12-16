# Lower-deficit nineteen-point forests with a retained three- or five-path

**Theorem.** Let $S$ be 19 distinct planar sites, with three largest attained distances $D>1>d$, minimum at least $\sqrt{D^2-1/4}-\sqrt{3}/2$, and an original diameter forest with $h$ nontrivial components. After suppressing strictly intermediate diameter-fan leaves, suppose a whole retained component is a path on $R$ vertices and $(h,R)$ is $(5,5)$ or $(6,3)$. Write $p=D^2-1$, $\delta=1-d^2$ and $\sigma=D-1$. If $\delta<p-2\sigma^2$ or $\delta\ge p$, then there are two distances that each occur on at most 19 unordered pairs, except possibly in the following necessary case:
- $(h,R)=(5,5)$ and $2p/3<\delta<p-2\sigma^2$.
- The only original hidden leaf $H$ lies at the middle pivot $v_3$ of the chosen path. The other four components are bare. There are no cuts or pins, and all five outside sites are ordinary doubles.
- Exactly two original marks are missing and both are vacant cross legs. Both bordering switches change from unit to missing after suppression, with both reduced switch diagonals $v_1v_4,v_2v_5$ at distance $d$.
- Restoring $H$ adds two $d$-pairs to original active vertices and one or two $d$-pairs to doubles supported at true terminal pivots $v_2$ or $v_4$.

This is not a realizability claim. The upper middle band and unrestricted Erdős #132 are not resolved here.

## Scale and original population

For $(5,5)$ take edges 1 and 4 of the retained path and one from each of the other four components; for $(6,3)$ take an edge from each of the six components. These are six original induced diameter witnesses, since suppression only deletes leaves. The head-exchange comparison of [3331][core] gives $D\le\sec(\pi/12)<26/25$. The weak minimum excludes a selected seam and the forest makes $D$ rare. Assume that both $1,d$ are rich. The $\delta\ge p$ and $\delta\le 2p/3$ original arguments of [3331][core] apply before deletion: in the second range the raw bound is $n-(a-u)-c-2h-1\le5-2h<0$. Here $a$ counts active sites, $u$ hidden sites and $a-u\ge R+2(h-1)=13$.

Work henceforth below $p-2\sigma^2$ and above $2p/3$. Use the original ledger of [3331][core] and the notation of [3334][lower]. The number of other nonbare components is $T$; the active count is $a=13+T+y+u$ with $y\ge0$ (and $y=0$ if $T=0$). Write $q$ for occupied jumps, $c=2q+x$ for cut sites, and $e,j,i$ for singles, ordinary doubles and pins in the outside set $F$. Write $M$ for original missing switches, vacant cross legs and occupied arms, and $f=h-q-j\ge0$. The two original inequalities are
$$
f+M+i+u\le h-T-2,\qquad
2u+M+2T+q+x+e+2i+y\le4.
$$
Consequently $u\le2$. Deleting all hidden leaves keeps the three ranks (their original unit and $d$ counts exceed 19 and lose at most four and eight respectively), minimum bound, leg/arm marks, supports, cuts and bare status. Let $M'$ be the reduced missing count, $\Delta=M'-M$, and $\ell$ count the removed $d$-pairs. The local deletion rules in [3331][core] give $\ell\le4u$, $\Delta\le2u$, and at most two lost pairs per hidden site into actives/cuts plus at most one isolate loss per eligible genuine extreme across a fan run. This uses actual supports, not unit richness on the reduced set.

## Raw strict-lower charge and two local savings

On the actual reduced set (or the original if $u=0$), use the local strict-lower charge of [3334][lower], equation (2), which has no order threshold in its local hypotheses. There are $\Lambda=\max(0,R-4)$ true strict centers, and the number $a_\star$ of reduced nonbare stars is at most $T+1$ for $R=3$, at most $T$ for $R=5$. Thus $a_\star-\Lambda\le T+1$ when $h=6$, and $a_\star-\Lambda\le T-1$ when $h=5$. Inserting the sharp bounds directly, and restoring $\ell-u$, gives in each case the same estimate:
$$
\begin{aligned}
\mu(d)-19
&\le |F|-3h+a_\star-\Lambda+f+3M'+i+\ell-u\\
&\le -7-3u+2M-T-y-c+3\Delta+\ell. \tag{1}
\end{aligned}
$$
Here $|F|=6-T-y-u-c$, and the original richness inequality is used only on $f+M+i$. The charge applies on the reduced six-witness scale, with the original minimum; the raw pin, cut, terminal and short-window charges are the local ones, not the large-order conclusion.

There are two refinements:
1. If the genuine $P_5$ has **both** reduced switch marks missing, the coarse allowance loses at most three distinct center rebates across these switches, not four. By [3293][overlap]'s local ownership, the rebates affected by $v_1v_4$ lie at $v_2,v_3$, and by $v_2v_5$ at $v_3,v_4$. This includes the true terminal specials and the one strict center, counted once. The single separate direct-pair charge for each absent switch is present only if its diagonal equals $d$. Thus save one against (1) when both switches are missing, and save another for each of these missing diagonals not at $d$.
2. In any no-cut subcase used below, the pure double $d$-graph is a subgraph of the host of vacant positions cut at the chosen nonbare component. This is the strict-lower reciprocal opposite-shore test of [3334][lower] and [3285][virtual], used on the reduced set with its genuine active hull and six-witness scale, not the optional global population bound of 3285. A $d$-neighbor of a double must be supported on its opposite shore. In particular, a single supported at a true terminal pivot of a $P_5$ can tie at most one double (the one on its only incident jump). Thus the pure double graph, and the graph with at most one such single attached, save at least one pair against $|F|$ whenever nonempty and without pins. For a $P_5$ at $h=5$ with all five doubles and both terminal pivots selected, the graph cannot be connected: four corrected bare jumps would flip the coordinate label four times by [3335][parity]. The two pivots $v_2,v_4$ have the same row label *along* the original five-vertex path and opposite labels on its complementary route after the half-period exchange. Hence in this subcase there are at least two components, saving two.

## Check the original hidden counts

**No hidden leaves.** For $h=5$, $M\le3$ and (1) is at most $-1$. For $h=6$ it is at most one; only $M=4$ could be positive. Then the second population bound forces $T=q=x=e=i=y=0$ and $j=6$. The pure double forest saves one.

**Two hidden leaves.** The budget forces $M=T=q=x=e=i=y=0$ and $j=4$. For $R=3$ there is no switch, so (1) is at most $-13+8<0$. For $R=5$ there are just two reduced switch tests since every other component is bare. If at most one becomes missing, (1) is at most $-13+3+8<0$. If both do, (1) is at most one; their shared strict center gives the first refinement, closing the row.

**One hidden leaf.** If $R=3$, either $T=0$, or $T=1,y=0$ and the other nonbare retained component is also a three-path. There is no switch in either situation; (1) gives at most $-10+4+4<0$. If $R=5$ and $T\ge1$, the budget forces $T=1$ and $M=0$, so (1) is at most $-10-1+6+4<0$.

It remains that $R=5,T=0,y=0,M\le2$. If $\Delta\le1$, (1) gives at most $-10+2M+3+4\le1$. Positivity requires $M=2$, hence all outside sites are doubles and there are no cuts or pins. Save one by the double forest. For $\Delta=2$, both reduced switch marks are missing, and their original comparators were both unit. Only the central fan at $v_3$ can expose both reduced switches, since a fan with one terminal extreme has only one actual bordering switch. Subtract the overlap saving in refinement 1; (1) becomes at most
$$
-5+2M-c+\ell.
$$
This closes $M=0$ as $\ell\le4$. For $M=1$ a cut gives $c\ge2$ and already suffices; otherwise only $\ell=4$ needs a saving. There are then no pins, at most one single, and two lost isolate pairs. If an actual single is among those two, its support must be one of $v_2,v_4$, the two actual fan extremes. In that case refinement 2 saves one. If no single is a lost target, both isolate losses go to different doubles at the two end jumps, since the extremes are the different true terminal pivots. When there is no single the pure double graph suffices. If there is a single not in the loss list, four doubles occupy five possible gaps, with both end gaps occupied. An unfilled internal gap splits the pure double host, leaving at most two double–double edges. The single can have at most two double neighbors at any one support, because that support belongs to at most two actual jumps and a double neighbor must nominate it on its opposite shore, as in [3285][virtual]. Thus there are at most four internal pairs on the five outside sites and the required saving still holds.

Finally for $M=2$ there are no cuts, singles or pins. We obtain at most $\ell-1$ before the double rebate. For $\ell\le2$ the pure double forest suffices. If both isolate losses occur, both end double supports are the pivots, so the host splits by parity. If $\ell=3$ and both isolate losses occur, that saves two and closes the row. In all remaining rows the raw excess after the forest saving is at most one. If either of the two missing reduced switches is not at $d$, its unused direct-pair charge gives the final saving. Otherwise the stated $M=2$ conditions hold, including two active losses and at least one isolate loss. This proves the stated necessary residual.

[core]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
[lower]: https://github.com/blakestone-x/math/blob/50720722317823010609f976d346a72c611def88/Erdos-132-convex-lattice/complete-four-surplus-w19-3334/theorem.md
[overlap]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[virtual]: https://github.com/blakestone-x/math/blob/a892bfb0cf3c724c46ca3aa8e731637e12d7f6a3/Erdos-132-convex-lattice/one-bare-no-cut-idle-interior-3285/theorem.md
[parity]: https://github.com/blakestone-x/math/blob/b53caf39aaa1614afb60befaba0bfb44aa505592/Erdos-132-convex-lattice/four-surplus-w18-endpoint-parity-3335/theorem.md
