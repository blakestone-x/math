# Sampled transport constraints for the pivot boundary of permutation patterns

## 1. Statement

A host is a permutation on $m\ge2$ sites, with position and value orders $x,y$ numbered from one. A mask is a subset of the sites; its type is the standardized subsequence read in position order. Include the empty type. Witnesses of a type are all its realizing masks. Match any two witnesses by selected position rank; this matches their selected value ranks too.

Use every integer gap $0\le i\le m$. For $o=x,y$ write $B^o_i(X)$ for the number of sites selected by $X$ through gap $i$ in that order, i.e. among the first $i$ sites. With sums over types present, put
$$
\begin{aligned}
 R_i^o(a)&=\{B_i^o(X):X\text{ witnesses }a\},\qquad
 p_o(a)=\sum_i(|R_i^o(a)|-1),\\
 D(a)&=\max_{o,i}\operatorname{diam} R_i^o(a),\qquad
 P_*=\sum_a\min(p_x(a),p_y(a)),\qquad W_x=\sum_a p_x(a),\\
 U&=2^m,\qquad L=128\lceil\log_2(2m)\rceil .
\end{aligned}
$$
A **pivot** of a repeated type $a$ is a pair $(X,z)$ where $X$ witnesses $a$, $z\notin X$, and $X\cup\{z\}$ is unique among **all** masks. We count pivots without weights.

Fix positive integers $K,b$. Here $K$ controls resolution; $b$ is a local subset-size parameter, **not** the breadth of a permutation.

### Tiles, bands and states

For a repeated type write $D=D(a)>0$. Count all its pivots if
$$
                       D\le\max(L^2,2^{20}K^2 L).
$$
Otherwise make the following definitions:
$$
        d=D/K,\qquad q=\left\lfloor D/(2^{16}K^2 L)\right\rfloor,
        \qquad \mathcal S=\{-2K,-2K+1,\ldots,2K\}.
$$

In each order use consecutive blocks of $D$ sites starting at site 1. A **tile** is the nonempty intersection of a position block and a value block. Group the blocks in each order into consecutive **bands** of $q$ blocks starting with the first. Shorten the last block or band when needed. Bands are tagged with their order. A tile $Q$ is incident to one position band and one value band.

For an ordered pair of witnesses $X,Y$ of this type and a band $A$ in order $o$ starting after gap $g$, define
$$
    s_A(X,Y)=\left\lfloor
       \frac{2(B_g^o(X)-B_g^o(Y))}{d}+\frac12\right\rfloor
                     \in\mathcal S.                                 \tag{1}
$$
The sign is for matching **from** $X$ **to** $Y$.

### A graph testing the whole tile

Build the following bipartite graph $G_Q$, a function only of the host, $D,K,b$ and the tile. Its two vertex sets are copies of $\mathcal S$ tagged $x$ and $y$. Put in the edge $(\alpha,\beta)$ if **each** subset $F\subseteq Q$ of at most $b$ sites has an injective map $u\mapsto v(u)$ into the host preserving both orders and satisfying
$$
 \begin{split}
  |x(v(u))-x(u)-d\alpha|&\le d,\\
  |y(v(u))-y(u)-d\beta|&\le d\qquad(u\in F).
 \end{split}                                                        \tag{2}
$$
The map may depend on $F$. It need not take values in $Q$. In particular, for $b=1$ a candidate translation must allow a destination for every source site of the tile, not just the pivot center. The two zero vertices are joined by the identity.

Call $Q$ **separated** at $a$ if some ordered pair $X,Y$ of witnesses has the states (1) of its two incident bands in **different connected components** of $G_Q$. The pair need not involve any pivot. Count **all** pivots of $a$ based at sites of every separated tile. Different tiles may use different witness pairs.

**Theorem.** Including the small diameters above, the total count over all types is at most
$$
      C K^4 2^{\,2b(4K+1)^2} L^2 P_* + m^{-100}U,                   \tag{3}
$$
where $C$ is absolute. There is no condition on breadth, on the local density of sites, on pivot occupancy in the rank grid or on overlaps of ambiguous intervals.

### Consequence and residual

Use maximizing paths from a fixed nonempty seed by inserting successive maxima to maximize the number of distinct types, allowing arbitrary cyclic shifts throughout or forbidding them throughout, with arbitrary maximizing ties. On the set $H$ of actual linear rows in [2573, §1 (3)](sources.md),
$$
      \sum_{m\notin H}\frac1{mL\ln L}<\infty,\qquad
               W_x/U=o(1/(L\ln L))\quad (m\in H).
$$
Then the **union** of the counted regimes over
$$
                   K,b\ge1,\qquad bK^2\le\frac{\log_2(\ln L)}{128}    \tag{4}
