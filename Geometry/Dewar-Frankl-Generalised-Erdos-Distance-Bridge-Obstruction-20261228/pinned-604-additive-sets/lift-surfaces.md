# How many sites and their images can lie on an algebraic surface?

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Fractional fields](fractional-fields.md) · [Projective lengths](projective-lengths.md) · [Checks](check_lift_surfaces.py) · [Output](lift-surfaces-results.txt)

## 1. A bound linear in the degree

Let $T_x$ be $n\ge3$ distinct real planar sites. Write
$$
           \rho=n^{-2}\sum_x D_x,\qquad B=\{x:D_x\le n/10\}
$$
where $D_x$ counts positive distances at $T_x$ into the whole set. Take another configuration $S_x\in\mathbb C^2$ on the labels of $B$, using the complex bilinear dot product and $v^2=v_1^2+v_2^2$. Assume

* $(S_x-S_y)^2\ne0$ for distinct labels in $B$,
* every pinned equality on $B$ persists, meaning that $(T_y-T_x)^2=(T_z-T_x)^2$ implies $(S_y-S_x)^2=(S_z-S_x)^2$.

No order or orientation tests are required. A complex similarity has the form $T\mapsto AT+b$ with $A^{\mathsf T}A=cI$, $c\ne0$. We propose the following statement with an absolute constant.

