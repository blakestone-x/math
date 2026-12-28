# Three reflections and pinned distances in a union of pieces

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Consecutive chords](arcs.md) · [Piecewise pins](../block-pins.md) · [Checks](check_chord_triangles.py) · [Output](chord-triangles-results.txt)

## 1. Results

Let $P$ be any set of $n$ distinct points of the real plane. Write $L=\log(2n)$, let $D_x(P)$ count positive distances into $P$ from $x$, and put $S(P)=\sum_{x\in P}D_x(P)$. Suppose $P$ is partitioned into $m$ sets $A_i$, where
$$
 H\ge\max(2,L),\qquad |A_i|\ge n/H,\qquad |A_i-A_i|\le H |A_i|.
$$
We propose the following improvement to [Piecewise pins](../block-pins.md) (B). For every fixed $\eta\in(0,1)$,
$$
 \boxed{\quad S(P)\gg_\eta \frac{n^2}{\sqrt m}
       \quad\text{or}\quad
       \exists B_0\subseteq P,\quad |B_0|\ge(1-\eta)n,\quad
                       |B_0-B_0|\le nH^{5403}.\quad}                       \tag{1}
$$
The earlier estimate used $m$ in the denominator and retained at least half the points in the second alternative. In particular a sequence with $S(P)=o(n^2/\sqrt L)$ that can be partitioned into $O(L)$ pieces with $H=L^{O(1)}$ must have a subset of size $(1-o(1))n$ with polylogarithmic doubling. The elementary implication does not assume any recent general distance preprint.

There is also a geometric result **without a partition**. Use complex coordinates. For a line $\ell$ write $\xi_\ell=v/\bar v$ for any nonzero vector $v$ along it. This encodes its unoriented direction. The sufficient bisector moment tests of [Consecutive chords](arcs.md) (A) still work after **omitting every axis** with direction in a set $T$ satisfying
$$
                            |T\bar T T|=o(n).                             \tag{2}
$$
Here $T\bar T T=\{\alpha\bar\beta\gamma:\alpha,\beta,\gamma\in T\}$. In particular any $o(n^{1/3})$ directions may be omitted, and so may a coset of a finite subgroup of the unit circle of size $o(n)$. For the full cubic moment test of A one can omit even $O(n^{1/3}L^{1/3-\epsilon})$ arbitrary directions for fixed $\epsilon>0$. Section 3 specifies the tests. The proof counts many ways to express an arm direction as a product of three reflection phases.

For (1), two obstructions in the argument of B require separate treatment. An ordered base may have one pin in each piece. This allows $m$ pins, and the crossing lemma of A gives a square-root loss. On the other hand, the projection bounds of B leave a bounded number of exceptional directions per triple of pieces. Merely adding up their costs also loses a factor $m$. We use (2) to handle all of them at once. Section 4 proves a refinement in which the number of pieces may be replaced by a smaller statistic of individual bisectors.

## 2. Counting triangles of chords

Take sets $X,Y$ of size at most $n$ and a family $\mathcal A$ of nonzero arms $(x,y)\in X\times Y$. Count the circles about each $x$ through its selected targets, writing
$$
                       M=\sum_x D_x(\mathcal A)=\rho n^2 .
$$
Assume $|\mathcal A|\ge\delta n^2$ for a fixed $\delta>0$. Use the circular order on each such circle.

**Few prescribed arm directions.** For any set $F$ of $s\ge1$ directions, the number of selected arms whose own direction lies in $F$ is
$$
                       O(n^{3/2}\sqrt{s}+n\sqrt M).                       \tag{3}
$$
Indeed count lines through the two endpoints using $X\cup Y$. Lines with at most $U$ points contribute at most $nsU$, since through each pin there is one line per direction. For $2\le U\le\sqrt n$ the sum of the squared line populations between $U$ and $\sqrt n$ is $O(n^2/U)$ by the real Szemerédi–Trotter theorem as in A §2. Lines above $\sqrt n$ have total population $O(n)$. Pins with $D_x(\mathcal A)>\sqrt M$ cost at most $n\sqrt M$ arms altogether. At the remaining pins each line costs at most $2\sqrt M$ arms, since a circle meets it at most twice. This proves (3) on taking $U=\sqrt{n/s}$ when $s\le n/4$. Otherwise the trivial bound suffices.

