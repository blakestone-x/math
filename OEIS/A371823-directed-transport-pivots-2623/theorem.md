# Directed transport and signed rank contraction for permutation pivots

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

### Two tests and a directed graph

A test on a tile $Q$ is a pair $\tau=(\sigma,F)$, where $\sigma\in\{+1,-1\}$ and $F\subseteq Q$ has at most $b$ sites. The test allows a state pair $(\alpha,\beta)$ if $F$ admits an injective map $u\mapsto v(u)$ into the host preserving both orders and satisfying
$$
 \begin{split}
    |x(v(u))-x(u)-\sigma d\alpha|&\le d,\\
    |y(v(u))-y(u)-\sigma d\beta|&\le d
                 \qquad (u\in F).
 \end{split}                                                        \tag{2}
$$
Targets need not lie in $Q$. The empty test always allows the pair.

Choose **any two tests** $\tau_\to,\tau_\gets$ independently, allowing equality. Form the directed bipartite graph with vertices $\alpha_x,\beta_y$ in two copies of $\mathcal S$, with arcs
$$
    \alpha_x\to\beta_y\quad\text{if and only if }\tau_\to
                                  \text{ allows }(\alpha,\beta),
 \qquad
    \beta_y\to\alpha_x\quad\text{if and only if }\tau_\gets
                                  \text{ allows }(\alpha,\beta).
$$
Both arcs use the same coordinate order in (2); the **test sign**, not the arrow direction, decides whether to reverse the displacement. The two zeros lie in one strongly connected component by the identity map.

Call the tile **separated** at the type if for some ordered pair of witnesses $X,Y$ and some choice of these two tests, the two assigned band states in (1) lie in **different strongly connected components**. That is, there is a direction in which no directed path between them exists. Count **all pivots** of the type based at sites of a separated tile. The witnesses need not involve the pivots. They and the tests can vary between tiles.

**Theorem.** Including the small diameters above, the total count is at most
$$
                    C K^4 4^b L^2 P_* + m^{-100}U,                 \tag{3}
$$
for an absolute constant $C$. In particular this is simultaneous over all the subsets in all the tests. There is no condition on local density, breadth, occupancy of slots or overlaps of ambiguous intervals.

### Comparison and residual

This is a directed extension of [2617](sources.md), whose tile criterion uses an undirected graph. To include that criterion at parameters $K,b_0$, take $b=b_0(4K+1)^2$. For each missing cross-part edge of that graph take a single offending subset of size at most $b_0$. Let $F$ be their union. In both directions use the same test $(+1,F)$. Every allowed pair for this test was an edge before: restrict its map to any designated subset. Thus a separation in that earlier graph is still a separation. It is important here to be able to take both signs positive. Adding reversed arcs to a forward graph need not preserve disconnection.

In the other direction, for a remaining large-diameter tile **every** comparison and every two-test graph give reachability both ways between the assigned states. This does not imply direct arcs. Each direction admits a simple alternating path of at most $8K+1$ edges, but even a three-edge path need not give a direct translation. Nor would a direct translation necessarily give a second realization of an enlarged pattern: the targets need not be selected in the comparison witness. This result does not control all same-component cases.

### Actual rows

Use maximizing paths from a fixed nonempty seed by inserting successive maxima to maximize the number of distinct types, allowing arbitrary cyclic shifts throughout or forbidding them throughout, with arbitrary maximizing ties. On the set $H$ of actual chosen linear rows from [2573, §1 (3)](sources.md),
$$
   \sum_{m\notin H}\frac1{mL\ln L}<\infty,\qquad
            W_x/U=o(1/(L\ln L))\quad(m\in H).
$$
The union of all counted regimes with positive integer parameters
$$
                  K\le (\ln L)^{1/6},\qquad
                  b\le \tfrac16\log_4(\ln L)                       \tag{4}
$$
has $o(UL)$ pivots there. Indeed the sum of $K^4 4^b$ in this rectangle is $O((\ln L)^{5/6}(\ln L)^{1/6})=O(\ln L)$, the number of choices costs at most the same order on the negligible error, and $P_*\le W_x$. In particular every fixed pair is eventually included. There is no conclusion here about every late row, limiting score density or the full deletion conjecture.

