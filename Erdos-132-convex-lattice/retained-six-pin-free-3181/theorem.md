# Pin-free retained six-paths, with or without a cut (3181)

Let $S$ be $n\ge19$ distinct planar points with greatest two distances $D>1$ and one. The diameter graph apart from isolates is one tree with retained path $P_0,\ldots,P_5$: only true leaves strictly between the two extreme mates of a pivot are suppressed. Suppose every diameter isolate has a unit partner. Then two distinct original distances occur on at most $n$ unordered pairs each.

There is no bound on the number of distances, no restriction on the number of suppressed mates, and no cut assumption. The cut case is [3167][3167]. We prove the no-cut case below. The case of no omitted leaves is already covered by [3177][3177].

## 1. The no-cut angle bounds

Assume failure and write $u\ge1$ for the number of omitted leaves and $b$ for actual selectors, where a selector is an original isolate unit from a pivot's two retained extreme mates. With notation as in [3136, §2][3136], let $L,G,O$ count missing original switches, missing unit legs and missing ordinary doubles. The **no-cut** original unit ledger is $u+L+G+O\le b\le4$, since there are no pins. In particular $b\ge1$. By [3145][3145] each actual selector has displacement equal to the original minimum $m>D-1=\sigma$. The common selected turn is $t$ with span $z=2D\sin(t/2)<1$, by strict monotonicity of the near selector formula in [2265][2265]. It gives $m<2\sigma/\sqrt3$ and $p:=D^2-1>m^2+\sqrt3\,m$.

The successive alternating diameter vectors have four positive turns $t_j\in(0,\pi/3)$ and total sweep $\Theta<\pi$ as in [2265, §§1–3][2265]. Their first and last vectors differ by the sum of the two ordinary leg vectors with suitable signs, of norm at most two because their endpoints are not diameter mates. Hence $\Theta+2\arccos(1/D)\le\pi$. The product of neighboring retained spans is at least $D\sigma$ by the consecutive three-edge Ptolemy comparison in [3136][3136], and a span is at most $D$ times its turn. Thus $\Theta\ge4\sqrt{\sigma/D}$ and
$$
       (4+2\sqrt2)\sqrt{\sigma/D}\le\pi,\qquad
       D<1.274,\qquad m<.317.
 \tag{1}
$$
The left side is increasing in $D$ and exceeds $22/7$ at $1.274$; the last bound uses $m<2\sigma/\sqrt3$. In particular $D+m<\sqrt3$.

We will use one further elementary leg bound. If at least three of the four retained turns equal $t$, then
$$
                           z<.619 .                         \tag{2}
$$
To see this, the four-edge leg with turns $(t,t,x)$ or $(x,t,t)$ strictly increases in $x$; the leg with $(t,x,t)$ strictly decreases in $x$. Indeed its length in the first case is $D\sqrt{1+(2\cos t-1)^2-2(2\cos t-1)\cos(t+x)}$, and in the second it is $4D\sin(t/2)\cos((t+x)/2)$. These follow from the alternating vector sum. If the exceptional turn is terminal, the opposite leg uses only $t$. If it is internal, one leg has it at the end and the other in the middle; thus at least one leg is at least the equiturn leg $2z\cos t$. Since both actual leg lengths are at most one, $2z\cos t\le1$. Now $2z\cos t=2z-z^3/D^2>2z-z^3$, and $2z-z^3\ge1$ on $[(\sqrt5-1)/2,1]$ by factoring the cubic, so $z<(\sqrt5-1)/2<.619$. The same monotone comparison shows that if the two legs are equal and at least three turns are equal, then **all four turns are equal**, regardless of whether the legs are unit.

## 2. Leaf matches and two grids

Write $A$ for the active sites and $B$ for the supported isolates (here all isolates). By the sibling classification [2787][2787] as used in [3167, §1][3167], active minimum pairs join consecutive true leaves of a common pivot; its short threshold applies since the near displacement bound gives $w:=\sqrt{D^2-1/4}-\sqrt3/2<2m/\sqrt3$. Each active site has at most one isolate neighbor at $m$: its ray to such a neighbor makes an angle at most $t/2$ with any fixed diameter mate ray, by $(p+m^2)/(2Dm)=\cos(t/2)$. Two such rays would have angle at least $\pi/3$ by separation. Every minimum pair in $B$ is a hull side by the short-normal argument of [3136, §2][3136], since $D+m<\sqrt3$.

