# From dependency chains to the Lorentz cone

## Scope and result

Take a finite-dimensional real vector space of dimension $d\ge2$. Choose a closed convex cone $K$ with nonempty interior and $K\cap(-K)=\{0\}$. Write $u\prec v$ when $v-u\in\operatorname{int}K$. This specifies translation-invariant precedence. There is no specified metric, clock, rotation group, determinant formula for durations, or assumption that transformations preserving the cone act transitively on its interior. A vector space, a directed cone, and for the sampling model a constant intensity relative to Lebesgue volume are substantial inputs.

The general result has two logically separate parts.

1. On **any** such cone, longest chains and a family of repeated-pattern counters have continuous, degree-one limiting durations. They are positive inside the cone and vanish on its boundary. The convergence is uniform in absolute error on bounded sets of endpoints.
2. For **any** continuous duration with those three properties, the smallest attainable power in a four-event inequality is two, when minimizing over all cones and durations. Attainment forces a nondegenerate Lorentzian quadratic form for squared duration, in every dimension. A restricted test using identical first and last increments already suffices. The sampling result supplies the hypotheses. It does not supply the extremality principle.

## 1. General cone shape theorem

Let $I(u,v)=\{z:u\prec z\prec v\}$. These intervals are bounded. Indeed, if $z_j\in I(0,x)$ and $\|z_j\|\to\infty$, compactness of the Euclidean unit sphere yields a limit direction belonging to both $K$ and $-K$, a contradiction. An auxiliary Euclidean norm is used only for topology. The same argument bounds intervals uniformly when the endpoints range over a compact set.

Fix a nonempty finite poset $P$ of size $b$. Assume a positive Lebesgue measure of ordered $b$-tuples realizing its induced relations inside some interval. This excludes patterns requiring zero-probability ties. For a finite point sample let $M_P(u,v)$ be the largest number of disjoint induced copies inside $I(u,v)$ in a sequence such that every vertex in each copy precedes every vertex in the next. Relations to points outside a copy are immaterial. The single-vertex pattern gives longest-chain cardinality inside the open interval. For comparable sample endpoints it differs by one from longest-chain length measured in links.

Use a Poisson process on the vector space times $[0,\infty)$ with product Lebesgue intensity. At intensity parameter $\lambda$ retain the points whose auxiliary marks lie in $[0,\lambda]$, discarding the marks. Write $M_\lambda$ for this count. Marks couple several sampling densities and play no role in the comparisons.

**Theorem A.** There exists a deterministic $T_P$ that is continuous on the full space, positive on $\operatorname{int}K$, zero elsewhere, homogeneous of degree one for positive scales, and concave on $K$. Almost surely, for every compact endpoint set $D$,

$$
\lim_{\lambda\to\infty}\ \sup_{u,v\in D}
\left|\lambda^{-1/d} M_\lambda(u,v)-T_P(v-u)\right|=0.
$$

This holds simultaneously for any fixed countable collection of eligible patterns. For $n$ independent uniform samples in a bounded measurable window $W$ of volume $0<|W|<\infty$, the same limit holds under the prefix coupling with prefactor $(|W|/n)^{1/d}$ for all these endpoint pairs whose intervals lie inside $W$.

**Proof of the deterministic limit.** Define $G(x)=\mathbb E M_1(0,x)$. Concatenating witnesses in successive intervals yields $G(x+y)\ge G(x)+G(y)$ for $x,y\in K$. For interior $x$ and $y$ this follows by using $I(0,x)$ and $I(x,x+y)$ and translation invariance. A boundary increment has zero count and only enlarges the other interval by inclusion or translation.

Take linearly independent dual covectors $\ell_i$ nonnegative on $K$, and let $L$ have these rows in volume coordinates. Such rows exist because the dual of a closed pointed cone spans the dual space. Indeed, a nonzero vector annihilated by the whole dual would belong to $K\cap(-K)$ by convex separation. Each $\ell_i$ is positive on the interior. An ordered collection of $r$ copies supplies a chain of $r$ points, one per copy. Under $L$ it becomes a coordinatewise increasing chain in an orthant box. For $x$ interior and $t>0$ the expected number of such chains in the entire transformed box is

$$
\frac{(t^d A(x))^r}{(r!)^d},\qquad
A(x)=\frac{\prod_i\ell_i(x)}{|\det L|}.
$$

Indeed the transformed intensity is $1/|\det L|$. The expected number of $r$-subsets equals the mean count to power $r$ divided by $r!$. After sorting one coordinate, the other $d-1$ independent rankings must agree. This upper bounds the probability that $M_1(0,tx)\ge r$. For $r\ge 2e tA(x)^{1/d}$ the bound is at most $2^{-dr}$ by $r!\ge(r/e)^r$. Summing the tails gives a finite linear growth bound at infinity.

