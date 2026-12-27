# Pins on parallel rows and a necessary grid structure

27 December 2026 · Proposed proof for independent review

Write the plane as $\mathbb C$, allowing a common similarity. Use distinct real heights $b_j$ and sets
$$
  P_j=\{a_j+d_j t+i b_j:t\in A_j\},\quad
  P=\bigcup_j P_j,\quad d_j>0,\quad m_j=|A_j|\ge n^\alpha,\quad n=|P|.
$$
Assume each $A_j\subset\mathbb Z$ lies in an interval of length $C m_j$ within $[-n^C,n^C]$. All parameters such as $C,\alpha>0$ are fixed. The heights are arbitrary and the horizontal steps can vary separately.

For the horizontal data $a_j,d_j$ make the following assumption. Each is a root of a nonzero polynomial in one variable of bounded degree, with integer coefficients of size at most $n^C$. More generally, allow a common list $\mathbf u$ of boundedly many arbitrary reals. The coefficients may be values at $\mathbf u$ of integer polynomials of bounded degree and coefficient sizes at most $n^C$, provided each specialized polynomial in the root variable is nonzero. All degree and list bounds are fixed. This permits arbitrary individual rational shifts and steps of polynomial height, **without a restriction on the number of denominator primes**. It also permits, for example, unrelated square roots of integers on different rows or shifts from a bounded-rank progression with arbitrary real generators and polynomially bounded labels.

## 1. Statement and examples