For a positive integer $j$, consider circles with at least $4j$ selected targets. From each source $y$ take $z$ at step $d$ and then $w$ a further $e$ steps counterclockwise, with $j\le d,e<2j$. The targets are distinct. Each choice gives three directed comparisons
$$
                        (y,z),\qquad (z,w),\qquad (y,w)
$$
at the same pin. The first two have steps in $[j,2j)$ and the third in $[2j,4j)$. There are at least $j^2(|\mathcal A|-4jM)$ such triangles. A comparison at this pin occurs in at most $2j$ of them, since fixing the first or second comparison leaves $j$ choices, and fixing the third leaves at most $j$ ways to split its step.

Let $\alpha,\beta,\gamma$ be the respective directions of the three perpendicular bisectors. Reflection about a line of direction $\xi$ through $x$ sends the displacement $u$ to $\xi\bar u$. The three reflections in order return $y-x$ to itself, so
$$
                       \frac{y-x}{\overline{y-x}}=\alpha\bar\beta\gamma.   \tag{4}
$$
For fixed $(x,y)$ the representations so obtained are distinct as $(d,e)$ varies. Indeed $\alpha$ recovers $z$ and $\beta$ then recovers $w$.

**Lemma.** For a sufficiently small $c_\delta>0$, suppose $1\le j\le c_\delta/\rho$ and $\rho$ is sufficiently small in terms of $\delta$. Assume either
$$
                 |T\bar T T|\le c_\delta n
              \quad\text{or}\quad |T|^3\le c_\delta n j^2 .               \tag{5}
$$
Then at least $c_\delta n^2j$ distinct comparisons in the two indicated windows have bisector direction **outside** $T$.

To see this, take $F$ to consist of directions with at least $\delta j^2/8$ ordered representations from $T^3$ as in (4). Its size is at most $\min(|T\bar T T|,8|T|^3/(\delta j^2))$. By (3) the arms in these directions number at most $\delta n^2/8$ for small enough constants, with the empty case immediate. Other arms each give at most $\delta j^2/8$ triangles using only $T$. At least $\delta n^2 j^2/2$ triangles therefore have a comparison outside $T$. Divide by $2j$ and reduce $c_\delta$ if necessary.

## 3. Consequences without additive hypotheses

Write $h_\ell=|X\cap\ell|$ and $w_\ell$ for the full number of ordered distinct pairs $y,z\in Y$ reflected across $\ell$. As in A, $s_{yz}(t)$ counts pins $x$ on the bisector for which $|y-z|\le t|x-y|$. For $h_\ell>0$ write
$$
  w_\ell(t)=h_\ell^{-1}\!\!\sum_{\operatorname{bis}(y,z)=\ell}s_{yz}(t),
   \qquad B_\ell(t)=\sum_{\operatorname{bis}(y,z)=\ell}s_{yz}(t)^2 .
$$
For a given $T$ impose the tests below only on the lines in
$$
     \mathcal B_T=\{\ell:\sqrt L\le h_\ell\le\sqrt n/L^{1/4},
                                       \quad \xi_\ell\notin T\}.
$$
Each of the following suffices to give $M\gg_\delta n^2/\sqrt L$ for every dense family of arms, with constants also depending on the test parameters. The statements with little-oh are along sequences as $n\to\infty$.

* Under (2), $w_\ell(1/\sqrt L)\ll Lh_\ell$ when $h_\ell\ge L$ suffices. The bound $w_\ell=O(L^2)$ on the full count there is a stronger sufficient hypothesis.
* For $0\le a<1/2$ put $t=L^{-a}$. It suffices that
  $$
         \sum_{\ell\in\mathcal B_T:\ w_\ell(t)\ge Lh_\ell} B_\ell(t)
                        \ll n^2 L\log(2L),                               \tag{6}
  $$
  assuming either (2) or $|T|^3=O(n L^{1-2a-\epsilon})$ for fixed $\epsilon>0$. At $a=1/2$ use the right side $O(n^2 L)$ and either (2) or $|T|^3=O(n)$.
* With $a=0$ one may use any single bound
  $$
   \sum_{\mathcal B_T} h_\ell^2 w_\ell\ll n^2 L\log(2L),\qquad
   \sum_{\mathcal B_T} h_\ell w_\ell^2\ll n^2 L^2\log(2L),\qquad
   \sum_{\mathcal B_T} w_\ell^3\ll n^2 L^3\log(2L)
  $$
  under the same direction hypotheses as (6). These imply (6) by the pointwise inequalities of A §1. At $a=0$ even $|T|^3=O(n L)$ works with the factor $\log(2L)$ removed from (6) or these three bounds.

