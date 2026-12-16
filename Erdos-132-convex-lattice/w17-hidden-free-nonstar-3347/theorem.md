# Hidden-free W=17 forests with a nonstar retained path

**Theorem.** Let $S$ consist of $n\le21$ distinct planar sites with the three largest attained distances $D>1>d$, with minimum at least $\sqrt{D^2-1/4}-\sqrt3/2$, and with original diameter graph a forest having $h\ge4$ nontrivial components. Suppose no strictly intermediate leaf of a diameter fan was suppressed, and one whole component is a path of order $R\ge5$ with $R+2h=17$. Then at least two distances each occur on at most $n$ unordered pairs. There is no restriction on cuts, pins or missing marks within this scope. This does not cover the $R=3$ shape, the originally hidden cases, or unrestricted Erdős #132.

## Original upper-middle counts

[3346][lower] proves the lower band and the high extreme for these sets and [3330][three] gives $n\le20$. Suppose $n=21$ and the upper middle $p-2(D-1)^2\le\delta<p$, where $p=D^2-1,\ \delta=1-d^2$. The diameter is rare, so suppose both $1$ and $d$ are rich. The original induced edges give $D\le\sec(\pi/12)<26/25$ as in [3346][lower]. Use the notation of [3331][bill]: $B=h-T-1$ bare components, $T$ additional nonbare components, $a=15+T+y$ active sites, $q$ occupied jumps, $c=2q+x$ cut sites, $e,j,i$ outside singles, ordinary doubles and pins, $f=h-q-j$, and $M=s+b+w$ missing switches, vacant legs and occupied arms. All counts are original, with $x=0$ if $q=0$ and $y=0$ if $T=0$. Then
$$
f+M+i\le h-T-2,\qquad M+e+2i+q+x+2T+y\le4.
$$
In particular every double is at a distinct vacancy. Let $\Lambda=R-4$, let $r$ count distinct occupied strict centers of the chosen path, let $k\le e$ count additional full standard columns, and let $I_0$ be the usable idle standard columns among the bare endpoints and the two terminal pivots of the chosen path. Those are disjoint from $\Lambda$. The raw upper bill relative to $|F|$ internal pairs is
$$
\mu(d)-n\le M+r+k+2i-\Lambda-I_0,\qquad
I_0\ge 2B+2-2j-e-4q\ge 2B+2-2(n-a)+e+2i .
$$
Here $F$ consists of all outside sites. The strip, exceptional and ordinary columns are exactly the local counts of [3331][bill] at this six-witness scale. The occupied mixed-word strip bound $c+w$ still applies: if $T,w>0$ the budget forces $T=q=w=1$ and the general $c+2w-1$ is the same; otherwise use the local $T=0$ or $w=0$ bill. Extra idle standard columns, when identified separately below, can be added to a lower bound on $I_0$ as long as they are outside the sites already counted. The second inequality yields
$$
\Lambda+I_0\ge 1+e+2i,\qquad \mu(d)-n\le M+r-1
$$
before internal savings. A strict occupied center requires both consecutive switches missing by [3321][near]; $r>0$ implies $M\ge r+1$ since a chain of $r$ distinct adjacent pairs uses at least $r+1$ distinct switches. As $e\ge r$ this gives $r\le1$.

The ordinary double graph is a forest cut at the chosen path, by [3334][host]; every strict single is isolated in the supported graph. If a strict center remains empty, the same local host opens there and the supported graph is a forest. When the path is the only nonbare component, even without an empty center, adding at most one nonstrict single to the pure double forest preserves acyclicity by [3334][host]: its double neighbors, if two, have to straddle the bare component of its support and lack the reciprocal shortcut. Adjacent cuts do not add graph vertices to this supported part. Thus a nonempty forest saves one pair relative to the count of its sites, and an isolated strict single and nonempty other part save at least two.

We also need the local pin placement test of [3313][pins] and [3316][arms]. A pin-to-supported $d$-pair requires two missing vacant cross legs at its real insertion side, or two distinct missing arms at one occupied end; seams cannot give such a pair. These are the local exposure, radial and arm-placement arguments, with no global long-path assumption. In the only possible pin rows needing a saving below, $M+e\le2$, $q=0$, and if there is a possible tie then $M=b=2,e=0,i=1$. In that case the actual radial test pins the insertion side to the unique vacancy with both missing cross legs. Any double target is its single actual opposite-shore junction: strict exposure inserts it across that side, and true unit–diameter crossing forces the opposite support shore. This is also valid if that vacancy is empty, since an empty vacancy supplies no actual double. Hence the pin has at most one internal contact. The pure double forest then gives at most $|F|-1$ internal pairs. If no pin can tie a supported site, use the supported forest plus the bound $\binom i2$ between pins instead.

## R=9 and R=7

