# Pinned distances on a union of bounded-degree algebraic curves

**Proposed proof for independent review · 27 December 2026.** Fix $D$. Let $P$ consist of $n\ge 2$ distinct real planar points covered by the zero sets of $t\ge1$ nonzero real polynomials of degree at most $D$. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$. We propose
$$
 \sum_{x\in P} D_x(P)\gg_D \frac{n^2}{1+t^{9/7}n^{-2/7}}.           \tag{1}
$$
In fact $\gg_D n$ pins attain the corresponding average order as a lower bound. This gives linear pin counts for $t=O(n^{2/9})$ and the strong pinned order for $t=O(n^{2/9}\log(2n)^{7/18})$. The constants are independent of the coefficients of the polynomials. As in [the line and circle case](carriers.md), it suffices to cover a fixed positive fraction, with dependence on that fraction. The graph implication there also applies under its additional dense drawing input.

We use the same published incidence theorem as in the line and circle argument. The main issue here is the analytic exception in that theorem. We analyze it by passing one target coordinate to infinity. This forces the other analytic change of coordinates to be algebraic or logarithmic. We show that a varying family of such correspondences preserving squared distances forces the two target curves to coincide.

## 1. The three-curve estimate

Let $A,B,C$ be real plane curves irreducible over $\mathbb C$, of degrees at most $D$. All three have infinitely many real points, none is a line or circle, and $B\ne C$. For $x\in A$, $y\in B$, $z\in C$, consider
$$
              D_x(y)=D_x(z),\qquad D_x(y)=(y-x)\cdot(y-x).            \tag{2}
$$
Here $D_x$ on an individual point denotes squared distance, extended bilinearly over $\mathbb C$. On a finite set it denotes the pin count as in (1).

**Claim.** Any product of three real point sets of sizes at most $m$ on $A,B,C$ contains at most $O_D(m^{12/7})$ solutions of (2).

Pass to complex algebraic curves. Project the three points separately to generic real linear coordinates $u,v,w$. Choose each projection with no kernel direction at infinity on its curve, so it is a finite map with fibers of size at most $D$. The relation (2) has dimension two in the product of the three curves and each irreducible component has dimension two, by the principal ideal theorem. Each component projects dominantly to every pair of the curves. For a fixed pin and one target there are finitely many choices of the other target, by the exclusion of circles and lines. For fixed distinct targets the pins lie on a bisector line. The equal targets lie in the finite intersection $B\cap C$ and have only a one-dimensional set of possible pins. These facts imply the stated dominance. The number and degrees of the components and of their projected images are bounded in terms of $D$, by Bézout and linear projection. Each projected image is an irreducible hypersurface and none omits a variable.