Here is the proof. Suppose $\rho\sqrt L\to0$ along a subsequence. For $j$ satisfying (5) and $2j\le c/\rho$, use A §2 on the two windows with losses sufficiently small relative to the lemma. There remain $\gg_\delta n^2j$ comparisons outside $T$ in groups of size $\gg_\delta1/(j\rho^2)$ with the same ordered pair and window. Removing directions preserves whole groups. Each comparison satisfies, with suitable positive constants,
$$
   c/(j\rho^2)\le h_\ell\le C\sqrt{n\rho},\quad
   w_\ell(Cj\rho)\ge c h_\ell/\rho^2,\qquad |y-z|\le Cj\rho |x-y| .
$$
Taking $j=1$ proves the first test. For the moment tests take powers of four $j$ with $Cj\rho\le t$ and $2j\le c/\rho$, reducing $c$ and increasing $C$ as needed. For each such $j$ satisfying (5), give every retained comparison weight $s_{yz}(t)$. Each contributes at least $c/(j\rho^2)$. The windows from distinct powers of four are disjoint, and in total at most $s_{yz}(t)$ comparisons use a given ordered pair. All retained lines lie in the sum in (6) for large $n$, giving a lower bound $\gg_\delta n^2/\rho^2$ per power of four, added over these powers.

Under (2) all these powers qualify. Otherwise start with $j\ge (|T|^3/(c_\delta n))^{1/2}$. The upper cutoff is a fixed positive multiple of $t/\rho$, which grows faster than $L^{1/2-a}$. Thus under the stated hypotheses for $a<1/2$ there are $\gg_{a,\epsilon}\log(2L)$ qualifying powers. For $a=1/2$, or the version $|T|^3=O(nL)$ at $a=0$, there is at least one. This contradicts the corresponding upper bound. The dense-family and graph consequences of A §5 carry over with the same qualifications.

## 4. A refined pin theorem for the partition

We return to the hypotheses of §1. Call a pair of pieces $X,Y$ separated if
$$
                              |X-Y|>nH^{2700}.                             \tag{7}
$$
Use the whole partition to define, for each bisector $\ell$ of points of $P$,
$$
 \begin{aligned}
 r_\ell&=\#\{i:|A_i\cap\ell|=1\},\\
 b_\ell&=\#\{(i,j):\text{exactly one ordered pair of distinct points in }
                   A_i\times A_j\text{ has bisector }\ell\},\\
 \Lambda&=\max\{1,\ \max_\ell\min(r_\ell,\sqrt{b_\ell})\}\le m .
 \end{aligned}                                                            \tag{8}
$$
We claim that every family $\mathcal A$ of at least $\delta n^2$ arms going between separated pieces gives
$$
                          M\gg_\delta n^2/\sqrt\Lambda.                   \tag{9}
$$
In particular, $r_\ell=O(L)$ or $b_\ell=O(L^2)$ at each line suffices for the strong pinned order on these arms. This includes arbitrary switches between the two bounds with $\ell$. For (9) one may assume $H<n^{1/2700}$ since otherwise (7) is impossible.

We prove the following estimate first. For the partition there is a set $T$ of at most $13m^3$ directions such that, apart from $O(n^2 H^{-3})$ triples, every comparison $(x,y,z)$ with $x,y$ in separated pieces and bisector direction outside $T$ satisfies both
$$
 \begin{gathered}
        x\text{ is the only point of its piece on }\operatorname{bis}(y,z),\\
        (y,z)\text{ is the only ordered pair from its ordered pair of pieces}\\
        \text{with this bisector}.
 \end{gathered}                                                           \tag{10}
$$
Here all points are in $P$, $y\ne z$ and $|x-y|=|x-z|$. The estimate holds before any arm or circular-order restrictions.

### Directions witnessing a repetition

Use $d$ for the direction of the difference $y-z$, perpendicular to the bisector. The list $\mathcal D$ of directions needed for failures of (10) has size $O(nH^{17})$. For the pin clause we need only perpendiculars to differences in the same piece. This contributes at most $\sum_i |A_i-A_i|\le nH$.

