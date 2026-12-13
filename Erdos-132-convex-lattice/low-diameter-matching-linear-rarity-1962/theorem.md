# A small diameter matching forces linearly many rare distances under second-rank richness

Let $S$ be a set of $n\ge5$ distinct points in the Euclidean plane.
Normalize the second-largest distinct distance to one, and write
$D>1$ for the diameter. Let $\nu$ be the maximum number of
pairwise vertex-disjoint diameter pairs (not necessarily an
induced matching). Let $L$ count all distinct positive distances,
$N$ the number of unit pairs, and $R$ the number of distinct
distances realized by **at most $n$ unordered pairs**.

**Theorem.** If
\[
                    N>n,\qquad 32768\,\nu\le n^{1/4},
\]
then $R>n/256$. In particular this holds for all sufficiently large
orders in any family with $N>n$ and $\nu=o(n^{1/4})$. The conclusion
is a linear number of rare distances, not just a second one. The
explicit size condition is large; we do not assert it is sharp.

We will also prove a version not requiring $N>n$. Let $A$ consist
of the diameter endpoints, $B$ the sites outside $A$ with a unit
neighbor, $I=S\setminus(A\cup B)$, and $i=|I|$. Put
\[
                       h=i+264\,\nu n^{3/4}.
\]
The conclusion $R>n/256$ holds whenever
\[
                  57(n-h)/2-57\ \ge\ 56(129n/256)+150.             \tag{1}
\]
No circle, convexity, support or cut assumption is imposed on $S$.

## 1. An explicit two-circle estimate

