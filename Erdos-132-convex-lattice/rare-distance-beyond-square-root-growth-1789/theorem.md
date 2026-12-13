# Beyond a square root for the number of rare planar distances

Let $A_0$ consist of $n$ distinct points in the Euclidean plane. Call a positive distance **rare** if it occurs on at least one and at most $n$ unordered pairs. Let $K(A_0)$ count the distinct rare distances. For the $J$ largest distinct positive distances let $F_J$ contain **all** pairs at those distances.

**Theorem.** Set
$$
\alpha=\frac{10001}{20000}=\frac12+\frac1{20000}.
$$
Along every sequence with $n\to\infty$, $K(A_0)\le n/128$, $J\to\infty$ and $J=O(n^\alpha)$,
$$
e(F_J)=o(nJ).
$$
In particular all but $o(J)$ of these $J$ distances are rare.

**Corollary.** Without any restriction on $K$,
$$
\min_{|A_0|=n} K(A_0)/n^{10001/20000}\longrightarrow\infty.
$$
In particular the minimum grows faster than $\sqrt n$.

This concerns the asymptotic question in [Erdős–Pach #132](https://www.erdosproblems.com/132). It neither proves the two-distance assertion for every finite size nor reaches the proposed nearly linear growth. For prior work see [Dwij Mehta's qualitative result and credits](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) and [Cinna Davis's power bound](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/). There is no evaluated onset, formal verification, priority or external refereeing claim.

**What changes from [1771](../rare-distance-forty-nine-hundredths-growth-1771/theorem.md).** Translation packing gives a genuine saving on every nonzero displacement even at the new scale. We use the smaller cap on local conics from 1776. The key remaining problem is that a uniform upper shell estimate does **not** exclude coincidences of normalized centers at the first radial stage. To handle that stage, first rule out dense local circles by telescoping along them. This gives a bound on rotational energy. Separately, remove a small number of **anchors only** on exceptionally heavy circles at a short list of centers. Together these steps control overlaps at the very first stage, allowing adaptive pinning to proceed.

The [shell estimates](shells.md) and [initial-overlap argument](centers.md) are parts of the proof. See the [dependency ledger](dependencies.md) for pinned inputs.

## 1. The ordered pool

Suppose the edge conclusion fails. Pass to a subsequence with $D=e(F_J)/n\gg J$. We may assume $J\ge n^{2/5}$ since [1771](../rare-distance-forty-nine-hundredths-growth-1771/theorem.md) handles smaller growing prefixes. The total number of distances including zero is at most $n/2+K(A_0)+1\le n$ eventually by counting the pairs at nonrare distances. Set
$$
L=\log(2n),\quad H_0=J\log(2J),\quad \varepsilon=1/50000.
$$
Use [1703, §2](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf). The hereditary estimate gives $D\ll H_0$ and $H_0/D\ll L$. Deletion of heavily occupied circles costs $O(n^{11/12})=o(nD/H_0)$, retaining all original witnesses for the supporting-line test. At some degree scale $D/8\le d\ll H_0$ we obtain a horizontally ordered pool $P$ of $m$ sites and an integer support-violation degree bound $B$ with
$$
m\gg nD/\sqrt{dH_0}\gg n/L,\qquad
n^{2/5}\ll B\asymp H_0^2/d\ll JL^2\le n^{\alpha+o(1)}.
\tag{1}
$$
This step does not use a prior upper exponent on $B$. Each site has at most $B$ steep neighbors ($|\Delta y|>|\Delta x|/10$); each line contains $O(B)$ sites and each circle $O(n^{3/4})$. In any ordered subsequence every displacement on index gaps at least $g=2B+2$ has multiplicity $O(B)$. At such gaps an increasing segment has positive horizontal component and slope strictly between the attached support slopes, both in $[-1/10,1/10]$.

Thus successive long increments have positive dot product, giving increasing outer distance. The same slope inequalities preclude equal long vectors with both connector gaps long, as in [1779, §6](../translation-packing-long-gap-energy-1779/theorem.md#6-application-to-the-ordered-pool). Applying (2) of that theorem yields
$$
\max_{v\ne0}\#\{p\in P:p+v\in P\}
 \le n^{156673/160000+o(1)}\le mn^{-1/100}
\tag{2}
$$
eventually. Here the two upper powers are $(\alpha+2)/3$ and $7/12+19\alpha/24$, and the latter is larger.

Write $P_u(g')$ for sites of $P$ on positive-radius circles about $u$ each carrying more than $n^{g'}$ sites of $P$; $u$ may be any point in the plane. The [two shell estimates (S1)](shells.md) using (1) give
$$
\sup_u|P_u(G)|=o(n/L^6),\qquad
\sup_u|P_u(C)|=o(n^{1-\lambda_*}),
\quad
G=.514,\quad C=.532,\quad\lambda_*=.0078 .
\tag{3}
$$
Terminating decimals throughout are exact rational numbers. Rank distances in the common increasing list of $A_0$, including zero. The ordered-block arguments use only the ordering and the list size bound $n$, so they apply unchanged to this list even if some ranks are absent on $P$. An upper power $v$ means a bound by $n^{v+o(1)}$; lower powers use the reverse inequality.

## 2. An ordinary frequency test and a comparison rule

Put
$$
\sigma=.1043,\quad\theta=.27,\quad
h=\tfrac5{14}(\alpha+\sigma)=12087/56000,\quad
\kappa=1-\alpha+\sigma=2417/4000,\quad q=n/m .
$$

Consider $1\le r_0\le n^{1+\sigma+o(1)}$ distinct direct isometries $g_i$ with $D_i\subseteq g_i(P)$ and
$$
\sum_i|D_i|\gg r_0m/L^2,\qquad
\eta=\max(1,|\bigcup_iD_i|/m)\le n^{h'+o(1)},\qquad 0\le h'\le h.
\tag{4}
$$
Pass to a subsequence where $\log_n r_0\to\rho$, $\log_n\eta\to e$. The hypotheses of [1784 (2)](../adaptive-projected-center-envelope-1784/theorem.md) hold for any such family of frame count exponent $0<x<1$ and density $\gg L^{-3}$, by (1)–(3). Its union exponent relative to $m$ is at least
$$
\Psi(x)=\min\left(x-G,x/4,(x-4/11)/2,(6x-2)/15\right).
$$
In particular $\rho<.98$: otherwise retain the densest $\lfloor n^{.98}\rfloor$ frames or all if fewer, whose count has power $.98$, contradicting $\Psi(.98)=.245>h$. For $G\le x\le.98$ we have $\Psi(x)\ge(x-G)/2$, by checking the four affine functions at the two endpoints. Combining this with $e\ge0$ for $\rho\le G$ gives
$$
\rho-2e\le G.
\tag{5}
$$

If $0<k<1$ and $\Psi(k)>h'/2$, then also
$$
\rho-e<k .
\tag{6}
$$
Otherwise the single pin in [1731 (3)](../three-dimensional-two-pin-motion-1731/theorem.md#1-pinning) keeps at least $n^{k-o(1)}$ frames, with aggregate density $\gg L^{-3}$ relative to their count times $m$ and relative union at most $n^{h'/2+o(1)}$. Indeed the density input can be a small constant times $L^{-2}$, the pin's dyadic cost parameter is $O(\eta L^2)$, $q=O(L)$ and the frame count is less than $n^2$ eventually. Retain at most $\lfloor n^k\rfloor$ by keeping the largest sets if necessary. This contradicts the lower bound at power $k$. We use (6) first at an auxiliary scale, **not** at $k=\kappa,h'=h$, where its stated condition fails.

### Comparing a layer of triples

Here is the reusable count, including the changes of powers due to the sharper local cap. Use $M=n^{1+2t+o(1)}$ distinct ordered noncollinear placements (triples within disjoint parts), where $t=0$ or $\sigma$. Suppose $\gg Mm$ placement–test incidences, with all $P$ as possible tests, have rank span at most an integer
$$
1\le W\le n^{(\delta+t)/2+o(1)},\qquad
h'=5(\delta+t)/14\le h .
$$
We use only $0<\delta<1$ and $W=o(n)$. There are at most $V\ll n W^2$ distinct ordered records of the three squared distances. As in [1771 §5](../rare-distance-forty-nine-hundredths-growth-1771/theorem.md#5-constraining-one-density-layer), use all incidences of width at most $W$ and keep one dyadic layer of mass $N\gg Mm/L^2$. Its two frequencies are:

* $[R,2R)$ placements of the ordered shape (up to isometry including reflection) in the **full** placement family;
* $[D_*,2D_*)$ incidences of that shape and record together in the width-restricted family.

There are $O(L^2)$ layers and at most $M/R$ shapes in the chosen layer. We will have $R\le n^{1+\sigma+o(1)}$: for $t=0$ this follows from $M$, and for $t=\sigma$ the parts have size $O(n^\sigma)$ and two ordered anchors plus the shape allow at most two choices for the third.

Some shape carries $\gg Rm/L^2$ incidences. Send its first anchor to zero and its second onto the positive horizontal axis by direct isometries. Keep the position of the third anchor with at least half the mass. This gives $R/L^2\ll r_0\le 2R$ distinct frames since the normalized triple now fixes the placement under each inverse. Take the images of their retained tests as $D_i$. Before orientation there were at most $2Rm/D_*$ distinct records of this shape in the layer, since each record's occurrences all belong to that layer. After orientation a record determines a unique image, giving $\eta\ll R/D_*$. For the other cap, split first ranks into consecutive blocks of length $W$, shortening the last. The three ranks all lie in the first block used by the record or its two neighbors. The [Solymosi–Zahl three-point estimate, §1.1 and Theorem 1.4](https://arxiv.org/pdf/2211.13294#page=3) at the fixed noncollinear anchors gives $O(W^{12/7})$ images per block, adding back any anchors separately. Hence $\eta\ll qW^{5/7}\le n^{h'+o(1)}$.

We have (4). Pass to a common subsequence with $\log_n R\to\rho,\log_n D_*\to\nu$, so $e\le\rho-\nu$. By (5)
$$
\nu\le\min(\rho,(\rho+G)/2).
\tag{7}
$$
We will establish $\rho-e<1-\delta+t$ for these frames at each application, giving $\nu<1-\delta+t$.

Restore the entire layer, all shapes and both orientations. Assume the following upper powers for the parameters of [1770 (1)](../planar-trimmed-weighted-comparison-1770/theorem.md), with $s_0$ at least half the largest part size and $L_0$ the local proper-conic cap through selected placements:
$$
b_1=M/R,\qquad b_0=\min(b_1,ms_0^{4/3}/R),\qquad H=\min(M,mL_0^2)
$$
have upper powers $1+2t-\rho,\ 1+4t/3-\rho,\ 1+2\theta t$, respectively. For $t=0$ this uses only $b_0\le b_1,H\le M$ and a trivial cap $L_0$ equal to the largest part size. For $t=\sigma$ the caps are proved below. By Cauchy–Schwarz and the global comparison theorem with joint-frequency bound $2D_*$, the equal-record pair count satisfies
$$
\begin{aligned}
N^2/V\le Q\ll D_*\big(
 &M[m+b_1+(m b_0)^{2/3}]\\
 &+m^{2/3}(Mb_1)^{2/3}H^{1/3}
 +n^{3\varepsilon}m^{10/21}(Mb_1)^{19/21}H^{2/21}\big).
\end{aligned}
\tag{8}
$$
We used $Mb_1\le M^2\le n^3$ eventually. The lower power is $3+3t-\delta$. The first difference, upper minus lower, is $\nu-(1-\delta+t)$. For the remaining four differences, use $\nu-c\rho\le(1-c)G$ for $1/2\le c\le1$ by (7), splitting at $\rho=G$. The differences are bounded by
$$
\delta+t-1,\qquad
\delta-2/3-t/9+G/3,\qquad
\delta+\frac{(2\theta-1)t-2+G}{3},\qquad
\delta+\frac{(13+4\theta)t-13+2G}{21}+3\varepsilon .
\tag{9}
$$
Thus if all five differences are negative, this layer is impossible.

## 3. Excluding a local concentration on circles

Partition $P$ into consecutive blocks of length $b=\max(2B+2,\lceil n^\alpha\rceil)$, shortening the last. Thus $b=n^{\alpha+o(1)}$. They satisfy [1788 §§1–2](../sinusoid-rotation-energy-1788/theorem.md) by (1) and the gap slopes. Put $\gamma=.296$.

**Claim.** For every $u$, the sites on positive-radius circles about $u$ carrying more than $n^\gamma$ sites **within their own block** number $o(m)$ in total, uniformly in $u$.

Otherwise choose violating centers along a subsequence. In each block use all the indicated rich circles, whose site sets there are disjoint. Order the sites of each along the circle with a cut outside them, split into five consecutive blocks of sizes differing by at most one, and take all consecutive ordered triples within each of these five smaller lists. These are distinct and noncollinear, numbering $M\asymp m$ over all the circles and original blocks.

For a test in an original block separated by at least two block numbers from the anchor block, distances along each listed circle are monotone on at least one of the five lists, by [1771, telescope §1](../rare-distance-forty-nine-hundredths-growth-1771/telescope.md#1-a-fixed-number-of-blocks-suffices-for-all-tests). This includes the constant-distance case and endpoint ties. Retain the triples on one such list. Discarding tests from the same or adjacent original blocks costs at most $3b$ tests per placement, $o(m)$, so the retained mass is $\gg Mm$.

For each such test the sum of the triple spans on the chosen list is at most twice the rank difference of its endpoints, hence at most $2w(A,B')$ with $A,B'$ the original anchor and test blocks in [1788 (2)](../sinusoid-rotation-energy-1788/theorem.md#1-two-bounds-on-blocks). There are at most $b/n^\gamma$ rich circles per anchor block and $b$ tests per test block. Consequently the total retained span is
$$
\ll b^2 n^{-\gamma}\sum_{A,B'\ {\rm separated}} w(A,B')
\ll nm b n^{-\gamma}.
$$
This is a variable-size telescope: the circle lists need not all have comparable lengths. It gives $\gg Mm$ incidences of width $W=\lceil C_1 q b n^{-\gamma}\rceil$ for sufficiently large fixed $C_1$.

Apply §2 with the original blocks as disjoint parts and
$$
t=0,\quad \delta=2(\alpha-\gamma)=4081/10000,\quad
h'=583/4000,\quad k=1-\delta=5919/10000 .
$$
Here $\Psi(k)-h'/2=201/40000>0$. Thus (6) makes the first difference negative. The four bounds (9) are
$$
-5919/10000,\quad-2617/30000,\quad-2617/30000,\quad-10627/65625 .
$$
The contradiction proves the claim. This step used only the **ordinary** envelope; it does not use any result about trimmed anchors.

**Consequence.** For any $u$ and any $S\subseteq P\setminus\{u\}$ with at most $n^G$ sites on each circle about $u$, the rotational energy about $u$ satisfies
$$
\sum_Q |\{y\in S:Qy\in S\}|^2\le n^{2+F+o(1)},\qquad F=919/2000 ,
\tag{10}
$$
where the sum is over rotations about $u$ with positive multiplicity. Indeed take $X$ to be all sites except $u$ and those excluded by the claim. This leaves $m-o(m)$ sites with local occupancy at most $n^\gamma$. Apply [1788 (1)](../sinusoid-rotation-energy-1788/theorem.md) with $a=\alpha,\tau=G$. Its maximum is still $(\gamma+3G)/4=919/2000$ at the present $a$. The choice of $X$ may depend on $u$ and does **not** restrict $S$.

## 4. Clean anchors and the stronger frequency test

Let
$$
q_0=.4963,\qquad \ell=.00002.
$$
Call a center $u$ dangerous when $|P_u(q_0)|\ge n^{1-\ell}$. Remove from possible anchors, but **not** from tests or the definition of any $P_u$, all sites in $P_u(C)$ for any dangerous center $u$. The remaining sites are called clean.

The [initial-overlap argument](centers.md) proves both of the following:

* The number of sites excluded as anchors is $o(m)$.
* For any family as in (4) for which two fixed distinct normalized points have clean preimages under every frame,
  $$
  \rho-e<\kappa .
  \tag{11}
  $$

The normalized points are fixed within each family, not necessarily across $n$. They need not belong to the sets $D_i$. The proof uses (10) and the two distinct shell bounds in (3).

## 5. The main placements

Put $s=\lceil n^\sigma\rceil$. Use [1712, placements §1](../rare-distance-forty-one-over-102-growth-1712/placements.md#1-local-parts-and-the-width-sum) on **all** of $P$, now with the original group size $B$. We have $s=o(B)$, $B=o(m)$, and distances ranked in the original list including zero. Disjoint parts in $[s,2s)$ cover $\gg m$ sites. For group $b'$ with $c_{b'}$ active disk columns,
$$
\sum_{b'}c_{b'}\ll nm,\qquad
\text{active disagreements per pair in one part}
\ll\sqrt{s/B}\,c_{b'} .
\tag{12}
$$
A column uses a test and a cut in the rank list; it is active when both bits occur at group sites not steep to that test.

Discard parts in which at least half the sites are not clean, at cost $o(m)$ sites, and delete all other unclean sites from the parts. Subdivide each remainder into parts of sizes in $[s_0,2s_0)$ for $s_0=\lfloor s/2\rfloor$, adjoining its final remainder to one full part. We still cover $\gg m$ sites, now clean. Keep the same groups, tests and columns; (12) holds on the new parts with $s_0$ replacing $s$, up to a constant.

As in [1771, §4](../rare-distance-forty-nine-hundredths-growth-1771/theorem.md#4-three-kinds-of-parts), a part is linear if a line contains more than $s_0/10$ of its sites. Of the others, it is conic if a proper conic contains more than $s_0/10$, and sparse otherwise. Proper here means a nonempty real degree-two locus with nonsingular homogeneous matrix. Some one kind accounts for $\gg m$ sites along a subsequence.

**Linear.** The [1771 telescope](../rare-distance-forty-nine-hundredths-growth-1771/telescope.md) applies by (12), excluding the at most $B$ steep tests per site. It gives $M\asymp m$ ordered collinear placements with $\gg Mm$ incidences of span $O(q\sqrt{B/s_0})$. There are $V\ll nq^2B/s_0$ distinct records and at most two tests per placement per record. Different ordered shapes share $O(B)$ records by [1712, placements §3](../rare-distance-forty-one-over-102-growth-1712/placements.md#3-the-special-collinear-comparison). The selection condition for [1717, telescopes §2](../rare-distance-three-sevenths-growth-1717/telescopes.md#2-extracting-the-frame-family) holds:
$$
VB/m^2\ll B^2q^4/(s_0 n)\le n^{2\alpha-\sigma-1+o(1)}=o(1).
$$
Thus assigning each record to a most frequent shape erases only $O(M\sqrt{VB})=o(Mm)$ records with placement multiplicity. Some shape on $r_0=O(m)$ placements retains $\gg r_0m$ such records on support $O(Vr_0/M)$, since the supports now separate by shape. Normalize the first two anchors by direct frames as in §2; ordered collinearity fixes the third as well. The normalized images of retained tests give (4) with
$$
\eta\ll\min\left(\frac{Bq^4r_0}{ns_0},\sqrt{Bq^4/s_0}\right)
$$
by the two-image bound for each record, and alternatively for each pair of first ranks. The second upper power is $(\alpha-\sigma)/2<h$. The first forces $\rho-e\ge\kappa$, contradicting (11) since both anchors are clean.

**Conic.** Use the proper-conic case of the same telescope for $M\asymp m$ distinct noncollinear triples with $\gg Mm$ incidences of width $O(q\sqrt{B/s_0})$. This is §2 with $t=0,\ \delta=\alpha-\sigma$.

**Sparse.** Apply [1776, local selection](../local-rich-conic-triple-selection-1776/theorem.md) with $\theta=.27>4/15$ in each sparse part. All selected noncollinear triples have at most $L_0=\lceil(2s_0)^\theta\rceil$ sites of their part on any proper conic through the three anchors. They number $M\asymp ms_0^2$ in total. This gives $H\ll m s_0^{2\theta}$ and the stated powers of $b_0,b_1$ in §2. At each placement discard tests steep to an anchor, costing $O(MB)=o(Mm)$ incidences. Every unit of rank span at a surviving test is an active disagreement between two anchors. With $O(Bs_0^2)$ placements per group, (12) gives total span $O(Mn\sqrt{Bs_0})$. Thus $\gg Mm$ incidences have width $O(q\sqrt{Bs_0})$, giving §2 with $t=\sigma,\ \delta=\alpha$.

In both noncollinear branches take $W$ the ceiling of a sufficiently large constant times the stated width scale. We have $5(\delta+t)/14\le h$ and $1-\delta+t=\kappa$. The normalized first and second anchors have clean preimages at every retained frame. Therefore (11) makes the first difference after (8) strictly negative. The four bounds (9), in order, are
$$
\begin{array}{c|rrrr}
{\rm conic}&-2417/4000&-239/2400&-239/2400&-365999/2100000\\
{\rm sparse}&-7913/20000&-1237/180000&-2819/250000&-191/3500000
\end{array}
$$
Both cases contradict (8). This proves the edge estimate.

Each nonrare distance contributes more than $n$ pairs, proving the prefix consequence. If $K(A_0)=O(n^\alpha)$ along a sequence, set $J=\max(2K(A_0)+2,\lceil n^{2/5}\rceil)$. The prefix exists eventually: [Guth–Katz, Theorem 1.1](https://arxiv.org/pdf/1011.4105v3#page=1) gives $\gg n/\log n$ distinct distances, which dominates $O(n^\alpha)$ even with an arbitrary fixed implied constant. A two-anchor count alone would not suffice here. At least half the prefix would be nonrare, a contradiction proving the corollary.

**Replay.** Run `python3 -B verify.py` with assertions enabled. The exact ledger checks the stated exponent and the neighboring square-root scale separately. Finite diagnostics illustrate the center count; they do not replace the proof.
