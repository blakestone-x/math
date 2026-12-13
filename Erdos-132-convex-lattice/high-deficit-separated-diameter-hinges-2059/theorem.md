# Local transfer of isolated hinges among arbitrary star runs

Let $S$ consist of $n$ distinct planar sites with largest two distinct lengths $D>1$ and $1$. Assume its diameter graph has $h\ge4$ nontrivial components, each either a star of $t_j\ge1$ edges or a three-edge **path** (a hinge), besides any number of isolated vertices. Call a one-edge component **ordinary**. In the cyclic order of components require:

> Each hinge has an ordinary component as both predecessor and successor.

Equivalently, in the active polygon, on **both rows** of every hinge, the block immediately before and the block immediately after belong to one-edge components. This condition is unchanged by reversing orientation. A single ordinary component may be shared by two hinges; with four components they can even have both neighbors in common. Arbitrary adjacent stars are allowed away from this condition.

Write $\mu$ for unordered multiplicities, $d$ for the third-largest distinct length (it exists), $\delta=1-d^2,\ p=D^2-1$. A cut is a unit pair of sites which are not endpoints of any diameter. If $g$ counts connected components of cut edges on their participating sites and $q$ counts occupied opposite open gap pairs, put $\ell=g-q\ge0$. Both are zero if there is no cut.

**Theorem.** If $\delta\ge p$ and $\mu(1)>n$, then
\[
       \boxed{\ \mu(1)+\mu(d)\le2n-\ell-2\sum_{\text{stars}}(t_j-3)_+.\ }   \tag{1}
\]
In particular in this regime the diameter and at least one other length are rare (multiplicity at most $n$), taking the unit length itself when $\mu(1)\le n$. No regularity or restrictions on unit contacts or cuts are assumed.

The [transversal lemma](survival.md) has broader hypotheses on adjacency than the theorem. We use the local proofs, not the global bounds, of [matching 2008](../high-deficit-diameter-matching-with-cuts-2008/theorem.md) (**M**), [fork 2025](../high-deficit-single-fan-diameter-2025/theorem.md) (**F1**), [separated stars 2043](../high-deficit-separated-diameter-stars-2043/theorem.md), [adjacent stars 2046](../high-deficit-adjacent-diameter-stars-2046/theorem.md), and [one hinge 2054](../high-deficit-one-diameter-hinge-2054/theorem.md) (**H1**). We do not assume any of these numerical bounds for an altered problem with a different outer graph.

## 1. The local account before summation

First suppose all stars have one or two edges. Use $o,s,w$ for numbers of ordinary components, forks and hinges, $h=o+s+w$. All geometry and notation in the transversal lemma apply. In particular on each side of a jump the facing endpoints form the unique boundary diameter running between its two opposite gap endpoints in that component. In a restriction keeping both facing diameters the jump, any cut lists there and the transition between positive neighboring arcs there persist. No other jump at a fork or hinge has to persist in that restriction.

Denote by $C$ the cut sites, by $E$ the remaining inactive sites with unit partners, by $I$ those with no such partner; put $c=|C|,e=|E|,i=|I|$, $B=C\cup E$, $\mathcal H=A\cup C$. Write $v$ for vacant jumps, $a$ for missing outer contacts in occupied jumps, $f_{\rm tot}$ for unit legs of ordinary jumps, $j$ for ordinary junctions in $E$; call every jump between consecutive components an ordinary jump, even when the components are not ordinary. Let $\sigma_F,\sigma_H$ count selected within-block junctions of forks and hinges respectively, and $u,\chi$ count hinge diagonals $PV$ of length $1,d$ in H1 notation. Set $r=u+\chi$.