$$
has $o(UL)$ pivots on $H$. Indeed $P_*\le W_x$ and $2b(4K+1)^2\le50bK^2$. The exponential in (3) is at most $(\ln L)^{50/128}$ in (4); the number of choices and the polynomial factor cost at most a fixed power of $\log_2(\ln L)$. In particular every fixed choice eventually occurs in (4). The constants are not intended for a practical numerical threshold.

For the remaining pivots, at each tested resolution **every** comparison of two witnesses gives states joined by an alternating path in the tile graph. This need not be a direct edge. A simple path uses at most $8K+1$ edges, and even a path of three edges does not by itself give a map for the desired state pair. Nor does a direct edge guarantee an alternative realization: the destinations in (2) are arbitrary host sites, not necessarily selected in a comparison witness. We do not bound all these same-component cases, prove a limiting score density or settle the all-row deletion question.

### Method

Each failed translation can be witnessed by a small set of source labels. Selecting all of a tile's designated labels forces its transport states to agree in component. These agreements are linear equations in state indicators. We repeatedly extract groups of equations with independent representatives, using different tiles each time. With high probability a fair mask activates enough of the extracted groups to imply every equation outside them. Restricting to bands on which some witness pair changes state gives the small rank budget needed for (3). This restriction needs a separate argument for tiles incident to just one such band.

## 2. A deterministic menu and a sampling argument

Take a fair mask $X$ with independent bits of parameter $1/2$. We specify the tests before choosing any type or any witness pair. First require that in each interval of $\ell$ sites in either order, the selected count is within $\sqrt{L\ell}$ of $\ell/2$. At $\ell>0$, the centered exponential moment $\cosh(t/2)^\ell\le e^{\ell t^2/8}$ at $t=\pm4\sqrt{L/\ell}$ gives failure probability at most $2e^{-2L}$ per interval.

For the rest of this section fix any integer $D$ exceeding both small-diameter bounds in §1 and at most $m$. We impose these tests for **every** such $D$, using this same $K,b$.

### Activation of a tile

For every missing cross-part edge of $G_Q$ take one offending subset in (2), using fixed tie rules such as size and lexicographic position list. Let $T_Q$ be the union of these designated subsets. Say $X$ activates $Q$ if it selects all of $T_Q$, with the empty requirement automatic. Then
$$
 |T_Q|\le b(4K+1)^2,\qquad
 \Pr(X\text{ activates }Q)\ge p:=2^{-b(4K+1)^2}.                   \tag{5}
$$
At this fixed $D$ these events are independent across tiles, since $T_Q\subseteq Q$ and the tiles are disjoint. Different choices of translations, subsets and potential targets within the same tile do not require any independence. No menu depending on a mask is used.

### The rows

Work over $\mathbb F_2$, with one coordinate $(A,j)$ per band $A$ and nonzero state $j\in\mathcal S$. The dimension $N$ is at most $8Km\le8m^2$, since an eligible $D$ requires $K\le m$. For any one state per band, use the vector $v$ with entry 1 exactly at the assigned nonzero states. A zero state gives the zero block.