Apply [Solymosi–Zahl, Theorem 1.4](https://arxiv.org/pdf/2211.13294#page=2) as in [the first note, §1](carriers.md). If there is no additive exception, summing its bound over components and accounting for the bounded fibers proves the claim. Suppose there is such an exception. At a generic smooth point of that component the equation in the projected coordinates is locally
$$
                         f(u)+g(v)+h(w)=0,                            \tag{3}
$$
with analytic local changes of variables. We work on one local sheet above this neighborhood. Indeed all the finite projections are unramified at a generic point in characteristic zero. In particular the point coordinates $x,y,z$ are algebraic germs in $u,v,w$ respectively, and $u=U(v,w)$ is algebraic with nonzero partial derivatives.

We use standard facts about [nonsingular projective models of curve function fields](https://stacks.math.columbia.edu/tag/0BXX). In particular a birational correspondence between smooth projective curves is an isomorphism. The argument below does not need a degree bound on auxiliary finite covers.

## 2. The primitives of the target changes of variables

From (3) we have
$$
                      U_v/U_w=g'(v)/h'(w).                           \tag{4}
$$
Both derivatives on the right are algebraic germs, as seen by fixing either variable to a generic constant on the other side of the identity.

Use a Puiseux expansion in $v^{-1}$ over the algebraically closed coefficient field $K=\overline{\mathbb C(w)}$. More precisely extend the embedding of $\mathbb C(v,w)$ into $K((v^{-1}))$ to the finite algebraic extension containing all the point coordinates, $U$ and $g',h'$, taking values in the union of the fields $K((v^{-1/e}))$. This uses the [formal Puiseux theorem in characteristic zero, §4](https://math.uchicago.edu/~chonoles/expository-notes/ramificationgroups.pdf#page=8). Derivations extend uniquely to algebraic extensions in characteristic zero, so termwise differentiation in $v,w$ gives the images of the partial derivatives. The coefficients of $y$ and $g'$ lie in $\mathbb C$ since these are algebraic over $\mathbb C(v)$ and their minimal polynomials already split over the Puiseux field with coefficients in $\mathbb C$. The coordinates of $z$ and $h'$ lie in $K$ and are independent of $v$. The constants of differentiation with respect to $w$ on $K$ are just $\mathbb C$.

We first show that $U$ has a pole or has a finite **constant** limit at this place. If a coordinate of $x$ has a pole then so does $U$, by the choice of projection at infinity. Otherwise the coordinates of $x$ have finite limits in $K$. Write
$$
                 Y_+=y_1+i y_2,\qquad Y_-=y_1-i y_2
$$
and likewise for the other points. Since $v$ has a pole, at least one $Y$ coordinate has a pole. But $(Y_+-X_+)(Y_--X_-)$ stays finite by (2). Thus the other $Y$ coordinate has a finite limit and the corresponding $X$ coordinate has the same limit, which belongs to $\mathbb C$. Since $A$ is not a line, this puts the limiting pin in a finite set defined over $\mathbb C$. In particular $U$ has a constant limit.

Replace $U$ by $1/(U-u_0)$ if it has a finite limit $u_0$. This does not change (4). Write the leading term of the resulting expansion as $a(w)v^\alpha$ with $\alpha>0$. Let $b(w)v^\beta$ be the highest term having nonconstant coefficient. It exists since the $w$ derivative is nonzero. If the leading coefficient of $g'(v)$ is $\ell\in\mathbb C^\times$, comparing leading terms in (4) gives
$$
                      h'(w)=\ell b'(w)/(\alpha a(w)).
$$
If $\beta<\alpha$ this is a constant times an algebraic derivative. If $\beta=\alpha$ it is a constant times a logarithmic derivative. In either case the algebraic identity transfers back to the original local germ. Indeed the relevant coefficient is algebraic over $\mathbb C(w)$, and one can choose a local branch in an extension of the sheet for $h'$ away from branch values. The product and derivative identities of the coefficient field persist under that choice. Interchanging the targets gives the same assertion for $g'$.

Consequently each of $g,h$ is locally an algebraic function or a constant times the logarithm of a nonconstant algebraic function, up to additive constants.

## 3. An isomorphism of fixed target covers

Hold a generic pin $x$ in the local patch fixed. On the resulting branch in $(y,z)$ both target parameters vary. The branch and the algebraic functions from §2 can be placed on a common smooth projective curve by taking a finite extension of the function field of its Zariski closure. The differential of (3) on this curve is zero.

If just one primitive is logarithmic, this is impossible. An exact differential of a meromorphic function has zero residues, whereas the logarithmic differential of a nonconstant meromorphic function has a nonzero residue at each zero or pole. If both primitives are logarithmic, the ratio of their scalar coefficients must be rational by taking a residue where the first function inside a logarithm vanishes. Thus after taking suitable nonzero integer powers, possibly negative, the product relation becomes a scaling relation. In summary there are nonconstant algebraic functions $p$ of the first target and $q$ of the second, independent of the pin, with
$$
 p+q=\kappa(x)\qquad\text{or}\qquad p=\kappa(x)q.                    \tag{5}
$$
In the second case $\kappa\ne0$. In both cases $\kappa$ varies nontrivially with $x$ since it comes from the locally invertible function $f$ in (3), up to translation or a nonconstant exponential change.

Let $\widehat B,\widehat C$ be the smooth projective curves of the fields $\mathbb C(y,p)$ and $\mathbb C(z,q)$ respectively, **using the functions after taking powers**. For all but finitely many pins on $A$,
$$
          \mathbb C(y,p)=\mathbb C(p,D_x(y)),\qquad
          \mathbb C(z,q)=\mathbb C(q,D_x(z)).                        \tag{6}
$$
To prove the first equality, choose one generic regular value of $p$. The points over it have pairwise distinct $y$ images, since the coordinates $(y,p)$ generate the field and give a generically one-to-one map to their image. Equal distances to any two of those finitely many distinct images impose a linear equation on the pin. Outside a finite set of pins, all distance values on this fiber are therefore distinct. They remain distinct on nearby fibers by continuity, proving generic injectivity of $(p,D_x(y))$. The argument for $q$ is identical.

On the common branch with pin fixed the two fields in (6) are identical by (2) and (5), so the branch identifies the two fixed projective curves by an isomorphism. One can work inside the field of meromorphic germs of the branch for this comparison. It gives injective field maps from both sides because both target parameters vary.

For two pins the isomorphisms identify the branch values of $p$ and $q$ by the indicated translation or scaling. Since $\kappa$ takes infinitely many values, in the translation case each finite branch-value set must be empty. In the scaling case only $0,\infty$ may be branch values. Here and below a branch value is an image of a ramification point. These conclusions also follow by comparing the images of any single branch value at all pins.

## 4. Pole comparisons

By [Riemann–Hurwitz](https://stacks.math.columbia.edu/tag/0C1B), a degree $e$ map to the projective line has total ramification $2e-2+2g$, with at most $e-1$ over any value. With at most one branch value we get $e=1$ and $g=0$. With at most two possible branch values $0,\infty$, the curve has genus zero and a unique point over each of these two values. It is therefore a projective line with a coordinate in which the map is the $e$-th power, after rescaling. The two maps in (5) have the same degree.

We will use the following pole observation. Wherever an affine coordinate of $y$ has a pole, $D_x(y)$ has a pole for generic pins on $A$. If both $Y_+,Y_-$ have poles then the order is their sum and the leading coefficient is independent of $x$. If just one has a pole, the other coordinate minus the corresponding pin coordinate has nonzero limit for generic pins, since $A$ is not a line. The leading coefficient then depends affinely on that pin coordinate. Conversely no other poles occur. These statements hold for $z$ as well.

**Translation.** In the coordinates $p,q$ the rational squared distance functions agree under $q=\kappa(x)-p$. Their finite pole sets are fixed for generic $x$, so any finite pole would force $\kappa$ into a finite set. Hence the affine coordinates $y(p),z(q)$ are polynomial. The leading vector of either polynomial map is nonisotropic. Indeed the corresponding original projective plane curve has only one point at infinity since the polynomial parametrization extends to a surjective map from a projective line. This unique point is real by complex conjugation and cannot be isotropic. Thus for a polynomial map of degree $d$ the squared distance has degree $2d$. Here $d\ge2$ because the target curve is not a line. Its leading and next coefficients are independent of the pin since $2d-1>d$. Comparing the leading and next coefficients under the translation forces $\kappa$ constant, a contradiction.

**Scaling.** In coordinates $a,b$ with $p=a^e$, $q=b^e$, the correspondence is $b=\lambda a$ with $\lambda^e=1/\kappa(x)$. Hence $\lambda$ takes infinitely many values. There are no poles of either distance away from $0,\infty$, by the same finite-set argument. Thus all affine coordinates of $y(a),z(b)$ are Laurent polynomials. We have the identity
$$
              D_x(y(a))=D_x(z(\lambda a)).                             \tag{7}
$$
If both distances have pin-independent leading coefficients at some common pole then (7) forces $\lambda$ into a finite set. We therefore need a target with just one of its two isotropic coordinates having a pole at some point. Exchange targets and invert both parameters if necessary, and suppose $Y_+$ has a pole at $\infty$ and $Y_-$ does not, swapping the signs of the isotropic coordinates throughout if necessary.

The original target $B$ then has an isotropic point at infinity and hence also its distinct complex conjugate. On the smooth projective model $B_*$ of the original curve there are exactly two points above infinity, since the finite map $\widehat B\to B_*$ is onto and all poles on the cover are in $\{0,\infty\}$. The point $0$ maps to the conjugate of the point under $\infty$. By conjugation $Y_-$ has a pole at $0$ and $Y_+$ does not. On $B_*$ the pole orders are the same by conjugation, and above either point there is just one preimage on $\widehat B$, of ramification index the degree of the covering. Consequently on $\widehat B$ the two orders have the same value $d_0$. We can write
$$
 Y_+(a)=\alpha_0+\sum_{j=1}^{d_0}\alpha_j a^j,\qquad
 Y_-(a)=\beta_0+\sum_{j=1}^{d_0}\beta_j a^{-j},
 \qquad \alpha_{d_0}\beta_{d_0}\ne0.
$$

Compare the coefficients of $a^{d_0}$ and $a^{-d_0}$ in (7) and multiply to cancel powers of $\lambda$. On the left this product is
$$
        \alpha_{d_0}\beta_{d_0}(\beta_0-X_-)(\alpha_0-X_+).
$$
It is nonconstant on $A$, since a constant would put the real irreducible nonlinear curve $A$ on a circle. More precisely the resulting polynomial has quadratic part a nonzero multiple of $X_1^2+X_2^2$. If divisible by the defining polynomial of $A$, it must be proportional to that quadratic curve and its coefficients become real after scaling. A real curve of this kind with infinitely many real points is a circle.

Thus at least one of the two extreme coefficients on the right before rescaling must depend on the pin. The preceding conjugation argument applies also to $C$, with the same orders $d_0$ by (7). In particular $Z_+,Z_-$ have one pole each, at opposite ends of the parameter. The constant coefficient in (7) shows that their two constant terms are $\alpha_0,\beta_0$, respectively. Indeed after cancellation of $X_+X_-$ this is an affine identity on a nonlinear curve. If $Z_+$ has its pole at $\infty$ then comparison of the top coefficients forces $\lambda^{d_0}$ constant. Only the opposite assignment of the two poles remains.

## 5. The opposite pole assignment

The smooth projective models of the original targets are projective lines by Riemann–Hurwitz applied to the maps from the two genus-zero covers. On each original model place the two poles at $0,\infty$ in the order lifted from its cover. Conjugation acts in this coordinate by $t\mapsto c/\bar t$ for some $c>0$. Indeed it is an antiholomorphic automorphism interchanging zero and infinity, with a fixed point from a smooth real affine point. Rescale the model coordinate to have $c=1$. Each covering map is a constant times a monomial since each marked point has just one preimage. Rescale $a,b$ independently to make both covering maps pure powers, absorbing a constant into $\lambda$.

Subtract the common constant terms $\alpha_0,\beta_0$ from all three points and write $L=X_+-\alpha_0$, $H=X_--\beta_0$ for the translated pin. Set $d=d_0$. Since conjugation on the original model swaps the two isotropic coordinates, the normalization just chosen gives
$$
 \begin{aligned}
 Y_+-\alpha_0&=\sum_{k=1}^d r_k a^k,&
 Y_--\beta_0&=\sum_{k=1}^d \bar r_k a^{-k},\\
 Z_+-\alpha_0&=\sum_{k=1}^d s_k b^{-k},&
 Z_--\beta_0&=\sum_{k=1}^d \bar s_k b^k.
 \end{aligned}
$$
In particular $\beta_0=\bar\alpha_0$ and $r_d s_d\ne0$. For $1\le j\le d$ define
$$
 U_j=\sum_{k>j} r_k\bar r_{k-j},\qquad
 V_j=\sum_{k>j} s_k\bar s_{k-j}.
$$
Comparing coefficients of indices $j$ and $-j$ in (7) gives
$$
 \begin{aligned}
 U_j-r_j H&=\lambda^j(\bar V_j-\bar s_j L),\\
 \bar U_j-\bar r_j L&=\lambda^{-j}(V_j-s_j H).
 \end{aligned}                                                     \tag{8}
$$
Multiplying cancels $\lambda$. The resulting identity holds as a polynomial identity in **independent variables** $L,H$. Indeed the difference vanishes on $A$ and has the form $c_2 LH+c_1 L+c'_1 H+c_0$. If nonzero, its zero set cannot contain $A$, for exactly the line and circle reasons used in §4.

Therefore $|r_j|=|s_j|$ by the $LH$ coefficients. If $r_j=0$ then (8) and the variation of $\lambda$ give $U_j=V_j=0$. For $r_j\ne0$, comparison of the $L$ coefficients gives
$$
 c_j:=U_j/r_j=V_j/s_j.
$$
Writing $\rho_j=\bar s_j/r_j$, the first equation in (8) becomes
$$
 H-c_j=\rho_j\lambda^j(L-\bar c_j).
$$
In particular $H=\rho_d\lambda^d L$ since $c_d=0$.

If $r_j\ne0$ at an index $j<d$, then $c_j\ne0$. Otherwise $\lambda^{d-j}$ would be fixed for all generic pins, since $L$ is not identically zero. Solving for $L$ gives
$$
 L=\frac{c_j-\rho_j\lambda^j\bar c_j}
         {\rho_d\lambda^d-\rho_j\lambda^j}.                        \tag{9}
$$
There is at most one such lower index. Two would give rational functions agreeing at infinitely many $\lambda$ but having different pole orders at zero, namely their respective indices. There must be at least one lower index, since otherwise the first target is a circle.

Let $m$ be that unique lower index. Then $U_{d-m}=r_d\bar r_m\ne0$, so $r_{d-m}\ne0$ and hence $d=2m$. Put $\eta=s_m/r_m$. We have $|\eta|=1$ and
$$
 \frac{r_d\bar r_m}{r_m}=\frac{s_d\bar s_m}{s_m},
 \qquad s_d=\eta^2r_d.
$$
Take $\tau^m=\eta$. Substituting $b=\tau/a$ in the coordinates of $z$ gives exactly the coordinates of $y$, since $|\tau|=1$. Thus $B=C$, the excluded case. This proves the three-curve estimate.

## 6. The cover

Split the covering polynomials into irreducible factors over $\mathbb C$. A factor not invariant up to scalar under conjugation contributes at most $D^2$ real points, by intersecting it with its conjugate. Each invariant factor can be scaled to have real coefficients. A real irreducible factor having only finitely many real points contributes $O_D(1)$ points, since these must all be singular by the implicit function theorem and one can intersect with a nonzero partial derivative. Replace such finite sets by individual covering lines. There are now $O_D(t)$ curves. Assign each point to a single curve and remove duplicate carriers. If at least half the points are assigned to lines and circles, [the first note](carriers.md) applies. Otherwise keep the other $N\ge n/2$ points on $T=O_D(t)$ nonempty distinct nonlinear noncircular curves.

Use all $N$ points as pins and targets, omitting the loops. Comparisons between two targets on the same assigned curve cost $O_D(N^2)$ in total. For each pin and first target, a circle of the given radius around the pin meets the target curve in at most $2D$ points. For distinct assigned target curves the three-curve estimate applies, even if the pin curve is one of those two curves.

Split each carrier's assigned points into groups of size at most $\lceil N/T\rceil$. There are at most $2T$ groups. Applying the estimate to each eligible triple of groups bounds the total count of ordered equal-distance triples by
$$
                        O_D(N^2+T^{9/7}N^{12/7}).
$$
At least half the pins incur at most twice the average comparison count per pin. At each such pin Cauchy–Schwarz gives $\gg_D N/(1+T^{9/7}N^{-2/7})$ positive radii for $N\ge2$, proving (1) and its positive-fraction version. Small original sizes are handled by adjusting the constants.

If $T=o(N^{2/9})$, then all but $o(N)$ pins in this nonlinear noncircular subset see at least $N/(2D)-o(N)$ positive radii. Indeed comparisons across different target carriers then cost $o(N^2)$. At all but $o(N)$ pins, one can delete $o(N)$ targets to hit every such comparison, after which a surviving radius occurs at most $2D$ times.

## 7. Removing points on crowded curves

Let $\Delta=\max_{x\in P}D_x(P)$, with no covering assumption on $P$. Every union of $t$ curves of degree at most $D$ contains at most
$$
                    C_D(\Delta+t\Delta^{7/9})                          \tag{10}
$$
points. Indeed, for $h$ points in the union, (1) gives $h\ll_D\Delta(1+t^{9/7}h^{-2/7})$ when $h\ge2$. Taking the larger term proves (10).

Consequently, after removing $O_D(\Delta)$ points one can arrange that **every** such curve contains $O_D(\Delta^{7/9})$ of the remaining points. Greedily remove all remaining points on a curve whenever it contains more than $2C_D\Delta^{7/9}$. If $t$ removals discard $H$ points then $H\le C_D\Delta+H/2$ by (10).

For example, if the number of three-arm star records is $O(n^3/(\log(2n))^{3/2})$, then $\Delta=O(n/\sqrt{\log(2n)})$ by choosing three different radii at a single pin. Thus after deleting $O_D(n/\sqrt{\log(2n)})$ points every degree-$D$ curve contains at most
$$
                      O_D(n^{7/9}(\log(2n))^{-7/18})
$$
points, with constants also depending on the star bound. This improves the curve condition in the orientation argument for stars. The separate hypothesis concerning isometry matches is still necessary for that argument as written.

If instead the total pin count is $o(n^2/\sqrt{\log(2n)})$, first remove $o(n)$ pins by Markov's inequality so that the remaining maximum is $o(n/\sqrt{\log(2n)})$. The same conclusion for curves holds with a little-oh bound after a total deletion of $o(n)$ points.
