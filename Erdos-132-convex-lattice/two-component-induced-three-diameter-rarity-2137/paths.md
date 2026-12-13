# The saturated paths: no selections, or one extra central selection

Consider cases 1 and 3 of [the reduction](theorem.md). The paths are a single edge $AB$ and one plain path of length $t=4,5,6$ in case 1, or $t=4$ in case 3. For short labels we write $j$ for the vertex $v_j$, $g$ for the largest even index, $h$ for the largest odd index. Thus $g,h$ are the two ends of the last diameter edge. A string such as $05$ denotes an unordered pair, not a distance value.

## 1. Units and exterior slots

In the cyclic order of the strict hull polygon $\mathcal H$ we have
\[
           0,2,\ldots,g,\ Y,\ A,\ Z,\ 1,3,\ldots,h,\ X,\ B,\ T .
\]
Here $Y,Z,X,T$ are the cut lists, with $f,l$ indicating first and last when nonempty. This is the two-row order of [2101, §§1–2](../high-deficit-forest-induced-budget-2101/theorem.md). In both cases the full unit description is as follows.

* The turns $j,j+3$ are unit, $0\le j\le t-3$.
* The left opposing lists are $A,Z,1$ and $B,T,0$. The right ones are $g,Y,A$ and $h,X,B$. In an occupation, both open lists are nonempty, joined by a connected unit staircase of cut cells (from first-first to last-last with steps $(1,0),(0,1)$). All four contacts occur: $AT_f,1T_l,BZ_f,0Z_l$ on the left and $gX_f,AX_l,hY_f,BY_l$ on the right. Both legs are subunit and there is no ordinary $E$ junction.
* In a vacancy, both lists are empty and both legs are unit: $A0,B1$ on the left or $gB,hA$ on the right. Exactly one ordinary $E$ junction occurs on that jump, supported by $A,1$ or $B,0$ on the left, by $g,A$ or $h,B$ on the right.
* In case 3 alone there is a seam junction $J$ supported by $1,3$.

In fact **there are no $E$ singles**. Use the local tilt comparisons of [2131, §2](../two-component-induced-two-diameter-rarity-2131/theorem.md): a single at a vertex must lie strictly on the side of any diameter there containing each opposite-end unit neighbor, and also on the side containing each further diameter mate of that opposite end. The comparisons need only $\delta\ge p$ and that the single has just one unit partner. At $A$ or $B$ the other end has two unit neighbors on opposite sides. At $0$ use the contact of $1$ on the left ($T_l$ or $B$) and its other mate $2$, on opposite sides of $01$. At $1$ the terminal contact of $0$ and its turn neighbor $3$ are opposite. Reflect for $t,t-1$. At any interior $j=2,\ldots,t-2$ use the mate $j-1$; its further mate $j-2$ and its turn neighbor $j+2$ are on opposite sides by their positions in the same row as $j$. Thus $E$ consists exactly of the listed junctions.

Write $q$ for the number of occupations and reflect for $q=1$ to put the occupation on the left. Between $AB$ and $12$ there is at most one unit cross distance and all other cross distances are at most $d$. Taking squared sums gives $2D^2\le1+3d^2$, hence $D^2<1+d^2$. In an occupation on the left all four cross distances between $AB$ and $01$ are at most $d$, so
\[
                     q\ge1\quad\Longrightarrow\quad D^2\le2d^2.        \tag{1}
\]

Use the local tests in [2131, cuts §§1–3](../two-component-induced-two-diameter-rarity-2131/cuts.md). We specify the hypotheses to avoid any transfer of a whole-component conclusion.

* Each occupied jump has opposing diameters, both legs subunit, both active gap sides at most one and all four contacts. Thus the midpoint/lens test excludes two singleton cut lists. By the turn and endpoint count in that proof, all **internal** pairs (between the two closed opposing lists of one jump) contribute at most $c-q$ pairs at $d$ in total; a vacancy contributes zero.
* The immediate-flank and uniqueness rules hold, including in two vacancies. Indeed all actual polygon sides are now at most $d$ by the displayed lists. Same-row neighbors in the long path share a diameter mate; the other sides have exactly the facing witnesses of that proof: consecutive cuts share a cut partner, an active-to-cut side uses the facing mate and the opposite endpoint cut partner, and a vacancy uses its facing mates. All active vertices have enclosing unit witnesses by [2101, geometry §1](../high-deficit-forest-induced-budget-2101/geometry.md); there are no suppressed leaves. In particular any extra unsupported site does not invalidate the witnesses, being within one of all sites. The active and cut contact blocks are consecutive by inspection of the orders. With $D^2<1+d^2$ the same scans apply. Thus a polygon target at $d$ must lie immediately outside the pin's consecutive block of lengths at least one, at each polygon or $E$ pin. Each directed side $L\to M$ with $L$ active can carry at most one pair $KM=d$ with $LK=1$ from these pins.

