# A clock exchange law selects the Lorentz cone

**Proposed theorem.** Take two allowed increments calibrated to the same duration. Repeat one of them twice and the other once. Ask that the maximal duration between the resulting endpoints be independent of which increment supplied the extra copy. This one exchange law identifies both a Lorentz cone and its quadratic clock. It requires no optimization, smoothness, rotation group or relativity group. It is an additional operational postulate. In particular, commutation of the increments alone does not imply it.

The first proof has a classical relative in the Ficken and Lorch characterizations of Euclidean norms [1]. Here a clock is defined only on a cone and vanishes on its boundary. The proof exploits that boundary. We give a quantitative version controlling all interval chain probabilities, a converse for the volume clock and a local version using only neighboring increments.

## 1. The exact result

Let $K$ be a closed pointed convex cone with nonempty interior in a finite-dimensional real vector space of dimension $D\ge2$. Let $T:K\to[0,\infty)$ be continuous and positively homogeneous of degree one, positive in the interior and zero on the boundary. An increment is a vector in $K$. Addition specifies concatenation at the level of endpoints. An example is the interval-volume clock
$$
T_V(x)=V(x)^{1/D},\qquad V(x)=|K\cap(x-K)|.
$$
The interval function is continuous by local boundedness of these intersections and null boundaries, and vanishes at boundary increments by support hyperplanes. Another example is any continuum limit of longest-chain depth with the stated properties.

**Theorem 1.** The following are equivalent.

1. For every pair of interior increments with $T(a)=T(b)=1$,
$$
T(2a+b)=T(a+2b). \tag{1}
$$
2. There is a nondegenerate quadratic form $Q$ of signature $(1,D-1)$ such that $K$ is one closed future cone of $Q$ and $T=\sqrt Q$ there.

The same result holds with any one fixed multiplier $r>1$ in place of 2. The condition compares endpoint capacities. Counting the ticks on the two prescribed three-step paths gives three in both cases for any clock, which would be vacuous.

**Proof.** By scaling, (1) applies to any positive equal readings. The map on pairs sending $(a,b)$ to $((2a+b)/3,(a+2b)/3)$ preserves equality of readings, fixes the midpoint and divides the difference by three. Thus for $s_n=3^{-n}$,
$$
T\big((1+s_n)a+(1-s_n)b\big)
=T\big((1-s_n)a+(1+s_n)b\big). \tag{2}
$$
For a different multiplier use $s_n=((r-1)/(r+1))^n$.

Take a two-dimensional linear section meeting the interior. It is a wedge with boundary vectors $p,q$. Positive combinations of its two rays are interior to $K$ since a supporting covector at any such combination would vanish on both rays. **Every pair** $u p,v q$ with $u,v>0$ is a limit of interior pairs with equal positive readings. Move each point a distance tending to zero along the same fixed interior direction. The readings attainable along each short segment contain the interval from zero to some positive number by continuity. Choose a common positive reading. Passing to limits in (2) gives, for $R_n=(1+s_n)/(1-s_n)$,
$$
T(R_nu p+v q)=T(u p+R_nv q).
$$
Consequently $T(R_n^2u p+v q)=R_n T(u p+v q)$. The continuous function $T(u p+v q)^2/(uv)$ is invariant under multiplying $u$ by $R_n^2$. The logarithms of these multipliers are positive and tend to zero, so their integer multiples together form a dense set. Homogeneity then gives
$$
T(u p+v q)^2=c_{p,q}uv,\qquad c_{p,q}>0. \tag{3}
$$

Thus $Q=T^2$ is quadratic on every line segment inside the cone. To verify that it is a single quadratic form, interpolate on a small coordinate box with three nodes per axis. Successive univariate interpolation gives a polynomial of degree at most two per variable. Restrictions to lines through the center of the box rule out all terms of total degree above two. Overlapping boxes agree, and homogeneity removes lower-degree terms. Each plane through an interior $e$ has signature $(1,1)$ by (3). In the polarization of $Q$, the orthogonal complement of $e$ is therefore negative definite, giving the claimed signature. The interior of $K$ is open and relatively closed in one component of $\{Q>0\}$ by the zero boundary condition. It fills that component. Conversely a quadratic form gives $Q(2a+b)-Q(a+2b)=3(Q(a)-Q(b))$. This proves the result.

