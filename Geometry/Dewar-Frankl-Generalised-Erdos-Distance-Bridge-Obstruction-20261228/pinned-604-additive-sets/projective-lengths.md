# Recovering the metric with unknown factors at both ends

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Local units](local-scales.md) · [Agreement](scale-agreement.md) · [Heights](local-heights.md) · [Output](projective-lengths-results.txt) · [Checks](check_projective_lengths.py)

## 1. Statements

For $n\ge3$ distinct labeled sites $T_x\in\mathbb R^2$ write $D_x$ for the number of distinct positive distances at $x$ and set
$$
    \rho=n^{-2}\sum_x D_x,\qquad B=\{x:D_x\le n/10\}.
$$
Suppose $\rho$ is sufficiently small. For any distinct $p,q\in B$ put
$$
      l_{xy}=|T_x-T_y|^2,\qquad L_{xy}=l_{xy}/l_{pq}.
$$
Assign **arbitrary nonzero complex** $\lambda_x,\mu_y$ in the two roles and observe
$$
                         d_{xy}=\lambda_x\mu_y l_{xy}
                 \qquad (x\ne y).                                        \tag{1}
$$
The two factors at one site need not agree. Neither list is supplied. Our proposed bounds extend [Local units](local-scales.md).

**Field.** For any field $F\subseteq\mathbb C$ write $E=F(L_{xy}:x,y\in B)$. For a uniform ordered pair of distinct sites and any integer $d\ge1$,
$$
        [E:F]>d\quad\Longrightarrow\quad
                     \Pr([F(d_{xy}):F]\le d)\ll d\rho.                     \tag{2}
$$
This allows infinite degree. In particular if the observations on at least $C\rho n^2$ pairs lie in $F$, for sufficiently large absolute $C$, every normalized squared length on $B$ belongs to $F$.

**Height.** If the observations on at least $C\rho n^2$ pairs are algebraic of absolute multiplicative Weil height at most $H\ge2$, then every $L_{xy}$ on $B$ is algebraic of height $H^{O(1)}$. Each uses just a bounded number of observations, field operations and square roots. This is an existence bound with choices of data, branches and signs permitted to depend on the configuration. There is no degree restriction on the inputs.

**Agreement.** Suppose $S_x\in\mathbb C^2$ for $x\in B$ have all squared separations nonzero on distinct sites, using the bilinear dot product. Assume that every pinned tie on $B$ persists. Unless $S$ is one complex similarity of $T$ on $B$, for any nonzero $\alpha_x,\beta_y\in\mathbb C$ we have
$$
        \#\{x\ne y\text{ in }B:(S_x-S_y)^2=\alpha_x\beta_y l_{xy}\}
                                     \ll\rho n^2.                          \tag{3}
$$
Here a similarity has the form $S_x=A T_x+b$ with $A^{\mathsf T}A=cI$, $c\ne0$. The estimate does not require that the directed edge set be symmetric. In particular on sufficiently many ordered pairs, corrected values known only up to the factors in (1), together with all the ties, determine the similarity class on $B$.

### An example with no chosen units

For fixed distinct $a,b$ and variable $x,y$ each distinct from $a,b$ and one another, take the squared absolute cross ratio
$$
                          \frac{l_{ab}l_{xy}}{l_{xb}l_{ay}}.                \tag{4}
$$
It has form (1) on these pairs. The same degree and height tests work with four random distinct labels by conditioning on $a,b$ and using the uniform bounds. For $a,b\in B$ the values within $B$ lie in $E$. Thus when $r=[E:F]$ is finite a random such cross ratio generates $E$ over $F$ except with probability $O(r\rho)$, by (2) with $r-1$ if $r>1$.