For distinct target rows $k,l$ and $|u|=1$, $u\ne\pm1$, define
$$
         G_{kl}(u)=\left\{\frac{y'-uy}{1-u}:y\in P_k,\ y'\in P_l\right\}.
$$
This is a grid with exactly $m_km_l$ distinct points. Its two generating directions are independent since $u$ is nonreal. The source of this grid is the elementary fact that $y'-x=u(y-x)$ determines the pin $x$.

**Theorem.** For any fixed $\delta>0$, suppose
$$
                   |P\cap G_{kl}(u)|\le C_0 n^{-\delta}m_km_l       \tag{1}
$$
for every such choice. Then all but $O(n^{1-\epsilon})$ pins $x\in P$ have $D_x(P)\gg n$, for some $\epsilon>0$ depending only on the fixed parameters. Here $D_x$ counts distinct positive distances. In fact for any fixed $\eta>0$ and **any** set of $\ge\eta n^2$ directed nonzero segments, the number of different pin-radius pairs they realize is $\gg_\eta n^2$. For every fixed connected simple graph on $v$ vertices any family of $\ge\eta n^v$ injective drawings on $P$ realizes $\gg_{G,\eta} n^{v-1}$ labeled edge-length lists.

**Inverse statement without (1).** For each fixed $\delta>0$, all but $O(n^{1-\epsilon})$ pins either see $\gg n$ radii or belong to a grid $G_{kl}(u)$ with
$|P\cap G_{kl}(u)|>n^{-\delta}m_km_l$. A stronger covering form appears in §7. In particular a sequence violating the strong pinned bound on this class must be almost covered by these grids at every fixed positive density exponent. Each grid has at least $n^{2\alpha}$ terms. An arbitrary set of points on the rows need not satisfy (1). The square grid is an important example where (1) fails.

**Easy sufficient conditions for a common step.** Normalize $d_j=1$. For any nonreal $u$ as above write $1/(1-u)=1/2+i q$ with $q\ne0$. Then
$$
       \Re x=\tfrac12(\Re y+\Re y')-q(b_l-b_k),\qquad
       \Im x=\tfrac12(b_k+b_l)+q(\Re y'-\Re y).
$$
All possible pins in this grid have the same horizontal coordinate modulo $\frac12\mathbb Z$, and their heights range over a progression of at most $C'(m_k+m_l)$ consecutive terms. For any one height there are at most $\min(m_k,m_l)$ pins. Thus either of the following suffices, with a suitable $\delta$.

* At most $n^{\alpha-\xi}$ rows in any one residue class $a_j\bmod \frac12\mathbb Z$, for fixed $\xi>0$. For instance all shifts can be distinct in $[0,1/2)$.
* In any such class, every progression of $M\ge n^\alpha$ consecutive terms of arbitrary nonzero real step contains at most $C_1 M^{1-\xi}$ row heights. For example within each class the heights can have no three distinct members with a rational ratio of differences.

These conditions can hold with nearly $n^{1-\alpha}$ rows for arbitrarily small fixed $\alpha$. They complement the [few-progressions argument](../branching-and-pins/few-progressions.md), which covers fewer than $\sqrt n$ progressions by a fixed power in arbitrary directions. The present proof uses no global distance, graph, incidence or arithmetic sieve theorem. The inputs below are the conic count, the correspondence construction, real algebraic sampling, and elementary ideal arithmetic.

## 2. Uniform bounds on comparisons for three fixed rows

The number of rows $R$ is at most $n^{1-\alpha}$. Put
$$
      h=a_k+d_k t-a_j-d_j s,\quad
      h'=a_l+d_l t'-a_j-d_j s,\qquad
      \beta=b_k-b_j,\quad \gamma=b_l-b_j .
$$
The pin has index $s$ on row $j$ and targets have indices $t,t'$ on rows $k,l$. Equality of the squared radii requires
$$
                    D=\beta^2-\gamma^2=(h')^2-h^2.                   \tag{2}
$$

For each fixed triple of distinct rows with $D\ne0$, the number of index triples giving (2) is at most
$$
                      n^{o(1)}\min(m_j,m_k,m_l).                    \tag{3}
$$
To see this, fix any one of the three indices. As functions of the remaining two, $h,h'$ have linearly independent gradients by the nonzero steps. The conic (2) is nonsingular in projective coordinates and has a nondegenerate quadratic part. The estimate of [the two-progression count, §1](../branching-and-pins/few-progressions.md) applies also with a mixed term, as follows.

Any five distinct solutions determine the conic up to scale by Bézout, since no two independent conics can have five such intersections with an irreducible conic. Signed five-by-five minors on the six monomials give an integer equation of polynomial coefficient size. If there are fewer solutions the bound is immediate. After a possible fixed unimodular substitution the leading square coefficient is nonzero. Translate to the rational center by completing the squares, then use the first square and its complementary variable to obtain $aU^2-bV^2=c$ on integral coordinates, clearing denominators. The substitution is injective, $a,b>0$ since the original form is indefinite, $c\ne0$, and coefficients and coordinates all have polynomial size. The ordinary divisor estimate when $ab$ is square and the quadratic ideal and unit count otherwise give $n^{o(1)}$ uniformly, as in the cited proof. This proves (3).

## 3. Algebraic replacement of the relevant vertical differences

Call a real number controlled if it satisfies a nonzero equation of the kind allowed for the horizontal data, with enlarged fixed bounds to be specified by the construction. We use the following closure observation. An expression given by a bounded number of polynomial operations of bounded degrees in boundedly many such roots, with coefficients as in the hypotheses, is again controlled. The same is true for a root of a nonzero polynomial with coefficients given by these operations. Indeed take the product of $Y+H(X)$ over all independent choices of roots of the input equations, where $H(X)$ is the new equation. The coefficient of the smallest occurring power of $Y$ is a product of the nonzero specialized $H$'s, so is nonzero and includes the actual equation as a factor. This construction uses the actual degrees at $\mathbf u$ and counts complex roots with multiplicities. Symmetry or repeated resultants and clearing powers of nonzero leading coefficients give the required bounded degrees and polynomial-size integer coefficients in $\mathbf u$. The extra variable $Y$ avoids a zero product from other choices of roots. Thus every label $D$ realized in (2) is controlled with uniform bounds.

Take $\xi=\alpha/4$. Make a bipartite graph with left vertices $(j,k)$ and right vertices $(k,l)$, with one edge for each triple of distinct rows admitting a comparison (2) with $D\ne0$. Give the edge the actual label $D$. With $T=\beta^2$ and $S=(b_k-b_l)^2$, we have $T=(S+D)^2/(4S)$. At a left vertex there are at most two edges with a given label and at a right vertex at most one, since $D$ is affine nonconstant in $b_j$.

Use [the quadratic correspondence lemma, §1](../separated-bridges/rows-real.md) with these controlled labels. On the left vertices whose $T$ is not controlled with sufficiently enlarged bounds, every nonempty subgraph has a vertex of degree below $n^\xi$. Here is why the use of variable algebraic rather than integer labels is legitimate. The formal field towers over $\mathbb C(X)$ in that proof use only the numerical values of the nonzero labels and their multiplicity bounds at either vertex. At each backward step from a nonconstant value $W$ the discriminant is $16W(W-D)$. Avoid the boundedly many exceptional values $D$ where an order-one place for $W-D$ might fail. This gives pairwise different quadratic extensions for the chosen labels. At a forward step images $S_1\ne S_2$ can collapse only for a label $E$ with $E^2=S_1S_2$. Choose a noncollapsing forward edge deterministically. Exactly as there, after a fixed $r>3/\xi$ rounds, two different paths reaching the same numerical endpoint give a resultant vanishing at the starting $T$. Its coefficients are obtained from only boundedly many labels by boundedly many polynomial operations after clearing the nonzero leading denominators. The closure observation shows that a nonzero such resultant forces $T$ to be controlled. Thus on the stated vertices it must vanish identically. The final monic irreducible polynomials coincide. The bounded number of intermediate field chains in a fixed degree-$2^r$ extension and the backward separation give boundedly many paths per endpoint, contradicting the path count $(n^\xi/3)^r>O(n^2)$. All bounds in the definition of controlled can be fixed before taking $n$ large.

On the uncontrolled left side peel a vertex of degree below $n^\xi$ until no edges remain, deleting the first arms implicated in each edge. By (3) charge at most $m_j n^{o(1)}$ to a left vertex per edge and $\min(m_k,m_l)n^{o(1)}$ to a right vertex per edge. The total deletion is
$$
                   O(n^{1+\xi+o(1)}R)=O(n^{2-\alpha/2}).
$$
At any pin and radius the remaining uncontrolled arms have multiplicity at most four, since only two rows are possible with one absolute vertical displacement. Arms into the pin's own row have multiplicity at most two and may always be treated separately.

For all controlled row pairs the signed $\beta$ is controlled too. We can replace the parameters, horizontal data and **these individual differences** by bounded-degree real algebraic numbers with polynomial height. No bound on the degree of the joint field of all rows is used. The replacement preserves the following tests.

1. The steps stay positive and the retained vertical differences nonzero. Preserve comparisons of the squared radii at a fixed pin, equalities of squared vertical differences and all equalities between the labels $D$ of (2).
2. For fixed $k,l$ and varying $j$ where both controlled pairs occur, the differences $\beta_{jk}-\beta_{jl}$ remain nonzero and equal to one another.
3. For all ordered comparisons among the controlled arms the equality or inequality of their complex ratios $z'/z$, including equality to $\pm1$, is preserved. Here $z=h+i\beta$, $z'=h'+i\gamma$. Cross multiplication uses only bounded-degree polynomial tests on boundedly many variables.

This is the [simultaneous specialization construction](../branching-and-pins/oblique-specialize.md) with finitely many shared parameters and separate root variables for the horizontal data and controlled differences. For each test use a local cylindrical decomposition with the shared parameters first and its own boundedly many root variables, including their defining equations. Collect all projected polynomials on the shared parameters across tests and form a common cylindrical refinement there, by the projection with coefficients and Sylvester minors described in [the sampling lemma, §1](../pinned-604-additive-sets/specialization.md). The shared dimension is fixed, so the sampled base has bounded degree and polynomial height. For each root variable use the rank of its actual value among distinct real roots of its own specialized equation. This picks the same section in every local lift as in the cited construction, so all tests hold simultaneously. Individual degrees and heights are bounded as claimed by the nonvanishing of the defining polynomials. The vertical differences need not be realized by a new global list of heights. Test 2 is precisely the consistency needed below. We count actual pins on grids in the **original** configuration by Test 3.

## 4. Two different common fields

Work in the algebraic model for the controlled row pairs. All fields generated by boundedly many of the displayed coordinates have bounded degree. Their individual elements obtained by a fixed number of field operations have polynomial bounds for the heights, the moduli of all conjugates and the norms of numerator and denominator ideals. Moduli of nonzero conjugates are also bounded below by inverse powers of $n$. The integer indices in these statements still have size at most $n^C$. We establish two field properties, one at a fixed pin and radius and one for two fixed target rows.

**The pin and radius.** For each row pair the squared radius
$$
                     r=(a_k-a_j+d_k t-d_j s)^2+\beta^2
$$
is a quadratic polynomial in the two indices. Over the field of its coefficients, consider any two distinct embeddings into $\mathbb C$ fixing $\mathbb Q$. The corresponding polynomials differ. On our product of integer label sets they can agree at only $O(m_j+m_k)$ pairs, by the polynomial root count in each variable (first exclude the boundedly many indices making every coefficient zero). Delete all such pairs over the bounded list of embeddings. The loss is $O(nR)$. Now the evaluation $r$ generates its coefficient field over $\mathbb Q$. Thus
$$
                       E=\mathbb Q(r,d_j)
$$
contains $d_k,a_k-a_j$ and $\beta^2$ by the mixed, linear and constant coefficients. This field is common to all remaining arms in a pin-radius class, and is real.

For two of these arms, put $S=(\beta-\gamma)^2$. We claim $S\in E$ after a further $O(n^{1+o(1)}R)$ arm deletions. For the same row or $\beta^2=\gamma^2$ this follows directly. Otherwise $S$ satisfies
$$
                     S^2+(2D-4\beta^2)S+D^2=0,\qquad D\in E.
$$
If $S\notin E$, the other root $S'$ is a distinct conjugate over $\mathbb Q$ and $D^2=SS'$. By Test 2 the value $S$ is fixed by $k,l$, and has bounded degree, so there are only boundedly many possible labels $D$ at these rows. Test 1 and the right-vertex uniqueness in §3 imply boundedly many $j$ for them. Charge by (3), now using $\min(m_k,m_l)n^{o(1)}$ per triple, to get the asserted cost. Delete the arms implicated in those comparisons. Thus $\beta\gamma=(\beta^2+\gamma^2-S)/2\in E$. In particular
$$
                         K=E(i\beta)
$$
is independent of the chosen remaining arm in a pin-radius class, contains its $z,\bar z,d_k$, and is stable under conjugation. This bounded-degree field will be used for grouping large-prime orders.

**Two target rows.** For a fixed pair $k,l$ occurring together, put $\sigma=\beta-\gamma$, independent of the relevant pin row by Test 2, and let
$$
             F_{kl}=\mathbb Q(i,a_l-a_k,d_k,d_l,\sigma).
$$
We can ignore comparisons where $h$ or $\beta$ lies outside $F_{kl}$, at a cost of bounded multiplicity per initial arm even as $l$ varies. Indeed set $v=(h,\beta)$, $v'=(h',\gamma)$ and $w=v'-v\ne0$. Then $w$ has coordinates in $F_{kl}$ and
$$
                       2v\cdot w+w\cdot w=0 .
$$
Here the dot product is bilinear. If $v$ is not defined over $F_{kl}$ there is an embedding over that field moving $v$ to a different conjugate $\tilde v$. Subtraction gives $(v-\tilde v)\cdot w=0$. For fixed $v$ there are only boundedly many possible conjugate vectors, by its bounded absolute degree, **independently of the target field**. Each such nonzero complex linear functional cuts on real vectors a space of dimension at most one. The line through $v$ in that direction contains at most one other point of its circle. Distinct target points at this pin have distinct vectors in the model by Test 2 and the positive steps. This proves the multiplicity assertion. Every other comparison has $z,z'\in F_{kl}$.

## 5. Few rotations for a pair of target rows

We give the estimates with any prescribed small loss $\tau>0$ of the arms at each pin. For a prime ideal $\mathfrak p$ write $w_{\mathfrak p}$ for the integral additive order and $N\mathfrak p$ for the ideal norm. A positive part is denoted by $t^+=\max(t,0)$. Given any $\rho>0$, put $X=n^\theta$ for a sufficiently small fixed $\theta>0$.

At a fixed pin and target row let $M=\mathbb Q(i,a_k-a_j,d_j,d_k,\beta)$. Write
$$
              z/d_k=t+(a_k-a_j-d_js+i\beta)/d_k .
$$
For $\mathfrak p\mid p$ in $M$, the condition $w_{\mathfrak p}(z/d_k)\ge h>0$ restricts $t$ to at most one residue modulo $p^{\lceil h/e\rceil}$, $e=w_{\mathfrak p}(p)$, by taking differences. Except for $\le \tau m_k$ targets, the following hold simultaneously.

* The sum $\sum_{\mathfrak p\mid p,\ p\le X} w_{\mathfrak p}(z/d_k)^+\log N\mathfrak p$ is at most $\rho\log n$.
* At $p>X$, if $w_{\mathfrak p}(r)=0$ then $w_{\mathfrak p}(z)\le \max(0,w_{\mathfrak p}(d_k))$.

For the first statement put $H_p=\lceil2\log X/\log p\rceil$. Remove labels reaching $h=eH_p$ at any of these primes, at total cost $O(m_k/X)$ since $X^2\le p^{H_p}\le X^3\le m_k$ and the interval length is $O(m_k)$. Summing the same congruence estimate below these cutoffs over all $h$ and weighting by $\log N\mathfrak p$ gives total $O(m_k\sum_{p\le X}\log p/(p-1))=O(m_k\log X)$ by the classical elementary prime sum. Use Markov with $\theta$ small in terms of $\tau,\rho$. In the second statement a violation forces $w_{\mathfrak p}(\bar z)<0$ and $w_{\mathfrak p}(z/d_k)>0$. The former restricts $\mathfrak p$ to the denominators of $a_k-a_j-i\beta,d_j,d_k$, since the labels are integers. There are at most $O(1/\theta)$ such ideals over $p>X$ by the height bounds. The latter costs $O(m_k/X+1)$ labels at each, proving both statements.

Now group the survivors in each pin-radius class by the orders of $z$ in $K$ at primes above $p>X$ with $w(r)\ne0$. There are boundedly many groups because the number of these primes and the magnitudes of the orders are bounded in terms of $\theta$ and the polynomial ideal-norm bounds. We only compare arms in the same group. We claim that for any fixed $\zeta>0$, by choosing $\rho$ sufficiently small, at most $O(n^\zeta)$ different nonreal ratios $u=z'/z$ occur at given target rows $k,l$, after ignoring the bounded exceptions at the end of §4.

Work in $F=F_{kl}$. For $w=w_{\mathfrak p}$ on $F$ put
$$
 B_{\mathfrak p}
  =\max\{0,-w(a_l-a_k-i\sigma),-w(d_k),-w(d_l)\}
        +w(d_k)^++w(d_l)^+ .
$$
The integral ideal with exponents $B_{\mathfrak p}$ has norm at most $n^{C_2}$ and is fixed by $k,l$. If $w(z)\ne w(z')$, their minimum equals $w(z'-z)$ and is at least the negative of the maximum in this formula. Therefore
$$
 |w(u)|\le B_{\mathfrak p}
            +w(z/d_k)^++w(z'/d_l)^+ .
$$
Over $p\le X$ the last two terms have total log norm $O(\rho\log n)$, by the first restriction above. Over $p>X$ we have the stronger bound $|w(u)|\le B_{\mathfrak p}$. Indeed if $w(r)\ne0$ the grouping in $K$ gives equality of the two orders. If $w(r)=0$ use the second restriction for both arms to bound the larger order by $w(d_k)^++w(d_l)^+$. These transfers between fields are legitimate by passing to a compositum. Orders multiply by the positive ramification index and log norms of extended ideals scale by the relative degree. All fields used for one comparison have bounded degree.

Consequently the signed order vector of $u$ is the sum of a vector bounded in absolute value coordinatewise by $B_{\mathfrak p}$ and a vector whose positive and negative ideals each have norm at most $n^{C_3\rho}$. There are $n^{o(1)}$ choices for the former by the integer divisor bound applied to the norm and the bounded number of ideals over each rational prime. The latter has $n^{O(\rho)}$ choices, since in bounded degree there are at most $H^{O(1)}$ integral ideals of norm $\le H$ (count factorizations for each integer norm). For each fixed fractional ideal only $(\log n)^{O(1)}$ possible generators of the prescribed polynomial height occur. Partition the logarithms of the moduli at all embeddings into intervals of length one. The quotient within one box is an algebraic unit of bounded degree and bounded conjugates, with boundedly many possibilities by its monic minimal polynomial. This proves the claim. By Test 3 the count transfers to the ratios in the original plane.

## 6. Removing the remaining comparisons

More generally let $P_*$ be any set of pins in $P$ with
$$
                |P_*\cap G_{kl}(u)|\le C_0 n^{-\delta}m_km_l
$$
for all $k,l,u$ in (1). Take $\zeta=\delta/2$ in §5. For each distinct pair of target rows and each remaining nonreal ratio, the number of comparisons at these pins is bounded by the left side, because the map from two target labels to the pin is injective. Summing over the ratios and then the row pairs costs at most
$$
            O(n^{-\delta/2}\sum_{k,l} m_km_l)=O(n^{2-\delta/2}).
$$
Delete the first arms in all these comparisons. Within a group, any surviving arm now has only a bounded number of competitors. On the same target row there are at most two points at its radius. For real ratios there are at most two targets. The field exceptions from §4 allow boundedly many others. The number of groups is bounded in terms of the fixed data and $\tau,\delta$. The uncontrolled arms and the pin's own row incur only the fixed extra multiplicities of §3.

We have deleted at most $\tau n$ arms per pin in the positive-order tests, and $O(n^{2-\epsilon_0})$ further arms in total, with $\epsilon_0=\min(\alpha,\delta)/2$. Hence except at $O_\tau(n^{1-\epsilon_0})$ pins of $P_*$, we can keep all but $2\tau n$ nonzero arms and bound the multiplicity of every radius by a fixed constant. Taking $\tau=1/8$ proves the pin conclusion. For a dense family of directed segments take $\tau<\eta/4$ to retain a positive fraction of its arms, giving the pin-radius bound when $P_*=P$.

For a connected graph orient a spanning tree away from a chosen root. With $P_*=P$, forbid the exceptional pins at all vertices and forbid deleted arms on the tree. For $\tau$ sufficiently small in terms of $v,\eta$ this costs at most $\eta n^v/2$ assignments by the union bound. Among the remaining injective drawings, a fixed labeled length list allows at most $n$ choices for the root and boundedly many choices per child, proving the graph statement. No bridgeless theorem is required for this step.

## 7. Covering consequence and boundary of the proof

Start with $P_*=P$. Whenever a grid contains more than $n^{-\delta}m_km_l$ current points, remove all of them and record the grid. After at most $n^{1-2\alpha+\delta}$ choices the remaining pins satisfy the hypothesis of §6. Thus all but $O(n^{1-\epsilon_0})$ of the pins seeing fewer than $c n$ distances are covered by the recorded grids for a suitable fixed $c>0$. Each capture uses a different set of points and accounts for more than $n^{-\delta}$ of that grid. The grids themselves may overlap. For $\delta<2\alpha$ this is a sublinear number of grids.

The argument isolates a possible obstruction to improving from fixed-denominator conditions to completely arbitrary rational shifts. In particular it allows unboundedly many denominator primes if the horizontal residues are sufficiently dispersed, or if the heights have few terms in the relevant progressions within each residue class. For nearly full grids the covering conclusion alone does not give $n/\sqrt{\log n}$ radii, since the density threshold in the covering can tend to zero. The [independent prime-power proof](../branching-and-pins/rows-powers.md) and [oblique proof](../branching-and-pins/oblique.md) still apply in their respective regimes.