The scan, crossing and slot construction of F1 §2, 2046 §3 and H1 §2 give
\[
 \begin{split}
  n&=2h+s+2w+c+e+i,\\
  \mu(1)&=c+e+3(h-v)-\ell-a+f_{\rm tot}+j+\sigma_F+\sigma_H+u . \tag{2}
 \end{split}
\]
Indeed every cut crosses every diameter, so no cut can enter a seam, and the opposite lists of each occupied jump alone give the cut staircase and four possible outer contacts. All sites in $\mathcal H$ are visible using the ordinary diameter witnesses, fork leaf junctions and pivot witnesses, hinge junctions or cut partners. External-pin tests use the two facing diameters and cut partners locally, or a common pivot on a seam. At an empty jump the arc-midpoint test covers the extra mates as well by the scan past the facing mate, and the repeated ordinary support test is confined to that jump. This is 2046 §3 for star–star and H1 §§1–2 for ordinary–hinge. The only active unit pairs besides ordinary legs are the diagonals counted by $u$.

For each active vertex give a slot toward each immediate neighbor in $\mathcal H$. A slot $W\to L$ can count $LM=d$ with $WM=1$. Among polygon pairs at $d$ set aside the diagonal pairs counted by $\chi$ and the internal pairs across the closed lists of each ordinary jump including its bounding active sites. An $E$-to-$\mathcal H$ pair uses one slot; a remaining polygon pair uses two except for an assignment to a fork seam or to an **outer** hinge slot $P\to Q,V\to U$ of H1, when it uses just that slot. An **inward** hinge polygon use is paired, not exceptional. These rules sign the weights exactly as in H1: $+1$ for an $E$-active assignment or any one-slot polygon assignment, $-1$ for unused and zero otherwise.

Here the scan through a boundary mate to a within-block neighbor stays local: in H1 the exceptional other endpoint is a first cut or a vertex of the adjacent **ordinary** component. It cannot be exceptional for a second hinge even when that ordinary vertex also neighbors one. An inward passing pair uses the ordinary slot and inward slot of the same hinge. All remaining exceptional pairs are those of 2046 §3 (including adjacent forks). Passing a unit partner on gaining the next polygon vertex cannot pass through two intervening vertices in separate nontrivial blocks, since the scan stops at the first site below one. These facts check the one- versus two-slot rule on the full polygon. Capacities use the original cones locally, not a deletion merging slots.

Use $t$ for the signed slot weights and $z=\sum_{X\in E}(2-\deg_{d,B}(X))$, where each summand is nonnegative by M (5). Mark the intermediate targets at the pins of $I$ as in M §2. With $m_A,m_E$ the active and $E$ marks, $r_0$ reciprocal edges inside $I$, $\eta,\beta_*$ the two occupied losses and $b$ the number of legs at $d$ in a vacancy as in H1 (5), the same count gives
\[
 \begin{split}
 \mu(d)\le{}& c-(h-v)+a+2h+s+2w+e+2i+\sum_{\rm vac} b+\chi\\
       &+m_A+m_E+r_0-\eta-\beta_*+\tfrac12(\textstyle\sum t-z).     \tag{3}
 \end{split}
\]
Only the two facing diameters and their cut lists enter any one internal bound or reciprocal placement. Conversely the $I$-mark test and the $B$-degree counts refer to the whole set. We must show that twice the second line of (3) costs at most
\[
      2\left(2v-f_{\rm tot}-\sum_{\rm vac} b-j\right)
                  +2(s-\sigma_F)+4w-2\sigma_H-2r.               \tag{4}
\]

## 2. Two hinges with a shared neighbor

Here is the complete interaction test. Start with two hinges and all other components ordinary. Use the same test independently at every shared ordinary component $T,T'$ in the general case. Orient the facing edges on the preceding and following hinges as $L,L'$ and $P,U$ so the retained order locally is
\[
               L,\ T,\ P,\ldots,\ L',\ T',\ U,\ldots,
                    \qquad LL'=TT'=PU=D .
\]
Either endpoint of a facing hinge edge may be its pivot; the nonfacing vertices are on the remote sides of these facing blocks. Retain $LL'$ and $PU$ simultaneously. Both jumps at $TT'$ persist, including both slots directed from each of $T,T'$ and both ordinary junctions on each jump. The supports of these junctions, not just their directions, persist by the positive-arc test. The two active cross distances $L'U$ and $LP$ are at most $d$ by the two-step bound in the transversal; also $L'P,LU\le d$ by the scan past $T,T'$ respectively from the appropriate facing mate. In particular the two ordinary targets $L,P$ of a vacancy on each side of $T$ have $L'P,UL\le d$. These inequalities use $h\ge4$.