If a true leaf has an isolate minimum partner, that partner is supported only by the leaf's pivot. Use the proof of [3167, §2][3167]: it needs $m<2\sigma/\sqrt3$, $p>m^2+\sqrt3m$, the fan span at most one, and $D<\sqrt3$, not a cut. For the terminal leaf in that argument, the opposite edge $P_4P_5$ crosses both actual diameters through $P_1$ and does not touch either, with neither endpoint matched to the leaf or its sibling; hence it gives the two short diagonals exactly as in that proof. The no-cut condition only simplifies the possible supports: all are active.

Consider a maximal run of true sibling leaves joined successively by minimum chords. With two successive matched leaves in such a run, their partners lie on its pivot's unit circle at angular gap
$$
         k\delta+\epsilon,\qquad \epsilon\in\{-2\theta,0,2\theta\},\qquad
         \delta=2\arcsin(m/(2D)),\quad \beta=2\arcsin(m/2),
$$
where $k$ is their separation in steps in the run. The cosine and sine laws of [3167, §3][3167] give $\sin\theta=z\sin(\delta/2)$, $0<2\theta<\delta<\beta$, and $2\theta\le z\delta$ by convexity of $\arcsin$. These statements use only the preceding match-to-pivot conclusion and the common selected displacement, not a cut.

We claim none of these gaps is a positive integer multiple of $\beta$. In all cases
$$
 \beta-\delta\le\frac{m\sigma}{D\sqrt{1-m^2/4}},
 \qquad
 \frac{\beta}{\delta}\le\frac{D}{\sqrt{1-m^2/4}}<1.291 .
 \tag{3}
$$
The first two inequalities follow by bounding the derivative of $\arcsin$ at $m/2$ and using $\delta\ge m/D$; the numerical bound uses (1) and $\sqrt{1-.317^2/4}>.987$.

**One-step separation.** A selected span has an adjacent span below one, so $z>D\sigma$ by Ptolemy. Also $D\sqrt{1-m^2/4}>1$ since $p>m^2>D^2m^2/4$. Thus $\beta-\delta<m\sigma<mz/D\le2\theta$. The three possible values for $k=1$ are in $(0,2\beta)$ and none equals $\beta$.

**Two-step separation.** A run with three true leaves requires $u\ge2$. If $b\ge3$, there are adjacent equal selected turns, so $z\ge\sqrt{D\sigma}>2\sigma/\sqrt{1-m^2/4}$. The strict inequality follows from $D(1-m^2/4)>4\sigma$, since $m<2\sigma/\sqrt3$, $\sigma<.274$, and $1-3\sigma-D\sigma^2/3>0$. By (2), $2-z>1.381>\beta/\delta$.

For the remaining $b=2$ case, $u=2$, all original switches and both legs are actual units, and both omitted mates must be in a single **terminal** fan if a run has three true leaves. By reversal let it be pivot 1. Set $s=t_1$ and let $x<s$ be its effective partial turn toward edge $P_1P_2$, using the original adjacent spoke. The original equal switch equations, in the notation of [3178, §1][3178], give
$$
         F(x,t_2)=F(t_2,t_3)=F(t_3,t_4),\quad
         x=t_3,\quad t_2=t_4.
$$
The two selected pivots must be 2 and 4: pivots 1 and 3 have distinct turns, and choosing either 2 or 4 along with either of them would give three equal turns and hence all equal by the equal-leg result following (2), contrary to $x<s$. Write $t=t_2=t_4$. The leg with turns $(t,x,t)$ is unit, so $z=1/(2\cos((t+x)/2))$. Since $s>x$, $\Theta=s+2t+x>2(t+x)$ and $\Theta<\pi$, giving $z<1/\sqrt2$. Also the two neighboring spans at $(t,x)$ have product at least $D\sigma$. The sine product bound at fixed sum implies $\cos((t+x)/2)\le(1+1/D)/2$, and so $z\ge D/(D+1)>2\sigma/\sqrt{1-m^2/4}$. For the final inequality, $2\sigma(D+1)/D$ is increasing and is less than $.98$ at $D=1.274$, while the square root is above $.987$. Again $2-z>2-1/\sqrt2>1.291>\beta/\delta$.