For the second clause, for each piece $Y$ put $D=Y-Y$. We first show
$$
                E(D)=\#\{u,v\in D:|u|=|v|\}\ll nH^{15}.                   \tag{11}
$$
Use $s_D(d)=|(D-D)\cap d|$, including zero, with $d$ identified with its line through zero. For different $u,v$ of equal norm the vectors $u-v,u+v$ are perpendicular and recover the ordered pair. Therefore
$$
 E(D)\le |D|+\sum_{d:\ s_D(d)\ge2}s_D(d)s_D(d^\perp).
$$
For clarity we give the direction count, using the elementary addition estimates of B §2. For distinct directions $d,e$, the sums on their two lines are all distinct as pairs vary, so $s_D(d)s_D(e)\le |4Y-4Y|\le nH^8$. Thus at most one direction exceeds $\sqrt{nH^8}$. For dyadic $2\le u\le \sqrt{nH^8}$ each direction with $u\le s_D(d)<2u$ gives at least $|Y|/(2u)$ occupied parallel lines of $Y$, since differences in $Y-Y$ also belong to $D-D$. Each of these lines has at least $u$ points of $3Y-2Y$, by translating $(D-D)\cap d$ by a point of $Y$ on the line. This enlarged set has size at most $nH^5$. Szemerédi–Trotter bounds the number of directions in the bin by
$$
     O((n^2H^{10}/u^3+nH^5/u)\,uH/n)
                         =O(nH^{14}/u^2).
$$
There are $O(L)$ bins. This bounds the sum of squares of the nonexceptional $s_D(d)\ge2$ by $O(nH^{15})$. Terms involving the exceptional direction cost $O(nH^8)$ even after including its perpendicular. For the other products use the squares, absorbing $s_D(d^\perp)=1$ into $s_D(d)^2$. This proves (11).

Two different pairs from $Y\times Z$ reflected about the same line give nonzero differences $u\in Y-Y$, $v\in Z-Z$ mapped to each other by the linear reflection. This fixes the direction of the bisector uniquely by $v/\bar u$, and $|u|=|v|$. The number of possible directions for this ordered pair of pieces is at most
$$
                 \sqrt{E(Y-Y)E(Z-Z)}\ll nH^{15}
$$
by Cauchy–Schwarz on norm populations. Summing over $m^2\le H^2$ ordered pairs proves the bound for $\mathcal D$.

### Projection bounds on this list

Fix pieces $X,Y,Z$ containing $x,y,z$ respectively, with (7). Write $s_A(d)=|(A-A)\cap d|$, $t_A(d)=s_A(d^\perp)$ and $\pi_d$ for orthogonal projection. We recall the directional estimates in B §§3–4. With a parameter $K\ge L$ bounding both inverse relative size and difference doubling, one has
$$
       \sum_{d\in\mathcal D}s_A(d)^2\ll nK^9 L+|\mathcal D|                  \tag{12}
$$
after omitting at most one direction, and similarly for $t_A$. For $W$ of size $Q_0$ between 1 and $n^2$ and $p_d=|\pi_d W|$ or $|\pi_{d^\perp}W|$, after at most twelve omissions,
$$
               \sum_{d\in\mathcal D}p_d^{-2}
                         \ll L/Q_0+|\mathcal D|/Q_0^2.                   \tag{13}
$$
These are B (4)–(5), with the unit contributions in (12) explicit. We keep the exceptional directions in a list instead of bounding the triples on each by $|X||Y|$.

If $W=Y-Z$ has size $Q_0\ge nH^{50}$, take $K=H$ and $p_d=|\pi_{d^\perp}W|$. For each $d$ the total number of triples in this direction is at most
$$
                         (nH^4)^2 t_X(d)/p_d .                           \tag{14}
$$
Indeed $y,z$ have a common projection onto $d^\perp$. The difference inequality through the intersection of their projected sets, then B (3), bounds the number of common values by $(nH^4)^2/(s_Y(d)s_Z(d)p_d)$. Each gives at most $s_Y(d)s_Z(d)$ target pairs with at most $t_X(d)$ pins per pair. By (12)–(13) the sum over the reduced list is
$$
       \ll n^2 H^8\sqrt{nH^{17}\cdot H/Q_0}\ll n^2 H^{-8}.                \tag{15}