**A sharp distinction.** For the positive orthant the volume clock is $T_V(x)=(\prod x_i)^{1/D}$. All intervals are mutually equivalent under diagonal transformations. Nevertheless for $D\ge3$, $a=(1,1,1,\ldots)$ and $b=(4,1/2,1/2,1,\ldots)$ have unit duration, and the two composite volumes are $(75/2)3^{D-3}$ and $36\,3^{D-3}$. Their ratio is $25/24$. Full equivalence of individual calibrated windows is insufficient for the exchange of two differently directed ticks.

**Even an adjustable exchange suffices.** If $T$ is locally Lipschitz in the interior, each pair may instead admit some multiplier, possibly different at every step, in one fixed compact interval $[1+\delta,M]$ with $\delta>0$. Apply the pair map at each step with the chosen multiplier. For any fixed boundary pair use equal-reading approximants as before and take a diagonal subsequence of multiplier sequences. Equation (2) then holds for that boundary pair with $s_n$ a product of $n$ factors in a compact subinterval of $(0,1)$. In log coordinates put $G(t)=\log T(e^t p+q)-t/2$. The equality now gives $G(t+\log R_n)=G(t-\log R_n)$ for the particular $t=\log(u/v)$, with $R_n$ possibly depending on $t$. Thus $G'=0$ wherever it exists. Local Lipschitz continuity implies absolute continuity on compact intervals, so $G$ is constant. This recovers (3). This variation applies to a concave homogeneous clock, including $T_V$ by Brunn–Minkowski.

## 2. From approximate exchange to approximate minimization

Assume also that $T$ is monotone in the cone order, meaning $T(x+y)\ge T(x)$ for $x,y\in K$. Define
$$
E(T)=\sup_{T(a)=T(b)=1}
\left|\log\frac{T(2a+b)}{T(a+2b)}\right|.
$$
For an interior $x$ write $P_k(x)$ for the chance that $k$ independent uniform sites in $(0,x)$ form a single chain, with strict order defined by interior differences. Let $P_k^L(D)$ denote the same probability for a Lorentz cone, independent of the chosen window. Linear isomorphisms preserve these probabilities.

**Theorem 2.** For dimensional constants $C_D,\epsilon_D>0$, if $E(T)\le\epsilon\le\epsilon_D$ with $\epsilon>0$, then
$$
\sup_{x\in\operatorname{int}K}
\left|\log\frac{P_k(x)}{P_k^L(D)}\right|
\le C_D\,k\,\epsilon\log(e/\epsilon)
\quad\text{for every integer } k\ge2. \tag{4}
$$
Here $e$ in a logarithm denotes Euler's number. The bound controls all windows, including directions arbitrarily near the cone boundary. The role of the uniform hypothesis on clocks is important.

**Step 1. Repeated comparisons stay accurate.** From equal interior readings iterate $(X,Y)\mapsto((2X+Y)/3,(X+2Y)/3)$ without recalibrating. After the first iteration, $X\le2Y$ and $Y\le2X$ in the cone order. At a later step swap the names if needed, so $d=\log(T(X)/T(Y))\ge0$, and set $X'=e^{-d}X$. The test applies to $X',Y$. Since $X'\le 2Y$,
$$
2X'+Y\ \le\ 2X+Y\ \le\
\left(1+\tfrac45(e^d-1)\right)(2X'+Y).
$$
The same bound holds replacing $2X+Y$ by $X+2Y$ and $2X'+Y$ by $X'+2Y$. By homogeneity and monotonicity the new absolute log discrepancy is at most $\epsilon+\log(1+\tfrac45(e^d-1))$. For $0\le d\le 1/2$ the logarithm is at most $0.9d$ by differentiation. The first discrepancy is at most $\epsilon$. Taking $\epsilon\le1/20$ gives the bound $10\epsilon$ for every iterate.

Passing to boundary pairs as before shows that for every plane section and choice of boundary vectors $p,q$, the function $G$ from Section 1 satisfies
$$
|G(t+\delta_n)-G(t)|\le10\epsilon,\qquad
\delta_n=2\log((1+3^{-n})/(1-3^{-n})),\quad n\ge1.
$$
Moreover $G$ is $1/2$-Lipschitz. Indeed for $u>0$ the change of $\log T(e^t p+q)$ on incrementing $t$ by $u$ lies in $[0,u]$ by monotonicity and scaling. The positive steps $\delta_n$ decrease geometrically with ratios $\delta_n/\delta_{n+1}\le4$, by integrating $(1-s^2)^{-1}$ on $[0,3^{-n}]$. To cover a distance $|t|$, take as many steps of length $\delta_1$ as possible, then of length $\delta_2$, and continue to the first $\delta_n\le\epsilon$. After the first stage at most four steps per stage are needed, and the leftover distance costs at most $\epsilon/2$. This proves with an absolute $C$ that
$$
|G(t)-G(0)|\le C\epsilon\big(|t|+\log(e/\epsilon)\big). \tag{5}
$$

