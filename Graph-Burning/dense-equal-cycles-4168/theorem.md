# Sharp persistent reveal widths for unions of equal short cycles

Let \(t\) be a positive integer. For \(a=2\), assume \(t\) is even and \(t\ge6\); for \(a=3\), assume \(t\equiv3\pmod6\) and \(t\ge27\). Let \(q=t/a\), \(L=at\), and \(G=qC_L\), the disjoint union of \(q\) cycles of length \(L\), hence \(|V(G)|=t^2\). The ordinary burning time is \(t\). The persistent reveal widths attaining it satisfy
\[
\begin{array}{c|cc}
 &\text{all unrevealed slots}&\text{unburned-only unrevealed slots}\\
a=2&k^*=2t-3& k^*=2t-4\ (t\ge30)\\
a=3&3t-11\le k^*\le3t-8&3t-12\le k^*\le3t-8 .
\end{array}
\]
For the smaller eligible values \(6\le t<30\), the \(a=2\) live-only bound is \(2t-4\le k^*\le2t-3\). In particular both dense-cycle families have exact leading constants, respectively two and three, below the connected leading lower bound four. This is a \(q=\Theta(t)\) regime, not a claim about the connected upper constant or sparse-component mixed bounds.

## Equal sums with one early tile per cycle

Index the final tile lengths \(2j-1\) by \(1\le j\le t\); the centre for index \(j\) is lit in round \(t-j+1\). At square order, at most \(t^2\) nominal vertices can burn by time \(t\), and an exact finish requires no losses. Below we construct a partition into \(q\) groups each summing to \(L\), with exactly one index in the largest \(q\) indices in each group.

For \(a=2\), complementary index pairs \(j,t+1-j\), \(1\le j\le q\), give this. For \(a=3\), put \(q=2s+1\); for \(0\le i<q\), use
\[
 i+1,\qquad q+1+b_i,\qquad 2q+1+(3s-i-b_i),\qquad b_i=(i+s)\bmod q.
\]
For \(0\le i\le s\), \(i+b_i=s+2i\) runs from \(s\) to \(3s\) with step two; for \(s+1\le i\le2s\), \(i+b_i=2i-s-1\) fills the intervening values. Hence all three blocks of indices are bijectively used, and each triple of indices sums to \(3q+3+3s=(9q+3)/2\), making the corresponding odd-length sum \(9q=3t\). In particular a static tiling exists, so \(b(G)=t\) by the capacity lower bound.

## Online upper play

Set \(k=L-a^2+1\). For each full-width reveal in round \(1\le i\le q\), place the early fire in a cycle not already used: \(ik>(i-1)L\) since \(i(a^2-1)\le q(a^2-1)=L-q<L\). This counts all previously revealed vertices, including burned ones, but every vertex of a cycle not yet used is still unburned. The first short reveal, if any, discloses all still-unburned vertices in the sense that they have been revealed now or earlier. Switch to completion in that same round. If no earlier short reveal occurred, disclosure is reached by round \(q+1\), since
\[
(q+1)k-qL=q-a^2+1\ge0
\]
under the stated cutoffs. Assign the group of tile lengths containing each already played index to that used cycle and bijectively assign unused groups to unused cycles. Each used cycle has one prescribed midpoint, and its tile is shorter than the cycle: place it around that midpoint and concatenate the other tiles within the complement arc. For each unused cycle lay its tiles cyclically. These placements also work if disclosure occurred during one of the first \(q\) rounds, even before any source was selected. From disclosure onward, each intended centre is revealed and unburned when selected: fires at all times through the horizon remain within their own disjoint final tiles. All tiles burn by round \(t\).

## Lower play, including widths below the thresholds

For \(a=2\) put \(m=q-1\); for \(a=3\) put \(m=\lfloor t/4\rfloor\). In each case \(1\le m\le q\) and \(4t-4m>L\). For any tested width \(k\ge1\), choose \(\min(k,m)\) distinct cycles and allocate the first reveal of \(k\) vertices among them in consecutive clusters as evenly as possible. If \(k<m\) the clusters have size one; otherwise their sizes are at most \(\lceil k/m\rceil\). Let \(b=4\) for \(a=2\) and \(b=12\) for \(a=3\). For all \(k\le L-b\), clusters have size at most \(b\): for \(a=2\), \(4m=L-4\); for \(a=3\), \(12m=3t-3(t\bmod4)\ge L-9\ge L-12\).

