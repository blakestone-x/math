# Recovering total prefix-rank excess from the insertion score profile

## 1. Statements

In a permutation $P$ of length $m\ge2$, a mask is a subset of the sites. Its type is the standardized subsequence read in position order. Include the empty type. Write $U=2^m$, let $D(P)$ count distinct types and let $d(P)=D(P)/U$. At gap $g$ after $g$ positions, write $B_g(X)$ for the number of sites selected through that gap by mask $X$. For each type $a$ present, let
$$
 R_g(a)=\{B_g(X):X\text{ has type }a\},\qquad
 \Psi_g=U^{-1}\sum_a(|R_g(a)|-1),\qquad
 W_x=U\sum_{g=0}^m\Psi_g.
$$
Thus the cost is paid for every additional attainable rank, not just once for a gap with ambiguous rank. Denote by $b$ the minimum, over distinct sites, of the sum of absolute position difference and absolute value difference. Throughout let
$$
 L=128\lceil\log_2(2m)\rceil,\qquad B=2L.
$$

Let $P^+_g$ insert a new maximum at $g$ **without** rotation. Put
$$
 \Delta_g=2(d(P^+_g)-d(P)),\qquad
 T(P)=\sum_{g=0}^m(\Delta_g)_+.
$$
The input $\epsilon$ may be any nonnegative upper bound on all the $\Delta_g$.

**Finite comparison.** For all sufficiently large $m$, if $b\ge 2^{55}\ln B$, then
$$
 0\le W_x/U-T(P)
 \ll m^{3/4}B^4\epsilon + B^6\exp(-b/32)+m^{-100}.                \tag{1}
$$
The implied constant and starting threshold are absolute. This is uniform in the host. In particular one can take $\epsilon=\max_g(\Delta_g)_+$.

**Greedy consequences.** Start with any fixed nonempty seed. At each step insert a new maximum to maximize $D$, allowing arbitrary cyclic shifts throughout or forbidding them throughout, with any maximizing ties. For the actual chosen linear rows $p_m$, write $d_m=d(p_m)$, $\epsilon_m=2(d_{m+1}-d_m)_+$, and use $b_m,U_m,L_m,B_m$ for the parameters above. Then $\epsilon_m$ is admissible for (1), whether or not the chosen row was obtained by an unrotated insertion. Write $W_m=W_x(p_m)$.

1. On **any** subsequence on which $b_m\ge 2^{55}\ln B_m$ and $mL_m^2\epsilon_m\to0$,
   $W_m/U_m=o(1/L_m^2)$.
2. On the set
   $$
       G=\{m:\epsilon_m\le m^{-7/8},\ b_m\ge(\ln B_m)^2\},
   $$
   ignoring the finite initial segment before the parameters are defined, one has
   $$
    \sum_{m\notin G}\frac1{mL_m}<\infty,\qquad
    \sum_{m\in G}\frac{W_m}{mU_m}<\infty.                         \tag{2}
   $$
   This $G$ has natural density one. On $G$, $W_m/U_m=T(p_m)+o(L_m^{-A})$ for every fixed $A>0$. Thus $T(p_m)=o(1/L_m^2)$ is equivalent to the first conclusion's rank rate there.
3. There is a set $H\subseteq G$ such that
   $$
    \sum_{m\notin H}\frac1{mL_m\ln L_m}<\infty,\qquad
    W_m/U_m=o\!\left(\frac1{L_m\ln L_m}\right)\quad(m\in H).       \tag{3}
   $$
   In particular $H$ is infinite. The weaker convergence $W_m/U_m\to0$ holds on a possibly different set of natural density one.

The two rank rates are different. In (3), $L_m^2 W_m/U_m=o(L_m/\ln L_m)$; thus a bound of order $L_m^2 W_m$ still gives $o(U_m L_m)$ after multiplication by $\ln L_m$. We do not deduce the stronger $o(1/L_m^2)$ rate unconditionally or claim that (3) holds on **all** late rows. These results do not decide the all-row deletion question.

