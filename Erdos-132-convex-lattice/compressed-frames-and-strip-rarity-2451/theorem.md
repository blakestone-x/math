# Compressed distance records, partial symmetries and rare distances in strips

Let $S$ be a set of $n$ distinct sites in the Euclidean plane. Let $D$ count the distinct positive distances, not the diameter, and $K$ count the distances occurring on between one and $n$ unordered pairs of **all of** $S$. In this note $\gg,\ll$ allow constants depending only on the fixed density and size bounds in the hypotheses. All assertions with such bounds hold for all sufficiently large $n$.

**Geometric conclusion.** If at least $\rho n$ sites, $\rho>0$ fixed, form a chain on which both coordinates in some orthonormal coordinate system are nondecreasing, then
$$
                              K\ge n^{1-o(1)}.                 \tag{1}
$$
In particular this holds if at least $\rho n$ sites are in a strip of width at most $W$ times the minimum separation of $S$, for fixed $W\ge0$. The remaining sites are unrestricted. We require neither strict convexity nor a common line. The exponent notation means $K\ge n^{1-\eta}$ eventually for every fixed $\eta>0$.

Here is the more general sufficient condition. A **frame** is an ordered triple $a=(a_1,a_2,a_3)$ of distinct sites. Its **record** at a pin $p$ is
$$
                F_a(p)=(|p-a_1|^2,|p-a_2|^2,|p-a_3|^2).
$$
Pins may be frame sites. A family has **compressed records** if it consists of $\gg n$ distinct frames, each with a test set $X_a\subset S$ of $\gg n$ pins, and
$$
                  \left|\bigcup_a F_a(X_a)\right|\ll n.        \tag{2}
$$
The frames need not be disjoint and the test sets may differ. For a circle of center $o$ and radius $r>0$ identify the plane with $\mathbb C$ and call $(x-o)/r$ the unit direction of a site $x$ on it.

**Structural theorem.** Under (2) with the stated frame and pin counts, at least one of the following holds:
* a line contains $\gg n$ sites;
* some $A\subseteq S$ has $|A|\gg n$ and $|A+A|\ll |A|$;
* on one circle the unit directions of $\gg n$ sites form a set $U$ with $|UU|\ll |U|$.

If all frames are noncollinear, the last two alternatives alone suffice. No distance-budget assumption is needed for this classification. Each alternative implies (1).

