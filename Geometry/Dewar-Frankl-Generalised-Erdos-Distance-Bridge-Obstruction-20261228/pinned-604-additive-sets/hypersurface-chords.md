# A third power in the bisector test from one equation on paired sites

**28 December 2026 · AI-assisted proposed proof for independent review**

[Plane guide](README.md) · [Lift surfaces](lift-surfaces.md) · [Consecutive chords](arcs.md) · [Checks](check_hypersurface_chords.py) · [Output](hypersurface-chords-results.txt)

## 1. Statement

Take $n\ge3$ distinct planar sites $T_x$ with
$$
 D_x=\#\{|T_x-T_y|:y\ne x\},\qquad
 \rho=n^{-2}\sum_x D_x,\qquad B=\{x:D_x\le n/10\},\qquad L=\log(2n).
$$
Consider a second realization $S_x\in\mathbb C^2$ for $x\in B$, with the complex bilinear square $v^2=v_1^2+v_2^2$. Assume

* $(S_x-S_y)^2\ne0$ for distinct labels of $B$,
* $(T_x-T_y)^2=(T_x-T_z)^2$ implies $(S_x-S_y)^2=(S_x-S_z)^2$ for all labels in $B$,
* no complex similarity $S_x=AT_x+b$, $A^{\mathsf T}A=cI$, $c\ne0$, holds throughout $B$.

These are the hypotheses of the [surface estimate](lift-surfaces.md) (LS). Suppose **one nonzero polynomial** of degree at most an integer $d\ge1$ in the four coordinates of $(T_y,S_y)$ vanishes for at least $\delta n$ labels of $B$, with $0<\delta\le1$. Its coefficients may be arbitrary complex numbers. The polynomial can be reducible.

For a physical line $\ell$ put $h_\ell=\#\{x:T_x\in\ell\}$. When $h_\ell>0$ define, as in [Consecutive chords](arcs.md) (AC),
$$
 w_\ell(t)=\frac1{h_\ell}\sum_{x:T_x\in\ell}
       \#\{(y,z):y\ne z,\ \operatorname{bis}(T_y,T_z)=\ell,\
                 |T_y-T_z|\le t|T_x-T_y|\}.
$$
Both statistics use the entire original set. The ordered pair $(y,z)$ has perpendicular bisector $\operatorname{bis}(T_y,T_z)$.

**Proposed bound.** There are absolute positive constants $c,C$ such that if
$$
             \rho\le c\delta/d^3,\qquad H=\frac{\delta^2}{d^6\rho^3},
               \qquad t=C d\rho/\delta,                                    \tag{1}
$$
then there are $\gg\delta n^2$ ordered comparisons $(x,y,z)$ on three distinct labels of $B$ with all the following properties.

* $T_y,T_z$ are on the same positive circle about $T_x$, at counterclockwise separation at most $Cd/\delta$ steps in the **full** circular order. Their chord satisfies $|T_y-T_z|\le t|T_x-T_y|$.
* For $\ell=\operatorname{bis}(T_y,T_z)$,
$$
            \boxed{\quad c H\le h_\ell\le C\sqrt{n d\rho/\delta},
                          \qquad w_\ell(t)/h_\ell\ge c\delta H .\quad}      \tag{2}
$$
* At most one comparison is used per ordered arm $(x,y)$. For each ordered pair $(y,z)$ used, at least $cH$ different pins witness that pair in the retained comparisons.

For fixed $d,\delta$ the lower thresholds in (2) grow as $\rho^{-3}$. The unrestricted argument of AC at bounded step gives $\rho^{-2}$. Here we need a bounded range of steps. We do not assert the third power for step one.