## 2. Reciprocal flank counts

For $q=2$ in case 1 all sites are polygon sites; each has at most two $d$-neighbors by the flank rule, proving the result. Here are the other needed upper lists for **noninternal polygon pairs** at $d$:

| $q$ | $t$ | Pairs |
|---|---|---|
| 2 | 4 | $2Z_l,\ 2X_f,\ Y_f1,\ Y_lT_f,\ Z_fX_l,\ 3T_l$ |
| 1 | 4 | $2Z_l,\ 2B,\ 4T_f,\ A1,\ Z_f3,\ 3T_l$ |
| 1 | 5 | $05,\ 2Z_l,\ 2B,\ 4T_f,\ A3,\ Z_f5,\ 3T_l$ |
| 1 | 6 | $05,\ 2Z_l,\ 4B,\ 61,\ 6T_f,\ A3,\ Z_f5,\ 3T_l$ |
| 0 | 4 | $04,\ 2A,\ 2B,\ A1,\ 13,\ 3B$ |
| 0 | 5 | $04,\ 05,\ 2A,\ 2B,\ A3,\ 15,\ 3B$ |
| 0 | 6 | $06,\ 05,\ 2A,\ 4B,\ 61,\ A3,\ 15,\ 3B$ |

For completeness, with $q\ge1$ the first and last cut pins are the only ones with a flank beyond their opposite list. At $Z_f,Z_l,T_f,T_l$ take the position past $B,0,A,1$ respectively, giving $X_l$ (or $h$), $2$, $Y_l$ (or $g$), $3$. If the right jump is occupied, $Y_f,Y_l,X_f,X_l$ similarly point past $h,B,g,A$ to $h-2,T_f,g-2,Z_f$. This gives the cut entries in the table, including when first and last coincide. For the active entries, for each $j$ take the block of indices $j-3,j-1,j+1,j+3$ that lie in $[0,t]$, in that row order. Prefix the left contact at $0,1$ (respectively $Z_l,T_l$ or $A,B$) and append the right contact at $g,h$ (respectively $X_f,Y_f$ or $B,A$) at those four pins only. At $A$ use $X_l,B,T_f$, replacing the outer entries by $h,0$ in the respective vacancies; at $B$ use $Y_l,A,Z_f$, with replacements $g,1$. Intersecting the two outside positions of these blocks with the reverse tests gives the active pairs shown after discarding internal pairs.

**Ordinary junctions.** The following entries show how each possible target is paid from the table by a shared directed slot. In a right vacancy with a left occupation we have

| Supports | Slot | Table pair sharing that slot |
|---|---|---|
| $g,A$ | $g\to g-2,\ A\to Z_f$ | $B(g-2),\ hZ_f$ |
| $h,B$ | $h\to h-2,\ B\to T_f$ | $A(h-2),\ gT_f$ |

Only one row occurs. Thus in a single vacancy no added allowance is needed. In two vacancies the entries are

| Supports | Slot | Table pair sharing that slot |
|---|---|---|
| $A,1$ | $A\to g,\ 1\to3$ | $0g,\ B3$ |
| $B,0$ | $B\to h,\ 0\to2$ | $1h,\ A2$ |
| $g,A$ | $g\to g-2,\ A\to1$ | $B(g-2),\ 1h$ |
| $h,B$ | $h\to h-2,\ B\to0$ | $A(h-2),\ 0g$ |

One of the first two and one of the last two rows occur. There is at most one duplicated table entry, either $0g$ or $1h$, even for $t=4$. Pay one extra pair for this possibility, and at most one more between the two ordinary junctions. These are genuine alternatives: for instance in the first row $A0=1$ and $1B=1$, so if the junction uses $A\to g$ the pair $0g$ cannot occur at $d$, and likewise for $1\to3$ and $B3$.

For case 1 this finishes the proof. In one vacancy the table contains $a-1$ entries ($a=t+3$), giving at most $(c-1)+(a-1)$ pairs at $d$. In two vacancies the bound is $(a-1)+2=a+1<n=a+2$. In case 3 with $q\ge1$, we have proved that the polygon and its ordinary junction together contribute at most
\[
                              (c-q)+6.                            \tag{2}
\]
The remaining sites for that case are treated in [pin.md](pin.md). $\square$