Superadditivity on integer multiples now gives $T_P(x)=\lim_{t\to\infty} G(tx)/t$. To see this directly, divide a large integer into blocks of any fixed integer size, use nonnegativity on the remainder, then take the supremum over block sizes. Monotonicity fills the gaps between integers. For each interior $x$ the pattern has positive probability in $I(0,x)$ by translating and shrinking a positive-volume realization set into an interior ball. Thus $T_P(x)\ge G(x)>0$. Scaling the limit gives homogeneity. Superadditivity gives concavity and finite concavity gives continuity on the interior. At each boundary point $x_0$ take $\ell_1$ to be a nonzero supporting covector vanishing at $x_0$ and complete it with independent dual covectors. The bound

$$
0\le T_P(x)\le 2e A(x)^{1/d}
$$

then tends to zero as $x\to x_0$ from inside. This proves continuity also for the zero extension. Spatial rescaling of a Poisson process shows $\mathbb E M_\lambda(u,v)=G(\lambda^{1/d}(v-u))$.

**Fluctuations.** In a fixed bounded interval with mean count $\mu$, approximate the process by $N$ slots that independently contain one uniform point with probability $\mu/N$ and are otherwise empty. Deleting one slot loses at most one tick. Deleting a slot outside any chosen maximizing witness loses none, so the sum of squared deletion losses is at most $bM$ for a sample of count $M$ ticks. Tensorization of variance over the independent slots gives

$$
\operatorname{Var}(M)\le\sum_i\mathbb E[(M-M_{-i})^2]\le b\mathbb E M.
$$

Here $M_{-i}$ is the count after deleting slot $i$. The conditional mean given the other slots minimizes conditional squared error, so the deleted count is an admissible comparison. As $N\to\infty$ the point count converges to a Poisson variable, and conditional on this count the points are always independent uniform draws. Convergence of the first two moments follows by domination by the occupied-slot count with uniformly bounded fourth moments. The variance bound therefore holds for $M_\lambda$.

For each fixed interval, the probabilities of deviations from the mean larger than $\eta\lambda^{1/d}$ are $O_{u,v,\eta}(\lambda^{-1/d})$ by Chebyshev. They are summable at $\lambda_j=(1+1/q)^j$ for each positive integer $q$. Almost sure convergence follows there, then at all intensities by monotonicity and sending $q$ to infinity. Intersect these probability-one events over all rational endpoint pairs in fixed coordinates.

**Uniformity.** Choose a rational interior $e$ and an auxiliary ball of radius $c>0$ centered at $e$ contained in the interior. For an arbitrarily small rational $\delta>0$ take a finite rational net of the compact endpoint set within distance $c\delta/2$. For each endpoint $u$ with approximate point $r$, let $u^-=r-\delta e$ and $u^+=r+\delta e$, so $u^-\prec u\prec u^+$. Then

$$
I(u^+,v^-)\subset I(u,v)\subset I(u^-,v^+).
$$

The inner interval can be empty. This causes no gap because $T_P$ was extended continuously by zero. The finitely many bracketing counts converge and the corresponding two limit values differ uniformly from $T_P(v-u)$ by a modulus of continuity tending to zero. This proves the asserted uniformity. For fixed samples, restrict the coupled process to $W$ and stop at its $n$th mark. The retained locations in mark order are independent uniform samples, and the stopping intensity divided by $n/|W|$ tends to one almost surely by the law of large numbers for independent exponential waiting times. The preceding result holds for all intensities on one event, so substitution is valid on that event. This completes the proof.

**What is shared between clocks?** If an invertible linear $A$ preserves the cone onto itself, a change of intensity gives

$$
T_P(Ax)=|\det A|^{1/d}T_P(x).
$$

