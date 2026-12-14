# A cubic slot estimate for the pivot boundary of permutation patterns

## 1. The result

Take a permutation on $m\ge2$ sites. Its position and value orders $x,y$ are numbered from one. A mask selects a subset of the sites. Its type is the standardized subsequence read in position order. Include the empty type. A type's witnesses are all the masks realizing it.

A **pivot** at $z$ is a witness $X$ of a repeated type $a$ with $z\notin X$ and $X\cup\{z\}$ unique among **all** masks. Let $N_z(a)$ be the number of such witnesses. For either order $o$ let $B^o_g(X)$ count sites selected in the first $g$ sites of that order. Use all integer gaps $0\le g\le m$. For the types present, put
$$
\begin{aligned}
 R^o_g(a)&=\{B^o_g(X):X\text{ has type }a\},\\
 p_o(a)&=\sum_g(|R^o_g(a)|-1),\qquad W_o=\sum_a p_o(a),\\
 D(a)&=\max_{o,g}\big(\max R^o_g(a)-\min R^o_g(a)\big).
\end{aligned}
$$
The diameter $D$ is taken over **both orders and all gaps of a single type**. Diameters zero occur only at unique types, since position through-counts determine every membership bit. Put
$$
          P_*=\sum_a\min(p_x(a),p_y(a)),\qquad
          U=2^m,\qquad L=128\lceil\log_2(2m)\rceil .
$$

**Theorem.** For every such host,
$$
 \sum_{\substack{a,z\\D(a)\le L^2}}N_z(a)
 +\sum_{\substack{a,z\\D(a)>0}}\frac{N_z(a)^3}{D(a)^4}
                \le 2^{40} L^2 P_* +m^{-100}U .                    \tag{1}
$$
The small-diameter terms are intentionally allowed in both sums. No breadth, density, supported-scale or overlap assumption is needed.

**Unweighted regimes.** For any $0<\alpha\le1$, allow every pair $(a,z)$ with
$$
              D(a)\le L^2\qquad\text{or}\qquad N_z(a)\ge\alpha D(a)^2.
$$
The sum of $N_z(a)$ over this union is at most $\alpha^{-2}$ times the right side of (1). Indeed every positive term in the second regime contributes at least $\alpha^2 N_z(a)$ to the cubic sum. There is no intermediate diameter excluded from this occupancy test.

**Actual-row corollary.** Consider maximizing paths from a fixed nonempty seed by insertion of successive maxima, either allowing arbitrary cyclic shifts throughout or disallowing them throughout, with arbitrary maximizing ties. By [2573, §1 (3)](sources.md), there is a set of rows $H$ with
$$
 \sum_{m\notin H}\frac1{mL\ln L}<\infty,\qquad
              W_x/U=o(1/(L\ln L))\quad (m\in H).
$$
Here the ranks refer to the actual chosen linear rows. Since $P_*\le W_x$, the left side of (1) is $o(UL/\ln L)$ on $H$. In particular, taking $\alpha=1/\sqrt{\ln L}$, the **unweighted** number of pivots on the indicated union is $o(UL)$ there. This estimate does not give an $o(U)$ bound, and it leaves pairs with $D>L^2$ and $N_z<D^2/\sqrt{\ln L}$. The corollary is not a premise of (1). Neither a limiting score density nor the all-row deletion conjecture is resolved here.

### Outline

A pivot consumes a distinct pair of ranks, even when compared with pivots of the same type at other sites. If **any** witness selects a site near the pivot center, its mates force a large surrounding population, and incidence counting pays for the cubic term. Otherwise **every** witness omits the whole neighborhood. A one-axis test reduces all possible empty-neighborhood centers at a charged gap to a short list computable from the host and integer parameters. We can afford a simultaneous fair-mask test on the unions of neighborhoods of **all subsets of that list**. This handles overlapping neighborhoods, different charges, and different spreading radii without any multiplicity hypothesis.

## 2. Slots and tests