**Background.** The use of consecutive three-anchor profiles, their affine matching equations, and normalization by motions is related to [Cinna Davis, *The regular-polygon threshold for intervertex distances*, §§1–2](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/), [1989, weighted profiles and normalized frames](https://github.com/blakestone-x/math/blob/89ad05f3e48b99dab0971e5f6ee37bd8dc639fcd/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/theorem.md), and [1997, two consecutive anchors](https://github.com/blakestone-x/math/blob/12f272a9a3bf7acf19982f1d241a8b80080699d9/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md). Here translations can be plentiful, and the five-pin argument does not require a bound for sites on conics.

[Mansfield and Passant, *A structural theorem for sets with few triangles*, Theorem 1.6 and §§2–5](https://arxiv.org/pdf/2206.09740#page=4) already connect rich rigid motions to high additive energy or translated multiplicative energy with a rich circle. We give an alternative argument for the particular two-set, at-least-threshold form below, using two applications of the Guth–Katz motion bound. This avoids relying on a change of convention for exact versus at-least richness. No priority claim is made.

## 1. Five common pins control the number of shapes

An ordered shape means congruence respecting the three positions, allowing reflection. Suppose the frame and pin counts in (2) hold. Retain a subfamily of size $m\asymp n$ all of one type, collinear or noncollinear, discarding extras if needed. Each record has at most two preimages for a fixed frame by the first two circles, since their centers are distinct. Thus $P_a=F_a(X_a)$ has size $\gg n$. By Cauchy–Schwarz,
$$
      \sum_{a,b}|P_a\cap P_b|\ \ge\
      \frac{(\sum_a|P_a|)^2}{|\bigcup_a P_a|}\ \gg n^3.
$$
Hence a template $a$ has $\gg n$ partners $b$ with $|P_a\cap P_b|\gg n$: its row sum can be taken $\gg n^2$ and each entry is at most $n$.

**Collinear frames.** Write $a_2=a_1+v$, $a_3=a_1+t v$, where $v\ne0$ and $t\notin\{0,1\}$. For records $(r_1,r_2,r_3)$ the differences $(u,w)=(r_2-r_1,r_3-r_1)$ satisfy
$$
             w=t u+t(t-1)|v|^2,\qquad
             u=|v|^2-2v\cdot(p-a_1).
$$
Coinciding difference lines for $a,b$ fix both $t$ and $|v|^2$, giving the same ordered shape. Otherwise the common records force the intersection to be a single point, so $u$ is fixed. The distinct common records then give $\gg n$ distinct template pins on one line. Thus either the line alternative holds or there are $\gg n$ congruent frames.

**Noncollinear frames.** Each shared record has one template pin, since subtracting the first squared distance from the other two gives an invertible affine function of the pin. For each partner $b$ above we have $\gg n$ such template pins. There are therefore five distinct template pins whose records all occur for each of $\gg n$ partners: count incidences of partners with five-subsets of their matched template pins, at least a constant times $n^6$, against at most $n^5$ five-subsets.

For each of these partners the matching pin $y$ of a template pin $x$ is given by
$$
                              y=Hx+t
$$
for an invertible real $2\times2$ matrix $H$ and vector $t$ depending on the partner. Indeed the two differences of squared-distance equations uniquely determine this affine map, and both difference equations hold **identically** in $x$ after this substitution.

If three of the five chosen pins are collinear, restrict
$|Hx+t-b_1|^2-|x-a_1|^2$ to their line, parametrized by unit speed. The resulting polynomial of degree at most two vanishes at three different parameters, so its quadratic coefficient is zero. Thus $H$ sends the unit line direction to a unit vector. The map on this line is isometric, so a rigid motion puts the three image pins back at the three template positions. After that normalization, the distances to the first two of those pins give at most two choices for each $b_i$. There are at most eight ordered shapes.

Otherwise no three chosen pins are collinear. For $\widehat x=(x_1,x_2,1)^T$ consider the five evaluations $V\mapsto\widehat x^T V\widehat x$ on real symmetric $3\times3$ matrices. They are independent: to isolate any one pin, pair the other four into two pairs and multiply the two affine line equations. That quadratic vanishes at the four but not the chosen pin. Their joint kernel therefore has dimension one; take a nonzero generator $V$. It is nonsingular: by diagonalizing a singular nonzero real quadratic form in three homogeneous variables its projective zero set is contained in two lines or a point, which cannot contain these five pins.

Set $B_i=[H\mid t-b_i]$ and $A_i=[I\mid -a_i]$, both $2\times3$ matrices. The symmetric differences $B_i^T B_i-A_i^T A_i$ are the same for all $i$ by the identical subtracted equations; equality of the quadratic polynomials on $(x_1,x_2,1)$ implies equality of their symmetric matrices. This common difference vanishes as a form on the five pins, hence equals $\lambda V$. In particular
$$
                      \det(A_1^T A_1+\lambda V)=0
$$
because $B_1$ has at most rank two. This cubic has leading coefficient $\det V\ne0$, so there are at most three possible real $\lambda$. Each fixes the three Gram matrices $B_i^TB_i$, including $H^T H$ and $H^T(t-b_i)$. These determine one ordered shape: for two realizations $H' H^{-1}$ is orthogonal and sends each $t-b_i$ to $t'-b_i'$. This gives at most three ordered shapes in this case.

By pigeonholing, unless the line alternative was already obtained, there is now a family of $\gg n$ congruent ordered frames.

## 2. From one shape to many motions

Take one reference frame of the common shape. Among its congruent copies retain $\gg n$ with the same orientation sign and choose the template from those retained. Thus a direct (orientation-preserving) isometry $g_a$ takes the template to each retained frame in order. For collinear copies a direct motion matching the first two anchors automatically matches the third, even if the original comparison used a reflection. Distinct frames give distinct motions. Put
$$
                     Y=\bigcup_a g_a^{-1}(X_a).
$$
Each point of $Y$ has a template record in the union in (2), and at most two points yield one such record, even for a collinear template. Hence $|Y|\ll n$. Each motion $g_a$ maps $\gg n$ points of $Y$ into $S$. These are actual plane isometries, not permutations defined only on the frame line.

## 3. A two-set inverse bound for partial motions

We prove the following independently of records: if $|Y|\le Cn$ and at least $\alpha n$ distinct direct plane motions each map at least $\beta n$ points of $Y$ into $S$, for fixed $C\ge1$ and $0<\alpha,\beta\le1$, then the additive or circle alternative in the structural theorem holds. If arbitrary isometries are allowed, keep the larger orientation class and in the reversing case replace $Y$ by its image under a fixed reflection and precompose the motions with that reflection.

Use [Guth and Katz, Proposition 2.5](https://arxiv.org/pdf/1011.4105#page=7): for a set of $N$ distinct planar points, at most $C_G N^3/k^2$ direct motions map at least $k$ of them back into the set, $2\le k\le N$. This includes translations, rotations and the identity, with no exclusion of collinear point sets or motions preserving a line. We use the stated motion bound, not a subfamily obtained by omitting translations in a line parametrization.

**Quotients and energy.** Take a family $\Gamma$ of $m=\lceil\alpha n\rceil$ such direct motions, and set $Y_g=Y\cap g^{-1}(S)$. Cauchy–Schwarz yields
$$
        \sum_{g,h\in\Gamma}|Y_g\cap Y_h|
                    \ge \frac{m^2\beta^2 n}{C}.
$$
Write $a=\beta^2/(2C)$. Since each overlap is at most $n$, at least $a m^2$ ordered pairs have overlap at least $an$. For each of them $gh^{-1}$ maps at least $an$ sites of $S$ into $S$ by using $h(Y_g\cap Y_h)$. The restricted products in $\Gamma\times\Gamma^{-1}$ thus take at most $C_G n/a^2$ values by the motion bound with $k=\lceil an\rceil$. The full product energy is at least
$$
  \#\{(g,h,g',h')\in\Gamma^4:gh^{-1}=g'h'^{-1}\}
                   \ \ge\ \frac{a^4m^4}{C_G n}\ \gg m^3 .
$$

Use [Tao, *Product set estimates for non-commutative groups*, Theorem 5.4(i),(ii) to (iv)](https://arxiv.org/pdf/math/0601431#page=17) with $A=\Gamma,B=\Gamma^{-1}$ in the subgroup generated by $\Gamma$ with the **discrete** topology and counting measure. This group is countable, all subsets are open, and the two sets have equal size $m$. Both the energy and the restricted-product hypotheses were just established at constant scale. We obtain a finite symmetric set $H$ of direct motions and a motion $x$ with
$$
                  |H|\asymp n,\qquad |\Gamma\cap xH|\gg n,
                  \qquad |H^j|\le L^{j-1}|H|\quad(j\ge1),       \tag{3}
$$
where $L\ge1$ is bounded in terms of $C,\alpha,\beta$. Indeed [Definition 3.8](https://arxiv.org/pdf/math/0601431#page=7) gives $H^2\subset XH$ for $|X|\le L$, so $H^j\subset X^{j-1}H$. Symmetry implies the identity is in $H^2$; we need not require it in $H$.

**Translation fibers.** Write $\pi(g)$ for the rotation part of a direct motion, $t_v$ for translation by $v$, and
$$
        R=|\pi(H)|,\qquad T_j=\{v:t_v\in H^j\},\qquad T=T_6,\quad M=|T|.
$$
One rotation fiber of $H$ has at least $|H|/R$ elements. Dividing on the right by a fixed one in the fiber gives that many different translations in $H^2$. Conversely take one representative $h_r\in H$ for each $r\in\pi(H)$. All products $t_v h_r$ for $v\in T_j$ and these $R$ representatives are distinct, and lie in $H^{j+1}$. Consequently
$$
           M\ge |T_2|\ge |H|/R,\qquad
           R|T_j|\le |H^{j+1}|\le L^j |H|.                    \tag{4}
$$

**Commuting case.** If all members of $H$ commute and some has nonidentity rotation part, it has a unique fixed point $o$. Every other member fixes $o$ by commutation. Among the $\gg n$ motions in $\Gamma\cap xH$ some single $y\in Y\setminus\{o\}$ is accepted by $\gg n$ motions (that is, $g(y)\in S$), by counting incidences and losing at most one point per motion. The images are distinct because rotations about $o$ are determined by the image of a noncentral point. They lie on a positive-radius circle centered at $x(o)$; their unit directions are in a fixed unit multiple of $\pi(H)$. Thus $|UU|\le|\pi(H^2)|\le|H^2|=O(n)$, as needed. If all members are translations then $R=1$ and we proceed directly to the bounded-$R$ case below.

**Noncommuting case.** Choose noncommuting $u,v\in H$. Their commutator $uvu^{-1}v^{-1}$ is a nonidentity translation $t_w\in H^4$, since the rotation group of the plane is abelian. Each $h\in H$ gives
$$
                       h t_w h^{-1}=t_{\pi(h)w}\in H^6.
$$
Since $w\ne0$, distinct rotations give distinct vectors, so $R\le M$. With (4) this gives $M\ge\sqrt{|H|}$, which tends to infinity.

We now show $R$ is bounded by a constant, using the motion bound a second time, on the **translation vectors** $T$. For $r=\pi(h)$,
$$
       rT\subset T_8,\qquad T-rT\subset T_{14},\qquad
       |T_{14}|\le L^{14}|H|/R\le L^{14}M.                    \tag{5}
$$
The first inclusion is conjugation by $h$; the second uses symmetry. Put $B=L^{14}$. For each fixed $r$ the $M^2$ ordered pairs $p,q\in T$ give at most $BM$ shifts $b=q-rp$. Shifts with fewer than $M/(2B)$ representations account for at most half the pairs. Each shift has at most $M$ representations, hence at least $M/2$ distinct shifts give direct motions $p\mapsto rp+b$ with at least $M/(2B)$ matches in $T$. These motions are distinct across different rotations as well. Guth–Katz with $N=M$ and $k=\lceil M/(2B)\rceil\ge2$ now gives
$$
                     RM/2\le4C_G B^2 M .
$$
Thus $R=O(1)$, including when the rotations generate a finite cyclic group.

**Bounded-$R$ case.** By (3), $\gg n$ motions $g=xh\in\Gamma\cap xH$ have the same $\pi(h)$. By averaging over $Y$, a common $y\in Y$ is accepted by $\gg n$ of them. These images form a set $A\subseteq S$ of $\gg n$ distinct sites because the linear parts agree. For a fixed one $g_0=xh_0$ of the accepting motions,
$$
                 g(y)-g_0(y)\in\pi(x)T_2
$$
since $hh_0^{-1}$ is a translation in $H^2$. Hence $|A+A|\le|T_2+T_2|\le|T_4|=O(n)$ by (4). This completes the inverse bound and the structural theorem.

## 4. Equivalent motion and triangle tests

One can also state §3 as an equivalence, at the scale of fixed positive constants. Each of the following implies the others, with changes in the constants:

1. The two-set hypothesis of §3 holds for some $Y$.
2. The additive or circle alternative holds (the line alternative on its own is **not** included).
3. There are $\gg n$ direct motions that each send $\gg n$ points of $S$ into $S$.
4. There are $\gg n^4$ ordered pairs of ordered triples of distinct sites of $S$ related position by position by a direct motion. Collinear ordered triples are allowed.

We proved 1 implies 2, and 3 implies 1 by $Y=S$. For 2 implies 3, in the additive case $|A-A|\le|A+A|^2/|A|$: for each difference fix a representation $u-v$ and send that difference together with $w\in A$ to $(u+w,v+w)$. This is injective. Thus the $|A|^2$ ordered pairs supply $\gg n$ translations each matching $\gg n$ sites by the same averaging as in (5). In the circle case use the identical injection with quotients and products of unit directions; the maps are rotations about the circle center.

For a direct motion $g$ write $r_g=|S\cap g(S)|$. The count in 4 equals
$$
                \sum_{g:r_g\ge3} r_g(r_g-1)(r_g-2)
$$
because two distinct ordered sites and their images uniquely determine a direct motion if one exists. Thus 3 implies 4. For 4 implies 3, the contribution from $r_g<\delta n$ is at most
$$
       \sum_{k=3}^{\lfloor\delta n\rfloor}3(k-1)(k-2)
                       \#\{g:r_g\ge k\}\ \le\ 3 C_G\delta n^4
$$
by telescoping and Guth–Katz. Choose $\delta>0$ small relative to the lower bound in 4. Since each summand for a motion is at most $n^3$, this leaves $\gg n$ motions with $r_g\ge\delta n$.

Conversely to the construction of §2, test 3 supplies compressed records. Take a subfamily of $\asymp n$ motions from test 3. Each maps $\gg n^3$ ordered triples of distinct sites back into $S$. Some one template triple is therefore mapped back by $\gg n$ motions. Its images are distinct frames; for motion $g$ use $S\cap g(S)$ as the pins. All records belong to the original template's records on $S$, a set of size at most $n$. Thus when no line has a positive fraction of the sites (maximum line population $o(n)$), the compressed-record condition is equivalent, along such a sequence, to these tests.

In particular $O(n^2)$ possible ordered side-length triples among all ordered triples of distinct sites suffice for 4: each side-length triple gives at most two direct congruence classes, and Cauchy–Schwarz applies to $n(n-1)(n-2)$ triples. This implication is not a converse about the number of distinct triangle classes. The triangle-energy route is related to the one in Mansfield–Passant cited above.

## 5. From structure to global rarity

If $K\ge n/4$ then (1) already holds. Otherwise $D\le K+\binom n2/(n+1)<3n/4$ by the full pair budget.

* A line with $\gg n$ sites is incompatible with that budget for large $n$ by [2437, the four-fifths line bound](https://github.com/blakestone-x/math/blob/8957814d251b019cbee4fd84d3bef0ef4f71930c/Erdos-132-convex-lattice/four-fifths-heavy-line-threshold-2437/theorem.md), with its fixed deficit parameter $1/4$.
* A circle with $\gg n$ sites exceeds $n^{3/4+1/8}$ eventually. With $D\le n$, [1799, (1)](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) gives $K\ge(n-1)/2-O(n^{2/3})$ by using at least one occupied shell and dropping the nonnegative imbalance. This too contradicts $K<n/4$ eventually. The extra angular doubling is not required for this step.
* In the additive case apply [2450, the bounded-doubling corollary](https://github.com/blakestone-x/math/blob/926784c776c9f99998a0b685332ce69d1ca506e1/Erdos-132-convex-lattice/structured-core-global-rarity-2450/theorem.md). Its hypotheses require a subset of size at least $n^{1-o(1)}$ in the real plane with fixed doubling bound, which holds since $|A|\gg n$ and $|A+A|\ll |A|$. It gives (1) in **all** of $S$, not just for the core.

Thus (2) suffices for (1), as does any one of the tests of §4. The argument does not assume that the extra sites avoid lengths seen within the core.

## 6. Monotone chains and fixed-width strips

Suppose we have a chain of $m\ge\rho n$ sites as in the geometric conclusion. We may assume $D\le n$, since otherwise the pair budget gives $K>n/2$. List the distinct positive squared distances of the full set in increasing order and use their ranks $1,\ldots,D$.

Set $q=\lfloor m/6\rfloor\ge\rho n/12$ for large $n$. Take the first $3q$ chain sites as $q$ disjoint consecutive ordered triples and the last $3q$ sites as test pins. For a fixed **chain** pin in the latter block the squared distances to the first block strictly decrease along it: both nonnegative coordinate differences to the pin are nonincreasing, and at least one strictly decreases at every step. This does not use monotonicity from any exterior pin.

For each of the $q$ triples let its width at this pin be its first rank minus its last. These widths sum to at most $D$ by telescoping along that strictly decreasing list. With $J=\lceil24/\rho\rceil$, at most $n/J\le q/2$ triples have width greater than $J$. At least $3q^2/2$ triple-pin pairs have width at most $J$, so at least $q/3$ triples each have at least $3q/4$ good pins: if $t$ triples met that threshold then the total would be at most $3qt+(3q/4)(q-t)$.

Use these triples and just their good pins. There are at most $D(J+1)^2$ possible records, since the first rank fixes the first label and the other two ranks are in the interval from that rank minus $J$ to that rank, inclusive. The full-set rank list fixes all three labels. This gives (2), proving (1) for the chain.

Finally, write $\Delta>0$ for the minimum separation of $S$. Rotate coordinates so the given strip is horizontal and partition it into $\lfloor 3W\rfloor+1$ parallel substrips of equal width, assigning boundaries once. Each has width strictly less than $\Delta/3$, including when $W=0$. Some substrip contains at least $\rho n/(\lfloor 3W\rfloor+1)$ sites. Two distinct sites there satisfy $|\Delta y|<\Delta/3$ and $|\Delta x|>|\Delta y|$ by separation. Order them by increasing $x$. After the $45^\circ$ rotation
$$
                  (x,y)\mapsto ((x-y)/\sqrt2,(x+y)/\sqrt2),
$$
both coordinates increase. The chain conclusion applies.

**Limits and checks.** The density and strip-width factors here are fixed, not allowed to tend to zero and infinity respectively. We do not show that every low-distance set has compressed records or many rich motions, and do not settle unrestricted [Erdős problem 132](https://www.erdosproblems.com/132). References were checked on 2026-12-13. Run `python3 verify.py` and compare with `replay.txt` for exact finite diagnostics. They are not a substitute for the arguments or the cited theorems.