### Method and dependencies

We adapt the scattered-gap rank estimates of [2361](sources.md), the rotation-seam count of [2410](sources.md), the guard argument of [2380](sources.md) and the sampled decoder of [2515](sources.md). For the finite comparison we give all estimates below. The important distinction is between the few exceptional gaps, the somewhat larger band where maximum conflicts are possible, and the rest of the score profile. In the exceptional region one only needs to encode omissions inside a known small set, with no choice of a root among all $m$ sites. For the actual-row deductions we use the summability and quantitative breadth-frequency results specified in §6 and [sources.md](sources.md).

## 2. Exact score and a common regular family

For type $a$, let $S_a$ be the set of ranks $r$ for which inserting a maximum into $a$ after $r$ entries yields a type already present in $P$. Write $n_a=|S_a|$, $e_g(a)=|R_g(a)\setminus S_a|$. Erasing the maximum recovers both the base type and slot of every new extension. Consequently
$$
 \Delta_g=U^{-1}\sum_a(e_g(a)-1)
         =\Psi_g-\Omega_g,\qquad
 \Omega_g=U^{-1}\sum_a |R_g(a)\cap S_a|.                           \tag{4}
$$
This proves the lower inequality in (1). For the upper one, use
$$
           0\le \Psi_g-(\Delta_g)_+\le\min(\Psi_g,\Omega_g).
$$
Both end gaps have $\Psi_g=0$.

Call the gaps immediately before the top $B$ labels centers. We work for sufficiently large $m$, so $B<m$. Let $t_0=2^{80} B^3$. Take a single regular family of types, requiring:

* Every occurrence of any old maximum extension of the type selects a top-$B$ label.
* In every witness of the type, every interval of $\ell\ge1$ consecutive positions has selected count within $\sqrt{B\ell}$ of $\ell/2$.
* For every integer $t\ge t_0$ with $M=4096t\le m$, every witness visits any set of at most $2t$ ranks at most $3M/16$ times in any interval of $M$ consecutive gaps. A visit counts a gap whose prefix count is in the set.

At most $qU$ types are irregular, where $q=m^{-200}$. Indeed a mask missing all top labels costs $2^{-B}$ in fair-mask probability and gives at most one base type by erasing its maximum. Under independent fair bits, the probability of violating the second condition on one interval is at most $2e^{-2B}$ by the centered exponential moment $\cosh(\lambda/2)^\ell\le e^{\ell\lambda^2/8}$ at $\lambda=\pm4\sqrt{B/\ell}$. Sum over the intervals. For the last condition partition the $M$ gaps into $64t$ blocks of 64. A block is flat if its 63 internal bits vanish, with independent probability $2^{-63}$. The probability of more than $8t$ flat blocks is at most $2^{64t-63\cdot8t}=2^{-440t}$. A single rank visits at most two nonflat blocks, by monotonicity. Thus except for this event at most $8t+4t$ blocks can meet the specified ranks, as required. Sum over at most $m(m+1)$ choices of $t$ and interval. Every type failing the second or third test has at least one offending mask; counting all offending masks bounds the number of such types even if most witnesses in a failing type are good. These costs together are at most $q$ for large $m$.

For a regular type,
$$
                   |R_g(a)|\le 2\sqrt{Bm}+1.                     \tag{5}
$$
Also any conflict $r\in R_h(a)\cap S_a$ has witnesses $X,Y$ of type $a$ with $B_h(X)=r=B_i(Y)$ at a center $i$: erase the maximum from an old occurrence of the extension. In particular $|h-i|\le4\sqrt{Bm}$ by the second test. Thus on gaps farther than $4\sqrt{Bm}$ from all centers, $\Omega_g\le(m+1)q$. The remaining band has $O(\sqrt m B^{3/2})$ gaps.

## 3. Tails at a gap and a uniform estimate away from centers

