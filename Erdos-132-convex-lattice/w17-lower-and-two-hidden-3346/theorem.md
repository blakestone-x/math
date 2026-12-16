# The W=17 lower band and the two-hidden boundary

**Theorem.** Let $S$ consist of $n$ distinct planar sites with its three largest attained distances $D>1>d$ and minimum at least $\sqrt{D^2-1/4}-\sqrt3/2$. Suppose its original diameter graph is a forest with $h\ge4$ nontrivial components, and after suppressing strictly intermediate diameter-fan leaves one whole retained component is a path of order $R\ge3$. Suppose $R+2h=17$, $n\le21$. Put $p=D^2-1,\delta=1-d^2,\sigma=D-1$. Then at least two distances each occur on at most $n$ unordered pairs if either
1. $\delta<p-2\sigma^2$ or $\delta\ge p$ (any allowed original hidden count); or
2. there are exactly two original hidden leaves (any deficit).

The upper middle band with zero or one original hidden leaf is not covered as a whole. This is not unrestricted Erdős #132.

## Scale, original population, and reduced ledger

The [3330 criterion][three] handles $n\le20$. In the remaining order $n=21$, the possible $(h,R)$ are $(4,9),(5,7),(6,5),(7,3)$. Take edges 1, 4, 7 of the chosen path for $h=4$, or edges 1 and 4 for $h=5$, plus one actual diameter from each other component. For $h\ge6$ use one diameter from each of six components. These are six original induced edges, since suppression only deletes leaves. The head-exchange argument of [3334][four] gives $D\le\sec(\pi/12)<26/25$. The diameter is rare by the forest; assume both $1,d$ are rich. The weak minimum excludes selected seams, and the extreme bands $\delta\ge p$ and $\delta\le2p/3$ follow from [3331][base], the latter with excess at most $5-2h$.

In the middle put $u$ equal to original hidden count, $T$ to the number of other nonbare components, $B=h-T-1$ to the number of bare components. Use $q$ occupied jumps, $c=2q+x$ cut sites, $e,j,i$ singles, ordinary doubles and pins, $f=h-q-j$, and $M$ original missing switches, vacant legs and occupied arms. Then [3334][four], (1), gives
$$
 f+M+i+u\le h-T-2,\quad
 2u+M+2T+q+x+e+2i+y\le4,\quad
 a=15+T+y+u,
$$
where $a$ is the active count and $x,y\ge0$. In particular $|F|=6-T-y-u-c$ for the outside sites $F$, and $u\le2$. Delete all hidden leaves. By the genuine suppression rules of [3331][base], the three ranks remain (the two rich counts lose at most four and eight pairs), as do the original weak minimum, vacant legs, arms, cut sites and support lists. Write $M'$ for reduced missing count, $\Delta=M'-M$, and $\ell$ for lost $d$-pairs. Then $\Delta\le2u$, and restoring adds $\ell-u$ to the excess at $d$. Each hidden site costs at most two pairs into actives and cuts; over the whole same-pivot run each eligible extreme gives at most one lost outside pair. Thus $\ell\le4u$. If the chosen path is the only nonbare component and all outside sites are doubles, eligible supports on it have indices $1,2,R-1,R$; for $R\ge7$ every run has at most one eligible extreme, so $\ell\le3u$. This is a bound on actual losses, not a new unit-rich assumption on the reduced set.

## Strict lower middle: all original hidden counts

On the actual reduced set use the lower charge of [3334][four], (2), with $\Lambda=\max(0,R-4)$ and $a_\star$ the number of reduced nonbare stars. The four choices give $-2h+a_\star-\Lambda\le-13+T$: for $R\ge5$ use $a_\star\le T$, and at $R=3$ use $a_\star\le T+1$. Substituting the original budget above into the reduced raw charge gives
$$
\begin{aligned}
\mu(d)-n
&\le |F|-3h+a_\star-\Lambda+f+3M'+i+\ell-u\\
&\le -9-3u+2M+3\Delta+\ell-T-y-c .
\end{aligned}
$$
Strip, cut and pin bounds are the local bounds of the cited charge, not its global threshold. Whenever the display might be positive all outside sites are doubles without cuts or pins, so the strict-lower DD graph is a subgraph of consecutive gap positions across true bare components, by the local reciprocal support test in [3334][four]. It is a forest cut at the chosen path.

For $u=0$, $M\le4$ suffices. For $u=1$, $M\le2$, so only $M=2,\Delta=2$ can leave positive excess. Then $T=q=x=e=i=y=0$ and $j=5$. There is no switch at $R=3$. At $R\ge7$ we have $\ell\le3$, so save one pair by the double forest. Likewise at $R=5$ if $\ell\le3$. At $R=5,\ell=4$, two distinct outside losses require both eligible fan extremes to be chosen, one at each true end gap. Five doubles among six jumps with both ends chosen leave an interior hole in the host line. The graph has at least two nonempty components and saves two pairs, as needed.