For a pivot $(X,z)$ its slot pair is
$$
                   (B^x_{x(z)}(X),B^y_{y(z)}(X)).
$$
For a given type $a$ the pair determines the enlarged type: insert after the first count with value rank one above the second count. Its unique mask and the inserted index recover $z$ and $X$. Thus slot pairs are distinct **across all pivot sites of a fixed type**. In particular
$$
         N_z(a)\le(D(a)+1)^2,\qquad \sum_z N_z(a)\le(m+1)^2.       \tag{2}
$$

Use the following deterministic menu. For each candidate integer $1\le D\le m$, let $K_D(u),H_D(u)$ be the squares of radii $8D,16D$ about $u$, respectively, meaning host sites with both coordinate differences at most the given radius. Include $u$ itself. For each dyadic integer $q=1,2,4,\ldots$ up to $m$ let
$$
                       E_{D,q}=\{u:|K_D(u)|<2q\}.
$$
Take the full host and every $E_{D,q}$, intersected with every axis-parallel rectangle on the coordinate grid, including full-width and full-height strips. For a good mask we require both tests below.

1. On each of the resulting sets of size $n$, the selected count differs from $n/2$ by at most $\sqrt{Ln}$. In particular, if $n\ge16L$ at least $n/4$ are selected.
2. For each list $F$ obtained by intersecting $E_{D,q}$ with a rectangle and satisfying $|F|\le16L$, take **every** subset $Z\subseteq F$. If $\bigcup_{z\in Z}K_D(z)$ has at least $128L$ sites, at least one of them is selected.

All lists and all tested unions are defined before examining the type or witnesses. Rectangles with real endpoints give no additional choices: only their integer sites matter.

For a uniform mask with independent fair bits, a single first test fails with probability at most $2e^{-2L}$ by exponential Markov at $\pm4\sqrt{L/n}$ when $n>0$, using $\cosh(s/2)^n\le e^{ns^2/8}$. The empty test cannot fail. There are at most $(1+m^2)(m+1)^4\le(m+1)^6$ choices. The second tests cost at most $(m+1)^6 2^{16L}2^{-128L}$ by the union bound: the exponent uses the **size of the union**, not the sum of the sizes. Thus failure probability is at most $3(m+1)^6 2^{-2L}$.

Call a type exceptional if **any** witness fails either test. Choosing one failing mask for each such type bounds their number by $3(m+1)^6 2^{-2L}U$. For $D\ge1$ we have $N_z^2/D^4\le16$ by (2). Thus the exceptional contribution to (1) is at most $51(m+1)^8 2^{-2L}U\le m^{-100}U$.

## 3. Elementary costs and matching

Fix a nonexceptional repeated type and abbreviate $D=D(a)$, $N_z=N_z(a)$, $K(z)=K_D(z)$, $H(z)=H_D(z)$, $r_o(u)=|R^o_{o(u)}(a)|$. A label at its own through-gap is counted if selected. Match two witnesses by selected position rank. Since their standardized permutations are equal, this also matches selected value ranks. The two ranks of a **selected** label determine one another via the common permutation.

We give the short-range transfer from [2567](sources.md). Write
$$
 b_u=(|R^x_{x(u)-1}|-1)+(|R^x_{x(u)}|-1),\qquad \sum_u b_u=2p_x .
$$
At every value gap consider the last $4L+1$ labels through it, truncating at the beginning. A full list is hit by every witness, since $\ell/2>\sqrt{L\ell}$ at $\ell=4L+1$. Each positive count at the gap is the selected value rank of the last selected label in that list. Labels with $b_u=0$ have fixed membership and, if selected, fixed ranks. Only the latest such selected label could be last among them, and if one is selected the count is positive. Thus these labels and a possible zero count together supply at most one count. Each other label $u$ supplies at most $r_x(u)\le2b_u$ counts. Each label appears on at most $4L+1$ lists, so
$$
                         p_y\le20L p_x.                           \tag{3}
$$

