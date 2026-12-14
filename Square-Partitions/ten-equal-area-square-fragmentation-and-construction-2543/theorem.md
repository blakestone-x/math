# Ten equal areas in a square: fragmentation and a spanning obstruction

Let $Q=(0,1)^2$. For an a.e. partition into finite-perimeter sets, count only interior interface, once:
$$
 L=\tfrac12\sum_i P(E_i;Q).
$$
Here $P(E;Q)=|D\mathbf1_E|(Q)$. Label sets may have holes, self-contacts, or arbitrarily many components. An infinite value is harmless. Write $a=1/10$.

**Theorem.** For ten sets of area $a$:

1. The infimum is strictly larger than $3.8611$.
2. In any finite or countable perimeter-additive refinement, let $F$ be any **indecomposable** piece. For either coordinate, write $s$ for its essential supremum on $F$ minus its essential infimum there. Then
   $$
   L+2(1-s)>4.2447. \tag{1}
   $$
   In particular at $L\le4.23$ every such width is $<.99265$. At $L\le4.2447$ no indecomposable piece can have positive total interior trace on each of two opposite walls.
3. At $L\le4.23$, write $x_{ij}=|F_{ij}|/a$ for the fractions of label $i$ in a perimeter-additive refinement. Then
   $$
     q:=\sum_{i,j}\sqrt{x_{ij}}-10<\tfrac34. \tag{2}
   $$
   Each label has a piece strictly larger than $16/49$ of itself, and at most one label can fail to have a piece strictly larger than half. Keep one largest piece per label, then the $r$ largest remaining pieces across all labels, breaking ties arbitrarily. The **area** $z_r$ discarded satisfies
   $$
   \begin{array}{c|rrrrrrr}
      r&0&1&2&3&4&5&6\\ \hline
      z_r\text{ strictly below}&.07&.0335&.009&.0055&.004&.0031&.0026
   \end{array}
   \qquad z_r<\frac1{60r}\quad(r\ge3).
   $$
   At most one piece has essential projection measure $\ge.89$ in either direction, where this means the measure of coordinates for which the perpendicular section has positive length.

Perimeter-additive means a disjoint splitting up to null sets, into positive-area pieces, with no increase in the sum of relative perimeters. Equality then holds label by label by subadditivity. Indecomposable means no nontrivial such splitting of the piece into two. These conventions apply, in particular, to the BV components of each label. They do not refer to connectedness of any chosen point-set representative.

The proof of (1) and the universal floor works even for arbitrary partitions into pieces of areas **at most** $a$ (finite or countable, finite total perimeter). Both bounds leave explicit strict slack after taking limits. There is no assumption of a minimizing partition or of a particular contact graph. A separate [rational construction](rational.md) gives an infimum $<4.229706$, so the structural restrictions apply to minimizers and eventually to minimizing sequences. Neither proof needs the other. No optimality or uniqueness of a drawing is asserted. The estimates distinguish an essential width (the length of the smallest containing coordinate interval up to null sets) from the projection measure, which need not equal that width for general pieces.

## 1. A corner account without a contact graph

Work first with a finite polygonal partition. Subdivide at all vertices and join same-label regions across common edges; use the open connected polygonal faces after removing the true interfaces. In particular, erase artificial subdivision edges between like labels. Point contacts do not join two faces or cost perimeter. The relative perimeters and wall traces add over these faces. No Jordan boundary of a face, regular vertex degree, or generic corner condition is required.

For a face of area $u$, put $P=P(F;Q)$ and let $w$ be its total wall length, i.e. integral of its interior trace on $\partial Q$. For $t=3/5$ or $1/\sqrt2$, set
$$
 E=P+t w,\quad
 c=2\sqrt{\pi/2+\arcsin t+t\sqrt{1-t^2}},\quad
 b=2\sqrt{\pi/4+\arcsin t+t\sqrt{1-t^2}+t^2}.
