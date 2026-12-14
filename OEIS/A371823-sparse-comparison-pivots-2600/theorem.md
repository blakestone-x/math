# An unweighted pivot bound from sparse comparison neighborhoods

## 1. What is counted

A host is a permutation on $m\ge2$ sites with position and value orders $x,y$, numbered from one. A mask is a subset of the sites. Its type is its standardized subsequence read in position order. Include the empty type. Witnesses of a type are all the masks realizing it. Match two witnesses by selected position rank; this also matches their selected value ranks.

Let $B^o_g(X)$ be the number of selected sites through gap $g$ in order $o=x,y$, meaning among its first $g$ sites. Use all integer gaps from zero to $m$. Throughout, a dyadic integer means a nonnegative integer power of two. Set
$$
\begin{aligned}
 R^o_g(a)&=\{B^o_g(X): X\text{ has type }a\},&
 p_o(a)&=\sum_g(|R^o_g(a)|-1),\\
 W_o&=\sum_a p_o(a),&P_*&=\sum_a\min(p_x(a),p_y(a)),\\
 U&=2^m,& L&=128\lceil\log_2(2m)\rceil .
\end{aligned}
$$
Type sums run over types present in the host. Write $K_h(z)$ for the host sites with both coordinate differences from $z$ at most $h$, including $z$. A pivot $(X,z)$ at type $a$ has $X$ a witness of this **repeated** type, $z\notin X$, and $X\cup\{z\}$ unique among **all** masks.

Put
$$
       J=L\sqrt{\ln L},\qquad B=\lceil4096\ln L\rceil,\qquad
                         R_0=2^{30} L^2\ln L .
$$
For each repeated type choose any one witness $Y_a$. At each host site $z$ take any nonempty family of pivot witnesses there, or skip that site. Write $N$ for the size of this family and
$$
    r_o=\#\{B^o_{o(z)}(X):X\text{ in the family}\},\qquad
          r=\max(r_x,r_y).
$$
These quantities are local to the chosen type/site family. No disjointness across sites is assumed.

**Theorem.** Count the following union, without weights:

1. Count the entire family if $r\le R_0$ or $\min(r_x,r_y)\le2J+1$.
2. Count each individual pivot $(X,z)$ for which $X$ selects some site of $K_J(z)$.
3. Count the entire family if there exist a comparison witness $C_z$ of its type and an integer $0\le h_z\le m$ satisfying both of these conditions:
   * For every family member $X$, matching $X$ to $C_z$ moves every selected site by at most $h_z$ in each coordinate.
   * The square $K=K_{h_z}(z)$ has either $|K|\le B$ or $|K\cap Y_a|\le |K|/16$.

The total over all types and sites is
$$
                         \ll L^2\ln L\, P_* + m^{-100} U             \tag{1}
$$
with an absolute constant. All choices may be adversarial. In particular $C_z,h_z$ may differ between sites, while the low-density test uses a **single common $Y_a$ per type**. The theorem does not allow adding bounds for many different choices of family at the same type/site at no cost.

### Specializations and remaining case

For each type use all pivots at all sites. Let $D(a)$ be the maximum diameter of the sets $R^o_g(a)$ in both orders. For nonexceptional types (§2) outside the first regime, a sufficient condition for part 3 of the list above is that the square of radius $8D(a)$ contain at most $B$ host sites or that $Y_a$ select at most one sixteenth of them. Counting by this square test directly, including also any exceptional types passing it, still satisfies estimate (1) because the error pays for all exceptional pivots. The displacement justification is in §3. In particular, this covers the entire empty-neighborhood case without a slot occupancy restriction.

For the actual maximizing paths in [2573, §1 (3)](sources.md), starting from a fixed nonempty seed with arbitrary maximizing ties and with cyclic shifts either allowed throughout or forbidden throughout, there is a set $H$ with
$$
        \sum_{m\notin H}\frac1{mL\ln L}<\infty,\qquad
                   W_x/U=o(1/(L\ln L))\quad(m\in H).