**Step 2. Quadratics on chords.** Abbreviate $\eta=\epsilon\log(e/\epsilon)$. On the chord $z(s)=s p+(1-s)q$ the exact identity
$$
T(z(s))^2=4s(1-s) T(z(1/2))^2
\exp\big(2G(\log(s/(1-s)))-2G(0)\big)
$$
holds. By (5), for sufficiently small $\epsilon$,
$$
\sup_{0\le s\le1}
|T(z(s))^2-4s(1-s)T(z(1/2))^2|
\le C'\eta\,T(z(1/2))^2. \tag{6}
$$
Indeed $s(1-s)\le e^{-|t|}$ with $t=\log(s/(1-s))$. Use $|e^w-1|\le |w|e^{|w|}$ and take $2C\epsilon\le1/2$ in (5). The exponential decay absorbs the growing error near the ends.

**Step 3. Center at an arbitrary endpoint.** Fix $x$ interior. Choose a linear section $B$ of $K$ meeting each ray once with centroid $x$. Here is one way to do this. Minimize
$$
\int_K e^{-\ell(y)}dy
$$
on $\ell(x)=1$ in the dual interior. The closed dual slice is compact since $x$ is interior. Approaching its boundary the integral diverges by Fatou's lemma, since disjoint translates of an interior ball along a ray with zero pairing all have equal positive mass at a boundary functional. At the minimum, differentiating in directions annihilating $x$ shows that the exponentially tilted mean is parallel to $x$. The density in coordinates $(h,hz)$ with $h=\ell(y)$ and $z\in B$ is proportional to $h^{D-1}e^{-h}$ times uniform section measure. Hence the centroid of $B$ is $x$.

Write $d=D-1$, identify $x$ with the origin in the affine section and normalize its covariance to the identity. There are dimensional radii $c,R>0$ with $c\mathbb B\subset B\subset R\mathbb B$ for the Euclidean unit ball $\mathbb B$. For $u\in B$ the homothetic copy $(u+B)/2$ has relative volume $2^{-d}$. Integrating squared radius on this subset gives $d\ge2^{-d}(\|u\|^2+d)/4$. For any unit projection $Z$ with maximum $b$, the inequality $\mathbb E[(b-Z)(Z+R)]\ge0$ gives $bR\ge1$. This proves both bounds.

Use coordinates $(h,u)$ on the ambient vector space with $x=(1,0)$, and normalize $T(x)=1$. On $B$, $T(1,u)\le 1+\|u\|/c$ by monotonicity, since $(\|u\|/c,-u)\in K$. Thus (6) says that $F(u)=T(1,u)^2$ is within $C_D\eta$ of a quadratic polynomial on every chord, uniformly in the direction and endpoint.

**Step 4. A single polynomial and one ellipsoid.** On a fixed central cube inside $c\mathbb B$ use the three interpolation nodes given by each coordinate's endpoints and midpoint. The interpolation operator in each coordinate has bounded supremum norm. Since it fixes each univariate quadratic, the approximation by line quadratics makes the error in each coordinate at most $C_D\eta$. Successive interpolation and telescoping give a tensor polynomial $P$ of degree at most two per variable with $\sup|P-F|\le C_D\eta$ on the cube.

Write $P=\sum_j P_j$ in homogeneous components about zero. On every unit direction $v$, the polynomial $\sum_j t^jP_j(v)$ differs from a quadratic by $O_D(\eta)$ on a fixed central interval of $t$. Interpolation at $2d+1$ fixed distinct points bounds each coefficient $|P_j(v)|$ for $j>2$ by $C_D\eta$. Consequently $Q=P_0+P_1+P_2$ approximates $F$ with this accuracy on the cube. On any line through zero, $Q$ and the approximating chord polynomial agree to $O_D(\eta)$ on a fixed central interval. Three-node interpolation extrapolates this to the full bounded chord. Hence $\sup_B|Q-F|\le C_D\eta$.