### Proof idea

A topological numbering converts a component failure into a signed linear measurement, telling us **which** of two witnesses must miss a test. These are not independent random masks. We count all possible low-support signed words on a deterministic collection of tiles and charge at least half the support to one mask at a time. A rank contraction shrinks the dimension by sampling whole groups of equations. This avoids paying for the potentially enormous number of overlapping source subsets. The rest of the tiles have a local rank bound, together with a separate test for the case of just one active incident band.

## 2. A grouped contraction lemma

We give the version of a [Karger-style codeword count](sources.md) used here. Take a finite collection of groups of rational rows with $N\ge1$ columns. Write $r(S)$ for the dimension of the span of all rows in groups of $S$. For $\lambda\ge1$ choose a subcollection $\mathcal C$ maximizing
$$
                            |S|-\lambda r(S),
$$
with deterministic tie rules. The following properties hold.

1. Every subcollection $T$ outside $\mathcal C$ has $|T|\le\lambda r(T)$.
2. For a positive integer $M$, consider output words on $\mathcal C$ obtained by evaluating all its rows on a vector in $\mathbb Q^N$, keeping only words with all entries integers of absolute value at most $M$. Count support $s$ by **groups** with at least one nonzero output. Each nonzero word has $s\ge\lambda$. For a specified $s>0$ the number of these words is at most
   $$
       \exp\left(\frac{2s}{\lambda}
                      (1+\ln N+\ln(2M+1))\right).                  \tag{5}
   $$
   There is no factor for the maximum number of rows in a group.

The first assertion follows by comparing to $\mathcal C\cup T$ and using subadditivity of rank. For the second, put $V=\operatorname{span}(\mathcal C)$, where this denotes the span of its rows. For any subspace $W\subseteq V$ of codimension $r$ in $V$, at least $\lambda r$ groups of $\mathcal C$ have some row outside $W$: compare the objective to that of all the groups in $\mathcal C$ lying entirely in $W$. In particular, use the kernel in $V$ of a nonzero word's evaluation functional to get $s\ge\lambda$. When $V=0$ there are no nonzero words.

Start with $W=0$. While $r>2s/\lambda$, choose uniformly one of the groups of $\mathcal C$ not entirely in $W$ and adjoin its entire span to $W$. Codimension strictly decreases, not necessarily by one. For a fixed word of support $s$, say it survives if no chosen group is in its support. Conditional on its survival so far and the current subspace, its probability of dying on the next step is at most $s/(\lambda r)<1/2$. Its probability of surviving the procedure is therefore at least
$$
  \prod_{2s/\lambda<r\le \dim V}
       \left(1-\frac{s}{\lambda r}\right)
     \ge\exp\left(-\frac{2s}{\lambda}(1+\ln N)\right).
$$
The product is over integer codimensions. For the first bound use induction on the current codimension: skipped factors are at most one. The second uses $\ln(1-z)\ge-2z$ on $[0,1/2]$ and the harmonic sum bound.

At termination every surviving word vanishes on $W$ and is determined by values on rows giving a basis modulo $W$. These are at most $2s/\lambda$ entries drawn from the stated alphabet, so at most $(2M+1)^{2s/\lambda}$ words survive in any outcome. Comparing with the expected number of survivors proves (5).

## 3. Deterministic tests for masks

A fair mask has independent bits with probability $1/2$. First require that in every interval of $\ell$ sites in either order, the selected count differs from $\ell/2$ by at most $\sqrt{L\ell}$. For $\ell>0$ the centered exponential moment $\cosh(t/2)^\ell\le e^{\ell t^2/8}$ at $t=\pm4\sqrt{L/\ell}$ gives failure probability at most $2e^{-2L}$ per interval.

Fix an integer $D$ above the small-diameter thresholds and at most $m$. Impose the following tests for every such $D$, constructing them from the host and parameters alone, before choosing any type or witness. Set
$$
                 p=2^{-b},\quad\lambda=8L/p,\quad M=8K+1 .
$$

### Signed rows

Use coordinates $(A,j)$ for each band $A$ and each nonzero state $j\in\mathcal S$, so $N\le8Km\le8m^2$. Indeed eligibility implies $K\le m$. A state assignment gives a vector with a 1 precisely at its assigned nonzero states, the zero state giving a zero block.

