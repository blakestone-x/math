# Strong pinned distances on a progression times arbitrary levels

27 December 2026 · Proposed proof for review

## Statement

Fix $r\ge1$, $\alpha>0$ and $\delta>0$. Write
$$
 B=\prod_{\nu=1}^r[-N_\nu,N_\nu]\cap\mathbb Z^r,\qquad
 h(a)=\sum_\nu a_\nu g_\nu,\qquad M=|B|,
$$
where the $g_\nu$ are real, and assume $h$ is injective on $B$. Take independent plane vectors $v,w$, any set $Y$ of distinct real numbers and any
$$
 P\subset\{h(a)v+yw:a\in B,\ y\in Y\},\quad
 n=|P|\ge\delta M|Y|,\quad \min N_\nu\ge n^\alpha.
$$
All parameters other than $r,\alpha,\delta$ can vary. For the number $D_x(P)$ of different positive distances from $x$ to $P$, we obtain
$$
                \sum_{x\in P}D_x(P)\gg_{r,\alpha,\delta}
                       n^2/\sqrt{\log(2n)}.                      \tag{1}
$$
In particular, for each fixed $\epsilon>0$ at least $(1-\epsilon)n$ pins see $\gg_{r,\alpha,\delta,\epsilon} n/\sqrt{\log(2n)}$ distances. Apply (1) to any proposed set of $\epsilon n$ bad pins. The assertion is hereditary at every fixed positive density. The usual recursion therefore gives $\gg_G n^{v_G-1}/(\log(2n))^{k_G/2}$ records for each fixed tree with $v_G$ vertices and $k_G$ edges, with the implicit constant also depending on the hypotheses above. For general fixed connected simple graphs the same conclusion with $k_G$ the number of bridges uses the additional bridgeless drawing input in [the assembly argument, §4](../pinned-604-additive-sets/extensions.md).

For example the horizontal labels may be $a_1+\sqrt2 a_2+\pi a_3$ in a large integer box. The other factor can be an arbitrary sparse set with no arithmetic regularity. One may remove a different constant fraction on each row. This need not give bounded additive doubling in the plane. The square grid is included for $r=1$ with suitable $\alpha$. The proof below uses polynomial thickness in each coordinate. [The sequel](short-sides.md) allows logarithmic thickness and repeated labels.

### Strategy and inputs

An equality from one pin to two rows determines a quadratic correspondence between level differences. A branching argument reduces the levels to bounded algebraic degree, individually. A second reduction obtains a common field or a linear distance bound. Within that field the problem is to select, **before looking at the radius**, just one quadratic extension per row difference and prime range on which to run the sieve. A forward comparison followed by a possible further rotation constrains the product of the two sines. This is the reason that different candidate extensions do not multiply the sieve loss.

Use the following earlier notes, with links to the parts whose arguments we extend.

