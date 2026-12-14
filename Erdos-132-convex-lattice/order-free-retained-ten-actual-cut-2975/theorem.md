# Retained diameter paths of order ten or more with an actual cut (2975)

Let \(S\) consist of \(n\ge21\) distinct planar sites with at most ten positive realized distances, and normalize the two largest distinct distances to \(D>1\) and one. Call a length rare if it occurs on at most \(n\) unordered pairs of original sites. Assume the original diameter graph, apart from isolates, is one tree, whose extreme-mate reduction retains a path on at least ten vertices. Suppression describes only original true leaves strictly intermediate in a diameter fan; it does not change any original count. Suppose an actual unit pair joins two diameter-isolates.

**Theorem.** Two distinct realized distances are rare. At \(n=21\) and \(n=22\), the same conclusion holds without the at-most-ten assumption in this actual-cut sector.

This is the order-neutral transfer of the local angular obstruction in [2754, Appendix]. It extends one step down to retained order ten with an actual cut; the already published [2958] covers retained order at least eleven with or without a cut. No statement about original retained-ten instances **without** a cut, nor unrestricted order 22, is made here.

## 1. Original half-period and a small angular scale

Assume failure. The tree gives a rare diameter; all other realized ranks are rich, with at least \(n+1\) pairs. Denote their actual minimum by \(m\) and write \(p=D^2-1\), \(\sigma=D-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Pick one actual unit cut. The retained diameter word is a subsequence of the original cut-open half-period of [1960 §1], with the same actual terminal extreme spokes. Each full turn between adjacent retained diameters lies in \((0,\pi/3)\) because the two retained extreme mates are on one side of the actual cut and their chord is strictly below one. Two consecutive retained turns \(x,y\) have a genuine three-diameter endpoint distance with square \(D^2-H(x,y)\), where
\[
       H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2).
\]
It is at most one, since the retained graph is an induced path in the original diameter tree. Thus \(H(x,y)\ge p\). As in [2254 §1], the log-sine concavity and the arithmetic–geometric mean inequality give \(H(x,y)\le H(\sqrt{xy},\sqrt{xy})\). Hence \(xy\ge\tau^2\) with \(\tau=\arccos((D+1)/(2D))\). At each actual end, exchanging heads between the cut and the terminal diameter gives two distances at most one. The sum of the corresponding oriented cut and diameter vectors then has norm at most two, so the cut costs at least \(\gamma=\arccos((3-D^2)/(2D))\) at each end. These end charges and all full retained turns fit in one half-turn.

Choose any nine consecutive retained edges, with no selector assumption. Choosing their eight internal turns and pairing them consecutively gives
\[
                    8\tau+2\gamma\le\pi .
\]
This global budget pays both cut charges even if the nine edges do not include a terminal edge of the full path. At \(D=1.0735\), \(\tau>.262,\ \gamma>.534\) and \(8(.262)+2(.534)>22/7\). Both angle functions increase in \(D\), hence \(D<1.0735\). All numerical comparisons below are exact rational inequalities verified in [verify.py](verify.py). This first ceiling did not use any disk exposure or selected-seam premise.

## 2. A true selected turn beats the budget

We now have \(D(D-1)<1\). The retained unit disks possess interior (the midpoint of two distinct isolates is strict). Each retained center has one positive arc in the intersection by the local outside-witness argument of [2249 §1] used in [2754 §1]: if a mate has a second retained mate, first move a fraction \((D-1)/D\) toward the second and then interpolate to an interior point. An intermediate original leaf cannot give a unit contact to an isolate, since the isolate's unit disk contains both extreme mates on the pivot's \(D\)-circle and the open shorter intervening arc strictly. Accordingly the original noncut doubles in [1960 (1)] use consecutive retained unit-arc centers. Both of a noncut double's unit contacts cross the selected actual cut, so the supports lie in one shore; the ordinary shores do not contribute. Every such double is an actual selected seam between the two extreme retained mates of an internal original pivot.

There is at least one such double. Indeed if \(j\) counts noncut doubles, \(g\ge1\) true cut components, \(i\) original pins, \(u\) omitted leaf mates and \(k\) missing original marks and arms, there is one occupied jump and the original [1960 (1)] reads
\[
              \mu(1)-n=j+1-g-i-u-k .
\]
The left side is at least one. Our hypotheses and [2946] therefore give exactly ten original ranks and the actual displacement \(q>1/13\) for any such seam. No short-minimum hypothesis or equality \(q=m\) is needed. Its mate span \(0<z<1\) gives
\[
 q=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}\in(\sigma,w),\qquad
 p=q^2+2q\sqrt{1-z^2/4}.
\]
The near-position formula follows from the two possible unit-circle intersections; the far one is outside the pivot's unit disk. In particular \(D>1.0673\), yielding \(\tau>.25,\ \gamma>.51\).

Choose a nine-edge window containing the two selected spokes, which are consecutive retained edges. Explicitly if their first index is \(s\) in a path of \(L\ge9\) edges indexed from zero, the length-nine window beginning at \(\min(s,L-9)\) contains both. Thus one of its eight internal turns is the marked full turn \(\theta\). It satisfies
\[
            \cos(\theta/2)=\frac{D^2-1+q^2}{2Dq}.
\]
For fixed \(D\) this expression decreases in \(q\in(0,w]\), since \(w<\sqrt p\); at \(q=1/13\) it increases in \(D\). Using the applicable strict endpoints,
\[
 \cos(\theta/2)<.959<1-(.285)^2/2\le\cos(.285).
\]
Thus \(\theta>.570\). Pair the eight turns consecutively. The marked turn and its paired neighbor cost at least \(\theta+\tau^2/\theta\) from the same original three-edge estimate; by monotonicity on \(\theta>.570>.25\) this is greater than \(.570+.25^2/.570\). The other three pairs cost more than \(6(.25)\). The true total plus both cut charges consequently exceeds
\[
                    .570+.25^2/.570+6(.25)+2(.51)>22/7 ,
\]
contradicting the half-turn budget.

Finally at each of \(n=21,22\), a failure with eleven or more labels and at least nine actual diameters would require at least \(9+10(n+1)>\binom n2\) original pairs. Thus at these two orders the palette cap is automatic. The argument used no population test, no smaller-case richness, and no checker from an unpublished result.

Run the exact rational comparisons with:
~~~sh
set -o pipefail
python3 -B verify.py | diff -u replay.txt -
~~~

[1960 §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1960 (1)]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2249 §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2254 §1]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/n19-seven-vertex-diameter-path-with-cuts-2254/theorem.md
[2754, Appendix]: https://github.com/blakestone-x/math/blob/ab084b38418c878a7c94a6466e53a802f47aa984/Erdos-132-convex-lattice/retained-p9-actual-cut-2754/theorem.md
[2754 §1]: https://github.com/blakestone-x/math/blob/ab084b38418c878a7c94a6466e53a802f47aa984/Erdos-132-convex-lattice/retained-p9-actual-cut-2754/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2958]: https://github.com/blakestone-x/math/blob/f7d289bb51d83aec99c48e0d8a3634a9faf61c0d/Erdos-132-convex-lattice/order-free-connected-retained-eleven-2958/theorem.md
