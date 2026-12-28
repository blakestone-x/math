# Rotations at a few random pins and a degree dichotomy

**28 December 2026 · Proposed proofs for independent review**

[Plane guide](README.md) · [Random pins](random-pins.md) · [Effective lines](effective-lines.md) · [Three pins](unit-angles.md) · [Checks](check_sampled_rotations.py) · [Output](sampled-rotations-results.txt)

## 1. Two restrictions on a low-distance configuration

Let $P\subset\mathbb C$ have $n\ge3$ distinct labeled sites. Let $D$ be the maximum number of positive distances at any pin and put $\rho=D/n$. For $x,y,z\in P$ with $|z-x|=|y-x|>0$ use the rotation
$$
                     u_x(y,z)=\frac{z-x}{y-x}.
$$
For any two distinct $p,q\in P$ put $w_a=(a-p)/(q-p)$ and
$$
           K=\mathbb Q\big(w_a,\overline{w_a}:a\in P\big).
$$
Changing the two normalizing sites leaves this field unchanged by the formula for a change of coordinates. Every rotation belongs to $K$.

**A. Random pins.** Suppose $\rho$ is below a sufficiently small absolute constant. Put
$$
                          J=1+\frac{\log n}{\log(1/\rho)}.
$$
Take a uniform subset $T$ of $\lceil C J\rceil$ pins, capped at $n$, for a sufficiently large absolute $C$. With probability at least $1-n^{-10}$ the following hold.

* The rotations at these pins generate $K$ over $\mathbb Q$. At most $n-2$ of them suffice. On a set $A$ of at least $(1-O(\rho^{1/3}))n$ sites, the equations
$$
           v_z-v_x=u_x(y,z)(v_y-v_x)
       \quad(x\in T\cap A,\quad y,z\in A,\quad |z-x|=|y-x|>0)              \tag{1}
$$
  on complex variables have precisely the solutions $v_a=\lambda a+\mu$. The remaining sites are recovered by taking circumcenters of triples from $A$.
* There is one **common list** of $O(J^2)$ rotations at these pins such that each normalized site is a rational expression in this list and at most $O(J)$ further rotations at the same pins. Numerators and nonvanishing denominators are integer polynomials of total degree and log sum of absolute coefficients $O(J^2)$. The sum of the separate maximum degrees over the inputs is also $O(J^2)$. We use $\log(2+\cdot)$ for coefficient sums.

Here the input includes the labeled pinned equalities and the actual rotations at the sampled pins. [Random pins](random-pins.md) uses just equalities and a larger sample of actual sites. The expression bound of [Effective lines](effective-lines.md) works for a prescribed set of rotations capturing only positive probability. The shared list and the concentration on $O(J)$ pins here use the full rotation data at those pins.

**B. Degree dichotomy.** For any subfield $F\subseteq\mathbb C$ and positive integer $d$, draw a uniform ordered pair $x,y$ of distinct sites, then $z$ uniformly on the circle in $P$ about $x$ through $y$, allowing $z=y$. Write $u=u_x(y,z)$. Then
$$
 \boxed{\quad [F(K):F]>d\quad\Longrightarrow\quad
                \Pr\big([F(u):F]\le d\big)\ll\sqrt{d\rho} .\quad}         \tag{2}
$$
This holds with an absolute constant, also for transcendental configurations. It requires no choice of sample. If instead $r=[F(K):F]$ is finite, then
$$
                       \Pr(F(u)\ne F(K))\ll\sqrt{r\rho}.                 \tag{3}
$$
For $r=1$ this is immediate and for $r>1$ apply (2) with $d=r-1$. Both bounds also hold for the next counterclockwise target on the circle, with $z=y$ for a singleton.