$$

Otherwise $U=Y\cup Z$ has $|U-U|\le4nH^{50}\le K|U|$ for $K=H^{53}$. Take $W=X-Y$, so $Q_0\ge nK^{50}$, and $p_d=|\pi_d W|$. The second bound in B §4 gives
$$
                           (nK^6)^2 s_U(d)/p_d .                         \tag{16}
$$
Indeed $2\pi_d x=\pi_d(y+z)$. The difference inequality between the projected sets $2\cdot\pi_d X$ and $\pi_d(U+U)$ bounds their intersection by $(nK^6)^2/(t_X(d)t_U(d)p_d)$. Their difference contains $2\cdot\pi_d(X-Y)$, and the two difference sets in the numerator are bounded by translating the perpendicular differences as in B §4. For a common value there are at most $t_X(d)$ pins. Each of the $s_U(d)$ possibilities for $y-z$ determines $\pi_d y$, leaving at most $t_U(d)$ choices of $y$ and then one $z$. This proves (16). Neither (14) nor (16) requires a second pin. Now $|\mathcal D|\ll nK^9$, so (12)–(13) give total
$$
            \ll n^2 K^{12}\sqrt{nK^9 L\cdot L/Q_0}
                        \ll n^2 K^{-6}.                                 \tag{17}
$$

For each ordered triple of pieces put the bisector directions corresponding to the at most thirteen omitted directions in $T$. Summing (15) and (17) over the at most $H^3$ triples proves (10) with its stated error.

### Counting the remaining comparisons

Suppose (9) fails along a sequence, so $\rho\sqrt\Lambda\to0$. For the exceptional directions just obtained we have $|T\bar T T|\le(13m^3)^3=o(n)$ by (7) and $m\le H<n^{1/2700}$. Apply the lemma of §2 with $j=1$. There are $\gg_\delta n^2$ comparisons outside $T$ in the first two windows. Both targets are selected at the pin, so separation holds for the starting arm of every comparison, including those starting at the second vertex of a triangle. After (10) we still have $\gg_\delta n^2$ comparisons.

For any fixed ordered pair $y,z$, these comparisons use at most $r_\ell$ pins where $\ell=\operatorname{bis}(y,z)$. On each $\ell$ at most $b_\ell$ different ordered pairs can occur. Fix a large constant $A$. On lines with $r_\ell\le A\Lambda$ or $h_\ell=|P\cap\ell|\le A\Lambda$, every ordered pair occurs at most $A\Lambda$ times. By the crossing estimate A (3) applied separately to the two windows the cost is
$$
                O\big(n^2(A\Lambda/n+(A\Lambda\rho^2)^{1/3})\big)
                         =o(n^2).
$$
On the remaining lines $b_\ell\le\Lambda^2$ by (8), so the rich-line incidence estimate A §2 gives total cost at most
$$
               \Lambda^2\sum_{h_\ell>A\Lambda}h_\ell
                         \ll n^2/A^2+n\Lambda^2 .
$$
The last term is $o(n^2)$ by the same bound on $H$. Choose $A$ sufficiently large for a contradiction. This proves (9).

To deduce (1), if at least $\eta n^2$ ordered arms join separated pieces, use (9) and $\Lambda\le m$. Otherwise some $X$ has pieces $Y$ with $|X-Y|\le nH^{2700}$ of total size at least $(1-\eta)n$. Any two such pieces satisfy
$$
               |Y-Z|\le |Y-X|\,|X-Z|/|X|\le nH^{5401}
$$
by the difference inequality. Summing over at most $H^2$ pairs proves the second alternative. In particular (9) gives a conclusion on **every dense separated family**, even if many other arms are inside a single piece.

### Moments counting only the singleton contributions

A useful variant of (9) gives $M\gg_\delta n^2/\sqrt L$ for dense separated families if any one of
$$
 \sum_\ell r_\ell^2 b_\ell\ll n^2 L\log(2L),\qquad
 \sum_\ell r_\ell b_\ell^2\ll n^2 L^2\log(2L),\qquad
 \sum_\ell b_\ell^3\ll n^2 L^3\log(2L)
$$
holds. It suffices to sum over $\sqrt L\le r_\ell\le h_\ell\le\sqrt n/L^{1/4}$ and $b_\ell\ge Lr_\ell$.

