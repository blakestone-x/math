# Strong pinned distances on thick rows at arbitrary real heights

27 December 2026 · Proposed proof for independent review

## Theorem

Fix constants $C,\alpha>0$. Let $P$ consist of $n$ points on distinct horizontal rows at arbitrary real heights $b_j$. On row $j$ the set of horizontal coordinates $A_j$ consists of $m_j\ge n^\alpha$ integers in an interval of length at most $C m_j$. Suppose the total horizontal span is at most $n^C$. Then

$$
 \sum_{x\in P} D_x(P)\gg_{C,\alpha} n^2/\sqrt{\log(2n)} .
$$

Here $D_x(P)$ counts positive distances. Only sufficiently large $n$ are meant. A common similarity is allowed. No algebraicity, spacing, common denominator or height restriction is imposed on the $b_j$. This removes the integer-height hypothesis from [the sparse row argument](../pinned-604-additive-sets/extensions.md). The proof uses the reciprocal prime sum and the sieve estimates already recorded in [rank two](../pinned-604-additive-sets/rank-two.md) and [the sieve note](../pinned-604-additive-sets/sieve.md), without the conditional hinge transfer or an unrestricted distinct-distance theorem.

If any row contains at least $n/4$ points, every pin sees at least $n/8-1$ radii. Otherwise consider ordered row pairs $(j,k)$ with $j\ne k$ and $m_j\le m_k$. Their total weight $\sum m_jm_k$ is at least $3n^2/8$. The first row supplies the pin. For a pin with first coordinate $x$ and a target on row $k$ write

$$
 a=\text{target first coordinate}-x,\qquad
 \beta=b_k-b_j,\quad t=\beta^2,\quad r=a^2+t.
$$

Throughout $r$ denotes a squared distance. Two equal records from the same pin into target rows $k,l$ yield, with $c$ the second horizontal displacement,

$$
 D=(b_k-b_j)^2-(b_l-b_j)^2=c^2-a^2\in\mathbb Z,\quad |D|\le n^{2C}.       \tag{1}
$$

For fixed $j,k,l$ with $D\ne0$, the factorization $(c-a)(c+a)=D$ gives at most $n^{o(1)}$ possible $a$, uniformly by the elementary divisor bound. Thus all involved arms cost at most $m_j n^{o(1)}$. In all cases with $D=0$, for a fixed $t$ there are at most two target rows and two horizontal displacements for each $r$.

## 1. A graph of quadratic correspondences

We use the following lemma. Let $R\le n$ distinct reals $b_1,\dots,b_R$ be given, and set $f_D(s)=(s+D)^2/(4s)$ for $D\ne0$. Form a bipartite graph, on the left ordered row pairs $(j,k)$ and on the right ordered row pairs $(k,l)$, joining them for each triple of distinct indices giving a nonzero integer $D$ in (1) of magnitude at most $n^{2C}$. Put $s=(b_k-b_l)^2$. Then

$$
                            t=f_D(s).                            \tag{2}
$$

Indeed $s+D=2(b_k-b_j)(b_k-b_l)$. At a left vertex at most two edges have any one label $D$, and at a right vertex at most one does since $D$ is affine nonconstant in $b_j$.

**Lemma.** For any fixed $\delta>0$, there are constants $d_*,A$ depending only on $C,\delta$ such that, after keeping on the left only the pairs whose $t$ is not a root of any nonzero integer polynomial of degree at most $d_*$ and coefficients of magnitude at most $n^A$, every nonempty subgraph has a vertex of degree less than $n^\delta$, for large $n$.

**Proof.** Suppose instead the minimum degree in some such subgraph is at least $n^\delta$. Start at one fixed left vertex and grow paths of $a_*$ rounds, for a fixed integer $a_*>3/\delta$. Each round chooses a backward edge with label $D_i$ from the current left vertex to the right, then one forward edge with label $E_i$ back to a left vertex. Model the starting value by an indeterminate $X$. For a path let $t_0=X$ and use the formal equations

$$
        f_{D_i}(s_i)=t_{i-1},\qquad t_i=f_{E_i}(s_i).
$$