This gives a necessary condition on a failure of the sharp sum in [Erdős 604](https://www.erdosproblems.com/604). If with fixed positive probability any of the tests (1) or (4) has degree at most $d=O(\sqrt{\log(2n)})$ over $F$, then eventually $[E:F]\le d$. A polynomial height bound on a fixed positive probability gives polynomial individual heights throughout the normalized configuration of $B$. For the complex normalized coordinates $(T_x-T_p)/(T_q-T_p)$ use polarization and one square root as in [Length fields §1](length-fields.md). For a failure of the maximum bound eventually $B$ is the entire set.

### The reconstruction issue

Inversion about a point off the sites preserves (1) after changing both sets of factors. The inversion ambiguity disappears on a sufficiently large patch once the pinned ties are used. Two circles with a common center determine a line in the projective model, and two centers locate the original point at infinity. We use this both to prove (3) and to bound heights. The starting data on a patch may be very incomplete. In particular a family of common targets might itself lie on one circle.

## 2. The quadric and the point at infinity

Use column vectors and the symmetric bilinear form with matrix $J$ given by
$$
 V(t)=(1,t_1,t_2,t^2)^{\mathsf T},\quad e=(0,0,0,1)^{\mathsf T},\quad
        [u,v]=u^{\mathsf T}Jv=u_1v_4+u_4v_1-2u_2v_2-2u_3v_3 .
$$
Put $V_x=V(T_x)$, $Z_x=V(S_x)$ when defined. Thus $[V_x,e]=1$, $[V_x,V_y]=l_{xy}$. A point of the quadric is a projective null line for this form. The lifts of **any three distinct sites** in either configuration span a nondegenerate three-space, since the determinant of their Gram matrix is twice the product of the three nonzero squared separations.

We use the following size facts from [Scale agreement §1](scale-agreement.md) and [Local heights §2](local-heights.md), with their proofs.

* $|P\setminus B|\le10\rho n$, where $P$ denotes all labels. At least $n/2$ pins have $D_x\le2\rho n$.
* Every nonzero polynomial of degree at most four on the true plane contains $O(\rho n)$ sites in its zero locus. Take a pin with $D_x\le2\rho n$ avoiding centers of circular components, and intersect its positive circles by Bézout. In particular every hyperplane of the lift contains $O(\rho n)$ true sites.
* The same hyperplane bound holds on the $Z$ side. In affine coordinates the equation is linear or the equation of a possibly degenerate complex circle, with a constant nonzero equation allowed. Choose a pin of $B$ as above avoiding that center if applicable. Its target circles in $S$ have nonzero squared radii, are irreducible, and at most four intersections each suffice. There are at most $2\rho n$ such circles by persistence of the ties.
* $\rho^5 n\gg1$ by the crossing and rich-line calculation of [Consecutive chords §2](arcs.md), as used in Local heights. In particular we may require $n$ large.

Let $X\subset B$ have at least $C_0\rho n$ sites for a sufficiently large absolute $C_0$. At each of two different pins $a$ with $D_a\le2\rho n$, choose **two different** positive circles each with at least three targets in $X$. Indeed at most $4\rho n$ targets in all lie on circles of size at most two there, and a single circle contains $O(\rho n)$ sites.

For a circle with squared radius $s$ the orthogonal complement of the three lifts of any such triple is spanned by $V_a-s e$. For the two circles at $a$, these complements span $\langle V_a,e\rangle$. The two resulting planes for the two pins intersect precisely in $\langle e\rangle$, by independence of the lifts of the two distinct pins and $e$. This recovers the infinity line by nullspaces and intersections from at most twelve projective lifts in $X$.

**Patch rigidity.** Suppose an invertible linear $M$ satisfies $M^{\mathsf T}JM=cJ$, $c\ne0$, and $M V_x$ is proportional to $Z_x$ on $X$. The same two triples per pin give two independent normal vectors after applying $M$. By persistence of the equalities their span lies in $\langle Z_a,e\rangle$ and hence equals it. The intersection now gives $M e\in\langle e\rangle$. Thus $M$ induces a similarity. Indeed $[M V(t),e]$ is constant nonzero, so after normalization the two middle entries give an affine function of $t$ because $M e$ has zero middle entries. Pairing two normalized images gives the similarity identity.

A similarity agreeing on $X$ holds on $B$. Every pin with $D_x\le2\rho n$ sees three targets there on a common positive circle, so the two independent bisector equations determine its image. The true targets are noncollinear and an invertible similarity preserves that. This covers at least $n/2$ points, so another application covers $B$.

## 3. Dense pairs and good quadruples

Use a bipartite graph of available observations or agreements between two copies of $B$. Suppose initially at least $\delta n^2$ ordered pairs of the whole set are available, where $\delta\ge C\rho$. Removing labels outside $B$ costs at most $20\rho n^2$. Prune degrees below $\Delta=\delta n/8$ on both sides, leaving at least $\delta n^2/2$ edges for large $C$.

Call an ordered quadruple of pins good if its lifts $V$ are independent and its common target set $Y$ in the pruned graph has size at least $200/\delta$. In proving (3) require also independence of the four $Z$ lifts. Some target has a set $X$ of neighboring pins of size at least $\Delta$ with at least $99$ percent of its ordered quadruples good, counting all draws with replacement.

Indeed summing fourth powers of target degrees gives $\gg\delta^4 n^5$ occurrences. Quadruples with fewer than $200/\delta$ common targets cost at most $200n^4/\delta$, a small enough fraction since $\delta^5 n$ can be made arbitrarily large. At each target, repetitions and failures of independence cost fraction $O(\rho n/\Delta)$ by §2 applied after three distinct choices.

For any good quadruple, every nonempty subset $Y'\subseteq Y$ has at least $\delta n/16$ pins with at least $\delta |Y'|/16$ neighbors there, by averaging the degrees from $Y'$. We use all pruned pins for this observation.

## 4. Agreement up to row and column factors

Suppose there are $\delta n^2$ agreements in (3), with $\delta\ge C\rho$. Use one good quadruple $a_i$. The four equations
$$
                      [Z_{a_i},Z_y]=\alpha_{a_i}\beta_y [V_{a_i},V_y]
$$
give
$$
                            Z_y=\beta_y M V_y
                            \quad(y\in Y)
$$
where the fixed invertible $M$ is defined by $Z_{a_i}^{\mathsf T}JM=\alpha_{a_i}V_{a_i}^{\mathsf T}J$ for $1\le i\le4$, using independence. Use $M^*=J^{-1}M^{\mathsf T}J$.

### Five coplanar targets

If five $V_y$ from $Y$ lie in a common three-space $U$, then $[Mv,Mv]=c[v,v]$ on $U$ for some $c\ne0$. Indeed the form on $U$ is nondegenerate by §2 and its projective null conic contains the five distinct points. The second quadratic vanishes on them too, so is proportional by Bézout. Its restriction is nondegenerate by using three of the corresponding $Z_y$. Thus $M|_U$ has two extensions $R_+,R_-$ to similitudes of the whole four-space with factor $c$. Map a normal of $U$ to the two vectors of the required square in $(MU)^\perp$.

If $\ge100/\delta$ targets in $Y$ lie on such a conic, §3 gives at least $\delta n/16$ pins seeing three of these targets each. For every such pin $x$ the agreements imply
$$
                   [Z_x,Mv]=\alpha_x[V_x,v]\qquad(v\in U),
$$
since those three neighbors span $U$. The projection of $Z_x$ on $MU$ therefore agrees with that of $(\alpha_x/c)R_+V_x$. As both are null, the normal components agree up to sign. Thus one of $R_+,R_-$ matches at least $\delta n/32$ projective lifts, and §2 gives the required global similarity.

If the second quadratic differs from $c[v,v]$ somewhere in four-space, their difference is a product of two linear forms, one defining $U$. Indeed it vanishes identically on $U$. All of $Y$ lie in the union of the two hyperplanes, and some such hyperplane contains $\ge100/\delta$ targets. This again gives the preceding argument, using that hyperplane in place of $U$. The only case left here is that $M$ itself is a similitude.

### No five coplanar targets

By §3 at least $\delta n/16$ pins see at least five members of $Y$ each. Their respective neighbors span four-space, so on these pins
$$
                    Z_x=\alpha_x N V_x,\qquad N=(M^*)^{-1}.
$$
Then $[N V(t),N V(t)]$ vanishes identically by §2. A quadratic form vanishing on all $V(t)$ is proportional to $J$. Indeed the products of the coordinates span a nine-dimensional space with basis
$$
         1,t_1,t_2,t_1^2,t_1t_2,t_2^2,t_1 t^2,t_2 t^2,(t^2)^2.
$$
Thus $N$ is a similitude, and §2 applies directly.


### Aligning the quadruples

It remains possible that every good quadruple gives a similitude $M$, with factor $c_M$, but with potentially different maps for different quadruples. The defining equations for $M$ give $M^* Z_{a_i}=\alpha_{a_i} V_{a_i}$, so
$$
       M V_{a_i}=\frac{c_M}{\alpha_{a_i}} Z_{a_i},
       \qquad
       [Z_{a_i},Z_{a_j}]=\frac{\alpha_{a_i}\alpha_{a_j}}{c_M}l_{a_i a_j}.
$$
In the set $X$ of §3 fix three pins admitting at least $0.99|X|$ good completions. The second formula fixes $c_M$ from the first two pins and the first formula fixes $M$ on the three lifts. There are only two choices of extension as above. One matches at least $0.49|X|$ sites projectively, giving (3) by patch rigidity.

### Embeddings

Take the field $K$ over $F$ generated by all the true coordinates and the factors on $B$. Any embedding $\sigma:K\to\mathbb C$ over $F$ moving $E$ gives an alternative $S=\sigma(T)$ as in (3). Ties persist and a similarity would fix all normalized lengths. The observations fixed by $\sigma$ satisfy (3) with $\alpha_x=\lambda_x/\sigma(\lambda_x)$ and $\beta_y=\mu_y/\sigma(\mu_y)$. Thus the averaging of [Scale agreement §§5–6](scale-agreement.md) now gives
$$
       \mathbb E_{x\ne y}
        \frac{\mathbf1_{\{E\not\subseteq F(d_{xy})\}}}{[F(d_{xy}):F]}
                        \ll \rho,                                         \tag{5}
$$
with infinite denominators giving zero. This implies (2).


Indeed if $E/F$ is finite nontrivial, sample a uniform embedding of $E$ extended by all finite-degree observations on $B$, conditioning on moving $E$, and extend to $K$. Before conditioning, fixing one such observation has probability the reciprocal of its degree. Given it is fixed and the numerator in (5) is one, fixing $E$ as well costs a factor at most $1/2$ by the tower law and separability. If $E/F$ is infinite, it is finitely generated so we can translate one transcendental generator included in a transcendence basis of $K/F$ while fixing the algebraic part. Pairs outside $B$ cost $O(\rho)$.

## 5. Recovering heights

Use §3 with the available small-height observations. This time the left and right factors of (1) are unknown. Throughout, boundedly many field operations and square roots on boundedly many entries of height at most $H$ preserve a bound $H^{O(1)}$ by the usual inequalities for absolute height. When bounding projective height here we simply exhibit one common normalization with this bound on every entry. Linear algebra in bounded dimension uses minors of bounded size, including when we select a basis out of a larger system.

### A scaled Gram matrix

For a good quadruple write $A$ for the invertible matrix with rows $\lambda_{a_i} V_{a_i}^{\mathsf T}$. Our goal is to recover the projective matrix
$$
                       G=A J A^{\mathsf T}
$$
from columns $d_y=(d_{a_i y})_{i=1}^4=\mu_y A J V_y$ for $y\in Y$ and possibly more observations. Its diagonal vanishes. Collinearity, coplanarity and independence tests on projective targets are available from the $d_y$.

If five common targets lie in a three-space, use three of those columns as a basis, writing $C$ for this $4\times3$ submatrix. Write $W$ for the matrix with corresponding columns $\mu_y V_y$, so $C=AJW$.

For the projective coordinates $z_y$ defined by $d_y=Cz_y$ on the five targets, the nonsingular matrix $W^{\mathsf T}JW$ is determined up to a common scalar by
$$
                          z_y^{\mathsf T} R z_y=0.
$$
Indeed this is the same conic uniqueness as in §4. Recover such a symmetric matrix $R$ by a linear system in its six entries. If $R=h W^{\mathsf T}JW$ then
$$
          h^{-1}G=G_0+ t t^{\mathsf T},
          \qquad G_0=C R^{-1}C^{\mathsf T}.
$$
The first summand is the scaled Gram of the projections onto the span of $W$ and the remaining Gram has rank one from its nondegenerate orthogonal complement. The zero diagonal forces $t_i^2=-(G_0)_{ii}$. The true choices of signs therefore give the claimed bound.

Otherwise for each of at least $\delta n/16$ pins $x$ there are four neighbors in $Y$ with independent columns. From their observations solve
$$
                 b_x^{\mathsf T}d_y=d_{xy}.
$$
Then $b_x^{\mathsf T} A=\lambda_x V_x^{\mathsf T}$ and $b_x^{\mathsf T}G b_x=0$. These constraints determine $G$ projectively. Indeed for any other solution $G'$ in symmetric matrices the form $A^{-1}G'A^{-\mathsf T}$ vanishes on the corresponding $V_x$, hence is proportional to $J$ by the quartic test of §4. Use nine independent constraints to obtain the desired bound.

### A common model for the patch

Fix $a_1,a_2,a_3$ with at least $0.99|X|$ good completions as in §4. On each resulting quadruple normalize the matrix by its nonzero entry $G_{12}$. The result gives precisely the pairings of the vectors
$$
                   U_x=\lambda_x V_x/\sqrt{\lambda_{a_1}\lambda_{a_2}l_{a_1a_2}},
$$
using a single common branch.

Use a model space with form the direct sum of the recovered three-by-three Gram of the fixed pins and the one-by-one matrix $(1)$. This space is isometric over $\mathbb C$ to the original four-space, by sending the first three basis vectors to the three fixed $U$ vectors and the last to a unit normal. For each good completion, the first three model coordinates are given by its three pairings and the last by a square root using nullity. There is a simultaneous choice of signs giving the correct patch, by using this same isometry throughout.

Obtain the infinity line in this model as in §2. Its representative $e'$ of bounded height corresponds to some $\gamma e$, $\gamma\ne0$. Divide each $U_x$ by its pairing with $e'$. The pairings of the resulting vectors are precisely $\gamma^{-2}l_{xy}$ on the patch. For normalized planar coordinates there choose two patch sites to map to $(0,0),(1,0)$, with a third site off their line. Divide the pairings by the one for the first two sites. Polarization and one square root give the third site's coordinates up to reflection, then solve two linear equations for each further site. These are true real coordinates for a suitable choice of similarity.

Use the two rounds of circumcenters in §2 to reach $B$ and divide recovered squared lengths by the value for $p,q$. The calculation of any one output involves a bounded number of sites at bounded depth. This proves the height assertion. The selection of witnesses and signs is existential, and a uniform bound on the complexity of **rational** expressions in the observations alone does not follow.


## 6. Differential and random tests without units

Let $v_x\in\mathbb R^2$ be velocities on $B$ preserving all the pinned equalities to first order. Put $r_{xy}=2(T_x-T_y)\cdot(v_x-v_y)/l_{xy}$ for distinct sites. For arbitrary real numbers $a_x,b_y$ we claim
$$
               \#\{x\ne y\text{ in }B:r_{xy}=a_x+b_y\}
                             \ll\rho n^2                                  \tag{6}
$$
unless the velocities are one infinitesimal similarity (a translation, dilation and rotation to first order). Here even the column rates are free.

Work over $\mathbb C[\tau]/(\tau^2)$, using a subscript zero for reduction modulo $\tau$. An element is a unit if its reduction is nonzero. Set
$$
      S_x=T_x+\tau v_x,\qquad
      \alpha_x=1+\tau a_x,\quad \beta_y=1+\tau b_y .
$$
Then the agreements in (6) are exactly the agreements of (3) in this ring. The following details check the argument despite the presence of zero divisors.

* Patch rigidity in §2 holds for a similitude reducing to the identity. All linear independence and span calculations there use minors that are units, since the reductions are the original configuration. In particular two distinct radii still have unit difference, and the intersection of the two planes is still exactly the module generated by $e$ by independence modulo $\tau$. The affine map obtained has identity reduction, and comparing first-order coefficients in its similarity identity gives precisely an infinitesimal similarity.
* Use the same good quadruples in §3. Every $M$ constructed in §4 has $M_0=I$. In the no-five case the polynomial test for $N$ holds coefficientwise, so $N$ is a similitude reducing to the identity.

* With five coplanar targets the conic calculation on the fixed true three-space $U$ works coefficientwise, giving $c_0=1$. If the quadratic difference is nonzero it is $\tau$ times a complex quadratic vanishing on $U$. Apply the factorization argument to this last quadratic. Again some three-space contains at least $100/\delta$ targets. For that space the restricted map has a unique extension $R$ with $R_0=I$ and factor $c$ from its conic calculation. Indeed the normal equation has an invertible minor and the prescribed unit norm has a unique square root with prescribed reduction.
* Of the $\delta n/16$ or more pins seeing three such targets discard those with $V_x$ in this three-space. This costs $O(\rho n)$ pins by §2. The two normal coefficients compared in §4 now have the same **nonzero** reduction. Equality of their squares implies equality since the sum is a unit. This supplies the patch for $R$.
* If all good quadruples give similitudes, alignment in §4 still works with unit denominators. With identity reduction there is only one extension on fixing the three images and the factor.

This proves (6). In particular it covers first-order motions that need not integrate to true competitors.

### Random cross ratios

The two sample theorems of [Ratio samples §§1,3–4](ratio-samples.md) hold with each reading replaced by (4) for uniform distinct $a,b,x,y$ in $B$. One may also prescribe the ordered pair $a,b$ of distinct labels in $B$ separately for every draw before sampling $x,y$ uniformly without coincidences. Take independent draws, with labels intact. Put $L=\log(2n)$, fix $0<\epsilon<1/2$, take $\rho$ sufficiently small in terms of $\epsilon$ and take $F_0$ to be the field over $\mathbb Q$ generated by the values in a retained subset. Here take $F=\mathbb Q$ for defining $E$.


With probability at least $1-n^{-10}$, for **every** subset retaining at least a fraction $2\epsilon$ of the readings, we obtain the following.

1. With $\lceil C_\epsilon L\rceil$ readings the true realization normalized at $p,q$ is isolated and infinitesimally rigid under the pinned equalities and retained values, with normalized coordinates of joint degree $\le\exp(O(L^3))$ over $F_0$.
2. With $\lceil C_\epsilon L^3/\log(1/\rho)\rceil$ readings, $F_0=E$ and there is one real similarity class of distinct-site realizations satisfying the pinned equalities and retained values. Thus uniqueness allows arbitrary corruption of at most a fraction $1/2-\epsilon$ of the answers.

Indeed a vanishing derivative of (4) requires $r_{xy}=r_{xb}+r_{ay}-r_{ab}$, of probability $O(\rho)$ by (6) for every nontrivial motion with fixed anchors. The dimension reduction, inverse function and degree arguments of Ratio samples §3 therefore apply. Clearing the denominators still uses bounded-degree equations on boundedly many coordinates. Similarly if a competitor or a nonidentity embedding fixes the reading, writing $k_{ij}$ for the ratio of alternative to original squared lengths gives $k_{xy}=k_{xb}k_{ay}/k_{ab}$, of probability $O(\rho)$ by (3). The pattern count of Ratio samples §4 still has polynomially many polynomial tests of polynomial degree on $O(L^2)$ inputs since each reading uses only four labels. Thus the same union bound gives the second sample size. The probabilities used here are uniform in the anchor choices. These corollaries depend on the proposed tangent and coordinate recovery bounds used there.


## 7. Checks and open issue

The [finite check](check_projective_lengths.py) uses only rational arithmetic. It tests all normal signs for a common circle, the nine independent symmetric constraints, recovery of the point at infinity after inversion, and a velocity that fixes every cross ratio to first order while breaking pinned equalities. See the [recorded output](projective-lengths-results.txt). These checks do not verify the selection or asymptotic arguments.

The measurements need not have controlled degree or height just because many pinned equalities occur. One next question is whether some choice of the two lists of factors can force a positive density of low-degree observations under the hypothetical failure of the sharp bound. Even bounded degree does not control the denominators. The unrestricted sharp sum and maximum remain open.