$$
The sum of the $E$'s is $2L+4t$. Put $j=2\sqrt\pi$.

Here and below the elementary anisotropic isoperimetric inequality used is
$$
 \int_{\partial^* F} h_K(\nu_F)\,d\mathcal H^1\ \ge\ 2\sqrt{|K||F|},
$$
on the plane, for the support function of a convex body containing zero in its interior; see [Figalli, Maggi and Pratelli, (1.4)–(1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Extend by zero outside $Q$. With no positive wall length, $E\ge j\sqrt u$. With one charged wall use the unit disk cut by $p\cdot n\le t$ for that wall's outward unit normal $n$, yielding $E\ge c\sqrt u$. With two adjacent walls clip by both constraints, obtaining $E\ge b\sqrt u$. Indeed the support is at most one in the interior and at most $t$ on the designated walls. The areas are $c^2/4,b^2/4$ by disk integration: for two walls take one quadrant, two side strips of area $\int_0^t\sqrt{1-x^2}\,dx$ each, and a square of area $t^2$ since $2t^2\le1$.

With opposite contacts the connected face projects across a full coordinate interval. The plane perimeter is at least two by slicing, so $E\ge 2t>j\sqrt a$. This also handles three or four contacts. A contact here is an interval of positive length, not an isolated point on the boundary.

For each corner, consider just the faces with the corresponding pair of adjacent contacts and no others. Take the bottom-left corner for illustration. In each such face choose a simple polygonal crosscut from an interior point of a bottom contact interval to an interior point of a left contact interval, otherwise in the face. Use short inward segments away from vertices, an interior polygonal path, and loop erasure. These crosscuts are disjoint. Order them by increasing distance of the bottom endpoint from the corner. Each earlier face lies in the corner component $O$ of the square cut by a later crosscut: by Jordan separation it has points there just inside its bottom contact and is connected and disjoint from the later crosscut.

For the later face $F$ put $U=F\cup O$, $B=O\setminus F$. Then
$$
 P(F;Q)=P(U;Q)+P(B;Q),\qquad w(U)=w(F)+w(B).
$$
Indeed the cutting arc inside $Q$ lies in open $F$, so it creates no new relative boundary. Except for finitely many vertices every relative boundary edge of $F$ is retained in $U$ or becomes an edge of $B$, exclusively. The trace identity follows from the disjoint union modulo null sets. Only the bottom and left walls occur for $B$ or $U$. Flux of the constant unit vector $(1,1)/\sqrt2$ gives $P(B;Q)\ge w(B)/\sqrt2$. Thus $E(F)\ge E(U)$, so
$$
 E(F)\ge b\sqrt{u+s_0}, \tag{3}
$$
where $s_0$ is the area sum of **any selected earlier faces** in this corner's list. This fill does not require one face to own the corner.

We use two targets $G$ and discounts $D$:
$$
 \begin{array}{c|c|c}
 t&G(u)&D\\\hline
 3/5&b\sqrt u+(c-b)u/\sqrt a&c-b\\
 1/\sqrt2&c\sqrt u&.1783
 \end{array}
$$
For either choice, in one corner, writing $x_+=\max(x,0)$,
$$
 \sum (G(u)-E)_+\le
 \begin{cases}
 D\sqrt a & \text{always},\\
 D\sqrt{u_{\rm last}} & \text{for the second price if there is a positive deficit},
 \end{cases} \tag{4}
$$
where $u_{\rm last}$ refers to the last positive deficit. There are no positive deficits outside the four lists, since $G(u)\le c\sqrt u$.

To see (4), select just the positive deficits and apply (3). At the first price, for $s_0\le a$ the increase in the right hand side of (3) over $b\sqrt u$ is at least $b s_0/((1+\sqrt2)\sqrt a)\ge D s_0/\sqrt a$. For $s_0\ge a$ the same estimate at $a$ leaves no positive deficit. Thus a selected deficit is at most $D(u-s_0)/\sqrt a$. At the second price $(c-D)^2+D^2<b^2$, so Cauchy gives instead a bound $D(\sqrt u-\sqrt{s_0})$. In each case $s_0$ includes the preceding selected area, giving the telescoping bound. For a union of faces belonging to a single label the target is subadditive and $E$ adds, so the sum of positive deficits cannot increase upon regrouping.

## 2. The central patch and absolute bounds

Use $h=.47$ for $t=3/5$, $h=.435$ for $t=1/\sqrt2$. Every face meeting $(h,1-h)^2$ satisfies
$$
 E\ge j\sqrt u. \tag{5}
$$
Only one-wall and adjacent-pair faces need proof. Write $\rho_x,\rho_y$ for the measures of the projections of a face onto the axes. Slicing and $t\le1/\sqrt2$ give $E\ge 2t(\rho_x+\rho_y)$: the sum of absolute normal components in the interior is at most $\sqrt2$ times perimeter, and on the walls costs exactly $w$. An adjacent-pair face reaching the patch has both projections at least $h$, so $E\ge4th>j\sqrt a$.

For a single contact, take the bottom wall. Let $K$ be the intersection of the two unit disks centered at $(\pm1/2,0)$ with $p_y\ge-t$. Then $h_K(n)\le 1-|n_x|/2$ for each unit normal, and the wall support is at most $t$. The plane integral of $|n_x|$ is at least $2\rho_y\ge2h$ by slicing; the wall contributes zero to that integral. Hence
$$
 E\ge \ell\sqrt u+h,\qquad
 \ell=2\sqrt{c^2/4-\pi/6-\sqrt3/4-t}.
$$
For the area formula integrate the widths $(2\sqrt{1-y^2}-1)_+$ above $-t$. Both prices have $h>(j-\ell)\sqrt a$, proving (5).

For either target write $A=b$ at the first price, $A=c$ at the second. Then $G(u)=c u/\sqrt a+A(\sqrt u-u/\sqrt a)$. In addition to the linear-in-area payment $c u/\sqrt a$, count the nonnegative resource
$$
 W=A(\sqrt u-u/\sqrt a)+(E-G(u))_+ .
$$
The sum of $W$ over central faces is at least
$$
 \Delta=(j-c)\sqrt a. \tag{6}
$$
Indeed there $W=E-cu/\sqrt a\ge j\sqrt u-cu/\sqrt a$. The central areas total at least $m=(1-2h)^2$. If any is in $[m,a]$ use concavity and check both endpoints; at $m$ the value exceeds $\Delta$. Otherwise the ratio of this bound to area is at least its value at $m$ divided by $m$, giving the same result.

The first price now gives
$$
 2L+4t\ge (10c-4D)\sqrt a+\Delta,\qquad
 L\ge(5c+4b+j)\sqrt a/2-2t>3.861148. \tag{7}
$$
Here $\sum u=1=10a$. At the second price the resource budget reads
$$
 c\sqrt a\,q+\sum(E-c\sqrt u)_+
 \le R(L):=2L+4t-(10c-4D)\sqrt a, \tag{8}
$$
where $q=\sum \sqrt{u/a}-10$ for all faces. This also holds after grouping into labels of area at most $a$ by (4). In particular $q\ge0$.

To keep the full root term in (8), we use a smaller central debit which uses **only** the positive excesses. A single central face with walls pays excess at least $\Delta$: in the one-wall estimate $h+(\ell-c)\sqrt u$ is minimized at $a$, and the other wall cases follow directly. If all central faces have zero wall length then $E=P$ for each, and (5) gives excess at least $(1-c/j)P$. Their total plane perimeter is at least $4(1-2h)$. Indeed in each direction, the sum of integrals of the absolute normal component is at least twice the width of the patch perpendicular to the direction, by slicing its a.e. cover. Integration over unit directions gives four times total perimeter on the left and $16(1-2h)$ on the right. Thus for the ungrouped faces
$$
 c\sqrt a\,q\le R(L)-\min\{\Delta,4(1-2h)(1-c/j)\}.
$$
At $L\le4.23$ this implies $q<.749489$; grouping only reduces $q$. This proves (2) in the polygonal case.

Also (8) gives $E\le c\sqrt a+R(4.23)<1.895$ for each piece. A piece with $\rho_x\ge.89$ satisfies $E\ge(1+t)\rho_x-(1-t)a$: a nonempty proper vertical section pays at least $1+t$ in variation plus $t$ times endpoint traces, and a full one pays $2t$ but full sections have measure at most $u\le a$. This estimate uses neither connectedness nor a particular representative. Its excess over $c\sqrt a$ is strictly larger than $R(4.23)/2$, so at most one piece can have such a projection, counting both directions together.

## 3. The cost of spanning

Use the second price. Suppose a connected polygonal face $F$ has positive contacts on the left and right walls. We show that
$$
 L\ \ge\ \min\{4.245,\Lambda\}>4.2447, \tag{9}
$$
with $\Lambda$ specified below. We may work at $L\le4.245$. By (8),
$E(F)\le c\sqrt a+R(4.245)<1.925$.
Thus $\rho_y(F)<h$, since $\rho_x(F)=1$ and $E(F)\ge\sqrt2(\rho_x(F)+\rho_y(F))$. Slicing vertically also gives
$$
 E(F)\ge2-(1-t)(w_{\rm top}(F)+w_{\rm bottom}(F)).
$$
Consequently there is positive contact on the top or bottom. Reflect if necessary to put this on the top; the connected face then lies above the central patch, with no bottom contact.

Take a simple polygonal crosscut in $F$ from left to right. Delete $F$ from the upper and lower components to obtain $C$ and $H$, respectively, modulo null sets. All other open faces lie wholly on one side of the cut. Put $V=F\cup C=Q\setminus H$ a.e., write $u=|F|$, $v=|C|$, and let $w_s$ denote the two vertical side traces together. As in the corner fill,
$$
 P(F;Q)=P(C;Q)+P(H;Q),\quad
 w_{\rm top}(F)=1-w_{\rm top}(C),\quad w_s(F)=w_s(V)-w_s(C).
$$
The top trace of $V$ is full and its bottom trace zero.

For $\alpha=2/5$ use the unit field
$$
 X(x,y)=\big(\alpha(2x-1),-\sqrt{1-\alpha^2(2x-1)^2}\big).
$$
Its divergence is $2\alpha$, and its side flux density equals $\alpha$ on both vertical walls. Gauss–Green on $V$ gives
$$
 P(H;Q)+\alpha w_s(V)
 \ge 2\alpha(u+v)+\int_0^1\!\sqrt{1-\alpha^2(2x-1)^2}\,dx
 \ge 2\alpha(u+v)+1-\tfrac{8}{15}\alpha^2/3,
$$
using $\sqrt{1-z}\ge1-(8/15)z$ for $0\le z\le\alpha^2$ by squaring.

For $C$ write $V_x,V_y$ for its absolute relative directional variations. It has no bottom contact, hence $V_y\ge\rho_x(C)$ and $w_{\rm top}(C)\le\rho_x(C)$. Every nonempty horizontal section of $C$ (up to exceptional levels) is proper: a point of its open upper side has a point of the cutting arc below it on the same vertical line, and $F$ is open, connected and reaches the top. Thus $F$ has a positive section at that level. Consequently $V_x\ge\rho_y(C)$ and $V_x\ge w_s(C)$, since a proper one-dimensional section pays at least the sum of its endpoint traces in variation. It follows that
$$
\begin{aligned}
 P(C;Q)-t w_{\rm top}(C)-\alpha w_s(C)
 &\ge (4/5-t)\rho_x(C)+(3/5-\alpha)\rho_y(C)\\
 &\ge 2\sqrt{(4/5-t)(3/5-\alpha)v}
 \ge \sqrt2 D\sqrt v .
\end{aligned}
$$
Here $P(C;Q)\ge(4V_y+3V_x)/5$ by the unit normal inequality, and $v\le\rho_x(C)\rho_y(C)$. Combining, using $t\ge\alpha$ on $w_s(F)$ and dropping $2\alpha v$, yields
$$
 W(F)=E(F)-cu/\sqrt a\ \ge\
 1+t-\tfrac{8}{15}\alpha^2/3+2\alpha a-c\sqrt a+\sqrt2 D\sqrt v .
$$
We used that $E(F)\ge 2t>c\sqrt a$ and $2\alpha-c/\sqrt a<0$.

Both upper corner lists are contained in $C$. Thus their **combined** positive deficits are at most $\sqrt2D\sqrt v$ by (4) applied to the last contributing face in each list and Cauchy. The bottom lists still cost at most $2D\sqrt a$. The central faces are distinct from $F$, so (6) is available separately. Summing gives
$$
 2L+4t\ge (10c-2D)\sqrt a
   +1+t-\tfrac{8}{15}\alpha^2/3+2\alpha a-c\sqrt a+\Delta
   =:2\Lambda+4t ,
$$
where $\Lambda>4.244703$. This proves (9). In particular the area in $C$ was not counted a second time as an independent benefit.

## 4. Approximation, components and endpoints

We give details because side contacts, components and the selected corner faces need not persist under convergence.

* **Varying cap.** In (3)–(9) replace the cap $a$ by $A$ near $1/10$, and replace $10$ in sums from total mass by $1/A$, so $10\sqrt a$ becomes $1/\sqrt A$. For example in (8) the ungrouped term is $c(\sum\sqrt u-1/\sqrt A)$ and the baseline is $c/\sqrt A-4D\sqrt A$. All arguments are unchanged: the scalar comparisons used with strict slack persist by continuity. In particular the span lower bound is the minimum in (9) with $\Lambda$ evaluated using the new cap. The fixed test threshold for that proof remains $4.245$.
* **Finite partitions.** By [Braides, Conti and Garroni, Theorem 2.1 and Corollaries 2.4–2.5](https://arxiv.org/pdf/2105.14530), on the bounded Lipschitz square we can approximate any finite Caccioppoli partition by finite polyhedral ones, in $L^1$ with convergence of total relative interface (take unit cost on unlike labels). Each relative perimeter converges by lower semicontinuity and convergence of the sum. Use cap $A_n=\max(a,\max_i |E_{i,n}|)\to a$. Interior traces converge in $L^1$ on the walls as well: by one-dimensional slicing the trace difference on a wall is bounded by the $L^1$ difference divided by strip thickness $\epsilon$, plus both relative variations in the strip. The approximating variations there have limsup bounded by the limiting variation on the relatively closed strip by lower semicontinuity on its open complement and convergence of the total. Let $\epsilon\downarrow0$. Thus (7), the grouped (8), and the improved root estimate pass directly; no corner cuts are required in the limit. The projection estimate by one-dimensional sections holds directly for BV sets.
* **Countably many pieces.** Exhaust by retaining finitely many pieces and combining the rest when their total area is at most $a$. The grouped perimeter sum is at most the original one by subadditivity. Thus the bounds on $L$ and on partial root sums pass, as do the individual and finite-sum positive-excess estimates in (8). For a given finite selection use the exhaustion containing it. This works as well when pieces are specified by a perimeter-additive refinement.
* **Which components.** Extend by zero across $\partial Q$; this has finite perimeter by the BV trace formula. [Ambrosio, Caselles, Masnou and Morel, Theorem 1](https://ems.press/content/serial-article-files/31484?nt=1) gives the finite or countable indecomposable decomposition. Additivity in the plane implies additivity in $Q$ by the variation triangle inequality as measures and equality of total masses. Conversely a relative split into two with equality is additive in the plane, since the nonnegative wall traces add. Thus the indecomposability convention here is the usual one.
* **Keeping a specified indecomposable piece.** Retain this piece as a separate label $F$ in a finite grouping as above, then approximate that whole partition. The largest open connected polygonal face of the label $F_n$ converges in $L^1$ to $F$. Indeed if its complement within $F_n$ stays of area at least $\delta>0$ on a subsequence, reduce $\delta$ so $|F_n|>2\delta$. Group the faces into two subfamilies of areas bounded below: take a largest face if it has area $\ge\delta/2$, otherwise collect faces until their area first reaches $\delta/2$. Their perimeters add and are bounded. BV compactness and lower semicontinuity give a nontrivial two-part split of $F$ whose relative perimeter sum is at most $P(F;Q)$, hence equal, a contradiction.
* **Closing a width gap.** For the specified coordinate, say $x$, let $s_n$ be the width of that connected polygonal face. Then $\liminf s_n\ge s$ because any fixed positive-area portions near the essential extremes survive in $L^1$. Choose interior points with coordinates arbitrarily close to its left and right extremes. Extend the face to both side walls by two horizontal rectangles of vanishing thickness overlapping those interior points in open sets, overwriting the labels inside. Their total horizontal length can be taken at most $1-s_n+o(1)$, their area $o(1)$. Newly created interfaces lie on their perimeters, adding at most $2(1-s_n)+o(1)$ to $L_n$. The modified partition has cap at most $A_n+o(1)$ and a connected polygonal face with positive contacts on both walls. This construction is only for a necessary estimate and need not preserve exact masses. Applying (9) with varying cap gives $L+2(1-s)\ge\min\{4.245,\Lambda\}>4.2447$, also for an original countable partition since finite grouping did not increase $L$. Positive trace on both opposite walls would force essential width one. This proves (1) with slack even after taking an infimum.

Existence of an equal-area minimizer follows independently by finite-label BV compactness on $Q$ and lower semicontinuity, though the preceding estimates do not require it.

## 5. Turning the root budget into discard bounds

We include the scalar minimizations to specify what (2) controls, particularly when several small pieces belong to one label.

For numbers of sum $T$ capped by $M>0$, the minimum sum of square roots is
$$
 k\sqrt M+\sqrt{T-kM},\qquad k=\lfloor T/M\rfloor .
$$
For a finite list, transfer from the smaller of two partially filled entries to the larger until one hits $0$ or $M$; concavity cannot increase the sum. In the countable case first group a tail of sum at most $M$. Thus with largest fraction $M_i=1-s_i$ in label $i$, its excess over one is at least
$$
 \phi(s_i)=k\sqrt{1-s_i}+\sqrt{1-k(1-s_i)}-1,
 \qquad k=\left\lfloor\frac1{1-s_i}\right\rfloor .
$$
This is continuous and concave on each interval between successive $1-1/k$. Write $f(s)=\sqrt s+\sqrt{1-s}-1$; it equals $\phi(s)$ on $[0,1/2]$. Also the excess is at least $1/\sqrt{M_i}-1$ by $x\le\sqrt{M_i}\sqrt x$ for each entry. Hence $M_i>16/49$, and $M_i\le1/2$ costs at least $\sqrt2-1$, too much for two labels.

After keeping the ten leaders, list all remaining fractions in decreasing order as $v_1,v_2,\ldots$, padding with zeros. To disprove a strict tail bound $z_r<aT$, suppose $\sum_{j>r}v_j\ge T$. We may arrange equality by transferring excess from this tail back to the leaders of its own labels. Retain a prefix and, if necessary, one partial entry of the tail; this preserves order and cannot increase the root sum by concavity (or by the same inequality and a limit for countably many entries). All $s_i$ and $v_j$ in that test then refer to the modified list.

**No extra retained.** Take $T=.70$. If all $s_i\le1/2$, concavity gives $\sum f(s_i)\ge f(1/2)+f(.20)$. If some $s\ge1/2$, the remaining $s_i$ have sum $\le.20$, so $q\ge\phi(s)+f(T-s)$. Test the endpoints $1/2,2/3,T$ by piecewise concavity. All bounds exceed $3/4$, proving $z_0<.07$.

**One extra.** Take $T=.335$, $x=v_1\le1/2$, $\tau=2-\sqrt2$. Merging a remaining fraction $v$ into its current leader $M\ge v$ saves
$$
 \sqrt v+\sqrt M-\sqrt{M+v}\ge\tau\sqrt v.
$$
After these mergers the excess is $f(x)$. If $x\le T/2$ we have $q\ge f(x)+\tau T/\sqrt x$, decreasing there since $x<\tau T$. If $T/2\le x\le1/3$, use the cap $x$ on the other fractions: $q\ge f(x)+\tau(\sqrt x+\sqrt{T-x})$. Test endpoints by concavity. If $1/3\le x\le1/2$, let $y$ be the total of the other nonleaders in its label. Then $0\le y\le1-2x\le T$ and
$$
 q\ge\sqrt x+\sqrt y+\sqrt{1-x-y}-1+f(T-y).
$$
Indeed at least $\sqrt y$ comes from its own remaining nonleaders, while the other labels have total outside leaders $T-y\le1/2$. By concavity in $y$ test $0,1-2x$; after either substitution test $x=1/3,1/2$ by concavity. All lower bounds exceed $3/4$.

**Two or more extras.** All tests below have $T<.3$ and $(r+1)T<1$. Set $t_0=v_{r+1}$, so $0<t_0\le T$, and $S=\sum_i s_i<.70$ by the zero-extra result. By concavity
$$
 \sum_i(\sqrt{1-s_i}-1)\ge\sqrt{1-S}-1.
$$
In this auxiliary list transfer from each of the first $r$ fractions into the pooled mass $1-S$, leaving $t_0$ at each. This does not increase the root sum: for $u,v\ge t_0$ we have $\sqrt u+\sqrt v\ge\sqrt{t_0}+\sqrt{u+v-t_0}$, and $1-S>.3\ge t_0$. The remaining tail has cap $t_0$. Thus
$$
 q\ge (k+r)\sqrt{t_0}+\sqrt{T-kt_0}+\sqrt{1-T-rt_0}-1,\qquad k=\lfloor T/t_0\rfloor .
$$
On each $[T/(k+1),T/k]$ the displayed branch is concave, agreeing across endpoints. It suffices to test
$$
 (k+r)\sqrt{T/k}+\sqrt{1-T-rT/k}-1
$$
for $1\le k\le r$, since both terms are nondecreasing for $k\ge r$. The pairs $(r,T)=(2,.09),(3,.055),(4,.04),(5,.031),(6,.026)$ all give bounds $>3/4$.

Finally take $T=1/(6r)$ for $r\ge3$. For $k\ge3$ the last expression is at least $2/\sqrt6+\sqrt{1-2/18}-1$ by AM–GM. For $k=1,2$ both terms are minimized at $r=3$ on this range. These three tests again give $>3/4$, finishing the proof.

## Replay

In the packet directory use Python 3.10+ and the standard library:

```bash
set -eo pipefail
python3 -IB verify.py | diff -u verify.txt -
```

The [checker](verify.py) uses integer square-root brackets on a $10^{-16}$ grid and rational alternating-series brackets with $\pi=16\arctan(1/5)-4\arctan(1/239)$ and $\arcsin(3/5)=2\arctan(1/3)$. It checks the scalar margins and cap endpoints only; the geometric and BV parts of the proof are analytic. The [construction](rational.md) has a separate replay.