**Surface estimate.** Unless one similarity agrees with $S$ on all of $B$, every affine algebraic set $V\subseteq\mathbb C^4$ of dimension at most two and degree $d$ satisfies
$$
                \boxed{\#\{y\in B:(T_y,S_y)\in V\}\ll d\rho n.}             \tag{1}
$$
Use the sum of the degrees of all irreducible components, including those of lower dimension. Coefficients of defining equations can depend on both configurations.

In particular a family of $\delta n$ labels lying on a surface of degree $d$ gives $\sum_x D_x\gg\delta n^2/d$ unless the entire low-distance set has a common similarity. This applies to arbitrary algebraic correspondences, including multivalued ones. It extends the restriction to a projective transformation in [Projective lengths §2](projective-lengths.md) to surfaces without a prescribed form.

Take a field embedding $\sigma$ on the normalized coordinates and use its images for the second configuration. For a hypothetical failure of the sharp sum estimate of [Erdős 604](https://www.erdosproblems.com/604), any embedding moving a normalized squared distance among labels of $B$ must avoid concentration of the paired sites on **every surface of degree $O(\sqrt{\log(2n)})$**. Section 5 gives applications to rational images of fields, including a nonlinear extension of the field test in [Fractional fields](fractional-fields.md). Section 6 treats a single polynomial relation on squared distances at many pairs.

### How the estimate works

At a pin the two squared distances are functions on $V$. When independent, only a bounded list of exceptional distance pairs can have fibers of positive dimension. We count all the exceptional circles together using their pairwise intersections. The crucial alternative is that if dependence occurs at many pins, then the surface itself has to be the graph of a similarity. This uses a local differential argument, including for surfaces with more than one branch over the source plane.

## 2. Preliminary facts

We may assume $\rho$ sufficiently small, since otherwise (1) follows from the trivial bound. Thus $|B|\ge(1-10\rho)n$. We use the following two estimates.

* We have $\rho\gg n^{-1/4}$. Apply the [Pach–Sharir bound](https://math.nyu.edu/~pach/publications/incidences.pdf) for three degrees of freedom to the $n$ sites and $m=\rho n^2$ distinct positive circles at their pins. Three sites determine at most one such circle, and two distinct circles meet at most twice. Thus $n(n-1)\ll n^{3/5}m^{4/5}+n+m$, giving the estimate.
* A planar algebraic set of dimension at most one and degree $e\ge1$ contains $O(e\rho n)$ labels on either side. Indeed at least $n/2$ true pins have $D_x\le2\rho n$ and belong to $B$. Their corresponding pins in $S$ also have at most $2\rho n$ distinct squared distances into $B$ by persistence. Choose one of these pins on the side in question avoiding the centers of circular components, possible unless $e\ge n/2$, when the bound is trivial. Each occupied positive circle, or complex circle of nonzero squared radius, is irreducible, as seen in coordinates $u=t_1+i t_2,v=t_1-i t_2$ where the equation after translation is $uv=R\ne0$. It meets the set in at most $2e$ points by Bézout. Include one more label for the pin.

If the graph of one similarity contains more than $8\rho n+2$ paired sites, that similarity agrees on $B$. Each pin with $D_x\le4\rho n$ sees three of these sites on a positive circle. The three true sites are noncollinear and stay so under the similarity. Their two independent bisector equations have a unique solution in the second plane by persistence, forcing that pin to agree. This gives at least $3n/4$ agreeing labels, so the same argument covers $B$.

We use standard affine degree facts, with degree computed on projective closure. A proper intersection with a hypersurface of degree $r$ costs at most a factor $r$ by Bézout. In particular the number of isolated common points on an irreducible surface of degree $d$ cut by two quadrics is at most $4d$, even when other components remain. Indeed after the first cut keep only the curve components on which the second cut is proper, since the others supply no isolated points. An affine linear projection does not increase the degree of the closure of the image. For a surface projecting onto a curve one can first slice the surface by a generic hyperplane, still covering a dense subset of that curve. Equivalently count over a general line in the image plane and slice the positive-dimensional fibers once more by a generic hyperplane. We give the corresponding argument for a quadratic map in §4.

## 3. Which pins give dependent distances?

It suffices to handle one irreducible component. If either coordinate projection has image of dimension at most one, the planar estimate just proved applies. Thus take an irreducible surface $V$ whose projections to both planes are dominant, writing its coordinates as $(Y,Z)$. Use variables $(a,A)\in\mathbb C^2\times\mathbb C^2$ for the pin pair and put
$$
               Q_a=(Y-a)^2,\qquad R_A=(Z-A)^2 .
$$
We show that unless $V$ is the graph of a similarity, the $a$ for which **some** $A$ gives algebraically dependent $Q_a,R_A$ on $V$ lie on a nonzero plane polynomial of degree at most five.

In characteristic zero the two dominant projections have full differential rank on a common nonempty smooth open set. Indeed the two coordinates on either side are a transcendence basis of the surface function field, so their differentials are independent over this field by separability. Take a small connected analytic chart
$$
                           Z=f(Y),\qquad J_Y=Df(Y)
$$
there, with $J_Y$ invertible everywhere. Dependence of $Q_a,R_A$ forces
$$
           \det\big(Y-a,\ J_Y^{\mathsf T}(f(Y)-A)\big)=0                   \tag{2}
$$
throughout the chart. Otherwise the local map to the two distances has open image. In particular there are two linear equations in $A$ from any two chart points $Y_1,Y_2$, with coefficients and constants affine in $a$.

Choose these points so the determinant $D(a)$ of the two equations is not identically zero. For example fix $Y_0$ in the chart, take $a=Y_0$ and $Y_i=Y_0+t e_i$ in two coordinate directions for small nonzero $t$. After division by $t$ the two coefficient rows approach independent rows by invertibility of $J_{Y_0}$. For $D(a)\ne0$ solve the two equations by $A=N(a)/D(a)$ where the numerators and denominator have degree at most two. Inserting this solution in (2) gives for every chart point $Y$ the polynomial condition
$$
              \det\big(Y-a,\ J_Y^{\mathsf T}(D(a)f(Y)-N(a))\big)=0         \tag{3}
$$
of degree at most three in $a$. If any such polynomial is nonzero, its product with $D(a)$ is the required polynomial of degree at most five.

### If all the identities persist

Suppose instead that (3) is identically zero in $a$ for every $Y$. Restrict the chart to a small open set with $D\ne0$. For $a$ there fix $A=N(a)/D(a)$. In (2) set $Y=a+t w$ for arbitrary $w$, divide by $t$ and take the limit. This gives $J_a^{\mathsf T}(f(a)-A)=0$, so $A=f(a)$. Now the coefficient of $t^2$ in (2) gives
$$
                       \det(w,J_a^{\mathsf T}J_a w)=0
                            \qquad\text{for every }w .
$$
Thus $J_a^{\mathsf T}J_a$ is a nonzero scalar matrix.

An invertible conformal differential permutes the two null directions. Locally this permutation is constant by continuity. Using null coordinates $(u,v)$ as in §2 on both planes and possibly interchanging the output coordinates, we have on a small product of disks
$$
                             f(u,v)=(g(u),h(v))
$$
with both derivatives nonzero. For pin $(p,q)$ the functions $(u-p)(v-q)$ and $(g(u)-g(p))(h(v)-h(q))$ have dependent differentials by (2). Thus for $u\ne p,v\ne q$,
$$
            \frac{(u-p)g'(u)}{g(u)-g(p)}
                 =\frac{(v-q)h'(v)}{h(v)-h(q)} ,
$$
shrinking the disks to ensure injectivity. Letting $v$ tend to $q$ shows the first side equals one, and likewise the other. Both functions are affine, by fixing $u$ or $v$ and varying the pin coordinate. This gives a similarity on an analytic open patch. The irreducible surface is its graph, since a proper algebraic subset cannot contain such a patch. This finishes the dependence claim.


## 4. The exceptional circles

Suppose $V$ is not the graph of a similarity. By §§2–3, apart from $O(\rho n)$ pins of $B$, the distance pair $(Q_a,R_A)$ with $(a,A)=(T_x,S_x)$ is dominant on $V$. Call these latter pins good. For each good pin every zero-dimensional fiber has at most $4d$ points by §2. There are at most $16d^2$ values with positive-dimensional fiber. Here are details of this second assertion.

Take any finite list of such values. Choose a linear functional $\ell$ in the four coordinates which is nonconstant on a curve in each listed fiber, possible by avoiding finitely many proper subspaces. The map
$$
                         (Y,Z)\longmapsto(Q_a,R_A,\ell)
$$
has irreducible image closure of dimension two in $\mathbb C^3$, of degree at most $4d$. Indeed its image contains a dense open subset of this closure with finite nonempty fibers by constructibility and the dimension theorem for fibers. A general line in $\mathbb C^3$ meets the closure in as many points as its degree, all in that open subset. Its preimage is finite and cut out by two equations of degree at most two, giving the degree bound. Write $G(s,t,w)$ for the irreducible hypersurface equation. Since the first two coordinates are dominant, $G$ involves $w$. Its coefficient polynomials in $s,t$ have no common nonconstant factor by irreducibility. They vanish simultaneously at each listed value because the entire vertical line there belongs to the closure. These common zeros number at most $(4d)^2$. Indeed take one nonzero coefficient and one generic linear combination of the coefficients avoiding all its irreducible factors, and use Bézout. A nonzero constant coefficient would already give no common zeros. This proves the bound for any finite list.

At one pin, each actual squared radius $s>0$ used on $B$ specifies just one value of $t$ by persistence. Consequently for good pins all nonexceptional circles together give at most $4d\rho n^2$ incidences with labels lifted into $V$. Across all good pins there are $O(d^2 n)$ exceptional physical circles. Any two meet in at most two points, so their total incidences with the original sites are
$$
                              O(n+d^2 n^{3/2})
$$
by Cauchy–Schwarz on the incidence degrees, as in [Fractional fields §2](fractional-fields.md). We may take $d\le1/\rho$ since otherwise (1) is trivial. Then $d^2 n^{3/2}\ll d\rho n^2$ by $\rho\gg n^{-1/4}$.

There are $\gg n$ good pins for sufficiently small $\rho$. Each target with lift in $V$ contributes an incidence at all of them except possibly itself. This proves (1) on the component. The similarity graph case was treated in §2, and summation over components completes the proof.

## 5. From a field embedding to a surface

Normalize the true sites by a direct similarity placing two labels of $B$ at $(0,0),(1,0)$. Write $w_x=T_{x,1}+iT_{x,2}$ for the normalized complex coordinates, and set
$$
               K_B=\mathbb Q(w_x,\bar w_x:x\in B),\qquad
               E_B=\mathbb Q((T_x-T_y)^2:x,y\in B).
$$
These fields do not depend on the pair chosen. We can work in the two null coordinates $w_x,\bar w_x$ even when the second configuration has complex coordinates. For any embedding $\sigma$ of $K_B$ into $\mathbb C$ use
$$
             S_{x,1}+i S_{x,2}=\sigma(w_x),\qquad
             S_{x,1}-i S_{x,2}=\sigma(\bar w_x).
$$
Then $(S_x-S_y)^2=\sigma((T_x-T_y)^2)$, so the nonzero and persistence requirements hold without assuming that the embedding commutes with conjugation. A similarity here fixes the two normalizing sites, so it preserves the metric exactly. It acts on the null coordinates by the identity or the swap. In particular, if $\sigma$ moves any element of $E_B$, (1) applies. We can also work before normalization by extending the embedding to include the needed coordinates. A direct similarity on the original sites induces an invertible affine change of the paired coordinates on both sides and preserves degree.

### Separate algebraic relations

Suppose nonzero polynomials $P,Q$ in two variables, of degrees $d_1,d_2$ respectively, satisfy
$$
      P(w_y,\sigma(w_y))=0,\qquad Q(\bar w_y,\sigma(\bar w_y))=0             \tag{4}
$$
on the same set of labels in $B$. If $\sigma$ moves the normalized metric, these labels number $O(d_1d_2\rho n)$. Indeed the product of these two plane curves is a surface of degree at most $d_1d_2$ by Bézout. The same estimate holds for any nonidentity embedding on $K_B$. In the swap case $P(w_y,\bar w_y)=0$ gives the stronger $O(d_1\rho n)$ by §2, since the two null coordinates are an invertible complex linear change.

For an embedding commuting with conjugation only the first relation of (4) is needed, taking $Q$ to be the conjugate polynomial. For instance agreement on $\delta n$ labels with an algebraic function of degree $d$ gives
$$
                      \sum_xD_x\gg\delta n^2/d^2
$$
for any such nonidentity embedding. The constants do not depend on the coefficients or choices of branches. A noncommuting embedding may need a separate constraint on its action on the conjugate sites. [Fractional fields](fractional-fields.md) handles the one-sided nonaffine fractional linear case without that constraint.

### Rational images of two parameters

Fix any subfield $F\subseteq\mathbb C$. Suppose at least $\delta n$ sites, measured in **some** common direct similarity, have their two null coordinates given by
$$
       (w,\bar w)=(A_1(s,t)/A_0(s,t), A_2(s,t)/A_0(s,t)),\qquad
          s,t\in F,\qquad A_0(s,t)\ne0,                                   \tag{5}
$$
where the three complex polynomials have total degree at most $d\ge1$. The coefficients are arbitrary and need not belong to $F$. We obtain
$$
              \rho\le c\delta/d^2\quad\Longrightarrow\quad E_B\subseteq F  \tag{6}
$$
with an absolute $c>0$.

If not, choose an embedding fixing $F$ and moving a normalized squared length. Extend to include the parameters, coefficients and sites by separability and extension of transcendence bases as in Fractional fields §3. For sites in (5) the four paired coordinates lie on the closure of the image of the two-parameter rational map given by (5) together with the same formulas with the coefficients acted on by $\sigma$. This set has dimension at most two and degree at most $4d^2$. In dimension two take two generic affine linear equations on the image. After clearing denominators these have degree at most $2d$ in the parameters. Their isolated solutions include preimages of a generic section of the closure, by the same open-image argument as in §4. In dimension one a generic line in the parameter plane still has dense image in the curve by nonconstancy, giving degree at most $2d$ instead. At most $10\rho n$ labels were outside $B$. Apply (1) on the rest to get (6).

The same proof applies to two real coordinates given by real-valued rational formulas, using their sum and difference with the multiplier $i$ for (5). In particular one can use complex rational images of one parameter $s$ in a conjugation-stable field, by taking $t=\bar s$ and clearing the two denominators. For any field $F$ the same one-parameter statement gives $E_B\subseteq F\bar F$, where the right side is the compositum of $F$ with its conjugate. For the two normalized **complex coordinates** rather than the squared metric there can be a quadratic extension. Polarization gives the real parts of all $w_x$ and the pairwise products of their imaginary parts from the metric. One nonzero purely imaginary part therefore suffices to generate the rest. The distinction matters even on an integer grid with $E_B=\mathbb Q$ and $K_B=\mathbb Q(i)$.


### A restriction even without commutation

Here is a one-sided consequence. Let $H$ be a finite group of automorphisms of $K_B$ containing complex conjugation $c$. Fix labels $Y\subseteq B$ of size at least $\delta n$. Let $\Gamma\subseteq H$ consist of all $\sigma$ admitting some nonzero polynomial $P_\sigma$ of degree at most $d\ge1$ with
$$
                       P_\sigma(w_y,\sigma(w_y))=0\qquad (y\in Y).
$$
For a sufficiently small absolute $c_0$,
$$
              \rho\le c_0\delta/d^4\quad\Longrightarrow\quad
              |\Gamma|\le \sqrt{|H|}.                                    \tag{7}
$$
Indeed, for any $\sigma,\tau\in\Gamma$ apply $\sigma^{-1}$ to both relations, extending to the coefficients. This puts the triples
$$
            (X,U,V)=(\sigma^{-1}(w_y),w_y,\sigma^{-1}\tau(w_y))
$$
on equations $P(X,U)=Q(X,V)=0$ of degree at most $d$. Remove all factors depending solely on $X$, losing at most $2d$ labels by injectivity. A remaining constant polynomial already precludes further labels. Otherwise the two equations have no common factor, since any such factor would depend solely on $X$. By Bézout their intersection has dimension at most one and degree at most $d^2$. Its projection to $(U,V)$ therefore gives a nonzero polynomial relation of degree at most $d^2$, taking a line through each isolated point if needed.

If some $\gamma\in\Gamma^{-1}\Gamma$ also belongs to $c(\Gamma^{-1}\Gamma)c$, apply this argument to $\gamma$ and $c\gamma c$, conjugating the second relation. This gives (4) with $d_1,d_2\le d^2$ on at least $\delta n-4d$ labels. Since $\rho n\ge 1-1/n$, the hypothesis of (7) makes this impossible unless $\gamma$ is the identity. Consequently $(\sigma,\tau)\mapsto\sigma\tau^{-1}$ is injective from $\Gamma\times c\Gamma c$ to $H$, proving (7).

In fact if $c\sigma c=\sigma$ or $\sigma^{-1}$, a single low-degree relation for $\sigma$ costs $O(d^2\rho n)$ labels unless $\sigma$ is the identity. The inverse also admits a degree-$d$ relation on those same labels, by applying $\sigma^{-1}$ to the equation and interchanging the variables. Conjugating the appropriate relation now gives (4).

## 6. Polynomial relations on pairs of lengths

Return to the hypotheses of (1) with no common similarity. Put
$$
                 L_{xy}=(T_x-T_y)^2,\qquad M_{xy}=(S_x-S_y)^2 .
$$
For nonzero polynomials $G_x$ in two variables of degree at most $e\ge1$, consider the ordered pairs $x\ne y$ in $B$ with
$$
                         G_x(L_{xy},M_{xy})=0 .
$$
Their number is
$$
    \begin{cases}
                  O(e\sqrt\rho\,n^2) &\text{for arbitrary }G_x,\\
                  O(e^2\rho n^2) &\text{if all }G_x=G\text{ are the same}.
    \end{cases}                                                           \tag{8}
$$
For equations $M_{xy}=k_x L_{xy}$ the sharper $O(\rho n^2)$ even with varying $k_x$ is known from [Scale agreement](scale-agreement.md). The interest of (8) is in nonlinear relations.

### Intersection of two rows

Put $H_x=\{y\in B:G_x(L_{xy},M_{xy})=0\}$, including the diagonal if it satisfies the equation. For distinct pins $x,x'$ the map
$$
        (Y,Z)\longmapsto(Q_{T_x},Q_{T_{x'}},R_{S_x},R_{S_{x'}})
$$
has fibers of size at most four. On each side subtract the equations to get a line perpendicular to the difference of the pins. Its direction has nonzero square by hypothesis, so the remaining quadratic has at most two solutions on the line. The two polynomial conditions in the image involve disjoint pairs of coordinates and thus cut out a set of dimension at most two. Its inverse image has dimension at most two by finiteness of the fibers. This inverse image is cut out by two polynomials of degree at most $2e$, so has degree at most $4e^2$. By (1),
$$
                     |H_x\cap H_{x'}|\ll e^2\rho n .                       \tag{9}
$$
Squaring the target degrees and applying Cauchy–Schwarz gives the first bound in (8), using $\rho n\gg1$.

### Packing when the equation is fixed

Let $G_x=G$ and write $\sum_x |H_x|=\lambda n^2$. Suppose $\lambda$ exceeds a sufficiently large absolute multiple of $e^2\rho$. At least $\lambda n/2$ rows have size at least $\lambda n/2$. By (9) any two of these rows differ on at least $\lambda n/2$ labels. Regard them as binary strings of length $n$ with zeros on targets outside $B$.

For any $m$ target labels the number of distinct patterns of these rows is at most
$$
                              \binom{2em+4}{4}.                           \tag{10}
$$
Indeed for each target $y\in B$ use $G((T_y-a)^2,(S_y-A)^2)$ as a polynomial in the four pin variables $(a,A)$, taking constant one for labels outside $B$. For each realized support of nonzero evaluations take the product of the corresponding polynomials. These products are linearly independent. On one witness per support their evaluation matrix is triangular in order of support size, with nonzero diagonal, since a product can be nonzero only on a superset of its support. Counting monomials gives (10). In particular the VC dimension $v$, the largest number of coordinates realizing every binary pattern, is $O(\log(2e))$, by $2^v\le\binom{2ev+4}4$.

We include the packing argument to avoid losing a factor of $\log n$. Restrict the $r\ge\lambda n/2$ large rows to $m$ independent uniform coordinates, with replacement. Give each distinct projected string mass equal to its number of originating rows. Join strings at Hamming distance one, weighting an edge by the smaller of its endpoint masses. The total edge weight is at most $vr$.

In fact a family of binary strings of VC dimension at most $v$ has at most $v$ times its size in unweighted edges. To see this, split by the last bit into the two prefix families $U,V$. The number of edges in the prefix coordinates is bounded by the sum of the edge counts for $U\cup V$ and $U\cap V$. The latter family has VC dimension at most $v-1$ if nonempty, since a shattered set extends by the last bit. There are exactly $|U\cap V|$ last-bit edges. Induction on the length gives the claim, with empty families and dimension zero immediate. Apply this to strings of mass at least $j$ for each positive integer $j$ and sum, obtaining the weight bound. Repetition of a coordinate cannot increase VC dimension.

Fix one of the $m$ positions and reveal all others. In a block of $b$ original rows agreeing there, the last random test splits the rows into classes of sizes $b_0,b_1$. Their contribution to the edges in the fixed position is $\min(b_0,b_1)\ge b_0 b_1/b$, with expectation at least $(b-1)\lambda/4$ by counting the $\binom b2$ pairs and their separation probabilities. Summing over blocks and positions gives, for $N_{m-1}$ the number of distinct restrictions to $m-1$ samples,
$$
                  vr\ge\frac{m\lambda}4(r-\mathbb E N_{m-1}).
$$
Take $m=\lceil 8(v+1)/\lambda\rceil$ and use (10). We get
$$
              \lambda n\ll r\ll (em)^4,\qquad
              \lambda^5 n\ll(e\log(2e))^4.
$$
By [Consecutive chords §2](arcs.md), $\rho\gg n^{-1/5}$, since the full family at step one gives a bisector of population both $\gg \rho^{-2}$ and $O(\sqrt{n\rho})$ when $\rho$ is sufficiently small. Thus $\lambda\ll(e\log(2e))^{4/5}\rho\ll e^2\rho$. This completes (8).

### A field test on distances

Use the normalization of §5. Suppose at least $\delta n^2$ ordered pairs of distinct labels have their squared lengths in
$$
               \{\varphi(t):t\in F,\ t\text{ not a pole}\}
$$
for one rational function $\varphi$ of degree at most $e\ge1$ with arbitrary complex coefficients. Then $\rho\le c\delta/e^2$ for sufficiently small absolute $c$ implies $E_B\subseteq F$. Indeed, otherwise choose an embedding fixing $F$ and moving the normalized metric. The paired distances satisfy a common polynomial of degree at most $2e$, from the curve parametrized by $\varphi$ and the rational function obtained by applying the embedding to its coefficients. Intersecting with a general line and clearing denominators gives this degree bound as in §5. In the constant case take a line through the point. At most $20\rho n^2$ pairs use sites outside $B$. Apply (8) to the others. A common change of squared length unit is harmless since it can be absorbed into $\varphi$.

## 7. Optional refinement with a quantitative pinned bound

Assume the unrestricted lower bound $\rho\ge \exp(-C\sqrt{\log(2n)})$ proposed in [Quantitative pins](quantitative-pins.md), with fixed $C$. The preceding sections do not use this assumption. Under it, the sharper $O(e^2\rho n^2)$ in (8) holds even for **arbitrary row equations** when
$$
                         e\le c_C(\log(2n))^{1/4}.                         \tag{11}
$$
More generally suppose there are $q$ parameters per row, including the four pin coordinates, so that for each target $y$ the test at $x$ is the vanishing of one polynomial of degree at most $D$ on the parameters of $x$. We still require (9), which follows automatically for the row equations of §6. The same estimate holds when $q\le c_C\sqrt{\log(2n)}$ and $D\le(\log(2n))^{10}$.

To see this, repeat the large-row selection of §6. A sample of $m=\lceil 8\log(2n)/\lambda\rceil$ random labels distinguishes all the $r$ large rows with positive probability, since the failure probability is at most $n^2\exp(-m\lambda/2)$. Thus by the product argument in (10)
$$
                    \lambda n/2\le r\le \binom{Dm+q}{q}.
$$
With $\lambda$ larger than a sufficiently large constant times $e^2\rho$, the left side is at least $n^{3/4}$ for large $n$. The logarithm of the right side is at most $q\log(Dm+q)\le q(C+1)\sqrt{\log(2n)}$ for sufficiently large $n$, impossible for small enough $c_C$. Bounded sizes are covered by changing the implied constant. For (11) simply take $q=4+\binom{e+2}2$, using the coefficients of the row equation as additional parameters. The degree is at most $2e+1$. For any fixed $e$ the same conclusion for sufficiently large $n$ uses only $\rho\ge n^{-o(1)}$, as supplied by [the weak pinned theorem](https://github.com/openai/math/tree/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026).

### Rational images varying by pin

In the field test of §6 allow $\varphi$ to depend on the pin, still with degree bounded by $e$. Then the same implication
$$
          \rho\le c\delta/e^2\quad\Longrightarrow\quad E_B\subseteq F
$$
holds under the quantitative assumption through $e\le c_C\sqrt{\log(2n)}$. Here the constants may depend on $C$. Indeed for $\varphi_x=A/B$ nonconstant in reduced form of degree $h\le e$, write $\sigma\varphi_x=A'/B'$ using the embedding from §6. A row equation for $L,M$ is the resultant in the parameter of the two binary forms
$$
                            A-LB,\qquad A'-MB'
$$
homogenized to degree $h$. The resultant vanishes for every common parameter and is a nonzero polynomial in $L,M$ of total degree at most $2h$. In fact for fixed $L$ the first equation has finitely many roots on the projective line. None is a base point of $A',B'$ by coprimality and the choice of $h$, so all but finitely many $M$ avoid these roots. Use the $4(h+1)$ coefficients and four pin coordinates as parameters. The Sylvester determinant has size $2h$ with entries of degree at most three in these parameters on each fixed target, giving $D\le 6h$.

There is a minor issue of having different $h$ in different rows. In the separation argument bound the number of patterns by the sum of the bounds over $1\le h\le e$ with one extra class for constants, which use $L-\varphi_x=0$. This adds only $\log(e+1)$ in the logarithm estimate. The two-row bound (9) applies even across different classes. Thus the conclusion follows by the same argument, using $q\le4e+8$. As before one must charge the pairs outside $B$.

## 8. Scope and checks

The [finite check](check_lift_surfaces.py) and [saved output](lift-surfaces-results.txt) test dependence for a nonlinear graph in null coordinates, the cubic residual after solving two equations, a surface with an exceptional circle, a quadratic-field grid under an embedding, the group product injection, the weighted edges of projected binary families, and a resultant with a root at infinity. These finite tests check the mechanisms, without verifying the asymptotic claims.

A relation on only one of the two null coordinates of a single noncommuting embedding generally defines a hypersurface in four variables. The surface estimate alone does not cover that case. Without a source of low-degree correspondences or enough paired length agreements the unrestricted sharp sum estimate remains open.