Here we give the version of the scattered-gap argument needed for this logarithmic $B$. Count only regular types in
$$
 F_t=U^{-1}\#\{a:n_a\ge t\},\qquad
 G_t(v)=U^{-1}\#\{a: |R_v(a)|\ge t\}.
$$
Set $M=4096t$, $J=J(t)=\lceil\sqrt{BM}\rceil$, $D_0=2J+1$. For $t\ge t_0$ one has $J\le65\sqrt{Bt}$, $D_0\le131\sqrt{Bt}$ and
$$
 20BJ<M/8,\qquad BD_0/t\le131 B^{3/2}/\sqrt t<1/4.
$$
For $M>m$, regular ranks have cardinality at most $D_0$ at every gap by (5), and all old extension ranks occur at centers, so $n_a\le BD_0<t$ and $F_t=G_t(v)=0$.

Suppose $M\le m$. For any anchor gap $v$, take $M$ consecutive gaps containing $v$. Remove gaps within distance strictly less than $10J$ of any center. The remaining set $I_v$ has size at least $7M/8$. Let $\mu_v(a)$ be the mean of $e_g(a)$ on $I_v$.

For a regular type with $n_a<2t$, one always has $\mu_v(a)\ge1$. Indeed this is immediate if there are no conflicts in $I_v$. Otherwise at a conflicting gap $h$ take $X,Y,i$ from §2. The first $10J$ gap steps from $h$ toward $i$ encounter at least $5J-J=4J$ selections in $Y$, since $10J\le M$. By monotonicity $|B_h(Y)-B_h(X)|\ge4J$. At any gap in the original $M$-gap interval the change in this signed difference is at most $2J$ by the second regularity test. Thus the counts stay distinct. Each trajectory loses at most $3M/16$ visits to $S_a$ on that interval, so
$$
          \mu_v(a)\ge 2-2(3M/16)/(7M/8)=11/7.                    \tag{6}
$$

More generally, choose witnesses of $k$ distinct ranks at $v$. At a fixed gap in the interval, at most $D_0$ of those trajectories have equal rank, since their displacements from $v$ differ from the same half-length with sign by at most $J$. For a regular type with $n_a<2t$, each trajectory spends at least a fraction $11/14$ of its visits on $I_v$ outside $S_a$. Hence
$$
                        \mu_v(a)\ge11k/(14D_0).
$$
Averaging (4), the sum of $\mu_v(a)-1$ over regular types with $n_a<2t$, divided by $U$, is at most $\epsilon+q+F_{2t}$, since each discarded type can cost at most one below baseline.

When $t\le n_a<2t$, assign its old ranks to centers witnessing them as in §2. Summing the last lower bound over the $B$ centers and subtracting their baselines gives at least $11t/(14D_0)-B\ge t/(2D_0)$. Each retained type has nonnegative excess at every anchor. Thus
$$
 F_t-F_{2t}\le (2BD_0/t)(\epsilon+q+F_{2t}).
$$
At a single anchor, $k\ge t$ likewise gives
$$
 G_t(v)\le F_{2t}+(2D_0/t)(\epsilon+q+F_{2t}).
$$
Summing the first recurrence over $t,2t,\ldots$, the coefficients have sum at most $900B^{3/2}/\sqrt t<1/2$. Bound all later $F$ by $F_t$ and absorb. This proves
$$
                F_t+\sup_v G_t(v)
                   \ll B^{3/2}t^{-1/2}(\epsilon+q).              \tag{7}
$$

Call a gap unsafe if its distance from a center is less than $10J(t_0)$, and safe otherwise. There are $O(B^3)$ unsafe gaps. For every safe gap $v$,
$$
          U^{-1}\#\{a:|R_v(a)|\ge2\}\ll\epsilon+q.                \tag{8}
