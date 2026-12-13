# Multiplicity-preserving local placements

Use the ordered pool of [the theorem](theorem.md), (2). Take a subset $P\subseteq Y$ of $m\gg n/L^3$ sites, $q=n/m$ and $X=Bq^4$. Keep the inherited lexicographic order, but rebuild all groups on $P$. The original steep-degree bound persists. Use an integer $16\le s\le 2^{-18}B$.

## 1. Local parts and the width sum

Cut $P$ into consecutive groups of size $B$, ignoring the final incomplete group **as anchors only**. Use as columns all disks centered at $z\in P$ with radius a cut between successive global distance ranks, including zero in that list. A group is active for a column when both bits occur among group sites not steep to $z$. Write $c_b$ for the active column count at group $b$. The argument of [1664, selection §2](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md) gives
$$
\sum_b c_b\ll nm .
\tag{A1}
$$
Indeed to one side of $z$, among the nonexcluded sites an outside-before-inside inversion, reading outwards, forces a steep pair. The first outside through the last inside spans $O(B)$ sites if they are inverted, by the steep degrees there and at $z$. Without inversion at most one group on that side is mixed. The group containing $z$ costs at most one more.

The same [disk-packing lemma](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md) partitions each group into at most $B/(100s)$ parts in which any two sites disagree on $O(\sqrt{s/B}\,c_b)$ active columns. It uses the actual membership words, the circle trace bound and normalized packing distance $256\sqrt{s/B}\le1/2$. Discard parts of size below $s$ as anchors; at most $B/100$ sites per full group are lost. Subdivide each remaining part into parts of sizes in $[s,2s)$, for instance by adjoining a remainder to one size-$s$ part. Their total size is $\gg m$ since $B=o(m)$.

An ordered placement consists of $l=2$ or $3$ distinct sites in one such part. We will use families of distinct placements of size
$$
M\asymp m s^{l-1}.
$$
Each site appears at most $O(s^{l-1})$ times, and each group contributes $O(Bs^{l-1})$ placements. For every placement consider all $m$ tests $z\in P$. A test is usable if no anchor is steep to it. The unusable count is $O(MB)=o(Mm)$, even though anchors recur. At a usable test each unit of the rank span of its $l$ distances splits the placement in an active column, and so is a disagreement between the first anchor and at least one other. The total usable span is bounded by
$$
O\left(\sum_b Bs^{l-1}\sqrt{s/B}\,c_b\right)=O(Mn\sqrt{Bs}).
$$
Thus at least $Mm/2$ tests with placement multiplicity are usable and have width $O(q\sqrt{Bs})$. We may impose a common weak order on two quantities for these tests, losing at most half. No choice of the order changes the width budget.

A record is the list of the $l$ distances in order, or equivalently their squares. Each has at most two tests at a fixed placement. Thus there are $\gg Mm$ distinct records counted once per placement, and their total support has size at most
$$
V\ll n(q\sqrt{Bs})^{l-1}.
\tag{A2}
$$
There are at most $n$ first ranks; the others are close to it. The test universe in (A1)–(A2) is the whole $P$, including sites omitted as anchors.

## 2. A common oriented triple

For $l=3$, an ordered shape is a triple up to all Euclidean isometries. Suppose the sum over ordered pairs of placements of **different** shapes of their shared-record counts is $O(M^2 C_*)$. Our selection hypothesis is
$$
\frac{Xs C_*}{n}=o(1).
\tag{A3}
$$
Assign each record to one of its most frequent shapes and erase it for the other shapes. For a record with $a$ placements and maximum shape multiplicity $b$, there are at least $a(a-b)$ ordered pairs across shapes. Cauchy–Schwarz bounds the erased mass by
$$
O(\sqrt{V M^2 C_*})=o(Mm),
$$
since $V/m^2\ll Xs/n$. A shape's surviving support counts distinct records, without placement multiplicity. Supports of different shapes are disjoint now. Dropping shapes with support exceeding a sufficiently large constant times $(V/M)$ times their placement count costs an arbitrarily small fraction of the placements, hence at most that fraction of $Mm$ mass. Some remaining shape retains $\gg m$ records per placement on average.

At each placement take the direct isometry $h_i$ mapping the first anchor to zero and the second to the positive horizontal axis. The third has at most two normalized positions, by congruence. Keep the orientation carrying at least half the mass. As no placement contributes more than $m$ records, the remaining count $r$ is comparable to the original count for the selected shape. Let $D_i\subseteq h_i(P)$ be the images of the retained tests at these placements. The normalized triples now agree exactly. Each retained record has at most two normalized images, so the union has size $O(Vr/M)$. The first two ranks alone also give at most two images, so it has size $O(nq\sqrt{Bs})$. This yields
$$
\sum_i|D_i|\gg rm,\qquad
\eta=\max(1,|\bigcup_i D_i|/m)\ll
\min\left(\frac{Xr}{ns},\sqrt{Xs}\right).
\tag{A4}
$$
Indeed $V/(Mm)\ll n q^2 B s/(m^2s^2)=X/(ns)$, and the maximum with one is harmless by the mass bound.

The frames themselves are distinct: for a fixed normalized ordered triple, its preimage under an isometry determines the placement. They need not have distinct owners. For any fixed linear part, however, the owners are distinct, since a rotation matrix and the preimage of zero determine the direct frame. Also $r=O(ms)$: at a fixed owner the first partner, drawn from its part of size below $2s$, determines the frame.

## 3. The special collinear comparison

If all placement triples are collinear, take $C_*=O(B)$. In fact for translated anchors $0,u,bu$ with $b\ne0,1$ and squared records $\ell_0,\ell_1,\ell_2$, one has
$$
\ell_2-\ell_0=b(\ell_1-\ell_0)+b(b-1)|u|^2.
$$
Equal relations force equal $b,|u|$ and therefore congruence. Distinct relations prescribe at most one value of $\ell_1-\ell_0$ in a collision, restricting the test to a line with $O(B)$ sites by (2) and its gap property. A comparison with a noncollinear triple likewise costs $O(B)$, since the two differences are invertible affine coordinates for its test.