When $r_x(z)\ge2$, (2) and slot injectivity give $N_z\le2(D+1)(r_x(z)-1)$. When only $r_y(z)\ge2$ use $2(r_y(z)-1)$. If both equal one and a pivot exists, every other witness selects $z$ or adding $z$ gives a second realization in the same slots. The position gap preceding $z$ must then be ambiguous by the fixed through-count and the membership difference. Charge the sole possible pivot to that gap. Gaps are distinct within each category. Thus the first category costs at most $2(D+1)p_x$ and the remaining ones at most $(40L+1)p_x$ by (3).

Consequently the small-diameter sum at this type costs at most $3L^2p_x$. Set $A=2^{18}$. For the cubic terms with $N_z\le A L^2D$, use
$$
      N_z^2/D^4\le 4A L^2/D\quad\text{and}\quad N_z^2/D^4\le16
$$
by (2). Using the first bound in the first category and the second elsewhere gives at most
$$
        \big[16A L^2+16(40L+1)\big]p_x\le 2^{23} L^2 p_x.
$$

It remains to handle **large** centers $z$, by which we mean $N_z>A L^2D$. If any exist, $4D^2\ge N_z$ gives $D>A L^2/4>L$. Also $D\le2\sqrt{Lm}$ by the first mask test on prefixes. In either order the displacement $d$ of a matched site satisfies $d/2\le D+\sqrt{Ld}$: the selected count of the target witness between the two through-gaps equals the absolute difference of the witnesses' counts at the source through-gap, by equality of selected ranks. Using $\sqrt{Ld}\le d/4+L$ gives
$$
                         d\le4(D+L)\le8D .                        \tag{4}
$$

Finally, for each host site $u$,
$$
                   \sum_{z:\,u\in H(z)} N_z\le(34D)^2.             \tag{5}
$$
Indeed in either order all counts at these centers lie between the minimum count at the through-gap of $u$ minus $16D$ and the maximum there plus $16D$. This gives at most $33D+1$ choices per order. Now apply cross-site injectivity.

## 4. If some witness meets the neighborhood

Consider a large $z$ for which **some** witness $Y$ selects $w\in K(z)$. Put $N=N_z$. For each of its $N$ pivot witnesses $X$, the mate of $w$ in $X$ lies in $H(z)$ by (4). Fixing that mate $u$ determines both selected ranks there from $Y$.

Whenever $u\in H(z)$ is selected by $X$, its two selected ranks determine the pivot slots up to at most
$$
                  (2\sqrt{16LD}+1)^2\le144LD                      \tag{6}
$$
possibilities. Indeed in each order the slot at $z$ is the selected rank at $u$ plus the signed half-displacement from $u$ to $z$, up to error $\sqrt{16LD}$ by the interval test. This includes either sign. From the mates of the fixed $w$ we obtain
$$
                 |H(z)|\ge N/(144LD)>16L .
$$

All pivot witnesses therefore select at least a quarter of $H(z)$. At a specified $u\in H(z)$ the selected rank pairs range over at most $r_x(u)$ choices, by matching. Distinct pivots have distinct slots. Summing incidence counts using (6) gives
$$
               N |H(z)|/4\le144LD\sum_{u\in H(z)}r_x(u).
$$
Since $N/(576LD)>2$, subtracting the baseline one at each label retains at least half the resulting lower bound. Hence
$$
  \sum_{u\in H(z)}(r_x(u)-1)
      \ge \frac{N|H(z)|}{1152LD}
      \ge \frac{N^2}{1152\cdot144 L^2D^2}.
$$
Multiply by $1152\cdot144 L^2N/D^2$ and sum in $z$. By (5) the cost of these cubic terms is at most
$$
                 1152\cdot144\cdot34^2 L^2 p_x<2^{28} L^2 p_x
$$
when $p_x>0$, as holds for repeated types.

## 5. If every witness omits the neighborhood

