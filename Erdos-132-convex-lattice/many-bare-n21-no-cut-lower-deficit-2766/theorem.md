# Six or more bare diameter edges in the weak cut-free lower-deficit band at 21 sites

**Theorem 2766.** Let $S$ be 21 distinct planar points. Normalize its three largest distinct lengths to $D>1>d$, and put $p=D^2-1$, $\delta=1-d^2$, and $w_*=\sqrt{D^2-1/4}-\sqrt3/2$. Suppose the diameter graph is a forest with at least six single-edge components, the original minimum $m\ge w_*$, and no two diameter isolates are at distance one. If $\delta\le2p/3$, then two different realized lengths each occur on at most 21 unordered pairs.

The conclusion does not impose a palette or successive-ratio bound. It is complementary in deficit to the separate outside-band result, not a claim for at most five bare components, cuts, smaller minimum, or arbitrary twenty-one-site sets.

## 1. Original population without a one-selection assumption

Suppose fewer than two distances are rare. The diameter is rare since its graph is a forest, so every other realized length has at least 22 pairs. Use the original half-period diameter cells of [1964][word]; distinct jumps connect distinct adjacent component pairs. Let $k$ count nontrivial components, $\beta\ge6$ count bare (single-edge) components, $a$ count retained three-vertex paths, and $l_1,\ldots,l_R\ge4$ be the retained nonstar path sizes. Suppressing strictly intermediate mates of a fan is descriptive only. Let $t$ count retained actives and $u$ count all hidden original leaves. Write $i$ for pins (diameter isolates without a unit contact), $e$ for singly supported isolates, $j$ for the actual number of ordinary double-support isolates, and $b$ for missing original active unit marks (crossed legs or true switches).

There is no selected seam under $m\ge w_*$, including equality, by the local original weak-minimum argument [2717 §1][base]. With no cuts the original unit count by [2678 §2][transfer] is
$$
 \mu(1)-21=\beta-k+j-b-u-i,\qquad
 21=t+e+j+u+i,\qquad t+k=3\beta+4a+\sum_{\nu=1}^R(l_\nu+1).
$$
Indeed the possible active marks number $t-(k-\beta)$, and the supported isolates contribute $e+2j$ units. This identity is valid whether a particular vacant jump supplies zero, one or **two** ordinary double-support isolates. We never put $j=k-z$ or assume one per jump. Richness gives $j-b-u-i\ge k-\beta+1$; eliminate $j$ solely by the original population to obtain
$$
   e+b+2u+2i\le20-2\beta-4a-\sum_{\nu=1}^R(l_\nu+1).             \tag{1}
$$
All stars or combinations of stars with genuine four-vertex paths are covered by [2086][stars] or [2157][hinges] (the latter allows stars with larger fans but not hidden leaves on a nonstar). Thus $R\ge1$. As $\beta\ge6$, (1) leaves $\beta=6,7$, $a=0$, and exactly one retained nonstar of size $l=l_1$. Its range is $4\le l\le19-2\beta$ and $l=4,u=0$ is already dispatched. Hence $k=\beta+1$, $t=2\beta+l$, $u,i\le1$, and $i=1$ implies $b\le1$. The unit-rich inequality yields $j\ge2$; the original population gives $j\le21-t\le5<k$. Unlike an exact one-selection-per-vacancy count, this last inequality just guarantees at least one empty jump.

## 2. All original third-rank charges

Taking a diameter from each of three components, their projective direction gaps sum to $\pi$, so one gap is at most $\pi/3$. Exchange the endpoints in the vector sum at this gap: the exchanged edges are cross-component and at most one, hence $D\le2/\sqrt3$. With $\delta\le2p/3$ this gives $D^2<2d^2<1+d^2$. Also
$$
 \delta\le (2/3)(D+1)(D-1)<(3-D)(D-1)=1-(2-D)^2
$$
because $D<7/5$, so $D+d>2$. These are the acute original flank and ordinary opposite-shore scales of [2594 §§2–4][flanks], [2602 §§3–4][fan], and [2678 §§4–5][transfer]. We use their local geometry with its actual witnesses and orders, not a global charge involving a pin norm or palette requirement.

**Among supported isolates.** Two singles cost at most $\binom e2$. For a single and an ordinary double to tie at $d$, the single's actual support must lie at an end of the **opposite shore** of that double's jump by the virtual-bracket comparison of [2678 §4][transfer]. A specified support can occur at at most two jumps, and at a given jump there is at most one double on the opposite shore (each ordinary side has only one geometric junction). Thus these pairs cost at most $2e$. This does not need a common-support cap even when many singles share a support.