$$
Here one inserts successive maxima to maximize the number of distinct types; all ranks use the actual chosen linear rows. As $P_*\le W_x$, (1) gives $o(UL)$ on $H$. This application is not a premise of the finite theorem.

Thus, for a fixed choice of the baseline witnesses and the full pivot families, the remaining pivots can be restricted to large rank sets in both orders, with no selected site of $X$ in the radius-$J$ square but more than $B$ host sites and baseline density greater than $1/16$ in the radius-$8D$ square. One may additionally remove the high-occupancy regime from [2592](sources.md) on the same $H$, leaving $N<D^2/\sqrt{\ln L}$. This is not a bound for that residual, an $o(U)$ estimate, a density limit or an all-row deletion theorem.

### Idea

A comparison square with few sites limits how many selected ranks can occur near a high-rank center. For small squares we find a scale by measuring the drop in the packing number of the ranks. That scale pays for its own charge and fixes the strip width before we compare the different matching radii. For larger squares we first narrow the possible centers at a gap to a deterministic list of size polynomial in $L$. We can then test many different low-density neighborhoods at once without paying for arbitrary choices among all $m$ sites.

## 2. A deterministic menu for fair masks

Use independent fair bits initially. Define
$$
                   E_{h,b}=\{u:|K_h(u)|\le b\}
       \quad (0\le h\le m,\ h\text{ integer},\ b=B\text{ or }16L).
$$
At fixed $b$ these sets shrink as $h$ increases.

**First test.** On every axis-parallel rectangle intersected with either the full host or an $E_{h,b}$, the selected count, out of $n$ sites, must differ from $n/2$ by at most $\sqrt{Ln}$. This includes intervals in either order. For $n\ge16L$ it guarantees selection of at least a quarter. There are at most $(1+2(m+1))(m+1)^4\le(m+1)^6$ tests; real rectangle endpoints give no additional site sets. When $n>0$, exponential Markov at $\pm4\sqrt{L/n}$ and $\cosh(t/2)^n\le e^{nt^2/8}$ give failure probability at most $2e^{-2L}$ per test.

### Candidate lists at a gap

Fix an order $o$ and a gap $i$. For each dyadic integer $s$ from 1 through $m+1$ put
$$
                  a_s=s^2/(2^{12}L),\qquad t_s=s^2/(2^{24}L^3).
$$
List every site $z$ with $|o(z)-i|\le a_s$ for which **some** integer $0\le h\le m$ satisfies
$$
 z\in E_{h,16L},\qquad
 \#\{u\in E_{h,16L}: |o(u)-o(z)|\le t_s\}<16L .                     \tag{2}
$$
Within an interval of length at most $t_s$ there are fewer than $16L$ listed centers for this $s$. Indeed choose one with smallest witnessing $h$. All the others belong to its set $E_{h,16L}$ by nesting and lie in its tested strip. There are at most $2a_s/t_s+2\le2^{14}L^2$ such intervals needed, also when $t_s<1$. Union over at most $L$ values of $s$ to obtain at most $2^{18}L^4$ candidate sites at this order and gap.

At each candidate site include every distinct square of host sites $K_h(z)$ of size strictly between $B$ and $16L$, tagged with its center. There are at most $16L$ choices per center by nesting. Thus the resulting menu contains at most $2^{22}L^5\le L^{10}$ tagged squares. This menu uses no mask, type, or comparison witness.

**Second test.** For each such menu and each subfamily of its tagged squares of multiplicity at most four (no host site in more than four squares), require that if their union has $n\ge128L$ sites, **more** than $n/4$ of its sites are selected.

For a fixed union the probability of selecting at most $n/4$ is at most $e^{-n/8}$ by the one-sided exponential bound. At subfamily size $j\ge1$ the number of choices is at most $L^{10j}$ and $n>Bj/4$ by multiplicity. Therefore the failure cost per menu is at most
$$
       e^{-8L}\sum_{j\ge1} L^{10j}e^{-Bj/64}\le e^{-8L}.