Indeed, if $\rho\sqrt L\to0$, use the comparisons outside the exceptional directions from §2 at each power of four $j\le c/\rho$. Discard violations of (10) at total cost $O(n^2H^{-3})$. In the two windows discard $h_\ell>C\sqrt{n\rho}$ using A §2, choosing $C$ large. Also discard $r_\ell<R_j=c_1/(j\rho^2)$ by A (3) on the remaining subfamily, since each ordered pair occurs at most $r_\ell$ times. We may use a threshold of $\min(R_j,\sqrt n)$ here. If $R_j>\sqrt n$ this would remove every remaining comparison, already a contradiction for small $c_1$ and large $n$. On the other lines the cost of $b_\ell<c_2 r_\ell/\rho^2$ is at most
$$
      \frac{c_2}{\rho^2}
       \sum_{R_j\le h_\ell\le\sqrt n} h_\ell^2
                \ll (c_2/c_1)n^2 j
$$
by the rich-line estimate. Take $c_2$ sufficiently small after $c_1$. There remain $\gg_\delta n^2j$ comparisons. Give each weight $r_\ell\ge R_j$. Their total over the disjoint windows is $\gg_\delta n^2\rho^{-2}\log(2/\rho)$. A line contributes at most $r_\ell^2 b_\ell$ since each actual triple has a unique step. All remaining lines satisfy the stated summation restrictions for large $n$. On them $r_\ell^2 b_\ell\le r_\ell b_\ell^2/L\le b_\ell^3/L^2$, giving all three claims.

## 5. Conditional application to graphs

Under precisely the extra arithmetic hypotheses and unverified inputs in [B §6](../block-pins.md#6-consequences-for-pin-counts-and-arbitrary-graphs), a positive fraction partitioned as above with $H=L^{O(1)}$ gives
$$
               S(P)\gg \frac{n^2}{\sqrt m+\sqrt L(1+\log L)^C}.            \tag{18}
$$
In the second alternative of (1) apply the cited pin estimate on the one large set, which has log doubling $O(1+\log L)$. The hypotheses there are either bounded-degree algebraic integer coordinates with polynomial conjugate bounds up to similarity, or the specified number of translates of combinations of fixed rank and polynomial coefficient size. This step assumes the complete inputs of B §6, including the stated portions of Price and Zou. They are not proved by the reflection argument.

Within the partitioned fraction this bound is hereditary on fixed positive fractions. Intersect each piece with such a fraction and discard intersections smaller than the size of the fraction divided by $2m$. At least half the fraction survives. The inverse relative sizes and doubling factors still grow at most polylogarithmically, and the arithmetic hypotheses persist with the adjustments in B §6. Thus when $m=O(L^b)$, every fixed positive fraction there has all but $o(n)$ pins seeing at least $n/L^r$ lengths into that fraction, for any $r>\max(b/2,1/2)$. Otherwise apply (18) to the low pins themselves.

Consequently, subject also to [All bridge trees §4](../hinge-transfer/star/all-trees.md#4-consequences-for-weak-pin-hypotheses) and its dense drawing and other inputs, a fixed connected graph with $v$ vertices and $k\ge3$ bridges gives $\gg n^{v-1}/L^{k/2}$ distinct labeled edge-length records on injective drawings whenever
$$
                            b<1+\frac{2}{3(k-2)} .
$$
Indeed this permits $r<1/2+1/(3(k-2))$ in that hereditary condition. The threshold on $b$ doubles the one in B §6. The elementary alternative (1) does not depend on this application.

## 6. Checks and the remaining gap

Run `python3 -I check_chord_triangles.py` with Python 3.10 or later and compare [the saved output](chord-triangles-results.txt). The [script](check_chord_triangles.py) checks reflection products, the injective representations and the comparison multiplicities for consecutive windows. It also checks the direction list from differences, singleton counts and exponent margins. These are finite diagnostics. Neither the asymptotic claims nor the external inputs have been formally verified.

Even (9) permits the sharp-scale obstruction on one large piece of polylogarithmic doubling. For many pieces it leaves a different obstruction. On a single axis many different pieces must supply exactly one pin apiece, and many different ordered pairs of pieces must each supply exactly one reflection. Can these two kinds of uniqueness persist on a positive fraction of consecutive triangles at several step scales? Unrestricted [Erdős 604](https://www.erdosproblems.com/604) remains open here.
