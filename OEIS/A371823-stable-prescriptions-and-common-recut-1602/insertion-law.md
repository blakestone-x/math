# A uniform insertion law for asymptotically optimal cuts

This note uses [Stable prescriptions](theorem.md) and
[Density-one prolificity](density-one.md). Start at any fixed finite
nonempty seed, insert successive maxima greedily for total distinct
standardized pattern count, with or without cyclic shifts throughout,
and allow arbitrary maximizing ties. As before $D$ includes the
empty pattern, $U=2^m$, $p=p_m$, $d_m=D(p_m)/2^m$. For a permutation
$q$ of any size write $d(q)=D(q)/2^{|q|}$.

## Result

There is a set of parent indices of natural density one along which
all the following hold.

* Almost every **distinct pattern type** in $p$ has just one
  occurrence. Moreover choose any fixed number $s$ of positions
  and specify their membership bits. The number of uniquely
  occurring types with these bits is $(2^{-s}d_m+o(1))U$, uniformly
  in the positions and bits.
* Rotate $p$ to any linear word $p'$ and insert the new maximum
  anywhere to obtain $q$. Write $\Delta=d_m-d(p')$ and let $b$
  be the smallest linear position-plus-value distance from the new
  maximum to an old point in $q$. Uniformly over these choices,

$$
 d_m(1-2^{-b})-\Delta-o(1)
 \ \le\ d(q)\ \le\
 d_m(1-2^{-b})-\tfrac12\Delta+o(1).
 \tag{1}
$$

  In the no-shift version apply the comparison just to $p'=p$.
  Thus in the current cut, or any cut asymptotically as good, the
  score density is $d_m(1-2^{-b})+o(1)$. An insertion next to the
  old maximum, for example, retains asymptotically three quarters
  of the density.
* Equivalently, along these indices, a sequence of eligible
  children has normalized score within $o(1)$ of the maximum
  **if and only if** $\Delta\to0$ and $b\to\infty$.

Almost every type being unique does **not** say almost every
mask is unique. A small number of high-multiplicity types could
absorb many masks. We neither prove $d_\infty=1$ nor decide the
all-row [OEIS A371823](https://oeis.org/A371823) conjecture.

## 1. A density-one sequence of parents

Use the companion notation
$\epsilon_m=2\max(0,d_{m+1}-d_m)$,
$w_m=m^{3/4}(1+\log_2 m)^4$. We use $d_m\to d_\infty>0$ and
$\sum_m\epsilon_m<\infty$. Take a density-one set of rows on which

1. $m\epsilon_m\to0$;
2. the linear breadth tends to infinity;
3. for every fixed $K$ the $K$ largest labels are pairwise at
   circular position distances tending to infinity.

Indeed, for each $\eta>0$ the indices with $m\epsilon_m\ge\eta$
have summable reciprocals, hence density zero. The second property
follows in density by [density-one prolificity](density-one.md).
For the third, a close pair of top labels was born at least as
close in one orientation within the last $K$ steps. For each fixed
bound on this distance the short-birth estimate in §2 of that note
gives a density-zero set, even after $K$ shifts. The three properties
are simultaneous on a density-one set by diagonalization: enumerate
the countably many bad sets for the integer thresholds (and
$\eta=1/j$), and beyond a sufficiently large increasing cutoff $N_j$
remove the first $j$ bad sets, whose union has initial density at
most $1/j$ at every size $\ge N_j$. The removed union has density
zero since up to $N\in[N_j,N_{j+1})$ it lies in that finite union.

All limits in the rest of the proof are along this set.

## 2. Almost no type has two occurrences

Let $A_g$ be the number of pattern types with two different
prefix counts at gap $g$, divided by $U$. We show

$$
 \sum_{g=0}^m A_g=o(1).
 \tag{2}
$$

For large integers $t$ let $S_t$ consist of the gaps within distance
$12t B^2$ of the centers immediately before the $B=\lceil64\log_2 t\rceil$
largest labels (use all labels if needed). These sets increase with
$t$ and have size $O(t\log^3 t)$. Outside $S_t$ the rank estimate
[Stable prescriptions, (4)](theorem.md) gives
$A_g\ll\epsilon_m+t^{-40}$. For fixed large $t_0$ sum over successive
bands $S_{2t}\setminus S_t$, $t=t_0,2t_0,\ldots$ until all gaps
are covered. Since $S_t$ covers every gap once $t\ge m$, only
$t\le m$ is needed in the estimate. Thus

$$
 \sum_{g\notin S_{t_0}} A_g
 \ll m\epsilon_m+t_0^{-39}\log^3 t_0 .
 \tag{3}
$$

Put $W=\lceil C t_0\log^3 t_0\rceil$ with $C$ large enough that
$|S_{t_0}|\le W$. Types with an ambiguity outside $S_{t_0}$ count
at most $W$ times more in the inner sum than in (3).

For a nonunique type with ambiguity confined to $S_{t_0}$, choose
two occurrences $X,Y$, matching by positional rank. Every moved
point of $X$ lies in the fixed set of at most $2W$ positions incident
with the gaps of $S_{t_0}$: equality of both neighboring counts
would fix its membership and rank. If $x$ is a moved point, all
the gaps between it and its match $y$ exhibit differing prefix
counts, so their position distance is at most $W$. For sufficiently
large $m$ their value difference exceeds $16W$, by property 2.
All selected points of $X$ strictly between these values must
move as well: they cannot retain their comparison with $x$ otherwise.
The $16W$ values immediately from $x$ towards $y$, excluding $x$,
therefore contain at most $2W$ points of $X$. Under fair mask bits
this costs probability at most $2e^{-4W}$ for each fixed choice of
$x$ and direction, by the fair-bit bound. Hence these types contribute
$O(W^2 e^{-4W})$ in the inner sum. For fixed $t_0$ take $m\to\infty$,
then $t_0\to\infty$ to prove (2).

Every two different masks differ in some prefix count. Thus the
number of nonunique types is $o(U)$, and the family $\mathcal F$
of unique masks has cardinality $d_m U+o(U)$.

## 3. What can be recovered from the nonunique masks?

We need two consequences of the two-rank coding argument.

**Bit changes.** Uniformly in a position $z$, all but $o(U)$
masks of $\mathcal F$ remain unique after toggling $z$. Indeed fix
either direction of the toggle on the applicable part of
$\mathcal F$. In the proof of [Stable prescriptions, §2](theorem.md)
we can make the discarded count less than $\eta U$ for any fixed
$\eta>0$ by choosing the record cutoffs accordingly. The large
rank-count groups in its (11) then have size at most
$C_\eta U(w_m\epsilon_m+P_0^{-18})$. For the other groups each
output type has at most $2P_0^2$ records; nonunique types thus
account for $o(U)$ at fixed $P_0$. Since $w_m\epsilon_m\to0$, let
$m$ tend to infinity, then $P_0$ grow, then $\eta$ decrease.
This use of the counting bound needs no lower bound for the
individual toggle subfamily. As toggling is an involution,
$\mathcal F$ differs from its image by $o(U)$ masks. Any two bit
patterns on $s$ specified sites are related by at most $s$ toggles,
so their counts in $\mathcal F$ differ by $o(U)$ for fixed $s$.
This proves the prescribed-bit assertion.

**Two positional marks.** Uniformly for any two gaps $g,h$, the
number of triples

$$
 \big(a,B_g(X),B_h(X)\big),\qquad
 X\notin\mathcal F,\quad a=\text{pattern of }X
 \tag{4}
$$

is $o(U)$. Choose one $X$ per distinct triple. Discard at most
$\eta U$ as before to ensure that both prefix counts are within
$C_\eta\sqrt m$ of their fair means. Group the remaining nonunique
types by the larger of their two numbers of different counts being
in $[P,2P)$, $P$ dyadic. Each contributes at most $4P^2$ triples,
and the number in a large group divided by $U$ is bounded by
$G_P(g)+G_P(h)$ from [Stable prescriptions, (3)](theorem.md).
Thus the total number of triples for $P\ge P_0$, divided by $U$,
is at most

$$
 C_\eta\sum_{P_0\le P\le C'_\eta\sqrt m,\ P\ \mathrm{dyadic}}
      (P^{3/2}(1+\log_2 P)^4\epsilon_m+P^{-38})
 \ll_\eta w_m\epsilon_m+P_0^{-38}.
$$

Small groups contribute $o(U)$ by (2) for fixed $P_0$.
Taking the same limits proves the claim.

In particular, rotating at one gap and marking another by the
new maximum can produce only $o(U)$ distinct outputs from the
nonunique masks, with or without selecting the maximum. The
original pattern and the two prefix counts determine the rotated
pattern and the slot of the marker, including when the two gaps
coincide (the address specifies which end is used).

## 4. Counting simple overlaps

Fix $p',q$ as in (1), writing $N=m+1$. Call an old mask $X$
blocked if there is an old label $v$ such that $X$ omits every
old value $\ge v$ and every old point strictly between $v$ and $N$
in the linear child. Equivalently, there is a $v$ **larger than
every value of $X$** such that inserting $N$ into $X$ gives the
same pattern as augmenting that very mask by $v$ in $p'$.
Let $P$ be the probability of being blocked for fair bits.

Uniformly, the number of blocked masks in $\mathcal F$ equals
$d_m U P+o(U)$. To see this, first restrict to $v$ among the
top $K$ old labels and at linear position distance at most $K$
from $N$. For fixed $K$ this event uses only a bounded number of
bits, so §3 applies. The other witnesses require omission of the
entire top $K$ or the nearest $K$ old positions on one of the two
sides of $N$, costing at most $3\cdot2^{-K}$ for unrestricted fair
bits, also an absolute normalized bound for the subfamily.
Send $K$ to infinity after taking the row limit.

In fact $P=2^{1-b}+o(1)$ uniformly. For each fixed $K$ there is
eventually at most one restricted witness candidate $v$, by
property 3. If there is one, no larger old label can be interposed.
Its required omitted set therefore has size $(N-v)+|\mathrm{pos}(N)
-\mathrm{pos}(v)|-1$. If $b\le K$, a nearest point is among the
restricted candidates, giving probability $2^{1-b}$ up to the
preceding tail. If $b>K$, any restricted candidate costs at most
$2^{-K}$ and $2^{1-b}\le 2^{-K}$. This proves the claim.

The number of **new** patterns from selecting $N$ is at most
$|\mathcal F|-d_m U P+o(U)$ by (4) and blocking. On the other
hand, for each old pattern in $p'$ with no blocked occurrence,
adding $N$ to any occurrence yields a new pattern. Otherwise
erasing the maximum of an old realization of that extension gives
a blocked occurrence of the old pattern. Different old patterns
give disjoint extensions. By (4) and the count of blocked unique
masks, there are at most $d_m U P+o(U)$ old types in $p'$ with
a blocked occurrence. We conclude that

$$
 2D(p')-d_m U P-o(U)
 \le D(q)\le
 D(p')+D(p)-d_m U P+o(U).
$$

Division by $2U$ proves (1). For a legal choice $\Delta\ge0$ at
late rows, since the parent itself was chosen with all rotations
allowed or we use its actual cut. The best child density is
$d_{m+1}=d_m+o(1)$ with $d_m$ bounded away from zero. The final
equivalence follows from both sides of (1).

## Verification and scope

Run `python3 -I -B law-check.py` with assertions on; compare
[the replay](law-replay.txt). The tests check the exact finite
rank and blocking inequalities before applying the limiting
estimates. The papers linked above provide the prior-art context.
No new canonical row or claim of historical priority is made.