In both subcases for $k=2$, (3) and $2\theta\ge mz/D$ give $2\theta>2(\beta-\delta)$. Therefore $2\delta-2\theta>\beta$ by $2\theta\le z\delta$ and $(2-z)\delta>\beta$, while $2\delta<2\beta<2\delta+2\theta<3\beta$. This excludes all integer multiples for $k=2$.

**Three-step separation and maximum run length.** A run with four true leaves requires either at least three omissions at one terminal pivot or all four omissions at a single internal pivot, since the true leaf counts are $1+o_1,o_2,o_3,1+o_4$ where $o_j$ counts omissions in that fan. If $u=3$ all omissions are at that pivot, touching just one switch. For $b=3$, both legs and all switches are unit, and the equal-leg result gives all retained turns equal; for $b=4$ there are already four equal turns and at least two actual unit switches. Either way a touched original switch with an untouched actual unit is impossible by [3178, §1][3178]. If $u=4$, all four selectors and all marks occur, and every switch must be touched by the same argument. This excludes all four omissions at one fan (terminal or internal, since either leaves an untouched switch) and hence excludes any run of five. With three omissions at terminal pivot 1, the last omission must be at pivot 3 to touch both remaining switches (or use the mirror case). The two partial turns at pivot 3 must both equal $t/2$ by equality of their switch deficiencies against the full turn $t$. Thus $p=D^2F(t,t/2)=z^2(2\cos(t/2)-1)<z^2$. By (2), $D<1.177$ and $m<.205$. Consequently
$$
 (3-z)\delta>2\beta,\qquad z>3\sigma/\sqrt{1-m^2/4}.
$$
For the first use $3-z>2.381$ and $\beta/\delta<1.184$ from (3) with the improved parameters. For the second, $z^2>p$ and $(D+1)(1-m^2/4)>9\sigma$ (the left side exceeds $2(1-.205^2/4)>1.97$, the right side is below $1.593$). By the offset bounds, $3\delta-2\theta>2\beta$ and $3\delta<3\beta<3\delta+2\theta<4\beta$. No multiple occurs for $k=3$. This proves the claim, since all runs have at most four leaves.

## 3. Charging every original minimum pair

The charging proof of [3167, §4][3167] applies to these two grids; we recall its geometry. Between the two successive matched partners in a run, the open short arc of their common unit circle lies strictly inside any other unit disk containing the two partners, by clipping to short arcs. The closed cap between that arc and chord is therefore inside every unit disk that contains all of $B$. Each $B$-site has its own tight unit disk containing $B$, so the outward polygon chain between the partners on the short-arc side of the chord follows that circle, with the angular order of the partners. If every side of the chain were minimum, its angular extent would be an integer multiple of $\beta$, just excluded. Charge one actual nonminimum side to this chain. Chains on a common circle from different consecutive partners are edge-disjoint by angular order; two circles cannot share such a side because their two intersections have separation at least $\sqrt{4-D^2}>1$ by (1), while $B$ has diameter at most one.

In a run of $j$ leaves with $r$ matched leaves, the $j-1$ original active minimum pairs are paid for by its unmatched leaves and the $r-1$ distinct charged sides if $r\ge1$; with $r=0$ unmatched leaves suffice. If $M$ counts the active–isolate minimum pairs, $a=|A|$, and $H$ counts all nonminimum $B$-sides, this shows that active minimum pairs number at most $a-M+H$. Adding the $M$ mixed pairs and the $|B|-H$ pairs within $B$ gives $\mu(m)\le a+|B|=n$. The diameter is rare, giving the required contradiction. $\square$

[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
[3167]: https://github.com/blakestone-x/math/blob/07c778ccad9916ad3aef03a54cd1c486b772dfa8/Erdos-132-convex-lattice/matched-sibling-breaks-3167/theorem.md
[3177]: https://github.com/blakestone-x/math/blob/55151a5f0fb54400d6a728257436bf90b2fd8986/Erdos-132-convex-lattice/bare-six-path-all-orders-3177/theorem.md
[3178]: https://github.com/blakestone-x/math/blob/c702796ddba409c0a8241344ee6bb8fc68c4bb80/Erdos-132-convex-lattice/branched-six-original-switches-3178/theorem.md