This is a quantitative special case of
[Pach and de Zeeuw, *Distinct distances on algebraic curves in the plane*, Theorem 1.2](https://arxiv.org/pdf/1308.0177#page=2).
Their bound for $m_1,m_2$ points on two nonconcentric circles is
$\Omega(\min\{(m_1m_2)^{2/3},m_1^2,m_2^2\})$. We give the needed
equal-size bound with its own constants, using the same
equal-distance incidence method.

Take disjoint lists of $m$ sites each on two positive-radius
circles with different centers. On each circle delete the other
center if present. Thin its sites so the distances to that other
center are pairwise distinct and the lines through that center
are pairwise distinct. Each chosen site removes itself and at most
two others: one more at the same radius by two-circle intersection
and one more on its line. Keep the same number $t\ge(m-1)/3$ on
both circles (we need only $m\ge2$).

Denote the retained points by $X_j$ and $Y_s$ respectively. The number
of positive distances between the two lists is at least
\[
                              t^{4/3}/45 .                       \tag{2}
\]
Indeed, let $L'$ be this number. By Cauchy–Schwarz there are at least
$t^4/L'$ ordered solutions of $|X_jY_s|=|X_kY_l|$. At most $4t^2$
have $j=k$ or $s=l$, since each fixed pin sees a given distance
at most twice on the other circle, whose center it is not.

Write $Y_s=Q+r u_s$ for unit vectors $u_s$,
and $a_j=X_j-Q$. The solutions with $j\ne k,\ s\ne l$ are
incidences of the points $(u_s,u_l)$ with the curves
\[
 a_j\cdot u-a_k\cdot v=(|a_j|^2-|a_k|^2)/(2r),\qquad |u|=|v|=1.     \tag{3}
\]
Two distinct ordered curve indices have at most four common
solutions $(u,v)$. If their second indices differ, the two
coefficient vectors of $v$ are independent by the thinning,
so $v=Mu+b$ with $b\ne0$ since the right sides are nonzero.
The equation $|Mu+b|^2=1$ on the unit circle is a trigonometric
polynomial equation of degree at most two and is not an identity.
An identity would require $M^{\mathsf T}b=0$ and
$M^{\mathsf T}M$ scalar by its first and second harmonics.
As $M$ is nonzero, this would imply invertibility, a contradiction.
Hence at most four solutions occur (multiply the Laurent polynomial
by the square of its variable). If only the first indices differ,
solve for $u$ instead. The **dual** assertion also holds: any two
distinct point indices lie on at most four of our curves. Apply the
same argument after interchanging the circles and using the same
squared distance equality, now parametrizing the two $X$ points.

Parametrize $u,v$ by angles in an open square of side $2\pi$,
with seams missing all data points. For each curve independently,
cut each angular axis at the at most two critical angles of its
linear functional in (3). At most eight incidences on this curve
are on the cuts: for a fixed critical angle the other angle has
at most two choices. Each of the at most nine open rectangles
contains at most one arc, the graph of a strictly monotone smooth
function on an interval, since each functional is strictly monotone
there. Join consecutive incident vertices on each such arc.
All arcs used are within the open rectangles, so no resulting
edge passes through another data vertex. The number of drawn
edges, with multiplicities, is at least
\[
                       t^4/L'-(4+8+9)t^2 .
\]
Each unordered pair of distinct vertices contributes at most four
edges by the dual assertion and the disjoint rectangular pieces of
a given curve. Retain one edge per pair. The resulting simple graph
has at most $t^2$ vertices and crossing number at most
$4\binom{t(t-1)}2\le2t^4$: distinct parent curves have at most
four intersection points, and edges of one curve have disjoint
interiors. Any tangencies or multiple meetings can be resolved in
small disjoint neighborhoods by joining entry and exit points with
chords in general position, at most one crossing per participating
pair, and drawing noncrossing spokes at graph vertices.

For completeness, a simple graph on $v_0>0$ vertices and
$e_0\ge4v_0$ edges has crossing number at least
$e_0^3/(64v_0^2)$. In a crossing-minimal drawing adjacent edges
need not cross: swap their initial pieces up to a crossing from
their common endpoint, uncross there and erase any loops. This
would reduce the number of crossings. Keep vertices independently
with probability $p=4v_0/e_0$. The surviving edges minus the
surviving crossings are at most three times the surviving vertex
count, by removing an edge at each crossing and using the planar
edge bound. Taking expectations gives
$p^2 e_0-p^4\operatorname{cr}\le3pv_0$ and the claimed inequality.
In our graph this gives $e_0\le 128^{1/3}t^{8/3}<6t^{8/3}$
in the dense case; the sparse and empty cases also satisfy the
last bound. Thus
\[
               t^4/L'\le21t^2+4e_0\le45t^{8/3},
\]
as required.

## 2. Reducing the supported sites to two arcs and cut endpoints

Assume for contradiction $R\le n/256$. All $L-R$ other distances
occur at least $n+1$ times, so
\[
             (L-R)(n+1)\le\binom n2,\qquad L<129n/256.          \tag{4}
\]
Two disjoint groups each of size greater than $33 n^{3/4}$ on
circles with different centers are impossible. Otherwise take the
smaller size as $m$ in §1, so $t\ge(32/3)n^{3/4}$, contradicting
(4) since $(32/3)^{4/3}/45>129/256$.

Call a unit edge with both endpoints outside $A$ a cut. Let $C$
consist of all cut endpoints, $c=|C|$, and put $E=B\setminus C$.
Choose a maximum diameter matching, with set $M$ of $2\nu$
endpoints. Each diameter meets $M$ by maximality, so every
site of $A$ has a diameter mate in $M$ (use its matched mate for a
site of $M$). Assign these sites to at most $2\nu$ groups on
circles of radius $D$ about their chosen mates.

Every site of $E$ has a unit neighbor in $A$. There are at most
$6\nu$ possible such neighbors altogether. In fact, at a pivot
$T\in M$ with a diameter mate $Z$, all site rays from $T$ lie in
an open semicircle about $TZ$ since for $W\ne T$,
\[
         2(W-T)\cdot(Z-T)\ \ge\ |W-T|^2>0 .
\]
An active site outside $M$ is a diameter mate of some such $T$.
If it is intermediate in the angular order of those mates, it
cannot have a unit neighbor in $E$: one of the extreme mates
would be strictly farther from that neighbor by angular comparison
in the same open semicircle, whereas all distances from the
neighbor are at most one. Thus only $M$ itself and up to two
extremes per pivot can serve. Assign each site of $E$ to one of the
at most $6\nu$ unit circles about its chosen active neighbor.

By (4) and §1 all groups of size greater than $33 n^{3/4}$ have
a **common center** $P\in A$; if none exist take any $P\in A$.
Keep the groups about $P$, writing $A_P,E_P$ for the retained
subsets of $A,E$. Each is on its own circle, of radius $D$ or one
respectively. The discarded population, including $I$, is at most
$i+8\nu\cdot33 n^{3/4}=h$, so
\[
           c+|A_P|+|E_P|\ge n-h.
\]
Take **only the larger** of $A_P,E_P$, denoted $G$. All points
of $G$ have the same distance from $P$. In particular
$|G|\ge(n-h-c)/2$.

## 3. Adding one side of the cut graph

We construct a strictly convex ordered list of size
\[
                         u\ge(n-h)/2-1                          \tag{5}
\]
in which every three sites in order satisfy
\[
                       |UZ|>\max\{|UV|,|VZ|\}.                 \tag{6}
\]
If $c=0$, use $G$ in angular order about $P$. All rays lie in
an open semicircle by the diameter mate of $P$, so (6) follows
by strict increase of chords on angles below $\pi$.

Suppose $c>0$. Fix a diameter $PQ$ through $P$. We recall the
half-lens and cut-order arguments from [the open-cut theorem,
§3](../general-open-cut-concyclicity-1953/theorem.md). A cut
$XY$ encloses the set in the two closed unit disks centered at
its ends. With $X,Y$ placed at $(\pm1/2,0)$, other sites have
abscissas strictly between theirs. Two such sites on the same
closed side satisfy, after reflection and ordering $y_U\ge y_V\ge0$,
\[
    |UV|^2<(|x_U|+1/2)^2+y_U^2\le1.
\]
Thus every cut crosses $PQ$ and every disjoint cut or unit edge
in both relative interiors. All sites of $C$ are strictly exposed
by their mates' unit disks, as are $P,Q$ by their diameter disks.

List the cut vertices from $P$ to $Q$ in one forward hull arc
of $C\cup\{P,Q\}$ as $U_1,\ldots,U_s$ and those from $Q$ back to
$P$ as $V_1,\ldots,V_t$. No cut vertex lies on $PQ$, and $s,t>0$,
$s+t=c$. Cut indices $(j,k)$ for $U_j V_k$ are coordinatewise
ordered by crossing for disjoint pairs and trivially so for pairs
sharing a site. All indices are used. Therefore $(1,1)$ and
$(s,t)$ both occur. The open side opposite $P$ contains $s-1$
other cut sites for $(1,1)$, namely the later $U$ sites, and
$t-1$ for $(s,t)$, namely the earlier $V$ sites. Choose whichever
of these cuts $XY$ gives at least $c/2-1$ such sites, calling
them $C'$. Every site of $G$ is on this same open side: its
segment to $P$ is a diameter or a unit edge disjoint from $XY$
and must cross $XY$. Thus $C'\cup G$ has the required size (5).

For clarity we check (6) even when $G$ consists of diameter
rather than unit neighbors. At each $U\in C'$ choose as $T_U$
any cut mate, and for $U\in G$ choose $T_U=P$. The witnesses
are on the opposite side or are $X,Y$. Each disk centered at $T_U$
of radius $r_U=|UT_U|\in\{1,D\}$ contains the entire list, $X,Y$
and every chosen witness: a cut mate covers all sites, and if
$P$ is being used at radius one then **no** member of $A_P$
has been inserted. Also $|T_U T_Z|\le1$ for all chosen witnesses.
Consequently the list sites are strictly exposed by the disks
in the convex hull enlarged by all witnesses and $X,Y$. The
witnesses and $X,Y$ are themselves strictly exposed there.
Order the list along the hull from $X$ toward $Y$. For a triple
$U,V,Z$ in this order, $U,V,Z,T_U$ are in cyclic order, even if
$T_U=X$ or $Y$.

Translate $U$ to zero and put $p=T_U-U$, $z=Z-U$, $v=V-U$,
$w=T_Z-U$. The ray to $z$ is strictly between $p$ and $v$;
their angle is acute by $|p-v|\le|p|$. If $|v|\ge |z|$, write
$z=\alpha p+\beta v$ with $\alpha,\beta>0$. Then $\beta<1$
by perpendicular projection to $p^\perp$, and $\alpha+\beta>1$
by exposure of $Z$. As $|p|=r_U\ge1>|z|$ and
$|w-p|\le1\le r_Z=|w-z|$, subtraction of squares gives
\[
             w\cdot p\ge0,\qquad w\cdot p>w\cdot z,\qquad
             w\cdot v\ge w\cdot z
\]
(the last uses $|w-v|\le r_Z$). Hence
$w\cdot z\ge(1-\beta)w\cdot p+\beta w\cdot v>w\cdot z$,
impossible. Reversing the order proves (6).

## 4. The linear conclusion

Under (1), equations (4) and (5) give $57u\ge56L+150$,
equivalently $u\ge56(L-u+1)+94$. The
[angular rigidity theorem, §§1–2](../general-open-cut-concyclicity-1953/theorem.md)
applies to the list in §3 with the **global** $L$. Thus the entire
set lies on one circle apart from a possible center. From any
circle site the other circle sites give at least $(n-2)/2$
different lengths, each represented at most twice there. Each
length other than the radius has at most $n$ pairs globally by
the degree-two bound on circle chords. Thus $R\ge(n-2)/2-1>n/256$,
contradicting the assumption. This proves the version under (1).

Finally suppose $N>n$. Apply [the skeleton argument,
§§1–2](../second-distance-excess-top-gap-1878/theorem.md)
to $A\cup B$. This deletion keeps all diameter and unit pairs.
The unit excess on the reduced set is $N-(n-i)>i$. The cited
proof bounds this excess by $14k$ for an induced matching in
the pruned diameter graph. This is also a matching of the original
graph, so $i<14\nu$. Under $32768\nu\le n^{1/4}$,
\[
        h\le278n/32768,\qquad n\ge32768^4.
\]
These imply (1) by substitution. This proves the theorem. It
leaves open the low-order and large-matching regimes and the
general two-rare-distances conjecture.

For the elementary scalar comparisons and a small cut-order
diagnostic, run `python3 -B verify.py`; the expected output is
in [replay.txt](replay.txt). These checks do not replace the
geometric proof.