Along direction $v$ let the endpoints be $-a v,b v$ with $c\le a,b\le R$. On this line $Q(tv)$ differs from $(1+t/a)(1-t/b)$ by $O_D(\eta)$ in coefficients, by comparing the values at $-a,0,b$. In particular the quadratic part is negative definite for small $\epsilon$. The two roots differ from $-a,b$ by $O_D(\eta)$, since the model roots have uniform separation and nonzero derivative bounded away from zero. Thus $E=\{Q\ge0\}$ is an ellipsoid and, with dilations centered at zero and $\tau=C_D\eta$,
$$
(1-\tau)E\subset B\subset(1+\tau)E. \tag{7}
$$
The argument is uniform in the original endpoint $x$.

**Step 5. Chain probabilities.** The cones over the two dilated ellipsoids are linearly Lorentzian, since homogenizing an affine map takes an ellipsoid to a Euclidean ball. The transverse dilations leave $x$ fixed, so the inner and outer interval volumes have ratio $((1-\tau)/(1+\tau))^d$. For nested cones both interval volume and the volume of ordered $k$-chains in the interval increase. Bounding the numerator and denominator separately sandwiches $P_k(x)/P_k^L(D)$ between the $k$th powers of this ratio and its reciprocal. Taking logarithms proves (4). $\square$

## 3. From near minimization back to exchange

For the interval-volume clock there is a converse. The measurement of clock errors and that of chain probabilities need not be equally sensitive. Write
$$
\Delta=\sup_{x\in\operatorname{int}K} P_2(x)/P_2^L(D)-1.
$$

**Theorem 3.** We have $\Delta\ge0$ and
$$
E(T_V)\le C_D\Delta^{1/D}. \tag{8}
$$
Thus uniformly small minimax excess and uniformly small exchange defect for $T_V$ imply each other at fixed dimension. We do not claim the powers are sharp. Without specifying the clock there can be no converse, since one can change the clock without changing the order.

**The cap estimate.** We give the needed argument to make the statement independent of the earlier minimax note. For every bounded transverse section $B=\{y\in K:\ell(y)=1\}$,
$$
\Delta\ \ge\ c_D
\left(\inf_{|E|=|B|}\frac{|B\triangle E|}{|B|}\right)^2, \tag{9}
$$
where $E$ runs over ellipsoids in its affine hyperplane. For $D=2$ every section is already an interval and the cone is Lorentzian, so we may suppose $D\ge3$.

To verify (9), take $C=\{y\in K:\ell(y)\le1\}$. Let $H(y)=V(y)/|C|$ be the fraction of the cap below $y$ and put $b=\mathbb E_{Y\sim\mathrm{Unif}(C)} H(Y)^2$. With $F=\mathbf1_K$, the identity $P_2 V^2=2 F*F*F$ follows by counting ordered increments. Laplace transformation, using $\int_K e^{-\ell(y)}dy=D!|C|$ and $\int_K e^{-\ell(y)}V(y)^2dy=(3D)!|C|^3 b$ by homogeneity, gives
$$
\frac{\int_K P_2(y)e^{-\ell(y)}V(y)^2dy}
{\int_K e^{-\ell(y)}V(y)^2dy}=\frac{2(D!)^3}{(3D)!\,b}.
$$
Represent the cap in coordinates $(h,hz)$ for $0<h<1$ and $z\in B$. Here $z$ is uniform on $B$ and $h$ has independent density $Dh^{D-1}$. Integrating predecessors at each height gives
$$
G_B(z)=\int_0^1(\mathbf1_{tB}*\mathbf1_{(1-t)B})(z)\,dt,\qquad
H(h,hz)=D h^D G_B(z)/|B|,\qquad
b=\frac{D^2}{3|B|^3}\int G_B^2 .
$$
Normalize $|B|$ to the unit ball volume. Let $g$ be the radially decreasing rearrangement of $G_B$ and $f=G_{\mathbb B}$. For a ball section,
$$
f(z)=\frac{|\mathbb B|}{D\,2^d}(1-\|z\|^2)_+^{D/2}.
$$
Indeed Lorentz boosts and scaling give the factor in parentheses for volumes below $(1,z)$ relative to $(1,0)$. Slicing at half height gives the volume below $(1,0)$ as $2^{-d}$ times cap volume. In particular $f$ decreases strictly between radii zero and one.

