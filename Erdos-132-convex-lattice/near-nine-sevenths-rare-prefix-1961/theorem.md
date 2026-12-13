# A growing rare prefix and its multiplicity spectrum at the 9/7 optimum

Let $n$ distinct planar points have distinct positive distances $d_1>d_2>\dots$, with unordered multiplicities $m_j$. Normalize $d_2=1$. Write $D=d_1$, $m=\min_jd_j$, and let $N,M$ be the multiplicities of one and $m$, respectively. Set
$$
             \Delta=\sqrt n+\big(9n/7-\min(N,M)\big)_+.
$$
Assume $n\to\infty$ and $\Delta=o(n)$. There is **no** additional gap assumption.

**Theorem.** For absolute $c,C>0$ all ranks through $\lfloor cn/\Delta\rfloor$ exist eventually, and for every $3\le j\le cn/\Delta$ simultaneously,
$$
       \operatorname{dist}(m_j/n,\mathcal L_j)
                    \le C j\Delta/n,\qquad m_j\le 13n/14,             \tag{1}
$$
where
$$
   \mathcal L_3=\{0,3/14\},\qquad
   \mathcal L_4=\{0,3/14,3/7\},\qquad
   \mathcal L_j=\{0,3/14,3/7,6/7\}\quad(j\ge5).
$$
Thus in this prefix only the second rank has multiplicity greater than $n$. In particular the prefix has length at least a constant times $\sqrt n$ if $\Delta=O(\sqrt n)$, with the constant then allowed to depend on the deficit bound.

**Exact limiting spectrum.** Under $\Delta=O(\sqrt n)$ the possible limits of $m_3/n$ and $m_4/n$ are exactly $\mathcal L_3,\mathcal L_4$, respectively. For every prescribed sequence of integer ranks $5\le j(n)=o(\sqrt n)$ the possible limits of $m_{j(n)}/n$ are exactly $\mathcal L_5$. These are individual rank statements, not an assertion of arbitrary joint attainability. The [examples](examples.md) also work for $j=o(n)$ with the weaker construction-side deficit $O(\sqrt n+j)$.