Here and below simultaneous retention gives only bearings, signs, consecutive-jump tight-center tests and one-jump comparisons on the indicated labels. It does **not** alter which sites have extra mates or supports in the following tests.

* **Active marks and ordinary uses.** The active halves of $T,T'$ and the M §§5–7 retained-end argument are owned by the one ordinary component $TT'$. Both neighboring lists and both facing legs on each side are in the chosen restriction. At a boundary extreme of a mark one needs either the local facing unit or a selected position on that ordinary half-arc. This is the same choice by the original active scan, as the arc at either ordinary center has its two original neighbors still present. The consecutive-full-jump obstruction uses radius $d$ in that restriction. When a home junction supplies the other ordinary slot, the paired-end compensation of M §6, including the active-pair alternative and either orientation, uses just the two retained jumps. Apply it **once** at $TT'$, not once in each hinge argument. The paired-end table never spends the home junction's own deficit or an ordinary half at a hinge. A retained-end obligation $\iota$ on either side uses only the facing opposite support of its own jump by M (2); if needed M §7 includes the coincident cut endpoint.
* **Ordinary single at $T$.** A single on $C_T$ can be charged on both sides only at vacant slots with $XL=XP=d$. For either target which is a pivot, exclude support by its additional mate separately by F1 (8), checked for a hinge in [H1 geometry §3](../high-deficit-one-diameter-hinge-2054/geometry.md). This uses the clipped arc of that extra mate and its nonadjacency to $T$ as support, not the labels beyond $TT'$ on the other arm. For a fork neighbor the same exclusion is 2046 §3 item 1. A $B$ neighbor at $d$ must now be middle among it and $L,P$ at $X$ by M (5) using $L'P,UL\le d$, so it needs support $L'$ or $U$. One slot is good, the other bad by opposite tilt. On the good side, say toward $P$, this forces the neighbor supported by $U$ to be the junction of $T',U$ by M §5, impossible by the middle test with $T'$ since $T'P=1,\ T'L\le d$. On the charged bad side the retained crossing, empty no-junction neighboring support exclusion or required absent opposite junction applies exactly as in M §8. The bad side cannot demand two units by itself when the other is good, since its mate could then only be marked next to an empty jump despite a unit on the other side of that mate, excluded by M §3. Thus both units are available. The argument at $T'$ exchanges the rows. If a single has just one ordinary charge the one-jump payment is unchanged. No seam charge from either neighboring hinge can target a single at $T$ or $T'$ since a single has just one active support.
* **Separate homes.** At the $P,U$ end the discounts in H1 §§4–5 are on its own two outward-directed ordinary slots into this jump or on an additional saving at the marked-junction home. The latter can be requested only for an empty vacancy and comes from the strengthened H1 (7) for **this** jump after all its own ordinary charges. Its regular end can contribute a regular active half, a used single or both. If both are required with the junction unmarked and both legs at $d$, that single pays two as in H1 (7); it cannot also incur a single debit across to the next jump since that would require a good neighbor and the very active mark ruled out in the preceding bullet. The corresponding calculation on the $L,L'$ side uses a **different** ordinary jump, different ordinary slots at $TT'$ and a different home junction. A home junction cannot also be the opposite jump's home: it already has two specified supports. Although a neighboring flank can use it as in M §6, that calculation uses no home deficit. Therefore neither hinge uses the other hinge's savings.

If $h=4$ and the two hinges have a second common ordinary neighbor, repeat the same test on the other pair of ordinary centers. Each test can choose its own transversal; the sets of slots and regular-center active half accounts are disjoint. In particular no geometric need to preserve all four arms simultaneously has been assumed.

## 3. Mixed components and summation

The above gives one owner for every ordinary center, including a center between a fork and a hinge. For clarity the remaining local dependencies for (4) are as follows.