Let $j_g$ be the number of double sites at jump $g$; $j_g\in\{0,1,2\}$ and $\sum_g j_g=j$. A pair of doubles at the same jump costs at most $(j_g-1)_+$. Two doubles at distinct jumps must have opposite-shore supports in both readings, hence require two distinct shared terminal centers. Only consecutive jumps on either side of the same bare edge can have these two centers [2678 §4][transfer]. Here is the at-most-one check even when both jumps are double-selected. Write their cells $(W,R),(A,B),(N,S)$, with $A,B$ the bare edge. The four available sites are $A_L=J(WA), A_R=J(AN), B_L=J(RB), B_R=J(BS)$, in this cyclic order on the intersection boundary (or reversed); missing selections just delete some sites from the list. Opposition leaves only $A_LB_R$ and $A_RB_L$. If both were $d$, these would be disjoint noncrossing diameters among four distinct sites (all six distances at most $d$, since no cuts and all are diameter isolates), contrary to strict diagonal sums. Thus at most one pair per such adjacent transition. The two jumps have just one shared component on the simple component cycle, so a single original pair is not charged at another center or another component. If $s$ jumps are selected, their induced subgraph in the cycle is a disjoint union of paths since $s\le j<k$. It has at most $s-1$ edges. Together with the within-jump total this bounds the double pairs by $(j-s)+(s-1)=j-1$. The supported-only budget is
$$                   \binom e2+2e+j-1 .                       \tag{2}$$

**Supported isolate against retained active.** The true acute flank scan of [2594 §3][flanks] and [2678 §3][transfer] assigns a single to one of the two neighboring target slots at its sole support. A double sees a possible target only beyond one of its two supporting centers on the side away from the other. Thus each supported isolate gives at most two such pairs; count $2(e+j)$. This counts no pair to a hidden active.

**Retained active pairs.** Use both original high-block flanks. If both inward high positions are diameters the actual missing mark pays at most one pair, giving at most $b$ altogether. Otherwise a unit-mark flank $XU=1$ paying $XY=d$ satisfies $YV+1>D+d>2$ for every relevant original diameter mate $V$ of $U$, by strict diagonal sum [2594 §3][flanks]. Consequently $YV=D$. Two original mates of $U$ would make a four-cycle, so the active owner $U$ is a leaf sharing its mate with the target. Each true retained terminal leaf of the sole nonstar can use only its one actual inward sibling flank; a bare endpoint has no sibling. This gives at most two more pairs. If an owner is hidden, set that charge aside for the next category rather than counting it a second time. Thus the retained-active budget excluding hidden owners is $b+2$. This deduction uses the true high-sum inequality and not a numerical common-support comparison.

**Hidden sites and pins.** A hidden site's actual active endpoint contacts are at most two by the original acute two-flank scan. Its active owner contacts, possibly involving no hidden endpoint, are at most two (only a true original unit extension at the adjacent nonleaf extreme in either direction can pay a true flank). An isolate hitting a hidden site at $d$ must be unit to an extreme of its original fan: otherwise the $d$-disk contains the extremes and the intervening open short fan arc strictly. At most one contact per extreme is allowed by the inner half-plane two-circle test of [2602 §3][fan]. These give at most $6u$ hidden charges. If a pair has two readings only one is needed; this broad bound need not use any borderline improvement for a four-vertex retained path.

For a pin, [2678 §5][transfer]'s actual active cap is two, using $D^2<2d^2$. The same section's local radial insertion result says a pin cannot hit a supported isolate at $d$ at a vacant jump unless **both** distinct original crossed legs are absent: either present leg supplies the inward circle witness. Since $i=1$ implies $b\le1$ by (1), this excludes these contacts. There is no pin–pin pair. Count at most $2i$ additional pin contacts. In particular no previously used common-support ratio bound enters either hidden or pin categories.

## 3. Integer closure

Sum (2), $2(e+j)$, $b+2$, $6u$ and $2i$:
$$
          \mu(d)\le 1+4e+b+6u+2i+3j+\binom e2 .
$$
All sixteen numerical rosters follow from (1) and $j=21-2\beta-l-e-u-i$, not from any one-selection condition. The explicit maxima are

| $(\beta,l)$ | Rosters | Maximal bound |
|---|---:|---:|
| $(6,4)$ | 3 | 20 |
| $(6,5)$ | 8 | 16 |
| $(6,6)$ | 3 | 11 |
| $(6,7)$ | 1 | 7 |
| $(7,5)$ | 1 | 7 |

The $(7,4)$ case has no hidden sites and was dispatched. The resulting third rank is rare, a contradiction. The exact [diagnostic](verify.py) enumerates the original population states and their weighted form and checks the elementary signed cycle incidence accounting; it does not replace the geometric exclusion of the two alternative cross-double pairs.

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The [antecedent hashes](antecedents.tsv) identify the literal public inputs. The conclusion concerns only the stated original 21-site weak cut-free lower-deficit class.

[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[base]: https://github.com/blakestone-x/math/blob/af2118ff2a5d67416403d3ea6bb61d2c6cf7b711/Erdos-132-convex-lattice/weak-two-bare-low-ratio-single-defect-sum-split-2717/theorem.md
[fan]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/62f47d71736a980df0a1ae035ad81b367b474cce/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[hinges]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md
[flanks]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