For each centered ball $A$, $\int_A g=\sup_{|U|=|A|}\int_U G_B\le\int_A f$ by Riesz–Sobolev applied at each $t$ to $tB,(1-t)B,-U$. For radii of $A$ in $[2/5,3/5]$ and $t\in[9/20,11/20]$ these triples are uniformly strictly admissible since the three rearranged radii satisfy strict triangle inequalities with a uniform margin. Christ's quantitative inequality [2, Theorem 6] thus bounds the gap below by a dimensional constant times the squared relative ellipsoid distance in (9). Indeed the first set $tB$ alone has distance to the orbit at least $t^d$ times the best volume-matched ellipsoid error of $B$. The bound is uniform in $U$. Integrating over this range of $t$ gives the same lower bound up to a constant. Integrating over superlevel balls of $f$ gives this lower bound for $\int(f-g)f$ because $f$ decreases strictly across the chosen range. The same argument without the quantitative step gives $\int(f-g)g\ge0$. Adding proves the lower bound for $\int f^2-\int g^2$. Thus $b$ is at most its ball value $b_L$ with the corresponding stability estimate. For a Lorentz cone, $P_2$ is constant by transitivity of linear automorphisms. The weighted mean formula yields $\Delta\ge b_L/b-1$, proving (9).

**Turning volume into radial control.** Suppose $\Delta$ is small. Map a nearly best ellipsoid affinely to the unit ball $U$ so $|B\triangle U|/|U|\le\kappa=C_D\sqrt\Delta$ when $\Delta>0$. When $\Delta=0$ take arbitrarily small positive $\kappa$. Write $\alpha=C'_D\kappa^{2/(d+1)}$. For sufficiently large $C'_D$, $(1-\alpha)U\subset B$. Otherwise a separating hyperplane cuts off a missing cap of height at least $\alpha$, with volume at least $c_d\alpha^{(d+1)/2}$ by integration across concentric circular slices. Also $B\subset(1+C_d\alpha)U$. In fact if $B$ contains a point at radius $1+t$ with $4\alpha\le t\le1/2$, take its convex hull with the disk in $(1-\alpha)U$ on the orthogonal plane at distance $1-t/2$ in that direction. The disk has radius at least $c\sqrt{t}$. The portion of this cone past the tangent plane at distance one has volume at least $c_d t^{(d+1)/2}$. A larger excursion would also give $t=1/2$ by convexity. This proves the claimed upper bound. The centroid of $B$ lies within $O_d(\kappa)$ of zero since the difference of the first moments is supported in the symmetric difference of bounded bodies.

**Comparing the two readings.** Take any $a,b$ with equal positive volume and select a section with centroid $x=a+b$ by Step 3 of Theorem 2. After the preceding normalization, translate its centroid to zero and write $x=(1,0)$. In these coordinates the body lies between balls of radii $1\pm\tau$ with $\tau=C_D\kappa^{2/(d+1)}$. For $z=(h,u)\in K$, $0\le h\le2$ define
$$
Q_0(z)=h^2-\|u\|^2,\qquad Q_V(z)=\left(V(z)/V(x)\right)^{2/D}.
$$
Uniformly here $|Q_0(z)-Q_V(z)|\le C_D\tau$. Indeed in the two bracketing cones the volumes are a common constant times
$$
(1\pm\tau)^d\left(h^2-\|u\|^2/(1\pm\tau)^2\right)_+^{D/2}.
$$
Use inclusion for the volumes and the opposite inclusion for the denominator $V(x)$. Any negative part of $Q_0$ is $O(\tau)$ since $z$ belongs to the outer cone.

Now $Q_V(a)=Q_V(b)$, whence $|Q_0(a)-Q_0(b)|\le C_D\tau$. The exact quadratic identity implies $|Q_V(x+a)-Q_V(x+b)|\le C_D\tau$. Both readings are at least one by inclusion, so taking half the log ratio proves (8). For $\Delta$ outside the small range, $E(T_V)\le\log2$ by monotonicity, which completes the bound.

## 4. A second route using only a single pair probability

**Corollary.** Suppose only that $P_2(x)$ is independent of the interval and that some bounded transverse section has one boundary point with a positive definite second-order graph expansion. Then $K$ is Lorentzian. In particular its pair probability is fixed by this regularity and transport property, with no numerical target supplied.