All formal values are nonconstant. The plan is to make

$$
 K_0=\mathbb C(X),\quad
 K_i=K_{i-1}(s_i)=\mathbb C(X,t_i),\qquad [K_i:K_{i-1}]=2             \tag{3}
$$

at every step. We give the details controlling both the exceptional labels and specialization.

Inductively the monic polynomial of $t_{i-1}$ over $\mathbb C(X)$ is an irreducible $F_{i-1}(X,T)$ of bounded bidegree, starting with $T-X$. There are only boundedly many $D$ for which its specialization $F_{i-1}(X,D)$ loses degree in $X$ or has a repeated root in $X$. Indeed its leading coefficient and discriminant in $X$ are nonzero polynomials in $T$ of bounded degree. This uses irreducibility, characteristic zero and nonconstancy of $t_{i-1}$. Here and below all such bounds depend only on $a_*$. Avoid these labels. At any remaining $D\ne0$, the field $\mathbb C(X,t_{i-1})$ has a valuation with $t_{i-1}-D$ of order one. One can take a simple root of $F_{i-1}(X,D)$ and use the corresponding local analytic branch in $T$ by the implicit function theorem. Hence $t_{i-1}(t_{i-1}-D)$ is not a square. The polynomial

$$
              S^2+(2D-4t_{i-1})S+D^2
$$

has discriminant $16t_{i-1}(t_{i-1}-D)$, giving the quadratic extension in (3). Two different allowed labels $D,D'$ give different quadratic extensions over $K_{i-1}$, even up to isomorphism fixing that field. Otherwise $(t_{i-1}-D)/(t_{i-1}-D')$ would be a square, contrary to the same order-one test.

There are $2^i$ different images of $s_i$ over $\mathbb C(X)$, since it determines $t_{i-1}$. For two distinct images $s,s'$ one has $f_E(s)=f_E(s')$ only when $E^2=ss'$. Thus all but boundedly many forward labels $E_i$ ensure $2^i$ different images of $t_i$, proving the rest of (3). At each backward step retain one edge per allowed label, and after each such choice use just one admissible forward edge by a fixed deterministic rule. This gives at least $(n^\delta/3)^{a_*}$ paths for large $n$. The selected edge sequence is determined by the backward labels.

For clarity the polynomials just used have the claimed uniform bounds. From $F_{i-1}(X,T)$ take the resultant in $T$ with $S^2+(2D_i-4T)S+D_i^2$. This gives the monic polynomial of $s_i$, a product over the conjugates of $t_{i-1}$. Now take its resultant in $S$ with $4S T-(S+E_i)^2$ and divide by the leading coefficient in $T$, a nonzero constant because the product of the conjugates of $s_i$ is a power of $D_i^2$. This gives $F_i$, monic and irreducible by (3). Its coefficients are in $\mathbb Q[X]$. These fixed-length operations bound the bidegrees by constants and, after clearing constant denominators, the integer coefficients by $n^{O_{a_*,C}(1)}$. The resultant identities hold at the numerical values of every path, since no actual $s_i$ is zero.

If two paths reach the same numerical endpoint value, the resultant in $T$ of their final polynomials vanishes at the starting numerical $t$. Clearing denominators again gives degree $O_{a_*}(1)$ and coefficient bound $n^{O_{a_*,C}(1)}$. Choose $d_*,A$ to include these bounds. The resultant must vanish identically, so their monic irreducible endpoint polynomials coincide.

For any fixed endpoint polynomial identify all corresponding final fields with one degree $2^{a_*}$ extension of $\mathbb C(X)$ by mapping $t_{a_*}$ to a chosen root. There are only boundedly many chains of intermediate fields, by passing to the normal closure of degree at most $(2^{a_*})!$. For each chain and given $t_{i-1}$ the quadratic extension uniquely specifies the allowed $D_i$, as shown above. There are at most two choices of $s_i$, and the forward label is determined by the path so far. Thus only boundedly many paths can reach one numerical endpoint. There are at most $n^2$ endpoint vertices, contrary to the path count. This proves the lemma.

## 2. Reducing the surviving arms to one field per radius