$$
Indeed split $e^{-n/8}$ into equal factors, using $n\ge128L$ in the first and $n>Bj/4$ in the second. The ratio is at most $L^{-54}$. No independence between the squares is used.

A mask is good if both tests hold. The total failure fraction is at most $3(m+1)^6 2^{-2L}$ by the union bound over both orders and all gaps, including the cost of the first test. Call a type exceptional if **any** witness fails; choosing one failing mask per exceptional type bounds their number by this fraction times $U$.

## 3. Slots, transfer and elementary families

The slots of a pivot are its two counts through $z$. They determine the enlarged pattern from the base type: insert after the position count with value rank one above the value count. The unique enlarged mask and inserted index recover the host site and original witness. Thus the slots are injective even **across different pivot sites of the same type**. In particular $N\le r_x r_y\le r^2$ per chosen family, and there are at most $(m+1)^2$ pivots per type. Exceptional types together contribute at most $3(m+1)^8 2^{-2L} U\le m^{-100}U$.

Fix a nonexceptional repeated type $a$ henceforth; suppress $a$ in the notation. The full sets $R^o_g$ still use every witness. For any matched sites the selected ranks in each order agree. If the displacement in one order is $d$, the target witness's count between the two through-gaps equals the absolute difference of the two witnesses' counts at the source through-gap. Thus
$$
         d/2\le D+\sqrt{Ld}\le D+d/4+L,\qquad d\le4(D+L).
$$
When $r>R_0$, $D\ge r-1>L$, which justifies the radius $8D$ specialization (cap it at $m$ if larger). Also $D\le2\sqrt{Lm}$ by the first test on prefixes.

### Two transfer bounds

We include the rank-transfer arguments of [2567](sources.md). Set
$$
       b_u=(|R^x_{x(u)-1}|-1)+(|R^x_{x(u)}|-1),\qquad
                    \sum_u b_u=2p_x .
$$
If $b_u=0$, membership at $u$ is deterministic, and if selected both ranks are fixed. This uses the common permutation to convert a selected position rank to the selected value rank.

First, $p_y\le20L p_x$. At each value gap take the last $4L+1$ sites through it, truncated at the beginning. Every full list is hit by every witness, since $\ell/2>\sqrt{L\ell}$ at $\ell=4L+1$. Every positive count comes from the rank of a last selected label in the list. Those labels with $b_u=0$ together with a possible zero count supply at most one count: only the latest deterministically selected one could be last, and then zero is impossible. Each other label supplies at most $|R^x_{x(u)}|\le2b_u$ possible selected ranks. Summing the excess over lists gives $p_y\le4(4L+1)p_x$.

Next, at each gap $i$ of order $o$ choose a maximal subset $V_i^o\subseteq R_i^o$ with pairwise distances greater than $16L$. Every count is within $16L$ of a chosen count. Put $v_i^o=|V_i^o|-1$. Then
$$
                     \sum_{o,i}v_i^o\le17 p_x.                     \tag{3}
$$
Only the value order needs proof. At any value gap with $v_i^y>0$, take one witness per chosen count. Each selects at least $4L$ labels on the last $16L$ through that gap (the list exists because the gap is past $16L$). If two of these witnesses use the same label there, its selected value ranks are different, hence so are its selected position ranks. No used label has $b_u=0$, for then all chosen counts at the gap would be within $16L$ of each other by the fixed rank there. Hence
$$
                     4L|V_i^y|\le2\sum_{u\text{ in list}} b_u.
$$
Each label occurs on at most $16L$ lists. Summation proves (3).

### Small ranks and nearby selections

When both family counts $r_x,r_y$ equal one, at most one pivot is possible. Charge a through-gap with more than one **full** count if there is one. If both full counts are fixed, every other witness must select $z$, or adding $z$ there gives a second realization in the same slots. So the preceding position gap is ambiguous. This costs at most $2p_x+p_y$ over sites.