For $u=2$, the population forces $M=T=q=x=e=i=y=0$, $j=4$. At $R\le5$ there are at most two reduced switches, and $\ell\le8$ suffices. At $R\ge7$, $\ell\le6$ and only $\Delta=4$ may need more. Then the two runs have disjoint pairs of consecutive changed switches; the reduced starts for a run at $m$ are $m-2,m-1$. A missing switch of start $s$ can lose only the local center rebates at $s+1,s+2$ ([3293][ownership], as used for a genuine $P_5$ in [3340][overlap]). The two repeated center identities in the nominal damage count are the pivots of the two different runs; they are distinct even if the two damage sets also share an outer center. Thus at least two rebates were overcharged by the raw bound and can be subtracted. The double forest saves one more. The resulting excess is nonpositive even for $\ell=6$.

## Upper middle with exactly two original hidden leaves

Continue with $j=4$ and $M=T=q=x=e=i=y=0$, so the upper formula (2) of [3334][four] on the reduction, with $\kappa=2$ for $R\ge5$ and zero at $R=3$, gives restored excess at most $M'+\ell-7$ for $R\ge5$ ($\Lambda+I_0\ge5$) and $\ell-6$ for $R=3$ ($M'=0,I_0\ge4$). At $R=3$ there is one run and at most two eligible lost double ties, so $\ell\le6$. At $R=5$ there are at most two selected supports on the chosen path, one at each end. Each eligible support can be an extreme of just one run, since the other candidate pivot two indices away would be a terminal vertex or outside the path. Thus $\ell\le6$ here too, and $M'\le2$; one saved pair by the pure upper DD forest suffices.

At $R\ge7$ we have $\ell\le6$, $M'\le4$, and the nonempty double forest saves one. The only possibly positive rows are $(M',\ell)=(3,6),(4,5),(4,6)$. A run with two changed switches has two consecutive missing reduced switches. Each missing switch can spend its one allowance only by its direct $d$-chord, not via an outer XYXY: the latter requires the other, actually adjacent missing switch to be unit ([3306][switch], [3342][fan]). The two-run losses have the following consequences:
- At $(3,6)$, there are two runs; each gives a lost double tie, since there are at most four lost active pairs. They use opposite end gaps, since each chosen end gap selects only one genuine support on the path, and each eligible support is the extreme of at most one run. The run with both switches changed must spend both allowances, for the raw excess after the forest credit is one.
- At $(4,5)$, each run has both flags changed and one of them contributes a lost double tie. With excess one after the forest credit, that run must spend both allowances.
- At $(4,6)$, both such runs contribute a lost double tie; there can be at most one unspent allowance, so at least one of these runs spends both.

In each case choose the run with the two spent allowances and its own lost double tie. After reflection its pivot is $v_3$, its eligible extreme is $v_2$, and its tied double $X$ has $Xv_2=1$, $XH=d$. Indeed a run with two changed switches cannot contain a path terminal as its extreme, as there would be only one actual bordering switch. The opposite run pivot is at least two indices away: with four changed switches the sets of starts are disjoint, and with three and six losses the end supports are opposite, with their pivot indices separated by at least $R-5$. Thus in the reflected indexing the other pivot is at $v_5$ or later. The actual five-cell word centered on the chosen hidden fan is
$$
(v_1,v_2),\ (v_3,v_2),\ (v_3,H),\ (v_3,v_4),\ (v_5,v_4).
$$
Even when the other pivot is exactly $v_5$, its extra cell is inserted after $(v_5,v_4)$ and does not interrupt this word. Therefore its two original comparators really are $v_1H,Hv_5$, both unit because $M=0$. The two spent reduced direct chords are $v_1v_4,v_2v_5$, both $d$. The five retained vertices, this actual intermediate fan leaf, and $X$ now satisfy the local symmetric-fan inputs of [3342][fan] and the [3339][chord] chord inequality: in particular $v_1v_5,v_2v_4,v_1v_3,Xv_3\le1$ as nondiameters. Those local arguments use only these equalities and inequalities, the actual fan order, the original weak minimum and $0<\sigma<1/25$ in this upper band, not that there is only one hidden leaf elsewhere. They yield $|v_1X|<8\sigma/7<m_0$. This contradicts the original minimum. It eliminates all remaining two-hidden upper rows.

[three]: https://github.com/blakestone-x/math/blob/490a8565bcb2b850133f6d842b5ca01c881a6e27/Erdos-132-convex-lattice/order-free-weak-minimum-population-criterion-3330/theorem.md
[base]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
[four]: https://github.com/blakestone-x/math/blob/50720722317823010609f976d346a72c611def88/Erdos-132-convex-lattice/complete-four-surplus-w19-3334/theorem.md
[ownership]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[overlap]: https://github.com/blakestone-x/math/blob/dc0f93573220c0b7053e33a767ae199eb35c18de/Erdos-132-convex-lattice/nineteen-short-path-lower-deficits-3340/theorem.md
[switch]: https://github.com/blakestone-x/math/blob/818113bb49443cb7db46a6206d34c7f66371a22e/Erdos-132-convex-lattice/upper-one-original-switch-3306/theorem.md
[fan]: https://github.com/blakestone-x/math/blob/dd0f504a672452dd3527965d84f852c4bf385dc2/Erdos-132-convex-lattice/complete-one-hidden-w18-3342/theorem.md
[chord]: https://github.com/blakestone-x/math/blob/1429bd326a45cea4b54e09d096d942b542844e5c/Erdos-132-convex-lattice/five-double-quadratic-chord-w18-3339/theorem.md