$$
Indeed take $t=t_0$, so $M\le m$ for all sufficiently large $m$ and $v\in I_v$. Regular low-$n_a$ types with a conflict anywhere on $I_v$ cost at least $4/7$ above baseline by (6); these, the irregular types and the high-$n_a$ types therefore have total fraction $O(\epsilon+q)$ by (7). On the rest $e_v(a)=|R_v(a)|$; apply (4) at $v$, allowing one below baseline for each discarded type and counting it as possibly ambiguous too.

For safe $v$, sum (8) for the small cardinalities and (7) up to (5) for the larger ones, adding the irregular contribution:
$$
 \Psi_v\ll (m+1)q + \bigl(B^3+B^{3/2}(Bm)^{1/4}\bigr)(\epsilon+q).
$$
Multiplying by the band size in §2, this costs $O(m^{3/4}B^4\epsilon+m^{-100})$ over safe gaps in the band. The far gaps cost $O(m^2q)$ in (1) by §2. It remains to bound the unsafe sum.

## 4. Localizing the unsafe gaps

Let $S$ consist of all sites incident to an unsafe gap in position order. Thus $|S|=O(B^3)$. In each direction in value order from each site of $S$ list the first $B$ sites outside $S$, taking all available if fewer. Write $W$ for the union of these lists and $V=S\cup W$. These sets depend only on the host. In particular
$$
                             |V|=O(B^4).
$$
Use as guards the boundary gaps of the maximal consecutive position runs of $S$ and both position gaps incident to each site of $W$. Every guard is a safe gap or an end gap, since a site outside $S$ is not incident to any unsafe gap.

There are $O(B^4(\epsilon+q)U)$ types ambiguous at some guard by (8). On the regular ones among them, the total unsafe cost per type is $O(B^3\sqrt{Bm})$ by (5). Thus these types together cost $O(\sqrt m B^{15/2}(\epsilon+q))$ after normalization, which is $O(m^{3/4}B^4\epsilon+m^{-100})$ since $B$ is logarithmic. Irregular types cost at most $O(m^2 q)$ as before.

At a remaining type, a gap inside a run has fixed count at the run boundary and at most $|S|+1$ possible counts inside, so its total cost over all unsafe gaps is $O(B^6)$ per type. For each such type with unsafe ambiguity take witnesses $X,Y$ differing in prefix rank at one of those gaps. Discard the types for which $X$ misses a whole length-$B$ list. These cost $O(B^3 2^{-B}U)$ types by the union bound on all masks.

### From a disagreement to a partial symmetry

A partial symmetry is a bijection between two subsets of sites preserving both position and value orders. It is maximal if no further pair can be added while preserving these properties. We show that each remaining $X$ lies in the domain of a nonidentity maximal partial symmetry fixing every site outside $V$.

Match $X$ to $Y$ by selected position rank. This preserves both orders since their types agree. By equality of boundary counts, selected sites in a run of $S$ match within the same run. At least one such matched pair is moved by the unsafe disagreement. A selected site of $X$ in $W$ must be fixed, since both its incident position counts are the same in the two witnesses.

For a moved pair $x\mapsto y$ in a run, consider the sites outside $S$ strictly between $x$ and $y$ in value order. If at least $B$ occurred there, one of the first $B$ from $x$ would be selected in $X$, hence fixed, contradicting preservation of value order. Thus fewer than $B$ occur, all belong to $W$, and none can be selected in $X$. This proves both of the following:
* Keeping the matching on $X\cap S$ and fixing $X\setminus S$ gives a partial symmetry. Comparisons in position are respected by the runs, and in value by the absence of intervening selected exterior sites.
* We can add the identity on every site outside $V$ not yet used. None can intervene in a moved pair in either order.

Extend this map maximally by adding pairs. All $m-k$ matched pairs of the extension have each coordinate displacement at most $k$, because a common rank in the two subsets lies at most $k$ positions from either corresponding host index in that order. Some pair is moved, so $k\ge b/2$. Both sets of omitted sites are contained in $V$.