Take a remaining large $z$. All witnesses omit $K(z)$, so $1\le k_z=|K(z)|<16L$ by the first test. Assign the dyadic $q=q(z)$ with $q\le k_z<2q$. Put $N=N_z$ and use the real radius
$$
             T_z=\frac{N^2}{(512qD)^2 L}.
$$
Since $N>A L^2D$, $q\le16L$, $N\le4D^2$ and $D\le2\sqrt{Lm}$, we have
$$
                1024L<T_z\le D^2/(128^2 L)\le m.                 \tag{7}
$$
There is no requirement that $T_z$ exceed $D$.

We claim
$$
\begin{aligned}
  &\#\{u\in E_{D,q}:|x(u)-x(z)|\le T_z\}<16L,\\
  &|R_i^x|-1\ge q\qquad (0\le i\le m,\ |i-x(z)|\le T_z).          \tag{8}
\end{aligned}
$$
Fix any baseline witness. If $u$ in the displayed strip and in $E_{D,q}$ is selected by a pivot witness at $z$, its mate in the baseline lies in $K(u)$ by (4), with fewer than $2q$ possibilities. Each fixes the selected horizontal rank at $u$. By the horizontal interval test the slot at $z$ then has at most $2\sqrt{LT_z}+1\le3\sqrt{LT_z}$ choices horizontally and at most $D+1\le2D$ vertically. Hence at most
$$
                     12qD\sqrt{LT_z}=12N/512<N/8
$$
pivot witnesses at $z$ select $u$. If the tested set had at least $16L$ sites, each pivot witness would select at least a quarter of them, a contradiction by summing incidences. This proves the first line. At any gap $i$ as in the second line each fixed count there allows at most $6D\sqrt{LT_z}$ slot pairs, by the same increment estimate without any selection requirement. Thus $|R_i^x|\ge N/(6D\sqrt{LT_z})=512q/6\ge2q$.

### A short deterministic list

Charge a center to the integer gaps $i\in[0,m]$ with $|i-x(z)|\le T_z/4$. Fix a gap and a dyadic $q$, and let $Z$ be the centers in this section assigned $q$ and charging $i$. If nonempty take $z_*\in Z$ of largest radius. Every $z\in Z$ belongs to the list
$$
             F=\{u\in E_{D,q}:|x(u)-x(z_*)|\le T_{z_*}\}.
$$
Indeed $k_z<2q$ and the center distances are at most $T_{z_*}/2$. By (8), $|F|<16L$. The list is among the deterministic tests of §2 regardless of how $z_*$ and the radius were chosen: every integer rectangle intersection was included.

All witnesses omit $\bigcup_{z\in Z}K(z)$. By the second mask test this union has fewer than $128L$ sites. We do not assume its constituent boxes disjoint. Instead apply (5) at each site of the union, using $K(z)\subseteq H(z)$, to get
$$
             q\sum_{z\in Z}N_z
         \le \sum_{z\in Z}k_z N_z\le 128L(34D)^2 .                 \tag{9}
$$

### Cubic charge

By (7) each center charges at least $T_z/4$ gaps even after clipping to $[0,m]$ (one full side fits and the center itself is included). Spread $N_z^3/D^4$ uniformly over those gaps. Its charge to any one is at most
$$
            4N_z^3/(D^4T_z)=4\cdot512^2 L q^2 N_z/D^2.
$$
At fixed $i,q$, (9) bounds the sum by $2^{38}L^2 q$. This sum vanishes unless $q\le |R_i^x|-1$ by (8). Since the dyadic integers up to a nonnegative number sum to at most twice that number, the cost of this section is at most $2^{39}L^2 p_x$.

Combining §§3–5 costs at most $2^{40}L^2 p_x$ per nonexceptional type. Repeat with the orders exchanged: the common permutation becomes its inverse, the pivot conditions and slots are transposed, and both tests were imposed in both directions. This gives the minimum of the two costs separately at each type. Adding the exceptional contribution proves (1).

See [sources and finite diagnostics](sources.md).