For each tile $Q$ form a group of rows, one row $r_{Q,C'}$ per component $C'$ of $G_Q$. On each incident band $A$ of order $o$ its entry at $j\ne0$ is
$$
               [j_o\in C']+[0_o\in C']\quad\text{in }\mathbb F_2,
$$
where $j_o$ denotes the vertex in the copy for $o$. The row is zero elsewhere. Its product with $v$ is the parity of the number of the two assigned vertices in $C'$, because both zero vertices lie in the same component. Thus all rows for $Q$ vanish on $v$ if and only if the assigned states are in the same component.

### Extracting independent tiles

Take $s=\lceil 4L/p\rceil$ rounds. At the start of each round take the as yet unextracted tiles. Scan them in fixed order, starting the round with zero span. Take a tile if some row of it increases the span of the groups already taken **in this round**, and then include its entire row group. Remove the taken tiles after the round. Empty rounds are allowed. Write $C_j$ for the tiles taken in round $j$ and $\mathcal E$ for the union of all taken tiles, regarded as a set of tiles. Two facts will be used:

* If $V_j$ is the span of the rows of all remaining tiles at the start of round $j$, then the groups of $C_j$ span $V_j$ and $V_{j+1}\subseteq V_j$. Use $V_{s+1}$ for the final unextracted span.
* In any one round, one can choose a **single representative row per taken tile** so that these representatives are independent: take a row increasing the span when that tile was taken. In particular among the tiles of the round incident only to a prescribed set of $n$ bands there are at most $4Kn$ taken tiles, since their representatives are supported on at most that many coordinates.

Let $H_j$ be the span of the rows from activated tiles in $C_1,\ldots,C_j$, starting with $H_0=0$. Require
$$
                              V_{s+1}\subseteq H_s.                 \tag{6}
$$
For the proof, expose activations only round by round. Conditional on all earlier rounds, choose from the rows in $C_j$ a basis of the image of $V_j$ modulo $H_{j-1}$. Each basis row survives in an activated tile with probability at least $p$, by (5) and the disjointness from the earlier rounds. All surviving basis rows are still independent modulo $H_{j-1}$, even if several came from the same tile. Thus with
$$
                    h_j=\dim((V_j+H_{j-1})/H_{j-1})
$$
the conditional expected increase in dimension of $H_j$ is at least $p h_j$. Since $V_{j+1}\subseteq V_j$ and every added row lies in $V_j$, the conditional expectation of $h_{j+1}$ is at most $(1-p)h_j$. Consequently the probability that (6) fails is at most
$$
                  \mathbb E h_{s+1}\le N(1-p)^s\le N e^{-4L}.
$$
This argument uses the unconditional fair mask; no other goodness test has been conditioned upon.

### Lists for one incident band

For each band $A$ and nonzero state $j$, list all tiles of $\mathcal E$ incident to $A$ where state $j$ on $A$ and zero on the opposite band lie in different components of that tile graph. Call this deterministic list $F_{A,j}$. Require that each such list of length $n\ge32L/p$ have at least $pn/2$ activated tiles.

For a fixed list the failure probability is at most $e^{-pn/8}\le e^{-4L}$. Indeed if $Z$ is its activated count, independence gives $\mathbb E 2^{-Z}\le(1-p/2)^n$; applying Markov and $\ln 2<3/4$ proves the stated bound. There are at most $N$ lists for this $D$.

### Exceptional types

A mask is good if the interval test, (6) and the list tests all pass for their specified parameters. There are at most $m$ choices of $D$, and the total failure fraction is bounded by
$$
            2m(m+1)e^{-2L}+16m^3e^{-4L}
                           \le 20(m+1)^3 2^{-2L}.                  \tag{7}
$$
Call a type exceptional if **any** witness fails. Taking one failing mask for each such type bounds their count by (7) times $U$.

At a pivot $(X,z)$ its slots are the two counts $B^o_{o(z)}(X)$. For a fixed type they determine the enlarged pattern: insert after the position count with value rank one above the value count. The unique enlarged mask and inserted index recover the site and the old mask. Slots are therefore injective **across all pivot sites of a fixed type**. There are at most $(m+1)^2$ such pivots, so the exceptional types together cost at most $20(m+1)^5 2^{-2L} U\le m^{-100}U$.

## 3. Rank costs within a good type

Fix a nonexceptional repeated type and abbreviate its parameters by $D,p_x,p_y$. Put
$$
 c_u=(|R^x_{x(u)-1}|-1)+(|R^x_{x(u)}|-1),\qquad
                      \sum_u c_u=2p_x .
$$
If $c_u=0$, membership of $u$ is fixed. If it is selected its selected position rank is fixed and therefore so is its selected value rank, by the common permutation.

### Two transfers

First, $p_y\le20 Lp_x$. At each value gap consider the last $4L+1$ sites through it, truncating at the beginning. Every witness hits every full list by the interval test. Thus every positive count is the rank of a last selected site on the list. Sites with $c_u=0$ together with a possible zero count contribute at most one distinct count, since only the latest fixed selected site could be last, and then zero is impossible. Every other site supplies at most $|R^x_{x(u)}|\le2c_u$ ranks. A site belongs to at most $4L+1$ lists, proving the transfer after summing the excesses.

Second, the **number** of gaps with diameter greater than $16L$, summed over both orders, is at most $9p_x$. The position contribution is at most $p_x$. At each such value gap take two witnesses whose counts differ by more than $16L$. On the last $16L$ sites through this gap, which exist, one of those witnesses selects at least $4L$ sites by the interval test. Each selected site there has $c_u>0$: otherwise its fixed rank would keep both counts within $16L$ of each other. A given site occurs on at most $16L$ lists. Thus the number of these value gaps is at most $4\sum_u c_u=8p_x$.

### Small diameters

A site with at least two position through-counts contributes at most $2(D+1)$ times its position through-count excess by slot injectivity. If only the value through-count varies use twice its excess. If both counts are fixed and a pivot exists, every other witness must select that site, or adding the site there gives a second realization. Therefore its preceding position gap is ambiguous. This case contributes at most one pivot per such site. Through-gaps in each order are distinct across sites, as are preceding position gaps. The total over all sites is thus at most
$$
                   (2D+3)p_x+2p_y\ll (D+L)p_x.
$$
For the small diameters of §1 this is $O(K^2 L^2p_x)$.

### Active bands

Now suppose $D$ exceeds both small-diameter bounds. Call a band active when **some** ordered pair of witnesses gives it a nonzero state. Let $n$ be the total number of active bands in both orders. We claim
$$
                              n\ll K^2 L p_x/D^2.                 \tag{8}
$$
At the starting gap of an active band the two counts of its witnessing pair differ by at least $d/4$ by (1). Throughout the band, including both boundary gaps, their signed difference changes from this initial value by at most
$$
                  2\sqrt{LqD}\le d/128
$$
by the interval test, since $qD\le d^2/(2^{16}L)$. The diameter stays greater than $d/8>16L$. Thus no active band can end at the final gap, whose count is fixed, and each active band has the full $qD$ sites. Charge their through-gaps, disjoint within each order. Since $qD\ge D^2/(2^{17}K^2L)$, the second transfer proves (8). This argument counts the **union** of active bands, not a separate sum for every pair of witnesses.

## 4. Applying the equations to all witness pairs

Take any ordered pair $X,Y$. For a selected site $u$ in $X$ with mate $v$ in $Y$, set $\delta=o(v)-o(u)$ in either order. The count of $X$ through $u$ equals that of $Y$ through $v$. Therefore
$$
 \left|\delta-2(B^o_{o(u)}(X)-B^o_{o(u)}(Y))\right|
                                          \le2\sqrt{L|\delta|},
$$
using the signed interval in $Y$ in either direction. In particular
$$
       |\delta|/2\le D+\sqrt{L|\delta|}\le D+|\delta|/4+L,
       \qquad |\delta|\le4(D+L)\le8D .
$$
Moving the two prefix counts to the start of the band $A$ of $u$ costs at most $4\sqrt{LqD}$ in the doubled difference. Thus
$$
       |\delta-d s_A(X,Y)|\le d/2+4\sqrt{LqD}+2\sqrt{8LD}<d,
$$
because $D>2^{20}K^2 L$.

If $X$ activates $Q$, the states for $X,Y$ must form an edge of $G_Q$. Otherwise the designated offending subset for this pair of states is selected in $X$ and its mates in $Y$ preserve both orders and satisfy (2), a contradiction. Hence the state vector for $X,Y$ annihilates every activated group of rows, in particular $H_s$ from §2 for $X$. By (6) it annihilates all rows of the unextracted tiles. It follows that **every separated tile is in the same deterministic $\mathcal E$**, since this conclusion holds for every witness pair.

### Both incident bands active

Let $\mathcal I$ consist of the tiles in $\mathcal E$ whose two bands are active, whether separated or not. The independent representatives of §2 give
$$
                     |\mathcal I|\le4Ksn\ll K L n/p .             \tag{9}
$$

### Just one incident band active

For each active $A$ and each nonzero $j$ that occurs at $A$, take one ordered pair $X,Y$ attaining $j$. Every tile of $F_{A,j}$ activated by **this $X$** lies in $\mathcal I$. Indeed an inactive other band would have state zero, making the states separated, inconsistent with activation. With $I_A$ the number of tiles of $\mathcal I$ incident to $A$, the list test for this witness gives
$$
                      |F_{A,j}|\le32L/p+2I_A/p .                  \tag{10}
$$
We do not test a random list after removing the tiles with two active bands. The full deterministic list is tested and (9) handles the possible losses.

Every separated tile with just one active band occurs on such a list: use its separating pair and note that two zero vertices cannot separate. There are at most $4K$ nonzero states per band and $\sum_A I_A=2|\mathcal I|$. Summing (10) and adding (9) shows that the number of separated tiles is
$$
                      \ll K L n/p+K|\mathcal I|/p
                      \ll K^2 L n/p^2 .                            \tag{11}
$$
No tile with two inactive bands separates.

### Final charge

Within one tile each slot coordinate ranges over at most $2D+1$ consecutive integers: compare the counts across witnesses at a fixed gap using diameter $D$, then across sites of its block using at most $D$ steps. By cross-site slot injectivity the whole tile costs at most $(2D+1)^2$ pivots, irrespective of how many different comparisons work there. Equations (8) and (11) therefore give the bound $O(K^4 L^2 p_x/p^2)$ for this type.

Exchanging the orders replaces the common permutation by its inverse, transposes the tile graphs and swaps the slots. The interval tests are symmetric. The same counting proof with the two rank transfers reversed uses the very same sampling tests and independent representatives, so one may replace $p_x$ by $\min(p_x,p_y)$ separately at each nonexceptional type. With (5), the small-diameter charge and the exceptional bound this proves (3).

See [sources and finite stress tests](sources.md).