Take $\delta=\alpha/4$ in the lemma. Call its retained left vertices unbounded, and the others bounded. These words refer only to the polynomial test in §1. Work first with unbounded ordered row pairs satisfying our size ordering, and keep only graph edges to triples with $m_j\le m_l$ as well. Iteratively remove a vertex of degree below $n^\delta$ until the graph is empty. By (1), deleting every arm implicated in an edge costs in total at most

$$
 n^{\delta+o(1)}
 \left(\sum_{j,k} m_j+\sum_{k,l}\min(m_k,m_l)\right)
 \le 2n^{\delta+o(1)}nR
 \le 2n^{2+\delta-\alpha+o(1)} .                                    \tag{4}
$$

Indeed charge an edge to the removed vertex, using $m_j\le\min(m_k,m_l)$ when this is a right vertex. Among the surviving unbounded arms the multiplicity per pin and squared distance is at most four. This gives the theorem with a linear pin bound in aggregate if those pairs originally have weight at least $n^2/8$.

Otherwise restrict to bounded pairs of one common degree $d=[\mathbb Q(t):\mathbb Q]\le d_*$ having weight $\gg n^2$. All the $t$ now have absolute multiplicative height bounded by a fixed power of $n$, by the polynomial test and the elementary bounds on roots and denominators. We also remove the arms participating in collisions **within this family** for which $s\notin\mathbb Q(t)$. For a fixed right vertex with such a collision, $\mathbb Q(t)\subset\mathbb Q(s)$ by (2) and $s$ has degree exactly $2d$ by the quadratic equation. Only $O_d(1)$ possible labels $E$ at that right vertex can have $[\mathbb Q(f_E(s)):\mathbb Q]=d$. Indeed two of the $2d$ different conjugates $s',s''$ must have the same image, so $E^2=s's''$. Thus the cost is at most $O_d(n^{1+o(1)}R)$ by the right-vertex argument of (4). Collisions of zero gap do not require this deletion.

For any remaining pair of arms with the same pin and squared distance, let their vertical displacements be $\beta,\gamma$ and horizontal displacements $a,c$. The two fields $\mathbb Q(\beta^2)$ and $\mathbb Q(\gamma^2)$ coincide by (1). Also $\beta\gamma\in\mathbb Q(\beta^2)$ by $2\beta\gamma=\beta^2+\gamma^2-s$ in the nonzero-gap case and trivially otherwise. Hence $K=\mathbb Q(i\beta)=\mathbb Q(i\gamma)$, of degree $2d$ and stable under conjugation. This common field is needed only inside a single pin-radius class. Write

$$
 z=a+i\beta,\qquad \mathfrak a=\mathcal O_K+i\beta\mathcal O_K,\qquad
 J(z)=(z)\mathfrak a^{-1}.
$$

Then $J(z)$ is integral. Moreover $\mathfrak a$ is common to the class, since its valuation at any prime ideal is $\frac12\min(0,v(\beta^2))$ and the squared vertical displacements differ by rational integers. Consequently $J(z)\overline{J(z)}=(r)\mathfrak a^{-2}$ is also common. The norm of $J(z)$ is at most $n^{C_1}$ for a fixed $C_1$, since a polynomially bounded positive integer clears $i\beta$ into the ring of integers, all conjugates are polynomially bounded, and multiplying $\mathfrak a$ by that integer gives an integral ideal. Likewise every archimedean modulus of $z$ is between $n^{-C_1}$ and $n^{C_1}$ by the norm bound, increasing $C_1$ if needed.

Fix a small positive $\theta$ and $X=n^\theta$. For any fixed pin and squared distance there are only $O_{\theta,C_1}(1)$ possible allocations of the exponents of $J(z)$ at all ideals over $p>X$. Indeed the common product ideal has norm at most $n^{2C_1}$, so the sum of its exponents there is at most $2C_1/\theta$, and an exponent $e$ allows at most $e+1\le2^e$ choices. At primes fixed by conjugation the allocation is always forced. All reductions below may be made on the original pairs of the chosen degree and then intersected with the deletions above, which cost $o(n^2/\sqrt{\log n})$.