* [Oblique rows](../branching-and-pins/oblique.md), [simultaneous specialization](../branching-and-pins/oblique-specialize.md) and [perpendicular rows](../separated-bridges/rows-real.md).
* [Algebraic sampling, prime sums and heights](../pinned-604-additive-sets/specialization.md), [one-band sieve, including the small-set bound](../pinned-604-additive-sets/sieve.md) and [bounded doubling, §§1–5](../pinned-604-additive-sets/bounded-doubling.md). The reciprocal prime calculation uses the method of [Price v1, §23](https://hexagonmath.org/2612.03581v1). We do not use the claimed unrestricted ordinary-distance theorem.

We prove (1) for large $n$ by contradiction on a sequence where the normalized left side tends to zero. Implied constants can depend on fixed data and later on a chosen subsequence. Passing to a constant fraction of the points suffices throughout. Partition the coefficient intervals into a bounded number of smaller intervals and retain a product of density at least $\delta$. Recenter at integer coordinates, enlarging intervals by at most two places to make them symmetric. Using for instance one hundred parts per coordinate ensures injectivity on $8B$ for the new box, since its differences fit in the old difference box. All sizes remain comparable, and we can decrease $\alpha$ by a fixed factor. Discard rows of less than half the resulting density. Keep the notation $B,M,n$ with $n$ the original size. Each row now has $\asymp M$ points, and there are $R\asymp n/M$ rows. If $R$ stays bounded on a subsequence, one row and circle-line intersection give a linear pin bound. Thus assume $R\to\infty$. By similarity and rescaling the levels put the points in the form
$$
                    h(a)+(c+i)b_j,\qquad c,b_j\in\mathbb R.
$$
Write $A=1+c^2$. In displacement formulas $a$ will also denote a **scalar** in $h(2B)$, with its unique vector understood. Write $\Lambda=\sum\mathbb Zg_\nu$.

## 1. Bounded individual degree

**Conic count.** For any fixed real coefficients $L>0$, $x,y,D$ with $D\ne0$, even varying with the configuration, there are $n^{o(1)}$ pairs $a,b\in h(2B)$ with
$$
                        (a+x)^2-L(b+y)^2=D.
$$
To see this, sample $g_\nu,x,y,L,D$ by the bounded-variable sign lemma in the algebraic note. Include these equations for all label pairs, nonvanishing of $D$, positivity of $L$ and injectivity on $2B$. Adjoin $\sqrt L$. The two factors $a+x\pm\sqrt L(b+y)$ have a common integer denominator of polynomial size and polynomial absolute bounds at all embeddings, in a field of bounded degree. After clearing, their product is a fixed nonzero integer of the field of absolute norm $n^{O(1)}$. There are $n^{o(1)}$ choices of divisor ideal by rational integer divisor counting and bounded degree. For a fixed ideal the possible generators differ by units with logarithms of all conjugate moduli in a box of side $O(\log n)$, by the norm bound. Each unit-size cube contains boundedly many such units, since quotients within it are algebraic integers of bounded degree and bounded conjugates, with finitely many possible monic polynomials. Either factor determines the other, hence both labels. This proves uniformity even for transcendental parameters.

Write $\beta=b_k-b_j$, $\gamma=b_l-b_j$ for two displacements from the same row. A collision means
$$
 a^2+2ca\beta+A\beta^2=b^2+2cb\gamma+A\gamma^2.                    \tag{2}
$$
For fixed $j,k,l$ with $\beta^2\ne\gamma^2$ the conic count applies. Ignore same-row arms and zero horizontal labels at total cost $o(n^2)$. As in the oblique note, use the bipartite graph $(j,k)\leftrightarrow(k,l)$ for distinct indices and labels with $a^2\ne b^2$, $\beta^2\ne\gamma^2$. With $s=b_k-b_l$ the edge equation is
$$
 \beta=\frac{As^2-2cbs+b^2-a^2}{2(As+c(a-b))}.
$$
There is no solution at the pole.

We spell out how the graph lemma of [oblique rows, §1](../branching-and-pins/oblique.md) applies including $c=0$. For any fixed $\rho>0$, outside left vertices satisfying a bounded-degree polynomial equation in $\beta$ with coefficients integer polynomials of bounded degree and size $n^{O(1)}$ in $(g_1,\ldots,g_r,c)$, **nonzero as a polynomial in the last unknown $\beta$ after parameter evaluation**, every nonempty subgraph has a vertex of degree below $n^\rho$.

Indeed retain the formal tower over $\mathbb C(X)$ of that proof. At a backward step the discriminant up to a nonzero square is $(AT+ca)^2+a^2-b^2$. There are two distinct roots and at least one nonzero root. For any prescribed real nonzero root $z$ the conic $b^2-A(a+cz)^2=Az^2$ gives $n^{o(1)}$ pairs. A nonreal root fixes $a$ by imaginary parts when $c\ne0$, and for $c=0$ one has $b^2-a^2=z^2$, either impossible or covered by the same count. At a forward step the forbidden labels for two distinct conjugate values $S_1,S_2$ satisfy
$$
               a^2-b^2+(AS_1+c(a-b))(AS_2+c(a-b))=0 .
$$
For $c\ne0$ at most one pair works by the sum and product argument there. For $c=0$ use the conic bound if $S_1S_2$ is constant real and otherwise there is no such label. Each fixed label pair has at most two incident choices at the left and at most one at the right. These bounds allow $n^{\rho-o(1)}$ distinct quadratic extensions per round at the backward choice, and a deterministic degree-preserving forward choice. The simple-place test, raw resultants and bounded intermediate-field-chain count of that proof apply unchanged. More explicitly, after a fixed $q>4/\rho$ rounds the endpoint generates degree $2^q$, with raw equations having coefficients of the asserted kind since $a,b$ are linear forms with polynomially bounded integer coefficients. Two paths reaching the same numerical endpoint force an endpoint resultant to vanish at the initial $\beta$. Unless this gives the required equation, the two irreducible endpoint polynomials over $\mathbb C(X)$ coincide up to scale. For each of the boundedly many embedded field chains one can recover at most two choices per round by the distinct-extension test and the deterministic forward rule. This contradicts $n^{q\rho-o(1)}$ paths and at most $n^2$ endpoints.

Use $\rho=\alpha/4$. Peeling those low-degree vertices costs at most $O(R^2 M n^\rho)=o(n^2)$ arms as one edge specifies the horizontal label for each pin. For the surviving arms from the left vertices without an equation, the multiplicity at a given pin and radius is bounded. Relative to any one of them the alternatives have equal absolute vertical displacement or horizontal label $\pm a$, giving at most four possibilities each. Thus either (1) already follows with a linear average or there is an anchor row with $\gg R$ neighbors satisfying the polynomial test. Keep those neighbors and subtract the anchor level.

Sample all common parameters $g_\nu,c$ and these individual levels preserving every equality and comparison of distances, injectivity on $8B$, level order and sign of $c$. The simultaneous specialization proof applies with a base of $r+1$ parameters. For clarity, project each family of at most four row variables to that base, including the individual level equations. Use the union of the projection families to choose a sample in a common cylindrical cell of the base. Lifting by the original rank among distinct real roots of each individual equation works simultaneously by the coefficient and gcd tests there. The union construction refines the local base cells since projection keeps all their polynomials at each stage. Only boundedly many eliminations occur along each path. Each level thus has bounded degree and polynomial height, without requiring that the field of all levels have bounded degree. Multiply horizontal generators and levels by a common polynomially bounded positive integer to make the $g_\nu$ integral. Continue to denote the sampled, rescaled parameters by the same letters.


## 2. A common field or a linear bound

Let $E=\mathbb Q(g_1,\ldots,g_r,c)\subset\mathbb R$. Call a row difference ordinary here if $\beta\in E$ for $c\ne0$, or $\beta^2\in E$ for $c=0$. We first show that a positive fraction of nonordinary row pairs along any subsequence gives a linear average.

Use only those pairs. Put $z=a+(c+i)\beta$, $r_0=z\bar z$. Within a given pin and radius we can arrange for all arms to lie in the same conjugation-stable field of bounded degree. For $c\ne0$, except for boundedly many horizontal labels per row pair, $E(i,r_0)=E(i,\beta)$, since two distinct conjugates of $\beta$ over $E(i)$ give equal values in (2) at at most one $a$.

For $c=0$ keep a positive fraction with a common $d=[E(\beta^2):E]$. For a collision with $D=b^2-a^2=\beta^2-\gamma^2\ne0$ put $s=(b_k-b_l)^2$. Then
$$
              \beta^2=(s+D)^2/(4s),\qquad D\in E.
$$
If $s\notin E(\beta^2)$ its degree over $E$ is $2d$. At fixed $(k,l)$ only boundedly many $D$ work since two distinct conjugates of $s$ must have the same image, forcing their product to equal $D^2$. Each $D$ determines the pin row since it is affine nonconstant in $b_j$, with $n^{o(1)}$ label pairs by the conic count. Remove the involved arms at cost $O(R^2 M n^{o(1)})=o(n^2)$. Now $\beta\gamma\in E(\beta^2)=E(\gamma^2)$ by expanding $s$, also true when $D=0$. Hence $E(i\beta)=E(i\gamma)$ as required.

We record estimates used here and later. In each common field $K$ let $w$ denote an integral prime ideal valuation, $Nw$ its ideal norm, $w(0)=+\infty$. Put
$$
 \lambda=w(z)-b_w,\quad \mu=w(\bar z)-b_w,\qquad
 b_w=\min_\nu w(g_\nu)=b_{\bar w}.
$$
The sum $\lambda+\mu$ is fixed within the class. For $c\ne0$ the negative parts $\min(0,\lambda),\min(0,\mu)$ are
$$
        \min(0,w(c\pm i)+w(\beta)-b_w).                           \tag{3}
$$
For $c=0$ the same rule uses $w(i\beta)$ on both sides. These pairs of negative parts are coordinatewise comparable across arms. Consequently
$$
 |\lambda-\lambda'|\le\lambda^++\mu^++(\lambda')^++(\mu')^+,
 \qquad x^+=\max(0,x).                                            \tag{4}
$$
Indeed the two differences before taking negative parts are opposite, and whichever would contradict the ordering of the negative parts is bounded by the corresponding positive part.

For any fixed small $\theta>0$, group the arms in a pin-radius class by all orders over $p>n^\theta$. There are boundedly many groups. The nonzero sums are supported over boundedly many such primes by the polynomial norm bounds for $r_0$ and the ideal generated by the $g_\nu$. If the sum is zero but the allocation nonzero then the two negative parts differ, supported for $c\ne0$ on the divisor of $(c+i)/(c-i)$ by (3), and impossible for $c=0$. All orders at these primes are bounded by the polynomial heights.

At any fixed pin and target row, a test $\lambda\ge j>0$ at a prime over $p$ restricts a minimizing coordinate to at most one residue modulo $p^{\lceil j/e\rceil}$, $e=w(p)$, by subtraction with the other coordinates fixed. This holds in the field assigned to the row pair above. Thus for $X=n^\theta$ and any small fixed $\eta>0$ one can retain a positive fraction with
$$
                 \sum_{w\mid p,\ p\le X}\lambda^+\log Nw
                         \le \eta\log n
$$
by taking $\theta$ sufficiently small. In detail, discard any arm reaching order $e\lceil2\log X/\log p\rceil$ at one prime, costing $O(M/X)$ per pin and target row since $X^3<\min N_\nu$. The lower orders have total weight $O(M\sum_{p\le X}\log p/(p-1))=O(M\log X)$ and we use Markov. Conjugation gives the identical sum for $\mu^+$.

Subdivide each group by intervals of width $\eta\log n$ in log modulus at each embedding, a bounded refinement by polynomial height. For any two members, $u=z'/z$ has height at most $n^{5\eta}$ by (4), the archimedean bounds and the denominator formula in the algebraic note. There are only $n^{O(\eta)}$ possible ratios over **all** fields, by the bounded-degree polynomial count. Write $u=x_u+i y_u$ with $x_u,y_u$ real, and put $s_u=x_u-c y_u$. The two label identities are
$$
              b=s_u a-A y_u\beta,\qquad
              \gamma=y_u a+s_{\bar u}\beta.                         \tag{5}
$$
For fixed $\beta,u$ the first equation with $a,b\in E$ permits at most one $a$ unless $s_u,A y_u\beta\in E$. Delete the single possibilities over the list at cost $o(M)$ per pin and target row by choosing $\eta$ small. Applying this to both arms gives $s_u,s_{\bar u},A y_u\beta\in E$. In particular $x_u,y_u^2\in E$ and for $c\ne0$ also $y_u\in E$. Any $y_u\ne0$ would make $\beta$ ordinary. Thus each group contains at most two targets, giving the claimed linear average.

Consequently almost all ordered pairs are ordinary along our hypothetical counterexample sequence. For $c\ne0$ take the neighbors of one typical row as levels and translate that row to zero. They lie in $E$. For $c=0$ choose two distinct anchor rows with ordinary difference $\beta_0$ and $\gg R$ common ordinary neighbors, possible since the edge density tends to one. Translate the first anchor to zero. For each common neighbor at level $b$, both $b^2,(b-\beta_0)^2$ belong to $E$, so $b/\beta_0\in E$. In either case all selected points, their conjugates, $i,c$ and the levels lie in one conjugation-stable field $K$ of bounded degree, by adjoining $i$ and if needed $\beta_0$. Write $d=[K:\mathbb Q]$. All individual polynomial height bounds persist. Only this common-field setting is used below.

## 3. Selecting the field before the sieve

A real $s\in K$ will be admitted at size $t\ge2$ if its absolute multiplicative height satisfies $H(s)\le t$ and there is an integer $1\le m\le t$ with $ms\Lambda\subseteq\Lambda$. Let $F(t)$ be the real field generated by all admitted elements. It lies in $K$ and has a full order acting on $\Lambda$ of absolute discriminant $\le t^{O_d(1)}$. Indeed choose at most $d$ generators, multiply each by its corresponding $m$ and use the integral characteristic polynomial on the nonzero free abelian group $\Lambda$. Products of length at most $d$ span the field and have conjugates bounded by $t^{O_d(1)}$, so the trace discriminant of a basis of products proves this claim.

Mark $2,n$, every jump of $F(t)$ between them and the absolute discriminants in $[2,n]$ of **all subfields of $K$**. The jumps are attained by finiteness at bounded height and their number is bounded. So too is the number of subfields, by taking a normal closure. As in the bounded-doubling argument, pass to a subsequence and group consecutive marks whose log ratios stay bounded, taking subsequences so each other adjacent log ratio tends to infinity. Write $[U_j,T_j]$ for the extremes in each group $j=0,\ldots,q$. Thus $T_0=O(1)$, $T_q=n$, $\log T_j=O(\log U_j)$ and $\log T_{j-1}=o(\log U_j)$ for $j\ge1$. Put $F_j=F(T_{j-1})$ for $1\le j\le q$. Every scalar admitted below $U_j$ belongs to $F_j$.

Fix sufficiently small constants $\tau>0$ and then $\xi>0$. The following construction is for a band $j$, writing $U=U_j$, $F=F_j$, $D=h(2B)$ and $W=U^\tau$. A real scalar $s$ is useful here if
$$
       \#\{a\in D:sa\in D\}\ge M/W.
$$
For $s\in K$ useful, some $m\le W^{O_r(1)}$ has $ms\Lambda\subseteq\Lambda$, and $H(s)\le W^{O_{r,d}(1)}$. Indeed along each coordinate a fiber contains $\gg N_\nu/W$ values, so two differ by $1\le m_\nu\ll W$ and $m_\nu s g_\nu\in\Lambda$. Take the product. At an embedding $\sigma$ select the coordinate maximizing $N_\nu|\sigma g_\nu|$. A fiber with that many values has endpoints separated by $\gg N_\nu/W$. Subtraction bounds $|\sigma s|\ll W$. Integrality of $ms$ then gives the height bound. All these bounds are below $U$ for our choice of $\tau$, since $U\le n$ and $\min N_\nu\ge n^\alpha$. Thus useful scalars in $K$ lie in $F$.

Consider the list of nonreal $u\in K$ with $u\bar u=1$, $H(u)\le U^\xi$ and both $s_u,s_{\bar u}$ useful. For each row difference $\beta$ call $u$ a candidate if
$$
                         A y_u\beta\in s_u D-D .
$$
This definition does not use the actual displacement label. If the candidate set is nonempty select **one** $v$ from it and assign
$$
                           L_j(\beta)=F(i y_v).
$$
This is quadratic over $F$ since $x_v,c y_v\in F$, $y_v^2=1-x_v^2\in F$ and $i y_v$ is nonreal. Its absolute discriminant is $\le T_{j-1}$. Indeed the order for $F$ above has a spanning set of integral elements of conjugate size $T_{j-1}^{O_d(1)}$. Adjoin $i y_v=(v-\bar v)/2$ after multiplication by an integer $\le U^{O_d(\xi)}$ clearing denominators. Taking products as before bounds the discriminant by $T_{j-1}^{O_d(1)} U^{O_d(\xi)}<U$. The marks give the assertion, also for discriminant one. If the set is empty assign no field.

Here is the compatibility claim. Outside small exceptional sets of horizontal labels at each $\beta$, a comparison (5) between retained arms with nonreal $u$ of height $\le U^\xi$ satisfies
$$
                 L_j(\beta)=F(i y_u)=L_j(\gamma).                   \tag{6}
$$
All exceptions can be covered by a union of $O_d(U^{O_d(\xi)})$ subsets of $4B$, each of size $O_r(M/W)$ and of uniformly bounded additive doubling in coefficient space.

First delete all solutions of the first equation of (5) with nonreal $u$ in the height range for which $s_u$ is not useful. Cover affine solution pairs in $2B\times 2B$ by boundedly many boxes with differences in $2B\times2B$. Subtracting a representative in each occupied box covers their first components by translates of the first projection of the homogeneous solutions there. This projection has size below $M/W$ and bounded doubling. Indeed differences of homogeneous solutions lie in $4B\times4B$ and are still homogeneous. Cover and subtract once more to bound their number by a constant times the number of original homogeneous solutions, which equals the projection size by injectivity. The translates lie in $4B$ and may be used as supersets for the sieve. The same deletion at the other arm tests $s_{\bar u}$. A surviving comparison now gives a candidate at either end, using the inverse at the second.

Next let $v$ be any candidate at the **second** row difference $\gamma$. By (5),
$$
             A y_v(y_u a+s_{\bar u}\beta)\in s_v D-D
                                      \subset m_v^{-1}\Lambda ,
          \qquad m_v s_v\Lambda\subseteq\Lambda,\quad m_v\le W^{O_r(1)}.
                                                                    \tag{7}
$$
For each $u,v$ on the list the last membership test depends only on the first row difference $\beta$ and $a$. Its preimage in $2B$ is a coset of a subgroup intersected with the box, or empty. Count solutions of the homogeneous condition $m_v A y_v y_u a\in\Lambda$ on $2B$. If there are fewer than $M/W$ solutions, the homogeneous set has bounded doubling by covering its difference box and subtracting representatives. Delete the affine solutions using a bounded union of translates of this homogeneous solution set as above. Otherwise the coordinate fiber argument gives
$$
              m\, A y_v y_u\Lambda\subseteq\Lambda,\qquad m\le W^{O_r(1)}
$$
by incorporating $m_v$. Moreover $A y_v y_u=y_v y_u+(c y_v)(c y_u)$ has height $\le W^{O_{r,d}(1)} U^{O_d(\xi)}$ by usefulness and the rotation height bounds. Choose $\tau$ small in terms of $r,d,\alpha$ and $\xi$ small in terms of these and $\tau$, so both parameters for admission are below $U$. Then $A y_v y_u\in F$, hence $y_v y_u\in F$ by subtraction. As $y_u^2\in F^\times$ this proves $F(i y_v)=F(i y_u)$. Use the reverse comparison for the candidate at $\beta$. This proves (6). The count of exceptions follows from the polynomial bound for the number of rotations of bounded degree and given height cutoff. No count of possible second rows is needed.

## 4. Tests and retention

Before sieving an ordered row pair with $\beta=b_k-b_{j'}\ne0$, restrict both endpoint sets to subsets of cardinality $\gg M$ so that at each embedding $\sigma$ of $K$,
$$
 |\sigma z|\asymp \max\{B_\sigma,|\sigma((c+i)\beta)|\},\qquad
 B_\sigma=\max_\nu N_\nu|\sigma g_\nu|.                            \tag{8}
$$
Partition the first row by the values of its horizontal labels at each embedding divided by $B_\sigma$, in squares of sufficiently small fixed side $\epsilon_0$, and keep a largest cell. From the second row remove labels for which the translated scaled coordinate, including the shift $\sigma((c+i)\beta)/B_\sigma$, is within $4\epsilon_0$ of the corresponding cell center at any embedding. Fixing all but the maximizing coordinate bounds each loss by $O_r((\epsilon_0+1/\min N_\nu)M)$. For shifts larger than $4rB_\sigma$ use the triangle inequality as well. Conjugating gives the same estimate for $\bar z$, with $B_\sigma$ unchanged because the $g_\nu$ are real. For two arms at a common radius, the archimedean absolute values of their ratio are bounded above and below uniformly. Indeed at each embedding the two maxima for $z,\bar z$ are both nondecreasing functions of $|\sigma\beta|$, and their product is comparable to the same $|\sigma r_0|$.

Take $X_j=U_j^\theta$ for $1\le j\le q$, $X_0=H_0$ a sufficiently large constant. Use rational primes $X_{j-1}<p\le X_j$ in band $j$. All coordinates are long in every band, so the tests together use just the **one-band** box estimate with cutoff $X_q$ and minimum side $\ge n^\alpha$. Choose $\theta$ sufficiently small, independently of $n$. For the current row difference use no tests where no field was assigned. Otherwise write $L=L_j(\beta)$ and $F=F_j$.

For each distinct $L$ in a given band choose a single pure imaginary generator $i\ell$ with real $\ell\ne0$, so $\ell^2,c\ell\in F$, by using a selected rotation giving that field. Put $V=(c+i)/\ell\in L$. Choose an $F$-linear functional $\phi:K\cap\mathbb R\to F$ nonzero on every horizontal generator and on every $\ell\beta$ assigned to this field. Finitely many proper hyperplanes can be avoided. Extend it $L$-linearly to $K$ by using the real and $i\ell$ components. This is possible since $K=(K\cap\mathbb R)\oplus i\ell(K\cap\mathbb R)$ and $(i\ell)^2\in F$. Use projected displacements
$$
                         Z=\phi(a)+V\phi(\ell\beta)\ne0.
$$
The map respects conjugation. In any comparison with ratio in $L$ the projected ratio is identical. Use the same functional, generator and local choices for all rows assigned this field in this band.

For each pair of distinct prime ideals of $L$ above $p$ exchanged by conjugation, normalize the two orders of $Z$ by subtracting the minimum order of the $\phi(g_\nu)$ on that side. The minima on the two sides agree. A side is active if the order of the shifted part $V\phi(\ell\beta)$ is at least the minimum there. When both sides are active exclude positive normalized order on a predetermined side, when exactly one is active do so on that side, and when neither is active impose nothing. The normalized negative parts obey (3) with $V,\bar V$ and the real scalar $\phi(\ell\beta)$. Therefore if two projected values have equal norm $Z\bar Z$ and pass, their orders agree on both sides. For nonnegative normalized sum both must be active and the predetermined side has order zero after normalization. For negative sum both orders after normalization are nonpositive, so comparability and equal sum force equality. Fixed prime ideals require no test.

Each exclusion is an affine condition on horizontal coefficient differences modulo $p$ with density at most $1/p$, by a minimizing coefficient. Off the discriminant of the order acting on $\Lambda$ in $F$, it costs at most $p^{-f}$ for residue degree $f$ of the tested prime ideal in $L$. Indeed conjugate pairs lie over a split prime of $F$, with identical residue field to that in $F$. After local normalization the reductions of the horizontal coefficients span a nonzero space over $\mathbb F_p$ stable under the order by its lattice action and $F$-linearity. The order surjects onto the residue field here, giving the whole space. This use of the real subfield avoids any assumption that the nonreal rotation itself acts on the horizontal labels.

Let $g_p$ be the actual density of the union of exclusions for this row pair, $\Omega_\beta=\prod(1-g_p)$. Then $g_p\le d/p$ and
$$
                         \Omega_\beta\gg 1/\sqrt{\log(2n)} .          \tag{9}
$$
In fact the primes dividing the order discriminant in each band contribute $O(1)$ to the reciprocal sum, since its log is $O(\log T_{j-1})$ and $\log X_{j-1}\gg\log T_{j-1}$ (with bounded first group). Residue degrees above one cost a convergent sum. By the uniform prime estimate in the algebraic note, one ideal per degree-one conjugate pair costs at most $\frac12\log(\log X_j/\log X_{j-1})+O(1)$ since $|\operatorname{disc}L|\le T_{j-1}$. Sum over the boundedly many bands and use $\sum g_p^2=O(1)$. The lower constant in (9) may depend on $\theta$ and the subsequence.

The sieve retains at least $c_0\Omega_\beta M^2$ ordered pairs from these two endpoint sets. The following further restrictions cost in sum at most half this, taking constants as indicated.

1. Delete all exceptions of §3. The small-set estimate (4) in the sieve note bounds the number of passing vectors in any one exceptional set or its indicated superset by $O(\Omega_\beta M U_j^{-\tau/2})$. Each supports at most $M$ pairs. Taking $\xi$ small enough for $O_d(\xi)<\tau/4$ in the exception count gives total cost $o(\Omega_\beta M^2)$. This relative bound is needed since some $U_j$ may grow slowly.
2. In the original field $K$ require for each $j$ that
$$
                 \sum_{p\le X_j}\sum_{w\mid p}\lambda^+\log Nw
                              \le C_0\log X_j.                     \tag{10}
$$
Use the coordinate test in §2 as an auxiliary condition in the sieve, dropping the ordinary test at its rational prime at bounded cost. More precisely, $\lambda\ge k$ has residue density at most $p^{-\lceil k/e\rceil}$ modulo $p^k$ in the coefficient box. It is determined modulo this power after normalization. Thus it costs $O(\Omega_\beta M^2 p^{-\lceil k/e\rceil})$ for $k\le e\lceil2\log X_j/\log p\rceil$, since $p^k\le X_j^{3d}$ fits the auxiliary cutoff by taking $\theta$ small. Discard hits of the top orders and sum the smaller orders as in §2. Markov gives (10) with a sufficiently large $C_0$ independent of further decreases of $\theta$.
3. Over $p\le H_0$ require $\lambda^+$ bounded by a sufficiently large constant. This follows from the same auxiliary estimate at a fixed high power for each of finitely many primes. The bound on the sums or orders for $\mu^+$ in steps 2 and 3 follows by conjugation.

All restrictions are on individual arms. The lower and upper constants of the one-band pair estimates relative to $\Omega_\beta$ remain uniform on decreasing $\theta$.

## 5. Finishing the comparison

At a given pin and radius, group all retained arms by orders in $K$ over $p>X_q$. This is a bounded partition by the argument of §2, since $\log X_q\gg\log n$ for fixed $\theta$ on our subsequence. Take two arms in a part. Descend from $j=q$ to $1$, assuming their orders coincide for $p>X_j$. By (4) and (10) the log norm of the denominator ideal of $u=z'/z$ is at most $4C_0\log X_j$. All archimedean moduli are bounded by (8). Thus $H(u)\le U_j^\xi$ for large $n$ after fixing $4C_0\theta<\xi/2$. When $u=\pm1$ orders agree automatically. Otherwise (6) gives the same assigned field at both arms, containing $u$. The projected orders agree throughout the band by §4, as the projected ratio is $u$ and $u\bar u=1$. Hence the valuations of $u$ vanish throughout the band also upstairs in $K$. This completes the descent.

Only primes below or equal to $H_0$ remain, with the denominator there bounded by (4) and the fixed caps. The ratios have bounded height and degree, so there are boundedly many to one representative. Each determines at most one target from this pin. The multiplicity is therefore bounded. Summing the retained counts from (9) over the $\asymp R^2$ ordered pairs proves (1), a contradiction.

The proof allows unrelated levels but needs many horizontal labels relative to the coefficient box on the retained rows. It gives no density-independent bound when the fraction occupied tends to zero and no unrestricted solution of [Problem 604](https://www.erdosproblems.com/604).

