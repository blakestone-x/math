# Agreement of squared lengths with a separate factor at each pin

**28 December 2026 · Proposed proof for independent review**

[Local scales](local-scales.md) · [Common scale](length-fields.md) · [Checks](check_scale_agreement.py) · [Output](scale-agreement-results.txt)

## 1. Comparing two realizations

Use the notation of [Local scales §1](local-scales.md). We prove its degree estimate (1) by comparing two sets of coordinates. Take real coordinates $T_a$ of the sites of $B$ after applying a direct similarity putting $p,q$ at $(0,0),(1,0)$. Then $(T_a-T_b)^2=L_{ab}$, using $v^2=v_1^2+v_2^2$ and the associated **bilinear** dot product, including on complex vectors.

Consider any other list $S_a\in\mathbb C^2$ indexed by $B$ such that

* all squared separations of distinct sites are nonzero,
* every positive pinned equality among sites of $B$ still holds in $S$, and
* there is no common similarity $S_a=AT_a+h$ on all labels, with $A^{\mathsf T}A=\kappa I$ for some $\kappa\ne0$.

For arbitrary nonzero $k_x\in\mathbb C$, one per pin in $B$, call $x\to y$ an agreement if $x,y\in B$ are distinct and
$$
                   (S_x-S_y)^2=k_x(T_x-T_y)^2 .                         \tag{1}
$$
We claim there are at most $O(\rho n^2)$ ordered agreements. We use no assumption that (1) also holds with $x,y$ reversed.

We use four preliminary bounds.

