# Linear rarity from a linear bound on the diameter matching

Let a set of $n$ distinct planar sites have diameter $D>1$ and
second-largest distinct distance one. Let $\nu$ be the maximum
number of pairwise vertex-disjoint diameter edges, and let $N$
be the number of unit pairs. Write $R$ for the number of distinct
positive distances each realized by at most $n$ unordered pairs.
A **cut** is a unit pair neither of whose ends is incident to a
diameter edge.

**Theorem.** Suppose
\[
                         N>n,\qquad \nu\le n/2048.
\]
Then $R>n/2^{23}$. More precisely:

1. If there is a cut, or the diameter graph is a forest, or
   $\nu\ge256$, then $R>n/256$.
2. In the remaining case (no cut, a diameter cycle and
   $\nu<256$), we obtain $R>n/[5(5\nu-1)^2]$.

The second clause does not assert the $n/256$ guarantee throughout
that range. The conclusions are about the **number** of rare
distances and do not handle arbitrary diameter matchings.

## 1. Populations

Let $A$ be the set of all diameter endpoints. Partition its complement
$F$ into $B$, those sites with a unit neighbor, and $I$, the rest.
Write $a,b,i$ for their respective sizes and $w=a+i$.
The [diameter-matching support budget](../diameter-matching-support-budget-1964/theorem.md)
gives
\[
                        2\le w\le5\nu-1,\qquad b=n-w .            \tag{1}
\]
It will be useful to call a list a monotone chain if its sites
are distinct and strictly convex in that cyclic order, and for
every triple $U,V,Z$ in list order
\[
                        |UZ|>\max(|UV|,|VZ|).                    \tag{2}
\]
Here and below, a strictly convex list uses the hull order of its
own sites; the sites need not be on the boundary of the full set.

## 2. No-cut support blocks

Assume for now that there is no cut. Every site of $B$ has a unit
neighbor in $A$; assign it to one such neighbor, arbitrarily but
once and for all. All mutual distances in $F$ are less than one.
At any active site the rays to all other sites lie in an open
semicircle about a diameter mate, by the diameter disk inequality.

**Block lemma.** Let $H$ be a contiguous cyclic block of $A$
containing no diameter pair. All sites of $B$ assigned to $H$
can be ordered in one monotone chain.

An empty block contributes no sites. At a singleton block the
assigned sites lie on one unit circle in an open semicircle, so
the assertion follows by chord comparison. This handles all
possibilities for $a=2$. Assume $|H|\ge2$ and let $U_0,V_0$ be
the first and last active vertices of this block. Its complement
is nonempty because there is a diameter, and the complementary
vertices are strictly on one side of the line $U_0 V_0$. Call
the other side the block side. These statements use strict
convexity of $A$, which holds by exposure at the diameter disks.

Let $Y\in B$ have assigned unit neighbor $T\in H$. We claim that
$Y$ lies strictly on the **complementary** side. No site can
lie on the line beyond the segment, since that would violate
strict extremality of $U_0$ or $V_0$. Nor can $Y$ be on the
segment or in the portion of $\operatorname{conv}(A)$ on the
block side. That portion together with the segment is exactly
$\operatorname{conv}(H)$ by the polygon chord split. All sites
of $H$ lie in the closed unit disk of $T$, and a nontrivial
convex combination of them is strictly inside the disk.

If $Y$ were exterior to $\operatorname{conv}(A)$ on the block
side, all vertices of $A$ would remain strict vertices upon
adjoining $Y$, which would itself be a strict vertex. The hull
arc from $U_0$ to $V_0$ on the block side would contain $Y$
and $T$, in order $U_0,Y,T,V_0$ or $U_0,T,Y,V_0$ with a repeated
endpoint written just once if $T=U_0$ or $T=V_0$. Choose one
of $U_0,V_0$ different from $T$ and any of its diameter mates;
the mate is outside $H$. Both chosen vertices are outside the
subarc between $Y$ and $T$ along this block. Their diameter edge
and $YT$ are thus disjoint and do not cross. Both diagonals of
this quadrilateral would have to be diameters, since their sum
is strictly greater than $D+1$ by the diagonal-sum inequality
and there are no lengths strictly between one and $D$. One
diagonal through $Y$ being a diameter is impossible. This proves
the side assertion, including supports at block endpoints.

Adjoin $H$ to the assigned sites. Each assigned site lies on
its support disk of radius one, which contains this whole union:
members of $H$ are pairwise within one and all members of $B$
are within one of every site. Therefore every assigned site is
strictly exposed; the same is true of all active sites by their
diameter disks. Order the assigned sites on the complementary
arc of the enlarged hull. For any triple $U,V,Z$ in this order,
the points $U,V,Z,T_U$ occur cyclically, where $T_U\in H$ is
the assigned support of $U$.

For completeness, translate $U$ to the origin and let $p,v,z$
be the vectors to $T_U,V,Z$. The ray to $z$ lies strictly between
$p$ and $v$, which make an acute angle since $|p-v|\le1=|p|$.
If $|v|\ge|z|$, write $z=\alpha p+\gamma v$ with $\alpha,\gamma>0$.
Perpendicular projection onto $p^\perp$ gives $\gamma<1$, and
strict exposure gives $\alpha+\gamma>1$. For $w'=T_Z-U$ we have
\[
          w'\cdot p\ge0,\quad w'\cdot p>w'\cdot z,\quad
          w'\cdot v\ge w'\cdot z
\]
by subtracting squared distances, since
$|w'-p|,|w'-v|\le1=|w'-z|$ and $|p|=1>|z|$.
Consequently $w'\cdot z\ge(1-\gamma)w'\cdot p+\gamma w'\cdot v
>w'\cdot z$, a contradiction. Reversal gives the other inequality
of (2), proving the block lemma.