In coordinates $(z,t)$ on that section, put the point at zero and its supporting plane at $t=0$. After a linear transformation the lower graph is $t=\|z\|^2/2+o(\|z\|^2)$. This excludes another contact point on the support plane by convexity. Compactness gives $t\ge c\|z\|^2$ globally. In cone coordinates $(h,hz,ht)$ take tilted sections $\epsilon h+ht=1$. With $u=\epsilon h$ and $w=\sqrt\epsilon\,h z$ these sections lie in
$$
0<u\le1,\qquad c\|w\|^2\le u(1-u).
$$
For fixed $0<u<1$ the original coordinates satisfy $z=\sqrt\epsilon\, w/u$ and $t=\epsilon(1-u)/u$. The expansion gives convergence of the section indicators almost everywhere to the ellipsoid $\|w\|^2\le2u(1-u)$. The bounded support implies convergence in volume. The integral formula for $b$ above is continuous under this convergence. Indeed for each $t$ the convolution factors converge in $L^1$ and are uniformly bounded on a fixed compact set, giving uniform convergence of the convolutions and convergence of their integrated square. Therefore the cap statistic tends to the ball value. The weighted mean of the constant $P_2$ is its own value for every tilt, so the mean formula forces $P_2=P_2^L(D)$. Equation (8) and Theorem 1 for $T_V$ give the conclusion. The orthant in $D\ge3$ shows why the contact hypothesis cannot simply be deleted.

## 5. A local exchange experiment

The global axiom includes pairs whose directions approach the boundary from very different sides. There is an alternative using only nearby directions. We give a signed average formulation because averaging absolute discrepancies is stronger and cancellation should be allowed.