When $\min(r_x,r_y)\le2J+1$ but $r\ge2$, charge $N\le2(2J+1)(r-1)$ in the richer order. This costs $O(J(p_x+p_y))=O(L^2\ln L\,p_x)$ by transfer. For $r\le R_0$ with both counts at least two, $N\le2R_0(r_x-1)$ suffices. All through-gaps are distinct across centers within each order.

Now suppose $\min(r_x,r_y)>2J+1$. For any pivot whose witness selects $u\in K_J(z)$, its slots differ in each order by at most $J$ from the two selected ranks of $u$. Moreover $|R^x_{x(u)}|\ge2$, since a fixed count there would give at most $2J+1$ counts through $z$. For this $u$ there are at most $|R^x_{x(u)}|$ selected rank pairs. Each permits at most $(2J+1)^2$ slot pairs, **collectively across all $z$** by injectivity. Summing over $u$ gives at most $2(2J+1)^2p_x$ such pivots. We need not assume disjoint nearby neighborhoods.

## 4. Small comparison squares

Consider the families in part 3 of the theorem with $r>R_0$, taking the comparison witness and radius as in that part. First treat $|K_{h_z}(z)|\le B$. For each such family use the richer order $o$ (either on a tie). Let $S$ be its set of $r$ distinct slot counts in that order.

### A scale paid for by a drop in packing number

For dyadic $d\ge1$ let $M(d)$ be the maximum number of points of $S$ separated pairwise by at least $d$. Take $d_0$ the largest dyadic at most $r/(4096B)$. Then $d_0>r/(8192B)>4096L$, using $L\ge256$, $B\le4097\ln L$ and $r>R_0$. Greedily choosing the first remaining integer rank and removing those less than $d_0$ above it costs at most $d_0$ ranks at a time, so $M(d_0)\ge4096B$.

There is a dyadic $d\ge d_0$ such that
$$
        M(d)\ge256B,\qquad
        \Delta=M(d)-M(2d)\ge B(d_0/d)^2 .                            \tag{4}
$$
Indeed telescope from $d_0$ through the first $d$ with $M(2d)<256B$. The total drop exceeds $3840B$, whereas the sum of the proposed lower thresholds over all those scales is at most $4B/3$.

For a gap $i$ and order $o$ define
$$
     Q_i^o(d)=\frac1d\sum_{\substack{w\text{ consecutive gap of } V_i^o\\w\le4d}}w ,
$$
where consecutive gaps are the differences of consecutive entries of the sorted set, counted with multiplicity. A fixed $w>0$ contributes at most $8$ over all dyadic $d$ by the geometric sum starting at $d\ge w/4$. Consequently
$$
                        \sum_{o,i,d}Q_i^o(d)\le136p_x.              \tag{5}
$$

### What the scale forces

Take one witness per count in a maximum $d$-separated subset of $S$. Put $\rho=d^2/(4096L)$. Then $\rho\le m/1024$ since $d\le D\le2\sqrt{Lm}$. At a gap $i$ with $|i-o(z)|\le\rho$, the corresponding counts differ from the counts at $z$ plus the common signed half-displacement by at most $d/64$. Thus they are still distinct. Replacing them by nearest members of $V_i^o$ costs at most another $16L$ each.

Among the original ordered $M(d)$ counts at least $\Delta$ adjacent differences are less than $2d$. Indeed deleting the left endpoint of each such adjacency leaves a $2d$-separated subset. After transfer and rounding to $V_i^o$, each such difference gives a segment of length between $d/2$ and $3d$, and the order is preserved, since the total change to a difference is at most $d/32+32L<d/2$. The segments have disjoint interiors. Subdividing each by any other points of $V_i^o$ proves
$$
                          Q_i^o(d)\ge\Delta/2.                     \tag{6}
$$