## 5. A decoder with a known omission region

We include the relevant sampled decoder argument to make explicit why the cost here depends on $|V|$ rather than $m$. No connectedness is needed. For a fixed $k\ge b/2$ we bound the fraction of all masks contained in the domain of **some** maximal partial symmetry with $k$ omissions on each side, both omission sets contained in $V$. It suffices to consider $k\le N=|V|$. All counts below are made in the full host, not the induced permutation on $V$.

Let
$$
             l=\lfloor 2^{-28} b\rfloor,\quad
             T_0=\lfloor b/16\rfloor,\quad \gamma=2^{-16}.
$$
The assumed $b\ge2^{55}\ln B$ is sufficiently large for the following estimates. For a map with domain $D$ and image $I$, record every $l$-th omission on each side in each order, starting at the $l$-th. These are four subsets of the known $V$, read in the corresponding orders. In one order let $A(j),C(j)$ be the true counts of $D,I$ through gap $j$. Their decoded approximations are $j$ minus $l$ times the corresponding number of omission records through $j$. Then
$$
             0\le\widetilde A-A<l,\qquad 0\le\widetilde C-C<l.
$$
At a site use its through-gap in the relevant order. Every true pair $u\mapsto v$ satisfies
$$
                        |\widetilde A(u)-\widetilde C(v)|<l       \tag{9}
$$
in both orders. Call all pairs meeting those tests candidates.

In each order partition the sites into blocks of $T_0$, ignoring a short final block. Flag a block starting just after gap $j$ if $\widetilde C(j+T_0)-\widetilde C(j)\le4l$. The true number of image sites there is at most $5l$, so there are at most $k/(T_0-5l)\le64k/b$ flagged blocks per order. Form two regions from the recorded data:
* $M_I$ is the union, over flagged blocks in their respective orders, of the sites $v$ with $|\widetilde C(v)-\widetilde C(j)|\le4l$.
* $M_D$ is the corresponding union of sites $u$ with $|\widetilde A(u)-\widetilde C(j)|\le5l$.

Every true preimage of $I\cap M_I$ belongs to $M_D$. A source has at most one candidate target outside $M_I$: if it had two, they would be at least $b/2$ apart in one order. In that order their true image counts differ by less than $3l$ by (9) and the one-sided approximation. The interval after the earlier target through the later contains a full $T_0$-block, necessarily flagged. Monotonicity of the true counts puts both targets within $4l$ of its starting approximate count, a contradiction.

The true counts at actual image sites are distinct in each order. A flagged block therefore captures at most $10l+1$ actual image sites in the window used to form $M_I$. The same reasoning gives at most $12l+1$ domain sites for $M_D$. Hence
$$
 |I\cap M_I|,\ |D\cap M_D|\le128(13l)k/b\le\gamma k,\qquad
                     |M_I|,\ |M_D|\le2k.
$$
Record $I\cap M_I$ and its true preimage as subsets of the two decoded regions, each of size at most $\gamma k$. Pair these two subsets by position order. For the recorded preimages use only these prescribed matches; for every other source take its unique candidate outside $M_I$ if there is one. This decodes at most one pair per source and includes every true pair of the map. No monotonicity of the approximations was assumed.

There are at most $(2N)^{4k/l}$ choices for the four initial subsets at this fixed $k$, since their sizes are known. For the two additional subsets there are at most $(2e/\gamma)^{2\gamma k}$ choices, by $\sum_{j\le a}\binom nj\le(en/a)^a$ for $0<a\le n$ (weight the binomial series by $(a/n)^j$). For large $m$, $2N\le B^5$ and $l\ge2^{-29}b$, so the logarithm of the total number of codes divided by $k$ is at most
$$
      \frac{2^{31}\ln(2N)}{b}+2\gamma\ln(2e/\gamma)<1/40 .
$$

