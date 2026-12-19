# One mode and a linear number of energy bands

With $N$ one-mode probes the loss is $O(N^{-1/2})$ using only $O(N)$ consecutive intervals of constant swap patterns over the whole energy line. Every probe meets just one lead and one other probe. Each probe temperature is strictly between the lead temperatures. Both heat conventions are allowed. The [diameter estimate](diameter.md) proves the loss order is sharp in this graph class regardless of bandwidth or temperatures.

## Preparing a common current density

Use the [cone notation](cone.md) and $g=-F'$. Write $\epsilon\downarrow0$ for the error scale. Keep only the two contact rays out to $|x|\le C\log(1/\epsilon)$, with $C$ large enough to lose $O(\epsilon)$ in all three moments by exponential tails. Use a regular mesh of step $\epsilon$, splitting also at each current zero. Use the same orientation for actual lead currents as in [the first construction](pairs.md) and reverse the cold sign only when forming cone columns.

Choose a desired absolute current density $f_l$ on each retained lead set by
$$
 f_l=\left[(1-K\epsilon)|j_l|-10\epsilon g(Z_l)\right]_+.
$$
Correct the signed moments to satisfy equation (2) of the first construction by adding multiples of $|j_H|$ to $f_H$ on three fixed compact hot intervals of one sign each, split off in the mesh before binning. Fix these disjoint intervals away from the zeros with independent moment vectors. All corrections are $O(\epsilon)$ independently of $K$ for $K\epsilon<1/2$. Indeed the uniform scaling multiplies a balanced vector, the omitted tails cost $O(\epsilon)$ and the weighted integral of the subtracted term is $O(\epsilon)$. Thus for sufficiently large fixed $K$ and small $\epsilon$, wherever $f_l>0$,
$$
 f_l\le |j_l|-10\epsilon g(Z_l).
$$
The uniform scaling ensures total hot heat strictly below $Q_*$ by at most $O(\epsilon)$ since the ideal separate heat is positive. The power deficit is $O(\epsilon)$. Drop all zero-mass bins.

Use $f_l$ with the assigned signs to form the columns. By the cone lemmas the assignments split into $O(\epsilon^{-1}\log(1/\epsilon))$ groups of four bin shares each. Use the two chords of each group as probe logits, shifting the cold chord up by $\epsilon$. In either assigned bin the corresponding chord differs from the optimal curve by at most $2\epsilon$ before the shift, by their common bin mean and the slope bounds. The absolute change in occupation is at most $3\epsilon e^{3\epsilon}g(Z_l)$, since $|(\log g)'|\le1$. On the support of $f_l$ the actual gap thus has the required sign and at least the required magnitude.

The sign holds throughout the convex hull of the support of $f_l$ in the bin. At a support point it follows by continuity from the strict margin, and the logit difference is affine. On this hull the absolute gap is positive, continuous and at least $f_l$ almost everywhere, including any holes.

## Bounded internal energies

In each group put $X=W/J$. By the [certified endpoints](../2026-12-19-pair/pair.md), $2.86<X<15.2$ lies inside the direct interval with uniform clearance. Use the internal window $[X-\epsilon/2,X+\epsilon/2]$. The hot probe occupation exceeds the cold one throughout by at least $c\epsilon$ since the two lines met at $X$ with bounded common logit before the shift. Each half therefore has at least $c'\epsilon^2$ full-swap mass. Duplicate the group into $\lceil J/(c'\epsilon^2)\rceil$ pairs, splitting the four shares equally. The positive currents $J$ sum to $O(1)$, so $O(\epsilon^{-2})$ pairs suffice.


In each copy use one full-swap interval about $X$ with mass the required fraction of $J$ and mean $X$. As an interval of this fixed mass slides continuously from entirely left to entirely right of $X$, its mean crosses $X$. This interval conflicts with no external probe contact. Distinct pairs may use it simultaneously, along with the direct lead swap.

## Two short pieces per external assignment

On a bin let $u=\int x f_l/\int f_l$ on that bin. The integrals of $|x-u| f_l$ to the left and right of $u$ coincide. Starting at $u$, grow left and right intervals so each side contains the same prescribed amount of this centered absolute moment. The enclosed mass increases continuously from zero to the total. Gaps of zero density leave this mass unchanged, and continuity at zero follows from absolute continuity of the mass. Cut at the successive cumulative share masses. Each resulting shell consists of a left and a right piece and has the assigned mass with mean $u$.

For each shell use the actual gap density $G$ of the assigned probe. On both pieces cut from the inner end outwards until each contains under $G$ the same centered absolute moment as under $f_l$. This is possible since $G\ge f_l$. On either piece the resulting mass is at least the original one. Indeed the difference of densities after restriction is nonnegative on the inner part and nonpositive on the outer part. Its integral weighted by distance from $u$ vanishes, so its unweighted integral is nonnegative. Now decrease the common centered absolute moment continuously until the two restricted pieces together have exactly the assigned mass. Full swaps on those pieces give precisely both required moments. Different assignments have disjoint pieces even when their densities differ.


## Exact heat without increasing the order

There are $O(\epsilon^{-2})$ endpoints thus far. For exact heat, use the last mixture in [the first construction](pairs.md), leaving the internal swaps active only for the original fraction. To preserve a linear count, proceed separately on each interval of the common refinement including $E=0$. Wherever there are no internal swaps the choice is between two fixed patterns on at most four terminals. The [finite purification proof](../2026-12-19-current-projection/README.md), Section 2, restricted to that interval and those two actions gives a bounded number of additional cuts and preserves all currents there.

Where there are internal swaps, $E>0$ and the extra direct-only control reflects everything. Thin each indicated edge separately to the desired common fraction of its two moments. The same finite purification gives a bounded number of cuts per edge. To avoid counting an internal edge many times, do this on its **whole** assigned interval independently of the others and thin the direct swap on its own whole interval. This is consistent because their endpoints in the graph are disjoint. More explicitly, first reserve the entire direct band for this independent procedure and apply the four-terminal argument only on its complement. The total is still $O(\epsilon^{-2})$. The weight of the second control is $O(\epsilon)$, so the loss remains $O(\epsilon)$. Choose $\epsilon$ a sufficiently large constant times $N^{-1/2}$ to finish the proof.

If a one-mode schedule has at most $B$ consecutive intervals, at most $2B$ probes have any lead contact. Removing components with no lead contact leaves at most $4B$ probes. Applying the diameter lower bound to the retained graph gives order at least $B^{-1/2}$. Thus for upper budgets $N,B$ tending to infinity the optimal loss has order $\min(N,B)^{-1/2}$, by the construction above at a sufficiently small constant multiple of the smaller budget.