## 3. Irrational squared vertical displacements

Suppose $d>1$. We in fact obtain $\gg n^2$ pin-radius pairs in this case. Fix a small $\epsilon>0$ to be chosen in terms of $\alpha,d_*$, and then choose $\theta$ much smaller.

We keep a constant fraction of the arms for which the part of $J(z)$ over $p\le X$ has norm at most $n^\epsilon$. For fixed rows and pin, at a prime ideal $\mathfrak p\mid p$ with ramification index $e$, a positive valuation of $J$ is impossible when $v_{\mathfrak p}(i\beta)<0$. Otherwise valuation at least $h$ restricts $a$ to at most one class modulo $p^{\lceil h/e\rceil}$ by subtracting two solutions. Put $H_p=\lceil 2\log X/\log p\rceil$. At each $\mathfrak p$ discard the arms reaching valuation $e H_p$ or higher. Since $p^{H_p}\le X^3\le n^\alpha$, occupancy in any such class is $O_C(m_k/p^{H_p})$. Summing over at most $2d$ ideals per prime costs $O_{C,d}(m_k/X)$. For the rest sum the bounds over $1\le h\le e H_p$ with weight $\log \mathrm N\mathfrak p$ to see that the total log norm of the small part is

$$
 O_{C,d}\left(m_k\sum_{p\le X}\frac{\log p}{p-1}\right)
     =O_{C,d}(m_k\log X).
$$

Take $\theta/\epsilon$ sufficiently small and apply Markov's inequality.

Within a pin-radius class partition by the large allocations of §2, and by the interval of length $\epsilon\log n$ containing $\log|\sigma z|$ for each embedding $\sigma$ of its field, using fixed half-open intervals. There are boundedly many parts. For two members of a part the multiplier $u=z'/z$ has denominator ideal dividing the small part of $J(z)$ and archimedean moduli at most $n^\epsilon$. In particular its absolute multiplicative height is at most $n^{2\epsilon}$. Among all fields there are at most $O_{d_*}(n^{C_2\epsilon})$ possible such multipliers by the elementary minimal-polynomial count in [the algebraic note](../pinned-604-additive-sets/specialization.md), since their degrees are bounded by $2d_*$.

For a fixed nonreal multiplier $u=u_1+i u_2$ of modulus one and fixed $\beta$, the condition that $u(a+i\beta)$ have integer real part can hold for at most one integer $a$. Otherwise $u_1$ would be rational by subtraction, and then $u_2\beta$ rational. But $u_2^2=1-u_1^2\ne0$ would force $\beta^2$ rational. Delete these exceptional $a$ at cost $o(m_k)$ per pin and target row by choosing $C_2\epsilon<\alpha/2$. All ratios in a part are now $\pm1$, giving at most two targets. This proves the assertion for $d>1$.

## 4. Rational squared vertical displacements

Suppose $d=1$. Here $K=\mathbb Q(i\beta)$ is imaginary quadratic of absolute discriminant $\Delta\le n^{C_3}$ for a fixed $C_3$ by clearing denominators in the quadratic equation. Use the [rank-two split-prime argument](../pinned-604-additive-sets/rank-two.md) with the following adaptation to horizontal rows. Choose one prime ideal over each split rational prime, making the choice as a function of $K,p$ only. For a prescribed exponent $h$ the test that this ideal occurs in $J(z)$ to order at least $h$ either never holds, when $v_{\mathfrak p}(i\beta)<0$, or excludes exactly one residue class of $a$ modulo $p^h$. For the locally integral case reduce $i\beta$ in $\mathcal O_{K,\mathfrak p}/\mathfrak p^h\simeq\mathbb Z/p^h\mathbb Z$. Pad empty exclusions arbitrarily to one class.