An application is a necessary condition for failure of the sharp sum estimate in [Erdős 604](https://www.erdosproblems.com/604). If $\rho\sqrt L\to0$ and the hypotheses hold for fixed $d,\delta$, on $\gg_{d,\delta}n^2$ comparisons we must have
$$
  h_\ell/L^{3/2}\longrightarrow\infty,\qquad
  w_\ell(L^{-1/2})/(h_\ell L^{3/2})\longrightarrow\infty,\qquad
  w_\ell(L^{-1/2})/L^3\longrightarrow\infty .
$$
Section 5 gives sufficient tests at this scale, and §6 applies them to a single relation on the action of a field embedding and to images of three field parameters.

### Why the dimension goes up by one

An equation on the paired sites need only put them on a complex hypersurface of dimension three. Two measured radii at the same pin usually cut this down to a complex curve. Requiring the first site to be real then leaves a bounded number of real arcs per physical circle, for bounded $d$. They can be drawn in three real dimensions while keeping few targets on the partition zero set. A partition of degree $R$ now gives $O(n^2/R^3)$ pairs within its cells. We can take $R$ proportional to $1/\rho$ for fixed $d,\delta$. Counting short comparisons among those pairs is the source of the third power.

## 2. A projection that works for every partition polynomial

We use two inputs of LS §§1–4. Under our hypotheses a complex algebraic set of dimension at most two and degree $e$ in the four paired coordinates contains at most $O(e\rho n)$ paired labels of $B$. Also a plane algebraic curve of degree $e$ contains at most $O(e\rho n)$ true sites in $B$. The latter follows by taking a low-distance pin away from the centers of circular components and using Bézout. Use the sum of degrees for a union, including lower-dimensional components.

Write $T=(T_1,T_2)$ and use the two null coordinates $U=S_1+i S_2,V=S_1-i S_2$, so the second square is $UV$. Factor the given equation over $\mathbb C$, keeping each factor once. Factors involving only $T$ account for $O(d\rho n)$ sites. Of the other factors, put those depending on $V$ in one group and the rest in the other. Choose a group covering at least $\delta n/3$ sites, possible by (1) for small $c$, and interchange $U,V$ if needed. Thus the product $F(T,U,V)$ in this group is squarefree of degree at most $d$ and **every factor depends on $V$**. Take for $Y$ any $m=\lceil\delta n/3\rceil$ of its labels in $B$. Thus $m\asymp\delta n$ by (1) and $\rho n\ge1-1/n$.

Fix an integer $R\ge1$. There is a real phase $\alpha$ for which the points
$$
                    p_y=(T_{y,1},T_{y,2},\Re(e^{i\alpha}U_y)),
                          \qquad y\in Y,                                   \tag{3}
$$
have at most $C_0 d R\rho n$ members on the zero set of **any** nonzero real polynomial of degree at most $R$. Indeed the same holds on $(T_y,U_y)$ for complex polynomials. None shares a factor with $F$, so the intersection has dimension at most two and degree at most $dR$, giving the assertion by LS.

For each subset of $Y$ of size greater than $C_0dR\rho n$, evaluating all monomials through degree $R$ at $(T_y,U_y)$ thus gives a matrix of full column rank. Replace $U_y$ there by $U_y+\lambda\overline{U_y}$. A nonzero maximal minor at $\lambda=0$ excludes only finitely many values of $\lambda$. Choose $\lambda=e^{-2i\alpha}$ avoiding the exceptions for all these finitely many subsets. The last coordinate in (3) differs from this replacement by a common nonzero scalar. This proves the assertion, without any algebraic hypothesis on $\overline{U_y}$.

### Degeneracies of paired circles

At pin $x\in B$ use the differential operator on the second plane
$$
              \mathcal D_x=(U-U_x)\partial_U-(V-V_x)\partial_V .
$$
For all but at most $d$ pins, $F$ and $\mathcal D_x F$ have no common factor. In fact for an irreducible factor $f$ of $F$, divisibility of $\mathcal D_x F$ by $f$ is equivalent to $f\mid\mathcal D_x f$ by squarefreeness. If this held at two distinct pins $x,x'$, then
$$
 (\mathcal D_x-\mathcal D_{x'})f=
       (U_{x'}-U_x)\partial_U f-(V_{x'}-V_x)\partial_V f
$$
would be divisible by $f$ and thus zero by degree. The commutator of this constant directional derivative with $\mathcal D_x$ also preserves the ideal $(f)$ and likewise kills $f$. It changes the minus sign between the two terms to a plus sign, up to overall sign. Both coordinate differences are nonzero by the nonzero squared separation of the two pins. Thus $\partial_V f=0$, impossible. This excludes at most one pin per factor.

Drop these exceptional pins. At each other pin drop from its targets in $Y$ the sites satisfying $\mathcal D_x F=0$. This costs $O(d^2\rho n)$ per pin by LS and Bézout. In particular, if a product of a true circle and a second circle at this pin lies entirely in $F=0$, **all its arms are charged here**. Even a single true point at which the entire second circle lies in $F=0$ is charged, since $\mathcal D_x$ is tangent to that second circle. This removes the positive-dimensional fibers over individual true sites, including those arising from two-dimensional fibers of the paired distance map.

## 3. Cutting a paired circle into arcs

Consider a remaining pin $x$, a positive physical radius $r$ with targets left, and the common nonzero second squared radius $s$ of those targets. It is common by persistence. Parameterize the physical circle counterclockwise by
$$
 T=T_x+r\left(\frac{1-a^2}{1+a^2},\frac{2a}{1+a^2}\right),\quad a\in\mathbb R,
             \qquad U=U_x+W,\qquad V=V_x+s/W .
$$
The omitted physical point costs at most one label. Clear denominators in $F$ by multiplying by $(1+a^2)^d W^d$, obtaining a polynomial $G_0(a,W)$ of degree at most $4d$. At every remaining target in this chart it is zero with $\partial_W G_0\ne0$, since before clearing denominators $W\partial_W$ of the substitution is $\mathcal D_x F$. If there are no such targets we are done on this circle.

Let $P$ be an arbitrary nonzero real polynomial in the coordinates of (3), of degree at most $R$. We want to group the targets with $P(p_y)\ne0$ into ordered lists on which **all factors of $P$ have constant signs**. Here factors are taken over $\mathbb R$. We claim that, allowing $O(d^2)$ additional individual discards on the circle, there are
$$
                              O(d^3+d^2 R)                                  \tag{4}
$$
lists. When each list is ordered in the increasing chart parameter, the forward intervals between successive targets, without wrapping, cover any given circle position at most $O(d)$ times, counting half-open intervals.

Remove factors depending only on $a$ from $G_0$ and take the squarefree part of what remains, calling it $G$. Exclude the real parameters at zeros of the removed content, the leading coefficient in $W$ of $G$, or the resultant of $G,\partial_W G$ in $W$. This costs $O(d^2)$ individual labels by the distinctness of the physical sites. Indeed the resultant is nonzero by squarefreeness over $\mathbb C(a)$ and has degree $O(d^2)$ by the determinant formula. The polynomial $G$ has positive $W$-degree by the simple root condition.

On each of the $O(d^2)$ remaining real intervals there are at most $4d$ analytic root branches $W=W(a)$, by the implicit function theorem and continuation of simple roots. On any compact subinterval no root escapes to infinity by the leading coefficient condition, and continuation along an interval is single valued once the root is chosen. Each target uses just one branch. The last coordinate in (3) on it is
$$
                  \frac{e^{i\alpha}(U_x+W(a))+
                         e^{-i\alpha}(\overline{U_x}+\overline{W(a)})}{2}.
$$

Count isolated zeros of $P$ on these branches **all together**. Introduce another variable $W'$ and substitute the preceding expression with $W'$ in place of $\overline{W(a)}$ and $W$ in place of $W(a)$. After substitution of the physical coordinates and multiplication by $(1+a^2)^R$ this gives a polynomial $P_*(a,W,W')$ of degree at most $3R$. The system
$$
                 G(a,W)=\overline G(a,W')=P_*(a,W,W')=0
$$
uses coefficient conjugation in the second polynomial. At a real parameter in our intervals, with $W'=\overline W$, the first two equations define locally a single complex analytic curve parametrized by $a$, since both roots are simple. Unless $P$ vanishes identically on that branch over its interval, any zero there is an isolated common point over $\mathbb C$ by analyticity. Different branch zeros give different points. Bézout bounds these isolated points by $O(d^2R)$ even if other curves remain. Equivalently keep just the one-dimensional components of the first two equations cut properly by the last one, using the local simple-root property.

Identically zero branches contain no target with $P(p_y)\ne0$. Cut the others at their zeros. The initial $O(d^3)$ branches plus these cuts give (4). Between cuts every factor has constant sign. On each original parameter interval the lists on any single branch have disjoint interiors in the physical angle, and there are $O(d)$ branches. Using half-open intervals gives the asserted overlap bound also at the endpoints. There is no requirement that labels on other branches occur consecutively with those in one list.

## 4. Partitioning the targets and counting the chords

Take
$$
                R=\left\lfloor\frac{\epsilon\delta}{d^2\rho}\right\rfloor
$$
for a sufficiently small absolute $\epsilon>0$, then take $c$ in (1) sufficiently small compared with $\epsilon$ so $R\ge d$ and $R\asymp\delta/(d^2\rho)$. Use (3) for this $R$. Apply real polynomial partitioning in dimension three as in [Complex circles §4](complex-circles.md), from [Guth–Katz](https://arxiv.org/abs/1011.4105). Use a product $P$ of degree at most $R$ giving open sign classes with at most $C_1 m/R^3$ sites each. For this version, simultaneously bisect up to $2^j$ current classes by one polynomial of degree $O(2^{j/3})$ at stage $j$, retaining strict signs. The sum of these degrees allows $\asymp R^3$ classes. By (3) the omitted zero set costs at most $C_0dR\rho n$ labels.

Take pins in $B$ with $D_x\le 4\rho n$, apart from the at most $d$ exceptions in §2. There are at least $n/2$ such pins since $\rho n\ge 1-1/n$ and (1) holds with small $c$. Start with their arms to $Y$, omitting self-pairs. Make the discards of §§2–3, including the partition zero set. On each remaining paired circle take the ordered comparison between successive labels of each list in §3. The total loss from the starting count, including the last target of each list, is
$$
        O\big(n+dR\rho n^2+d^2\rho n^2+(d^3+d^2R)\rho n^2\big).
$$
Here we use at most $\rho n^2$ physical circles across all pins. With $R\ge d$ this loss is small compared with $mn$ by choosing $\epsilon$ small, then $c$ small. We have $\gg mn$ comparisons using each ordered arm at most once.

### Bounded steps

Sum the counterclockwise step sizes along these comparisons, measured first using the circular orders of just the targets in $Y$ before discards. This sum is $O(dmn)$, by charging each directed interval to the sites from its start up to but excluding its end and using the overlap bound in §3. Measured in the full set the same sum is $O(d n^2)$. The sum of the angles traversed is $O(d\rho n^2)$, since each circle costs $O(d)$ by integration of the overlap bound. Thus we can keep $\gg mn$ comparisons having at once

* step at most $C_2 d$ in $Y$,
* step at most $C_2 d/\delta$ in the full set,
* chord divided by radius at most $C_2 d\rho/\delta$,

by Markov's inequality with sufficiently large $C_2$. For the last bound use that the chord divided by radius is at most the angle traversed.

### Large bisectors and small reflection weights

At a pin, circle and line through the pin, for any fixed step in $Y$ at most two of these arcs can have that bisector. Indeed in angular coordinates with the line at $0,\pi$, the source and its reflected partner have angles $\theta,-\theta$ modulo $2\pi$. Within either open semicircle of sources, the counterclockwise intervals from source to partner are strictly nested so have different step sizes. This is the nesting argument of AC §2. Thus at this pin and line there are $O(d D_x)$ comparisons.

By Szemerédi–Trotter as in AC §2,
$$
             \sum_{h_\ell\ge U}h_\ell\ll n^2/U^2+n
                       \qquad(U\ge2).
$$
For $U=C_3\sqrt{n d\rho/\delta}$ the comparisons on these lines cost
$$
             O(d\rho n(n^2/U^2+n))=O\big((\delta/C_3^2+d\rho)n^2\big).
$$
Choose $C_3$ large and $c$ small, so this is a small fraction of $mn$ and $2\le U\le\sqrt n$.

Every ordered pair $(y,z)$ used lies in a single open sign class, so the number of different such pairs is at most $C_1m^2/R^3$. Set
$$
                            H_0=\eta n R^3/m
$$
with a sufficiently small absolute $\eta>0$. Drop pairs witnessed fewer than $H_0$ times, costing at most $C_1\eta mn$ comparisons. We have $H_0\ge2$ by (1) on reducing $c$ further and using $m\le n$. Every remaining line has $h_\ell\ge H_0$. If $H_0>U$ the surviving comparisons would already contradict the hypotheses.

Use the second rich-line estimate of AC §2,
$$
                \sum_{H_0\le h_\ell\le\sqrt n}h_\ell^2
                            \ll n^2/H_0 .
$$
Lines in this range with $w_\ell(t)/h_\ell<\eta'(m/n)H_0$ cost $O(\eta' mn)$ comparisons by the chord bound, since each line costs at most $h_\ell w_\ell(t)$. Take $\eta'$ sufficiently small. This last deletion keeps or drops a whole ordered pair, so the group size conclusion persists.

Finally, $m\asymp\delta n$ gives $H_0\asymp\delta^2/(d^6\rho^3)$, proving (1)–(2) after adjusting the absolute constants.

## 5. Moment tests

Suppose the hypotheses on the two configurations hold with fixed $d,\delta$ and consider the lines
$$
                L^{3/2}\le h_\ell\le\sqrt n/L^{1/4}.
$$
Use $w=w_\ell(L^{-1/2})$ and $h=h_\ell$ in the following sums on these lines. Any one of
$$
       \sum h^2 w\ll n^2 L^{3/2},\qquad
       \sum h w^2\ll n^2 L^3,\qquad
       \sum w^3\ll n^2 L^{9/2}                                             \tag{5}
$$
suffices for $\rho\gg_{d,\delta} L^{-1/2}$, also allowing dependence on the test constant. One can replace $w$ by the full reflection count $w_\ell(2)$ in any hypothesis. In fact along a failing sequence all the lines of (2) eventually lie in the indicated range and $t\le L^{-1/2}$. They have $h\gg_{d,\delta}\rho^{-3}$ and $w/h\gg_{d,\delta}\rho^{-3}$. Each line supports at most $hw$ retained comparisons. Dividing the three summands by $hw$ gives $h,w,w^2/h$, respectively at least constant multiples of $\rho^{-3},\rho^{-6},\rho^{-9}$. Since there are $\gg_{d,\delta}n^2$ comparisons this contradicts any test in (5).

The same implication follows if every line has $h_\ell\ll L^{3/2}$ or if every line with $h_\ell\ge L^{3/2}$ has $w_\ell(L^{-1/2})\ll L^3$. More quantitatively, if $M$ is the largest collinear population, (2) alone gives
$$
                     \rho\gg\min\big(\delta/d^3,\,
                              \delta^{2/3}/(d^2M^{1/3})\big).             \tag{6}
$$

## 6. Two field applications

Let $w_x$ be the complex coordinates of the true sites in a common direct similarity. Use $K_B$ for the field generated by the normalized complex coordinates and their conjugates, and $E_B$ for the field of normalized squared distances, normalizing at any two labels in $B$ as in LS §5. Assume $|B|\ge2$.

**One coordinate of one embedding.** Suppose an embedding $\sigma$ of the field generated by the $w_x,\bar w_x$ for $x\in B$ moves a normalized squared distance and
$$
                       A(w_y,\sigma(w_y))=0
$$
on $\delta n$ or more labels in $B$, for a nonzero polynomial of degree at most $d$. Take $U_x=\sigma(w_x),V_x=\sigma(\bar w_x)$ for the second realization. The three assumptions of §1 hold by LS §5 and the displayed equation gives exactly the required hypersurface. Thus (1)–(6) apply. There is no assumption on the action on the conjugates, no restriction on the coefficients of $A$ and no need to select a single branch. The [fractional linear case](fractional-fields.md) has a stronger separate result without bisector tests.

If working already in normalized coordinates, any nonidentity embedding on $K_B$ fixing $E_B$ acts by swapping the null coordinates, by polarization as in LS §5. In that case $A(w_y,\bar w_y)=0$ itself gives $\delta\ll d\rho$ by the planar estimate. Thus the sharp-scale tests for fixed $d,\delta$ also suffice for the one-sided condition on any nonidentity embedding of $K_B$ in normalized coordinates.

**Three field parameters.** Fix a subfield $k\subseteq\mathbb C$ and two rational functions of three variables with arbitrary complex coefficients, the numerator and denominator degrees at most an integer $e\ge1$. Suppose at least $\delta n$ sites have
$$
        (w,\bar w)=\big(f(a,b,c),g(a,b,c)\big),\qquad (a,b,c)\in k^3
$$
at inputs with both denominators nonzero. If $E_B\not\subseteq k$, take an embedding fixing $k$ and moving a normalized squared distance, extended to all the indicated coordinates and coefficients as in LS §5. The four paired coordinates on these labels inside $B$ are values of four rational functions at the same three parameters. They satisfy a common nonzero polynomial of degree $d\le C_4 e^3$. Indeed, after multiplying the monomials through degree $d$ by the product of the four denominators each to power $d$, they are polynomials of degree at most $4ed$ in three variables. For $d=C_4 e^3$ and a sufficiently large absolute integer $C_4$,
$$
                        \binom{d+4}{4}>\binom{4ed+3}{3}.
$$
A linear dependence gives the equation. The first pair of null coordinates amounts to an invertible complex linear change of the true plane.

At most $10\rho n$ labels were outside $B$. Consequently, for fixed $\delta,e$ and under any test (5), a sequence failing the sharp sum bound must eventually have $E_B\subseteq k$. For variable parameters (6) gives, when $E_B\not\subseteq k$,
$$
                \rho\gg\min\big(\delta/e^9,\,
                                \delta^{2/3}/(e^6M^{1/3})\big),
$$
by using $\delta/2$ in (6) if $10\rho\le\delta/2$ and the first term otherwise. The simpler two-parameter case of LS §5 requires no bisector hypothesis.

## 7. Scope

The [finite checks](check_hypersurface_chords.py) and [saved output](hypersurface-chords-results.txt) illustrate the projection, rotation derivative, exceptional fibers, real branches and comparison counts. They do not prove the asymptotic estimates. The argument uses the surface estimate of LS as a research input. It leaves open both how to obtain a low-degree hypersurface for general sets and how to bound these large bisector and reflection counts in their absence.