In particular, cone symmetries of determinant modulus one preserve all these clocks. If the cone automorphisms act transitively on the interior, the ratio $T_P(x)/T_{P'}(x)$ is constant there. On a general cone Theorem A asserts no such agreement.

## 2. A sharp extremal test

In this section $T$ can be any continuous degree-one homogeneous function positive on the interior of $K$ and zero on its boundary. No concavity is required. Three successive interior increments $X,Y,Z$ define four ordered events. Set

$$
Q_p(X,Y,Z)=\frac{T(X+Y)^p+T(Y+Z)^p}
{T(X+Y+Z)^p+T(Y)^p},\qquad p>0.
$$

Let $M_p$ be the supremum over all such triples, and $R_p$ the supremum over triples with $X=Z$. The latter is the repeated-increment or midpoint test, a restriction on the latent increments. Calculating $Q_p$ after choosing the four events requires just four durations. Identifying equal increments is extra information unless supplied by the event model. The unrestricted supremum does not need this information.

**Theorem B.** For every such pair $(K,T)$,

$$
M_p\ge R_p\ge\max\{1,2^{1-p/2}\}.
$$

Lorentz cones with their standard time separations up to scale attain equality for both suprema at every $p$. Moreover,

$$
R_2 = 1 \Longleftrightarrow M_2 = 1 \Longleftrightarrow
\text{the cone and squared clock arise from a nondegenerate Lorentzian form}.
$$

Thus the least possible power passing either test is two. If the critical power is defined by infimum, infimum two already implies attainment since for each fixed interior triple the inequality is closed in $p$. This asserts uniqueness at the threshold. It makes no assertion that merely minimizing the numerical supremum at a power strictly below two identifies the cone.

**Universal lower bound.** Let $a,b$ span the boundary rays of any two-dimensional linear section meeting the interior. Such a section is a pointed planar wedge. Its boundary rays lie in $\partial K$, and every strictly positive combination of the two rays is interior to $K$. For the latter assertion, a supporting covector vanishing on such a combination would vanish on both rays, contradicting positivity at the interior point. Boundary increments in the following computation are approached by adding small interior increments. The denominators remain positive. Homogeneity and the two zero boundary values give

$$
Q_p(a,b,a)\,Q_p(b,2a,b)
=\frac{2T(a+b)^p}{T(2a+b)^p}
 \frac{2T(2a+b)^p}{T(2a+2b)^p}
=2^{2-p}.
$$

The larger ratio is at least $2^{1-p/2}$. Sending identical first and last increments to zero at fixed interior $Y$ also gives $R_p\ge1$.

**Rigidity at two.** Suppose $R_2\le1$ and write $f=T^2$. Then

$$
2f(Y+X)\le f(Y)+f(Y+2X)
$$

for $X,Y\in K$ by continuity. On a section as above let $g(s,t)=f(sa+tb)$ for $s,t\ge0$. The displayed bound gives midpoint convexity in each variable. By continuity these are ordinary convexities. For $0<s<1$, convexity and the zero axes give

$$
g(s,1)\le s g(1,1),\qquad
g(s,1)=s^2g(1,1/s)\ge s g(1,1).
$$

The second inequality uses $g(1,1)\le s g(1,1/s)$ in the other variable. Exchanging axes and scaling proves $g(s,t)=st\,g(1,1)$ everywhere on the section. Thus $f$ restricts to a quadratic on every line segment in the open cone, since every line lies in a linear plane through the origin, or reduces to a radial restriction.

For completeness, on any small open coordinate box inside the cone, choose three distinct nodes on each coordinate interval. Interpolating successively in each variable gives one polynomial on the box of degree at most two in each variable. Restricting to lines through an interior point forces all terms of total degree above two to vanish, since each corresponding homogeneous Taylor component vanishes on every direction. These local polynomials agree on overlaps and the interior is connected. Scaling kills the terms of degree zero and one. Therefore $f$ is the restriction of a single quadratic form $q$ on the ambient vector space.

Polarize $q$ to a symmetric form $B$. Fix $e\in\operatorname{int}K$. Each plane through $e$ has signature $(1,1)$ by the positive multiple of $st$ just obtained. Hence every nonzero vector in $\ker B(e,\cdot)$ has strictly negative square. Since $q(e)>0$, this hyperplane and the line of $e$ are complementary. This proves **full rank** and signature $(1,d-1)$. The interior lies in one component of $\{q>0\}$, and is relatively closed there since its boundary has $q=0$. Being also relatively open and nonempty, it equals that component. Closing gives $K$.

**Attainment on the Lorentz cone.** In coordinates $q(t,x)=t^2-\|x\|^2$, use $T=\sqrt q$ on the forward cone. Expanding gives

$$
q(X+Y+Z)+q(Y)-q(X+Y)-q(Y+Z)=2B(X,Z)>0
$$

for interior increments by Cauchy–Schwarz and positive time orientation. Put $U=q(X+Y)$, $V=q(Y+Z)$, $W=q(Y)$, $J=q(X+Y+Z)$. Then $W\le U,V\le J$ and $U+V\le J+W$. For $r=p/2\le1$, concavity and subadditivity give $U^r+V^r\le2^{1-r}(J^r+W^r)$. For $r\ge1$ the chord line of $z^r$ on $[W,J]$ majorizes the function and is increasing. Summing its two values at $U,V$ bounds their powers by $J^r+W^r$. This proves attainment for the unrestricted supremum and hence the restricted one.

Every eligible $T_P$ of Theorem A on a Lorentz cone is a constant multiple of $\sqrt q$. To see transitivity at fixed $q$, rotate $x$ to one spatial axis and apply the determinant-one two-coordinate boost with diagonal entries $t/\sqrt q$ and off-diagonal entries $-\|x\|/\sqrt q$ to send $(t,\|x\|)$ to $(\sqrt q,0)$. This automorphism preserves Lebesgue measure. The transformation rule in Theorem A and homogeneity finish the argument.

## 3. Testing the extremum using finite samples

The macroscopic qualification is essential. Uniform absolute convergence cannot bound a ratio with denominator approaching zero. One way to make the connection precise is to sample inside one open order interval $W$, fix $p>0$, and take the supremum $S_n(\rho)$ of the empirical ratios over strict four-event chains in the sample whose outer duration after scaling exceeds a fixed $\rho>0$. Use zero for an empty search. Every subinterval stays within $W$. Then almost surely,

$$
\lim_{\rho\downarrow0}\liminf_{n\to\infty}S_n(\rho)
=\lim_{\rho\downarrow0}\limsup_{n\to\infty}S_n(\rho)
=M_p .
$$

Indeed, for any fixed $\rho$ uniform convergence bounds the discrepancy between the tested ratios and their continuum values by a quantity tending to zero. Conversely, choose a countable sequence of strict continuum witnesses approaching the supremum. Contract and translate each fixed witness inside $W$ without changing its ratio. Independent uniform samples become dense there almost surely, by considering a countable base of open balls. Approximate each witness by sample quadruples. Strict comparisons persist and each chosen outer limiting duration is positive, so the lower bound follows for sufficiently small $\rho$ for that witness. This argument uses the unrestricted statistic and provides no finite-size rate or single shrinking cutoff. The standard link convention adds one to open-chain cardinalities and does not affect the limits.

## 4. An obstruction for finitely many linear comparisons

This part concerns the **single-event chain clock** of Theorem A. The lower bound below uses a chain inside a smaller cone. It does not automatically apply to arbitrary induced patterns, since adding comparabilities can destroy an induced pattern.

**Theorem C.** If a supporting hyperplane of $K$ meets $K$ in an $m$-dimensional face, $1\le m<d$, then

$$
M_p\ge R_p\ge 2^{1-p(d-m)/d}.
$$

In particular, if $K$ is polyhedral it has a facet, so $R_p\ge 2^{1-p/d}$. Thus the critical power is at least $d$ for every polyhedral cone. At $d=4$ the supremum of the repeated-increment squared-clock ratio is at least $\sqrt{2}$. This conclusion holds for any fixed finite set of linear resource comparisons defining a proper four-dimensional cone, however many comparisons are used.

**Proof.** Choose independent vectors $v_1,\dots,v_m$ in the face and complete them to a basis by interior vectors $v_{m+1},\dots,v_d$. Let $b$ be the sum of the first $m$ vectors and $a$ the sum of the others. Then $b$ is on the boundary and $a$ is interior. Put $V=(v_1,\ldots,v_d)$. The coordinate box of lengths $1,\dots,1,t,\dots,t$ in this basis is mapped inside $I(0,b+ta)$ when every coordinate is strictly between its endpoints. Indeed any strictly positive combination of the basis vectors lies in the interior. Coordinatewise increasing chains in the open box are chains of the original order. Its volume in the ambient space is $J=|\det V|t^{d-m}$.

At intensity $\lambda$ divide each axis of the box into $r=\lfloor(\lambda J)^{1/d}\rfloor$ equal pieces for large $\lambda$. Each of the $r$ diagonal subboxes has expected count $\lambda J/r^d\ge1$. Taking one point from each occupied diagonal subbox gives a chain almost surely. The expected chain count is at least $r(1-e^{-1})$. Passing to the limit of scaled expectations in Theorem A yields

$$
T(b+ta)\ge(1-e^{-1})|\det V|^{1/d}t^{(d-m)/d}.
$$

By continuity the repeated-increment ratio with $Y=b$ and $X=Z=(t/2)a$ satisfies

$$
T(b+(t/2)a)\le(R_p/2)^{1/p}\,T(b+ta).
$$

Iterate from $t=1$ down to $2^{-j}$ and compare with the lower bound as $j\to\infty$. This gives the stated inequality. A full-dimensional pointed polyhedral cone has a facet because a nonredundant linear inequality can be saturated with all the others strict, by moving from an interior point towards a point violating just this inequality.

The bound is sharp among polyhedral cones. On the orthant, $T$ is a constant multiple of $(\prod_i x_i)^{1/d}$ by the transformation rule. The boxes with displacements $X+Y$ and $Y+Z$ inside the outer box, the former based at zero and the latter based at $X$, intersect in the box of displacement $Y$. Hence the sum of their volumes is bounded by the outer volume plus the overlap volume. Apply the same power argument as in Theorem B with $r=p/d$ to obtain $M_p\le\max\{1,2^{1-p/d}\}$.

The obstruction concerns a supremum. A sequence of polyhedral cones may approximate a Lorentz cone on a fixed range of interior displacements. Witnesses for the gap can move arbitrarily close to the boundary as the approximation improves. No finite resolution is certified to distinguish all such sequences.

**Corollary.** If $m>d/2$, there is no map on any nonempty open region into any finite-dimensional Minkowski space that sends every strictly ordered pair to a forward timelike pair with time separation between $sT$ and $DsT$ for fixed $s>0$ and finite $D$. This includes every fixed polyhedral $K$ in dimension $d\ge3$. The map need not be continuous or preserve incomparability.

Take $N$ overlapping intervals with endpoints
$$
p_i=(i/N)a,\qquad q_i=b+((i+1)/N+\eta)a,\qquad 0\le i<N .
$$
Choose $0<\eta<1/N$ so small that $T(b+\eta a)\le1/N$, possible by continuity at $b$. A common translation and positive contraction place all the points inside the chosen open region. Their common scale cancels below by homogeneity. For each $1\le i<N$ the order along $p_0,p_i,q_{i-1},q_i$ is strict. Sum the Minkowski four-event inequalities on their images. The times from $p_0$ to intermediate $q_i$ cancel after squaring. Inserting the two distortion bounds forces

$$
N T\big(b+(1/N+\eta)a\big)^2
\le D^2\left[T\big(b+(1+\eta)a\big)^2
 +(N-1)T(b+\eta a)^2\right].
$$

The left side grows at least as a fixed positive multiple of $N^{1-2(d-m)/d}$ by the box lower bound. The bracket on the right remains bounded, a contradiction. For each fixed $D$ one may choose a finite $N$ giving strict slack. Small neighborhoods around all these points preserve the strict orders and the violation. In the fixed-size experiment inside an open interval, density and uniform convergence from Theorem A then preclude fitting all comparable pairs within factor $D$ almost surely for all sufficiently large samples. This conclusion is simultaneous over arbitrary target dimensions and maps chosen after observing the sample.

## 5. Interpretation and related work

The test can be written as a statement about adding work. For $f=T^2$, the gain $f(Y+X)-f(Y)$ cannot decrease when another future segment $Z$ is added to the base $Y$. A repeated-increment version asks only for this when $Z=X$. The power two comes from extremizing admissible exponents among homogeneous clocks with zero boundary. Neither the gain condition nor the principle of attaining the least admissible power follows from the existence of a partial order. General computational networks need not satisfy them.

For example the positive orthant has a transitive diagonal symmetry, so Theorem A yields a multiple of the geometric mean for every pattern. For $d\ge3$ the cone is polyhedral and cannot be linearly isomorphic to a Lorentz cone. Theorem B correctly rules out its squared-clock test. In contrast all Lorentz cone dimensions pass. A separate principle is needed to infer three spatial dimensions.

- [Bollobás and Brightwell, *Box-spaces and random partial orders* (1991)](https://doi.org/10.1090/S0002-9947-1991-0986685-9) prove longest-chain limits in spaces with additional interval symmetries, including Lorentzian and product orders. Theorem A uses translation and scaling with a direction-dependent shape.
- [Albert, *On the length of the longest subsequence avoiding an arbitrary pattern in a random permutation* (2005)](https://arxiv.org/abs/math/0505485) uses a related superadditive method for a different family of counters.
- [Faraut and Korányi, *Analysis on Symmetric Cones*, Chapters III](https://doi.org/10.1093/oso/9780198534778.003.0003) [and V](https://doi.org/10.1093/oso/9780198534778.003.0005) describe the much more structured setting of homogeneous self-dual cones and Euclidean Jordan algebras. Theorem B requires neither assumption.
- [Beran, Kunzinger and Rott, *On curvature bounds in Lorentzian length spaces* (2024)](https://doi.org/10.1112/jlms.12971) investigate comparison and four-point conditions for synthetic Lorentzian curvature. Their hypotheses and configuration tests should be distinguished from the translation-invariant repeated increments used here.

These are model-specific derivations. The results do not establish publication priority, derive a spacetime from unrestricted finite orders, or equate physical passage with execution.