We recall the uniform estimates to specify the constants. Take $\theta>0$ small in terms of $C,\alpha$. In a given ordered row pair test a selection of split primes up to $X=n^\theta$, using moduli $p^{h_p}$ with $h_p=1$ except at bounded primes with fixed exponents, and minimum modulus a sufficiently large fixed $H$. Put $\Omega=\prod(1-p^{-h_p})$. There are at least $c_C\Omega m_jm_k$ pairs passing all tests. If an additional single congruence at an untested prime of modulus $p^h\le n^{\alpha/20}$ is imposed, the upper bound is $O_C(\Omega m_jm_k/p^h)$. These are the one-band estimates of [the sieve note](../pinned-604-additive-sets/sieve.md) on two intervals of possibly unequal lengths. To see the unequal-length version, take the Bonferroni polynomials there with frequency denominators at most $n^{\alpha/20}$. The minorant has mean at least $0.9\Omega$ and nonzero coefficients $O(\Omega/H)$. The majorant times the additional congruence has all coefficients $O(\Omega/p^h)$ by coprimality. Frequencies of denominator $\le Q=n^{\alpha/10}$ number $O(Q^2)$ and have spacing at least $Q^{-2}$. The Gram matrix of their characters on either interval has row sum of absolute values $O_C(m_i+Q^4)=O_C(m_i)$ by geometric summation. Thus the squared Fourier sums of $A_i$ over the frequencies sum to $O_C(m_i^2)$ for $i=j,k$. Use Cauchy–Schwarz on their products to obtain both estimates. The multiplicative constants can be held fixed on decreasing $\theta$.

For large $\Delta$ take $Y=\Delta^c$, with $c>0$ sufficiently small that $Y\le X$ and $Y^2\le n^{\alpha/20}$. Take all split $Y<p\le X$ with exponent one. For $\Delta$ above a sufficiently large fixed threshold this ensures $Y\ge H$. The uniform prime sum in [rank two](../pinned-604-additive-sets/rank-two.md), from Price §23, gives $\Omega\gg_c 1/\sqrt{\log n}$. For split $p\le Y$ discard pairs where either prime reaches order $\lceil\log Y/\log p\rceil$. The auxiliary estimate gives total loss $O_C(\Omega m_jm_k/\sqrt Y)$ by splitting at $\sqrt Y$. Among remaining passing pairs the total log norm of the small split part is $O_C(\Omega m_jm_k\log Y)$ as in §3. Take $c$ small enough, then the discriminant threshold large enough, that a positive constant times $\Omega m_jm_k$ pairs remain with this norm individually at most $\Delta^{1/3}$.

Within a pin-radius class the field, discriminant and tested primes and sides are the same. Group the survivors by the large allocations of §2. Between two members of a group the denominator ideal of their ratio $u$ divides the small split part of the first member's ideal, since medium split allocations are forced by the test. Its norm $b$ is at most $\Delta^{1/3}$. Then $bu\in\mathcal O_K$ by additive index, and $|bu|=b<\sqrt\Delta/2$. A nonreal quadratic integer in this field has imaginary part of magnitude at least $\sqrt\Delta/2$, so $u=\pm1$.

For smaller $\Delta$ test all split primes up to $X$, with the least exponents making $p^{h_p}\ge H$. Again $\Omega\gg1/\sqrt{\log n}$ since there are only finitely many fields. The small primes with exponent greater than one permit only boundedly many additional allocations. After fixing them all ideals $J(z)$ in one group agree, so ratios are units, at most six possibilities. In both cases each group has bounded multiplicity. This proves the theorem.

## Consequences and limitations

Every fixed positive-density subset retains a comparable number of points in rows satisfying the same hypotheses with adjusted constants. Indeed discard rows where the retained fraction is below half the prescribed density, and decrease $\alpha$ and increase $C$ as necessary. Thus the usual bad-pin argument gives the sharp order at all but any prescribed positive fraction of pins, and [graph assembly](../pinned-604-additive-sets/extensions.md) yields the sharp lower bound for any fixed connected graph on this class. The tree case uses no additional drawing theorem. The general graph statement uses the separate bridgeless result.

The horizontal lattice structure remains essential here. In particular the passage to (1) uses a common step and origin for the rows, and the last sieve uses density on horizontal intervals. Heights can be arbitrary real numbers even when they cannot all be made integral or rational by a common change of vertical scale. This is a restricted result, not a proof of unrestricted strong #604.