At $R=9$, $\Lambda=5$ and $M+r+k+2i\le4+r\le5$; the raw bound suffices.

At $R=7$, $\Lambda=3$. If $r=1$, a positive row requires $M+k+2i\ge3$. We have $M\ge2,e\ge1$, hence $T=i=0,q\le1$. There are doubles since $j\ge2+M+i+T-q>0$. An empty strict center remains (there are three), so the opened supported forest, with the isolated strict single and the nonempty remainder, saves at least two. The raw bound is at most $4+1-3=2$. If $r=0$, positivity requires $M+k+2i=4$, forcing $q=T=x=y=0$, $k=e$. Since $j+e+i=6$ and $j\le h=5$, we have $e+i\ge1$. If $i=0$, the opened supported forest saves the one needed pair. If $i=1$, then $M+e=2$, and the preceding pin argument saves one: if there is no supported–pin tie the supported forest alone suffices, and otherwise the pure double case applies. If $i=2$, then $M=e=0$, the four doubles give at most three pairs, and the two pins add at most one. This completes $R=7$.

## R=5

Here $h=6,\Lambda=1$. For $M\le1$, $r=0$ and the raw bound suffices. If $M=2$ or $3$ and $r=1$, then $T=i=0$, $e\le2$, and the isolated strict single leaves at most one nonstrict single. The latter with the nonempty DD graph is a forest, so save at least two in total. For $M=2$ this is enough. For $M=3$ we also tighten the idle bound by one, since the strict single's support is not a bare endpoint or a terminal pivot. In this last row $e=1,q=0,j=5$, so the original support-incidence bound $2B+2-2j-e$ on $I_0$ increases by one.

For $M=2,r=0$, save one via the opened supported forest if there are any singles (no pin can then occur). If $e=0$ and $i=0$ use the nonempty double forest; if $i=1$ use the pin argument above. The count of doubles is positive in every row at issue by $j\ge2+M+i+T-q$. For $M=4$, the population forces a pure six-double case, already handled by [3345][filled].

It remains $M=3,r=0$, so $T=i=0$ and $e+q+x\le1$. With $e=q=0$, $j=6$ and the same [3345][filled] case applies. With $q=1,e=0$ we have $x=0,j=4$. Our crude idle bound is zero ($12-8-4$). At least one true end of the chosen path does not face the only occupied jump. Its opposite component is a bare. If no double supports that end, or if its double chooses the leaf, the true pivot is idle; if its double selects the pivot, [3345][filled] makes one of its leaf/pivot columns idle. There is no single at this end and it has no occupied exit. This saves one beyond the crude zero, and the DD forest saves a second.

Finally $e=1,q=0,j=5$. Here the crude idle count is $12-10-1=1$. We show at least one further idle standard column beyond this bound. If any double at a true end of the chosen path chooses its terminal leaf, one of the counted support incidences is outside the candidate set of the 12 bare endpoints and true pivots: at most ten distinct candidates are supported. Otherwise at least one true end is filled and selects its pivot (there is only one empty gap). If the single is at this end's leaf, its incidence is outside the same candidate set; if it is at the pivot it repeats the double's support incidence. In either event there are at most ten distinct used candidate sites. If the single is at neither end vertex, apply [3345][filled] to this filled end. It forbids simultaneous standard debits at the true leaf and pivot. An idle leaf lies outside the candidate set, while an idle pivot is a used support and hence not among the unused candidates that furnish the crude one. Thus again one further idle standard column is available. The supported forest with the one single saves another pair. The $M+r-1=2$ allowance is exhausted and the upper band is proved.

[lower]: https://github.com/blakestone-x/math/blob/80d88487145d38a44417366c9c917ecb3fd3f062/Erdos-132-convex-lattice/w17-lower-and-two-hidden-3346/theorem.md
[three]: https://github.com/blakestone-x/math/blob/490a8565bcb2b850133f6d842b5ca01c881a6e27/Erdos-132-convex-lattice/order-free-weak-minimum-population-criterion-3330/theorem.md
[bill]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
[near]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
[host]: https://github.com/blakestone-x/math/blob/50720722317823010609f976d346a72c611def88/Erdos-132-convex-lattice/complete-four-surplus-w19-3334/theorem.md
[pins]: https://github.com/blakestone-x/math/blob/437d1222e0a74ae36d6d35e9b30e85bbc75893b7/Erdos-132-convex-lattice/upper-mixed-long-path-closure-3313/theorem.md
[arms]: https://github.com/blakestone-x/math/blob/17ae30e4d19efffc674c670db298780c34858dce/Erdos-132-convex-lattice/upper-one-occupied-arm-with-pins-3316/theorem.md
[filled]: https://github.com/blakestone-x/math/blob/d91a74c14c646ddf454f1e293624a5abd082f5f2/Erdos-132-convex-lattice/five-witness-filled-end-obstruction-3345/theorem.md