For a fixed attainable code form a graph on the sources with a decoded pair, joining two when their targets coincide or the two pairs reverse either order. The domain of the true map is a maximal independent set of size $m-k$; otherwise another pair could be attached. This graph need not contain every host site.

Take a maximal matching. If it has at least $k/3$ edges, a fair mask contained in a domain cannot select both ends of any of them, at probability cost at most $(3/4)^{k/3}$. Otherwise the endpoints form a vertex cover of size less than $2k/3$. A maximal independent set is determined by its intersection with the cover: outside it every vertex without a selected neighbor must belong. For sets of size $m-k$, the union bound for containment of a fair mask is then at most $2^{2k/3}2^{-k}\le(3/4)^{k/3}$, including all absent graph vertices among omissions.

Union over the codes gives fraction at most $\exp(-k/16)$ since $\ln(4/3)/3-1/40>1/16$. Summing over $k\ge b/2$ yields $O(\exp(-b/32))$. The chosen $X$ in §4 are distinct for different types, so their types contribute $O(B^6\exp(-b/32))$ to the normalized unsafe sum. Together with §§2–4, including the list-test loss $O(B^9 2^{-B})$, this proves (1).

## 6. Application to the actual rows

Only here do we use path results: $\sum_m\epsilon_m<\infty$ by [1346](sources.md), and the [2361](sources.md) prefix estimate
$$
 \#\{m\le n:b_m\le M\}
       \ll_{\rm seed} n\,[M\log_2(2M)]^6/\log_2(2n)
 \qquad(M\ge2).
$$
Both cover the rules in §1. The insertion at each unrotated gap is eligible, giving $(\Delta_g)_+\le\epsilon_m$. In particular $T(p_m)\le(m-1)\epsilon_m$. Substituting in (1) proves the first greedy consequence, since $m^{3/4} B_m^4=o(m)$ and the breadth hypothesis makes the exponential term $o(L_m^{-2})$.

The excluded count through $n$ for $G$ is
$$
              O_{\rm seed}\left(n^{7/8}
                  +n\,\frac{(\ln\ln n)^{18}}{\ln n}\right).
$$
Indeed the first term follows from the sum of $\epsilon_m$, and the second by taking $M=\lceil(\ln B_n)^2\rceil$ in the prefix estimate. This proves natural density one. Summing over dyadic blocks $2^j\le m<2^{j+1}$ proves the first assertion of (2), since the resulting bound is a constant times $\sum_j(2^{-j/8}/j+(\ln j)^{18}/j^2)$ after a finite initial segment. Merely having density one would not suffice for this step.

On $G$ the breadth condition in (1) eventually holds. Its first error term is $O(m^{-1/8}B_m^4)$ and the second is at most $B_m^6\exp(-(\ln B_m)^2/32)$. Both are $o(L_m^{-A})$ for every fixed $A>0$. The claimed comparison to $T(p_m)$ follows; using $A=2$ and $T(p_m)\le(m-1)\epsilon_m$ now gives the second assertion of (2).

For (3), on $G$ put $a_m=L_m\ln L_m\, W_m/U_m$ and $w_m=1/(mL_m\ln L_m)$. Then $\sum_{m\in G}w_m a_m<\infty$, so the set of $m\in G$ with $a_m\ge1/j$ has finite $w$-weight for every positive integer $j$. Choose increasing cutoffs $n_j$ so that its tail at $n_j$ has weight less than $2^{-j}$, and remove all these tails from $G$. The remaining $H$ has complementary weight finite by (2) and satisfies $a_m\to0$ along it. The full weight sum diverges by the integral test for $1/(m\ln m\ln\ln m)$. For the natural-density conclusion repeat the tail argument on $G$ with $a_m=W_m/U_m$ and weight $1/m$. A set of finite harmonic weight has density zero, by separating a fixed initial segment and bounding the remaining count through $n$ by $n$ times its harmonic tail. Since $G$ has density one, this proves the final assertion.

See [inputs and finite diagnostics](sources.md). No external review or priority claim is made.