If any of the first \(m+1\) rounds omits a source, or uses a second source in a single cycle, no exact \(t\)-round finish is possible. In the omission case its nominal contribution is positive. In the repeat case, even the two latest distinct indices in this time window (rounds \(m,m+1\)) have nominal ball sizes summing to \(4t-4m>L\); their actual union in the cycle has at most \(L\) vertices. Total capacity cannot recover the lost vertices, since the full nominal budget is \(t^2\). After either failure the adversary may play arbitrarily.

As long as no failure occurs, after each source expose the next width-\(k\) reveal entirely inside that source's cycle. That cycle previously contained only its initial cluster of revealed vertices, because this is its first source and later reveal actions occur only in the immediately previous source's cycle; no other cycle can send it fire. With all-unrevealed slots this gives at least \(L-b\) fresh slots. With unburned-only slots, before the next reveal the sole source has burned itself and at most its two cycle neighbors. A consecutive cluster of size at least two contains one of those neighbors whichever vertex is chosen; hence at most one exterior slot was burned. A singleton can lose two exterior slots, so in either case at most \(b+1\) slots are barred by prior revelation or this burn. Thus the lower play is legal for every \(k\le L-b-1\) even with unburned-only slots. All revealed vertices through failure belong to the initial at most \(m\) cycles, so by round \(m+1\) a repeat or omission is unavoidable. This proves the asserted bounds without assuming monotonicity in width.

## The exact live-only threshold when \(a=2\)

Assume \(q\ge15\). Use \(k=L-4\) in the unburned-only slot game. Until full unburned disclosure, select one vertex in a new cycle each round; whenever an unused cycle is nonempty but incomplete in revealed vertices, prioritize it, selecting a revealed vertex adjacent to an unrevealed one there. There are no fires yet in this cycle, so this is possible. Next round the missed neighbor burns before the reveal and can never be revealed, making one permanently missed distinct vertex per partial-cycle selection.

For \(i<q\), the existence of some newly available cycle follows from \(ik>(i-1)L\). At \(i=q\) one has equality, but round one necessarily selected a partial cycle (\(k<L\)), so at least one site in the used cycles was permanently missed and again some new cycle is available.

There must be at least five partial-cycle selections by round 15, unless full unburned disclosure occurred earlier. To see this, suppose a selection of a fully revealed cycle at round \(i\) is the start of a run of consecutive selection of a fully revealed cycles, with \(p\) partial-cycle selections previously. No unused cycle is partly revealed at this point by the priority rule. At most \(i-1\) cycles are fully revealed since \(ik<iL\), and at least \(i-1-p\) of these have already been selected. There are at most \(p\) available unused full cycles. During the run, no newly full cycle can appear: just after the preceding selection every unused cycle was either fully disclosed or totally unrevealed, and \(k<L\) cannot fully disclose another from scratch in one round. Any new partially revealed unused cycle ends the run. Thus each run of selections of fully revealed cycles after \(p\) partial selections has length at most \(p\). The first choice is partial, and the fifth occurs by \(5+(1+2+3+4)=15\).

If there was no earlier disclosure, by the reveal in round \(q+1\) at least five distinct vertices have been permanently missed. As \((q+1)k=t^2-4\), the first \(q+1\) reveals cannot all be full. Upon the short reveal, switch to the exact completion above; all groups still correspond to distinct cycles for the committed early indices. This proves \(k^*_{\mathrm{unburned}}=L-4\), one below the all-unrevealed width.

## Scope and prior art

[Bonato et al., *Between Burning and Cooling: Liminal Burning*](https://arxiv.org/abs/2505.10727), [journal DOI](https://doi.org/10.1016/j.disc.2026.115198), introduce liminal burning. We use the persistent eligibility interpretation and the two reveal-slot conventions of repository batch 4149; the model here is neither an unrestricted burning schedule nor a fresh-menu-only game. [Ambrose et al.](https://arxiv.org/abs/2509.20572v2) study tilings and first-center obstructions for the square path. The multi-cluster capacity adversary is adapted from repository batch 4156, but here it exploits the hard capacity of short whole cycles rather than geometric overlap halos. The earlier mixed-component asymptotic theorem (4164) assumes \(q=o(t)\) and an increasing number of paths, neither of which holds here. Targeted primary-source search did not find the equal-cycle persistent width result; no unrestricted novelty or external review claim.
**Verification.** Two independent internal audits reconstructed the early tile assignments and both adversaries; the exact unburned-only proof was checked separately, including the five-partial-selection bound. No external peer review.