The strip $|o(u)-o(z)|\le\rho$ contains fewer than $16L$ sites of $E_{h_z,B}$. For if one such $u$ is selected in a chosen witness, its mate in $C_z$ has at most $B$ possibilities, fixing at most $B$ possible selected ranks at $u$. Each rank can correspond to at most one of the chosen witnesses: at the through-gap of $u$ their counts are distinct. So at most $B$ of the $M(d)\ge256B$ witnesses select $u$. If there were at least $16L$ eligible sites the first test would require each witness to select at least a quarter of them, contradicting this incidence bound.

### Charging

Spread $N$ over the integer gaps in $[0,m]$ with $|i-o(z)|\le\rho/4$. There are at least $\rho/4$ even after clipping, since one side fits and the center is included. Using $N\le r^2$, $r<8192B d_0$, (4) and (6), the charge $\gamma$ per gap satisfies
$$
             \gamma\le 4r^2/\rho
               \ll L B^2(d_0/d)^2
               \le L B\Delta
               \ll L B Q_i^o(d)
$$
where the displayed comparison constants are absolute. At fixed $o,i,d$ all centers use the same strip width. Choose one with smallest $h_z$. Every other charging center belongs to its eligible set by nesting and is within $\rho/2$ of it. Hence the load is less than $16L$. By (5) the total cost is $O(L^2 B p_x)$.

## 5. Larger comparison squares with low baseline density

It remains to treat part 3 when $r>R_0$, $k=|K_{h_z}(z)|>B$ and $|K_{h_z}(z)\cap Y_a|\le k/16$. The first test on $Y_a$ gives $k<16L$. In particular $z\in E_{h_z,16L}$. Use again the richer order $o$. Choose the dyadic $s$ with $s\le r<2s$. Take one pivot witness per distinct count at $z$ in this order.

In the strip of radius $t_s$ from §2, fewer than $16L$ sites belong to $E_{h_z,16L}$. Indeed, at any such site $u$, if one of the $r$ chosen witnesses selects $u$, its mate in $C_z$ has at most $16L$ possibilities. Each fixes the selected rank at $u$ and thus allows at most $2\sqrt{Lt_s}+1$ counts at $z$ by the interval test. Since $\sqrt{Lt_s}=s/(4096L)>1$, at most
$$
                    16L\cdot 3s/(4096L)<r/8
$$
of those witnesses select $u$. The first test again proves the assertion by incidences. This gives (2).

Spread $N$ over the integer gaps $i\in[0,m]$ within the **larger** radius $a_s$ of $o(z)$. Here $s\le r\le D+1\le3\sqrt{Lm}$ gives $a_s\le9m/4096$, so there are at least $a_s$ such gaps. The charge per gap is at most $4s^2/a_s=2^{14}L$. At each such gap $v_i^o\ge1$: the witnesses at the two extreme counts through $z$ have counts there differing by at least
$$
               r-1-2\sqrt{La_s}\ge s-1-s/32>32L .
$$
One member of $V_i^o$ could not cover both within distance $16L$.

Fix the order and gap. By (2) every charging center and its tagged square belong to the same deterministic menu of §2, even though $s,h_z,C_z$ may all vary. Process their squares in order of nonincreasing radius, keeping a square if its center is not covered by earlier kept squares. These kept squares cover the original centers and have multiplicity at most four. In fact, at a common point, two centers in the same coordinate quadrant relative to that point cannot both have been kept. In either coordinate their difference is at most the larger radius, so the earlier square would have covered the later center. Assign ties on the axes consistently.

Let $n$ be the size of the union of the kept squares. Their total size is at most $4n$, so the **common** witness $Y_a$ selects at most $4n/16=n/4$ sites of the union. By the second test $n<128L$. Thus fewer than $128L$ centers charge this gap. With (3) this part costs $O(L^2 p_x)$.

The combined estimate at the nonexceptional type is $O(L^2\ln L\,p_x)$. Everything is symmetric upon exchanging the orders, with the common standardized permutation replaced by its inverse and slot coordinates exchanged. Hence the minimum cost holds separately for each type. Adding the exceptional contribution proves (1).

See [sources and finite diagnostics](sources.md).