* A fixed similarity holds on at most $8\rho n+2$ labels. Otherwise each site in $B$ with $D_x\le4\rho n$ sees a noncollinear triple among those labels at one positive distance. The two bisector equations are nonsingular in $S$ so the same similarity gives $S_x$. At least $3n/4$ sites meet this distance threshold and all belong to $B$ for small $\rho$. Repeat for all of $B$ using $D_x\le n/10$. This contradicts the last hypothesis.
* Every nonzero polynomial of degree at most four on $T$ vanishes at most at $O(\rho n)$ of the sites, even for complex coefficients. Choose a pin with $D_x\le2\rho n$ avoiding the centers of any circular factors. At least $n/2$ sites meet this threshold and at most two centers are excluded. Each positive circle meets the zero set in at most eight points by Bézout, as in [Length fields §2](length-fields.md).
* We have $\rho\gg n^{-1/5}$ by [Consecutive chords §2](arcs.md#2-a-bound-for-several-steps-in-circular-order), taking all the arms and step one. For small $\rho$ some bisector has population both $\gg\rho^{-2}$ and $O(\sqrt{n\rho})$. In particular $\rho n\ge1$.
* Every complex line contains at most $2\rho n+1$ labels of $S$. A pin with $D_x\le\rho n$ belongs to $B$, and in the second realization it sees at most $D_x$ distinct nonzero squared separations, as each original equality persists. For a line containing two labels its direction has nonzero square. The quadratic equation on that line for each value has at most two solutions. Allow one more label for the pin.

The need to consider inversions comes from (1) on targets lying on one circle. An inversion about their circle fixes all of them and can move a pin while rescaling all its squared distances to those targets.

## 2. Removing comparisons explained by inversion

For $o\in\mathbb R^2$ consider maps
$$
              f(t)=h+M(t-o)/(t-o)^2,\qquad
                        M^{\mathsf T}M=\kappa I,\quad\kappa\ne0          \tag{2}
$$
with complex coefficients, undefined at $o$. A label belongs to this map if $T_x\ne o$ and $S_x=f(T_x)$.

The maps fall into two types. In the coordinates $t^\pm=t_1\pm i t_2$, the plus coordinate of $f(t)$ has one of the two forms
$$
                         h^+ + c/(t^\pm-o^\pm)
$$
with $c\ne0$. Indeed $\xi^2=\xi^+\xi^-$, so the two rows of a linear similarity in these coordinates scale them separately, possibly with a swap. The minus coordinate of $f$ uses the opposite input sign, with its own nonzero multiplier. Two different maps of the same type share at most two labels. The $T_x$ are real so either coordinate distinguishes all the input points. Three common values give identical fractional linear functions for both output coordinates and determine the map including its pole and coefficients.

Call a map rich if it has more than $2\sqrt n$ labels. There are only finitely many rich maps. Within each type their total population is $O(n)$. In fact for $m$ such maps with total population $I$, Cauchy–Schwarz on label degrees gives $I^2\le n(I+2m^2)$ and $I>2\sqrt n\,m$ if $m>0$.

For each rich map and each of its labels $x$, delete agreements $x\to y$ with
$$
                        (T_y-o)^2=\frac{\kappa}{k_x(T_x-o)^2}.            \tag{3}
$$
There are $O(\rho n)$ possible targets per such choice, by §1. The total deletion costs $O(\rho n^2)$ agreements, even if many maps use the same label.

To explain the radius in (3), suppose a positive circle $C$ with center $o$ and radius $r$ carries at least five distinct targets with $S_y=h+A(T_y-o)$, where $A^{\mathsf T}A=sI$, $s\ne0$. If a pin $x$ satisfies (1) for these targets, put
$$
                 u=T_x-o,\qquad v=A^{-1}(S_x-h),\qquad l=k_x/s .
$$
With $t=T_y-o$, the condition is $(v-t)^2=l(u-t)^2$. Comparing the affine functions on $t^2=r^2$ gives
$$
                 v=lu,\qquad (l-1)(lu^2-r^2)=0 .                        \tag{4}
$$
Three distinct targets suffice here. Either the similarity holds at $x$, or $u\ne0$ and $x$ belongs to (2) with $M=r^2 A$. In this second case $\kappa=r^4 s$ and (3) holds for all those targets. Thus if this map is rich, no agreement to these targets of this second kind survived the deletion.

## 3. A large common target set

Suppose at least $\delta n^2$ agreements remain, where $\delta\ge C_0\rho$ for a sufficiently large absolute $C_0$. Work with the bipartite graph of these directed edges. Repeatedly prune vertices on either side of degree below $\delta n/4$. At least $\delta n^2/2$ edges remain.

Count ordered triples of distinct pins adjacent to a common target. Summing falling factorials of the target degrees gives $\gg\delta^3n^4$ incidences of triples and targets. At each target, after two distinct pins are selected, choices for the third that are collinear in **either** realization are at most $O(\rho n)$ by §1. Hence some triple of pins $a,b,c$ noncollinear in both realizations has a common target set $Y$ of size $\gg\delta^3n$.

We will use the following fact for any subset $Z\subseteq Y$. At least $\delta n/8$ pins each see at least $\delta |Z|/8$ members of $Z$ along edges of this graph, by summing the degrees on $Z$ when it is nonempty. Indeed fewer such pins could account for less than $\delta n|Z|/4$ edges.

Put $V(t)=(1,t_1,t_2,t^2)^{\mathsf T}$ and let $J$ be the symmetric invertible matrix such that
$$
                  V(t)^{\mathsf T} J V(u)=(t-u)^2 .
$$
Thus $J$ has corner entries $J_{14}=J_{41}=1$, diagonal entries $-2$ in the middle and zeros elsewhere. There is an invertible matrix $\Phi$ with first row $(1,0,0,0)$ and
$$
                         V(S_y)=\Phi V(T_y)\quad(y\in Y).                \tag{5}
$$
In fact, take a matrix with first row $(1,0,0,0)$ and three rows $V(S_x)^{\mathsf T}J$ for $x=a,b,c$, and a second with the same first row and the rows $k_xV(T_x)^{\mathsf T}J$. Both are invertible by noncollinearity. The inverse of the first times the second gives (5). In particular on $Y$
$$
                     S_y=d+L T_y+e\,T_y^2                               \tag{6}
$$
for a vector $e$, a matrix $L$ and a translation $d$. These quantities need not be real.

### Ruling out large circular and linear subsets of $Y$

Suppose a real circle contains a subset $Z\subseteq Y$ of size at least $80/\delta$, with center $o$ and radius $r>0$. On $Z$ we can write $S_y=h+A(T_y-o)$ since $T_y^2$ is affine on this circle. Also $S_y^2$ is affine in $T_y$ there by the last row of (5). Expanding the square gives a polynomial of degree at most two vanishing at more than four points of this circle. It is therefore a multiple of the circle equation by Bézout, allowing the zero polynomial. This forces $A^{\mathsf T}A=sI$. The scalar $s$ is nonzero since the separations in $S$ are nonzero in squared form.

At least $\delta n/8$ pins each see at least five targets of $Z$. By (4) each belongs to one fixed similarity or to one fixed map (2). At most $8\rho n+2$ pins can belong to the similarity, and $\delta n/8-(8\rho n+2)>2\sqrt n$ for our choices by §1. Thus the other map is rich and all edges of the second kind under consideration were deleted. This is impossible.

If such a $Z$ lies on a line, parametrize the line by $o+t u$ with $u$ a real unit vector. Write $S_y=h+t v+t^2 w$ by (6). As $S_y^2$ is of degree at most two in $t$ on these labels by (5), comparison of coefficients at five or more values gives $w^2=v\cdot w=0$. If $w\ne0$, its perpendicular space is the span of $w$ and all squared separations in $S$ on $Z$ vanish. Hence $w=0$, and $v^2=s\ne0$.

For the $\delta n/8$ or more pins with at least five of these targets, comparing quadratic coefficients of (1) gives $k_x=s$. In the orthogonal frames $(u,u^\perp)$ at $o$ and $(v,v^\perp)$ at $h$, with $\perp$ denoting a quarter turn, the two coordinates of each pin therefore agree up to a sign on the second. This follows by comparing the linear and constant terms. The pins lie in the union of two fixed similarity classes, again impossible by §1.


## 4. The dual equations force a single similarity

At least $\delta n/8$ pins $x$ have at least $\delta|Y|/8\gg\delta^4 n$ neighbors in $Y$. This exceeds $80/\delta$ because $\delta^5 n$ can be taken as large as needed by §1 and the choice of $C_0$. For each such pin the vectors $V(T_y)$ on its neighbors in $Y$ span $\mathbb C^4$. Otherwise a nonzero expression linear in $1,t_1,t_2,t^2$ would vanish there. Taking a nonzero real or imaginary part, this puts all of them on a real circle or line, excluded in §3.

Thus for each of these pins (1) and (5) give an identity of rows
$$
                   V(S_x)^{\mathsf T}J\Phi=k_x V(T_x)^{\mathsf T}J.
$$
Set $D=J^{-1}\Phi^{-\mathsf T}J$, with inverse transpose indicated by $-\mathsf T$. We have $V(S_x)=k_x D V(T_x)$. Hence
$$
                        V(T_x)^{\mathsf T}D^{\mathsf T}JD V(T_x)=0.
$$
This polynomial in $T_x$ has degree at most four. It vanishes identically by §1 since we have at least $\delta n/8$ such pins. The unique homogeneous quadric up to scale vanishing identically on $V(t)$ has matrix $J$. Indeed the ten quadratic monomials restrict to a nine-dimensional space with basis (3) of [Local scales](local-scales.md). Consequently $D^{\mathsf T}JD=sJ$ for $s\ne0$. Since $D$ is the inverse of the adjoint of $\Phi$ for $J$, this gives $\Phi=D/s$. In particular $D$ has first row $(s,0,0,0)$, so $k_x=1/s$ at every pin in this group.

For any two of these pins the bilinear identity now gives
$$
                         (S_x-S_z)^2=s^{-1}(T_x-T_z)^2 .
$$
They all belong to one similarity class. Indeed there is a noncollinear triple among them by §1. Its two independent differences determine a linear map with the required Gram matrix by polarization. The differences to every other site are determined by their dot products with that basis. This contradicts the first bound in §1 and proves the agreement claim, including the deleted edges.


## 5. Embeddings and individual degrees

Return to [Local scales (1)](local-scales.md). Put $\alpha_x=\lambda_x |p-q|^2$, so $d_{xy}=\alpha_x L_{xy}$ within $B$. Work in the finitely generated field
$$
                K=E(\alpha_x,T_{x,1},T_{x,2}:x\in B)
$$
over $F$. Let $\sigma:K\to\mathbb C$ fix $F$ but move some element of $E$. Set $S_x=\sigma(T_x)$ coordinatewise. Injectivity gives nonzero squared separations and preserves noncollinearity, and the equalities are preserved. Any common similarity would have squared scale one by $L_{pq}=1$, so would fix every generator of $E$, which is impossible. The observations fixed by $\sigma$ give precisely (1) for
$$
                          k_x=\alpha_x/\sigma(\alpha_x).
$$
Thus each such embedding fixes the observations on at most $O(\rho n^2)$ pairs in $B$.

Suppose $r=[E:F]>d$. For finite $r$ use the finite extension $K_0$ of $E$ obtained by adjoining to it all observations inside $B$ of degree at most $d$ over $F$. Draw a uniform embedding of $K_0$ over $F$ conditioned to be nonidentity on $E$, and extend it to $K$ into $\mathbb C$. For example fix a transcendence basis over $K_0$, which is still independent over the embedded copy because $K_0/F$ is algebraic, then extend over the algebraic part.

A specified observation of degree $f\le d$ is fixed before conditioning with probability $1/f$. Given that it is fixed, the probability that $E$ is fixed as well is
$$
                   \frac{1}{[E(d_{xy}):F(d_{xy})]}\le\frac12
$$
by separability and $r>f$. Thus conditional on moving $E$ the observation is fixed with probability at least $1/(2d)$. This step allows scales outside $E$.

If $r$ is infinite, choose a transcendental element of $E$ over $F$ and extend it to a transcendence basis of $K$ over the subfield of elements algebraic over $F$. Translate that basis element by one and fix all others and this subfield. An extension into $\mathbb C$ moves $E$ and fixes every finite-degree observation. Averaging the agreement bound in either case proves the desired $O(d\rho)$ probability, including $O(\rho)$ for pairs meeting the complement of $B$.

## 6. Uniqueness and joint fields

The agreement bound gives a geometric conclusion **without field assumptions**. Suppose a second distinct-site planar realization preserves the positive equalities on $B$, possibly with extra ties. Give this realization its own positive scale at each pin. If the two scaled measurements coincide on more than $C\rho n^2$ ordered pairs in $B$, for sufficiently large absolute $C$, the realizations on $B$ are similar, allowing reflection. Indeed this is (1) with $k_x$ the ratio of the two scales at $x$, using the normalized $T$ coordinates. There is no assumption on the pattern of the measured pairs.

For fields the conditional averaging in §5 gives the simultaneous bound
$$
        \mathbb E_{x,y}
           \frac{\mathbf1_{\{E\not\subseteq F(d_{xy})\}}}{[F(d_{xy}):F]}
                    \ll \rho ,                                           \tag{7}
$$
interpreting an infinite denominator as giving zero. If $1<r<\infty$, use all finite-degree observations inside $B$ in place of those of degree at most $d$ when forming $K_0$. The same lower bound $1/(2f)$ applies whenever $E$ is not contained in the field of the observation. The other cases follow directly from §5 or are trivial.

In particular **any** set of more than $C\rho n^2$ observations within $B$ jointly generates a field over $F$ containing $E$. Apply the degree test of [Local scales](local-scales.md) with $d=1$ and base field enlarged to include those observations. Equivalently every normalized squared length is a rational expression over $F$ in the supplied observations. For the rational expression conclusion one can take $F=\mathbb Q$ regardless of the degrees or heights of the inputs. This gives no absolute bound on expression size. The short constructions in [Local heights](local-heights.md) permit square-root choices.

## 7. A few random ratios generate the metric field

Here is a consequence using a previous recovery result, with no individual degree condition. Write $U=\sqrt{\log(2n)\log\log(2n)}$. Choose a reference $z_x\in B\setminus\{x\}$ separately for each $x\in B$. Take independent draws of uniform ordered pairs $x,y$ of distinct labels **within** $B$, observing
$$
                              L_{xy}/L_{xz_x}.
$$
For $\rho$ sufficiently small, $\lceil\exp(CU)\rceil$ draws generate $E$ over $F$ with probability at least $1-n^{-10}$ for an absolute $C$. One can also draw the reference afresh uniformly at each pin, independently of the target. We use the proposed recovery theorem of [Random pins §§1,4](random-pins.md). No coordinates are supplied to the sampling experiment.

On $B$ the maximum number of positive distances is at most $n/10\le|B|/4$. By that theorem there is one list of $k\le\exp(C_1 U)$ sites such that all real $T$ coordinates are ratios of rational polynomials of degree $O(n)$ in their $2k$ coordinates. Fix the choices of formulas once and for all at this realization. Every embedding of $E$ over $F$ extends to these coordinates, since they are algebraic over $E$ by polarization. The same formulas with the same nonvanishing denominators hold under the extension.

For each possible draw test whether its ratio is fixed by the embedding. On the images of the $2k$ coordinates this is a polynomial zero test of degree $O(n)$ after clearing denominators, with the actual ratio as a constant. There are $m\le n^3$ tests. For any $m$ polynomials of degree at most $D$ on $q$ variables the number of patterns of zero and nonzero values is at most
$$
                             \binom{mD+q}{q}.
$$
Indeed for every realizable nonzero support $I$ use the product of the polynomials in $I$. Evaluating at one realization of each support gives a triangular matrix in order of support size, with nonzero diagonal, since such a product is nonzero only on a superset of $I$. These products are independent in the space of degree at most $mD$.

Thus there are at most $\exp(O(k\log n))$ distinct patterns across all embeddings. For a nonidentity embedding the probability of agreement in one draw is at most $O(\rho)$ by §§1–4, taking $k_x$ to be the image of $L_{xz_x}$ divided by $L_{xz_x}$. For random references average this bound over choices of all references. A union bound over patterns gives probability at most
$$
              \exp(O(k\log n))\, (C_2\rho)^{\lceil\exp(CU)\rceil}
                        \le n^{-10}
$$
that any nonidentity embedding fixes every draw, by first taking $\rho$ small and then $C$ large. If the generated subfield were proper in $E$, a nonidentity embedding fixing that subfield would exist by separability or translation of a transcendence basis. This proves the claim. It gives generation of the metric field, with no assertion that short rational expressions in these sampled ratios are available.

### Uniqueness even with erroneous ratios

In the same experiment and with the **positive equalities within $B$ supplied**, the draws also determine the distinct-site real realization on $B$ up to similarity, with probability at least $1-n^{-10}$. More generally for each fixed $0<\epsilon<1/2$ this uniqueness holds even after an adversary changes the values of up to a fraction $1/2-\epsilon$ of the draws. The required smallness of $\rho$ and the choice of $C$ can depend on $\epsilon$. The sampled labels and positive equalities stay intact. We prove uniqueness, with no claim of a fast decoder for the corrupted observations.

We need to count agreement patterns for competing real realizations on $B$ that preserve the equalities, allowing extra ties. Fix a single comparison list as in [Random pins §1](random-pins.md) on the original sites of $B$, by taking the two cyclic neighbors on every positive circle with at least three targets there. Each pin has at least $|B|-1-2D_x\ge |B|/2$ eligible targets for small $\rho$ and large $n$. Every competitor satisfies this very same list. Apply the random-pin theorem to each competing realization separately. Thus for each one there exists a successful choice of $k\le\exp(C_1 U)$ seed sites for the decoder of that note, increasing the absolute constant if necessary. The choice can vary with the realization. There are at most $\exp(O(k\log n))$ choices of seed labels, using the common upper bound for $k$.

Fix one choice. We explain why a list of only $n^{O(1)}$ polynomial zero tests of degrees $n^{O(1)}$ on the real seed coordinates suffices to record the ratio agreement pattern on every successful input.

1. Write $M$ for the comparison matrix of the sampled pins in [Random pins §4](random-pins.md), with linear entries in the seed coordinates. Use the columns of the orthogonal projection onto its kernel in place of a basis. This projection is
$$
                   \lim_{t\downarrow0}t(M^{\mathsf T}M+tI)^{-1}
$$
   by diagonalization. Expand the determinant and the entries of $t$ times the adjugate in $t$. Their coefficients are polynomials of degree $O(n)$ in the input. Taking the lowest nonzero coefficient index for the determinant and dividing at that same index in every numerator gives the projection, including zero entries. There are $O(n)$ possible indices and just polynomially many coefficient zero tests.

2. On each such branch, for every eligible triple of targets at a pin try the linear test of [Random pins (4)](random-pins.md), clearing the common denominator. The system $Aq=b$ for the two pin coordinates has coefficient rank two, since the true lifts of this competitor are in the kernel and the three distinct targets on its circle are noncollinear. Use the candidate $(A^{\mathsf T}A)^{-1}A^{\mathsf T}b$ and test every residual for zero. This uses polynomially many polynomials of degree $O(n)$ since the inverse is two by two. Take the first consistent triple in label order.
3. For a pin left over, take the first eligible triple all of whose sites were just recovered, and use its circumcenter. Successful inputs always have such triples by that decoder. There are polynomially many possible formulas per pin, since each uses three first-stage outputs and there is just one further round. Include the tests for all possible choices of formulas for the three labels of each possible ratio draw, comparing with the original ratio. Record denominators too. Each composition has bounded depth and uses a bounded number of the first-stage formulas, so these lists and degrees remain polynomial.

The zero-pattern argument above and the union over seed labels now give at most $\exp(O(k\log n))$ patterns. For every competitor outside the original similarity class, §§1–4 bound the probability of one agreement by $C_2\rho$. Indeed for a fixed reference at each pin take $k_x$ to be the ratio of the competitor's squared reference distance to the original one, then average if appropriate. For $m_0$ independent draws the probability of at least $2\epsilon m_0$ agreements with any such pattern is at most
$$
                 \exp(O(k\log n))\,2^{m_0}(C_2\rho)^{2\epsilon m_0}.
$$
This is below $n^{-10}$ for the stated choices. Any two realizations differing from the received values on at most $(1/2-\epsilon)m_0$ draws each would have to agree on at least $2\epsilon m_0$ of the original draws if one is the true realization. This gives the asserted uniqueness.

## 8. Verification and limitations

[The diagnostic](check_scale_agreement.py) uses exact arithmetic for the lift, dual rows and both inversion types. It includes an example where rank eight does not force the common scale. The kernel projector and residual tests recover 35 of 36 sites directly on the square example of [Random pins](random-pins.md), leaving one final circumcenter. It also checks a rectangle changing into a square with 704 additional pinned equalities, testing every reference choice at each pin. See [the output](scale-agreement-results.txt). It does not verify the asymptotic count.

The third hypothesis in §1 is essential for the agreement bound. A similarity gives complete agreement for the correct scales. The argument leaves open how to exploit a large number of different embeddings, all of which have few agreements. In particular it does not rule out the possibility that almost all ratios have large degree in a counterexample to the sharp pin sum.