## 3. Long chains

If there is a cut, [the open-cut construction, §§3–4](../general-open-cut-concyclicity-1953/theorem.md)
gives a monotone chain of at least $b/2$ sites. Its construction
uses a cut endpoint of cut degree one; the chain itself needs
no population threshold.

In the absence of a cut, if the active diameter graph is a forest
then $A$ splits into two contiguous blocks with no diameter within
either. For $a=2$ use the two singletons. For $a\ge3$, recall
[the cyclic proof, §§1 and 3](../diameter-matching-support-budget-1964/theorem.md):
the list of oriented diameters has a simultaneous jump, since
otherwise it has $a$ unoriented edges and cannot be a forest.
Starting just after such a jump at $(x_0,y_0)$, the half-period
uses coordinate intervals $[x_0,y_0-1]$ and $[y_0,x_0+a-1]$,
representing each diameter once. They give the asserted split.
Applying the block lemma to the larger assignment class gives
a chain of size at least $b/2$.

For any no-cut case one may instead take $\nu$ disjoint diameter
edges and select one whose two ends together have at most $b/\nu$
sites assigned to them, by disjointness. Discard those assignments.
Each **open** arc of active vertices between the selected ends is
a contiguous block containing no diameter: a disjoint diameter
would have to cross the selected one by the strict diagonal-sum
inequality. The larger remaining class gives a chain of size at
least $(b-b/\nu)/2$. No assumption that the two bounding diameter
endpoints themselves can be inserted into this chain is made.

## 4. Counting rare distances in clause 1

Write $L$ for the total number of distinct positive distances.
If $R\le n/256$ then
\[
              (L-R)(n+1)\le\binom n2,\qquad L<129n/256.
\]
By (1) and §3 a chain of size $u$ exists with
\[
          2u\ge n-5\nu+1-\eta n,\qquad
 \eta=\begin{cases}
    0 &\text{if there is a cut or the graph is a forest},\\
    1/256 &\text{otherwise in clause 1}.
 \end{cases}
\]
In the first case $n\ge2048$ because $\nu\ge1$; in the second
$n\ge256\cdot2048$. In both cases
\[
 57u-56L>
 \left[\tfrac{57}2(1-5/2048-\eta)-56\cdot129/256\right]n
 \ \ge150.
\]
Thus $u\ge56(L-u+1)+94$. By the
[angular rigidity theorem](../general-open-cut-concyclicity-1953/theorem.md)
all sites lie on one circle with a possible extra point at its
center. From any circle site the other circle sites give at least
$(n-2)/2$ distinct positive distances. Apart from the radius each
such length has multiplicity at most $n$ by the degree-two bound
on circle chords. This contradicts $R\le n/256$.

## 5. Small matchings without cuts

The following estimate uses only the absence of cuts. For the
$j$-th largest distinct length $d$ **strictly below one**,
starting with $j=1$ for the third overall rank, we have
\[
                         \mu(d)\le5jw^2.                        \tag{3}
\]
To see this, use the assigned groups of §2, each on the unit
circle of its support in an open semicircle. As in the
[third-rank extreme-site argument](../no-unit-cut-third-rank-1937/theorem.md),
for a pair in $B$ of length $d$ each endpoint must be among the
first or last $j$ sites of its own assigned group in angular
order. Indeed the opposite endpoint is not the support, and its
ray from the support lies in the same open semicircle as all
group rays, by the diameter mate of the support. Measuring from
that endpoint, an angular side moving away from its ray gives
strictly increasing distances because the angular differences
stay below $\pi$. If the two rays agree either side works.
If both sides had $j$ more sites, we would obtain $j$ different
larger distances still below one, a contradiction.

There are at most $2ja$ such candidate sites. Any of them sees
at most two sites per group at length $d$ by two-circle
intersection. Thus pairs within $B$ contribute at most $2ja^2$.
Any pin in $A\cup I$ also sees at most two per group, including
the coincident-center case, where $d<1$ gives none. Hence
\[
         \mu(d)\le2ja^2+2aw+\binom w2\le5jw^2 .
\]

Under clause 2, $w\le5\cdot255-1=1274$ and $n\ge2048\nu$,
so $n/w\ge2048/5$. Some assigned group contains at least
$b/a$ sites. Its chords alone give at least $b/a-1$ distinct
lengths strictly below one by pinning its first site. In particular
\[
            b/a-1\ge n/w-2\ge n/(5w^2).
\]
Thus (3) supplies at least $\lfloor n/(5w^2)\rfloor$ rare
distances below one. The diameter is rare as well by the planar
diameter bound, or directly by the at most $a$ diameter pairs in
the cyclic list of the matching proof. Consequently
$R>n/(5w^2)\ge n/[5(5\nu-1)^2]$. Since $5\cdot1274^2<2^{23}$,
the overall bound follows. $\square$

The finite [checks](verify.py) cover the scalar comparisons and
the two-block separation on small crossing edge sets. Run `python3 -B verify.py`
and compare [replay.txt](replay.txt). They are not substitutes
for the geometric proof.