For each tile $Q$ make one group of rows indexed by all ordered pairs of tests of §1. For a row, order the strongly connected components of its graph topologically, in a fixed deterministic way, numbering from zero. Write $\pi$ for the number of a vertex's component. This ordering exists because a cycle between distinct components would make them mutually reachable; in the resulting finite acyclic graph one may repeatedly remove a source, breaking ties deterministically. Along an arc the number is nondecreasing, and different components have different numbers.

On the incident position band use coefficients $\pi(j_x)-\pi(0_x)$ and on the value band use $\pi(0_y)-\pi(j_y)$. Other coefficients are zero. The output on an assignment with incident states $\alpha,\beta$ equals
$$
                   h=\pi(\alpha_x)-\pi(\beta_y),\qquad |h|\le M,   \tag{6}
$$
since $\pi(0_x)=\pi(0_y)$. In particular the output is nonzero exactly for different components in this graph.

If $h>0$ the forward arc is absent and if $h<0$ the backward arc is absent. A nonzero entry therefore specifies a **failed test** by its row and its sign. For the upcoming mask tests tag this entry by that test's subset $F$ and by side 1 if the test sign $\sigma$ is positive or side 2 if it is negative. The output sign and the test sign have different roles. Section 4 will show that for an actual comparison the corresponding side must fail to select all of $F$.

### Dense collection test

Take the maximizing collection $\mathcal C$ in §2, with tiles as groups. For every nonzero **evaluation word** counted in (5) on $\mathcal C$, do the following. Use the sign rule for assigning tags even when the word does not arise from a state assignment. In every supported tile use its first nonzero row in a fixed order, obtaining a tag. Use the more numerous side among the tags, with fixed tie breaking, and require the mask to select **all sites of at least one tagged subset on that side**.

For a fixed word of tile support $s$, the chosen side has at least $s/2$ tags on distinct tiles. Their subsets are disjoint across tiles, each selected in full with probability at least $p$. Thus failure probability for this word is at most
$$
                            (1-p)^{s/2}\le e^{-ps/2}.
$$
The subsets underlying other rows in the same tile may overlap arbitrarily. Since $2M+1\le32m$ and $N\le8m^2$,
$$
              1+\ln N+\ln(2M+1)\le10\ln(2m)\le L/8 .
$$
By (5) the number of words at that $s$ is at most $e^{ps/32}$. All supports satisfy $\lambda\le s\le m$. Summing the failure costs gives at most $m e^{-p\lambda/4}=m e^{-2L}$. The argument is a test of **one** fair mask, not a probabilistic assumption about comparing two witnesses.

### Boundary lists

Let $\mathcal E$ be the tiles outside $\mathcal C$. For every band $A$ and each nonzero state $j$, consider its incident tiles in $\mathcal E$ with at least one nonzero output when $j$ is assigned at $A$ and zero at the other band. For each such tile choose its first nonzero row under this assignment. Using the tag of the row output, form two lists $F_{A,j,1},F_{A,j,2}$ of these tiles, one per side, retaining the designated subset in each listed tile.

In every list of length $t\ge16L/p$, require that the mask select the designated subset in full in at least $pt/2$ tiles. Independence across tiles gives failure probability at most $e^{-pt/8}\le e^{-2L}$ per list. In fact for the count $Z$ of full selections, $\mathbb E 2^{-Z}\le(1-p/2)^t$; apply Markov and $\ln 2<3/4$. There are at most $2N$ lists.

### Exceptions and slots

Call a mask good if all the specified tests pass. By summing over intervals, at most $m$ choices of $D$ and their respective tests, the failure fraction is at most
$$
       [2m(m+1)+m^2+16m^3]e^{-2L}\le20(m+1)^3 2^{-2L}.
$$
A type is exceptional if **any** witness fails. Choosing one failing mask per exceptional type bounds their number by this fraction times $U$.

The two through-counts at a pivot site are its slots. They determine the enlarged type from its base type by insertion after the position count with value rank one above the value count. The unique enlarged mask and inserted index recover the site and the original mask. Thus for any one type the slots are injective **across all pivot sites**, giving at most $(m+1)^2$ pivots. The exceptional contribution is at most $20(m+1)^5 2^{-2L}U\le m^{-100}U$.