For example, along any failure of the maximum pin bound of [Erdős 604](https://www.erdosproblems.com/604), $J=O(\log n/\log\log n)$. If a fixed positive probability of the rotations has algebraic degree at most $d=O(\sqrt{\log n})$, then for all sufficiently large $n$ **one field of degree at most $d$ contains the entire normalized configuration and its conjugate**, and almost every random rotation generates this field. No common field for those low-degree rotations was assumed. Taking $F$ to be the field of all algebraic numbers also shows that when $\rho\to0$ and $K$ has positive transcendence degree, the probability of even an algebraic rotation tends to zero.

Sections 2–4 prove A. Section 5 proves B independently.

## 2. Linear propagation from one target

Set $k=\lfloor\rho^{-1/3}\rfloor$, so $k^3D\le n$. We may take $k$ larger than any absolute constant required below. Then $1+\log n/\log k\asymp J$.

As in [Seed sites §2](seed-pins.md), there is a set $A$ of size at least $(1-1/k)n$ such that for every $y\in A$, at least $(1-2/k)n$ pins $x\in A$ see $y$ on a positive circle containing at least $k$ targets of $A$. In fact, starting with all sites as targets, remove any $y$ failing the threshold $(1-1/k)n$ with pins still taken from **all** $P$. Count the pin $x=y$ as a bad pin and count radius zero among the possible bad circles. Each deletion charges more than $n/k$ circles of occupancy below $k$. Each positive circle can be charged at most $k-1$ times by monotonicity, and the zero-radius circles cost at most $n$ charges in total. Thus
$$
       \#\text{charges}\le (k-1)nD+n\le knD\le n^2/k^2 .
$$
At most $n/k$ targets are removed. Restricting the pins to $A$ gives the stated threshold.

Draw a first batch of $m=\lceil C_0 J\rceil$ uniform pins independently from $P$, with replacement. Ignore pins outside $A$. Write $X$ for the set of retained pins. We will show that with probability at least $1-n^{-12}$ every $v_y$ on $A$ can be expressed linearly in the $v_x$ on $X$ using (1) with these pins alone. Each expression uses $O(J)$ rotation inputs.

Fix $y\in A$. Start with $B=\{y\}$. For $b\in B$ keep expressions
$$
                 v_b=a_b v_y+\sum_{x\ {\rm drawn}} b_{bx} v_x,\qquad
                        a_b\ne0,                                       \tag{4}
$$
where the sum uses retained pins and initially $a_y=1$. We seek to eliminate $v_y$ as a free variable. A draw of $y$ itself finishes this task directly. At a new draw $x\in A$, if distinct $b,c\in B$ occur at the same positive radius and
$$
                              a_c\ne u_x(b,c)a_b,                         \tag{5}
$$
then (1) solves for $v_y$ by division by this nonzero difference. A drawn pin on the right side of (4) always means its own variable, even if it is also in $B$. Thus no substitution for $v_x$ is needed when using (1).

Otherwise, for each positive circle at $x$ meeting $B$ choose one old target $b$ on it. Add all new targets $c$ of $A$ on that circle using
$$
                       v_c=u_x(b,c)v_b+(1-u_x(b,c))v_x .                 \tag{6}
$$
This preserves $a_c\ne0$. Keep old expressions unchanged.

### Why a draw solves or gives rapid growth

Condition on the past and let $h=|B|$. A given ordered pair $b,c$ of distinct sites can be on a common circle and satisfy $a_c=u_x(b,c)a_b$ at **only one possible pin**. Indeed the equation $(c-x)/(b-x)=a_c/a_b$ determines $x$ uniquely if it is possible. There are therefore at most $h(h-1)$ compatible ordered pairs **summed over all pins**. The chance that the new draw has more than $\sqrt k\,h$ such pairs is at most $1/\sqrt k$.

By the property of $A$, except with probability at most $4/k$ the draw is in $A$ and at least $h/2$ sites of $B$ lie on its positive circles with at least $k$ targets in $A$. This follows by Markov on the number failing, counting all $h$ as failures for a draw outside $A$. Suppose both good events hold, $x\ne y$ and (5) never occurs at the new pin. Let $t_j$ count the old targets on each of those rich circles that meet $B$. All their internal ordered pairs are compatible. Thus
$$
          \sum_j t_j\ge h/2,\qquad
          \sum_j t_j^2\le h+\sqrt k\,h .
$$
Cauchy–Schwarz gives at least $h/(8\sqrt k)$ such circles. After (6) the target set has size at least $\sqrt k\,h/8\ge k^{1/3}h$ for large $k$.

At each unfinished step the conditional probability of neither solving nor growing by this factor is at most $1/\sqrt k+4/k\le k^{-1/3}$. If still unfinished after $m$ draws there were at most $3\log n/\log k$ growth steps. Take $C_0$ large enough that at least $m/2$ steps must then have failed. By conditioning successively and summing over sets of failed indices the chance is at most
$$
                       2^m k^{-m/6}\le n^{-14}
$$
for sufficiently large absolute $k,C_0$. We used $J\log k\gg\log n$. A union bound proves the claim for all $y\in A$.

The resulting expressions are identities for every solution of the first-batch equations. For $y\in X$ use its variable directly. In particular restriction of the solution space to $X$ is injective. It has dimension at most $m$ and at least two by the constant solution and the actual sites, so $X$ contains at least two sites.

## 3. Forcing only similarities

Use [Tóth's complex incidence theorem](https://arxiv.org/abs/math/0305283) as in [Effective lines §4](effective-lines.md). Among $N$ distinct points in $\mathbb C^2$ the number of lines with at least $s\ge2$ of the points is
$$
                          O(N^2/s^3+N/s).                              \tag{7}
$$
It follows by dyadic summation that, writing $b$ for the number of points on a line,
$$
                \sum_{s\le b\le H} b^2\ll N^2/s+NH .                  \tag{8}
$$

Assume the successful first-batch event. For any solution $v$ of its equations that is not of the form $v_a=\lambda a+\mu$, lift the sites of $A$ to the distinct points $(a,v_a)\in\mathbb C^2$. No complex line contains more than $D+1$ lifted sites. Indeed a line with at least $D+2$ lifted sites would be the graph of an affine function of $a$. At each $x\in X$ at least two distinct sites on that graph lie at one positive distance from $x$, by pigeonholing after excluding $x$. Equation (1) forces the same affine formula at $x$, since $u_x(y,z)\ne1$ for these targets. Injectivity on $X$ would then give the affine formula throughout $A$.

Call $x\in A$ valid for $v$ if all of (1) at $x$ with targets in $A$ hold. On every positive circle at a valid pin the lifted targets are on one complex line through its lift, since $(v_y-v_x)/(y-x)$ is constant there. At least $|A|-1-kD\ge n/2$ targets per valid pin are on circles with at least $k$ targets. The number of these ordered pin–target pairs over all valid pins is at most the sum in (8) with $s=k,H=D+1,N=|A|$, since every pair determines its line. Thus only $O(n/k)$ pins are valid.

Take $2m$ more independent draws, again ignoring pins outside $A$. While the solution space has dimension above two, fix any one non-affine solution of the equations so far. A new draw decreases dimension unless it is outside $A$ or valid for this solution, an event of conditional probability $O(1/k)$. If the final dimension exceeds two, at least $m$ of these $2m$ draws failed to decrease it. The probability is at most $2^{2m}(C_1/k)^m\le n^{-12}$ with absolute $C_1$ and sufficiently large $C_0,k$. The two-dimensional space of affine solutions always survives.

The set of distinct draws can be enlarged uniformly without replacement to size $\lceil CJ\rceil$ for sufficiently large $C$, or take all pins if the size is capped. The enlarged set is uniform by symmetry, and the conclusions from the draws persist on adding pins. Together with §2 this gives the stated probability.

For the field conclusion, choose $|A|-2$ independent equations among the sampled ones. Normalizing at two sites $p,q\in A$ makes the linear solution unique, so all $w_a$ in $A$ belong to the field generated by the rotations in these equations. This field is closed under complex conjugation since each input has conjugate equal to its reciprocal. At every site outside $A$ there are three distinct targets of $A$ on a common positive circle because $|A|>2D$. In normalized coordinates the center $w$ is found by solving
$$
        (\bar a-\bar b)w+(a-b)\bar w=a\bar a-b\bar b                      \tag{9}
$$
and the corresponding equation for $a,c$, using the three normalized targets $a,b,c$. The determinant is nonzero by noncollinearity. Thus the field contains all normalized sites and their conjugates. This proves the first assertion of A.

## 4. Common inputs and height

Choose $p,q\in X$ distinct for the normalization. By §2, for each $y\in A$ we have an identity on the first-batch solutions
$$
                         v_y=B_y v_X/G_y
$$
where $B_y$ is a row of integer polynomials in rotations at sampled pins and $G_y$ is an integer polynomial nonzero at the data. In these formulas one may treat each use of a rotation as a separate indeterminate, identifying repetitions at evaluation. Each expression uses $O(J)$ inputs, has degree at most one in each, and has coefficient sums at most $\exp(O(J))$.

Indeed (6) uses only one previous expression, multiplying it by a new indeterminate and adding a term involving a drawn variable. Along a path there are at most $m$ steps. In (5) one combines two such paths and the new rotation, dividing by the coefficient difference. The coefficients in (4) prior to this division are polynomials. The stated bounds follow by the triangle and product inequalities for sums of absolute coefficients. A variable in $X$ itself uses the trivial expression.

Substitute these rows into **all** the sampled equations used to force dimension two, including the first-batch equations. The solution space on $X$ has dimension two. Indeed every solution on $X$ of the substituted equations extends by the displayed formulas, which act as the identity on $X$, and every original solution restricts to such a solution. Each equation can be cleared using at most three denominators. Using separate indeterminates per occurrence and per row gives $O(J)$ inputs per row, degree at most one per input, and coefficient sums at most $\exp(O(J))$.

Impose $v_p=0,v_q=1$ and solve by a full rank minor on the at most $m$ variables of $X$. Use these same rows for all normalized sites in $X$. The determinant expansion now uses a common list of $O(J^2)$ rotation inputs. Each has degree at most one per polynomial because only its own row uses it. Coefficient sums are at most $m!\exp(O(mJ))=\exp(O(J^2))$. In particular the normalized sites in $X$ have one common denominator.

For each remaining site of $A$ the row $B_y/G_y$ costs only $O(J)$ further inputs and leaves the orders of magnitude unchanged. For an external site use (9). Conjugates are obtained by inverting the rotation inputs, clearing with the product of the separate maximum powers of those inputs. This preserves the coefficient bounds and separate degree bounds. Only a bounded number of products, sums and divisions are needed. The same applies to a change of normalization to any two distinct sites. Thus each occurrence in the common list and the $O(J)$ additional inputs has degree $O(1)$ in each final polynomial. Identifying repeated inputs cannot increase the sum of separate maxima. This proves A.

Here are quantitative consequences.

* If the sampled rotations used have absolute multiplicative height at most $H\ge2$, every normalized coordinate has height at most $H^{O(J^2)}$. At each place the local maximum of the numerator and denominator is bounded by the product of $\max(1,|u_i|)$ to the separate maximum degrees, times the larger coefficient sum at infinite places. Multiply with the usual local degree weights as in [Effective lines §5](effective-lines.md). For a bound on the full field, if the rotations at each sampled pin **jointly** have degree at most $d$ over $F$, then $[F(K):F]\le d^{O(J)}$ by taking composita.
* If each rotation used individually has degree at most $d$ over $F$, the common list generates an extension of $F$ of degree at most $d^{O(J^2)}$. Over this same extension each normalized site together with its conjugate has degree at most $d^{O(J)}$. Part B gives a stronger joint constraint when individual degrees are small on enough comparisons throughout $P$.

## 5. Comparing embeddings of the field

Put $E=F(K)$. Take any two distinct embeddings $\sigma,\tau:E\to\mathbb C$ fixing $F$. For a site $a$ form two points in $\mathbb C^2$,
$$
           P_a=(\sigma(w_a),\tau(w_a)),\qquad
           Q_a=(\sigma(\overline{w_a}),\tau(\overline{w_a})).
$$
The points in each list are distinct. We use both lists since the embeddings need not commute with conjugation.

Suppose $\sigma(u)=\tau(u)$ for a comparison $(x,y,z)$ with $z\ne y$. Then $P_x,P_y,P_z$ are collinear by (1) applied to the two embeddings. Also $Q_x,Q_y,Q_z$ are collinear, since the conjugate rotation is $1/u$. We claim that for any two complex lines $\ell,\ell'$,
$$
               |\{a:P_a\in\ell,\ Q_a\in\ell'\}|\le2D+1 .                \tag{10}
$$
Otherwise choose two distinct labels from this intersection for a new normalization. For every site in the intersection the two embeddings agree on its new normalized value and on its conjugate. Indeed the ratio of differences in the first coordinate on a line equals the corresponding ratio in the second coordinate, and both projections are injective on these sites. Every remaining site is recovered by (9) from the intersection. Thus the embeddings agree on all the new normalized values and their conjugates, which generate $E$ over $F$. This contradiction proves (10).

### Counting simultaneous collinearities

We will show that apart from $O(nD)$ exceptional ordered pin–target pairs $(x,y)$, the **total number** of ordered triples on which the two embeddings agree on the rotation is $O(n^2)$.

For any $b$ original planar sites, the total number of ordered equal-distance triples among them is $O(b^{7/3})$. To recall the real incidence calculation from [Bisectors (2)](bisectors.md), each perpendicular bisector has at most $b$ ordered reflected pairs. There are at most $b^2/t$ such lines of weight in $[t,2t)$. By Szemerédi–Trotter their weighted incidence count with the $b$ sites is
$$
            O\big(b^2 t^{1/3}+bt+b^2\big)
$$
per dyadic $t\le b$. Summing gives the bound, including another $O(b^2)$ for coincident targets.

For either point list $P_a$ or $Q_a$ restricted to $N$ labels, apply (7) to its complex lines. On the lines with $2\le b\le\sqrt N$ sites the total number of ordered triples of distinct labels that are collinear there **and** give equal distances in the original plane is $O(N^2)$. Indeed the dyadic range $t\le b<2t$ costs at most
$$
                        O((N^2/t^3)t^{7/3})=O(N^2 t^{-2/3}).
$$
The lines with $b>\sqrt N$ have total population $O(N)$. For $N\ge 2$ they number $O(\sqrt N)$ by (7), and applying the same complex incidence theorem to these lines and the $N$ points bounds their total incidences by $O(N)$. Only lines with at least two sites are considered.

First use this split on the $P$-list. The small lines cost $O(n^2)$ triples. For each large line with $b$ labels use the split on the $Q$-list restricted to those labels. The small lines of this second split cost $O(b^2)$ triples, summing to $O(n^2)$ since the first large lines have total population $O(n)$. For the second large lines the sum of populations is $O(b)$ and each population is at most $2D+1$ by (10). Declare **every** ordered pair within each such population exceptional. This costs $O(bD)$ pairs here and $O(nD)$ in total. The diagonal $z=y$ contributes only $O(n^2)$ triples in the full experiment. This proves the asserted count.

Let $m(x,y)$ be the number of targets on the positive circle about $x$ through $y$. For any $H\ge1$, the preceding count gives
$$
      \Pr\big(\sigma(u)=\tau(u),\ m(x,y)\ge H\big)
                       \ll \rho+1/H .                                  \tag{11}
$$
Indeed exceptional pairs have probability $O(\rho)$, and each remaining triple in this event has probability at most $1/(n(n-1)H)$. The short circles have
$$
                      \Pr(m(x,y)<H)\le DH/(n-1).                        \tag{12}
$$

### From agreement to degree

Assume $r=[E:F]>d$. If $r$ is finite, choose a uniform ordered pair of distinct embeddings into $\mathbb C$ over $F$. For fixed $u$ of degree $e=[F(u):F]\le d$, each embedding on $F(u)$ extends to $r/e$ embeddings on $E$ by separability. The conditional probability of agreement is therefore
$$
                   \frac{r/e-1}{r-1}\ge\frac1{2e}\ge\frac1{2d},          \tag{13}
$$
since $r/e$ is an integer at least two. If $r$ is infinite, $E$ is finitely generated over $F$ and has positive transcendence degree. Take two distinct embeddings agreeing on all elements algebraic over $F$. For instance fix that relative algebraic subfield, change one element $t$ of a transcendence basis to $t+1$ while fixing the rest, and extend to the algebraic extension into $\mathbb C$. In this case agreement for finite $e$ is automatic.

Combine (11)–(13), averaging over the embeddings in the finite case. This gives
$$
             \Pr(e\le d)\ll H\rho+d(\rho+1/H).
$$
Putting $H=\sqrt{d/\rho}$ proves (2) for $d\rho\le1$, and otherwise it is trivial.

### Taking the next point in circular order

The bounds (2)–(3) also hold if $z$ is the next point after $y$ in counterclockwise order around $x$, using $z=y$ on a singleton. We give a separate argument because small individual rotation probabilities in the uniform-circle experiment need not directly control this sampling.

Use the same distribution of pairs of distinct embeddings as in (13), or the fixed pair agreeing on all algebraic elements over $F$ in the transcendental case. For each pair of embeddings, a **joint line** here means a label set given by intersecting a line on each list as in (10), containing at least two labels. Each pair of distinct labels lies in a unique such set. For $B\ge2$ the number of ordered pairs of distinct labels whose joint line has size above $B$ is
$$
                              O(n^2/B+nD).                              \tag{14}
$$
Indeed on first-list lines with population at most $\sqrt n$ use (8) from $B$ to $\sqrt n$ if this range is nonempty. For each larger first-list line of population $b$, apply (8) to the second list restricted to that line, between $B$ and $2D+1$. This gives $O(b^2/B+bD)$ by (10). Sum using total population $O(n)$ on those larger first-list lines.

Consider all consecutive triples with distinct targets and $[F(u):F]\le d<r$. For each triple the probability that the embeddings agree is at least $1/(2d)$. Classify it by whether the probability of agreement **and** a joint line through $x,y,z$ of size above $B$ is at least $1/(4d)$. There are $O(d(n^2/B+nD))$ triples meeting this test by (14) and averaging, since each ordered $x,y$ gives just one successor. For each other triple the probability of agreement on a joint line of size at most $B$ is at least $1/(4d)$. With $y,z$ fixed, at most $B$ pins can realize this latter event simultaneously for any one pair of embeddings. Thus these other triples use any ordered $y,z$ at most $4dB$ times.

Apply the crossing bound [Consecutive chords (3)](arcs.md) at step one with multiplicity $4dB$, using $\sum_x D_x(P)\le \rho n^2$. Including singletons, which cost $O(\rho)$ in probability, the total probability of degree at most $d$ is
$$
                 \ll d/B+d\rho+dB/n+(dB\rho^2)^{1/3}.
$$
We can assume $d\rho\le1/4$, since otherwise the desired result is trivial. Take $B=\sqrt{d/\rho}\ge 2$. The third term is $O(\sqrt{d\rho})$ as well, since $d/D\le n/D^2=O(1)$ by counting the intersections of the circles at any two distinct pins. This proves (2) for consecutive sampling and (3) follows as before.

## 6. Two arithmetic consequences

### A field basis from one rotation of controlled height

Suppose along a sequence with $\rho\to0$ that with probability at least a fixed $\delta>0$, the rotation in the uniform-circle experiment of B is algebraic of degree at most $d$ and absolute multiplicative height at most $H\ge2$. Assume $d\rho\to0$. The parameters $d,H$ can vary. Then for all sufficiently large $n$ there is a rotation $u$ meeting these bounds such that $K=\mathbb Q(u)$, of degree $r\le d$, and every normalized coordinate can be written
$$
           w_a=\sum_{j=0}^{r-1} b_{aj} u^j,\qquad
           b_{aj}\in\mathbb Q,\qquad
           H(b_{aj})\le (r!)^2 H^{O_\delta(r^2+rJ^2)}.                  \tag{15}
$$
Here $H(b)$ for a rational number is the maximum absolute numerator or denominator in lowest terms. Also $|\operatorname{disc}(K)|\le H^{O(r^3)}$.

Indeed (2)–(3) with $F=\mathbb Q$ give the field and the choice of $u$ from the positive-probability event. The bound $H(w_a)\le H^{O_\delta(J^2)}$ follows from [Effective lines §§1,5](effective-lines.md), applied to the prescribed set of rotations satisfying both bounds with parameter $\lfloor\rho^{-1/2}\rfloor$. Its alternative lower bound on the sum of pinned counts is impossible since $\sum_x D_x(P)\le \rho n^2$. The parameter there gives $O(J)$ in place of its $J$, and all pins meet its final recovery threshold.

Apply the $r$ embeddings of $K$ to the equation in (15) and use the nonsingular Vandermonde system. In the determinant and its column replacements the degree in each conjugate of $u$ is at most $r-1$ and in each conjugate of $w_a$ at most one. Their coefficient sums are at most $r!$. Applying the height estimate of §4 to these ratios in a common splitting field proves (15). For the discriminant estimate, the positive leading coefficient $b$ of the primitive minimal polynomial of $u$ satisfies $b\le H^r$, and $bu$ is integral by rescaling this polynomial. Its height is at most $H^{r+1}$. The field discriminant divides the discriminant of the integral power basis order $\mathbb Z[bu]$. For conjugates $v_i,v_j$ use $|v_i-v_j|\le2\max(1,|v_i|)\max(1,|v_j|)$ in this latter discriminant to get the upper bound $2^{r(r-1)}H^{2r(r-1)(r+1)}$.

### Sampling a transcendence basis

Let $t=\operatorname{trdeg}_F F(K)>0$. For independent draws as in B, the first $t$ rotations are algebraically independent over $F$ except with probability $O(t\sqrt\rho)$. Even for growing $t$, the first $\lceil(1+\rho^{1/4})t\rceil$ rotations contain a transcendence basis except with probability $O(\rho^{1/4})$.

In fact, while the generated field has transcendence degree below $t$, take the base in (2) to be its relative algebraic closure in $\mathbb C$ (all elements of $\mathbb C$ algebraic over it), starting with $F$ and adjoining the draws so far. The remaining extension has positive transcendence degree. Thus with $d=1$ the conditional probability of failing to gain one unit of transcendence degree is $O(\sqrt\rho)$. The first assertion follows by a union bound. For the second, the mean number of failures before reaching $t$ within the stated number of draws is $O(t\sqrt\rho)$. On the event of not reaching $t$, this number exceeds $\rho^{1/4}t$, so Markov's inequality suffices.

## 7. Checks and limitations

Run [the exact diagnostic](check_sampled_rotations.py) and compare with [the recorded output](sampled-rotations-results.txt). The tests cover linear propagation, rank, recovery by a common minor, and simultaneous collinearities under embeddings. They do not prove the asymptotic probabilities or the incidence bounds.

The results use two distinct kinds of information. A gives sparse formulas when actual angles are supplied at a few pins. B makes no assumption on the angles but permits unbounded-degree configurations when low-degree rotations are rare. Neither gives a uniform polynomial height bound. In particular, a missing step towards the sharp unrestricted pin bound is to force enough individual rotations of controlled arithmetic complexity, or to bound the contribution of the remaining comparisons to repeated distances.
