# Paths and subdivided three-arm stars in a slowly growing arithmetic box

27 December 2026 · Conditional argument for independent review

Let $J$ be a fixed connected simple graph on $v$ vertices with $k\ge1$ bridges. Contract the components left after removing all bridges and restore the bridges to obtain a tree $\mathcal T$. Suppose it has at most three leaves. This permits **arbitrarily many** bridges in series and a single branching component of degree three. Bridge ends may coincide or attach at different vertices within any component.

For $N$ planar points $P$ let $F=|\mathcal D_J(P)|$ count distinct labeled length lists over injective drawings, $L_N=\log(2N)$. Use the box of [Price v1](https://hexagonmath.org/2612.03581v1), Definition 1.2, described in [the three-arm note](star-new.md). Assume a fixed positive fraction of $P$ lies in a box of sufficiently large parameter $T\le L_N^{\delta_0/2}$, with $d\le(\log T)^3$, $\delta_0=10^{-14}/(k+1)$. Under the inputs below we propose

$$
                         F\gg N^{v-1}/L_N^{k/2}.                       \tag{1}
$$

An upper bound by a fixed multiple of this scale forces a positive fraction in a box of bounded parameter and degree, hence of bounded additive doubling. Constants can depend on the fraction, graph and fixed upper multiple. For four bridges in series the exponent here is exactly two **under the box hypothesis**. The [bound for general sets](../hinge-transfer/next/longer.md) has different hypotheses.

**Inputs.** We use [the three-arm note, §1](star-new.md), including its dense drawing and mixed-terminal inputs for nonsingleton components. We assume the intermediate estimates specified in [the terminal note](../hinge-transfer/terminal-hinges.md), [box construction](../hinge-transfer/improve.md), [iteration](../hinge-transfer/iteration.md), [two-orientation estimate](../hinge-transfer/next/pathmarks.md) §4.1, and [scale check](scale.md). These use substantial parts of Price §§11–17 and 22–32. We replace the support arguments in §§27.3, 28, 30.3 and 32.4. We do not assume few ordinary distances or hinge records. This is conditional on the cited estimates and does not independently certify Price's preprint.

## 1. A comparison operator on a range of exponents

Use uniform probability measure on the ordered pairs of an $n$-point set $Q$. For a family of comparisons of directed nonzero arms of equal length let

$$
 A_{(x,x'),(y,y')}=\frac{1}{n\omega}
     {\bf1}\{(x,y),(x',y')\text{ are compared}\}.
$$

The action is by ordinary matrix multiplication. Let the source arms belong to a passing relation of parameter $\omega>0$. Suppose a scale $V\ge1$, $V=o(\log n)$, satisfies the following estimates.

* All ratios $(y'-x')/(y-x)$ are in a list of size $\exp(o(V))$.
* Between any sets of sizes $b,c$ the number of passing arms is at most $e^{o(V)}\omega n^{1/10}(bc)^{19/20}$. For $b,c\ge ne^{-V}$ it is at most $M\omega bc$, $M\ge1$.

Subexponential losses are as $V$ grows, with bounded factors allowed throughout. Then

$$
                 \|A\|_{p\to p}\ll_p M(1+V),\qquad 4/3<p<4.          \tag{2}
$$

This extends the [spectral argument](../hinge-transfer/boxnorm.md) away from exponent two. A bound on $A{\bf1}$ alone need not propagate down a chain.

Take paired sets $E,F'$ of densities $0<\delta\le\eta\le1$ in $Q^2$, in either row-column order. We claim the integral of the rectangle against $A$ is at most
$$
                         C M(1+V)\delta^{3/4}\eta^{1/4}.             \tag{3}
$$
For a direct motion $g(z)=uz+t$ let $b_g,c_g$ count its matches in the respective sets. Each comparison determines its motion, and for fixed motion a source arm determines the target. Hence we can count the passing product on sets of sizes $b_g,c_g$ and divide the sum by $n^3\omega$. For fixed $u$, the sums over $t$ of $b_g,c_g$ are $n^2\delta,n^2\eta$.

If $\delta/\eta\le e^{-V}$, extract $c_g^{9/10}\le n^{9/10}$ in the first product bound and sum the other factors by Hölder. The result is at most $e^{o(V)}\delta^{19/20}\eta^{1/20}$, as required. Otherwise handle $\min(b_g,c_g)<ne^{-V}$ by extracting
$b_g^{3/20}c_g^{15/20}\le n^{9/10}e^{-3V/20}$.
The remaining powers $4/5,1/5$ sum by Hölder as before, giving at most $e^{o(V)-3V/20}\delta^{4/5}\eta^{1/5}$.

In the remaining ranges use $M\omega b_gc_g$. For $h\le c_g<2h$, $h\ge ne^{-V}/2$, the number $D$ of motions is $O(n^3\eta/h^2)$. Indeed the rich-point bound of [Rudnev, Theorem 2](https://arxiv.org/abs/1902.05791) on the $n^2\eta$ match lines gives
$$
 D\ll n^3\eta^{3/2}/h^2+n^3\eta/h^3+n^2\eta/h .
$$
Use the same generic chart, plane cap $O(n)$ and inclusion of translations as in [the box construction, §2](../hinge-transfer/improve.md). On the other $s=n^2\delta$ lines the incidence form gives
$$
 \sum_{\rm range} b_gc_g\ll h\left(s^{3/4}D^{1/2}
                   +(ns)^{1/3}D^{2/3}+s+D\right).
$$
Divided by $n^3$ the four terms are at most constant multiples of
$$
 \delta^{3/4}\eta^{1/2},\qquad
 h^{-1/3}\delta^{1/3}\eta^{2/3},\qquad
 \delta,\qquad \eta/h .
$$
The second and fourth are $O(\delta)$ since $\eta/\delta<e^V$ and $V=o(\log n)$. There are $O(1+V)$ dyadic ranges, proving (3).

Sort each of two nonnegative vectors by decreasing rank and use blocks $[2^j,2^{j+1})$, truncating the last and padding its set up to $2^j$ for upper bounds. For an exponent $r$ the block maxima times $(2^j/n^2)^{1/r}$ have $\ell^r$ norm at most $3^{1/r}$ times the vector norm, by charging to the preceding blocks. Apply this with $p,p'=p/(p-1)$. Dividing (3) by the two block density powers leaves at most $C M(1+V)2^{-a|i-j|}$ with $a=3/4-\max(1/p,1/p')>0$. Sum by Hölder along each index difference. This proves (2) for the matrix and its transpose.

**Two applications.** For the full high test of §§26–27 after the §27.1 exclusions and with the §27.2 labels, take $V=T^{110}$ and $M=O(T^6)$ by dropping tests up to $\log p=T^{112}$ as in [the spectral argument](../hinge-transfer/boxnorm.md). Thus (2) costs $O_p(T^{116})$. For the last application of §22, on comparisons outside its exceptional relation, the main part costs $O_p(R^{0.21})$, taking $V=R^{0.21}, M=O(1)$. The full cost is $R^{O(1)}$ with the larger list in [the box construction, §§3,5](../hinge-transfer/improve.md). These applications will always have $V=o(\log n)$.

## 2. Component measures and propagation

Work along any sequence with $F\ll N^{v-1} L_N^{-k/2}$. Restrict to the positive fraction in the initial box and relabel $P,N$, enlarging $T$ by a fixed constant for the volume. The field is nonreal. Otherwise the set is collinear and has $\gg N^{v-1}$ records, by drawing along a spanning tree with at most two options per child for a given length and parent.

In fact **each line has at most $N^{1/2+o(1)}$ points**. In the real embedding space of dimension $d$ divide coordinates by the box radii. Distinct points have separation at least $(N e^T)^{-1/d}e^{-2T}$ in maximum embedding modulus, by multiplying a difference by both denominators and using the lower norm bound $N\mathfrak a$ for a nonzero member of the fractional ideal. On a line all differences are multiples of one nonzero difference by elements of the fixed field of conjugation, of degree $d/2$. They therefore occupy a real linear subspace of dimension at most $d/2$ after scaling. Packing in its induced norm in the unit ball translated to one point costs at most $(1+4(N e^T)^{1/d}e^{2T})^{d/2}=N^{1/2+o(1)}$. The estimate persists at every fixed-density restriction and gives the line cap needed in (28.3).

For every component $C$ with $w$ vertices mark its $t\le3$ distinct bridge attachments. Apply both drawing properties of [the three-arm note, §1](star-new.md) with arbitrarily small fixed loss to each component, taking a common $P_0$ of size at least $0.9N$. Use each possible incoming terminal for the second property. The same proof works for $t=1,2$ by omitting unused marks. For singletons use the unique empty record. Throughout let $Q\subset P_0$ be the current working set of size $n\ge N/3$, $L=\log(2n)$. The free vertices can still use $P$. Transport similarities back to $P$ for all record comparisons.

In either retained family with all marks in $Q$, define $\nu_C$ by counting pairs of drawings with identical local record divided by $n^{w+1}$, projected onto the $t$ pairs of attachment positions. Each marginal is bounded by a constant times uniform probability $\mu$ on $Q^2$. At a prescribed ordered pair of positions, choose one drawing in at most $N^{w-1}$ ways, then use bounded multiplicity for the other. Repeated occurrences of one terminal use the same variable. A two-ended component between consecutive bridges thus acts by a kernel $K$ defined by
$$
 \langle f,Kh\rangle_\mu=\int f(z_1)h(z_2)\,d\nu_C .
$$
Both marginals are bounded, so Hölder gives $O(1)$ operator norm on every $L^r(\mu)$, $1\le r\le\infty$. A leaf component supplies a bounded density. At the central component integrate the incoming functions against $\nu_C$ and use Hölder with its marginal bounds.

Consequently if all $k$ bridge comparison matrices, normalized as in §1, cost at most $B$ on $L^p$ and its dual for $3<p<4$, the number of pairs of drawings with matching records and bridge labels is at most
$$
                     C_J\, n^{v+1-k}(n\omega)^k B^k .               \tag{4}
$$
Indeed start at each leaf and compose matrices and component kernels until reaching the central component. Use the degree-three component as center whenever it exists. For paths choose any component as center. Each of at most three resulting functions can be integrated by Hölder. Dropping global avoidance constraints only increases the count. To see the normalization, the component measures remove a factor $n^{\sum_C(w_C+1)}=n^{v+k+1}$. In their integral each bridge indicator is $(n\omega)/n^2$ times the kernel of its normalized matrix **relative to probability measure**. This proves (4).

We will also single out one bridge **at a leaf**. Orient its segment from the neighboring component to the leaf. Let $q n^3\omega$ be the uncolored comparison count for its own family, which can be much smaller than the full passing family. Its output after applying the matrix to the bounded leaf density has $L^1$ norm $O(q)$ and $L^p$ norm $O(B)$. Take
$$
 p=39/10,\qquad a=p/(p-2),\qquad \beta=(p-3)/(p-1)=9/29 .
$$
Interpolation gives $L^a$ norm $O(q^\beta B^{1-\beta})$. The remaining matrices along this branch cost $O(B)$ on $L^a$ by (2), since $4/3<a<4$. At the meeting point $1/a+2/p=1$. Thus the factor $B^k$ in (4) can be replaced by
$$
                              B^{k-\beta}q^\beta.                    \tag{5}
$$
For paths with a distinguished end, take the opposite end as center. A missing branch supplies the constant one. The argument also works with the actual normalized mean of any special first matrix in place of $q$.

## 3. Testing one length coordinate

Take the high passing test after §27.1 and the bounded number of labels per length in §27.2. Use the same sieve choice on every bridge. By (26.5) and the §27.1 exclusion bound in [the three-arm note, §2](star-new.md), one can keep a set $Q'$ missing $O(ne^{-T/2})$ points, on which every point has both incoming and outgoing degree at least $n\omega/8$ into $Q'$. Indeed peel points failing either threshold until $\lceil 4ne^{-T/2}\rceil$ would have been removed. At least half would fail in the same direction toward or from the final remainder. The original passing count across this product is at least half its expectation, and $O(e^{-T}n^2\omega)$ exclusions cannot reduce it to the stated threshold. By (26.6) the incident segment loss is $O(e^{-0.4T}n^2\omega)$.

The first segment always represents the distinguished leaf bridge of §2. Use an arbitrary subfamily of first segments inside $Q'$ and write $m_r$ for its counts by length. Put
$$
 \sigma=\frac{\sum m_r}{n^2\omega},\qquad q=\frac{\sum m_r^2}{n^3\omega},
 \qquad B=T^{116},\qquad D=v-1-k .
$$
For each first segment there are $\gg n^D(n\omega)^{k-1}$ extensions. First fill the two adjacent components from the prescribed positions, using the second drawing property with remaining marks in $Q'$. At each subsequent bridge use its degree bound, then fill the new component from the resulting prescribed position. Excluding a bounded number of used positions costs $O_J(N^{w-2})$ choices in a nonsingleton component and a bounded number at a bridge.

Let $Y_r$ be the number of full records with the distinguished coordinate equal to $r$ on the original ambient set. These counts are independent of the sieve choice. By Cauchy–Schwarz, (4)–(5) and the bounded number of color lifts per record we have
$$
 \sigma^2(\omega\sqrt L)^k\ll B^{k-\beta}q^\beta,\qquad
 q/\tau\ll B^{k-\beta}q^\beta
 \quad\text{if all used }Y_r\le \tau n^D(n\omega)^{k-1}.              \tag{6}
$$
Indeed the first count uses the assumed bound on $F$, and the second sums the squares of $m_r n^D(n\omega)^{k-1}$ divided by the stated upper bound for each $Y_r$. Therefore on the latter lengths
$$
 \sigma\ll B^{(k-\beta)/(2(1-\beta))}\tau^{9/40}
                                (\omega\sqrt L)^{-k/2}.              \tag{7}
$$

For the full family $\sigma\gg1$ by the degree bound. Using (4) directly gives
$$
 F\gg n^D(n\omega)^k T^{-116k}\gg n^{v-1} L^{-k/2} T^{-66k}.         \tag{8}
$$
In particular $\omega\ll T^{116}/\sqrt L$ and (27.2) follows as in [the iteration, §1](../hinge-transfer/iteration.md).

## 4. Rectangle and low-multiplicity tests

Use the scale $S=T^{10^8(k+1)}$ and the notation of [the three-arm note, §3](star-new.md). Let $\rho\ge S^{-0.02}$ be the area fraction in a union of at most $\exp(T^{200})$ disjoint rectangles. Write $\eta n^3 L$ for its unweighted comparison count and $Q_w$ for the energy of Price's weights $w$ there. Use (28.3) and the modified Hölder upper estimate in that note, with $\omega_*$ the passing product at cutoff $T^{1000}$.
$$
 \sum w\gg \rho n^2\omega_*,\qquad
 Q_w\ll n^3 L\omega_*^3(\eta^{3/13}+e^{-T^3}+L^{-0.015}).             \tag{9}
$$

Use §3 above at $T'=T^{10}$, choosing sides independently and uniformly. As in the three-arm argument, use the rectangle and weight cutoffs on the first bridge only. Its probability of selection is at most $w$, with expected mass $\gg\rho n^2\omega_*$ since the additional losses from §27.1 and the degree pruning are exponentially small. The other bridges use the full retained family at the same choice. Put
$$
                       \tau=T^{-5000k}\rho^{40/9}.
$$
By (7) with $B=T^{1160}$ and $\omega_*\sqrt L\gg1$, the normalized mass in first lengths with small $Y_r$ is $O(\rho T^{-284k-261})$ at every choice. Over **all** choices the other used lengths number at most
$$
 \frac{F}{\tau n^D(n\omega_*)^{k-1}}
     \ll \frac{n}{\tau L^{k/2}\omega_*^{k-1}} .
$$
Cauchy–Schwarz on the averaged length counts now gives
$$
 Q_w\gg \rho^2 \tau n^3 L^{k/2}\omega_*^{k+1}
     \gg T^{-5000k}\rho^{58/9}n^3 L\omega_*^3
$$
for $k\ge2$. For $k=1$ use $\omega_*\sqrt L\ll T^{1160}$ from (8) at $T'$ to allow an extra $T^{-1160}$. Even with that extra loss,
$$
 0.02\cdot58/9+(5000k+1160)/(10^8(k+1)) < 0.60\cdot 3/13 .
$$
Thus (9) forces $\eta>S^{-0.60}$. This supplies the required input for the box regime of §§11–17, 29 and 30.

For §30.3 return to the original test. Take first segments from classes of size $\le n T^{-1000k}$ after §27.1. As $q\le \sigma T^{-1000k}$, (6) gives
$$
 \sigma^{2-\beta}\ll T^{116(k-\beta)-1000k\beta-50k}.
$$
The power is less than $-200k$. The omitted endpoints in the degree pruning still cost exponentially little. This recovers the required $O((\log T)^{-14})$ relative loss. The surviving lengths number $O(n\omega T^{1000k})$, within the list allowance of [the scale check](scale.md). Thus the common-neighbor step and the relabeling in §§30–31 proceed with the cited inputs.

## 5. Exceptional comparisons and the box improvement

Use the arithmetic inputs of [the box construction, §§1–3,5](../hinge-transfer/improve.md) in its §32.4 application. Write $R=T_{\rm new}^{1/10000}$ after relabeling, $\omega$ now for the **final** passing product with $\omega\sqrt L\ge R^{0.4}$, $Z$ for the retained nonzero segments, and $\mathcal E$ for (22.12). There are at most $R^{0.04}$ colors per length. We show
$$
       m=|Z\setminus\mathcal E|=\lambda\omega n^2,\qquad
                        \lambda\ll R^{-0.05}.                         \tag{10}
$$

**Upper bound.** Orient bridges from one side of the bipartition of $\mathcal T$ to the other. Require each of them to use a segment of $Z\setminus\mathcal E$, allowing further restrictions. For drawing families with the marginal bounds of §2, we claim the collision count is at most
$$
                  C_J n^{v+1-k}(n\omega)^k R^{0.21 k}.               \tag{11}
$$
For the main matrix this is (4) and §1. Split off the other terms by expanding into main and error matrices. By the cited construction, each normalized error matrix $E$ has $\langle{\bf1},E{\bf1}\rangle\ll_A R^{-A}$ for **every** fixed $A$. By (2) the full operator at $p=39/10$, its transpose and all their submatrices cost $R^{O(1)}$. On a branch with an error, the arriving function $f$ has $\|f\|_p\le R^{O(1)}$. Then
$$
 \|Ef\|_1\le\|E^t{\bf1}\|_{p'}\|f\|_p\ll_A R^{-A}
$$
by interpolation between the first moment and the $L^p$ bound on $E^t{\bf1}$. The same holds in reversed order. Interpolating again with the $L^p$ bound on $Ef$ gives the same saving in $L^a$ for $a=p/(p-2)$. Propagate along that branch in $L^a$ at polynomial cost and use $L^p$ on the other two branches. This proves (11) for fixed $k$, including errors arbitrarily far from a leaf. Fixed-power error control without a sufficiently large exponent would not justify these steps.

**A rectangle with controlled degrees.** Suppose $\lambda\ge R^{-0.05}$. Put $\theta=1/101$ and choose nonempty $X,Y\subset Q$ maximizing the number $m_0$ of these $m$ segments in $X\times Y$ divided by $(|X||Y|)^\theta$. For $z=|X||Y|/n^2$ we have $m_0\ge m z^\theta$. Both side sizes are at least $ne^{-R^{0.32}}$ for large $R$. Indeed the all-sizes bound (22.2) gives $\lambda z^\theta\ll R^{O(1)}z^{19/20}$, so $z$ is at least an inverse power of $R$. Now the large-products bound in (22.2) gives $m_0\ll\omega n^2 z$, hence
$$
 z\gg\lambda^{1/(1-\theta)},\qquad
 m_0\gg\omega n^2\lambda^{1.01}.
$$
In particular both sides have size $\ge N/L_N^{0.1}$ since $R\le L^{0.01}$. A fraction $u$ of a side carries at most $u^\theta m_0$ edges by maximality. As in [the two-terminal selection](../separated-bridges/connector.md), remove vertices of degree greater than $C m_0/s$ on their side of size $s$ for sufficiently large fixed $C$. This costs at most $2 C^{-\theta}m_0$. Repeatedly delete vertices below degree $m_0/(8s)$, costing at most $m_0/4$ more. The remaining $m'\ge m_0/2$ edges have endpoint probabilities at most $2C/s$ and positive degrees at least $m_0/(8s)$ on the original sides. Use separate copies even when $X,Y$ intersect.

**Many injective drawings.** Keep just the $k$ bridges and their actual endpoint vertices in $J$. This is a forest, say with $c$ nonempty trees and $k+c$ vertices. Distinct attachments of the same component lie in different trees of this forest, since a path of bridges between them would close a cycle using a path inside the component. Every attachment of one component uses the same side $X$ or $Y$ by our orientation.

In each tree independently, put a uniform surviving segment on a first edge and extend along it by choosing uniform incident edges at the assigned parent vertices, using the appropriate direction. Every bridge has the uniform segment law by induction. Every attachment on a side of size $s$ thus has atoms at most $2C/s$. Give all other vertices independent uniform positions in $P$. By the first drawing property of §2 for each component and its side, its probability of falling outside the retained family is at most $(2C)^t\epsilon$, using independence of the $t$ distinct attachment positions there. Choose the loss $\epsilon$ sufficiently small at the outset. Repeated positions in different trees or involving free positions cost $o(1)$ by the atom bounds. Within a tree the first edge has no loop and later steps have maximum conditional probability $8n/m_0=o(1)$ at any particular earlier position. Thus a fixed positive probability gives globally injective drawings in all retained families.

Every individual assignment has probability at most
$$
 (m')^{-c}(8n/m_0)^{k-c}N^{-(v-k-c)}\ll n^{-v}(n^2/m_0)^k.
$$
Consequently the number of valid drawings is $\gg n^v(\omega\lambda^{1.01})^k$. Apply Cauchy–Schwarz, (11) and the color bound to obtain
$$
 F\gg n^{v-1}(\omega\lambda^{2.02}R^{-0.21-0.04})^k
   \gg n^{v-1}L^{-k/2}(\lambda^{2.02}R^{0.15})^k .
$$
At $\lambda\ge R^{-0.05}$ this contradicts the assumed upper bound for large $R$, since $0.15-2.02\cdot0.05=0.049>0$. This proves (10).

## 6. Endpoint and what remains

The required saving in §32.4 is $R^{-0.04}$, so (10) suffices. Use the same lifted estimates, product bounds and final volume argument as [the box construction](../hinge-transfer/improve.md), with its stated stronger retention hypotheses. They put all but $O(nR^{-0.03})$ points in a box of parameter $R^{20}$. Thus a step from $T$ to $\sqrt T$ costs $O(n/(\log T)^4)$ points including the earlier deletions, with the degree bound as in [the iteration, §§5–6](../hinge-transfer/iteration.md). Begin at $P_0$ and increase the initial parameter by a fixed constant for the volume if needed. Fix a sufficiently large stopping threshold. If the starting parameter is already below it, enlarge to that constant and apply (8) directly. Otherwise stop at the first parameter below it. Summing the relative losses backwards gives a geometric series with ratio $1/16$, so all working sets including internal relabelings have size at least $N/3$. This justifies the uniform constants used above. The terminal parameter is still above the threshold needed for (8), which proves (1) on the sequence. Failure of (1) would give such a sequence with the normalized count tending to zero. The bounded doubling conclusion follows by the denominator clearing and packing argument of the iteration.

The operator estimate (2) and forest construction have separate roles. The forest provides enough drawings for any contracted tree. The comparison estimate here only integrates up to three incoming branches with spare integrability for a rare first length. Neither the arbitrary four-leaf case nor entrance into the initial box from a general point set follows. Even a sharp count of graph records pooled over placements does not imply the strong pinned conjecture.