Assume $Q=T^2$ has locally Lipschitz first derivatives in the interior. This is a condition on the clock, with no smoothness assumption on the cone boundary. It always holds for $T_V$. To see this, fix an interior direction $v$ and write the cone as $t\ge f(u)$ in coordinates $u+t v$ using a complementary hyperplane defined by a strictly positive functional. Here $f$ is convex, positively homogeneous and Lipschitz by subadditivity and the interior ball at $v$. For $x=w+t v$,
$$
V(x)=c_v\int\big(t-f(u)-f(w-u)\big)_+du.
$$
The level set where the bracket vanishes has measure zero, being the boundary of a bounded convex sublevel set with nonempty interior for $t>f(w)$. Thus $D_vV$ is $c_v$ times the projected volume of $[0,x]$. For nearby interior $x,x'$ on a fixed compact region,
$$
(1-C\|x'-x\|)x\ \le_K\ x'\ \le_K\ (1+C\|x'-x\|)x.
$$
The corresponding interval inclusions bound changes of that projected volume by $O(\|x'-x\|)$. Taking a basis of interior directions proves the assertion.

For an interior point $x$ and a perturbation $v$, put $A(y)=y/T(y)$, $a=A(x-hv)$ and $b=A(x+hv)$. Define
$$
M_h(x,v)=Q(x)\left(Q((2b+a)/3)-Q((b+2a)/3)\right).
$$
This uses calibrated ticks and the local scale $Q(x)$. Only sufficiently small $h$ on compact interior patches are needed.

**Theorem 4.** In the sense of distributions on the interior,
$$
h^{-3} M_h(\cdot,v)\ \longrightarrow\ -\frac{8}{81}D_v^3 Q. \tag{10}
$$
Consequently, if for each test direction $v$ and every smooth compactly supported weight $w$,
$$
\int w(x)M_h(x,v)\,dx=o(h^3),
$$
then $T$ is Lorentzian as in Theorem 1, provided the tensors $v^{\otimes3}$ of the test directions span the symmetric cube. One may choose just $\binom{D+2}{3}$ directions from any nonempty open set, since a cubic polynomial vanishing on an open set vanishes identically. In dimension four this requires twenty directions, with arbitrarily fine scales and localization. Conversely the Lorentz clock gives zero identically. The same conclusion holds for exact exchange restricted to nearby calibrated ticks.

**Proof.** Work along $x+s v$ and set $H(s)=Q(x+s v)$, $r_\pm=1/\sqrt{H(\pm h)}$. Write $c=1/3$. Each of the two mixtures equals $L_\pm(x+\sigma_\pm v)$ where
$$
L_\pm=\tfrac12((1\pm c)r_+ +(1\mp c)r_-),\qquad
\sigma_\pm=h\frac{(1\pm c)r_+ -(1\mp c)r_-}{2 L_\pm}.
$$
Uniformly on compact interior patches, $\sigma_\pm=\pm ch+O(h^2)$ and $H(0)L_\pm^2=1+O(h)$. Compare the scaled mixture difference $M_h$ to
$$
B_h=H(ch)-H(-ch)-c(H(h)-H(-h)).
$$
We claim $M_h-B_h=o(h^3)$ in local $L^1$. At each $x$ where the directional derivative of $H'$ exists at zero, subtract the second-order Taylor polynomial $P$ from $H$ in the following linear functional, keeping $L_\pm,\sigma_\pm$ fixed:
$$
\mathcal L(U)=H(0)\left[L_+^2 U(\sigma_+)-L_-^2 U(\sigma_-)
-c\big(r_+^2 U(h)-r_-^2 U(-h)\big)\right].
$$
It gives $M_h$ on $H$ because $r_\pm^2H(\pm h)=1$. It vanishes on any quadratic polynomial by homogenizing $P(s)$ to a binary quadratic and expanding the two weighted mixtures. The same cancellation holds for the linear functional defining $B_h$. The remainder $U=H-P$ is $o(h^2)$ with derivative $o(h)$ uniformly in $[-h,h]$. The coefficient changes of order $h$ and node changes of order $h^2$ therefore give $\mathcal L(U)-B_h(U)=o(h^3)$. Directional differentiability of the Lipschitz derivative holds almost everywhere along almost every parallel line. Uniform bounds with big $O$ in place of little $o$ follow from the same Lipschitz property. Dominated convergence gives the claim on compact patches. Finally transfer translations in $B_h$ to a smooth test function and expand. The limit is $(c^3-c)D_v^3Q/3=-8D_v^3Q/81$, as asserted.

The spanning condition annihilates all third derivatives of $Q$ as distributions. Local mollification gives quadratic polynomials on each smaller interior ball, and their limit is again a polynomial of degree at most two there by finite dimensionality. Connectedness and homogeneity give a single quadratic form. On each plane meeting the interior this form vanishes along the two boundary rays and is positive between them, so the signature argument of Section 1 finishes the proof.

**Detection threshold.** Agreement merely to $O(h^3)$ is automatic under these regularity assumptions and cannot select Lorentz geometry. For $Q(x)=(\prod_i x_i)^{2/D}$ at $x=(1,\ldots,1)$ with $v$ the first coordinate vector, the third derivative is $(2/D)(2/D-1)(2/D-2)$, nonzero for $D>2$. Thus the cubic coefficient is an actual diagnostic, rather than a freedom to choose a convenient expansion order.

## 6. Interpretation and related work

The operational assumption is that either tick can supply the extra copy without changing the endpoint capacity. This does not follow from the equivalence of isolated clocks, reversibility of scheduling, or the commutative sum $a+b=b+a$. A simple sufficient physical premise is a reversible linear symmetry exchanging each calibrated pair while preserving the clock. Only one scalar consequence of that premise is used. No physical law establishing that scalar consequence is offered. For a model with only an unlabelled finite order, locating repeated copies of a specified increment requires extra identification of translations or an affine reconstruction. A finite computation with a handful of samples cannot test a continuum identity at every scale.

For the volume clock, (4) and (8) connect a two-tick reciprocity test to an optimization that apparently involves the whole space of possible computational networks. For other homogeneous clocks (4) still holds. The quantitative estimates are worst-case, with dimensional constants that have not been optimized. These arguments fix neither the number of dimensions nor the conversion to physical units.

[1] R. Tanaka, [Certain characterizations of inner product spaces](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1841-13.pdf), RIMS Kôkyûroku 1841 (2013), 99–104, Theorems 1 and 2, reviewing Ficken (1944) and Lorch (1948). In an ordinary normed space the fixed exchange test is an equivalent parametrization of Lorch's isosceles condition. That theorem concerns norms on the whole vector space. The boundary proof above concerns a degree-one clock on a proper cone.

[2] M. Christ, [A sharpened Riesz–Sobolev inequality](https://arxiv.org/pdf/1706.02007), Theorem 6. This external input is used only in the cap estimate (9) and conclusions depending on it.

The interval minimax identity and the cap estimate are restated from the preceding research series for completeness. Novelty of the exchange, quantitative and local formulations requires independent review.