1. **Ordinary target of a jump.** At an occupied jump this is zero in doubled units, at a vacancy $2(2-f-b-j_*)$ with local unit legs $f$ and selected ordinary junctions $j_*$. For a jump without a hinge apply 2046 §§2–3 in its indicated orientation, otherwise H1 §3 on the hinge end. At an ordinary center take the grouped rule of §2 just once. Paired grouping at one such center and grouping at another never share a slot. The occupied losses and reciprocals are local, and empty-vacancy credits involving a marked junction belong only to that vacancy. At a hinge end the possible additional active passing use has an inward slot of that hinge as its mate, of weight zero on both, not a second demand at the regular pair. All extra mates in the ordinary single and marked-junction tests lie in one of the two incident components, so each needed exclusion is exactly the stated local one.
2. **Fork target $2(1-\sigma)$**, with $\sigma$ the selection indicator of its own seam junction. Both neighboring components of a fork are stars by the separation condition. Thus F1 Guard A and the two-extra-mate Guard B of 2046 apply. The contacts and nonadjacencies they use require only that component and the facing block on each side. The two-sided pivot-single payment uses the two facing choices on the neighbors, exactly as in 2046 §3, and a leaf debit can spend only its own single or a home-jump spare. Two simultaneous claims on the same empty vacancy are precisely the shared-junction case of 2046 §4: the two compressions exclude both neighbor supports when both legs are at $d$ and the junction is marked. No third support is possible. Such a jump has no hinge at either end.
3. **Hinge target $4-2\sigma-2r_*$**, where $\sigma$ selects either of that hinge's two seam junctions and $r_*$ indicates its diagonal of length one or $d$. All four vertices and their two ordinary neighbors occur exactly as in H1; no other diameter is incident there. Each step of [H1 geometry](../high-deficit-one-diameter-hinge-2054/geometry.md) uses one hinge, at most its facing neighbor(s), and the general unit upper bounds on all sites outside that component. In the outer-slot charge the condition on another $B$ neighbor is a test of its supports against the facing target and the two hinge mates, not a restriction on the rest of its own component. In the inward charge the [diagonal reflection](../high-deficit-one-diameter-hinge-2054/equal.md) checks **all** positions supported at $V$ and the active $R$ on that side. The exclusions for $PV=1$ use only the facing vertices, the same clipped arc and the absence of the opposite seam junction. H1 §§4–5 thus price every hinge single and hinge mark with the stated target. The possible home-jump demands from the outer and inward slots at one end are exclusive by H1 (G3). The other end of every such home jump is ordinary and requests no seam credit. A regular-center use of the home junction is already in §2.

These checks cover the single-support, two-support and active cases: no unpriced common resource can propagate along a longer chain of components. Summing the ordinary targets, the fork targets and the hinge targets gives (4). Substituting in (3) and adding (2) gives (1) for stars with one or two edges since $u+\chi=r$.

## 4. Larger stars

A star of $t_j\ge3$ leaves has all those leaves consecutive, by crossing with every outside diameter. Use [2043 pruning](../high-deficit-separated-diameter-stars-2043/pruning.md), just the local strict convexity and extreme two-circle proof: each extreme leaf has only the pivot as diameter mate, and all other sites see these extremes within one. Thus deletion of the interior leaves loses no unit and at most two $d$-pairs per such star. This needs no condition on outside components. No surviving active changes class, every cut still has its two original facing supports available, and $\ell$ is unchanged since it depends only on cuts and their opposing nonseam gaps. The component order and the isolating condition for hinges are preserved. The original $d$ exists by a matching transversal even before any pruning. With $n'$ retained sites the unit count is still above $n'$ and the third distance $d'\le d$ satisfies $1-(d')^2\ge p$. If $d'<d$ no original $d$-pair survives, since deletion introduces no new distance. Otherwise exactly the new third-rank pairs at $d'=d$ survive. Therefore
\[
 \mu(1)+\mu(d)\le2n'-\ell+2\#\{j:t_j\ge3\}
                =2n-\ell-2\sum_{\text{stars}}(t_j-3)_+ .
\]
This proves (1). $\square$

Run `python3 -IB verify.py` and compare to [replay.txt](replay.txt). The tests check discrete bookkeeping, not realizability of abstract masks or a reduction to evenly spaced sites. No claim of priority, formal verification, outside review or a general solution is made.