## 4. Rank costs and transport for good types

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
                              n\ll K^2 L p_x/D^2.                 \tag{7}
$$
At the starting gap of an active band the two counts of its witnessing pair differ by at least $d/4$ by (1). Throughout the band, including both boundary gaps, their signed difference changes from this initial value by at most
$$
                  2\sqrt{LqD}\le d/128
$$
by the interval test, since $qD\le d^2/(2^{16}L)$. The diameter stays greater than $d/8>16L$. Thus no active band can end at the final gap, whose count is fixed, and each active band has the full $qD$ sites. Charge their through-gaps, disjoint within each order. Since $qD\ge D^2/(2^{17}K^2L)$, the second transfer proves (7). This argument counts the **union** of active bands, not a separate sum for every pair of witnesses.

### Applying the signed rows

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

For the opposite matching, take a source site in $Y$ and its mate in $X$. The same argument gives
$$
             |\delta_{\rm reverse}+d s_A(X,Y)|<d
$$
using the band of this new source. Indeed $-d s_A(X,Y)$ is within $d/2$ of the reversed doubled count difference, regardless of how a half-integer would round under (1) with interchanged witnesses. No oddness of the rounding convention is assumed.

It follows that if $X$ selects all of $F$, test $(+1,F)$ must allow the state pair in its tile by taking the mates in $Y$. If $Y$ selects all of $F$, test $(-1,F)$ must allow it by taking the mates in $X$. Accordingly, every nonzero entry in (6) specifies a subset that is **not** fully selected by the tagged witness: $X$ for side 1 or $Y$ for side 2.

The state assignment from this comparison gives a bounded integer word on $\mathcal C$. Were it nonzero, the more numerous tagged side in the dense collection test would fail that test, contradicting goodness of the corresponding witness. This holds for every ordered comparison. Hence all separated tiles are in the same deterministic $\mathcal E$.

### Both bands active

Let $\mathcal I$ be the tiles of $\mathcal E$ with both bands active, whether separated or not. All their rows are supported on at most $4Kn$ coordinates. Therefore §2 gives
$$
                    |\mathcal I|\le4K\lambda n\ll K L n/p .        \tag{8}
$$

### Just one active band

For each active $A$ and each nonzero $j$ occurring there, fix an ordered comparison attaining $j$ at $A$. On the boundary list $F_{A,j,1}$ use its first witness, and on $F_{A,j,2}$ use its second. Whenever that witness selects all the designated sites in a listed tile, the tile must belong to $\mathcal I$. Otherwise the opposite band has state zero and the designated failed test gives a contradiction. With $I_A$ the number of tiles of $\mathcal I$ incident to $A$, the tests on the **full deterministic lists** imply
$$
                      |F_{A,j,l}|\le16L/p+2I_A/p,\quad l=1,2 .
$$
The lists are not formed after deleting tiles according to an unknown active set.

Every separated tile with just one active band appears in one of these lists for a realized state: use a separating comparison. Tiles with both bands inactive never separate. Summing over at most $4K$ nonzero states per band and both sides, with $\sum_A I_A=2|\mathcal I|$, gives the following bound on the number of separated tiles including (8):
$$
          \ll K L n/p + K|\mathcal I|/p \ll K^2 L n/p^2 .          \tag{9}
$$

### Final charge

Within any tile each slot coordinate lies in an interval containing at most $2D+1$ integers. Indeed passing between witnesses at one gap costs diameter at most $D$ and moving between sites of the block takes at most $D$ steps. Cross-site slot injectivity bounds the whole tile by $(2D+1)^2$ pivots. Equations (7) and (9) now give the cost $O(K^4 L^2 p_x/p^2)$ per nonexceptional type.

The same bound with $p_y$ follows by reversing the two rank transfers in this argument, since matching respects both orders and all other tests and the charged tiles stay fixed. Thus use the smaller cost per type. Since $p^{-2}=4^b$, adding the small-diameter and exceptional contributions proves (3).

See [sources and finite diagnostics](sources.md).