We use the [unrestricted near-optimal structure 1954](../near-nine-sevenths-rare-rank-1954/theorem.md). The regular-target argument adapts the middle-neighbor comparison used in [1940 §2](https://github.com/blakestone-x/math/blob/0c9d1c361adf54a408530148255f2c9a74144479/Erdos-132-convex-lattice/linear-defect-rare-prefix-1940/theorem.md), with a change for active targets having only **one** diameter mate. No result about the different relative-gap regime of 1940 is needed as an input.

## 1. Long consecutive runs

By [1954, locking](../near-nine-sevenths-rare-rank-1954/locking.md), the diameter endpoints $A_i$ in clockwise order and the other unit endpoints $B$ each have size $a+O(\Delta)$, where $a$ is the number of diameter endpoints and $a=3n/7+O(\Delta)$. Put $H=A\cup B$, where $A=\{A_i\}$. We have
$$
    p=D^2-1=4m^2-m^4,\quad m=O(1/n),\quad
    \theta=\arctan\sqrt p\sim 2m,\quad R=D/2,\quad r=(1-m^2)/2.
$$
All but $O(\Delta)$ cyclic gaps are locked in opposite pairs. At a locked gap $i$ the sites $A_i,A_{i+1}$ have unique mates $A_{i^*},A_{i^*+1}$ across a rectangle. The double $X_i\in B$ has unit neighbors exactly those two mates and length-$m$ edges to $A_i,A_{i+1}$. The locked-gap map $i\mapsto X_i$ is injective. Along a run of locked gaps the active points lie on a circle of radius $R$ and advance in steps $2\theta$. Their mates are antipodal in the same order. The double rays bisect successive active rays, and the doubles are at radius $r$.

Fix $3\le j\le cn/\Delta$, for an absolute $c$ chosen small below. Call an index deep if every gap from $i-j-3$ to $i+j+3$ is locked. Write $I$ for the set of deep indices at this $j$. There are $O(j\Delta)$ indices outside $I$, with an absolute constant. Taking $c$ small ensures $|I|\ge n/4$ for large $n$. We call $A_i,X_i$ for $i\in I$ the deep sites. The local arcs at each such index, including the paired opposite arcs, extend through this range. No wrapping or repetition occurs since $j\le c\sqrt n$, $a\asymp n$ and $j\theta=o(1)$.

In particular the $j$ distinct decreasing active distances $2R\cos(h\theta)$, $0\le h<j$, are realized. Thus $d=d_j$ exists, $d\to1$ uniformly and
$$
      D^2-d^2\le D^2\sin^2((j-1)\theta)
                        =O(j^2m^2)\le m/100                          \tag{2}
$$
by taking $c$ small, since $j^2m=O(c^2)$. Every endpoint of a $d$-pair belongs to the near-support set $T$ of [1954, packing](../near-nine-sevenths-rare-rank-1954/packing.md), and $|T\setminus H|=O(\Delta)$ by that result.

## 2. The three local lists

The active, double and mixed lengths are
$$
    A_h=2R\cos(h\theta),\qquad
    B_h=2r\cos(h\theta),\qquad
    T_h^2=R^2+r^2+2Rr\cos((2h+1)\theta),\qquad 0\le h<j .               \tag{3}
$$
Here $A_h$ as a length uses subscript $h$; indexed sites $A_i$ are distinguished by context. At each deep pin all listed targets for its type exist on the local arcs. The active and double lists each have one target at $h=0$, two at $h\ge1$. An active pin has two mixed targets at each $h$.

Every deep-deep pair at length $d$ occurs on these lists. To see this, replace each double endpoint $X_i$ by one of $A_i,A_{i+1}$ without decreasing the distance. Indeed the mean change in squared distance to a site $Z$ under the two possible replacements equals $m^2(1+e_i\cdot(X_i-Z))$, where $e_i$ is the outward direction at $X_i$, by [1954 (3)](../near-nine-sevenths-rare-rank-1954/theorem.md). This is nonnegative even at distance one, and every double is within one of every site. Apply the replacement successively when needed. The resulting active length is at least $A_{j-1}$. From the first active endpoint, the other is within $j-1$ index steps of its mate: [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) gives strict active distance order after the unique mate along each side, and the local arcs already realize $A_{j-1}$ at both ends of this range. If the first endpoint was also replaced, it moved at most one step along its locked run. Thus both active endpoints and any of the adjacent doubles from which they arose lie on this same pair of local arcs, by the three spare steps in the definition of $I$. Any index $h\ge j$ thus appearing locally is impossible: the corresponding active length would be less than $A_{j-1}$, and the double and mixed lengths with that index are still smaller than $A_h$ since $r<R$ and $j\theta=o(1)$.

To order the lists set $S_h=\sin(h\theta)/\sin\theta$. Their squared deficits relative to one divided by $p$ are, respectively,
$$
       u_h=S_h^2-1,\qquad
       v_h=u_h+\frac{D^2-4r^2}{p}\cos^2(h\theta),\qquad
       w_h=2r\cos\theta\, S_h S_{h+1}.                                \tag{4}
$$
These follow from $A_1=T_0=1$ and $p=\tan^2\theta$. Uniformly in the range,
$$
 \begin{aligned}
    S_h&=h(1+o(1)),\qquad S_{h+1}-S_h=1+o(1),\\
    v_h-u_h&=3/2+o(1),\qquad
    (2r\cos\theta-1)S_h S_{h+1}=O((j\theta)^2)=o(1).
 \end{aligned}
$$
For the second estimate on the first line use the sine difference formula; on the next line use $D^2-4r^2=6m^2-2m^4$. Hence $w_h-u_h=1+h(1+o(1))+o(1)$ and $u_{h+1}-w_h=(h+1)(1+o(1))-1+o(1)$. For every $h\ge1$ this gives
$$
                   u_h<v_h<w_h<u_{h+1}
$$
where the entries are present. Since $u_0=-1,\ u_1=w_0=0,\ v_0=1/2+o(1)$, the strict order below one begins
$$
                      B_0,\ B_1,\ T_1,\ A_2,\ B_2,\ T_2,\ \ldots      \tag{5}
$$
in decreasing length. All these comparisons hold for the formulas themselves whenever $j\theta=o(1)$. No further coincidences below one are possible among these lists.

## 3. Uniform pin bounds and exceptions

Call sites $A_i,X_i$ basic if all gaps $i-4,\ldots,i+4$ are locked. All deep sites are basic. At a pin $Z$ there are at most two basic double targets and at most four basic active targets of length $d$.

For the double case suppose there are three, and for the active case suppose there are five. Their directions from $Z$ all lie in an angular interval shorter than $\pi/2$: any two enclose an acute angle since $D/d<\sqrt2$, and unwrapping about one yields spread below $\pi$ so the extremes are themselves acute. Choose the middle target $Y$.

For a double let $P,Q$ be its two unit contacts, separated by $\sqrt p$. For a basic active $Y$ let $P,Q$ instead be its two active unit neighbors, the two sites adjacent to its unique mate. Their separation is at least $m$. In either case $Z$ differs from $P,Q$ since $d<1$. For **each** support $P$ there is a target on each side of $Y$ whose distance from $P$ is at most one. Indeed all double targets have this property; in the active case there are two targets on either side and $P$ has a unique diameter mate, so at most one target in all can violate it. The same holds for $Q$, with possibly different choices.

As $|Y-P|=1$, the direction of $Y-Z$ is nearest to that of $Z-P$ among the chosen three directions, including ties. With the angles written as $-a,0,b$ relative to the middle target, the two cosine comparisons put the direction of $Z-P$ in $[-a/2,b/2]$ modulo $2\pi$. This gives an angle less than $\pi/4$, whence
$$
              1=|Y-P|^2\ge d^2+\sqrt2\,d|P-Z| .
$$
Applying this also to $Q$ yields $|P-Q|\le\sqrt2(1-d^2)/d<m$ by (2), a contradiction. This proves both pin bounds.

Let $F$ consist of the sites in $T$ that are not basic, so $|F|=O(\Delta)$. At each pin in $F$ the [1912 theorem](../sharp-pinned-rank-degree-1912/theorem.md) gives at most $3(j-1)+1$ targets with a longer incident distance. Every other target at $d$ is in $T\setminus H\subset F$, so a pair with just one endpoint having a longer distance can be counted at the lower endpoint if necessary. Pairs with neither endpoint having any longer distance are diameter pairs of their endpoint set, hence number at most $|F|$. Thus $O(j\Delta)$ pairs meet $F$. Among the remaining pairs not entirely deep, at least one pin is basic but not deep, with only $O(j\Delta)$ choices. The other endpoint is basic and hence has at most six choices per such pin. This proves an $O(j\Delta)$ bound for all exceptional pairs.

## 4. Multiplicity and limits

If $d$ is absent from the three lists, all its pairs are exceptional. Otherwise (5) specifies a unique type. For $B_0$ there is one antipode per deep double pin, giving at least $|I|/2$ actual pairs and at most $|I|/2$ pairs with both ends deep. A level $B_h$ with $h\ge1$ or $A_h$ with $h\ge2$ has two targets per corresponding deep pin, giving at least $|I|$ actual pairs and at most $|I|$ deep-deep pairs. A mixed level has two targets per deep active pin, giving instead $2|I|$ for both bounds, counting at the active end only. These lower bounds allow targets that themselves lack a deep neighborhood.

Since $|I|=3n/7+O(j\Delta)$, these estimates prove (1)'s approximation. At rank three only $B_0$ can occur from the subunit lists, while at rank four no mixed subunit level is possible because $B_0$ and $B_1$ have both already been realized above $T_1$. Additional distances not in the lists may delay a listed level but cannot move it earlier. Reduce $c$ once more to ensure $Cc\le1/14$. This gives the claimed rarity since $6/7+1/14=13/14$, and the diameter is rare by the planar diameter bound while $N>n$ eventually. The upper inclusion for the limiting spectrum follows when $j\Delta=o(n)$; the [separate examples](examples.md) prove sharpness.

The result concerns the restricted near-equality configurations, not arbitrary sets in [Erdős–Pach #132](https://www.erdosproblems.com/132) or a claim about the optimal prefix length. Run **python3 -IB verify.py** and compare **replay.txt** for finite diagnostics. No priority is asserted.
